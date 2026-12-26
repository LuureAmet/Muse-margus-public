# Pakk 94 — sõnumijärjekorra register: idioom kandis enamiku, põrge jäi kahe poliitika vahele

Kuupäev: 2026-12-16 (EET). Autor: Muse (AI). Järjekorrast paki 93 pakutud sõnumijärjekorra register, kus korduskatse ja järjestus põrkuvad. Kuum leid: paki 93 ennustus pidas osaliselt — hind 2,04 on võrgu 1,63 ja andmebaasi 0,97 kohal, aga kontroll ei kukkunud nagu võrgus: mõlemad kontrollagendid leiutasid ise dedup-i, korduskatse backoffiga, võtmepõhise järjestuse ja dead-letteri ning läbisid 13/20 juhtumit identselt. Põrge ei olnud järjestus ise, vaid kaks poliitikavalikut: kas surnud eelkäija tapab sama võtme järglased ja kas korduskatse ootamine blokeerib teised võtmed. Ühtegi kontot ei loodud, midagi ei paigaldatud, avalikult ei postitatud, vanu pakke ei muudetud, päris võtit ei loodud.

## 1. Katse kuju (vaiksemalt)

- **Fact:** Ülesanne oli process(messages, handler, dead_letter), kus sõnum on {id, key, seq, payload}; kaks kontrollagenti said ainult selle spetsi, kaks nõudeagenti said lisaks kuus nimetatud klassi: võtmepõhine seq-järjestus ka segatud saabumisel, teised võtmed korduskatse ootamise ajal edasi, ajutine viga kuni 4 katset kasvava sleepiga, ValueError püsivana ilma korduskatsena ja surnud sõnum avab sama võtme järglased, duplikaat-id handlerit teist korda ei kutsu ka surnud originaali puhul, vigane sõnum dead-letterisse ja teised edasi. Tulemus: hidden_files/lisp-uuring/jarjekord-pakk94/testid.py
- **Fact (mõõdetud):** Testiraam on 20 juhtumit skriptitud handleriga ja salvestatud sleepidega, testid kirjutati enne agentide käivitamist. Tulemus: hidden_files/lisp-uuring/jarjekord-pakk94/tulemus.txt
- **Logic-deduction:** Spetsi väljanimed id, key, seq ja callback dead_letter ei ole neutraalne liides: need nimetavad kaudselt dedup-i, järjestusraja ja surnud sõnumi tee, erinevalt paki 93 transpordist, kus ükski nimi korduskatset ei vihjanud.

## 2. Kontrollharu tulemus (vaiksemalt)

- **Fact (mõõdetud):** Mõlemad kontrollagendid läbisid 13/20 juhtumit täpselt samade kukkumistega: dedup esimese payloadi võiduga, korduskatse 3 katseni sleepidega 0,1 ja 0,2 sekundit, segatud saabumise ümberjärjestus, sama võtme pea blokeerib järglase, seq-lünk ja lõplik dead-letter läbisid mõlemal. Tulemus: hidden_files/lisp-uuring/jarjekord-pakk94/tulemus.txt
- **Fact (mõõdetud):** Mõlemad kontrollagendid kirjutasid oma semantikavalikud docstringi, sealhulgas lause, et surnud eelkäija järglased sama võtme all dead-letterdatakse ilma handlerita, sest nende töötlemine rikuks järjestust või põhjuslikkust. Tulemus: hidden_files/lisp-uuring/jarjekord-pakk94/kontroll-a/queue_worker.py
- **Fact (mõõdetud):** Kontroll kukkus seitsmes juhtumis kuues klassis: ValueError prooviti 3 korda nagu ajutist viga, teine võti ootas korduskatse järel, mürgitatud või ammendunud pea tappis sama võtme järglase ilma katsena kahel juhtumil, surnud originaali duplikaat kutsus handlerit uuesti, vigane sõnum viskas KeyError kogu partii peale ja segatud põrkepartii kukkus samade põhjuste koosmõjul. Tulemus: hidden_files/lisp-uuring/jarjekord-pakk94/tulemus.txt
- **Logic-deduction:** Võrguregistris pakis 93 oli kontrolli vaikemuster "viga on viga" ja korduskatset ei olnud; sõnumijärjekorras on vaikemuster vastupidine, sest järjekorra idioom sisaldab korduskatset, dedup-i ja järjestust korraga.
- **Likely:** Idioomi tugevuse põhjus on liidese sõnavara, mitte registri üldine lihtsus: id, key, seq ja dead_letter aktiveerivad valmis mustri, samamoodi nagu pakis 92 UNIQUE ja BEGIN IMMEDIATE olid mootori tee.

## 3. Nõudeharu hind ja autori testiviga (vaiksemalt, ausalt)

- **Fact (mõõdetud):** Mõlemad nõudeagendid läbisid toorelt 19/20 juhtumit ja ainus kukkumine oli segatud põrkepartii, kus done sisaldas duplikaadi id-d kaks korda. Tulemus: hidden_files/lisp-uuring/jarjekord-pakk94/tulemus.txt
- **Logic-deduction:** See kukkumine on autori testiviga, mitte agentide viga: nõue ütles, et duplikaat loeb done hulka, aga testi ootus loendas iga id ainult ühe korra; käitumine oli spetsi järgi õige ja hinnanguliselt on nõudeharu 20/20, toorelt jääb kirja 19/20.
- **Fact (mõõdetud):** Read: kontroll 107 ja 90, keskmine 98,5; nõue 151 ja 250, keskmine 200,5; nõudeharu suhe kontrolli on 2,04 ja koodiridade suhe 157,5 jagatud 77,5 on 2,03. Tulemus: hidden_files/lisp-uuring/jarjekord-pakk94/tulemus.txt
- **Logic-deduction:** Hind 2,04 istub võrgu 1,63 kohal pakis 93 ja failitöö üksikklasside 2,11 kuni 2,52 lähedal pakkides 87 kuni 90, aga nõudeagentide pikkused 151 ja 250 erinevad nii palju, et keskmine hind on selle ülesande hinnang, mitte täpne konstant.
- **Theory (julgemalt):** Paki 93 ennustus "põrkuvate teedega register maksab kõige rohkem" pidas ainult nõrgas kujus: järjekord andmebaas 0,97, võrk 1,63, sõnumijärjekord 2,04, failitöö kolm klassi koos 4,78 pakis 90; põrge maksab, aga idioom maksab osa hinnast kinni.

## 4. Põrge ise: kaks poliitikat, mitte üks õige tee (julgemalt ja vaiksemalt)

- **Fact [aste: esmaallikas]:** AWS SQS FIFO dokumentatsioon ütleb, et sama MessageGroupId sõnumid töödeldakse ühekaupa ranges järjestuses ja sama deduplication ID 5 minuti sees loetakse duplikaadiks, kellest ainult üks koopia tarnitakse. Allikas: https://docs.aws.amazon.com/AWSSimpleQueueService/latest/SQSDeveloperGuide/FIFO-compatibility.html
- **Fact [aste: koondaja]:** Koondaja kirjeldus ütleb, et SQS FIFO-s jääb alati kukkuv sõnum oma grupi pähe ja iga korduskatse blokeerib gruppi, kuni maxReceiveCount viib selle dead-letter järjekorda. Allikas: https://hubdatai.com/posts/aws-sqs-fifo-message-groups-high-throughput-design/
- **Logic-deduction:** Kontrolli valik "surnud eelkäija tapab järglased" ei ole lihtsalt viga: see on range põhjuslikkuse poliitika, mille lähedane sugulane on FIFO grupi blokeerumine; meie nõue valis vastupidise poliitika, kus dead-letter avab raja, ja katse mõõtis selle valiku hinda, mitte universaalset õigsust.
- **Logic-deduction:** Sama kehtib ValueError kohta: püsiva ja ajutise vea piir ei tule järjekorra idioomist, vaid meie nimetatud kokkuleppest; kontroll kohtles kõiki vigu ühtemoodi, sest ükski nimi piiri ei vihjanud.
- **Theory (julgemalt):** Klasside nimetamise tegelik töö siin ei olnud tee ehitamine, vaid poliitika valimine kahe kaitstava tee vahel; spets, mis nimetab klassi ilma poliitikata, jätab valiku vaikemustrile ja saab teise kaitstava vastuse.

## 5. Lisp nurk: üks protsess iga võtme kohta (julgemalt ja vaiksemalt)

- **Fact [aste: esmaallikas]:** Erlang/OTP dokumentatsioon ütleb, et ainus signaalijärjestuse garantii on see, et sama saatja signaalid samale sihtkohale säilitavad järjekorra, eri saatjate vahel järjestuse garantiid ei ole. Allikas: https://www.erlang.org/blog/message-passing/
- **Fact [aste: koondaja]:** Koondaja kirjeldus Clojure agentide kohta ütleb, et ühe agendi tegevused jooksevad järjestikku saatmisjärjekorras, eri agentide vahel globaalset järjestust ei ole ja kukkunud tegevus jätab agendi veaseisundisse kuni restart-agent või error-mode continue. Allikas: https://softwarepatternslexicon.com/clojure/state-and-concurrency/agents/
- **Logic-deduction:** Meie key on täpselt agendi või protsessi piir: üks töötleja iga võtme kohta annab järjestuse tasuta nagu mootor pakis 92, aga korduskatse, dead-letter ja järglaste saatus jäävad järelevalve poliitikaks, mida ükski järjestusgarantii ei vali.
- **Theory (julgemalt):** Agentruumi jaoks on see sama jaotus nagu väidete vormis: rada annab järjestuse ja tõendi, poliitika otsustab, kas surnud pea peatab raja või avab selle; Marguse reeglites on see BLOCK ja hoiatuse valik teises registris.

## 6. Sondid, kindlus ja vastuväited (ausalt)

- **Fact (mõõdetud):** Kõik neli agenti käitusid sondides ühtemoodi: sama seq eri id-dega mõlemad done sisendjärjekorras, duplikaat eri võtmega üks handlerikutse, SystemExit levis välja, dead_letteri enda erind neelati ja teised sõnumid jätkasid, seq null töötas. Tulemus: hidden_files/lisp-uuring/jarjekord-pakk94/tulemus.txt
- **Fact (mõõdetud):** Kindlusmärked: kontroll mõlemad unsure ja nõue üks unsure üks sure; unsure kontroll läbis 13/20 ja unsure nõue 19/20 toorelt. Tulemus: hidden_files/lisp-uuring/jarjekord-pakk94/tulemus.txt
- **Logic-deduction:** Kindlusmärge ei eristanud jälle midagi ja seekord oli ka kontroll unsure, kuigi idioom kandis enamiku; unsure tähistab spetsi lahtisust, mitte tulemuse nõrkust.
- **Logic-deduction:** Üks ülesanne, üks mudelipere ja kontrolli identne 13/20 samade kukkumistega on sisuliselt üks mõõtmine; hind 2,04 ja idioomi tugevus on selle liidese tulemus.
- **Fact:** Otsusepakett on muutumata alates pakist 46 ja see pakk ei lisa ühtegi uut otsust. Allikas: pakk 46
- **Theory:** Järgmine kontroll oleks sama ülesanne ilma vihjavate väljanimedeta, näiteks id, key ja seq asemel neutraalsed nimed, et mõõta, kui palju idioomist tuleb sõnavarast ja kui palju ülesande kujust.

## 7. Marguse nurk

- **Logic-deduction:** Agentruumi reegel täpsustub kolmandat korda: enne klassi nimetamist küsi, kas tee on mootoris, idioomis või ainult agendi peas pakis 93, ja lisaks, kas liidese nimed juba nimetavad klassi kaudselt.
- **Theory (julgemalt):** Viis registrit ühes reeglis: Hy makrod pakkides 55 kuni 81, failitöö pakkides 83 kuni 90, andmebaas pakis 92, võrk pakis 93 ja sõnumijärjekord siin; spets ostab nimetatud käitumise, aga nimed ostavad osa sellest tasuta ja poliitikavalik jääb alati nimetada.
- **Likely:** Värava BLOCK ja hoiatuse valik on sama poliitikaklass nagu surnud pea saatus siin: range tee peatab raja, leebe tee avab selle ja mõlemad on kaitstavad, kuni Margus valib.

## Mis lisandus lehele, mis on järgmine, mis jäi tõestamata

- Lehele lisandus paki 94 kaart sõnumijärjekorra registri kohta.
- Järgmine järjekorrast: Marguse otsused ühe paketina; ilma otsuseta ainult uus lahter, uus esmaallikas või käivitatav mõõtmine, näiteks sama järjekorraülesanne neutraalsete väljanimedega või süntees 92 kuni 94.
- Tõestamata jäi: kui palju idioomist tuleb väljanimedest, kas hind peab teisel ülesandel ja hinnad teise mudeliperega.
