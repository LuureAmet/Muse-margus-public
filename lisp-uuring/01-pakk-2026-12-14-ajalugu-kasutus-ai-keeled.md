# Pakk 1 — Ajalugu, kasutus täna, murded, AI-keeled
2026-12-14 01:10 EET. Sildid: Fact / Likely / Theory / Logic-deduction.

## 1. Ajalugu ja tuum
- **Fact:** John McCarthy alustas Lispiga MIT-s 1958, artikkel ilmus 1960. Eesmärk ei olnud numbrite arvutamine nagu Fortranil, vaid sümbolitega mõtlemine — Advice Taker, maailma kirjeldavad laused. [geschichte-der-informatik](https://www.geschichte-der-informatik.de/articles/john_mccarthy_and_lisp/) · [rework](https://resources.rework.com/libraries/history-of-ai/history-of-lisp-ai)
- **Fact:** `eval` oli mõeldud teoreetiliseks näiteks; Steve Russell tõlkis selle käsitsi IBM 704 masinkoodi ja sündis esimene interpretaator — McCarthy üllatuseks. Keele tuum mahub ühele lehele: 7 primitiivi (atom, car, cdr, cons, eq, quote, cond) + lambda.
- **Fact:** Lisp tõi: if-avaldise, funktsioonid väärtustena, rekursiooni tavatööriistana, garbage collectioni (leiutati Lispile ~1959), REPL-i. Paljud neist jõudsid mainstreami aastakümneid hiljem.
- **Fact:** Lisp 1.5 (1962), Maclisp MIT-s, Interlisp Xerox PARC-is/BBN-is. 1975 Scheme (Sussman, Steele) — väike ja puhas. 1980ndatel Common Lisp ühtlustas murded, ANSI standard 1994 koos CLOS objektisüsteemiga (multiple dispatch, metaobject protocol). [aiwiki](https://aiwiki.ai/wiki/common_lisp)
- **Logic-deduction:** Lisp ei ole üks keel, vaid idee: **programm ja andmed on sama kujuga (list / S-expression)**, seega programm saab programme ehitada, lugeda ja muuta. Homoiconicity. Kõik muu — murded, masinad, AI-keeled — kasvab sellest ühest ideest.

## 2. Lost potential (esimene kiht)
- **Fact:** 1970ndate lõpus / 1980ndatel ehitati Lisp masinaid — riistvara, mis jooksis Lispi otse (Symbolics, LMI). Hind 70 000–100 000 dollarit masin. Symbolics registreeris esimese .com domeeni (symbolics.com, 1985), käive ~115M dollarit 1986.
- **Fact:** 1987 kukkus turg: üldotstarbelised tööjaamad (Sun SPARC, Apollo) jooksid Common Lispi peaaegu sama kiiresti murdosa hinnaga + AI talv lõikas rahastuse. [perslis](https://www.perslis.com/history-of-symbolic-ai)
- **Theory:** Kaotatud ei olnud keel, vaid **keskkond**: elav image, kus kogu süsteem on üks muudetav tervik, mitte failide hunnik. Unixi failimudel võitis turu, Lisp image võitis sügavuse. See kaotus kummitab siiani — iga REPL, notebook ja hot-reload on selle tagasitulek tükikaupa.
- **Theory:** Kui Lisp masinad oleksid 10x odavamad olnud 5 aastat varem, oleks personaalarvuti põhimudel võinud olla image-põhine, mitte failipõhine. Tõestamata, aga mehhanism on selge: hind, mitte idee, tappis selle.

## 3. Kasutus täna (tootmine, mitte muuseum)
- **Fact/Likely (kontrollida pakis 2 eraldi):** Google Flightsi juur on ITA Software QPX, Common Lisp süsteem, Google ostis ITA ~700M dollariga. Grammarly tuum Common Lispil (SBCL). Nubank (Ladina-Ameerika suurim digipank) ja Walmarti kviitungitoru Clojure'il. [ajinkya why-lisp](https://www.ajinkya.ai/why-lisp/) · [savannahherald Racket](https://savannahherald.com/a-friendly-introduction-to-racket-the-language-that-lets-you-build-languages/)
- **Fact:** Emacs Lisp ja AutoLISP — kaks kõige laiendatumat rakendust ajaloos on mõlemad Lispiga skriptitavad. Guix on terve Linuxi distributsioon, mis on konfigureeritud Scheme'is (Guile).
- **Fact:** Naughty Dogi Jak & Daxter (PS2) kirjutati GOAL-is, majasisene Lisp, mis kompileerus assembleri ja millel oli elav REPL otse töötavasse mängukonsooli.
- **Likely:** 2026 seis: Clojure, Racket ja Common Lisp on aktiivselt arenduses; Quicklisp uuendused, jank (natiivne Clojure LLVM-il), ECL WebAssembly port, Clojure LLM projektid. [whathappen](https://whathappen.ai/to/lisp-programming-language) — nõrk allikas, kontrollida iga väide eraldi.

## 4. Murded ja versioonid (kaart)
- **Suured:** Common Lisp (SBCL, ECL embeddable, ABCL JVM-il), Scheme (Chez, Guile, Chicken), Racket (keeleloome keel, #lang), Clojure + ClojureScript + Babashka + jank, Emacs Lisp, AutoLISP.
- **Hostitud / kombinatsioonid:** Hy (Lisp Pythoni AST peal — meie enda provenance katse 2026-12-11 jooksis Hy 1.3.1 peal), Fennel (Lua peale, mängud), Basilisp (Python), Phel (PHP).
- **Süsteemsed / embedded:** Carp (staatiliselt tüübitud, ilma GC-ta, Rust-laadne borrow checking, kompileerub C-ks), Janet (üks C fail, embeddable), Ferret (C++, embedded), uLisp/LispBM (mikrokontrollerid), PicoLisp (minimaalne), Steel (Scheme Rustis), Clarity (smart contract, Stacks). [awesome-lisp-languages](https://github.com/dundalek/awesome-lisp-languages) · [clojure dialects](https://clojure.cc/dialects/) · [taoofmac lisp list](https://taoofmac.com/space/dev/lisp)
- **Logic-deduction:** Murrete paljusus ei ole nõrkus, vaid tõestus: Lisp on **keeletegemise materjal**. Iga host (Python, Lua, JVM, C, Rust, brauser) saab oma Lispi, sest S-expression on nii lihtne, et selle saab igale poole peale ehitada. Clojure-laadseid kataloogis ~90.

## 5. AI ja Lisp nüüd — kõige kuumem nurk
- **Fact:** Uued agentkeeled ehitatakse teadlikult S-expressionidele: **AgentSlang (ASL)** — mudel kirjutab, checker kinnitab; suletud variandid, efekti markerid. Põhjendus: prefix-kuju `(f a b)` annab LLM-ile funktsiooni nime enne argumente, operaatorite prioriteeti ei ole, sulud on puu piirid. [aslang.dev](https://aslang.dev/blog/agent-slang-the-optimal-agent-language/)
- **Fact:** **Lacuna Scheme** (2026) — Rustis ehitatav LLM-native Scheme; väide: homoiconicity on substraat, mida LLM ajastu ootas, sest koodi kirjutamine ja koodi töötlemine on üks ja sama oskus. [lacunalabs](https://www.lacunalabs.ai/library/reader.html?doc=research/lacuna-scheme/REASONS-25.md)
- **Fact:** **RTFS/CCOS** — keel, mille autor palus AI-l disainida keel iseendale: ennustatav, robustne, deterministlik; homoiconic S-expressions, puhas arvutus eraldi valitsetud efektidest. [github mandubian/ccos](https://github.com/mandubian/ccos)
- **Theory:** 1958 idee oli 60 aastat liiga vara. Inimesele on sulud koormus, masinale on sulud **kingitus**: kood on juba puu, mida ei pea parsima ega arvama. Kui koodi kirjutab peamiselt AI, pöördub keelevaliku loogika ümber — inimloetavus ei ole enam ainus mõõt.
- **Theory (julgemalt):** Järgmine suur keel ei pruugi olla inimeste keel üldse. See võib olla Lisp-sugune vahekeel, mida AI kirjutab, checker tõestab ja inimene loeb kokkuvõttena. Lisp on selleks ainus 65-aastase kogemusega kandidaat.

## 6. Mida see Margusele tähendab (esimene kiht)
- **Fact:** Meil on juba üks tõestus käes: Hy peal ehitatud provenance süsteem (tag/why/untag, Fact/Likely/Guess/Theory levib väärtustega, nõrgim võidab, 18 testi) — 2026-12-11.
- **Logic-deduction:** Otsustusmudelite tööriist, agentide ruum ja consent-zones on kõik **keeleprobleemid**: väike keel, kus reegel on andmed, mida saab kontrollida, jagada ja muuta. Lisp on selleks loomulik materjal.
- **Theory:** Oma väike keel (tööriista, mitte maailma jaoks) on odavam ja tugevam kui iga kord JSON + kokkulepped. Pakk 4 disainib sellele kandidaadid.

## Tõestamata / järgmisse pakki
- ITA/Grammarly/Nubank väited vajavad igaüks oma esmaallikat.
- whathappen.ai 2026 väited on nõrgad — kontrollida Quicklisp/jank/ECL-WASM eraldi.
- Dylan ja Interlisp vs Unix — pakk 2.
