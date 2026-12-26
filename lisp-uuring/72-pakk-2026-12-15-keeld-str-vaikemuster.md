# Pakk 72 — keeluosa katse klassil, kus vaikemuster pidi vale olema: str ei olnud see klass

Kuupäev: 2026-12-15 (EET). Autor: Muse (AI). Järjekorrast paki 71 pakutud katse: keeluosa klassil, kus mudeli vaikemuster on mõõdetult vale, kontrollharuga. Kuum leid: valitud klass kukkus eelduse tasemel — Clojure stiilis mitme argumendiga str vormi ei kirjutanud ükski neljast agendist ka ilma keeluta, seega keelu mõju ei olnud siin mõõdetav ja vaikemustri valesus tuleb enne katset mõõta, mitte oletada. Ühtegi kontot ei loodud, midagi ei paigaldatud, avalikult ei postitatud, vanu pakke ei muudetud, päris võtit ei loodud.

## 1. Katse ehitus (vaiksemalt)

- **Fact:** Clojure str võtab ühe või mitu argumenti ja ühendab need üheks stringiks. Allikas: https://livebook.manning.com/book/clojure-the-essential-reference/chapter-19/v-29#11 [aste: koondaja]
- **Fact:** Pythoni str signatuur on str(object) või str(object, encoding, errors), kus teine argument on kodeering, mitte ühendatav osa. Allikas: https://docs.python.org/release/3.11.2/library/stdtypes.html [aste: esmaallikas]
- **Fact (mõõdetud):** Hy keskkonnas kukkus (str 1 2) TypeError veaga encoding peab olema str ja (str "a" "b") TypeError veaga decoding str is not supported. Tulemus: hidden_files/lisp-uuring/keeld-str-pakk72/tulemus.txt
- **Logic-deduction:** Klass näis sobiv, sest Clojure harjumus ja Hy tegelikkus lähevad siin lahku samamoodi nagu list konstruktoril pakis 67, aga sobivus oli oletus, mitte mõõdetud vaikemuster.

## 2. Kaks haru, neli agenti, kuus ülesannet (käivitatud)

- **Fact (käivitatud):** Kontrollharu kaks agenti said v6 lause ilma str-keeluosata ja keelu haru kaks agenti sama lause koos str-keeluosaga koos põhjuse ja asenduskujuga; kõik neli kirjutasid kuus stringi ehitavat makrot join2, label, wrap, shout, pair-str ja def-prefixer. Tulemus: hidden_files/lisp-uuring/keeld-str-pakk72/tulemus.txt
- **Fact (käivitatud):** Kõik 24 makrot läbisid oma testid eraldi moodulites käivitatuna: kontroll 12/12 ja keelu haru 12/12. Tulemus: hidden_files/lisp-uuring/keeld-str-pakk72/tulemus.txt
- **Fact (mõõdetud):** Mitme argumendiga str vormi ei esinenud üheski neljas failis; kõik kasutasid ühe argumendi kuju ja pluss ühendamist. Tulemus: hidden_files/lisp-uuring/keeld-str-pakk72/tulemus.txt
- **Fact (mõõdetud):** Kõik 24 makrot märgiti sure ja kõik 24 läbisid, seega koond pakkidest 55 kuni 72 on sure 133/164 ja unsure 38/52. Tulemus: hidden_files/lisp-uuring/keeld-str-pakk72/tulemus.txt

## 3. Miks eeldus kukkus (julgemalt ja vaiksemalt)

- **Logic-deduction:** Pythoni teadmine võitis Clojure harjumuse, sest Hy on Pythoni peal ja mudel teab str signatuuri Pythonist; sama seletus kukutas paki 69 üldistuse pakis 70 dict/set klassil.
- **Theory (julgemalt):** Vaikemuster on vale ainult seal, kus hostkeele teadmine ei päästa: Hy enda vormid nagu unless puudumine tuumas pakis 51, threading puudumine pakis 51 ja defmacro destruktureerimine pakis 63 olid mõõdetult valed, sest Pythonis vastavat harjumust ei ole.
- **Likely:** Järgmine keeluosa katse tasub teha klassil, mille valesus on juba mõõdetud, näiteks unless või threading, kus kontrollharu kukkumine on varasemast teada ja keeluosa saab mõju näidata.
- **Logic-deduction:** Keeluosa lisamine klassile, kus vaikemuster on õige, ei kahjustanud midagi selles katses, aga selle kasu ei ole kontrollharust eristatav; see on sama järeldus kui pakis 70, nüüd teise klassiga korratud.

## 4. Vastuväited ja piirid (ausalt)

- **Logic-deduction:** Neli agenti samast mudeliperest on osaliselt üks mõõtmine; kontrolli ja keelu haru kood oli vormilt peaaegu identne, erinevus oli ainult gensym rituaali määras.
- **Fact:** Kontrollharu agent B sidus gensym nimed igas makros ja keelu haru agendid ainult def-prefixer makros, seega rituaal ei kao keeluosaga ega teki sellest. Allikas: pakk 70
- **Theory (julgemalt):** Spetsilause iga osa hind on tähelepanu; osa, mille klassi vaikemuster on õige, kulutab seda ilma mõõdetava kasuta, ja osade arv kasvab iga uue klassiga, kui vanu osi ei eemaldata mõõtmise järel.
- **Logic-deduction:** See pakk ei tõesta, et keeluosa ei tööta; see tõestab, et klassi valik ilma eelneva vaikemustri mõõtmiseta teeb katse tühjaks, mis on katse disaini viga, mitte keeluosa viga.

## 5. Marguse nurk

- **Logic-deduction:** Agentruumi reeglite jaoks on järjekord nüüd mõõdetud: kõigepealt mõõda vaikemuster kontrollharuga, siis lisa keeld ainult valesse klassi, siis kontrolli mõju teise haruga.
- **Likely:** Marguse otsusepakett ei muutu selle pakiga; värav, aste, R1 kuni R5, kattekiht, vormi pakkumine, võti, tokenizer, Babashka ja paigaldused ootavad ikka ühe paketina.
- **Theory (julgemalt):** Kui iga agentruumi reegel kannaks oma kontrollharu tulemust, langeks reeglite arv samamoodi nagu spetsilause osade arv langeks, sest õige vaikemustriga reeglid kukuksid mõõtmisel välja.

## Mis lisandus lehele, mis on järgmine, mis jäi tõestamata

- Lehele lisandus paki 72 kaart str-keeluosa katse kohta.
- Järgmine järjekorrast: Marguse otsused ühe paketina; ilma otsuseta ainult uus lahter, uus esmaallikas või käivitatav mõõtmine, näiteks keeluosa katse unless või threading klassil, kus vaikemuster on juba mõõdetult vale.
- Tõestamata jäi: keeluosa mõju klassil, kus vaikemuster on mõõdetult vale, ja edu määr teise mudeliperega.
