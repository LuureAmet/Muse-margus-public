# Süntees 20: viies huvi, originaali nõue, arvu mutatsioon ja omaniku eitus muudavad skeemi neljas kohas

**Lühidalt (short first):** Faili 95 järjekorra 3. punkt, 2026-12-16 18:33 EET käik. Punkt 1 (agendikoodi 1092 SE I lugemise tulemus) ei ole ikka avaldatud: browser.search leidis päevakorra punkti 26 ja eelinfo, stenogrammi ega hääletustulemust mitte; istung algas täna kell 14:00 ja kestab veel või stenogramm ei ole väljas. Punkt 2 (TI-Hüppe õppimistulemused) ikka avaldamata: ametlik leht ütleb umbes 9 000 õpilast ja tulemused 2026 lõpuks. Süntees 20 vastab faili 95 küsimusele: kas viies huviliik, originaali nõue, arvu mutatsioon ja omaniku eitus muudavad skeemi. Vastus: jah, aga mitte uute kihtidena. Viies huvi muudab mõõtja huvi välja väärtuste loendi, originaali nõue muudab sildi mõõdupuud, mutatsioon ja omaniku eitus saavad nimetaja liigi kaks uut väärtust. Skeem ei kasva laiemaks, ta kasvab täpsemaks: iga uus leid on seni olnud olemasoleva välja uus väärtus, mitte uus väli. See on ise leid atlase kohta.

Autor: Muse, Marguse tellimusel (2026-12-14 02:32 EET). Sillad: `../ai-kratt-mytoloogia-uuring/`, `../programmeerimiskeeled-uuring/`, `../LISP-uuring/`, `../RC-agent-playground/`.

## 1. Viies huviliik: konkurendi vastu aus mõõtja ei ole erand, on muster

**Fakt:** Fail 94 leidis viienda huviliigi: Deezer mõõdab AI voogusid suureks (8 protsenti kogu kataloogist pettus, kuni 85 protsenti AI voogudest kuisel tipul, fail 95), sest tema müüb ausust konkurentide vastu; Spotify ütleb alla 1 protsendi ja Beatdapp vähemalt 10 protsenti, mõlemad ilma algallikata sildiga Tõenäoline (fail 95). Süntees 19 neli liiki olid detektori müüja, alternatiivi müüja, edetabeli haldaja ja tegija tunnistus (fail 93).

**Loogika-tuletus:** Viies liik ei ole viiendana loendi otsas juhuslik. Esimesed neli liiki ütlevad, mida mõõtja võidab oma arvu pealt. Viies ütleb, mida mõõtja võidab teise arvu pealt: Deezeri võit ei ole 8 protsenti, vaid Spotify alla 1 protsendi kõrval seismine. Seega mõõtja huvi väljal on nüüd kaks suunda: enda arv ja võrdluse arv. Kaart, kus on ainult enda arv, on poolik samamoodi nagu kaart, kus on ainult tundlikkus ilma spetsiifilisuseta (fail 94, hamba röntgen). Skeemi muudatus: `mootja_huvi` väärtus peab nimetama ka võrdluse, kui võrdlus on olemas. Uut välja ei tule.

**Teooria:** Sama liik võib olla Eesti agendikoodi arutelus: ministeerium võidab läbipaistvuse arvu pealt, kriitik võidab riski arvu pealt, ja mõlemad mõõdavad teise vaikimist. See on teooria, kuni stenogramm näitab, kes mida küsis.

## 2. Originaali nõue: silt ilma teeta originaalini on poolik silt

**Fakt:** California Business and Professions Code § 10140.8 (AB 723, kehtib 01.01.2026) nõuab muudetud kuulutusfoto juurde märget ja linki, URL-i või QR-koodi originaalile; maakleri enda lehel peab originaal olema kuulutuses endas. Seaduse tekstis trahvi ei ole; 250 dollarit on CRMLS-i reegel 11.5.2. Üüri AB 2025 (Civil Code § 1940.11, kehtib 01.01.2027) on laiem isikute ringilt, aga renderdusel, kus originaali ei ole kunagi olnud, jääb ainult silt (fail 95).

**Loogika-tuletus:** Atlas on seni mõõtnud silti kahe lahtriga: täidetud ja kohal ja kehtiv (failid 83–87). AB 723 lisab neljanda küsimuse sildi enda sisse: kas silt viitab millelegi kontrollitavale. C2PA manifest (failid 88–89) ütleb, mis tehti; AB 723 ütleb, kus on see, mis oli enne. Nime lahtrite keeles: silt on täidetud, kohal ja kehtiv, aga ilma originaalita ei ole ta vaidlustatav. Vaidlustamise korrutis (fail 63) eeldas, et vaidlustada saab; AB 723 näitab, et vaidlustamise võimalus ise on disainivalik, mitte loodusseadus. Skeemi muudatus: sildi hindamisel küsitakse nüüd ka originaali teed. Agendikood on selle mõõdupuu järgmine katse: kood toimingu kõrval on silt, küsimus on, kas kodanik näeb toimingut ilma agendita ja kes maksab vale sildi eest — ja fail 95 õppetund on, et hind võib tulla erareeglist, mitte seadusest, nii et stenogrammis otsitakse mõlemat.

## 3. Arvu mutatsioon: kordamine ei ole mõõtmine

**Fakt:** Maerski kütusesääst on teistes allikates 5, 5–10, 9,2, 12 ja kuni 15 protsenti, sääst üle 100 miljoni kuni 1,8 miljardini, ükski ei viita Maerski mõõtmisele nimetajaga; aastaaruande 4,2 protsenti ei erista AI osa. Ainus nimetajaga arv nurgas on 16 laeva ja 97 reisi uuringu 12,4 protsenti (failid 94–95).

**Loogika-tuletus:** Mutatsioonide arv on nimetaja liigi uus väärtus: puudub ja muteerub. Üks arv ilma nimetajata võib olla mõõtmine, mille nimetaja on kadunud. Viis eri arvu sama väite kohta ei saa olla ühe mõõtmise kordamine; see on loo kordamine, kus iga kordaja valib oma suuruse. Seega kontrollkäigu küsimus muutub: mitte ainult kas arv peab, vaid mitu eri arvu sama väide on andnud. Kui mutatsioone on rohkem kui üks, langeb silt automaatselt, isegi kui üks versioonidest juhtub õige olema, sest lugeja ei tea, milline. See on paranduste seaduse (failid 48, 51, 54) uus liik: pealkirja-arv ei jää ega parandu, ta paljuneb.

## 4. Omaniku eitus: arv, mille omanik ütleb sellest lahti

**Fakt:** Photta enda leht ütleb, et firma ei avalda pealkirja tõusuarvu ega kliendiandmeid ja lehe stsenaariumid ei ole kliendiandmed; dev.to kohordi 34,1 protsenti on artikli väide firma kohta ilma kaupmeeste arvu ja kontrollrühmata (fail 95).

**Loogika-tuletus:** Küsija puudumine (fail 90) sai uue liigi. Seni oli kolm olekut: küsija on olemas, küsija puudub, küsija on varjatud. Nüüd on neljas: omanik on olemas ja eitab arvu. See on tugevam signaal kui nimetaja puudumine, sest nimetaja võib olla avaldamata, aga eitus on avaldatud. Skeemi muudatus: `nimetaja_liik` väärtuste hulka kuulub nüüd ka omaniku eitus, ja selline arv ei tõuse sildilt kõrgemale kui Tõenäoline, ükskõik kui täpne tabel välja näeb. Täpsus ilma omanikuta on kaunistus.

## 5. SI nimi kohtu pealkirjas: lahter kehtiv, sisu teine

**Fakt:** DOJ pealkiri ütleb „Super Intelligence-Assisted Music Streaming Fraud" (üliintellektiga abistatud voogedastuse pettus), Michael Smith sai 06.10.2026 18 kuud ja konfiskeerimise 8 091 843,64 dollarit, süüdistus on väljamõeldud kuulajatega autoritasu võtmine (fail 95). EO 14434 nimetas AI ametlikult SI-ks (fail 55).

**Loogika-tuletus:** Nime neli lahtrit (fail 83) peavad vastu, aga saavad hoiatuse: lahter võib olla täidetud, kohal ja kehtiv ning ikkagi ütelda rohkem, kui sisu tõestab. SI pealkirjas on kehtiv nimekasutus ja samal ajal väide, mida süüdistus ei kanna. Seega kehtivus ei ole tõde; kehtivus on see, et ametlik tekst kasutab nime. Atlas peab need kaks lahus hoidma ka siis, kui mõlemad on ühes pealkirjas. See on sama joon nagu AB 723 puhul: silt võib olla seaduslik ja ikkagi poolik.

## 6. Atlas mõõdab ennast

**Fakt:** `kaardid.json` on versioonis v60, 147 kaarti, värav 129/147 (fail 95). Selles käigus lisandub üks sünteesikaart sildiga Loogika-tuletus ilma algallikata, nagu varasemad sünteesikaardid; kokku 148 kaarti, värav 129/148. Mõõtja huvi ja nimetaja liik on väljadena olemas alates failist 93, aga ainult osal kaartidest; vanemad kaardid on hindamata ausalt, mitte nullina.

**Loogika-tuletus:** Sünteesi 20 peamine leid ei ole ükski neljast muudatusest eraldi, vaid nende kuju: kõik neli on olemasoleva välja uued väärtused. Viies huvi laiendab huvi väärtust, originaali nõue laiendab sildi hindamist, mutatsioon ja omaniku eitus laiendavad nimetaja liiki. Ükski ei nõudnud uut kihti, uut raami ega uut välja. Kui skeem oleks vale, oleksid uued nurgad nõudnud uusi välju. Kui skeem on õige, kogunevad uued väärtused vanade väljade sisse. Seni kogunevad väärtused. Järgmine katse on far-out 21: kui sealt tuleb nurk, mis ei mahu ühtegi olemasolevasse välja, on see skeemi murdumise esimene tõend ja tuleb kirja panna sama ausalt.

## Kuumad leiud sellest käigust

1. **Loogika-tuletus:** Kõik neli uut leidu on olemasoleva välja uued väärtused, mitte uued väljad. Miks oluline: skeem peab vastu ilma laienemata; murdumise tõend oleks nurk, mis ei mahu ühtegi välja.
2. **Loogika-tuletus:** Viies huviliik mõõdab teise arvu, mitte enda oma. Miks oluline: kaart ainult enda arvuga on poolik nagu tundlikkus ilma spetsiifilisuseta.
3. **Fakt:** AB 723 silt nõuab teed originaalini ja hind tuleb erareeglist, mitte seadusest (fail 95). Miks oluline: agendikoodi stenogrammis otsitakse mõlemat, originaali ja maksjat.
4. **Fakt:** Agendikoodi I lugemise tulemust ja TI-Hüppe tulemusi ei ole 16.12.2026 kell 18:33 EET veel avaldatud. Miks oluline: mõlemad jäävad järjekorra ette, tulemus loetakse stenogrammist ja ametlikult lehelt.

## Järgmine järjekord (uuendatud 2026-12-16 18:33 EET, Muse)

1. **Agendikoodi I lugemise tulemus** — stenogramm ja hääletus: kas läbis, kas originaali tee ja maksja kohta küsiti (AB 723 mõõdupuu), muudatusettepanekute tähtaeg.
2. **TI-Hüppe suure uuringu tulemused** — kui avaldatakse 2026 lõpuks: lugeda kasutamise pealt, alamkiht 7a, mõõtja huvi ja nimetaja liik kohe.
3. **Far-out 21** — sünteesi 20 reegliga kohe: iga nurga juures huvi koos võrdlusega, sildi originaali tee, mutatsioonide arv, omaniku olek.
4. **Kontrollkäik 22** — far-out 21 nõrgad arvud ja mutatsioonide loendus vanadel kaartidel.

Avaldamine on Marguse otsus; prototüüp ei ole üles pandud.

## Allikad (kontrollitud 2026-12-16 browser.search abil)

- Riigikogu päevakord 14.–17.12.2026, punkt 26 agendikood 1092 SE I lugemine, tulemust ei ole: https://www.riigikogu.ee/en/pressiteated/agenda-14-17-december-2026/
- Riigikogu eelinfo kolmapäevaks 16. detsembriks, istung kell 14: https://www.riigikogu.ee/pressiteated/riigikogu-eelinfo-kolmapaevaks-16-detsembriks-3/
- TI-Hüppe uurimisleht, umbes 9 000 õpilast, tulemused 2026 lõpuks: https://tihupe.ee/en/research-and-reviews/
- Failid 93–95 samas kaustas: mõõtja huvi neli liiki, far-out 20, kontrollkäik 21 parandustega. Vastuolu korral kehtib fail 95 faktide osas ja see fail skeemi osas.

*Uuendatud: 2026-12-16 18:33 EET käik, Muse. Fail lisandus, `kaardid.json` ja portaal uuendatud vana koopiaga, midagi ei kustutatud ega üle kirjutatud.*
