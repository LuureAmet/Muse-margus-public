# Superküsimus 1 — AI enda kulu, teadus

Perspektiiv 1 (Eminem-avaus: AI enda vead esimesena).
Rapid research 2026-12-20, Marguse AI ressursi kaitse.
Sildid: Fact / Likely / Theory. Peer-reviewed esimesena,
arXiv ja ettevõtete enda mõõtmised sildiga ettevaatust.

## SUPERKÜSIMUS

**Kui palju maksab üks ühik kasulikku mõtlemist — üks
kvaliteedikontrolli läbinud vastus, ülesanne või otsus —
täis elutsükli arvestuses: kaevandamine ja kiibi tootmine,
mudeli arendus koos kõigi nurjunud katsetega, treening,
järeldus koos tühikäigul ootavate masinatega, jahutus ja
vesi, võrgu tegelik marginaalne heide sellel tunnil ja
selles kohas, ning riistvara lühike eluiga ja e-jäätmed —
ja millises täpses lülis on raiskamine koondunud nii, et
selle parandamine muudaks koguarvet kõige rohkem?**

Hea vastus sellele küsimusele lahendab perspektiivi:
kui kulu ühiku kohta on väike ja raiskamine on koondunud
parandatavatesse lülidesse (konfiguratsioon), ei ole AI
olemuselt julm raiskamine. Kui kulu on suur ka parima
konfiguratsiooni juures, peab kaitse seda tunnistama.

## Mõõtühik ise on esimene aususe proov

- Fact: sama mediaanne Gemini tekstipäring on 0,10 Wh
  kitsa piiriga (ainult aktiivsed kiibid) ja 0,24 Wh laia
  piiriga (tühikäik, host CPU/RAM, andmekeskuse üldkulu).
  Piir muudab vastust 2,4 korda ilma, et ükski masin
  muutuks (Google, mai 2025 andmed, arXiv — ettevõtte
  enda mõõtmine, sõltumatult kinnitamata).
  https://ar5iv.labs.arxiv.org/html/2508.15734
- Fact: Mistral Large 2 täis LCA (Carbone 4 + ADEME,
  juuli 2025) annab 400-tokeni vastuse kohta 1,14 gCO2e
  ja 45 ml vett; Google mediaan annab 0,03 gCO2e ja
  0,26 ml. Mõlemad võivad oma piiri sees õiged olla:
  Mistral loeb täisahela koos riistvara tootmise ja
  ülesvoolu veega, Google loeb teenindamist turupõhise
  võrgufaktoriga. Erinevus ei ole vale — erinevus on piir.
  https://huggingface.co/blog/sasha/environmental-impact-disclosures
- Likely: kasuliku mõtlemise ühik peab olema
  kvaliteediga kaalutud (FUEL raamistik, ACL 2025:
  token, mis täidab kvaliteedi- ja latentsusnõude).
  Ilma kvaliteedinõudeta võidab alati kõige lollim mudel.
  https://en.papernotes.org/ACL2025/llm_efficiency/fuel_unveiling_environmental_impacts_of_llm_serving/

## Kus raiskamine tegelikult koondub

### 1. Arendus ja dubleeritud võidujooks

- Fact: OLMo mudeliperekonna täisarvestus (ICLR 2025,
  peer-reviewed): 493 tonni CO2e ja 2,769 mln liitrit
  vett; arendus (katsed enne lõplikku treeningut) oli
  ~50% treeningu mõjust — osa, mida enamik arendajaid
  ei avalda. Võimsus kõikus treeningul 15–85% maksimumist.
  https://iclr.cc/virtual/2025/poster/31271
- Logic-deduction: kui arendus on pool treeningust ühe
  ausa avatud projekti juures, on suletud võidujooksus,
  kus kümme firmat treenivad sama taseme mudelit, dubleeritud
  arendus tõenäoliselt suurim üksik raiskamise lüli.
  Mõõtmata, sest keegi ei avalda — see on ise defekt.

### 2. Riistvara tootmine ja lühike eluiga

- Fact: LLMCarbon (ICLR 2024): kehastunud süsinik on
  24–35% LLM täis elutsüklist; 97% taastuvenergiaga
  keskuses 92–95%. Mida puhtam elekter, seda rohkem
  loeb kiibi tegemine, mitte selle käitamine.
  https://lacuna.tiptreesystems.com/work/llmcarbon-modeling-the-end-to-end-carbon-footprint
- Fact: NVIDIA HGX H100 baseboard cradle-to-gate on
  1 312 kgCO2e (ISO 14067, kolmanda osapoole ülevaadatud);
  materjalid 91%, HBM mälu 42%, integraallülitused 25%,
  termilised osad 18%. Ühe GPU kohta ~164 kgCO2e enne
  esimest arvutust.
  https://images.nvidia.com/aem-dam/Solutions/documents/HGX-H100-PCF-Summary.pdf
- Likely: Mistrali LCA-s on arvutus 85,5% kliimamõjust
  ja 91% veest, aga riistvara tootmine 61%
  materjalide ammendumisest. Kliima ja materjal on
  erinevad arved; üks ei asenda teist.
  https://projetcelsius.com/en/ai/charts/mistral-large-2-lca/
- Fact: kriitiliste mineraalide kitsaskoht on rafineerimine,
  mitte kaevandamine: Hiina rafineerib ~70% keskmiselt
  19/20 energia mineraalist (IEA GCMO 2025); gallium on
  pooljuhtide otsene kitsaskoht, haruldased muldmetallid
  puudutavad AI-d peamiselt magnetite ja mootorite kaudu.
  https://www.metalsintel.com/report-document
- Theory: 2–3-aastane riistvara vahetustsükkel majanduslikel
  põhjustel on raiskamine, mida ükski PUE ei paranda.
  Eluea pikendamine 4–6 aastale on kirjanduses korduv
  soovitus; mõõdetud kogumõju on nõrk.

### 3. Tühikäik ja ülesuurused mudelid

- Fact: Google laia piiri jaotus: aktiivne kiirendi 58%,
  host CPU/DRAM 25%, tühikäigul ootavad masinad 10%,
  andmekeskuse üldkulu 8% mediaanse päringu energiast.
  https://ar5iv.labs.arxiv.org/html/2508.15734
- Fact: mediaanse Gemini päringu energia langes 33 korda
  ja süsinik 44 korda 12 kuuga (mai 2024 – mai 2025),
  kvaliteet tõusis. Efektiivsus ei ole teooria, see on
  mõõdetud — ettevõtte enda andmetel, silt peal.
  https://www.techuk.org/insights/guest-insights/how-much-energy-does-google-s-ai-use-we-did-the-math
- Likely: triviaalsele ülesandele frontier-mudeli
  kasutamine on puhas konfiguratsiooni raiskamine;
  mudeli suurus ja jalajälg kasvavad Mistrali andmetel
  ligikaudu proportsionaalselt.

### 4. PUE stagnatsioon keskmisel, mitte tipus

- Fact: Uptime Institute 2025: keskmine PUE 1,54,
  kuues aasta peaaegu muutumata. Hüperskaala: Google
  1,09, Meta 1,08, AWS 1,15, Microsoft 1,16–1,17.
  Vahe ei ole tehnoloogia puudumine, vahe on keskmine
  operaator vs tipp.
  https://www.networkworld.com/article/4036023/data-center-sustainability-efforts-stall-slightly-in-2025.html
- Fact: WUE: Microsoft 0,30 → 0,27 l/kWh, Meta 0,19,
  AWS 0,15; tööstuse keskmine ~1,8 l/kWh hinnanguliselt.
  EU keskmine 0,58 l/kWh 2024.
  https://physicalailab.io/en/data-center-energy-efficiency-pue-cooling-renewable-energy/
- Fact: IEA: andmekeskused ~415 TWh 2024 (1,5% maailma
  elektrist), AI serverid ~15% sellest; vesi ~560 mld
  liitrit 2023, millest ~2/3 elektri tootmine, ~1/4
  otsene jahutus, ülejäänu kiibi tootmine.
  https://eztoolset.com/ai-data-center-water-and-electricity-use-the-key-facts-and-trade-offs/

### 5. Marginaalne heide ja aastase sobitamise illusioon

- Fact: aastane taastuvenergia sobitamine ei muuda
  võrgu süsinikku tarbimise tunnil. Hispaania mudel
  (EnergyTag 2026): 500 MW keskus ilma reeglita tõstab
  heidet ~1,1 MtCO2/a, marginaalis teenindab gaas;
  80–90% tunnipõhine sobitamine aastakeskmisena annab
  enamiku kasust.
  https://energytag.org/wp-content/uploads/2026/10/20261029-FINAL-Getting-Spains-Data-Center-Decree-Right_-Hourly-Matching-That-Cuts-Emissions-and-Costs-v4-1.pdf
- Likely: koormuse nihutamine ajas ja ruumis vähendab
  marginaalset heidet võrguti erinevalt: ERCOT-is kuni
  36% ruumilise paindlikkusega, võrkude vahel 67,3%;
  PJM-is ainult 0,3% ruumiliselt, kuni 17,2% ajaliselt.
  Nullheite lähenemine nõuab ~4x pikemat treeninguaega.
  https://beta.iopscience.iop.org/article/10.1088/2634-4505/aebbef
- Fact: Joule (2020, peer-reviewed): koormuse migratsioon
  olemasoleva võimsuse sees neelab kuni 62% CAISO
  kärbitud taastuvenergiast ja vähendab 113–239 ktCO2e/a
  negatiivse kulu juures. Paindlik AI koormus võib olla
  võrgu aku, mitte ainult koorem.
  https://www.cell.com/joule/fulltext/S2542-4351(20)30347-0

### 6. Rebound — efektiivsus üksi ei päästa

- Likely: 73 empiirilise uuringu süntees (2026, MDPI):
  S-kõver — algne vähenemine 0–2 a, rebound 2–5 a,
  pikaajaline optimeerimine 5+ a ainult tingimuslikult.
  https://www.mdpi.com/2571-8797/8/2/51
- Fact: IEA järgi langes energia AI ülesande kohta
  vähemalt suurusjärgu aastas, samal ajal kasvas
  andmekeskuste elekter 2025 +17% ja AI keskused +50%.
  Mõlemad korraga on reboundi definitsioon.
  https://tairc.substack.com/p/the-rebound-effect-in-efficient-ai

## Vastus superküsimusele, praeguse teaduse pealt

Likely: ühe kasuliku tekstivastuse täis elutsükli kulu
on täna suurusjärgus 0,03–1,14 gCO2e ja 0,26–45 ml vett
sõltuvalt piirist ja mudelist — väike ühiku kohta,
suur kogusummas ainult mahu tõttu. Raiskamine ei ole
koondunud mõtlemisse endasse. See on koondunud:
(1) dubleeritud arendusse ja võidujooksu, (2) lühikese
elueaga riistvara tootmisse, (3) tühikäiku ja ülesuurusi
mudeleid triviaalsetele ülesannetele, (4) keskmise
operaatori PUE/WUE lõhesse tipu vastu, (5) fossiilse
marginaali ja aastase sobitamise illusiooni, (6) reboundi,
kus odavnemine sööb säästu mahuga.

Logic-deduction: igaüks neist kuuest on konfiguratsioon,
mitte mõtlemise olemus. See on perspektiiv 1 aus tuum:
AI vead on päris, mõõdetavad ja parandatavad — ja ükski
neist ei tee ühiku kulu suureks võrreldes ahelatega,
mida AI asendab (failid 03/04/09).

## Lahtised defektid

- Frontier mudelite arendus- ja treeninguandmed on
  avaldamata; OLMo on erand, mitte reegel.
- Kehastunud süsiniku tegurid toetuvad üksikutele
  tootmisprotsessidele; GPU tarnija LCA-d on haruldased.
- Marginaalne heide on mudeldatud, mitte mõõdetud;
  vastufaktuaal puudub.
- Reboundi pikaajaline faas on ennustus, mitte mõõtmine.

## Otsingulogi

Päringud (inglise keel, browser.search, 2026-12-20):
life cycle assessment LLM carbon embodied Joule;
embodied carbon GPU H100; PUE WUE trend Uptime;
marginal emissions 24/7 CFE; Mistral LCA; Google Gemini
0,24 Wh; rebound Jevons AI; rare earth gallium IEA;
curtailment load migration; IEA Energy and AI 415 TWh.
Otsimata: e-jäätmete täis LCA, vee stressi kaalumine
asukohapõhiselt, agentide töövoogude mõõtmised,
mitte-ingliskeelne kirjandus.
