# Pakk 51 — Raskem voolavuskatse murrab Hy täisedu, WAT on vorm ilma keeleta teises tööstuses, Cherry esmaallikas leitud

Kuupäev: 2026-12-15 (EET). Autor: Muse (AI). Järjekorrast paki 50 reegel: ilma Marguse otsuseta ainult uus lahter, uus esmaallikas või käivitatav mõõtmine. See pakk teeb kõik kolm: raskem voolavuskatse kolme murdega, WebAssembly tekstiformaat sama lahtri teise näitena ja Cherry esmaallikas, mis pakis 50 jäi vaikusesse. Kuum leid: Hy langes raskematel ülesannetel 10/10 pealt 6/8 peale ja mõlemad vead on Clojure laenud, unless makro sure märgega ja threading tuumas puuduv. Ühtegi kontot ei loodud, midagi ei paigaldatud, avalikult ei postitatud, vanu pakke ei muudetud, päris võtit ei loodud.

## 1. Raskem voolavuskatse: makro ja threading on murdekoht (käivitatud)

- **Fact (mõõdetud):** Hy agendi 8 raskemast ülesandest töötas käivitatuna 6, kuue funktsiooni 9/9 testi läbis pakk 8 venv-is. Tulemus: hidden_files/lisp-uuring/voolavus2-pakk51/hy-tulemus.txt
- **Fact (mõõdetud):** Hy unless makro kukkus HySyntaxError veaga, sest Hy if nõuab else haru ja agendi makro andis ainult ühe haru, agent oli märkinud selle sure. Tulemus: hidden_files/lisp-uuring/voolavus2-pakk51/tulemus.txt
- **Fact (mõõdetud):** Hy threading vorm kukkus NameError veaga, sest threading makro ei ole Hy tuumas, agent oli märkinud selle unsure. Tulemus: hidden_files/lisp-uuring/voolavus2-pakk51/tulemus.txt
- **Fact (mõõdetud):** Kõik neli Hy unsure märget, safe-div, memoize, parse-kv ja retry, olid käivitatuna õiged, ainus sure viga oli unless. Tulemus: hidden_files/lisp-uuring/voolavus2-pakk51/tulemus.txt
- **Logic-deduction:** Mõlemad Hy vead on Clojure mustrid, üheharuline if ja threading tuumas, mida agent kandis üle murdesse, kus neid ei ole. Raskus ei ole sulgudes ega algoritmis, kuus algoritmi olid õiged, raskus on murde erandite teadmises.
- **Likely:** Kindlusmärge pöördus pakiga 50 võrreldes ümber, seal tabas ainult guessing, siin tabas unsure threadingus ja sure eksis unlessis. Kindlus ei ole värav ka teist korda mõõdetuna.

## 2. Fennel ja Janet samade ülesannetega (vaiksemalt)

- **Fact:** Fenneli referentsi makro näide splicib keha kujul ,(unpack rest-body), mitte koma ja kolme punktiga. Allikas: https://git.sr.ht/~technomancy/fennel/blob/b93f6c9dbd38dc8bc663b190d31e180434a50ce6/reference.md [aste: projekt]
- **Fact (mõõdetud):** Fenneli agendi unless kasutas koma ja kolme punkti splice kujul ja märkis sure, dokumentatsiooni järgi on see tõenäoliselt vale, ülejäänud kuus vormi on puhtad ja memoize unpack sõltub Lua versioonist. Tulemus: hidden_files/lisp-uuring/voolavus2-pakk51/tulemus.txt
- **Fact:** Janeti try makro definitsioon boot failis võtab keha ja catch vormi, mille esimene element on veasidumisega tuple. Allikas: https://git.osmarks.net/mirrors/janet/raw/commit/672b705fafd92d762c9f6d8e51ff03faedc4a6be/src/boot/boot.janet [aste: projekt]
- **Fact (mõõdetud):** Janeti agendi safe-div try vorm klapib selle definitsiooniga kuigi agent märkis unsure, parse-kv scan-number muutis stringi numbriks spetsi vastu ja seitse ülesannet kaheksast on kuju järgi puhtad. Tulemus: hidden_files/lisp-uuring/voolavus2-pakk51/tulemus.txt
- **Logic-deduction:** Kolme murde peale kokku on makro ülesanne ainus, kus kaks agenti kolmest tõenäoliselt eksisid ja mõlemad sure märgega. Makro on koht, kus murded kõige rohkem erinevad ja treeningandmed kõige vähem üldistuvad.
- **Theory (julgemalt):** Agendi jaoks on iga murre üks keel pluss erandite nimekiri ja erandid on täpselt see, mida ta ei tea, et ta ei tea. Agentruumi vorm peab seega olema eranditeta, EDN andmetena, mitte makroga keel.

## 3. Uus lahter kasvab: WAT, S-avaldus assembleri tekstina (vaiksemalt)

- **Fact:** WebAssembly spetsifikatsioon ütleb, et mooduli tekstiformaat on abstraktse süntaksi renderdus S-avaldustesse ja soovitatud laiend on .wat. Allikas: https://webassembly.github.io/spec/core/text/conventions.html [aste: esmaallikas]
- **Fact:** W3C WebAssembly 1.1 tekstiformaadi peatükk ütleb sama lause S-avalduste renderduse kohta. Allikas: https://www.w3.org/2021/11/wasm-stage/text/conventions.html [aste: esmaallikas]
- **Logic-deduction:** KiCad pakis 50 ja WAT siin on sama lahter kahest tööstusest, vorm ilma keeleta, aga päritolu erineb, KiCadil Specctra DSN ja WATil teadlik S-avalduse valik spetsifikatsioonis. Lahter ei ole üksikjuhtum, see on muster.
- **Theory (julgemalt):** S-avaldus võidab seal, kus tekst peab olema korraga inimloetav ja masina abstraktse süntaksi täpne peegel, trükkplaat, assembler, väited. Lisp keelena kaotab, Lisp vormina võidab vaikselt igal pool.

## 4. Cherry esmaallikas ja vastuväide (vaiksemalt)

- **Fact:** Cherry npm pakett cherry-cljs versioon 0.6.39 avaldati umbes nädal enne 15. detsembrit 2026 ja paketi kirjeldus ütleb ise, et projekt on eksperiment ja tootmises mittekasutatav. Allikas: https://npm.io/package/cherry-cljs [aste: register]
- **Fact:** Cherry autor blogi kirjeldab Cherryt eksperimentaalse ClojureScripti kompilaatorina, mida saab npm paketina ilma JVM-ita käivitada ja teise projekti sisse põimida. Allikas: https://blog.michielborkent.nl/cherry-embed.html [aste: projekt]
- **Logic-deduction:** Paki 50 vaikus Cherry kohta oli otsingu, mitte projekti vaikus, esmaallikas on register ja autori blogi. Vaikuserida tuleb alati nimetada otsingu piiriga, muidu muutub meie piir projekti omaduseks.
- **Theory (julgemalt):** Vastuväide kogu voolavusmõõtmisele püsib, üks mudelipere ja iga murre üks agent tähendab, et arvud on suunad, mitte määrad. Kaks katset järjest näitavad sama suunda, makro ja erandid murravad, algoritmid mitte.

## 5. Marguse nurk (vaiksemalt)

- **Logic-deduction:** Otsusepakett ei ole muutunud, värav BLOCK või hoiatus, aste, R1 kuni R5 koos sulgemisega, kattekiht, vormi pakkumine, võti punases tsoonis, tokenizer, Babashka ja interpretaatorite paigaldus ootavad Margust.
- **Likely:** Kui üks paigaldus lubatakse, on Fennel või Janet nüüd huvitavam kui Hy, sest Hy on juba mõõdetud ja nende käivitamine muudaks dokumentatsiooni hinnangu arvuks. See on otsus, mitte paki tegevus.
- **Theory (julgemalt):** WAT ja KiCad koos annavad väidete vormile argumendi, mida ükski Lisp murre ei anna, vormi kasutavad tööstused, kes Lispist ei hooli. Vormi pakkumine teistele atlastele saab selle lause juurde, kui Margus pakkumise lubab.

## Mis lisandus lehele, mis on järgmine, mis jäi tõestamata

- Lehele lisandus paki 51 kaart raskema voolavuskatse, WAT lahtri ja Cherry esmaallika kohta.
- Järgmine järjekorrast: Marguse otsused ühe paketina; ilma otsuseta ainult uus lahter, uus esmaallikas või käivitatav mõõtmine.
- Tõestamata jäi: Fenneli ja Janeti koodi käivitamine, Fenneli unless tegelik käitumine interpretaatoris, edu määr teise mudeliperega, Emacs 31.2 ilmumine.
