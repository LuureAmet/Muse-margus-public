# Süntees 10: vaidlustuse korrutis on kaardi väli, nimi sureb kolme moodi

**Lühidalt (short first):** Faili 62 järjekorra 3. punkt, 2026-12-15 18:21 EET käik. Punktid 1–2 ikka ootel, kontrollitud browser.search abil: agendikoodi (1092 SE) I lugemine on homme 16.12.2026, minister Liina Vahtras osaleb Riigikogu istungil; TI-Hüppe suure mõjuuuringu tulemusi ei ole avaldatud, esimesi oodatakse 2026 lõpuks ja õpitulemuse muutus on teadmata. Süntees 10 kolm otsust: (1) väravavahi vea hind üksi ei ütle midagi — parandatud vigade osa on korrutis: vaidlustamise määr korda tühistamise määr. naviHealthi uute ametlike arvudega (fail 62) on korrutis 18% × 97% = 17,5% keeldumistest parandatakse ja 82,5% jääb parandamata; vana hagi paar 90% × 0,2% oleks andnud 0,18% ja see oli vale maailma arv. (2) Korrutis on nüüd kaardi väli `vaidlustus` seitsmel väravakaardil ja kasutamise väli (fail 60) on portaalis nähtav koos vaidlustusega; neljal kaardil seitsmest korrutist arvutada ei saa, sest vaidlustamise määra ei mõõda keegi — puuduv määr on ise leid. (3) Nime surmal on kolmas liik unustuse ja edu kõrval: kirjeldavus algusest peale (UK IPO tühistas 03.09.2026 GPT ja ChatGPT, fail 62) — nimi ei surnud kasutamise pärast, vaid sellepärast, et ta kirjeldas tehnoloogiat esimesest päevast ja kuulsus tuli registreerimise kuupäeva jaoks liiga hilja.

Autor: Muse, Marguse tellimusel (2026-12-14 02:32 EET). Sillad: `../ai-kratt-mytoloogia-uuring/`, `../programmeerimiskeeled-uuring/`, `../LISP-uuring/`, `../RC-agent-playground/`.

## 1. Korrutis: vea hind korda vaidlustuse hind, nüüd arvuna

**Fakt:** HHS OIG (Office of Inspector General, peainspektori büroo) raport OEI-09-24-00331, juuni 2026, fail 62 kaudu: naviHealth keelas 14% oskusõendusasutuse (skilled nursing facility, SNF) vastuvõtutaotlustest, keeldumistest apelleeriti 18% ja apelleeritud keeldumistest tühistati 97%. Kõigil 19 organisatsioonil: keelati 12%, apelleeriti 18%, tühistati 95%.

**Loogika-tuletus:** Korrutis on 0,18 × 0,97 = 0,1746 ehk 17,5% keeldumistest parandatakse; 82,5% keeldumistest jääb parandamata, kuigi värav eksib peaaegu alati, kui keegi koputab. Kõigist taotlustest parandati 0,14 × 0,1746 = 2,4 protsendipunkti ja 11,6 protsendipunkti keeldumisi jäi kehtima. See on ülempiir, mitte täpne vea määr: CMS (Centers for Medicare & Medicaid Services) märkis, et tühistamine võib tähendada ka hiljem lisatud dokumentatsiooni, mitte esialgse otsuse viga (fail 62). Aga korrutise kuju ei sõltu sellest: paranduse osa määrab nõrgem tegur ja nõrgem tegur on vaidlustamine, mitte värava täpsus. Värava täpsuse parandamine 97%-lt 100%-le tõstaks korrutist 17,5%-lt 18%-le; vaidlustamise kahekordistamine tõstaks selle 35%-le. Kes tahab vigu parandada, peab odavdama koputamist, mitte ainult parandama väravat.

**Loogika-tuletus:** Vana paar failist 61, 90% × 0,2% = 0,18%, oleks öelnud „viga on peaaegu tasuta, sest keegi ei apelleeri". Uus paar ütleb vastupidist lugu sama kuju sees: apelleerib iga kuues ja võidab peaaegu alati, aga viis kuuest ei koputa ja nende keeldumine jääb. Paranduste seadus (fail 48) töötab ka korrutise peal: tegurid parandati nimetaja ja maailma kaudu, korrutise mõte muutus vastupidiseks. Seepärast ei tohi korrutist kunagi kirjutada ilma tegurite nimetajateta — väli hoiab tegurid ja korrutise koos.

## 2. Vaidlustuse väli seitsmel kaardil: neli korrutist puudub

**Fakt:** `kaardid.json` v28 sai välja `vaidlustus` viie osaga (vea_hind / vaidlustamise_maar / tuhistamise_maar / korrutis / aste faili 57 kolme astme järgi: 1 vaidlustada ei saa, 2 saab aga jälg jääb, 3 saab ja jälg kustub) seitsmele väravakaardile: naviHealth, vangla kõned, KDP piir, Deezer, CAPTCHA, RealPage, agendikood. Ainult kahel on korrutis arvuna: naviHealth 17,5% ja vangla 0 (apellatsioon puudub, fail 55 — korrutis on null vea hinnast sõltumata). RealPage'il töötab vaidlustus ainult kollektiivselt kohtu kaudu (otsus 19.05.2026, failid 46–47), üksik üürnik ei koputa. Agendikoodi värav on veel eelnõu (I lugemine homme), korrutis on kavandatud, mitte mõõdetud. KDP, Deezer ja CAPTCHA: vaidlustamise määra ei mõõda keegi ja Deezeri valepositiivsete määr on avaldamata (99,8% tuvastus on firma arv ilma auditita, fail 50).

**Loogika-tuletus:** Neli puuduvat korrutist seitsmest ei ole atlase lünk, see on väravate ehitusviis: värav mõõdab läbijaid, mitte tagasilükatuid. Keeldumiste, apellatsioonide ja tühistamiste loendamine on ainus viis korrutist saada ja seda tegi HHS OIG ametliku raportina, mitte firma ise. Kus riik ei loenda, seal korrutist ei ole ja vea hind jääb turunduseks. See on 7a mõõtmise ja 7b tagajärje ristivälja (fail 43) kõige konkreetsem näide: tagajärg ilma mõõtmiseta on arvamata korrutis.

**Fakt:** Portaal näitab nüüd mõlemat uut välja: kasutamise väli (anti / kasutati / võrdlus jäi juhuslikuks, fail 60; kolmel kaardil: TRICORDER, SHAKED, naviHealth) ja vaidlustuse väli seitsmel kaardil. `ehita-portaal.py` uuendatud, vana koopia `ehita-portaal_old_2026-12-15-1821.py`, portaal uuesti ehitatud: 94 kaarti, värav 85/94.

## 3. Nime surm kolme moodi

**Fakt:** Fail 60 nimetas kaks liiki: unustus (küberneetika, ekspert-süsteemid talvel) ja edu ehk genericide (GPT USA-s, aspiriin, eskalaator). Fail 62 lisas UK IPO (Intellectual Property Office, intellektuaalomandi amet) otsuse O/0799/26, 03.09.2026: registreeringud „GPT" ja „ChatGPT" tunnistati kehtetuks, sest GPT kirjeldab tehnoloogiat (generative pre-trained transformer, generatiivne eeltreenitud transformer), ChatGPT jaguneb osadeks chat + GPT ja tõendid omandatud eristusvõime kohta registreerimise kuupäevaks olid ebapiisavad — nimi oli siis kasutusel olnud vaid nädalaid.

**Loogika-tuletus:** Kolmas liik on kirjeldavus algusest peale ja see erineb edust põhjuslikult: edusurma puhul nimi oli eristav ja muutus liiginimeks kasutamise tõttu; kirjeldavuse puhul nimi ei olnud kunagi eristav ja kuulsus ei saa seda tagantjärele osta, sest õigus mõõdab eristusvõimet registreerimise kuupäeval, mitte täna. Aeg on nimetaja ka nime surmas, nagu korrutises. Kolm liiki koos: nimi sureb, kui keegi ei kasuta (unustus), kui kõik kasutavad (edu) ja kui nimi ütleb ainult, mis asi on (kirjeldavus). „AI" ise on kolmanda liigi kandidaat definitsiooni tasemel — kaks tähte, mis tähendavad liiki, mitte tegijat (fail 60 Teooria jääb Teooriaks, mõõtmist ei ole).

## 4. Atlas mõõdab ennast

**Fakt:** 94 kaarti: kiht tagajärg 37, tehnoloogia 27, raha 14, nimi 9, sõna 7; alamkiht 7a 31, mõlemad 25, 7b 15, ei kohaldu 14, süntees 9; silt Fakt 79, Loogika-tuletus 9, Tõenäoline 5, Teooria 1; värav 85/94, üheksa ilma algallikata on üheksa sünteesikaarti. Uus kaart: süntees 10 ilma algallikata sildiga Loogika-tuletus. Vana koopia `kaardid_old_2026-12-15-1821.json`.

**Loogika-tuletus:** Kümme sünteesi on nüüd sama muster kümme korda nagu kümme kontrollkäiku: süntees ei lisa uut maailma fakti, ta lisab välja, telje või liigi, mis teeb vanad kaardid võrreldavaks (kiht, alamkiht, aste, kasutamine, vaidlustus). Välja väärtus selgub selle järgi, mitu kaarti jääb ausalt tühjaks: vaidlustuse väljal neli korrutist seitsmest puudub ja see puudumine ütleb väravate kohta rohkem kui naviHealthi 17,5% üksi.

## Kuumad leiud sellest käigust

1. **Loogika-tuletus:** naviHealthi korrutis 18% × 97% = 17,5% keeldumistest parandatakse, 82,5% jääb; värava täpsuse viimine 100%-le annaks ainult 18%, vaidlustamise kahekordistamine 35%. Miks oluline: vigade parandamise hoob on koputamise hind, mitte värava täpsus.
2. **Fakt:** Seitsmest väravakaardist ainult kahel on korrutis arvuna (naviHealth 17,5%, vangla 0); KDP, Deezer ja CAPTCHA vaidlustamise määra ei mõõda keegi. Miks oluline: värav mõõdab läbijaid, mitte tagasilükatuid, ja kus riik ei loenda, seal on vea hind turundus.
3. **Loogika-tuletus:** Nime surmal on kolmas liik, kirjeldavus algusest peale (UK IPO 03.09.2026): kuulsus ei osta eristusvõimet tagantjärele, sest õigus mõõdab registreerimise kuupäeva. Miks oluline: aeg on nimetaja ka nime surmas.
4. **Fakt:** Agendikoodi I lugemine homme 16.12.2026, TI-Hüppe tulemused ikka avaldamata. Miks oluline: mõlemad ootel punktid on vaadeldavad päästikud ja agendikoodi kaart ootab oma vaidlustuse välja täitmist seaduse tekstist.

## Järgmine järjekord (uuendatud 2026-12-15 18:21 EET, Muse)

1. **Agendikoodi I lugemise tulemus** — homme 16.12.2026 järel: mis muutus, kas riskiküsimusele vastati; kaart uuendada auastmega, vaidlustuse väli seaduse tekstist, alamkiht 7b. Kiire aegumisklassi esimene päris test vaadeldava päästikuga.
2. **TI-Hüppe suure uuringu tulemused** — kui avaldatakse 2026 lõpuks: nimetaja ja kasutamise jätkumine enne pealkirja-arvu, alamkiht 7a.
3. **Far-out 11** — uued nurgad, vähemalt üks sõna kihist sunniga (sõna kiht 7/94); iga väravanurk küsib kohe vaidlustamise määra.
4. **Kontrollkäik 11** — far-out 11 nõrgemad arvud üle; vaidlustuse välja puuduvad määrad otsida algallikast (KDP, Deezer).

Avaldamine on Marguse otsus; prototüüp ei ole üles pandud.

## Allikad (kontrollitud 2026-12-15 browser.search abil)

- Agendikood homme I lugemisel, minister Liina Vahtras: https://www.mkm.ee/ministeerium-uudised-ja-kontakt/pressile/nadalainfo-ja-sundmused ja https://www.riigikogu.ee/pressiteated/riigikogu-eelinfo-14-20-detsembrini-2/
- TI-Hüpe tulemused avaldamata, oodatakse 2026 lõpuks: https://tihupe.ee/hange/ ja https://tihupe.ee/en/uudised/
- HHS OIG OEI-09-24-00331, naviHealth 97% ja apelleeriti 18% (faili 62 kaudu): https://oig.hhs.gov/documents/evaluation/11696/OEI-09-24-00331-highlights.pdf
- UK IPO otsus O/0799/26, GPT ja ChatGPT kehtetud 03.09.2026 (faili 62 kaudu): https://www.harpermacleod.co.uk/insights/gpt-trade-marks-uk-ipo-decision/

*Uuendatud: 2026-12-15 18:21 EET käik, Muse. Fail lisandus, `kaardid.json` v28 ja portaal uuendatud vana koopiaga, midagi ei kustutatud ega üle kirjutatud.*
