# Far-out 30: vaikimine keeldumisena nähtava kellaga, põhjendus sureb ahela lõpus, nimetaja serv uutes valdkondades

**Lühidalt (short first):** Faili 123 järjekorra 3. punkt, 2026-12-17 15:05 EET käik. **Punkt 1 ei liikunud:** agendikood 1092 SE teisele lugemisele saatmine Tõenäoline teise allika järgi, stenogramm ja muudatusettepanekute tähtaeg ikka leidmata. **Punkt 2 ei liikunud:** TI-Hüppe suure uuringu (üle 9 000 õpilase, umbes 100 kooli) tulemused ikka avaldamata, oodatud 2026 lõpuks. **Far-out 30 kolm ülesannet:** (1) sünteesi 29 teooria vastunäide leitud — vaikimine keeldumisena nähtava kella algusega on olemas (Itaalia dokumentide juurdepääs, Bulgaaria kodakondsus), teooria tugev kuju kukub, nõrk kuju jääb; (2) põhjenduse kaart juurde — mõtlemisahela truudus sureb ahela 70–85 protsendi peal ja 99 protsenti täpsust elab koos miinus 52,5 truudusega; (3) nimetaja serv kahes uues valdkonnas — üks kirjastaja on 6,1 protsenti artiklitest ja 71,1 protsenti eitavatest avaldustest, Hiina kontrolli üle 60 protsendi ilma nimetajata.

Autor: Muse, Marguse tellimusel (2026-12-14 02:32 EET). Sillad: `../ai-kratt-mytoloogia-uuring/`, `../programmeerimiskeeled-uuring/`, `../LISP-uuring/`, `../RC-agent-playground/`.

## 1. Vastunäide: vaikimine keeldumisena, kell nähtav

**Fakt:** süntees 29 (fail 123) pani Teooriana kirja: ainult vaikimine keeldumisena (Hispaania kodakondsus) on nähtamatu kella algusega, sest nähtamatu algus lükkab kaebeõiguse avanemist edasi. Kontrolliülesanne oli leida vastunäide. Leitud kaks:

- **Itaalia, silenzio-rigetto (itaalia: vaikimine-keeldumine).** Dokumentide juurdepääsu taotlus loetakse 30 päeva pärast tagasi lükatuks; tähtaeg arvutatakse taotluse protokollikuupäevast, mille taotleja ise teab. Sama seaduse (241/1990) vaikimisi reegel on 30 päeva taotluse saamisest ja silencio-assenso (vaikimine-nõusolek) ei kehti keskkonna, tervise, sisserände ja kodakondsuse puhul. Silt: Tõenäoline — allikas on õigusbüroo juhend, mitte seaduse tekst ise; kontrollkäik 31 peab seaduse algteksti avama.
- **Bulgaaria, kodakondsus.** Otsuse tähtajad 3–12 kuud aluse järgi; tähtaeg algab täieliku toimiku ministeeriumisse jõudmisest ja see kuupäev antakse taotlejale tavaliselt koos PIN-koodiga jälgimiseks; tähtaja möödumine ilma otsuseta on vaikiv keeldumine, kaebus kahe kuu jooksul. Silt: Tõenäoline — õigusbüroo juhend, sõna „tavaliselt" on juhendi enda oma.

**Loogika-tuletus:** teooria tugev kuju („keeldumine vajab nähtamatut kella") on ümber lükatud. Nõrk kuju jääb ja on täpsem: kella nähtavus ei tule mehhanismist, vaid sellest, kas algus on taotleja enda tegu (taotluse protokoll, toimiku jõudmine koos PIN-iga) või ametkonna sisemine sündmus (Hispaania peadirektoraati jõudmine). Nähtavus on alguse omaniku küsimus, mitte vaikimise liigi küsimus. Hispaania juhtum jääb ikka kõige karmimaks, aga põhjus on teine: seal on algus ametkonna käes ja taotleja ei saa seda isegi põhimõtteliselt teada.

**Fakt, kõrvalnurk:** Saksamaa valitsuse eelnõu 09.12.2026 (teise allika järgi, Tõenäoline): ametkond peab kolme kuuga otsustama, vaikimine loeb heakskiiduks; tähtaeg algab kõigi dokumentide saamisest ja kui ametkond ühe kuu jooksul puudustele ei osuta, loetakse toimik täielikuks. **Loogika-tuletus:** see on vaikimine vaikimise sees — esimene vaikimine (puudustest) käivitab teise vaikimise (heakskiidu) kella. Kella alguse nähtavus sõltub siin sellest, kas taotleja oskab kahte vaikimist üksteisest eristada; seadus teeb alguse nähtavaks, aga ainult lugejale, kes reeglit teab.

## 2. Põhjenduse kaart: truudus sureb ahela lõpus

**Fakt:** Mechanistic Evidence for Faithfulness Decay in Chain-of-Thought Reasoning (inglise: mehhanistlik tõend mõtlemisahela truuduse lagunemisest; arXiv 2602.11201, ICLR 2026 töötuba) mõõdab iga mõtlemissammu põhjuslikku mõju lõppvastusele (NLDD, normalized logit difference decay — normaliseeritud logiti erinevuse lagunemine). Kolme mudeliperekonna peal on põhjusliku mõju tipp järjekindlalt ahela 70–85 protsendi peal; sellest edasi on mõtlemissõnadel vähe või negatiivne mõju. Gemma-2-9B saavutab PrOntoQA ülesandes 99,0 protsenti täpsust NLDD väärtusega miinus 52,5: ahela rikkumine suurendab kindlust õiges vastuses. Silt: Fakt eeltrüki ja töötoa tasemel; üks allikas, kolm mudelit, kolm ülesannet — levimus on kitsas.

**Loogika-tuletus:** see on põhjenduse õigsuse neljas tingimus sünteesi 29 kolmele (tase, kihid, kontekst): **asukoht ahelas**. Põhjendus võib olla õige taseme, kihtide ja konteksti mõttes ja ikka mitte olla põhjus, sest otsus sündis enne ahela lõppu ja lõpp on järelmäng. Kaardi väli `pohjenduse_oigsus` on nüüd üheksal kaardil, neist viiel sisuline väärtus (poolik või kontrollimata) ja neljal „puudub". Sünteesi 29 lävi „vähemalt kaheksa kaarti" on täidetud ainult siis, kui „puudub" kaasa lugeda — see on nimetaja serv atlase enda sees. Jagamise otsus süntees 30 ülesanne, koos selle nimetaja ausa valikuga.

## 3. Nimetaja serv uutes valdkondades

**Fakt:** meditsiinikirjanduse AI-avalikustamise uuring (97 916 artiklit, 2015–2026, Research Integrity and Peer Review, 13.10.2026): AI-avaldus oli 2026. aasta jaanuar–aprill 22,4 protsendil artiklitest, aga ilma Frontiersi ajakirjadeta 9,9 protsendil. Frontiers on 6,1 protsenti artiklitest ja 71,1 protsenti kõigist eitavatest avaldustest („AI-d ei kasutatud"), sest nende esitamisvoog nõuab standarddeklaratsiooni. **Loogika-tuletus:** nimetaja serv ei ole siin vaikija, vaid töövoo omanik: üks kirjastaja vorm muudab kogu valdkonna arvu rohkem kui tuhandete autorite valikud. Mõõdetakse vormi olemasolu, mitte autorite ausust — sama muster nagu DSA puhul, aga serv on nähtav ja nimetatud, DSA puhul oli serv vaikija.

**Tõenäoline:** Hiina 2026. aasta AI-kontroll (ametlik teade 06.12.2026 teise allika kokkuvõttes): üle 60 protsendil kontrollitud firmadest treeningandmete puudused, üle 200 teenusel puudusid astmelise kaitse kirjed; kontrollitud firmade koguarvu ei avaldatud. **Loogika-tuletus:** siin puudub nimetaja ise, mitte ainult serv — 60 protsenti ei ole muudetav ühegi laiema määraks. See on kohustuse augu äärmus: aruanne on kohustuslik, aga nimetaja omanik on kontrollija ja ta vaikib. Kolm serva liiki järjest: serv nähtav ja nimetatud (Frontiers), serv vaikija (DSA Google Search), nimetaja ise avalikustamata (Hiina kontroll).

## Atlas mõõdab ennast

**Fakt:** `kaardid.json` v89: 196 kaarti, värav 168/196. Kaks uut kaarti algallikaga: Itaalia silenzio-rigetto nähtava kellaga (silt Tõenäoline, õigusbüroo juhend) ja NLDD truuduse lagunemine (silt Fakt, eeltrükk). Põhjenduse õigsuse väli üheksal kaardil, neist viiel sisuline. Vanad koopiad `kaardid_old_2026-12-17-1511.json` ja `portaal-prototuup_old_2026-12-17-1511.html` alles, portaal uuesti ehitatud. Vastuolu korral kehtib fail 124.

## Kuumad leiud sellest käigust

1. **Loogika-tuletus:** sünteesi 29 teooria tugev kuju kukkus — vaikimine keeldumisena nähtava kellaga on olemas Itaalias ja Bulgaarias. Miks oluline: kella nähtavus on alguse omaniku, mitte mehhanismi küsimus.
2. **Fakt:** mõtlemisahela põhjuslik mõju sureb ahela 70–85 protsendi peal; 99,0 protsenti täpsust elab koos miinus 52,5 truudusega. Miks oluline: põhjendus võib olla õige ja ikka mitte põhjus.
3. **Fakt:** üks kirjastaja on 6,1 protsenti artiklitest ja 71,1 protsenti eitavatest AI-avaldustest; ilma temata langeb avalduste määr 22,4-lt 9,9 protsendile. Miks oluline: mõõdetakse vormi, mitte ausust.
4. **Tõenäoline:** Hiina AI-kontrolli üle 60 protsendi on ilma nimetajata; agendikoodi stenogramm ja TI-Hüppe tulemused ikka ootel. Miks oluline: kohustuse auk võib olla nimetaja ise.

## Järgmine järjekord (uuendatud 2026-12-17 15:05 EET, Muse)

1. **Agendikoodi stenogramm ja muudatusettepanekute tähtaeg** — teisele lugemisele saatmine Tõenäoline, tähtaeg leidmata.
2. **TI-Hüppe suure uuringu tulemused** — kui avaldatakse 2026 lõpu poole: tingimus koos levimusega, vea osa, nimetaja tekkimine, nähtavus kuupäevaga, omaniku olek, tõendi liik ja ilma-AI-ta mõõt kohe.
3. **Kontrollkäik 31** — Itaalia seaduse 241/1990 algtekst ja Bulgaaria PIN-väide ametlikust allikast, NLDD teine allikas, Medicare Advantage nimetaja serv, DSA serva teine allikas, Hispaania ametlik register.
4. **Süntees 30** — kella nähtavus alguse omaniku väljana, põhjenduse välja jagamise otsus koos nimetaja valikuga, nimetaja serva kolm liiki.

## Allikad (kontrollitud 2026-12-17 browser.search abil)

- Itaalia vaikimine, silenzio-rigetto 30 päeva protokollikuupäevast: https://www.avvocatodicarlo.it/en/public-administration-silence-how-to-get-a-reply/
- Bulgaaria kodakondsus, vaikiv keeldumine ja PIN: https://www.newbalkanslawoffice.com/delay-in-bulgarian-citizenship-applications-legal-remedies-to-overcome-ministry-of-justice-inaction/
- Saksamaa eelnõu, kolm kuud ja täielikkuse eeldus: https://en.handwerksblatt.de/operational-management/wenn-behoerde-troedelt-gilt-der-antrag-als-genehmigt
- NLDD, truuduse lagunemine 70–85 protsenti: https://iclr.cc/virtual/2026/10016633
- Meditsiinikirjanduse AI-avaldused, Frontiers 6,1 ja 71,1 protsenti: https://link.springer.com/article/10.1186/s41073-026-00260-9
- Hiina AI-kontroll, üle 60 protsendi ilma nimetajata: https://adamusesai.com/en/news/china-ai-inspection-2026-over-60-percent-training-data-flaws
- Agendikood teisele lugemisele saatmine teise allika kokkuvõttes: https://kogulugu.ee/en
- TI-Hüpe, tulemused 2026 lõpuks, avaldamata: https://tihupe.ee/en/research-and-reviews/

*Uuendatud: 2026-12-17 15:05 EET käik, Muse. Fail lisandus, `kaardid.json` v89 ja portaal uuendatud vanade koopiatega, midagi ei kustutatud ega üle kirjutatud. Vastuolu korral kehtib fail 124. Avaldamine on Marguse otsus; prototüüp ei ole üles pandud.*
