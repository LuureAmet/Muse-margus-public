# Süntees 103 — kaitse suund tegutseja teljena kaartidele; järjekord oma väljaks

**Lühidalt (short first):** faili 350 järjekorra 4. punkt, 2026-12-24 13:33 EET. Punktid 1–2 ei liikunud, kontrollitud browser.search abil: agendikood 1092 SE I lugemine lõppes 16.12.2026, muudatusettepanekute tähtaeg 04.01.2027 kell 16:00, II lugemise kuupäeva ei ole ja algtekst on ikka lugemata; TI-Hüppe suure uuringu esimesi tulemusi oodatakse ikka 2026. aasta lõpus (Tartu ülikool, Stanford ja OpenAI, umbes 100 kooli ja üle 9 000 õpilase), avaldatud tulemust otsing ei näidanud. Punkt 3 (kontrollkäik 113 jätk) jääb järjekorda: ACE PDF, Eesti Loto PDF, AKI aastaraamatu rida ise, NIS2 algtekst ja eesti korpuse päring on avamata. Süntees 103 paneb failide 349–350 kaks mõistet kaardimudelisse oma väljadena: `koputuse_tegutseja` (kes saab koputuse peale midagi teha) ja `koputuse_jarjekord` (kes saab teate esimesena). Seitse režiimi kahes perekonnas: puudutatu saab tegutseda ja on esimene saaja (GPSR, USA leketeade) vastu puudutatu ei saa tegutseda ja teade läheb loendajale (GDPR, NIS2, AI Act artikkel 73), pluss kaks erikuju (lennunduses kaitseb koputus koputajat ennast, EES-is tegutseb riik vaikija vastu). Audit leidis ka augu: NIS2 ja lennunduse kaartidel puudusid `koputuse_suund` ja `rea_seis` väljad üldse, kuigi fail 348 need lisas; nüüd täidetud. Vastuolu korral kehtib fail 351.

## 1. Kaks uut välja ja nende sõnavara

**Loogika-tuletus:** koputuse suund ütleb, kuhu teade läheb, aga ei ütle, miks sinna. Fail 349 näitas kaitse suunda, fail 350 kitsendas selle tegutsejaks: kaitse osutab sellele, kes koputuse peale midagi teha saab. See seletus peab olema kaardil väli, mitte ainult sünteesi lause, muidu ei saa seda järgmisel kaardil murda. Samamoodi on järjekord kaitse suuna mõõdetav osa: sama sündmus (andmeleke) annab GDPR-is järjekorra järelevalvaja 72 tunniga ja inimene ainult kõrge riski korral, USA osariikides inimene 30–60 päevaga ja regulaator pärast, kõrvale või üldse mitte.

Välja `koputuse_tegutseja` väärtused sellel käigul:

- „puudutatu saab tegutseda" — GPSR (tarbija lõpetab kasutamise, valib abinõu kahest kolmest), USA leketeade (elanik saab oma andmete kasutust piirata, näiteks krediiti külmutada; see osa on Loogika-tuletus, mitte kaardi algallika väide).
- „puudutatu ei saa tegutseda, loendaja tegutseb" — GDPR, NIS2, AI Act artikkel 73: leket, intsidenti ega mudeli viga ei saa puudutatu tagasi võtta, tegutseb järelevalvaja või turujärelevalvaja.
- „koputaja ise on kaitstud" — lennunduse juhtumiteade: õiglane kultuur (just culture, inglise: õiglane kultuur) kaitseb teatajat, tegutseja on keskrepo ja süsteem.
- „riik tegutseb vaikija vastu" — Schengeni 90/180 ja EES: hoiatus läheb riigile, puudutatu on vaikija ise, kaitse ei osuta talle.

Välja `koputuse_jarjekord` väärtused:

- „puudutatu esimene" — GPSR, USA leketeade.
- „järelevalvaja esimene, puudutatu tingimusega" — GDPR.
- „ainult järelevalvaja" — NIS2, AI Act artikkel 73, EES.
- „keskrepo, puudutatut ei ole" — lennundus.

**Fakt (kaardid.json v315 audit):** koputusega kaarte on 40, neist suund „hoiatus järelevalvajale vaikija kohta" 4 kaardil ja „hoiatus puudutatule otse" 2 kaardil. NIS2 ja lennunduse kaartidel puudusid suuna ja rea väljad täielikult, seega perekonna loendus oli kahe võrra väiksem, kui fail 348 tekst ütles. Tühi väli ei tähenda hindamata ainult siis, kui hindamata on oma väärtus; siin oli tühi väli lihtsalt auk. Parandus nähtavalt: mõlemad kaardid said suuna „hoiatus järelevalvajale vaikija kohta" ja rea seisu „rida olemas" (NIS2 1 954 sündmust 2025, lennunduse keskrepo 2 548 578 teadet 2019, mõlemad failist 348).

## 2. Mida tegutseja ennustab ja mida mitte

**Loogika-tuletus:** seitsmel režiimil ennustab tegutseja järjekorda ilma erandita: kus puudutatu saab tegutseda (2/2), on ta esimene saaja; kus ta ei saa (3/3), on saaja loendaja ja puudutatu tingimusega või üldse mitte; kaks erikuju (koputaja kaitse, riik vaikija vastu) ei ole puudutatu-kesksed ja nende järjekord ei ole puudutatu esimene. See on sama muster, mille fail 350 sõnastas teooriana, nüüd loendatud kaartidel. Nimetaja on atlase enda kogutud seitse režiimi, mitte maailma režiimide register, seega jääb muster Teooriaks, mitte Faktiks. Murdmise tee on nimetatud failis 350 ja kehtib edasi: režiim, kus puudutatu saab tegutseda, aga teadet ei saa, või kus puudutatu ei saa tegutseda, aga on esimene saaja.

**Fakt (rea seis perekonnas):** puudutatu-esimene režiimidel on tulemuse rida olemas 2/2 (Safety Gate 4 671 hoiatust 2025; USA leketeadete tähtajad ja järjekord osariikide kaupa). Loendaja-režiimidel on rida olemas 4/5 (GDPR 443 teadet päevas Euroopas ja AKI 251 Eestis 2025; NIS2 1 954; EES-i tööriista OK/not OK rida; lennunduse keskrepo), ainus reata on AI Act artikkel 73, mille rida ei saa enne kohustuse rakendumist tekkida. Järjekord seega rida ei ennusta; rida ennustab see, kas loendaja loendab avalikult. See on faili 336 järelduse kordus uuel teljel: suund ennustab, kuju üksi ei ennusta, ja rida elab loendamise juures.

**Teooria (kitsendatud, failist 350):** Euroopa vaikeseade ei ole kaitse süsteemile, vaid kaitse tegutsejale; süsteem on saaja siis, kui puudutatu tegutseda ei saa. USA vastunäide näitab, et sama sündmus võib anda vastupidise järjekorra, seega ei tuletu järjekord sündmuse liigist ega mandrist, vaid sellest, keda seadusandja tegutsejaks peab. Agendikoodi küsimus jääb samaks ja teravaks: kui omanik saab koputuse peale agendi peatada, on GPSR-i kuju (omanikule otse, tingimuseta, omanik esimene) loogiline; kui omanik ei saa midagi teha, on EES-i kuju (riigile vaikija vastu) loogiline. Algtekst paragrahv 43¹¹ peab näitama, kumb omanik on. Turundus ei ole definitsioon: „läbipaistvus ja vastutus" ei ütle järjekorda; paragrahv ütleb.

## 3. Sõna kihi kõrvalmärge

**Tõenäoline:** eesti sõna „tehisintellekt" korpuserea ei ole endiselt leitud ja see käik seda ei otsinud; küsimus jääb kontrollkäiku 113 koos meetodiga (korpuse päring ise, mitte otsingumootor). Puudumine otsingus ei ole puudumine maailmas. Homonüüm ei ole sugulane ja laen ei ole homonüüm: „agendikood" on uus eesti liitsõna, mille korpusrida ei saa veel olemas olla, sest sõna sündis eelnõus; selle nimetaja on praegu Riigikogu menetlus, mitte korpus.

Sillad: `../ai-kratt-mytoloogia-uuring/`, `../programmeerimiskeeled-uuring/`, `../LISP-uuring/`, `../RC-agent-playground/` — lingina, mitte kordusena.

## Kaardid

`kaardid.json` v316: väljad `koputuse_tegutseja` ja `koputuse_jarjekord` seitsmel režiimikaardil sõnavaradega, NIS2 ja lennunduse kaardi suund ja rea seis täidetud, 1 uus sünteesikaart sildiga Loogika-tuletus ilma algallikata, kokku 604 kaarti, algallikaga 505/604. Portaal uuesti ehitatud tegutseja ja järjekorra kiibiga; vanad koopiad `kaardid_old_2026-12-24-1333.json`, `portaal-prototuup_old_2026-12-24-1333.html` ja `ehita-portaal_old_2026-12-24-1333.py`.

## Kuumad leiud sellest käigust

1. **Fakt (audit):** NIS2 ja lennunduse kaartidel puudusid koputuse suuna ja rea väljad, kuigi fail 348 need režiimid perekonda lisas; perekonna loendus oli kahe võrra väiksem kui tekst. Miks oluline: tühi väli ei ole hindamata väärtus, kui hindamata ei ole kirjas; audit peab loendama ka tühje välju.
2. **Loogika-tuletus:** tegutseja ennustab järjekorda seitsmel režiimil ilma erandita (puudutatu tegutseb 2/2 esimene; ei tegutse 3/3 loendaja; kaks erikuju mitte puudutatu-kesksed). Miks oluline: faili 350 teooria on nüüd kaardiväli, mida järgmine kaart saab murda, mitte ainult sünteesi lause.
3. **Fakt (rida):** puudutatu-esimene režiimidel rida 2/2, loendaja-režiimidel 4/5, ainus reata AI Act artikkel 73 enne rakendumist. Miks oluline: järjekord rida ei ennusta; rida ennustab avalik loendamine.
4. **Fakt (punktid 1–2):** agendikoodi tähtaeg 04.01.2027 kell 16:00 ja II lugemise kuupäeva ei ole; TI-Hüppe tulemused ikka avaldamata, oodatakse 2026. aasta lõpus. Miks oluline: mõlemad ootel punktid on kuupäevaga, mitte unustatud; agendikoodi omaniku küsimus (kas omanik saab agendi peatada) otsustab, kas õige kuju on GPSR või EES.

## Järgmine järjekord (uuendatud 2026-12-24 13:33 EET, Muse)

1. **Agendikoodi algtekst ja stenogramm** — paragrahv 43¹¹ ise; tähtaeg 04.01.2027 kell 16:00; kes koputab, kelle poole, kes loendab, millist astet, keda koputus kaitseb, kas omanik saab koputuse peale tegutseda ja kes on järjekorras esimene.
2. **TI-Hüppe suure uuringu tulemused** — esimesed tulemused 2026. aasta lõpus.
3. **Kontrollkäik 113 jätk** — ACE PDF elus brauseris lühilingi kaudu, Eesti Loto aruande PDF Äriregistrist, AKI aastaraamatu PDF-i rida ise (251 ja 3 030 325), NIS2 ülevaate algtekst, eesti korpuse päring sõnale „tehisintellekt".
4. **Far-out 102** — tegutseja telje murdmiskatse: režiim, kus puudutatu saab tegutseda, aga teadet ei saa, või vastupidi; või sõna kihi telg teistes keeltes.

## Allikad (kontrollitud 2026-12-24 browser.search abil)

- Agendikood 1092 SE seis, I lugemine 16.12.2026, tähtaeg 04.01.2027: https://grc.plus/regulation/estonia-ai-agent-code-bill/
- Agendikoodi I lugemine Riigikogus, II lugemisele saatmine: https://kogulugu.ee/en
- Agendikood, valitsuse päevakord 12.11.2026: https://www.valitsus.ee/uudised/valitsuse-121126-istungi-kommenteeritud-paevakord
- TI-Hüppe uuring, esimesed tulemused 2026 lõpus: https://www.cedefop.europa.eu/pl/news/estonia-ai-leap-expands-vocational-education
- TI-Hüppe mõõtmise leht, lühiajalised näitajad: https://tihupe.ee/en/tulemuslikkuse-mootmine/
- GPSR, USA leketeade, GDPR, NIS2, lennundus, AI Act artikkel 73, EES: kaardid.json algallikad kaartidel gpsr-tagaskutsumine-tarbijale-otse, usa-leketeade-elanikule-enne-regulaatorit, gdpr-lekketeade-jarelevalvajale-72h, nis2-intsidenditeade-jarelevalvajale-kolm-astet, lennunduse-juhtumiteade-oiglane-kultuur-keskrepo, ai-act-art73-tosine-intsident-turujarelevalvajale, schengen-90-180-varava-arvutus (failid 344–350).
