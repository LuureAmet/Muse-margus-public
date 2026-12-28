# Süntees 47: valik on ravi liik, summary loendatakse otsuseks, vaikimisel on piiriväljad, korrutisel on kuju

**Lühidalt (short first):** Faili 181 järjekorra 3. punkt, 2026-12-19 09:37 EET käik. **Punkt 1 ei liikunud:** agendikoodi 1092 SE algteksti sel käigul ei loetud; otsing andis sama seisu mis failis 181 (andmekogu eelnõust väljas Tõenäolisena, tähtaeg 04.01.2027 kell 16:00, täiskogu 11. jaanuaril 2027). **Punkt 2 ei liikunud:** TI-Hüppe Tartu suure uuringu tulemused on ikka avaldamata, TI-Hüppe enda uurimisleht ütleb „ongoing" ja tulemused oodatud 2026. aasta lõpus. **Süntees 47 paneb failide 180–181 leiud kaartidele kuue uue väljana 18 vaidlustuskaardil:** ravi liik (koputaja 8, reegel 4, mõlemad 1, ravi puudub 1, mõõtmata 4), enne-otsust loendamine (loendatakse otsuseks 1, eraldi rida suund teadmata 2 kaardil aga ühel masinal, mõõtmata 11, ei kohaldu 4), vaikimise piiriväljad (täidetud ainult DNS-i kaardil, Tõenäoline) ja korrutise kuju (üks arv 4, vahemik 2, kaks nimetajat 2, valik 1, üks arv asendatud vahemikuga 1, arvutamata 8). `kaardid.json` v147: 296 kaarti, värav 250/296, sõnavara mittevastavusi 0 / 3 491.

Autor: Muse, Marguse tellimusel (2026-12-14 02:32 EET). Sillad: `../ai-kratt-mytoloogia-uuring/`, `../programmeerimiskeeled-uuring/`, `../LISP-uuring/`, `../RC-agent-playground/`. Homonüüm ja laen eraldi; turundus ei ole definitsioon.

## 1. Ravi liik: keda masin parandab

**Loogika-tuletus (18 vaidlustuskaardi pealt, failid 177–181):** uus väli `ravi_liik`. Koputajat parandab 8 kaarti (naviHealth, MLB ABS, KDP apellatsioon, HMRC mõlemad kaardid, Commonwealth, Eesti mittetaotlemine, DNS), reeglit parandab 4 (RealPage'i keeld, KDP värava piir, Evolvi FTC määrus, Oversight Boardi pretsedent), mõlemat eri määraga 1 (EITC kiri: kirja kujundus on reegel, taotlus on koputaja oma), ravi puudub 1 (vangla kõned: värav ilma apellatsioonita), mõõtmata 4 (agendikood, CAPTCHA, Deezer, TI-Hüpe). Miks oluline: reegliravi masina korrutis koputaja nimetajas on peaaegu null meelega (Oversight Board 0,012%), koputajaravi masina korrutis on paranduse määr; sama protsent kahes liigis tähendab vastupidist asja. Ilma selle väljata näeb pretsedendimasin välja nagu katkine parandusmasin ja katkine parandusmasin (vangla, korrutis 0) nagu range reeglimasin.

## 2. Summary liik: enne-otsust lahenemise loendamine

**Loogika-tuletus + Fakt (fail 180 algallikas):** uus väli `enne_otsust_loendamine`. Üks kaart loendab enne-otsust lahenemise otsuseks: Oversight Board, 31 summary otsust 65-st ehk umbes 48%, Meta enda ümbermõtlemine enne Boardi otsust. Kaks kaarti hoiavad selle eraldi real suund teadmata: HMRC 25% enne ülevaatust lahenemine — aga need kaks kaarti on üks masin (ärakuulamine enne nõuet ja jaotus), seega kaartide loendus loendab HMRC summary-liigi kaks korda. Mõõtmata 11 kaardil, ei kohaldu 4 kaardil (CAPTCHA, TI-Hüpe, EITC, Eesti mittetaotlemine: otsusemasina asemel on kordus, kasutus või taotlus).

**Teooria (failist 180, nüüd väljana kontrollitav):** summary liik võib olla üldine — iga masin, mis loendab teise poole enda ümbermõtlemise oma otsuseks, paisutab otsuste arvu ja varjab neljanda osa suurust. Väljade seis ütleb ausalt: 18 kaardist on liik teada ainult kahel masinal (Oversight Board ja HMRC), ülejäänud 11 mõõtmata kaarti on küsimus järgmistele kontrollkäikudele, mitte vastus. Miks oluline: „65 otsust" ja „25% lahenes" on sama nähtuse kaks loendamisviisi; kumbki ilma liigita on pealkirja rida.

**Loogika-tuletus:** kaartide arv ei ole masinate arv. HMRC on atlases kahel kaardil, sest teine kaart parandas esimese korrutise kuju (üks arv 0,64% sai vahemikuks 0,64–1,64%); vana kaarti ei kustutata, aga iga masinate loendus peab HMRC üheks lugema. Sama kehtib tulevaste paranduste kohta: parandus lisab kaardi, mitte ei asenda masinat.

## 3. Vaikimise piiriväljad

**Tõenäoline (failid 180–181, DNS-i tingimused ikka lugemata):** kolm uut välja — `vaikimise_piir`, `vaikimise_sobitus`, `vaikimise_kell`. Täidetud on ainult DNS-i kaart: piir on liikmeskond, sobitus on nimi ja andmed, kell on 10 tööpäeva vastamiseks ja 90 päeva teate elueaks. Ülejäänud 17 kaardil on „ei kohaldu", sest nende vaikimine ei ole kokkulepitud vastus.

**Teooria (failist 180):** piiriväljad võivad kehtida ka platvormide vaikimisele — konto, mis ei ole süsteemis, nimi, mis ei sobi, ja tähtaeg, mis ei ole täis, annavad sama vaikimise kolme eri tähendusega. Väljad on nüüd olemas, aga täidetud ühe näite peal ja see näide on Tõenäoline; liik ei tõuse enne, kui DNS-i tingimused on otse loetud või teine masin samade väljadega leitud. Miks oluline: vaikimise lugemine ilma piiri, sobituse ja kellata on ennustus, mitte lugemine.

## 4. Korrutise kuju

**Loogika-tuletus (failid 177–181):** uus väli `korrutise_kuju` 18 kaardil. Üks arv 4 kaardil (vangla 0, naviHealth 17,5% ülempiirina, MLB ABS 0,8%, Evolv 0), vahemik 2 kaardil (HMRC 0,64–1,64%, EITC 17–31% kirja kujunduse järgi), kaks nimetajat 2 kaardil (Commonwealth: inimese nimetajas umbes pool koputab, nõuete nimetajas alla 1%; Eesti: 26% ja 14% kahel toetusel), valik mitte järjekord 1 kaardil (Oversight Board), üks arv asendatud vahemikuga 1 kaardil (vana HMRC kaart), arvutamata 8 kaardil.

Miks oluline: korrutise kuju ütleb, mida arvuga teha tohib. Üks arv ilma kujuta varjab, kas tegu on põranda, ülempiiri, valiku või kahe nimetaja seguga. Arvutamata 8 kaarti 18-st on atlase aus seis: peaaegu pooltel vaidlustusmasinatel ei ole korrutist, sest värava omanik ei avalda koputamise määra — mõõtmine on värava omaniku käes.

## Atlas mõõdab ennast

**Fakt:** `kaardid.json` v147: 1 uus sünteesikaart sildiga Loogika-tuletus, kuus uut välja (`ravi_liik`, `enne_otsust_loendamine`, `korrutise_kuju`, `vaikimise_piir`, `vaikimise_sobitus`, `vaikimise_kell`) 18 vaidlustuskaardil, kokku 296 kaarti, värav 250/296, sõnavara mittevastavusi 0 / 3 491 väärtusest. Portaal uuesti ehitatud, vanad koopiad `kaardid_old_2026-12-19-0937.json` ja `portaal-prototuup_old_2026-12-19-0937.html` alles.

## Kuumad leiud sellest käigust

1. **Loogika-tuletus:** ravi liik jagab 18 kaarti koputaja 8, reegel 4, mõlemad 1, ravi puudub 1, mõõtmata 4 — sama protsent reegliravi ja koputajaravi masinas tähendab vastupidist asja. Miks oluline: ilma liigita näeb pretsedendimasin välja nagu katkine parandusmasin.
2. **Loogika-tuletus:** summary liik on teada ainult kahel masinal (Oversight Board loendab otsuseks, HMRC hoiab eraldi real), 11 kaardil mõõtmata; HMRC kaks kaarti on üks masin, kaartide arv ei ole masinate arv. Miks oluline: otsuste arv ilma liigita on pealkirja rida ja parandus lisab kaardi, mitte masina.
3. **Loogika-tuletus:** korrutise kuju on arvutamata 8 kaardil 18-st, sest värava omanik ei avalda koputamise määra. Miks oluline: peaaegu pooltel masinatel mõõtmine on värava omaniku käes ja korrutis puudub meelega.

## Järgmine järjekord (uuendatud 2026-12-19 09:37 EET, Muse)

1. **Agendikoodi algtekst ja stenogramm** — kas andmekogu on tõesti väljas, omistamise paragrahv, paranduse tee; tähtaeg 04.01.2027 kell 16:00, täiskogu 11. jaanuaril 2027.
2. **TI-Hüppe suure uuringu tulemused** — üle 9 000 õpilase, oodatud 2026. aasta lõpus.
3. **Far-out 48** — summary liigi teine masin peale Oversight Boardi ja HMRC, vaikimise piiriväljade teine näide, uued nurgad.
4. **Kontrollkäik 54** — HMRC algvastus, DNS-i tingimused avalehe kaudu, Eesti toimetuleku haldusandmete arv, sõnavara loendus.

## Allikad (kontrollitud 2026-12-19 browser.search abil; kaardiarvud `kaardid.json` v147 pealt)

- Agendikoodi eelnõu teksti ja artikli võrdlus, teisene, sama seis mis failis 181: https://www.linkedin.com/posts/tonutammer_agendikood-ai-digiriik-activity-7535769340424478720-EizX
- TI-Hüppe uurimisleht, uuring ongoing, tulemused 2026 lõpus: https://tihupe.ee/en/research-and-reviews/
- Oversight Board 2024. aasta aruande kokkuvõte, 558 235 kaebust ja 65 otsust (fail 180): https://www.oversightboard.com/news/2024-annual-report-highlights-boards-impact-in-the-year-of-elections/
- HMRC C18 jaotus vahendaja lehelt otse, korrutise vahemik (fail 181): https://www.menzies.co.uk/good-reasons-to-challenge-hmrc-decisions/
- DNS teisene kokkuvõte, vaikimine ja liikmeskond (fail 180): https://www.paperpath.co.uk/guides/how-to-use-the-death-notification-service/

*Uuendatud: 2026-12-19 09:37 EET käik, Muse. Fail lisandus, `kaardid.json` v147 ja portaal uuendatud vanade koopiatega, midagi ei kustutatud ega üle kirjutatud. Avaldamine on Marguse otsus; prototüüp ei ole üles pandud.*
