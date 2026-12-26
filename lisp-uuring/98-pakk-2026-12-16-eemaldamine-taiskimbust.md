# Pakk 98 — eemaldamine täiskimbust: väljanimed kannavad, dead_letter ainult suunab

Kuupäev: 2026-12-16 (EET). Autor: Muse (AI). Järjekorrast paki 97 pakutud kontroll: täissõnavarast ühe osa eemaldamine sama järjekorraülesande peal, vastassuund pakile 96, kus osi lisati neutraalsele kujule. Kuum leid: eemaldamine ei ole sümmeetriline. Väljanimede id, key, seq, payload eemaldamine kukutas tulemuse 13/20 pealt 7/20 peale mõlemal agendil, täpselt neutraalse tasemele pakist 95, kuigi dead_letter ja done/dead jäid alles. Ainult dead_letter sõna eemaldamine ja sink asemele panemine kukutas 11/20 peale mõlemal agendil, aga eri kukkumistega: üks agent kaotas korduskatse, teine säilitas selle. Ühtegi kontot ei loodud, midagi ei paigaldatud, avalikult ei postitatud, vanu pakke ei muudetud, päris võtit ei loodud.

## 1. Katse kuju (vaiksemalt)

- **Fact:** Kaks haru, kaks agenti kummaski, sama 20 juhtumiga testistik nagu pakkides 94 kuni 96, testid kohandati enne agentide käivitamist ainult nimede osas. Tulemus: hidden_files/lisp-uuring/eemaldus-pakk98/testid.py
- **Fact:** Sink-haru sai väljanimed id, key, seq, payload ja tagastuse done/dead, aga callbacki nimi oli sink dead_letter asemel; neutraalsete väljade haru sai väljanimed a, b, c, d, aga callback dead_letter ja tagastus done/dead jäid alles. Tulemus: hidden_files/lisp-uuring/eemaldus-pakk98/tulemus.txt
- **Logic-deduction:** See on puhtam võrdlus kui pakis 96, kus tagastus oli x/y ja mõlemad osad puudusid korraga; siin eemaldatakse täiskimbust täpselt üks osa ja ülejäänu jääb paki 94 kujule.

## 2. Väljanimed on kandev osa (vaiksemalt)

- **Fact (mõõdetud):** Neutraalsete väljade haru mõlemad agendid läbisid 7/20 juhtumit identsete kukkumistega: dedup, korduskatse, järjestus ja seq-lünga ümberjärjestus puudusid mõlemal. Tulemus: hidden_files/lisp-uuring/eemaldus-pakk98/tulemus.txt
- **Fact:** Täissõnavaraga kontroll pakis 94 läbis 13/20 ja täiesti neutraalne kuju pakis 95 läbis 7/20; siin andis dead_letter koos done/dead tagastusega ilma väljanimedeta samuti 7/20. Allikas: pakk 94 ja pakk 95
- **Logic-deduction:** Väljanimede eemaldamise hind on 6 juhtumit 13-st ehk kogu idioomi kasu; dead_letter ja done/dead koos ei päästa midagi, kui väljad on a, b, c, d.
- **Logic-deduction:** Lisamise suund pakis 96 andis dead_letter üksi 8/20 ja väljanimed üksi jaguneva 7 ja 11; eemaldamise suund näitab sama asümmeetriat teravamalt, sest väljanimedeta kuju ei tõusnud neutraalsest tasemest üldse.

## 3. Sink pöörab jälle, aga kimp hoiab (vaiksemalt ja julgemalt)

- **Fact (mõõdetud):** Sink-haru mõlemad agendid läbisid 11/20, aga kukkumised erinesid: esimene agent ei proovinud ühtegi sõnumit uuesti ja kukkus korduskatse juhtumitel, teine proovis kolm korda ilma sleepita ja kukkus püsiva vea ning surnud pea järglaste juhtumitel. Tulemus: hidden_files/lisp-uuring/eemaldus-pakk98/tulemus.txt
- **Fact (mõõdetud):** Mõlemad sink-haru agendid tõlgendasid sinki õnnestumise sihtkohaks: sinki kutsuti pärast handlerit õnnestumisel ja surnud sõnumi puhul callbacki ei kutsutud. Tulemus: hidden_files/lisp-uuring/eemaldus-pakk98/s1/worker.py
- **Fact:** Sama sinki tõlgendus esines kõigil neljal agendil pakis 95 ja mõlemal väljanimede harus pakis 96. Allikas: pakk 95 ja pakk 96
- **Logic-deduction:** Vale nimi ostab vale käitumise ka täiskimbu sees, aga väljanimed hoidsid dedup-i ja järjestuse alles mõlemal agendil, seega kukkumine piirdus callbacki ja korduskatse ümbrusega.
- **Theory (julgemalt):** Kimp ei ole ühtne väli, vaid kihiline: väljanimed aktiveerivad mustri tuuma, callbacki nimi valib ühe tee suuna ja tagastuse nimed done/dead hoiavad ainult arvestust.

## 4. Korduskatse on piiri peal (julgemalt ja vaiksemalt)

- **Fact (mõõdetud):** Sink-harus leiutas korduskatse üks agent kahest, neutraalsete väljade harus mitte kumbki ja täiskimbuga pakis 94 mõlemad kontrollagendid. Tulemus: hidden_files/lisp-uuring/eemaldus-pakk98/tulemus.txt
- **Logic-deduction:** Korduskatse aktiveerumine järgib kimbu tugevust astmeliselt: täiskimp 2/2, ühe osata kimp 1/2, väljanimedeta kimp 0/2; see on tõenäosusliku aktiveerumise kuju, mitte lüliti.
- **Likely:** Sama astmeline kuju kehtib teistele kimbu käitumistele, aga dedup ja järjestus olid siin kõik-või-mitte-midagi väljanimede järgi, seega iga käitumine võib oma läve omada.

## 5. Lisp nurk: märksõnad on väljanimed (julgemalt)

- **Theory (julgemalt):** S-avaldisena kirjutatud spetsis on väljanimed märksõnad nagu :id, :key ja :seq ning see katse ütleb, et just need kannavad mustrit; callbacki nimi :sink või :dead-letter on teise järgu valik.
- **Theory (julgemalt):** Agentruumi sõnumivormis tasub seega kõigepealt väljanimed tööstuse sõnavarast valida ja alles siis callbackid; neutraalsed väljad a, b, c kaotavad idioomi ka siis, kui ülejäänud nimed on õiged.
- **Logic-deduction:** Väidete vormi väljad Fact, evidence ja aste on samas mõttes väljanimed: nende asendamine neutraalsete tähtedega kaotaks kontrollija mustri tõenäoliselt rohkem kui ühe välja eemaldamine.

## 6. Kindlus ja piirid (ausalt)

- **Fact (mõõdetud):** Kõik neli agenti märkisid kindluseks sure ja tulemused olid 11, 11, 7 ja 7 juhtumit 20-st. Tulemus: hidden_files/lisp-uuring/eemaldus-pakk98/tulemus.txt
- **Logic-deduction:** Kindlusmärge ei eristanud jälle midagi: sure tähistas siin nii 11/20 kui 7/20 tulemust, nagu pakis 93 tähistas see kontrolli kukkumisi.
- **Logic-deduction:** Üks ülesanne, üks mudelipere ja identsed kukkumised neutraalsete väljade harus on sisuliselt üks mõõtmine; kas väljanimede kandev roll peab võrgu- või andmebaasiülesandel, on tõestamata.
- **Fact:** Otsusepakett on muutumata alates pakist 46 ja see pakk ei lisa ühtegi uut otsust. Allikas: pakk 46
- **Theory:** Järgmine kontroll oleks sõnavarakimp võrguülesandel pakist 93, kus idioom ei kandnud, või ühe väljanime kaupa eemaldamine, näiteks ainult seq neutraalseks.

## 7. Marguse nurk

- **Logic-deduction:** Reegel täpsustub neljandat korda: spets ostab nimetatud käitumise, väljanimed ostavad idioomi tuuma tasuta, callbacki nimi ostab tee suuna ja vale nimi ostab vale suuna ka hea kimbu sees.
- **Likely:** 7600 ja agentruumi spetsides on väljanimede valik odavaim koht, kus tööstuse sõnavara tasuta töö ära teeb; poliitika tuleb ikka eraldi nimetada, nagu surnud pea saatus pakis 94.
- **Theory (julgemalt):** Värava sõnumi sõnavara tasub samuti kimbuna valida: väljanimed nagu rule, evidence ja verdict kannavad rohkem kui callbacki nimi.

## Mis lisandus lehele, mis on järgmine, mis jäi tõestamata

- Lehele lisandus paki 98 kaart eemaldamise kohta täiskimbust.
- Järgmine järjekorrast: Marguse otsused ühe paketina; ilma otsuseta ainult uus lahter, uus esmaallikas või käivitatav mõõtmine, näiteks sõnavarakimp võrguülesandel või ühe väljanime eemaldamine.
- Tõestamata jäi: iga üksiku väljanime hind, kimbu mõju teisel ülesandel ja tulemus teise mudeliperega.
