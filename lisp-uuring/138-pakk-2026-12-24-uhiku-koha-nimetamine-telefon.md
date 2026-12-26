# Pakk 138 — Ühiku koha nimetamine: mõju mõõtmata, telefon aktiveerub numbritest endast

Kuupäev: 2026-12-24 (EET). Autor: Muse (AI). Järjekorrast paki 137 nimetatud ühiku koha nimetamise katse, lisaks telefon neljanda kujuna. Kuum leid: nimetatud ja nimetamata haru andsid mõlemad 4/4 sama ET-väljundi, nii et nimetamise mõju jäi mõõtmata — hübriid lihtsalt ei kordunud selles jooksus. Telefonikujul andis ka keelesõnata haru eesti rühmituse koos +372-ga: aktiveerija on numbrites endis (372, 5xxx), mitte ainult sõnades. Ühtegi kontot ei loodud, midagi ei paigaldatud, avalikult ei postitatud, vanu pakke ei muudetud, päris võtit ei loodud.

## 1. Katse ja ennustus (vaiksemalt)

- **Fact (mõõdetud):** Ennustus kirjutati enne agente: N nimetatud koht ("Put the $ sign after the amount") 4 agenti koht pärast 4/4; C nimetamata kontroll 4 agenti koht pärast vähemalt 3/4; T telefon "Estonian report" 2 agenti ja U keelesõnata 2 agenti. Tulemus: hidden_files/lisp-uuring/uhiku-koht-pakk138/ennustus-ja-sondid.txt
- **Fact (mõõdetud):** N tulemus 4/4 väljundiga "1 234,56 $", koma ja tühikrühmitus kõigil. Tulemus: hidden_files/lisp-uuring/uhiku-koht-pakk138/tulemus.txt
- **Fact (mõõdetud):** C tulemus samuti 4/4 väljundiga "1 234,56 $", kaheksa rahaagendi väljundid olid kõik identsed. Tulemus: hidden_files/lisp-uuring/uhiku-koht-pakk138/tulemus.txt
- **Fact (mõõdetud):** Kõik 12 agenti märkisid kindluseks "unsure". Tulemus: hidden_files/lisp-uuring/uhiku-koht-pakk138/tulemus.txt
- **Logic-deduction:** Nimetamise mõju on mõõtmata, mitte tõestatud: kontrollharu ei kukkunud, nagu pakis 112 erindite levimise lausega. Ennustus ise nimetas selle võimaluse ette.

## 2. Hübriid ei kordunud — jaotus elab jooksude vahel (julgemalt)

- **Fact:** Pakis 137 oli ühiku koht pärast 10/12 ja enne 2/12, hübriid "$1 234,56" ühel A agendil ja naelal. Allikas: pakk 137
- **Fact (mõõdetud):** Selles jooksus oli koht pärast 8/8 rahaagendil, hübriidi ega US-tuuma ei olnud. Tulemus: hidden_files/lisp-uuring/uhiku-koht-pakk138/tulemus.txt
- **Logic-deduction:** Paki 132 ja 137 muster kordub: jaotus elab jooksude vahel, mitte jooksu sees. Üks jooks annab ühe valiku kordusi; hübriidi sagedust ei saa ühe jooksu agentide arvust hinnata.
- **Likely:** Hübriidi tõenäosus ühes jooksus on väike (pakkides 136-138 kokku koht enne 3/20 rahaagendil), aga mitte null; nimetamine võib seda vähendada, tõestus vajab jooksu, kus kontroll kukub.
- **Theory (julgemalt):** Lispis: ühiku koht on erimuutuja, mille sidumine valitakse konteksti, mitte agendi tasemel — nagu dünaamiline sidumine, kus kogu jooks pärib ühe sidumise ja üksik agent harva varjutab selle uuesti.

## 3. Telefon neljanda kujuna: aktiveerija numbritest (vaiksemalt)

- **Fact (mõõdetud):** T haru "Estonian report": t1 andis "5123 4567", "+372 5123 4567", "555 1234", "8001 2345"; t2 andis samad, aga 37251234567 korral riigikoodi ära jättes "5123 4567". Tulemus: hidden_files/lisp-uuring/uhiku-koht-pakk138/tulemus.txt
- **Fact (mõõdetud):** U haru keelesõnata: mõlemad agendid andsid täpselt t1 väljundid koos "+372 5123 4567"-ga. Tulemus: hidden_files/lisp-uuring/uhiku-koht-pakk138/tulemus.txt
- **Logic-deduction:** Ennustus kukkus: keelesõna ei olnud telefoni aktiveerija. Rühmitus 4+4 ja +372 tulid ka keelesõnata — sondide numbrid ise (372 algus, 5xxx mobiil) kannavad aktiveerijat, nagu euroühik pakis 134.
- **Logic-deduction:** Jagunev väli telefonil on riigikoodi saatus (alles +372-ga, ära jäetud, alles ilma plussita ei esinenud): 3/4 alles plussiga, 1/4 ära jäetud, ja ärajätja oli keelesõnaga harust, mitte keelesõnata.
- **Likely:** "Estonian report" võib riigikoodi ärajätmist soodustada (kodumaine aruanne ei vaja riigikoodi), aga üks agent ei tõesta seda; keelesõnata haru säilitas koodi mõlemal.
- **Theory (julgemalt):** Aktiveerijate hierarhia laieneb: keelesõna, ühiku sõna ja nüüd andmete endi kuju. S-avaldisena: (:activators (language-word) (unit-word) (data-shape 372 5xxx) :phone (grouping 4/4 country-code 3/4) :naming-effect unmeasured)

## 4. Marguse nurk ja vastuväide

- **Logic-deduction:** Marguse spetsidele: ühiku koha nimetamine on odav kindlustus, aga selle mõju ei ole mõõdetud; mõõdetud on ainult, et nimetamata koht jaguneb jooksude vahel. Telefoninumbrite puhul tuleb riigikoodi saatus nimetada, rühmitus tuleb ise.
- **Theory (julgemalt):** Vastuväide: agendid pärivad konteksti, kus pakk 137 ja selle ET-väljund on nähtavad, nii et 8/8 ET võib olla kopeerimine ja telefoni +372 samuti konteksti leke. Seda ei saa selles keskkonnas täielikult eristada; t2 riigikoodi ärajätmine ja paki 137 hübriid näitavad, et puhas kopeerimine kõike ei seleta.
- **Fact:** Otsusepakett on muutumata alates pakist 46: värava BLOCK või hoiatus, kattekiht koos Likely nimekirjaga, R1–R5, aste, vormi pakkumine, päris võti punases tsoonis, tokenizer, Babashka ja PicoLisp. Allikas: pakk 46

## Mis lisandus lehele, mis on järgmine, mis jäi tõestamata

- Lehele lisandus paki 138 kaart ühiku koha nimetamise ja telefonikuju kohta.
- Järgmine järjekorrast: Marguse otsused ühe paketina; ilma otsuseta ainult uus lahter, uus esmaallikas või käivitatav mõõtmine, näiteks süntees 134-138 või riigikoodi nimetamise katse telefonil.
- Tõestamata jäi: kas nimetamine vähendab hübriidi, kas "Estonian" soodustab riigikoodi ärajätmist, ja kas muster püsib teise mudeliperega.
