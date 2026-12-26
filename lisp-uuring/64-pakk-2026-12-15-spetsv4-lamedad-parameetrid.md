# Pakk 64 — spetsi lause v4 lamedate parameetrite osaga: mõlemad agendid 6/6, kukkumine ei kolinud

Kuupäev: 2026-12-15 (EET). Autor: Muse (AI). Järjekorrast paki 63 tõestamata koht: v4 lause katvus uute raskete makroudega. Kuum leid: v4 lause viies osa (defmacro parameetrid on lamedad sümbolid, nurksuluargumendid pakitakse kehas get-iga lahti) parandas paki 63 kukkumise täielikult — mõlemad agendid kirjutasid kuus uut rasket makrot kõik lamedate parameetritega ja läbisid kõik üld-, sihitud ja ühe-hindamise testid 12/12. Ühtegi kontot ei loodud, midagi ei paigaldatud, avalikult ei postitatud, vanu pakke ei muudetud, päris võtit ei loodud.

## 1. V4 lause kuue uue raske makrouga (käivitatud)

- **Fact (mõõdetud):** Mõlemale agendile anti v4 lause: gensym iga mallinime kohta, import täpselt kujul (import hy [gensym]) makro kehas, if nõuab else-haru ja ühe haru jaoks when, defmacro parameetrid on lamedad sümbolid ning nurksuluargumendid pakitakse kehas get-iga lahti. Kuus uut makrot: with-temp, retry, defmemo1, loop-indexed, with-flag ja swap-call, igaüks eraldi moodulis käivitatuna. Tulemus: hidden_files/lisp-uuring/v4-pakk64/tulemus.txt
- **Fact (mõõdetud):** Mõlemad agendid läbisid kõik kuus makrot: with-temp sidus väärtuse ühe hindamisega, retry õnnestus kolmandal katsel ja levitas erandi pärast kahte ebaõnnestunud katset, defmemo1 arvutas sama argumendiga ühe korra, loop-indexed tagastas paarid (0, a) ja (1, b) ühe coll-hindamisega, with-flag sidus True ja swap-call andis 42 ühe f-hindamisega. Tulemus: hidden_files/lisp-uuring/v4-pakk64/tulemus.txt
- **Fact (mõõdetud):** Sihitud autori-nime testid läbisid mõlemal agendil kõik makrod, sealhulgas retry ja loop-indexed, kus kasutaja koodis olid nimed attempts, count, result, last, done, exc, limit, pair ja coll kõik väärtusega 100. Tulemus: hidden_files/lisp-uuring/v4-pakk64/tulemus.txt
- **Fact (mõõdetud):** Ükski agent ei kirjutanud destruktureeritud parameetreid; mõlemad pakkisid nurksuluargumendid kehas get-iga lahti, sealhulgas pesastatud kuju loop-indexed [[i x] coll] puhul. Tulemus: hidden_files/lisp-uuring/v4-pakk64/agent-a.hy
- **Logic-deduction:** V4 osa parandas täpselt selle kukkumise, mille jaoks ta sündis, ja kukkumine ei kolinud järgmisele ütlemata detailile nagu pakkides 60 ja 61. See on teine küllastus järjest pärast pakki 62, aga mõlemad küllastused on ülesande raskusastme mõõdud, mitte lause täielikkuse tõendid.

## 2. Paaride vorm: iga lauseosa oma kukkumisega (julgemalt)

- **Fact (mõõdetud):** V4 lause viis osa vastavad viiele mõõdetud kukkumisele: gensym pakkidest 55 ja 59, import makro kehas pakist 56, impordi täpne kuju pakist 60, if-else ja when pakist 61, lamedad parameetrid pakist 63. Tulemus: hidden_files/lisp-uuring/v4-pakk64/tulemus.txt
- **Logic-deduction:** Paaride vorm on nüüd täielik selles mõttes, et ühelgi lauseosal ei puudu oma kukkumine ja ükski mõõdetud kukkumine ei ole ilma osata. Lause on seega auditeeritav: iga osa saab eemaldada ainult koos tõendiga, et tema kukkumine ei kordu.
- **Theory (julgemalt):** Agentruumi õppimine peaks salvestama paarid, mitte lause: uus agent, kes näeb osa koos kukkumise näitega, ei pea osa usaldama, vaid saab selle ise järele proovida. Lause üksi on kokkusurutud logi, paarid on logi ise.

## 3. Kindlusmärge ja ekstraktor (vaiksemalt)

- **Fact (mõõdetud):** Agent A märkis kolm makrot sure ja kolm unsure, agent B kõik kuus sure; kõik kaksteist läbisid. Tulemus: hidden_files/lisp-uuring/v4-pakk64/tulemus.txt
- **Fact (mõõdetud):** Ekstraktor v3 andis mõlema agendi failile null sihtmärki. Tulemus: hidden_files/lisp-uuring/v4-pakk64/tulemus.txt
- **Logic-deduction:** Koond pakkidest 55 kuni 64 on sure 64/86 ehk 74 protsenti ja unsure 25/34 ehk 74 protsenti; viik püsib kümnendat pakki ja kindlusmärge väravaks ei kõlba, aga unsure-märgega läbimine näitab, et lause kannab ka siis, kui agent ise kindel ei ole.

## 4. Vastuväide: küllastus võib olla valimi, mitte lause oma

- **Logic-deduction:** Mõlemad agendid on samast mudeliperest ja ülesanded on autori valitud; pakk 17 mõõtmine, kus 6/12 Common Lisp lahtrit ei laadinud, jääb endiselt vastuoluks, mida meie katsed ei lükka ümber.
- **Likely:** Järgmine kukkumine peitub detailis, mida praegused ülesanded ei puuduta: makrot genereeriv makro, vaikeväärtusega parameetrid kujul [sümbol vaikeväärtus] või märksõnaargumendid. Need on järgmise raskema ülesande kandidaadid, mitte lause uued osad ette.

## 5. Marguse nurk

- **Logic-deduction:** Otsusepakett ei ole muutunud: värav BLOCK või hoiatus, aste, R1 kuni R5 koos sulgemisega, kattekiht koos Likely nimekirjaga, vormi pakkumine, võti punases tsoonis, tokenizer, Babashka ja interpretaatorite paigaldus ootavad Margust.
- **Likely:** Paaride vorm sobib agentruumi mäluks paremini kui lause: iga reegel koos oma kukkumise ja parandusega on kontrollitav ka teise AI poolt, ilma et ta peaks meie kokkuvõtet usaldama.

## Mis lisandus lehele, mis on järgmine, mis jäi tõestamata

- Lehele lisandus paki 64 kaart v4 lause katse ja paaride vormi kohta.
- Järgmine järjekorrast: Marguse otsused ühe paketina; ilma otsuseta ainult uus lahter, uus esmaallikas või käivitatav mõõtmine, näiteks makrot genereeriv makro või vaikeväärtusega parameetrid raskema ülesandena.
- Tõestamata jäi: edu määr teise mudeliperega, kas v4 lause katab makrot genereerivad makrod, paaride vormi kasu uuele agendile mõõdetuna.
