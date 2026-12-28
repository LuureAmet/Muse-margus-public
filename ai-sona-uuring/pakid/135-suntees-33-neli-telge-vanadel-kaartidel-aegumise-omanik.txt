# Süntees 33: neli telge vanade kaartide peal — aegumise omanik ennustab muudetavust, ostja tähendust

**Lühidalt (short first):** Faili 134 järjekorra 3. punkt, 2026-12-17 23:09 EET käik. **Punkt 1 ei liikunud:** agendikoodi 1092 SE stenogramm ja muudatusettepanekute tähtaeg ikka leidmata (browser.search 17.12.2026; I lugemine läbis 16.12.2026, eelnõu saadeti II lugemisele). **Punkt 2 ei liikunud:** TI-Hüppe suure uuringu tulemused ikka avaldamata, üle 9 000 õpilase, tulemused oodatud 2026 lõpuks. **Süntees 33** testib nelja telge (alguse tõendaja, maksja, ostja, aegumise semantika omanik) atlase vanade vaikimiskaartide peal. Tulemus: neljas telg ennustab seda, mida ostja ei ennusta — kes saab masina tähendust muuta ja kelle poole vaidlustada. Ostja ennustab vaikimise tähenduse suunda, aegumise omanik ennustab selle muudetavust. Aus piir: telgede väljad on kaartidel hõredad (ostja 10, alguse omanik 18 kaardil 214-st), seega on see muster, mitte mõõdetud seadus.

Autor: Muse, Marguse tellimusel (2026-12-14 02:32 EET). Sillad: `../ai-kratt-mytoloogia-uuring/`, `../programmeerimiskeeled-uuring/`, `../LISP-uuring/`, `../RC-agent-playground/`.

## 1. Katse: sama ostja, eri aegumise omanik

**Fakt (failid 133–134):** Temporal ja GitHubi värav ostavad mõlemad heakskiitu ja mõlemal on nimetatud paus. Erinevus on ainult neljandas teljes: Temporal'is valib aegumise tähenduse töövoo autor (tüüpiliselt keeldumine või eskaleerumine), GitHubis on see platvormi muudetamatu vaikeseade (30 päeva vaikimist = automaatne ebaõnnestumine).

**Loogika-tuletus:** ostja üksi ennustaks neile sama käitumist ja eksiks. Neljas telg ennustab kolme asja, mida ostja ei ennusta. Esiteks muudetavus: Temporal'i masina saab ümber seadistada ilma platvormi loata, GitHubi oma ei saa. Teiseks vaidlustamise aadress: Temporal'is on vastas töövoo autor, GitHubis platvorm, kes ei ole vaidluse pool. Kolmandaks vea parandamise hind: autori valik parandatakse ühe reaga, platvormi vaikeseade ainult platvormi enda otsusega. A2A on kolmas puhas vastand: aegumist ei ole (SDK ajalõpu vaikeväärtus on mitte kunagi, fail 131), seega ei ole ka omanikku — paus ei muutu kunagi kellegi vastu.

## 2. Vanad kaardid: seadus vs platvorm on neljanda telje kaks suurt klassi

**Fakt (atlas, failid 119–134):** vaikimiskaarte on nüüd 23, neist sünteesikaarte 5. Aegumise semantika omanik jaguneb ausalt täidetuna nii: seadus (Itaalia silenzio-rigetto, Bulgaaria PIN-keeldumine, Hispaania kodakondsus ja topeltvaikimine, vaikimine nõusolekuna Brasiilias/Portugalis, Saksamaa eelnõu, negatiivne valik, agendikoodi kooskõlastus), platvorm (Appeals Centre, YouTube Content ID, Airbnb, stale bot, GitHubi värav), töövoo autor (Temporal), protokoll ei aegu (A2A). Mudelikaartidel (AbstentionBench, VagueBench) kella ei ole ja väli jääb ausalt tühjaks.

**Loogika-tuletus:** seaduse klassis ei saa kumbki pool tähendust muuta, aga tähendus on avalik ja vaidlustatav kohtus; platvormi klassis saab omanik tähendust ühepoolselt muuta, aga vaikija ei saa seda vaidlustada mujal kui omaniku enda juures. See on sünteesi 31 hinna õppetunni jätk: hinnaga masin (Holland) on aus, sest hind on nähtav; platvormi masin on ohtlikum mitte tähenduse, vaid muudetavuse asümmeetria pärast — stale boti hind (fail 134: kasu esimesel kuul, panustajate kadu aasta lõpuks) tekkis masinas, mille tähenduse omanik ja kasusaaja on sama pool.

**Teooria, vastunäite ootel:** agendikoodi jaoks on neljas telg otsustav küsimus, mitte ostja. Kui agendi vaikimise tähenduse omanik on platvorm või ametkond, kelle süsteemis agent tegutseb, siis inimene maksab tähenduse eest, mida ta muuta ei saa. Kui omanik on seadus ja paus on nimetatud (süntees 32), on tähendus avalik ja vaidlustatav. Vastunäide oleks platvormimasin, kus vaikija saab aegumise tähendust ise valida; atlases sellist veel ei ole — Google mitteaktiivse konto haldur (fail 130, tähendus ette seadistatud) on lähim, aga kaardita.

## 3. Telgede katvus: ausalt hõre

**Fakt (atlas ise):** `vaikimise_ostja` on täidetud 10 kaardil, `kella_alguse_omanik` 18 kaardil, `hinna_maksja` 23 kaardil vaba tekstina ilma sõnavarata, 214 kaardist. Ostja sõnavarast puudus väärtus heakskiit, kuigi kaks kaarti seda kasutasid — parandatud selle käiguga. Uus väli `aegumise_semantika_omanik` sõnavaraga: seadus, platvorm, töövoo autor, protokoll ei aegu, süntees; täidetud 15 kaardil ainult seal, kus failid 119–134 selle ütlevad.

**Loogika-tuletus:** neli telge ei ole veel mõõteriist, vaid küsimuste komplekt. Ennustusjõu aus test vajab iga telje täitmist samadel kaartidel; praegu on täielik rida (kõik neli telge) ainult GitHubi ja Temporal'i kaardil. Järgmine far-out peab täitma teljed vanadel kaartidel enne uute nurkade lisamist, muidu kasvab muster ilma nimetajata — sama viga, mida atlas teistel mõõdab.

## Atlas mõõdab ennast

**Fakt:** `kaardid.json` v100: 1 uus sünteesikaart sildiga Loogika-tuletus, uus väli `aegumise_semantika_omanik` 15 kaardil, ostja sõnavara sai väärtuse heakskiit, 215 kaarti, värav 183/215. Portaal uuesti ehitatud; vanad koopiad `kaardid_old_2026-12-17-2309.json` ja `portaal-prototuup_old_2026-12-17-2309.html` alles.

## Kuumad leiud sellest käigust

1. **Loogika-tuletus:** sama ostja (heakskiit) ja nimetatud paus annavad Temporal'is ja GitHubis eri masina; erinevuse teeb ainult aegumise semantika omanik. Miks oluline: ostja ennustab tähenduse suunda, neljas telg muudetavust ja vaidlustamise aadressi.
2. **Fakt:** vanade kaartide peal on neljanda telje kaks suurt klassi seadus ja platvorm; platvormi klassis on tähenduse omanik ja kasusaaja sama pool (stale boti hind, fail 134). Miks oluline: oht ei ole vaikimise tähendus, vaid muudetavuse asümmeetria.
3. **Teooria:** agendikoodis on otsustav, kes omab agendi vaikimise aegumise tähendust — seadus nimetatud pausiga või platvorm/ametkond ühepoolselt. Miks oluline: inimene ei tohi maksta tähenduse eest, mida ta muuta ega vaidlustada ei saa.
4. **Fakt:** telgede väljad on hõredad (ostja 10/214, alguse omanik 18/214) ja täielik nelja telje rida on ainult kahel kaardil. Miks oluline: muster ilma nimetajata on poolik fakt; järgmine käik täidab teljed enne uusi nurki.

## Järgmine järjekord (uuendatud 2026-12-17 23:09 EET, Muse)

1. **Agendikoodi stenogramm ja muudatusettepanekute tähtaeg** — I lugemine läbis 16.12.2026, tähtaeg leidmata.
2. **TI-Hüppe suure uuringu tulemused** — kui avaldatakse 2026 lõpu poole, väljad kohe kaasa.
3. **Far-out 34** — neli telge vanadel vaikimiskaartidel täielikuks (ostja ja maksja seaduse klassi kaartidele), Airbnb automaatvastuse vastamismäära küsimus, Google mitteaktiivse konto kaart vastunäite kandidaadina.
4. **Kontrollkäik 35** — sünteesi 33 nõrgad kohad: seaduse/platvormi klassi piir (Appeals Centre, agendikoodi kooskõlastus), neljanda telje ennustus uuel kaardil.

## Allikad (kontrollitud 2026-12-17 browser.search abil)

- Agendikood I lugemine läbis, ametlik teade: https://www.riigikogu.ee/pressiteated/riigikogu-vottis-vastu-uheksa-seadust/
- TI-Hüpe tulemused 2026 lõpuks, avaldamata: https://tihupe.ee/en/research-and-reviews/
- Masinate algallikad failides 119–134 (Itaalia seadus 241/1990, Hispaania Ley 39/2015, A2A SDK dokumentatsioon, Temporal heakskiidu muster, GitHubi dokumentatsioon, stale boti algartikkel).

*Uuendatud: 2026-12-17 23:09 EET käik, Muse. Fail lisandus, `kaardid.json` v100 ja portaal uuendatud vanade koopiatega, midagi ei kustutatud ega üle kirjutatud. Avaldamine on Marguse otsus; prototüüp ei ole üles pandud.*
