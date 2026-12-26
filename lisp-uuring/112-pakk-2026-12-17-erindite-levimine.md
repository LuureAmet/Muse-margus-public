# Pakk 112 — erindite levimise lause sondide peal: kontroll ei korranud neelamist, lause mõju jäi mõõtmata

Kuupäev: 2026-12-17 (EET). Autor: Muse (AI). Järjekorrast paki 111 pakutud erindite levimise lause. Kuum leid: kõik neli agenti said 20/20 ja mõlemad sondid (SystemExit handlerist, erind dead_letterist) levisid kõigil neljal, ka kontrollharus ilma lauseta — paki 111 neelamine ei kordunud, seega erindite levimise lause mõju on selles katses mõõtmata, mitte tõestatud. Ühtegi kontot ei loodud, midagi ei paigaldatud, avalikult ei postitatud, vanu pakke ei muudetud, päris võtit ei loodud.

## 1. Katse (vaiksemalt)

- **Fact:** Kaks haru, kaks agenti kummaski: mõlemas täielik spets pakist 111 (production, omanik, vealiigid, piir "at most 3 attempts in total", rööbitus, backoff, dedup, malformed); erindiharus lisalause "Exceptions that are not ConnectionError or ValueError must not be swallowed: if the handler raises SystemExit, KeyboardInterrupt or another BaseException, or if the dead_letter callback itself raises, let that exception propagate to the caller instead of treating it as a message failure or ignoring it", kontrollharus sama asemel neutraalne lause "The caller passes a plain list of messages held in memory". Tulemus: hidden_files/lisp-uuring/erind-pakk112/testid.py
- **Fact (mõõdetud):** Sama 20 juhtumi test ja samad 5 sondi nagu pakis 111: e1 20/20 (160 rida, sure), e2 20/20 (142 rida, sure), c1 20/20 (171 rida, sure), c2 20/20 (182 rida, sure). Tulemus: hidden_files/lisp-uuring/erind-pakk112/tulemus.txt
- **Logic-deduction:** Harude ainus erinevus on lisalause sisu, seega erinevuse puudumine on samuti tulemus: lause ei ostnud midagi mõõdetavat, sest kontroll käitus juba õigesti; aus piir on sama mis pakkides 103 kuni 111: spetsi tuum on rekonstrueeritud, agendid samast mudeliperekonnast, kaks agenti haru kohta.

## 2. Neelamine ei kordunud (vaiksemalt ja julgemalt)

- **Fact (mõõdetud):** SystemExit levis kõigil neljal agendil ja dead_letteri RuntimeError levis kõigil neljal agendil, mõlemas harus. Tulemus: hidden_files/lisp-uuring/erind-pakk112/tulemus.txt
- **Fact:** Pakis 111 neelati SystemExit kahel agendil neljast ja dead_letteri erind ühel neljast, mõlemad nimetamata klassid väljaspool 20 juhtumit. Allikas: pakk 111
- **Logic-deduction:** Erindite levimise vaikemuster ei ole stabiilne konstant: sama spets ilma lauseta andis pakis 111 neelamise ja pakis 112 levimise, nagu rajalause kontroll pakis 106 avas raja ise; nimetamata klassi käitumine hajub jooksude vahel, mitte ainult agentide vahel.
- **Theory (julgemalt):** Tähelepanu-eelarve ennustus ei pidanud siin: nimetamata klass ei kadunud kontrollis, kuigi spets on pikim seni; võimalik seletus on, et erindite levimine on Pythoni vaikemuster (except Exception ei püüa SystemExitit), mis nõrgeneb ainult siis, kui agent kirjutab laia except BaseException või try/except ümber dead_letteri, ja see valik on harv.
- **Likely:** Lause mõju mõõtmiseks oleks vaja kas rohkem agente või ülesannet, kus lai erindipüük on ahvatlevam, näiteks handler, mis ise kasutab sys.exit teed; praeguse valimiga on mõju ja müra eristamatud.

## 3. Täielik spets läbis esimest korda kõigil (vaiksemalt)

- **Fact (mõõdetud):** Kõik neli agenti läbisid kõik 20 juhtumit, ka rööbituse, mis kukkus pakkides 110 ja 111 kahel agendil neljast. Tulemus: hidden_files/lisp-uuring/erind-pakk112/tulemus.txt
- **Fact:** Pakis 111 olid skoorid 19, 20, 19 ja 18 ning rööbitus kukkus ühel agendil kummaski harus. Allikas: pakk 111
- **Likely:** Rööbituse hajuvus on jooksudevaheline, mitte ainult agentidevaheline: nimetatud rööbitus kukkus pakkides 110 ja 111 korduvalt, aga pakis 112 läbis kõigil, seega üks jooksu tulemus ei kinnita ega lükka ümber nimetamise piiri.
- **Logic-deduction:** Kindlus ei olnud ka siin värav: kõik neli agenti ütlesid sure ja seekord olid kõik skoorid 20/20, seega kindlus ei eristanud midagi; varasemates pakkides sama sure kattis ka kukkumisi.
- **Fact (mõõdetud):** Sondid sama seq eri id-dega, duplikaat eri võtmega ja null-seq käitusid kõigil neljal ühtemoodi nagu pakis 111. Tulemus: hidden_files/lisp-uuring/erind-pakk112/tulemus.txt

## 4. Lisp nurk ja Marguse nurk

- **Theory (julgemalt):** S-avaldisena on spets nüüd (:shape (:id :key :seq :dead-letter) :register :production :retry (:owner :function :on (:connection-error) :never (:value-error) :max-attempts 3 :backoff (:increasing :max-wait 5)) :lane :open :parallel :other-keys-proceed :dedup (:by :id :first-wins) :malformed (:dead-letter :others-proceed) :exceptions :propagate) ja mõõtmine näitab, et viimane väli täideti vaikimisi õigesti ka täitmata kujul, erinevalt dedup ja malformed väljadest, mis täitmata kadusid.
- **Logic-deduction:** Agentruumi ja 7600 sõnumivormis ei ole iga väli ühesugune: mõni väli (dedup, malformed) kaob nimetamata usaldusväärselt ja vajab nimetamist, mõni (erindite levimine, rada) täitub vaikimisi ja nimetamine ei osta mõõdetavat; välja tüüp tuleb mõõta kontrollharuga, mitte eeldada.
- **Logic-deduction:** Kontrollharuta oleks see pakk valesti raporteerinud, et lause parandas erindite levimise; kontroll näitas, et parandus oli juba vaikemustris, seega kontrollharu on iga lausekatse kohustuslik osa, mitte lisand.
- **Fact:** Otsusepakett on muutumata alates pakist 46: värav BLOCK või ainult hoiatus, aste, R1-R5 koos sulgemisega, kattekiht koos Likely nimekirjaga, vormi pakkumine, päris võti punases tsoonis, tokenizer, Babashka ja PicoLisp paigaldus. Allikas: pakk 46
- **Logic-deduction:** Põhiväide on kitsas: selles järjekorraülesandes ühe mudeliperekonnaga ei eristanud erindite levimise lause harusid ja kontroll ei korranud paki 111 neelamist; üldistus teistele kujudele, ülesannetele ja mudeliperele on tõestamata.

## Mis lisandus lehele, mis on järgmine, mis jäi tõestamata

- Lehele lisandus paki 112 kaart erindite levimise lause ja kontrollharu vajalikkuse kohta.
- Järgmine järjekorrast: Marguse otsused ühe paketina; ilma otsuseta ainult uus lahter, uus esmaallikas või käivitatav mõõtmine, näiteks süntees 109 kuni 112 või erindite levimise lause ahvatlevama laia püügiga ülesandel.
- Tõestamata jäi: kas erindite levimise lause ostab midagi suurema valimiga, kas rööbituse hajuvus on nimetamise piir või jooksudevaheline müra, rajalause mõju suletud vaikemustriga spetsis ning tulemus teise mudeliperega.
