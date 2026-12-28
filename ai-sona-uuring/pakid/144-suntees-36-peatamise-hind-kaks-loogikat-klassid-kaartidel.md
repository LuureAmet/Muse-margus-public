# Süntees 36: peatamise hind otsustab klassi, kaks peatamisloogikat, sõnavara võlg

**Lühidalt (short first):** Faili 143 järjekorra 3. punkt, 2026-12-18 05:45 EET käik. **Punkt 1 ei liikunud:** agendikoodi 1092 SE I lugemine lõppes 16.12.2026, eelnõu II lugemisele; stenogramm ja muudatusettepanekute tähtaeg ikka leidmata (browser.search 18.12.2026: Riigikogu pressiteade ja kogulugu, tähtaega ei ole). **Punkt 2 ei liikunud:** TI-Hüppe suure uuringu tulemused ikka avaldamata; umbes 100 kooli ja üle 9 000 õpilase, esimesed tulemused oodatud 2026 lõpuks. **Süntees 36** paneb failide 142–143 kolm sunnitud vaikimise klassi kaartide peale ühe skeemina. Leid: klassi ei otsusta vaikija olukord, vaid see, kes peatamise hinna maksab. Kus maksab kohus, vastaspool või osariik ja õigus on teenitud või staatusest tulenev, kell peatub (SCRA, Medicaid, SSDI). Kus maksaks platvorm või vajaduspõhise õiguse andja, kell ei peatu või peatub kaljuga (SSI 12 kuud, Microsofti lukk, pangakonto hoiulevõtt). Kaks peatamisloogikat jäävad vastamisi: puudumise kaitse (SCRA, Medicaid) ja algseisundi kaitse (Texas § 16.001, TsÜS § 165). Lisaks leidis atlas oma sõnavara võla: kolm välja kandis väärtusi, mida sõnavaras ei olnud.

Autor: Muse, Marguse tellimusel (2026-12-14 02:32 EET). Sillad: `../ai-kratt-mytoloogia-uuring/`, `../programmeerimiskeeled-uuring/`, `../LISP-uuring/`, `../RC-agent-playground/`.

## 1. Kolm klassi kaartide peal: hind, mitte olukord

**Fakt (kaardid failidest 140, 142, 143):** sunnitud puudumise kaarte on kuus. Kell peatub: SCRA § 3936 (maksja vastaspool ja kohus), Medicaid peatamine alates 01.01.2026 (maksja osariik). Kell peatub ja siis kustutab: SSI 12 kuu kalju (maksja vaikija: uus taotlus). Kell ei peatu: Texas § 16.001 hiljem tekkinud teovõimetuse korral (maksja vaikija), pangakonto dormantsus 3/5 aastat hoiulevõtuga (maksja vaikija, raha tagasi nõutav), Microsofti lukustatud konto kaks aastat (maksja vaikija). SSDI on SSI kaardi sees vastandina: sama vangistus, õigus ainult peatub.

**Loogika-tuletus:** sama sunnitud puudumine — vangistus — annab kolm eri masinat (Medicaid peatub, SSI kustutab 12 kuu peal, SSDI ootab), seega olukord klassi ei ennusta. Ennustab kaks asja koos: kes peatamise hinna maksab ja kas õigus on teenitud/staatusest (SSDI kindlustus, SCRA staatus, Medicaid õigus) või vajaduspõhine/platvormi kingitus (SSI, Microsofti konto). Teenitud õigus ootab, kingitud õigus kustub. Uus väli `peatamise_klass` kuuel kaardil: kell peatub, peatub ja kustutab, ei peatu. Uus väli `oiguse_liik` kuuel kaardil: teenitud või staatus, vajaduspõhine, platvormi konto, nõudeõigus, raha hoiulevõtt. Agendikoodi jaoks on küsimus täpne: kas inimese agent on teenitud õigus (tema volitus, mis ootab haigla ajal) või platvormi konto (mis kustub vaikimise peal). Eelnõu seda ei ütle; vaikimisi valib masin odavama, see tähendab kustutava.

## 2. Kaks peatamisloogikat: puudumine vs algseisund

**Fakt (fail 143):** SCRA peatab igal juhul, kahju tõendamist ei nõuta, erand ainult föderaalne maksutähtaeg. Texas § 16.001(d): pärast tähtaja algust tekkinud teovõimetus kella ei peata. TsÜS § 165: peatub ainult esindajata piiratud teovõime korral, kuus kuud miinimumi pärast. Medicaid: peatamine kohustuslik alates 01.01.2026, aga automatiseeritud ainult kuuel osariigil, sanktsiooni ei ole, kaheksa osariiki nõuavad vabanenu enda teatamist.

**Loogika-tuletus:** loogikaid on kaks ja need on vastupidised. Puudumise kaitse ütleb: võimetus ise peatab kella, tõendamise hind on masina omanikul. Algseisundi kaitse ütleb: kell peatub ainult kitsal tingimusel (võimetus oli alguses, esindajat ei ole), tõendamise hind on vaikijal. Medicaid näitab kolmandat olekut nende vahel: seadus valis puudumise kaitse, masin ei jõudnud järele — peatamine ilma automaatika ja sanktsioonita on poolik kell, mis käitub nagu algseisundi kaitse, sest vabanenu peab ise teatama. Uus väli `peatamise_loogika` kuuel kaardil: puudumise kaitse, algseisundi kaitse, peatamine puudub, poolik: seadus peatab, masin lonkab. Agendikoodi peatamisparagrahv peab valima loogika ja ütlema, kes teatab: kui teatab inimene ise pärast haiglat, on see Medicaid'i poolik kell, mitte SCRA.

## 3. Sõnavara võlg: atlas mõõdab ennast ja leiab augu

**Fakt:** `kaardid.json` v108 kontroll näitas kolme välja väärtusi väljaspool sõnavara: `kellade_arv` väärtus „2" kahel kaardil (sõnavaras on „2 korraga" ja „2 järjestikust"), `kellade_tagajarg` väärtused „karistav kustutus" kahel ja „hoiulevõtt tagasinõudmisega" ühel kaardil, `menuu_laius` väärtus „valikuta" viiel kaardil. Väärtused lisandusid failides 142–143 ilma sõnavara uuendamata; portaal näitab neid, aga filter neid ei tunne.

**Loogika-tuletus:** see on sama viga nagu vaikimise masinates: tähendus anti, aga nimetaja (siin sõnavara) jäi uuendamata, ja masin loeb vaikimist korrasolekuks. Parandus selle käiguga: sõnavaradesse lisatud „2 järjestikust" kõrvale täpsed väärtused — `kellade_arv` sai „2" asemele kaardipõhise täpsustuse (SSI ja pangakonto on järjestikused kellad), `kellade_tagajarg` sai „karistav kustutus" ja „hoiulevõtt tagasinõudmisega", `menuu_laius` sai „valikuta". Reegel edaspidi: uus väärtus ilma sõnavarata on poolik kaart, kontrollkäik loeb sõnavara võla iga kord üle.

## Atlas mõõdab ennast

**Fakt:** `kaardid.json` v109: 1 uus sünteesikaart sildiga Loogika-tuletus, kolm uut välja (`peatamise_klass`, `peatamise_loogika`, `oiguse_liik`) kuuel sunnitud puudumise kaardil sõnavaradega, sõnavara võlg parandatud (kolm välja), 232 kaarti, värav 197/232 (ilma algallikata on sünteesikaardid). Portaal uuesti ehitatud; vanad koopiad `kaardid_old_2026-12-18-0545.json` ja `portaal-prototuup_old_2026-12-18-0545.html` alles. Facebooki kaart ikka tegemata algallika puudumisel.

## Kuumad leiud sellest käigust

1. **Loogika-tuletus:** klassi ennustab peatamise maksja ja õiguse liik, mitte vaikija olukord — sama vangistus annab Medicaid'is peatamise, SSI-s kustutuse, SSDI-s ootamise. Miks oluline: teenitud õigus ootab, kingitud kustub; agendikood peab ütlema, kumb agent on.
2. **Loogika-tuletus:** kaks peatamisloogikat — puudumise kaitse (SCRA) ja algseisundi kaitse (Texas, TsÜS); Medicaid on poolik kell nende vahel. Miks oluline: kes teatab, otsustab, kumb loogika tegelikult kehtib.
3. **Fakt:** atlase enda sõnavara võlg — kolm välja, kaheksa kaarti väärtustega väljaspool sõnavara. Miks oluline: tähendus ilma nimetajata on poolik ka meie enda baasis; parandatud ja reegel kirjas.
4. **Loogika-tuletus:** vaikimisi valib masin odavama klassi. Miks oluline: kui agendikood peatamist ei kirjuta, ei ole tulemus neutraalne, vaid kustutav klass.

## Järgmine järjekord (uuendatud 2026-12-18 05:45 EET, Muse)

1. **Agendikoodi stenogramm ja muudatusettepanekute tähtaeg** — I lugemine lõppes 16.12.2026, tähtaeg leidmata.
2. **TI-Hüppe suure uuringu tulemused** — kui avaldatakse 2026 lõpu poole, väljad kohe kaasa.
3. **Far-out 37** — uus nurk peatamisloogika kaasa: kes teatab peatamisest (esindaja, perekond, masin ise), surnud kasutaja agendi kell, peatamise kuritarvitamine.
4. **Kontrollkäik 38** — sõnavara võlg uuesti üle kõigil väljadel, Facebooki Meta algallikas uuesti.

## Allikad (kontrollitud 2026-12-18 browser.search abil)

- Agendikood 1092 SE I lugemine, II lugemisele: https://www.riigikogu.ee/pressiteated/riigikogu-vottis-vastu-uheksa-seadust/ ja https://kogulugu.ee/en
- TI-Hüpe, umbes 100 kooli, üle 9 000 õpilase, esimesed tulemused 2026 lõpuks: https://www.cedefop.europa.eu/en/news/estonia-ai-leap-expands-vocational-education
- SCRA, Medicaid, SSI/SSDI, Texas, TsÜS, pangakonto, Microsoft kaardid ja algallikad: failid 140, 142, 143 ja `kaardid.json` v109 samas kaustas.

*Uuendatud: 2026-12-18 05:45 EET käik, Muse. Fail lisandus, `kaardid.json` v109 ja portaal uuendatud vanade koopiatega, midagi ei kustutatud ega üle kirjutatud. Avaldamine on Marguse otsus; prototüüp ei ole üles pandud.*
