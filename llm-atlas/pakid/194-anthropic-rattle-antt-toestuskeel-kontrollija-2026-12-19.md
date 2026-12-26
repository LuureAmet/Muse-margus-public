# Pakk 194 — Anthropic Rattle ja AnTT: tõestuskeel, kus kontrollija on mudelist eraldi

Kuupäev: 2026-12-19 20:42 EET. Järjekorra teema 647 (19.12 uudised, pakist 189).
Uudiste kontroll: 19.12 lipulaevad (GPT-Live-1.2 pakk 162, Gemini Helium pakk 161,
Muse Glimmer 1.5 pakk 168, Anthropicu võimekuslagi pakk 176) on kaetud; katmata
oli Rattle, mis ei ole keelemudel, vaid keele ja kontrollija paar mudelite kirjutatud
koodi jaoks. Seepärast kuulub ta siia kontrollijate klassi jätkuna (pakk 106), mitte
mudelite registrisse mudelina.

## Kaart

| Väli | Sisu |
|---|---|
| Nimi | Rattle (keel) + AnTT (tõestusassistent) + x86-model |
| Firma / riik | Anthropic, USA; autorid Sujay Jayakar, Ben Driscoll, Rohan Yadav |
| Release | 17.12.2026, üks "Initial release" commit GitHubis, blogipostituseta |
| Tüüp | Rusti-sarnane sõltuvate tüüpidega süsteemikeel + tõestuskontrollija |
| Juurdepääs / litsents | Apache 2.0, lähtekood; release-binaare ei ole |
| Staatus | research preview, hooldamata, panuseid ei võeta, turvaauditita |
| Sihtplatvorm | ainult x86-64 Linux, ilma glibc-ta, AVX2, 16 GiB mälu |
| Äpid / kasutused | demodes tõestatud zlib, ray tracer, mängukompilaator; tootmiskasutus keelatud tootja enda sõnul |
| Huvitav omadus | lepingud (requires/ensures) AnTT-s, tõestus MIR-i pealt kuni x86 baitideni; kaks Agent Skillsi mudelile |
| Päritolu | Rusti süntaks/tüübid/borrow-checker; Verus ja RefinedRust mõjudena nimetatud |
| Silt | Fakt allpool, kus ei ole märgitud teisiti |

## Mis ilmus

**Fakt:** Anthropic avaldas 17.12.2026 ühe commitiga kolm artefakti: `rattle/`
(keel, kompilaator kirjutatud Rattle'is ja bootstrapitud AnTT kaudu, standardteek
tõestustega, MIR-i semantika AnTT teekidena), `antt/` (sõltuv tüübiteooria ja
tõestusassistent, Cartesian cubical type theory, tootja sõnul mõeldud projektidele,
mis koosnevad peamiselt agendi kirjutatud koodist) ja `x86-model/` (x86 protsessorite
ja Linuxi protsesside formaalne mudel kahes keeles, Leanis ja AnTT-s; Leani versioon
käivitab Linuxi resetist shellini neljal protsessoril ja jooksutab GCC, Pythoni, Java,
nginxi ja Doomi).

**Fakt:** funktsioonid kannavad `requires`/`ensures` lepinguid AnTT-s. Kompilaator
teeb lepingutest tõestuskohustused MIR-i (vaheesituse) peal ja tõestatud backend
viib tõestuse x86-64 Linuxi käivitatava faili baitideni; iga backend peab tõestama,
et säilitab programmi tähenduse. Näide README-st: vektori indeksile ligipääs ilma
piirikontrollita, iga kutsuja tõestab indeksi piiri sees oleku.

**Fakt:** tootja põhjendus ühe lausega: formaalne verifitseerimine on kriitiline
tehnoloogia, kui LLM-id kirjutavad enamiku koodist, ja disain peab skaleeruma koos
mudeli intelligentsusega — targemad mudelid aitavad tõestusi mehhaniseerida. Repos on
kaks Agent Skillsi, et koodimudelit saaks tööriistale suunata. Milline mudel Rattle'i
koodi kirjutas, repos nimetatud ei ole; ainsana on Claude nimetatud GRH tõestuse
kaasautorina (allpool).

## Arvud loendusmeetodiga

- **Fakt:** AnTT teek sisaldab peaaegu kogu Leani Mathlibi: 230 852 tõestatud
  teoreemi 230 940-st, arvutusena 99,96 protsenti, puudu 88. Külm kontrollijooks
  umbes 6 minutit 16 tuumal tootja mõõtmisel.
- **Fakt:** Leani tõestus üldistatud Riemanni hüpoteesist (Levent Alpöge koos
  Claude'iga) tõlgiti AnTT-sse 1,4 GB tõestusterminitena ja kontrolliti; tootja
  märgib ise, et see ei ole eelretsenseeritud. Kontrollimine tõestab tõestuse
  kooskõla väitega, mitte väite õigsust.
- **Fakt:** tõestatud zlib pakib faile lahti tootja esialgsel mõõtmisel umbes 1,5x
  kiiremini kui libdeflate, ka inline AVX-512 assembler on tõestatud; kolm
  implementatsiooni sama umbes 500-realise spetsifikatsiooni vastu. Sõltumatut
  kordust ei ole.
- **Fakt:** kolm eesmärki README-s: õigsus, debug-buildid 10x kiiremad kui Rustil
  ja inkrementaalne ehitus alla 100 ms muudatusest binaarini, binaarid LLVM O3
  tasemel tõestatud self-hosted backendiga. Kiiruse kohta ajatabelit repos ei ole;
  10x on eesmärk, mitte mõõtmine.
- **Fakt:** kompilaatori bootstrap võtab 4–6 tundi 12 tuumal ja 32 GiB mäluga,
  arvutusena 48–72 tuumatundi; kompilaatori või loogika muudatuse järel uuesti
  ehitus umbes 45 minutit, testid tahavad 100 GB ja jooksevad 90 ja 45 minutit.
  Release-binaare ei ole, ehitad lähtekoodist.
- **Fakt:** 19.12 seisuga repos 6 555 tähte, Hacker Newsi lõim 467 punkti ja 324
  kommentaari (loendus 19.12, teisejärguline allikas).

## Kus usaldus lõpeb (threat model)

**Fakt:** repos on threat model fail, mis nimetab usaldatud baasi. Tõestused lõpevad
x86 ja Linuxi mudeli juures, mille vastavus päris riistvarale on testitud, mitte
tõestatud. Usaldatud on: AnTT kernel, elaboraator ja vahemälu (keegi ei ole kernelit
rida-realt lugenud, tootja sõnul), frontend (pinnapealsel keelel semantikat ei ole,
tõestused käivad MIR-i kohta — frontend'i viga tõestab vale programmi), loogika
definitsioonid ja standardteegi lepingud, masinamudel, driver ja `rattle`
käivitatav fail ise, sest see lingib AnTT ja musli. Borrow-checker ja
tõestusgeneraator usaldatud ei ole, sest AnTT kontrollib nende väljundit.
C-kutsed muudavad deklareeritud lepingud aksioomideks ja üks vale aksioom tühistab
kõik garantiid, ka mäluturvalisuse.

**Fakt:** Anthropicu enda testirekord samas failis: AI-agendid pandi peaaegu kogu
`rattle/` kausta ründama ja auditeerima (mitte AnTT-d ega masinamudelit). Audit ei
leidnud valekompileerimisi tõestatud backendis ilma võõrkoodita programmidel, aga
leidis kümneid vigu frontend'is, võõrkoodi toes ja lepingutes; osa on ikka lahti ja
loetlemata ning iga otsing on midagi leidnud. Frontend kompileerib mõned programmid
vaikselt valesti. Teadaolevad augud: aegunud AnTT vahemälud, mida autorid tunnistavad
korra kasutanud vale lepingu tõestamiseks prover'i samme käsitsi jooksutades.

**Fakt:** 19.12 avaldas väline arendaja kolm parseri süntaksiviga: parser vastab
spetsifikatsioonile, aga spetsifikatsioon lükkab tagasi programme, mida autorid
tõenäoliselt tahtsid lubada (hint enne literaali, trait lepingu märksõna nimega,
target-klausel pärast piiranguid). Anthropicu vastust ei olnud; autor ei ehitanud
kompilaatorit vigade kordamiseks uuesti.

**Fakt:** garanteeritud on kitsam kui "õige": usaldatud baasi terviklikkuse korral
ei ole programmil undefined behaviour'it ühegi sisendi ega lõimejärjestuse korral,
ta täidab `main` lepingu ja lõpeb, kui `main` on totaalne, ükski lõim ei nälgi ja
Linux vastab. Stacki või heap'i ammendumisel võib ta ikka katkeda ja backend'i
teoreem lubab stack overflow'd igal kutsel, nii et ülevoolav programm rahuldab
kohe iga lepingu. Aja, mälu ja kõrvalkanalite kohta midagi ei väideta.

## Piir keele ja mudeli vahel registris

**Teooria:** Rattle on kontrollijate klassi (pakk 106) uus liik: deterministlik
tõestuskontrollija, mille sisend on kood + leping ja väljund on jah/ei koos
tõestusega, mitte skoor. Erinevus kohtunikmudelist: kontrollija ei ole keelemudel
ja tema viga ei ole juhuslik, vaid koondub usaldatud baasi — kernel, frontend,
mudel. Register vajab kontrollija kaardile välju: usaldatud baasi loend, tõestuse
lõpp-punkt (mudel vs riistvara), spetsifikatsiooni autor (inimene või mudel) ja
kas spetsifikatsioon ise on kontrollitud. Parseri kolm viga näitavad sama, mida
pakk 189 tabeli hügieenist: tõestus käib artefakti kohta, mille keegi kirjutas,
mitte kavatsuse kohta.

**Tõenäoline:** kuna hooldust ja panuseid ei lubata, on Rattle signaal, mitte
toode: Anthropic näitab, millist tööriista ta ootab ajastul, kus mudel kirjutab
koodi, ja jätab selle teistele üles võtta. Vastuvõtt (6 555 tähte kahe päevaga)
mõõdab huvi, mitte kasutust; kasutuse tõend oleks kolmanda osapoole tõestatud
süsteem või hooldatud fork.

**Teooria:** eesti nurk on kaudne: tõestuskeel ei sõltu loomulikust keelest, aga
spetsifikatsiooni kirjutamine jääb inimese või mudeli tööks ja seal kehtib sama
keelemaks nagu mujal. Kui mudel kirjutab lepingud eesti käskluse peale, on
spetsifikatsiooni viga tõenäolisem koht kui tõestuse viga; mõõtmine järjekorda.

## Allikad

- https://traictory.com/news/2026-12-19-anthropic-rattle (threat model, audit, arvud)
- https://aifrontierpost.com/articles/anthropic-rattle-rust-like-verified-language-dec18/
- https://explainx.ai/blog/anthropic-rattle-verified-rust-like-language-antt-proof-checker-x86-model-research-preview-december-2026 (parseri kolm viga)
- https://kivorent.news/stories/anthropic-rattle-verified-rust-like-language (Mathlib 230 852/230 940)
- https://goti.dev/en/feed/2026-12-19-20-ai/ai-20261219-5a77f8cd/ (README tekst)
- https://devrels-dk9.pages.dev/articles/rattle-anthropic-verified-rust-like-language (platvorm, bootstrap)
- https://solved.ro/news/2026-12-19-rattle-anthropic-verified-systems-language/ (bootstrap kolm astet)
