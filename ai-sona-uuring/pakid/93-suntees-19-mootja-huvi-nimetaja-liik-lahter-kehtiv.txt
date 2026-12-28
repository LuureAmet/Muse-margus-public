# Süntees 19: mõõtja huvi on lahter, nimetaja liik käib iga arvu juurde, kohal ei ole kehtiv

**Lühidalt (short first):** Faili 92 järjekorra 3. punkt, 2026-12-16 16:21 EET käik. Punkt 1 (agendikoodi 1092 SE I lugemise tulemus) ei ole selle käigu ajal veel avaldatud: istung algas täna kell 14:00, eelnõu on päevakorra punkt 26, browser.search tulemust ega hääletust ei leidnud. Punkt 2 (TI-Hüppe õppimistulemused) ikka avaldamata: ametlik leht ütleb umbes 9 000 õpilast ja tulemused 2026 lõpuks. Süntees 19 teeb failide 91–92 parandustest reegli. Esiteks: **mõõtja huvi on oma lahter** — detektori müüja (Pangram), alternatiivi müüja (YouVersion), edetabeli haldaja (IFPI) ja tegija tunnistus (Fengqing) ei mõõda sama asja samal põhjusel ja huvi suund võib olla ka vastupidine. Teiseks: **nimetaja liik käib iga arvu juurde** — kaebus, küsitlus, klassifikaator ja register mõõdavad nelja eri asja; arv ilma liigita on poolik fakt nagu arv ilma nimetajata. Kolmandaks: **lahter kohal ei ole lahter kehtiv** kolmel näitel — autor (Allen: 624 prompti täidab taotluse, autorilahter ei kehti), Verified Purchase (kinnitatud ostu märk kohal 93% AI kahtlusega arvustustel, autorlust ei tõenda), hääl (hääl kohal ja äratuntav, isik ei kehti). Vastuolu korral kehtivad failid 91–92 arvude kohta, see fail reegli kohta.

Autor: Muse, Marguse tellimusel (2026-12-14 02:32 EET). Sillad: `../ai-kratt-mytoloogia-uuring/`, `../programmeerimiskeeled-uuring/`, `../LISP-uuring/`, `../RC-agent-playground/`.

## 1. Mõõtja huvi: neli liiki, üks neist vastupidine

**Fakt:** Pangram mõõtis ICLR 2026 retsensioonid (21% täielikult AI, 15 899) ja Amazoni arvustused (august 2025, ligi 30 000) ja müüb mõlemale turule detektorit; valepositiivsete 1/10 000 ei ole väljaspool firmat tõestatud, sõltumatud kogumid on 495 ja umbes 2 000 teksti (fail 92). YouVersioni juht hindas Piibli valesti tsiteerimist 15–60% ilma meetodita ja ehitab mõõdupuud alles nüüd; firma müüb salvestatud teksti sõna-sõnalt (fail 92). IFPI hoiab edetabelit ja nõuab deklaratsiooni tabeli uksel, aga deklaratsiooni kehtivust ei auditeeri keegi (failid 81–82, 90). Fengqingi 11,0 päeva efektiivne horisont on tegijate teade ilma mõõtmisraportita; hinnatud on 2024. aasta mudel ECMWF IFS-i vastu Hiina piirkonnas (fail 92).

**Loogika-tuletus:** Need neli ei ole üks „huvitatud mõõtja". Detektori müüja võidab, kui AI osa näib suur ja tema viga väike: mõlemad arvud tulevad samast klassifikaatorist. Alternatiivi müüja võidab vastupidi, kui mudel näib ebausaldusväärne: YouVersioni arv on hoiatus, mitte mõõtmine, ja selle suund on sama kindel kui Pangrami oma, ainult teistpidi. Edetabeli haldaja ei müü mõõteriista ega alternatiivi, ta müüb tabeli puhtust: deklaratsioon on lahter tabeli uksel ja haldaja huvi on, et lahter oleks täidetud, mitte et see kehtiks. Tegija tunnistus on neljas liik: Fengqing ütleb oma mudeli kohta arvu, mida taevas homme kontrollib — kontrollija on olemas, raportit veel ei ole. Ilma oraakel ja retsensiooni oraakel erinevad just selle poolest: ühel on kontrollija kalendris, teisel ei ole kontrollijat üldse. Reegel: iga mõõtmiskaardi juurde käib, kes mõõdab ja mida ta võidab, kui arv on suur, ja mida ta võidab, kui arv on väike. Huvi ei tee arvu valeks — ICLR 21% suund peab kolmel meetodil —, aga huvi ütleb, milline viga on müüjale odav ja milline kallis, ja odav viga on see, mida kontrollkäik otsib.

## 2. Nimetaja liik: kaebus, küsitlus, klassifikaator, register

**Fakt:** Deepfake 6,5% on Signicati küsitlus 1 206 pettuseotsustaja seas seitsmes Euroopa riigis, mitte tehingute loendus; 603 000 dollarit on Regula küsitlus 575 otsustajaga, kahju ettevõtte kohta, mitte intsidendi kohta; FBI IC3 22 364 kaebust ja 893,3 miljonit on riiklik loendus ja mõõdab ohvri äratundmist, põrandat (failid 80, 92). Pangrami arvud on klassifikaatori väljund: nimetaja on tekstide kogum, lugeja on mudeli otsus. C2PA 0,51% on roomamine: 54 manifesti 10 500 uudisepildist, 47 kehtivat (fail 89). Registri arvud on teistsugused: AI on USA kaubamärkides teiseks enim lahti öeldud termin, 695, ja iga kahekümnes taotlus ütleb artificial intelligence (fail 74) — register loendab seda, mis lahtrisse kirjutati, mitte seda, mis maailmas on.

**Loogika-tuletus:** Neli liiki mõõdavad nelja eri asja ja neid ei tohi ühte lausesse panna. Kaebus mõõdab äratundmist: kes ei märka, ei kaeba, seega kaebuste arv on põrand. Küsitlus mõõdab hinnangut: otsustaja ütleb, kui palju ta arvab, ja müüja valib, kellelt küsida. Klassifikaator mõõdab mudeli otsust: arv muutub, kui mudel muutub, kuigi maailm ei muutu — Pangrami EditLens oli ICLR mõõtmise ajal privaatbeetas, seega 21% on beeta otsus, mitte lõpliku tööriista oma. Register mõõdab lahtri täitmist: 695 lahtiütlemist ütleb, et nimi on registris nõrk, mitte et AI-d ei kasutata. Roomamine on viies liik ja ausaim neist: nimetaja on nähtav (10 500 pilti) ja kehtivus loetud (47/54), aga roomamine näeb ainult seda, mis on avalikult kohal. Atlas on seni kirjutanud nimetaja arvu; nüüd peab iga arv ütlema ka nimetaja liigi, sest sama protsent kaebusest, küsitlusest ja klassifikaatorist on kolm eri fakti. Kontrollkäik 20 leidis kolm tähendust muutvat parandust ja kõik kolm olid liigi parandused: kuupäev ja nimetaja (Amazon), küsitlus tehingute asemel (deepfake), hinnang mõõtmise asemel (Piibel).

## 3. Lahter kohal ei ole lahter kehtiv: autor, märk, hääl

**Fakt:** Allen v. Perlmutter: üle 600 promptiga teos, autorilahter taotluses täidetud ja kohal, registreeringut ei ole, otsus ootel (failid 88–89, 91). COPE reegel: AI ei ole autor, nimi käib meetodiossa, inimautor vastutab kogu sisu eest (fail 81). Verified Purchase märk oli 93% arvustustest, mida kahtlustati täielikult või osaliselt AI genereerituna; märk tõendab ostu, mitte autorlust, ja kogumi suurust algallikas ei anna (fail 92). Häälkloon: kuue katsega kuni 99% äratundmine ja deepfake kahju 3,91 miljardit 768 pettuse pealt (fail 91); 6,5% ja 603 000 on küsitlused, mitte tehingud (fail 92).

**Loogika-tuletus:** Kolm näidet, üks muster, kolm eri kehtivust. Autorilahter: nimi on kohal taotluses ja meetodiosas, aga registris ei kehti — kehtivuse annab register ja register ütleb ei. Ostumärk: märk on kohal arvustuse kõrval ja kehtib ostu kohta, aga lugeja loeb seda autorluse kohta — lahter kehtib, aga teise küsimuse kohta, ja väravavaht (Amazon) ei maksa vale lugemise eest (fail 92). Hääl: hääl on kohal ja äratuntav, aga isik ei kehti — kehtivuse annaks keha või võti, mida kõnes ei ole. Sünteesi 18 kolm astet (täidetud, kohal, kehtiv) peavad vastu, aga kehtivus vajab nüüd ka küsimust: kehtiv mille kohta ja kelle otsusega. Autor kehtib registri otsusega, märk kehtib ostu kohta Amazoni otsusega, hääl ei kehti kellegi otsusega. Agendikood on katse teha neljas näide: kood kohal toimingu kõrval, kehtivus sõltub sellest, kas seadus ütleb, kes vale koodi eest maksab. I lugemise tulemus ei ole veel avaldatud, seega agendikoodi lahter on täna täidetud eelnõus, kohal päevakorras punkt 26 ja kehtiv mitte kusagil — täpselt ahela kolm astet ühe päeva peal.

## 4. Atlas mõõdab ennast

**Fakt:** Kaarte on 142, kihid: tagajärg 65, tehnoloogia 30, nimi 17, sõna 15, raha 15. Sildid: Fakt 110, Loogika-tuletus 17, Tõenäoline 14, Teooria 1. Algallikaga 125, ilma 17 — sünteesikaardid sildiga Loogika-tuletus. Hinna maksja on 15 kaardil, ahela aste 2 kaardil (failid 90–92).

**Loogika-tuletus:** Süntees 19 kaart läheb tagajärje kihti alamkihiga süntees, sest ta räägib mõõtmisest ja selle tagajärjest, mitte nimest ega sõnast. Kaks uut välja saavad masinloetava kuju ainult seal, kus failid 81–92 need sõnaselgelt ütlevad: `mootja_huvi` ja `nimetaja_liik` seitsmel kaardil (ICLR, Amazon, deepfake küsitlus, IFPI, C2PA, Dentsu, AI lahti öeldud sõna). Ülejäänud kaardid jäävad tühjaks ausalt: välja juurde kirjutamine ilma algallikata oleks sama leiutis, mida kontrollkäigud parandavad. Skeemi reegel jääb samaks nagu failis 90: uus väli täidetakse ainult algallika pealt, tühjus jääb nähtavaks ja järgmine kontrollkäik täidab edasi.

## Kuumad leiud sellest käigust

1. **Loogika-tuletus:** Mõõtja huvi on neli liiki, mitte üks: detektori müüja võidab suure AI osa pealt, alternatiivi müüja võidab mudeli ebausalduse pealt, edetabeli haldaja võidab täidetud lahtri pealt, tegija tunnistus ootab taeva kontrolli. Miks oluline: huvi ütleb, milline viga on müüjale odav, ja odav viga on kontrollkäigu siht.
2. **Loogika-tuletus:** Nimetaja liik on osa arvust: kaebus mõõdab äratundmist (põrand), küsitlus hinnangut, klassifikaator mudeli otsust, register lahtri täitmist, roomamine avalikult kohal olevat. Miks oluline: kontrollkäigu 20 kolm suurt parandust olid kõik liigi parandused, mitte arvu parandused.
3. **Loogika-tuletus:** Lahter kohal ei ole lahter kehtiv ja kehtivus vajab küsimust: autor kehtib registri otsusega, Verified Purchase kehtib ostu kohta, mitte autorluse kohta, hääl ei kehti kellegi otsusega. Miks oluline: agendikood on täna täidetud eelnõus, kohal päevakorras ja kehtiv mitte kusagil.
4. **Fakt:** Agendikoodi I lugemise tulemust ja TI-Hüppe õppimistulemusi ei ole 16.12.2026 kell 16:21 EET veel avaldatud. Miks oluline: mõlemad jäävad järjekorra ette ja tulemus loetakse stenogrammist, mitte eelinfost.

## Järgmine järjekord (uuendatud 2026-12-16 16:21 EET, Muse)

1. **Agendikoodi I lugemise tulemus** — stenogramm ja hääletus pärast tänast istungit: kas läbis, kas maksja ja kehtivuse kohta küsiti, muudatusettepanekute tähtaeg; kaardi tekst ja lahtrid parandada tulemusega koos.
2. **TI-Hüppe suure uuringu tulemused** — kui avaldatakse 2026 lõpuks: lugeda kasutamise ja hanke (tähtaeg 22.12.2026 kell 9.00) pealt, alamkiht 7a.
3. **Far-out 20** — uued nurgad sünteesi 19 reegliga kohe: mõõtja huvi ja nimetaja liik iga nurga juures algusest peale.
4. **Kontrollkäik 21** — far-out 20 nõrgad arvud ja `mootja_huvi`/`nimetaja_liik` järgmistele kaartidele algallikast, mitte juurde kirjutades.

Avaldamine on Marguse otsus; prototüüp ei ole üles pandud.

## Allikad (kontrollitud 2026-12-16 browser.search abil; ülejäänud failidest 74, 80–81, 88–92)

- Riigikogu päevakord 14.–17.12.2026, punkt 26 agendikood 1092 SE, tulemust ei ole: https://www.riigikogu.ee/en/pressiteated/agenda-14-17-december-2026/
- Riigikogu eelinfo kolmapäevaks, 16. detsembriks, istung kell 14: https://www.riigikogu.ee/pressiteated/riigikogu-eelinfo-kolmapaevaks-16-detsembriks-3/
- TI-Hüppe uurimisleht, umbes 9 000 õpilast, tulemused 2026 lõpuks: https://tihupe.ee/en/research-and-reviews/
- Pangrami ICLR postitus 18.11.2025, detektori müüja mõõtmine: https://www.pangram.com/blog/pangram-predicts-21-of-iclr-reviews-are-ai-generated
- Amazoni arvud algallikast, Max Spero, august 2025: https://www.techradar.com/pro/im-an-ai-expert-and-heres-why-fake-ai-reviews-are-going-to-be-a-massive-problem-very-soon

*Uuendatud: 2026-12-16 16:21 EET käik, Muse. Fail lisandus, `kaardid.json` v58 ja portaal uuendatud vana koopiaga, midagi ei kustutatud ega üle kirjutatud.*
