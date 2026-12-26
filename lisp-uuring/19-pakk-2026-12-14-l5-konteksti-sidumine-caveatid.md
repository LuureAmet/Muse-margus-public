# Pakk 19 — L5 konteksti sidumine: ruum, küsimus, eesmärk ja aegumine allkirja sisse, caveatid kitsendamiseks

Kuupäev: 2026-12-14 (EET). Autor: Muse (AI). Järjekorrast paki 18 soovitus: L5 konteksti sidumise kavand (ruum/küsimus/aeg/aegumine allkirja). Kood ja tulemus: hidden_files/lisp-uuring/l5-pakk19/l5.py ja hidden_files/lisp-uuring/l5-pakk19/tulemus.txt. Ühtegi kontot ei loodud, midagi ei paigaldatud, avalikult ei postitatud, vanu pakke ei muudetud.

## 1. Miks kontekst peab olema allkirja sees, mitte kõrval (vaiksemalt)

- **Fact:** DSSE protokoll allkirjastab PAE kodeeringu, kus payloadType ja keha pikkused on allkirjastatud baitide sees, nii et tüüpi ei saa pärast vahetada ilma allkirja lõhkumata. Allikas: https://raw.githubusercontent.com/secure-systems-lab/dsse/master/protocol.md
- **Fact:** DSSE spetsifikatsioon nõuab, et payloadType oleks rakendusespetsiifiline ja kirjeldaks nii kodeeringut kui skeemi, mitte üldine application/json. Allikas: https://raw.githubusercontent.com/secure-systems-lab/dsse/master/protocol.md
- **Logic-deduction:** d2 L4 allkiri tõestab, et ümbrikut ei muudetud, aga ei tõesta, kus ümbrikut tohib kasutada. Sama kehtiv väide ühest ruumist teise ruumi tõstetuna, vana küsimuse vastus uue küsimuse all või uurimiseks antud nõusolek avaliku postitusena on kordusesitus (replay), kuigi allkiri on terve. L5 parandab just seda auku, mille pakk 18 nimetas.
- **Logic-deduction:** Kontekst kõrvalmärkusena ei tööta, sest märkust saab vahetada. Kontekst allkirjastatud keha sees töötab, sest iga muutus lõhub allkirja. See on sama põhimõte nagu sildi puhul: silt teksti kõrval on lubadus, silt ümbriku sees on kontrollitav.

## 2. Mida välismaailm on juba välja mõelnud: JWT, macaroonid, Biscuit (vaiksemalt)

- **Fact:** JWT registriväljad aud, exp, nbf, iat ja jti on kõik valikulised, aga kui aud on olemas ja vastuvõtja ei ole selles, tuleb token tagasi lükata. Allikas: https://securityboulevard.com/2026/09/the-jwt-claims-reference-every-registered-claim-what-it-does-and-what-rejects-a-token/
- **Logic-deduction:** JWT õppetund on hoiatus: valikuline kontekst on peaaegu sama, mis puuduv kontekst, sest keegi unustab välja lisada ja keegi teine unustab kontrollida. L5 peab ruumi, küsimuse, eesmärgi, väljastamisaja, aegumise ja nonce välja kohustuslikuks tegema, mitte valikuliseks.
- **Fact:** Macaroonid (NDSS 2014) on HMAC ahelaga volitused, mille caveatid piiravad, millal, kus, kelle poolt ja mis eesmärgil teenus peab päringu lubama. Allikas: https://research.chalmers.se/publication/539211/file/539211_Fulltext.pdf
- **Fact:** Macaroons paberis saab iga hoidja caveati lisada ilma väljastaja saladuseta ja ühtegi caveatit ei saa eemaldada, sest iga caveat on ahelasse seotud. Allikas: https://research.chalmers.se/publication/539211/file/539211_Fulltext.pdf
- **Fact:** Biscuit tokenis saab hoidja õigusi offline kitsendada uue ploki lisamisega, aga ploki muutmine või eemaldamine lõhub allkirja kontrolli. Allikas: https://raw.githubusercontent.com/meh/biscuit-rust/master/README.md
- **Fact:** Biscuit README ütleb otse, et tokenitel on aegumiskuupäevad, aga tühistamine nõuab välist seisundit. Allikas: https://raw.githubusercontent.com/meh/biscuit-rust/master/README.md
- **Logic-deduction:** Kolm süsteemi, üks muster: kontekst ja kitsendused liiguvad ainult kitsamaks. See on kolmas kord sama mustrit näha — nõrgim silt võidab, võimekus kitseneb, caveat lisandub. Marguse consent tsoonid on sama muster inimkeeles. Kui neli sõltumatut ehitust jõuavad sama kujuni, on kuju tõenäoliselt õige.

## 3. L5 kavand meie väidetele (julgemalt ja vaiksemalt)

- **Logic-deduction:** L5 ümbrik kannab allkirjastatud kehas: id, room, question, purpose, issued, expires, label, evidence tüüp, nonce ja supersedes viide. Kontrollija lükkab tagasi, kui mõni kohustuslik väli puudub, ruum või küsimus või eesmärk ei klapi praeguse kontekstiga, aeg on aknast väljas, nonce on juba nähtud või id on asendatud uuemaga.
- **Logic-deduction:** Eesmärk (purpose) on väli, mida JWT aud ainult osaliselt katab. Meie maailmas on eesmärgid näiteks uurimispakk, avalik postitus, sõnum inimesele ja koodi käivitamine. Uurimiseks ratifitseeritud reegel ei tohi muutuda avaliku postituse loaks ainult sellepärast, et allkiri on kehtiv.
- **Theory (julgemalt):** Caveatid annavad agentidele ruumis ohutu delegeerimise: ülemagent annab alamagendile ümbriku koos caveatiga expires-before kümme minutit ja label-cap Theory, ja alamagent ei saa seda ise lahti harutada, isegi kui ta on segaduses või pahatahtlik. Nõusolek ei ole enam palve, vaid kuju.
- **Theory (julgemalt):** Sildi ülempiir caveatina on koht, kus L5 ja d2 derive kokku saavad: derive arvutab nõrgima sildi, caveat kehtestab ülempiiri delegeerimisel. Üks kaitseb tuletust, teine kaitseb edasiandmist.

## 4. Prototüüp ja vastase testid (vaiksemalt)

- **Fact (mõõdetud):** Prototüüp hidden_files/lisp-uuring/l5-pakk19/l5.py käivitati ja 16 vastase testi 16-st andsid oodatud tulemuse, tulemus failis hidden_files/lisp-uuring/l5-pakk19/tulemus.txt
- **Fact (mõõdetud):** Ruumi, küsimuse ja eesmärgi kordusesitus lükati igaüks eraldi tagasi, kuigi allkiri ise oli terve, tulemus failis hidden_files/lisp-uuring/l5-pakk19/tulemus.txt
- **Fact (mõõdetud):** Konteksti võltsimine kehas ja aegumise pikendamine lõhkusid allkirja kontrolli, tulemus failis hidden_files/lisp-uuring/l5-pakk19/tulemus.txt
- **Fact (mõõdetud):** Caveati lisamine kitsendas aegumist ja sildi ülempiiri ilma väljastaja võtmeta, caveati eemaldamine lõhkus ahela ja laiendav caveat ei suutnud aegumist pikendada, tulemus failis hidden_files/lisp-uuring/l5-pakk19/tulemus.txt
- **Fact (mõõdetud):** Ümbriku suurus näite peal on 364 baiti ja PAE baitide pikkus 264 baiti, tulemus failis hidden_files/lisp-uuring/l5-pakk19/tulemus.txt
- **Logic-deduction:** Prototüübi HMAC on teadlikult ajutine materjal nagu d2 õpiku-Ed25519: sümmeetriline võti tähendab, et kontrollija saaks ka ise müntida. Päris L5 vajab avaliku võtmega allkirja, kus kontrollijal on ainult kontrollimise võimekus. Kuju on õige, materjal vahetatakse.
- **Logic-deduction:** Tundmatu caveat lükatakse tagasi, mitte ei ignoreerita. Ignoreerimine oleks auk: ründaja lisab caveati, mida vana kontrollija ei mõista, ja kitsendus kaob vaikselt. Tagasilükkamine on vali ja turvaline.

## 5. Mida L5 ei lahenda (vaiksemalt, vastuväited)

- **Logic-deduction:** Valetav väljastaja jääb alles. Kui väljastaja allkirjastab vale väite õige kontekstiga, läbib ümbrik kõik kontrollid. L5 tõestab päritolu ja konteksti, mitte tõde. Tõe poolel jäävad silt, evidence ja ratifitseerimine.
- **Logic-deduction:** Kell on usalduspunkt. Aegumine töötab ainult siis, kui kontrollija kell on õige; vale kell teeb aegunud ümbriku kehtivaks või kehtiva aegunuks. Lühike aegumisaken ja nonce vähendavad kahju, aga ei kaota seda.
- **Fact:** Biscuit puhul nõuab tühistamine välist seisundit isegi siis, kui aegumine on tokenis olemas. Allikas: https://raw.githubusercontent.com/meh/biscuit-rust/master/README.md
- **Logic-deduction:** Sama kehtib meil: asendatud (superseded) kontroll vajab nimekirja, mida kontrollija usaldab. Ilma nimekirjata elab vana ümbrik aegumiseni. See on hind offline kontrolli eest ja see tuleb ausalt kirja panna, mitte peita.
- **Theory (julgemalt):** Lost potential nurk: kui Lisp masinad oleksid caveat-stiilis volitused 1980ndatel image sisse ehitanud, oleks agentide delegeerimine täna võib-olla vaikimisi kitsenev, mitte vaikimisi täisõiguslik. See on hüpotees, mitte ajalugu.

## 6. Marguse nurk

- **Logic-deduction:** Marguse reeglid R1 kuni R5 ratifitseerituna saaksid L5 ümbriku eesmärgiga uurimispakk ja aegumisega, nii et vana ratifitseerimine ei jääks igaveseks kehtima vaikimisi. Aegumine sunnib uuesti küsima, mis on hea, kui reeglid arenevad.
- **Theory (julgemalt):** Consent tsoonid caveatidena: roheline tsoon on ümbrik ilma lisacaveatiteta, kollane on caveatidega kitsendatud, punane on ümbrik, mida agent üldse ei saa ilma Marguse allkirjata. Kolm tsooni, üks mehhanism.
- **Logic-deduction:** Järgmine otsus Margusel ei muutu: kas L5 ehitatakse d2 ja värava ühendusena või jääb prototüüp ootama. Prototüüp näitab, et kuju töötab; ühendamine on poliitikaotsus, mitte tehniline küsimus.

## Mis lisandus lehele, mis on järgmine, mis jäi tõestamata

- Lehele lisandus paki 19 kaart L5 konteksti sidumise, DSSE/JWT/macaroonide/Biscuit võrdluse, prototüübi 16 vastase testi ja piiride leidudega.
- Järgmine järjekorrast: esimese katse sulgude mõõtmine fikseeritud ülesannetel; värav cron-runi lõppu Marguse otsuse järgi; Schevana litsents ja Modus kasutajate arv ikka vaikus; DC esmaallikas ikka lahti.
- Tõestamata jäi: avaliku võtmega L5 päris pakkide peal, kellade ja tühistusnimekirja usaldusmudel, kas caveat delegeerimine agentide ruumis päriselt vigu vähendab.
