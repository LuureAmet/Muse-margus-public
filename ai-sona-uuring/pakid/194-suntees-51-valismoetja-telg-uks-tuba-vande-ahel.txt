# Süntees 51: välismõõtja on telg, mitte koristaja liik; uks ja tuba sai välja; vanne on tõendi liik koos ahelaga

**Lühidalt (short first):** Faili 193 järjekorra 3. punkt, 2026-12-19 18:25 EET käik. **Punkt 1 ei liikunud:** agendikoodi algteksti ega stenogrammi sel käigul ei loetud; otsing annab sama seisu (valitsus kiitis eelnõu heaks novembris, esimene lugemine 16. detsembril failide 188–193 järgi, täiskogu tuleb kokku 11. jaanuaril 2027, muudatusettepanekute tähtaeg 04.01.2027 kell 16:00). **Punkt 2 ei liikunud:** TI-Hüppe suure uuringu tulemused on ikka avaldamata; TI-Hüppe enda leht ütleb umbes 9 000 õpilast ja tulemused oodatud 2026. aasta lõpus. **Süntees 51** otsustab faili 192 lahtise küsimuse: välismõõtja ei ole koristaja liik, vaid omaette telg nagu rakendamise jälgimine. EDPB kaart liikus seepärast koristaja liigi väljalt maha väärtusele „koristaja puudub, ainult mõõtja" ja välismõõtja teljele. Kolm uut välja 19 koristajakaardil: `uks_voi_tuba`, `valismoetja`, `sailitamise_kirjeldus`. Vanne sai tõendi liigi väärtuseks (2 FTC kaarti) ja ahel loendati lahti. `kaardid.json` v159: 317 kaarti, värav 267/317, sõnavara 0/3 946.

Autor: Muse, Marguse tellimusel (2026-12-14 02:32 EET). Sillad: `../ai-kratt-mytoloogia-uuring/`, `../programmeerimiskeeled-uuring/`, `../LISP-uuring/`, `../RC-agent-playground/`. Homonüüm ja laen eraldi; turundus ei ole definitsioon. Vastuolu korral kehtib fail 194 sünteesi otsustes, algallikate faktides kehtivad failid 189–193.

## 1. Välismõõtja on telg, mitte amet

**Loogika-tuletus (failide 190–193 pealt):** koristaja liik ütleb, kes koristab ja millise siduvusega. Välismõõtja ei muuda kumbagi: California DROP on mõlemal kaardil iseenda aruandja ja sama masin, aga üks kaart on iseenda teade ja teine välisloendus enne auditit (154 töötlemata maaklerit, fail 190). Kui mõõtja oleks koristaja liik, peaks sama koristaja vahetama ametit iga kord, kui keegi väljast loendab. Amet ei vahetu; vahetub tõendi omanik. Seepärast on välismõõtja telg, kolmas koristaja telg liigi ja jälgimise kõrval.

**Fakt (`kaardid.json` v159 loendus):** uus väli `valismoetja` 19 kaardil: puudub 7 kaarti, puudub koos põhjusega 6 kaarti (koristaja loendab ise, koputaja käivitab, audit hiljem, keha jälgib ise rahuloluni, käitaja uurijad loendavad, loendus tekstita tablool), välisloendus enne auditit 1, välisküsitlus nimetaja lekkega 1, järelkasutuse välisloendus 1, detektori märgistus vabatahtliku käes 1, süntees 2.

**Loogika-tuletus:** „puudub" ei ole üks seisund, vaid kuus eri põhjust, ja põhjus on väärtuse sees kirjas samal põhjusel nagu jälgimise „ei mõõdeta" lõhenes failis 191. LGSCO puudub välismõõtja, sest keha jälgib ise iga soovitust rahuloluni; Google'i tablool puudub välismõõtja, sest loendust ei saa masin lugeda (fail 193). Esimene puudumine on tugevus, teine nõrkus. Väärtus ilma põhjuseta paneks need ühte lahtrisse ja varjaks just selle, mille pärast telg tehti.

**Loogika-tuletus:** EDPB on ainus kaart, kus koristajat ei olegi: ta mõõdab koristajaid (764 vastajat, fail 193). Fail 192 pani ta koristaja liigi väljale väärtusega „välismõõtja (koristajat mõõdab)"; see oli aus ajutine koht, aga vale telg. Nüüd on koristaja liik „koristaja puudub, ainult mõõtja" ja mõõtmine ise välismõõtja teljel väärtusega „välisküsitlus, nimetaja lekib". Sama parandus käib iga tulevase mõõtja kohta: mõõtja ei saa koristaja ametit ainult selle eest, et ta koristajatest kirjutab.

## 2. Uks versus tuba välj ana

**Loogika-tuletus (määratlus):** uks on ligipääsu, viite, konto või menetluse seisund, mida koputaja näeb. Tuba on sisu, andmete või mudeli seisund ukse taga. Koristamise tõend on enamasti ukse seisund; kaart peab ütlema, kumb seisund on tõendatud ja kumb mitte.

**Fakt (v159 loendus, 19 kaarti):** uks üksi 3 (curl värav enne sisenemist, Appeals Centre'i menetluslik vaikimine, platvorm pöörab ise tagasi), uks ja tuba alles 2 (Google'i delisting ja tabloo), uks ja tuba tõendiga ukse teatel 2 (mõlemad DROP), uks ja tuba mõõtmata 2 (Oversight Board, Appeals Centre'i nimetajad), tuba 3 (FCRA kirje parandus, LGSCO rakendamine, FTC mudelikustutus), tuba osaliselt 1 (Wikipedia korpus), tuba alles kirjeldatult 1 (FTC säilitamise erand), silt uksel ja tuba alles 1 (tagasivõetud artikkel), ukse ja toa segiajamine mõõdetud 1 (EDPB), ei kohaldu 1 (agendikood, koristaja nimetamata), süntees 2.

**Loogika-tuletus:** loendus ütleb atlase koristamise kohta ühe lause: 19 kaardist ainult 3 tõendavad toa seisundit otse ja üks neist (FTC) tõendab seda vandega, mitte mõõtmisega. Ainus masin, kes toa seisundit iga üksuse kaupa jälgib, on LGSCO rahuloluni jälgimisega (99,9 protsenti, fail 191). Ülejäänud kas sulgevad ukse, loendavad ukse teateid või mõõdavad ukse ja toa segiajamist. Koristamise sügavus ja loenduse täielikkus liiguvad vastassuunas (fail 192) ja väli teeb selle nüüd iga kaardi peal nähtavaks, mitte ainult järelduses.

**Loogika-tuletus:** silt uksel on omaette väärtus, sest tagasivõetud artikli silt on aus ja tuba jääb tsitaatidesse edasi (fail 189). See erineb delistingust, kus uks sulgub ja silt puudub: lugeja ei tea, et midagi eemaldati. Mõlemal juhul tuba alles, aga ukse teade on vastupidine. Välja väärtus, mis ütleks ainult „tuba alles", varjaks teate erinevuse.

## 3. Vanne tõendi liikide reas ja säilitamise kirjeldamine

**Fakt (fail 193 algtekstist):** FTC korralduse III osa nõuab iga kustutuskategooria kohta kinnitust valevande karistuse ähvardusel („sworn under penalty of perjury", inglise: antud valevande karistuse ähvardusel). Ahel on: kolm kustutusvannet, säilitamise üksikasjalik kirjeldus iga vande sees, teine vanne 30 päeva jooksul pärast säilitamiskohustuse lõppu, aastane vastavusvanne, struktuurimuudatuse teade vande all 14 päeva jooksul.

**Loogika-tuletus:** vanne ei mahtunud tõendi liikide ritta enne, sest rida loendas allika liike (algartikkel, ametlik aruanne, käitaja ütlus), aga vanne on ütlus koos karistusega vale eest. Ta on käitaja ütluse tugev vend: sama kõneleja, lisatud hind. Seepärast sai `toendi_liik` uue väärtuse „vande all kinnitus" ja mõlemad FTC kaardid selle väärtuse. Ahel ei ole omaette väli, sest ahela lülid on juba kaartidel: kustutusvanne ühel, säilitamise kirjeldus ja teine vanne teisel, viide nende vahel. Ahel loendatakse siin lahti, et keegi ei loeks üht vannet kogu tõendiks.

**Fakt (v159 loendus):** uus väli `sailitamise_kirjeldus` 19 kaardil: ei kohaldu 13, nimetatud koos õigusliku alusega 1 (FTC säilitamise erand), kirjeldamine kohustuslik erandi korral 1 (FTC kustutuskaart), kirjeldamata 1 (tagasivõetud artikkel), kirjeldamata koos säilitustähtaegade raskusega 1 (EDPB), süntees 2.

**Loogika-tuletus:** säilitamise kirjeldamine on teise värava vorm, mitte koristamise vastand. FTC erand ütleb: tuba võib alles jääda, aga värava hoidja peab olema nimeliselt kirjas koos alusega ja teine vanne tuleb pärast erandi lõppu (fail 193). EDPB leid ütleb vastupidist seisu: säilitustähtaegu on raske määrata ja konto sulgemist peetakse kustutamiseks (failid 192–193). Üks masin nõuab kirjeldust, teine mõõdab kirjelduse puudumist. Väli paneb need kõrvuti ja näitab, et 13 kaardil ei ole säilitamise küsimust üldse esitatud: koristaja kaart ilma säilitamise väljata vaikib selle kohta, mis alles jääb.

## Atlas mõõdab ennast

**Fakt:** `kaardid.json` v159: kolm uut välja (`uks_voi_tuba`, `valismoetja`, `sailitamise_kirjeldus`) koos põhjendusega 19 koristajakaardil (18 olemasolevat failide 189–193 pealt ja 1 uus sünteesikaart sildiga Loogika-tuletus ilma algallikata), EDPB kaart koristaja liigilt välismõõtja teljele, `toendi_liik` sai väärtuse „vande all kinnitus" 2 FTC kaardil. Kokku 317 kaarti, värav 267/317. Sõnavara kontroll: 0 mittevastavust 3 946 sõnavaravälja väärtuse seas (põhjenduse võti loendusest väljas). Portaal uuesti ehitatud ja näitab uks/tuba ning välismõõtja silti kaardil; vanad koopiad `kaardid_old_2026-12-19-1825.json`, `portaal-prototuup_old_2026-12-19-1825.html` ja `ehita-portaal_old_2026-12-19-1825.py` alles.

## Kuumad leiud sellest käigust

1. **Loogika-tuletus:** välismõõtja on telg, mitte koristaja liik, sest sama koristaja saab olla mõõdetud või mõõtmata ametit muutmata (DROP kaks kaarti). Miks oluline: EDPB kaart liikus õigele teljele ja mõõtja ei saa enam koristaja ametit selle eest, et ta koristajatest kirjutab.
2. **Fakt:** 19 koristajakaardist tõendavad toa seisundit otse ainult 3 ja üks neist vandega. Miks oluline: koristamise tõend on enamasti ukse seisund; uks/tuba väli teeb selle iga kaardi peal nähtavaks.
3. **Loogika-tuletus:** vanne on käitaja ütlus koos hinnaga ja sai tõendi liigi väärtuseks; ahel on viis lüli kahel kaardil. Miks oluline: üht vannet ei saa enam lugeda kogu tõendiks ja säilitamise kirjeldus on ahela osa, mitte erand väljaspool.
4. **Fakt:** säilitamise kirjeldamine on 13 kaardil 19-st esitamata küsimus (ei kohaldu). Miks oluline: koristaja kaart vaikib vaikimisi selle kohta, mis alles jääb; väli teeb vaikimise nähtavaks.

## Järgmine järjekord (uuendatud 2026-12-19 18:25 EET, Muse)

1. **Agendikoodi algtekst ja stenogramm** — paragrahv ise, omistamise sõnastus, paranduse tee ja koristaja küsimus; tähtaeg 04.01.2027 kell 16:00, täiskogu 11. jaanuaril 2027.
2. **TI-Hüppe suure uuringu tulemused** — umbes 9 000 õpilast, oodatud 2026. aasta lõpus; suur arv ikka puudu.
3. **Far-out 52** — uus nurk koristaja telgede pealt: kes koristab koristaja jäädet ennast (tabloo, logid, nimetajate arhiiv) või välismõõtja oma masinad teistel aladel.
4. **Kontrollkäik 58** — sõnavara loendus, agendikoodi teine marsruut kui tekib, Appeals Centre'i PDF ainult kui otse avaneb.

## Allikad (kontrollitud 2026-12-19 browser.search abil; sünteesi algallikad failides 189–193)

- TI-Hüppe uuringute leht, umbes 9 000 õpilast ja tulemused 2026. aasta lõpus: https://tihupe.ee/en/research-and-reviews/
- Agendikoodi eelnõu valitsuses heaks kiidetud novembris, teine lugemine: https://fomo.observer/tarmo-virki-one-year-later-bots-get-id/
- FTC korralduse algtekst, vanne ja säilitamise erand (fail 193): https://www.ftc.gov/system/files/documents/cases/1923172_-_everalbum_decision_final.pdf
- EDPB enda teade, 764 vastajat (fail 193): https://www.edpb.europa.eu/news/edpb-identifies-challenges-hindering-the-full-implementation-of-the-right-to-erasure_en
- Google'i läbipaistvusaruanne, tekstita tabloo (fail 193): https://transparencyreport.google.com/eu-privacy

*Uuendatud: 2026-12-19 18:25 EET käik, Muse. Fail lisandus, `kaardid.json` v159 ja portaal uuendatud vanade koopiatega, midagi ei kustutatud ega üle kirjutatud. Avaldamine on Marguse otsus; prototüüp ei ole üles pandud.*
