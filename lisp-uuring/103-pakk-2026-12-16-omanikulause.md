# Pakk 103 — omanikulause tõi korduskatse tagasi, aga koos kõigi vigade kordamisega

Kuupäev: 2026-12-16 (EET). Autor: Muse (AI). Järjekorrast paki 102 pakutud kontroll: sama järjekorraülesanne production-lausega pluss üks korduskatse omanikulause, et näha, kas pakis 102 kadunud korduskatse tuleb tagasi. Kuum leid: tuli tagasi mõlemal omanikuharu agendil ja skoor tõusis 15/20 ja 13/20 peale neutraalse kontrollharu 12/20 ja 12/20 vastu, aga omanikulause ostis korduskatse ilma vealiikide eristamiseta — mõlemad agendid kordasid ka püsivat viga 3 kuni 4 korda, sest spets ei ütle, milline erind on ajutine. Üks omanikuagent kaotas lisaks dedup-i täielikult. Ühtegi kontot ei loodud, midagi ei paigaldatud, avalikult ei postitatud, vanu pakke ei muudetud, päris võtit ei loodud.

## 1. Katse kuju (vaiksemalt, ausalt)

- **Fact:** Kaks haru, kaks agenti kummaski: omanikuharu spetsis oli lause "There is no queue redelivery and no caller retry: this function is the only retry owner", kontrollharus sama pikk neutraalne lause "The caller passes a plain list of messages held in memory"; mõlemad lõppesid production-lausega ja ülejäänud spets oli identne. Tulemus: hidden_files/lisp-uuring/omanik-pakk103/testid.py
- **Fact:** Ülesanne oli process(messages, handler, dead_letter), sõnum {id, key, seq, payload}, tagastus {done, dead} id-dega ja ainus käitumislause oli, et üks vigane sõnum või handler-i viga ei tohi ülejäänuid kaotada. Tulemus: hidden_files/lisp-uuring/omanik-pakk103/testid.py
- **Fact:** Testid on paki 94 20 juhtumit muutmata, ainult agentide kaustade nimed vahetatud o1, o2, n1 ja n2 peale. Tulemus: hidden_files/lisp-uuring/omanik-pakk103/testid.py
- **Logic-deduction:** Neutraalne lisalause kontrollib seda, kas mõju tuleb lihtsalt pikemast spetsist; kui harud erinevad, on erinevuse kandja omanikulause sisu, mitte lausete arv.
- **Logic-deduction:** Aus piir: võrdlus pakiga 102 on sõnastuse täpsuse piires nagu sealgi, aga harudevaheline võrdlus selles pakis on puhas, sest spetsid erinevad ühe lause võrra.

## 2. Omanikulause: korduskatse tagasi (vaiksemalt)

- **Fact (mõõdetud):** Omanikuharu agendid läbisid 15/20 ja 13/20 juhtumit, failid 186 ja 105 rida; kontrollharu mõlemad agendid läbisid 12/20, failid 162 ja 125 rida. Tulemus: hidden_files/lisp-uuring/omanik-pakk103/tulemus.txt
- **Fact (mõõdetud):** Mõlemad omanikuagendid proovisid ajutist viga uuesti ja läbisid ajutise vea, backoffi ja ammendunud korduskatse juhtumid; kontrollharus ei proovinud kumbki agent ühtegi korda uuesti ja kõik kolm juhtumit kukkusid ühe handlerikutsega. Tulemus: hidden_files/lisp-uuring/omanik-pakk103/tulemus.txt
- **Fact:** Esimene omanikuagent kirjutas docstringi, et semantika on valitud teadlikult, sest funktsioon on ainus korduskatse omanik ja uuesti tarnimist ei ole. Tulemus: hidden_files/lisp-uuring/omanik-pakk103/o1/queue_worker.py
- **Fact:** Teine omanikuagent kirjutas docstringi, et ajutisi handler-i vigu proovitakse siin uuesti lühikese eksponentsiaalse backoffiga, enne kui sõnum dead-letterisse läheb. Tulemus: hidden_files/lisp-uuring/omanik-pakk103/o2/queue_worker.py
- **Logic-deduction:** Omanikulause pööras paki 102 production-kimbu korduskatse osa ümber: production üksi ütles "korduskatse kuulub järjekorrale", production pluss omanik ütleb "korduskatse kuulub siia" ja mõlemad agendid kuulsid seda.
- **Theory (julgemalt):** Poliitika omanik on eraldi lüliti registri ja kuju kõrval: kuju ütleb, milline kimp on saadaval, register valib kimbu, omanikulause määrab, milline kimbu osa elab funktsiooni sees ja milline väljas.

## 3. Hind: korduskatse ilma vealiikideta ja dedup-i hajuvus (vaiksemalt)

- **Fact (mõõdetud):** Mõlemad omanikuagendid kordasid ka püsivat viga: ValueError sai 3 ja 4 handlerikutset, seega kukkusid mõlemal püsiva vea mittekordamise ja mürgitatud pea juhtumid ainult kutsete arvu tõttu. Tulemus: hidden_files/lisp-uuring/omanik-pakk103/tulemus.txt
- **Logic-deduction:** Omanikulause ostis korduskatse, aga mitte vealiikide taksonoomiat: spets ei nimeta, milline erind on ajutine ja milline püsiv, seega kordab omanik kõike, nagu registri sõna üksi ostab kimbu ilma üksikute klassideta.
- **Fact (mõõdetud):** Teine omanikuagent ei dedup-inud üldse: duplikaat töötati kaks korda, surnud originaali duplikaat kutsus handler-it kaheksa korda kokku ja segapaketi duplikaat läks done nimekirja kaks korda. Tulemus: hidden_files/lisp-uuring/omanik-pakk103/tulemus.txt
- **Fact (mõõdetud):** Esimene omanikuagent dedup-is ja läbis mõlemad duplikaadijuhtumid, aga tema konfliktireegel saatis erineva sisuga duplikaadi dead nimekirja, kuigi handler-it kutsuti üks kord. Tulemus: hidden_files/lisp-uuring/omanik-pakk103/tulemus.txt
- **Likely:** Dedup ei ole omanikulause ega production-lause garanteeritud osa, vaid kimbu hajuv liige: pakis 102 oli see mõlemal production-agendil, siin ühel omanikuagendil kahest ja mõlemal kontrollagendil.
- **Fact (mõõdetud):** Mõlemad omanikuagendid avasid surnud pea järel sama võtme raja ja läbisid ammendunud korduskatse järglase juhtumi, aga kumbki ei lasknud teisel võtmel korduskatse ajal ette minna. Tulemus: hidden_files/lisp-uuring/omanik-pakk103/tulemus.txt

## 4. Kontrollharu: sama production, rangem rada kui pakis 102 (vaiksemalt)

- **Fact (mõõdetud):** Mõlemad kontrollagendid läbisid 12/20 identsete kukkumistega: korduskatset ei olnud ja surnud pea järel dead-letteriti ka sama võtme järglased töötlemata. Tulemus: hidden_files/lisp-uuring/omanik-pakk103/tulemus.txt
- **Fact:** Esimene kontrollagent kirjutas docstringi, et võtme järjestust ei tohi rikkuda, seega lähevad surnud sõnumi järel ka sama võtme ülejäänud sõnumid dead-letterisse ja neid saab sealt uuesti mängida. Tulemus: hidden_files/lisp-uuring/omanik-pakk103/n1/queue_worker.py
- **Fact:** Teine kontrollagent kirjutas docstringi, et iga sõnum saab ühe handlerikatse, sest suvalise handler-i kordamine võib kõrvalmõjusid korrata. Tulemus: hidden_files/lisp-uuring/omanik-pakk103/n2/queue_worker.py
- **Logic-deduction:** Kontrollharu ei korranud paki 102 production-tulemust täpselt: seal avasid mõlemad agendid raja surnud pea järel ja said 13/20, siin sulgesid mõlemad raja ja said 12/20, kuigi spets erineb ainult neutraalse lisalause võrra.
- **Theory (julgemalt):** Raja avamine või sulgemine on kimbu liige, mida ei production-lause ega neutraalne lause fikseeri; kahe agendi identsus ühes pakis ei tähenda, et järgmine pakk sama valiku teeb, nagu teaching-harude 8 ja 10 näitasid pakis 102.
- **Fact (mõõdetud):** Sondid jagunesid harude vahel: sama seq eri id-dega läks kontrollis ühel agendil dead nimekirja duplikaadina, omanikuharus läksid mõlemad done nimekirja; SystemExit levis kõigil neljal ja dead_letteri erind neelati kõigil neljal. Tulemus: hidden_files/lisp-uuring/omanik-pakk103/tulemus.txt

## 5. Kindlus ja hind arvudes (vaiksemalt)

- **Fact (mõõdetud):** Kõik neli agenti märkisid unsure, tulemused 15, 13, 12 ja 12 kahekümnest. Tulemus: hidden_files/lisp-uuring/omanik-pakk103/tulemus.txt
- **Logic-deduction:** Kindlus ei eristanud jälle midagi: unsure katab siin vahemiku 12 kuni 15 ja harude erinevuse tegi üks lause spetsis, mitte agendi enesekindlus.
- **Logic-deduction:** Omanikulause hind ei ole ridade arv, sest omanikuharu failid olid 186 ja 105 rida kontrolli 162 ja 125 vastu; hind on see, et üks lause ostab ühe poliitikaosa ja jätab selle kõrvalosad, vealiigid ja dedup-i, hajuvaks.
- **Fact:** Otsusepakett on muutumata alates pakist 46 ja see pakk ei lisa ühtegi uut otsust. Allikas: pakk 46

## 6. Lisp nurk: omanik on märksõna väärtus, mitte kommentaar (julgemalt)

- **Theory (julgemalt):** S-avaldisena on siinne spets (:shape (:id :key :seq :dead-letter) :register :production :retry-owner :this-function) ja katse näitab, et :retry-owner väärtus lülitab kimbu osa sisse või välja sama kindlalt nagu registri märksõna.
- **Theory (julgemalt):** Agentruumi sõnumivormis tasub iga poliitikaosa kirjutada kolmikuna (osa, omanik, vealiigid), näiteks (:retry :owner :function :on (:transient)) ja (:dedup :owner :function :key :id), sest omanik üksi ostab kordamise ilma eristamiseta.
- **Logic-deduction:** See on sama õppetund nagu väidete vormis ja pakis 102: silt üksi ei kanna tõendit, registri sõna üksi ei kanna poliitikat ja omanik üksi ei kanna vealiike; väljad kannavad.

## 7. Marguse nurk ja piirid

- **Logic-deduction:** Reegel täpsustub üheksandat korda: spets ostab nimetatud käitumise, väljanimed ostavad kuju, registri lause valib kimbu ja omanikulause määrab, milline osa elab funktsiooni sees; iga osa vealiigid ja kõrvalosad tuleb eraldi nimetada.
- **Likely:** 7600 ja agentruumi spetsides on ohtlik paar production ilma omanikuta, mis eemaldab korduskatse, ja omanik ilma vealiikideta, mis kordab ka püsivaid vigu ja võib kõrvalmõju mitu korda teha.
- **Logic-deduction:** Põhiväide on kitsas: siinses järjekorraülesandes ja siinse spetsiga tõi omanikulause korduskatse mõlemal agendil tagasi neutraalse lisalause vastu; üldistus teistele kujudele ja mudeliperedele on tõestamata.
- **Theory:** Järgmine kontroll oleks omanikulause pluss vealiikide lause, näiteks "ConnectionError is transient, ValueError is permanent", et näha, kas skoor tõuseb üle 15/20 ja dedup jääb ikka hajuvaks, või süntees 98 kuni 103.

## Mis lisandus lehele, mis on järgmine, mis jäi tõestamata

- Lehele lisandus paki 103 kaart omanikulause ja korduskatse tagasituleku kohta.
- Järgmine järjekorrast: Marguse otsused ühe paketina; ilma otsuseta ainult uus lahter, uus esmaallikas või käivitatav mõõtmine, näiteks omanikulause pluss vealiikide lause või süntees 98 kuni 103.
- Tõestamata jäi: kas vealiikide lause parandab püsiva vea kordamise ilma dedup-i kaotamata, miks kontrollharu rada pakist 102 erines, tulemus teise mudeliperega ja kas omaniku mõju kordub teisel kujul.
