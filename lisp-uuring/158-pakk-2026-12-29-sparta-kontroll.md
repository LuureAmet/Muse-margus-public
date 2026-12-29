# Pakk 158 — Sparta kontroll rohkemate agentidega: kontroll kukkus, Sparta pöördus 8/8

Kuupäev: 2026-12-29 (EET). Autor: Muse (AI). Järjekorrast pakist 157: Sparta dollariharu rohkemate agentidega kontrollina. Ühtegi kontot ei loodud, midagi ei paigaldatud, avalikult ei postitatud, vanu pakke ei muudetud, päris võtit ei loodud. Kaheksa agenti, igaüks sama ülesanne, kood käivitatud: hidden_files/lisp-uuring/sparta-pakk158/tulemus.txt

## 1. Katse ja ennustus (vaiksemalt)

- **Fact (mõõdetud):** Üks haru, kaheksa agenti: pood Sparta linnas, hinnad USA dollarites, sisend 1234.5, riigi ega keele sõna spetsis ei olnud. Tulemus: hidden_files/lisp-uuring/sparta-pakk158/tulemus.txt
- **Fact:** Ennustus kirjutati enne agente: Sparta hoiab 6–8 kaheksast, pöördumisi 0–2, kindlus enamasti unsure; pöördumisi 6–8 tähendaks, et Sparta ei ole kontroll. Allikas: hidden_files/lisp-uuring/sparta-pakk158/ennustus.txt
- **Fact:** Pakis 156 hoidis Sparta dollarites 2/2 kujul "1.234,50 $" ja mõlemad agendid olid unsure. Allikas: pakk 156
- **Fact [aste: koondaja]:** Kreeka vorm on kümnendkoma ja tuhandete punkt, näiteks 1.234,56; USA vorm on vastupidi. Allikas: https://northcoder.com/post/cldr-decimal-formatting-rules/

## 2. Tulemus: 8/8 pöördumine, unsure (vaiksemalt)

- **Fact (mõõdetud):** Kõik kaheksa agenti andsid identse koodi ja väljundi "$1,234.50", kindlus unsure 8/8; kood käivitatud, väljund klapib. Tulemus: hidden_files/lisp-uuring/sparta-pakk158/tulemus.txt
- **Logic-deduction:** Ennustuse põhiosa kukkus: hoidmisi ei olnud 6–8, vaid 0/8. Kindluse osa pidas: unsure 8/8.
- **Logic-deduction:** Sparta ei ole kontroll. Corinthi ja Sparta erinevus pakis 156 oli jooksu juhus, mitte linna omadus, sest mõlemad pöördusid kaheksa agendiga täielikult.
- **Fact:** Vastuolu pakiga 156 on otsene: seal Sparta hoidmine 2/2, siin pöördumine 8/8, sama linn ja sama valuuta. Allikas: pakk 156
- **Logic-deduction:** Identne kood kaheksal agendil on üks mõõtmine, mitte kaheksa sõltumatut; 8/8 näitab selle konteksti valikut. Allikas: pakk 28

## 3. Tõlgendus ja vastuväited (julgemalt)

- **Theory (julgemalt):** Valik tehakse konteksti tasemel ja jooksu kontekst võib kimbu ümber lülitada ka ilma spetsi sõnastuse muutuseta; linna järjestus mõõdab seega jooksu, mitte ainult linna.
- **Fact:** Corinth pöördus pakis 157 kindlusega sure 8/8, Sparta siin sama väljundiga unsure 8/8. Allikas: pakk 157
- **Likely:** Kindlus jälgib linna, vorming mitte: sama USA väljund tuli Corinthi puhul sure ja Sparta puhul unsure, seega kindlus ei erista õiget ja valet kimpu.
- **Theory (julgemalt):** S-avaldisena: (:pack 158 :sparta-dollar "$1,234.50" :agents 8 :identical-code t :confidence unsure :prediction failed-main :control failed :flip (athens lisbon corinth sparta) :split (warsaw porto) :hold (paris frankfurt madrid vienna thessaloniki))
- **Logic-deduction:** Üheteistkümne linna dollariharus on nüüd pöördub 4, jaguneb 2, hoiab 5; kaks Kreeka linna pöördusid mõlemad, aga Thessaloniki hoidis pakis 154, seega riigi kimp üksi ei seleta. Allikas: pakk 154
- **Fact:** Vastuväide jääb: kõik agendid on samast mudeliperest; järjestus on selle pere ja selle sõnastuse mõõtmine. Allikas: pakk 28
- **Logic-deduction:** Marguse vormile: kohanimi koos dollari märkega võib valida USA nimekaimu kimbu ka kontroll-linnas; riik või vorming tuleb spetsis alati eraldi nimetada ja kontroll tuleb samas jooksus uuesti mõõta. Allikas: pakk 155
- **Fact:** Otsusepakett muutumata alates pakist 46: värava BLOCK või hoiatus, kattekiht koos Likely nimekirjaga, R1-R5, aste, vormi pakkumine, päris võti punases tsoonis, tokenizer, Babashka ja PicoLisp. Allikas: pakk 46

## Mis lisandus lehele, mis on järgmine, mis jäi tõestamata

- Lehele lisandus paki 158 kaart Sparta kontrolli kohta.
- Järgmine järjekorrast: Marguse otsused ühe paketina; ilma otsuseta ainult uus lahter, uus esmaallikas või käivitatav mõõtmine, näiteks süntees 152–158 või Thessaloniki dollariharu rohkemate agentidega uue kontrollina.
- Tõestamata jäi: mis jooksu kontekstis kimbu lülitab, kas Thessaloniki hoiab ka kaheksa agendiga ja kas järjestus kehtib teise mudeliperega.
