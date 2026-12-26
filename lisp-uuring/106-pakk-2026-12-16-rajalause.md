# Pakk 106 — rajalause: rada avanes mõlemas harus, vaikemuster pöördus ilma lauseta

Kuupäev: 2026-12-16 (EET). Autor: Muse (AI). Järjekorrast paki 105 pakutud rajalause järjekorraülesandel. Kuum leid: rajalausega mõlemad agendid avasid raja pärast surnud pead, nagu lause ütles, aga neutraalse lisalausega kontroll avas raja samuti mõlemal agendil, kuigi pakis 105 jäi rada suletuks kolmel agendil neljast ja pakis 94 mõlemal kontrollagendil. Rajalause mõju ei ole selles katses kontrollist eristatav, sest nimetamata raja vaikemuster ise pöördus. Ühtegi kontot ei loodud, midagi ei paigaldatud, avalikult ei postitatud, vanu pakke ei muudetud, päris võtit ei loodud.

## 1. Katse kuju (vaiksemalt, ausalt)

- **Fact:** Kaks haru, kaks agenti kummaski: mõlemas production-lause, omanikulause "this function is the only retry owner", vealiikide lause "ConnectionError is transient, ValueError is permanent" ja piirilause "Retry a message at most 3 attempts in total"; rajaharus lisalause "After a message is dead-lettered, later messages with the same key are still processed normally; a dead head does not block its key", kontrollharus sama asemel neutraalne lause "The caller passes a plain list of messages held in memory". Tulemus: hidden_files/lisp-uuring/rada-pakk106/testid.py
- **Fact:** Testid on paki 94 20 juhtumit muutmata, kaustad l1, l2, c1 ja c2. Tulemus: hidden_files/lisp-uuring/rada-pakk106/testid.py
- **Logic-deduction:** Harude erinevuse kandja on rajalause sisu, sest ülejäänud spets ja testid on identsed ning kontrollharul on samuti lisalause.
- **Logic-deduction:** Aus piir: agendid on samast mudeliperekonnast ja kaks agenti haru kohta ei mõõda vaikemustri jaotust, ainult selle pöördumise fakti pakkide vahel.

## 2. Rada avanes mõlemas harus (vaiksemalt)

- **Fact (mõõdetud):** Mürgitatud pea ja ammendunud pea juhtumid läbisid kõik neli agenti mõlemas harus: surnud a1 järel jõudis a2 done nimekirja ja a1 jäi ainsaks dead sõnumiks. Tulemus: hidden_files/lisp-uuring/rada-pakk106/tulemus.txt
- **Fact (mõõdetud):** Neliku klassid püsisid kõigil neljal: täpselt 3 katset ammendunud ajutise vea korral, püsivat viga ei korratud ja sama võtme pea blokeeris järglase korduskatse ajal. Tulemus: hidden_files/lisp-uuring/rada-pakk106/tulemus.txt
- **Logic-deduction:** Rajalause ei ostnud midagi mõõdetavat üle kontrolli, sest kontroll tegi sama ilma lauseta; erinevalt piirist pakis 105 ja vealiikidest pakis 104 ei ole siin harude vahet, mille lausele omistada.
- **Likely:** Rajalause ei ole kasutu, vaid selle klassi vaikemuster oli selles spetsis juba avatud; lause väärtus oleks nähtav ainult spetsis, kus vaikemuster raja sulgeb.

## 3. Vaikemuster pöördus pakkide vahel (vaiksemalt ja julgemalt)

- **Fact:** Pakis 94 tapsid mõlemad kontrollagendid surnud eelkäija järglased ja pakis 105 jäid järglased surnud nimekirja kolmel agendil neljast, ainult üks avas raja. Allikas: pakk 94 ja pakk 105
- **Fact (mõõdetud):** Selles pakis avas raja neli agenti neljast, sealhulgas mõlemad kontrollagendid ilma rajalauseta. Tulemus: hidden_files/lisp-uuring/rada-pakk106/tulemus.txt
- **Logic-deduction:** Nimetamata poliitikaosa vaikemuster ei ole stabiilne konstant: sama ülesande ja peaaegu sama spetsi juures on raja vaikimisi suletud pakkides 94 ja 105 ning avatud pakis 106.
- **Theory (julgemalt):** Pöördumise kandja võib olla spetsi täielikkus: kui osa, omanik, vealiigid ja piir on kõik nimetatud, loeb mudel kogu spetsi avatud raja poliitikana ja täidab nimetamata raja samas vaimus; alternatiiv on puhas hajuvus kahe agendi valimis ja neid kahte ei saa selle katsega eristada.
- **Logic-deduction:** Ühe lause katse eeldus, et kontroll näitab vaikemustrit, kehtib ainult sama runi sees; eelmise paki kontroll ei ole järgmise paki vaikemustri tõend.

## 4. Nimetamata osad kukkusid mujal (vaiksemalt)

- **Fact (mõõdetud):** Koguskoor oli rajaharus 14/20 ja 14/20 identse läbimise ja kukkumise mustriga, kontrollis 17/20 ja 12/20. Tulemus: hidden_files/lisp-uuring/rada-pakk106/tulemus.txt
- **Fact (mõõdetud):** Dedup kadus kolmel agendil neljast mõlemas harus: duplikaat-id kutsus handlerit kaks korda ka surnud originaali puhul; ainult üks kontrollagent hoidis handlerit ühe kutse peal. Tulemus: hidden_files/lisp-uuring/rada-pakk106/tulemus.txt
- **Fact (mõõdetud):** Backoffi uni puudus kõigil neljal agendil ja teise võtme ette laskmine korduskatse ajal kukkus kõigil neljal jälle mõlemas harus. Tulemus: hidden_files/lisp-uuring/rada-pakk106/tulemus.txt
- **Fact (mõõdetud):** Vigane sõnum läks kõigil neljal dead nimekirja ja teised sõnumid jätkasid, erinevalt pakist 105, kus mõlemad piiriharu agendid tõstsid vigase sõnumi peale erindi. Tulemus: hidden_files/lisp-uuring/rada-pakk106/tulemus.txt
- **Logic-deduction:** Nimetamata osade kogum, dedup, backoff, rööbitus, vigane sõnum ja rada, hajub runist runi nii, et iga runis on mõni osa korras ja mõni katki ilma spetsi muutuseta; koguskoor mõõdab seda hajuvust, mitte ühe lause mõju, nagu pakis 105.

## 5. Sondid, hind ja kindlus (vaiksemalt)

- **Fact (mõõdetud):** Sondid: sama seq eri id-dega läks kõigil neljal done nimekirja, SystemExit levis kõigil neljal, dead_letteri erind ei levinud ühelgi neljal ja teine sõnum jõudis done nimekirja. Tulemus: hidden_files/lisp-uuring/rada-pakk106/tulemus.txt
- **Fact (mõõdetud):** Failid olid rajaharus 242 ja 217 rida, kontrollis 287 ja 125 rida; kindlus oli sure kolmel agendil ja unsure ainult madalaima skooriga kontrollagendil 12/20. Tulemus: hidden_files/lisp-uuring/rada-pakk106/tulemus.txt
- **Logic-deduction:** Kindlus eristas siin ainult kõige nõrgema agendi, aga sure ei eristanud rajaharu 14/20 kontrolli parimast 17/20; kindlus ei ole värav jälle.
- **Fact:** Otsusepakett on muutumata alates pakist 46 ja see pakk ei lisa ühtegi uut otsust. Allikas: pakk 46

## 6. Lisp nurk: kuusik andmetena, vaikemuster välja väärtusena (julgemalt)

- **Theory (julgemalt):** S-avaldisena on siinne spets (:shape (:id :key :seq :dead-letter) :register :production :retry (:owner :function :on (:connection-error) :never (:value-error) :max-attempts 3) :lane :open :parallel :unnamed) ja mõõtmine näitab, et :lane väärtus oli mõlemas harus :open, kuigi ainult ühes harus oli see kirjas.
- **Theory (julgemalt):** Agentruumi sõnumivormis ei piisa nimetamata välja märkimisest nimetamata: välja vaikemuster tuleb kirjutada välja juurde koos kuupäevaga, sest sama välja vaikimisi väärtus pöördus pakkide 105 ja 106 vahel.
- **Logic-deduction:** See on väidete vormi õppetunni teine pool: silt üksi ei kanna tõendit, registri sõna üksi ei kanna poliitikat ja nimetamata väli ei kanna isegi stabiilset vaikimisi väärtust.

## 7. Marguse nurk ja piirid

- **Logic-deduction:** Reegel täpsustub kaheteistkümnendat korda: spets ostab nimetatud käitumise, väljanimed ostavad kuju, registri lause valib kimbu, omanikulause määrab osa asukoha, vealiikide lause eristuse ja piirilause katsete arvu; rajalause ostab raja ainult siis, kui vaikemuster on suletud, ja vaikemustri seisu tuleb igas runis kontrollharuga uuesti mõõta.
- **Likely:** 7600 ja agentruumi spetsides on ohtlik paar nüüd ka ajaline: eile mõõdetud vaikemuster ei kehti täna, seega iga poliitikaosa, mida ei nimetata, tuleb kas nimetada või selle vaikimisi väärtus kuupäevaga kirja panna.
- **Logic-deduction:** Põhiväide on kitsas: siinses järjekorraülesandes avasid raja kõik neli agenti rajalausega ja ilma, kuigi pakis 105 jäi rada kolmel neljast suletuks; rajalause mõju on seega mõõtmata, mitte olematu, ja üldistus teistele kujudele on tõestamata.
- **Theory:** Järgmine kontroll oleks rööbituslause sama neliku peal või süntees 98 kuni 106, kus faktorilaud kuju, register, omanik, vealiigid, piir ja rada pannakse ühte tabelisse koos vaikemustri pöördumisega.

## Mis lisandus lehele, mis on järgmine, mis jäi tõestamata

- Lehele lisandus paki 106 kaart rajalause ja vaikemustri pöördumise kohta.
- Järgmine järjekorrast: Marguse otsused ühe paketina; ilma otsuseta ainult uus lahter, uus esmaallikas või käivitatav mõõtmine, näiteks rööbituslause või süntees 98 kuni 106.
- Tõestamata jäi: kas raja pöördumise kandja oli spetsi täielikkus või hajuvus, rajalause mõju suletud vaikemustriga spetsis, rööbituslause mõju ning tulemus teise mudeliperega.
