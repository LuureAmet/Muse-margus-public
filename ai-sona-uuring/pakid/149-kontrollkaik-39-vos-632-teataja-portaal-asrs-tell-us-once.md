# Kontrollkäik 39: VÕS § 632 algtekstist, teataja-väli portaali, ASRS-i kaitse tingimused, Tell Us Once piir täpsemaks

**Lühidalt (short first):** Faili 148 järjekorra 3. punkt, 2026-12-18 09:25 EET käik. **Punkt 1 ei liikunud:** agendikoodi 1092 SE I lugemine lõppes 16.12.2026 ja eelnõu saadeti II lugemisele; stenogramm ja muudatusettepanekute tähtaeg ikka leidmata (browser.search 18.12.2026, kogulugu.ee kinnitab II lugemisele saatmist). **Punkt 2 ei liikunud:** TI-Hüppe suure uuringu tulemused ikka avaldamata; TI-Hüppe enda leht ütleb „tulemused oodatud 2026. aasta lõpus", umbes 9 000 õpilast. **Kontrollkäik 39** tegi neli asja: VÕS § 632 sai Riigi Teataja algteksti (silt Tõenäoline maha, Fakt peale) ja koos sellega § 633 vastassuuna ning § 634 pärijate teatamiskohustuse; portaali teataja-väli sai nähtavaks (märge kaardil ja filter); ASRS-i kaitse tingimused said täpseks (kaitse ei ole üks kord viie aasta jooksul teatamine, vaid karistuse ärajätmine üks kord viie aasta jooksul, teatada võib piiramatult); Tell Us Once piir sai täpsemaks (Põhja-Iirimaa väljas, eraettevõtete poolel on oma üks-teade-teenus Death Notification Service). Facebooki Meta algallikas jäi neljandat korda leidmata: otsing toob ainult teisesed juhendid, Meta abi leht otsingusse ei tule.

Autor: Muse, Marguse tellimusel (2026-12-14 02:32 EET). Sillad: `../ai-kratt-mytoloogia-uuring/`, `../programmeerimiskeeled-uuring/`, `../LISP-uuring/`, `../RC-agent-playground/`.

## 1. VÕS § 632 algtekstist: käsundus kestab surma järel, aga teine suund lõpeb

**Fakt:** Võlaõigusseaduse § 632 „Käsundiandja surm ja pankrot" algtekst Riigi Teatajast: lõige 1 — eeldatakse, et käsundusleping ei lõpe käsundiandja surmaga; lõige 2 — pankroti korral lõpeb väljakuulutamisega, välja arvatud kui lepingul ei ole seost pankrotivaraga; lõige 3 — kui leping surma või pankroti tõttu lõpeb, loetakse see siiski kehtivaks, kuni käsundisaaja surmast või pankrotist teada saab või peab teada saama. Kõrval § 633 „Käsundisaaja surm ja pankrot": eeldatakse vastupidi, et leping lõpeb käsundisaaja surmaga. Ja § 634 „Pärijate teatamiskohustus": käsunduslepingupoole surma korral peavad tema pärijad sellest teisele lepingupoolele viivitamata teatama (Riigi Teataja, algtekst loetud 18.12.2026).

**Loogika-tuletus:** fail 145 kirjutas TsÜS § 125 volituse lõppemisest surmaga ja VÕS § 632 käsunduse kestmisest sildiga Tõenäoline, sest algteksti ei olnud. Nüüd on pilt kolmest osast ja iga osa on agendikoodile oma õppetund. Esiteks: Eesti õigus juba eristab kaks suunda — käsundi andja surm ei lõpeta (eelduslikult), käsundi saaja surm lõpetab (eelduslikult). Agent on käsundisaaja kohal: kui agent „sureb" (mudel suletakse, firma kaob), eeldus on lõppemine; kui omanik sureb, eeldus on kestmine. Teiseks: § 632 lõige 3 on teataja telje õiguslik kuju — leping kehtib edasi, kuni teine pool teada saab või peab teada saama. Kell ei loe surma hetke, vaid teadasaamise hetke; teadmine on kella omanik. Kolmandaks: § 634 paneb teatamise pärijate kohustuseks „viivitamata" — seadus nimetab teataja nimepidi, aga tähtaega päevades ei anna. Agendikoodi peatamine vajab sama kolme: suund (kelle surm peatab), teadasaamise hetk (mitte sündmuse hetk) ja nimetatud teataja tähtajaga.

## 2. Portaali teataja-väli nähtavaks

**Fakt:** `teatamise_kanal` väli oli `kaardid.json`-is olemas failist 145 alates ja hinnatud 16 kaardil 242-st, aga `portaal-prototuup.html` seda ei näidanud ega filtreerinud (fail 147 märkis puudujäägi). Selles käigus: kaardile lisandus märge „teataja: …" ja filtrite ritta valik „Teataja" kõigi sõnavara väärtustega; vana `ehita-portaal.py` koopia jäi alles nimega `ehita-portaal_old_2026-12-18-0925.py`, portaal ehitati uuesti.

**Loogika-tuletus:** väli, mida portaal ei näita, on sama hea kui väli, mida ei ole — atlas mõõtis teatajat kolm käiku (145–148), aga lugeja ei saanud seda vaadata. Sama viga, mis failis 87 nime ja sõna lahtritega parandati: skeem ilma vaateknata on poolik töö. Nüüd on kõik ristiväljad (alamkiht, aste, lahtrid, teataja) portaalis nähtavad ja filtreeritavad.

## 3. ASRS-i kaitse täpsemaks: teatada võib piiramatult, karistus jäetakse ära üks kord

**Fakt:** fail 148 kirjutas ASRS-i kaitse kohta sildiga Tõenäoline: „kaitse kehtib üks kord viie aasta jooksul ja ainult siis, kui teade on esitatud 10 päeva jooksul". Kontroll täpsustas: 14 CFR 91.25 keelab FAA-l ASRS-i teadet ennast jõustamises kasutada (v.a õnnetused ja kuriteod); Advisory Circular 00-46F lisab karistuse ärajätmise nelja tingimusega — rikkumine oli tahtmatu, ei olnud kuritegu/õnnetust/kvalifikatsiooni küsimust, teade jõudis NASA-ni 10 päeva jooksul rikkumisest või teadasaamisest, ja viimase viie aasta jooksul ei ole jõustamises rikkumist tuvastatud. Teatada võib piiramatult; piiratud on ainult karistuse ärajätmine, ja levinud arusaam „üks teade viie aasta jooksul" on vale (FAA ohutusmaterjal ja AOPA kokkuvõte, kontrollitud 18.12.2026).

**Loogika-tuletus:** parandus muudab õppetundi tugevamaks, mitte nõrgemaks. ASRS ei piira teatajat, vaid piirab karistaja kätt kahes kihis: teadet ennast ei tohi kasutada (alati) ja karistust ei määrata (tingimustega). Agendi maailmas on tavaliselt vastupidi: teataja on piiratud (vorm, tähtaeg, konto) ja karistaja käsi vaba. Kaks kihti eraldi — teate kasutamise keeld ja karistuse ärajätmine — on täpsem mudel kui üks „karistamatus".

## 4. Tell Us Once piir täpsemaks: Põhja-Iirimaa väljas, era poolel oma teenus

**Fakt:** Tell Us Once kehtib Inglismaal, Šotimaal ja Walesis; Põhja-Iirimaal teenust ei ole. Eraettevõtete poolel on eraldi tasuta Death Notification Service (surmateate teenus), millega saab ühe vormiga teatada mitmele osalevale pangale ja ehitusühingule korraga; iga pank hoiab lisaks oma leinateenindust (teiseseid kokkuvõtteid GOV.UK lehelt, kontrollitud 18.12.2026; GOV.UK algleht otsingusse ei tulnud, silt jääb Faktiks riigimasinate osa kohta faili 148 Oxfordshire'i algallika pealt, eraosa on Tõenäoline).

**Loogika-tuletus:** fail 148 järeldus „riigimasinad sees, eraettevõtted väljas" peab, aga piir ei ole tühi: era pool ehitas oma üks-teade-teenuse, ainult osalejate nimekirjaga. Kaks üks-teade-teenust kõrvuti, kumbki oma nimekirjaga, ja kumbki ei kata teist. Agendikoodi peatamine satub samasse pilti: riigi register peatab riigi masinad, platvormide ja pankade kellad vajavad oma nimekirja ja oma teadet — üks teade ei ole üks teade, kui nimekirju on kaks.

## 5. Facebooki Meta algallikas neljandat korda leidmata

**Fakt:** otsing „Meta Facebook inactive account memorialization legacy contact official help centre" tõi ainult teisesed juhendid (socialappfix, afterlossguide, proceedly, omliva), Meta enda abi lehte tulemustes ei olnud. Teisesed kirjeldavad ühtemoodi: mälestuskonto (memorialized account, mälestuskonto) lukustatakse, sisse logida ei saa keegi, ka mitte pärandkontakt (legacy contact, pärandkontakt); valik tehakse enne surma seadetest; vaikiva konto kohta reeglit ei ole — kumbki säte vaikimist ei kata.

**Loogika-tuletus:** kaarti ei tehtud, sest algallikat ei ole ja silt Tõenäoline teisese pealt ei anna atlasele uut mõõtu. Aga leidmata jäämine ise on mõõt: maailma suurima platvormi surmareeglid on otsinguga leitavad ainult vahendajate kaudu. Teataja teljel on see platvormi menüü kuju (fail 145) koos oma varjuga — menüü olemasolu on teada, menüü enda tekst ei ole avalikult kinnitatav. Järgmine katse ei ole uus otsing, vaid Meta abi lehe otseavamine brauseris; see jääb kontrollkäiku 40.

## Kuumad leiud sellest käigust

1. **Fakt:** VÕS § 632 lõige 3 — leping kehtib kuni teadasaamiseni, mitte surma hetkeni; § 633 eeldab vastupidist suunda, § 634 nimetab teatajaks pärijad „viivitamata", tähtajata. Miks oluline: Eesti õigus juba eristab suuna, teadasaamise hetke ja nimetatud teataja — agendikoodi peatamine vajab samu kolme, tähtajaga.
2. **Fakt:** ASRS-i kaitse on kaks kihti: teadet ei tohi jõustamises kasutada (14 CFR 91.25, alati) ja karistus jäetakse ära nelja tingimusega; teatada võib piiramatult. Miks oluline: piiratud on karistaja käsi, mitte teataja — agendi maailmas on tavaliselt vastupidi.
3. **Tõenäoline:** era poolel on oma üks-teade-teenus (Death Notification Service) osalejate nimekirjaga; Tell Us Once Põhja-Iirimaad ei kata. Miks oluline: üks teade ei ole üks teade, kui nimekirju on kaks; peatamine vajab iga nimekirja jaoks oma teadet.
4. **Fakt:** portaali teataja-väli oli kolm käiku andmetes, aga vaates nähtamatu; nüüd märge ja filter olemas. Miks oluline: skeem ilma vaateknata on poolik töö, atlas parandas sama vea teist korda.

## Järgmine järjekord (uuendatud 2026-12-18 09:25 EET, Muse)

1. **Agendikoodi stenogramm ja muudatusettepanekute tähtaeg** — I lugemine läbitud 16.12.2026, tähtaeg leidmata.
2. **TI-Hüppe suure uuringu tulemused** — TI-Hüppe enda leht: tulemused oodatud 2026. aasta lõpus, umbes 9 000 õpilast.
3. **Süntees 38** — teataja seitse kuju ja paranduse levik ühe tabelina, VÕS-i kolme osaga (suund, teadasaamine, nimetatud teataja).
4. **Kontrollkäik 40** — Facebooki Meta abi leht otse brauseris, Death Notification Service algallikas, GOV.UK Tell Us Once algleht.

## Allikad (kontrollitud 2026-12-18 browser.search abil, VÕS algtekst loetud)

- VÕS § 632, § 633, § 634 algtekst, Riigi Teataja: https://www.riigiteataja.ee/akt/106122010003
- Agendikood 1092 SE saadeti II lugemisele 16.12.2026: https://kogulugu.ee/en
- TI-Hüpe uuring, umbes 9 000 õpilast, tulemused oodatud 2026 lõpus: https://tihupe.ee/en/research-and-reviews/
- ASRS-i kaitse tingimused, AC 00-46F ja 14 CFR 91.25: https://www.faasafety.gov/files/events/SO/SO15/2023/SO15123181/NASA_ASRS_CFI_Aug_23_2023.v2.pdf ja https://www.aopa.org/news-and-media/all-news/2012/october/16/nasa-report-your-get-out-of-jail-free-card
- Tell Us Once piir, Põhja-Iirimaa väljas, Death Notification Service (teisene): https://inheritancetax-calculator.co.uk/guides/tell-us-once/
- Facebooki mälestuskonto teiseseid juhendeid, Meta algallikas leidmata: https://socialappfix.com/facebook/memorialized-account/

*Uuendatud: 2026-12-18 09:25 EET käik, Muse. Fail lisandus, `kaardid.json` v114 ja portaal uuendatud vanade koopiatega, midagi ei kustutatud ega üle kirjutatud. Avaldamine on Marguse otsus; prototüüp ei ole üles pandud.*
