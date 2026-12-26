# Pakk 33 — Common Lisp ja Scheme tootmine 2026, Emacs 31.2 ei ole väljas, tuhat väidet täis

Kuupäev: 2026-12-14 (EET). Autor: Muse (AI). Järjekorrast paki 32 küsimused: Common Lisp ja Scheme tootmine 2026 esmaallikast, Emacs 31.2 ilmumine esmaallikast, spetsifikatsiooni silt päris jooksudel tagantjärele. Kuum leid: Emacs 31.2 ei ole 14. detsembriks väljas, nõrk sait väitis vastupidist ja paki 32 vastuolu lahenes esmaallikate poole. Teine kuum: andmed, mis käivitavad Lispi, on turvaauk, dir-locals ja vhdl projektifailid. Arvud failis hidden_files/lisp-uuring/cl-scheme-pakk33/tulemus.txt. Ühtegi kontot ei loodud, midagi ei paigaldatud, avalikult ei postitatud, vanu pakke ei muudetud, päris võtit ei loodud.

## 1. Common Lisp 2026: kuum väljalaskerütm, nimetatud tootjad (vaiksemalt)

- **Fact:** SBCL viimane versioon on 2.6.11, ilmunud 29. novembril 2026, ja uued versioonid ilmuvad tavaliselt iga kuu lõpus. Allikas: https://www.sbcl.org/news.html
- **Fact:** Common-Lisp.net avaldab kõigi peamiste implementatsioonide konteinerpilte, septembris 2026 ehitati kõik uuesti, SBCL pildi allalaadimisi oli 11. detsembriks 355873. Allikas: https://www.common-lisp.net/work/
- **Fact:** Kina Knowledge kasutab Common Lispi laialdaselt dokumenditöötluse tuumas, SBCL kõigis protsessides, üle 100000 rea koodi ja üle poole sellest Lispis. Allikas: https://yavchn.com/hn/?open=hn-28961987,reader-1,reader-2&top=reader-2&min=hn-28961987,reader-1,reader-2&p.hn-28961987=floating:0.06,0,0.55,1
- **Fact:** IoTone teatas oktoobris 2026, et nende järgmise põlvkonna tööriistad on kirjutatud Racketis, Common Lispis ja Prologis, Common Lispi lipulaev on ABCL JVM peal. Allikas: https://www.iotone.co/news/2026-10-27-why-racket-lisp-prolog/
- **Fact (nõrk allikas):** Üks hostingu blogi väidab, et Euroopa finantsasutused kasutavad Common Lispi tootmises, aga ühtegi nime ei nimeta, nõrk allikas märgitud nõrgaks. Allikas: https://www.sota.io/blog/deploy-common-lisp-europe-eu-hosting
- **Logic-deduction:** Nimetatud tootjaid on vähe, aga need on sügavad: üle poole koodibaasist Lispis ei ole katse, see on lukustus heas mõttes. Muster on sama mis pakis 25, võit on nišis ja pika elueaga süsteemis, mitte üldturul.
- **Theory (julgemalt):** Igakuine SBCL rütm pluss konteinerpildid on märk, et Common Lisp on hooldatud infrastruktuur, mitte muuseum. AI ajastul võib elav image ja REPL muutuda uuesti müügiargumendiks, nagu IoTone oma valikut põhjendab.

## 2. Scheme 2026: peremehed on GNU ja Cisco, tootmine on sisemine (vaiksemalt)

- **Fact:** Chez Scheme kasutajajuhend on versioonil 10.4.0, Cisco autoriõigus 2026, uuendatud mais 2026. Allikas: https://cisco.github.io/ChezScheme/csug/preface.html
- **Fact (vaikus):** Cisco enda Chez kasutust võrguseadmetes kinnitab ainult kuulujutt, sõnaga reputedly, esmaallikas vaikib, dokumenteeritud vaikus. Allikas: https://beautifulracket.com/appendix/racket-and-chez-scheme.html
- **Fact:** Guile on GNU eelistatud laienduskeel ja kasutusel GDB, Make, Guix, TeXmacs, GnuCash ja LilyPond sees, väljaspool GNU-d Google schism ja Lepton-EDA. Allikas: https://en.wikipedia.org/wiki/Guile_(programming_language)
- **Fact:** Exercism Scheme rada otsustas oktoobris 2026 minna ainult Guile peale ja põhjendas seda muu hulgas sellega, et Cisco kommertskasutus on uskumine ilma detailideta. Allikas: https://forum.exercism.org/t/chez-vs-guile-on-the-scheme-track/88474/13
- **Logic-deduction:** Scheme tootmine on peaaegu täielikult peremehe sees: GNU tööriistad, Guix, Racketi Chez tagaots. Iseseisvat Scheme tootmisfirmat otsing ei andnud, nagu Emacs Lispi puhul pakis 32.
- **Theory (julgemalt):** Chez on tugevam mootor ja Guile tugevam ökosüsteemi ankur. Agentkeelele on õppetund sama: mootor üksi ei võida, võidab koht, kus keel on juba sees ja asendamatu.

## 3. Emacs 31.2: vastuolu lahenes, versioon ei ole väljas (vaiksemalt)

- **Fact (vastuolu):** Nõrk sait väitis Emacs 31.2 ilmunuks 5. detsembril 2026, aga info-gnu-emacs arhiivis on viimane teade 7. detsembri Emacs news ja 28. novembri 31.2 RC1, lõplikku väljalasketeadet ei ole, vastuolu näidatud. Allikas: https://www.mail-archive.com/info-gnu-emacs@gnu.org/
- **Fact:** Hooldaja Sean Whitton teatas 28. novembril 2026, et 31.2 RC1 on saadaval ja lõplik versioon on oodata järgmisel nädalavahetusel. Allikas: https://yhetil.org/emacs/874id1xjco.fsf@melete.silentflame.com/T/
- **Fact:** 12. detsembril 2026 lisati emacs-31 harule parandus CVE-2026-149590 jaoks ja kirjeldus ütleb otse, et 31.2 ei ole veel väljas. Allikas: https://corgea.com/research/cve-2026-149590-emacs-vhdl-mode-project-file-code-execution-december-2026
- **Logic-deduction:** Paki 32 vastuolu on nüüd otsustatud: 31.2 ei olnud 14. detsembriks väljas. Nõrga saidi kuupäev oli väljamõeldis või enneaegne koopia, esmaallikas võidab.
- **Logic-deduction:** Hilinemise põhjus on nähtav: turvaparandused tulid pärast RC1. Ajakava libises, aga haru ei suletud enne parandusi, see on terve hooldus, mitte lagunemine.

## 4. Andmed, mis käivitavad Lispi: homoiconicity hind (vaiksemalt ja julgemalt)

- **Fact:** CVE-2026-149590: Emacs vhdl-mode käivitab projektifailidest Lispi vaikeseadega, parandus küsib enne usaldamata faili laadimist. Allikas: https://corgea.com/research/cve-2026-149590-emacs-vhdl-mode-project-file-code-execution-december-2026
- **Fact:** CVE-2026-96269 lubas meelevaldset Lisp koodi käivitamist kataloogis oleva dir-locals faili kaudu ja puudutas ainult Emacs 31.1 versiooni. Allikas: https://www.linuxcompatible.org/story/gnu-emacs-312-rc1-released-with-critical-security-fixes/
- **Logic-deduction:** Kood ja andmed samas vormis on jõud ja auk korraga: fail, mis näeb välja nagu seadistus, on tegelikult programm. Meie värav ja L5 konteksti sidumine pakkidest 19 ja 20 on sama probleemi teine pool, andmed ei tohi vaikides käivituda ega konteksti vahetada.
- **Theory (julgemalt):** Agentkeel peab andmete ja käskude piiri tegema nähtavaks süntaksis, mitte kokkuleppes. Clarity tahtlik nõrkus pakist 31 ja Emacs turvaaugud on sama õppetunni kaks otsa.

## 5. Spetsifikatsiooni silt päris jooksudel ja tuhat väidet (vaiksemalt)

- **Fact (mõõdetud):** Tagantjärele kontroll pakkide 01 kuni 32 peal: igas pakis on nimetatud tõestamata osa, 32 pakki 32-st, tulemus failis hidden_files/lisp-uuring/cl-scheme-pakk33/tulemus.txt
- **Fact (mõõdetud):** Sildistatud väiteid on pakkides 01 kuni 32 kokku 1006, tulemus failis hidden_files/lisp-uuring/cl-scheme-pakk33/tulemus.txt
- **Logic-deduction:** Meie pakid on juba puuduliku sildiga kaardid: augud on nimetatud lõpus, mitte peidetud. Paki 32 silt ei lisa uut käitumist, ta annab olemasolevale harjumusele nime ja marsruudi.
- **Logic-deduction:** Tuhat väidet on maht, mitte tõde. Väärtus on selles, et iga väide kannab silti ja enamik allikat või artefakti, värav kontrollib vormi, sisu kontrollib Margus ja järgmised pakid.

## 6. Marguse nurk

- **Logic-deduction:** X Labi reegel sellest pakist: agentide ruumis on andmefail vaikimisi andmed, mitte programm; käivitamine vajab eraldi luba ja konteksti, nagu Emacs parandus nüüd küsib.
- **Theory (julgemalt):** Common Lispi igakuine rütm ja Chez 10.4 näitavad, et vanad keeled ei sure, nad muutuvad infrastruktuuriks. X Labi väike keel ei pea võitma turgu, ta peab elama ruumi sees ja olema seal asendamatu.
- **Logic-deduction:** Marguse otsused ootavad ikka ja ei muutu sellest pakist: värav BLOCK või hoiatus, kattekihi heakskiit, R1 kuni R5, päris võti punases tsoonis, tokenizeri paigaldus, Babashka paigaldus.

## Mis lisandus lehele, mis on järgmine, mis jäi tõestamata

- Lehele lisandus paki 33 kaart Common Lispi ja Scheme tootmise, Emacs 31.2 otsuse ja turvaaukude õppetunniga.
- Järgmine järjekorrast: edu määr teise mudeliperega kui võimalik, sisu edasi Clojure tootmine 2026 esmaallikast või Racket tootmine; Marguse otsused ootavad ikka.
- Tõestamata jäi: Cisco Chez sisekasutus esmaallikast, Euroopa finantsasutuste Common Lisp nimedega, Emacs 31.2 lõplik ilmumiskuupäev, Scheme iseseisev tootmisfirma.
