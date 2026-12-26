# Pakk 410 — sanoTTS, Search-ASR ja Cost Audit: välisosa otsustab

Kuupäev: 2026-12-26 14:42 EET. Järjekorra teema 13: uued mudelid
uudistest. Ling-3.3-flash ja Hy4.1 flash on juba kaetud
(pakid 379, 336), Grok 4.8 ikka ilmumata, beeta lubatud pärast
jõule. Kolm katmata tööd ühendab üks küsimus: mis osa
süsteemist tegelikult otsustab. sanoTTS näitab, et 2795 baidi
hääl vajab kõrvale 11,6 MB hääldusprogrammi, Search-ASR näitab,
et nimede õigekiri tuleb veebiotsingust mitte kaaludest, ja
Cost Audit näitab, et lisakutsed, mille tekst vastajani ei jõua,
maksavad 3,5–4,5 korda ega anna täpsust juurde.

## 1. sanoTTS: hääl mahub QR-koodi, hääldus ei mahu

| Väli | Väärtus |
|---|---|
| Nimi | sanoTTS; Ampixa Labs, Nepal; üks QR-kood 25.12.2026, teine kood päev hiljem |
| Riik | Nepal |
| Tüüp | tekstist kõneks (TTS) närvivõrk, avatud lähtekoodiga kajastuse järgi; litsents nimetamata |
| Arhitektuur | 8979 parameetrit ennustavad hääliku kestust, kõrgust ja tooni; heli teeb eraldi sünteesikood; kirjaviisist häälikuteks teeb eSpeak NG |
| Skaala | 2795 baiti ühe koodi peal, arvutusena umbes 2,5 bitti parameetri kohta 16 biti asemel; suuremad versioonid 26K/53,3 KB ja 110K/203 KB |
| Juurdepääs | QR-kood on pikk veebilink, mudel pärast # märki, brauser serverile seda osa ei saada; käivitusleht laeb ikka Ampixa lehelt |
| Äpid/kasutus | siht on väga väikesed kiibid, näiteks Arduino Uno ja 3 USD ESP32-S3; suurem 295K hääl jookseb ESP32-S3 peal tootja sõnul 2,6 korda reaalajast kiiremini |
| Keeled | QR-versioon inglise keel; praegune väljalase kajastuse järgi 30 keelt, eesti keel nimetamata |
| Silt | Fakt (kajastused tootja mõõtmistest; sõltumatu kordus puudub) |

**Fakt:** tootja mõõtmisel 200 inglise lause peal, väljund
transkribeeritud Qwen3-ASR 1.7B-ga: 110K hääl WER 3,89
protsenti ja loomulikkus 4,19/5, 26K hääl 4,23 ja 3,69, 9K
16-bitine 6,09 ja 2,92, 9K ühe QR-koodi peal 11,04 ja 2,46,
kahe koodi peal 19,26 ja 2,36. Arvutusena maksab tihendamine
16 bitilt QR-koodi 4,95 punkti WER-i (6,09 pealt 11,04 peale,
1,81 korda) ja hääldusreeglite teine kood eSpeak NG asemel
veel 8,22 punkti (11,04 pealt 19,26 peale). eSpeak NG
brauseriversioon on 11,6 MB, arvutusena umbes 4150 korda
suurem kui 2795 baidi hääl ise. Inimkuulajad andsid varasemale,
üle 30 korda suuremale häälele 1,52/5, tootja märge: ennustajad
on sellel suurusel helged, kõrv ei ole.

**Tõenäoline:** see on pakkide 14, 65 ja 406 jätk. Seal
otsustas kvantiseerimise hind, full-duplexi kuju ja vahekihi
suurus; siin otsustab välisosa suhe: mudeli baitide arv üksi
ei ütle süsteemi suurust, kui hääldus, süntees ja käivitus
elavad väljaspool. Register vajab iga väikemudeli kõrvale
välisosade välja kolme eraldi nimetajaga: mudeli baitid,
esiotsa baitid ja käivituse baitid, pluss WER iga välisosa
vahetuse juures. Eesti katse oleks sama protokolli haru:
eesti laused, eSpeak NG eesti hääldus versus reeglikood,
WER ja loomulikkus eraldi, inimhinnang kõrvale.

## 2. Search-ASR: nime õigekiri tuleb otsingust, mitte kaaludest

| Väli | Väärtus |
|---|---|
| Nimi | Search-ASR; Alibaba QwenAudio / FunAudioLLM; kaalud 06.12.2026, paper arXiv 2612.38649 23.12, ICLR 2027 vastu võetud |
| Riik | Hiina |
| Tüüp | kõnetuvastusagent, Qwen3-Omni-30B-A3B-Instruct post-treening; kaalud ja kood Apache 2.0 kajastuse järgi |
| Arhitektuur | mudel otsustab ise, kas ja mida veebist otsida, kasutab akustilisi vihjeid ja konteksti, ühendab leitud kandidaatnimed heliga; protokollis kuni 7 vooru ja 3 kutset tööriista kohta, tühi RAG hoidla, Serper otsing |
| Skaala | baas 30B/3B aktiivne; benchmarkid 498 inglise lausungit 249 olemi peal ja 395 hiina lausungit 200 olemi peal, CC BY 4.0 |
| Juurdepääs | kaalud Hugging Face'is ilma sisselogimiseta kajastuse järgi; kaalud üksi ei otsi, juurutus peab otsinguteenuse külge ühendama |
| Äpid/kasutus | uute ja haruldaste nimede transkribeerimine, kus staatiline kuumsõnade nimekiri ei kata |
| Keeled | inglise ja hiina mõõdetud; eesti keel nimetamata |
| Silt | Fakt (paper ja kajastused; arvud autorite mõõtmisel, kinnised võrdlused septembri 2026 seisuga) |

**Fakt:** autorite mõõtmisel langes inglise WER baasi 4,58
pealt 2,15 protsendile (tootja arvuna -53,1 protsenti) ja
hiina CER 4,91 pealt 3,66 peale (-25,5 protsenti); olemite
meenutus tõusis inglise keeles 63,86 pealt 80,12 peale
arvutusena +16,26 punkti ja hiina keeles 43,54 pealt 64,81
peale arvutusena +21,27 punkti. 893 paaris hindamisel otsis
mudel 457 lausungil arvutusena 51,2 protsenti; veebitõend
sisaldas sihtolemit 66,30 protsendil otsitud juhtudest ja
siis oli lõplik olem õige 97,03 protsendil. Otsing parandas
90 algul valesti ennustatud olemit ja rikkus 17 algul õiget,
neto +73 lausungit arvutusena. Teine treeninguetapp vähendas
otsingumäära 31,6–54,3 protsenti ja genereeritud tokeneid
5,2–16,2 protsenti esimese etapi vastu.

**Tõenäoline:** see on pakkide 63, 84 ja 402 jätk. Seal
otsustas ASR protokoll, NPC viivitus ja tööriista usaldus;
siin otsustab tõendi katvus: kui otsing olemit ei leia
(33,70 protsenti otsitud juhtudest arvutusena), ei aita
kaalude suurus. Register vajab iga otsinguga mudeli kõrvale
tõendi välja kolme eraldi nimetajaga: otsingumäär, tõendi
katvus ja parandatud versus rikutud arv. Eesti katse oleks
sama protokolli haru: eesti nimed ja kohanimed, otsing eesti
veebist, WER ja olemite meenutus eraldi, parandatud ja
rikutud arvud kõrvale.

## 3. Cost Audit: lisakutsed, mille tekst vastajani ei jõua

| Väli | Väärtus |
|---|---|
| Nimi | A Cost Audit of Model Calls, Consensus and Review in an Open-Source Agent System; Aaron Shen ja Alfred Shen; arXiv 2612.40969, 22.12.2026, AAAI-27 WMAC töötuba |
| Riik | USA (UCLA ja AWS kajastuse järgi) |
| Tüüp | ühe avatud lähtekoodiga agentsüsteemi kulu audit, mitte uus baasmudel |
| Arhitektuur | lähtekoodi lugemine pluss mõõtmine: agent, kolme agendi üksmeel, teise agendi ülevaatus; Claude, GPT ja Kimi konfiguratsioonid |
| Skaala | 960 MMLU-Pro küsimust ilma tööriistadeta, iga rühm üks jooks; 95 kahe väitega küsimust kahe agendi vahel jagatuna |
| Juurdepääs | paper avalik; auditeeritud süsteemi nimi kokkuvõttes nimetamata |
| Äpid/kasutus | mitme agendi kesta vastuvõtukontroll enne juurutust |
| Keeled | inglise keelne MMLU-Pro; eesti keel nimetamata |
| Silt | Fakt (paper kokkuvõtte ja kajastuste kaudu; üks süsteem, üks revisjon, ainult valikvastused) |

**Fakt:** autorite mõõtmisel maksab üks agent 1,3–2,9 korda
sama mudeli otsekutset ja võtab 2,1–3,1 korda kauem, täpsuse
vahed +0,6, -0,7 ja +0,7 punkti intervallidega, mis sisaldavad
nulli. Kolme agendi üksmeel või ülevaatus maksab 3,5–4,5
korda otse Claude kutset (87,1 protsenti keskmiselt kuue
jooksu peal) ja 95 protsendi intervallid välistavad üle 1,9
punkti kasu. Claude ülevaataja tõstis Kimi agendi 80,0 pealt
87,7 peale, aga jõudis ilma Kimi vastuseta 87,3 peale
arvutusena ainult 0,4 punkti vähem. Ülevaatus parandas 17
vastust ja rikkus 18 arvutusena neto -1. Kahe väite jagamine
kahe agendi vahel andis 92,6 protsenti ühe kutse 93,7 vastu
arvutusena -1,1 punkti hinnaga 1,64 senti 0,29 vastu
arvutusena 5,66 korda. Lähtekood seletab: kolme kuni nelja
kutse seas toodab vastuse üks ja see ei saa teistelt teksti;
kahe konfiguratsiooni puhul ei suuda süsteem oma
mõtlemiskutse väljundit kasutada ja viga ei raporteerita;
üksmeel raporteerib edu ka siis, kui üks liige kukkus ja
ülejäänud ei nõustu.

**Tõenäoline:** see on pakkide 386, 402 ja 408 jätk. Seal
otsustas kesta parandamine, tööriista usaldus ja mõõtmise
signaal; siin otsustab teksti vool: kutse, mille väljund
vastaja prompti ei jõua, on kulu ilma põhjuseta. Register
vajab iga agentiskoori kõrvale voolu välja kolme eraldi
nimetajaga: kutsete arv, vastajani jõudnud teksti osakaal ja
hind õige vastuse kohta üksiku tugevaima mudeli vastu.
Eesti katse oleks sama protokolli haru: eesti valikvastused,
üks kutse versus agent versus üksmeel, hind ja täpsus eraldi.

## Kokkuvõte ja loendus

Loendusmeetod: katmata teemasid 3, uut baasmudelit 1/3
(sanoTTS on uus väike TTS mudel, Search-ASR on baasi
post-treening, Cost Audit on audit), kaalud väljas 2/3
kajastuste järgi, arvulisi skoore kokkuvõttes 3/3, sõltumatu
skoor 0/3, eesti keel nimetatud 0/3. Ühine joon: välisosa
otsustab. Hääl on 2795 baiti, aga hääldus 11,6 MB arvutusena
4150 korda suurem ja selle vahetus maksab 8,22 punkti WER-i;
nime õigekiri tuleb otsingutõendist katvusega 66,30
protsenti ja neto +73 parandust; lisakutsed ilma tekstivooluta
maksavad 3,5–4,5 korda ja kasu üle 1,9 punkti on välistatud.
Register vajab iga mudeli ja skoori kõrvale välisosa välja
koos nimetajaga: välisosade baitid, tõendi katvus ja
parandatud versus rikutud, kutsete tekstivool ja hind õige
vastuse kohta.

## Allikad

- https://gazewire.com/technology-innovation/nepal-s-ampixa-packs-a-text-to-speech-model-into-a-single-2-795-byte-qr-code
- https://arxiv.org/abs/2612.38649v1
- https://arxiv.org/abs/2612.40969v1

1319. sanoTTS eesti haru ja välisosade register: eesti laused eSpeak NG eesti hääldusega versus reeglikood, WER ja inimloomulikkus eraldi, mudeli, esiotsa ja käivituse baitid iga väikemudeli kõrvale (pakk 410, ühendab pakid 14, 65, 406).
1320. Search-ASR eesti haru ja tõendi register: eesti nimed ja kohanimed otsinguga eesti veebist, otsingumäär, tõendi katvus ning parandatud versus rikutud arv iga otsinguga mudeli kõrvale (pakk 410, ühendab pakid 63, 84, 402).
1321. Cost Audit eesti haru ja tekstivoolu register: eesti valikvastused ühe kutse, agendi ja üksmeele peal, vastajani jõudnud teksti osakaal ja hind õige vastuse kohta iga agentiskoori kõrvale (pakk 410, ühendab pakid 386, 402, 408).
