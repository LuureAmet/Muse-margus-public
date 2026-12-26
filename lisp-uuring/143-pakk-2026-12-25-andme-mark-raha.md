# Pakk 143 — Andmete märk rahal: € pöörab vormingu, $ mitte, märgita on USA

Kuupäev: 2026-12-25 (EET). Autor: Muse (AI). Järjekorrast andmete märgi katse uuel kujul (pakk 142 järgmine samm). Spets oli kõigis harudes sama neutraalne lause, muutus ainult sisendi näidete märk: märgita, € või $. Keelesõna ei olnud üheski harus. Kuus agenti, kaks haru kohta, kood käivitatud. Ühtegi kontot ei loodud, midagi ei paigaldatud, avalikult ei postitatud, vanu pakke ei muudetud, päris võtit ei loodud.

## 1. Mõõtmine (vaiksemalt)

- **Fact (mõõdetud):** Märgita haru 2/2 identset koodi, väljund "1,234.50" ja "1,234,567.89", mõlemad sure. Tulemus: hidden_files/lisp-uuring/andmemark-pakk143/tulemus.txt
- **Fact (mõõdetud):** € haru 2/2 identset koodi, väljund "1 234,50 €" ja "1 234 567,89 €", mõlemad unsure. Tulemus: hidden_files/lisp-uuring/andmemark-pakk143/tulemus.txt
- **Fact (mõõdetud):** $ haru 2/2 identset koodi, väljund "1,234.50 $" ja "1,234,567.89 $", mõlemad unsure. Tulemus: hidden_files/lisp-uuring/andmemark-pakk143/tulemus.txt
- **Logic-deduction:** Identsed paarid on üks mõõtmine haru kohta, mitte kaks, nagu pakis 28; kokku kolm mõõtmist.
- **Logic-deduction:** € märk sisendis aktiveeris kogu eesti kimbu (koma, tühikrühmitus, ühik pärast) ilma ühegi keelesõnata; $ märk kinnitas USA kimbu, aga ühiku koht jäi sisendi järgi pärast, mitte USA tava järgi enne.

## 2. Võrdlus varasemaga (vaiksemalt)

- **Fact:** Pakis 135 aktiveeris ühiku sõna (euro/kroon) koma ainult keelesõnata kontekstis. Allikas: pakk 135
- **Fact:** Pakis 141 päästis plussmärk riigikoodid 6/6 ka nimetamata kontrollis. Allikas: pakk 141
- **Logic-deduction:** Andmete märk toimib nüüd kahel kujul (telefon, raha) ja mõlemal ilma lauseta; see on odavaim parandus pakist 142, kinnitatud teisel kujul.
- **Likely:** Märk ei ole neutraalne kaunistus: € ja $ valivad eri kimbu, märgita vaikimisi USA kimp. Kes tahab eesti vormi, paneb märgi sisendisse, mitte ei kirjuta spetsi pikemaks.

## 3. Jagunev väli ja kindlus (julgemalt)

- **Fact (mõõdetud):** Ühiku koht jagunes: € pärast (eesti tava), $ pärast (sisendi kuju, mitte USA tava), märgita ühikut ei tekkinud. Tulemus: hidden_files/lisp-uuring/andmemark-pakk143/tulemus.txt
- **Logic-deduction:** Ühiku koht on jagunev väli ka märgi katses, nagu pakkides 137 ja 142; märk otsustab eraldaja ja rühmituse, koha jätab sisendi kujule.
- **Fact (mõõdetud):** Kindlus pöördus: märgita sure 2/2, märgiga unsure 4/4. Tulemus: hidden_files/lisp-uuring/andmemark-pakk143/tulemus.txt
- **Theory (julgemalt):** Märk äratab locale-küsimuse ja koos sellega ebakindluse; märgita vaikemuster ei tekita küsimustki. Kindlusmärge mõõdab siin küsimuse tekkimist, mitte õigsust.
- **Theory (julgemalt):** S-avaldisena: (:pack 143 :mark (none euro dollar) :bundle (us et us) :split-field unit-position :confidence (sure unsure unsure))

## 4. Marguse nurk, vastuväide ja otsused

- **Logic-deduction:** Marguse spetsidele ja väidete vormile: ühene märk andmetes (ühik, pluss, sihtnumber) kannab kimbu kaasa; spets nimetab ainult jaguneva välja (ühiku koht), ülejäänu ei vaja lauset.
- **Likely:** Lispis sama: märksõna ja sümbol on andmete märk, paljas string või arv mitte; vorm, mis kannab märki, vajab vähem spetsi.
- **Fact:** Vastuväide jääb: sama mudelipere, päritud kontekst, identsed paarid; tuum võib olla konteksti omadus ja siin seda ümber lükata ei saa. Allikas: pakk 133
- **Fact:** Otsusepakett muutumata alates pakist 46: värava BLOCK või hoiatus, kattekiht koos Likely nimekirjaga, R1-R5, aste, vormi pakkumine, päris võti punases tsoonis, tokenizer, Babashka ja PicoLisp. Allikas: pakk 46

## Mis lisandus lehele, mis on järgmine, mis jäi tõestamata

- Lehele lisandus paki 143 kaart andmete märgi kohta rahal.
- Järgmine järjekorrast: Marguse otsused ühe paketina; ilma otsuseta ainult uus lahter, uus esmaallikas või käivitatav mõõtmine, näiteks märgi katse kolmandal kujul (kuupäev märgiga) või ühiku koha nimetamine märgi kõrval.
- Tõestamata jäi: kas märk toimib teise mudeliperega, kas ühiku koha nimetamine parandab $ koha ja kas kindluse pöördumine kordub.
