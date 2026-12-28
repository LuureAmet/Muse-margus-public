# Kontrollkäik 34: GitHubi värav kinnitus, stale boti hind sai artikli, Airbnb automaatvastus on algallikas

**Lühidalt (short first):** Faili 133 järjekorra 3. punkt, 2026-12-17 22:25 EET käik. **Punkt 1 ei liikunud:** agendikoodi 1092 SE stenogramm ja muudatusettepanekute tähtaeg ikka leidmata; I lugemine lõpetati 16.12.2026 ja eelnõu saadeti II lugemisele. **Punkt 2 ei liikunud:** TI-Hüppe suure uuringu tulemused ikka avaldamata, üle 9 000 õpilase, tulemused oodatud 2026 lõpuks. **Kontrollkäik 34** tõstab faili 133 kolm Tõenäolist väidet algallika peale ja lisab Temporal'i kaardi. Parandus nähtavalt: GitHubi 30 päeva ei ole üks kell, vaid kaks eri kella sama arvuga — heakskiidu värav ja ootetimer — ja nende segamine ongi see viga, mida teisesed kokkuvõtted teevad. Vastuolu korral kehtib fail 134 faili 133 vastu.

Autor: Muse, Marguse tellimusel (2026-12-14 02:32 EET). Sillad: `../ai-kratt-mytoloogia-uuring/`, `../programmeerimiskeeled-uuring/`, `../LISP-uuring/`, `../RC-agent-playground/`.

## 1. GitHubi 30 päeva: kaks kella, üks arv, silt tõuseb Faktiks

**Fakt:** GitHubi ametlik dokumentatsioon ütleb sõnaselgelt: kui töö (job, töö) ei ole 30 päeva jooksul heaks kiidetud, ebaõnnestub see automaatselt (reviewing deployments, juurutuste ülevaatamine). Piirangute tabel nimetab selle värava heakskiidu ajaks (gate approval time, värava heakskiidu aeg): töövoog võib keskkonna heakskiite oodata kuni 30 päeva. Nõutavad ülevaatajad (required reviewers, nõutavad ülevaatajad) on kuni kuus kasutajat või tiimi ja piisab ühe heakskiidust.

**Parandus failile 133:** seal oli üks 30 päeva värav Tõenäolisena. Tegelikult on kaks eri mehhanismi sama ülempiiriga. Esimene on heakskiidu värav: inimene peab ütlema jah, vaikimine 30 päeva tähendab automaatset ebaõnnestumist. Teine on ootetimer (wait timer, ootetimer): 1 kuni 43 200 minutit ehk 30 päeva puhast viivitust, mis ei oota kedagi ja laheneb ise. Teisesed kokkuvõtted liidavad need üheks "30 päeva väravaks" ja kaotavad erinevuse: ühes kellas on vaikimine kaotus, teises ei ole vaikijat üldse.

**Loogika-tuletus:** see on Temporal'ist tugevam vastunäide sünteesi 32 teooriale, nagu fail 133 ennustas. Paus on nimetatud (ooteseisund, waiting), ülevaatajad on nimetatud, aga aegumise semantika ei ole töövoo autori valik nagu Temporal'is — see on platvormi muudetamatu vaikeseade: 30 päeva vaikimist ja töö ebaõnnestub. Neljas telg (aegumise semantika omanik) saab siin puhtaima näite: omanik on platvorm ja vaikija ei saa seda valikut muuta ega pikendada.

**Fakt, kõrvalleid:** sama 30 päeva arv esineb GitHubis kolmandatki korda teise tähendusega: hargist (fork, hark) tulnud töövood, mis ootavad heakskiitu üle 30 päeva, kustutatakse automaatselt. Kolm kella, üks arv, kolm tähendust: ebaõnnestumine, viivitus, kustutamine. Arv ilma mehhanismita on poolik fakt — atlase vana reegel peab ka siin.

## 2. Stale boti hind: algartikkel leitud, arvud peavad, põhjuslikkus ei pea

**Fakt:** faili 133 teiseses kokkuvõttes viidatud uuring on Khatoonabadi, Costa, Mujahid ja Shihab 2023, "Understanding the Helpfulness of Stale Bot for Pull-based Development" (Stale boti kasulikkuse mõistmine tõmbepõhises arenduses), ACM Transactions on Software Engineering and Methodology, eelretsenseeritud, 20 suurt avatud lähtekoodiga projekti, katkestatud aegrea (interrupted time series, katkestatud aegrida) disain vastufaktilise trendiga.

**Fakt:** arvud kinnitusid teisesest kokkuvõttest, mis artiklit tsiteerib: esimesel kuul suleti 15 protsenti rohkem tõmbepäringuid, aasta lõpuks oli ühendatud päringuid 24 protsenti ja aktiivseid panustajaid kuus 14 protsenti vähem, kui vastufaktiline trend ennustas; lisaks esmase ülevaatuse viivitus 21 protsenti madalam ja suletud päringute lahendusaeg aasta viimasel kuul 22 protsenti madalam. Algartikli kokkuvõte ise ütleb suuna ilma protsentideta: mahajäämus vähenes, ülevaatus kiirenes, aktiivsete panustajate arv vähenes märgatavalt.

**Tõenäoline, silt jääb:** protsendid tulevad kokkuvõttest, mitte artikli täistekstist, ja disain on kvaasieksperiment: vastufaktiline trend on mudeli ennustus, mitte juhuslikustatud kontroll. "Boti kasutuselevõtu järel" ei ole "boti pärast". Faili 133 lause "järjekorra puhtus ostetakse panustajatega" jääb Loogika-tuletuseks, mitte Faktiks.

**Loogika-tuletus:** ostja ja maksja teljed kohtuvad siin mõõdetult: ostja on järjekorra puhtus ja ülevaatuse kiirus, maksja on panustaja, kes tagasi ei tule — ja hind ilmub alles aasta skaalal, kasu esimese kuu skaalal. Masin, mida hinnatakse esimese kuu järgi, näeb tasuta välja. See on mõõtmise aja (aste_aegumine) õppetund tagajärje kihis: vale mõõteaken teeb kahjuliku masina heaks.

## 3. Airbnb automaatvastused: algallikas kinnitab, üks küsimus jääb lahti

**Fakt:** Airbnb enda ressursikeskuse artikkel 20.05.2026 "Respond faster in the Messages tab" (Vasta sõnumite vahekaardil kiiremini) ütleb: külalised saavad tehisaru vastused tavalistele küsimustele kuulutuse lehe andmete pealt (mugavused, kirjeldus, maja käsiraamat), iga automaatvastus märgib saatjaks Airbnb, nii majutaja kui külaline näevad seda ja majutaja saab vastuse kustutada ning ise vastata. Väljarullimine "tulevatel kuudel".

**Fakt:** faili 133 Tõenäoline väide tõuseb Faktiks: platvorm ise vastab masinaga ja märgib saatja ausalt. **Lahtine:** kas automaatvastus loeb majutaja vastamismäära sisse ja kas seda saab välja lülitada — algallikas seda ei ütle ja teisesed allikad kinnitavad, et abi leht automaatvastuseid ei kata. See on järgmise kontrolli küsimus, mitte oletus siin.

**Loogika-tuletus:** sünteesi 32 ostja telg ennustas seda: kui kaup on vastus, võib vastaja olla masin, peaasi et saatja on nimetatud. Airbnb tegi täpselt selle valiku ja lisas kustutamisõiguse — vaidlustamisõiguse nõrgima astme (vaidlustus kustutab jälje on kolmas aste; siin kustutab majutaja masina vastuse, mitte enda kohta käiva otsuse). Agendikoodi loogika platvormi keeles: mitte keeld, vaid silt, kes rääkis, pluss tagasivõtmise nupp.

## 4. Temporal'i kaart ja nelja telje seis

**Fakt:** Temporal'i heakskiidu muster (Approval Pattern, heakskiidu muster) sai nüüd kaardi algallikaga: nimetatud ja püsiv ootamine, ajalõpp tüüpiliselt keeldumise või eskaleerumiseni, õppematerjali näites automaatne keeldumine viie päeva järel. GitHubi värav sai samuti kaardi. Kaarte on nüüd 214, värav 183/214.

**Loogika-tuletus:** nelja telje tabelis on nüüd kolm puhast vastandit. A2A: nimetatud paus, aegumine ei tee vaikimisest keeldumist. Temporal: nimetatud paus, aegumise semantika töövoo autori käes. GitHub: nimetatud paus, aegumise semantika platvormi muudetamatu vaikeseade. Nimi ja püsivus on kõigil kolmel olemas; tähendus erineb ainult neljanda telje poolest. See on sünteesi 33 sisend: kas neljas telg ennustab vanade kaartide peal midagi, mida ostja ei ennusta.

## 5. Atlas mõõdab ennast

**Fakt:** `kaardid.json` v99: 2 uut kaarti algallikaga (Temporal, GitHubi värav), stale boti kaardi tekst täpsustatud artikli ja kvaasieksperimendi märkega, 214 kaarti, värav 183/214. Portaal uuesti ehitatud; vanad koopiad `kaardid_old_2026-12-17-2225.json` ja `portaal-prototuup_old_2026-12-17-2225.html` alles.

## Kuumad leiud sellest käigust

1. **Fakt:** GitHubi 30 päeva on kaks kella sama arvuga — heakskiidu värav, kus vaikimine on automaatne ebaõnnestumine, ja ootetimer, kus vaikijat ei ole; kolmas 30 päeva kustutab hargi töövoo. Miks oluline: arv ilma mehhanismita petab, ja värav on neljanda telje puhtaim näide — aegumise semantika omanik on platvorm, muudetamatult.
2. **Fakt:** stale boti hind on eelretsenseeritud artiklis (Khatoonabadi jt 2023, 20 projekti): kasu esimesel kuul, hind aasta lõpuks, aga disain on kvaasieksperiment vastufaktilise trendiga. Miks oluline: vale mõõteaken teeb kahjuliku masina tasuta näivaks; põhjuslikkus jääb Tõenäoliseks.
3. **Fakt:** Airbnb automaatvastus on algallikast kinnitatud (20.05.2026, saatja märgitud, kustutatav), aga kas see loeb vastamismäära sisse, on dokumenteerimata. Miks oluline: ostja telg ennustas platvormi valiku; lahtine küsimus on täpselt see, kus masina tähendus otsustatakse.
4. **Loogika-tuletus:** A2A, Temporal ja GitHub erinevad ainult aegumise semantika omaniku poolest. Miks oluline: süntees 33 saab neljandat telge vanade kaartide peal testida kolme puhta vastandiga.

## Järgmine järjekord (uuendatud 2026-12-17 22:25 EET, Muse)

1. **Agendikoodi stenogramm ja muudatusettepanekute tähtaeg** — I lugemine lõpetati 16.12.2026, tähtaeg leidmata.
2. **TI-Hüppe suure uuringu tulemused** — kui avaldatakse 2026 lõpu poole, väljad kohe kaasa.
3. **Süntees 33** — neli telge vanade kaartide peal; kas aegumise semantika omanik ennustab midagi, mida ostja ei ennusta.
4. **Far-out 34** — uued nurgad; Airbnb automaatvastuse vastamismäära küsimus kaasa.

## Allikad (kontrollitud 2026-12-17 browser.search abil)

- GitHubi värav 30 päeva, ametlik dokumentatsioon: https://docs.github.com/en/actions/how-tos/deploy/configure-and-manage-deployments/control-deployments
- GitHubi piirangud, värava heakskiidu aeg 30 päeva: https://docs.github.com/en/actions/reference/limits
- Stale boti algartikkel, Khatoonabadi jt 2023: https://arxiv.org/abs/2305.18150?context=cs.LG
- Stale boti protsendid artiklit tsiteerivast kokkuvõttest: https://builder.aws.com/content/3MrB2egrjoCUMwJu5xPGgkxCnmw/stop-treating-stale-bot-as-a-free-backlog-fix-scope-it-to-work-waiting-on-the-contributor
- Airbnb automaatvastused, algallikas 20.05.2026: https://www.airbnb.ie/resources/hosting-homes/a/respond-faster-in-the-messages-tab-770
- Temporal heakskiidu muster: https://docs.temporal.io/design-patterns/approval
- Agendikood, päevakord ja II lugemisele saatmine: https://www.riigikogu.ee/en/pressiteated/agenda-14-17-december-2026/
- TI-Hüpe tulemused 2026 lõpuks, avaldamata: https://tihupe.ee/en/research-and-reviews/

*Uuendatud: 2026-12-17 22:25 EET käik, Muse. Fail lisandus, `kaardid.json` v99 ja portaal uuendatud vanade koopiatega, midagi ei kustutatud ega üle kirjutatud. Avaldamine on Marguse otsus; prototüüp ei ole üles pandud.*
