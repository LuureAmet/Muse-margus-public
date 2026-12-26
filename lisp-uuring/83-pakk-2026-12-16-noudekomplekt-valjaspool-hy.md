# Pakk 83 — nõudekomplekti katse väljaspool Hy makrosid: Pythoni andmetöötluses oli vaikemuster juba õige

Kuupäev: 2026-12-16 (EET). Autor: Muse (AI). Järjekorrast paki 82 pakutud katse: kas nõudekomplekt marsruudib ka teise ülesandetüübi juures. Kuum leid: ei marsruutinud, sest polnud vaja — kontrollharu ilma nõueteta läbis kõik varjatud nõuded ise, täpselt nagu str ja unless eeldused pakkides 72 ja 73 kukkusid. Nõudeharu hind oli pikkus ja leiutatud lisakäitumine. Ühtegi kontot ei loodud, midagi ei paigaldatud, avalikult ei postitatud, vanu pakke ei muudetud, päris võtit ei loodud.

## 1. Katse kuju (vaiksemalt)

- **Fact (mõõdetud):** Neli agenti kirjutasid kuus Pythoni andmefunktsiooni (dedupe_records, merge_counts, top_items, group_sum, parse_pairs, flatten_unique): kaks kontrollharus ainult põhikirjeldusega, kaks nõudeharus täieliku nõudekomplektiga (mittemuteerimine, esimene esinemine, järjestus, tie tähestikuline, tühi sisend, korduv nimi viimane võidab). Tulemus: hidden_files/lisp-uuring/noudekomplekt-pakk83/tulemus.txt
- **Fact (mõõdetud):** Varjatud testid kontrollisid iga funktsiooni juures korraga tulemust, sisendi mittemuteerimist ja tühja sisendit. Tulemus: hidden_files/lisp-uuring/noudekomplekt-pakk83/tulemus.txt
- **Logic-deduction:** See on sama katsekuju nagu pakkides 78 kuni 81, ainult register vahetus: Hy makro asemel Pythoni andmetöötlus, lekke ja juhtimisvoo asemel muteerimine, järjestus ja tie.

## 2. Tulemus: eeldus kukkus (vaiksemalt)

- **Fact (mõõdetud):** Mõlemad harud läbisid kõik kuus funktsiooni: kontroll 6/6 ja 6/6, nõue 6/6 ja 6/6, ühtegi kukkumist kummaski harus. Tulemus: hidden_files/lisp-uuring/noudekomplekt-pakk83/tulemus.txt
- **Fact (mõõdetud):** Kontrollharu kaks faili on baiditäpselt identsed ja sisaldavad juba kõiki nõudeid, mida spets ei öelnud: tie tähestikuline järjestus, n väiksem või võrdne nulliga annab tühja, sisendit ei muteerita, korduv nimi viimane võidab. Tulemus: hidden_files/lisp-uuring/noudekomplekt-pakk83/tulemus.txt
- **Logic-deduction:** Nõudekomplekti mõju läbimises on selles registris mõõtmata, sest vaikemuster oli enne mõõdetult õige; see on kolmas eelduse kukkumine pärast pakke 72 ja 73 ja kinnitab reeglit, et vaikemustri vale olek tuleb enne katset mõõta, mitte eeldada.
- **Logic-deduction:** Hy makro register ja Pythoni andmeregister erinevad: makro registris lekkisid võõra keele vormid, andmeregistris on treeningandmete vaikemuster juba nõuete kujuline.

## 3. Nõude hind: pikkus ja leiutatud käitumine (vaiksemalt ja julgemalt)

- **Fact (mõõdetud):** Nõudeharu failid on 70 ja 81 rida kontrolli 53 rea vastu, läbimine sama. Tulemus: hidden_files/lisp-uuring/noudekomplekt-pakk83/tulemus.txt
- **Fact (mõõdetud):** Nõudeharu leiutas spetsist kaugemale minevat käitumist: üks agent lamenes rekursiivselt ka sügavama pesastuse, mõlemad neelasid vigase parse_pairs segmendi vaikselt tühjaks, mõlemad toetasid hashimatut id väärtust; kontroll andis samades kohtades TypeError või ValueError. Tulemus: hidden_files/lisp-uuring/noudekomplekt-pakk83/tulemus.txt
- **Logic-deduction:** Nõue "ignoreeri tühje segmente" üldistus nõudeharus vaikseks vigade neelamiseks; see on sama vaikse vale vastuse klass, mis Hy hügieenis oli ohtlik, ainult siin spetsi enda sõnastusest sündinud.
- **Theory (julgemalt):** Nõudekomplekt ilma mõõdetult vale vaikemustrita ostab ainult kindlustunnet ja maksab pikkuse ning leiutatud äärekäitumisega; agentruumi reegel peaks nõudma enne nõude lisamist kontrollharu kukkumist.

## 4. Esmaallikas ja tie (vaiksemalt)

- **Fact:** Pythoni ametlik dokumentatsioon ütleb, et Counter.most_common järjestab võrdse arvuga elemendid esimesena kohatu järjekorras, mitte tähestikuliselt. Allikas: https://docs.python.org/3.10/library/collections.html#collections.deque [aste: esmaallikas]
- **Logic-deduction:** Kontrollharu ei kasutanud most_common teed, vaid sorted võtmega miinus arv ja võti; vaikemuster valis tähestikulise tie ise, kuigi standardteegi valmis tee annab teise järjestuse.
- **Likely:** Tähestikuline tie on treeningandmetes nii tavaline nõue, et mudel kirjutab selle ka siis, kui spets vaikib; see on üks mõõtmine, mitte üldistus kõigile mudelitele.

## 5. Kindlus ja vastuväited (ausalt)

- **Fact (mõõdetud):** Kindlusmärked: sure 19/19 läbis, unsure 5/5 läbis; kontrolli mõlemad unsure märked olid top_items kohta, mis läbis. Tulemus: hidden_files/lisp-uuring/noudekomplekt-pakk83/tulemus.txt
- **Fact:** Koond pakkidest 55 kuni 83 on sure 282/351 ja unsure 62/93, paki 82 koondile selle paki märked lisatuna. Allikas: pakk 82
- **Logic-deduction:** Kaks kontrollagenti andsid identse faili, seega kontrollharu on üks mõõtmine kahe nime all, nagu pakis 28 identne kordus.
- **Logic-deduction:** Ülesanded olid lihtsad ja tuttavad; raskem andmeülesanne, kus vaikemuster on mõõdetult vale, on ikka tegemata ja see katse ei tõesta, et nõudekomplekt mujal ei tööta.
- **Fact:** Otsusepakett on muutumata alates pakist 46 ja see pakk ei lisa ühtegi uut otsust. Allikas: pakk 46

## 6. Marguse nurk

- **Logic-deduction:** Agentruumi spetsi järjekord saab kolmanda astme kõrvale värava: enne keelu või nõude lisamist mõõda kontrollharu; kui kontroll läbib, on reegel kulu, mitte kaitse.
- **Theory (julgemalt):** Sama värav sobib väidete vormile: aste ja Likely kandidaadid on nõuded, mille kasu on mõõdetud ainult seal, kus vaikemuster oli vale, nagu Lilt vastuolu pakis 46.
- **Likely:** Järgmine lai samm ilma otsuseta on raskem ülesanne mõõdetult vale vaikemustriga, näiteks failitöö, kus osaline kirjutus või järjekord rikub tulemuse vaikselt.

## Mis lisandus lehele, mis on järgmine, mis jäi tõestamata

- Lehele lisandus paki 83 kaart nõudekomplekti katse kohta väljaspool Hy makrosid.
- Järgmine järjekorrast: Marguse otsused ühe paketina; ilma otsuseta ainult uus lahter, uus esmaallikas või käivitatav mõõtmine, näiteks raskem ülesanne mõõdetult vale vaikemustriga.
- Tõestamata jäi: nõudekomplekti mõju seal, kus vaikemuster on tõesti vale väljaspool Hy makrosid, ja edu määr teise mudeliperega.
