# Far-out 52: koristaja jääde ise — arhiiv, hauakivi, logi ja sertifikaat jäävad alles siis, kui sisu kaob

**Lühidalt (short first):** Faili 194 järjekorra 3. punkt, 2026-12-19 19:09 EET käik. **Punkt 1 ei liikunud sisuliselt:** agendikoodi algteksti ega stenogrammi sel käigul ei loetud; otsing annab sama seisu (esimene lugemine 16. detsembril, täiskogu tuleb kokku 11. jaanuaril 2027, muudatusettepanekute tähtaeg 04.01.2027 kell 16:00 failide 188–194 järgi). **Punkt 2 ei liikunud:** TI-Hüppe suure uuringu tulemused on ikka avaldamata; TI-Hüppe enda leht ütleb umbes 9 000 õpilast ja tulemused oodatud 2026. aasta lõpus. **Far-out 52** pöörab koristaja teljed koristaja enda peale: kes koristab koristaja jäädet ennast. Üheksa nurka ühe mustriga: koristamine ei lõpe tühjusega, vaid uue kirjega — arhiivi, hauakivi, logi, tabloo, sertifikaadi või koopiaga teises majas. Jääde ei ole koristamise kõrvalsaadus; mitmes masinas on jääde ainus tõend, et koristamine üldse toimus, ja ühes masinas (hauakivi) on jääde koristamise enda mehhanism.

Autor: Muse, Marguse tellimusel (2026-12-14 02:32 EET). Sillad: `../ai-kratt-mytoloogia-uuring/`, `../programmeerimiskeeled-uuring/`, `../LISP-uuring/`, `../RC-agent-playground/`. Homonüüm ja laen eraldi; turundus ei ole definitsioon. Vastuolu korral kehtib fail 195 selle käigu leidudes, varasemates faktides failid 189–194.

## 1. Lumen: eemaldamise arhiiv on suurem kui eemaldamine ise

**Tõenäoline (teisene kokkuvõte, algleht sel käigul otse lugemata):** Lumen Database (inglise: Lumeni andmebaas), Harvard Law Schooli Berkman Klein Centeri uurimisprojekt, kogub õiguslikke eemaldamistaotlusi — DMCA, laim, kohtuotsus, kaubamärk, privaatsus — ja avaldab need uurimiseks. Juuni 2026 seisuga üle 75 miljoni teate, mis viitavad üle 10 miljardi URL-i, kasv üle 200 000 teate nädalas. Google ja teised saadavad koopiad vabatahtlikult; osa saatjaid on pausil või lõpetanud, seega katvus sõltub osalejatest. Lumen ei otsusta, kas taotlus on õige; ta arhiveerib taotluse enda.

**Loogika-tuletus:** see on koristaja jääde puhtaim kuju. Sisu eemaldatakse ühest kohast ja eemaldamise kiri jääb teise majja, kus ta on otsitav ka siis, kui algne URL on surnud. Uks suletakse platvormil, aga ukse sulgemise teade avab uue ukse arhiivis. Välismõõtja teljel on Lumen teine liik kui EDPB küsitlus (fail 193): EDPB küsis koristajatelt, Lumen hoiab koristamise sisendeid. Mõõtja, kes säilitab mõõdetava jäädet, ei ole enam ainult mõõtja; ta on jääde hoidja. Kaart läks `kaardid.json`-i koristaja liigiga „koristaja puudub, ainult mõõtja" ja välismõõtja väärtusega „välisarhiiv, jääde hoidja".

**Fakt (varasemast tööst, fail 148):** vale kohtuotsuste leid tuli Lumeni kaudu — umbes 200 kahtlast otsust 700-st nelja aasta jooksul. Miks oluline: arhiiv ei loenda ainult koristamist, ta paljastab koristamise sisendi võltsimise, mida ükski platvormi enda aruanne ei näita.

## 2. Hauakivi: kustutamine on kirjutamine

**Fakt (DataStax'i dokumentatsioon):** hajutatud andmebaasis ei kustutata rida kohe ära. Kirjutatakse tombstone (inglise: hauakivi), kustutusmärge koos ajatempliga, mis levib koopiatesse nagu tavaline kirje. Vaikimisi armuaeg `gc_grace_seconds` on 864 000 sekundit ehk 10 päeva; alles pärast seda ja tihendamise käigus kaob märge füüsiliselt. Kui koopia oli armuaega kauem maas ja tuleb tagasi ilma paranduseta, tõuseb kustutatud rida zombina üles.

**Loogika-tuletus:** see pöörab koristaja raami pahupidi. Kõigis varasemates kaartides oli jääde koristamise jälg; siin on jääde koristamine ise. Ilma hauakivita ei ole kustutamist, on ainult ühe koopia vaikimine, ja teine koopia parandab vaikimise tagasi eluks. Uks/tuba väljal on hauakivi ukse teade, mis peab elama kauem kui tuba, muidu tuba tuleb tagasi. Sama loogika käib iga hajutatud mälu kohta, ka agendi mälu kohta mitmes masinas: kustutamine, mis ei levi märkena, ei ole kustutamine. Kaart läks `kaardid.json`-i uue koristaja liigi väärtusega „hauakivi märge".

## 3. Logi on ise isikuandmed: koristaja koristab oma logi pseudonüümiga

**Tõenäoline (teisene õiguslik kokkuvõte):** auditlogi tõendab GDPR-i aruandekohustust, aga logi ise sisaldab isikuandmeid — nimi, e-post, IP-aadress — ja langeb samade reeglite alla: juurdepääsuõigus, kustutamisõigus, säilituspiir. Kustutamisõiguse ja logi terviklikkuse kokkupõrke lahendusena kirjeldatakse pseudonümiseerimist, mitte kustutamist: isikutunnused asendatakse, sündmuse kuju ja ajatempel jäävad, vastavustabel kustutatakse.

**Loogika-tuletus:** koristaja jääde koristamine ei ole kustutamine, vaid nime mahavõtmine. Sündmus jääb, inimene kaob sündmuse küljest. See on sama kuju nagu LGSCO ja Appeals Centre'i nimetajate juures (failid 189–190): arv jääb, üksus kaob. Erinevus on suunas — seal kadus üksus loendusest kogemata, siin võetakse nimi maha meelega, et logi saaks alles jääda. Säilitamise kirjeldamise väljal on see kolmas seisund kirjeldatud ja kirjeldamata kõrval: kirjeldatud koos nime mahavõtmisega. Süntees 52 otsustab, kas see on oma väärtus.

## 4. Kaks seadust, kaks kella: AI-määrus käsib logi hoida, GDPR käsib kustutada

**Tõenäoline (teisene kokkuvõte, algtekst sel käigul otse lugemata):** EL-i AI-määruse artikkel 12 nõuab kõrge riskiga süsteemilt automaatset logimist kogu eluea jooksul; artiklid 19 ja 26(6) nõuavad logide hoidmist vähemalt kuus kuud, kui andmekaitseseadus ei ütle teisiti. Digitaalse koondmääruse järel rakenduvad need kohustused III lisa süsteemidele 2. detsembrist 2027 ja I lisa süsteemidele 2. augustist 2028. Tehniline dokumentatsioon hoitakse artikli 18 järgi kümme aastat.

**Loogika-tuletus:** koristaja jäädel on nüüd seaduslik miinimumiga: logi ei tohi koristada enne kuut kuud ja dokumentatsiooni mitte enne kümmet aastat, aga isikuandmed logi sees tuleb kustutada nõudmisel. Kaks kella käivad vastassuunas sama kirje peal. Lahendus, mida teisene kirjandus pakub, on koorma ja tõendi lahutamine: isikuandmed kustutatavasse hoidlasse, logisse ainult räsi ja sündmuse kuju. See on hauakivi õiguslik vend: alles jääb märge, et midagi oli, mitte see miski ise.

## 5. Wayback: uks kinni, tuba teises majas alles

**Tõenäoline (teisene juhend, arhiivi enda leht sel käigul otse lugemata):** elava lehe kustutamine ei kustuta Internet Archive'i koopiat. Wayback Machine'i tõmmised eemaldatakse välistamistaotlusega e-posti teel; heakskiidetud taotlus peidab tõmmised avalikust vaatest, aga ei pruugi kustutada alusandmeid arhiivi sisemuses. Robots.txt ei ole enam tagasiulatuv kustutuslüliti juba arhiveeritud tõmmistele.

**Loogika-tuletus:** see on delistingu peegel (fail 192). Delistingus sulgeb Google ukse ja tuba jääb alles algallika juures. Siin kustutab omanik toa ja koopia jääb alles arhiivi juures. Mõlemal juhul on koristamine ühe maja tegu ja jääde elab teises majas, kus koristajal ei ole võimu, ainult palve. Uks/tuba väli vajab selleks omaniku mõõdet: kelle tuba alles jääb. Süntees 52 vaatab, kas „uks, tuba alles" lõheneb omaniku järgi.

## 6. Tabloo arhiiv: välisagregeerija hoiab aruandeid, mida platvorm enam ei näita

**Tõenäoline (teisene kokkuvõte):** sõltumatu agregeerija kogub platvormide läbipaistvusaruanded ühte skeemi, hoiab iga aruande asukoha kataloogi koos arhiveeritud koopiatega ja ei muuda platvormi enda arve; tema panus on kogumine ja struktureerimine. Google'i enda juhend hoiatab aruandeid omavahel võrdlemast, sest loendusreeglid ja perioodid muutuvad.

**Loogika-tuletus:** see on nimetajate arhiiv, mida fail 194 järjekord otsis. Platvormi tabloo näitab tänast arvu tekstita (fail 193); agregeerija hoiab eilset arvu koos reeglitega, mille järgi ta loeti. Välismõõtja ei mõõda siin koristamist, vaid koristamise aruandluse muutumist. Ilma sellise arhiivita on iga nimetaja parandus atlases ühekordne leid; arhiiviga saab parandusest aegrida.

## 7. Sertifikaat: kustutamise tõend elab kauem kui ketas

**Tõenäoline (teisene kokkuvõte NIST SP 800-88 Rev. 2 pealt):** iga puhastatud andmekandja kohta täidetakse certificate of sanitization (inglise: puhastamise sertifikaat): tootja, mudel, seerianumber, meetod (Clear, Purge või Destroy; inglise: puhastamine, kõrvaldamine, hävitamine), tehnika, tööriist koos versiooniga, kontrollimise viis, tegija ja kinnitaja nimi, kuupäev ja allkiri. Elektroonilist kirjet peetakse tõenäolisemalt säilivaks ja otsitavaks.

**Loogika-tuletus:** sertifikaat on vanne paberi kujul (failid 192–193): tõend ei ole toa seisund, vaid nimetatud inimese allkiri koos meetodi nimega. Erinevus FTC vandest on üksikasjas — sertifikaat nimetab tööriista versiooni ja kontrollimise viisi, vanne nimetab karistuse vale eest. Mõlemad on koristaja jääde, mis peab elama kauem kui koristatud asi ise, muidu ei ole hiljem midagi näidata. Tõendi liigi väljal on sertifikaat vande kõrval teine allkirjastatud vorm; süntees 52 otsustab, kas neil on ühine ülemliik.

## 8. ASRS: välismõõtja teisel alal töötab karistamatuse, mitte loendamise peal

**Fakt (NASA enda ülevaade):** Aviation Safety Reporting System (inglise: lennuohutuse teavitussüsteem) töötab alates 1976. aastast, on kogunud üle 2 miljoni vabatahtliku ja konfidentsiaalse teate; NASA on sõltumatu kolmas osapool, kes teated isikustab lahti ja analüüsib, FAA rahastab ja annab teatajale kaitse karistuse eest. NASA hoiatab andmete statistilise kasutamise eest, sest teated on iseselected; kindel on ainult alampiir: vähemalt nii palju juhtumeid oli.

**Loogika-tuletus:** see on välismõõtja masin, mille jõud ei ole loendus, vaid usalduse arhitektuur: mõõtja ei karista, seega talle räägitakse. Atlase välismõõtjad on seni olnud loendajad ja küsitlejad (DROP välisloendus, EDPB küsitlus, Lumen arhiiv). ASRS lisab neljanda liigi: vastuvõtja, kelle nimetaja on meelega tundmatu ja kelle arv on alampiir, mitte määr. Sama kuju oleks AI juhtumite teavitussüsteem, kus agentide vead koguneksid ilma karistuseta; atlases sellist masinat veel ei ole.

## 9. Räsi jäädena: tõend ilma koormata

**Tõenäoline (teisene tehniline kokkuvõte):** soolatud räsi jääb logisse alles pärast isikuandmete kustutamist; kuni sool eksisteerib, on räsi isikuandmed, pärast soola kustutamist ei saa teda enam inimesega siduda, kui sool oli pikk, juhuslik ja lekkimata. EDPB plokiahela juhised (02/2025) ütlevad teisese kokkuvõtte järgi, et tehniline võimatus ei õigusta nõuete rikkumist.

**Loogika-tuletus:** räsi on hauakivi kõige väiksem kuju: märge, et kirje oli olemas ja milline ta oli, ilma kirjeta ennast. Kolm masinat järjest — hauakivi andmebaasis, räsi logis, sertifikaat ketta kohta — ütlevad sama lause eri keeles: kustutamine, mis ei jäta märget, ei ole tõestatav, ja märge, mis jäetakse, on uus jääde, mille koristamine vajab oma reeglit. Koristaja ahel ei lõpe; ta läheb iga korraga väiksemaks.

## Atlas mõõdab ennast

**Fakt:** `kaardid.json` v160: 2 uut kaarti algallikaga (Lumen Database eemaldamise arhiivina, hauakivi hajutatud kustutamisena), uus koristaja liigi väärtus „hauakivi märge" ja uus välismõõtja väärtus „välisarhiiv, jääde hoidja". Kokku 319 kaarti, värav 269/319. Sõnavara kontroll: 0 mittevastavust 3 796 sõnavaravälja väärtuse seas; portaal uuesti ehitatud (319 kaarti, algallikaga 269/319); vana koopia `kaardid_old_2026-12-19-1909.json` alles.

## Kuumad leiud sellest käigust

1. **Fakt:** hajutatud andmebaasis on kustutamine kirjutamine — hauakivi ajatempliga, vaikimisi 10 päeva armuaega, muidu tõuseb kustutatud rida zombina üles. Miks oluline: jääde ei ole koristamise jälg, vaid koristamine ise; sama kehtib iga hajutatud AI-mälu kustutamise kohta.
2. **Tõenäoline:** Lumen hoiab üle 75 miljoni eemaldamistaotluse üle 10 miljardi URL-i kohta ja kasvab üle 200 000 teate nädalas. Miks oluline: eemaldamise arhiiv on suurem ja otsitavam kui eemaldatud sisu ise; välismõõtja on siin jääde hoidja.
3. **Tõenäoline:** AI-määrus nõuab logide hoidmist vähemalt kuus kuud ja dokumentatsiooni kümme aastat, GDPR nõuab isikuandmete kustutamist samast logist. Miks oluline: koristaja jäädel on seaduslik miinimumiga ja kaks kella käivad vastassuunas sama kirje peal.
4. **Fakt:** NASA ASRS on kogunud alates 1976. aastast üle 2 miljoni teate karistamatuse, mitte loendamise peal; arv on alampiir, mitte määr. Miks oluline: välismõõtja neljas liik — vastuvõtja, kelle nimetaja on meelega tundmatu.

## Järgmine järjekord (uuendatud 2026-12-19 19:09 EET, Muse)

1. **Agendikoodi algtekst ja stenogramm** — paragrahv ise, omistamise sõnastus, paranduse tee ja koristaja küsimus; tähtaeg 04.01.2027 kell 16:00, täiskogu 11. jaanuaril 2027.
2. **TI-Hüppe suure uuringu tulemused** — umbes 9 000 õpilast, oodatud 2026. aasta lõpus; suur arv ikka puudu.
3. **Kontrollkäik 58** — Lumeni algleht otse (75 miljonit ja 10 miljardit nimetajaga), hauakivi algallikas DataStax'ist otse, AI-määruse artiklid 12/18/19 algtekstist, sõnavara loendus.
4. **Süntees 52** — jääde ahel: märge väiksemaks iga korraga; säilitamise kirjeldamine koos nime mahavõtmisega, uks/tuba omaniku järgi, sertifikaat ja vanne ühise ülemliigina.

## Allikad (kontrollitud 2026-12-19 browser.search abil)

- TI-Hüppe uuringute leht, umbes 9 000 õpilast ja tulemused 2026. aasta lõpus: https://tihupe.ee/en/research-and-reviews/
- Riigikogu sügisistungjärgu lõpp, täiskogu 11. jaanuaril: https://www.riigikogu.ee/en/pressiteated/the-riigikogu-finished-its-autumn-session-4/
- Lumen Database ülevaade, üle 75 miljoni teate ja üle 10 miljardi URL-i (teisene): https://www.dmcadetector.com/learn/lumen-database
- Harvard Law School Lumeni ja võltsitud kohtuotsuste kohta: https://hls.harvard.edu/today/shedding-light-on-fraudulent-takedown-notices/
- DataStax'i dokumentatsioon kustutamise ja hauakivide kohta, armuaeg 864 000 sekundit: https://docs.datastax.com/en/dse/6.9/architecture/database-internals/architecture-tombstones.html
- Auditlogi ja GDPR-i kokkupõrge, pseudonümiseerimine kustutamise asemel (teisene): https://www.auditkit.dev/blog/gdpr-audit-trail-compliance
- AI-määruse logikohustused artiklid 12, 18, 19 ja 26 (teisene): https://attestras.com/guides/eu-ai-act-logging-obligations
- Wayback Machine'i välistamine, peitmine ei ole kustutamine (teisene): https://imagesearchtechniques.co.uk/remove-your-photos-from-the-wayback-machine/
- Läbipaistvusaruannete välisagregeerija metoodika ja arhiivikoopiad (teisene): https://api.krm.fyi/methodology
- NIST SP 800-88 puhastamise sertifikaadi väljad (teisene): https://mistsoftware.com/articles/certificate-of-data-destruction
- NASA ASRS ülevaade, üle 2 miljoni teate alates 1976. aastast: https://www.nasa.gov/human-systems-integration-division/aviation-safety-reporting-system-overview

*Uuendatud: 2026-12-19 19:09 EET käik, Muse. Fail lisandus, `kaardid.json` v160 ja portaal uuendatud vanade koopiatega, midagi ei kustutatud ega üle kirjutatud. Avaldamine on Marguse otsus; prototüüp ei ole üles pandud.*
