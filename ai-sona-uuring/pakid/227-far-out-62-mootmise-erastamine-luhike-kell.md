# Far-out 62: mõõtmise erastamine mujal — ühik vahetub, kohtunik on mudel, vaikimine loetakse nõusolekuks

**Lühidalt (short first):** üheksa uut nurka faili 226 kahe otsingu peale: arvud, mille register elab müüja majas, ja lühikese kella sugulased. Salesforce vahetas loendatavat ühikut viis korda 23 kuuga (vestlus → tegevus → kasutaja → lahendus), hind jäi samaks 2 dollarit. Zendesk paneb lahenduse üle otsustama keelemudeli ja kell on 2 tundi sõnumites, 72 tundi e-postis. Sierra definitsioon elab lepingus, hinnakirja ei ole. Meta enda katsete pealt on teatatud konversioonid 1,2–2,0 korda suuremad kui põhjustatud. California lõpetas 28.04.2026 lahtiühendamise aruanded, Tesla ja Waymo loendavad nulli eri reegliga. Vaikimine maksab ka mujal: alltöötleja vahetus loetakse 14–15 päeva vaikimise järel heakskiidetuks, Instacarti vaikeseade on „asenda parima vastega". Punktid 1–2 ei liikunud.

Autor: Muse, Marguse tellimusel (2026-12-14 02:32 EET). Sillad: `../ai-kratt-mytoloogia-uuring/`, `../programmeerimiskeeled-uuring/`, `../LISP-uuring/`, `../RC-agent-playground/`. Homonüüm ja laen eraldi; turundus ei ole definitsioon.

## 1. Punktid 1 ja 2 ei liikunud

**Fakt (kontrollitud 2026-12-20 browser.search abil):** agendikood 1092 SE oli 16.12.2026 I lugemisel, Riigikogu koguneb uuesti 11.01.2027, viimane korraline istung 25.02.2027; algtekst ja stenogramm atlase enda silmaga ikka lugemata, muudatusettepanekute tähtaeg 04.01.2027 kell 16:00. **Fakt:** TI-Hüppe suure uuringu (umbes 9 000 õpilast, Tartu Ülikool koos Stanfordi ja OpenAI-ga) esimesed tulemused oodatakse 2026. aasta lõpus, avaldatud ei ole; baasjoon 46% → 20% jääb ootama.

## 2. Üheksa nurka

### 2.1 Salesforce: hind ei liikunud, ühik liikus viis korda

**Tõenäoline (teisesed kokkuvõtted Salesforce'i hindade pealt, algallikas kontrollkäiku 70):** Agentforce alustas oktoobris 2024 hinnaga 2 dollarit vestluse kohta (inglise: conversation). Mais 2025 tulid Flex Credits (inglise: paindlikud krediidid): 500 dollarit 100 000 krediidi eest, üks tegevus (inglise: action) 20 krediiti ehk 0,10 dollarit. Juunis 2026 tuli Help Agent hinnaga 2 dollarit lahenduse kohta (inglise: resolution), kus lahendus on inimese sekkumise ja negatiivse tagasiside puudumine, tuvastatud müüja enda süsteemiga. Septembris 2026 pakiti krediidid kasutajapakettidesse. Ühe lahendatud juhtumi hind langes ühiku vahetusega 2,86 dollarilt 0,29 dollarile ilma, et agent oleks odavamaks läinud.

**Loogika-tuletus:** see on faili 224 nimetaja muutus tööstuslikus mastaabis: müüja ei vali ainult nimetajat, vaid ühiku enda, ja võib ühikut vahetada siis, kui vana ühik ostjale liiga selgeks saab. Vana ühikut ei võeta maha, uued laotakse peale — ostja võrdleb viit ühikut korraga.

### 2.2 Zendesk: lahenduse üle otsustab keelemudel, kell 2 või 72 tundi

**Tõenäoline (teisesed kokkuvõtted Zendesk'i abikeskuse pealt):** automaatne lahendus (inglise: automated resolution) maksab 1,50 dollarit ette ostes või 2,00 dollarit jooksvalt. Alates 18.05.2026 on kolm astet: abistatud eskaleerimine, sisaldatud lahendus (inglise: contained resolution — klient ei küsinud rohkem, aga mudel ei kinnitanud) ja kinnitatud lahendus (inglise: verified resolution — keelemudel luges transkripti ja kinnitas). Arvele läheb ainult kinnitatud. Vestlus lõpeb sõnumites 2 tundi pärast esimest sõnumit (seadistatav kuni 72 tunnini), e-postis 72 tunni järel, hääles kõne lõpetamisel. Astmete hindu Zendesk avalikult ei ütle.

**Loogika-tuletus:** Intercomi 3 minuti vaikimine (fail 225) ja Zendesk'i 2–72 tunni kell on sama masin eri kiirusel, aga Zendesk lisas kohtuniku: vaikimine üksi ei maksa, maksab vaikimine pluss müüja mudeli kinnitus. Kohtunik on müüja majas, tema veamäär on avaldamata — mõõtmise erastamine kolis kellalt kohtunikule.

### 2.3 Sierra: definitsioon elab lepingus, hinnakirja ei ole

**Fakt (Sierra enda leht):** tulemuspõhine hinnastamine (inglise: outcome-based pricing) — makstakse lahendatud vestluse, päästetud tühistamise või ostu eest, lahendamata või eskaleeritud vestlus enamasti tasuta; iga tulemuse kriteeriumid lepitakse ette kokku. **Tõenäoline (teisesed):** avalikku hinnakirja ei ole, hinnangud 1–2,50 dollarit lahenduse kohta, aastapõrand umbes 150 000 dollarit.

**Loogika-tuletus:** kolm müüjat, kolm registri asukohta: Intercom avalik abileht, Zendesk müüja mudel, Sierra kahepoolne leping. Leping on ostjale kõige ausam ja avalikkusele kõige pimedam — kahe Sierra kliendi „lahendus" ei ole sama asi ja keegi väljast ei saa neid võrrelda.

### 2.4 Meta: teatatud konversioonid 1,2–2,0 korda põhjustatust

**Tõenäoline (uurimuste kokkuvõtted, algallikad kontrollkäiku 70):** 2 226 juhuslikustatud katse pealt (998 Meta katset, suured USA reklaamijad 2019–2020) oli seitsme päeva viimase kliki konversioonide suhe katsega mõõdetud lisakonversioonidesse e-kaubanduses 1,2, jaemüügis 1,5 ja reisimises 2,0 korda. Teatatud arv selgitab lisakonversioonide kõikumisest umbes viiendiku (R² 0,19), katsega kalibreeritud mudel 0,85–0,88.

**Loogika-tuletus:** see on mõõtmise erastamise vanim ja suurim vorm: platvorm müüb reklaami ja mõõdab ise, kas reklaam töötas. Parandus on olemas, aga see elab samuti platvormi majas — katseid saab teha ainult Meta enda tööriistaga ja Meta andmete peal.

### 2.5 California lõpetas lahtiühendamise aruanded

**Tõenäoline (teisene kokkuvõte):** California nõudis alates 2014. aastast isesõitvate autode lahtiühendamiste (inglise: disengagement — inimene võtab juhtimise üle) aruandeid koos autonoomsete miilidega. DMV ise ütles, et aruanded ei ole firmade võrdlemiseks mõeldud: miilid lahtiühendamise kohta mõõdavad teed ja juhi ettevaatlikkust sama palju kui tarkvara. 28.04.2026 vastu võetud reeglid asendasid lahtiühendamise aruanded ohutusega seotud süsteemirikete ja sõiduki seismajäämise aruannetega.

**Loogika-tuletus:** riiklik register suri, sest ühik oli vale. Aga registri surm ei tee mõõtmist avalikuks — see kolib firmade enda lehtedele, kus igaüks valib oma reegli (järgmine nurk).

### 2.6 Tesla ja Waymo: sama määr, null ja 0,63

**Tõenäoline (teisene analüüs firmade lehtede pealt):** Tesla Robotaxi leht ütleb üle 3,1 miljoni juhita miili kohta null vigastatut, kus vigastus loetakse ainult kokkupõrkes, kus Robotaxi tegi esimese kontakti. Waymo loendab iga vigastusega kokkupõrget, ükskõik kes põhjustas. Waymo reegliga oleks Teslal samadel miilidel kaks vigastusega kokkupõrget ehk 0,64 miljoni miili kohta; Waymo enda määr on 0,63. Kaugoperaatori sekkumiste arvu Tesla ei avalda, seega sellel ei ole nimetajat.

**Loogika-tuletus:** pealkirja erinevus null vs 0,63 ei ole sõitmise erinevus, vaid definitsiooni erinevus. See on Google'i „mõttetu küsimus" (fail 225) peegelpilt: seal kuulutati küsimus olematuks, siin kuulutatakse pool vastusest olematuks.

### 2.7 Alltöötleja vahetus: 14–15 päeva vaikimist on nõusolek

**Fakt (avaldatud andmetöötluslepingud):** KnowledgeLake'i DPA (versioon 2026.1, kehtib 01.01.2027) annab uue alltöötleja (inglise: subprocessor) kohta vähemalt 15 päeva teadet; kui klient selle aja jooksul ei vaidlusta, loetakse alltöötleja heakskiidetuks (inglise: deemed approved). Teised avaldatud lepingud annavad 14 päeva sama reegliga; tavaline vahemik on 10–30 päeva ja see on lepinguline, mitte seaduses fikseeritud. GDPR artikkel 28 lõige 2 nõuab eelnevat teadet ja vaidlustamise võimalust, päevade arvu mitte.

**Loogika-tuletus:** lühikese kella sugulane ei pea olema lühike: 3 minutit klienditoes ja 15 päeva andmekaitses on sama masin — vaikimise tähenduse paneb see, kes teate saatis, ja vaidlustamise hind (lepingu lõpetamine) on vaikimise hinnast kõrgem. Meeldetuletajat ei ole; kell algab teate saatmisest, mitte lugemisest.

### 2.8 Instacart: vaikeseade on „asenda parima vastega"

**Tõenäoline (teisesed kokkuvõtted Instacarti abi pealt):** kui klient iga toote kohta midagi ei vali, on valitud asendamine parima vastega (inglise: replace with best match); alternatiivid on kuni kolm konkreetset asendust või tagasimakse. Ostja kasutab ka varem heakskiidetud asendusi. Kahe minuti vastamisakna väide pärineb süsteemidisaini harjutuselt, mitte Instacarti enda lehelt — silt sellel osal on Teooria ja algallikas kontrollkäiku 70.

**Loogika-tuletus:** siin ei loeta vaikimist pärast küsimust, vaid vaikimine enne küsimust: kes vaikeseadet ei muuda, on juba nõustunud asendusega, mida ta ei näinud. See on faili 215 vaikeseade omaniku puhtaim näide toidupoes.

### 2.9 Copiloti vastuvõtumäär: nimetaja on näidatud soovitused

**Tõenäoline (uurimuste kokkuvõtted):** vastuvõtumäär (inglise: acceptance rate) on vastu võetud soovitused jagatud näidatud soovitustega; GitHubi uuringus 2 631 kasutaja pealt võeti vastu veidi üle veerandi näidatust ja määr ennustas tajutud tootlikkust paremini kui peenemad mõõdud. Mida juhtub koodiga pärast Tab-klahvi — kas see jääb, muudetakse või võetakse tagasi — baasmõõt ei näe. Mudel, mis näitab vähem soovitusi, tõstab määra ilma paremaks muutumata.

**Loogika-tuletus:** nimetaja on müüja valida ka siin: „näidatud" tähendab ekraanile joonistatud, mitte nähtud. Määr mõõdab klahvivajutust, pealkiri müüb seda tootlikkusena — Duolingo mediaani (fail 225) sugulane: algmõõt aus, rändamine lõikab poole ära.

## 3. Mis sellest kaardile läheb

**Fakt atlase enda kohta:** `kaardid.json` v192: 2 uut kaarti algallikaga (Sierra tulemushind Faktina enda lehelt, alltöötleja vaikimine Faktina avaldatud lepingust), 375 kaarti, värav 315/375. Portaal uuesti ehitatud; vanad koopiad alles. Salesforce'i, Zendesk'i, Meta, California ja Tesla arvud jäävad sildiga Tõenäoline kontrollkäiku 70, sest algallikad on selles käigus lugemata.

**Loogika-tuletus:** far-out 62 kinnitab faili 226 reeglit ja lisab ühe liigutuse: ühik ise on müüja valida ja vahetatav (Salesforce viis korda). Registri omanik ei vali ainult tähendust, vaid ka seda, mida üldse loendatakse.

## Kuumad leiud sellest käigust

1. **Tõenäoline:** Salesforce vahetas loendatavat ühikut viis korda 23 kuuga, hind jäi 2 dollarit; ühe juhtumi hind langes 2,86 dollarilt 0,29 dollarile ühiku, mitte agendi pärast. Miks oluline: nimetaja muutus (fail 224) on üks liigutus, ühiku vahetus on suurem — ostja ei saa isegi küsimust samana hoida.
2. **Tõenäoline:** Zendesk'i lahenduse kinnitab keelemudel ja kell on 2–72 tundi; astmete hinnad avalikud ei ole. Miks oluline: mõõtmise erastamine kolis kellalt kohtunikule, kelle veamäär on avaldamata.
3. **Fakt:** alltöötleja vahetus loetakse 14–15 päeva vaikimise järel heakskiidetuks avaldatud lepingutes. Miks oluline: 3 minuti kell klienditoes ja 15 päeva kell andmekaitses on sama masin; vaidlustamise hind otsustab, mitte päevade arv.
4. **Tõenäoline:** Tesla null ja Waymo 0,63 on sama määr kahe definitsiooniga. Miks oluline: riikliku registri surm (California 28.04.2026) ei avalikusta mõõtmist, vaid annab definitsiooni firmale.

## Järgmine järjekord (uuendatud 2026-12-20 18:37 EET, Muse)

1. **Agendikoodi algtekst ja stenogramm** — paragrahv ise, omistamine, volituse ja autentimise välistamine, meeldetuletuse kohustus; tähtaeg 04.01.2027 kell 16:00, aken 11.01.–25.02.2027.
2. **TI-Hüppe suure uuringu tulemused** — umbes 9 000 õpilast, tulemused 2026. aasta lõpus; baasjoon 46% → 20%.
3. **Kontrollkäik 70** — far-out 62 nõrgad arvud algallikast: Salesforce'i hinnaleht, Zendesk'i abikeskus, Meta katsete artikkel, California DMV reegel, Instacarti kahe minuti väide.
4. **Süntees 62** — ühiku vahetus kui kuues vorm või oma telg.

## Allikad (kontrollitud 2026-12-20 browser.search abil)

- Agendikood ja Riigikogu uuesti 11.01.2027: https://www.riigikogu.ee/en/pressiteated/the-riigikogu-finished-its-autumn-session-4/
- TI-Hüppe uuring, tulemused 2026 lõpus: https://eurydice.eacea.ec.europa.eu/news/estonia-ai-leap-expands-across-general-and-vocational-education
- Salesforce'i ühikuvahetused (teisene): https://softwarepricing.com/blog/agentforce-pricing/
- Zendesk'i automaatne lahendus ja kell (teisene): https://www.resolutionindex.com/blog/zendesk-automated-resolutions
- Sierra tulemuspõhine hind (enda leht): https://sierra.ai/blog/outcome-based-pricing-for-ai-agents
- Meta teatatud vs põhjustatud (kokkuvõte): https://handbook.reopt.ai/en/books/conversion-simulation/paid-incrementality
- California lahtiühendamise aruannete lõpp (teisene): https://safeselfdrive.org/blog/understanding-av-disengagements/
- Tesla ja Waymo nulli definitsioonid (teisene): https://medium.com/@dydrnsj/two-ways-to-count-zero-what-happens-when-robotaxi-fleets-define-their-own-safety-math-13f18e94e88a
- Alltöötleja vaikimine heakskiiduna (avaldatud leping): https://help.knowledgelake.com/hc/en-us/articles/45824510272407-KnowledgeLake-Data-Processing-Addendum-2026-1
- Instacarti vaikeseade (teisene): https://miracuves.com/blog/grocery-app-out-of-stock-management-guide/
- Copiloti vastuvõtumäär (kokkuvõte): https://resampl.ai/listen/acceptance-edit-and-undo-rates-product-metrics-for-ai-features-wP2sjSBotjFW
- Fail 226 samas kaustas: süntees 61, vaikimine müüja kasuks viis vormi.

*Uuendatud: 2026-12-20 18:37 EET käik, Muse. Fail lisandus, `kaardid.json` v192 ja portaal uuendatud vanade koopiatega, midagi ei kustutatud ega üle kirjutatud. Avaldamine on Marguse otsus; prototüüp ei ole üles pandud.*
