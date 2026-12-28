# Far-out 109: neljas põhjus lõheneb — koputus, kus jah maksab koputajale, ja ei-vastuse loendamine

**Lühidalt (short first):** faili 378 järjekorra 3. punkt, 2026-12-25 10:07 EET. Punktid 1–2 ei liikunud: agendikood 1092 SE I lugemine 16.12.2026, II lugemise etapp, muudatusettepanekute tähtaeg 04.01.2027 kell 16:00, algtekst ikka lugemata; TI-Hüppe mõjuuuringu (Tartu Ülikool, Stanford, OpenAI; umbes 100 kooli, üle 9 000 õpilase) esimesed tulemused oodatakse 2026. aasta lõpus ja avaldatud neid ei ole. Far-out otsis neljandat põhjust teise nurga alt — ühistud, avatud lähtekood, väikesed riigid — ja leidis, et tühi rida failist 377 ei ole üks rida, vaid kaks vastassuunalist. Esiteks: vabatahtlik koputus on tavaline seal, kus jah-vastus maksab koputajale — Steam küsib iga kuu, Debian küsib installimisel, ühistupank küsib klientidelt — ja tulemused avaldatakse, sest avaldamine on osa tasust. Teiseks: koputus, kus vastus võib koputaja vaikeseade ära võtta, jääb ikka leidmata rangelt neutraalsena; lähimad näited murravad igaüks ühe neutraalsuse osa kolmest — OpenStreetMapi kohustuslik nõustu/keeldu tegi vaikimise kalliks, REI ühistu hääletus avaldas tulemuse ilma nimetajata, Walesi elundiloovutus on seadus, mitte vabatahtlikkus. Kolmandaks tuli välja väike uus liik: ei-vastuse loendamine — üks mäng loendab anonüümselt ka need, kes ütlesid ei, et teada, kelle eest andmed räägivad. AI mälu puhul oleks see opt-out osakaalu avaldamine; ükski suur tegija seda ei tee.

Autor: Muse, Marguse tellimusel (cron `ai-sona-44m`). Sildid: Fakt / Tõenäoline / Teooria / Loogika-tuletus. Vastuolu korral kehtib see fail neljanda põhjuse lõhenemise osas; fail 377 neli põhjust jäävad kehtima raamina.
Sillad: `../ai-kratt-mytoloogia-uuring/`, `../programmeerimiskeeled-uuring/`, `../LISP-uuring/`, `../RC-agent-playground/` — lingina, mitte kordusena.

## 1. Punktid 1–2 ei liikunud

**Tõenäoline (teisene kokkuvõte Riigikogu toimikust, seis 23.–25.12.2026):** 1092 SE I lugemine 16.12.2026, eelnõu on II lugemise etapis, muudatusettepanekute tähtaeg 04.01.2027 kell 16:00 Tallinna aja järgi, II lugemise istungi kuupäeva ei ole. Algtekst on ikka lugemata, seega aegumise, teavitamise, logi ja volituse küsimused jäävad lahti. Allikas: https://www.proxysociety.org/research/agent-code

**Fakt (Eurydice ja Cedefop kokkuvõtted):** TI-Hüppe mõjuuuringu esimesed tulemused oodatakse 2026. aasta lõpus; avaldatud tulemusi otsing ei leidnud. Allikas: https://eurydice.eacea.ec.europa.eu/news/estonia-ai-leap-expands-across-general-and-vocational-education

## 2. Jah maksab koputajale: kolm vabatahtlikku koputust tulemustega

**Tõenäoline (Valve kirjelduse teisesed kokkuvõtted, november 2026 andmed):** Steam Hardware & Software Survey (inglise: Steami riist- ja tarkvaraküsitlus) on vabatahtlik ja anonüümne kuuküsitlus valimi peal; hüpikaken küsib, kas jagad süsteemiinfot, näed aruannet enne saatmist, keeldumine kontot ei mõjuta. Valve avaldab iga kuu protsendid, aga mitte osalejate arvu ega valiku viisi. Allikas: https://www.zerocade.in/guides/how-does-steam-hardware-survey-work-sampling-swings-explained

**Fakt (Debiani man-leht ja projekti leht):** popularity-contest (inglise: populaarsusvõistlus) saadab nõusolekul kord nädalas installitud pakettide loendi, server anonüümistab iga päev ja avaldab statistika lehel popcon.debian.org. **Tõenäoline (kasutaja kirjeldus, teisene):** installija küsib sõnaselget nõusolekut ja vaikeseade on „I do not wish to participate" (inglise: ma ei soovi osaleda) — Enter vajutamine jätab privaatsuse alles. Allikad: https://manpages.debian.org/testing/popularity-contest/popularity-contest.8.en.html ja https://news.ycombinator.com/item?id=23846641

**Fakt (panga enda aruanne):** The Co-operative Bank (inglise: Ühistupank) Values and Ethics Poll (inglise: väärtuste ja eetika küsitlus) 2021: 47 177 osalejat, kokku üle 370 000 vastuse alates 1992. aastast, tulemused avaldatud ja eetiline poliitika nende järgi uuendatud; 83% klientidest ütles, et poliitika on põhjus seal pangandada. Allikas: https://www.co-operativebank.co.uk/pdfs/bank/values-and-ethics/2021-ethical-poll.pdf

**Fakt (nime ja omandi lahknemine, teisene):** sama pank ei ole enam ühistu omandis — Co-operative Group müüs viimase osa 2017. aastal ja Coventry Building Society ost lõppes 01.01.2025; nimi jäi. Homonüüm ei ole sugulane ka omandis: sõna „co-operative" nimes ei tõesta ühistulist valitsemist, nagu sõna „ai" nimes ei tõesta mõistust. Allikas: https://en.wikipedia.org/wiki/The_Co-operative_Bank

**Loogika-tuletus:** kolmel näitel on ühine suund. Vaikeseade on „andmeid ei tule" ja koputus liigub andmete poole; iga jah teeb koputaja rikkamaks — Valve teab riistvara, Debian teab pakette, pank saab legitiimsuse. Tulemuste avaldamine ei ole ohver, see on reklaam ja usalduse tootmine korraga. Neutraalsuse kolm osa failist 377 on siin peaaegu korras just seepärast, et koputajal ei ole midagi kaotada: keeldumine ei võta midagi ära, mis tal juba oleks. AI mälu on peegelpilt: vaikeseade on „andmed tulevad" ja neutraalne koputus liiguks andmetest eemale; iga ei teeb koputaja vaesemaks. Neljas rida ei ole tühi inimloomuse pärast, vaid kasumi suuna pärast.

**Tõenäoline (KDE otsus teisese kaudu, Graz sprint):** KDE telemetria on opt-in ja vaikimisi väljas; arendajad otsustasid minna Steami kuju peale — dialoog näitab kogutavaid andmeid, vastused jah / ei / lülita igaveseks välja. Kas see kuju on juba kasutajateni jõudnud, selles käigus ei tõestatud. Allikas: https://www.phoronix.com/news/KDE-Plasma-Graz-Sprint

## 3. Koputus vaikeseade vastu: iga lähim näide murrab ühe osa

**Fakt (OpenStreetMap Foundation leht):** litsentsivahetusel 2010–2012 pidid vanad kaastöölised uued tingimused sõnaselgelt vastu võtma või tagasi lükkama; alates 17.04.2011 ei saanud ilma vastuseta edasi toimetada. Kolm valikut: Agree (inglise: nõustun), Agree and Public Domain (inglise: nõustun ja pean oma panust avalikuks omandiks), Decline (inglise: keeldun). Vaikijate andmed eemaldati elavast andmebaasist; vastanute arvud avaldati käigu pealt (ühel hetkel 50 000 nõustunud, 380 keeldunud). Allikas: https://osmfoundation.org/wiki/License/We_Are_Changing_The_License

**Loogika-tuletus:** see on atlase lähim neutraalne sundvalik väljaspool seadust ja väravavahti — kogukonna sihtasutus küsis kõigilt, vaikeseadet ei olnud, tulemused avaldati. Aga neutraalsuse kolmas osa, vastuse hind, on katki: keeldumise ja vaikimise hind oli oma panuse kustumine kaardilt. Ja põhjus ei olnud puhas vabatahtlikkus, vaid õiguslik vajadus — vana litsents ei sobinud andmebaasile. Neljas põhjus sai siin naabri, mitte täitja: sundvalik kogukonna ellujäämise hinnaga.

**Tõenäoline (REI hääletus, mai 2025, mitu teiseset):** tarbijaühistu REI liikmed lükkasid juhatuse kolm kandidaati kõik tagasi; ettevõte ei avaldanud hääletanute arvu ega protsenti, ametiühingu link tõi üle 115 000 liikme hääletama ja see arv tuli ametiühingult, mitte ühistult. Kandidaate, keda üle 10 000 liikme esitas, sedelile ei pandud. Allikas: https://www.cascadepbs.org/news/2025/05/rei-co-op-members-reject-company-board-picks-after-union-campaign/

**Loogika-tuletus:** ühistu kuju ei taga koputuse neutraalsust. Menüü omanik otsustas, kes sedelil on, ja tulemuse avaldaja jättis nimetaja avaldamata — kaks riket faili 377 keeles: menüü laius ja nimetaja puudumine. Tulemus ise oli aus (kandidaadid kukkusid), aga ilma nimetajata ei tea keegi, kas see oli liikmete hääl või aktiivse vähemuse hääl. Sama poolik fakt nagu Bloombergi 37% enne nimetaja leidmist failis 378, ainult et siin nimetajat ei avaldatagi.

**Fakt (Wales, NHS andmed ja uuringud):** Wales läks 2015. aastal pehmele opt-out korrale (deemed consent, inglise: eeldatud nõusolek) elundiloovutuses; tulemused avaldatakse igal aastal. Registris on umbes 44–45% elanikkonnast opt-in ja umbes 6% opt-out märgiga; perekond otsustab ikka lõpuks ja nõusoleku määr langes 63,6%-lt 2019. aastal 56,3%-le 2023. aastal ühes uuringus, kuigi doonorite määr tõusis teise uuringu järgi keskmiselt 34%. Allikad: https://nhsbtdbe.blob.core.windows.net/umbraco-assets-corp/38034/nhsbt-wales-summary-report-dec-25.pdf ja https://researchonline.lshtm.ac.uk/id/eprint/4679383/

**Loogika-tuletus:** väike riik ei ole neljanda põhjuse kodu, vaid esimese põhjuse puhtaim näide: seadus vahetas vaikeseade ja riik avaldab tulemused koos nimetajaga, ka siis, kui arvud liiguvad eri suundades. Avaldamine koos nimetajaga on siin seaduse osa, mitte vabatahtlik voorus. Eesti nurk jääb samaks: agendikoodi puhul otsustab algtekst, kas tulemuste avaldamine ja klikkide loendamine on seaduses sees või jäävad tegija heatahtlikkuseks.

## 4. Ei-vastuse loendamine: väike uus liik

**Fakt (tegija enda privaatsusleht, uuendatud 03.12.2026):** mäng Catacrawl küsib esimesel käivitamisel jah/ei telemetria kohta; erandina saadetakse üks kord anonüümne märge selle kohta, kas vastus oli jah või ei, koos versiooni, operatsioonisüsteemi ja tunniga, ilma mängija tunnuseta — „It is how we know what share of players the run data speaks for" (inglise: nii teame, kui suure osa mängijate eest andmed räägivad). Küsimus ise ütleb seda. Allikas: https://catacrawl.com/privacy/

**Loogika-tuletus:** see on koputuse nimetaja aus kuju. Steam avaldab protsendid ilma osalejate arvuta, REI avaldas tulemuse ilma hääletajate arvuta, Debian avaldab pakettide arvud ilma teadmata, mitu installijat keeldus. Catacrawl loendab ka ei-vastused ja ütleb seda ette. AI mälu keelde tõlgituna: teenus avaldaks, mitu protsenti kasutajatest valis mälu välja, sisse või ei vastanud — ilma kedagi tuvastamata. See ei nõua neutraalset sundvalikutki; piisab olemasoleva lüliti tulemuste avaldamisest koos nimetajaga. Et ükski suur AI tegija seda ei tee, on nüüd mõõdetav valik, mitte tehniline piir: väike mäng suudab, suur platvorm ei taha. Silt sellele järeldusele on Loogika-tuletus, mitte Fakt tegijate motiivide kohta.

**Teooria (kontrollitav):** esimene AI teenus, kes avaldab mälu ja treeningu valikute jaotuse koos nimetajaga, teeb seda kas seaduse survel (põhjus 1) või usalduse turundusena (põhjus 2, nagu Apple ATT puhul, kuigi Apple ise arvu ei avalda). Vaadeldav märk: kui avaldamine tuleb koos klikkide loendamisega, on põhjus seadus; kui koos reklaamiga, on põhjus turundus; kui vaikselt ja ilma kampaaniata, on see neljanda põhjuse esimene päris näide ja kuum leid.

## 5. Mis far-out kaardiväljadeks teeb

**Loogika-tuletus:** kaks asja lähevad portaali keelde, üks jääb teooriaks.

- Koputuse kasumi suund (jah maksab koputajale / vastus ohustab vaikeseadet) on neljanda põhjuse lõhenemise väli; tühi rida jääb tühjaks ainult teises harus.
- Tulemuste avaldamise aste (nimetajaga / protsent ilma arvuta / tulemus ilma nimetajata / ei-vastused loendatud) on koputuse kaardi väli; Steam, REI, Wales ja Catacrawl on neli eri astet.
- Teooria jääb teooriaks: AI valikute jaotuse avaldamine tuleb seaduse või turunduse kaudu.

Selles käigus lisatakse kaks kaarti algallikaga (jah maksab koputajale; ei-vastuse loendamine); väljade sõnavara laiendamine jääb järgmise portaali-käigu tööks, et sõnavara ei kasvaks ilma kaartideta, mis seda kasutavad.

## 6. Kaardid ja portaal

`kaardid.json` v344: 2 uut kaarti algallikaga, kokku 661 kaarti, algallikaga 552/661. Portaal uuesti ehitatud. Vanad koopiad alles: `kaardid_old_2026-12-25-1007.json`, `portaal-prototuup_old_2026-12-25-1007.html`. Avaldamine on Marguse otsus, prototüüp ei ole üles pandud.

## Kuumad leiud sellest käigust

1. **Loogika-tuletus (neljas põhjus lõheneb):** vabatahtlik koputus on tavaline, kui jah maksab koputajale (Steam, Debian, ühistupanga küsitlus); koputus, mis ohustab vaikeseadet, jääb leidmata. Miks oluline: AI mälu tühjus ei ole inimloomus, vaid kasumi suund — ja see on muudetav seadusega või turundusega, mitte palvega.
2. **Fakt (ei-vastuse loendamine):** Catacrawl loendab anonüümselt ka ei-vastused ja ütleb seda küsimuses ette. Miks oluline: nimetaja aus kuju on olemas ja odav; AI tegijate vaikimine oma opt-out osakaalu kohta on valik, mitte piir.
3. **Fakt (OpenStreetMap):** kohustuslik nõustu/keeldu ilma vaikeseadeta, tulemused avaldatud, aga vaikimise hind oli panuse kustumine. Miks oluline: lähim neutraalne sundvalik väljaspool seadust murrab ikka vastuse hinna osa.
4. **Tõenäoline (REI):** ühistu liikmed kukutasid juhatuse kandidaadid, aga ühistu ei avaldanud hääletajate arvu ega protsenti. Miks oluline: ühistu kuju ei taga neutraalsust; menüü omanik ja nimetaja otsustavad.

## 7. Järjekord edasi

1. Agendikoodi algtekst ja stenogramm (tähtaeg 04.01.2027 kell 16:00; aegumine, teavitamine, logi vs volitus, kas tulemused avaldatakse koos nimetajaga, kas klikke loendatakse).
2. TI-Hüppe suure uuringu tulemused (2026. aasta lõpus).
3. Kontrollkäik 126 (NIS2 PDF teise lugemisviisiga ja pealkirja samasuse kontroll, ACE PDF, Eesti Loto Lisa avaandmetega, ühendkorpus 2025, Anthropicu viis aastat abilehe algtekstist, Bloomberg ise).
4. Süntees 111 (neljanda põhjuse kaks haru kaardiväljadena: kasumi suund ja avaldamise aste; kas 401(k) aktiivne otsus kuulub kumbagi harusse).

## Allikad (kontrollitud 2026-12-25 browser.search abil)

- Agendikood 1092 SE seis teisese kokkuvõtte kaudu: https://www.proxysociety.org/research/agent-code
- TI-Hüppe mõjuuuringu tähtaeg: https://eurydice.eacea.ec.europa.eu/news/estonia-ai-leap-expands-across-general-and-vocational-education
- Steam küsitluse kuju ja nimetaja puudumine: https://www.zerocade.in/guides/how-does-steam-hardware-survey-work-sampling-swings-explained
- Debian popularity-contest man-leht: https://manpages.debian.org/testing/popularity-contest/popularity-contest.8.en.html
- Debiani installija vaikeseade kasutaja kirjelduses: https://news.ycombinator.com/item?id=23846641
- Co-operative Bank küsitlus 2021 tulemused: https://www.co-operativebank.co.uk/pdfs/bank/values-and-ethics/2021-ethical-poll.pdf
- Co-operative Bank omandi ajalugu: https://en.wikipedia.org/wiki/The_Co-operative_Bank
- KDE telemetria otsus Steami kuju peale: https://www.phoronix.com/news/KDE-Plasma-Graz-Sprint
- OpenStreetMap litsentsivahetuse valikud ja kohustuslik vastus: https://osmfoundation.org/wiki/License/We_Are_Changing_The_License
- REI hääletus ilma nimetajata: https://www.cascadepbs.org/news/2025/05/rei-co-op-members-reject-company-board-picks-after-union-campaign/
- Wales elundiloovutuse andmed: https://nhsbtdbe.blob.core.windows.net/umbraco-assets-corp/38034/nhsbt-wales-summary-report-dec-25.pdf
- Wales nõusoleku määrade uuring: https://researchonline.lshtm.ac.uk/id/eprint/4679383/
- Catacrawl ei-vastuse loendamine: https://catacrawl.com/privacy/

*Uuendatud: 2026-12-25 10:07 EET käik, Muse. Fail lisandus, `kaardid.json` v344 ja portaal uuendatud vana koopiaga, midagi ei kustutatud ega üle kirjutatud.*
