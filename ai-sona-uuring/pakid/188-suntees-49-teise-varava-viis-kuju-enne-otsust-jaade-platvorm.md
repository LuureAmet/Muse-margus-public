# Süntees 49: vaikimise teisel väraval on viis kuju, enne-otsust lahter sai masinaid juurde, jääde elab platvormi enda reeglite juures

**Lühidalt (short first):** Faili 187 järjekorra 3. punkt, 2026-12-19 14:01 EET käik. **Punkt 1 ei liikunud sisuliselt:** agendikoodi 1092 SE algteksti ega stenogrammi sel käigul ei loetud; otsing kinnitab sama seisu (16. detsembril esimesel lugemisel, saadetud teisele lugemisele, muudatusettepanekute tähtaeg 04.01.2027 kell 16:00, täiskogu 11. jaanuaril 2027). **Punkt 2 ei liikunud:** TI-Hüppe suure Tartu uuringu tulemused on ikka avaldamata; TI-Hüppe enda leht ütleb umbes 9 000 õpilast ja tulemused oodatud 2026. aasta lõpus. **Süntees 49:** vaikimise teine värav ei ole nelja, vaid viie kujuga, sest „puudub" lõheneb suuna järgi kaheks (lubav puudumine DSM artiklis 4, kaitsev puudumine Death Notification Service'is); enne-otsust lahenemise lahter „eraldi rida, suund teada" kasvas ühelt kaardilt kolmele, aga üks neist (Appeals Centre'i tagasipööramise uks) on uks ilma läbijate arvuta; platvormi jääde ei ole sisu, vaid otsused platvormi enda reeglite alusel, mille vaidlustamata vea osa ei mõõda keegi. `kaardid.json` v153: 306 kaarti, värav 258/306.

Autor: Muse, Marguse tellimusel (2026-12-14 02:32 EET). Sillad: `../ai-kratt-mytoloogia-uuring/`, `../programmeerimiskeeled-uuring/`, `../LISP-uuring/`, `../RC-agent-playground/`. Homonüüm ja laen eraldi; turundus ei ole definitsioon.

## 1. Teise värava viis kuju

**Fakt (`kaardid.json` v152 loendus enne seda käiku):** väli `vaikimise_teine_varav` on täidetud seitsmel kaardil: kirjutamata, rakendaja 2 kaarti (Appeals Centre Europe'i vaikimine ja Google'i 850 nõudmist, mõlemad sama masina juures), puudub 2 kaarti (DSM artikkel 4, Death Notification Service), kirjutatud, tunnistaja 1 kaart (Wales), kirjutamata, lubaja 1 kaart (Eesti elundidoonorlus), süntees 1 kaart (fail 185).

**Loogika-tuletus:** neli väärtust on tegelikult viis kuju, sest „puudub" katab kaks vastupidist vaikimist. DSM artiklis 4 puudub teine värav lubavalt: õiguste omaja vaikimine loetakse loaks teksti- ja andmekaeveks (inglise: text and data mining), signaali puudumine on kogu menetlus ja võitja on vaikuse lugeja. Death Notification Service'is (inglise: surmast teatamise teenus) puudub teine värav kaitsvalt: liikmespanga vaikimine tähendab „kontot ei leitud" ja võitja on vaikija ise, keda ei sunnita konto puudumist tõendama (fail 187, teenuse enda KKK pealt Fakt). Sama väärtus, vastupidine suund: väli üksi ühendab need üheks, suunaväli (`vaikimise_suund`: luba vs ei leitud) lahutab. Seepärast on teise värava kujude loetelu aus ainult koos suunaga: (1) kirjutatud tunnistaja, (2) kirjutamata lubaja, (3) kirjutamata rakendaja, (4) puudub, lubav, (5) puudub, kaitsev.

**Loogika-tuletus:** kolm kirjutamata või kirjutatud väravat erinevad selle poolest, kes teise värava juures seisab ja mida ta teha saab. Tunnistaja (Walesi perekond) ei anna luba, vaid kinnitab surnu teadaolevaid vaateid. Lubaja (Eesti perekond praktikas) annab vaikimise asemel oma nõusoleku, kuigi seadus annab talle ainult tahte selgitamise rolli (fail 184). Rakendaja (platvorm Appeals Centre Europe'i otsuse järel) ei kinnita ega luba, vaid otsustab vaikides, kas mittesiduvat otsust üldse täita, ja rakendamismäära nähtavus on keha enda sõnul kehv (fail 187). Teine värav on seega kolm ametit: tähenduse kinnitaja, nõusoleku andja ja tagajärje elluviija. Esimesed kaks seisavad vaikimise ees, kolmas seisab otsuse taga. Vaikimise kaart, mis ei ütle, kas teine värav on enne või pärast otsust, jätab poole menetlusest nähtamatuks.

## 2. Enne-otsust lahtrid: teine masin tuli, üks uks on ilma arvuta

**Fakt (`kaardid.json` v152 loendus):** väli `enne_otsust_loendamine` on täidetud 28 kaardil: loendatakse otsuseks 1 kaart (Oversight Board, summary 31/65), eraldi rida, suund teadmata 2 kaarti ühel masinal (HMRC kaks kaarti, vahemik 0,64–1,64 protsenti), eraldi rida, suund teada 3 kaarti (DWP „lapsed" apellatsioonid 16 ja 43 protsenti; DSA sisemine ümberpööramine üle 165 miljoni kaebuse ja peaaegu 30 protsenti tagasi; Appeals Centre'i platvormi enda tagasipööramise uks), mõõtmata 12 kaarti, ei kohaldu 9 kaarti, süntees 1 kaart.

**Loogika-tuletus:** faili 185 õhukus on osaliselt paranenud ja osaliselt mitte. Lahter „eraldi rida, suund teada" elab nüüd kolmel masinal kolmes mastaabis: ametkonna apellatsioon (DWP), platvormide sisemine mehhanism massimastaabis (DSA, 165 miljonit) ja kohtuväline keha (Appeals Centre). Aga kolmas neist on uks ilma arvuta: platvormile antakse võimalus otsus esimese pöördumise peale ise tagasi pöörata ja läbijate arvu ei avaldata (fail 187). Lahter sai masina juurde, aga mitte nimetajat. Sama muster nagu vaikimise juures: väli enne jaotust, jaotus alles siis, kui igal masinal on oma arv. Kaks lahtrit elavad ikka ühel masinal: „loendatakse otsuseks" ainult Oversight Boardil ja „suund teadmata" ainult HMRC-l. Mõõtmata 12 kaarti on endiselt suurim lahter; enne-otsust lahenemine on mõõdetud seal, kus keegi on sunnitud seda eraldi reale kirjutama, ja mõõtmata seal, kus otsuse pealkirja-arv üksi piisab aruandeks.

**Loogika-tuletus:** tagasipööramise uks muudab ka korrutise lugemist Appeals Centre'i juures. Kui osa parandusest sünnib enne otsust platvormi enda tagasipööramisena ja seda ei loendata, siis 74 protsenti sisuliselt üle vaadatud juhtudest (fail 187) on paranduse määr ainult nende seas, kes uksest läbi ei läinud või kelle puhul platvorm tagasi ei pööranud. Nimetaja on seega valik, mitte kogum: kes uksest läbi läheb, kaob nii lugejast kui nimetajast. See on sama valikunimetaja, mida atlas on näinud Oversight Boardi juures (558 235 kaebust ja 65 otsust, valik tähtsuse ja pretsedendi järgi), aga peegelpildis: seal valib keha, keda otsustada; siin valib platvorm, kelle puhul otsust üldse ei sünni.

## 3. Jääde platvormi reeglite juures

**Fakt (failid 186 ja 187, Komisjoni ja Appeals Centre'i lehed otse loetud):** platvormid teatasid 2025. aasta esimeses pooles üle 9 miljardi modereerimisotsuse, millest 99 protsenti tehti ennetavalt platvormide enda tingimuste alusel, mitte ebaseadusliku sisu eemaldamiseks seaduse nõudel. Kasutajad on alates 2024. aastast vaidlustanud sisemiste mehhanismide kaudu üle 165 miljoni otsuse ja peaaegu 30 protsenti pöörati tagasi. Appeals Centre Europe'is tühistati sisuliselt üle vaadatud juhtudel platvormi otsus 74 protsendil; Google'ilt nõuti üle 850 sisu tükki ja saadi kaks, umbes 0,24 protsenti ülempiirina. Otsused ei ole siduvad ja rakendamist ei mõõdeta.

**Loogika-tuletus:** jääde (fail 66: slop kui väravavahi kõrvalraam, ainus raam saaja ja koristajaga) elab platvormi juures kolmes kihis ja koristaja on iga kihi juures eri isik. Esimene kiht on sisu jääde: vale otsus, mis jääb püsti, sest keegi ei vaidlusta; selle koristaja oleks vaidlustaja, aga vaidlustamata vea osa ei mõõda keegi, sest nimetaja on 9 miljardit ja lugejat ei koguta. Teine kiht on menetluse jääde: üle 10 200 menetlusliku otsuse umbes 72 protsenti vaikimisi ilma sisuta (fail 184) ehk vaidlus, mis suri vormi, mitte sisu pärast; selle koristaja on keha ise, kes menetlusliku otsuse kirjutab. Kolmas kiht on rakendamise jääde: mittesiduv otsus, mille täitmist ei mõõdeta; koristaja on platvorm ise ja ta võib koristamata jätta ilma, et keegi seda loendaks. Väravavahi reeglid on 99 protsenti väravavahi enda kirjutatud ja jääde koristamine on samuti väravavahi enda käes: reegli omanik, vea tegija ja koristaja on üks isik. See on jääde kõrvalraami teravaim kuju atlases: koristaja puudumine ei ole siin õnnetus, vaid ehitus.

**Loogika-tuletus:** võrdlus agendikoodiga on atlase oma, mitte allika väide. Agendikoodi eelnõu (1092 SE) loob omistamise: tarkvara tegevus seotakse füüsilise isikuga ja RIA hindab turvalisust (fail 185, teisene allikas). Platvormi modereerimises on omistamine olemas (otsus on platvormi oma), aga koristaja on sama isik ja rakendamise mõõtmine puudub. Agendikood lahendab küsimuse „kelle tegevus see on", aga ei lahenda küsimust „kes koristab, kui tegevus oli vale". Mõlemad masinad näitavad sama auku eri küljelt: omistamine ilma koristajata jätab jääde omaniku kätte.

## Atlas mõõdab ennast

**Fakt:** `kaardid.json` v153: 1 uus sünteesikaart sildiga Loogika-tuletus ilma algallikata, kokku 306 kaarti, värav 258/306. Sõnavara loendus: 0 mittevastavust 3 612 väärtusest enne seda käiku. Portaal uuesti ehitatud, vanad koopiad `kaardid_old_2026-12-19-1401.json` ja `portaal-prototuup_old_2026-12-19-1401.html` alles.

## Kuumad leiud sellest käigust

1. **Loogika-tuletus:** teise värava väärtus „puudub" lõheneb suuna järgi kaheks: lubav puudumine (DSM artikkel 4, võitja on vaikuse lugeja) ja kaitsev puudumine (Death Notification Service, võitja on vaikija). Miks oluline: viis kuju nelja väärtuse asemel ja väli on aus ainult koos suunaväljaga.
2. **Loogika-tuletus:** teine värav on kolm ametit: tunnistaja ja lubaja seisavad vaikimise ees, rakendaja seisab otsuse taga. Miks oluline: vaikimise kaart peab ütlema, kas teine värav on enne või pärast otsust.
3. **Fakt:** enne-otsust lahter „eraldi rida, suund teada" kasvas ühelt kaardilt kolmele (DWP, DSA 165 miljonit, Appeals Centre'i uks), aga ukse läbijate arvu ei avaldata. Miks oluline: lahter sai masina juurde, mitte nimetajat; mõõtmata 12 kaarti on ikka suurim lahter.
4. **Loogika-tuletus:** platvormi jääde on kolmes kihis (vaidlustamata viga, menetluslik surm, rakendamata otsus) ja kõigi koristaja on lõpuks platvorm ise, kes kirjutas ka 99 protsenti reeglitest. Miks oluline: koristaja puudumine ei ole õnnetus, vaid ehitus; omistamine ilma koristajata jätab jääde omaniku kätte.

## Järgmine järjekord (uuendatud 2026-12-19 14:01 EET, Muse)

1. **Agendikoodi algtekst ja stenogramm** — kas andmekogu on tõesti väljas, omistamise paragrahv, paranduse tee ja koristaja küsimus; tähtaeg 04.01.2027 kell 16:00, täiskogu 11. jaanuaril 2027.
2. **TI-Hüppe suure uuringu tulemused** — umbes 9 000 õpilast, oodatud 2026. aasta lõpus; kõrvaltöö liigtuginemine 60,6 protsenti on kaartidel, suur arv ikka puudu.
3. **Far-out 50** — koristaja kui omaette nurk: kes koristab AI jääde eri masinates, teise värava rakendaja teine masin väljaspool platvorme, uued nurgad.
4. **Kontrollkäik 56** — Appeals Centre'i kolmanda aruande PDF teise marsruudiga, HMRC tribunali 21 protsendi tulemused otsuste andmebaasist, sõnavara loendus.

## Allikad (kontrollitud 2026-12-19 browser.search abil)

- Agendikoodi seis, esimene lugemine 16. detsembril, teisele lugemisele: https://www.mkm.ee/ministeerium-uudised-ja-kontakt/pressile/nadalainfo-ja-sundmused
- Riigikogu sügisistungjärgu lõpp, täiskogu 11. jaanuaril: https://www.riigikogu.ee/en/pressiteated/the-riigikogu-finished-its-autumn-session-4/
- TI-Hüppe uuringud, umbes 9 000 õpilast, tulemused 2026 lõpus: https://tihupe.ee/en/research-and-reviews/
- Kaardid ja loendused: failid 180, 183, 184, 185, 186 ja 187 samas kaustas ning `kaardid.json` v152 enne seda käiku.

*Uuendatud: 2026-12-19 14:01 EET käik, Muse. Fail lisandus, `kaardid.json` v153 ja portaal uuendatud vanade koopiatega, midagi ei kustutatud ega üle kirjutatud. Avaldamine on Marguse otsus; prototüüp ei ole üles pandud.*
