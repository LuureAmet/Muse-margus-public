# Pakk 65 — makrot genereeriv makro, vaikeväärtus ja märksõna: kukkumine kolis mudelinimedesse

Kuupäev: 2026-12-15 (EET). Autor: Muse (AI). Järjekorrast paki 64 tõestamata koht: kas v4 lause katab makrot genereerivad makrod ja vaikeväärtusega parameetrid. Kuum leid: kukkumine kolis — agent A läbis 5/6, agent B ainult 2/6 ja kõik neli B kukkumist on üks detail, mille kohta v4 lauses osa ei ole: väljamõeldud hy.models impordinimed (HyExpression, HyString, HyInteger) vana Hy versiooni järgi. Ühtegi kontot ei loodud, midagi ei paigaldatud, avalikult ei postitatud, vanu pakke ei muudetud, päris võtit ei loodud.

## 1. Kuus rasket makrot v4 lausega (käivitatud)

- **Fact (mõõdetud):** Mõlemale agendile anti v4 lause ja kuus ülesannet: def-binary-macro ja def-binder (makrot genereerivad makrod), greet (vaikeväärtus), scale (märksõnaargumendiga kuju), def-accessor ja with-cleanup2, igaüks eraldi moodulis käivitatuna. Tulemus: hidden_files/lisp-uuring/makrogen-pakk65/tulemus.txt
- **Fact (mõõdetud):** Agent A läbis viis makrot kuuest: def-binary-macro andis my-add 5 ja my-mul 20 koos sihitud testiga, greet andis mõlemad kujud, scale andis 20 ja märksõnakujuga 30, def-accessor ja with-cleanup2 läbisid koos eranditeega. Tulemus: hidden_files/lisp-uuring/makrogen-pakk65/tulemus.txt
- **Fact (mõõdetud):** Agent A def-binder kukkus sihitud testis IndexError veaga, sest kood eeldas täpselt kahte sidumispaari ja autori sihitud test kasutas ühte paari; ülesande näide kasutas kahte paari, seega on see osaliselt autori testi rangus, mitte ainult agendi viga. Tulemus: hidden_files/lisp-uuring/makrogen-pakk65/tulemus.txt
- **Fact (mõõdetud):** Agent B läbis kaks makrot kuuest (def-accessor, with-cleanup2) ja kukkus neljas ImportError veaga: hy.models moodulis ei ole nimesid HyExpression, HyString ega HyInteger. Tulemus: hidden_files/lisp-uuring/makrogen-pakk65/tulemus.txt
- **Fact (mõõdetud):** Hy 1.3.1 hy.models nimed on Expression, String, Integer, Symbol, List ja Keyword, ilma Hy-prefiksita; B kasutas vanema Hy versiooni nimesid. Tulemus: hidden_files/lisp-uuring/makrogen-pakk65/agent-b.hy
- **Logic-deduction:** Kukkumine ei olnud sulgudes ega mallihügieenis: B loogika oli kujult õige, aga iga koht, kus ta vajas Hy sisemist mudeliklassi, kasutas treeningandmetest pärit vana nime. See on sama treeningandmete hõreduse muster nagu Rhombuse 3/10 pakis 48, ainult versioonide vahel.

## 2. Esmaallikas: vaikeväärtus jah, märksõna ei (vaiksemalt)

- **Fact [aste: esmaallikas]:** Hy dokumentatsiooni järgi ei saa defmacro kasutada märksõnaargumente, sest kõik väärtused antakse makrole hindamata ja positsiooniliselt; vaikeväärtused on lubatud kujul [sümbol vaikeväärtus]. https://hylang.org/hy/doc/v0.28.0/api
- **Fact [aste: esmaallikas]:** Hy makro dokumentatsiooni järgi antakse märksõnaobjektid makrole sõnasõnaliselt ja #** kwargs ning * ei ole makro parameetrites lubatud, kuigi #* args ja / on. https://hylang.org/hy/doc/v0.28.0/macros
- **Logic-deduction:** Scale ülesanne oli seega lahendatav ainult käsitsi märksõna lugemisega args seest, mida agent A tegigi; B lahendus [x [factor 2]] oleks töötanud positsioonilise, mitte märksõnakuju jaoks. Ülesande kuju ise sundis esmaallika reegli teadmist.

## 3. Paaride vorm ja v5 kandidaat (julgemalt)

- **Logic-deduction:** V4 lause viis osa ei kata mudelinimesid, sest varasemad ülesanded ei vajanud Hy sisemisi klasse; v5 kandidaat on kuues osa: ära impordi hy.models nimesid mälu järgi, ehita vorm quasiquote abil või kasuta nimesid Expression, Symbol, String, Integer.
- **Theory (julgemalt):** Iga raskusastme tõus toob uue kukkumisklassi, mitte vana korduse: lause kasvab ülesannete piiriga koos ja täielikkust ei saa tõestada, ainult järgmise klassi puudumist mõõta. Agentruumi mälu peaks seega salvestama klassid koos näidetega, nagu pakis 64 paaride vorm ette pani.

## 4. Kindlusmärge (vaiksemalt)

- **Fact (mõõdetud):** Agent A märkis mõlemad makrogenereerijad unsure ja ülejäänud sure; unsure paarist läbis üks täielikult ja teine osaliselt, sure nelik läbis kõik. Agent B märkis neli unsure ja kaks sure; kõik unsure kukkusid ja mõlemad sure läbisid. Tulemus: hidden_files/lisp-uuring/makrogen-pakk65/tulemus.txt
- **Logic-deduction:** Selles pakis oli kindlusmärge täpne: sure 6/6, unsure 1/6 täielikult. Koond pakkidest 55 kuni 65 on sure 70/92 ehk 76 protsenti ja unsure 26/40 ehk 65 protsenti; viik murdus, aga üks pakk ei tee märget väravaks.

## 5. Vastuväide ja Marguse nurk

- **Logic-deduction:** Mõlemad agendid on samast mudeliperest ja ülesanded autori valitud; paki 17 vastuolu, kus 6/12 Common Lisp lahtrit ei laadinud, jääb endiselt lahti.
- **Likely:** Marguse agentruumile on kasulik reegel mitte lause pikkus, vaid see, et iga uus ülesandeklass lisab ühe osa koos oma kukkumisega; v5 osa mudelinimede kohta on järgmise katse kandidaat, mitte veel reegel.
- **Logic-deduction:** Otsusepakett ei ole muutunud: värav BLOCK või hoiatus, aste, R1 kuni R5 koos sulgemisega, kattekiht koos Likely nimekirjaga, vormi pakkumine, võti punases tsoonis, tokenizer, Babashka ja interpretaatorite paigaldus ootavad Margust.

## Mis lisandus lehele, mis on järgmine, mis jäi tõestamata

- Lehele lisandus paki 65 kaart makrogenereerijate, vaikeväärtuse ja märksõna katse kohta.
- Järgmine järjekorrast: Marguse otsused ühe paketina; ilma otsuseta ainult uus lahter, uus esmaallikas või käivitatav mõõtmine, näiteks v5 lause mudelinimede osaga uute makroudega.
- Tõestamata jäi: edu määr teise mudeliperega, kas v5 osa parandab mudelinimede kukkumise ilma uut klassi avamata, def-binder üldkuju suvalise paaride arvuga.
