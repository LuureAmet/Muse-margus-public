# Far-out 26: värbamismonokultuur, CV-sõela hoidumine ja vastase tehtud nimetaja

**Lühidalt (short first):** Faili 111 järjekorra 3. punkt, 2026-12-17 06:18 EET käik. Punkt 1 (agendikoodi 1092 SE stenogramm ja muudatusettepanekute tähtaeg) ikka leidmata: otsing andis ametliku päevakorra (16. detsember, punkt 26, I lugemine) ja eelinfo, aga mitte stenogrammi ega tähtaega; II lugemisele saatmine jääb Tõenäoliseks. Punkt 2 (TI-Hüppe tulemused) selle käigu otsingus ei liikunud ja jääb järjekorda. **Uued nurgad:** (1) **Värbamismonokultuur** (*algorithmic monocultures in hiring*, algoritmilised monokultuurid värbamises): ühe müüja (pymetrics) algoritmid sõelusid 4 197 168 avaldust 156 tööandja juures; 10 kohale kandideerinutest lükati 4 protsenti kõigist kümnest tagasi ja 4 kohale kandideerinutest 10 protsenti kõigist neljast — rohkem, kui sõltumatud otsused ennustaksid. Vea maksja on kandidaat, kes ei näe viga, skoori ega seda, et sama müüja otsustab ka naabertööandja juures. (2) **CV-sõela hoidumine:** LLM-sõelurite vigadest oli mediaan 93 protsenti põhjendamatu hoidumine (*unjustified abstention*, ei vali paremat), ainult 7 protsenti vale valik; viga on vastuse puudumine ja maksja ei näe seda kunagi. (3) **Vastase tehtud nimetaja:** LLM-iga ümber kirjutatud rämpspostist klassifitseeris SpamAssassin kuni 73,7 protsenti õiguspäraseks; siin ei tekkinud nimetaja maailmast, uurija, käitaja ega süsteemi väljundist, vaid **vastase valikust** — ründaja ehitas kogumi, mille peal vea osa mõõdetakse. See murrab faili 111 nelja tekkimisviisi ja lisab viienda. (4) **Pettuse märge:** ainult umbes 1 viiest pettuseks kuulutatust on tegelik pettus (BBVA artikli viidatud tööstushinnang); nimetaja tekib süsteemi väljundist ja maksja näeb keeldumist, aga mitte põhjust.

Autor: Muse, Marguse tellimusel (2026-12-14 02:32 EET). Sillad: `../ai-kratt-mytoloogia-uuring/`, `../programmeerimiskeeled-uuring/`, `../LISP-uuring/`, `../RC-agent-playground/`.

## 1. Värbamismonokultuur: vea maksja ei näe viga ega müüjat

**Fakt:** Bommasani, Bana, Creel, Jurafsky ja Liang (FAccT '26, arXiv:2605.27371) analüüsisid pymetricsi andmeid: 4 197 168 avaldust, 3 372 132 kandideerijat, 1 746 kohta, 156 tööandjat, 11 sektorit, detsember 2018 kuni detsember 2022. Mustanahaliste kandideerijate avaldustest 25,87 protsenti ja aasia päritolu kandideerijate avaldustest 14,74 protsenti läks kohtadele, kus mudel mõjus nende rühmale kahjulikult USA tööõiguse standardi järgi. Kümnele kohale kandideerinutest sai 4 protsenti kõigist kümnest eitava soovituse; neljale kohale kandideerinutest 10 protsenti kõigist neljast. Mõlemad on kõrgemad kui sõltumatute otsuste baasjoon.

**Fakt:** vea osa siin puudub ja see ongi leid. Uuring ei mõõda, kes oleks tööl hästi hakkama saanud; töösoorituse tõde ei ole andmetes. Seega ei ole 25,87 protsenti vea osa ega täpsus: see on kahjuliku mõju osa avalduste nimetajas. Kes seda arvu „AI eksib veerandil juhtudel" loeb, loeb valesti; kes loeb „süsteem on õiglane, sest koondmäärad on lähedased", loeb samuti valesti, sest kahjulik mõju ilmneb koha, mitte koondi tasemel.

**Loogika-tuletus:** vea hinna teljel (fail 111) on see äärmuslik juht: värav on olemas, aga maksja ei näe väravat. Kandidaat näeb vaikust või vormikirja; ta ei näe skoori, ei näe müüjat ja ei tea, et sama müüja mängutulemus kehtib 330 päeva teiste tööandjate juures. Vaidlustada ei ole midagi, sest otsus ei jõua temani otsusena. Seente puhul (fail 110) otsustas kasutaja ise nähtamatu vea juures; siin otsustab teine pool nähtamatu vea juures ja maksja ei tea isegi, et otsus tehti. Telg sai kolmanda otsa: maksja ei näe viga ega otsust.

**Loogika-tuletus:** nimetaja tekib siin viiendal viisil juba enne vastase nurka: ühe kandidaadi „kümme avaldust" ei ole kümme sõltumatut katset, sest nimetaja ehitas müüja võrk üle tööandjate. Faili 111 keeles ei ole see käitaja valik (üks tööandja ei valinud teisi) ega süsteemi väljund (avaldused ei ole süsteemi otsused). See on **võrgu valik**: nimetaja tekib sellest, et paljud käitajad ostsid sama värava. Kandidaadi risk ei jagune tööandjate vahel; ta korrutub müüja kaudu. Atlas märgib selle praegu tingimusse, mitte uueks sõnavaraväärtuseks, kuni kontrollkäik teise võrgujuhtumi leiab.

## 2. CV-sõela hoidumine: viga on vastuse puudumine

**Fakt:** Castleman, Shen, Metevier, Springer ja Korolova (Princeton, arXiv:2602.18550, 20.02.2026) ehitasid CV-paarid, kus üks kandidaat on teadaolevalt kvalifitseeritum, ja mõõtsid üheksa LLM-i valikuid. Kui mudel paremat ei valinud, oli vigadest mediaan 93 protsenti põhjendamatu hoidumine ja 7 protsenti põhjendamatu valik. Ühe nõutava kvalifikatsiooni erinevuse juures langes enamik mudeleid alla 0,90 kehtivuse; nõrgim oli juhuslikust halvem (0,44). Mõõdetud kehtivus kõikus kuni 16 protsendipunkti selle järgi, milline mudel test-CV-d kirjutas.

**Fakt:** nimetaja tekib uurija valikust (sünteetilised paarid, teadaolev tõde) ja tingimus on tugev: päris värbamises ei ole tõde teada, seega ei ütle 93 protsenti, kui suur osa päris kandidaatidest valesti kõrvale jääb. See ütleb, milline viga mudelil on, kui viga tehakse: mitte vale inimese edutamine, vaid parema äratundmata jätmine.

**Loogika-tuletus:** hoidumine on väravavahi jaoks mugavaim viga, sest ta ei jäta jälge. Vale valik jätab inimese, kes võib ebaõnnestuda ja kelle kohta saab küsida; hoidumine jätab tühja koha, mille kohta keegi ei küsi. Harvard Business Schooli ja Accenture'i *Hidden Workers* (2021, küsitlus, mitte audit) ütles sama teises keeles: 88 protsenti värbamistarkvara kasutavatest tööandjatest ütles, et kvalifitseeritud kõrge oskustasemega kandidaadid sõelutakse välja täpse ametikirjelduse mittevastavuse tõttu, keskmise oskustaseme juures 94 protsenti. Küsitlus ei ole vea osa; see on käitaja enda ütlus, et tema värav eksib, ilma et ta vea osa avaldaks. Ennustuse (failid 103–108) keeles: meetodi näitamise kohustus puudub, vea osa puudub, aga tunnistus on olemas — ennustus sai vahevormi, mida kontrollkäik 27 peab teise näitega proovima.

## 3. Vastase tehtud nimetaja murrab nelja viisi

**Fakt:** Josten ja Weis (2025) muutsid rämpskirju GPT-3.5 Turboga ja testisid SpamAssassini: kuni 73,7 protsenti LLM-iga muudetud rämpsust klassifitseeriti õiguspäraseks; lihtsa sõnastikuasenduse rünne õnnestus maksimaalselt 0,4 protsendil. Teises uuringus (Expert Systems With Applications, 2025) märgistas Yahoo 90 protsenti AI-ga loodud andmepüügikirjadest rämpsuks ja Outlook ainult 4 protsenti, aga Yahoo märgistas ka 66,7 ja 58,7 protsenti õiguspärastest AI-kirjadest rämpsuks; Gmail märgistas 19 protsenti Outlookist tulnud õiguspärastest.

**Loogika-tuletus:** 73,7 protsendi nimetaja ei ole maailm (rämps ei tekkinud ise), mitte uurija valik üksi (uurija valis kirjad, aga nende kuju ehitas ründaja mudel), mitte käitaja valik ja mitte süsteemi väljund (kogum ei ole SpamAssassini otsused). Nimetaja tekib **vastase valikust**: ründaja valib just need sõnastused, mis väravast läbi lähevad, nagu numbrimärgi häirete kogumisse valiti just valesti loetud märgid (fail 109) — aga seal valis süsteem ise, siin valib vastane süsteemi vastu. Faili 111 neli viisi saavad viienda: maailmast, uurija valikust, käitaja valikust, süsteemi väljundist, **vastase valikust**. Sõnavara `nimetaja_tekib` saab uue väärtuse ja üks kaart kannab seda kohe.

**Loogika-tuletus:** vastase nimetaja on ainus, kus vea osa kasvab ründaja oskuse, mitte süsteemi halvenemise tõttu. SpamAssassin ei läinud halvemaks; vastane läks paremaks ja vea osa hüppas 0,4 protsendilt 73,7 protsendile sama värava juures. Seepärast ei ole turvalisuse vea osa kunagi süsteemi omadus üksi: see on süsteemi ja vastase vaheline suhe, ja kuupäev on osa arvust (fail 45 aegumine kehtib siin kõige tugevamalt).

## 4. Pettuse märge: maksja näeb keeldumist, mitte põhjust

**Fakt:** Wedge ja Kanter (BBVA andmetel, arXiv:1710.07709) viitavad tööstushinnangule: ainult umbes 1 viiest pettuseks kuulutatust on tegelik pettus ja umbes iga kuues klient on aasta jooksul saanud keeldumise õiguspärasele tehingule. Nende mudel vähendas valepositiivseid 54 protsenti 1,852 miljoni tehingu peal. Hinnang on viidatud, mitte nende mõõdetud; silt kaartidel peab seda ütlema.

**Loogika-tuletus:** siin tekib nimetaja süsteemi väljundist (pettuseks kuulutatud tehingud) nagu näotuvastuse tabamustel (fail 110): 4 viiest märgist on viga, kuigi mööduja ehk tavatehingu risk on väike. Vea hinna teljel on maksja vahepeal: ta näeb keeldumist (viga on nähtav sündmusena), aga ei näe põhjust ega skoori (viga on nähtamatu põhjendusena). Telg ei ole üks joon; nähtavus jaguneb sündmuse ja põhjenduse nähtavuseks. Kandidaat ei näe kumbagi, kaardiomanik näeb sündmust, seenekorjaja näeb vastust, aga mitte selle õigsust.

## Atlas mõõdab ennast

**Fakt:** `kaardid.json` v77: 176 kaarti, värav 152/176 (algallikaga 152), sildid Fakt 131 / Loogika-tuletus 24 / Tõenäoline 20 / Teooria 1. Kolm uut kaarti algallikaga (värbamismonokultuur, CV-sõela hoidumine, vastase nimetaja). Sõnavara `nimetaja_tekib` sai viienda väärtuse „vastase valikust" (1 kaart); välja kandvaid kaarte on nüüd 21. Pettuse märge jääb faili teksti, kaarti ei tehta, sest arv on viidatud hinnang, mitte mõõtmine — kontrollkäik 27 otsib algallikat.

## Kuumad leiud sellest käigust

1. **Fakt:** ühe müüja värbamisalgoritmid: 4 197 168 avaldust, 156 tööandjat; kümnele kohale kandideerinutest 4 protsenti lükati kõigist tagasi, neljale kandideerinutest 10 protsenti kõigist. Miks oluline: maksja ei näe viga, otsust ega müüjat; risk korrutub võrgu kaudu, mitte ei jagune.
2. **Fakt:** LLM-CV-sõelurite vigadest mediaan 93 protsenti on hoidumine, 7 protsenti vale valik. Miks oluline: viga on vastuse puudumine ja jätab tühja koha, mille kohta keegi ei küsi.
3. **Loogika-tuletus:** nimetaja tekib ka vastase valikust (SpamAssassin: LLM-rämpsust kuni 73,7 protsenti läbi, sõnastikurünne 0,4 protsenti). Miks oluline: faili 111 neli viisi said viienda; turvalisuse vea osa on suhe, mitte süsteemi omadus, ja kuupäev on osa arvust.
4. **Loogika-tuletus:** vea nähtavus jaguneb sündmuse ja põhjenduse nähtavuseks (pettuse märge: umbes 1 viiest märgist tõene; kandidaat ei näe kumbagi, kaardiomanik näeb sündmust). Miks oluline: telg failist 111 sai teise mõõtme.

## Järgmine järjekord (uuendatud 2026-12-17 06:18 EET, Muse)

1. **Agendikoodi stenogramm ja muudatusettepanekute tähtaeg** — ametlik protokoll: kas tingimuse, vea osa, nimetaja tekkimise ja maksja kohta küsiti; II lugemisele saatmine teisese allika pealt, silt Tõenäoline.
2. **TI-Hüppe suure uuringu tulemused** — kui avaldatakse 2026 lõpu poole: tingimus, vea osa, nimetaja tekkimine, omaniku olek, tõendi liik ja ilma-AI-ta mõõt kohe.
3. **Kontrollkäik 27** — far-out 26 nõrgad arvud: pettuse märge algallikas (Pascual ja Van Dyke 2015), võrgu valiku teine juhtum, käitaja tunnistuse ilma vea osata teine näide, ennustuse piir teise müügiargumendi näitega.
4. **Süntees 26** — nimetaja tekkimise viisid pärast viiendat ja võrgukandidaati; vea nähtavuse kaks mõõdet teljele.

## Allikad (kontrollitud 2026-12-17 browser.search abil)

- Agendikood: Riigikogu päevakord 14.–17. detsember 2026, punkt 26, 1092 SE I lugemine: https://www.riigikogu.ee/en/pressiteated/agenda-14-17-december-2026/
- Värbamismonokultuur: Bommasani jt, FAccT '26, arXiv:2605.27371: https://arxiv.org/pdf/2605.27371 ja projekti leht https://algorithmichiring.github.io/
- CV-sõel: Castleman jt, Princeton, arXiv:2602.18550: https://arxiv.org/html/2602.18550
- Hidden Workers: Fuller jt, Harvard Business School ja Accenture, 2021 (küsitlus; teisesed kokkuvõtted otsingus): https://strongercv.com/blog/hidden-workers-report
- Vastase nimetaja: Josten ja Weis 2025, SpamAssassin ja LLM-muudetud rämps: https://link.springer.com/chapter/10.1007/978-3-031-89363-6_16?error=cookies_not_supported&code=d4f69dca-ded6-47dd-a6b2-6beba4643b07
- Rämpspostifiltrid: Expert Systems With Applications 276 (2025) 127044: https://research.tees.ac.uk/ws/files/94462470/94408025.pdf
- Pettuse märge: Wedge ja Kanter, BBVA, arXiv:1710.07709: https://ar5iv.labs.arxiv.org/html/1710.07709

*Uuendatud: 2026-12-17 06:18 EET käik, Muse. Fail lisandus, `kaardid.json` v77 ja portaal uuendatud vanade koopiatega, midagi ei kustutatud ega üle kirjutatud. Avaldamine on Marguse otsus; prototüüp ei ole üles pandud.*
