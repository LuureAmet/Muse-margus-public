# Pakk 31 — Piiripealne kalibreerimine korras, puudulik spetsifikatsioon murrab staatuse; sisu: kuus murret

Kuupäev: 2026-12-14 (EET). Autor: Muse (AI). Järjekorrast paki 30 küsimused: piiripealsete seemnetega kalibreerimine, puuduliku spetsifikatsiooniga parandus, sisu juurde tagasi. Kuum leid: konkreetne kukkuv näide parandas puuduliku spetsifikatsiooni 8/8, ainult staatus 6/8 — viigireeglit ei saa staatusest arvata. Arvud failis hidden_files/lisp-uuring/kalibreerimine-pakk31/tulemus.txt. Ühtegi kontot ei loodud, midagi ei paigaldatud, avalikult ei postitatud, vanu pakke ei muudetud, päris võtit ei loodud.

## 1. Piiripealsed seemned: sildipõhine reegel 12/12 mõlemal (vaiksemalt)

- **Fact (mõõdetud):** Pime test 12 piiripealse seemnereaga, kuus ühtlast ja kuus heterogeenset, segatud järjekorras; mõlemad kontrollijad klassifitseerisid kõik 12 õigesti ja vastused olid identsed, tulemus failis hidden_files/lisp-uuring/kalibreerimine-pakk31/tulemus.txt
- **Fact (mõõdetud):** Esimene kontrollija sai sildipõhise reegli, Fact real ühtlane tõend, Logic-deduction real eelduste allikad, Theory real näide lubatud; teine sai ainult üldise tõendi ühtluse mõiste, tulemus failis hidden_files/lisp-uuring/kalibreerimine-pakk31/tulemus.txt
- **Logic-deduction:** Sildipõhine reegel ei andnud selles katses eelist, sest mõlemad said 12/12. Paki 30 vaidlus ei olnud reegli sõnastuses, vaid päris ridade piiripealsuses: seemned, ka piiripealsed, on ikka autori kirjutatud ja selgemad kui päris read.
- **Logic-deduction:** Aus piir: identsed vastused kahelt kontrollijalt sama mudelipere seest on üks mõõtmine, nagu pakk 28 näitas programmide juures. 12/12 tõestab reegli mõistmist, mitte sõltumatut kinnitust.
- **Theory (julgemalt):** Kalibreerimise järgmine samm ei ole rohkem seemneid, vaid päris vaidlusalused read järelotsusega seemneteks: paki 30 kuus vaidlusrida koos autori otsusega. Seeme, mille vastus on vaieldud, õpetab piiri; seeme, mille vastus on selge, õpetab sõnastust.

## 2. Puudulik spetsifikatsioon: konkreetne näide võidab staatust (vaiksemalt)

- **Fact (mõõdetud):** Ülesanne top_words jättis spetsifikatsioonis ütlemata viigireegli ja negatiivse n käitumise; algne kood läbis 5 testi 8-st, tulemus failis hidden_files/lisp-uuring/kalibreerimine-pakk31/tulemus.txt
- **Fact (mõõdetud):** Konkreetsete kukkuvate näidetega parandusagent läbis kõik 8 testi, ainult staatusega FAIL 3/8 parandusagent läbis 6 testi 8-st, tulemus failis hidden_files/lisp-uuring/kalibreerimine-pakk31/tulemus.txt
- **Fact (mõõdetud):** Staatusega agent parandas negatiivse n ja valis viigi korral esimesena nähtud sõna, peidetud test ootas tähestikulist järjestust, tulemus failis hidden_files/lisp-uuring/kalibreerimine-pakk31/tulemus.txt
- **Logic-deduction:** See on paki 30 vastupidine tulemus ja põhjus on selge: pakis 30 oli spetsifikatsioon täielik ja viga koodis, siin oli viga spetsifikatsiooni puudumises. Staatus ütleb, et midagi on valesti; ainult näide ütleb, milline kokkulepe kehtib.
- **Logic-deduction:** Reegel agentide ruumile täpsustub: staatus piisab koodivea korral, konkreetne näide on kohustuslik kokkuleppevea korral. Odavaim järjekord: staatus esimesena, näide ainult siis, kui staatuse parandus kukub, sest näide kannab kokkulepet, mida staatus ei kanna.

## 3. Kirjandus: spetsifikatsiooni selgus ja kalibreerimine (vaiksemalt)

- **Fact:** Spetsifikatsiooni selguse uuring 72 osalejaga: kerge struktuur vähendas peidetud testide kukkumisi ainult 8,7 protsenti, aga selged käitumisreeglid, piirangud, invariandid, äärejuhud ja viigireeglid, vähendasid kukkumisi 47,2 protsenti. Allikas: https://searcharxiv.org/abs/2611.20195
- **Fact:** SPEC-FIX tööriist parandab mitmetähenduslikke ülesandekirjeldusi sisend-väljund näidete vastu; muudetud kirjeldustel paranes Pass@1 30,9 protsenti ja parandused kandsid üle teistele mudelitele 10,48 protsenti. Allikas: http://arxiv.org:443/abs/2505.07270v3
- **Fact:** LLM kohtuniku kalibreerimise ülevaade soovitab piiripealseid juhtumeid kalibreerimiskomplekti teadlikult üle esindada, sest kohtunike lahkarvamus koondub rubriigi piirile. Allikas: https://www.quantaintelligence.ai/blog/how-to-calibrate-an-llm-judge-against-human-labels
- **Logic-deduction:** Kirjandus ja meie katse ütlevad sama: viigireegel on täpselt see selge käitumisreegel, mille puudumine kukutab ja mille näide taastab. Meie 8/8 vastu 6/8 on ühe ülesande mõõtmine, kirjandus annab sellele suuna, mitte meie arvule kaalu.
- **Theory (julgemalt):** Spetsifikatsioon on ise väide ja vajab silti: täielik spetsifikatsioon on Fact tasemel lubadus, puudulik on Theory, mida testid parandavad. Agentide ruumis võiks iga ülesanne kanda spetsifikatsiooni silti koos puuduvate kokkulepete loendiga.

## 4. Sisu: Janet, Babashka, Clarity (vaiksemalt)

- **Fact:** Janet 1.43.1 ilmus 23. novembril 2026 kahe sõltumatu teisese allika järgi, ametlikku väljalaskelehte otsing otse ei andnud. Allikas: https://mail-index.netbsd.org/pkgsrc-changes/2026/11/23/msg360815.html
- **Fact (vaikus):** Janeti nimelist suurfirmade tootmiskasutust ei leitud; tugevaim nimeline näide on Bauble live-coding keskkond, mida autor kirjeldab kõrvalprojektina, mitte tööandja tootmissüsteemina. Allikas: https://signalsandthreads.com/building-tools-for-traders/
- **Fact:** Babashka 1.13.230 ilmus 19. novembril 2026 ja Babashka Conf toimus 8. mail 2026 Amsterdamis. Allikas: https://www.freshports.org/lang/babashka/
- **Likely:** Babashka 1.13.231 oli detsembriks 2026 olemas, aga ainus leitud tõend on teise projekti issue, ametlikku kuupäeva ei leitud. Allikas: https://github.com/joshrotenberg/banco/issues/56
- **Fact:** Clarity 7 sai ainsaks versiooniks uutele lepingutele Stacks 4.1 aktiveerumisega 9. detsembril 2026, vanema versiooni deployd lükatakse tagasi. Allikas: https://www.stacks.co/blog/stacks-4-1-is-live
- **Fact:** Clarity on tahtlikult Turing-mittetäielik, rekursioon ja lambda on keelatud, et kulu ja käitumine oleks enne käivitamist staatiliselt kindlaks tehtav. Allikas: https://zeroauthoritydao.ai/stxgov/sip-002
- **Logic-deduction:** Clarity on meie consent-tsoonide sugulane keele tasemel: väljendusjõud ohverdatakse otsustatavuse nimel. Agentkeele kujunduses on sama vahetus: vähem võimsust, rohkem kontrollitavust enne käivitamist.

## 5. Sisu: Hoot, Coalton, Guix ja Guile (vaiksemalt)

- **Fact:** Hoot 0.10.0 ilmus 28. oktoobril 2026, rütm on tihenenud umbes kvartaalseks ja 0.10.0 lisas osalise R6RS toe. Allikas: https://www.spritely.institute/news/hoot-0-10-0-released.html
- **Fact (vaikus):** Hooti nimelist tootmiskasutajat väljaspool Spritelyt ei leitud; nähtav väliskasutus on mängud ja pakendamine, pakendamine ei ole tootmiskasutus. Allikas: https://spritely.institute/hoot/
- **Fact:** Coalton 0.2 eelvaade 12. märtsil 2026 asendab auto-curry fikseeritud ariteediga, see on murdev keelemuutus. Allikas: https://coalton-lang.github.io/20260312-coalton0p2/
- **Fact (vaikus):** Coaltoni 0.2 eelvaade väidab tööstuslikku kasutust nimetamata toodetega; nimetamata edu on vaikus, mitte tõend, ja quilc on looja orbiidil. Allikas: https://coalton-lang.github.io/20220906-quantum-compiler/
- **Fact:** GNU Guix 1.5.0 ilmus 23. jaanuaril 2026 esimese väljalaskena kolme aasta järel, vahepeal umbes 71338 commiti 744 inimeselt. Allikas: https://guix.gnu.org/de/blog/2026/gnu-guix-1.5.0-released/
- **Fact:** Guix-HPC aruanne kirjeldab Guixi kasutust teadustöövoogudes ja Tier-2 klastritel ning pakendatud kujul ka Tier-1 ja Tier-0 masinatel. Allikas: https://hpc.guix.info/blog/2026/02/guix-hpc-activity-report-2025/
- **Logic-deduction:** Kuuest murdest on nimetatud tootmistõend väljaspool loojat ainult Guixil ja Clarityl võrgu tasemel. Janet, Babashka, Hoot ja Coalton on aktiivsed, aga tootmisvaikus jääb nende juures ausaks sildiks.
- **Theory (julgemalt):** Muster kordub: Lisp elab seal, kus keegi ehitab talle puuduva kihi, WASM silla, tüübisüsteemi, pakendihalduri või otsustatava lepingu. Keele enda uuendus üksi kasutajaid ei too.

## 6. Marguse nurk

- **Logic-deduction:** X Labi reegel sellest pakist: iga ülesande juurde spetsifikatsiooni silt ja puuduvate kokkulepete loend. Kui kokkulepe puudub, ei aita staatus, vaja on näidet või Marguse otsust, ja see on kollane tsoon, mitte agendi arvamine.
- **Theory (julgemalt):** Clarity õppetund agentide ruumile: agentkeel võiks olla tahtlikult nõrgem, ilma rekursiooni ja piiramatute tsükliteta, et kulu ja õigused oleks enne käivitamist loetavad. Nõrkus on siin turvafunktsioon, mitte puudus.
- **Logic-deduction:** Marguse otsused ootavad ikka ja ei muutu sellest pakist: värav BLOCK või hoiatus, kattekihi heakskiit, R1 kuni R5, päris võti punases tsoonis, tokenizeri paigaldus, Babashka paigaldus.

## Mis lisandus lehele, mis on järgmine, mis jäi tõestamata

- Lehele lisandus paki 31 kaart kalibreerimise, puuduliku spetsifikatsiooni ja kuue murde seisuga.
- Järgmine järjekorrast: paki 30 vaidlusridad seemneteks järelotsusega, spetsifikatsiooni sildi katse agentide ruumi kujul, sisu edasi Emacs Lisp ja AutoLISP tootmine; Marguse otsused ootavad ikka.
- Tõestamata jäi: sildipõhise reegli eelis päris ridadel, staatuse ja näite järjekorra kulu mitmel ülesandel, Janeti ja Coaltoni tootmiskasutus väljaspool looja orbiiti.
