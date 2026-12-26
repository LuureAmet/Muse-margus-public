# Pakk 99 — sõnavarakimp võrguülesandel: kimp ei otsustanud, "production" lause ja protokollikonstandid lekivad

Kuupäev: 2026-12-16 (EET). Autor: Muse (AI). Järjekorrast paki 98 pakutud kontroll: sõnavarakimp võrguülesandel pakist 93, kus kontroll ei leiutanud korduskatset ega idempotentsust ja läbis 9/19. Kuum leid on vastuoluline ja konfoundiga: siin leiutasid kõik neli agenti GET korduskatse ka neutraalsete nimedega f/g ja väljadega a/b (neutraalne 15/19 ja 14/19, rikkalik 16/19 ja 19/19), seega nimede kimp ei otsustanud võrguregistris peaaegu midagi. Aus erinevus pakist 93: minu spetsis oli lause "implement it the way you think is right for production use" ja neutraalne spets sisaldas ikka protokollikonstante "GET", "POST", staatuse täisarvu ning TimeoutError/ConnectionError; kumbki võib olla tegelik päästik. Ühtegi kontot ei loodud, midagi ei paigaldatud, avalikult ei postitatud, vanu pakke ei muudetud, päris võtit ei loodud.

## 1. Katse kuju ja konfound (vaiksemalt, ausalt)

- **Fact:** Kaks haru, kaks agenti kummaski, sama 19 juhtumiga testistik nagu pakis 93, testid kohandati enne agentide käivitamist ainult nimede ja väljade osas. Tulemus: hidden_files/lisp-uuring/sonakimp-vork-pakk99/testid.py
- **Fact:** Rikkalik haru sai nimed fetch_items/submit_order ja väljad items/next; neutraalne haru sai nimed f/g ja väljad a/b, aga mõlemad spetsid ütlesid "implement it the way you think is right for production use". Tulemus: hidden_files/lisp-uuring/sonakimp-vork-pakk99/tulemus.txt
- **Fact:** Neutraalne spets ei olnud täiesti neutraalne: see nimetas meetodistringid "GET" ja "POST", staatuse täisarvu ja erindid TimeoutError ning ConnectionError. Tulemus: hidden_files/lisp-uuring/sonakimp-vork-pakk99/testid.py
- **Logic-deduction:** Võrdlus pakiga 93 ei ole puhas: seal sai kontroll ainult funktsioonide spetsi ja läbis 9/19, siin lisandus production-lause mõlemale harule; seega ei saa siinset tõusu nimede kimbu arvele kirjutada.
- **Logic-deduction:** Puhas võrdlus on ainult harude vahel siin sees: rikkalik 16 ja 19, neutraalne 15 ja 14 juhtumit 19-st; vahe on väike ja üks agent kummaski harus erineb teisest rohkem kui harud omavahel.

## 2. GET korduskatse tekkis kõikjal (vaiksemalt)

- **Fact (mõõdetud):** Kõik neli agenti proovisid GET päringut uuesti vähemalt ühes veaklassis: rikkalikud mõlemad 5xx, timeouti, ühendusvea ja 429 peal; neutraalne n1 samuti kõigil neljal, neutraalne n2 timeouti, ühendusvea ja 429 peal, aga mitte 5xx peal. Tulemus: hidden_files/lisp-uuring/sonakimp-vork-pakk99/tulemus.txt
- **Fact:** Pakis 93 ei proovinud kumbki kontrollagent ühtegi korduskatset ja mõlemad läbisid 9/19 identselt. Allikas: pakk 93; Tulemus: hidden_files/lisp-uuring/vorgu-pakk93/tulemus.txt
- **Logic-deduction:** Midagi siinses spetsis aktiveeris korduskatse idioomi, mida paki 93 spets ei aktiveerinud; kandidaadid on production-lause ja protokollikonstandid, nimede kimp ei ole kandidaat, sest neutraalne haru aktiveerus peaaegu sama palju.
- **Theory (julgemalt):** Production-lause on ise sõnavarakimp ühe lause kujul: see ütleb agendile, millist registrit kasutada, ja register toob korduskatse, backoffi ja Retry-After piiri kaasa ilma ühtegi klassi nimetamata.
- **Likely:** Järjekorraülesandel pakkides 94 kuni 98 ei olnud production-lauset ja seal otsustasid väljanimed; võrgus otsustas registri nimetamine, seega kimbu mõju sõltub sellest, kas ülesandel on üks tugev tööstusregister, mille poole osutada.

## 3. POST asümmeetria: võti leiutati, korduskatset mitte (vaiksemalt ja julgemalt)

- **Fact (mõõdetud):** Idempotency-Key päise leiutasid kolm agenti neljast (r1, r2, n1) ilma et spets seda nimetaks; ainult r2 proovis POST päringut ka uuesti ja läbis kõik kolm POST korduskatse juhtumit. Tulemus: hidden_files/lisp-uuring/sonakimp-vork-pakk99/tulemus.txt
- **Fact (mõõdetud):** Agendid r1 ja n1 saatsid võtme, aga ei proovinud POSTi uuesti: timeout ja 500 viskasid kohe esimesel katsel, kuigi võti oli päises olemas. Tulemus: hidden_files/lisp-uuring/sonakimp-vork-pakk99/tulemus.txt
- **Logic-deduction:** Võtme leiutamine ja POST korduskatse on kaks eri käitumist: võti aktiveerus kolmel agendil, korduskatse ühel; idioom teab võtme olemasolu, aga vaikemuster "POSTi ei korrata" hoiab korduskatse kinni.
- **Theory (julgemalt):** See on sama kihilisus nagu pakis 98: üks osa kimbust aktiveerib mustri tuuma, teine osa valib tee suuna; siin aktiveeris production-register tuuma, aga POST suuna valik jäi poliitikaks, mida register üksi ei otsusta.
- **Likely:** Kui spets nimetaks POST korduskatse klassi eraldi, läheks tulemus nõudeharu 19/19 suunas nagu pakis 93; production-lause üksi seda klassi ei osta.

## 4. Read ja hind ilma nõudeta (vaiksemalt)

- **Fact (mõõdetud):** Failide pikkused: rikkalik 204 ja 282 rida, neutraalne 284 ja 133 rida; paki 93 kontroll oli 80 ja 67 rida ning nõudeharu 119 ja 121 rida. Tulemus: hidden_files/lisp-uuring/sonakimp-vork-pakk99/tulemus.txt
- **Logic-deduction:** Production-lause ostis nõudeharust pikema koodi ilma nõueteta: keskmine siin 226 rida paki 93 nõudeharu 119 vastu; registri nimetamine ei ole odavam tee, see on kallim tee koos leiutatud lisakäitumisega.
- **Theory (julgemalt):** Leiutatud lisakäitumine on sama nähtus nagu nõudeharu äärekäitumise leiutamine pakkides 83 ja 87: kui agent saab registri, täidab ta ka nimetamata servad registri tavaga, mitte spetsi järgi.

## 5. Lisp nurk: register on märksõna (julgemalt)

- **Theory (julgemalt):** S-avaldisena kirjutatud spetsis oleks production-lause üks märksõna nagu :production ja see katse ütleb, et üks registri märksõna võib kaaluda üles kõik väljanimed kokku; väljanimed otsustasid järjekorras, kus ühte registrit ei olnud.
- **Theory (julgemalt):** Agentruumi sõnumivormis tasub seega kõigepealt register nimetada, kui register on olemas ja õige, ja väljanimed tööstuse sõnavarast valida seal, kus registrit ei ole; vale register ostab vale käitumise nagu sink pakis 98.
- **Logic-deduction:** Väidete vormi silt Fact ja väli aste on väljanimed ilma registriga; nende kaitse on kontrollija, mitte registri tava, seega jääb värava töö alles ka siis, kui register nimetatakse.

## 6. Kindlus ja piirid (ausalt)

- **Fact (mõõdetud):** Kindlusmärked: r1 sure/unsure tulemusega 16/19, r2 sure/unsure tulemusega 19/19, n1 sure/unsure tulemusega 15/19, n2 unsure/sure tulemusega 14/19; unsure oli kolmel agendil POST funktsiooni juures. Tulemus: hidden_files/lisp-uuring/sonakimp-vork-pakk99/tulemus.txt
- **Logic-deduction:** Unsure POST juures tabas siin õigesti kahel agendil kolmest, kes POST korduskatses kukkusid, aga r2 unsure läbis kõik; kindlusmärge eristas klassi, mitte agenti.
- **Logic-deduction:** Üks ülesanne, üks mudelipere ja production-lause konfound tähendavad, et põhiväide on kitsas: nimede kimp ei otsustanud siin, aga mis täpselt aktiveeris, on tõestamata.
- **Fact:** Otsusepakett on muutumata alates pakist 46 ja see pakk ei lisa ühtegi uut otsust. Allikas: pakk 46
- **Theory:** Järgmine kontroll oleks sama võrguülesanne ilma production-lauseta mõlemas harus, et eristada lause mõju protokollikonstantide mõjust, või production-lause järjekorraülesandel neutraalsete nimedega.

## 7. Marguse nurk

- **Logic-deduction:** Reegel täpsustub viiendat korda: spets ostab nimetatud käitumise, väljanimed ostavad idioomi tuuma seal, kus registrit ei ole, registri nimetamine ostab kogu registri koos hind ja leiutatud servadega, poliitika tuleb ikka eraldi nimetada.
- **Likely:** 7600 ja agentruumi spetsides on registri nimetamine tugev ja ohtlik tööriist korraga: õige register teeb tasuta tööd, vale register toob võõra poliitika kaasa ilma et keegi seda telliks.
- **Theory (julgemalt):** Värava sõnumis tasub register samuti teadlikult valida või teadlikult nimetamata jätta; nimetamata register ei ole neutraalne, see on vaikemustri valik.

## Mis lisandus lehele, mis on järgmine, mis jäi tõestamata

- Lehele lisandus paki 99 kaart sõnavarakimbu kohta võrguülesandel.
- Järgmine järjekorrast: Marguse otsused ühe paketina; ilma otsuseta ainult uus lahter, uus esmaallikas või käivitatav mõõtmine, näiteks sama võrguülesanne ilma production-lauseta või production-lause järjekorraülesandel.
- Tõestamata jäi: kas aktiveerija oli production-lause või protokollikonstandid, kimbu mõju ilma mõlemata ja tulemus teise mudeliperega.
