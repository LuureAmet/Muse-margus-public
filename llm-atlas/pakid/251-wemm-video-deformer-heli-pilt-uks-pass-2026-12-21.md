# Pakk 251 — WeMM-Video ja DeFormer: heli ja pilt ühes passis

Kuupäev: 2026-12-21 15:27 EET. Järjekorra teema 13 (uued
huvitava omadusega mudelid uudistest) koos teema 544 osaga
(WeMM-Video-2B HF trendist 18.12). Kaks katmata mudelit,
mis mõlemad lahendavad heli ja muu signaali koos, aga
vastassuunas: WeMM-Video mõistab videot koos heliribaga ja
vastab tekstiga, DeFormer lahutab valmis laulu 12 ribaks.
Sildid: Fakt / Tõenäoline / Teooria.

## Kaardid

| Väli | WeMM-Video | DeFormer |
|---|---|---|
| Tegija / riik | Tencent WeChat Vision + Tsinghua, Hiina | Meta FAIR + Hebrew University, USA/Iisrael |
| Release | repod 17.11.2026 vaikselt, paper 19.11, kaalud 20.11 | paper 16.12.2026, kaalud HF-is 18.12 |
| Tüüp | omni-modaalne video mõistmine, vastus tekstina | muusika allikate lahutamine, 12 riba |
| Parameetrid | 2B / 4B / 9B tihe + 35B-A3B MoE | 46,0M / 152,5M / 155,8M (kaks varianti) |
| Juurdepääs | Apache 2.0, 20 repot (4 suurust x 5 vormingut), API puudub | CC BY-NC 4.0, gated vorm, äriline kasutus keelatud |
| Huvitav omadus | kaadrid ja heliriba ajas joondatud, 10 heli-tokenit sekundis | 12 riba ühe passiga jagatud latentses ruumis, üks dekooder |
| Keeled | hiina ja inglise; eesti keel nimetamata | keel ei puutu; laulusõnade keel mõõtmata |
| Staatus | tootja arvud, sõltumatut kordust ei ole | tootja kaardi arvud, MoisesDB osa taastoodetav koodiga |

Allikad: https://neurohive.io/en/news/wemm-video-tencent-audio-visual-video-understanding/
ja https://modelbrief.app/wemm-video/ ja
https://hf.yi-lab.net/facebook/DeFormer ja
https://explainx.ai/blog/meta-deformer-music-source-separation-12-stems-checkpoints-hugging-face-cc-by-nc-december-2026
(kõik loetud 2026-12-21).

## 1. WeMM-Video: 9B peaaegu lipulaev, heli maksab konteksti

**Fakt:** pere on neli suurust Qwen selgroo peal: 2B/4B/9B
Qwen3.5 peal, 35B-A3B Qwen3.6-35B-A3B peal (40 kihti,
kolm neljast lineaarse tähelepanuga, 256 eksperti, 8
aktiivset tokeni kohta). Helitorn on Whisperi põhjaga,
Qwen2.5-Omnist algväärtustatud, Q-Former surub heli
0,1-sekundilistesse akendesse: 10 tokenit sekundis.
Treening umbes 1,2 triljonit tokenit, sellest 45,4
protsenti video koos heliga, arvutusena umbes 545
miljardit tokenit. Iga suurus viies vormingus (BF16,
FP8, AWQ, GGUF, NVFP4), kokku 20 repot, kõik Apache 2.0.
API-t ja hostitud teenust ei ole, ainult ise hostimine;
mudelid töötavad tootja sõnul juba WeChati videoteenustes
(live-müük, lühidraama analüüs, interaktiivne video).

**Fakt:** tootja mõõtmisel üle 120 benchmarki. Lipulaev
thinking-režiimis Video-MME heliga 86,4, Gemini-3.0-Flash
88,6 ja Qwen3.5-Omni-Flash 79,3 vastu; 9B on 85,1 ehk
ainult 1,3 punkti lipulaevast maas ja võidab suuremat
avatud Qwen3-Omni-30B-A3B-d (77,3) 7,8 punktiga. 9B
võidab lipulaeva kolmel real (WorldSense 63,4 vastu 62,7,
MMAU-Pro 70,9 vastu 70,6, LibriSpeech WER 3,1 vastu 3,4)
ja kaotab reasoningus (SciVideoBench 64,2 vastu 69,4).
Lipulaev võidab Qwen3.5-Omni-Flashit ja Seed2.0-Minit
16/17 heli-pildi benchmarkil, aga kaotab Geminile kõigil
tabeli videoridadel, kõige rohkem pika video MMOU peal
(74,5 vastu 84,7). Ilma helita on 35B-A3B 80,4 ehk
nõrgem kui oma baas Qwen3.6-35B-A3B (82,5): heli lisamine
ei tõstnud vaikse video skoori. Sõltumatut hindamist ei
ole, konkurentide arvud on osalt tootja enda mõõdetud.

**Fakt:** heli hind kontekstis on arvutatav: 10 tokenit
sekundis tähendab 10-minutilise klipi heliriba 6000
tokenit, arvutusena 73,2 protsenti näidete 8192-tokeni
kontekstipiirist enne ühtegi kaadrit. Konfiguratsioon
lubab 262 144 positsiooni, aga avaldatud serveerimisnäited
peatuvad 8192 peal. Üks päring mahutab kuni 4 pilti, 2
videot ja 2 heliklipp; heli lülitatakse lipuga use_audio.
Kaalud: 2B 6,12 GiB, 35B-A3B 67,39 GiB BF16, FP8 36,09
ja AWQ 22,69 GiB (arvutusena 1,9x ja 3,0x kokkusurumine),
GGUF 25,44 GiB kolme failina, vajab vähemalt 32 GB RAM-i.
vLLM ja SGLang vajavad lapitud runtime'e.

**Teooria:** WeMM-Video on sama pere teine pool pakist
247: embedding otsib heli vektorist, Video mõistab heli
koos pildiga. Mõlemad ehitavad Qwen selgroole ja mõlemad
jätavad eesti keele nimetamata. Registri kaart vajab
omni-mudelile kolm välja, mida tekstimudelil ei ole:
heli-tokenite määr sekundis, kontekstinäidete piir
konfiguratsiooni piiri vastu ja modaalsuste kaupa skoor
(heliga / ilma helita / ainult heli), sest üks kogusumma
peidab selle, et vaikne video on baasist nõrgem. Eesti
nurk: eesti heliribaga video (ERR arhiiv, intervjuud) on
katse, mida keegi ei ole teinud; hiina-inglise silt
tähendab, et eesti kõne läheb mudelisse keeleta, mille
peal teda treeniti.

## 2. DeFormer: 12 riba, väiksem checkpoint võidab paperi oma

**Fakt:** DeFormer (Or Tal ja Yossi Adi) lahutab stereo
laulu ühe passiga 12 instrumendiperekonna ribaks: trummid,
bass, vokaal, klaver, akustiline kitarr, elektrikitarr,
puhkpillid, häälestatud löökpillid, klahvpillid, sitar,
heliefektid, keelpillid. Tavaline lahutamine annab neli
riba (trummid, bass, vokaal, muu); siin jagatakse "muu"
kaheksaks. Lahutamine toimub jagatud latentses ruumis,
ribade vood suhtlevad aja-sageduse tähelepanu kaudu ja
kõik ribad dekodeerib üks jagatud dekooder. Neli
checkpointi: paperi mudel 155,8M, sama adversarial
fine-tune'iga 155,8M, DeFormer-S 46,0M ja DeFormer-M
152,5M; S ja M treeniti kahes etapis (kuni 200k sammu
juhendatud, kuni 100k adversarial, varajane peatumine
20k sammu paranemiseta). Sisend 44,1 kHz stereo
4-sekundilistes akendes, overlap-add terve laulu peale.

**Fakt:** tootja kaardi cSDR arvud (dB, kõrgem parem).
Sisemisel kinnisel komplektil võidab DeFormer-M kõiki:
All 7,88 paperi 6,56 vastu (vahe arvutusena 1,32 dB),
No-VDB ehk ilma vokaali/trummide/bassita 5,66 vastu 4,08.
MoisesDB peal (11 riba, sitar puudub) M 5,29 vastu 4,40
(vahe arvutusena 0,89 dB) ja No-VDB 2,84 vastu 1,74.
Väike S (46,0M, arvutusena 3,4x väiksem kui paperi
155,8M) võidab paperi mudelit mõlemal komplektil (7,36
vastu 6,56 ja 4,93 vastu 4,40): retsepti muutus annab
rohkem kui suurus. Nõrgimad ribad on häälestatud
löökpillid (M: 2,56 sisemine, 0,33 MoisesDB) ja
heliefektid (1,23 ja 0,66), tugevaimad bass (16,63) ja
trummid (15,72). MoisesDB osa on koodiga taastoodetav,
sisemine komplekt ei ole avalik.

**Fakt:** juurdepääs on vastupidine WeMM-Videole: kaalud
gated vormi taga (nimi, sünnikuupäev, riik, kuuluvus),
litsents CC BY-NC 4.0 nii kaaludel kui koodil, äriline
kasutus keelatud. Meta eelmine lahutaja Demucs oli MIT ja
on nüüd hooldamata. Kogukond jõudis juba ette: MLX
teisendus Apple Siliconile ilmus 20.12 ja macOS äpp
DeFormer Studio ehitab sama gated kaalu peale, mõlemad
sama mitteärilise litsentsiga. Kiirus- ja mäluarvu kaart
ei anna, näide on CUDA peal.

**Teooria:** DeFormer näitab, et väljundi liik on omaette
telg: tekstimudel vastab, embedding otsib, lahutaja
kirjutab 12 helifaili. Register, mis loeb ainult
parameetreid ja litsentsi, ei eralda neid. Kaardile
lähevad väljundi liik ja ühikute arv (12 riba), nõrgima
ühiku skoor keskmise kõrvale ja see, kas skoor on
taastoodetav avalikul komplektil või ainult tootja
kinnisel. Eesti nurk: eesti laulude lahutamine (regilaul,
koor, rahvapillid) on katse ilma omanikuta; sitar riba
näitab, et instrumendiloend on kultuurivalik, eesti
kannel ja torupill loendis puuduvad.

## 3. Ühendus ja järjekord

**Teooria:** mõlemad mudelid on heli-kihi ehituskivid
ilma suure keelemudeli hinnata: WeMM-Video 9B teeb
peaaegu lipulaeva töö, DeFormer-M 152,5M lahutab laulu
12 ribaks. Erinevus on juurdepääsus: Tencent annab
Apache 2.0 ja 20 repot ilma API-ta, Meta annab gated
mitteärilised kaalud. Avatus ei liigu ühes suunas isegi
sama modaalsuse sees. Loendus: 2 katmata mudelit, 24
checkpointi kokku (20 + 4), kaalud väljas 2/2, äriliselt
vaba 1/2, sõltumatu skoor 0/2 (DeFormer MoisesDB osa
taastoodetav, aga kordust ei ole), eesti keel 0/2.
Uudised: ülejäänud 20.–21.12 lipulaevad pakkides
140–250, Grok 4.8 ikka ilmumata. Järjekorda 838–840:
WeMM-Video eesti heliribaga video katse ja 9B versus
35B-A3B hind minuti kohta; DeFormer eesti laulu katse ja
ribade kaupa skoor rahvapillidel; väljundi liigi väli
registrisse (tekst / vektor / riba / tegevus) detsembri
mudelite loendusega.
