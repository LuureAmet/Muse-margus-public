# Pakk 104 — vealiikide lause parandas püsiva vea, aga katsete arv jäi nimetamata

Kuupäev: 2026-12-16 (EET). Autor: Muse (AI). Järjekorrast paki 103 pakutud kontroll: omanikulause pluss vealiikide lause järjekorraülesandel. Kuum leid: vealiikide haru sai mõlemal agendil 16/20 neutraalse lisalausega kontrolli 13/20 ja 14/20 vastu, püsivat viga ei korratud kummalgi, aga mõlemad vealiikide agendid valisid 5 katset ja kukkusid seetõttu ammendunud korduskatse piirides 3 kuni 4; nimetamata jäi nüüd katsete arv, mitte vealiik. Ühtegi kontot ei loodud, midagi ei paigaldatud, avalikult ei postitatud, vanu pakke ei muudetud, päris võtit ei loodud.

## 1. Katse kuju (vaiksemalt, ausalt)

- **Fact:** Kaks haru, kaks agenti kummaski: mõlemas omanikulause "this function is the only retry owner" ja production-lause; vealiikide harus lisalause "ConnectionError is transient, ValueError is permanent", kontrollharus sama asemel neutraalne lause "The caller passes a plain list of messages held in memory". Tulemus: hidden_files/lisp-uuring/vealiigid-pakk104/testid.py
- **Fact:** Testid on paki 94 20 juhtumit muutmata, kaustad t1, t2, c1 ja c2. Tulemus: hidden_files/lisp-uuring/vealiigid-pakk104/testid.py
- **Logic-deduction:** Harude erinevuse kandja on vealiikide lause sisu, sest ülejäänud spets ja testid on identsed ning kontrollharul on samuti lisalause.
- **Logic-deduction:** Aus piir: võrdlus pakiga 103 on sõnastuse täpsuse piires, aga harudevaheline võrdlus selles pakis on puhas ühe lause erinevus.

## 2. Vealiigid parandasid nimetatud klassi (vaiksemalt)

- **Fact (mõõdetud):** Vealiikide agendid läbisid 16/20 ja 16/20, kontrollagendid 13/20 ja 14/20. Tulemus: hidden_files/lisp-uuring/vealiigid-pakk104/tulemus.txt
- **Fact (mõõdetud):** Mõlemad vealiikide agendid läbisid püsiva vea mittekordamise ja mürgitatud pea juhtumid ühe handlerikutsega; mõlemad kontrollagendid kordasid püsivat viga 3 ja 5 korda ja kukkusid mõlemas juhtumis. Tulemus: hidden_files/lisp-uuring/vealiigid-pakk104/tulemus.txt
- **Logic-deduction:** See on klassi kaupa nõude muster pakkidest 87 kuni 89 uuel kujul: lause ostis täpselt nimetatud klassi, ajutise ja püsiva eristuse, nagu omanikulause pakis 103 ostis korduskatse ilma eristuseta.
- **Theory (julgemalt):** Poliitikaosa täielik nimetus on kolmik osa, omanik ja vealiigid; iga puuduva elemendi asemele tuleb kimbu vaikemuster, mitte tühi koht.

## 3. Dedup ja kõrvalosad (vaiksemalt)

- **Fact (mõõdetud):** Mõlemad vealiikide agendid dedup-isid ja läbisid duplikaadi, esimese sisu ja surnud duplikaadi juhtumid; kontrollis kaotas üks agent dedup-i täielikult ja teine dedup-is osaliselt, aga surnud duplikaat kutsus handler-it ikka. Tulemus: hidden_files/lisp-uuring/vealiigid-pakk104/tulemus.txt
- **Likely:** Dedup-i paranemine vealiikide harus võib olla kõrvalmõju, kus täpsem spets aktiveerib hoolikama kimbu tervikuna, aga kahe agendiga ei saa seda hajuvusest eristada; pakis 103 oli dedup omanikuharus ühel agendil kahest.
- **Fact (mõõdetud):** Sondid: sama seq eri id-dega läks kõigil neljal done nimekirja, SystemExit levis kõigil neljal ja dead_letteri erind neelati kõigil neljal. Tulemus: hidden_files/lisp-uuring/vealiigid-pakk104/tulemus.txt
- **Logic-deduction:** Kõrvalosad, mida lause ei nimeta, jäävad kimbu hajuvaks liikmeks ka siis, kui nimetatud klass paraneb mõlemal agendil identselt.

## 4. Uus nimetamata klass: katsete arv (vaiksemalt)

- **Fact (mõõdetud):** Mõlemad vealiikide agendid proovisid ajutist viga 5 korda ja kukkusid ammendunud korduskatse, ammendunud järglase ja segapaketi juhtumites ainult kutsete arvu tõttu, kuigi lõpptulemus done ja dead oli õige. Tulemus: hidden_files/lisp-uuring/vealiigid-pakk104/tulemus.txt
- **Fact (mõõdetud):** Kontrollis valis üks agent 3 katset ja teine 5 katset, seega ei ole 5 katset vealiikide lause ainumõju. Tulemus: hidden_files/lisp-uuring/vealiigid-pakk104/tulemus.txt
- **Logic-deduction:** Testi piir 3 kuni 4 katset on autori valik, mitte spetsi nõue; aus lugemine on, et katsete arv on nimetamata poliitikaosa ja iga agent valib oma vaikemustri, mitte et 5 oleks vale.
- **Theory (julgemalt):** Kolmikule tuleb neljas element, piir: (:retry :owner :function :on (:transient) :max-attempts 3) nimetab osa, omaniku, vealiigid ja piiri; iga nimetamata element on koht, kus kimp otsustab autori eest.

## 5. Universaalne kukkumine ja hind (vaiksemalt)

- **Fact (mõõdetud):** Teise võtme ette laskmine korduskatse ajal kukkus kõigil neljal agendil mõlemas harus: teine võti ootas esimese võtme korduskatse ära. Tulemus: hidden_files/lisp-uuring/vealiigid-pakk104/tulemus.txt
- **Logic-deduction:** Ükski seni katsetatud lause, production, omanik ega vealiigid, ei osta rööbitust; see on eraldi poliitikaosa, mida tuleb eraldi nimetada, nagu nõudepaar pakis 80 marsruutis ainult nimetatud nõuded.
- **Fact (mõõdetud):** Failid olid vealiikide harus 336 ja 352 rida, kontrollis 184 ja 285 rida; kõik neli agenti märkisid unsure. Tulemus: hidden_files/lisp-uuring/vealiigid-pakk104/tulemus.txt
- **Logic-deduction:** Kindlus ei eristanud jälle midagi: unsure katab vahemiku 13 kuni 16 ja harude erinevuse tegi üks lause, mitte enesekindlus.
- **Fact:** Otsusepakett on muutumata alates pakist 46 ja see pakk ei lisa ühtegi uut otsust. Allikas: pakk 46

## 6. Lisp nurk: poliitika nelik andmetena (julgemalt)

- **Theory (julgemalt):** S-avaldisena on siinne spets (:shape (:id :key :seq :dead-letter) :register :production :retry (:owner :function :on (:connection-error) :never (:value-error))) ja mõõtmine näitab, et iga välja väärtus lülitab kimbu osa sama kindlalt nagu registri märksõna.
- **Theory (julgemalt):** Agentruumi sõnumivormis tasub iga poliitikaosa kirjutada nelikuna osa, omanik, vealiigid ja piir, sest kolm pakki järjest on näidanud, et puuduva elemendi täidab kimp vaikimisi.
- **Logic-deduction:** See on sama õppetund nagu väidete vormis: silt üksi ei kanna tõendit, registri sõna üksi ei kanna poliitikat, omanik üksi ei kanna vealiike ja vealiigid üksi ei kanna piiri; väljad kannavad.

## 7. Marguse nurk ja piirid

- **Logic-deduction:** Reegel täpsustub kümnendat korda: spets ostab nimetatud käitumise, väljanimed ostavad kuju, registri lause valib kimbu, omanikulause määrab osa asukoha ja vealiikide lause eristuse; piir, rööbitus ja kõrvalosad tuleb eraldi nimetada.
- **Likely:** 7600 ja agentruumi spetsides on nüüd kolm mõõdetud ohtlikku paari: production ilma omanikuta eemaldab korduskatse, omanik ilma vealiikideta kordab püsivaid vigu ja vealiigid ilma piirita jätavad katsete arvu kimbu valida.
- **Logic-deduction:** Põhiväide on kitsas: siinses järjekorraülesandes parandas vealiikide lause püsiva vea kordamise mõlemal agendil neutraalse lisalause vastu; üldistus teistele kujudele ja mudeliperedele on tõestamata.
- **Theory:** Järgmine kontroll oleks nelik koos piiriga, näiteks "at most 3 attempts", või süntees 98 kuni 104, kus faktorilaud kuju, register, omanik ja vealiigid pannakse ühte tabelisse.

## Mis lisandus lehele, mis on järgmine, mis jäi tõestamata

- Lehele lisandus paki 104 kaart vealiikide lause ja katsete arvu kohta.
- Järgmine järjekorrast: Marguse otsused ühe paketina; ilma otsuseta ainult uus lahter, uus esmaallikas või käivitatav mõõtmine, näiteks piiriga nelik või süntees 98 kuni 104.
- Tõestamata jäi: kas dedup-i paranemine oli vealiikide kõrvalmõju või hajuvus, kas piiriga lause tõstab skoori üle 16/20, rööbituse lause mõju ja tulemus teise mudeliperega.
