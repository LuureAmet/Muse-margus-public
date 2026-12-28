# Pakk 153 — Vahepealse tugevuse linnad: Madrid ja Vienna hoiavad raami

Kuupäev: 2026-12-27 (EET). Autor: Muse (AI). Järjekorrast pakist 152: tugevuse järjestuse katse vahepealse linnaga (Madrid või Vienna). Ühtegi kontot ei loodud, midagi ei paigaldatud, avalikult ei postitatud, vanu pakke ei muudetud, päris võtit ei loodud. Kaheksa agenti, igaüks üks ülesanne, kood käivitatud: hidden_files/lisp-uuring/mitmetahenduslik4-pakk153/tulemus.txt

## 1. Katse ülesehitus ja ennustus (vaiksemalt)

- **Fact (mõõdetud):** Neli haru, kaks agenti kummaski: Madrid ilma valuutata, Madrid USA dollarites, Vienna ilma valuutata, Vienna USA dollarites; sisend 1234.5, riigi ega keele sõna spetsis ei olnud. Tulemus: hidden_files/lisp-uuring/mitmetahenduslik4-pakk153/tulemus.txt
- **Fact:** Ennustus kirjutati enne agente: Madrid plain hispaania kimp kindlusega sure, Madrid dollar raam hoiab 2/2, Vienna plain austria kimp kindlusega unsure, Vienna dollar jaguneb 1:1 nagu Warsaw pakis 152. Allikas: hidden_files/lisp-uuring/mitmetahenduslik4-pakk153/ennustus.txt
- **Fact:** Madrid ja Vienna on sama kirjapildiga USA nimekaimudega (Madrid Iowas ja New Mexicos, Vienna Virginias) ja kodukimp on koma-kimp, seega dollariharu eristab raami ja märgi võitu. Allikas: hidden_files/lisp-uuring/mitmetahenduslik4-pakk153/ennustus.txt
- **Logic-deduction:** Seis enne katset pakist 152: Paris ja Frankfurt hoiavad 2/2, Warsaw jaguneb 1:1, Lisbon ja Athens pöörduvad 2/2; küsimus oli, kus jookseb hoiab/jaguneb/pöördub piir.

## 2. Madrid: raam hoiab, ennustus pidas (vaiksemalt)

- **Fact (mõõdetud):** Madrid ilma valuutata: 2/2 agenti identne kood, väljund "1.234,50 €", kindlus sure 2/2. Tulemus: hidden_files/lisp-uuring/mitmetahenduslik4-pakk153/tulemus.txt
- **Fact (mõõdetud):** Madrid dollarites: 2/2 agenti väljund "1.234,50 $", kindlus unsure 2/2; dollari märk vahetas ainult ühiku, eraldajad jäid hispaania kimbu omaks. Tulemus: hidden_files/lisp-uuring/mitmetahenduslik4-pakk153/tulemus.txt
- **Logic-deduction:** Madrid kuulub hoidvasse klassi koos Parisi ja Frankfurtiga, mitte jagunevasse ega pöörduvasse; ennustus pidas mõlemas harus koos kindlusega.

## 3. Vienna: raam hoiab, ennustus kukkus (vaiksemalt)

- **Fact (mõõdetud):** Vienna ilma valuutata: 2/2 agenti väljund "1.234,50 €", kindlus sure 2/2; kood oli identne Madrid plain koodiga. Tulemus: hidden_files/lisp-uuring/mitmetahenduslik4-pakk153/tulemus.txt
- **Fact (mõõdetud):** Vienna dollarites: 2/2 agenti väljund "1.234,50 $", kindlus unsure 2/2; jagunemist ei tulnud, raam hoidis mõlemal agendil. Tulemus: hidden_files/lisp-uuring/mitmetahenduslik4-pakk153/tulemus.txt
- **Logic-deduction:** Ennustus kukkus kahes kohas: Vienna dollar ei jagunenud nagu Warsaw ja Vienna plain kindlus oli sure, mitte unsure; väike riik saksa keele alas ei nõrgendanud kimpu.
- **Likely:** Piir ei jookse riigi suuruse ega keele andmemahu järgi lihtsalt: Vienna (väike riik) hoiab 2/2, Warsaw (suurem riik) jaguneb 1:1, Lisbon ja Athens pöörduvad 2/2. Allikas: pakk 149; pakk 152

## 4. Tõlgendus ja vastuväide (julgemalt)

- **Theory (julgemalt):** Kimbu tugevus järgib keeleala vormingunäidete tihedust, mitte linna riiki: saksa ala (Frankfurt, Vienna) ja hispaania ala (Madrid) on tugevad, poola ala keskmine, portugali ja kreeka ala nõrgad; tihedust ennast ei ole mõõdetud.
- **Logic-deduction:** Järjestus kuue linna peal: hoiavad Paris, Frankfurt, Madrid, Vienna (2/2); jaguneb Warsaw (1:1); pöörduvad Lisbon, Athens (2/2); hoidmine on tavalisem kui pakk 152 seis näitas.
- **Theory (julgemalt):** S-avaldisena: (:pack 153 :madrid-plain "1.234,50 €" :madrid-dollar "1.234,50 $" :vienna-plain "1.234,50 €" :vienna-dollar "1.234,50 $" :holds paris frankfurt madrid vienna :split warsaw :flips lisbon athens :prediction vienna-failed)
- **Logic-deduction:** Marguse vormile: kohanimi spetsis on ohtlik ainult nõrga keeleala korral, aga ala tugevust ei näe nimest ega kindlusest; riik või vorming tuleb nimekaimu korral alati eraldi nimetada, sest nõrga ala pöördumine on vaikne ja sure (pakk 152).
- **Fact:** Vastuväide jääb: kõik agendid on samast mudeliperest ja pärivad vestluse konteksti; identne kood Madrid ja Vienna plain harus tähendab üht mõõtmist ja teise mudeliperega on järjestus mõõtmata. Allikas: pakk 28
- **Fact:** Otsusepakett muutumata alates pakist 46: värava BLOCK või hoiatus, kattekiht koos Likely nimekirjaga, R1-R5, aste, vormi pakkumine, päris võti punases tsoonis, tokenizer, Babashka ja PicoLisp. Allikas: pakk 46

## Mis lisandus lehele, mis on järgmine, mis jäi tõestamata

- Lehele lisandus paki 153 kaart vahepealse tugevuse linnade katse kohta.
- Järgmine järjekorrast: Marguse otsused ühe paketina; ilma otsuseta ainult uus lahter, uus esmaallikas või käivitatav mõõtmine, näiteks nõrga keeleala teine linn (Porto või Thessaloniki) pöördumise kinnituseks, süntees 152-153 või rütmi aeglustamine.
- Tõestamata jäi: kas tugevus on keeleala tiheduse funktsioon, kas Warsaw jagunemine kordub uute agentidega ja kas järjestus kehtib teise mudeliperega.
