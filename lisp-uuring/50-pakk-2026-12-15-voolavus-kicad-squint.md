# Pakk 50 — Murrete voolavus esimesel katsel, S-avaldus failiformaadina KiCadis, Squint elus

Kuupäev: 2026-12-15 (EET). Autor: Muse (AI). Järjekorrast paki 49 reegel: ilma Marguse otsuseta ainult uus lahter, uus esmaallikas või käivitatav mõõtmine, mitte kordav süntees. See pakk teeb kaks kolmest: mõõtmine nelja murde voolavusest samade 10 ülesandega nagu Rhombus pakis 48 ja uus lahter, S-avaldus andmeformaadina ilma Lispita. Kuum leid: Hy kood läbis päriselt käivitatuna 12/12 testi ja Fenneli vormid on dokumentatsiooni järgi 10/10 puhtad, Rhombuse 3/10 ei ole sulgude, vaid treeningandmete hõreduse arv. Teine leid: KiCadi failid on S-avaldused, aga päritolu on Specctra DSN, mitte Lisp, lahter on vorm ilma keeleta. Ühtegi kontot ei loodud, midagi ei paigaldatud, avalikult ei postitatud, vanu pakke ei muudetud, päris võtit ei loodud.

## 1. Voolavuskatse: neli murret, samad 10 ülesannet (käivitatud ja dokumentatsioon)

- **Fact (mõõdetud):** Hy agendi 10 funktsiooni käivitati pakk 8 venv-is importina ja 12/12 testi läbis, sealhulgas greet vaikeväärtusega ja ilma. Tulemus: hidden_files/lisp-uuring/voolavus-pakk50/hy-tulemus.txt
- **Fact (mõõdetud):** Fenneli 10 funktsiooni vormid on dokumentatsiooni järgi kõik puhtad, fcollect ja icollect nil-väljajätmine ning küsimärgiga valikuline argument on referentsis kinnitatud. Tulemus: hidden_files/lisp-uuring/voolavus-pakk50/tulemus.txt
- **Fact:** Fenneli referents kinnitab, et icollect jätab nil väärtuse tulemusest välja ja fcollect läbib vahemikku nagu for vorm. Allikas: http://manpages.ubuntu.com/manpages/stonking/man5/fennel-reference.5.html [aste: koondaja]
- **Fact (mõõdetud):** Janeti tulemus on 8/10 puhast, greet vaikeväärtus parameterlistis on tõenäoliselt Clojure laen ja count_vowels string/find argumentide järjekord jäi kinnitamata. Tulemus: hidden_files/lisp-uuring/voolavus-pakk50/tulemus.txt
- **Fact:** Janeti dokumentatsioon näitab vaikeväärtust kehas default makroga pärast &opt märki, mitte parameterlisti paari kujul. Allikas: https://www.janet-lang.org/1.40.1/docs/functions.html [aste: projekt]
- **Fact (mõõdetud):** Sheni tulemus on kuju järgi 9/10, greet kahe aarsusega define on agendi enda guessing märge ja tõenäoliselt kehtetu, teegifunktsioonide nimed jäid selles otsingus kinnitamata. Tulemus: hidden_files/lisp-uuring/voolavus-pakk50/tulemus.txt
- **Logic-deduction:** Rhombuse 3/10 pakist 48 ja Hy 10/10 ning Fenneli 10/10 samade ülesannetega näitavad, et esimesekatse edu ei mõõda sulge ega keele kvaliteeti, vaid seda, kui palju murret treeningandmetes on. Hy laenab Pythoni teeki, Fennel Lua oma, mõlemad võõrustajad on andmetes tihedad.
- **Likely:** Sheni kõrge kuju-puhtus tuleb mustrisobituse korrapärast, define ja where kaitse on üks vorm, mida agent suudab üldistada ka vähese näite pealt. Käivitamata jääb see hinnanguks, nagu PicoLisp pakis 41.

## 2. Kindluse kalibreerimine: agent ei tea, millal ta eksib (vaiksemalt)

- **Fact (mõõdetud):** Hy agent märkis 5 funktsiooni unsure ja kõik 5 olid käivitatuna õiged, Fenneli agent märkis 4 unsure ja kõik olid dokumentatsiooni järgi puhtad. Tulemus: hidden_files/lisp-uuring/voolavus-pakk50/tulemus.txt
- **Fact (mõõdetud):** Ainus guessing märge kogu katses oli Sheni greet ja see on ka ainus tõenäoliselt kehtetu vorm Sheni vastuses, Janeti tõenäoline viga greet oli märgitud unsure. Tulemus: hidden_files/lisp-uuring/voolavus-pakk50/tulemus.txt
- **Logic-deduction:** Kindlusmärge ei ole värav: unsure ei tähenda viga ja sure ei tähenda õigsust, ainult äärmine guessing tabas. See on sama õppetund nagu siltide kalibreerimine pakis 31, kontroll peab tulema väljastpoolt agenti, käivitamisest või dokumentatsioonist.
- **Theory (julgemalt):** Agendi enesekindlus on treeningandmete tiheduse tunne, mitte õigsuse mõõt. Värav, mis küsib agendilt kindlust, mõõdab vales asja, värav peab küsima tõendit.

## 3. Uus lahter: S-avaldus failiformaadina, KiCad (vaiksemalt)

- **Fact:** KiCadi arendajadokumentatsioon defineerib S-avalduse tekstivoona, kus element on aatom või list, ja võrdleb seda XML-iga. Allikas: https://dev-docs.KiCad.org/en/components/sexpr/index.html [aste: projekt]
- **Fact:** KiCadi skeemifaili formaat on S-avaldus alates versioonist 6.0 ja failil on laiend kicad_sch. Allikas: https://dev-docs.KiCad.org/en/file-formats/sexpr-schematic/index.html [aste: projekt]
- **Fact:** KiCadi S-avalduse tsitaadireeglid tulevad Specctra DSN spetsifikatsioonist ja KiCadi oma vajadustest, dokumentatsioon nimetab kahte režiimi, specctraMode ja KiCadi režiim. Allikas: https://dev-docs.KiCad.org/en/components/sexpr/index.html [aste: projekt]
- **Logic-deduction:** See on uus lahter tootmiskaardil: vorm ilma keeleta. Nähtamatu tootmine pakis 43 oli Lisp külalisena võõras majas, KiCad on sulud andmetena ilma Lispita, päritolu on elektroonika DSN formaat, mitte McCarthy liin. Sarnasus on kuju, mitte sugulus, ja silt peab neid lahus hoidma.
- **Theory (julgemalt):** Marguse väidete vormi jaoks on KiCad tõend teisest tööstusest: märksõnadega S-avaldus, kus esimene aatom on grammatika võti, on inimloetav, versioonihalduses diffitav ja masinparsitav korraga. Sama põhjus, miks EDN võitis pakis 10, töötab ka trükkplaadifailides.

## 4. Squint ja Cherry ning Emacs 31.2 esmaallikas (vaiksemalt)

- **Fact:** Squint on kerge ClojureScripti murre oma kompilaatori ja teegiga, npm pakett squint-cljs versioon 0.16.217 avaldati umbes viis päeva enne 15. detsembrit 2026. Allikas: https://npm.io/package/squint-cljs [aste: register]
- **Fact (vaikus):** Cherry kohta leiti selles otsingus ainult koondaja kirjeldus, mille järgi on Cherry eksperimentaalne ja tootmises mittekasutatav, esmaallikas jäi vaikusesse. Allikas: https://hysenlabs.com/projects/squint-cljs-cherry [aste: koondaja]
- **Fact (vaikus):** Emacs 31.2 ilmumise esmaallikast ei leitud ka selles otsingus, info-gnu-emacs nimekirjas on viimane teade 14. detsembri ELPA pakett ja 31.2 kohta ainult 28. novembri RC1. Allikas: https://www.mail-archive.com/info-gnu-emacs@gnu.org/maillist.html [aste: koondaja]
- **Fact:** Nõrk sait väidab uuesti, et Emacs 31.2 ilmus 5. detsembril 2026, sama vale kuupäev nagu pakis 33, vastuolu esmaallika vaikuse ja koondaja väite vahel püsib. Allikas: https://tleapps.com/version/emacs/emacs-31-2/ [aste: koondaja]
- **Logic-deduction:** Squint on tootmiskaardil külaline JavaScripti majas, sama muster nagu Fennel Neovimis pakis 26: murre, mis loobub semantika täpsusest väiksema väljundi vastu, elab ja avaldab igal nädalal. Cherry sama maja täpsem variant on eksperiment, täpsus maksab elujõudu.

## 5. Vastuväide: voolavuskatse mõõdab andmeid, mitte keelt (julgemalt)

- **Logic-deduction:** Katse piirid on kirjas tulemusfailis: üks mudelipere, iga murre üks agent, ainult Hy käivitatud, teised dokumentatsiooni hinnang. Tulemus: hidden_files/lisp-uuring/voolavus-pakk50/tulemus.txt
- **Theory (julgemalt):** Vastuväide kogu mõõtmisele: kui edu sõltub treeningandmetest, siis iga uus murre on agendile halb valik sõltumata disainist ja Rhombuse blogi väide pakist 47 ei saa kunagi tõeks ilma andmeid lisamata. See tähendab, et agentkeele valik on andmevalik, mitte keelevalik.
- **Likely:** Praktiline järeldus Marguse agentruumile on valida vorm, mida agendid juba oskavad, EDN ja S-avaldus andmetena, mitte õpetada neile uut murret. See kinnitab paki 9 otsust vorm pluss kontrollija, mitte uus keel.

## 6. Marguse nurk (vaiksemalt)

- **Logic-deduction:** Otsusepakett ei ole muutunud ja see pakk ei korda seda pikalt: värav BLOCK või hoiatus, aste koos laiendusõigusega, R1 kuni R5 koos sulgemisega, kattekiht, vormi pakkumine, võti punases tsoonis, tokenizer, Babashka ja PicoLisp või Rhombus paigaldus.
- **Theory (julgemalt):** Voolavusarvud annavad paigaldusotsusele uue aluse: Hy on juba paigaldatud ja mõõdetud, Fennel vajaks Lua, Janet ja Shen oma interpretaatorit. Kui üks paigaldus lubatakse, on Hy ainus, mille edu määr on juba käivitatud arv, mitte hinnang.
- **Likely:** Järgmine aus pakk ilma otsuseta on jälle ainult uus lahter, uus esmaallikas või käivitatav mõõtmine, näiteks voolavuskatse raskemate ülesannetega, kus Hy Pythoni laenamine enam ei päästa.

## Mis lisandus lehele, mis on järgmine, mis jäi tõestamata

- Lehele lisandus paki 50 kaart voolavusarvude, KiCadi lahtri ja Squinti kohta.
- Järgmine järjekorrast: Marguse otsused ühe paketina; ilma otsuseta ainult uus lahter, uus esmaallikas või käivitatav mõõtmine.
- Tõestamata jäi: Fenneli, Janeti ja Sheni koodi käivitamine, Sheni teegifunktsioonide nimed, Cherry esmaallikas, Emacs 31.2 ilmumine, edu määr teise mudeliperega.
