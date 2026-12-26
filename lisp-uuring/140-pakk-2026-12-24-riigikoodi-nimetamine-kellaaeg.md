# Pakk 140 — Riigikoodi nimetamine ei päästnud, keelesõnata telefon pöördus USA vormi, kellaaeg viienda kujuna

Kuupäev: 2026-12-24 (EET). Autor: Muse (AI). Järjekorrast paki 139 nimetatud riigikoodi nimetamise katse telefonil, lisaks kellaaeg viienda kujuna. Kuum leid: nimetatud haru säilitas +372 ainult 2/3 agendil, nimetamata kontroll 3/3 — nimetamine ei parandanud, üks nimetatud agent kaotas plussi just seetõttu, et sisendis plussi ei olnud. Keelesõnata telefoniharu pöördus täielikult USA vormi, vastuolus pakiga 138. Ühtegi kontot ei loodud, midagi ei paigaldatud, avalikult ei postitatud, vanu pakke ei muudetud, päris võtit ei loodud.

## 1. Katse ja ennustus (vaiksemalt)

- **Fact (mõõdetud):** Ennustus kirjutati enne agente: N nimetatud riigikood 3 agenti, C nimetamata "Estonian report" 3 agenti, U keelesõnata 3 agenti, sondid 52345678, 37252345678, 6123456, 80023456, 358401234567 ja 442071234567. Tulemus: hidden_files/lisp-uuring/riigikood-pakk140/ennustus-ja-sondid.txt
- **Fact (mõõdetud):** N tulemus: +372 alles 2/3, üks agent andis "3725 234 5678" ilma plussita, kodumaistele numbritele koodi ei lisatud 3/3. Tulemus: hidden_files/lisp-uuring/riigikood-pakk140/tulemus.txt
- **Fact (mõõdetud):** C tulemus: +372 alles 3/3, aga üks agent lisas +372 kõigile numbritele, ka kodumaistele ja välismaistele. Tulemus: hidden_files/lisp-uuring/riigikood-pakk140/tulemus.txt
- **Fact (mõõdetud):** Välismaist koodi ei säilitanud plussiga ükski üheksast telefonagendist: Soome ja UK number rühmitati toorelt, jäeti tooreks või pandi neile ette +372. Tulemus: hidden_files/lisp-uuring/riigikood-pakk140/tulemus.txt
- **Logic-deduction:** Ennustus kukkus kolmes kohas: nimetamine ei võitnud kontrolli, kontroll ei jätnud koodi ära ja välismaised koodid ei säilinud kummaski harus. Nimetamise mõju on jälle mõõtmata, nagu pakkides 112 ja 138, aga seekord on nimetatud haru ainus, kus +372 kadus.

## 2. Miks nimetamine ei töötanud: pluss on andmete osa (julgemalt)

- **Fact (mõõdetud):** Kadunud plussi agent ootas sisendis plussi ("has_plus") ja ilma selleta rühmitas kogu numbri, kuigi spets ütles koodi alles hoida. Tulemus: hidden_files/lisp-uuring/riigikood-pakk140/n2.py
- **Fact:** E.164 number on riigikood pluss riiklik number kuni 15 numbrit ja pluss on E.123 märge, et rahvusvaheline prefiks on vajalik [aste: koondaja]. Allikas: http://en.wikipedia.org/wiki/E.164
- **Logic-deduction:** Riigikoodi olemasolu ei ole numbrite kujust üheselt loetav: 37252345678 võib olla koodiga eesti number, aga 358401234567 koodi piir sõltub riigist. Ilma plussi või riikide tabelita ei tea agent, kus kood lõpeb.
- **Likely:** Nimetamislause eeldas, et agent teab, millal sisend koodi sisaldab; see eeldus oli spetsi varjatud väli. Täpne kuju oleks: sisend algab 372-ga ja on 10-11 numbrit, või sisend antakse plussiga.
- **Theory (julgemalt):** Lispis: riigikood on pakett, mille piir peab olema andmetes endis, nagu sümboli pakett. Pluss on paketi märk; ilma märgita on number paljas string ja iga lugeja arvab piiri oma vaikemustri järgi.

## 3. Keelesõnata telefon pöördus USA vormi (vaiksemalt)

- **Fact (mõõdetud):** U tulemus: kõik 3 agenti identselt USA vorm, 7-numbriline "612-3456" ja ülejäänud sondid toorelt muutmata. Tulemus: hidden_files/lisp-uuring/riigikood-pakk140/tulemus.txt
- **Fact:** Pakis 138 andis keelesõnata telefoniharu eesti rühmituse koos +372-ga. Allikas: pakk 138
- **Logic-deduction:** Vastuolu pakiga 138 on otsene: sama keelesõnata spets andis ühes jooksus eesti ja teises USA vaikemustri. Andmete kuju üksi ei aktiveeri eesti kimpu; paki 138 järeldus oli ühe jooksu valik.
- **Likely:** Jaotus elab jooksude vahel ka siin: jooksu sees 3/3 ühtne, jooksude vahel pöördub. Konteksti leke võib paki 138 tulemust seletada, aga selle jooksu USA vormi see ei seleta.
- **Theory (julgemalt):** Vaikemuster ilma keelesõnata on treeningandmete enamus, mitte andmete kuju: telefon ilma riigita on USA telefon, nagu raha ilma ühikuta oli punktiga ja protsent ilma sõnadeta komaga kadus.

## 4. Kellaaeg viienda kujuna (vaiksemalt)

- **Fact (mõõdetud):** ET haru: mõlemad agendid punktiga 24-tunnine, "00.00", "01.05", "13.05", "23.59". Tulemus: hidden_files/lisp-uuring/riigikood-pakk140/tulemus.txt
- **Fact (mõõdetud):** US haru: mõlemad agendid 12-tunnine sõnadega "midnight", "1:05 a.m.", "1:05 p.m.", "11:59 p.m.". Tulemus: hidden_files/lisp-uuring/riigikood-pakk140/tulemus.txt
- **Fact (mõõdetud):** Keelesõnata haru: mõlemad agendid kooloniga 24-tunnine, "00:00", "01:05", "13:05", "23:59". Tulemus: hidden_files/lisp-uuring/riigikood-pakk140/tulemus.txt
- **Fact:** CLDR eesti lühike ajavorm on "HH:mm" kooloniga [aste: esmaallikas]. Allikas: https://www.unicode.org/cldr/cldr-aux/charts/30/delta/et.html
- **Logic-deduction:** Vastuolu: agendid valisid eesti harul punkti, CLDR ütleb koolon. Jagunev väli kellaajal on eraldaja ja see jaguneb keelesõna järgi, mitte standardi järgi; keelesõnata haru langes CLDR vormile.
- **Likely:** Punkt on eesti igapäevase kirjapildi mälujälg ja koolon rahvusvahelise vormi oma; keelesõna "Estonian" aktiveeris igapäevase, mitte standardi kimbu.
- **Theory (julgemalt):** US haru leiutas sõnad "midnight" ja "a.m." punktidega, mida spets ei nimetanud: keelesõna aktiveerib terve registri koos sõnavaraga, nagu järjekorra nimed pakis 94.

## 5. Marguse nurk ja vastuväide

- **Fact (mõõdetud):** Kõik 15 agenti märkisid kindluseks "unsure", ka need, kelle väljund oli teistega identne. Tulemus: hidden_files/lisp-uuring/riigikood-pakk140/tulemus.txt
- **Logic-deduction:** Marguse spetsidele: riigikoodi nimetamisest ei piisa, tuleb nimetada täpne kuju ja sisendi märk (pluss või 372 algus ja pikkus). Telefonil ja kellaajal tuleb keelesõna alati kirjutada, sest keelesõnata vaikemuster on USA või rahvusvaheline, mitte eesti.
- **Theory (julgemalt):** S-avaldisena: (:pack 140 :naming (phone-country-code :effect unmeasured :named 2/3 :control 3/3) :no-language-word (phone us-default :contradicts pack-138) :time (et dot us words nl colon) :confidence (unsure 15/15))
- **Fact:** Otsusepakett on muutumata alates pakist 46: värava BLOCK või hoiatus, kattekiht koos Likely nimekirjaga, R1-R5, aste, vormi pakkumine, päris võti punases tsoonis, tokenizer, Babashka ja PicoLisp. Allikas: pakk 46

## Mis lisandus lehele, mis on järgmine, mis jäi tõestamata

- Lehele lisandus paki 140 kaart riigikoodi nimetamise ja kellaaja kohta.
- Järgmine järjekorrast: Marguse otsused ühe paketina; ilma otsuseta ainult uus lahter, uus esmaallikas või käivitatav mõõtmine, näiteks täpse kujuga riigikoodi lause koos plussiga sisendiga või kuues kuju aktiveerijaga.
- Tõestamata jäi: kas täpse kujuga lause päästab välismaised koodid, kas punkt kellaajal püsib teises jooksus ja kas muster püsib teise mudeliperega.
