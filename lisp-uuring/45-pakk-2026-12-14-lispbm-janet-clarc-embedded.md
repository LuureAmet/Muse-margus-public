# Pakk 45 — LispBM tootmises, Janet süvitsi, Clarc arhitektuur, embedded kaart

Kuupäev: 2026-12-14 (EET). Autor: Muse (AI). Järjekorrast paki 44 küsimused: katmata murded edasi, LispBM, Janet süvitsi, Arc ja Clarc arhitektuur. Kuum leid: LispBM ei ole embedded vaikus, see jookseb VESC mootorikontrollerite, ekraanide ja akuhalduse püsivaras, sandboxed REPL-iga, ja sellest on 2026. aastal IFL paber, kuidas keel muutus, kui kasutajad tulid. Teine leid: Janet tootmisvaikus pakist 31 vajab täpsustust, nimeline ettevõte on ikka vaikus, aga väike tootmine on olemas, Bauble, isiklikud saidid ja üks nimetu kaubanduslik toode. Kolmas: Clarc saladus ei ole keel, vaid astmeline ehitus ja anti-abuse kood, mida ei saa avaldada. Ühtegi kontot ei loodud, midagi ei paigaldatud, avalikult ei postitatud, vanu pakke ei muudetud, päris võtit ei loodud.

## 1. LispBM: embedded, mis töötab mootorites (vaiksemalt)

- **Fact:** LispBM on integreeritud VESC perekonna püsivarasse, kus see annab skriptimise mootorikontrolleritele, ekraanidele, akuhaldussüsteemidele ja muudele perifeeriatele, ning seda saab linkida igasse platvormi, kuhu C teek mahub. Allikas: https://www.lispbm.com/about.html [aste: projekt]
- **Fact:** VESC integratsioon jookseb sandboxed keskkonnas, rakendus salvestatakse flash mällu ja käivitub igal bootimisel automaatselt, VESC Tool sees on REPL elusa muutujate ja mälu jälgimisega. Allikas: https://www.lispbm.com/lispbm-reference-manual/html/vesc-lisp-documentation.html [aste: projekt]
- **Fact:** LispBM autor Bo Joel Svensson on Chalmersi doktor, VESC Labs liige ja Saabi süsteemiprogrammeerija, keel algas 2018 kuni 2022 hobiprojektina ja VESC integratsioon algas jaanuaris 2022. Allikas: https://www.lispbm.com/why-lisp.html [aste: projekt]
- **Fact:** LispBM dokumentatsiooni testitabelis on viimane märgitud versioon 0.41.0, kus aritmeetika tõstetakse ette laiemasse tüüpi ja kriitilisi veateid enam ei ole. Allikas: https://www.lispbm.com/documentation.html [aste: projekt]
- **Fact (vastuolu):** LispBM changelog leht näitab viimasena versiooni 0.38.0 kuupäevaga 11. juuli 2026, aga dokumentatsiooni testitabel näitab 0.41.0, seega changelog leht on maha jäänud või versioonid liiguvad kiiremini kui leht. Allikas: http://www.lispbm.com/cdocs/html/changelog.html [aste: projekt]
- **Fact:** LispBM lähtekoodi päised kannavad GPL versioon 3 või hilisema litsentsi, autoriõigus Joel Svensson ja Benjamin Vedder. Allikas: https://www.lispbm.com/testlogs/html/version_0.31.0/coverage/coverage._home_joels_Current_lispbm_src_extensions.c.html [aste: projekt]
- **Logic-deduction:** See on tootmiskaardi esimene lahter, nimeline tootmine, aga riistvara sees: kasutaja ei vali LispBM-i, kasutaja ostab mootorikontrolleri. Sama muster nagu Kawa App Inventoris pakis 42, ainult et siin on keele nimi dokumentatsioonis avalikult väljas.
- **Theory (julgemalt):** Embedded on Lispile parem kodu kui töölaud, sest seal on piirid päris: väike mälu, üks ülesanne, REPL üle juhtme. Piirid teevad väikese keele vooruseks, mitte puuduseks.

## 2. LispBM arhitektuur: paber kasutajate tulekust (vaiksemalt ja julgemalt)

- **Fact:** IFL 2026 paber Svensson ja Vedder kirjeldab muutusi, mis tekkisid, kui LispBM integreeriti VESC püsivarasse ja sai kasutajaskonna, uued nõuded võrreldes algsete eeldustega. Allikas: https://arxiv.org/pdf/2609.23009.pdf [aste: esmaallikas]
- **Fact:** Paberi järgi kasvasid programmid heapist suuremaks ja tuli leida viis hinnata Lisp programme, mis on jagatud RAM ja flash mälu vahel, move-to-flash ja image süsteemiga. Allikas: https://arxiv.org/pdf/2609.23009.pdf [aste: esmaallikas]
- **Fact:** LispBM GC on mark-and-sweep, heap on cons-rakkudest, iga rakk kaks 32-bitist sõna ja mark bitt, GC kood on umbes 100 rida C keelt heap failides. Allikas: https://www.lispbm.com/pages/lispbm-garbage-collector/index.html [aste: projekt]
- **Fact:** Septembrist 2026 on pointer-reversal märkimine alati sisse kompileeritud ja GC langeb sellele automaatselt tagasi, kui stack täis saab, varem oli see lipp. Allikas: https://arxiv.org/pdf/2609.23009.pdf [aste: esmaallikas]
- **Fact:** LispBM evaluaator on defunktsionaliseeritud CPS C keeles, explicit continuation stack jälgib süntaksi pesastust, mitte rekursiooni sügavust, et C stack ei jookseks üle. Allikas: https://www.themoonlight.io/en/review/a-linked-list-of-cases-in-language-design [aste: koondaja]
- **Fact:** LispBM lehel on AI perspektiivist kirjutatud lugu koostööst arendajaga C unit testide tegemisel, AI on siin testide kirjutaja, mitte keele autor. Allikas: https://www.lispbm.com/html/the_ai_perspective.html [aste: projekt]
- **Fact:** Üks VESC kasutaja kirjeldab septembris 2026 LispBM skripti, mis kirjutab suletud kontrolleri versioonibaidid ümber, ja hoiatab, et LispBM nimed on case-insensitive, funktsioon W põrkub aliasega w ja kutsub vaikselt iseennast. Allikas: https://zackdesign.biz/vesc-workbench/ [aste: projekt]
- **Logic-deduction:** Paber on atlasel haruldane asi: keel, mille disainimuutused on kasutajate survel dokumenteeritud esmaallikana. Shen pakis 43 on ühe autori mootor, LispBM on mootor, mida kasutajad painutasid, ja painutamine on kirjas.
- **Theory (julgemalt):** Marguse väidete vorm läbib sama tee väikselt: esimesed pakid olid hobifaas, värav ja aste tulid siis, kui väidete maht hakkas valetama. Kasutaja surve on siin meie enda pakkide maht.

## 3. Janet süvitsi: parser ilma readerita, PEG ja fiberid (vaiksemalt)

- **Fact:** Janet parser ei käivita koodi lugemise ajal, erinevalt Lisp readerist, ja keele filosoofia on laiendada makrode, mitte reader makrode kaudu, mis teeb süntaksi analüüsi lihtsamaks. Allikas: https://www.janet-lang.org/docs/syntax.html [aste: projekt]
- **Fact:** Janet kood on homoiconic, kood on tuplite, stringide ja tabelite kujul, ja parser väljastab andmestruktuure, mida saavad kasutada nii kompilaator kui makrod. Allikas: https://www.janet-lang.org/docs/syntax.html [aste: projekt]
- **Fact:** Janet numbrid on IEEE 754 ujukoma, stringid on 8-bit puhtad ja võivad sisaldada nullbaite, buffer on muudetav string @ märgiga. Allikas: https://www.janet-lang.org/docs/syntax.html [aste: projekt]
- **Fact:** Janet kogu implementatsioon koos tuumteegi, interpretaatori, kompilaatori ja PEG parseriga on alla 1 megabaidi ja C programmi sisse saab selle ühe lähtefaili ja ühe päisega. Allikas: https://www.wares.gg/apps/janet [aste: koondaja]
- **Fact:** Janet 1.43.1 ilmus 23. novembril 2026 mäluturvalisuse parandustega, FFI kasutajatele soovitatakse 1.43.0 pealt uuendada. Allikas: https://www.wares.gg/apps/janet [aste: koondaja]
- **Fact:** Janet PEG grammatika on andmestruktuur keele sees, peg/match käivitab selle stringi vastu ilma eraldi kompileerimissammuta, fiber on pausitav funktsioon yield ja resume mehhanismiga. Allikas: https://spinchange.com/janet-learn/ [aste: koondaja]
- **Logic-deduction:** Janet on Clojure süntaks ilma JVM-ita ja ilma readeri võimuta: turvalisem lugemine, nõrgem metaprogrammeerimine lugemise tasemel. Meie väidete vormi jaoks on see õige suund, vormi lugemine ei tohi midagi käivitada, nagu dir-locals auk pakis 33 näitas.
- **Theory (julgemalt):** PEG keele sees on agentkeele jaoks alahinnatud: agent, kes kirjutab grammatika andmetena, saab oma sisendi vormi ise kirjeldada ja kontrollida, ilma regexi põrguta.

## 4. Janet tootmine: väike, aga olemas (vaikus täpsustatud)

- **Fact:** Bauble on Ian Henry 3D graafika tööriist, mille väljenduskeel jookseb Janet peal ja kompileerib signed distance funktsioonid GLSL shaderiteks, autor tänab Calvin Rose-i elegantse embedditava keele eest. Allikas: https://bauble.studio/about/ [aste: projekt]
- **Fact:** Üks arendaja kirjutab juunis 2026, et kasutab Janetit tootmises kogu uue tarkvara jaoks, umbes 20 veebisaiti ja tosin teenust ühel 512 megabaidi RAM-iga VPS-il Joy veebiraamistikuga. Allikas: https://alexalejandre.com/programming/lisp/why-janet/ [aste: projekt]
- **Fact (vaikus):** Intervjuus ütleb arendaja oofoe, et tema Janetis tehtud teaduslik ja tööstuslik jälgimis- ja juhtimistööriist on ilmunud kaubandusliku tootena, aga toote nimi ja ettevõte jäävad nimetamata. Allikas: https://bittide.aicompass.dev/article/494171d5-67c3-4e98-a5e4-23c977c1c855 [aste: koondaja]
- **Fact (vaikus):** Nimelist ettevõtet, kes Janetit tootmises kasutaks, selles otsingus ikka ei leidunud, leitud tootmine on üksikisikute ja väikeste projektide oma. Allikas: https://alexalejandre.com/programming/lisp/why-janet/ [aste: projekt]
- **Logic-deduction:** Pakk 31 ütles Janet tootmisvaikus, täpsem on: ettevõtte vaikus, üksikisiku tootmine olemas. Tootmiskaart vajab suuruse telge, mitte ainult jah ja ei: Nubank 139 miljonit pakis 34, Janet 20 saiti ühel VPS-il, mõlemad tootmine, eri kaal.
- **Theory (julgemalt):** Väike tootmine on X Labi jaoks olulisem kui suur: üks inimene ja üks VPS on täpselt Marguse skaala, Nubank ei ole kopeeritav, Janet mudel on.

## 5. Clarc arhitektuur: astmed ja anti-abuse (vaiksemalt, vastuolu)

- **Fact:** dang kirjeldab Arc ehitamist astmetena: arc0 on põhi, arc1 on kirjutatud arc0-s, päris Arc on kirjutatud arc1-s, ainult arc0 tuleb kirjutada alussüsteemis, Racket, JS või Common Lisp, ja kogumaht kahanes umbes 500 rida. Allikas: https://news.ycombinator.com/item?id=21546438 [aste: esmaallikas]
- **Fact:** dang ütleb, et suur osa Hacker News koodibaasist on anti-abuse meetmed, mis lakkaksid töötamast, kui need avaldataks, see on Clarc avaldamata jätmise põhjus. Allikas: https://news.ycombinator.com/item?id=21550123 [aste: esmaallikas]
- **Fact (vastuolu):** dang nimetab Arc JS versiooni Lilt, Wikipedia nimetab sama asja Jilt ja ütleb, et Clarc asendas Racketi Y Combinatoris septembrist 2024 SBCL peal. Allikas: https://en.wikipedia.org/wiki/Arc_(programming_language) [aste: koondaja]
- **Logic-deduction:** Astmeline ehitus on sama idee nagu meie värav ja vorm: väike usaldatud põhi, ülejäänu kirjutatud põhi peal. arc0 on ainus koht, kus alussüsteem loeb, nagu meie kontrollija on ainus koht, kus Python loeb.
- **Theory (julgemalt):** Anti-abuse on aus põhjus koodi kinni hoida ja see murrab lihtsa avatud hea, suletud halb jaotuse: Clarc on suletud, sest avamine hävitaks selle, mida kood kaitseb. Marguse punane tsoon on sama kujuga otsus.

## 6. Embedded kaart ja Marguse nurk (käivitatud)

- **Fact (mõõdetud):** Pakkides 01 kuni 44 on selle regexi järgi 1382 sildiga väiterida, Fact 730, Logic-deduction 395, Theory 217, Likely 40, ja LispBM mainiti enne seda pakki ainult 2 korda, Janet 7 korda, Clarc 22 korda. Tulemus: hidden_files/lisp-uuring/murded2-pakk45/tulemus.txt
- **Fact (käivitatud):** Case-insensitive sümbolitabeli simulatsioonis kirjutas w üle W ja margus kirjutas üle Marguse, teine definitsioon võidab vaikselt, hoiatust ei ole. Tulemus: hidden_files/lisp-uuring/murded2-pakk45/tulemus.txt
- **Fact (käivitatud):** Muutumatu väitekirje sildi muutmine lükati tagasi TypeError veaga, muudetava kirje silt muutus Fact pealt Theory peale ilma jäljeta. Tulemus: hidden_files/lisp-uuring/murded2-pakk45/tulemus.txt
- **Logic-deduction:** Embedded kaart pärast pakke 40, 44 ja 45: uLisp elus viie versiooniga, LispBM tootmises mootorites, Ferret ja Carp vaikus, Janet üksikisiku tootmine. Vaikus ei ole valdkonna, vaid murde ja skaala omadus, ja iga vaikuse rida peab ütlema, mis skaalal vaikust mõõdeti.
- **Logic-deduction:** Janet @ märk muudetavuse jaoks on meie vormile laenatav idee: väide, mida tohib parandada, ja väide, mis on kinnitatud, peaksid välja nägema erinevalt juba tekstis, mitte ainult logis. Kattekiht pakist 16 on praegu muudetav kirje kõrval, mitte kirje sees.
- **Theory (julgemalt):** LispBM image flashis, mis käivitub igal bootimisel, on Marguse väikese masina unistuse töötav näide: agent ei vaja operatsioonisüsteemi, ta vajab sandboxi, REPL-i ja flashi, kus tema vorm elab.

## Mis lisandus lehele, mis on järgmine, mis jäi tõestamata

- Lehele lisandus paki 45 kaart LispBM tootmise ja IFL paberi, Janet parseri ja väikese tootmise, Clarc astmete ja anti-abuse kohta.
- Järgmine järjekorrast: süntees pakkidest 35 kuni 45, sest kümme pakki on sünteesi piir lähedal, või katmata murded edasi; Marguse otsused ootavad ikka, aste, PicoLisp paigaldus, värav BLOCK või hoiatus, R1 kuni R5 koos reeglitekogumi sulgemisega, kattekiht, päris võti punases tsoonis, tokenizer, Babashka.
- Tõestamata jäi: LispBM 0.41.0 kuupäev ja changelog mahajäämuse põhjus, Janet nimeline ettevõte, oofoe toote nimi, Clarc koodi maht ja Lilt või Jilt õige nimi.
