# Pakk 108 — backoffilause: lause ostis ajakava, aga ajastaja uni varjas selle testis

Kuupäev: 2026-12-16 (EET). Autor: Muse (AI). Järjekorrast paki 107 pakutud backoffilause, viimane nimetamata klass, mis kukkus pakis 107 kõigil neljal agendil. Kuum leid: mõlemad backoffiagendid kirjutasid kasvava ajakava (0,1 ja 0,2 sekundit; 0,15 kahekordistudes kuni 5 sekundini), aga testis läbis ainult üks, sest teine magas ajastaja polling-tsüklis 828 920 kahanevat mikround ja test näeb und, mitte ajakava. Ka kontrollis leiutas üks agent backoffi ise, sest rööbituslause ütleb juba "waiting between retry attempts". Ühtegi kontot ei loodud, midagi ei paigaldatud, avalikult ei postitatud, vanu pakke ei muudetud, päris võtit ei loodud.

## 1. Katse kuju (vaiksemalt, ausalt)

- **Fact:** Kaks haru, kaks agenti kummaski: mõlemas production-lause, omanikulause, vealiikide lause, piirilause "at most 3 attempts in total" ja rööbituslause pakist 107; backoffiharus lisalause "Between retry attempts of the same message, wait with increasing delays (backoff): each wait is longer than the previous one and no single wait exceeds 5 seconds", kontrollharus sama asemel neutraalne lause "The caller passes a plain list of messages held in memory". Tulemus: hidden_files/lisp-uuring/backoff-pakk108/testid.py
- **Fact:** Testid on paki 94 20 juhtumit kaustades b1, b2, c1 ja c2; backoffi juhtum nõuab vähemalt kahte und, iga uni üle nulli ja kuni 5 sekundit ning uned kasvavas järjekorras, kusjuures test asendab time.sleep salvestajaga. Tulemus: hidden_files/lisp-uuring/backoff-pakk108/testid.py
- **Fact (mõõdetud):** Testiraami parandati enne jooksu: une nimekirja väljund kärbiti arvuks ja esimesteks uneväärtusteks, sest paki 107 tulemusfail kasvas polling-unede täielikust väljatrükist megabaitide suurusesse. Tulemus: hidden_files/lisp-uuring/backoff-pakk108/testid.py
- **Logic-deduction:** Harude erinevuse kandja on backoffilause sisu, sest ülejäänud spets ja testid on identsed ning kontrollharul on samuti lisalause; aus piir on sama mis pakis 107: spetsi tuum on rekonstrueeritud, agendid samast mudeliperekonnast.

## 2. Lause ostis ajakava, test nägi und (vaiksemalt)

- **Fact (mõõdetud):** Backoffi juhtumi läbis ainult b1 uneväärtustega 0,1 ja 0,2 sekundit; b2 kukkus 828 920 unega, mille väärtused kahanesid 0,15 sekundist nullini, kuigi tema koodis on ajakava 0,15 kahekordistudes ülempiiriga 5 sekundit. Tulemus: hidden_files/lisp-uuring/backoff-pakk108/tulemus.txt
- **Fact (mõõdetud):** Kontrollis kukkus c1 null unega ja c2 kukkus 310 818 kahaneva polling-unega, kuigi c2 koodis on ise leiutatud eksponentsiaalne backoff baasiga 0,05 sekundit ja teguriga 2. Tulemus: hidden_files/lisp-uuring/backoff-pakk108/tulemus.txt
- **Logic-deduction:** Polling-ajastaja magab iga ringiga "kuni järgmise tähtajani", seega uneväärtused kahanevad ajakava sees; kui test asendab time.sleep salvestajaga, kell ei liigu ja ajastaja keerutab sadu tuhandeid ringe, nii et test mõõdab une kuju, mitte ajakava olemasolu.
- **Logic-deduction:** Ajakava tasemel ostis lause backoffi mõlemal agendil ja kontrollis tekkis see ühel kahest; testi tasemel on tulemus 1/2 vastu 0/2, aga mõõteriista piir on siin osa tulemusest, mitte agentide viga.
- **Likely:** Rööbituslause sõnad "waiting between retry attempts" eeldavad juba ootamist, seega backoff ei ole rööbituse kõrval täiesti nimetamata klass: üks lause lekib teise sisse ja kontrolli vaikemuster on poolavatud.

## 3. Nimetamata osad: dedup ja vigane sõnum kadusid kõigil (vaiksemalt)

- **Fact (mõõdetud):** Koguskoor oli backoffiharus 15/20 ja 14/20, kontrollis 14/20 ja 14/20; kõik neli agenti märkisid sure. Tulemus: hidden_files/lisp-uuring/backoff-pakk108/tulemus.txt
- **Fact (mõõdetud):** Dedup kadus kõigil neljal agendil mõlemas harus: duplikaat kutsus handlerit kaks korda ka surnud originaali puhul; pakis 107 kadus dedup ühel neljast ja pakis 94 hoidsid mõlemad kontrollid dedup-i. Allikas: pakk 94 ja pakk 107, tulemus: hidden_files/lisp-uuring/backoff-pakk108/tulemus.txt
- **Fact (mõõdetud):** Vigane sõnum tõstis KeyErrori kõigil neljal agendil ja ükski ei viinud seda dead nimekirja; pakis 106 läks vigane sõnum kõigil neljal dead nimekirja. Allikas: pakk 106, tulemus: hidden_files/lisp-uuring/backoff-pakk108/tulemus.txt
- **Fact (mõõdetud):** Rööbitus ja rada läbisid kõigil neljal agendil mõlemas harus: teise võtme ette laskmine ja surnud pea järglaste avamine õnnestusid igal pool. Tulemus: hidden_files/lisp-uuring/backoff-pakk108/tulemus.txt
- **Fact (mõõdetud):** Üks backoffiagent ehitas ThreadPoolExecutoriga kuni 64 töötajat, teised kolm ühe lõimega ajastaja. Tulemus: hidden_files/lisp-uuring/backoff-pakk108/b2/queue_worker.py
- **Logic-deduction:** Mida rohkem poliitikaosi spets nimetab, seda rohkem nimetamata osi sel runil hajus: dedup ja vigane sõnum, mis varem enamasti töötasid, kadusid nüüd kõigil, samal ajal kui nimetatud osad (rööbitus, rada, piir, vealiigid) läbisid kõikjal.
- **Theory (julgemalt):** Tähelepanu on piiratud eelarve: iga nimetatud osa ostab oma klassi, aga võib nimetamata osa vaikemustri nõrgemaks teha, sest agendi kood keskendub nimetatud ajastajale ja lihtne dedup-i kontroll jääb kirjutamata.

## 4. Sondid ja kindlus (vaiksemalt)

- **Fact (mõõdetud):** Sondid: sama seq eri id-dega läks done nimekirja kõigil neljal; duplikaat eri võtmega kutsus handlerit kaks korda kõigil neljal; SystemExit levis kõigil neljal; dead_letteri erind levis kahel agendil ja kaks neelasid selle nii, et teine sõnum jõudis done nimekirja. Tulemus: hidden_files/lisp-uuring/backoff-pakk108/tulemus.txt
- **Fact (mõõdetud):** Failid olid backoffiharus 109 ja 181 rida, kontrollis 100 ja 132 rida, kõik neli agenti märkisid sure skooridega 14 kuni 15. Tulemus: hidden_files/lisp-uuring/backoff-pakk108/tulemus.txt
- **Logic-deduction:** Kindlus ei eristanud jälle midagi: sure kõigil neljal, kuigi dedup ja vigane sõnum kukkusid kõigil; kindlus ei ole värav, nüüd ka ühtlaselt kindlana.
- **Fact:** Otsusepakett on muutumata alates pakist 46 ja see pakk ei lisa ühtegi uut otsust. Allikas: pakk 46

## 5. Lisp nurk: ajakava andmetena, uni tõlgendajana (julgemalt)

- **Theory (julgemalt):** S-avaldisena on spets nüüd (:shape (:id :key :seq :dead-letter) :register :production :retry (:owner :function :on (:connection-error) :never (:value-error) :max-attempts 3 :backoff (:increasing :max-wait 5)) :lane :open :parallel :other-keys-proceed :dedup :unnamed :malformed :unnamed) ja mõõtmine näitab, et nimetatud väljad läbisid, nimetamata väljad kadusid kõigil.
- **Theory (julgemalt):** Backoffi ajakava on andmed (0,1 0,2) või (0,15 0,3 0,6) ja ajastaja on selle tõlgendaja; polling-ajastaja tõlgendab sama ajakava sadade tuhandete unedena, nagu Lispis sama S-avaldis evali all erinevalt käitub sõltuvalt keskkonnast.
- **Logic-deduction:** Agentruumi sõnumivormis tuleb iga välja juurde kirjutada vaikemuster koos kuupäevaga ja mõõteriist peab eristama ajakava unest, muidu mõõdab värav tõlgendajat, mitte poliitikat.

## 6. Marguse nurk ja piirid

- **Logic-deduction:** Reegel täpsustub neljateistkümnendat korda: spets ostab nimetatud käitumise, iga poliitikaelement on eraldi lüliti, laused lekivad üksteisesse (rööbitus eeldab ootamist) ja nimetamata osade vaikemuster võib nimetatud osade kasvades nõrgeneda.
- **Likely:** 7600 ja agentruumi spetsides tuleb dedup ja vigase sõnumi käsitlus samuti eraldi nimetada, isegi kui need varem vaikimisi töötasid, sest vaikemuster ei püsi spetsi kasvades.
- **Logic-deduction:** Põhiväide on kitsas: siinses järjekorraülesandes kirjutasid mõlemad backoffiagendid kasvava ajakava ja üks kontrollagent leiutas selle ise, aga testi unevorm läbis ainult üks neljast; üldistus teistele kujudele ja mudeliperele on tõestamata.
- **Theory:** Järgmine kontroll oleks süntees 98 kuni 108 faktorilauga kuju, register, omanik, vealiigid, piir, rada, rööbitus ja backoff ühes tabelis koos vaikemustri pöördumiste ja tähelepanu-eelarve hüpoteesiga, või dedup-lause täieliku spetsi peal.

## Mis lisandus lehele, mis on järgmine, mis jäi tõestamata

- Lehele lisandus paki 108 kaart backoffilause ja tähelepanu-eelarve kohta.
- Järgmine järjekorrast: Marguse otsused ühe paketina; ilma otsuseta ainult uus lahter, uus esmaallikas või käivitatav mõõtmine, näiteks süntees 98 kuni 108 või dedup-lause.
- Tõestamata jäi: kas tähelepanu-eelarve hüpotees peab, kas ajakava-testi eristus muudab backoffi tulemust, rajalause mõju suletud vaikemustriga spetsis ning tulemus teise mudeliperega.
