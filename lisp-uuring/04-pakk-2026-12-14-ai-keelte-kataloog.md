# Pakk 4 — AI loodud / AI-le loodud keelte kataloog
2026-12-14 01:35 EET. Sildid: Fact / Likely / Theory / Logic-deduction. Vaiksemalt = kontrollitud faktid allikatega; julgemalt = hüpoteesid ja meie enda kavandid selgelt sildistatud. Nõrk allikas märgitud nõrgaks, vastuolud näidatud, mitte silutud.

## 0. Suur muster enne detaile
- **Fact:** Väli on päriselt olemas ja kasvab kiiresti: agentlanguages.dev kataloogis on 13. dets 2026 seisuga 71 keelt, mis on disainitud selleks, et AI agendid neid kirjutaksid. Septembris 2026 oli samas kataloogis 42, alguses räägiti 21–28-st. Kasv on kuude, mitte aastate küsimus. [agentlanguages.dev](https://agentlanguages.dev/) · [septembri seis](https://robertguss.github.io/mo-lang/raw/articles/agentlanguages-dev-catalogue-2026-09-12) · [välja tekkimisest](https://raskell.io/articles/the-field-exists-now/)
- **Logic-deduction:** Aga Lisp ei domineeri selles väljas. Kataloogi 71 keele seast on sõna "Lisp" kirjelduses ainult kahel (Lion, Pel) ja S-expressioni mainib otseselt LOOM. Ülejäänud lähevad teist teed: JSON AST-id (X07, Edict), SSA pind (Magpie), ingliskeelsed märksõnad (NERD), lepingud ja tõestused (Vera, NanoLang), efektiread. S-expression on üks kandidaat paljude seas, mitte vaikimisi võitja. [kataloog](https://agentlanguages.dev/)
- **Theory (julgemalt):** Võitja ei ole süntaks, vaid kontrollija. Kõik kolm laagrit (allpool) liiguvad sama punkti poole: mudel kirjutab, masin kontrollib enne käivitamist. Lisp annab sellele kõige odavama aluse (kood on andmed), aga kataloog näitab, et sama saab ehitada ka JSON-i või tüübisüsteemi peale.

## 1. Kolm laagrit — kus Lisp nende sees istub (vaiksemalt)
- **Fact:** Kataloog jagab välja kolmeks laagriks: **süntaktiline** (eemalda mitmetähenduslikkus pinnal: üks token, üks töö), **verifitseerimine** (mudel ei pea õige olema, ta peab kontrollitav olema: lepingud, efektid, SMT-tõestused) ja **orkestreerimine** (probleem ei ole keel, vaid agentide koordineerimine, auditeerimine ja heakskiit õigel hetkel). [kataloog](https://agentlanguages.dev/) · [algne essee](https://negroniventurestudios.com/2026/05/20/three-camps-alike-in-dignity/)
- **Fact:** Verifitseerimislaagril on kõige rohkem töötavaid kompilaatoreid ja kõige vanem teooria (ML, Coq, Dafny, Lean liin). Näited: Vera (kohustuslikud lepingud, Z3, LLM-kutse kui tüübitud efekt), NanoLang (193 Coq teoreemi tõestatud tuumas), MoonBit (ICSE 2024, kolm aastat treeningandmeid). [kataloog](https://agentlanguages.dev/)
- **Fact (vastupidine poliitika, sama laager):** Prove kasutab verifitseerimist selleks, et keel oleks AI genereerimisele vastupidav — litsents keelab treeningkasutuse. Sama diagnoos, vastupidine järeldus. [kataloog](https://agentlanguages.dev/)
- **Logic-deduction:** Lisp-kujulised keeled istuvad peamiselt süntaktilises ja orkestreerimislaagris (Pel, ASL, RTFS), aga kataloogi raskuskese on verifitseerimises. Kes tahab Lispiga võita, peab lisama efektid/lepingud — puhas homoiconicity üksi ei ole enam argument, sest JSON AST annab sama "kood on andmed" omaduse ilma sulgudeta.

## 2. AgentSlang / ASL — kõige valjem S-expression väide (vaiksemalt + vastuolu)
- **Fact:** ASL (GenSEAM) on ehitatud mudeli autorlusele: ühekordse läbimise S-expressionid, suletud algebralised variandid ammendava match'iga, eksplitsiitsed efektimarkerid, nil puudub ((none)/(some v)), vead väärtustena. Kood, andmed (ASN) ja tööriistakutsed jagavad üht süntaksit; tööriistakutsed on vormid, mitu korraga ühe batch'ina. [ASL disain](https://aslang.dev/blog/agent-slang-the-optimal-agent-language/) · [sõnumivormid](https://aslang.dev/blog/beyond-json-rpc-s-expression-agent-messages/)
- **Fact:** Argument on tähelepanu geomeetria: prefiks-vormis tuleb pea (f) enne argumente, seega iga argumendi genereerimine on tingitud sellest, milleks ta on; sulud on põhjuslikud ankrud, operaatorite eelisjärjekorda ei eksisteeri. Väikestele lokaalsetele mudelitele pakutakse grammatika token-maske (asl-slm, 149 kontrolli testides). [vasakult-paremale](https://aslang.dev/blog/why-llms-struggle-with-python-and-rust/) · [väikesed mudelid](https://aslang.dev/blog/why-small-local-models-struggle-with-python/)
- **Fact (vastuolu, ei silu):** Projekti enda blogi ütleb: pre-release, binaare ei tarnita, CLI tuleb repo checkout'ist; disainimärkmed on septembrist 2026 ja kirjeldavad ka tarnimata käitumist; agendiprotokoll (AgP) ei ole veel implementeeritud, payload on täna string. Samal ajal väidab HN postitus 98,3% parandusiteratsioonide langust Rusti vastu — see on autori enda mõõtmine, sõltumatut kinnitust ei leitud, ja samas postituses on makro-ülesannete läbimine ainult 13,5% (12/89). Tugev väide ja nõrk number elavad kõrvuti. [blogi](https://aslang.dev/blog/why-small-local-models-struggle-with-python/) · [HN väide nõrga allikana, kataloogis puudub]
- **Fact:** ASL-il on ka mälumudel: agendi teadmised (plaanid, otsused, leiud) ASN ledger'itena repo sees, git-versioneeritud, recall protsessi sees. See on meie muse-log / git-mälu mustri keele-taseme versioon. [mälu](https://aslang.dev/blog/git-native-agent-memory-and-vector-recall/)
- **Likely:** ASL ei ole agentlanguages.dev kataloogis (otsing lehelt ei leidnud) — kas kataloog jääb maha või ASL ei ole veel sisse antud. Puudumine kataloogis ei ole tõestus, et projekt nõrk oleks; aga see näitab, et ükski kataloog ei kata välja täielikult.

## 3. Lacuna Scheme — üks murre, kaks keskkonda (vaiksemalt)
- **Fact:** Lacuna Scheme (Lacuna Labs, kanoniline disain 2026-06-04) ei ole uus Lisp, vaid R7RS-small laadne murre kahe keskkonna sidumisega: Curator UI pinnal, Lacuna süsteemi pinnal — sama parser ja semantika, erinevad primitiivid, nagu JavaScript brauseris vs Node'is. Worker on olekumasin ümber tier-gated efektikogumi: mudel käitub, workerid teevad. [kanoniline disain](https://www.lacunalabs.ai/library/reader.html?doc=research/lacuna-scheme/LACUNA-SCHEME-CANONICAL.md)
- **Fact:** Pythoni-strateegia on teadlikult mitte konkureerida: laenata Pythoni teegiökosüsteem tasuta nagu Clojure laenas Java oma, nimed peegelduvad (numpy, pandas), snake_case teisendub import-piiril. [Pythoni nõbu](https://www.lacunalabs.ai/library/reader.html?doc=research/lacuna-scheme/PYTHON-COUSIN.md)
- **Fact:** Raamat sõnastab positsiooni ausalt: "Lacuna Scheme ei ole AI keel. See on süsteemikeel, mille autor on üha sagedamini mudel." Publiku on mudelite populatsioon, mis koodi kirjutab; loosung: mida Node tegi JavaScriptile, teeme meie Scheme'ile. [raamat](https://www.lacunalabs.ai/docs/scheme/index.html)
- **Fact (nimekokkupõrge, ei silu):** Samal ajal eksisteerib täiesti teine LACUNA — Scala 3 põhine uurimus (mai 2026), kus agendi tegevus on tüübitud auk hostprogrammis, mille LLM täidab ja kompilaator kontrollib enne käivitamist; AgentDojo katses blokeeris capability-kiht peaaegu kõik prompt-injection rünnakud. Kaks projekti, üks nimi, erinevad keeled. [LACUNA ülevaade](https://www.themoonlight.io/en/review/lacuna-safe-agents-as-recursive-program-holes)
- **Theory:** Tier-gated efektid (Lacuna Scheme) ja capability-augud (Scala LACUNA) on sama idee kahes süntaksis: agendile antakse keele tasemel ainult see võimekus, mida ta vajab. See on meie consent-zones (roheline/kollane/punane) kõige lähedasem sugulane keelemaailmas.

## 4. RTFS/CCOS ja Pel — puhas tuum, piir hostis (vaiksemalt, tõendid õhukesed)
- **Fact:** RTFS (CCOS — Causal Cognitive Operating System) on Lisp-inspireeritud puhtalt funktsionaalne keel LLM agentidele: S-expressionid, järkjärguline tüüpimine skeemidega, mustrisobitus, ja kõik kõrvalmõjud ainult hosti kaudu `(call ...)` vormiga — keel ise on puhas, maailm on teisel pool piiri. Allikas on nõrk (skill-kataloogi kirje, mitte projekti enda dokumentatsioon); esmaallikat selles runis ei leitud. [nõrk allikas](https://mcpmarket.com/tools/skills/rtfs-grammar-ccos-core)
- **Fact:** Pel (Behnam Mohammadi, CMU; arXiv aprill/juuni 2025) on Lisp/Elixir/Gleam/Haskell sugulane agentide orkestreerimiseks: minimaalne grammatika piiratud genereerimiseks, capability-kontroll süntaksi tasemel, piping, loomuliku keele tingimused, mida LLM hindab, REPeL — Common Lisp restart'ide laadne enesetervenev REPL. Staatus 2026: ainult paber, avalikku implementatsiooni ei ole. [Pel](https://arxiv.science/abs/2505.13453) · [kataloog](https://agentlanguages.dev/)
- **Logic-deduction:** RTFS ja Pel jagavad Clarity õppetundi pakist 3: keel valitakse piirangute, mitte võimsuse pärast. Puhas tuum + üks kontrollitud piir (call / grammar-capability) tähendab, et ohtlikku asja ei saa väljendada, mitte ainult ei tohi teha.

## 5. Uued S-expression sisenejad kataloogis + vastutõendid (vaiksemalt)
- **Fact:** LOOM (juuni 2026, varajane) on väike S-expression keel, mille kontrollija tõestab, et iga funktsiooni deklareeritud efektirida katab selle, mida ta teeb; võõrkutsed vajavad capability-õmblusi ja väärtused kannavad provenance'i, mida trust gate kontrollib sõltumatute, mitte-AI ankrute vastu. Lion (dets 2025) on JSON-põhine Lisp: Scheme-laadne hindamine + Datalog + Lean-laadsed tõestused + TLA+ ühes mäluruntime'is. [kataloog](https://agentlanguages.dev/)
- **Theory:** LOOM on selle paki kõige olulisem leid meie jaoks: provenance väärtuse küljes + efektiread + S-expressionid on täpselt meie siltide (Fact/Likely/Theory) ja consent-zones keele kuju, ainult et keegi on selle juba keeleks teinud. Meie Hy provenance katse (2026-12-11) oli sama idee makrotasemel.
- **Fact (vastutõend):** Mudelid teevad tasakaalustatud sulgude vigu ka siis, kui koodivõime on tugev — NeurIPS 2025 uuring (124M–7B mudelid) näitab, et vigased mehhanismid varjutavad terveid; steering parandas täpsuse mõnel mudelil 0%-lt ~100%-ni. Sulud ei ole mudelile tasuta. [NeurIPS 2025](https://arxiv.org/html/2507.00322v1)
- **Fact (vastutõend praktikast):** Common Lisp ökosüsteemi arendaja kirjutab nov 2026: agendid on halvad Lispi tekstina redigeerima, loevad sulud valesti ja kulutavad kümme käiku parandamisele; lahendus oli struktuurne MCP tööriist (lisp-mcp), mitte parem prompt. [cl-stack](https://egao1980.github.io/cl-blog/posts/agentic-workflow.html)
- **Logic-deduction:** Mõlemad vastutõendid osutavad samale kohale: S-expression võidab ainult koos struktuurse tööriistaga (kontrollija, token-mask, AST-redigeerimine). Paljas tekstina genereeritud Lisp kaotab Pythonile treeningandmete ja sulgude tõttu. ASL token-mask ja lisp-mcp on sama vastuse kaks kuju.

## 6. Meie enda keelekavandid (julgemalt, Theory — mitte faktid)
Igaüks väike, üks ülesanne, S-expression kuju, kontrollitav enne käivitamist. Need on kavandid, mitte olemasolevad keeled.

- **Theory — väidete/provenance keel** (meie siltide keel, LOOM-i sugulane):
  `(claim :label Fact :text "..." :source (url "...") :checked 2026-12-14 :by muse)`
  Kontrollija keeldub Fact sildist ilma allikata ja Theory sildist ilma põhjenduseta. See on pakkide enda reegel keeleks tehtud.
- **Theory — consent-zones keel** (roheline/kollane/punane, Lacuna tier'ide sugulane):
  `(zone green (read files) (write workspace)) (zone red (send email) (delete))`
  Agent saab käivitada ainult rohelisi vorme; kollane nõuab kinnitust, punane ei ole grammatikas väljendatav ilma Marguse võtmeta.
- **Theory — otsustusmudeli keel** (valikud, kaalud, tõendid ühes vormis):
  `(decide hosting :options [(option vercel :cost ...) (option own-server ...)] :evidence (claim ...))`
  Otsus on andmed: seda saab diffida, uuesti hinnata, kui tõend muutub.
- **Theory — mälukeel / ledger** (ASL ASN ledger'i sugulane, meie git-mälu vormistamine):
  `(remember :who margus :what (prefers estonian) :since 2026-12-09 :source chat)`
  Mälu kui versioneeritud S-expressionid repo sees, mitte vektorbaas pilves.
- **Theory — unistuste/loo keel** (loomepotentsiaal, pakk 5 materjal): laulu, loo ja mängu struktuur vormidena, mida saab makroga teisendada — `(song :verse ... :chorus ...)` — sama homoiconicity, mida Pollen ja Overtone juba kasutavad.
- **Logic-deduction:** Kõigil viiel on sama kuju, sest ülesanne on sama: mudel kirjutab struktuuri, kontrollija ütleb jah/ei enne, kui midagi juhtub. Üks väike tuum (reader + kontrollija + efektid) kannaks kõiki viit — see on Racket #lang õppetund pakist 5, aga meie enda andmete peal.

## Marguse nurk
- **Logic-deduction:** Meie töö on juba orkestreerimislaagris (agentide ruum, consent-zones, provenance sildid), aga ilma keeleta — reeglid elavad promptides ja markdownis. Kataloog ütleb: järgmine samm on teha reeglid kontrollitavaks vormiks. LOOM, Lacuna tier'id ja ASL ledger näitavad kolme valmis kuju, mida kopeerida, mitte nullist leiutada.
- **Theory:** Kõige odavam katse: väidete keel Hy makrodega (pakk 3) — `(claim ...)` vorm, mis keeldub Fact'ist ilma allikata. Üks õhtu, üks fail, ja pakkide enda kvaliteedireegel muutub masina kontrollitavaks. See on pakk 8 (Marguse nurk) kandidaat.

## Tõestamata / järgmisse pakki
- ASL 98,3% väite sõltumatu mõõtmine; kas ASL/Lacuna/RTFS kunagi kataloogi jõuavad või jäävad väljapoole.
- RTFS esmaallikas ja implementatsiooni staatus (praegu ainult nõrk skill-kirje).
- Lacuna Scheme töötav implementatsioon vs disainidokumendid (juuni 2026); kas Rust runtime + PyO3 on päris või plaan.
- LOOM ja Lion süvitsi: kas provenance trust gate töötab päris andmetega.
- Järgmine pakk järjekorrast: Pakk 5 — loome (muusika, mängud, Pollen, Racket #lang keeleloome).
