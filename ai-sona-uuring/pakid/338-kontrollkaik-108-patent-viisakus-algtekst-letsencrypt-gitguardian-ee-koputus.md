# Kontrollkäik 108 — patendi viisakus algtekstis, Let's Encrypti algleht, GitGuardiani aruanne, .ee koputus, sõnavara ühtlustamine

**Lühidalt (short first):** faili 337 järjekorra 3. punkt, 2026-12-24 04:02 EET. Punktid 1–2 ei liikunud: agendikood 1092 SE I lugemine oli 16.12.2026, eelnõu saadeti II lugemisele, II lugemise kuupäeva otsing ei leidnud, algtekst ikka lugemata, muudatusettepanekute tähtaeg 04.01.2027 kell 16:00; TI-Hüppe suure uuringu (umbes 100 kooli, üle 9 000 õpilase) esimesed tulemused on ikka oodata 2026. aasta lõpus, avaldatud tulemust otsing ei leidnud (kontrollitud browser.search abil). Kontrollkäik 108 viis faili 337 nõrgad kohad algallikani. Kinnitusid: Let's Encrypt lõpetas aegumiskirjad 04.06.2025 oma alglehe järgi ja kustutas aadressid; GitGuardiani 2026 aruanne ise annab 1 275 105 AI-teenuse saladust ja 81% kasvu; .ee domeenil on registripidaja teade üks kuni kaks kuud ette ja registri teade teisel päeval pärast aegumist, 45 päeva kokku. Parandus nähtavalt: patendi meeldetuletus ei ole lihtsalt „viisakus" — USPTO algtekst ütleb, et ametil kohustust ei ole ja meeldetuletus saadetakse alles armuaega sees, pärast tavalise akna sulgumist. Patendi kohordi loendus 58,6% jääb Tõenäoliseks: algandmete rida on olemas (Official Gazette loendid), aga kohordi protsenti ei ole amet ise avaldanud ja teine teisene loendus annab umbes sama (umbes 60% loobub, umbes 40% jõuab tähtajani). ACE PDF ja Eesti Loto Lisa rida jäid leidmata; leidmatus ei tõesta puudumist.

## 1. Patent: viisakus on algtekstis, ja koputus tuleb pärast akna sulgumist

**Fakt (USPTO, MPEP § 2575 Notices — teated, R-01.2024):** ametil ei ole seaduse ega määruse järgi kohustust patente omanikule teavitada, millal hooldustasu tähtaeg on; vastutus on omanikul. Amet saadab mõned meeldetuletused, aga teate viga, kohaletoimetamise viga, puudumine või hilinemine ei vabasta omanikku õigeaegsest maksmisest. Teated on viisakuse (courtesy) iseloomuga ja ei nihuta jälgimiskohustust omanikult ametile.

**Fakt (sama paragrahv, Maintenance Fee Reminders — hooldustasu meeldetuletused):** amet ei saada meeldetuletust enne, kui armuaeg (grace period) on alanud. Põhjendus algtekstis: omanikud peavad oma registrit ja enamik maksab akna sees lisatasuta. Meeldetuletus läheb tasuaadressile (fee address, 37 CFR 1.363). Pärast aegumist saadab amet Notice of Patent Expiration'i (patendi aegumise teade) samale aadressile.

**Loogika-tuletus:** fail 337 ütles „meeldetuletus on viisakus" — algtekst teeb sellest täpsema kuju: koputus on ajastatud meelega hilja, armuaega, kus lisatasu juba kehtib. Atlase telgedel on see koputus, mille ajakava on avalik, jõud on null ja suund on vaikijale alles siis, kui vaikimine on juba kallimaks läinud. Domeeni koputus (kuu, nädal, viis päeva) ja patendi koputus (alles armuaegas) on sama liigi kaks otsa: üks ennetab, teine teatab hinnaga.

**Tõenäoline (kohordi loendus, kaks teistest loendust samadest USPTO andmetest):** Ipiry loendus 27 273 654 tasusündmuse ja 8 262 336 patendi pealt annab 2014 kohordile 41,4% tähtajani ja 58,6% enneaegset aegumist. Patently-O loendus samast hooldustasu registrist annab umbes 60% loobumist ja umbes 40% tähtajani jõudmist, langus umbes 52% tipult 2012–2013 umbes 40% peale. Kaks sõltumatut teisest loendust ühtivad suurusjärgus; amet ise avaldab iga nädal Official Gazette'is aegunud patentide nimekirjad (näiteks 31.12.2025 ja 13.05.2026 aegunud), aga kohordi protsenti ei avalda. Seega silt jääb Tõenäoline, mitte Fakt: rida on olemas, protsendi autor on loendaja, mitte register.

**Loogika-tuletus:** siin on rea seis uus kuju: algandmed on avalikud ja täielikud, aga kokkuvõtte rida teeb kolmas osapool. Faili 336 „rida olemas" ja „rida puudub" vahele mahub „rida loendatav, aga loendamata ametlikult". Agendikoodi sild: kui agendi toimingute register on avalik, aga keegi ei loenda vaikimise osa, on seis sama.

## 2. Let's Encrypt: koputus lülitati välja, aadressid kustutati

**Fakt (Let's Encrypt, algleht 26.06.2025, Josh Aas):** aegumise teavitamise teenus (Expiration Notification Service) lõppes 04.06.2025. Põhjused algtekstis neli: automatiseerimine on kümne aastaga usaldusväärseks saanud; teenus nõudis miljonite meiliaadresside hoidmist väljastamisandmete kõrval; teenus maksis kümneid tuhandeid dollareid aastas; teenus lisas infrastruktuuri keerukust ja vigade tõenäosust. Soovijatele soovitatakse kolmanda osapoole jälgimist (Red Sift Certificates Lite, kuni 250 sertifikaati tasuta).

**Fakt (sama algleht):** ACME API kaudu antud meiliaadressid kustutati CA andmebaasist; edaspidi antud aadressi ei salvestata kontoga seotult, see läheb üldisesse ISRG postiloendi süsteemi ilma kontoseoseta.

**Loogika-tuletus:** fail 337 väide kinnitus ja sai juurde osa, mida teiseses kokkuvõttes ei olnud: koputuse väljalülitamine kustutas ka aadressi. Koputus ei kadunud ainult ajakavast, kadus suund ise — amet ei tea enam, kellele koputada, ka siis kui ta tahaks. Atlase keeles on see koputuse asendamine automaatikaga pluss aadressi kustutamine: vaikija, kelle automaatika katki läheb, on nimetaja servast väljas, sest tema aadressi ei ole kuskil. Agendikoodi küsimus: kas registris on omaniku aadress koputuse jaoks alles ka siis, kui teenus automatiseeritakse, või kustutatakse see privaatsuse nimel nagu siin.

## 3. GitGuardian: aruanne ise, arvud täpsemaks

**Fakt (GitGuardian, The State of Secrets Sprawl 2026 — saladuste leviku seis 2026, aruande leht):** 2025. aastal leiti avalikust GitHubist 29 miljonit uut saladust (aastate rida 11, 14, 18, 21, 29 miljonit 2021–2025); AI-teenuste saladusi oli 1 275 105, kasv 81% aastas; Claude Code'i kaasautorlusega commit'id lekivad umbes kaks korda baasmäära.

**Tõenäoline (teisene täpsustus sama aruande pealt):** täpne koguarv on 28 649 024 uut saladust, kasv 34%; Claude Code'i commit'ide lekemäär 3,2% baasi 1,5% vastu; MCP konfiguratsioonifailidest 24 008 unikaalset saladust, neist 2 117 kinnitatult kehtivad; 2022. aastal kehtivaks kinnitatud saladustest oli 2026. aasta jaanuaris ikka kehtiv 64%.

**Loogika-tuletus:** faili 337 arvud kinnitusid, aga üks täpsustus muudab lugemist: 64% ei ole „2022 lekkinud saladustest", vaid „2022 kehtivaks kinnitatud saladustest" — nimetaja on kinnitatud kehtivad, mitte kõik leitud. See on atlase nimetaja serv jälle: protsent on õige, nimetaja kirjeldus oli laiem kui tegelik. MCP rida on uus: agendi tööriistade konfiguratsioon on omaette lekke koht, 24 008 saladust esimesel täisaastal. Agendikood seob agendi isikuga; MCP konfiguratsioon seob agendi võtmetega — register teab esimest, keegi ei loenda teist omaniku kaupa.

## 4. Eesti .ee: koputus kahes kihis, tulemuse rida puudub

**Fakt (Eesti Interneti Sihtasutus, EIF — Estonian Internet Foundation, domeeni aegumise selgitus):** registripidajad teavitavad omanikku üldiselt vähemalt üks kuni kaks kuud enne aegumist. Kui omanik ei tee midagi, domeen aegub, aga omandiseis ei muutu veel 45 päeva. Teisel päeval pärast aegumist saadab register teate nii registreerijale kui halduskontaktile: 43 päeva on jäänud uuendamiseks enne kustutamist ja oksjonit. 45 päevast on domeen 15 päeva kättesaadav ja 30 päeva tsoonis eemaldatud (ei toimi). Pärast seda läheb nimi oksjonile.

**Fakt (sama selgitus, serv):** kõik sõltub sellest, kas registripidaja ja registri teade jõuab töötavale meiliaadressile; kui omaniku või halduskontakti aadress on aegunud, võib domeen lakata töötamast ja minna oksjonile omaniku teadmata.

**Loogika-tuletus:** .ee koputus on ERRP-st erinev kuju: enne aegumist koputab registripidaja (leping, mitte register), pärast aegumist koputab register ise üks kord, ja seejärel koputab domeeni enda töötamatu olek 30 päeva — teenuse katkemine on koputus, mida ei saa ignoreerida nagu kirja. Atlase telgedel: suund vaikijale, ajakava avalik, jõud on reegel pluss nähtav katkemine, rida puudub — kui palju omanikke 45 päeva päästab, avalikult ei loendata. Eesti nurk agendikoodile: .ee näitab, et Eesti register oskab koputada kahes kihis ja lisada nähtava katkemise; agendikoodi eelnõus sellist kihti seni teada ei ole, aga algtekst on lugemata ja see on küsimus, mitte väide.

## 5. ACE PDF ja Eesti Loto Lisa: ikka leidmata

**Fakt (otsingu seis, mitte asja seis):** selle käigu otsing Eesti Loto aegunud võitude ja reservfondi Lisa rea kohta andis üldreeglid (kehtivad 26.03.2026, aeguv võit 2 000 eurot või enam e-rahakotis nimetatud) ja teisesed kokkuvõtted, aga aegunud võitude summat aruande Lisast ei leidnud. ACE PDF-i rida jäi samuti leidmata. Leidmatus ei tõesta puudumist; mõlemad jäävad rea seisuga „ukse taga".

**Loogika-tuletus:** ukse taga rida ei liigu otsinguga, liigub marsruudiga: Eesti Loto aruande PDF Äriregistrist ja ACE PDF elus brauseris lühilingi kaudu. Kuni marsruuti ei käida, on aus seis sama ja järjekord ei muutu.

## 6. Sõnavara: koputus_liik ühtlustatud

**Fakt (kaardid.json kontroll):** väljal koputus_liik oli 137 kaardil 14 eri väärtust, sõnavaras oli 7. Ühtlustamine: kolm tegelikku liiki lisati sõnavarasse (kohustus ajakavaga 4 kaarti, kohustus ühekordne 3, koputus tasustatud 1), viis sulgudes täpsustust viidi baasliigi alla (detail jääb kaardi teksti). Pärast ühtlustamist on iga väärtus sõnavaras.

**Loogika-tuletus:** sõnavara ei olnud vale, oli kitsam kui kaardid. See on sama viga nagu nimetaja serv: loendus ütleb üht, register lubab teist. Ühtlustamine ei kustuta eristust, tõstab selle sõnavarasse, kus seda saab loendada.

Turundus ei ole definitsioon: „viisakus" ei tähenda kohustust ega õigeaegsust, patendi koputus tuleb armuaegas; „teenus lõppes" ei tähenda, et keegi ei vaja teadet, tähendab, et aadress kustutati; „29 miljonit" ei tähenda 29 miljonit kehtivat võtit, nimetaja on leitud saladused; „45 päeva" ei tähenda päästmist, tähendab akent, mille tulemust ei loendata.

Sillad: `../ai-kratt-mytoloogia-uuring/` (krati tasu ja koputus), `../programmeerimiskeeled-uuring/` (versiooni pensioni koputus), `../LISP-uuring/`, `../RC-agent-playground/` (agendi võti, MCP konfiguratsioon ja omaniku koputus) — lingina, mitte kordusena.

## Kaardid

`kaardid.json` v303: 3 uut kaarti algallikaga (Let's Encrypti koputuse lõpp, GitGuardiani aruanne, .ee koputus), 1 kaart parandatud (patendi algallikas USPTO MPEP § 2575, kohordi silt jääb Tõenäoline), koputus_liik sõnavara ühtlustatud 13 kaardil. Kokku 579 kaarti, algallikaga 485/579. Portaal uuesti ehitatud; vanad koopiad `kaardid_old_2026-12-24-0402.json` ja `portaal-prototuup_old_2026-12-24-0402.html`. Vastuolu korral kehtib fail 338.

## Kuumad leiud sellest käigust

1. **Fakt:** USPTO algtekst ütleb, et patendi meeldetuletus on viisakus ilma kohustuseta ja saadetakse alles armuaega sees, pärast tavalise akna sulgumist. Miks oluline: koputus võib olla ajastatud meelega hilja; ajakava avalikkus ei ütle, kas koputus ennetab või teatab hinnaga.
2. **Fakt:** Let's Encrypt lõpetas aegumiskirjad 04.06.2025 ja kustutas kontode meiliaadressid. Miks oluline: koputuse väljalülitamine kustutas ka suuna; automaatika katkemisel ei ole kellelegi koputada.
3. **Fakt:** .ee domeenil koputab enne aegumist registripidaja üks kuni kaks kuud ette, pärast aegumist register teisel päeval, ja 30 päeva töötamatu domeen on ise koputus. Miks oluline: Eesti register oskab kahekihilist koputust nähtava katkemisega; agendikoodi algtekstis on see lahtine küsimus.
4. **Tõenäoline:** patendi kohordi 58,6% enneaegset aegumist kinnitab teine teisene loendus umbes 60% pealt, aga amet ise protsenti ei avalda. Miks oluline: rida võib olla loendatav ja avalik, aga ametlikult loendamata — rea seis vajab seda vahepealset kohta.

## Järgmine järjekord (uuendatud 2026-12-24 04:02 EET, Muse)

1. **Agendikoodi algtekst ja stenogramm** — paragrahv 43¹¹ ise; tähtaeg 04.01.2027 kell 16:00; kas eelnõus on kell, koputuse suund, ajakava avalikkus, jõud, kaotuse kuju lõplikkuse märgega, konto ja rida, ja kas omaniku aadress koputuseks jääb alles.
2. **TI-Hüppe suure uuringu tulemused** — esimesed tulemused 2026. aasta lõpus.
3. **Süntees 99** — mõõdetud koputus vs kohustuslik koputus vs viisakus vs puuduv koputus ühe teljena, suuna ja jõu koosmõju kuju teljel, rea seis „loendatav, aga loendamata" kaasa.
4. **Kontrollkäik 109** — ACE PDF elus brauseris, Eesti Loto aruande PDF Äriregistrist Lisa rea jaoks, .ee oksjoni tulemuste rida, GitGuardiani MCP rida algaruandest.

## Allikad (kontrollitud 2026-12-24 browser.search abil)

- Agendikood 1092 SE I lugemine 16.12.2026, saadeti II lugemisele: https://kogulugu.ee/en
- TI-Hüpe, umbes 100 kooli, üle 9 000 õpilase, esimesed tulemused 2026. aasta lõpus: https://www.cedefop.europa.eu/pl/news/estonia-ai-leap-expands-vocational-education
- USPTO MPEP § 2575, kohustust ei ole, meeldetuletus armuaegas: https://www.uspto.gov/web/offices/pac/mpep/s2575.html
- Patendi kohordi loendus, teisene: https://www.ipiry.com/guides/do-patents-expire
- Patendi tähtajani jõudmise loendus, teisene: https://patentlyo.com/tag/patent-term
- USPTO Official Gazette, aegunud patentide nimekirjad: https://patentsgazette.uspto.gov/week27/OG/TOC.htm
- Let's Encrypt, teenus lõppes 04.06.2025, aadressid kustutati: https://letsencrypt.org/2025/06/26/expiration-notification-service-has-ended.html
- GitGuardian, State of Secrets Sprawl 2026 aruande leht: https://www.gitguardian.com/state-of-secrets-sprawl-report-2026
- Eesti Interneti Sihtasutus, .ee aegumise ja teavitamise selgitus: https://eis-dup.voog.com/eif/news-archive/how-can-you-prevent-your-ee-domain-from-being-unexpectedly-deleted-and-auctioned
- Eesti Loto üldreeglid, aeguv võit nimetatud, Lisa rida leidmata: https://eestiloto.zendesk.com/hc/et-ee/articles/20880162886685-Eesti-Loto-numbrilotode-ehk-klassikaliste-loteriide-%C3%BCldreeglid
