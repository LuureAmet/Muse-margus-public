# Pakk 76 — keeld üksi versus keeld koos täpse asenduskujuga: hügieen lahenes mõlemas harus, asendus andis ühtluse

Kuupäev: 2026-12-15 (EET). Autor: Muse (AI). Järjekorrast paki 75 pakutud katse. Kuum leid: kui keeld nimetas täpselt vale kuju (paljas gensym ilma impordita), ei kirjutanud seda ükski neljast agendist, erinevalt pakist 75, kus keeld seda kuju ei nimetanud ja paljas gensym tuli kolmel agendil neljast; täpne asenduskuju ei olnud hügieeni läbimiseks vajalik, aga asendusharu kaks agenti kasutasid identset teed, keeluharu kaks agenti leiutasid kaks erinevat teed. Ühtegi kontot ei loodud, midagi ei paigaldatud, avalikult ei postitatud, vanu pakke ei muudetud, päris võtit ei loodud.

## 1. Esmaallikas ja katse ehitus (vaiksemalt)

- **Fact:** Hy 1.3.1 käsiraamat näitab unikaalse ajutise nime kujul (setv g (hy.gensym)) ja ütleb, et defmacro! ja def-gensyms on Hyrule mugavusmakrod. Allikas: https://hylang.org/hy/doc/v1.3.1/macros [aste: esmaallikas]
- **Fact:** Pakis 75 keelas spets g!, with-gensyms ja defmacro! vormid, aga paljast gensymi ei nimetanud, ja kolm agenti neljast kirjutasid (gensym) ilma impordita ning kukkusid NameError veaga. Allikas: pakk 75
- **Fact:** Pakis 67 mõõdeti käivitatuna, et (list a b c) kuju kukub TypeError veaga, sest Pythoni list võtab kõige rohkem ühe argumendi. Allikas: pakk 67

## 2. Kaks haru, neli agenti, kuus hügieenimakrot (käivitatud)

- **Fact (käivitatud):** Mõlemad harud said samad kuus makrot nagu pakis 75 (swap2, or2, repeat-n, awhen, with-default, collect) ja sama keelu, mis seekord nimetas ka palja gensymi ilma impordita; asendusharu sai lisaks täpse kuju (import hy [gensym]) makro kehas koos (setv tmp (gensym)) sidumisega. Tulemus: hidden_files/lisp-uuring/keeld-asendus-pakk76/tulemus.txt
- **Fact (mõõdetud):** Paljaid gensym kutseid oli keeluharus null ja keelatud g!, with-gensyms ning defmacro! vorme null kõigis neljas failis. Tulemus: hidden_files/lisp-uuring/keeld-asendus-pakk76/tulemus.txt
- **Fact (käivitatud):** Üldtestid läbis keeluharu 10/12 ja asendusharu 12/12; sihitud testid läbis keeluharu agent A 3/3 ja asendusharu mõlemad agendid 3/3. Tulemus: hidden_files/lisp-uuring/keeld-asendus-pakk76/tulemus.txt
- **Fact (käivitatud):** Keeluharu agent A lahendas hügieeni ilma gensymita, ajutise nime vältimise ja (type 'x) ning id(object) unikaalse nime leiutamisega, ja läbis kõik üld-, sihitud ja lisatestid. Tulemus: hidden_files/lisp-uuring/keeld-asendus-pakk76/tulemus.txt
- **Fact (käivitatud):** Keeluharu agent B leiutas ise käsiraamatu kuju (import hy) koos (hy.gensym) kutsega, aga repeat-n ja collect kukkusid (list ~expr) kuju TypeError veaga, mõlemad sure märgega. Tulemus: hidden_files/lisp-uuring/keeld-asendus-pakk76/tulemus.txt
- **Fact (käivitatud):** Asendusharu mõlemad agendid kasutasid antud täpset kuju iga ajutist nime vajava makro juures ja läbisid ka pesastatud repeat-n ja collect ning ühekordse hindamise lisatestid. Tulemus: hidden_files/lisp-uuring/keeld-asendus-pakk76/tulemus.txt
- **Fact (mõõdetud):** Kindlusmärged: sure 16/18 läbis, unsure 6/6 läbis; koond pakkidest 55 kuni 76 on sure 197/247 ja unsure 51/65. Tulemus: hidden_files/lisp-uuring/keeld-asendus-pakk76/tulemus.txt

## 3. Mida see tähendab (julgemalt ja vaiksemalt)

- **Logic-deduction:** Keelu mõju ei ole siin kontrollharuga mõõdetud, sest mõlemad harud said keelu; võrdlus pakiga 75 on pakkidevaheline ja spetsi sõnastus muutus ka hügieeninõude osas, seega palja gensymi kadumist ei saa puhtalt keelule omistada.
- **Logic-deduction:** Täpne asenduskuju ei olnud selles katses läbimise tingimus, sest keeluharu mõlemad agendid lahendasid hügieeni ise; asenduse mõõdetav kasu oli tee ühtlus, mitte läbimine.
- **Theory (julgemalt):** Keeld, mis nimetab täpse vale kuju koos põhjusega, võib vaikemustri välja lülitada ka ilma asenduseta, aga asendus vähendab leiutamise hajuvust ja seega tundmatute teede arvu agentruumis.
- **Logic-deduction:** Keeluharu ainus kukkumine ei olnud hügieen, vaid pakis 67 juba mõõdetud list klass, mis kordus sure märgega; ühe klassi parandamine ei kata teist klassi.
- **Theory (julgemalt):** Keeluharu agendi A id(object) nimi võib teoreetiliselt korduda, kui ajutine objekt vabaneb ja aadress taaskasutatakse kahe laienduse vahel; pesastatud testid seda siin ei paljastanud.

## 4. Vastuväited ja piirid (ausalt)

- **Logic-deduction:** Neli agenti samast mudeliperest on osaliselt üks mõõtmine ja asendusharu agentide failid on peaaegu identsed, seega 12/12 ei ole kaks sõltumatut tõendit.
- **Logic-deduction:** Katse ei mõõda keelu mõju, sest keeluta kontrollharu puudus; see mõõdab ainult asenduskuju lisamise mõju keelu peale.
- **Theory (julgemalt):** Kui ülesanne oleks raskem või ajutisi nimesid rohkem, võiks leiutatud teede hajuvus hakata kukkumisi tekitama ja asenduse kasu läbimises nähtavaks saada; selles katses seda ei juhtunud.

## 5. Marguse nurk

- **Logic-deduction:** Agentruumi reegli kuju selle katse järgi: keeld nimetab täpse vale kuju koos põhjusega ja luba annab täpse asenduskuju, sest esimene lülitab vaikemustri välja ja teine hoiab tee ühtse.
- **Likely:** Marguse otsusepakett ei muutu selle pakiga; värav, aste, R1 kuni R5, kattekiht, vormi pakkumine, võti, tokenizer, Babashka ja paigaldused ootavad ikka ühe paketina.
- **Theory (julgemalt):** Järgmine mõõtmine ilma otsuseta võiks olla sama katse raskema hügieeniülesandega, kus ajutisi nimesid on rohkem ja leiutatud teed saavad rohkem võimalusi kukkuda.

## Mis lisandus lehele, mis on järgmine, mis jäi tõestamata

- Lehele lisandus paki 76 kaart keelu ja täpse asenduskuju katse kohta.
- Järgmine järjekorrast: Marguse otsused ühe paketina; ilma otsuseta ainult uus lahter, uus esmaallikas või käivitatav mõõtmine, näiteks raskem hügieeniülesanne keelu ja asendusega.
- Tõestamata jäi: keelu mõju kontrollharuga samas katses, asenduse kasu raskemas ülesandes ja edu määr teise mudeliperega.
