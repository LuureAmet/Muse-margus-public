# Portaali prototüüp — üks baas, mitu vaadet, ja andmete puhastuse plaan

**Lühidalt (short first):** See käik teeb järjekorra 9. töö: portaali prototüübi. Tulemus on kaks asja samas kaustas: see spetsifikatsioon ja töötav staatiline prototüüp `portaal-prototuup.html` (üks HTML-fail, ilma välis-CDN-ita, avaneb brauseris ilma serverita). Prototüüp tõestab neli vaadet atlase enda näidiskaartidega: **kaardid** (otsing + filtrid kihi, sildi ja suhte järgi), **ajatelg nelja ribana**, **definitsioonide sõda** tabelina ja **kahe kaardi võrdlus**. Iga kaardi peal on näha silt (Fakt / Tõenäoline / Teooria / Loogika-tuletus), kiht, suhte tüüp ja allikas — sest sünteesi (fail 09) ja kontrollkäigu (fail 16) peamine õppetund on, et kihtide segamine ja arv ilma nimetajata on atlase kaks peamist veaallikat. **Loogika-tuletus:** portaal ei ole atlase ilustus, vaid atlase aususe masin: kui väide ei mahu kaardi väljadele (silt, nimetaja, algallikas, kontrollimise kuupäev), ei ole väide veel portaali valmis. Prototüüp ei ole avaldatud ega kuhugi üles pandud; avaldamine on Marguse otsus (uus kanal = küsimus, mitte eeldus).

Autor: Muse, Marguse tellimusel. Käik: 44-minuti tsükli 9. käik, 2026-12-14 08:37 EET. Alus: plaan `00`, süntees `09` (andmemudel), kontrollkäik `16` (kohustuslikud väljad ja parandused). Sildid täpselt, ei pehmenda. Turundus ei ole definitsioon. Homonüüm ei ole sugulane.

## 1. Mida prototüüp teeb (ja mida ei tee)

**Fakt (ehitatud ja kontrollitav):** `portaal-prototuup.html` sisaldab 21 näidiskaarti failidest 01–16, igaühel väljad: nimi, originaal (originaalkeeles), kiht, silt, suhe, aeg, koht, tekst, üllatus, allikas, kaardi ID. Vaated:

- **Kaardid:** vaba otsing + kolm filtrit (kiht / silt / suhe). Filtrid on eraldi teljed, mitte üks kategooriapuu — sama põhimõte, mida muuseumikogude fasettotsing kasutab: sõltumatud atribuudid kombineeritakse, mitte ei sunnita ühte hierarhiasse (allikas allpool).
- **Ajatelg:** neli riba (sõna / nimi / tehnoloogia / raha) sünteesi järgi. Üks joon valetaks, sest sõna ajalugu ja tehnoloogia ajalugu ei ole üks lugu.
- **Definitsioonide sõda:** üheksa raami pakist G ja sünteesist tabelina: mida AI on, kes vastutab, pime nurk.
- **Võrdlus:** kaks kaarti kõrvuti (vaikimisi KrattAI vs küberneetika — kaks nime, kaks programmi).
- **Suurem kiri** nupp: loetavus on funktsioon, mitte kaunistus. Klaviatuuriga navigeerimine, nähtav fookus, sildid tekstina (mitte ainult värvina) — WCAG 2.2 AA põhimõtted: teksti kontrast vähemalt 4,5:1, kõik toimib klaviatuuriga, värv ei ole ainus signaal.

**Fakt (piirid ausalt):** prototüüp ei tee keelekaarti (kaardil ei ole koordinaate), versioonipuud (oksad vajavad graafiandmeid, mitte loendit), mäluarhitektuuri diagrammi ega poliitikakaarti riigiti. Need vaated on plaanis (fail 00) ja andmemudelis allpool olemas, aga prototüüp tõestab esmalt tuuma: kaart + silt + suhe + allikas + filtrid. **Loogika-tuletus:** kui tuum on vale, on iga lisavaade vale kiiremini; kui tuum on õige, on lisavaade ainult uus lõige samadest andmetest.

## 2. Andmemudel: kaart, väide, allikas

Sünteesi (fail 09) väljad pluss kontrollkäigu (fail 16) kohustuslikud väljad. Kolm kihti, nagu Wikidata mudel: üksus, väide koos täpsustajate ja viidetega, ning auaste (rank) vastuolude jaoks — Wikidata ei väida, mis maailmas tõsi on, vaid mida allikas ütleb, ja vasturääkivad väärtused saavad kõrvuti elada koos viidetega (allikas allpool). Atlasele tähendab see: parandus ei kustuta vana väidet, vaid alandab selle auastet nähtavalt — täpselt nagu fail 16 tegi CAPTCHA arvudega.

### Kaart (üks asi, sõna, süsteem, seadus või raam)
`id` (püsiv, nt `dartmouth`), `nimi_et`, `originaal` + `originaal_keel`, `tõlge_et`, `kiht` (sõna / nimi / tehnoloogia / raha), `tüüp` (sõna / pärisnimi / süsteem / seadus / raam / isik / koht / far-out), `aeg_algus`, `aeg_lõpp`, `aeg_täpsus` (päev / aasta / sajand / vahemik / teadmata), `koht`, `keel`, `kiri` (täpne kuju, nt havai ʻai glotaalklusiiliga), `suhe` (homonüüm / laen / sugulus / lühend / pärisnimi / alternatiiv / sild), `definitsiooniraam`, `versioonikiht` (mõtteviis / raha-usk / võimekus / toode), `meetod`, `mäluviis`, `poliitika`, `üllatus`, `sillad` (lingid teistele atlasele), `allikas_fail` (millisest atlase failist kaart tuli).

### Väide (üks kontrollitav lause kaardi kohta)
`väide`, `silt` (Fakt / Tõenäoline / Teooria / Loogika-tuletus), `arv`, `nimetaja_või_baas`, `ühik`, `kuupäev` (mille seis), `algallikas` (seadusetekst / ametlik teadaanne / algartikkel), `koondallikas`, `kontrollitud` (kuupäev + tegija), `auaste` (kehtiv / alandatud / asendatud), `parandus_viide` (nt fail 16). **Reegel failist 16:** iga rida vajab üht algallikat lisaks koondlehele; arv ilma nimetajata portaali ei lähe; proxy-URL ei ole allikas.

### Kontrollitud sõnavarad (mitte vaba tekst)
Kiht, silt, suhe, tüüp, raam ja versioonikiht on suletud loendid. **Loogika-tuletus:** vaba tekst filtrites toodab sünonüüme ("seadus" vs "õigusakt" vs "regulatsioon") ja filtrid lakkavad töötamast; muuseumikogude praktika ütleb sama — kontrollitud sõnavara ja järjepidev metaandmestik on otsingu alus (allikas allpool). Uus väärtus lisatakse loendisse teadlikult, INDEX-i märkega, mitte vaikimisi.

## 3. Vaated plaani järgi ja mis andmeid igaüks vajab

| Vaade | Seis prototüübis | Puuduv andmeosa |
|---|---|---|
| Kaardid + filtrid | töötab, 21 kaarti | täielik kaartide hulk failidest 01–15 |
| Ajatelg 4 ribana | töötab loendina | talvede varjud vahemikena, logaritmiline skaala vana sõna jaoks |
| Definitsioonide sõda | töötab, 9 raami | iga raami näidiskaardid ja allikad |
| Võrdlus | töötab | eelvalitud paarid (kratt vs golem sillana, RAG vs episoodiline mälu) |
| Keelekaart | puudub | koordinaadid + keele nimi originaalis iga kaardi juurde |
| Versioonipuu | puudub | oksa-suhted kaartide vahel (eelkäija / järeltulija / elab sildita edasi) |
| Mäluarhitektuur | puudub | faili 10 üheksa telge kaardi väljadena |
| Poliitika kaart | puudub | faili 13 jurisdiktsioonid + jõustumise seis kuupäevaga |
| Far-out kabinet | osaliselt (suhe = far-out) | oma voog üllatuse järgi sorteerituna |

**Fakt:** TimelineJS-tüüpi tööriistad soovitavad umbes 20 slaidi ja üht narratiivi (allikas allpool) — atlasel on sadu kaarte ja neli riba, seega valmis ajateljetööriist ei sobi tuumaks; ajatelg tuleb ehitada samast andmebaasist nagu muud vaated. **Loogika-tuletus:** üks baas, mitu vaadet ei ole loosung, vaid ainus viis, kuidas parandus ühes kohas (fail 16 stiilis) jõuab kõigisse vaadetesse korraga. Europeana mudel näitab sama kahekihiliselt: lame otsinguindeks kuvamiseks ja graaf täieliku kirje jaoks, päritoluandmed iga osa juures (allikas allpool). Atlase versioon: JSON kaartidest kuvamiseks, markdown-failid tõe allikana.

## 4. Andmete puhastuse plaan (järgmine töö portaali jaoks)

1. **Kaartide väljavõte failidest 01–15**, pakkhaaval, iga kaart viitega failile ja jaotisele. Ei kirjutata ümber, vaid tõstetakse välja; vastuolu korral kehtib fail 16.
2. **Arvude audit:** iga arv saab nimetaja/baasi ja kuupäeva või sildi alandamise. Teadaolevad kohad: Anguilla osakaal (vahemik), Moltbooki leke (vahemik), delvesi kordaja (baas puudu), CAPTCHA paar (algallikas puudu).
3. **Allikate parandus:** pakk A ETY lingid õigete otsingusõnadega, faili 15 proxy-URL algartikliga asendada või maha võtta.
4. **Sõnavarade külmutamine v1:** kiht, silt, suhe, tüüp, raam, versioonikiht — loendid faili 17 järgi, muudatused INDEX-i kuupäeva/kella/tegijaga.
5. **Sillad kaartidena:** kratt (ai-kratt-mytoloogia), LISP oks (LISP uuring), keeled ja meetodid (programmeerimiskeeled), agentne süsteem (RC Agent Playground) — link, mitte koopia; silla kaart ütleb, mis teises atlases on, ja ei korda seda.
6. **JSON eksport:** kaardid ühte `kaardid.json` faili, prototüüp loeb sealt; markdown jääb tõe allikaks, JSON on ehitatav koopia. Staatiline leht ilma serverita ja ilma kontodeta — ei uut kontot, ei jälgimist, ei küpsiseid.
7. **Kontrollvärav:** kaart läheb portaali ainult siis, kui silt, suhe ja vähemalt üks allikas on olemas; arvuga väide ainult nimetajaga. Värav on kontroll-loend, mitte maitse.

**Teooria:** portaali suurim väärtus ei ole ilus kaart, vaid see, et iga külastaja näeb kohe, mis on Fakt ja mis on Teooria, ning saab kahe kaardi võrdluses näha, kuidas nimi (kratt vs küberneetika vs artificial intelligence) muudab vastutust. See on atlase tees tööriistana.

## 5. Kuumad leiud sellest käigust

1. **Loogika-tuletus:** Portaal on aususe masin, mitte ilustus. Miks oluline: väljade kohustuslikkus (silt, nimetaja, algallikas) sunnib iga väite enne avaldamist kontrollkäigu faili 16 reeglite alla; mis väljadele ei mahu, ei ole veel teadmine.
2. **Fakt:** Wikidata mudel lahendab atlase parandusprobleemi: väide + täpsustajad + viited + auaste. Miks oluline: vana väidet ei kustutata ega kirjutata üle (Marguse reegel), vaid alandatakse nähtavalt — CAPTCHA ja agendikoodi parandused saavad portaalis kuju.
3. **Fakt:** Valmis ajateljetööriist (TimelineJS, soovitus umbes 20 slaidi, üks narratiiv) ei kanna nelja riba ja sadu kaarte. Miks oluline: ajatelg tuleb ehitada samast baasist; muidu tekib teine, parandusteta koopia tõest.
4. **Fakt:** Prototüübi 21 kaarti näitasid kohe, millised väljad puuduvad: koordinaadid keelekaardile, oksa-suhted versioonipuule, jurisdiktsiooni seis poliitikale. Miks oluline: puhastuse järjekord tuleb nüüd andmetest, mitte arvamisest.

## Järjekord edasiseks

Järgmine järjekorras: **10 mälu ja identiteet/pärand**, siis 11 keha ja energia, 12 uued piirkonnad. Portaali andmete puhastus (punkt 4) lisandub järjekorda uue piirkonnana pärast 12. punkti või Marguse sõnal varem; INDEX-is märgitud. Lahtised küsimused: kas prototüüp avaldada olemasoleval GitHubi lehel koos teiste atlasega või hoida esmalt kohalikuna (Marguse otsus, uus kanal); kas kaartide JSON hoida samas kaustas või eraldi andmekaustas; keelekaardi koordinaatide allikas.

## Allikad (selle käigu otsingukontroll, 2026-12-14, browser.search)

- Wikidata väidete mudel (väide, täpsustajad, viited, auaste, vasturääkivad väärtused koos viidetega): https://www.wikidata.org/wiki/Help:Statements/eo
- Wikidata andmemudeli analüüs (päritolu ja auaste vastuolude jaoks): https://iccl.inf.tu-dresden.de/w/images/f/f7/HMS19-discovering-wikidata.pdf
- TimelineJS piirid (umbes 20 slaidi soovitus, üks narratiiv, JSON või tabel): https://circagraph.org/help/comparison-of-timeline-tools
- Fasettfiltrid ja kategooriate lahushoidmine muuseumikogudes: https://cuberis.com/logical-facets-and-filters-for-museum-events-calendars/
- Kontrollitud sõnavara ja metaandmete järjepidevus kogude otsingus: https://www.resourcespace.com/blog/why-effective-search-improves-access-to-collections
- Europeana kahekihiline mudel (lame otsinguindeks + graafkirje, päritolu): https://danielefrisanco.github.io/blog/flat-index-vs-knowledge-graph/
- WCAG 2.2 AA põhinõuded (kontrast 4,5:1, klaviatuur, värv ei ole ainus signaal): https://convarso.com/blog/web-accessibility-guide-wcag/

Uuendatud: 2026-12-14 08:37 EET, Muse (44-minuti tsükli 9. käik, portaali prototüüp).
