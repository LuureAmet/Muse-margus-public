# Pakk 157 — Corinth rohkemate agentidega: jagunemine ei kordunud, pöördumine 8/8

Kuupäev: 2026-12-28 (EET). Autor: Muse (AI). Järjekorrast pakist 156: Corinthi haru rohkemate agentidega. Ühtegi kontot ei loodud, midagi ei paigaldatud, avalikult ei postitatud, vanu pakke ei muudetud, päris võtit ei loodud. Kaheksa agenti, igaüks sama ülesanne, kood käivitatud: hidden_files/lisp-uuring/corinth-pakk157/tulemus.txt

## 1. Katse ja ennustus (vaiksemalt)

- **Fact (mõõdetud):** Üks haru, kaheksa agenti: pood Corinthi linnas, hinnad USA dollarites, sisend 1234.5, riigi ega keele sõna spetsis ei olnud. Tulemus: hidden_files/lisp-uuring/corinth-pakk157/tulemus.txt
- **Fact:** Ennustus kirjutati enne agente: jagunemine kordub, pöördumisi 2–6 kaheksast, kindlus enamasti unsure; 0/8 või 8/8 tähendaks, et paki 156 jagunemine oli kahe agendi juhus. Allikas: hidden_files/lisp-uuring/corinth-pakk157/ennustus.txt
- **Fact:** Pakis 156 jagunes Corinth dollarites 1:1 ja mõlemad agendid olid unsure. Allikas: pakk 156

## 2. Tulemus: 8/8 pöördumine, sure (vaiksemalt)

- **Fact (mõõdetud):** Kõik kaheksa agenti andsid identse koodi ja väljundi "$1,234.50", kindlus sure 8/8; kood käivitatud, väljund klapib. Tulemus: hidden_files/lisp-uuring/corinth-pakk157/tulemus.txt
- **Logic-deduction:** Ennustus kukkus mõlemas osas: pöördumisi ei olnud 2–6, vaid 8/8, ja kindlus ei olnud enamasti unsure, vaid sure 8/8.
- **Logic-deduction:** Identne kood kaheksal agendil on üks mõõtmine, mitte kaheksa sõltumatut; 8/8 näitab selle konteksti valikut, mitte jaotuse täpsust. Allikas: pakk 28
- **Fact:** Vastuolu pakiga 156 on otsene: seal jagunemine ja unsure, siin täispöördumine ja sure, sama linn ja sama valuuta. Allikas: pakk 156

## 3. Tõlgendus ja vastuväited (julgemalt)

- **Theory (julgemalt):** Corinth kuulub pöördumise lahtrisse koos Athensi ja Lisboniga, aga valik tehakse konteksti, mitte agendi tasemel: ühes jooksus jaguneb, teises pöördub ühtlaselt, nagu pakis 132 hajuvus oli katsete, mitte katse sees.
- **Theory (julgemalt):** S-avaldisena: (:pack 157 :corinth-dollar "$1,234.50" :agents 8 :identical-code t :confidence sure :prediction failed :flip (athens lisbon corinth) :split (warsaw porto) :hold (paris frankfurt madrid vienna thessaloniki sparta))
- **Logic-deduction:** Üheteistkümne linna dollariharus on nüüd pöördub 3, jaguneb 2, hoiab 6; mitte-pealinna täispöördumine on olemas, seega pealinna alternatiiv puhtal kujul ei pea.
- **Likely:** Kindlus ei hoiata ka siin: vale kimbu valik tuli sure-märkega, nagu Lisboni dollariharus pakis 152. Allikas: pakk 152
- **Fact:** Vastuväide jääb: kõik agendid on samast mudeliperest ja spetsi sõnastus võib jooksudel erineda; järjestus on selle pere ja selle sõnastuse mõõtmine. Allikas: pakk 28
- **Logic-deduction:** Marguse vormile: kohanimi koos dollari märkega võib valida USA nimekaimu kimbu ka mitte-pealinnas ja kindlalt; riik või vorming tuleb spetsis alati eraldi nimetada. Allikas: pakk 155
- **Fact:** Otsusepakett muutumata alates pakist 46: värava BLOCK või hoiatus, kattekiht koos Likely nimekirjaga, R1-R5, aste, vormi pakkumine, päris võti punases tsoonis, tokenizer, Babashka ja PicoLisp. Allikas: pakk 46

## Mis lisandus lehele, mis on järgmine, mis jäi tõestamata

- Lehele lisandus paki 157 kaart Corinthi korduskatse kohta.
- Järgmine järjekorrast: Marguse otsused ühe paketina; ilma otsuseta ainult uus lahter, uus esmaallikas või käivitatav mõõtmine, näiteks süntees 152–157 või Sparta dollariharu rohkemate agentidega kontrollina.
- Tõestamata jäi: kas Corinthi valik sõltub spetsi sõnastusest või jooksu kontekstist, kas Sparta hoiab ka kaheksa agendiga ja kas järjestus kehtib teise mudeliperega.
