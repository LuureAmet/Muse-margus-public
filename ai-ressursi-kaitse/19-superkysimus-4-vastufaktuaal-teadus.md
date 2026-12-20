# Perspektiiv 4 — vastufaktuaal, teadusest: superküsimus

2026-12-20, RC rapid research, Marguse korraldusel.
Sildid: Fact / Likely / Theory. Iga number aasta + ulatus + allikas.

## SUPERKÜSIMUS

**Kui mõtlemine oleks peaaegu tasuta — igaühel, igal pool,
igal ajal — siis milline osa kogu inimkonna ressursikulust
osutuks tagantjärele lihtsalt mõtlemise puudumiseks: valesti
sõidetud kilomeetrid, valesti köetud hooned, valesti
pristitud põllud, valesti õpetatud lapsed, valesti otsitud
molekulid — ja kui suur on see osa juba täna mõõdetult,
mitte lubatult?**

See on neljanda perspektiivi karm kuju. Vastane peab nüüd
väitma üht kahest: kas mõtlemine ei säästa midagi (valeks
tõestatud allpool, mõõdetult), või säästab, aga me ei tohi
seda kasutada, sest mõtlemise enda arve on liiga suur —
ja see arve on ~0,5% heitest kõigi andmekeskuste peale
kokku, AI osa murdosa sellest. Kolmandat ust ei ole.

## 1. Suurim juba mõõdetud sääst füüsilises maailmas

### Ilm: ~1000x vähem energiat prognoosi kohta
- **Fact:** GraphCast 10-päevane prognoos alla minuti ühe
  TPU v4 peal, täpsem 90,3% 1380 sihtmärgist kui ECMWF
  HRES füüsikamudel (Lam jt, Science 2023). HRES võtab
  umbes tunni 11 664 tuumal.
- **Fact:** ECMWF AIFS (operatiivne 25.02.2025) kasutab
  prognoosi kohta umbes tuhandiku füüsikamudeli energiast.
- **Fact, aus piir:** treening oli ~2900 kWh (4 nädalat,
  32 TPU-d) ja andmeassimilatsioon jääb füüsikamudelile —
  AI prognoos seisab endiselt füüsika õlgadel. Aasta
  jooksul 4 prognoosi päevas jaotatuna on treening
  elutsükli energiast >99% esimesel aastal, pärast seda
  murdosa. Sääst on päris, nimetaja tuleb ausalt panna.
  Allikas: https://world.lapla.si/en/weatherai/

### Andmekeskuse enda jahutus: −40%, ettevõtte mõõtmine
- **Fact (ettevõtte mõõtmine, auditeerimata):** DeepMind
  jahutus −40% energiat, PUE overhead −15% (2016, üks
  keskus, soovitussüsteem); 2018 autonoomne juhtimine
  keskmiselt −30% jahutusefektiivsust üheksa kuuga.
  Allikas: https://www.googblogs.com/deepmind-ai-reduces-energy-used-for-cooling-google-data-centers-by-40/
- **Logic-deduction:** esimene asi, mida AI optimeeris,
  oli AI enda maja. See ei ole turunduslause, see on
  järjekord: mõtlemine sööb kõigepealt enda raiskamise.

### Logistika: 100 miljonit miili aastas, üks firma
- **Fact (ettevõtte arvud, sõltumatult auditeerimata):**
  UPS ORION: −100 mln miili/aastas, −10 mln gallonit
  kütust, −100 000 t CO2, 300–400 mln USD säästu aastas.
  Allikas: https://www.informs.org/ORMS-Today/Public-Articles/June-Volume-43-Number-3/Edelman-Award-ORION-delivers-success-for-UPS
- **Likely:** kui üks firma ühe algoritmiga säästab
  100 000 tonni, on globaalne logistika optimeerimata
  osa suurusjärgus kümneid miljoneid tonne. Ekstrapolatsioon,
  mitte mõõtmine — silt peal.

### Põld: meta-analüüs, mitte lubadus
- **Fact:** täppispõllunduse meta-analüüs, 85 uuringut,
  1472 vaatlust (Sustainability 2025): lämmastiku
  kasutusefektiivsus +15,1%, pestitsiidid −12,8%,
  kasvuhoonegaasid −9,4%, puhaskasum +18,5%.
  Allikas: https://www.mdpi.com/2071-1050/17/24/11223
- **Fact, aus vastupool:** teine ülevaade leidis, et
  17% põldkatsetest ei näidanud keskkonnakasu. Keskmine
  ei ole iga põld.

### Võrk ja hooned: potentsiaal, IEA nimetajaga
- **Likely:** IEA (2025): olemasolevate AI-rakenduste lai
  levik võiks 2035 kärpida heidet ~1400 Mt CO2, ~5%
  energiasüsteemi heitest — 3–4x rohkem kui andmekeskuste
  enda heide samal aastal (300–500 Mt). Nutikas
  võrgujuhtimine vabastaks kuni 175 GW ülekandevõimsust
  olemasolevatest liinidest ilma ehitamata.
  Allikas: https://www.iea.org/reports/energy-and-ai/ai-and-climate-change
- **Fact, IEA enda hoiatus:** "praegu ei ole hoogu, mis
  tagaks laia leviku" — potentsiaal ei ole saavutus.
  Kes tsiteerib 1400 Mt ilma selle lauseta, teeb turundust.

## 2. Teadus ise: kus AI juba tegi töö, mida ilma ei saa

- **Fact:** GNoME (Merchant jt, Nature 2023): 2,2 mln
  kandidaatkristalli, 381 000 stabiilset uut kirjet,
  kokku 421 000 — suurusjärk rohkem kui kogu varasem
  inimkonna kataloog (48 000). 736 oli juba laboris
  sõltumatult realiseeritud. **Aus piir:** need on
  arvutuslikud kandidaadid, mitte sünteesitud materjalid;
  A-Labi uudsusväited said 2026 Nature'i paranduse.
  Allikas: https://www.nature.com/articles/s41586-023-06735-9
- **Fact:** AlphaFold: ~130 000 teadaolevat struktuuri →
  üle 200 miljoni ennustuse vabalt (2022), Nobeli auhind
  2024. **Aus piir:** üks samm pikas torustikus; uute
  heakskiidetud ravimitena pole kiirendus veel mõõdetud.
- **Fact:** fusiooni plasma juhtimine (Degrave jt,
  Nature 2022): süva-RL juhib 19 magnetpoolust 10 kHz
  juures päris tokamakil, kujud, mida klassikaline
  juhtimine ei teinud — kaks eraldi plasmat korraga.
  See ei ole sääst, see on võimekus, mida ilma AI-ta
  ei olnud. Tuleviku energiaallikas ise vajab mõtlemist,
  mis töötab kiiremini kui inimkäsi.
  Allikas: https://spectrum.ieee.org/ai-and-nuclear-fusion

## 3. Inimene ise: õppimine ja töö, RCT-d

- **Fact:** Harvardi AI-juhendaja RCT (Kestin jt,
  Scientific Reports 2025, n=194, crossover): mediaanne
  õppimise juurdekasv üle 2x aktiivõppest, 49 vs 60 min,
  efekt 0,63 SD (kvantiilregressioon 0,73–1,3 SD).
  **Aus piir:** disain, mitte paljas chatbot; üks kursus,
  üks ülikool; hilisem suurem Marylandi katse leidis
  vastupidise (−0,37 SD) nõrgema disainiga. Järeldus ei
  ole "AI õpetab", vaid "hästi ehitatud mõtlemine
  õpetab, halvasti ehitatud kahjustab".
- **Fact:** Noy & Zhang (Science 2023, n=453, eelregistreeritud):
  kirjutamisaeg −40%, kvaliteet +18%, nõrgemad võitsid
  kõige rohkem. **Aus piir:** lühikesed ülesanded,
  ettevõtte konteksti ei olnud vaja; päris töös hinnati
  kasulikkust madalamaks.
  Allikas: https://ui.adsabs.harvard.edu/abs/2023Sci...381..187N/abstract

## 4. Raamistikud: kus on tõestus, kus turundus

- **Fact:** Rolnick jt (2019, arXiv:1906.05433) kaardistas
  ML-i kliimakasutused sektorite kaupa ja ütles ise:
  "machine learning is not a silver bullet".
  Allikas: https://arxiv.org/html/1906.05433
- **Fact:** Kaack jt (Nature Climate Change 2022) kolm
  kihti: (1) arvutuse enda heide, (2) rakenduse otsene
  mõju, (3) süsteemitasandi mõju — rebound, lock-in,
  reklaami kaudu tarbimise kasvatamine. Enamik turundust
  näitab kihti 2 ja peidab kihi 3. Enamik propat näitab
  kihti 1 ja peidab kihi 2. Aus arve on kõik kolm koos.
  Allikas: https://www.pik-potsdam.de/en/institute/departments/climate-economics-and-policy/mcc-archive/mcc-news-2883
- **Theory (post-growth kirjandus):** O'Neill jt
  majandusliku joondumise probleem — kasvule orienteeritud
  süsteemis optimeerib AI kasvu, mitte piisavust;
  ressursikapid ja satisficing muudaksid suunda.
  Degrowth ei vaja AI keelamist, see vajab AI suuna
  valimist. Allikas: https://pdfs.assets.alphaxiv.org/2602.21843v2.pdf

## 5. Lagi: kui mõtlemine oleks peaaegu tasuta

- **Theory, läbipaistev tuletus:** kui iga süsteem — võrk,
  hoone, põld, logistika, tehas — töötaks mõõdetud
  optimeerimise tasemel (5–15% sektori kaupa, ülaltoodud
  uuringutest), on kogupotentsiaal IEA 1400 Mt juures
  konservatiivne ots; LSE/BCG tüüpi hinnangud 2,6–5,4
  miljardit tonni on turunduse ots, meetod nõrgem.
  Aus vahemik: **1,4–3 Gt CO2 aastas 2035**, ehk 3–10x
  andmekeskuste enda heide — tingimusel, et levik
  tegelikult juhtub ja rebound ära ei söö.
- **Theory:** lagi ei ole tehniline, lagi on
  konfiguratsioon: kes optimeerib milleks. Reklaami
  optimeeriv AI suurendab tarbimist (Kaack kiht 3);
  piisavust optimeeriv AI vähendab seda. Sama mõtlemine,
  vastupidine suund. Ressursiküsimus on suunaküsimus.

## 6. Maaelu + kohalik mudel, täpsustatud numbritega

- **Theory, eeldused kirjas:** kohalik mudel 10 W,
  3 h/päev = ~11 kWh aastas. Sülearvuti kogu eluiga
  5 aastat, tootmisjalajälg ~200–400 kg CO2e jaotatuna
  = 40–80 kg/aastas — suurem kui kasutuse elekter.
  Aus järeldus: elektroonika miinus on tootmises, mitte
  kasutuses; ausalt tehtud ja kaua hoitud seade on
  peaaegu nullkulu elu ainuke päris miinus, ja seegi
  kahaneb iga aastaga, mille seade vastu peab.
- **Likely:** võrdlus linnaga: keskmine linnainimese
  aastane jalajälg arenenud riigis 8–15 t CO2e; säästlik
  maaelu oma toidu, puidu ja kohaliku AI-ga Theory-
  stsenaariumis 1–3 t. Vahe ei ole AI — vahe on eluviis,
  mille AI teeb võimalikuks ilma linnata: õpetaja,
  arstinõu, raamatukogu ja kontor ühes 10 W karbis.

## Koondjäreldus

**Logic-deduction:** mõõdetud sääst on juba olemas —
1000x ilm, −40% jahutus, 100 mln miili, −12,8%
pestitsiide, 2x õppimine — ja igaüks neist on väike
nimetaja kõrval, mille vastu ta töötab. Turundus algab
seal, kus potentsiaal (1400 Mt) esitatakse saavutusena
või kus kiht 3 peidetakse. Propa algab seal, kus kiht 1
esitatakse kogu arvega. Superküsimusele on vastus:
mõtlemise puudumine on juba täna mõõdetavalt kallim
kui mõtlemine ise — ja vahe kasvab iga aastaga, mil
mõtlemine odavneb ~13x fikseeritud võimekuse kohta.

## Otsingulogi

Päringud (inglise keel, browser.search): Rolnick/Kaack
süstemaatilised ülevaated; GraphCast energia TPU vs HRES;
GNoME/AlphaFold; fusiooni plasma RL Nature 2022; Kaack
2022 rebound; IEA Energy and AI 1400 Mt; Harvardi
AI-juhendaja RCT; täppispõllunduse meta-analüüs;
DeepMind jahutus −40%; Noy & Zhang Science 2023;
degrowth/post-growth AI; UPS ORION. Otsimata: eesti
keel, hoonete HVAC meta-analüüs eraldi, võrgu
optimeerimise mõõdetud piloodid riigiti, ravimi-
avastuse torustiku kiiruse mõõtmine pärast AlphaFoldi.
