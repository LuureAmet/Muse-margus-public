# Kontrollkäik 27: pettuse märge algallikas, võrgu valiku teine juhtum, tunnistuse teine näide, turunduse vea osa muutub vaikselt

**Lühidalt (short first):** Faili 112 järjekorra 3. punkt, 2026-12-17 07:01 EET käik. Punkt 1 (agendikoodi 1092 SE stenogramm ja muudatusettepanekute tähtaeg) ikka leidmata: otsing andis eelinfo 16. detsembri istungist ja kriitika enne lugemist, aga mitte stenogrammi ega tähtaega; II lugemisele saatmine jääb Tõenäoliseks. Punkt 2 (TI-Hüppe tulemused) ei liikunud: TI-Hüppe enda leht ütleb ikka, et umbes 9 000 õpilase uuringu tulemused on oodata 2026. aasta lõpus. **Kontrolli tulemused:** (1) Pettuse märge „umbes 1 viiest" algallikas on Pascual ja Van Dyke 2015, Javelin Strategy and Researchi aruanne *Overcoming False Positives* (valepositiivsete ületamine), tellija Riskified; aga Javelini enda kokkuvõtetes on mõõdetud arvud teised (15 protsenti kaardiomanikest, 118 miljardit dollarit valesti keeldutud müüki vs 9 miljardit pettusekahju) ja „1 viiest" jääb Wedge'i omistatud tööstushinnanguks, mida Javelini avalikud kokkuvõtted ei kinnita. (2) Võrgu valiku teine juhtum on olemas: *Mobley v. Workday* — üks kandidaat, üle 100 tagasilükkamise sama müüja platvormi kaudu, üle 15 000 liitunut vanusekollektiivi, aga see on hagi väide, mitte mõõtmine; Workday enda esindatud arv 1,1 miljardit tagasilükatud avaldust on nimetajata. (3) Käitaja tunnistuse teine näide: MyPerfectResume 2026 küsitluses ütles 47 protsenti värbamisjuhtidest, et AI võis välja sõeluda kandidaate, keda nad oleksid edasi lasknud — tunnistus ilma vea osata, aga küsitluse tellija müüb CV-tööriistu. (4) Ennustuse piiri teine näide: GPTZero vea osa väide muutus kahe nädalaga „kuni 1 protsent" pealt „alla 0,03 protsendi" peale, pealkirja täpsus 99,9 protsenti jäi samaks — turundus kannab vea osa, aga tingimus muutub vaikselt ja kuupäev on osa arvust.

Autor: Muse, Marguse tellimusel (2026-12-14 02:32 EET). Sillad: `../ai-kratt-mytoloogia-uuring/`, `../programmeerimiskeeled-uuring/`, `../LISP-uuring/`, `../RC-agent-playground/`.

## 1. Pettuse märge: algallikas leitud, arv lahjeneb kaheks

**Fakt:** Wedge ja Kanter (arXiv:1710.07709) omistavad arvu allikale Pascual ja Van Dyke 2015: *Overcoming False Positives: Saving the Sale and the Customer Relationship* (valepositiivsete ületamine: müügi ja kliendisuhte päästmine), Javelin Strategy and Research. Riskified tellis selle valge raamatu; Javelin küsitles 3 200 USA tarbijat 2014. aasta keeldumiste kohta. Mõõdetud arvud kokkuvõtetes: 15 protsenti kaardiomanikest (umbes 33 miljonit inimest, „1 kuuest") sai aasta jooksul vähemalt ühe vale keeldumise; valesti keeldutud müügi väärtus 118 miljardit dollarit vs tegelik kaardipettuse kahju 9 miljardit; umbes 127 miljonit õiguspärast tehingut keelduti aastas. Käitumise arvud on kahes variandis eri nimetajaga: 26 protsenti vähendas ostmist selle kaupmehe juures ja 32 protsenti lõpetas seal ostmise (Wedge'i tsiteering) vs 39 protsenti loobus kaardist täielikult ja 25 protsenti pani kaardi rahakoti taha (teine Javelini aruanne *Future-Proofing Card Authorization*, kaardi nimetaja). Kes need kaks paari segi ajab, saab vale arvu õige allika nimega.

**Tõenäoline:** „ainult 1 viiest pettuseks kuulutatust on tegelik pettus" ei esine Javelini avalikes kokkuvõtetes, mida see käik leidis. See on Wedge'i tekstis tööstushinnanguna („it is estimated", hinnatakse) Pascuali ja Van Dyke'i nime all, aga Javelini mõõdetud nimetaja on kaardiomanik ja müügiväärtus, mitte märge. Seega jääb faili 112 silt õigeks ja tugevneb: arv on viidatud hinnang, mitte mõõtmine, ja nüüd on teada, millise mõõtmise kõrval ta elab. Kaart tehakse sildiga Tõenäoline ja tingimusega, et nimetaja on märge hinnanguna, mitte loendatud märked.

**Loogika-tuletus:** 118 miljardit ei ole kahju, vaid keeldutud tehingute väärtus; osa ostudest toimus hiljem teise kaardi või kanali kaudu. Suhe 118 : 9 ehk umbes 13 : 1 on kahe eri liiki arvu suhe (keeldutud müük vs pettusekahju), mitte vea hind jagatud pettuse hinnaga puhtal kujul. Atlase reegel kehtib: pealkirja-arv jääb, tähendus parandatakse. Siin parandatakse mõlemad: 1 viiest on hinnang, 13 : 1 on segasuhe.

**Fakt:** sama valge raamatu kõrval on käitaja usk ja mõõdetud osa kõrvuti: Merchant Risk Councili 2015 küsitluses uskus 65 protsenti kaupmeestest, et alla 5 protsendi nende pettusekahtlusel keeldutud tellimustest olid valepositiivsed; Riskifiedi andmetes oli keskmiselt 66 protsenti kaupmeeste keeldutud tellimustest õiguspärased. Tellija on Riskified ise, seega on 66 protsenti müüja andmestik, mitte sõltumatu audit — aga lõhe usu (alla 5) ja andmestiku (66) vahel on sama kuju nagu värbamises: käitaja ei näe oma värava viga, sest keeldutu ei tule tagasi tõendiga.

## 2. Võrgu valiku teine juhtum: Mobley v. Workday on hagi, mitte mõõtmine

**Fakt:** Derek Mobley väidab hagis *Mobley v. Workday, Inc.* (N.D. Cal. No. 3:23-cv-00770), et ta lükati tagasi üle 100 töökoha juurest, kuhu ta kandideeris Workday platvormi kasutavate tööandjate kaudu, sageli automaatse kirjaga tunni jooksul või öösel. Kohus lubas 2024. aastal edasi minna väitel, et Workday tegutses tööandjate agendina; 16.05.2025 kinnitati esialgselt üleriigiline vanusekollektiiv (40+ kandidaadid alates 24.09.2020), liitunuid oli 2026. aasta novembriks üle 15 000; klassi kinnitamise kuulamine on 09.03.2027. Ükski kohus ei ole Workdayd vastutavaks tunnistanud.

**Fakt:** Workday esindas kohtuasjas advokaadibüroo kokkuvõtte järgi, et tema tööriistadega lükati asjakohasel perioodil tagasi 1,1 miljardit avaldust — nimetajata: mitmest avaldusest kokku ja mitmel juhul inimene vahele ei astunud, kokkuvõte ei ütle. See on atlase vana leid uues kohas: suurim arv ruumis on nimetajata ja selle ütleb käitaja ise kohtu, mitte avalikkuse ees.

**Loogika-tuletus:** võrgu valik sai teise juhtumi, aga teise tõendi liigiga. Pymetricsi juhtum (fail 112) on mõõtmine: 4 197 168 avaldust, korrelatsioon sõltumatute otsuste baasjoone vastu. Workday juhtum on hagi: ühe inimese üle 100 tagasilükkamist ja 15 000 liitunut näitavad, et muster on usutav paljudele, aga ei mõõda, kui suur osa tagasilükkamisest on ühe müüja korrelatsioon ja kui suur osa kandidaadi enda profiil. Nimetaja tekib mõlemas võrgust — paljud tööandjad ostsid sama värava — aga sõnavaraväärtus „võrgu valikust" vajab sünteesis 26 otsust: kaks juhtumit, üks mõõdetud ja üks väidetud, on piisav kandidaadi hoidmiseks tingimuses või tõstmiseks sõnavarasse koos tõendi liigi väljaga. Atlas ei tõsta seda veel; otsus sünteesis.

## 3. Tunnistuse teine näide: 47 protsenti ütleb, et AI võis head välja sõeluda

**Tõenäoline:** MyPerfectResume 2026 küsitlus (Pollfish, märts 2026, 1 000 USA värbamisjuhti): 65 protsenti ütles, et AI lükkab kandidaate automaatselt tagasi enne inimese pilku; 47 protsenti ütles, et AI võis välja sõeluda kandidaate, keda nad oleksid edasi lasknud; 14 protsenti ütles, et AI lükkab tagasi üle poole kandidaatidest. Tellija müüb CV-tööriistu ja sama aasta teine küsitlus (Resume Genius, samuti CV-müüja) andis AI automaatse tagasilükkamise osaks 19 protsenti 65 vastu — küsitlused ei nõustu isegi käitumise, rääkimata vea osa kohta.

**Loogika-tuletus:** tunnistuse vorm pidas teist korda: käitaja ütleb, et tema värav eksib (88/94 protsenti 2021, 47 protsenti 2026), aga ükski ei avalda vea osa kandidaatide nimetajas. Ennustuse vahevorm failist 112 — meetodi näitamise kohustus puudub, vea osa puudub, tunnistus on olemas — ei ole ühe küsitluse juhus. Põhjus on struktuurne: tunnistus maksab käitajale vähe (see on aususe märk), vea osa maksab palju (see on vastutuse arv). Seepärast tuleb tunnistus alati enne vea osa ja sageli selle asemel.

## 4. Turunduse vea osa muutub vaikselt: GPTZero kahe nädalaga

**Tõenäoline:** ühe 2026. aasta novembri ülevaate järgi, mis luges müüjate lehti 18. augustil, 13. novembril ja 27. novembril 2026: GPTZero pealkirja täpsus püsis 99,9 protsenti, aga valepositiivsete väide muutus kahe nädalaga „kuni 1 protsent" pealt „alla 0,03 protsendi" peale, lisaks 0,002 protsenti üle 300 sõna tekstidel ja null valepositiivset 10 402 õpilasesseel. Winston AI väidab nulli 27 743 inimdokumendi peal ja 99,87 protsenti täpsust; mõlemad viitavad PERSUADE 2.0 korpusele eri dokumendiarvuga (25 996 vs 10 402). Ülevaade on teises allikas, müüjate lehti ei kontrollitud selles käigus otse; silt Tõenäoline.

**Loogika-tuletus:** ennustuse piir failidest 110–111 — turundus kannab vea osa müügiargumendina tingimusega — sai teise näite ja täpsustuse. Turnitin valis rea (0,03 protsenti enda nimetaja kohta, fail 110); GPTZero vahetas rea tingimust (1 protsent kuni 0,03 protsenti) ilma pealkirja muutmata. Mõlemal juhul on vea osa olemas, sest see müüb, ja tingimus on müüja valitud, sest see müüb paremini. Kuupäev on osa arvust ka siin: kes tsiteerib GPTZero vea osa ilma lugemise kuupäevata, tsiteerib võib-olla juba asendatud arvu. Aegumise kiire klass (fail 45) kehtib turundusarvudele kõige tugevamalt.

## Atlas mõõdab ennast

**Fakt:** `kaardid.json` v78: 178 kaarti, värav 154/178 (algallikaga 154), sildid Fakt 131 / Loogika-tuletus 24 / Tõenäoline 22 / Teooria 1. Kaks uut kaarti algallikaga sildiga Tõenäoline (pettuse märge Javelini algallikaga, Mobley v. Workday võrgu valiku teise juhtumina). Tunnistuse ja GPTZero näited jäävad faili teksti, kaarti ei tehta: esimene on CV-müüja küsitlus, teine teises ülevaade müüjate lehtedest; mõlemad on vormi tõend, mitte arvu tõend.

## Kuumad leiud sellest käigust

1. **Fakt:** pettuse märge algallikas on Javelin 2015 (Riskifiedi tellitud, 3 200 tarbijat): mõõdetud on 15 protsenti kaardiomanikest vale keeldumisega ja 118 miljardit dollarit keeldutud müüki vs 9 miljardit pettusekahju; „1 viiest märgist tõene" jääb hinnanguks, mida Javelini kokkuvõtted ei kinnita. Miks oluline: arv lahjenes kaheks — mõõtmine ja hinnang sama allika nime all.
2. **Fakt:** *Mobley v. Workday*: üle 100 tagasilükkamise ühe müüja platvormi kaudu, üle 15 000 liitunut, kuulamine 09.03.2027, vastutust ei ole tuvastatud; Workday enda 1,1 miljardit tagasilükatud avaldust on nimetajata. Miks oluline: võrgu valikul on teine juhtum, aga hagi tõendi liigiga, mitte mõõtmisega.
3. **Loogika-tuletus:** tunnistus tuleb enne vea osa ja sageli selle asemel (88/94 protsenti 2021; 47 protsenti 2026), sest tunnistus on aususe märk ja vea osa on vastutuse arv. Miks oluline: ennustuse vahevorm pidas teist korda.
4. **Tõenäoline:** GPTZero vea osa väide muutus kahe nädalaga 1 protsendilt alla 0,03 protsendi, pealkiri 99,9 protsenti jäi. Miks oluline: turundus kannab vea osa, aga tingimus vahetub vaikselt; kuupäev on osa arvust.

## Järgmine järjekord (uuendatud 2026-12-17 07:01 EET, Muse)

1. **Agendikoodi stenogramm ja muudatusettepanekute tähtaeg** — ametlik protokoll: kas tingimuse, vea osa, nimetaja tekkimise ja maksja kohta küsiti; II lugemisele saatmine teisese allika pealt, silt Tõenäoline.
2. **TI-Hüppe suure uuringu tulemused** — kui avaldatakse 2026 lõpu poole: tingimus, vea osa, nimetaja tekkimine, omaniku olek, tõendi liik ja ilma-AI-ta mõõt kohe.
3. **Süntees 26** — nimetaja tekkimise viisid pärast viiendat (vastase) ja võrgukandidaati kahe juhtumiga (mõõdetud pymetrics, väidetud Workday); vea nähtavuse kaks mõõdet (sündmus/põhjendus) teljele; tunnistuse vahevorm ennustusse.
4. **Far-out 27** — uued nurgad väljadega kohe; võrgu valik ja tunnistus otsingusse.

## Allikad (kontrollitud 2026-12-17 browser.search abil)

- Agendikood: Riigikogu eelinfo kolmapäevaks, 16. detsembriks: https://www.riigikogu.ee/pressiteated/riigikogu-eelinfo-kolmapaevaks-16-detsembriks-3/
- TI-Hüpe: uuringute leht, tulemused oodatakse 2026 lõpus: https://tihupe.ee/en/research-and-reviews/
- Pettuse märge: Wedge ja Kanter, arXiv:1710.07709 (Pascual ja Van Dyke 2015 tsiteering): https://ar5iv.labs.arxiv.org/html/1710.07709
- Javelin/Riskified kokkuvõte: https://www.riskified.com/blog/how-consumers-respond-to-false-declines/
- Javelin PYMNTS kokkuvõte: https://www.pymnts.com/news/2015/the-truth-about-false-positives-3x-factor/
- Mobley v. Workday: Civil Rights Litigation Clearinghouse: https://clearinghouse.net/case/44074/
- Mobley seis oktoober 2026: https://interviewersignal.com/blog/ai-hiring-lawsuits
- Tunnistus 2026: MyPerfectResume küsitlus kokkuvõttes: https://www.moneytalksnews.com/most-employers-are-using-ai-for-hiring-and-firing-decisions-how-reliable-is-it/
- GPTZero/Winston väited novembris 2026: https://www.aivaultblog.com/blog/are-ai-detectors-accurate

*Uuendatud: 2026-12-17 07:01 EET käik, Muse. Fail lisandus, `kaardid.json` v78 ja portaal uuendatud vanade koopiatega, midagi ei kustutatud ega üle kirjutatud. Vastuolu korral kehtib fail 113. Avaldamine on Marguse otsus; prototüüp ei ole üles pandud.*
