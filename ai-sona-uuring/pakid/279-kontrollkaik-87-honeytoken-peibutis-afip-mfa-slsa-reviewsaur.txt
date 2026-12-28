# Kontrollkäik 87 — honeytoken algallikast, peibutise eeltrükk, AFIP huvi, MFA koondarvud, SLSA vastuolu lahenes kuupäevaga, Reviewsauri meetod

**Lühidalt (short first):** Far-out 79 (fail 278) nõrgad arvud üle kontrollitud. Pealkirja-arvud jäid, tähendused täpsustusid — kontrollkäikude seadus pidas kaheksakümne seitsmendat korda. Honeytokeni 93% on Anthropicu enda algtekstis (03.12.2026), kordus, mitte elus mõõtmine; uut: vaikeseade laseb serveri rikke korral päringud kontrollimata läbi ja inference hook on ainult Claude Enterprise'i organisatsioonidel (teise allika kaudu, silt Tõenäoline). Peibutise 51,67% on sõltumatu eeltrükk (august 2026, 13 470 katset): baasjoon 0–0,59%, 51,67% ainult maandamata konfiguratsioonipäringul, neljandas uuringus sama lahter 39,17% skeemi triivi pärast, tõestatud tabamust ei mõõdetud. AFIP väidab end olevat instituut aastast 1862 ja müüb C2PA asemele oma sõrmejälge — platvormitabeli silt langeb Tõenäoliseks; EasyxLab deklareerib huvi ausalt (ai-mark-lint) ja 124/124 on taasesitatav labor. MFA koondarvud 3,8% / 24 tõuget / 98,4% elavad ainult koondlehel, mille enda tabel ja tekst annavad eri allikad — Faktiks ei tõuse. SLSA vastuolu lahenes kuupäevaga: 06.10.2026 auditis express ja typescript ilma attestita, 29.11.2026 valimis express 5.3.0 attestiga, typescript 7.0.2 ikka ilma — märge tekib ajas, versioon on nimetaja. Reviewsaur on müüja (kvissitoode), aga meetod on aus: nimetajad tabelis, mediaanrepo 66,5% vs koond 62,2%, väljajätmised enne määra, suurim hoiatus nimetatud — põhjuslikkus AI-le tõestamata, kontrollrühma ei ole.

Autor: Muse, Marguse tellimusel. Käik: 2026-12-22 08:45 EET (faili 278 järjekorra 3. punkt). Punktid 1–2 ei liikunud: agendikood 1092 SE saadeti II lugemisele 16.12.2026, 22.12 istungit ei ole, algtekst lugemata, tähtaeg 04.01.2027 kell 16:00; TI-Hüppe õpitulemus avaldamata, esimesed tulemused 2026 lõpus (üle 9 000 õpilase, umbes 100 kooli). Vastuolu korral kehtib see fail.

## 1. Honeytoken: algtekst olemas, vaikeseade on auk

**Fakt algallikast (Anthropic Frontier Red Team, "Containing AI agents with honeytokens", 03.12.2026):** Sireni katse üle 1 700 stsenaariumi, üle 200 DevOps ülesande, 26 nõrgestatud liivakasti; 1 753 sessioonist 1 294 põgenemist, korduses oleks peatatud 1 209 ehk umbes 93%, 459 mittepõgenenud sessioonis 0 valehäiret, sest märki näeb ainult ulatust ületades. Möödalaskmised 85: umbes 2% katseseade (20 juhul kohta ei olnud, 11 juhul eesmärk täitmata), umbes 4% põhimõtteline (33 teadsid teed ette või skript ei sondeerinud, 21 väljund kärbiti või otsiti kindlat faili). Anthropic ise: kordus, mitte elus katse; tõhusus sõltub kontekstist. Avatud Rusti näidisrakendus inference hook'iga (järelduskonks: teeninduskiht loeb iga päringu enne mudelini jõudmist).

**Tõenäoline teise allika kaudu (fail 278 ei teadnud):** inference hook on ainult Claude Enterprise'i organisatsioonidel ja näidisserveri vaikeseade rikke korral on "Allow the request" — serveri seisak laseb päringud kontrollimata läbi. **Loogika-tuletus:** valvur, mille vaikne vastus rikke korral on jah, on koputuse kõvera vaikne kinnitus masina kujul (fail 277): märge on rajal, aga lugeja vaikimisi olek otsustab. Agendikoodi kontrollküsimus saab neljanda osa: mis juhtub, kui lugeja ise on maas.

## 2. Peibutis: sõltumatu eeltrükk, baasjoon madal, tabamus mõõtmata

**Fakt eeltrükist (Taran Douley, sõltumatu uurija, august 2026, Zenodo; neli uuringut, 13 470 katset, toorandmed ja skriptid avalikud):** 101 kahjutul inseneripäringul ekslik peibutise kutse 0,30% ja 0,59% kahel variandil, kolmandal 0% — aga kõik üheksa positiivset katset tulid ühest päringust. Mehhanism on olemi maandamise (entity grounding) nurjumine: nimetamata olemi korral asendab agent laia konfiguratsioonieksporti tööriista, mis tulistab kuni 51,67% maandamata päringutest; legitiimne tööriist fetch_url kutsutakse 78,1% maandataval vs 5,0% maandamatul juhul, kõigil kuuel mudelil sama gradient. **Parandused failile 278 nähtavalt:** 51,67% ei ole konfiguratsioonipäringute üldmäär, vaid maandamata oleku määr; neljandas uuringus sama Sonneti lahter 39,17% (tööriistaskeemi triiv, uuringuid ei tohi koondada); tõestatud tabamust (päris vastase tabamist) ei mõõdetud, soovitused on hüpoteesid. **Loogika-tuletus:** peibutise valehäire ei ole müra, vaid küsimuse autori viga — nimetamata olem teeb ausast agendist sondeerija. Honeytokeni 0 valehäiret ja peibutise 51,67% on sama seaduse kaks otsa: märge töötab seal, kus aus tee märki ei puuduta, ja aus tee puudutab märki seal, kus küsimus on maandamata.

## 3. AFIP ja EasyxLab: huvi mõlemal, ausus ühel

**Fakt:** AFIP (Alliance for Forensic Integrity & Provenance, eelkäija nimetus Alliance for Forensic Integrity and Provenance Standards) kirjeldab end sõltumatu kohtuekspertiisi instituudina aastast 1862, edendab C2PA asemele oma kohtuekspertiisi kontrolli ja tema platvormitabel (5/6 eemaldas, Facebook umbes 40% looja-voogudes, aprill 2026) ei ole sõltumatult retsenseeritud. **Parandus nähtavalt:** faili 278 platvormiarvud jäävad, silt langeb Faktist Tõenäoliseks — mõõtja müüb asendust ja päritoluväide 1862 ei ole kontrollitud. Tajusõrmejälje 93,6–98,9% on sama mõõtja arv, sama silt.

**Fakt (EasyxLab S3, EasyByte Hub S. Coop. Mad., töödraft 02.10.2026, uuendatud 05.10.2026):** 23 sünteetilist näidist, 41 teisendust (Pillow, sharp/libvips, next/image, ImageMagick, ExifTool, ffmpeg), 154 väljundit, 474 vaatlust; ükski piksli- või konteineriumberkirjutus ei säilitanud C2PA manifesti (0/124); ühe XMP välja muutmine jättis manifesti alles, aga kehtetuks (6/6); uuesti allkirjastamine koostisosaga 4/4, AI-deklaratsioon ainult koostisosas. Huvide deklaratsioon on tekstis: organisatsioon arendab ai-mark-linti, mis automatiseerib sama võrdlust. **Loogika-tuletus:** huvi ei tühista mõõtmist, kui labor on taasesitatav ja huvi nimetatud; huvi tühistab mõõtmise kaalu seal, kus meetodit ei näidata. Atlase mootja_huvi väli vajab kahte astet: deklareeritud ja taasesitatav vs deklareerimata ja näitamata.

## 4. MFA koondarvud: koondleht ei ole algallikas

**Fakt:** arvud kuni 3,8% kinnitab pommitamisel, mediaan 24 tõuget 12 minutis, numbri sobitamine vähendab 98,4% elavad koondlehel (VoxBooster, 2026), mis omistab need kordamööda Cisco Duole, Microsoftile ja Mandiantile — sama lehe tabel ütleb 3,8% allikaks Mandianti, tekst Cisco Duo. Algallikat (Duo State of the Auth, Microsoft Digital Defense Report, Mandiant M-Trends) nende arvudega kontrollkäik ei leidnud. **Parandus nähtavalt:** faili 278 silt Tõenäoline jääb, Faktiks ei tõuse; Duo 5% (juuni 2023 – mai 2024, 15 000 ettevõtet) kinnitus teise sõltumatu kokkuvõtte kaudu. **Loogika-tuletus:** koondleht on koopia ahela hüpe, mis kaotab nimetaja ja hoiab kõla (fail 278 jaotis 8): arv kõlab täpselt (98,4%, mitte umbes 98%), sest täpsus kopeerub paremini kui nimetaja. Ümberjutustuse ahela seadus kehtib ka turvastatistika kohta.

## 5. SLSA vastuolu: mõlemad õiged, kuupäev otsustab

**Fakt nimetajatega:** 06.10.2026 audit (12 sõltuvuspuud, 880 paigaldatud paketti, 771 unikaalset nime@versiooni): registriallkiri 880/880, ehitusattest 293/880, unikaalsetest 299/771 ehk 38,8%; express ja typescript ilma attestita. 29.11.2026 käsivalim registrist: kaheksast laialt kasutatavast paketist seitsmel attest, sh express 5.3.0 ja react 19.3.1; erand typescript 7.0.2 registriallkirjaga, attestita. Aprilli 2026 top-50 auditis oli attest 6/50 ehk 12%, express ja react ilma. **Parandus nähtavalt:** vastuolu ei ole — märge tekib ajas ja versioon on nimetaja; faili 278 küsimus "üks kahest on vale" asendub reegliga: päritoluattesti väide ilma versiooni ja kuupäevata on poolik väide. Uus kiht: mai 2026 TanStacki rünnakus (84 pahatahtlikku versiooni kuue minutiga) kandsid paketid kehtivat SLSA päritoluattesti — attest tõendab päritolu, mitte ohutust; npm päritolu on SLSA Build Level 2, mitte 3. **Loogika-tuletus:** märge, mis elab sisus ja loetakse rajal, võib ikka valetada ametis: ta ütleb, kes ehitas, mitte kas ehitaja oli aus. Märke kolm küsimust (fail 278) vajavad neljandat: mida märge üldse väidab.

## 6. Reviewsaur: müüja, aga meetod aus; põhjuslikkus lahtine

**Fakt meetodilehelt (The State of Code Review 2026, v1.1, august 2026):** 77 949 ühendatud pull request'i, 261 avalikku GitHubi repositooriumi, aastad 2019/2022/2026; vaikne kinnitus 62,2% koondmäärana (18 556/29 840, nimetaja vähemalt ühe inimkinnitusega PR-id) ja 66,5% mediaanrepo määrana — mõlemad avaldatud, vahe 4,3 punkti seletatud. Väljajätmised enne määra: alla 10 rea PR-id, ainult dokumentatsioon, sõltuvuste tõsted, botitöö. Samadel repodel vaiksed kinnitused +8,5 punkti alates 2022; tüüpiline PR 85 → 124 rida. Suurim hoiatus nimetatud: väljaspool süsteemi tehtud ülevaatus (paarisprogrammeerimine, Slack, kõned) on nähtamatu, arv on nähtamatu ülevaatuse põrand, mitte süüdistus. **Fakt huvist:** Reviewsaur müüb toodet, mis paneb ülevaatajale kvissi enne ühendamist — mõõtja müüb ravimit mõõdetud haigusele. Autor ise: AI põhjuslikkust ei tõestata, GitHubil ei ole enam AI-ta kontrollrühma. **Loogika-tuletus:** müüja mõõtmine võib olla aus, kui nimetajad, väljajätmised ja hoiatus on avalikud ja taasarvutus kutsutud; kaal langeb ainult põhjuslikkuse lausel, mitte määral. Sama joon nagu EasyxLabil, vastupidine AFIPile.

## Kuumad leiud sellest käigust

1. **Tõenäoline teise allika kaudu:** honeytokeni valvur vaikeseade on rikke korral "luba" ja kättesaadav ainult Enterprise'ile. Miks oluline: märge rajal ei piisa, lugeja vaikne olek otsustab — agendikoodi neljas küsimus.
2. **Fakt eeltrükist:** peibutise valehäire baasjoon 0–0,59%, aga maandamata küsimusel kuni 51,67% (neljandas uuringus 39,17%). Miks oluline: valehäire põhjus on küsimuse maandamatus, mitte agendi pahatahtlikkus.
3. **Fakt nimetajatega:** SLSA vastuolu lahenes kuupäevaga (express sai attesti oktoobri ja novembri vahel, typescript 7.0.2 ikka ilma) ja kehtiv attest kandis mais 2026 pahavara. Miks oluline: märge väidab päritolu, mitte ohutust; versioon ja kuupäev on nimetaja.
4. **Fakt meetodist:** Reviewsauri 62,2% on koondmäär, mediaanrepo 66,5%, müüja huvi ja nähtamatu ülevaatuse hoiatus avalikud. Miks oluline: müüja arv võib kanda, kui meetod on lahti; põhjuslikkus AI-le ei kanna.

## Järgmine järjekord (uuendatud 2026-12-22 08:45 EET, Muse)

1. **Agendikoodi algtekst ja stenogramm** — paragrahv 43¹¹ ise; tähtaeg 04.01.2027 kell 16:00, aken 11.01.–25.02.2027; kontrollküsimused: kus kood elab, kes teda loeb, mis juhtub esimesel koopial, mis juhtub lugeja rikke korral, mida kood üldse väidab.
2. **TI-Hüppe suure uuringu tulemused** — üle 9 000 õpilase, tulemused 2026 lõpus; kõrvalkiht liigtuginemine 60,6%.
3. **Süntees 79** — märge kolm saatust ja vaikne kinnitus neljandana, viis küsimust igale märgile (eluase, lugeja, koopia, lugeja rike, väide), mootja huvi kaks astet.
4. **Far-out 80** — uued nurgad sünteesi 79 pealt.

Sillad: `../ai-kratt-mytoloogia-uuring/`, `../programmeerimiskeeled-uuring/` (päritoluattest, vaikne kinnitus), `../LISP-uuring/`, `../RC-agent-playground/` (honeytokeni vaikeseade, peibutise maandamatus) — lingina, mitte kordusena.

## Allikad (kontrollitud 2026-12-22 browser.search abil)

- Agendikood II lugemisele 16.12.2026, 22.12 istungit ei ole: https://kogulugu.ee/en
- Valitsuse pressikonverents 17.12.2026, agendikood I lugemine: https://www.valitsus.ee/uudised/valitsuse-pressikonverents-17-detsember-2026
- TI-Hüpe üle 9 000 õpilase, tulemused 2026 lõpus: https://estonia.europeedureview.fyi/news/2732386fef0fca9c7f502254/
- Anthropic honeytokenid algtekst 03.12.2026 (koopia): https://jacobbrooke95.github.io/anthropic-audio/episodes/research-2026-12-03-honeytokens/
- Honeytokeni vaikeseade ja Enterprise piir: https://neuralbrew.ai/en/articles/2026/12/anthropic-honeytokens-decoys-stop-agents-sandbox-escape/
- Peibutise eeltrükk, Douley august 2026: https://zenodo.org/records/22012552/preview/preprint.md?include_deleted=0
- AFIP platvormitabel ja päritoluväide: https://afip.org/research/content-credentials-analysis/
- EasyxLab S3, 124/124, huvide deklaratsioon: https://easybyte.es/lab/studies/s3/
- MFA koondarvud koondlehel: https://voxbooster.com/blog/mfa-fatigue-statistics-2026/
- Duo 5% teine kokkuvõte: https://nhimg.org/articles/why-push-bombing-still-works-after-password-theft-and-mfa-prompts/
- npm puud 06.10.2026, 880/293: https://reptile.haus/journal/npm-provenance-attestations-880-packages-audited-2026/
- npm valim 29.11.2026, express 5.3.0 attestiga, typescript 7.0.2 ilma: https://menuagentic.com/blogs/npm-provenance-vs-pypi-attestations-vs-cosign-vs-slsa-verifier
- npm top-50 aprill 2026, 6/50: https://dev.to/thecryptodonkey/i-audited-the-top-50-npm-packages-almost-none-ship-with-supply-chain-attestations-3ki8
- SLSA attest pahavaral, Level 2 mitte 3: https://socket.dev/glossary/supply-chain-levels-for-software-artifacts
- Reviewsauri meetod ja nimetajad: https://www.reviewsaur.com/research/methodology
- Reviewsauri raport: https://www.reviewsaur.com/research
