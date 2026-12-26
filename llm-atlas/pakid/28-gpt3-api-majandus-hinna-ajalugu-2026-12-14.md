# Pakk 28 — GPT-3 API majandus ja hinna ajalugu

Valmis 2026-12-14 16:57 EET run. Järjekorra teema 6.
Lühike kokkuvõte: keelemudel muutus tootest teenuseks 2020. aasta juunis,
kui OpenAI avas GPT-3 ainult API kaudu, kaaludeta. Hind langes kolmel eri
viisil ja neid ei tohi segamini ajada: sama mudel odavnes umbes 3 korda,
sama võimekus odavnes üle 280 korra, aga iga aasta tippmudel jäi kalliks.
Wrapper-ärid nagu Jasper kasvasid API peal kiiresti ja said löögi, kui
mudeli omanik ise tasuta toote välja lasi. Copilot näitab vastupidist:
kui mudel on tööriista sees ja jaotus on olemas, kasvab tellimusäri.

Sildid: Fakt / Tõenäoline / Teooria. Hinnad on avalikud listhinnad
USA dollarites miljoni tokeni kohta, kui ei ole teisiti öeldud.
Loendusmeetod iga arvu juures.

## 1. API sünd: kaalud kinni, ootejärjekord, neli hinnaklassi

**Fakt:** OpenAI avas GPT-3 API privaatbeetana 2020. aasta juunis.
Kaalusid ei avaldatud. Juurdepääs oli taotluse ja ootejärjekorra taga
kuni 18.11.2021, kui API avati kõigile toetatud riikide arendajatele.
OpenAI ütles siis, et kümned tuhanded arendajad juba kasutavad platvormi;
2021. aasta märtsis oli GPT-3 kasutusel üle 300 äpis (OpenAI enda
teade, ajakirjanduse kaudu). Allikad:
https://voicebot.ai/2021/11/18/openai-ends-gpt-3-api-waitlist/ ja
https://venturebeat.com/ai/openai-makes-gpt-3-generally-available-through-its-api

**Fakt:** Septembris 2020 sai Microsoft GPT-3 tehnoloogia eksklusiivse
litsentsi oma toodete jaoks. Eksklusiivsus ei kehtinud OpenAI enda API-le:
kaks müügikanalit jäid kõrvuti, OpenAI API arendajatele ja hiljem
Azure OpenAI Service ettevõtetele (invite-only algus novembris 2021).
Allikad: https://voicebot.ai/2020/09/22/microsoft-scores-exclusive-license-to-the-much-hyped-gpt-3-language-model/
ja https://www.theregister.com/software/2021/11/03/microsoft-to-offer-gpt-3-via-azure-on-an-invite-only-basis/693093

**Fakt:** Alguses ei olnud puhast tokenihinda. 2020. aasta oktoobrist
olid kuupaketid tokenilimiidiga: näiteks 100 USD kuus 2 miljoni tokeni
eest, see on 50 USD miljoni kohta, lisatokenid kallimalt. Hiljem läks
arveldus kasutuse peale. Üks hinnaajaloo kokkuvõte annab vahemiku
40–80 USD miljoni tokeni kohta sõltuvalt paketist. Allikad:
https://host0.ai/blog/ai-token-prices-over-time ja
https://wati.dev/llm-api-cost-calculator/

Neli mudeliklassi, sama perekond, eri suurus ja hind. Prompt ja vastus
maksid alguses sama palju. See on tähtis: sisendi ja väljundi eraldi hind
tuli alles 2023.

| Mudel | Firma | Riik | Aasta | Parameetrid | Hind enne 01.09.2022 | Hind alates 01.09.2022 | Juurdepääs |
|---|---|---|---|---|---|---|---|
| Ada | OpenAI | USA | 2020 | umbes 350M | 0,8 USD | 0,4 USD | API |
| Babbage | OpenAI | USA | 2020 | umbes 1,3B | 1,2 USD | 0,5 USD | API |
| Curie | OpenAI | USA | 2020 | umbes 6,7B | 6 USD | 2 USD | API |
| Davinci | OpenAI | USA | 2020 | 175B | 60 USD | 20 USD | API |

Hinnad miljoni tokeni kohta, teisendatud algsetest hindadest tuhande
tokeni kohta (davinci 0,06 pealt 0,02 peale jne). Parameetrite arvud
Ada/Babbage/Curie kohta on üldtuntud hinnangud, mitte OpenAI ametlik
tabel — silt Tõenäoline. Hinnalanguse tabel:
https://hackernoon.com/open-ai-images-on-hackernoon-the-conundrum
(OpenAI teate koopia) ja https://voicebot.ai/2022/08/25/openai-drops-gpt-3-api-prices-as-enterprise-adoption-rises/

**Fakt:** Embedding-mudelid maksid samas tabelis 10 korda rohkem kui
sama nimega tekstimudel (davinci embedding 600 pealt 200 USD peale
miljoni kohta). Hiljem muutus embedding odavaks kaubaks. Hind ei
järginud arvutuskulu üksi, vaid seda, mida turg kandis.

## 2. Kolm odavnemist, kolm eri arvu

### 2.1 Sama mudel odavneb: umbes 3 korda

**Fakt:** Davinci 60 pealt 20 USD peale 01.09.2022. Curie sama suhe.
See on ainus puhas sama-mudeli hinnalangus GPT-3 loos. Hiljem sama
mudelit enam palju ei odavdatud; mudel asendati uuega ja vana suleti.
Algseid GPT-3 engine'e suleti 04.01.2024. Allikas:
https://apps.lawrencewu.net/openai-api/

### 2.2 Sama võimekus odavneb: üle 280 korra

**Fakt:** Stanford AI Index 2025, Epoch AI ja Artificial Analysisi
andmetel: GPT-3.5 taseme võimekus MMLU testil (skoor 64,8) maksis
novembris 2022 20 USD miljoni tokeni kohta ja oktoobris 2024
0,07 USD. Suhe üle 280 korra 23 kuuga. Meetod: fikseeritud
benchmark-skoor, kaalutud hind 3 sisendtokenit 1 väljundtokeni kohta,
listhinnad. Allikad: https://icaroiasbeck.com/en/conteudos/custo-da-ia/
ja https://projetcelsius.com/en/ai/analyses/how-fast-is-ai-progressing/

**Fakt:** Epoch AI mõõtis kuuel benchmarkil hinnalangust 9 kuni 900
korda aastas sõltuvalt tasemest, mediaan umbes 50 korda aastas;
2024. aasta andmetel umbes 200 korda aastas. Epoch ise hoiatab:
kõige kiirem langus on kõige uuem ja ei pruugi jätkuda. 2026. aasta
septembri jätku-uuring, kus loetakse ka reasoning-tokenid, annab
rahulikuma arvu: umbes 13 korda aastas alates 2023, kiirem kohe pärast
võimekuse ilmumist, aeglasem kaks aastat hiljem. Allikas:
https://safeguard.sh/resources/blog/is-ai-getting-cheaper-cost-per-token-trends-and-caveats

**Teooria:** Erinevus 280x ja 13x vahel ei ole viga. Esimene mõõdab
odavat vana taset, teine keskmist taset koos mõtlemistokenitega.
Odavnemine on kiireim seal, kus avatud asendus olemas.

### 2.3 Tipp jääb kalliks: hinna lagi ei lange samamoodi

| Kuupäev | Mudel | Sisend | Väljund | Märkus |
|---|---|---|---|---|
| 2022-01 | GPT-3 davinci | 60 | 60 | üks hind mõlemale |
| 2022-09-01 | GPT-3 davinci | 20 | 20 | esimene suur langus |
| 2022-11-28 | text-davinci-003 | 20 | 20 | ChatGPT eelkäija API-s |
| 2023-03-01 | GPT-3.5 Turbo | 2 | 2 | 10 korda odavam kui davinci-003 |
| 2023-03-14 | GPT-4 8K | 30 | 60 | tipp läheb uuesti kalliks |
| 2023-11-06 | GPT-4 Turbo | 10 | 30 | 3 korda odavam sisend |
| 2024-05-13 | GPT-4o | 5 | 15 | multimodaalne sees |
| 2024-07-18 | GPT-4o mini | 0,15 | 0,60 | GPT-4 klassi odav ots |
| 2024-08-06 | GPT-4o uus | 2,50 | 10 | sama nimi, pool hinda |
| 2026-11 | GPT-6 Luna | 0,10 | 0,50 | odav ots, listhind |
| 2026-12 | GPT-6.3 Astra | 8 | 40 | tipp, hind ei langenud eelkäijast |

Allikad: https://tokenusage.dev/publications/oct-26-token-prices
(88 hinnakirjet arhiivitud lehtedelt, snapshot 12.10.2026),
https://plugsky.com/data/llm-price-history (baseline 20.11.2026),
https://13k.eu/en/apis/llm-api-pricing/ (kontrollitud 11.12.2026).

**Fakt:** Üks hinnaajaloo andmestik loendas OpenAI puhul jaanuar 2023
kuni november 2026: 77 mudelit vähemalt kahes kuus, ainult 5 mudelit
hinnastati ümber, kõik 5 langused, 0 tõusu. Odavnemine käib peamiselt
asenduse kaudu: uus mudel tuleb vana hinnaklassi, mitte vana mudel ei
muutu odavaks. Allikas:
https://broadrouter.com/blog/openai-anthropic-google-api-price-history/

**Fakt:** Väljund kallines sisendi suhtes. GPT-4 alguses väljund 2 korda
sisendist. 2024–2026 on tavaline suhe 4–5 korda. Põhjus on tehniline:
sisendit saab paralleelselt töödelda, väljund tuleb üks token korraga.
Allikas: https://apicostcalc.com/llm-price-history.html

## 3. Kliendid: Jasper ja Copilot, kaks vastupidist saatust

### Jasper: wrapper, mis kasvas ja sai löögi omanikult

**Fakt:** Jasper (alguses Conversion.ai, siis Jarvis) alustas jaanuaris
2021 GPT-3 API peal turundusteksti tööriistana. Oktoobris 2022 tõstis
125 miljonit USD 1,5 miljardi USD väärtusega. Kliendiarv allikati
erinev: üle 70 000 maksva kliendi oktoobris 2022 ühe allika järgi,
üle 100 000 hiljem teiste järgi. Käive: umbes 42,5 miljonit USD ARR
2021, umbes 75–80 miljonit 2022 (teatatud arvud, firma ei ole
börsifirma). Allikad: https://www.edgepedia.org/jasper-ai-company ja
https://aiwiki.ai/wiki/jasper_ai

**Tõenäoline:** Üks teardown hindab brutomarginaali umbes 60 protsenti,
API kulu umbes 40 protsenti käibest, hind 49–99 USD kuus kasutaja
kohta. See ei ole auditeeritud arv. Allikas:
https://www.fame.so/podcast-index/show/bootstrapped-business-with-fexingo-self-funded-founders-profit-first-growth-and-lean-operations/how-a-solopreneur-bootstrapped-an-ai-writing-tool-to-8-figures

**Fakt:** Novembris 2022 lasi OpenAI, Jasperi enda mudelipakkuja,
ChatGPT tasuta välja. Jasper kärpis prognoosi 2023. aasta suvel
vähemalt 30 protsenti, vähendas töötajaid ja sisemist väärtust umbes
20 protsenti. Firma elab edasi ettevõtete turundusplatvormina, mitme
mudelipakkujaga. Allikas: https://www.edgepedia.org/jasper-ai-company

**Teooria:** Jasperi väärtus ei olnud mudel, vaid mallid, töövoog ja
jaotus. Kui mudel muutus tasuta vestluseks, jäi alles ainult töövoog.
See on API majanduse põhireegel: kellel on ainult juurdepääs mudelile,
sellel ei ole kaitset mudeli omaniku vastu.

### GitHub Copilot: mudel tööriista sees, jaotus olemas

**Fakt:** Copilot tuli tehnilise eelvaatena juunis 2021 Codexi peal,
tasulisena juunis 2022, 10 USD kuus üksikisikule. Business 19 USD
veebruaris 2023, Enterprise 39 USD 2024. Maksvaid tellijaid:
üle 1 miljoni 2023. aasta lõpus, 1,3 miljonit jaanuaris 2024,
1,8 miljonit 2024. aasta keskel, 4,7 miljonit jaanuaris 2026
(Microsofti tulemuste teated). Kogukasutajaid 20 miljonit juulis 2025.
Allikad: https://axis-intelligence.com/github-copilot-statistics/ ja
https://visualstudiomagazine.com/articles/2024/02/05/copilot-numbers.aspx

**Tõenäoline:** Copiloti käivet Microsoft eraldi ei avalda. Hinnangud
tellijaarvu ja listhindade järgi: umbes 400 miljonit USD aastas 2024,
0,9–1,1 miljardit jaanuaris 2026. Need on analüütikute arvutused,
mitte firma teated. Allikas: https://axis-intelligence.com/github-copilot-statistics/

**Fakt:** Juunis 2026 läks Copilot üle kasutuspohisele arveldusele:
AI Credits 0,01 USD krediidi kohta, seotud tokenitarbimisega.
Fikseeritud kuuhind ei pidanud vastu, kui mudelid muutusid
agendlikuks ja tokenikulu kasutaja kohta kasvas. Allikas:
https://axis-intelligence.com/github-copilot-statistics/

**Teooria:** Copilot võitis, sest mudel oli peidetud olemasolevasse
tööriista (VS Code, GitHub) ja hind oli tööandjale väike võrreldes
palgaga. Jasper müüs mudelit ennast. See vahe ennustab ka tänaseid
äppe: jaotus ja töövoog kaitsevad, paljas API juurdepääs ei kaitse.

## 4. Hinna uued vormid: vahemälu, batch, kiirus

Tokenihind üksi ei kirjelda enam arvet.

**Fakt:** Batch-töötlus: OpenAI, Anthropic ja Google annavad umbes
50 protsenti allahindlust, kui vastus võib oodata kuni 24 tundi.
Vahemälu: korduva prompti osa lugemine maksab tavaliselt 10 protsenti
sisendihinnast, uutel tippmudelitel 2,5–5 protsenti. Kirjutamine
vahemällu maksab 1,25–2 korda sisendihinda. Mõõdetud agentide töödel
andis vahemälu 41–80 protsenti kogukulu langust (arXiv 2601.06007,
jaanuar 2026). Allikad:
http://bartlomiejkrupa.dev/articles/llm-cost-optimization/ ja
https://tokenism.fiftyseven.is/guides/llm-batch-flex-priority-pricing

**Fakt:** Batch ja vahemälu koos võivad ka kallimaks minna: kui batch
tabab vahemälu harva, maksab pool hind ikkagi rohkem kui standard-API
hea vahemäluga. Üks arvutus: 1000 päringut, 50 000 tokenit prompt,
standard 19,75 USD, batch 30 protsendi vahemälutabamusega 40,75 USD.
Allikas: https://tokenism.fiftyseven.is/guides/llm-batch-flex-priority-pricing

**Teooria:** Hind liigub tokenilt teenustasemele: kiire, tavaline,
aeglane, vahemälust. See on sama muster nagu elektril ja pilvel.
Atlase registris peab mudeli kaardil olema hind koos teenustasemega,
mitte üks number.

## 5. API kataloogide turuloendus

Üks API muutus paljudeks. Kataloogid loendavad mudeleid, aga meetod
otsustab arvu.

| Kataloog | Kuupäev | Arv | Meetod |
|---|---|---|---|
| OpenRouter | 03.12.2026 | 736 mudeli ID-d, umbes 600 eri mudelit, 126 pakkujat | avalik API, skriptiga loendatud, variandid sees |
| OpenRouter | 21.10.2026 | 686 mudeli ID-d, 113 hosti, 94 mudelivalmistajat | avalik mudeliloend |
| OpenRouter turundus | 2026 | 500+ mudelit, 80+ pakkujat | hinnalehe väide |
| Portkey hinnarepo | 03.12.2026 | 4156 kirjet, 3378 eri nime, 54 pakkujafaili | repo skriptiga loendatud |
| OpenRouter EU | 03.12.2026 | 90 kirjet EU lõpp-punktiga, neist 73 tekstimudelid | kataloogi väli |

Allikad: https://somaai.earth/ai-footprint/guides/openrouter-vs-portkey
ja https://gengrades.com/openrouter

**Fakt:** OpenRouter võtab umbes 5,5 protsenti krediidiostudelt,
mudeli hind ise on pakkuja listhind. Stripe nõustus OpenRouteri
ostma 19.08.2026; sulgemist ei olnud oktoobriks teatatud.
Allikas: https://gengrades.com/openrouter

**Fakt:** OpenRouteri kohta teatatud maht: üle 700 triljoni tokeni
kuus ja üle 10 miljoni kasutaja 01.11.2026 seisuga (firma enda About
leht, teise allika kaudu). Silt: firma väide, mitte sõltumatu mõõtmine.
Allikas: https://aiwiki.ai/wiki/openrouter

**Teooria:** Kataloog on uus värav. 2020 oli värav OpenAI ootejärjekord,
2026 on värav see, kelle kataloogis mudel on ja mis järjekorras
ruuter ta valib. Hinnavõrdlus toimub masina sees, iga päringu juures.

## 6. Eesti nurk

**Fakt:** Tokenihind karistab eesti keelt: pakist 12, eesti keeles
2,78 tokenit sõna kohta inglise 1,23 vastu, suhe 2,26 korda
(kuue tokeniseri keskmine, paralleeltekst). Sama sisu maksab eesti
keeles üle kahe korra rohkem, enne kui mudel üldse vastab.

**Teooria:** Odavnemine aitab eesti keelt rohkem kui inglise keelt,
sest absoluutne vahe kahaneb. Aga vahemälu ja batch soodustavad
korduvat inglise süsteemiprompti; eesti kasutaja maksab ikka
tokenimaksu iga uue teksti pealt. Eesti mudeli majanduslik mõte
ei ole ainult kvaliteet, vaid tokenihind sõna kohta.

## 7. Uudiste kontroll 14.12.2026

**Fakt:** DeepSeek-V4.1-Flash-1214 tuli 14.12.2026, API nimi ja hind
muutumata (0,15 sisend / 0,60 väljund ühe allika järgi), MIT kaalud,
1M kontekst, tugevam agent ja arvutikasutus. See on juba järjekorras
teema 73, siin ei korrata. GPT-6.3 Astra 11.12.2026 hinnaga 8/40 on
järjekorras teema 72. Uut mudelit, mis vajaks kohe oma kaarti väljaspool
järjekorda, täna ei leitud. Allikad:
https://aisidaily.com/daily/ai-daily-2026-12-14/ ja
https://www.gistofai.com/news/deepseek-v4-1-flash-1214-computer-use/

## 8. Kuumad leiud

1. **Fakt:** API oli toode enne ChatGPT-d: juuni 2020 beeta,
   ootejärjekord kuni november 2021, üle 300 äpi märtsis 2021,
   kümned tuhanded arendajad. ChatGPT ei leiutanud mudeli müüki,
   ta tegi selle nähtavaks.
2. **Fakt:** Kolm odavnemist ei ole üks arv: sama mudel 3 korda
   (davinci 60 pealt 20 peale), sama võimekus üle 280 korra
   (20 pealt 0,07 peale, 2022-11 kuni 2024-10, MMLU meetod),
   tippmudel jäi 8/40 tasemele detsembris 2026.
3. **Fakt:** Odavnemine käib asenduse kaudu: OpenAI 77 mudelist
   ainult 5 hinnastati ümber 2023–2026 ühe andmestiku meetodiga.
   Vana mudel suletakse, uus tuleb odavamasse klassi.
4. **Fakt:** Jasper 80 miljonit USD ARR 2022 ja 1,5 miljardi väärtus
   oktoobris 2022, kuus nädalat enne tasuta ChatGPT-d; Copilot
   4,7 miljonit maksvaid tellijaid jaanuaris 2026 ja läks juunis 2026
   tokenipõhisele arveldusele. Teooria: jaotus ja töövoog kaitsevad,
   paljas mudelijuurdepääs ei kaitse.
5. **Fakt:** Kataloog loendab meetodiga: OpenRouter 736 ID-d /
   umbes 600 mudelit / 126 pakkujat 03.12.2026 skriptiga, turundus
   ütleb 500+/80+. EU lõpp-punktiga ainult 90 kirjet.

## 9. Järjekorda lisatud

- Wrapper-äride register 2021–2023: Copy.ai, Compose.ai, Jasper,
  Writesonic jt, käive, saatus pärast ChatGPT-d, kes elas üle.
- Hinna teenustasemed registris: batch, vahemälu, flex, priority/fast
  tootjati, hind koos tasemega mudeli kaardile.
- Kataloogide ruuteri valik: kuidas OpenRouter valib hosti hinna,
  kiiruse ja töökindluse järgi, ja mida see teeb väikeste pakkujatega.
