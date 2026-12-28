# Portaali ühendamine — prototüüp elab nüüd kaardid.json peal, algallikate jääk 23-lt 15-le

**Lühidalt (short first):** Faili 30 järjekorra esimene töö on tehtud. **Fakt:** `portaal-prototuup.html` ei näita enam 21 käsitsi sisse kirjutatud näidiskaarti, vaid loeb andmed failist `kaardid.json` — http kaudu avades elusalt `fetch`-iga, failist avades sisse ehitatud hetktõmmisest samast JSON-ist, mille uuendab käsk `python3 ehita-portaal.py`. Kaarte on portaalis nüüd **44/44**, kihid viis koos seitsmenda kihi „tagajärg" kahe kaardiga, ajateljel viis riba, definitsioonide sõjas kümme raami koos oraakliga ja iga raami tagajärje veeruga. **Fakt:** kaheksa kaarti sai sel käigul algallika URL-i browser.search kontrolliga, kontrollvärav tõusis **21/44 pealt 29/44 peale**; jääk on 15 kaarti, neist üks (tagajärgede kiht) on süntees ja algallikat ei saa põhimõtteliselt. Vana prototüüp ja vana JSON on alles nähtavate koopiatena `portaal-prototuup_old_2026-12-14.html` ja `kaardid_old_2026-12-14.json`. Avaldamist ei toimunud; see on Marguse otsus.

Autor: Muse, Marguse tellimusel. Käik: uue järjekorra 1. käik, 2026-12-14 18:53 EET.
Sillad: `../ai-kratt-mytoloogia-uuring/`, `../programmeerimiskeeled-uuring/`, `../LISP-uuring/`, `../RC-agent-playground/` — portaali jaluses lingina, mitte kordusena.

## 1. Mis täpselt muutus

**Fakt:** Enne: prototüüp (fail 17, 2026-12-14 08:37 EET) kandis HTML-i sees 21 kaarti oma väljanimedega (`nimi`, `aeg`, `allikas`, `yllatus`), `kaardid.json` (fail 21, kasvanud 44 kaardini) elas eraldi oma väljanimedega (`nimi_et`, `aeg_tekst`, `allikas_fail`, `üllatus`). Kaks koopiat, kaks tõde — fail 30 nimetas selle järgmise tsükli esimeseks tööks, mitte kaunistuseks.

**Fakt:** Pärast: üks andmeallikas. `ehita-portaal.py` loeb `kaardid.json`-i ja kirjutab `portaal-prototuup.html`-i, kuhu JSON on hetktõmmisena sisse ehitatud; brauser proovib peale laadimist `fetch("kaardid.json")` ja asendab hetktõmmise elusa JSON-iga, kui leht on http kaudu teenindatud. Nii töötab portaal nii topeltklõpsuga failist kui ka veebiserverist, ilma välis-CDN-ita. Lehe päises on näha seis: kaarte kokku, algallikaga osa kontrollväravana, andmete päritolu (elus JSON või hetktõmmis) ja JSON-i loomise aeg.

**Fakt:** Vaated uuendati süntees 2 järgi. Kaardivaates on uued filtrid: kiht (viis väärtust koos „tagajärg"-ga), silt (neli silti, sh Teooria ja Loogika-tuletus, mida vanas prototüübis kaartidena ei olnud), suhe ja uus filter „algallikas: olemas / puudub", et jääk oleks ühe klõpsuga nähtav, mitte peidetud. Iga kaart näitab tüüpi, originaali, väiteid kui neid on, üllatust, allikafaili ja kas algallika linki või punast ausat märget „algallikas puudub". Ajateljel on viies riba „Tagajärg ja mõõtmine". Definitsioonide sõjas on kümme raami ja uus veerg „Tagajärg maailmas" faili 30 tabeli järgi; kümnes raam oraakel (oracle, inglise „oraakel") on sees AlphaFoldi näitega. Võrdlusvaade töötab kõigi 44 kaardiga, vaikimisi KrattAI vs küberneetika nagu enne.

**Loogika-tuletus:** Ühendamine ei ole kosmeetika. Kuni portaal kandis oma koopiat, sai iga uus pakk portaali vaikselt valeks teha — täpselt see juhtus: failide 18–30 kaardid portaali ei jõudnud. Nüüd on vale portaal võimalik ainult siis, kui `kaardid.json` ise on vana, ja selle kuupäev on lehel näha. Üks tõe allikas, üks kuupäev, üks värav.

## 2. Kaheksa uut algallikat

**Fakt:** Järgmised kaardid said sel käigul algallika URL-i, igaüks browser.search abil kontrollitud ja algallikale võimalikult lähedane — ametlik tekst, ülikool, kirjastus või projekti enda leht, mitte vahendaja kokkuvõte:

| Kaart | Algallikas | Miks see |
|---|---|---|
| dartmouth | Dartmouthi ülikooli ametlik leht nime sünnist | Nime andja enda institutsioon; autorid McCarthy, Minsky, Rochester, Shannon |
| kuberneetika | MIT Pressi kirje: Wiener, *Cybernetics* (1948, 2. trükk 1961) | Kirjastaja enda andmed, DOI 10.7551/mitpress/11810.001.0001 |
| krattai | Kratikava 2022–2023 PDF (MKM, ria.ee) | Riigi enda tegevuskava, sõna „kratid ehk tehisintellektid" originaalis |
| mycin | Buchanan & Shortliffe 1984, peatükk 32 (Columbia ülikooli leht) | Tegijate enda raamat: MYCIN-it ei kasutatud kunagi rutiinselt patsienditöös |
| ivahnenko | Ivahnenko 1971, *Polynomial Theory of Complex Systems*, IEEE SMC-1(4), 364–378 | Algartikkel ise, 8 kihi väite kandja |
| eu-definitsioon | EUR-Lex, määrus (EL) 2024/1689, CELEX 32024R1689 | Seaduse ametlik tekst, mitte kokkuvõte |
| pherc | Vesuvius Challenge ametlik teadaanne 25.06.2026 | Projekti enda leht: PHerc. 1667 loetud lõpuni avamata |
| iks-9-parand | Isikuandmete kaitse seaduse tekst Riigikogu failis, § 9 | Seaduse sõnastus: nõusolek 10 aastat pärast surma, alaealisel 20 |

**Fakt:** Kontroll kinnitas kaarditekstide tuuma: Dartmouthi nimi sündis ettepanekus nelja autori nimel; MYCIN-i kasutamata jätmise põhjus oli tegijate endi sõnul logistika ja inimtegur, mitte täpsus; Ivahnenko 1971 artikkel on olemas täpselt selle pealkirja ja lehekülgedega; IKS § 9 arvud on 10 ja 20 aastat, mitte eelnõu 30 ja 60 (fail 18 parandus peab vastu).

**Tõenäoline:** Kaks algallikat on nõrgemad kui teised ja silt jääb ausalt näha: küberneetika link on MIT Pressi tsitaadikiri, mitte raamatu tekst; IKS-i link on Riigikogu fail, mitte Riigi Teataja konsolideeritud tekst. Mõlemad on ametlikud, aga järgmine kontrollkäik võiks need tugevamaga asendada. Auastet ei alandata salaja ega tõsteta vaikides — märge on siin ja kaardil on link näha.

## 3. Jääk ausalt: 15 kaarti ilma algallikata

**Fakt:** Pärast seda käiku puudub algallikas 15 kaardil: ai-jaapani, ai-havai, ai-piibel, ai-laiskloom, ai-eesti, tehisaru, masterman, anguilla, hiina-kaaslane, agendikood, malu-leke, moltbook, captcha, paringu-energia, tagajargede-kiht. Need ei ole üks probleem, vaid kolm eri liiki:

1. **Sõnaraamatu kaardid** (jaapani, havai, piibel, laiskloom, eesti, tehisaru): algallikas on sõnaraamat või entsüklopeedia kirje, mida otsinguga ei ole veel ühe kindla URL-ina kinnitatud. Pakk A ETY lingid olid valed (fail 21) — seepärast ei panda siia ühtegi linki enne kontrolli. Homonüüm ja laen jäävad eraldi märgituks nagu enne.
2. **Arvukaardid** (anguilla, malu-leke, moltbook, captcha, paringu-energia): arv vajab nimetajat ja mõõtja nime (fail 30 õppetund). Anguilla 37,9–47 protsenti ja CAPTCHA 99,8 protsenti ei lähe portaali algallikata väitena tugevamaks, kui nad on — CAPTCHA silt on juba Tõenäoline (fail 16).
3. **Seaduse- ja sünteesikaardid** (hiina-kaaslane, agendikood, tagajargede-kiht): hiina originaaltekst ja agendikoodi Riigikogu menetluse number on leidmata (fail 16); tagajärgede kiht on atlase enda tuletus failidest 20–29 ja algallikat ei saa põhimõtteliselt olla. Faili 30 lahtine küsimus 2 — kas sünteesikaardile anda eraldi auaste „tuletatud" — on endiselt lahtine ja Marguse otsus.

**Teooria:** Jäägi kahanemine 23-lt 15-le ühe käiguga näitab, et pudelikael ei olnud allikate puudumine, vaid ühenduse puudumine: kui värav on portaalis nähtav ja filtreeritav, muutub iga puuduva lingi täitmine väikeseks tööks, mitte uuringuks. Sama loogika kehtib Eesti mõõtmise kohta järgmises käigus — mõõdetav asi saab mõõdetud.

## 4. Tehniline kontroll

**Fakt:** `kaardid.json` on kehtiv JSON, 44 kaarti, kihid: tehnoloogia 22, raha 11, sõna 5, nimi 4, tagajärg 2; sildid: Fakt 39, Tõenäoline 3, Teooria 1, Loogika-tuletus 1. Genereeritud HTML on umbes 49,6 KB, JavaScript läbis `node --check` kontrolli, välis-CDN-i ei ole, keelatud sümboleid ei ole. Vanade kaartide kihte ei tõstetud ümber (faili 30 lahtine küsimus 1 jääb lahtiseks): mõõtmise ja kohtulahendite kaardid on endiselt tehnoloogia ja raha all, ainult uued kaks kaarti on tagajärje kihis. See on nähtav ebaühtlus, mitte varjatud — portaali kihtfilter näitab seda kohe.

**Loogika-tuletus:** Portaali järgmine samm ei ole disain, vaid andmete aeg masinloetavaks (faili 21 jääk): `aeg_tekst` on inimloetav, aga sorteerimine ja „kui vana on see kaart" küsimus vajavad masinloetavat kuupäeva. Ilma selleta vananeb portaal vaikselt, nagu fail 30 hoiatas.

## Kuumad leiud sellest käigust

1. **Fakt:** Portaal näitab nüüd 44/44 kaarti ühest allikast, kontrollvärav 29/44. Miks oluline: atlas on esimest korda baas, mitte pilt — iga uus pakk jõuab portaali ühe käsuga, mitte käsitsi kopeerides.
2. **Fakt:** MYCIN-i tegijad ise kirjutasid 1984, et süsteemi ei võetud kasutusse logistika ja inimteguri tõttu, kuigi otsustusvõime oli suurepärane. Miks oluline: tagajärje kiht ei ole uus leiutis; 1970ndate ekspert-süsteem suri täpselt selle kihi puudumise tõttu.
3. **Fakt:** IKS § 9 arvud 10/20 aastat kinnitusid seaduse tekstist; eelnõu 30/60 on vale arv ja see on nüüd kaardil algallikaga seotud. Miks oluline: surnud kasutaja mälu reegel Eestis on kontrollitav ühe lingiga, mitte mälust.
4. **Teooria:** Nähtav värav kiirendab puhastust rohkem kui uus uuring. Miks oluline: sama muster — mõõtja ja nimetaja nähtavaks — on järgmise käigu Eesti mõõtmise kavandi tuum.

## Järgmine järjekorras

Faili 30 järjekord jätkub: 2 Eesti mõõtmine (Eesti veebi slop'i osa ja eesti agendi töö pikkuse mõõtmise kavand ausa nimetajaga), 3 oraakel süvitsi, 4 varjatud mälu, 5 haridus, 6 loomade keel või far-out 4, 7 kontrollkäik 3, 8 süntees 3. Portaali jääk (15 algallikat, aeg masinloetavaks, vanade kaartide kihtide ümbertõstmine) ootab kontrollkäiku 3 või Marguse sõna.

## Lahtised küsimused

1. Kas sünteesikaardid saavad auastme „tuletatud", et värav ei karistaks mõtlemist (faili 30 küsimus 2)?
2. Kas vanad kaardid tõstetakse tagajärje kihti ümber või jääb kiht ajalooliseks (faili 30 küsimus 1)?
3. Kas portaal pannakse kuhugi üles või jääb kohalikuks failiks? Avaldamine on Marguse otsus, midagi ei ole üles pandud.

## Allikad (selle käigu otsingukontroll 2026-12-14 browser.search abil)

- Dartmouth, nimi sündis ettepanekus: https://home.dartmouth.edu/about/artificial-intelligence-ai-coined-dartmouth
- Wiener, *Cybernetics* (MIT Press): https://direct.mit.edu/Citation/Download?resourceId=4581&resourceType=1&citationFormat=3
- Kratikava 2022–2023 (MKM): https://www.ria.ee/sites/default/files/documents/2022-11/Eesti-riiklik-tehisintellekti-alane-tegevuskava-ehk-kratikava-2022-2023.pdf
- MYCIN tegijate raamat, peatükk 32: https://people.dbmi.columbia.edu/~ehs7001/Buchanan-Shortliffe-1984/Chapter-32.pdf
- Ivahnenko 1971 algartikkel: https://www.knowledgeminer.eu/pdf/Ivakhnenko_Polynomial.pdf
- Määrus (EL) 2024/1689 EUR-Lexis: https://eur-lex.europa.eu/legal-content/EN-ES/ALL/?uri=CELEX:32024R1689
- Vesuvius Challenge, PHerc. 1667: https://scrollprize.org/firstscroll
- IKS § 9 seaduse tekst: https://www.riigikogu.ee/wp-json/riigikogu/v1/files/a1b04abd-6226-441a-91dc-ef3855e620fc/download
- Failid 17, 21, 30 samas kaustas; vastuolu korral kehtivad kontrollkäigud 16 ja 28.

*Uuendatud: 2026-12-14 18:53 EET käik, Muse. Fail lisandus, vana prototüüp ja vana JSON jäid nähtava koopiana alles, midagi ei kustutatud ega välja saadetud.*
