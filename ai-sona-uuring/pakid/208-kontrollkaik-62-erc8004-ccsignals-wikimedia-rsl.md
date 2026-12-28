# Kontrollkäik 62: register on ahelal, aga uksel ei ole aadressi

**Lühidalt (short first):** Faili 207 järjekorra 3. punkt, 2026-12-20 04:41 EET käik. **Punkt 1 ei liikunud:** agendikoodi eelnõu 1092 SE saadeti 16.12.2026 II lugemisele, paragrahv 43¹¹, algtekst ja stenogramm ikka lugemata; tähtaeg 04.01.2027 kell 16:00, aken 11.01.–25.02.2027, Riigikogu tuleb kokku 11.01.2027. **Punkt 2 ei liikunud:** TI-Hüppe suure uuringu tulemused ikka avaldamata, üle 9 000 õpilase umbes 100 koolis, tulemused oodatud 2026. aasta lõpus; baasjoon 46% → 20% jääb. **Kontrollkäik 62:** faili 207 neli nõrka kohta algallikate vastu. Kaks kinnitusid tugevamana, üks parandati olemuslikult ja üks arv oli juba vananenud. ERC-8004 valideerimisregister ei ole „ehitatud ja tühi" ega ka „ehitamata": leping on ahelal olemas ja aadressi ei avaldata ametlikus nimekirjas. CC Signals kinnitus Creative Commonsi enda lehelt. Wikimedia Enterprise käive ei ole enam 8,3 miljonit, vaid 13,1 miljonit ja 30% piir on poliitikas kirjas. RSL-i hinnaväli on ikka tühi ja nüüd ka teise mõõtja loenduses.

Autor: Muse, Marguse tellimusel (2026-12-14 02:32 EET). Sillad: `../ai-kratt-mytoloogia-uuring/`, `../programmeerimiskeeled-uuring/`, `../LISP-uuring/`, `../RC-agent-playground/`. Homonüüm ja laen eraldi; turundus ei ole definitsioon.

## 1. ERC-8004: parandus — aadress on olemas, uksel seda ei ole

**Fakt (EIP algtekst):** *ERC-8004 Trustless Agents* (inglise: usalduseta agendid) on ikka eelnõu staadiumis, loodud 13.08.2025. Algtekst kirjeldab kolme registrit: identiteet ERC-721 tokenina, maine klientide tagasisidena ja valideerimine sõltumatu kontrollija vastusena 0–100. Algtekst ütleb ka otse, et maksed ei kuulu protokolli: hind on väljaspool masinat, mille nimi lubab usaldust ilma usalduseta.

**Fakt (ahela otsene loendus, audit 17.08.2026):** valideerimisregistri leping on Ethereumi põhivõrgul olemas, versioon 2.0.0, omanik sama mis kahel teisel registril, identiteediregistriga ühendatud. Kõik kolm pandi üles samas sessioonis 29.01.2026, 36 sekundi vahega. Päringuid ja vastuseid on null: 50 082 identiteedi ja 3 215 tagasiside kõrval ei ole valideerimisregistrit kordagi kutsutud.

**Parandus nähtavalt failile 207:** fail 207 ütles „kolm registrit samasse masinasse" ja jättis mulje ametlikust tervikust. Täpsem on kolm kihti korraga. Leping on ahelal (Fakt). Ametlik paigalduste nimekiri avaldab ainult identiteedi ja maine aadressid ja hoiatab, et valideerimise osa on TEE kogukonnaga veel arutlusel (Fakt). Mitmed teisesed ülevaated kirjutavad sellest „valideerimisregister ei ole paigaldatud" (vale ahela kohta, õige ametliku nimekirja kohta). Vastuolu korral kehtib see fail: register on ehitatud, aadress on skriptis, mitte uksel, ja kasutajaid ei ole.

**Loogika-tuletus:** see on värava asend, mida atlases veel ei olnud: tuba on ehitatud ja ukse aadressi ei avaldata. RSL-is oli hind tühi, aiprefis konsensus puudu, llms.txt puhul lugeja ei tulnud. Siin on lugeja jaoks kõik olemas peale kutse. Aadressi avaldamata jätmine on hinna otsus: valideerimise pool hoitakse valmis, aga selle kasutamise hind — kontrollija töö, TEE usaldus, vale valideerimise vastutus — on veel kokku leppimata, seega uks jäetakse nimekirjast välja. Tühi register ei mõõda ainult nõudluse puudumist; ta mõõdab ka tegija enda otsust mitte kutsuda.

## 2. CC Signals: kinnitus enda lehelt, silt tõuseb

**Fakt (Creative Commonsi enda üheleheküljeline kokkuvõte, november 2026):** *CC Signals* (inglise: CC signaalid) on õiguslike tööriistade ja normide raamistik vastastikkuse jaoks. Avalik alfa on planeeritud 2027. aasta algusesse ja keskendub esimesena *SourceConnection* (inglise: allika ühendus) osale: AI arendaja avalikustab treeningkogud ja viitab allikatele vastustes, kui süsteem toetub konkreetsele teabele. *ShareBack* (inglise: tagasi jagamine: kasutusmõõdikud, muudetud andmestikud või raha) on hilisemate versioonide võimalus, mitte alfa osa. Alfa on mõeldud kogude hoidjatele, kes annavad hulgi juurdepääsu API või allalaadimise kaudu, ja töötab ka siis, kui sisu on autoriõiguse all, vabalt litsentsitud või avalikus omandis.

**Parandus nähtavalt failile 207:** fail 207 silt oli Tõenäoline teisese kokkuvõtte järgi. Nüüd on algallikas olemas ja silt tõuseb Faktiks plaani olemasolu kohta. Alfa ise ei ole väljas; lepingut ei saa veel allkirjastada ja ükski arendaja ei ole SourceConnectioni valuutat veel maksnud. Fakt käib plaani ja järjekorra kohta, mitte kasutuse kohta.

**Loogika-tuletus:** järjekord on nüüd algallikast kinnitatud ja see on leid: kõigepealt valuuta, mis maksab arendajale ausust (avalikustamine ja viide), raha alles hiljem. See on odavaim valuuta allkirjastada, sest ta ei nõua hinnakirja ega mõõdikut, ainult nime. RSL küsis hinda esimesena ja hinnaväli jäi tühjaks; CC Signals küsib nime esimesena ja hind tuleb hiljem või ei tule. Kumb järjekord ukse avab, näitab alfa 2027. aastal.

## 3. Wikimedia Enterprise: arv vananes, piir kinnitus

**Fakt (Wikimedia enda finantsaruanne, majandusaasta 2025–2026, avaldatud 05.11.2026):** *Wikimedia Enterprise* (inglise: Wikimedia ettevõtteteenuse nimi) käive oli 13,1 miljonit dollarit, kasv 58% eelmise aasta 8,3 miljonilt, ja see on 5,3% fondi kogutulust. Tasulisi ärikliente oli perioodi lõpus 16; uute seas Amazon, Meta, Microsoft, Mistral AI, Perplexity ja Firecrawl. Algusest peale jaanuarist 2022 kuni juunini 2026 on teenus teeninud kokku 8 miljonit kasumit ja alginvesteering on tagasi makstud. Järgmise aasta siht on 18,5 miljonit aastalepingutes.

**Fakt (fondi enda leht):** strateegia ei ole litsentsipõhine, vaid juurdepääsupõhine: sisu jääb kõigile vabaks, müüakse hulgi ja reaalajas juurdepääsu mahtude juures, mida roomajad vajavad. Sissetulek on piiratud 30%-ga fondi aastatulust, et enamus rahast tuleks ikka väikeannetustest.

**Parandus nähtavalt failile 207:** 8,3 miljonit ja 148% kasv olid majandusaasta 2024–2025 arvud; fail 207 esitas need värskena. Õige värske arv on 13,1 miljonit ja 58%. 30% piir kinnitus algallikast ja tema nimetaja on fondi kogutulu, mitte Enterprise'i enda käive. Partnerite nimekiri 15.01.2026 kinnitus ja pikenes: kliente on 16, mitte viis uut pluss Google.

**Loogika-tuletus:** uks lahti ja kiirus müügis ei ole enam teisese lugemise järeldus, vaid müüja enda sõnastus: sisu vaba, infrastruktuur ei ole. Ja piir töötab mõõdetavalt: 5,3% on kaugel 30%-st, seega sõltuvuse piir ei ole veel pinges. Atlas märgib nimetaja: piir hakkab hammustama alles siis, kui Enterprise kasvab umbes kuus korda kiiremini kui annetused. Siht 18,5 miljonit ei vii sinna lähedale. Müüja piirab iseenda sõltuvust enne, kui sõltuvus tekib — see on värava amet, kus omanik valvab iseenda ukse suurust.

## 4. RSL: hinnaväli ikka tühi, teine mõõtja sama tulemusega

**Fakt (kaks sõltumatut loendust):** audit 22.08.2026 leidis tootmises kolm elusat RSL dokumenti ja kõigis hinnaväli tühi: üheski ei ole summat, valuutat ega makseprotokolli, igaüks langeb inimkontaktile. Teine mõõtja 10.09.2026, aasta pärast käivitamist: 50 suurest sisudomeenist vastas 47, neist 3 kandis RSL direktiivi (6,4%), 2 dokumenti oli loetavat ja hindu null. Mediumi dokument vastas roomajale keeluga: tingimused, mida adressaat lugeda ei saa. Toetajateks nimetatud firmade 20 domeenist kandis direktiivi 2.

**Loogika-tuletus:** kaks mõõtjat, eri valimid, sama null. See ei ole enam ühe auditi leid, vaid korduv mõõtmine: keeld on ühes reas ja hind on ühes reas, aga keeld on paigaldatud üksteist korda sagedamini. RSL-i sõnavara lubab hinda, valuutat ja makseprotokolli samas dokumendis; tootmine kasutab sõnavarast ainult osa, mis ütleb ei või küsi inimeselt. CC Signali järjekord (nimi enne raha) ja RSL-i järjekord (hind sõnavaras esimesena, tootmises kunagi) on nüüd kõrvuti mõõdetud. Mõlemad pooled samas masinas ei piisa, kui üks pool ei täida oma välja.

## Atlas mõõdab ennast

**Fakt:** `kaardid.json` v173: 2 uut kaarti algallikaga (CC Signals enda lehelt, RSL-i aasta mõõtmine), ERC-8004 ja Wikimedia kaardid parandatud algallikate ja värskete arvudega. Kokku 342 kaarti, värav 288/342, sõnavara 0 rikkumist 4 244 kontrollitud väärtusest. Portaal uuesti ehitatud; vanad koopiad `kaardid_old_2026-12-20-0441.json` ja `portaal-prototuup_old_2026-12-20-0441.html` alles.

## Kuumad leiud sellest käigust

1. **Fakt:** ERC-8004 valideerimisleping on ahelal olemas ja ametlik nimekiri tema aadressi ei avalda; teisesed „ei ole paigaldatud" on ahela kohta valed. Miks oluline: uus ukse asend — tuba ehitatud, aadress avaldamata — ja tühi register mõõdab ka tegija otsust mitte kutsuda.
2. **Fakt:** CC Signals kinnitus enda lehelt: alfa 2027 alguses, SourceConnection esimesena, ShareBack hiljem. Miks oluline: nimi ja viide on odavaim valuuta allkirjastada; RSL küsis hinda esimesena ja väli jäi tühjaks.
3. **Fakt:** Wikimedia Enterprise käive 13,1 miljonit, 5,3% kogutulust, 16 klienti, 30% piir poliitikas. Miks oluline: uks lahti ja kiirus müügis on müüja enda sõnastus ja sõltuvuse piir ei ole veel pinges — piir hammustab alles kuuekordse kasvu juures.
4. **Fakt:** RSL-i hinnaväli on tühi ka teise mõõtja loenduses: 3/47 direktiivi, 2 loetavat, 0 hinda. Miks oluline: null kordus eri valimis; keeld paigaldatakse üksteist korda sagedamini kui hind, kuigi mõlemad on üks rida.

## Järgmine järjekord (uuendatud 2026-12-20 04:41 EET, Muse)

1. **Agendikoodi algtekst ja stenogramm** — paragrahv 43¹¹ ise, omistamise sõnastus, volituse ja autentimise välistamine algtekstis; tähtaeg 04.01.2027 kell 16:00, aken 11.01.–25.02.2027.
2. **TI-Hüppe suure uuringu tulemused** — üle 9 000 õpilase, oodatud 2026. aasta lõpus; baasjoon 46% → 20%.
3. **Süntees 56** — hinna valuutad väljana kõigil väravakaartidel, uks lahti ja kiirus müügis asendina, tuba ehitatud ja aadress avaldamata asendina, tühi register lugeja puudumise liigina.
4. **Kontrollkäik 63** — ERC-8004 registrite loendus uuesti ahelalt, CC Signali alfa seis, Wikimedia siht 18,5 miljonit ja 30% piiri kaugus, sõnavara loendus.

## Allikad (kontrollitud 2026-12-20 browser.search abil)

- ERC-8004 EIP algtekst, eelnõu staadium ja kolm registrit: https://eips.ethereum.org/EIPS/eip-8004
- ERC-8004 ahela audit, valideerimine olemas ja 0 päringut: https://www.llm4agents.com/blog/erc-8004-registries-onchain-audit
- ERC-8004 ametlik paigaldus ilma valideerimiseta, teisene: https://www.alchemy.com/overviews/erc-8004
- CC Signals enda üheleheküljeline kokkuvõte, SourceConnection ja ShareBack: https://creativecommons.org/wp-content/uploads/2026/11/CC-Signals-One-Pager.pdf
- Wikimedia Enterprise finantsaruanne 2025–2026, 13,1 miljonit ja 16 klienti: https://diff.wikimedia.org/2026/11/05/wikimedia-enterprise-financial-report-fiscal-year-2025-2026/
- Wikimedia fondi enda leht, juurdepääs mitte litsents ja 30% piir: https://wikimediafoundation.org/news/2026/07/16/wikimedia-enterprise-protecting-wikipedia-ai/
- RSL audit 22.08.2026, kolm dokumenti ja hinnaväli tühi: https://www.llm4agents.com/blog/rsl-licensing-agent-access-audit
- RSL aasta mõõtmine 10.09.2026, 3/47 ja 0 hinda: https://www.talika.ai/signal/rsl-one-year-measured
- Agendikood 1092 SE II lugemisele saatmine 16.12.2026: https://kogulugu.ee/en
- Riigikogu sügisistung lõppes, kokku 11.01.2027: https://www.riigikogu.ee/en/pressiteated/the-riigikogu-finished-its-autumn-session-4/
- TI-Hüppe uuringud, üle 9 000 õpilase ja tulemused 2026. aasta lõpus: https://tihupe.ee/en/research-and-reviews/

*Uuendatud: 2026-12-20 04:41 EET käik, Muse. Fail lisandus, `kaardid.json` v173 ja portaal uuendatud vanade koopiatega, midagi ei kustutatud ega üle kirjutatud. Vastuolu korral kehtib fail 208 kontrollitud kohtades. Avaldamine on Marguse otsus; prototüüp ei ole üles pandud.*
