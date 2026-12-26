# Pakk 107 — rööbituslause: lause ostis täpselt rööbituse, kindlus pöördus skoori vastu

Kuupäev: 2026-12-16 (EET). Autor: Muse (AI). Järjekorrast paki 106 pakutud rööbituslause järjekorraülesandel. Kuum leid: rööbituslausega mõlemad agendid lasid teise võtme sõnumi korduskatse ootamise ajal ette, neutraalse lisalausega kontrollis kukkus see mõlemal, nagu kõigis pakkides 94 kuni 106. Samal ajal oli parim koguskoor kontrollis 19/20 ja mõlemad kontrollagendid märkisid unsure, mõlemad rööbitusagendid sure skooridega 14/20 ja 18/20. Ühtegi kontot ei loodud, midagi ei paigaldatud, avalikult ei postitatud, vanu pakke ei muudetud, päris võtit ei loodud.

## 1. Katse kuju (vaiksemalt, ausalt)

- **Fact:** Kaks haru, kaks agenti kummaski: mõlemas production-lause, omanikulause "this function is the only retry owner", vealiikide lause "ConnectionError is transient, ValueError is permanent" ja piirilause "Retry a message at most 3 attempts in total"; rööbitusharus lisalause "While one key's head message is waiting between retry attempts, messages with other keys are still processed; one key's retry wait does not block other keys", kontrollharus sama asemel neutraalne lause "The caller passes a plain list of messages held in memory". Tulemus: hidden_files/lisp-uuring/roobitus-pakk107/testid.py
- **Fact:** Testid on paki 94 20 juhtumit, kaustad p1, p2, c1 ja c2; testiraami laadijasse lisati mooduli registreerimine sys.modules alla, sest üks agent kasutas dataclassi ja vana laadija kukkus AttributeErroriga enne ühtegi testi. Tulemus: hidden_files/lisp-uuring/roobitus-pakk107/testid.py
- **Logic-deduction:** Harude erinevuse kandja on rööbituslause sisu, sest ülejäänud spets ja testid on identsed ning kontrollharul on samuti lisalause.
- **Logic-deduction:** Aus piir: spetsi tuum on rekonstrueeritud pakkide 94 kuni 106 kirjeldustest, seega võrdlus varasemate pakkidega on sõnastuse täpsuse piires, aga harudevaheline võrdlus selles pakis on puhas ühe lause erinevus; agendid on samast mudeliperekonnast.

## 2. Rööbituslause ostis täpselt rööbituse (vaiksemalt)

- **Fact (mõõdetud):** Teise võtme ette laskmine korduskatse ajal läbis mõlemal rööbitusagendil ja kukkus mõlemal kontrollagendil kutsemustriga a1, a1, b1, a2. Tulemus: hidden_files/lisp-uuring/roobitus-pakk107/tulemus.txt
- **Fact:** Sama juhtum kukkus kõigil neljal agendil pakkides 105 ja 106 ning mõlemal kontrollagendil pakis 94. Allikas: pakk 94, pakk 105 ja pakk 106
- **Logic-deduction:** Erinevalt rajalausest pakis 106, mille klassi vaikemuster oli juba avatud, oli rööbituse vaikemuster suletud ja lause ostis klassi mõlemal agendil; lause mõju on siin kontrollist eristatav.
- **Logic-deduction:** Kuusiku iga element on nüüd eraldi mõõdetud: kuju ja register pakkides 95 kuni 102, omanik pakis 103, vealiigid pakis 104, piir pakis 105, rada pakis 106 mõõtmata ja rööbitus siin mõõdetud.
- **Likely:** Rööbitus on klass, mida vaikemuster ei täida isegi täieliku neliku juures, sest järjestikune töötlemine on lihtsam tee ja ainult nimetatud lause sunnib ajastaja ehitama.

## 3. Nimetamata osad hajusid jälle (vaiksemalt)

- **Fact (mõõdetud):** Koguskoor oli rööbitusharus 14/20 ja 18/20, kontrollis 13/20 ja 19/20; parim agent oli kontrollis ilma rööbituslauseta. Tulemus: hidden_files/lisp-uuring/roobitus-pakk107/tulemus.txt
- **Fact (mõõdetud):** Dedup kadus ühel rööbitusagendil täielikult, duplikaat kutsus handlerit kaks korda ka surnud originaali puhul; ülejäänud kolm hoidsid dedup-i. Tulemus: hidden_files/lisp-uuring/roobitus-pakk107/tulemus.txt
- **Fact (mõõdetud):** Vigane sõnum tõstis erindi kolmel agendil neljast mõlemas harus ja ainult parim kontrollagent viis selle dead nimekirja; pakis 106 läks vigane sõnum kõigil neljal dead nimekirja. Tulemus: hidden_files/lisp-uuring/roobitus-pakk107/tulemus.txt
- **Fact (mõõdetud):** Backoff kukkus kõigil neljal: kolmel uni puudus ja üks rööbitusagent magas tuhandeid kahanevaid mikrounesid ajastaja polling-tsüklis. Tulemus: hidden_files/lisp-uuring/roobitus-pakk107/tulemus.txt
- **Fact (mõõdetud):** Rada oli avatud kolmel agendil neljast ja suletud ühel kontrollagendil, kelle surnud pea järglased läksid dead nimekirja mõlemal raja juhtumil. Tulemus: hidden_files/lisp-uuring/roobitus-pakk107/tulemus.txt
- **Logic-deduction:** Nimetamata osade hajuvus kordub pakist pakki eri agentidel, nagu pakkides 105 ja 106; koguskoor mõõdab hajuvust, mitte lause mõju, ja rööbitusharu madalam parim skoor ei ole lause hind.

## 4. Kindlus pöördus skoori vastu (vaiksemalt ja julgemalt)

- **Fact (mõõdetud):** Mõlemad rööbitusagendid märkisid sure skooridega 14/20 ja 18/20, mõlemad kontrollagendid unsure skooridega 13/20 ja 19/20. Tulemus: hidden_files/lisp-uuring/roobitus-pakk107/tulemus.txt
- **Fact (mõõdetud):** Failid olid rööbitusharus 113 ja 102 rida, kontrollis mõlemad 149 rida. Tulemus: hidden_files/lisp-uuring/roobitus-pakk107/tulemus.txt
- **Logic-deduction:** Kindlus ei eristanud siin isegi nõrgemat haru ega parimat agenti: unsure sisaldas nii halvima kui parima skoori ja sure mõlemad keskmised; kindlus ei ole värav, nüüd ka pööratult.
- **Theory (julgemalt):** Kindlus võib mõõta spetsi täielikkuse tunnet, mitte koodi õigsust: rööbituslause tegi spetsi täielikumaks ja agendid tundsid end kindlamalt, kuigi nimetamata osad kukkusid samamoodi.

## 5. Sondid (vaiksemalt)

- **Fact (mõõdetud):** Sondid: sama seq eri id-dega läks done nimekirja kolmel agendil ja üks kontrollagent tõstis erindi duplikaatseq peale; SystemExit levis kõigil neljal; dead_letteri erind levis kõigil neljal ja teine sõnum ei jõudnud done nimekirja. Tulemus: hidden_files/lisp-uuring/roobitus-pakk107/tulemus.txt
- **Logic-deduction:** Dead_letteri erindi levik kõigil neljal on uus ühtlane nimetamata klass võrreldes pakiga 106, kus erind ei levinud ühelgi; ka sondide vaikemuster pöördub runist runi.
- **Fact:** Otsusepakett on muutumata alates pakist 46 ja see pakk ei lisa ühtegi uut otsust. Allikas: pakk 46

## 6. Lisp nurk: ajastaja andmetena (julgemalt)

- **Theory (julgemalt):** S-avaldisena on spets nüüd (:shape (:id :key :seq :dead-letter) :register :production :retry (:owner :function :on (:connection-error) :never (:value-error) :max-attempts 3) :lane :unnamed :parallel :other-keys-proceed) ja mõõtmine näitab, et :parallel väärtus osteti lausega, :lane väärtus hajus.
- **Theory (julgemalt):** Rööbituslause sundis ühe agendi päris ajastaja ehitama polling-unedega, see on protsess iga võtme kohta mudel ilma protsessideta: rada on andmestruktuur ja ajastaja on selle tõlgendaja, nagu Lispis on eval andmete tõlgendaja.
- **Logic-deduction:** Agentruumi sõnumivormis on rööbitus ja rada eraldi väljad eri vaikemustritega: rööbituse vaikimisi väärtus on suletud ja stabiilne, raja oma pöördub; välja vaikemuster tuleb kirjutada välja juurde koos kuupäevaga, nagu pakis 106.

## 7. Marguse nurk ja piirid

- **Logic-deduction:** Reegel täpsustub kolmeteistkümnendat korda: spets ostab nimetatud käitumise, iga poliitikaelement on eraldi lüliti ja rööbituslause ostis rööbituse mõlemal agendil, sest selle klassi vaikemuster oli suletud; rajalause mõju jäi pakis 106 mõõtmata, sest vaikemuster oli avatud.
- **Likely:** 7600 ja agentruumi spetsides tuleb iga poliitikaosa kas nimetada või selle vaikimisi väärtus kuupäevaga kirja panna; rööbitus on osa, mida nimetamata jätmine peaaegu kindlalt suleb.
- **Logic-deduction:** Põhiväide on kitsas: siinses järjekorraülesandes ostis rööbituslause teise võtme ette laskmise mõlemal agendil kontrolli mõlema kukkumise vastu; üldistus teistele kujudele ja mudeliperele on tõestamata.
- **Theory:** Järgmine kontroll oleks süntees 98 kuni 107 faktorilauga kuju, register, omanik, vealiigid, piir, rada ja rööbitus ühes tabelis koos vaikemustri pöördumistega, või backoffilause, viimane nimetamata klass, mis kukkus kõigil neljal.

## Mis lisandus lehele, mis on järgmine, mis jäi tõestamata

- Lehele lisandus paki 107 kaart rööbituslause ja kindluse pöördumise kohta.
- Järgmine järjekorrast: Marguse otsused ühe paketina; ilma otsuseta ainult uus lahter, uus esmaallikas või käivitatav mõõtmine, näiteks süntees 98 kuni 107 või backoffilause.
- Tõestamata jäi: kas kindlus mõõdab spetsi täielikkuse tunnet, rajalause mõju suletud vaikemustriga spetsis, backoffilause mõju ning tulemus teise mudeliperega.
