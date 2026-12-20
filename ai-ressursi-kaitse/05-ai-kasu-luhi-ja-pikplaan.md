# AI kasu lühi- ja pika plaanis — mida AI juba säästnud on ja mida säästa suudab

**Kuupäev:** 2026-12-20
**Koostaja:** Muse (rapid research, slice 4)
**Küsimus:** Väide "AI on julm ressursi raiskamine" — mida ütlevad kontrollitavad numbrid AI säästu kohta lühikeses plaanis (juba mõõdetud) ja pikas plaanis (potentsiaal), ning vastufaktuaal: mis oleks "muidu", ilma AI-ta?

**Sildid:** **Fact** = mõõdetud / peer-reviewed / ametlik statistika. **Likely** = ettevõtte enda raport, ülevaade või tugev, aga mitte sõltumatult auditeeritud tõend. **Theory** = loogika-järeldus või stsenaarium läbipaistvate eeldustega, mitte mõõtmine. Iga numbri juures: aasta, ulatus (scope), allika URL.

---

## 0. Lühivastus

**Fact:** AI ei ole ainult kulu pool. Samal ajal kui andmekeskused kasutasid 2024. aastal umbes 415 TWh ehk 1,5% maailma elektrist (IEA), hindab IEA, et olemasolevate AI-rakenduste lai kasutuselevõtt võiks 2035. aastal vähendada energiasüsteemi heidet umbes 5% võrra — mitu korda rohkem, kui andmekeskused ise tekitavad, aga kaugel sellest, mida kliimaeesmärgid nõuavad. See on IEA enda tasakaalustatud järeldus, mitte turundus.

**Fact:** Üksikutes mõõdetud kohtades on sääst suur ja konkreetne: jahutus −40%, ilm prognoos umbes 1000 korda vähem energiat prognoosi kohta, materjalide avastamine umbes 800 aasta jagu korraga, valkude struktuurid 130 000 pealt 200 miljonile.

**Fact (aus vastupool):** Sääst ühiku kohta ei tähenda säästu kokku. Odavam AI tähendab rohkem AI kasutamist (Jevonsi paradoks / tagasilöögiefekt). Ilma kogukasutuse mõõtmise ja piiramiseta võib efektiivsus kogukulu kasvatada. See on selle faili kõige tähtsam aus hoiatus — ja see kehtib iga tehnoloogia kohta, mitte ainult AI kohta.

---

## 1. Lühike plaan: juba mõõdetud sääst

### 1.1 Energia: võrgud, hooned, andmekeskused

**Fact (ettevõtte mõõtmine, 2016–2018):** Google DeepMindi masinõppesüsteem vähendas ühe töötava Google andmekeskuse jahutusenergiat kuni 40%, mis vastas umbes 15% vähenemisele kogu PUE lisakulus (overhead). 2018. aastal autonoomse juhtimise all oli keskmine jahutuse sääst umbes 30%. Aus täpsustus: 40% on jahutusest, mitte kogu hoonest; jahutus on umbes kümnendik kogukulust, seega kogusääst on väiksem. Google kogu pargi PUE on alates 2019. aastast olnud 1,09–1,10, seega seal on vähe lisakulu alles, mida ära võtta — see oli ühekordne võit, mitte igavene allikas.
Allikad: https://scihub101.com/technology/ai-data-center-energy-optimization-google-deepmind ; https://case-studies.ai/case-studies/operational-technology/OT-008-data-center-cooling-optimization/

**Likely (ettevõtte enda raport, 2019):** DeepMind ennustas Google 700 MW USA tuulepargi toodangut 36 tundi ette ja soovitas tunnipõhiseid tarnekohustusi päev ette. Google teatas, et see tõstis tuuleenergia väärtust umbes 20% võrreldes olukorraga, kus ajapõhiseid kohustusi ei võetud. Täpsustus: see on majanduslik väärtus (tuul muutus planeeritavaks), mitte 20% rohkem elektrit, ja võrdlusalus on "kohustusteta", mitte teine hea prognoosimeetod.
Allikas: https://bestpractice.ai/ai-use-cases/case-studies/energy-utilities/deepmind-increases-value-of-wind-power-by-20-by-predicting-supply-36-hours-in-advance

**Likely (IEA hinnang, 2025):** AI-põhine rikete tuvastamine elektrivõrgus võib lühendada katkestusi 30–50%. Hoonete kütte, ventilatsiooni ja jahutuse AI-optimeerimine võiks globaalselt skaleerituna säästa umbes 300 TWh elektrit aastas — suurusjärk Austraalia ja Uus-Meremaa aastane toodang kokku. Tööstusprotsesside laiem AI kasutuselevõtt võiks säästa aastas umbes sama palju energiat, kui Mehhiko täna tarbib. Need on potentsiaali hinnangud olemasolevate rakenduste skaleerimisel, mitte juba saavutatud sääst.
Allikad: https://aimagazine.com/ai-strategy/iea-asks-how-is-ai-reshaping-global-energy-demand ; https://aviram-malik.com/insights/ai-agents-that-cut-emissions/

### 1.2 Ilm: sama töö, tuhat korda vähem energiat

**Fact (2023–2025):** DeepMindi GraphCast teeb 10-päevase globaalse ilmaprognoosi alla minuti ühe Google Cloud TPU v4 peal; võrreldav füüsikamudel HRES (ECMWF) võtab umbes tunni 11 664 tuumaga arvutil. GraphCast oli täpsem kui HRES 90,3% juhtudest 1380 testsihtmärgist (2018. aasta test). ECMWF enda AI-mudel AIFS, mis läks operatiivseks 25. veebruaril 2025, kasutab ECMWF teatel umbes tuhandiku füüsikamudeli energiast prognoosi kohta.
Aus täpsustus: AI-mudel ei asenda füüsikat täielikult — ta vajab algolekut (andmeassimilatsiooni), mille teeb endiselt füüsikasüsteem; võrgu lahutus on jämedam (umbes 28 km vs 9 km); treenimine kulus umbes neli nädalat 32 TPU peal ja see ei sisaldu prognoosi hinnas.
Allikas: https://world.lapla.si/en/weatherai/

See on kaitseargumendi puhtaim näide: **sama ühiskondlik töö (ilmaprognoos, mida inimesed niikuinii teevad) tehtud umbes 1000 korda väiksema energiaga.** "Muidu oleks" siin ei ole "prognoosi poleks", vaid "prognoos tehtaks superraarvutiga".

### 1.3 Materjaliteadus: GNoME

**Fact (Nature, 2023):** DeepMindi GNoME leidis 2,2 miljonit uut kristallstruktuuri, millest 381 000 on kõige stabiilsemad ja läksid uuendatud stabiilsuspinna (convex hull) peale. Enne seda teadis inimkond umbes 48 000 stabiilset kristalli; kokku sai neid 421 000 — peaaegu suurusjärk rohkem. Autorid võrdlevad seda umbes 800 aasta teadmistega. 736 struktuuri oli avaldamise ajaks sõltumatult laboris realiseeritud.
Aus täpsustus: enamik on arvutuslikult stabiilsed, mitte laboris tõestatud; kasulikuks materjaliks (aku, ülijuht, päikesepaneel) saamine võtab aastaid. Aga otsinguruum, mille inimene käsitsi läbi käiks, kahanes suurusjärgu võrra.
Allikas: https://www.nature.com/articles/s41586-023-06735-9

### 1.4 Meditsiin ja bioloogia: AlphaFold

**Fact (2021–2022):** Enne AlphaFoldi teati umbes 130 000 unikaalse valgu struktuuri. AlphaFoldi andmebaas (DeepMind + EMBL-EBI, juuli 2022) andis ennustatud struktuurid üle 200 miljonile valgule — praktiliselt kõigile teadaolevatele — vabalt ja tasuta. Struktuuri määramine, mis võttis kuid või aastaid laboritööd, sai sekundite küsimuseks.
**Fact (aus piir, 2025–2026 uuringud):** UC Berkeley Haasi uuring (Stein ja Hill, andmed 2017–2025) näitab, et varem tundmatute valkude uurimine kasvas pärast AlphaFoldi 80–200% võrra võrreldes juba tuntutega, aga uute ravimiteni pole see veel jõudnud: ravimi arendus võtab sihtmärgi leidmisest FDA loani endiselt 10–15 aastat ja pudelikaelad on allavoolu (kliinilised katsed, regulatsioon). AlphaFold avas ukse; ta ei lühendanud kogu koridori.
Allikad: https://deepmind.google/blog/alphafold-reveals-the-structure-of-the-protein-universe/ ; https://newsroom.haas.berkeley.edu/magazine/fall-2026/alphafold-drug-discovery-research/

### 1.5 Põllumajandus: täppisprittimine ja väetamine

**Likely (süstemaatiline ülevaade 2000–2025, 142 uuringut, avaldatud 2025):** AI ja kaugseire juhitud muutuva normiga pritsimine (variable-rate application) andis väetise vähenemise 15–30%, pestitsiidide vähenemise 20–40% ja veekasutuse efektiivsuse paranemise 25–40%; kõrge mulla heterogeensusega põldudel saagitõus 8–15%. Majanduslik koguvõit hinnati 80–280 USD hektari kohta hooajas.
Aus täpsustus: need on ülevaate vahemikud paljudest katsetest, mitte ühe suure RCT tulemus; tegelik sääst sõltub põllust, kultuurist ja sellest, kas talunik süsteemi päriselt kasutab. Suund on aga järjekindel: pritsida ainult sinna, kus vaja, mitte kogu põld ühtlaselt üle.
Allikas: https://www.mdpi.com/2813-3145/5/1/1

### 1.6 Logistika: marsruudid

**Likely (ettevõtte raport, alates 2016):** UPS-i ORION süsteem eemaldas umbes 100 miljonit miili sõitu aastas, säästis umbes 10 miljonit gallonit kütust ja umbes 100 000 tonni CO2 aastas, kulude sääst 300–400 miljonit dollarit aastas. Juhi marsruut lühenes keskmiselt 6–8 miili.
Aus täpsustus: see on operatsiooni optimeerimine (heuristikud + masinõpe), mitte suur keelemudel; numbrid on UPS-i enda omad. Aga põhimõte kehtib üldiselt: dokumenteeritud kütusesääst AI marsruudi optimeerimisest on tüüpiliselt 10–25% sõltuvalt autopargist.
Allikas: https://www.logifie.com/blog/how-ai-route-optimization-reduces-co2-in-road-freight

### 1.7 Kood ja kontoritöö: mõõdetud tootlikkus

**Fact (kontrollitud katse, 2022):** 95 professionaalset programmeerijat, juhuslik jaotus: GitHub Copilotiga rühm tegi JavaScripti HTTP-serveri ülesande 55,8% kiiremini (71 minutit vs 161 minutit; 95% usaldusvahemik 21–89%, p=0,0017). Piir: üks ülesanne, üks keel, kiirus mitte kvaliteet ega kogu tarkvara tarneahel.
Allikas: https://blog.github.com/news-insights/research-quantifying-github-copilots-impact-on-developer-productivity-and-happiness/

**Fact (Science, 2023):** Noy ja Zhang, 453 kõrgharitud professionaali, eelregistreeritud katse: ChatGPT (GPT-3.5) vähendas keskmist kirjutamisülesande aega 40% ja tõstis pimedalt hinnatud kvaliteeti 18%. Nõrgemad kirjutajad võitsid rohkem — lõhe kahanes. Piir: lühikesed, üldised kirjutamisülesanded; mitte pika dokumendi, täpsuse ega ärilise tulemuse mõõtmine.
Allikas: https://economics.mit.edu/news/study-finds-chatgpt-boosts-worker-productivity-some-writing-tasks

Ressursi keeles: inimese tund on ka ressurss — ta sööb, sõidab, kütab kontorit. Kui sama dokument valmib 40% kiiremini, on "muidu oleks" 40% rohkem inimtunde sama tulemuse eest. Kas vabanenud aeg läheb puhkuseks, maaeluks või uueks rämpsuks — see on valiku, mitte tehnoloogia küsimus (vt tagasilöök, peatükk 4).

### 1.8 Haridus: isiklik juhendaja

**Fact (Harvard RCT, sügis 2023; Scientific Reports 2025):** Kestin jt, 194 üliõpilast, ristkatse: spetsiaalselt ehitatud AI-juhendaja (GPT-4 + õpetaja kirjutatud struktuur) vs aktiivõpe klassis, sama materjal. Mediaanne õppimise juurdekasv oli AI rühmas üle kahe korra suurem (järeltesti mediaan 4,5 vs 3,5, eeltest 2,75), aeg mediaan 49 minutit vs umbes 60 minutit klassis. Efektisuurus 0,63–1,3 standardhälvet.
Aus täpsustus: kaks tundi, üks kursus, kohene järeltest (pikaajalist säilimist ei mõõdetud); "üle kahe korra" sõltub arvutusviisist — sõltumatu ümberarvutus andis 12–26% kõrgemad skoorid. Ja võit tuli disainist (juhendaja oli ehitatud pedagoogika järgi), mitte paljast vestlusrobotist.
Allikas: https://carna.ai/en/blog/ai-tutoring-outperforms-active-learning/

Pika plaani mõte: üks hea õpetaja ei jõua iga lapseni iga päev. AI-juhendaja jõuab. Kui see tõstab päriselt hariduse taset maapiirkondades ja vaesemates riikides, on see ressurss, mida muidu ei oleks olemas — mitte asendus, vaid lisandus.

### 1.9 Reisimise ja paberibürokraatia asendamine

**Fact (elutsükli analüüs, Nature Communications 2021):** Rahvusvahelise konverentsi viimine kohalt virtuaalseks vähendas süsinikujalajälge 94% ja kumulatiivset energianõudlust 90% selles uuringus. Põhjus on lihtne: lennud domineerivad.
Allikas: https://link.springer.com/article/10.1038/s41467-021-27251-2?fromPaywallRec=false

**Likely (Eesti ametlik hinnang, korduvalt esitatud):** Digiallkiri säästab Eestis hinnanguliselt 2% SKP-st aastas (üks nädal inimese kohta aastas); X-Road säästab umbes 844 tööaastat aastas. See ei ole AI, see on digiteerimine — aga see on tõestus põhimõttele, mille peale AI ehitab: kui tehing liigub paberilt ja sõidult võrku, kaob terve füüsiline ahel (paber, transport, hoone, järjekord). AI lisab sellele kihile selle, et masin loeb, täidab ja kontrollib dokumente inimese asemel.
Allikad: https://geneva.mfa.ee/wsis-2019-national-experiences-in-strengthening-ict-centric-innovation-for-sdg/ ; https://www.ilo.org/media/386756/download

---

## 2. Efektiivsuskõver: AI ise läheb kiiresti odavamaks

See on argument, mida kriitika tavaliselt ei arvesta: praegune AI kulu on aururongi kulu. Mõõdetud kõver on järsk.

**Fact (Stanford AI Index 2025):** GPT-3.5 taseme võimekuse hind langes 20 dollarilt miljoni tokeni kohta (november 2022) 0,07 dollarile (oktoober 2024) — üle 280 korra alla kahe aasta. Sõltuvalt ülesandest langevad järelduse (inference) hinnad 9–900 korda aastas (Epoch AI andmed AI Indexis).
Allikad: https://siliconcanals.com/ai-query-cost-280-fold-drop/ ; https://hai.stanford.edu/news/ai-index-2025-state-of-ai-in-10-charts

**Fact (Stanford AI Index 2025):** Väikseim mudel, mis ületas 60% MMLU testis, oli 2022. aastal PaLM 540 miljardi parameetriga; 2024. aastal tegi sama Microsofti Phi-3-mini 3,8 miljardi parameetriga — 142 korda väiksem mudel sama läve jaoks. Phi-3-mini mahub telefoni ja töötab võrguühenduseta.
Allikas: https://hai.stanford.edu/news/ai-index-2025-state-of-ai-in-10-charts

**Fact (Koomey seadus, 1946–2009 andmed):** Arvutuste arv kilovatt-tunni kohta kahekordistus umbes iga 1,57 aasta tagant pool sajandit; pärast 2000. aastat aeglustus kahekordistumine umbes 2,6 aastale. Riistvara energiakulu langus umbes 30% aastas ja energiatõhususe paranemine umbes 40% aastas on ka AI Indexi 2025 hinnangud.
Allikas: https://link.springer.com/article/10.1007/s10586-024-04767-y

**Theory (Marguse "pool aururongi loogika" argument, sõnastatud täpselt):** Tänane AI riistvara ei ole AI jaoks projekteeritud algusest peale. GPU on graafikakaart, mis kohandati maatriksarvutuseks; CPU on von Neumanni arhitektuur 1940ndatest, kus andmed sõidavad edasi-tagasi protsessori ja mälu vahel ja see sõit maksab suure osa energiast. Inimese aju teeb üldist tööd umbes 20 vatiga, sest mälu ja arvutus on samas kohas ja enamik neuroneid vaikib enamiku ajast (hõre, sündmuspõhine töötlus).
**Fact selle kõrval:** Neuromorfsed kiibid, mis jäljendavad seda põhimõtet, on laboris näidanud suuri võite: TU Grazi ja Inteli Loihi katse (Nature Machine Intelligence, 2022) oli 2–3 korda säästlikum kui võrreldavad AI-süsteemid ja ühe kiibi sees mõõdeti kuni 1000 korda paremat energiatõhusust, sest signaalid ei pidanud kiipide vahel sõitma. Aju 20 vatti on võrdluspunkt, mitte lubadus.
Allikas: https://www.humanbrainproject.eu/en/follow-hbp/news/2022/05/24/energy-efficiency-neuromorphic-hardware-practically-proven/

**Logic-deduction:** Kui (a) sama võimekuse hind langes 280 korda alla kahe aastaga, (b) sama läve mudel kahanes 142 korda kahe aastaga ja (c) riistvara ei ole veel AI-native, siis praeguse AI energiakulu põhjal igavese kohtuotsuse tegemine on sama viga, mis 1830ndatel aururongi söekulu põhjal raudtee igaveseks raiskamiseks kuulutamine. See ei tõesta, et tulevik on odav — see tõestab, et praegune hind ei ole lõplik hind.

---

## 3. Pikk plaan: mis muutub, kui AI on odav ja kohalik

**Likely:** IEA koguhinnang: olemasolevate AI-rakenduste lai levik võiks 2035. aastal kärpida energiasüsteemi heidet umbes 1400 miljonit tonni CO2 ehk umbes 5% energiasüsteemi heitest — rohkem kui andmekeskuste enda heide (180 miljonit tonni täna, 300 miljonit tonni 2035. aastal baasstsenaariumis). IEA ütleb samas otse: AI ei ole hõbekuul ja ei asenda poliitikat.
Allikad: https://www.appliedcleantech.com/the-role-of-artificial-intelligence-in-climate-change-mitigation/ ; https://aimagazine.com/ai-strategy/iea-asks-how-is-ai-reshaping-global-energy-demand

**Fact (fusioon, Nature 2022):** DeepMind ja EPFL õpetasid tugevdusõppega kontrolleri juhtima TCV tokamaki 19 magnetmähist 10 000 korda sekundis, hoidma plasma kuju sentimeetri täpsusega ja esimest korda kaht eraldi plasmatilka korraga. Fusioonenergia on aastakümneid olnud "30 aasta kaugusel" osaliselt seetõttu, et plasma juhtimine on inimesele ja klassikalisele juhtimisele liiga kiire ja mitmemõõtmeline. See on näide tööst, mida ilma AI-ta ei saa teha üldse — mitte kallimalt, vaid üldse mitte.
Allikas: https://spectrum.ieee.org/ai-and-nuclear-fusion

**Theory (vastufaktuaal "muidu oleks", kokku pandud):** Ilma AI-ta ei kao töö ära; töö tehakse vanal viisil:
- Ilmaprognoos: superraarvuti tundide kaupa (1000 korda rohkem energiat).
- Materjalid: 800 aastat labori- ja arvutustööd ühe GNoME jooksu asemel — või lihtsalt avastamata jäämine.
- Valkude struktuurid: kuid laboritööd valgu kohta, 200 miljonit valku jääbki tundmata.
- Põld: kogu põld ühtlaselt pritsitud, 20–40% rohkem pestitsiidi.
- Marsruudid: 100 miljonit miili rohkem sõitu aastas ühe firma kohta.
- Dokument: 40% rohkem inimtunde, paber, sõit ametisse.
- Õpilane maakoolis: juhendajat lihtsalt ei ole.

**Theory (säästlik maaelu + minimaalne elektroonika stsenaarium, läbipaistvad eeldused):**
Eeldused: inimene elab maal, kasvatab suure osa toidust, küte puidust/maasoojusest, sõit minimaalne. Elektroonika: üks telefon või väike arvuti, kohalik väike mudel (3–8 miljardit parameetrit, 4-bitine), seade tarbib aktiivselt 5–15 W, kasutust 3 tundi päevas.
Arvutus: 10 W × 3 h = 0,03 kWh päevas = umbes 11 kWh aastas. Võrdluseks: üksainus 100 km autosõit on suurusjärgus 50–80 kWh kütuse energiat; üks edasi-tagasi lend Euroopas sadu kWh inimese kohta. Kohaliku AI aastane elektrikulu on seega ühe lühikese autosõidu suurusjärgus.
Järeldus selle stsenaariumi sees: kui AI aitab sellisel inimesel vältida sõite linna (amet, arstikonsultatsioon, õppimine, müük), planeerida külvi ja saaki ning hoida teadmisi käepärast, on tema AI jalajälg tühine võrreldes sellega, mida ta asendab. Miinus ei ole elekter; miinus on seadme tootmine ja see, et mudel pidi kuskil treenima — treeningkulu jaguneb kõigi kasutajate peale ja amortiseerub iga kasutusega.
See on Theory, mitte Fact: tegelik elu sõltub sellest, kas inimene päriselt nii elab ja kas vabanenud aeg ja raha ei lähe uueks tarbimiseks (tagasilöök).

---

## 4. Aus vastupool: kus säästujutt on turundus ja kus see tagasi lööb

1. **Fact: tagasilöögiefekt (Jevonsi paradoks).** Kui ülesanne läheb odavamaks, tehakse seda rohkem. Näide arvudes: kui energia ülesande kohta poolitub, aga kasutus kolmekordistub, on kogukulu 1,5 korda suurem. Harvard ja IEA hoiatavad mõlemad: odavam järeldus ei tähenda automaatselt väiksemat kogukulu. Andmekeskuste elekter kasvab IEA järgi 415 TWh pealt (2024) umbes 945 TWh peale (2030) — efektiivsus ja kasv korraga.
Allikad: https://hsph.harvard.edu/advanced-learning-academy/news/jevons-paradox ; https://greenai.guide/articles/efficiency-is-not-sufficiency/

2. **Fact: protsent ilma nimetajata on turundus.** "−40% jahutust" ei ole "−40% andmekeskust". "20% tuule väärtust" ei ole "20% rohkem elektrit". "55% kiiremini" ühes ülesandes ei ole "55% kogu tarkvaraarendusest". Iga säästunumber vajab kolme asja: mille suhtes, mis ulatuses, kes mõõtis.

3. **Likely: ettevõtte enda numbrid on valitud numbrid.** Google, UPS ja teised avaldavad võite, mitte ebaõnnestumisi. Sõltumatut auditit enamikul juhtudel ei ole. Suund on usutav, täpne number on pehme.

4. **Fact: potentsiaal ei ole saavutus.** IEA 5% ja 300 TWh on "kui skaleeritakse" numbrid. Takistused on andmed, oskused, taristu ja stiimulid — IEA enda sõnad. AlphaFoldi õppetund kehtib üldiselt: pudelikael liigub allavoolu, ei kao.

5. **Fact: frontier on kallis ja läheb kallimaks.** 280-kordne langus käib fikseeritud võimekuse kohta. Uusimad mudelid ja arutlevad agendid kasutavad vastuse kohta palju rohkem tokeneid; koguarve kasvab, kuigi tokeni hind langeb. Mõlemad laused on korraga tõesed.

---

## 5. Kaitseargumendi tugev kuju (ilma populismita)

1. **AI asendab kallimaid viise sama töö tegemiseks.** Ilm 1000 korda vähem energiat, põld 20–40% vähem pestitsiidi, marsruut 100 miljonit miili vähem, dokument 40% vähem inimtunde. Küsimus ei ole "AI või mitte midagi", vaid "AI või vana viis".
2. **AI teeb võimalikuks töö, mida muidu ei tehtaks.** 381 000 uut stabiilset materjali, 200 miljonit valku, plasma juhtimine 10 kHz, juhendaja igale õpilasele. See ei ole raiskamine; see on uue võimekuse loomine.
3. **Praegune hind ei ole lõplik hind.** 280 korda odavam alla kahe aastaga, 142 korda väiksem mudel sama läve jaoks, riistvara veel AI-native ei ole, aju näitab 20 vatti võimalikkust. Aururongi söearve ei olnud raudtee lõplik arve.
4. **Kogukulu otsustab kasutus, mitte tehnoloogia üksi.** Tagasilöök on reaalne. Kui säästetud aeg ja raha läheb uueks rämpsuks, on süüdlane valik, mitte tööriist. Kui see läheb maaeluks, õppimiseks ja vähemaks sõiduks, on AI üks säästlikumaid asju, mis inimesel olla saab — umbes 11 kWh aastas kohaliku mudeli stsenaariumis.
5. **Aus piir jääb:** andmekeskuste kasv on reaalne, frontier on kallis, ettevõtete numbrid vajavad auditit ja 5% heitekärbe ei päästa kliimat üksi. Kaitse, mis neid ei tunnista, ei ole kaitse, vaid propaganda — ja propaganda on see, mille vastu see fail kirjutatud on.

---

## 6. Otsingulogi

Meetod: browser.search, ingliskeelsed päringud, eelistatud peer-reviewed (Nature, Science, Scientific Reports), ametlikud (IEA, Stanford AI Index, ECMWF kokkuvõtted) ja ettevõtete esmaallikad koos kriitiliste ümberarvutustega. Kuupäev: 2026-12-20.

| # | Päring (EN) | Kasutatud tulemus |
|---|---|---|
| 1 | Google DeepMind AI data centre cooling energy reduction 40 percent study | −40% jahutus, −15% PUE overhead, 2018 autonoomne −30% |
| 2 | GNoME DeepMind 2.2 million new crystals 380000 stable materials Nature 2023 | Nature 2023, 381 000 stabiilset, 736 realiseeritud |
| 3 | AlphaFold 200 million protein structures drug discovery time saving | 130 000 → 200M; Haasi uuring: ravimini veel mitte |
| 4 | GraphCast weather forecast energy consumption vs supercomputer ECMWF HRES | alla 1 min TPU vs tund; AIFS umbes 1/1000 energiat |
| 5 | precision agriculture AI fertilizer pesticide reduction percent study | ülevaade: väetis −15–30%, pestitsiid −20–40%, vesi +25–40% |
| 6 | AI logistics route optimization fuel saving percent UPS ORION miles saved | 100M miili, 10M gallonit, 100 000 t CO2 aastas |
| 7 | GitHub Copilot productivity study 55 percent faster task completion | RCT 95 inimest, 55,8% kiiremini |
| 8 | AI tutor Harvard physics study learning gains double active learning 2024 Kestin | RCT 194, mediaanne juurdekasv üle 2x, 49 vs 60 min |
| 9 | cost per token LLM decline 280 fold Stanford AI Index 2025 | 20 USD → 0,07 USD / M tokenit, 280x |
| 10 | IEA Energy and AI 2025 AI emissions savings potential 5 percent | 415 TWh 2024; 2035 potentsiaal umbes 5%; hooned 300 TWh |
| 11 | DeepMind wind power forecast increase value 20 percent Google | 700 MW, 36 h ette, väärtus +20% |
| 12 | neuromorphic chip Intel Loihi energy efficiency brain 20 watts | Loihi 2–3x, kiibi sees kuni 1000x; aju umbes 20 W |
| 13 | ChatGPT writing productivity experiment MIT Noy Zhang | Science 2023: aeg −40%, kvaliteet +18% |
| 14 | Estonia e-government digital signatures saving 2 percent GDP | digiallkiri 2% SKP, X-Road 844 tööaastat |
| 15 | Jevons paradox rebound effect AI efficiency energy consumption | tagasilöök, backfire võimalik, mitte paratamatu |
| 16 | Phi-3 mini 3.8 billion parameters MMLU 60 percent small model | 540B → 3,8B, 142x väiksem |
| 17 | Koomey law computations per kilowatt hour doubling 1.57 years | 1,57 a (1946–2009), hiljem umbes 2,6 a |
| 18 | DeepMind fusion plasma control reinforcement learning Nature 2022 | TCV tokamak, 19 mähist, 10 kHz, kaks tilka |
| 19 | video conferencing vs flying emissions saving percent | virtuaalkonverents −94% jalajälg (2021 LCA) |

**Otsimata / nõrk koht:** sõltumatud auditid ettevõtete säästunumbritele (Google, UPS) puuduvad avalikult; põllumajanduse numbrid on ülevaated, mitte üks suur RCT; kohaliku mudeli tegelik vattide mõõtmine konkreetse seadme peal on siin arvutus, mitte mõõtmine. Järgmine samm: mõõta üks kohalik mudel päris riistvaral (W, token/s) ja võrrelda pilve vastusega.
