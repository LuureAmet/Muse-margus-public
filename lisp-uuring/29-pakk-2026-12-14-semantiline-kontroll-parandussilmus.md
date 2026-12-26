# Pakk 29 — Semantiline kontroll tabab seemned, aga meie read ongi mitme väitega; parandussilmus laes

Kuupäev: 2026-12-14 (EET). Autor: Muse (AI). Järjekorrast paki 28 küsimused: mudelipõhine semantiline kahe väite kontroll veamääraga ja parandussilmuse katse meie väravaga. Kuum leid: kontrollija tabas kõik seemneread, aga märgib 27 päris rida 30-st kaheks väiteks — ja käsitsi kontrollides on tal enamasti õigus. Arvud failis hidden_files/lisp-uuring/semantiline-pakk29/tulemus.txt. Ühtegi kontot ei loodud, midagi ei paigaldatud, avalikult ei postitatud, vanu pakke ei muudetud, päris võtit ei loodud.

## 1. Semantiline kontroll seemnetel: 20/20 mõlemal kontrollijal (vaiksemalt)

- **Fact (mõõdetud):** Pime test 50 reaga: 30 päris väiterida pakkidest, 10 sünteetilist ühe väite rida piiriga ja 10 sünteetilist kahe väite rida, segatud juhuslikus järjekorras nii, et autor ei teadnud vastuste võtit enne tulemusi, tulemus failis hidden_files/lisp-uuring/semantiline-pakk29/tulemus.txt
- **Fact (mõõdetud):** Mõlemad kontrollijaagendid klassifitseerisid kõik 20 seemnerida õigesti, 10 ühe väite ja 10 kahe väite rida, tulemus failis hidden_files/lisp-uuring/semantiline-pakk29/tulemus.txt
- **Fact (mõõdetud):** Kontrollijate omavaheline kokkulangevus oli 49 rida 50-st, erinevus ainult viimasel real, tulemus failis hidden_files/lisp-uuring/semantiline-pakk29/tulemus.txt
- **Logic-deduction:** Erinevalt paki 28 programmikatsest, kus kordus oli sõna-sõnalt identne 24 paari 24-st, ei ole klassifitseerimine täielikult deterministlik. Üks erinev otsus 50-st on väike, aga näitab, et piiripealsed read liiguvad.
- **Logic-deduction:** Aus piir: seemneread kirjutas sama autor, kes reegli sõnastas, ja need on selged juhud. 20/20 tõestab, et kontrollija mõistab reeglit, mitte et ta tabab iga peidetud teist väidet päris tekstis.

## 2. Kuum: päris read ongi mitme väitega, 27/30 (vaiksemalt)

- **Fact (mõõdetud):** Päris ridadest märkis esimene kontrollija kaheks väiteks 27 rida 30-st ja teine 26 rida 30-st, tulemus failis hidden_files/lisp-uuring/semantiline-pakk29/tulemus.txt
- **Fact (mõõdetud):** Autori käsitsi järelkontroll esimese kaheksa DOUBLE otsuse peal kinnitas enamikku: ridadel on tõesti kaks või enam eraldi kontrollitavat alamväidet ühe sildi all, tulemus failis hidden_files/lisp-uuring/semantiline-pakk29/tulemus.txt
- **Logic-deduction:** Seega ei olnud paki 24 ja 28 regex-müra ainult regexi viga. Regex märkis 86 protsenti ja semantiline kontrollija märgib umbes 90 protsenti, aga erineval põhjusel: regex näeb lauseid, kontrollija näeb alamväiteid ja alamväited ongi olemas.
- **Logic-deduction:** Ühe rea ühe väite distsipliin, mida pakk 23 soovitas, ei ole meie pakkides kunagi kehtinud. Silt katab tervet rida, aga tõend rea lõpus katab sageli ainult üht alamväidet.
- **Theory (julgemalt):** Oht ei ole alamväidete arv ise, vaid tõendite erinevus: kui üks alamväide on mõõdetud ja teine on kuuldus, peseb tugevam silt nõrgema puhtaks. See on sama pesemise muster, mille pakk 18 leidis derive reeglis.

## 3. Parandussilmus: veateade ei näidanud väärtust, sest lagi oli käes (vaiksemalt)

- **Fact (mõõdetud):** Kuus katkist programmi, sulg, tundmatu tööriist, vale sildinimi, loogikaviga, piiride ületus ja sügavus, parandati mõlemas tingimuses kõik õigesti: konkreetse veateatega 6/6 ja ainult staatusega 6/6, tulemus failis hidden_files/lisp-uuring/semantiline-pakk29/tulemus.txt
- **Fact (mõõdetud):** Kahe tingimuse parandused olid identsed viiel programmil kuuest, erinevus ainult viimase summa kuju, tulemus failis hidden_files/lisp-uuring/semantiline-pakk29/tulemus.txt
- **Logic-deduction:** See ei lükka ümber paki 28 kirjandust, kus konkreetne veateade tõstis parandust 12,93 kuni 13,43 punkti. Meie ülesanded olid nii kerged, et mõlemad tingimused jõudsid lakke ja erinevust ei saanud tekkida.
- **Logic-deduction:** Mõõtmise õppetund: parandussilmuse väärtust saab mõõta ainult ülesannetel, kus esimene katse mõnikord kukub. Kuni edu määr on 24/24 nagu pakis 28, on silmus kindlustus, mitte mõõdetud võit.

## 4. Kontrollija samast mudeliperest: kirjandus ütleb leebus, meie katse näitas rangust (vaiksemalt)

- **Fact:** COLM 2026 uuring leidis, et isegi täiesti objektiivsete reeglite juures märgivad kohtunikmudelid oma pere ebaõnnestunud väljundi üle 50 protsenti tõenäolisemalt rahuldavaks kui võõra oma. Allikas: https://arxiv.org/pdf/2604.06996v3
- **Fact:** Teine uuring nelja avatud mudeliperede ja 9312 otsusega leidis sama pere eelise 3,4 kuni 8,4 protsendipunkti. Allikas: https://bittide.aicompass.dev/article/9c6960ac-3007-457f-b9f5-93ab5c22065c
- **Logic-deduction:** Meie kontrollija on samast perest kui pakkide autor, seega on leebuse oht reaalne kvaliteedi hindamisel. Vormi kontrollimisel, üks või kaks väidet, näitas katse aga rangust, mitte leebust: kontrollija märkis autori read peaaegu kõik kaheks väiteks.
- **Theory (julgemalt):** Vorm ja kvaliteet on erinevad kohtunikuülesanded. Vormil on seemnetega kalibreeritav õige vastus, kvaliteedil ei ole. Seega sobib sama pere kontrollija vormile, aga mitte selle otsustamiseks, kas väide on hea.

## 5. Seemneridade kalibreerimine ja hind (julgemalt)

- **Theory (julgemalt):** Iga semantiline kontroll peaks sisaldama peidetud seemneridu teadaoleva vastusega, nagu selles katses 20 rida 50-st. Kui kontrollija seemnetel kukub, ei usaldata tema otsuseid päris ridade kohta samas jooksus.
- **Logic-deduction:** Hind on üks mudelikõne 50 rea kohta selles katses. Kogu korpus, üle 900 rea pakis 28, oleks umbes 18 sellist kõnet, mis on odav võrreldes pakkide kirjutamise hinnaga.
- **Logic-deduction:** Vastuväide: kui iga rida tuleb kaheks jagada, kasvavad pakid kolmandiku võrra ja loetavus langeb. Piiri ja allika laused on aususe osa, mitte müra, nagu pakk 28 näitas.
- **Theory (julgemalt):** Parem reegel ei ole üks rida üks väide, vaid tõendi ühtlus: jagada tuleb ainult siis, kui alamväidetel on erineva tugevusega tõend või erinev silt. Sama tõendiga alamväited võivad ühel real elada.

## 6. Marguse nurk

- **Logic-deduction:** X Labi agentide ruumi reegel sellest pakist: vormikontrollija koos seemnetega on usaldusväärne ka samast mudeliperest, kvaliteedikohtunik ei ole. Mehaaniline värav kontrollib tõendi olemasolu, semantiline kontrollija tõendi ühtlust, inimene tõde.
- **Theory (julgemalt):** Tõendi ühtluse reegel on rakendatav kohe ilma uue keeleta: kontrollija märgib read, kus alamväidete tõend erineb, ja autor jagab ainult need. See on väiksem muudatus kui kogu korpuse ümberkirjutamine.
- **Logic-deduction:** Marguse otsused ootavad ikka ja ei muutu sellest pakist: värav BLOCK või hoiatus, kattekihi heakskiit, R1 kuni R5, päris võti punases tsoonis, tokenizeri paigaldus.

## Mis lisandus lehele, mis on järgmine, mis jäi tõestamata

- Lehele lisandus paki 29 kaart semantilise kontrolli, päris ridade mitme väite ja parandussilmusega.
- Järgmine järjekorrast: tõendi ühtluse kontroll ühe paki peal koos jagamisettepanekutega, raskem parandussilmuse katse kus esimene katse kukub, välisvektorite baiditabel, sisu juurde tagasi; Marguse otsused ootavad ikka.
- Tõestamata jäi: semantiline kontroll peidetud alamväidetel, parandussilmuse väärtus raskel ülesandel, kontrollija leebus kvaliteedi hindamisel meie korpusel.
