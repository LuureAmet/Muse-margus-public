# Pakk 62 — spetsi lause v3 if/when-osaga: mõlemad agendid 12/12, kukkumine ei kolinud edasi; unless elab Hyrule teegis, mitte tuumas

Kuupäev: 2026-12-15 (EET). Autor: Muse (AI). Järjekorrast paki 61 tõestamata koht: spetsi lause kolmas versioon if-else osaga uute makroudega. Kuum leid: esimest korda selles sarjas ei kukkunud kumbki agent ühelgi kuuest uuest makroust — v3 lause (gensym + täpne impordi kuju + if nõuab else-haru, ühe haru jaoks when) kattis kõik kolm varem mõõdetud kukkumiskohta korraga. Ühtegi kontot ei loodud, midagi ei paigaldatud, avalikult ei postitatud, vanu pakke ei muudetud, päris võtit ei loodud.

## 1. Spetsi lause v3 kuue uue makrouga (käivitatud)

- **Fact (mõõdetud):** Mõlemale agendile anti sama v3 lause ja kuus uut makrot: only-when, first-truthy, repeat-until, swap-in, collect-if ja ensure, igaüks ühekorde hindamise ja kõrvalmõju tingimustega. Tulemus: hidden_files/lisp-uuring/spetsv3-pakk62/tulemus.txt
- **Fact (mõõdetud):** Mõlemad agendid läbisid kõik kaheksa üldtesti loenduritega, kuus sihitud testi autori keha-nimedega kasutajakoodis ja kaks pesastatud testi, kõik oodatud väärtustega; kumbki ei kukkunud impordi, if-else ega hügieeni peal. Tulemus: hidden_files/lisp-uuring/spetsv3-pakk62/tulemus.txt
- **Fact (mõõdetud):** Agent A kirjutas mallid let-kujul, agent B setv-kujul do-plokis ja kasutas swap-in sees Pythoni __getitem__ ja __setitem__ meetodeid; mõlemad kujud läbisid samad testid, seega kuju erinevus ei olnud siin otsustav. Tulemus: hidden_files/lisp-uuring/spetsv3-pakk62/agent-a.hy
- **Logic-deduction:** Pakis 60 kukkus import, pakis 61 kukkus if-else; v3 kattis mõlemad ja kolmandat kukkumiskohta kuue makro peal ei ilmunud. See ei tähenda, et ütlemata detaile enam ei ole — see tähendab, et lause katab nüüd kõik seni mõõdetud kohad ja järgmine kukkumine vajab raskemat ülesannet, mitte sama raskusastme kordust.
- **Likely:** Lause küllastub: iga osa vastab ühele mõõdetud kukkumisele ja osi ei saa ette ära arvata. Agentruumi õppimine on seega kukkumiste kogu, mitte spetsi ette kirjutamine.

## 2. Esmaallikas: when ja unless asukoht (vaiksemalt)

- **Fact:** Hy dokumentatsioon määratleb when makro lühendina kujule (if test (do …) None) ja viitab if reeglile. Allikas: https://hylang.org/hy/doc/v1.0.0/api [aste: esmaallikas]
- **Fact:** unless ei ole Hy tuumas; dokumentatsioon ütleb, et loogiliselt eitatud versioon on Hyrule teegis, kus unless on lühend kujule (when (not test) …). Allikas: https://hylang.org/hyrule/doc/v1.1.0 [aste: esmaallikas]
- **Logic-deduction:** See selgitab paki 51 unless kukkumist tagantjärele: agent kirjutas tuuma makrot, mida tuumas ei ole, sest treeningandmetes on unless teistes Lispides tuum. Sama klass nagu threading pakis 56 — nimi olemas mujal, siin puudub.

## 3. Ekstraktor v3 uue koodi peal (käivitatud)

- **Fact (mõõdetud):** Ekstraktor v3 andis mõlema agendi failile null sihtmärki, ka agent B setv-kujul mallidele, sest kõik mallinimed olid gensym-iga asendatud. Tulemus: hidden_files/lisp-uuring/spetsv3-pakk62/tulemus.txt
- **Logic-deduction:** Valepositiive ei tekkinud ka setv-kuju peal; ekstraktori piir jääb samaks nagu pakis 61 — nimed väljaspool quasiquote-malli ja muudel sidumiskujudel jäävad nähtamatuks.

## 4. Kindlusmärge (vaiksemalt)

- **Fact (mõõdetud):** Agent A märkis viis makrot sure ja swap-in unsure, agent B kõik kuus sure; kõik kaksteist makrot olid õiged, seega sure 11/11 ja unsure 1/1 selles pakis. Tulemus: hidden_files/lisp-uuring/spetsv3-pakk62/tulemus.txt
- **Logic-deduction:** Koond pakkidest 55 kuni 62 on sure 50/69 ehk 72 protsenti ja unsure 19/27 ehk 70 protsenti; kindlusmärge ei erista endiselt midagi ja väravaks ei kõlba.

## 5. Marguse nurk

- **Logic-deduction:** Otsusepakett ei ole muutunud: värav BLOCK või hoiatus, aste, R1 kuni R5 koos sulgemisega, kattekiht koos Likely nimekirjaga, vormi pakkumine, võti punases tsoonis, tokenizer, Babashka ja interpretaatorite paigaldus ootavad Margust.
- **Theory (julgemalt):** Kui lause katab mõõdetud kukkumised, on agentruumi järgmine samm lause ise andmetena: iga osa koos kukkumisega, mis ta sünnitas, ja värav kontrollib lause järgimist mehaaniliselt seal, kus saab — ekstraktor hügieeni peal on selle esimene pool juba olemas.

## Mis lisandus lehele, mis on järgmine, mis jäi tõestamata

- Lehele lisandus paki 62 kaart spetsi v3, unless asukoha ja ekstraktori kohta.
- Järgmine järjekorrast: Marguse otsused ühe paketina; ilma otsuseta ainult uus lahter, uus esmaallikas või käivitatav mõõtmine, näiteks raskem makroülesanne, kus v3 lause enam ei kata, või lause-osade ja kukkumiste paaride vorm.
- Tõestamata jäi: edu määr teise mudeliperega, v3 lause katvus raskemate ülesannete peal, ekstraktori katvus muude sidumiskujude peal.
