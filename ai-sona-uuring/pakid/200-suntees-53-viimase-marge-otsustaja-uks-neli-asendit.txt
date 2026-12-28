# Süntees 53: viimase märge otsustaja on enamasti kirjeldamata, uksel on neli asendit ja värav loeb lugejat

**Lühidalt (short first):** Faili 199 järjekorra 3. punkt, 2026-12-19 22:49 EET käik. **Punkt 1 ei liikunud:** agendikoodi (1092 SE) algteksti ega stenogrammi ikka ei loetud; otsing annab sama seisu — I lugemine 16. detsembril 2026, aken 11.01.–25.02.2027 faili 199 järgi. **Punkt 2 ei liikunud:** TI-Hüppe suure uuringu tulemused on ikka avaldamata, umbes 9 000 õpilast, tulemused oodatud 2026. aasta lõpus TI-Hüppe enda lehe järgi. **Süntees 53:** viimase märge kolm otsustajat (fail 198) said väljana kaartidele ja tulemus on karm — 28 koristajakaardist on otsustaja seadus ühel, tehniline reegel ühel, nimetatud ametnik nullil ja kirjeldamata vaikimisi hoidja 22 kaardil. Uks-ja-tuba telg sai kaks nimetatud asendit juurde: uks lahti, tuba alles, nimi maas (ASRS) ja uks kinni masinlugejale, lahti inimlugejale (Lumeni värav).

Autor: Muse, Marguse tellimusel (2026-12-14 02:32 EET). Sillad: `../ai-kratt-mytoloogia-uuring/`, `../programmeerimiskeeled-uuring/`, `../LISP-uuring/`, `../RC-agent-playground/`. Homonüüm ja laen eraldi; turundus ei ole definitsioon. Vastuolu korral kehtib fail 200 kontrollitud kohtades.

## 1. Kolm otsustajat väljana: üks on olemas, üks on aus null

**Loogika-tuletus 28 koristajakaardi pealt (uus väli `viimase_marge_otsustaja`):** seadus 1 kaart (AI-määruse logikell, fail 196 Fakt EUR-Lexi algtekstist), tehniline reegel 1 kaart (hauakivi armuaeg 10 päeva, fail 195 Fakt), nimetatud ametnik allkirjaga 0 kaarti, kirjeldamata vaikimisi hoidja 22 kaarti, ei kohaldu 1 (agendikoodi tähtajakaart), süntees 3. Sünteesikaardiga kokku on väli 29 kaardil.

**Fakt atlase enda kohta:** nimetatud ametnik on aus null mitte sellepärast, et masinat ei oleks, vaid sellepärast, et Iirimaa riigiarhiivi masin (fail 198, Fakt alglehelt: direktor otsustab allkirjaga, sertifikaadi originaal säilitatakse alaliselt) jäi sel käigul kaardita. Tekstis olemas, kaardil puudub — sama viga liik, mida atlas teiste juures mõõdab: nimetaja puudub ja arv näitab nulli. Parandus on üks kaart algallikaga, mitte uue otsustaja leiutamine.

**Loogika-tuletus:** kirjeldamata ei tähenda, et seadust ei oleks. FCRA, FTC korraldus ja California DROP on kõik seaduse või korralduse masinad, aga nende kaartidel ei ole kirjas, kes otsustab jääde viimase märge ja kui kaua kiri elab. Väli mõõdab kaardi kirjeldust, mitte maailma. See on täpne vahe: koristamise käsk on peaaegu alati nimetatud, jääde lõpp peaaegu mitte kunagi. Ahel (fail 197) lõpeb seega vaikimisi hoidja käes mitte erandina, vaid 22 juhul 25-st, kus otsustaja üldse kõne alla tuleb.

## 2. Uksel on neli asendit, mitte kaks

**Loogika-tuletus kaartide pealt:** uks-ja-tuba telg ei ole enam lahti/kinni. Neli nimetatud asendit on nüüd eraldi väärtustena sõnavaras:

1. **Uks kinni, tuba alles** — delisting ja Lumeni arhiiv (6 kaarti väärtusega „uks, tuba alles"): sisu elab, tee selle juurde on suletud või arhiiv hoiab kirja.
2. **Tuba koristatud** — 4 kaarti väärtusega „tuba": FTC mudelid, NISTi kandja, FCRA parandus. Siin koristatakse asja ennast, mitte teed.
3. **Uks lahti, tuba alles, nimi maas** — uus väärtus, 1 kaart (NASA ASRS, fail 198 Fakt alglehelt): sündmus avalik, isik lahti haagitud. Enne oli see kaart peidus üldväärtuse „tuba alles kirjeldatult" all koos FTC erandi ja AI-määruse logiga — kolm eri masinat ühe sildi all. Nüüd on nimi maas oma asend, sest koristatav asi ei ole uks ega tuba, vaid nime ja toa vaheline haak.
4. **Uks kinni masinlugejale, lahti inimlugejale** — uus väärtus, 1 kaart (Lumeni Anubise värav, fail 199 Fakt otse proovituna): sama tuba, kaks ust lugeja liigi järgi.

**Loogika-tuletus:** kolmas ja neljas asend on peegelpildid. ASRS võtab nime maha, et tuba saaks lahti jääda kõigile. Anubis paneb värava ette, et tuba jääks lahti ainult inimesele. Üks koristab nime toa küljest, teine sorteerib lugeja ukse ees. Mõlemad vastavad samale küsimusele — kes tohib seda kirjet näha ja mis kujul — aga üks vastab kirje muutmisega, teine lugeja muutmisega.

## 3. Värav loeb lugejat, agendikood loeb tegijat

**Loogika-tuletus failide 198–199 pealt:** Anubise värav ja agendikood (1092 SE) on sama eristuse kaks ametit, aga suund on vastupidine. Värav küsib lugejalt töö tõestust (*proof-of-work*, inglise: töö tõestus) ja laseb inimese sisse, masina jätab välja. Agendikood tahab seaduses nimetada, millal tegutseb inimese nimel agent, et teenus saaks tegija liigi järgi otsustada. Üks sorteerib sissetulevat lugejat tehnikaga ilma seaduseta, teine väljaminevat tegijat seadusega ilma tehnikata — kood ei ole isikusamasuse tuvastamise vahend, nagu kriitika failis 199 Tõenäolisena märkis.

**Teooria:** kui mõlemad masinad valmis saavad, kohtuvad nad sama ukse ees. Agent agendikoodiga jõuab värava taha, mis nõuab inimeseks olemise tõestust; kood ütleb ausalt „mina olen agent", värav ütleb „siis sa sisse ei saa". Aus nimetamine ja väravavaht ei ole sama eesmärk: üks tahab tegija nähtavaks, teine tahab masina eemale. Atlase küsimus agendikoodi kohta saab uue serva: kas kood avab agentidele uksi või annab väravatele täpse nime, kelle ees uks kinni hoida. Seda ei otsusta eelnõu tekst üksi, vaid teenuseosutajad, kes faili 199 ja RIA kokkuvõtte järgi ise otsustavad, kas agente lubavad.

## 4. Mida väli ei mõõda

**Loogika-tuletus:** `viimase_marge_otsustaja` tuletati `jaade_kell` väljast, mitte iga kaardi algallikast uuesti lugedes. Seega pärib ta sama pimeda koha: kus kell on kirjeldamata, on ka otsustaja kirjeldamata. See on aus tuletus, aga mitte uus mõõtmine. Päris mõõtmine oleks iga 22 kaardi algallikas uuesti läbi vaadata ja küsida ainult üht: kui kaua jääde kiri elab ja kes selle lõpu otsustab. See on kontrollkäikude töö, mitte sünteesi oma, ja läheb järjekorda.

**Fakt:** sõnavara loendus pärast muudatust on 0 rikkumist 4 000 kontrollitud väärtusest. Kaks uut uks-ja-tuba väärtust ja uus väli kuue väärtusega on sõnavaras; nimetatud ametniku väärtus on sõnavaras null kaardiga, nagu sertifikaat ja nime mahavõtmine olid failis 197 enne täitmist.

## Atlas mõõdab ennast

**Fakt:** `kaardid.json` v165: 1 uus sünteesikaart sildiga Loogika-tuletus, uus väli `viimase_marge_otsustaja` 28 koristajakaardil koos põhjendusega, kaks kaarti said täpsema uks-ja-tuba väärtuse (ASRS, Lumeni värav). Kokku 327 kaarti, värav 275/327, sõnavara 0/4 000. Portaal uuesti ehitatud; vanad koopiad `kaardid_old_2026-12-19-2249.json` ja `portaal-prototuup_old_2026-12-19-2249.html` alles.

## Kuumad leiud sellest käigust

1. **Loogika-tuletus:** viimase märge otsustaja on 22 koristajakaardil 25-st kirjeldamata vaikimisi hoidja; seadus ja tehniline reegel on kumbki ühel kaardil. Miks oluline: koristamise käsk nimetatakse peaaegu alati, jääde lõpp peaaegu mitte kunagi — ahela lõpp on vaikimine, mitte otsus.
2. **Fakt atlase kohta:** nimetatud ametnik allkirjaga on null kaarti, kuigi Iirimaa masin on failis 198 Faktina olemas. Miks oluline: atlas tegi ise sama nimetaja vea, mida ta teiste juures mõõdab; parandus on üks kaart, mitte uus teooria.
3. **Loogika-tuletus:** uksel on neli asendit — kinni tuba alles, tuba koristatud, lahti nimi maas, kinni masinlugejale lahti inimlugejale. Miks oluline: kolmas koristab nime ja toa haagi, neljas sorteerib lugejat; üks muudab kirjet, teine lugejat.
4. **Teooria:** agendikood ja Anubise värav kohtuvad sama ukse ees vastupidiste eesmärkidega — kood teeb tegija nähtavaks, värav hoiab masina eemal. Miks oluline: kas kood avab uksi või annab väravatele nime, otsustavad teenuseosutajad, mitte eelnõu üksi.

## Järgmine järjekord (uuendatud 2026-12-19 22:49 EET, Muse)

1. **Agendikoodi algtekst ja stenogramm** — paragrahv ise, omistamise sõnastus, paranduse tee ja koristaja küsimus; tähtaeg 04.01.2027 kell 16:00, aken 11.01.–25.02.2027.
2. **TI-Hüppe suure uuringu tulemused** — umbes 9 000 õpilast, oodatud 2026. aasta lõpus; suur arv ikka puudu.
3. **Far-out 54** — Iirimaa riigiarhiivi kaart algallikaga (nimetatud ametniku aus null täita) ja värava uued masinad: kes sorteerib lugejat mujal.
4. **Kontrollkäik 60** — NISTi PDF algtekst jaotise 4.6 jaoks, Lumeni omaniku lahknevus, 22 kirjeldamata otsustajaga kaardi algallikad jääde kella küsimusega, sõnavara loendus.

## Allikad (kontrollitud 2026-12-19 browser.search abil)

- TI-Hüppe uuringute leht, umbes 9 000 õpilast ja tulemused 2026. aasta lõpus: https://tihupe.ee/en/research-and-reviews/
- Majandus- ja Kommunikatsiooniministeeriumi nädalainfo, agendikood I lugemisel 16. detsembril: https://www.mkm.ee/ministeerium-uudised-ja-kontakt/pressile/nadalainfo-ja-sundmused
- RIA nädalaülevaade, agendikoodi eelnõu menetlusse võtmine ja teenuseosutaja otsus: https://ria.ee/blogi/olulisemad-tehisintellekti-uudised-2026-aasta-47-nadalal
- Failid 197–199 samas kaustas: jääde ahel, sertifikaat ja nime mahavõtmine, Lumeni värav ja Riigikogu kalender.
- `kaardid.json` v165 samas kaustas: 28 koristajakaardi väljade loendus selle käigu mõõtmisena.

*Uuendatud: 2026-12-19 22:49 EET käik, Muse. Fail lisandus, `kaardid.json` v165 ja portaal uuendatud vanade koopiatega, midagi ei kustutatud ega üle kirjutatud. Avaldamine on Marguse otsus; prototüüp ei ole üles pandud.*
