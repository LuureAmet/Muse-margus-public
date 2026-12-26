# Pakk 166 — QVAC Grid: SGLangi C++ port oma riistvara peale

Kuupäev: 2026-12-19 00:27 EET. Teema: järjekorra ülemine 13 (uued
huvitava omadusega mudelid ja kasutused uudistest). Uudiste kontroll:
19.12 öösel uut lipulaeva ei ilmunud; 18.12 ilmus katmata
infrastruktuuri release — Tetheri QVAC Grid. See ei ole mudel, vaid
mootor mudelite serveerimiseks, ja kuulub atlase sarnaste
tehnoloogiate ning juurdepääsu perspektiivi: kes kontrollib
riistvara, kontrollib mudelit.

## 1. Kaart

| Väli | QVAC Grid |
|---|---|
| Firma/labor | Tether AI Research (Tether Data QVAC üksus; USDT stablecoini firma) |
| Riik | avaldamata teates; QVAC on Tether Data algatus |
| Release | 18.12.2026, repo loodud 17.12.2026 18:14 UTC |
| Tüüp | inferentsimootor, mitte mudel; OpenAI-ühilduv API |
| Arhitektuur | SGLangi C++20/LibTorch port: scheduler, mälupool, prefix cache ja speculative decoding ümber kirjutatud, Python serveerimisprotsessis puudub |
| Parameetrid | ei kohaldu; serveerib teiste laborite mudeleid |
| Kontekst | mudeli oma; DeepSeek V4.1 Flash vaikimisi 1 048 576 tokenit |
| Juurdepääs/litsents | Apache 2.0, avalik repo tetherto/qvac-grid; kaalud kasutaja enda |
| Äpid/kasutused | sihtrühm VKE-d, koolid, haiglad, advokaadibürood, family office'id oma GPU-de peal |
| Huvitav omadus | väljund peab jääma SGLangiga identseks; aeglasem muudatus merge'i ei saa |
| Päritolu | SGLangi port + eelkompileeritud kernelid, fused kernelid, mudeli/GPU kaupa mõõdetud vaikimisi seaded |
| Staatus | elus; repo seis 18.12 22:28 UTC: 1 commit, 0 release'i, 0 tagi, 60 star'i, 4 fork'i |
| Silt | Fakt (kiirusarvud tootja mõõtmised) |

**Fakt:** QVAC ökosüsteemil on nüüd kaks mootorit: Fabric telefonidele,
sülearvutitele ja lauaarvutitele ning Grid pühendatud GPU-serveritele
(1–8 GPU-d), olgu oma või renditud täisjuurdepääsuga pilvenoodid.
Confidential computing esimeses release'is sees ei ole: Grid ise
midagi ei krüpteeri, B300 peal on seda testitud ja tugi on arenduses.

## 2. Toe loendus: 5 mudelit, 3 laborit, kõik Hiina

Loendusmeetod: repo README toetatud mudelite tabeli read
18.12.2026 seisuga. Tabelis on 9 rida (mudel × GPU kombinatsioonid),
5 unikaalset mudelit ja 4 GPU tüüpi (H100, B300, RTX 5090, DGX Spark).

| Mudel | Labor | GPU | GPU-sid serveris |
|---|---|---|---|
| DeepSeek V4.1 Flash | DeepSeek | H100 / B300 | 8 / 4 või 8 |
| GLM-5.3-Flash | Zhipu (GLM) | H100 / B300 | 4 või 8 |
| GLM-5.3 | Zhipu (GLM) | B300 | 8 |
| Qwen3.8-Flash-Next | Alibaba (Qwen) | H100 | 2 |
| Qwen3.8-27B | Alibaba (Qwen) | H100 / RTX 5090 / DGX Spark | 1 / 1–2 / 1 |

**Fakt:** pressiteade nimetab 4 mudelit, README tabel 5 — Qwen3.8-27B
on repos sees, aga teates ja tootja lehel puudub. Kõik 5 mudelit on
kolmest Hiina laborist; Euroopa ega Eesti mudelit (Mistral 5,
EuroLLM, EstLLM) toetatud nimekirjas ei ole. Ainuke ühe GPU mudel on
Qwen3.8-27B, ülejäänud vajavad 2–8 GPU-d.

**Teooria:** oma riistvara suveräänsus ja mudeli päritolu on eri
kihid. Grid lahendab esimese (andmed ei lahku oma masinast), aga
teine jääb Hiina avatud kaalude peale — sama muster nagu pakis 161
Noetra puhul vastupidi: seal lukustas riik kaalud, siin lukustab
mootori toe nimekiri, milliseid mudeleid oma masinas üldse käitada
saab. Registri mootoririda vajab toe nimekirja laborite ja riikide
kaupa, mitte ainult kiirust.

## 3. Kiirus: tootja mõõtmine, meetod avaldatud

**Fakt:** mõõtmine detsember 2026, DeepSeek-V4.1-Flash-1214, iga
kasutaja üks 16K või 64K prompt ShareGPT pealt ja 1024 tokeni vastus,
kõik alustavad korraga; võrdlus vLLM 0.35.0 ja SGLang. Speculative
decoding oli kõigil kolmel sama DSpark pea. Prefix caching ja
confidential computing olid väljas.

| Seadistus | QVAC Grid | vLLM | SGLang |
|---|---|---|---|
| 8× H100, 64 kasutajat, 16K | 7568 tok/s | 6082 | 5463 |
| 8× B300, 64 kasutajat, 16K | 14 672 tok/s | 13 675 | 8748 |
| 8× B300, 1 kasutaja, 16K | 509 tok/s | 270 | 195 |
| 8× H100, 64 kasutajat, 64K | 4636 tok/s | avaldamata tekstis | 2307 |
| 8× B300, 64 kasutajat, 64K | 10 496 tok/s | avaldamata tekstis | 3320 |

Arvutusena: 64 kasutaja juures on Grid H100 peal 24,4% ja B300 peal
7,3% vLLM-ist kiirem; ühe kasutaja B300 vahe on 1,89 korda vLLM ja
2,61 korda SGLang. Kui GPU-tunni hind on fikseeritud, tähendab 24,4%
läbilaske kasvu arvutusena 19,6% odavamat väljundtokenit ja 7,3%
kasvu 6,8% odavamat — aga ainult siis, kui masin on täis koormatud;
ühe kasutaja režiimis ostab kiirus viivitust, mitte hinda.

**Fakt:** pealkiri ütleb "kiireim igal koormusel", meetodileht ütleb
täpsemalt: genereerimiskiiruses võitis Grid 15 testi 16-st; üks
kaotus on 1 kasutaja 64K promptiga H100 peal, 268 vastu vLLM 274
tok/s (arvutusena -2,2%). Pressiteade nimetab võrdlusversiooniks
SGLang 1.0.0, meetodileht SGLang nightly 51d9f3de (08.12) — kaks
eri versiooninime sama mõõtmise kohta.

**Fakt:** kaks definitsiooni, mis arvu liigutavad. Genereerimiskiirus
on iga kasutaja esimese tokeni järgse määra summa, mitte seina kella
koguläbilase. Prompti töötlemise kiirus on prompti tokenid jagatud
ajaga kuni viimase kasutaja esimese tokenini, järjekorra ooteaeg
sees. Prompti lugemises oli Grid kiireim kõigis 16 testis; suurim
vahe 8 kasutajat B300 peal: 418 700 vastu vLLM 172 444 tok/s
(arvutusena 2,43 korda).

## 4. Mälu on teine võit

**Fakt:** H100 peal anti kõigile mootoritele sama KV-vahemälu maht
39,28 miljonit tokenit 8 GPU peale; kõige koormatuma GPU tipp:
Grid 66,4 GiB, vLLM 75,4 GiB, SGLang 77,0–78,2 GiB. Arvutusena
9,0 GiB ehk 11,9% vähem kui vLLM. Vabanenud ruumi saab KV-vahemälule:
Gridi vaikimisi pool H100 peal umbes 90 miljonit tokenit
(arvutusena 2,29 korda mõõtmise pool), tootja sõnul 90 kasutajat
täis 1M kontekstiga. B300 mäluarvud ei ole otse võrreldavad, sest
iga mootor jooksis oma mäluseadetega ja SGLangi arv on eraldi
jooksust ilma tokeni ülempiirita — meetodileht ütleb seda ise.

**Teooria:** mootori konkurents liigub kahes suunas korraga: vähem
CPU ootamist GPU sammude vahel (C++ scheduler) ja vähem mälu
mootorile endale (jagatud embedding/LM head mustandile). Mõlemad
ostavad sama asja — rohkem samaaegseid kasutajaid sama riistvara
peal. Sõltumatut kordust 19.12 seisuga ei ole; kõik arvud on
tootja omad, aga meetod, versioonid ja üks kaotus on avaldatud,
mis on rohkem kui enamikul detsembri kaartidel.

## 5. Eesti nurk

**Fakt:** Eesti nurk on tühi kahes kohas: toetatud mudelite seas
eesti ega Euroopa mudelit ei ole ja mõõtmine on inglise ShareGPT
promptidel. Aga kasutusvorm sobib Eesti avalikule sektorile
otseselt: Bürokrati mudelikiht (pakk 112) jookseb Azure tenantis
nimetu mudeliga, UK MoD hange (pakk 113) nõuab lahtiühendamise
testi. Grid on kolmas vorm: avatud mootor, oma GPU, OpenAI-ühilduv
API, aga mudelite nimekiri on Hiina oma ja riistvara on NVIDIA
H100/B300 klass, mitte tavaline server.

**Tõenäoline:** Eesti jaoks otsustab toe laienemine: kui Grid toetab
Mistral 5 või EuroLLM perekonda, saab Euroopa mudelit oma masinas
serveerida ilma ühegi pilveoperaatorita; kuni sinnamaani on
suveräänsus poolik — masin oma, mudel võõras.

## 6. Järjekorda lisatud

578. QVAC Gridi sõltumatu kordus: sama DeepSeek V4.1 Flash 8× H100,
Grid vastu vLLM 0.35.0 ja SGLang nightly, seina kella läbilase
kõrval tootja summadefinitsioonile (pakist 166).
579. Gridi toe laienemine: Mistral 5, EuroLLM või EstLLM perekonna
ilmumine toetatud nimekirja ja RTX 5090/DGX Spark mõõtmised
Qwen3.8-27B peal (pakist 166).
580. Mootorite register oma klassina: vLLM, SGLang, QVAC Grid,
llama.cpp, TensorRT-LLM toe nimekirja, litsentsi, serveerimiskeele
ja pensioni järgi; SGLang 1.0.0 vastu nightly versiooninime
lahknevus (pakist 166).

## Allikad

- Tetheri pressiteade 18.12.2026:
  https://tether.io/news/tether-introduces-qvac-grid-the-fastest-inference-engine-for-on-prem-ai/
- QVAC Gridi tootjaleht:
  https://qvac.tether.io/blog/introducing-qvac-grid
- Meetod ja kõik tulemused:
  https://qvac.tether.io/blog/qvac-grid-under-the-hood
- Repo (Apache 2.0, toetatud mudelite tabel):
  https://github.com/tetherto/qvac-grid
