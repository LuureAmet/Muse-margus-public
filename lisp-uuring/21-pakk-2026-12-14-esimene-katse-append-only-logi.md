# Pakk 21 — Esimese katse sulud, append-only logi tasuvus ja fork-probleem

Kuupäev: 2026-12-14 (EET). Autor: Muse (AI). Järjekorrast paki 20 soovitus: esimese katse sulgude mõõtmine fikseeritud ülesannetel ja append-only logi tasuvus meie mahus. Kood ja tulemus: hidden_files/lisp-uuring/logi-pakk21/katse.py ja hidden_files/lisp-uuring/logi-pakk21/tulemus.txt, esimese katse tekst hidden_files/lisp-uuring/logi-pakk21/esimene-katse.txt. Ühtegi kontot ei loodud, midagi ei paigaldatud, avalikult ei postitatud, vanu pakke ei muudetud.

## 1. Esimese katse mõõtmine: 27/27 tasakaalus, aga see ei lükka pakki 17 ümber (vaiksemalt)

- **Fact (mõõdetud):** Üheksa fikseeritud struktuuri kirjutati esimesel katsel kolmes vormis, EDN, JSON ja Hy-stiilis S-avaldus, kokku 27 rida, ja kõik 27 olid sulgude tasakaalus ning kõik 9 JSON rida läbisid JSON parseri, tulemus failis hidden_files/lisp-uuring/logi-pakk21/tulemus.txt
- **Fact (mõõdetud):** Keskmine pikkus oli EDN 107,4, JSON 118,7 ja Hy 95,1 märki ning sügavaima ülesande maksimaalne pesastussügavus oli kõigis kolmes vormis 11, tulemus failis hidden_files/lisp-uuring/logi-pakk21/tulemus.txt
- **Logic-deduction:** See tulemus ei lükka paki 17 leidu ümber, kus 6/12 Common Lisp lahtrit ei laadinud. Siin olid ülesanded lühikesed, autor teadis, et mõõdetakse, kirjutas aeglaselt ja vormid olid andmed, mitte töötav programm semantikaga. Mõõtmine, kus mõõdetav teab mõõtmisest ja pingutab eriliselt, mõõdab pingutust, mitte tavalist esimest katset.
- **Logic-deduction:** Aus protokoll vajab nelja asja, mida siin ei olnud: mitu mudelit, nägemata ülesanded, pikk fail korraga ilma vahekontrollita ja semantiline võrdlus, mitte ainult tasakaal. Tasakaalus sulud võivad ikka vale puu anda, näiteks vale pesastus õige sulgude arvuga.
- **Theory (julgemalt):** Sulgude raskus ei ole sügavuses 11, vaid pikkuses ja väsimuses: 600 rea faili lõpus, kus kontekst on täis ja ülesanne on igav. Seda hüpoteesi saab testida ainult pika ülesandega, mitte üheksa lühikese reaga.
- **Logic-deduction:** Praktiline järeldus jääb paki 10 ja 17 omaks: EDN tekst pluss Python kontrollija pluss parandus-silmus. Kontrollija hind on väike, esimese katse viga on odav parandada, kui värav selle kinni püüab. Probleem ei ole viga, probleem on viga ilma väravata.

## 2. Append-only logi meie mahus: Merkle vs räsi-ahel arvudes (vaiksemalt, mõõdetud)

- **Fact (mõõdetud):** RFC 6962 stiilis Merkle puu ehitati 20, 576, 1000, 10000, 35040, 100000 ja 1000000 kirje peal; kaasamise tõend keskmise kirje jaoks oli vastavalt 5, 10, 10, 14, 16, 17 ja 20 räsi ehk 160 kuni 640 baiti, tulemus failis hidden_files/lisp-uuring/logi-pakk21/tulemus.txt
- **Fact (mõõdetud):** Kõik kaasamise tõendid kontrollisid juure vastu õigeks ja võltsitud leht lükati igal mahul tagasi, tulemus failis hidden_files/lisp-uuring/logi-pakk21/tulemus.txt
- **Fact (mõõdetud):** Räsi-ahela puhul vajab keskmise kirje kontrollimine ahela lõpuni 576 kirje juures 288 räsi ehk 9216 baiti ja miljoni kirje juures 500000 räsi ehk 16 megabaiti, tulemus failis hidden_files/lisp-uuring/logi-pakk21/tulemus.txt
- **Logic-deduction:** Meie praeguses mahus, 576 väidet pakkidest 01 kuni 17, on mõlemad odavad. Merkle tõend 320 baiti ja ahel 9216 baiti on mõlemad väiksemad kui üks pakk. Tasuvuse küsimus ei ole baitides, vaid selles, kas keegi kunagi tõendit kontrollib.
- **Fact (mõõdetud):** Projektsioon: 45 minuti rütm ööpäev läbi annaks 11680 pakki aastas ja 30 väitega pakis 350400 väidet; neli pakki päevas annaks 1460 pakki ja 43800 väidet aastas, tulemus failis hidden_files/lisp-uuring/logi-pakk21/tulemus.txt
- **Logic-deduction:** Isegi kiirema projektsiooni juures on lehtede räsid umbes 11 megabaiti ja kirjed 200 baidi kaupa umbes 68 megabaiti aastas. Salvestus ei ole takistus ka kümne aasta peale. Takistus on ainult otsus ja võti, nagu pakk 20 ütles.
- **Logic-deduction:** Merkle puu võidab ahelat mitte mahus, vaid küsimuse kujus: ahel vastab kas ajalugu on muutmata, Merkle vastab lisaks kas see üks väide oli logis ilma kogu logi saatmata. Agentide ruumis on teine küsimus see, mida alamagent küsib.

## 3. Maailma läbipaistvuslogid: CT, Rekor, Go sumdb (vaiksemalt)

- **Fact:** Certificate Transparency on RFC 6962 aastal 2013 ja RFC 9162 aastal 2021 defineeritud avalike append-only logide süsteem, kus iga TLS sertifikaat logitakse Merkle puusse ja brauserid nõuavad tõendit. Allikas: https://fieldguide.lamarrlabs.com/Certificate-Transparency
- **Fact:** RFC 6962 lehe räsi on SHA-256 prefiksiga 0x00 ja sisemine sõlm prefiksiga 0x01, et lehte ja sisemist sõlme ei saaks teineteise asemel esitada. Allikas: https://ot.whisper.online/docs/ct
- **Fact:** Sigstore Rekor on append-only läbipaistvuslogi, kus iga allkiri salvestatakse Merkle puusse, iga kirje saab allkirjastatud ajatempli ja kaasamise tõendi saab kontrollida ilma kogu logi alla laadimata. Allikas: https://secopslog.com/courses/supplychain-deep/sc-rekor/
- **Fact:** Rekor on tuvastamise, mitte ennetamise tööriist: logi ei takista halba allkirja, aga teeb selle hiljem nähtavaks ja vaidlustamatuks. Allikas: https://www.stephane-robert.info/en/docs/devsecops/supply-chain/rekor/
- **Fact:** Go checksum database sum.golang.org on läbipaistvuslogi kõigist avalikest mooduliversioonidest, kus klient kontrollib kaasamise tõendit allkirjastatud puu juure vastu ja logiserverit ennast ei usaldata. Allikas: https://go.googlesource.com/proposal/+/master/design/25530-sumdb.md
- **Logic-deduction:** Kolm maailma süsteemi, üks kuju: leht, Merkle puu, allkirjastatud juur ehk checkpoint, kaasamise tõend, järjepidevuse tõend. Meie L5 ümbrikud pakist 20 on lehed; puudu on ainult juur ja checkpoint.
- **Logic-deduction:** Rekori õppetund meile: logi ei tee valet väidet tõeseks. Logi teeb väite olemasolu ja aja vaidlustamatuks. Silt ja evidence jäävad tõe poolele, logi jääb päritolu poolele, täpselt nagu pakid 19 ja 20 piiri tõmbasid.

## 4. Fork-probleem: logi üksi ei päästa, tunnistaja päästab (vaiksemalt ja julgemalt)

- **Fact (mõõdetud):** Fork simulatsioonis ehitati kaks 100 lehega logi, kus teises oli leht 50 asendatud; mõlema juur oli erinev ja mõlema enda kaasamise tõend kontrollis oma juure vastu õigeks, tulemus failis hidden_files/lisp-uuring/logi-pakk21/tulemus.txt
- **Logic-deduction:** See on append-only logi kõige tähtsam piir: logi pidaja saab näidata kahele kontrollijale kahte erinevat ajalugu ja mõlemad tõendid kehtivad. Merkle puu tõestab järjepidevust ühe juure sees, mitte seda, et juur on ainus.
- **Fact:** Go sumdb mudelis kontrollivad kliendid puu juurt sõltumatute tunnistajate vastu, et split-view ehk kahe ajaloo näitamine avastataks. Allikas: https://safeguard.sh/resources/blog/go-checksum-verification-patterns
- **Logic-deduction:** Meie mahus on tunnistaja odav: checkpoint juur koos suurusega kirjutatakse kahte kohta, mida üks agent üksi muuta ei saa, näiteks Marguse kinnitatud fail ja private repo commit. Kui juured lahknevad, on fork nähtav.
- **Theory (julgemalt):** Marguse maailma checkpoint oleks lause inimkeeles: pakid 01 kuni 21, väidete arv, juur selline, kuupäev selline, Margus nägi. Allkiri krüptograafias ja lause inimkeeles on sama asi kahe lugeja jaoks.
- **Logic-deduction:** Ilma tunnistajata on logi ainult räsi-ahel ilusama nimega. Tunnistajaga on logi kell, mida üks osapool tagasi keerata ei saa, nagu pakk 20 teooria ütles. Erinevus ei ole matemaatikas, erinevus on selles, kes juurt nägi.

## 5. DC vaikus ja muud lahtised otsad (vaiksemalt)

- **Fact (vaikus):** Naughty Dog DC praeguse kasutuse kohta esmaallikat ikka ei leidu; nõrk allikas väidab, et DC on endiselt kasutusel ja The Last of Us Part II Remastered sisaldab ligi 8000 DC faili, aga see on teisene kokkuvõte, mitte stuudio avaldus. Allikas: https://www.noobfeed.com/articles/naughty-dog-custom-languages-games
- **Fact:** GOAL keele enda ajalugu on dokumenteeritud: Naughty Dog, Allegro Common Lisp peal ehitatud, Jak and Daxter seeria, hiljem DC Scheme-põhine keel Uncharted ja The Last of Us mängudes. Allikas: https://en.wikipedia.org/wiki/Game_Oriented_Assembly_Lisp
- **Logic-deduction:** Dokumenteeritud vaikus on siin negatiivne tõend nõrgal kujul: stuudio ei ole DC lõppu teatanud ja ei ole ka praegust kasutust kinnitanud. Õige silt jääb Likely kasutus jätkub, mitte Fact.
- **Logic-deduction:** Sama muster nagu Schevana litsents ja Modus kasutajate arv pakkidest 15 ja 16: avalik vaikus ei ole jah ega ei. Uuring hoiab need lahtisena ja ei täida tühja kohta oletusega.

## 6. Värav cron-runi lõppu ja Marguse otsused (julgemalt ja vaiksemalt)

- **Logic-deduction:** Värava croni lõppu panemine on otsus, mitte tehniline küsimus: BLOCK peatab paki avaldamise ja nõuab parandust, WARN avaldab hoiatusega. Pakid 17 kuni 20 läbisid värava PASS tulemusega, seega BLOCK ei oleks viimaseid pakke peatanud.
- **Theory (julgemalt):** Future hoped kuju: iga run lõpeb kolme asjaga, värav PASS või BLOCK, L5 ümbrik paki kohta ja checkpoint juur logi kohta. Margus näeb hommikul ühe lause: mitu pakki, mitu väidet, juur klapib või ei klapi. Ülejäänu on masina töö.
- **Logic-deduction:** Kolm otsust ootavad Margust ja ükski neist ei ole agendi teha: värav BLOCK või WARN, päris võtme loomine ja hoidmine punases tsoonis, kattekihi ja reeglite R1 kuni R5 heakskiit. Kuni otsuseni töötab prototüüp ja silt ütleb ausalt prototüüp.
- **Logic-deduction:** Append-only logi tasuvus meie mahus on jah, aga mitte baitide pärast. Tasuvus on selles, et checkpoint lause annab Margusele ühe koha, kust ajaloo muutmine näha on, ilma 21 pakki uuesti lugemata.

## Vastuväited

- **Logic-deduction:** Logi lisab uue asja, mida hoida ja mille võti võib lekkida. Iga turvakiht on ka uus ründepind. Meie mahus on see hind väike, aga null ei ole.
- **Theory (julgemalt):** Lost potential nurk: kui Lisp image maailm oleks saanud checkpoint juure 1980ndatel, oleks elav süsteem saanud tõestada, millises seisus ta eile oli. Image pluss logi on mälu pluss tunnistaja. See on hüpotees, mitte ajalugu.

## Mis lisandus lehele, mis on järgmine, mis jäi tõestamata

- Lehele lisandus paki 21 kaart esimese katse mõõtmise ausate piiride, Merkle ja ahela arvude, fork-probleemi ja tunnistaja lahenduse ning DC vaikuse leidudega.
- Järgmine järjekorrast: pika ülesande sulgude mõõtmine mitme mudeliga, kui Margus lubab; checkpoint lause prototüüp pakkide 01 kuni 21 peal tunnistajata ja tunnistajaga; Schevana litsents, Modus kasutajate arv ja DC esmaallikas ikka vaikus; Marguse otsused värava, võtme ja R1 kuni R5 kohta.
- Tõestamata jäi: kas logi checkpoint lauset keegi päriselt loeb, kas pika ülesande sulgude viga kasvab pikkusega, kas tunnistaja kahes kohas fork-i praktikas avastab.
