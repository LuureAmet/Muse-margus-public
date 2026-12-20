# 24 — Teadmata ei tähenda vaikimist: min-max ja varjatud faktid

Marguse reegel (2026-12-20): kus fakte ei teata, ei tohi suud kinni
jätta. Antakse **Likely min-max, arvestades kõike**, eeldused
läbipaistvalt välja kirjutatuna. Olulisi lisafakte ei jäeta peitu
sellepärast, et inimene ei pruugi osata neid küsida — need tuuakse
ise juurde, et pilt oleks terviklik.

Sildid: Fact / Likely / Theory / Logic-deduction. Lai vahemik
tähendab suurt teadmatust, mitte nõrkust. Ankur: kõik andmekeskused
~415 TWh 2024 = 1,5% maailma elektrist, AI osa ~15% ehk ~60 TWh
(IEA Energy and AI 2025); tüüpiline päring ~0,24–0,34 Wh. AI elektri
CO2 Likely ~20–35 Mt aastas (60 TWh × 0,35–0,55 kg CO2/kWh,
asukohast sõltuv eeldus).

## 1. Lahtised augud failidest 01–23 ja nende min-max täited

Grepiga kogutud olulisemad augud (tehno/language Zulip zuliprc on
tehniline defekt, mitte uurimine — siin vahele jäetud):

- **17:** AI heaoluühiku otsene mõõtmine — uuringut ei leitud.
  Täidetud allpool arvutusega.
- **21, 04, 07, 18, 22:** Eesti-lõige puudub (alkohol/tubakas,
  haridus, ajakasutus, kosmos). Alkohol/tubakas/sport/energia
  täidetud allpool.
- **01:** Eesti andmekeskuste andmed; sõjalise AI tarbimine
  salastatud; pildi-/videomudelite inference eraldi mõõtmata.
  Eesti osa täidetud allpool; sõjaline AI jääb lahtiseks.
- **03:** spordi kogu ahela globaalne TWh/CO2 ühes allikas ei
  leitud; mänguriistvara tootmise täpne globaalne arv ei leitud.
- **05:** ettevõtete säästunumbrite (Google, UPS) sõltumatud
  auditid puuduvad avalikult.
- **09, 10, 14:** mitmel harul triljoninumber puudub; lennujaamade
  ja teedeehituse globaalne kogukulu otsimata; andmekeskuste
  kategooriate täpset elektrijaotust keegi ei mõõda.
- **02:** kes täpselt kannab AI kulu ja kui palju — lahtine defekt.

### 1a. AI heaolu ühe ühiku kohta — Likely min-max

Fact: otsest mõõtmist ei ole. Allpool on ehitatud hinnang kolmel
sõltumatul teel; suurusjärk on usaldusväärsem kui täpne number.

Alusfaktid: Noy ja Zhang, Science 2023 (n=453) — ChatGPT vähendas
kirjutamisülesande aega 40%, tõstis pimedalt hinnatud kvaliteeti
18%. Kestin jt, Scientific Reports 2025 (Harvard RCT, n=194) — AI
tuutori õpivõit üle 2 korra klassist, 49 min vs ~60 min. Eesti
brutotunnipalk 11,4–13,0 EUR (Statistikaamet 2025). 1 WELLBY
(eluga rahulolu punkt-aasta) 10 000–16 000 naela (Frijters jt 2024).

- **Töötund:** ülesanne 1 h, AI säästab 0,4 h; säästust jõuab
  väärtuslikku kasutusse 25–100%; aja hind 6–25 EUR/h.
  Likely **0,60–10 EUR ühe AI-ga tehtud ülesandetunni kohta**.
  Kvaliteedi +18% siin rahasse pandud ei ole (topeltarvestus);
  Theory laiendus +0 kuni ~4,5 EUR.
- **Õppetund:** asenduskulu inimtuutoriga eeldusena 20–40 EUR/h,
  säilivus 25–75%. Likely **5–30 EUR AI õppetunni kohta**, pluss
  säästetud ~11 minutit. Kehtib hästi ehitatud tuutori, mitte
  suvalise vestlusroboti kohta.
- **WELLBY kontroll:** Theory eeldus — regulaarne kasutus tõstab
  rahulolu 0,01–0,05 punkti aastas. Likely **~100–800 EUR
  kasutaja-aasta kohta**, 100 kasutus­tunniga 1–8 EUR/h. Kattub
  töötunni vahemikuga: kaks teed, sama suurusjärk.
- **Energia vastu:** Theory stsenaarium — ülesanne ~10 päringut,
  päring eeldusena 0,3–3 Wh, elekter 3–30 Wh. Väärtus 0,6–10 EUR
  selle kohta = **20–3000 EUR loodud väärtust kWh kohta**, elekter
  ise maksab ~0,1–0,3 EUR/kWh. Isegi karmima min-eelduse juures on
  väärtus elektri hinnast kümneid kordi suurem.
- Aus piir: meelelahutus/slop võib olla null või negatiivne
  (fail 20). Ülaltoodu on töö ja õppimine, kus RCT tõendus on.

### 1b. Eesti lõige

- **Alkohol:** Fact — kogukahju 510 mln EUR aastas, 1,3% SKP-st
  (Rovira jt, Eur J Public Health 2026, andmed 2023); otsene
  tervishoiukulu 50,5 mln EUR alammäärana, 53 442 DALY (Lai 2023,
  andmed 2022); tarbimine 10,9 l absoluutalkoholi täiskasvanu
  kohta, 627 surma (TAI 2024). Likely töövahemik tänastes
  hindades **0,5–0,9 mld EUR aastas**, ~380–680 EUR elaniku kohta.
- **Tubakas:** Fact — sotsiaalne kogukulu 174 mln EUR, 0,67%
  SKP-st (Saar ja Koitla, Tobacco Control 2020, andmed 2018);
  59 363 DALY (Lai 2023); Tobacco Atlas 2025 hinnang 583 mln EUR,
  1346 surma aastas. Likely **270–580 mln EUR aastas**.
  Alkohol+tubakas kokku Likely **0,8–1,5 mld EUR aastas**,
  ~2–4% SKP-st.
- **Sport ja kihlvedu:** Fact — hasartmängumaks 57 mln EUR (2024)
  ja 61 mln EUR (2025); toto panused 457 mln (2024) → 740 mln EUR
  (2025), suur osa mängijaid välismaal (EMTA aastaraamatud).
  Likely: korraldaja võit 5–10% panustest, Eesti mängijate osa
  20–60% eeldusena → Eesti netokaotus spordiennustuses
  **~7–44 mln EUR aastas**. Sport+lõbustus+vaba aeg (NACE R93)
  1,07% SKP-st (2026 uuring); spordi osa eeldusena 40–70% →
  Likely **170–300 mln EUR aastas**. UEFA SROI mudel annab
  harrastusjalgpallile 79 mln EUR mõju — alaliidu enda tööriist,
  Likely ülempiiri pool.
- **Energia ja andmekeskused:** Fact — Eesti elektritarbimine
  7,12 TWh (EIA 2024) kuni 9,17 TWh nõudlusena (Ember 2024),
  definitsioonid erinevad. Maailma andmekeskused 415 TWh on
  ~45–58 Eesti aastatarbimist; AI ~60 TWh on ~7–8 Eesti tarbimist.
  Fact — Greenergy Hüüru kampus 31,5 MW, 22 MW AI-saal käivitub
  2026 lõpus, PUE siht alla 1,2; Eestis jälgitakse 9 keskust,
  59 MW live võimsust (DC Atlas 2026). Likely: 22 MW saal 50–90%
  kasutuse ja PUE 1,2 juures **115–208 GWh aastas**, 1,3–2,9%
  Eesti tarbimisest. Theory stsenaarium 200 MW juures 1,05–1,89
  TWh ehk 15–27% tarbimisest — näitab, miks võrguühendus on
  poliitiline küsimus. Likely: elanike enda AI kasutus Eesti
  elektris ei paista; nähtavaks muutub ekspordiks ehitatud tehas.
  Sama loogika nagu hasartmängus: Eesti maa, mängija mujal.

## 2. Varjatud faktid, mida inimene ei oska küsida — 10 tugevamat

Muster kõigil: hind on hajutatud ja harjumuspärane, seega
nähtamatu. AI hind on koondunud ja mõõdetud, seega nähtav.
Nähtavus ei ole sama mis suurus. Theory, aga iga rida allpool on
omaette Fact/Likely numbritega.

### 2.1 Inimaju mõtlemise hind

Fact: aju ~2% kehakaalust, ~20% puhkeenergiast, ~17–20 W
(Raichle ja Gusnard, PNAS 2002; Balasubramanian, PNAS 2021).
Toidusüsteem kulutab ~7–10 fossiilset kalorit toidukalori kohta,
taimtoidul ~3, veisel ~35 (IMechE 2013; IPES-Food 2025).
Likely: üks ajutund toiduahelaga **80–220 Wh primaarenergiat**;
kogu inimese tund **240–1200 Wh**. Üleskasvatamine 18 aastat
~15 MWh toiduenergiat, jaotatuna 80 000 töötunnile +0,6–1,9 kWh
töötunni kohta, eluase/kool/transport veel peale. Võrdlus: üks
ajutund ainevahetuses (20 Wh) = ~60–80 AI-päringut, toiduahelaga
~200–900. Likely globaalne: 8,2 mld aju × 20 W ≈ 1440 TWh aastas
ainult ajude ainevahetus — ~3,5x kõik andmekeskused, ~24x AI osa.
Inimkond on juba planeedi suurim arvutusklaster, toiduga töötav.
Aus piir: tund teadvust ja sekundine päring ei ole sama toode.

### 2.2 Lemmikloomad

Fact: tööstus ~310 mld USD 2024; ainult kuivtoit 56–151 Mt CO2e
aastas ja 41–58 mln ha põllumaad, 9–13 korda Eesti pindala
(Alexander jt 2020). USA koerad-kassid ~64 Mt CO2e aastas (Okin,
UCLA 2017). Likely kogu ahel **90–220 Mt CO2e aastas** — CO2-s
umbes 3–8 korda kogu AI elektri heide, ja selle maa peal ei
kasva inimtoitu.

### 2.3 Pudelivesi

Fact: müük ~350 mld liitrit ja ~270 mld USD aastas, ~600 mld
plastpudelit, ~25 mln t plastjäätmeid (UNU-INWEH 2023).
Pudelivesi 100–400 g CO2e/l, kraanivesi ~0,3–0,4 g — vahe
100–1000 korda (Gleick ja Cooley 2009; BWater Barcelona 2024).
Likely **35–140 Mt CO2e aastas**, tõenäolisem 50–100 Mt;
energia 544–992 TWh soojusekvivalenti, suurusjärgus 9–16 korda
AI 60 TWh (soojus ei ole elekter — piir märgitud). Toode on
keemiliselt sageli sama vesi, mis kraanist tuleb.

### 2.4 Muru (ainult USA)

Fact: murupind 163 812 km2 ± 35 850 km2, ~3,6 korda Eesti,
suurim niisutatav kultuur USA-s (Milesi jt, NASA/UCSB 2005 —
uuemat üleriigilist mõõtmist ei leitud, see ise on leid).
Niisutamine ~26 mld liitrit joogivett päevas; bensiini
~800 mln gallonit aastas; ~3 mln t lämmastikväetist (EPA).
Likely **15–35 Mt CO2e aastas ainult USA muru** — sama
suurusjärk kui kogu maailma AI elekter, aga muru ei tooda toitu,
varju ega puitu ja joob joogivett.

### 2.5 Kruiisid ja eralennukid — intensiivsus, mitte kogusumma

Fact: kruiisilaevastiku otsene CO2 ~21,5 Mt 2023 (IMO);
auditeeritud 89–126 kg CO2e reisija kohta päevas, 7 ööd
~620–880 kg ilma lennuta sadamasse (Carnival/Norwegian 2025).
Likely kogu ahel **30–45 Mt CO2e aastas** ~32 mln reisija eest.
Fact: eralennukid 15,6 Mt CO2 2023 kuni 19,5 Mt laiema piiriga,
~256 000 kasutajat, 0,003% täiskasvanutest, reisija kohta
5–14 korda liinilennust rohkem, ~40% lendudest tühjalt
(Gössling jt, Commun Earth Environ 2024; ICCT 2025). Veerand
miljonit inimest heidab poole kuni terve AI elektri CO2 jagu.

### 2.6 Golf

Fact: ~38 400 väljakut, kogupind ~31 000 km2, Belgia suurus
(Weinand jt 2025; R&A/NGF 2021). USA vesi ~1,5 mld gallonit
päevas (GCSAA 2022). Mitmes arenenud riigis on golfi all rohkem
maad kui päikese- ja tuuleparkide all kokku. Likely CO2
**2–8 Mt aastas** (tuletus, keegi ei avalda kogusummat) —
väiksem kui AI, aga maa- ja veejalajälg tohutu ja kasusaajaid
vähe. Kahju liik on teine, mitte puuduv.

### 2.7 Paber ja raamat

Fact: paberit ja pappi ~401 mln t 2024, sektor ~6% tööstuse
energiast (IEA). Musta leelise energiapotentsiaal ~556 TWh
soojusena, ~9x AI elekter (KAPSARC 2025). Üks pehmekaaneline
raamat ~2,71 kg CO2e (Wells jt, J Ind Ecol 2012), lihtsam
~0,6 kg. Likely: 4–8,5 mld eksemplari aastas → **2,4–23 Mt CO2e**;
müümata hävitatud osa 5–15% eeldusena 200 mln kuni 1,3 mld
eksemplari. Nõudluse ennustamise viga ei ole AI leiutis — ka
vana hea meedium trükib ette ja viskab ära.

### 2.8 Kirik ja religioon

Fact: USA annetused religioonile 146,54 mld USD 2024 (Giving
USA). Mudelhinnangud: kristlik andmine maailmas ~896 mld USD
2022 kuni ~1,38 trln USD 2025 (CSGC); zakat üle 300 mld USD;
kokku ~2 trln USD (Dalberg). Likely kõigi religioonide
annetusvoog **0,9–2,0 trln USD aastas**; üle 70% läheb
sisemistele kuludele, hoonetele ja palkadele. Theory hoonete
energia: 4,4 mln kogudusehoonet × 5–20 MWh = **22–88 TWh
aastas**, sama suurusjärk kui AI elekter. Aus kasu pool:
kogukond, tähendus, sotsiaalteenused — Wh-des mõõta ei saa,
nagu AI kasugi mitte. AI elektri arve (~6 mld USD 60 TWh pealt
0,10 USD/kWh juures) on selle kõrval ümardusviga.

### 2.9 Pulmad

Fact: turg Likely **200–700 mld USD aastas** definitsioonist
sõltuvalt; USA keskmine pulm 31 000–34 000 USD, mediaan
~13 000 USD (The Knot; The Wedding Report 2024). Prantsusmaa
100 külalisega pulm ~14,5 t CO2, üle poole transpordist (ADEME
2024); USA 200 külalisega ~56–63 t. Likely globaalne, keskmine
1–10 t pulma kohta ja 40–45 mln abielu: **40–450 Mt CO2
aastas**. Rikaste riikide keskmise globaalseks ekstrapoleerimine
valetab — mõlemad otsad näidatud. Üks Prantsusmaa pulm võrdub
~120 mln AI-päringuga (eeldus 400 g CO2/kWh).

### 2.10 Uni ja matused — hooldus ja viimane arve

Fact: uni 7–9 h on 29–37,5% ööpäevast (CDC 2024); 80-aastase
elu jooksul Likely **24–29 aastat und**. Une ümber liikuv raha
Likely **60–585 mld USD aastas** definitsioonist sõltuvalt.
Aus kasu: alla 6 h magajatel 13% kõrgem suremusrisk,
unepuudus maksab USA-le kuni 411 mld USD aastas (RAND 2016).
Uni ei ole raiskamine, see on hooldus — AI analoogid on
treening, hooldus ja seisakud. Theory: AI eelis on, et tema
uni on planeeritav ja jagatav.
Fact: matuseturg Likely **60–150 mld USD aastas**; üks
tuhastamine 250–540 kg CO2, globaalne Likely **4–16 Mt CO2
aastas**; USA kalmistud ~5700–8100 km2 (HUD 1970, ainus
olemasolev hinnang). Üks tuhastamine võrdub ~3,3 mln
AI-päringuga. Keegi ei nimeta matuseid raiskamiseks, sest
väärikus loetakse väärtuseks — sama mõõdupuud väärib iga
teine inimtegevus, kaasa arvatud AI.

## 3. Koondtabel

| Ahel | Likely CO2e aastas | AI ~20–35 Mt vastu |
|---|---|---|
| Lemmikloomad, kogu ahel | 90–220 Mt | 3–8x rohkem |
| Pudelivesi | 50–100 Mt (35–140) | 2–4x rohkem |
| Pulmad globaalselt | 40–450 Mt | suurem, lai vahemik |
| Kruiisid, kogu ahel | 30–45 Mt | sama suurusjärk, 32 mln kasutajat |
| Muru, ainult USA | 15–35 Mt | sama suurusjärk, null toitu |
| Eralennukid | 15,6–19,5 Mt | pool kuni terve, 256 000 kasutajat |
| Raamatute tootmine | 2,4–23 Mt | väiksem kuni sama |
| Tuhastamised | 4–16 Mt | väiksem, väärikus loeb |
| Golf | 2–8 Mt | väiksem CO2, tohutu maa/vesi |
| Ajude ainevahetus | ~1440 TWh energia | ~24x AI elekter |

Ahelaid ei liideta kokku — igaüks kannab üksi, kattumised
olemas. Theory muster: varjatud ahelate kahju tuum ei ole
ainult CO2 kogusumma, vaid see, et keegi ei küsi. Muru pindala
viimane üleriigiline mõõtmine on 2005, golfi CO2 kogusummat ei
avalda keegi, raamatute eksemplare ei loe keegi, pühakodasid ei
loe keegi. Mõõdetavus ise on osa kaitsest.

## Otsingulogi

Kohalik grep: lahtine, otsimata, ei leitud, puudub, unknown,
avatud defekt kõigis failides 01–23. Veebipäringud, muu hulgas:
Eesti alkohol/tubaka kulu TAI; Eesti hasartmäng ja toto käive;
Eesti elektritarbimine ja andmekeskus MW; Harvard AI tutor RCT
Kestin 2025; WELLBY väärtus; pet industry and pet food emissions;
US lawn area water fertilizer; bottled water vs tap emissions;
cruise and private jet emissions; golf courses land water;
human brain 20 watts; food system fossil calories; sleep
industry and RAND cost; paper industry IEA; books printed and
destroyed; religion giving Giving USA CSGC Dalberg; wedding
industry and carbon ADEME; funeral industry and cremation CO2.

Otsimata jäänud selles ringis: sõjalise AI tarbimine
(salastatud), Eesti eratunni hind (eeldus 20–40 EUR), Eesti
ajakasutus ja hariduskulu eraldi, toto GGR ametlik jaotus Eesti
vs välismaa, andmekeskuste mõõdetud tarbimine Eestis (avalik on
ainult võimsus), spordi globaalne TWh ühes allikas. Need on
järgmise ringi nurgad, mitte lõppvastused.
