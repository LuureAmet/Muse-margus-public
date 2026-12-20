# Ennustused ja efektiivsuskõverad — miks kulud ei tõuse eksponentsiaalselt nagu graafikud ütlevad

2026-12-20, rapid research haru 13, Marguse korraldusel.
Sildid: Fact / Likely / Theory. Põhimõte: eksponentsiaalne
graafik on peaaegu alati S-kõvera algus, mis on valesti
sirgeks tõmmatud. Tehnoloogia ei kasva lõpmatuseni samal
rajal — ta asendub, küllastub või muutub uuel astmel
efektiivsemaks. AI enda puhul lisandub midagi uut: AI
optimeerib ise oma aju ja riistvara.

## 1. Ajaloolised eksponentsiaalsed eksimused

- **Fact, aus parandus:** kuulus "1894 Londoni sõnnikukriis"
  (Times ennustas 50 aastaga 9 jalga sõnnikut tänavatel) on
  linnamüüt — Times ise lükkas viite 2018 ümber, sellist
  artiklit ei leitud. Hobused ja sõnnik olid päris (~200 000
  hobust Londonis 1893, ~2,1 mln tonni sõnnikut aastas), aga
  tsitaat on hilisem leiutis. Õppetund kehtib ikkagi ja on
  tugevam ausana: probleem kadus, sest hobune asendus auto,
  bussi ja elektritrammiga — mitte sellepärast, et sõnnikut
  oleks paremini koristatud.
  https://en.wikipedia.org/wiki/Great_Horse_Manure_Crisis_of_1894
- **Fact:** Jevons 1865, The Coal Question: aurumasina
  efektiivsus kasvas üle 10x, Briti söetarbimine kasvas
  ikkagi (65 mln tonni 1854 → 287 mln 1913). See on reboundi
  algallikas, vt §6 — aus vastupool, mitte mugav näide.
  https://lab.corentinbel.com/rebound/
- **Fact:** 1999 Huber ja Mills (Forbes): internet võtab juba
  ~8% USA elektrist, arvutid kokku ~13%, tee 30–50% poole
  10–20 aastaga; "1 nael sütt 2 megabaidi kohta". Koomey
  Lawrence Berkeley laborist mõõtis alt üles: internet alla
  1%, kogu kontori/telekom/võrgutehnika ~3% — umbes 8x
  ülehinnang. Andmeliikluse "kahekordistub iga 100 päevaga"
  oli tegelikult kahekordistumine aastas.
  https://www.gaiergy.com/research/two-electricity-demand-panics/index.html
  https://www.gongwer-oh.com/public/KoomeyOHMAtalk20260827-v5.pdf
- **Fact:** USA andmekeskuste elekter kasvas 2005–2010 ainult
  ~36%, ennustatud kahekordistumise asemel — virtualiseerimine,
  parem riistvara ja kriis sulgesid lõhe. Efektiivsus jooksis
  nõudlusest ette.
  https://www.gaiergy.com/research/two-electricity-demand-panics/index.html
- **Logic-deduction:** sama muster kordub: praegune kasv
  tõmmatakse sirgeks, efektiivsus ja asendus jäetakse
  graafikult välja, saadakse katastroof. Mõnikord on katastroof
  päris (kliima), aga mehhanism tuleb tõestada, mitte
  ekstrapoleerida.

## 2. Wrighti seadus ja õppimiskõverad

- **Fact:** Wrighti seadus (1936, lennukitehas): iga kord, kui
  kumulatiivne toodang kahekordistub, langeb ühiku kulu
  kindla protsendi võrra. Kulu on toodangu, mitte kalendri
  funktsioon.
- **Fact:** päikesepaneel ~101 USD/W 1976 → ~0,11 USD/W 2024,
  üle 99,9% langus; Swansoni seadus ~20–23% iga
  kahekordistumise kohta. Päikeseelektri hind −89% 2010–2025
  (IRENA, fail 11).
  https://www.backfromthefuture.nl/en/insights/exponential-growth/
- **Fact:** liitiumaku pakid 1474 USD/kWh 2010 → 108 USD/kWh
  2025, −93% (BloombergNEF).
  https://www.backfromthefuture.nl/en/insights/exponential-growth/
- **Fact:** genoomi sekveneerimine ~95 mln USD 2001 → ~525 USD
  2022, viis suurusjärku; pärast 2008 langes kiiremini kui
  Moore'i seadus, sest meetod ise vahetus.
  https://www.backfromthefuture.nl/en/insights/exponential-growth/
- **Fact:** valge LED: parim efektiivsus 5,8% 2003 → 38,8%
  2020, tootmiskulu −95,5%; tänased tipud 220 lm/W vs
  hõõglambi 18 lm/W. Haitzi seadus: hind 10x alla iga
  kümnendiga — pidas.
  https://www.nature.com/articles/s41560-025-01757-1
- **Fact, aus piir:** õppimiskõver ei ole loodusseadus.
  Tuuleenergia USA-s näitab peaaegu null-õppimist samal
  perioodil; tuumaenergia on läinud kallimaks (negatiivne
  õppimine). Kõver töötab seal, kus toodetakse massiliselt
  ja standardiseeritult — AI riistvara ja mudelid on täpselt
  sellised, ehitus ja load ei ole.
  https://research.kilambi.com/papers/learning-time-and-scarcity.pdf

## 3. Koomey seadus — arvutus kWh kohta

- **Fact:** arvutuste arv džauli kohta kahekordistus iga
  ~1,57 aastaga 1946–2009 — 100x efektiivsust kümnendiga,
  pool sajandit stabiilselt.
- **Fact, aus aeglustumine:** pärast 2000 aeglustus
  kahekordistumine ~2,6 aastani (Dennardi skaleerimise lõpp
  ~2005); superarvutitel 2008–2023 mõõdetud 2,29 aastat.
  Efektiivsus kasvab endiselt eksponentsiaalselt, aga
  aeglasemalt, ja järjest rohkem spetsialiseeritud
  riistvarast, mitte üldisest skaleerimisest.
  https://en.wikipedia.org/wiki/Koomey's_law
  https://link.springer.com/article/10.1007/s10586-024-04767-y
- **Theory:** Landaueri piir (füüsikaline alampiir) jõutaks
  praegusel tempos umbes 2060–2080. Praktiline sein tuleb
  enne. Aga see tähendab veel ~35–55 aastat kõverat —
  kogu AI-debati ajahorisont mahub selle sisse mitmekordselt.

## 4. AI enda kõverad — kiiremad kui kõik eelnev

- **Fact:** fikseeritud võimekuse hind langeb ~13x aastas
  alates 2023 (Epoch AI, sept 2026; ~47% kvartalis).
  Võrdluseks: DNA sekveneerimine 1,84x/a, arvutus 1,51x/a,
  akud 1,16x/a. AI on ajaloo kiireim õppimiskõver.
  https://safeguard.sh/resources/blog/is-ai-getting-cheaper-cost-per-token-trends-and-caveats
- **Fact:** GPT-3.5 tase 20 USD → 0,07 USD miljoni tokeni
  kohta nov 2022 – okt 2024, 280x (Stanford AI Index 2025).
  GPT-4 taseme hind 37,50 → 0,18 USD (fail 01).
- **Fact:** sama MMLU lävi: PaLM 540B parameetrit 2022 →
  Phi-3-mini 3,8B 2024, 142x väiksem mudel, mahub telefoni.
  https://www.roboticmagazine.com/software-ai/ai-efficiency-improvements-since-chatgpt
- **Likely:** puhas algoritmiline efektiivsus (riistvara hind
  maha arvatud) ~3x aastas (MIT FutureTech). Ülejäänu on
  riistvara, konkurents ja marginaal.
  https://arxiv.org/pdf/2511.23455v2.pdf
- **Fact, aus vastupool samast allikast:** frontier-mudelite
  jooksutamise hind tõuseb 3–18x aastas, sest mudelid
  suurenevad ja mõtlevad kauem. Odavneb fikseeritud tase,
  kallineb tipp. Mõlemad on korraga tõesed.
  https://arxiv.org/pdf/2511.23455v2.pdf

## 5. Mehhanismid — kuidas efektiivsus tuleb

- **Fact:** MoE (mixture of experts): Mixtral 8x7B, 47B
  parameetrit kokku, ~13B aktiivset tokeni kohta, tiheda
  70B kvaliteet murdosa arvutusega — 4–8x odavam token.
  https://llmbook.icsgen-ai.org/part-11-llm-ethics-trust-governance/module-55-environmental-sustainability/section-55.2.html
- **Fact:** kvantisatsioon 16→4 bitti: 2–4x vähem mälu ja
  energiat, mõõdetud kuni 4x sääst lühikesel genereerimisel;
  aus piir: väikestel mudelitel võib kvantisatsioon energiat
  hoopis 25–45% tõsta (üldkulu).
  https://www.softwareok.eu/?seite=faq-AI-KI&faq=108
- **Fact:** destillatsioon: õpilane õpib õpetaja väljundist,
  10–100x vähem arvutust kui suure mudeli algtreening.
  Speculative decoding: 2–3x latentsus sama väljundiga.
  https://pkhamdee.blog/2026/11/05/llm-field-guide-19-quantization/
- **Fact (fail 07):** sama 8 s videoklipp Veo (TPU) ~31 Wh vs
  Sora 2 Pro (GPU) ~419 Wh — 13x vahe ainult arhitektuurist.
  Riistvara valik on juba täna suurusjärgu küsimus.
- **Fact:** Google mõõtis Gemini tekstipäringu mediaani
  0,24 Wh 2025 ja 33x languse energia/päring 12 kuuga,
  enamik mudeli ja tarkvara, mitte uute kiipide arvelt.
  https://senovasys.com/research/beyond-the-model/computing-beyond-the-gpu

## 6. AI optimeerib iseennast

- **Fact:** AlphaChip (Google, Nature 2021): AI disainib
  kiibi paigutust tundidega kuude asemel, kasutusel TPU
  põlvkondades v5e/v5p/Trillium ja Axion CPU-des.
  **Fact, aus vaidlus:** väited on teaduslikult vaidlustatud,
  Nature lisas toimetaja märkuse; konkureerivad firmad ei ole
  meetodit üle võtnud. Kasutus Google'i enda kiipides on
  dokumenteeritud, "üliinimlik" on vaidluse all.
  https://www.edgepedia.org/alphachip
- **Fact:** DeepMind jahutus −40% ühes andmekeskuses (fail
  05); AI optimeerib oma maja energiat juba 2016. aastast.
- **Theory:** eneseoptimeerimise silmus — AI disainib kiipi,
  kiip treenib AI-d, AI kirjutab kiirema koodi — on päris
  mehhanism, aga selle kiirendusmäär on mõõtmata. Seda ei
  tohi ekstrapoleerida eksponentsiaalseks imeseks; sama
  viga, mida see fail kritiseerib, ainult teises suunas.

## 7. Uued substraadid — aus seis

- **Fact:** neuromorfne: MatMul-free mudel Intel Loihi 2 peal
  28x vähem energiat ja 5x läbilaskvus vs serva-GPU
  (Nature Computational Science, dets 2026, alla 3B
  parameetrit, autori mõõtmine, sõltumatu kordus puudub).
  https://tsunami-dev.primal.net/news/uc-santa-cruz-ai-model-cuts-energy-use-96-on-intel-chips-2944063
- **Fact:** IBM analoog-mälus kiip 12,4 triljonit operatsiooni
  sekundis vati kohta, süsteemi projektsioon ~14x parim
  digitaalne kõnetuvastuses, täpsus veidi madalam.
  Fotooniline (Lightmatter, Nature 2025): väikesed mudelid
  töötavad, süsteemi energiaeelis keelemudelitel näitamata.
  https://senovasys.com/research/beyond-the-model/computing-beyond-the-gpu
- **Theory:** neuromorfne/analoog/fotooniline on 5–10 aasta
  panus ja ainult neile disainitud mudelitele. GPU asendust
  täna ei ole. Aga suund on sama mis alati: üldine riistvara
  on aururong, spetsialiseeritud on magnetrong.

## 8. Rebound — aus vastupool

- **Fact:** tüüpiline otsene rebound 10–30% (küte, sõitmine);
  majanduseülene hinnang keskmiselt 58–71% mudelites;
  backfire (>100%, Jevonsi paradoks täies mahus) on vaieldav
  ja tingimuslik — nõudluse elastsus üle ühe.
  https://www.edgepedia.org/jevons-paradox
- **Fact:** valgus on selgeim backfire näide: hind langes
  ~3000x, tarbimine inimese kohta kasvas ~6500x 1800–2000.
  Aga valgustuse osa elektrist langeb nüüd LED-iga alla 10%.
  Ka backfire küllastub lõpuks — tuba on valge, rohkem ei
  taha.
  https://lab.corentinbel.com/rebound/
- **Logic-deduction:** AI puhul rebound on päris ja juba
  toimunud (fail 01: kogutarbimine kasvab). Küsimus ei ole
  kas, vaid kas nõudlus küllastub enne füüsilist seina.
  Tekstipäring küllastub (inimene loeb piiratud kiirust),
  agentide arv ei pruugi. See on debati tegelik tuum,
  mitte tänane 1,5%.

## 9. IEA stsenaariumid — miks vahemik on lai

- **Fact:** andmekeskused 415 TWh 2024 → ~945 TWh 2030
  baasstsenaarium; 2035 vahemik 700–1700 TWh, baas ~1200.
  2030 juhtumid: Headwinds ~670, High Efficiency ~800,
  Lift-Off üle 1260 TWh.
  https://www.siliconandsystems.com/en/articles/energy-ai-grid/
- **Logic-deduction:** vahemiku laius (1000 TWh = 2,4x kogu
  2024 tarbimine) on aus ebakindlus, mitte teadmine.
  Muutujad: kasutuselevõtu kiirus, efektiivsus, kiipide ja
  võrguühenduste saadavus. Kes tsiteerib ainult ülemist
  otsa, teeb 1999. aasta vea uuesti.

## 10. Mis peab tõsi olema

Eksponentsiaalne hukk nõuab korraga: (1) nõudlus kasvab
ilma küllastumiseta, (2) efektiivsus peatub, (3) asendust
ei tule, (4) hind ei pidurda kasutust, (5) füüsiline
ehitamine (kiibid, elekter, maa) ei sea piiri. Ajalugu
näitab, et vähemalt üks neist murdub alati — tavaliselt
(2) ja (3) korraga.

Platoo nõuab: fikseeritud võimekus odavneb edasi (mõõdetud
13x/a), nõudlus küllastub inimese aja ja tähelepanu piiril,
tipp jääb kalliks ja kitsaks nagu superarvutid. See on
S-kõvera tavaline kuju.

## 11. Ennustustabel (Theory, min–max, eeldused kirjas)

Eeldused: efektiivsus 3–13x/a aeglustub 2–5x/a peale;
riistvara vahetus jätkub; rebound sööb osa; hinnad on
turuhinnad, mitte omahind.

| Ühik | Praegu (2026) | 2030 min–max | 2035 min–max |
|---|---|---|---|
| Tekstipäring | 0,24–0,34 Wh | 0,002–0,03 Wh | 0,0003–0,007 Wh |
| Pilt | 0,63–2,9 Wh | 0,01–0,3 Wh | 0,002–0,06 Wh |
| Video tund, toores energia | ~14 kWh | 0,5–5 kWh | 0,05–1 kWh |
| Video tund, hind toores | 180–1440 USD | 5–200 USD | 0,5–50 USD |
| Fikseeritud võimekuse treening | 1x (ankur) | 10–100x odavam | 100–3000x odavam |

Theory silt kogu tabelil. Kui efektiivsus peatub, on
2035 veerg vale — see ongi proov, mida jälgida.

## Otsingulogi

Päringud (inglise keel, browser.search, 2026-12-20):
horse manure crisis 1894; internet electricity forecast
1999 Mills Koomey; Koomey's law 1.57 years slowing;
Wright's law solar battery genome; Epoch AI cost per token
decline; AlphaChip Nature; IEA 2035 scenarios 700-1700;
Jevons rebound evidence; quantization distillation MoE
efficiency; neuromorphic photonic Loihi status; Phi-3 PaLM
142x; LED efficacy Haitz law.
Otsimata: rahvastiku S-kõver eraldi (UN prognoosid),
söe ammendumise ennustuste täisajalugu, eestikeelsed
allikad, patendiandmed. "Ei ole" ei ole lõppvastus —
need on järgmised nurgad.
