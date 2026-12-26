# Pakk 74 — registriteooria katse makroülesandega: unless ei lekkinud, lekke klass vahetus

Kuupäev: 2026-12-15 (EET). Autor: Muse (AI). Järjekorrast paki 73 pakutud katse: sama semantika mis pakis 73, aga makro registris, kontrollharu ja keelu haruga. Kuum leid: registriteooria ennustus unless/threading kohta kukkus — makroülesandes ei kirjutanud neid vorme ükski neljast agendist ka ilma keeluta; selle asemel lekkisid makro registris kaks Hyrule vormi, millest üks annab vaikselt vale vastuse. Ühtegi kontot ei loodud, midagi ei paigaldatud, avalikult ei postitatud, vanu pakke ei muudetud, päris võtit ei loodud.

## 1. Katse ehitus (vaiksemalt)

- **Fact:** Hyrule käsiraamat loetleb defmacro! makro, kus g! algusega sümbolid saavad automaatselt gensym väärtuse, ja def-gensyms makro gensymide defineerimiseks. Allikas: https://hylang.org/hyrule/doc/v1.0.0 [aste: esmaallikas]
- **Fact:** Hy 0.29 käsiraamat ütleb, et Hyrule pakub gensymide mugavuseks defmacro! ja with-gensyms makrod. Allikas: https://hylang.org/hy/doc/v0.29.0/macros [aste: esmaallikas]
- **Fact:** Hy 1.2 käsiraamat nimetab Hyrule mugavusmakrodena defmacro! ja def-gensyms, with-gensyms seal enam ei ole. Allikas: https://hylang.org/hy/doc/v1.2.0/macros#the-basics [aste: esmaallikas]
- **Fact:** Pakis 73 ei kirjutanud unless, when-not, -> ega ->> vormi ükski neljast agendist funktsiooniülesandes, ka kontrollharus. Allikas: pakk 73

## 2. Kaks haru, neli agenti, kuus makrot (käivitatud)

- **Fact (käivitatud):** Kontrollharu kaks agenti said kuus makrot ilma keeluta ja keelu haru kaks agenti sama ülesande koos unless, when-not, -> ja ->> keeluga koos põhjuse ja asenduskujuga; semantika kattus osaliselt pakiga 73, aga ülesande tüüp oli makro. Tulemus: hidden_files/lisp-uuring/register-pakk74/tulemus.txt
- **Fact (mõõdetud):** Keelatud vormide esinemine oli null kõigis neljas failis, ka makro registri kontrollharus. Tulemus: hidden_files/lisp-uuring/register-pakk74/tulemus.txt
- **Fact (käivitatud):** Testid läbis kontrollharu 11/12 ja keelu haru 12/12; ainus kukkumine oli kontrollharu agendi B with-gensyms vorm, mis andis HyMacroExpansionError vea, sest with-gensyms Hy tuumas ei ole. Tulemus: hidden_files/lisp-uuring/register-pakk74/tulemus.txt
- **Fact (mõõdetud):** Kindlusmärged: sure 21/22 läbis, unsure 2/2 läbis; koond pakkidest 55 kuni 74 on sure 172/208 ja unsure 42/56. Tulemus: hidden_files/lisp-uuring/register-pakk74/tulemus.txt

## 3. Lekke klass vahetus registris (julgemalt ja vaiksemalt)

- **Fact (käivitatud):** Kontrollharu agent A kasutas tavalises defmacro sees g!xs, g!x, g!n ja g!user nimesid ja kõik üldtestid läbisid, sest Hy 1.3.1 sees on g! algusega nimi tavaline fikseeritud sümbol, mitte automaatne gensym. Tulemus: hidden_files/lisp-uuring/register-pakk74/tulemus.txt
- **Fact (käivitatud):** Sihitud test kasutaja muutujaga g!xs väärtusega 100 andis väljundi [1] oodatud 100 asemel, seega g! nimi annab vaikselt vale vastuse nagu fikseeritud nimi pakkides 58 ja 59. Tulemus: hidden_files/lisp-uuring/register-pakk74/tulemus.txt
- **Logic-deduction:** Registriteooria sai osalise kinnituse ja osalise ümberlükke korraga: makro register kutsus esile makrospetsiifilised Hyrule lekkevormid g! ja with-gensyms, aga unless ja threading leket ei kutsunud esile kumbki register.
- **Theory (julgemalt):** Lekke klass järgib ülesande alamregistrit, mitte ainult funktsiooni ja makro vahet: hügieeni alamregister kutsub g! ja with-gensyms vorme, toru alamregister ei kutsu threading vorme, sest pesastatud map ja filter on Hy treeningandmetes tugevam muster.
- **Logic-deduction:** Keeluosa mõju ei ole ka siin mõõdetav, sest kontrollharu ei teinud keelatud viga; neljas järjestikune katse pakkides 69 kuni 74 näitab sama mustrit ja keeluosa kasu tõestamine vajab klassi, kus kontrollharu samas katses kukub.

## 4. Vastuväited ja piirid (ausalt)

- **Logic-deduction:** g! lekke ohtlikkus on suurem kui with-gensyms lekke oma: with-gensyms kukub valjult NameError veaga, g! läbib üldtestid ja annab sihitud testis vaikselt vale vastuse.
- **Logic-deduction:** Neli agenti samast mudeliperest on osaliselt üks mõõtmine ja mõlemad harud kirjutasid peaaegu identse koodi, nagu pakkides 72 ja 73.
- **Theory (julgemalt):** Spetsilause vajab uut keeluosa g! ja with-gensyms kohta koos põhjusega, aga selle mõju mõõtmine vajab kontrollharu, kus leke samas katses kordub; üks leke ühes agendis ei ole veel vaikemustri tõestus.
- **Logic-deduction:** See pakk ei tõesta, et keeluosa ei tööta; see tõestab, et unless ja threading klass ei ole selles mudelis vale vaikemuster kummaski registris ja paki 51 leke oli ülesande üksikjuhtum, mitte klassi omadus.

## 5. Marguse nurk

- **Logic-deduction:** Agentruumi reeglite jaoks täpsustus: reegel peab nimetama lekke klassi ja alamregistri koos kontrollharu tulemusega, muidu keelab reegel vorme, mida keegi ei kirjuta, ja jätab vaikselt valed vormid katmata.
- **Likely:** Marguse otsusepakett ei muutu selle pakiga; värav, aste, R1 kuni R5, kattekiht, vormi pakkumine, võti, tokenizer, Babashka ja paigaldused ootavad ikka ühe paketina.
- **Theory (julgemalt):** Vaikse vea klass g! on agentruumi jaoks olulisem kui valju vea klass, sest vali viga peatab töö ise, vaikne viga läbib üldtestid ja jõuab tulemuseni.

## Mis lisandus lehele, mis on järgmine, mis jäi tõestamata

- Lehele lisandus paki 74 kaart registriteooria makrokatse kohta.
- Järgmine järjekorrast: Marguse otsused ühe paketina; ilma otsuseta ainult uus lahter, uus esmaallikas või käivitatav mõõtmine, näiteks g! ja with-gensyms keeluosa katse hügieeni alamregistris, kus leke siin mõõdeti.
- Tõestamata jäi: keeluosa mõju üheski klassis kontrollharuga samas katses, g! lekke kordumine uues katses ja edu määr teise mudeliperega.
