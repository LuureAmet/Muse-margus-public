# Pakk 334 — Neutrino-2 surumine, LongTail-TTS sünteetiline saba ja Hoveri avatud kood kinnise ekraaniga

Kuupäev: 2026-12-24 05:42 EET. Järjekorra teema 13 (uudised).
Katmata read 23.12 uudistest; GLM-5.4 kaalud, SenseNova Decision
ja Baseteni otsustusmudelid olid juba pakkides 313, 317, 326,
331 ja 333. Grok 4.8 ikka ilmumata, 3,6T treening lubatud
täna 24.12, kinnitus puudub.

## 1. Neutrino-2: 26,4B loop-mudel 4,80 GB failis, hind on oma litsents

**Fakt:** Fermion Research avaldas 23.12 Neutrino-2, 26,4B
loop-arhitektuuriga reasoning-mudeli, mis on ehitatud Thinking
Machines Labi Inkling-2-Mini peale. Kaalud on 4,80 GB serveri-
ja 4,84 GB Maci-failis. Tootja võrdlus: 52,14 GB 16-bitiste
kaalude vastu 10,87x väiksem ja ametliku NVFP4 release'i
19,53 GB vastu 4,07x väiksem. Arvutusena on see umbes
1,45 bitti parameetri kohta (4,80 x 8 / 26,4).
Allikas: https://www.fermionresearch.com/research/neutrino-2/

**Fakt:** tootja üheksa benchmarki batterii (11 689 prompti,
30 000 mõtlemistokeni eelarve, sama seadistus mõlemale)
keskmine on Neutrino-2-l 86,97 protsenti ja Inkling-2-Mini
NVFP4-l 88,01 protsenti, arvutusena 98,8 protsenti säilinud.
Neljal real üheksast on surutud mudel baasi tasemel või ees:
MATH-500 98,40 viik, HumanEval+ 93,29 vs 92,68, MGSM 89,78
vs 89,38 ja BFCL 78,06 vs 76,13. Suurim kaotus on
GPQA-Diamond 78,79 vs 85,61 ehk -6,82 punkti. Null
lõputut loopi 11 689 prompti peal on tootja loendus.
Allikas: https://www.fermionresearch.com/models/neutrino-2/

| Näitaja | Arv | Silt |
|---|---|---|
| Parameetrid / fail | 26,4B / 4,80 GB, arvutusena 1,45 bitti parameetri kohta | Fakt + arvutus |
| Keskmine 9 benchmarkil | 86,97 vs baas 88,01, arvutusena 98,8 protsenti säilinud | Fakt, tootja mõõtmine |
| Kiirus M5 MacBook Air 16 GB | 102,1 tok/s draft-peaga, 44,4 ilma, 17,3 CPU | Fakt, tootja mõõtmine |
| Kontekst | 131 072 tokenit 6,3 GB RAM-is Fermion-KV-ga | Fakt, tootja väide |
| H100 läbilase | 2073 tok/s batch 288, arvutusena 7,2 tok/s voo kohta | Fakt + arvutus |
| Litsents | Fermion Community License 1.1 kaaludele, Apache 2.0 Collider CLI-le | Fakt |

Arvutusena annab draft-pea kiiruse 102,1 / 44,4 = 2,30x ja
CPU vastu 5,90x. Pealkirja kiirus ei ole seega kaalude, vaid
kolme kihi korrutis: surutud fail, oma kernelid ja
spekulatiivne draft-pea, mis kaardi järgi üle 32K konteksti
kõrvale astub. H100 arv 2073 tok/s on batchi läbilase,
mitte ühe kasutaja kiirus; voo kohta arvutusena 7,2 tok/s.

**Fakt:** kaalude litsents on oma Fermion Community License
1.1, tasuta äriline aste käibe- ja rahastuslävede all; piiride
täpsed arvud kajastuses puuduvad. Harness Collider ja CLI on
Apache 2.0. Fermion-KV on praegu kompileeritud binaar, täis-
allikas lubatud kuupäevata. Eesti keel MGSM 11 keele seas
nimetamata ja eraldi eesti numbrit ei ole.
Allikas: https://tensorjournal.com/en/news/fermionresearch-neutrino-model-weights

**Teooria:** "tihedus punkti GB kohta" (tootjal 16,8) on
kasulik ainult koos kolme nimetajaga: millise täpsuse fail,
milline runtime ja kas draft-pea on sees. Sama mudel ilma
oma kerneliteta ei ole sama toode. Register vajab surutud
mudeli kaardile bitti parameetri kohta, runtime'i litsentsi
ja draft-pea kontekstipiiri välja.

## 2. LongTail-TTS: pool kirjalikust sõnavarast ei esine kõnes, ravi on sünteetiline saba

**Fakt:** Sakana AI (Jaapan) avaldas 23.12 LongTail-TTS
kaalud, SpeechFreq-Yomi benchmarki ja meetodipaperi (arXiv
27.11). Mudel on Qwen3-TTS-1.7B-Base fine-tune, HF metaandmed
ütlevad 2B, kaart selgitab vahet mitte. Väljund 24 kHz mono,
üks sisseehitatud hääl, ainult jaapani keel, Linux ja NVIDIA
GPU. Kaalud Sakana AI LongTail-TTS Non-Commercial License
v1.0 all, inference-kood MIT; koodi litsents ei anna ärilist
õigust kaaludele, häälele, tuletistele ega genereeritud
helile.
Allikas: https://aiholics.com/sakana-ai-longtail-tts-japanese-rare-kanji/

**Fakt:** lõhe mõõtmine: umbes 230 000 kirjalikku kanji-
liitsõna LLM-jp Corpus v4 korpuses vastu 247 000 tunni
jaapani podcastide transkriptsioone; 51,1 protsenti ei
esinenud transkriptsioonides kordagi. Arvutusena umbes
117 530 sõnatüüpi. Ravi on HardToRead (HTR) andmestik:
139 000 tundi sünteetilist kõnet, 59,3 miljonit klippi,
umbes 126 000 sõna-lugemise paari. Arvutusena keskmine
klipp umbes 8,4 s ja umbes 471 klippi paari kohta.
Õpetaja sai sisendiks furigana lugemisvihje, õpilane
treeniti vihjeta.
Allikas: https://ifai.io/en/news/sakana-ai-releases-japanese-tts-model-weights

| Näitaja | Arv | Silt |
|---|---|---|
| Kirjalik sõnavara kõnes puudub | 51,1 protsenti umbes 230 000 tüübist, arvutusena umbes 117 530 | Fakt + arvutus |
| HTR sünteetika | 139 000 h, 59,3M klippi, umbes 126 000 paari | Fakt, tootja loendus |
| Puuduvate sõnade lugemine | 50,0 ainult päris kõne pealt 92,0 HTR-ga | Fakt, tootja benchmark |
| SpeechFreq-Yomi kokku | 96,6 vs Gemini 3.8 Flash TTS 94,2 | Fakt, tootja benchmark |
| Joyo Kanji Yomi | 95,6 vs Gemini 3.8 Flash TTS 94,0 | Fakt, tootja benchmark |
| Benchmarki suurus | 101 sageduskorvi x 50 paari x 3 lauset = 15 150 lauset | Fakt + arvutus |

Arvutusena on puuduvate sõnade kasu +42,0 punkti ehk 1,84x
ja Gemini vastu samal viilul 92,0 vs 77,3 ehk +14,7 punkti.
Doseerimiskatse 100 sõnaga näitas platood 512-1024 lause
juures sõna kohta (77-78 protsenti), seega umbes 600 lauset
paari kohta sihiti ainult sõnadele, mida baasmudel valesti
luges. Sõltumatut kordust ei ole ja hääle loomulikkust
autorid ise vähe testituks nimetavad.

**Teooria:** see on väikese keele õppetund otse: kirjalik ja
kõneldud sõnavara on eri jaotused ja mudel, mis treenib
ainult kõne peal, ei õpi kirjakeele saba kunagi. Eesti
vastav auk on käändevormide ja liitsõnade saba: mõõta
esiteks, mitu protsenti kirjaliku korpuse vormidest ei esine
kõnekorpuses, siis genereerida sünteetika ainult valesti
loetud vormidele. Register vajab TTS kaardile kirjaliku ja
kõneldud sõnavara kattuvuse välja.

## 3. Hover: avatud kood, aga ekraan läheb USA serverisse

**Fakt:** H Company (Pariis) avaldas 23.12 Hoveri, MIT
litsentsiga avatud koodiga Maci töölauaagendi, mille taga on
Holo4 27B arvutikasutusmudel. Kood on github.com/hcompai/hover,
rakendus Apple'i poolt notariseeritud, nõuab Apple Silicon
Maci, macOS 14+ ja H Company kontot; PC versiooni ei ole.
Vaba kasutus API platvormil kuni 31.12, arvutusena 8 päeva
pärast avaldamist. Holo4 27B kaalud on BF16/FP8/NVFP4/GGUF
vormis uurimiseks ja mitteäriliseks (CC BY-NC 4.0 kajastuse
järgi), äriline kasutus API kaudu; Holo4 35B-A3B on Apache
2.0 ja äriliseks sobiv.
Allikas: https://hcompany.ai/blog/hover

**Fakt:** iga päring saadab kasutaja sõnad, ekraanipildid ja
ekraaniteksti H Company USA serveritesse, ka siis, kui
kõnetuvastus jookseb kohapeal. Kohalik kõnemudel on 483 MB
allalaadimine ja hoiab heli Macis; alternatiivid on
ElevenLabs Scribe (15 keelt kajastuse järgi), Parakeet ja
Gradiumi API. Hover vastab vaikimisi inglise keeles,
prantsuse kõnesisend on menüüvalik; eesti keelt ei nimetata.
Tootja hoiatab ise: kaitse ei ole täielik, veebileht saab
mudelit eksitada, maksed ja pöördumatud toimingud jäta
endale. Hover ei uuenda ennast ise.
Allikas: https://aicoreupdates.com/article/hover-review-free-voice-agent-runs-your-mac-privacy-catch

| Näitaja | Arv | Silt |
|---|---|---|
| Mudel | Holo4 27B, kaalud mitteärilised, 35B-A3B Apache 2.0 | Fakt |
| OSWorld 2.0 | 61,7 vs Claude Opus 5.5 81,8, arvutusena -20,1 punkti ja 75,4 protsenti tipust | Fakt, kajastus + arvutus |
| API hind | 0,40 sisend / 0,04 vahemälu / 3,00 väljund USD 1M tokeni kohta | Fakt, kajastus |
| Kohalik kõnemudel | 483 MB, heli jääb Maci, ekraan mitte | Fakt |
| Vaba aken | kuni 31.12.2026 kontoga | Fakt |
| Platvorm | ainult Apple Silicon Mac, macOS 14+ | Fakt |

Arvutusena on väljund sisendist 7,5x kallim ja vahemälu
lugemine täpselt -90 protsenti. Avatud kood teeb andmevoo
loetavaks: saab kontrollida, mida saadetakse ja mida
ekraanipildilt peidetakse. See on erinev väide kui
"privaatne": kood on avatud, töötlemine on pilves.

**Teooria:** agendi avatuse register vajab kolme eraldi
välja: koodi litsents, kaalude litsents ja andmevoo sihtkoht
(heli, ekraan, tekst eraldi). Hoveril on need MIT,
mitteäriline ja USA server. Üks silt "open source" varjab
kõik kolm vahet.

## Kokkuvõte ja loendus

Loendusmeetod: katmata read 23.12 uudistest, iga rida üks
release või toode, skoor tootja või kajastuse oma kui
sõltumatut ei nimetata.

| Loendus | Arv |
|---|---|
| Katmata ridu | 3 |
| Uusi baasmudeleid | 0/3 (surumine, fine-tune, agent olemasoleva mudeli peal) |
| Kaalud avalikud | 3/3, aga äriliselt vabad 0/3 (oma litsents, mitteäriline, mitteäriline) |
| Sõltumatu skoor | 0/3 |
| Eesti keel nimetatud | 0/3 |

**Teooria:** kolm rida, üks ühine joon: väärtus liikus
baasmudeli ümber — surumine ja kernelid, sünteetiline
andmesaba ja agendi kood. Kõigil kolmel on kaalud või kood
väljas, aga äriline vabadus on piiratud ja sõltumatu
mõõtmine puudub. Register vajab surumise nimetajaid,
kirjaliku/kõneldud sõnavara kattuvust ja andmevoo sihtkohta
liigi kaupa.

Järjekorda: 1090-1092.
