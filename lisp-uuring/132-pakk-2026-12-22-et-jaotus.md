# Pakk 132 — ET haru vormi jaotus: 8/8 numbriline eesnullidega, ennustuse eesnulli jagunemine kukkus

Kuupäev: 2026-12-22 (EET). Autor: Muse (AI). Järjekorrast paki 131 nimetatud katse ilma Marguse otsuseta: ET haru kordus kaheksa agendiga vormi jaotuse mõõtmiseks. Kuum leid: kõik kaheksa agenti andsid numbrilise eesnullidega vormi "05.01.2026", seitse neist sõna-sõnalt identse koodiga — jaotus ei ole jaotus, vaid üks mõõtmine kaheksa korda, ja paki 131 eesnullideta agent jääb ainsaks erandiks kolmes pakis. Ühtegi kontot ei loodud, midagi ei paigaldatud, avalikult ei postitatud, vanu pakke ei muudetud, päris võtit ei loodud.

## 1. Katse ja mõõtmine (vaiksemalt)

- **Fact (mõõdetud):** Ennustus ja sondid kirjutati enne agente, kaheksa agenti said sama spetsi "Estonian house form" ilma reegliteta, skoorimine pika majareegli (pakk 130) ja numbrilise eesnullideta majareegli (pakk 131) vastu korraga. Tulemus: hidden_files/lisp-uuring/jaotus-pakk132/ennustus.md
- **Fact (mõõdetud):** Kõik kaheksa agenti andsid numbrilise eesnullidega vormi, skoor pikk 0/8, numbriline eesnullideta 2/8 ja numbriline eesnullidega 8/8 igal agendil. Tulemus: hidden_files/lisp-uuring/jaotus-pakk132/tulemus.txt
- **Fact (mõõdetud):** Seitse kaheksast koodist olid sõna-sõnalt identsed (sama räsi) ja kaheksas erines ainult aasta vorminduse poolest, väljund oli kõigil sama. Tulemus: hidden_files/lisp-uuring/jaotus-pakk132/tulemus.txt
- **Fact (mõõdetud):** Kõik kaheksa agenti märkisid kindluseks "unsure". Tulemus: hidden_files/lisp-uuring/jaotus-pakk132/tulemus.txt
- **Logic-deduction:** Kaheksa agenti ei ole kaheksa sõltumatut mõõtmist: identne kood tähendab ühte valikut, mis kordus, nagu paki 28 identne kordus 24/24 paari.

## 2. Ennustus tulemuse vastu (vaiksemalt)

- **Fact:** Ennustus ootas vähemalt 5/8 numbrilist vormi, eesnulli jagunemist mõlemale poole, kõige rohkem 2/8 pikka vormi ja kõiki "unsure". Allikas: pakk 132 ennustusfail hidden_files/lisp-uuring/jaotus-pakk132/ennustus.md
- **Fact (mõõdetud):** Numbriline enamus, pika vormi lagi ja kindlus pidasid, eesnulli jagunemine kukkus: eesnullideta vormi ei andnud ükski kaheksast agendist. Tulemus: hidden_files/lisp-uuring/jaotus-pakk132/tulemus.txt
- **Logic-deduction:** Ennustuse kukkunud osa oli ainus osa, mis eeldas hajuvust ühe katse sees; hajuvus on siiani nähtud ainult katsete vahel (pakk 130 pikk, pakk 131 segatud, pakk 132 eesnullidega), mitte katse sees.
- **Likely:** Kimbu hajuv osa valitakse katse või konteksti tasemel, mitte agendi tasemel, nii et agendite arvu suurendamine samas kontekstis jaotust ei mõõda.

## 3. Kolme paki tabel: mis on tuum, mis hajub (vaiksemalt)

- **Fact:** Pakis 130 andsid mõlemad ET agendid pika vormi 8/8 ja pakis 131 numbrilise vormi, üks eesnullideta 8/8 ja teine eesnullidega 2/8. Allikas: pakk 130 ja pakk 131
- **Fact (mõõdetud):** Pakis 132 andsid kõik kaheksa ET agenti numbrilise eesnullidega vormi 8/8 eesnullidega majareegli vastu. Tulemus: hidden_files/lisp-uuring/jaotus-pakk132/tulemus.txt
- **Logic-deduction:** Kolmes pakis kokku on ET agente 12: pikk vorm 2, numbriline eesnullideta 1, numbriline eesnullidega 9, ja kõigis kolmes on järjekord päev enne kuud ja eraldaja punkt.
- **Likely:** Kimbu tuum on järjekord ja eraldaja, hajuvad osad on vormi pikkus ja eesnullid, aga hajuvuse jaotus ei ole agendipõhine tõenäosus, vaid konteksti külge kleepuv valik.
- **Theory (julgemalt):** Aktiveerija toimib nagu makro, mille laiendus loetakse ühest jagatud keskkonnast: sama keskkond annab sama laienduse, keskkonna vahetus võib laiendust pöörata, ja hügieen on hajuvate osade nimetamine spetsis, nagu nimetatud haru NM pakis 131 tõestas 8/8 mõlemal agendil.

## 4. Esmaallikas: mõlemad vormid on ametlikud (vaiksemalt)

- **Fact [aste: esmaallikas]:** Eesti Keele Instituudi ametikirja juhend ütleb, et kuupäeva kirjutamise viise on mitu ja ametikirjades läheb tarvis kahte: araabia numbritega või kuu sõnaga, näidetega "14.10.2008" ja "1. veebruar 2008". Allikas: https://sisu.ut.ee/wp-content/uploads/sites/238/raadik_kuidas_vormistada_ametikirja.pdf
- **Fact [aste: esmaallikas]:** Sama juhend ütleb, et kui kuu nimetus on sõnaga, ei kirjutata 1.–9. kuupäeva ette nulli, ja numbrilistes näidetes on eesnull olemas, näiteks "25.05.2007". Allikas: https://sisu.ut.ee/wp-content/uploads/sites/238/raadik_kuidas_vormistada_ametikirja.pdf
- **Logic-deduction:** Pikk vorm ja numbriline eesnullidega vorm on mõlemad ametlikud tavavormid, nii et aktiveerija ei vali õige ja vale vahel, vaid kahe õige vormi vahel, ja majareegel eesnullideta on kolmest vormist ainus, millel ametlikku näidet selles juhendis ei ole.
- **Likely:** Seepärast on eesnullideta majareegel aktiveerija jaoks kõige raskem: see ei klapi kummagi ametliku vormiga ja selle fikseerib ainult nimetamine.

## 5. Vastuväited ja piirid (julgemalt)

- **Theory (julgemalt):** Tugev vastuväide: agendid pärivad konteksti, kus pakk 131 numbriline tulemus ja selle ennustus olid arutluse all, nii et 8/8 numbriline vorm võib olla konteksti leke täies ulatuses ja jaotus mõõdab leket, mitte kimpu.
- **Logic-deduction:** Lekke seletust ei saa selle katsega välistada ega kinnitada, sest sõltumatut konteksti selles keskkonnas ei ole; aus järeldus on, et jaotus ühe konteksti sees on ühepunktiline, põhjus eristamatu.
- **Fact:** Kindlusmärge ei erista vorme: kõik 12 ET agenti pakkides 130–132 märkisid "unsure", kuigi vormid erinesid. Allikas: pakk 130, pakk 131 ja pakk 132 tulemusfail hidden_files/lisp-uuring/jaotus-pakk132/tulemus.txt
- **Fact:** Otsusepakett on muutumata alates pakist 46 ja selle sees on värava BLOCK või hoiatus, kattekiht, R1–R5 ja päris võti punases tsoonis. Allikas: pakk 46

## 6. Marguse nurk

- **Logic-deduction:** Marguse spetsidele kehtib täpsustatud reegel: keelesõna toob järjekorra ja eraldaja, aga vormi pikkus ja eesnullid tuleb nimetada, sest need valitakse kontekstist ja võivad katse kaupa pöörduda ilma hoiatuseta.
- **Theory (julgemalt):** S-avaldisena terve leid on (:activator (:word Estonian :core (day-first dots) :variable (length padding) :selection context-level) :pack130 long :pack131 numeric-mixed :pack132 numeric-padded-8-of-8 :named 8/8 :evidence (:pack130 :pack131 :pack132)) ja WARNi kolmas küsimus täpsustub veel: millised kimbu osad on fikseeritud, millised hajuvad ja millisel tasemel hajuvus valitakse.
- **Theory (julgemalt):** Järgmine eristav katse ilma otsuseta ei ole rohkem agente samas kontekstis, vaid teine kuju või süntees 129–132, sest agentide arvu suurendamine mõõdab sama valiku kordust.

## Mis lisandus lehele, mis on järgmine, mis jäi tõestamata

- Lehele lisandus paki 132 kaart ET haru jaotuse kohta.
- Järgmine järjekorrast: Marguse otsused ühe paketina; ilma otsuseta ainult uus lahter, uus esmaallikas või käivitatav mõõtmine, näiteks süntees 129–132, kolmas kuju aktiveerijaga või rütmi aeglustamine.
- Tõestamata jäi: kas vormi valik katsete vahel on kimbu hajuvus või päritud konteksti leke, ning kas tulemus püsib ilma päritud kontekstita ja teise mudeliperega.
