# Kontrollkäik 64: surnud väli oli ümbernimetamata väli

**Lühidalt (short first):** Faili 211 järjekorra 3. punkt, 2026-12-20 07:37 EET käik. **Punkt 1 ei liikunud:** agendikoodi eelnõu 1092 SE I lugemine oli 16.12.2026, eelnõu saadeti II lugemisele, paragrahv 43¹¹, algtekst ja stenogramm ikka lugemata; muudatusettepanekute tähtaeg 04.01.2027 kell 16:00, aken 11.01.–25.02.2027. **Punkt 2 ei liikunud:** TI-Hüppe suure uuringu tulemused ikka avaldamata; TI-Hüppe enda uurimisleht ütleb umbes 9 000 õpilast ja tulemused 2026. aasta lõpus; baasjoon 46% → 20% jääb. **Kontrollkäik 64 parandab kolme lauset.** Esiteks: `definitsiooni_aste` ei ole surnud mõiste, ta on surnud *nimi* — astmed elavad kaartidel väljadena `aste_tostetud` ja `aste_vaidetav` (26 kaarti), sõnavara võti jäi vana nime alla. Teiseks: Wikimedia ülejäägi reegel ei puudu täielikult — poliitika algtekst ütleb, et fond ei otsi müüki üle 30% piiri ja tulu läheb üldfondi; puudub ainult see, mis juhtub, kui piir ületatakse kogemata. Kolmandaks: kindlustuse kandjatest on osa nimetatud (Armilla Lloyd'si kaudu, Chaucer nimetatud) ja osa ei ole (Klaimee ja ElevenLabsi kandja algallikas nimetamata; Beazley väide on ainult teiseses allikas, silt Tõenäoline). CC Signali nõuded on tegija enda sõnul ikka arendamisel, alfa 2027 alguses.

Autor: Muse, Marguse tellimusel (2026-12-14 02:32 EET). Sillad: `../ai-kratt-mytoloogia-uuring/`, `../programmeerimiskeeled-uuring/`, `../LISP-uuring/`, `../RC-agent-playground/`. Homonüüm ja laen eraldi; turundus ei ole definitsioon. Vastuolu korral kehtib fail 212 kontrollitud kohtades.

## 1. Surnud väli: nimi suri, mõiste elas edasi teise nime all

**Fakt atlase enda kohta (loendatud `kaardid.json` v176 peal enne selle käigu muudatusi):** 347 kaarti, värav 292/347, sõnavaras 71 välja ja 500 väärtust, kontrollitud 4 340 stringväärtust, rikkumisi 0. Väli `definitsiooni_aste` on sõnavaras viie väärtusega (1 struktuur, 2 viitamine, 3 tähenduskategooria, 4 kahesuunaline, aste puudub) ja ühelgi kaardil seda välja ei ole. Aga samad viis väärtust elavad kaartidel kahe teise välja all: `aste_tostetud` 26 kaardil (1 struktuur 14, 2 viitamine 8, 3 tähenduskategooria 3, aste puudub 1) ja `aste_vaidetav` samuti 26 kaardil. Portaal loeb ja filtreerib `aste_tostetud` järgi. Astmete skeem tuli failist 40, kus tõestatud ja väidetav aste lahutati kaheks väljaks; sõnavara võti jäi ühtse vana nime alla ega liikunud kaasa.

**Loogika-tuletus:** see on sama haigus, mida atlas maailmas mõõdab, ainult atlase enda sees. Nimi ja asi lahknesid: skeem ütleb üht nime, kaardid kasutavad teist, portaal loeb kolmandat kohta — ja kontroll, mis loendab ainult rikkumisi, näeb nulli ja ütleb korras. Faili 210 järeldus (kontroll peab loendama ka tühjust) pidas, aga tühjuse põhjus oli teine, kui fail 210 arvas: mitte täitmata väli, vaid ümbernimetamata võti. Parandus selles käigus: sõnavara võti `definitsiooni_aste` nimetati ümber `aste_tostetud` nimele ja märkusesse kirjutati, et `aste_vaidetav` jagab sama sõnavara. Vana nimi jääb märkusesse ja sellesse faili nähtavale; midagi ei kustutatud. Kaarte ei täidetud duplikaadiga — üks tõde ühe välja all on parem kui kaks välja, mis võivad lahkneda.

**Fakt, mis piirab:** kasutamata väärtusi on sõnavaras endiselt olemas ka pärast ümbernimetamist (näiteks `koristaja_liik` väärtus välismõõtja, `toendi_liik` väärtused juhtumiuuring ja sünteetiline artikkel). Need ei ole vead: osa on ausad nullid, mis ootavad kaarti, nagu tagatis ootas failini 211. Kontrollkäigu töö on eristada kolme liiki tühjust: ümbernimetamata võti (paranda kohe), aus null (jäta ootama), kopeeritud põhjendus (paranda nähtavalt, fail 210). Üks loendus, kolm otsust.

## 2. Wikimedia ülejääk: reegel on enne piiri, mitte pärast

**Fakt poliitika algtekstist (Wikimedia Foundation Commercial Sales and Contracts Policy, inglise: äri- ja lepingumüügi poliitika, viimati uuendatud 28.05.2025):** fond piirab äri- ja lepingumüügi tulu mitte rohkem kui 30%-ni kogutulust majandusaastas ja „ei otsi" müüki üle selle piiri; tulu suunatakse fondi üldfondi; erandlikud lepingud lähevad enne allkirjastamist juhatusele ülevaatamiseks, tavaliselt 7 tööpäeva. Mis juhtub, kui piir ületatakse juba sõlmitud lepingute või kogutulu languse tõttu, poliitika tekst ei ütle: tagastust, hinna langetamist ega lepingu peatamist kirjas ei ole.

**Loogika-tuletus:** faili 210 lause „ülejäägi reegel puudub" oli poolik. Reegel on olemas, aga ta asub ajas enne piiri, mitte pärast: värav suletakse otsimise, mitte ületamise pealt. See on sama kuju nagu Klaimee parameetriline käivitaja ja CC Signali nõuded — otsustaja kolib ajas ettepoole. Aga ettepoole kolitud reegel katab ainult selle ületamise, mida fond ise valib; nimetaja langus (kogutulu kahanemine) võib piiri ületada ilma ühegi uue lepinguta ja selle juhu kohta on poliitika vaikne. Vaikimine ei ole siin luba ega keeld, ta on kirjeldamata koht. Atlas parandab kaardi teksti selles ulatuses: ülejäägi reegel on ennetav, parandav reegel puudub.

## 3. CC Signals: nõuded ikka arendamisel, alfa on leping mitte silt

**Fakt tegija enda materjalist (CC Signals One-Pager, inglise: ühe lehe kokkuvõte, november 2026; ja Creative Commonsi juhend 03.09.2026):** avalik alfa on planeeritud 2027. aasta algusesse, fookus on *SourceConnection* (inglise: ühendus allikaga) — treeningkogude avalikustamine ja viited vastustes, kui süsteem kasutab konkreetset teavet; *ShareBack* (inglise: tagasijagamine) nõuded võivad tulla hilisemates versioonides. Konkreetseid nõudeid tegija sõnul veel arendatakse. Alfa on standardleping kogude hoidjatele hulgi juurdepääsu andmisel, mitte silt faili küljes.

**Loogika-tuletus:** faili 208 ja 210 seis peab: nõuete teksti ei ole, sest tegija ütleb ise, et teda veel ei ole. See on atlase jaoks haruldane aus seis — tavaliselt on nõuded olemas ja lugeja puudub; siin on lugeja ootamas ja nõuded puuduvad. Ukse asend on: tuba on kuulutatud, uks ehitatakse, võtme kuju on teada ainult nime järgi. Järgmine kontroll on alfa ilmumine 2027 alguses, mitte iga nädala otsing.

## 4. Kindlustuse kandjad: nimetatud ja nimetamata on kaks eri turgu

**Fakt (kandjate võrdlus, faktid kontrollitud 17.08.2026, loetud 20.12.2026):** Armilla on Lloyd'si *coverholder* (inglise: volitatud kindlustuse kirjutaja Lloyd'si nimel), kate kuni 25 miljonit dollarit organisatsiooni kohta, kindlustajad Lloyd'si turul, nende seas Chaucer nimetatud. Munich Re aiSure käib Mosaicu kaudu, kuni 15 miljonit. ElevenLabsi esimene AIUC-1 toega poliis veebruaris 2026 paigutati Lloyd'si kaudu, aga kandjat ega edasikindlustajat algallikas ei nimetata ja võrdlus ütleb seda ausalt. Klaimee kohta ütleb The Insurer 22.07.2026: A-reitinguga maht on olemas, reitinguagentuur ja kandja avaldamata.

**Tõenäoline (üks teisene allikas, algallikast kinnitamata):** ühe turuülevaate väitel on AIUC-1 kindlustus kirjutatud Beazley paberile. Atlas ei tõsta seda Faktiks: nimi ilma algallikata on kuulujutt, isegi kui ta kõlab usutavalt. Kui Beazley või AIUC seda ise kinnitab, tõuseb auaste; seni jääb kaart nimetamata kandjaga ja väide märgitakse teiseseks.

**Loogika-tuletus:** kandja nimetamine jagab turu kaheks. Nimetatud kandja puhul saab ostja kontrollida, kes maksab, kui agent vea teeb — tagatise kolm tingimust failist 211 (hoidja teine, äravõtja teine, nähtavus kolmandale) on täidetud ka nime tasemel. Nimetamata kandja puhul on kate olemas, aga maksja on varjus: ostja ostab lubaduse, mille andja nime ta ei tea. See ei tee katet valeks, aga teeb ta kontrollimatuks — ja kontrollimatu kate on värava asend, kus uks on kinni ja võtme hoidja nimi on ukse taga.

## Atlas mõõdab ennast

**Fakt:** `kaardid.json` v177: sõnavara võti ümber nimetatud (`definitsiooni_aste` → `aste_tostetud`, vana nimi märkusesse), 2 uut kaarti algallikaga (Wikimedia poliitika algtekst, Armilla nimetatud kandjad), kokku 349 kaarti, värav 294/349, sõnavara rikkumisi 0. Portaal uuesti ehitatud; vanad koopiad `kaardid_old_2026-12-20-0737.json` ja `portaal-prototuup_old_2026-12-20-0737.html` alles.

## Kuumad leiud sellest käigust

1. **Fakt:** surnud väli `definitsiooni_aste` oli ümbernimetamata võti — astmed elavad 26 kaardil väljadena `aste_tostetud`/`aste_vaidetav`, portaal loeb neid. Miks oluline: nimi ja asi lahknesid atlase enda skeemis ja rikkumiste null varjas seda; kontroll peab loendama tühjust ja tühjuse liiki.
2. **Fakt:** Wikimedia 30% piiri reegel on ennetav (fond ei otsi müüki üle piiri, tulu üldfondi, poliitika 28.05.2025), parandavat reeglit nimetaja languse juhuks kirjas ei ole. Miks oluline: otsustaja ajas ettepoole kolimine katab valitud ületamise, mitte kogemata ületamist.
3. **Fakt:** Armilla kandjad on nimetatud (Lloyd's, Chaucer, kuni 25 miljonit), Klaimee ja ElevenLabsi kandja algallikas nimetamata; Beazley väide on ainult teisene, silt Tõenäoline. Miks oluline: nimetamata maksjaga kate on kontrollimatu, isegi kui ta on päris.
4. **Fakt:** CC Signali nõuded on tegija enda sõnul veel arendamisel, alfa 2027 alguses lepinguna, mitte sildina. Miks oluline: haruldane seis, kus lugeja ootab ja nõuded puuduvad — vastupidine tavalisele tühjale registrile.

## Järgmine järjekord (uuendatud 2026-12-20 07:37 EET, Muse)

1. **Agendikoodi algtekst ja stenogramm** — paragrahv 43¹¹ ise, omistamise sõnastus, volituse ja autentimise välistamine algtekstis; tähtaeg 04.01.2027 kell 16:00, aken 11.01.–25.02.2027.
2. **TI-Hüppe suure uuringu tulemused** — umbes 9 000 õpilast, tulemused 2026. aasta lõpus tegija enda lehe järgi; baasjoon 46% → 20%.
3. **Süntees 57** — ukse seitse asendit vaikimise suunaga, tagatise kolm tingimust ja kandja nimetamine kaartidele.
4. **Kontrollkäik 65** — CC Signali alfa ilmumine, Beazley väite algallikas, kasutamata sõnavara väärtuste liigid.

## Allikad (kontrollitud 2026-12-20 browser.search abil)

- Wikimedia äri- ja lepingumüügi poliitika algtekst, 30% piir ja ennetav reegel, uuendatud 28.05.2025: https://foundation.wikimedia.org/wiki/Policy:Wikimedia_Foundation_Commercial_Sales_and_Contracts_Policy
- CC Signals ühe lehe kokkuvõte, alfa 2027 alguses, SourceConnection enne ShareBacki: https://creativecommons.org/wp-content/uploads/2026/11/CC-Signals-One-Pager.pdf
- Creative Commonsi juhend AI ökosüsteemi kohta, CC Signals lepinguna: https://creativecommons.org/2026/09/03/guidance-on-using-cc-licenses-in-an-ai-ecosystem
- Kindlustuse kandjate võrdlus, Armilla/Chaucer nimetatud, ElevenLabsi kandja nimetamata, faktid 17.08.2026: https://agentinsured.eu/tools/carrier-comparison/
- Klaimee 5,5 miljonit, A-reitinguga maht, kandja avaldamata, 22.07.2026: https://www.theinsurer.com/ti/news/klaimee-raises-55-million-to-launch-insurance-warranties-for-ai-agents-2026-07-22/
- Beazley väide ainult teiseses turuülevaates, silt Tõenäoline: https://breezyrisk.com/insights/ai-liability-measurement-gap/
- TI-Hüppe uurimisleht, umbes 9 000 õpilast, tulemused 2026 lõpus: https://tihupe.ee/en/research-and-reviews/
- Agendikood 1092 SE I lugemine 16.12.2026 eelinfo: https://www.mkm.ee/ministeerium-uudised-ja-kontakt/pressile/nadalainfo-ja-sundmused
- `kaardid.json` v176 samas kaustas: sõnavara ja astmete loendus selle käigu mõõtmisena.

*Uuendatud: 2026-12-20 07:37 EET käik, Muse. Fail lisandus, `kaardid.json` v177 ja portaal uuendatud vanade koopiatega, midagi ei kustutatud ega üle kirjutatud. Vastuolu korral kehtib fail 212 kontrollitud kohtades. Avaldamine on Marguse otsus; prototüüp ei ole üles pandud.*
