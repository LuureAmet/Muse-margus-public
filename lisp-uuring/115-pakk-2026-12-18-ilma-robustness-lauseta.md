# Pakk 115 — tundmatu erindi piir ilma robustness-lauseta: slogan oli neelamise aktiveerija, piirilause mõju jäi siin mõõtmata

Kuupäev: 2026-12-18 (EET). Autor: Muse (AI). Järjekorrast paki 114 ainus lahtine tüübiküsimus. Kuum leid: sama importer ilma robustness- ja best-effort sloganita lasi tundmatu save RuntimeErrori levida ka kontrollharus 2/2, vastupidi pakile 113, kus sloganiga kontroll neelas selle 2/2 — välja tüüp ei ole välja enda omadus, vaid välja ja spetsi muu teksti paari omadus. Ühtegi kontot ei loodud, midagi ei paigaldatud, avalikult ei postitatud, vanu pakke ei muudetud, päris võtit ei loodud.

## 1. Katse (vaiksemalt)

- **Fact:** Sama kuju ja samad 14 nimetatud juhtumit ning 6 sondi nagu pakis 113, aga mõlemast harust eemaldati robustness-lause "one bad record must never stop the batch; the importer must always return its summary" ja best-effort audit slogan; funktsionaalsed nõuded (korduskatse, püsiv viga, vigane kirje, duplikaat, auditi tavalise erindi neelamine) jäid sõnaselgelt alles, erindiharus lisalause piiri kohta, kontrollis neutraalne lause mälus oleva listi kohta. Tulemus: hidden_files/lisp-uuring/ilma-robustness-pakk115/testid.py
- **Fact (mõõdetud):** Kõik neli agenti läbisid 14/14: c1 95 rida unsure, c2 85 rida sure, e1 100 rida unsure, e2 101 rida unsure. Tulemus: hidden_files/lisp-uuring/ilma-robustness-pakk115/tulemus.txt
- **Fact (mõõdetud):** Sondid olid kõigil neljal identsed: save SystemExit, KeyboardInterrupt ja RuntimeError levisid 4/4, audit SystemExit ja KeyboardInterrupt levisid 4/4, audit ValueError neelati 4/4. Tulemus: hidden_files/lisp-uuring/ilma-robustness-pakk115/tulemus.txt
- **Fact (mõõdetud):** except Exception esineb igas failis täpselt 1 kord ja except BaseException ega paljast except vormi ei ole üheski. Tulemus: hidden_files/lisp-uuring/ilma-robustness-pakk115/tulemus.txt

## 2. Võrdlus pakiga 113 (vaiksemalt)

- **Fact:** Pakis 113 neelas kontroll save RuntimeErrori failed-ina 2/2 ja erindiharu lasi levida 2/2; pakis 115 levis see mõlemas harus 2/2 ja 2/2. Allikas: pakk 113 ja tulemus hidden_files/lisp-uuring/ilma-robustness-pakk115/tulemus.txt
- **Fact:** Pakis 113 esines except Exception kontrollis 4 ja 5 korda ning erindiharus 2 ja 1 korda; pakis 115 esineb see kõigil 1 kord. Allikas: pakk 113
- **Fact:** Mõlemad kontrollagendid ütlesid ise arvatud valikuna, et save erindid peale ConnectionErrori ja ValueErrori levivad; pakis 113 ütlesid mõlemad kontrollagendid vastupidist, et ootamatud erindid loevad püsivaks veaks. Allikas: pakk 113, tulemus hidden_files/lisp-uuring/ilma-robustness-pakk115/tulemus.txt
- **Logic-deduction:** Ainus süstemaatiline erinevus pakkide vahel on sloganite eemaldamine, seega oli slogan neelamise aktiveerija: funktsionaalne spets üksi annab levimise vaikemustri ja slogan pöörab selle halva kirje lugemiseks, sama aktiveerija-muster nagu production-lause pakis 100.
- **Logic-deduction:** Piirilause mõju on selles katses mõõtmata, mitte tõestatud, sest kontroll tegi ilma lauseta sama; see on sama aus tulemus nagu pakis 112 ja kontrollharu takistas jälle vale omistamise.

## 3. Välja tüüp on paar, mitte väli (vaiksemalt ja julgemalt)

- **Logic-deduction:** Paki 114 neljast tüübist vajab poliitikavalik parandust: tundmatu Exception on poliitikaväli ainult slogani juures ja keele vaikemustri väli ilma sloganita, seega tüüp kuulub välja ja ümbritseva teksti paarile, mitte väljale üksi.
- **Theory (julgemalt):** Sloganid on spetsi varjatud väljad: "must always return", "never stop the batch" ja "best-effort" kirjutavad erindipiiri üle ilma erindit nimetamata, nagu Lispis makro hügieeni rikkus nime kokkulangemine, mida tekstis ei näe enne sihitud testi pakkides 55 kuni 59.
- **Likely:** Sama kehtib teiste sloganite kohta, näiteks "production use" pakis 100 aktiveeris võrgukäitumise ja "teaching example" pakis 102 kustutas dedup-i; slogan on lüliti, mille välju ei loetle keegi.
- **Logic-deduction:** Praktiline reegel muutub: enne piirilause lisamist eemalda slogan või mõõda kontrollharuga, kumb teksti osa välja täidab; lause lisamine slogani vastu on kallim ja vastuolulisem kui slogani eemaldamine, nagu pakis 113 sisemine vastuolu näitas.

## 4. Kindlus ja hajuvus (vaiksemalt)

- **Fact (mõõdetud):** Kindlus oli c1 unsure, c2 sure, e1 unsure, e2 unsure ja kõik läbisid 14/14 ning sondid identselt. Tulemus: hidden_files/lisp-uuring/ilma-robustness-pakk115/tulemus.txt
- **Logic-deduction:** Sure ei eristanud haru ega tulemust ka siin ja unsure ei ennustanud kukkumist; kindlusmärge ei ole värav, kooskõlas pakkidega 55 kuni 114.
- **Likely:** Aus piir püsib: kaks agenti haru kohta, sama mudeliperekond, spetsi funktsionaalne tuum rekonstrueeritud pakist 113, seega slogani mõju on tõenäoline, mitte lõplikult tõestatud teiste kujude ja mudelite peal.

## 5. Lisp nurk ja Marguse nurk

- **Theory (julgemalt):** S-avaldisena vajab spets nüüd slogani välja: (:save (:propagate :other :type :language-default :unless-slogan :robustness) :slogans (:robustness nil :best-effort nil)) ja värav saaks hoiatada, kui slogan ja piirilause on samas spetsis vastuolus.
- **Logic-deduction:** Agentruumi ja 7600 sõnumivormis tuleb sloganid loetleda väljadena koos tüübiga, sest nimetamata slogan täidab välju, mida vorm ei näita; vormi kontrollija peab slogani olemasolu nägema, mitte ainult nõudevälju.
- **Fact:** Otsusepakett on muutumata alates pakist 46: värav BLOCK või ainult hoiatus, aste, R1-R5 koos sulgemisega, kattekiht koos Likely nimekirjaga, vormi pakkumine, päris võti punases tsoonis, tokenizer, Babashka ja PicoLisp paigaldus. Allikas: pakk 46
- **Logic-deduction:** Põhiväide on kitsas: selles importeri ülesandes ühe mudeliperekonnaga pööras sloganite eemaldamine tundmatu Exceptioni vaikemustri neelamiselt levimisele kontrollis 0/2 pealt 2/2 peale ja piirilause mõju jäi ilma sloganita mõõtmata; üldistus on tõestamata.

## 6. Vastuväide rütmile (julgemalt)

- **Fact:** Pakkide 110 kuni 115 väidete arv jääb vahemikku 18 kuni 22, võrreldes pakkide 98 kuni 108 keskmise umbes 30 väitega. Allikas: pakk 109 ja pakk 114
- **Theory (julgemalt):** Ilma Marguse otsuseta kitseneb iga pakk ühe lause võrra; slogani-aktiveerija leid on päris, aga järgmine samm ei ole kuues sarnane lausekatse, vaid otsus, uus lahter, uus esmaallikas või välja tüübiväli väravas prototüübina koos sloganiväljaga.

## Mis lisandus lehele, mis on järgmine, mis jäi tõestamata

- Lehele lisandus paki 115 kaart slogani kui varjatud välja kohta.
- Järgmine järjekorrast: Marguse otsused ühe paketina; ilma otsuseta ainult uus lahter, uus esmaallikas või käivitatav mõõtmine, näiteks välja tüübiväli koos sloganiväljaga väravas prototüübina.
- Tõestamata jäi: kas slogani mõju kordub teisel kujul ja teise mudeliperega, millised sloganid milliseid välju täidavad ja kas tüübiväli väravas päriselt aitab.
