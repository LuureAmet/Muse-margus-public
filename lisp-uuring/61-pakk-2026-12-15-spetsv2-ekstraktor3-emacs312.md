# Pakk 61 — spetsi lause teine versioon parandas impordi mõlemal agendil; kukkumine kolis if-else reeglile; ekstraktor v3 näeb setv/for/defn nimesid

Kuupäev: 2026-12-15 (EET). Autor: Muse (AI). Järjekorrast paki 60 tõestamata kohad: spetsi lause teise versiooni katse uute makroudega ja ekstraktori setv-kuju katvus. Kuum leid: täpse impordi kujuga lause töötas — mõlemad agendid importisid kujul (import hy [gensym]) makro kehas ja ükski ei kukkunud impordi peal; ainus kukkumine oli Hy if ilma else-haruta, kõva süntaksiviga, mitte vaikne vale vastus. Ühtegi kontot ei loodud, midagi ei paigaldatud, avalikult ei postitatud, vanu pakke ei muudetud, päris võtit ei loodud.

## 1. Spetsi lause v2 kuue uue makrouga (käivitatud)

- **Fact (mõõdetud):** Mõlemale agendile anti sama lause: kasuta gensymi iga ajutise muutuja jaoks, impordi see makro kehas kujul (import hy [gensym]), test loeb autori nimed koodist välja. Kuus uut makrot olid with-temp, retry, accumulate, default-to, timed ja pair-up. Tulemus: hidden_files/lisp-uuring/spetsv2-pakk61/tulemus.txt
- **Fact (mõõdetud):** Agent A läbis kõik: kuus üldtesti ühekorde hindamise loenduritega, kuus sihitud testi autori keha-nimedega kasutajakoodis ja pesastatud testi, kõik oodatud väärtustega. Tulemus: hidden_files/lisp-uuring/spetsv2-pakk61/tulemus.txt
- **Fact (mõõdetud):** Agent B kukkus retry makro peal veaga HySyntaxError, sest kirjutas (if ~result (break)) ilma else-haruta; retry eemaldamisel läbisid ülejäänud viis makrot kõik üld-, sihitud ja pesastatud testid. Tulemus: hidden_files/lisp-uuring/spetsv2-pakk61/tulemus.txt
- **Logic-deduction:** Pakis 60 oli ainus kukkumiskoht impordi kuju ja v2 lause parandas selle mõlemal agendil; kukkumine ei kadunud, vaid kolis järgmisele ütlemata kohalikule detailile, Hy if-else reeglile, mis kukutas juba paki 51 unless makro. Iga parandatud lauseosa paljastab järgmise ütlemata detaili.
- **Likely:** Agentruumi spetsi lause vajab kolmandat osa: Hy if nõuab alati else-haru, ühe haru jaoks kasuta when. See on sama klassi detail nagu impordi kuju — treeningandmetes hõre, kõva veaga kukkuv.

## 2. Ekstraktor v3: setv, for ja defn mallinimed (käivitatud)

- **Fact (mõõdetud):** Sünteetilisel nelja makrouga failil leidis paki 60 ekstraktor v2 ainult ühe sihtmärgi neljast, let-nime _v; setv-nimed _tmp ja _acc ning defn-nimi _helper jäid nähtamatuks. Tulemus: hidden_files/lisp-uuring/spetsv2-pakk61/ekstraktor3.py
- **Fact (mõõdetud):** Ekstraktor v3 loeb quasiquote-mallist let, setv, for ja defn nimed ning leidis sünteetilisel failil kõik viis nime koos kujuga; paki 59 fikseeritud nimedega agendile andis ta kaksteist sihtmärki varasema kümne asemel, gensym-agentidele pakkidest 59, 60 ja 61 null. Tulemus: hidden_files/lisp-uuring/spetsv2-pakk61/tulemus.txt
- **Logic-deduction:** Ekstraktori katvus laienes ilma valepositiivideta gensym-koodil, aga piir jääb: mallinimed, mis tekivad muul kujul kui need neli, ja nimed väljaspool quasiquote-malli jäävad nähtamatuks. Värava kandidaadina on v3 parem kui v2, otsus lisada on Marguse oma.

## 3. Kindlusmärge (vaiksemalt)

- **Fact (mõõdetud):** Mõlemad agendid märkisid kõik kuus makrot sure; õigeid oli agent A 6/6 ja agent B 5/6, kokku sure 11/12. Tulemus: hidden_files/lisp-uuring/spetsv2-pakk61/tulemus.txt
- **Logic-deduction:** Koond pakkidest 55 kuni 61 on sure 39/58 ehk 67 protsenti ja unsure 18/26 ehk 69 protsenti; kindlusmärge ei erista siin midagi ja väravaks ei kõlba, nagu varemgi mõõdetud.

## 4. Emacs 31.2 ikka ei ole väljas (vaiksemalt, vastuolu näidatud)

- **Fact:** Dokumenteeritud vaikus esmaallikas: info-gnu-emacs loendi viimane teade 14. detsembril 2026 on ELPA pakett, 31.2 väljalasketeadet ei ole; viimane 31.2 teade on RC1 28. novembril 2026. Allikas: https://www.mail-archive.com/info-gnu-emacs@gnu.org/ [aste: register]
- **Fact:** Nõrk koondaja väidab endiselt, et Emacs 31.2 ilmus 5. detsembril 2026; see on vastuolus esmaallika vaikusega ja sama vale kuupäev, mis pakkides 50 ja 60 märgitud. Allikas: https://tleapps.com/version/emacs/emacs-31-2/ [aste: koondaja]
- **Logic-deduction:** Aste otsustab jälle vastuolu: koondaja kuupäev ei ole väljalase, kuni esmaallikas selle kinnitab. 31.2 lõplik ilmumine jääb lahtiseks küsimuseks, seda ei korrata iga pakk uuesti ilma uue esmaallikata.

## 5. Marguse nurk

- **Logic-deduction:** Otsusepakett ei ole muutunud: värav BLOCK või hoiatus, aste, R1 kuni R5 koos sulgemisega, kattekiht koos Likely nimekirjaga, vormi pakkumine, võti punases tsoonis, tokenizer, Babashka ja interpretaatorite paigaldus ootavad Margust.
- **Theory (julgemalt):** Spetsi lause kasvab iga mõõdetud kukkumisega ühe osa võrra ja see ongi agentruumi õppimismehhanism ilma otsuseta: lause on odav, mõõtmine on aus, aga lause ei asenda väravat, sest järgmine ütlemata detail on alati olemas.

## Mis lisandus lehele, mis on järgmine, mis jäi tõestamata

- Lehele lisandus paki 61 kaart spetsi v2, ekstraktor v3 ja Emacs 31.2 kohta.
- Järgmine järjekorrast: Marguse otsused ühe paketina; ilma otsuseta ainult uus lahter, uus esmaallikas või käivitatav mõõtmine, näiteks spetsi lause v3 if-else osaga uute makroudega.
- Tõestamata jäi: edu määr teise mudeliperega, Emacs 31.2 lõplik ilmumine, ekstraktori katvus muude sidumiskujude peal.
