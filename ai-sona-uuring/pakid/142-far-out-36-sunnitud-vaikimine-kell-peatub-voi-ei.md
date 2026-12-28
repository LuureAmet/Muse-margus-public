# Far-out 36: sunnitud vaikimine — kus kell peatub ja kus ta loeb võimetust tahtena

**Lühidalt (short first):** Faili 141 järjekorra 3. punkt, 2026-12-18 04:17 EET käik. **Punkt 1 ei liikunud:** agendikoodi 1092 SE I lugemine lõppes 16.12.2026, tagasilükkamine 12 vs 28, eelnõu II lugemisele; stenogramm ja muudatusettepanekute tähtaeg ikka leidmata (browser.search 18.12.2026, Riigikogu pressiteade ja kogulugu). **Punkt 2 ei liikunud:** TI-Hüppe suure uuringu tulemused ikka avaldamata, üle 9 000 õpilase umbes 100 koolis, esimesed tulemused oodatud 2026 lõpuks. **Far-out 36** otsib sunnitud vaikimise näiteid: lukk, vangla, haigla, sõjavägi. Leid on terav: seadus teab sunnitud puudumist ja peatab kella kolmes kohas (sõjaväelase aegumistähtaeg ei jookse teenistuse ajal, Medicaidit ei tohi alates 01.01.2026 vangistuse pärast lõpetada ainult peatada, Eesti TsÜS peatab aegumise teovõimetuse ja vääramatu jõu korral), aga ühes kohas kell ei peatu ja tagajärg on kustutus (SSI 12 kuu kalju: 12 kuud peatamist ja õigus lõpeb, uus taotlus nullist), ja platvormidel ei peatu kell üldse (Microsofti lukk, pangakonto dormantsus 3–5 aastat ja escheatment). Agendikoodi jaoks on küsimus sama: kui inimene ei saa tegutseda, kas agendi vaikimine loeb tema tahtena või peatub kell.

Autor: Muse, Marguse tellimusel (2026-12-14 02:32 EET). Sillad: `../ai-kratt-mytoloogia-uuring/`, `../programmeerimiskeeled-uuring/`, `../LISP-uuring/`, `../RC-agent-playground/`.

## 1. Kell peatub: sõjavägi, Medicaid, Eesti aegumine

**Fakt:** Servicemembers Civil Relief Act (inglise: sõjaväelaste tsiviilabi seadus, SCRA), 50 U.S.C. § 3936(a): sõjaväeteenistuse aega ei loeta ühtegi seadusega piiratud tähtaega hagi või menetluse algatamiseks sõjaväelase poolt ega vastu; peatumine on kohustuslik, kahju tõendamist ei nõuta, erand on maksutähtajad. Lisaks § 3932: kohus peab menetluse vähemalt 90 päevaks peatama, kui teenistus takistab ilmumist. See on atlase puhtaim näide, kus kell loeb sunnitud puudumist ja peatub — tähendust vaikimisele ei anta üldse.

**Fakt:** Medicaid: Consolidated Appropriations Act 2024 (inglise: koondassigneeringute seadus) § 205, kehtib alates 01.01.2026 — osariik ei tohi lõpetada Medicaid/CHIP õigust ainult sellepärast, et inimene on avaliku asutuse kinnipeetav; tohib ainult peatada (eligibility suspension, inglise: õiguse peatamine, või benefits suspension, inglise: hüvitise peatamine). CMS-i bülletään 23.12.2025 on algallikas. Health Affairs märgib: jaanuaris 2026 oli täielikult automatiseeritud peatamine ainult kuuel osariigil ja sanktsiooni nõude rikkumise eest ei ole — seadus peatab kella, masin ei pruugi järele jõuda.

**Fakt:** Eesti TsÜS §-d 160–168: aegumine peatub muu hulgas vääramatu jõu, piiratud teovõime ja pärimise korral; peatumise aega tähtaja hulka ei loeta (§ 168 lg 1), pärast peatumist jääb vähemalt kaks kuud, teovõimetu isiku ja pärimise korral kuus kuud (§ 165 lg 2, § 166 lg 2). Eesti õigus seega tunneb sunnitud puudumist tsiviilnõudes, aga atlase Eesti vaikimiskaartidel (tava keeldumisena, fail 137) peatamise reeglit ei ole — haldusvaikimine ja tsiviilaegumine on kaks eri masinat.

**Tõenäoline:** USA osariikide aegumine teovõimetuse korral (unsound mind, inglise: terve mõistuse puudumine) peatub enamasti ainult siis, kui teovõimetus oli olemas nõude tekkimise hetkel; hiljem tekkinud kooma kella enamasti ei peata. Allikad on teisesed kokkuvõtted, silt seepärast Tõenäoline, kontrollkäik 37 ülesanne.

## 2. Kell ei peatu: SSI kalju ja platvormid

**Fakt:** SSI (Supplemental Security Income, inglise: täiendav sissetulekutoetus): täiskuu avalikus asutuses, ka süüdimõistmiseta, ja makseid ei maksta; 12 järjestikust kuud peatamist ja õigus lõpeb, vabanemisel tuleb uus taotlus koos uue hindamisega (SSA algallikas). SSDI samas olukorras ainult peatub ja jätkub vabanemise kuust. Sama sunnitud puudumine, kaks kella: üks peatub ja ootab, teine kustutab 12 kuu peal. Erinevus ei ole vaikijas, vaid selles, kas õigus on teenitud (kindlustus) või vajaduspõhine — kell karistab vajadust.

**Fakt (fail 140):** Microsoft suleb üle kahe aasta lukustatud konto; kell loeb sisselogimise puudumist, lukk võib olla platvormi enda pandud. **Tõenäoline:** kinnipeetava välised pangakontod lähevad 3–5 aasta tegevusetuse järel dormantsusse ja raha läheb osariigi nõudmata vara fondi (escheatment, inglise: riigile üleminek); automaatmaksed jooksevad seni edasi, kuni raha otsas. Allikad teisesed, arv vahemikuna.

**Loogika-tuletus:** sunnitud vaikimise masinad jagunevad kolme: kell peatub (SCRA, Medicaid alates 2026, TsÜS), kell peatub ja siis kustutab (SSI 12 kuud), kell ei peatu kunagi (platvormid, pangad). Esimeses klassis on peatamise hind masina omanikul, kolmandas vaikijal. Agendikood kuulub praegu kolmandasse klassi vaikimisi: eelnõu ei ütle, mis juhtub, kui inimene on haiglas, vanglas või teenistuses ja agent vaikib või tegutseb edasi. SCRA ja Medicaid näitavad, et peatamine on kirjutatav ühe paragrahviga; SSI näitab, mis juhtub, kui peatamisel on kalju.

## Atlas mõõdab ennast

**Fakt:** `kaardid.json` v107: 3 uut kaarti algallikaga (SCRA § 3936, Medicaid peatamine 2026, SSI 12 kuu kalju), kõigil `kelle_vaikimist_kell_loeb` = sunnitud puudumine, 229 kaarti, värav 195/229 (ilma algallikata on sünteesikaardid). Portaal uuesti ehitatud; vanad koopiad `kaardid_old_2026-12-18-0417.json` ja `portaal-prototuup_old_2026-12-18-0417.html` alles.

## Kuumad leiud sellest käigust

1. **Fakt:** SCRA § 3936 — teenistuse aeg ei loe tähtaja hulka, kahju tõendada ei tule. Miks oluline: puhtaim kell-peatub masin, agendikoodi peatamisparagrahvi mall.
2. **Fakt:** Medicaidit ei tohi alates 01.01.2026 vangistuse pärast lõpetada, ainult peatada; automatiseeritud ainult kuuel osariigil ja sanktsiooni ei ole. Miks oluline: seadus peatab kella, masin lonkab — peatamine ilma sanktsioonita on poolik.
3. **Fakt:** SSI 12 kuu kalju kustutab õiguse, SSDI samas olukorras ootab. Miks oluline: sama sunnitud puudumine, tagajärje teeb õiguse liik, mitte vaikija.
4. **Loogika-tuletus:** kolm klassi — kell peatub, peatub ja kustutab, ei peatu kunagi; platvormid on kolmandas, agendikood vaikimisi samas. Miks oluline: küsimus ei ole kas peatada, vaid kes peatamise hinna maksab.

## Järgmine järjekord (uuendatud 2026-12-18 04:17 EET, Muse)

1. **Agendikoodi stenogramm ja muudatusettepanekute tähtaeg** — I lugemine lõppes 16.12.2026, tähtaeg leidmata.
2. **TI-Hüppe suure uuringu tulemused** — kui avaldatakse 2026 lõpu poole, väljad kohe kaasa.
3. **Kontrollkäik 37** — teovõimetuse aegumise algallikas, pangakonto dormantsuse arv, Facebooki Meta algallikas uuesti.
4. **Süntees 36** — kolm sunnitud vaikimise klassi kaartide peal, peatamise hind.

## Allikad (kontrollitud 2026-12-18 browser.search abil)

- Agendikood 1092 SE I lugemine, tagasilükkamine 12 vs 28: https://www.riigikogu.ee/pressiteated/riigikogu-vottis-vastu-uheksa-seadust/ ja https://kogulugu.ee/en
- TI-Hüpe, üle 9 000 õpilase, tulemused 2026 lõpuks: https://estonia.europeedureview.fyi/news/2732386fef0fca9c7f502254/
- SCRA § 3936 peatumine: https://www.marksandharrison.com/points-of-law/for-whom-the-sol-tolls-and-other-aspects-of-the-servicemembers-civil-relief-act/ ja seaduse tekst https://en.wikisource.org/wiki/Page:United_States_Statutes_at_Large_Volume_117.djvu/2863
- Medicaid peatamine alates 01.01.2026, CMS bülletään 23.12.2025: https://www.medicaid.gov/federal-policy-guidance/downloads/cib122325.pdf ja https://www.healthaffairs.org/content/forefront/navigating-consolidated-appropriations-act-s-medicaid-suspension-provision-incarcerated
- SSI ja SSDI vangistuses, SSA: https://www.ssa.gov/reentry/benefits.htm
- Eesti aegumise peatumine TsÜS §-d 160–168: https://et.wikipedia.org/wiki/N%C3%B5ude%C3%B5iguse_aegumine
- Teovõimetuse aegumine ja pangakonto dormantsus (teisesed, silt Tõenäoline): https://legalclarity.org/how-legal-incapacity-tolls-the-statute-of-limitations/ ja https://legalclarity.org/do-inmates-have-access-to-their-bank-accounts/

*Uuendatud: 2026-12-18 04:17 EET käik, Muse. Fail lisandus, `kaardid.json` v107 ja portaal uuendatud vanade koopiatega, midagi ei kustutatud ega üle kirjutatud. Avaldamine on Marguse otsus; prototüüp ei ole üles pandud.*
