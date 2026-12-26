# Pakk 241 — ZDTaichu5.1-4B ja OpenAI sisemine matemaatikamudel: väljund väljas, parim artefakt kinni

Kuupäev: 2026-12-21 07:57 EET. Järjekorra teema 13 (uued huvitava
omadusega mudelid uudistest). Kaks 19.–21.12 release'i, mida pakid
140–240 ei kata, ja mõlemal on sama kuju: avalik osa on kontrollitav,
aga kõige tugevam väide toetub artefaktile, mida välja ei anta.
Sildid: Fakt / Tõenäoline / Teooria.

## Kaardid

| Väli | ZDTaichu5.1-4B | OpenAI sisemine matemaatikamudel (family 386) |
|---|---|---|
| Tegija / riik | Zidong Taichu (TaichuAI), Hiina | OpenAI, USA |
| Release | 2026-12-21 02:00 UTC (HF kaart) | käsikirjad 2026-12-19, repo merge 2026-12-20 01:14 UTC |
| Tüüp | multimodaalne roboti keelemudel | nimetu sisemine reasoning-mudel, ainult väljund |
| Baas | Qwen3.5-4B keeledakooder + NVIDIA C-RADIOv4-H nägemisencoder | avaldamata |
| Parameetrid | 4B klass, pakend umbes 5,65B BF16 (HF metaandmed) | avaldamata |
| Kontekst | kuni 256K tokenit | avaldamata |
| Juurdepääs / litsents | kaalud HF-is ilma väravata; oma litsentsi kaardil ei ole, kehtivad Qweni Apache-2.0 ja NVIDIA Open Model License | mudel kinni, käsikirjad ja Lean formaliseering avalikud GitHubis `openai/math` |
| Äpid / kasutus | PyRUA harness: kutsub VLA oskusi või juhib otse roboti otsaefektorit Pythoni koodiga | avatud uurimisprobleemide hindamine, keskmiselt 3 h ChatGPT Pro mõtlemisarvutust tulemuse kohta umbes 4000 probleemi peal (repo README) |
| Huvitav omadus | üks kaalukomplekt kahes juhtimisrežiimis | 2569 lehekülge käsikirju koos masinkontrollitava Lean tõestusega |
| Kinni hoitud osa | RoboDojo spetsialisti checkpoint (parim skoor) | mudel ise, nimi, eelarve |
| Eesti keel | nimetamata | nimetamata |
| Staatus | elus, värske | väide kontrollimata, Clay nimekirjas BSD endiselt lahendamata |

Allikad: https://huggingface.co/TaichuAI/ZDTaichu5.1-4B (loetud
2026-12-21), https://alfw.ai/article/zdtaichu-51-4b-embodied-one-suite-win/
ja https://neuralbrew.ai/en/articles/2026/12/openai-birch-swinnerton-dyer-manuscripts-lean-unverified/
(mõlemad loetud 2026-12-21; OpenAI osa algallikad on `openai/math`
history.md, README ja lean/docs/386.md, millele artikkel viitab).

## 1. ZDTaichu5.1-4B: võit ühes lahtris, parim number väljaspool allalaadimist

**Fakt:** kaart raporteerib kolm manipuleerimiskomplekti kahes režiimis.
VLA tööriistadega jääb 4B mudel GPT-6 Astrale alla kõigis kolmes:
LIBERO-PRO 85,00 vs 88,00, RoboTwin 2.0 64,00 vs 66,80, RoboCasa365
46,80 vs 56,40 protsenti. Otsese otsaefektori juhtimisega pöörab üks
lahter: LIBERO-PRO 83,10 vs 82,00. Ülejäänud kaks lahtrit samas režiimis
on kaugel: RoboTwin 41,60 vs 66,40 ja RoboCasa365 14,80 vs 36,40.
Kõik arvud tootja enda simulatsioonimõõtmised; pärisroboti skriptid on
kaardil "tulemas".

**Fakt:** neljas komplekt RoboDojo kannab release'i vaiksemat rida.
Allalaetav checkpoint saab 25,28 lõpetamisskoori ja 17,62 protsenti
edu. Projekti leht raporteerib 4B spetsialisti 38,77 ja 34,17
protsenti, ja kaart ütleb otse: spetsialisti kaale ei avata. Vahe
arvutusena 13,49 skooripunkti ja 16,55 protsendipunkti, edu suhe
arvutusena 1,94 korda. Avatud on RoboDojo SFT trajektoorid ja
hindamisharness, mitte checkpoint, mis numbri tegi.

**Fakt:** avatud stäkk on siiski lai: SFT ja online RL torud, nelja
komplekti hindamisharnessid, RUA-SFT 24 607 trajektoori ja RUA-RL
11 891 kirjet. Üldine nägemine 14 benchmarki keskmine 71,06 tootja
tabelis, baas Qwen3.5-4B 62,13 vastu. Video sisend on kahe kaadri
kodeering. Litsentsi rida on ahel, mitte üks silt: oma litsentsi ei
ole, kehtivad kahe ülemise komponendi tingimused.

**Teooria:** see on paki 240 peegelpilt. Seal oli kaal väljas ja
käivitusriistvara kitsas. Siin on kaal ja harness väljas, aga parim
checkpoint kinni — kontrollida saab nõrgemat mudelit, mitte väidet.
Register vajab välja "parima raporteeritud skoori checkpointi
saadavus" eraldi kaalude saadavusest.

## 2. Family 386: 2569 lehekülge, Lean sees, mudel nimetu

**Fakt:** `openai/math` sai 19.12 neli käsikirja (family 386), mis
väidavad: BSD rank-võrdsus iga elliptilise kõvera kohta ratsionaal-
arvude kohal (896 lk, juhtkoefitsient üldiselt määramata), Tate–
Shafarevich rühmade lõplikkus (606 lk), Riemanni hüpotees elliptiliste
kõverate ja nende sümmeetriliste astmete kohta (988 lk) ja Tate
hüpotees positiivses karakteristikas (79 lk), millest tuletatakse täis
BSD valem globaalsete funktsiooniväljade kohal. Lehekülgede summa
arvutusena 2569. Blogipostitust ei olnud; Sam Altman jagas 20.12
alphaXiv kaudu. OpenAI nimetab tekste tooreks uurimisandmeks, mitte
retsenseeritud paberiteks, ja jätab kehtivuse matemaatikakogukonnale.

**Fakt:** Lean 4 formaliseering katab väidetest osa: BSD rank-võrdsus,
Sha lõplikkus ja funktsiooniväljade täisvalem on kaetud; Riemanni
hüpotees on osaline (kõrgemad sümmeetrilised astmed väljas) ja Tate
osaline (mõõde kuni 2 lõplike väljade kohal). Loendusmeetod: artikli
tabeli 5 rida, täielikult kaetud 3/5, osaliselt 2/5. Kaks kontrolli on
tegemata: sõltumatu Comparator buildi kordus ja formaliseeritud väite
definitsioonide audit (kas Lean väide on sama mis Clay väide).
Repo ajalugu kannab ka vastunäidet: 07.10.2026 võeti kolm Hodge
käsikirja märgivea pärast tagasi ja 14 muud parandati samal päeval.

**Fakt:** mudelit ei nimetata, eelarvet family 386 kohta ei öelda.
README üldine meetod: avaldamata sisemine mudel, fikseeritud protseduur,
keskmiselt 3 h ChatGPT Pro mõtlemisarvutust tulemuse kohta umbes 4000
probleemi peal. See on paki 27 sisemiste mudelite klassi uus aste:
mudel ei ole toode ega API, tema ainus avalik jälg on väljund koos
kontrolliartefaktiga.

**Teooria:** Lean muudab väite kuju. 896 lehekülge proosat ei kontrolli
keegi rida-realt, aga Comparator väljakutse on üks build ja üks
definitsioonide audit. Kui sõltumatu build õnnestub ja väide vastab
Clay sõnastusele, on see esimene masinkontrollitav Millennium-väide;
kuni definitsioonide auditit ei ole, tõestab Lean ainult seda, et
tuletus järgib antud definitsioone. Register vajab sisemise mudeli
väljadele (pakk 96) juurde väljundi kontrolliartefakti liiki ja
katvuse osa.

## 3. Loendus ja järjekord

Loendusmeetod: 2 katmata 19.–21.12 release'i uudiste kontrollist
(ülejäänud 20.–21.12 lipulaevad pakkides 140–240). Kaalud väljas 1/2,
parim raporteeritud artefakt kinni 2/2, sõltumatu kontroll 0/2,
eesti keel nimetatud 0/2, oma üks litsents 0/2 (üks ahel, üks
avalik väljund ilma mudelita).

Järjekorda: 807 ZDTaichu spetsialisti kaalude ilmumine ja pärisroboti
skriptid; 808 family 386 sõltumatu Lean build ja definitsioonide
audit, Clay seis; 809 IBM Granite Docling V2 2B kaart algallikast
(21.12 uudis, ametlik allikas veel puudu).
