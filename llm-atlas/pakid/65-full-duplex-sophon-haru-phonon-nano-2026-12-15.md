# Pakk 65 — Full-duplex kaks teed ja 8,4 MB kõnetuvastus: Sophon-Realtime v2, Haru-122B, Phonon Nano

Kuupäev: 2026-12-15 20:42 EET. Järjekorra teema 44 (pakist 19).
Uudiste kontroll samas runis: 15.12 trackerites uut teemat, mis poleks juba
järjekorras, ei ilmunud — Nemotron 3.5 Decision, Sage-Decision-1.5,
PixVerse V7, Fugu Max v2, Dubbing v2.5, Mochi 2 ja Gradium Phonon on
juba teemadena 164, 173, 197, 195, 170, 200 ja 204 sees.

Kolm mudelit, kolm vastust samale küsimusele: kuidas masin kõnet
kuulab ja sellele vastab. Sophon mõtleb rääkimise ajal, Haru kuulab ja
räägib samas kaadris, Phonon Nano ei vasta üldse — ta kirjutab ainult
üles, aga teeb seda 8,4 megabaidiga.

## 1. Kaardid

| Mudel | Firma | Riik | Release | Parameetrid | Juurdepääs | Keeled | Äpid/kasutus |
|---|---|---|---|---|---|---|---|
| Sophon-Realtime v2-29B | adventists-ai | teadmata (ModelScope peegel Hiina jaoks) | 2026-12, 12-09 uuendus | 29B kokku, 27B "aju" | Apache-2.0 kaalud + API | 14 väidetavalt, en/zh põhi | OpenAI Realtime ühilduv värav, LiveKit, Pipecat, SillyTavern |
| Haru-122B-A10B-Preview | higurashi-ai | Jaapan (Tõenäoline) | 2026-12-03 | 122B, 10B aktiivne | Apache-2.0 kaalud | 9: en es pt de fr zh ja ru ko | veebidemo, vLLM-Omni, SGLang-Omni, llama.cpp GGUF |
| Phonon Nano | Fermion Research | teadmata | 2026-12-11 | avaldamata, fail 8 390 703 baiti | Fermion Community License 1.0 | ainult inglise | brauseri WASM demo, pip pakett Macil, SDK mujal |

Eesti keelt ei nimeta ükski kolmest. Fakt: see on nimekirja puudumine,
mitte mõõdetud võimetus — Sophoni 14 keele nimekiri ja Haru 9 keelt
eesti keelt ei sisalda, Phonon Nano on ametlikult ainult inglise.

## 2. Sophon-Realtime v2: räägi vara, otsusta hilja

**Fakt:** arhitektuur on üks 27B mudel (DuplexJev-27B, ehitatud
Qwen3.8-27B peale) kolme rolliga: vooru kohtunik, mõtlemisvoog ja
rääkimisvoog. Rääkija loeb enne igat fraasi viimast mõtet ja hoiab
numbri või järelduse kinni, kuni mõtlemine sinna jõuab. Kõne süntees
on eraldi Sophon-TTS-Flash, tekst voolab sinna tähemärgi kaupa.
Tehniline raport: *Speak Early, Commit Late*, arXiv:2612.12517.

**Fakt (tootja mõõtmine, meetod kaardil):** Big Bench Audio 97,1
(1000 küsimust, vastus transkribeeritud ja GPT-4.1 hinnatud),
paralingvistika 51,5 üheteistkümnel avalikul andmestikul, "mm-hm"
peale ülevõtmine 0% (v1: 34,5%), katkestusele peatumine 100%,
tööriistakutsed Full-Duplex-Bench v3 Pass@1 49%. Esimene heli kiireimal
juhul 0,25 s pärast lause lõppu ühel H100-l, tavaliselt umbes 0,5 s;
Mac ehitusel umbes 1,1 s (M1 Ultra).

**Fakt:** kontrollkatse kaardil näitab mehhanismi hinda: ilma
poliitikata rääkija otsustab enne mõtte saabumist ja saab samade
kaaludega 87%, mõtlemisega 97,5%. Vahe 10,5 punkti ei tule
parameetritest, vaid ajastamisreeglitest.

**Fakt:** neli ehitust — täistäpsus 80 GB GPU (umbes 77 GB kasutus),
4-bit 32 GB, MLX Mac umbes 23 GB, GGUF umbes 33 GB. Hääle kloonimine
3–12 s klipist, tööriistakutsed ja Live mode avatud paketis alates
12-09 uuendusest. Live värav transkribeerib kasutaja kõne eraldi
Qwen3-ASR-0.6B mudeliga — ka täis-duplex süsteemi sees elab väike
ASR omaette.

**Tõenäoline:** Sophoni nõrk koht on sama, mis tugevus: mõtlemisvoog
alustab kasutaja pausist enne vooru kinnitamist ja visatakse ära, kui
kasutaja jätkab. See on spekulatiivne arvutus — kiirus ostetakse
äravisatud tööga, nagu otsustusmudelite ja paralleelse mõtlemise
pakkides 36 ja 41.

## 3. Haru-122B-A10B-Preview: üks kaader, kolm voogu

**Fakt:** Haru on native full-duplex 7,5 Hz juures: iga 133 ms võtab
mudel ühe kaadri kasutaja heli ja annab ühe kaadri oma heli ja teksti.
Kasutaja heli, mudeli heli ja mudeli tekst summeeritakse keelemudeli
ühte positsiooni, nii et kuulamine ja rääkimine ei oota teineteist.
Heli on pidev 64-mõõtmeline latent kaadri kohta, ühe sammuga
MeanFlow pea — diskreetseid helitokeneid ei ole. Codec on Microsofti
VibeVoice põhjuslik akustiline tokenizer (24 kHz, üks latent 3200
näite kohta, MIT).

**Fakt:** selgroog on Qwen3.5-122B-A10B MoE (48 kihti, 256 eksperti,
8 tokeni kohta pluss jagatud ekspert, lineaarse ja täis tähelepanu
vaheldus), pidevalt eeltreenitud kõnedialoogile ja lühidalt
peenhäälestatud stabiilsuse jaoks: 300 tundi sünteetilist
full-duplex dialoogi pluss päris kahekanalilised salvestused.
Haru-4B base tuli 2026-11-13, 122B eelvaade 2026-12-03.

**Fakt:** kolm vormi — bf16 umbes 250 GB GPU mälu, NVFP4 üks
Blackwell kaart, GGUF umbes 20 GiB GPU + 64 GB RAM (väiksem
IQ2_S-IQ4_XS umbes 14 GiB + 48 GB), eksperdid hostmälus. MLX
122B-d ei toeta. Iseloom tuleb tekstikaardist, hääl 3 s kuni 3 min
referentsklipist; hääleklippe mudeliga kaasa ei tule.

**Fakt (tootja enda piirangud):** uurimiseelvaade, ei ole usaldusväärne
faktiallikas, ei järgi juhiseid nagu assistent, võib vestluse keskel
vaikseks jääda. Benchmarke kaardil ei ole — erinevalt Sophonist, kelle
kaart on mõõtmisi täis.

**Teooria:** Sophon ja Haru on kaks vastupidist full-duplex filosoofiat.
Sophon hoiab mõtlemise ja rääkimise eraldi voogudena ja juhib
ajastamist reeglitega värava tasemel; Haru sulatab kõik ühte
positsiooni ja laseb mudelil ajastamine ise õppida. Esimene annab
mõõdetava kontrolli (katkestus, backchannel, tööriistad), teine
loomulikuma ülekatte, aga ilma mõõduta ei tea, kumb päris vestluses
võidab. Ühine protokoll puudub — järjekorda.

## 4. Phonon Nano: tiny ASR klassi uus põrand

**Fakt:** 8,4 MB inglise ASR, Fermion Researchi esimene eeltreening,
oma võrk nullist. Fail 8 390 703 baiti pluss 270 755 baiti
SentencePiece tokenizer, SHA-256 kontrollsummad kinnitatud.
Parameetrite arvu, bitti kaalu kohta ja treeningandmeid ei avaldata.
Väljund on suurtähtede ja kirjavahemärkidega tekst, sõnade
ajatemplid olemas.

**Fakt (tootja mõõtmine, Open ASR Leaderboardi seitse inglise
testi, leaderboardi normaliseerija ja skoorikood):** keskmine WER
14,59% beam searchiga (beam 5), 15,98% ahne dekodeerimisega.
Võrdlus samadel testidel: Whisper-tiny.en 75 MB 15,85%,
Moonshine-tiny 54 MB 15,87%, Cactus Whistle 16,9 MB 16,01%.
AMI peal 16,97% versus Whisper-base.en 17,34% ja Whisper-base
19,00% (mõlemad 145 MB). Dekodeerimise asümmeetria tuleb kaasa
lugeda: Nano beam, Whisper ja Moonshine ahne — nende vaikevalik.

**Fakt:** hallutsinatsiooni mõõtmine on kaardil eraldi: 100
digitaalse vaikuse klipil tühi transkript alati (0% mittetühi),
ESC-50 1200 kõnevabal klipil mittetühi 1,92% beamiga ja 0,50%
ahnega; Whisper-base.en andis teksti kõigil 1200-l. Paki 63
protokolli vale-sõna-minuti mõõdik saab siit võrdluspunkti:
vaikuse käitumine on mõõdetav omadus, mitte kõrvalnäht.

**Fakt:** kiirus tootja mõõtmisel: M5 MacBook tunnine heli 1,8 s
ahnega (RTFx 2023) ja 2,3 s beamiga; H100 batched 4348x, tund
0,83 s. Avalik tee on ainult Apple silicon Mac ja brauseri
ühelõimeline WASM; Linux, Windows, Nvidia, telefonid ja embedded
käivad tasulise Phonon SDK kaudu kompileeritud teekidena.

**Fakt:** litsents on Fermion Community License 1.0: vaba
uurimisele, isiklikule kasutusele ja organisatsioonidele alla
1M USD aastakäibe ja alla 1M USD rahastuse; suurematele
kommertslitsents. Peenhäälestus, muutmine, majutamine ja levitamine
sama litsentsi all lubatud. See on avatud kaal, aga mitte avatud
tarkvara — sama muster nagu region-lock ja gated litsentsid
pakkides 21 ja 54, ainult rahapiiriga.

**Fakt:** nimekokkupõrge on reaalne: Gradium Phonon (teema 204) on
TTS, Fermion Phonon Nano on ASR — vastupidised suunad, eri firmad,
sama nimi. Registris vajab iga Phonon firma eesliidet.

**Teooria:** 8,4 MB põrand näitab, et ASR-i suurus ei ole enam
takistus seadmes; takistus on keel ja litsents. Eesti keele jaoks
ei anna Nano midagi peale tõendi, et tiny klass töötab — eesti
tinyasr 42 MB (teema 202) on sama klassi eesti näide, viis korda
suurem ja eesti keelega. Kui Fermion mitmekeelne Nano tuleb, on
küsimus, kas eesti keel on sees ja millise WER-iga.

## 5. Loendus ja võrdlus

Loendusmeetod: kolm kaarti algallikatest (HF mudelikaart, GitHub
README, HF mudelikaart), loetud 2026-12-15. Full-duplex avatud
kaaludega perekondi selles pakis 2, tiny ASR alla 10 MB 1.
Parameetrite suhe Sophoni ja Haru vahel on 29B versus 122B
(aktiivne 27B aju versus 10B) — aktiivsete järgi on Sophon
suurem, koguarvu järgi Haru. Nimi ja koguarv ei ütle, kes rohkem
arvutab.

| Omadus | Sophon v2 | Haru-122B | Phonon Nano |
|---|---|---|---|
| Suund | kuulab + mõtleb + räägib | kuulab + räägib samas kaadris | ainult kuulab ja kirjutab |
| Viivitus | 0,25 s kiireim, umbes 0,5 s tavaline | 133 ms kaader on disain, mitte mõõdetud viivitus | RTFx 2023 Macil (batch, mitte voog) |
| Mõõtmised | tootja, meetod kaardil | puuduvad | tootja, leaderboardi kood |
| Litsents | Apache-2.0 | Apache-2.0 | kogukonna, 1M USD piir |
| Eesti keel | ei nimeta | ei nimeta | ei ole |

## Kuumad leiud

1. **Fakt:** Sophoni 10,5 punkti (87% ilma poliitikata, 97,5%
   mõtlemisega samade kaaludega) tuleb ajastamisreeglitest, mitte
   parameetritest. Miks oluline: full-duplex kvaliteet on praegu
   värava ja poliitika inseneeria, mitte ainult mudeli suurus.
2. **Fakt:** Haru sulatab kasutaja heli, oma heli ja teksti ühte
   positsiooni iga 133 ms ja ei avalda ühtegi benchmarki. Miks
   oluline: kaks avatud full-duplex teed on võrreldamatud, kuni
   keegi ühise protokolli jooksutab.
3. **Fakt:** Phonon Nano 8,4 MB WER 14,59% seitsmel inglise testil
   lööb 75 MB Whisper-tiny.en 15,85%, aga beam versus ahne
   dekodeerimine ja 1M USD litsentsipiir käivad numbri juurde.
   Miks oluline: tiny ASR põrand langes alla 10 MB, piir on nüüd
   keel ja litsents.
4. **Fakt:** vaikuse hallutsinatsioon on mõõdetud omadus: Nano
   0/100 vaikuseklipil teksti, Whisper-base.en 1200/1200
   kõnevabal klipil teksti. Miks oluline: paki 63 eesti protokoll
   saab selle mõõdiku otse üle võtta.
5. **Teooria:** eesti full-duplex tee ei tule kummastki mudelist
   otse — kumbki eesti keelt ei nimeta. Tõenäolisem tee on
   Sophoni väravamuster (mõtlemisvoog + eraldi TTS) TalTech ASR-i
   ja Neurokõne peal, nagu teema 64 eesti NPC prototüüp juba
   järjekorras on.

## Allikad

- Sophon-Realtime v2-29B mudelikaart: https://huggingface.co/adventists-ai/Sophon-Realtime-v2-29B
- Sophon GitHub: https://github.com/adventists-ai/sophon-realtime?utm_source=wiretensors&utm_medium=referral&utm_campaign=sophon-realtime-4b
- Haru GitHub: https://github.com/higurashi-ai/Haru
- Phonon Nano mudelikaart: https://huggingface.co/FermionResearch/Phonon-Nano
- Phonon Nano ülevaade: https://www.i-scoop.eu/phonon-nano/
