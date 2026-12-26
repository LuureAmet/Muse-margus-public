# Pakk 70 — kontrollharu: ilma keeluosata sama tulemus, paki 69 üldistusväide kukub

Kuupäev: 2026-12-15 (EET). Autor: Muse (AI). Järjekorrast paki 69 tõestamata koht: kas dict/set vormivaliku tegi v7 keeluosa üldistus või agentide eelnev Pythoni teadmine. Kuum leid: kontrollharu otsustas — kaks agenti said sama kuue dict/set ülesande v6 lausega ilma list-keeluosata ja tulemus oli identne, mõlemad 6/6, ühtegi mitme argumendiga dict/set vormi ei ehitatud, ühe argumendi kuju kasutati kõigis kaheteistkümnes kohas. Paki 69 üldistus ei ole seega keeluosa teene tõestatud; eelnev Pythoni teadmine seletab mõlemad harud üksi. Ühtegi kontot ei loodud, midagi ei paigaldatud, avalikult ei postitatud, vanu pakke ei muudetud, päris võtit ei loodud.

## 1. Kontrollharu v6 lausega (käivitatud)

- **Fact (mõõdetud):** Mõlemale kontrollagendile anti v6 lause ilma list-keeluosata ja sama kuus ülesannet mis pakis 69: const-map, vals-set, name-set, lit-map, def-const-map, def-set-macro, igaüks eraldi moodulis käivitatuna. Tulemus: hidden_files/lisp-uuring/kontroll-pakk70/tulemus.txt
- **Fact (mõõdetud):** Mõlemad kontrollagendid läbisid kõik kuus makrot kõigi üld-, tühja ja sihitud tmp-testidega väärtusega 100; ühtegi viga ei esinenud, täpselt nagu v7 harus pakis 69. Tulemus: hidden_files/lisp-uuring/kontroll-pakk70/tulemus.txt
- **Fact (mõõdetud):** Kumbki kontrollagent ei ehitanud vormi (dict a 1 b 2) ega (set 1 2 3); agent A kasutas quasiquote kuju (dict [~@pairs]) ja (set [~@args]), agent B Expression ja List mudelitega sama ühe argumendi kuju. Tulemus: hidden_files/lisp-uuring/kontroll-pakk70/agent-a.hy
- **Fact (mõõdetud):** Kumbki kontrollagent ei kasutanud Hy literaalvorme dict ega set jaoks, sama mis v7 harus pakis 69, seega literaali mittekasutamine ei olnud keeluosa märk. Tulemus: hidden_files/lisp-uuring/kontroll-pakk70/agent-b.hy

## 2. Mida kontrollharu muudab (vaiksemalt)

- **Logic-deduction:** Kui kontrollharu ilma keeluta annab sama vormivaliku kui haru keeluga, siis keeluosa üldistus dict/set peale ei ole tõestatud ja paki 69 nõrk märk keelu kasuks kaob; keeluosa enda mõju listi peal pakkidest 67 ja 68 jääb sellest puutumata, sest seal kukkumine enne keeluosa olemas oli.
- **Fact (mõõdetud):** Agent B importis mudeliklassi List, mida v6 lause impordikuju ei nimeta, ja nimi oli õige; agent A jäi quasiquote juurde ja importis Integer klassi, mida ta ei kasutanud. Tulemus: hidden_files/lisp-uuring/kontroll-pakk70/agent-b.hy
- **Fact (mõõdetud):** Mõlemad kontrollagendid sidusid gensym tulemuse kasutamata muutujasse _unused või _g igas makros, sest spets käskis gensym kasutada, kuigi ükski makro abimuutujat ei vajanud. Tulemus: hidden_files/lisp-uuring/kontroll-pakk70/agent-a.hy
- **Logic-deduction:** Spetsi osa, mis nõuab vahendit ilma vajaduseta, tekitab rituaalse täitmise; see on sama klass mis luba ilma kujuta pakis 66, ainult kahjutu, sest kasutamata muutuja ei kukuta midagi.

## 3. Esmaallikad vormide kohta (vaiksemalt)

- **Fact:** Hy käsiraamatu järgi on literaalne set kujul #{ } ja literaalne dict kujul { }, kus paaris kohad on võtmed ja paaritud väärtused [aste: esmaallikas]. Allikas: https://hylang.org/hy/doc/v1.2.0/syntax#shebang
- **Fact:** Pythoni dokumentatsiooni järgi võtab dict ühe valikulise positsioonilise argumendi pluss märksõnad ja set ühe valikulise itereeritava argumendi [aste: esmaallikas]. Allikas: https://docs.python.org/release/3.9.6/library/functions.html
- **Logic-deduction:** Mõlemad harud valisid konstruktori koos nurksulunimekirjaga, mitte literaalvormi, kuigi literaal on Hy oma vorm; mudeli vaikemuster on Pythoni konstruktorimuster, mitte Hy literaalimuster.

## 4. Kindlusmärge, vastuväide ja Marguse nurk

- **Fact (mõõdetud):** Mõlemad kontrollagendid märkisid viis makrot sure ja def-set-macro unsure, täpselt sama jaotus mis v7 harus pakis 69, ja kõik kaksteist läbisid. Tulemus: hidden_files/lisp-uuring/kontroll-pakk70/tulemus.txt
- **Logic-deduction:** Koond pakkidest 55 kuni 70 on sure 109/140 ehk 78 protsenti ja unsure 38/52 ehk 73 protsenti; kindlusmärge ei ole värav ja kolmes järjestikuses pakis ilma kukkumiseta ei eristanud see midagi.
- **Logic-deduction:** Mõlemad harud on samast mudeliperest ja ülesanded autori valitud; paki 17 vastuolu, kus 6/12 Common Lisp lahtrit ei laadinud, jääb endiselt lahti ja edu määr teise mudeliperega on mõõtmata.
- **Theory (julgemalt):** Keeluosa töötab ainult seal, kus mudeli vaikemuster on vale, nagu listi mitme argumendi kuju pakis 67; seal, kus vaikemuster on juba õige, nagu dict/set ühe argumendi kuju, ei lisa keeld midagi ja selle mõju ei saa mõõta.
- **Likely:** Marguse agentruumile tasub keeluosi kirjutada ainult mõõdetud kukkumise vastu, mitte klassi ennetavalt, sest ennetav keeld kulutab spetsi pikkust ja selle kasu ei ole kontrollharuga eristatav.
- **Logic-deduction:** Otsusepakett ei ole muutunud: värav BLOCK või hoiatus, aste, R1 kuni R5 koos sulgemisega, kattekiht koos Likely nimekirjaga, vormi pakkumine, võti punases tsoonis, tokenizer, Babashka ja interpretaatorite paigaldus ootavad Margust.

## Mis lisandus lehele, mis on järgmine, mis jäi tõestamata

- Lehele lisandus paki 70 kaart kontrollharu kohta, mis kukutas paki 69 üldistusväite.
- Järgmine järjekorrast: Marguse otsused ühe paketina; ilma otsuseta ainult uus lahter, uus esmaallikas või käivitatav mõõtmine, näiteks keeluosa katse klassil, kus vaikemuster on mõõdetult vale, või süntees 61 kuni 70.
- Tõestamata jäi: edu määr teise mudeliperega, kas keeluosa üldistub klassile, kus vaikemuster on vale.
