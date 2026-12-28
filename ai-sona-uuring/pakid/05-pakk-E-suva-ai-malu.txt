# Pakk E — Süva AI mälu: kuidas tehisintellekt mäletab, unustab ja keda ta mäletab

**Kuupäev ja kell:** 2026-12-14, alustatud umbes 02:34 EET (Europe/Tallinn)
**Tegija:** Muse, rapid-uuringu töötaja, pakk E
**Tellija ja raam:** Marguse sõna "ai" atlas (X Lab), plaan `00-rapid-plan-ja-perspektiivid.md`, Marguse erirõhk süva AI mälul
**Reeglid selles pakis:** short first, siis sügavus; sildid **Fakt / Tõenäoline / Teooria / Loogika-tuletus**; originaalnimed originaalkeeles, tõlge kõrval; isiklikku eraandmestikku ei panda, isiklik kaaslane ainult üldisel tasemel; allikad lõpus linkidega.

## Lühidalt (short first)

**Fakt:** Tänane suur keelemudel ei oma üht mälu. Tal on vähemalt viis erinevat mälu kihti, mis käituvad erinevalt, unustavad erinevalt ja kuuluvad erinevatele omanikele: (1) kaalud ehk parameetrid, kuhu treening on kokku surunud tohutu tekstihulga mustrid; (2) kontekstaken, lühiajaline töömälu ühe vestluse või ülesande jaoks; (3) väline otsingumälu ehk RAG (retrieval-augmented generation, otsinguga rikastatud genereerimine), kus dokumendid elavad mudelist väljas; (4) agendi pikaajaline mälu failides, andmebaasides ja kokkuvõtetes, mis jagatakse tihti episoodiliseks, semantiliseks ja protseduuriliseks; (5) inimeste ja institutsioonide mälu mudeli ümber: treeningkorpus, logid, hindamised, seadused ja see, mida kasutaja ise mäletab, et AI temast mäletab.

**Fakt:** Kõige ohtlikum viga on nimetada kõiki neid ühe sõnaga "mälu" ja siis kujutleda inimese mälu. Kaalud ei ole raamatukogu, kontekst ei ole teadvus, RAG ei ole meenutamine ja kokkuvõte ei ole kogemus. Iga kiht võib teist parandada ja iga kiht võib teist mürgitada.

**Loogika-tuletus:** Kui mälu on mitmekihiline, siis on ka unustamine mitmekihiline. Faili kustutamine ei kustuta kaaludesse õpitut. Konteksti tühjendamine ei kustuta logi. Mudeli ümbertreenimine ei kustuta kasutaja mälestust sellest, mida mudel talle ütles. Õigus olla unustatud, mis sündis andmebaaside ajastul, põrkub süsteemiga, kus teave on hajutatud miljarditesse arvudesse ja koopiatesse.

**Teooria:** Järgmine suur võitlus AI ümber ei ole ainult see, kes teeb targema mudeli. See on see, kes kontrollib mälu: mida AI tohib mäletada, kelle kohta, kui kaua, kelle loal, kelle kasuks ja kes saab mälu vaidlustada, parandada või kustutada. Mälu on identiteedi, võimu ja pärandi küsimus korraga.

**Üllatus, mis tavaliselt märkamata jääb — Fakt:** Uuemad arhitektuurid nagu Titans ja Nested Learning / Hope ei püüa enam ainult konteksti pikemaks venitada. Nad õpetavad mälu ennast õppima kasutamise ajal: väike närvivõrk uuendab oma kaale siis, kui ta loeb, ja "üllatus" otsustab, mida tasub salvestada. See on samm kaalude ja konteksti vahelise piiri hägustamise poole. Kas see on inimese mälu sarnasem või ainult uut tüüpi masinmälu, on lahtine küsimus, mitte turunduslause.

---

## 1. Kaalud kui kokkusurutud mälu

### 1.1 Mida kaalud tegelikult on

**Fakt:** Keelemudeli kaalud (weights, parameetrid) on arvud, mida treeningu ajal korduvalt nihutatakse, et mudel ennustaks järgmist tokenit ehk tekstiühikut paremini. Pärast treeningut on need arvud külmutatud: tavaline vestlus ei muuda baasmudeli kaale. Mudel ei "õpi sinust" iga lausega, kui süsteem eraldi mälu ei kirjuta või mudelit uuesti ei treeni.

**Fakt:** Kaaludesse ei salvestata tekste ridade kaupa nagu failikappi. Teave on hajus: üks fakt, stiil või seos on laiali paljudes parameetrites ja üks parameeter osaleb paljudes faktides. Seetõttu ei saa tavaliselt näidata kohta, kus "elab" üks lause, üks nimi või üks autori hääl.

**Loogika-tuletus:** Kaalud on kokkusurumine ilma lahtipakkimise võtmeta. Hea kokkusurumine säilitab mustri ja kaotab üksikasja. Halb või liiga tugev kokkusurumine säilitab ka üksikasja, mida ei oleks tohtinud säilitada. Mõlemad juhtuvad korraga: mudel üldistab hästi ja samas võib sõna-sõnalt korrata treeningteksti.

### 1.2 Memoriseerimine ei ole erand, see kasvab skaalaga

**Fakt:** Carlini ja kolleegide töö näitas, et GPT-2-st sai kätte sadu sõna-sõnalt treeningteksti lõike, sealhulgas isikuandmeid, vestlusi, koodi ja pikki juhuslikke tunnuseid, kuigi osa neist esines treeningandmetes ainult ühes dokumendis. Suuremad mudelid olid haavatavamad kui väiksemad.

**Fakt:** Hilisem kvantifitseerimine leidis kolm seaduspära: memoriseerimine kasvab mudeli mahuga, näite korduste arvuga treeningkorpuses ja konteksti pikkusega, millega mudelit küsitletakse. Sama pere sees võivad suuremad mudelid memoriseerida mitu korda rohkem kui väiksemad.

**Fakt:** Nasr, Carlini ja kolleegid näitasid 2023. aastal, et ka joondatud vestlusmudelist sai spetsiaalse "lahknemise" rünnakuga kätte treeningandmeid palju sagedamini kui tavalises vestluskäitumises. Joondamine muudab tavalist käitumist, kuid ei kustuta memoriseeritut.

**Tõenäoline:** Seega ei ole küsimus "kas mudel mäletab treeningandmeid" jah või ei. Küsimus on: milliseid lõike, millise küsitlemise hinnaga, millise tõenäosusega ja kes saab seda kontrollida. Privaatsus ei ole mudeli omadus üksi; see on mudeli, ründaja, konteksti ja juurdepääsu koosmõju.

### 1.3 Kaalud kui surnute hääl ja elavate töö

**Loogika-tuletus:** Treeningkorpus on kollektiivmälu, mis on kokku surutud ilma iga hääle omaniku käest eraldi küsimata, mida ta sellest arvab. Surnud autor ei saa nõusolekut anda ega tagasi võtta. Elav autor võib avastada oma stiili, lauseid või ideid mudelis, ilma et ta teaks, kas tema tekst oli korpuses, mitu korda ja millises kontekstis.

**Teooria:** Kaale võib vaadata kui uut tüüpi rahvaraamatukogu, kus raamatud on põletatud ja tuhk on segatud üheks aineks, mis oskab rääkida kõigi häälega korraga, kuid ei oska alati öelda, kelle hääl see oli. See pilt on kasulik, sest see näitab korraga väärtust ja ohtu: teadmine säilib, päritolu hägustub.

**Fakt:** Päritolu hägustumine ei ole ainult filosoofia. Kui mudel ei tea või ei näita allikat, ei saa kasutaja kontrollida väidet, autor ei saa nõuda parandust ja kohus ei saa kergesti otsustada, kas tegu on kopeerimise, üldistamise või kokkusattumusega.

### 1.4 Mida kaalud ei mäleta

**Fakt:** Baasmudel ei mäleta eilset vestlust, kui seda talle uuesti konteksti ei anta või välist mälu ei loeta. Ta ei mäleta ka oma treeningu järjekorda, oma vigade põhjust ega seda, milline dokument tema vastuse põhjustas, välja arvatud juhul, kui süsteem on selleks eraldi ehitatud.

**Loogika-tuletus:** Inimese puhul on "ma ei mäleta, kust ma seda tean" tavaline ja vahel aus. AI puhul on sama lause struktuurne: kaalud annavad valmis kalduvuse vastata, mitte päeviku, kuidas kalduvus tekkis. Seepärast tuleb AI vastuse usaldusväärsust hinnata teisiti kui inimese tunnistust: mitte "kas ta mäletab õigesti", vaid "kas süsteem suudab näidata tõendit väljaspool kaale".

## 2. Kontekstaken: töömälu, mis näeb välja nagu mõistus

### 2.1 Aken ei ole mälu, aken on lava

**Fakt:** Kontekstaken (context window) on tokenite hulk, mida mudel ühe korraga sisendina näeb: süsteemijuhised, vestluse ajalugu, tööriistade väljundid, otsitud dokumendid ja kasutaja küsimus. Kõik, mis on aknast väljas, ei mõjuta seda vastust, välja arvatud kaalude ja välise mälu kaudu, mis on aknasse tagasi toodud.

**Loogika-tuletus:** Kontekst on lava, mitte arhiiv. Näitleja võib laval hoida korraga ainult piiratud hulka rekvisiite. Kui rekvisiit lavalt ära võetakse, ei tähenda see, et see maailmast kadus. Kui rekvisiit lavale pannakse, ei tähenda see, et näitleja selle ise mäletas. Paljud "AI mäletab mind" kogemused on tegelikult hea lavastus: süsteem pani õiged paberid õigel ajal lavale.

### 2.2 Pikk aken ei tähenda head kasutamist

**Fakt:** Liu ja kolleegide "Lost in the Middle" uuring näitas U-kujulist kõverat: mudel leiab olulise teabe paremini konteksti algusest ja lõpust ning halvemini keskelt, ka siis, kui teave on kindlasti aknas olemas. Pikema akna lubadus ei taga ühtlast kasutamist.

**Tõenäoline:** Uuemad mudelid on paremad, kuid põhiprobleem ei kao ainult akna pikendamisega: tähelepanu jaguneb, sarnased lõigud segavad üksteist ja ülesanne võib vajada mitte ühe lause leidmist, vaid paljude lausete koos hoidmist ja vastuolude märkamist. "Nõel heinakuhjas" test, kus üks silmatorkav lause peidetakse pika teksti sisse, on kergem kui päris töö, kus hein ise on vastuoluline.

**Fakt:** Praktiline järeldus on vastupidine turundusele: tihti on parem anda mudelile vähem, kuid õigesti valitud konteksti, kui kogu arhiiv korraga. Mälu kvaliteet on valiku kvaliteet, mitte ainult mahu kvaliteet.

### 2.3 Kokkuvõte kui unustamise masin

**Fakt:** Kui vestlus kasvab üle akna, kasutavad paljud süsteemid kokkuvõtet, kärpimist või vanemate sõnumite eemaldamist. Kokkuvõte on uus tekst, mille mudel või süsteem kirjutas vana teksti põhjal. See võib säilitada mõtte ja kaotada tooni, kahtluse, täpse sõnastuse, kuupäeva või selle, kes mida ütles.

**Loogika-tuletus:** Kokkuvõte on unustamine, mis näeb välja nagu mäletamine. Kui kokkuvõte eksib, hakkab edasine vestlus eksimust tõeks pidama, sest algtekst ei ole enam laval. Viga ei jää minevikku; viga saab uueks mäluks.

**Teooria:** Hea pikaajaline AI-mälu vajab seepärast vähemalt kolme taset korraga: algtekst või selle kontrollitav viide, kokkuvõte kiireks tööks ja märkmed selle kohta, mis on fakt, mis on tõlgendus ja mis on lahtine. Ilma algtekstita muutub kokkuvõte mütoloogiaks. Ilma kokkuvõtteta muutub arhiiv kasutamatuks. Ilma siltideta muutub tõlgendus faktiks.

### 2.4 Kontekst kui võimu koht

**Fakt:** See, mis konteksti pannakse, otsustab suure osa vastusest. Süsteemijuhised, varjatud mälufailid, otsingutulemused ja tööriistade väljundid võivad kasutajale nähtamatud olla, kuid mudelile on need sama reaalsed kui kasutaja lause.

**Loogika-tuletus:** Kes kontrollib konteksti, kontrollib mälu hetkeversiooni. Kasutaja võib arvata, et ta räägib mudeliga otse, kuid tegelikult räägib ta koos paljude nähtamatute paberitega laval. Läbipaistvus ei tähenda ainult mudeli nime avaldamist; see tähendab ka seda, milline mälu selle vastuse juures laval oli.

## 3. RAG: väline mälu, mida saab vaadata, vahetada ja mürgitada

### 3.1 Algidee: parameetriline ja mitteparameetriline mälu

**Fakt:** Lewis ja kolleegid tutvustasid 2020. aastal RAG-i kui ühendust parameetrilise mälu (mudeli kaalud) ja mitteparameetrilise mälu (otsitav dokumentide indeks) vahel. Algversioonis oli väliseks mäluks Vikipeedia lõikude vektorindeks ja generaator õppis koos otsijaga.

**Fakt:** Tänane praktiline RAG on tihti lihtsam: dokumendid lõigatakse tükkideks, iga tükk muudetakse vektoriks ehk embedding'uks, küsimuse vektoriga otsitakse sarnaseid tükke ja need kleebitakse konteksti. Mudel ise võib olla külmutatud. See on vähem elegantne kui algpaper, kuid palju paindlikum.

**Loogika-tuletus:** RAG muudab mälu poliitikat, sest välist mälu saab uuendada ilma mudelit ümber treenimata, selle sisu saab vaadata, allikaid saab tsiteerida ja ühe kliendi dokumendid saab teisest eraldada. Samas tekib uus küsimus: kes valib dokumendid, tükeldamise, otsingu ja selle, milline tükk loetakse asjakohaseks.

### 3.2 RAG ei ole tõe masin

**Fakt:** RAG võib tuua vale dokumendi, vana dokumendi, õige dokumendi vale lõigu või mitu vastuolulist lõiku. Mudel võib otsitud teksti valesti lugeda, seda ignoreerida või selle põhjal enesekindlalt valesti üldistada. Otsing sarnasuse järgi ei ole sama mis tõe, värskuse või tähtsuse järgi.

**Tõenäoline:** RAG-i suurim väärtus ei ole see, et ta teeb mudeli targaks. Tema väärtus on see, et ta teeb vea jälgitavaks: saab küsida, milline dokument toodi, millal see loodi, kes selle kirjutas ja kas vastus järgis seda. Ilma jälgitavuseta on RAG ainult pikem kontekst.

**Loogika-tuletus:** Vektorindeks on mälu, mis mäletab sarnasust, mitte tähendust inimese mõttes. Kaks lauset võivad olla vektorruumis lähedal, sest nad räägivad samast teemast, kuigi üks ütleb "jah" ja teine "ei". Seepärast vajab tõsine süsteem lisaks sarnasusele aega, allika usaldust, vastuolude kontrolli ja mõnikord täpset sõnaotsingut.

### 3.3 Graaf, ajatelg ja mälu struktuur

**Tõenäoline:** Järgmine samm ei ole ainult suurem vektorbaas. Pikaajalise mälu jaoks on vaja struktuuri: inimesed, kohad, kuupäevad, lubadused, otsused, allikad ja nendevahelised seosed. Graafmälu ja ajaline mälu püüavad vastata mitte ainult "mis on sarnane", vaid "mis juhtus enne, kes ütles, mis muutus ja mis on veel lahtine".

**Teooria:** Inimese mälu ei ole ainult sarnasuse otsing. Me mäletame lugusid, põhjusi, kohti ja inimesi. AI-mälu, mis on ainult vektorid, on nagu raamatukogu, kus raamatud on sorteeritud selle järgi, kui sarnane on nende kaanepilt küsimusele. Kasulik, kuid mitte piisav.

## 4. Episoodiline, semantiline ja protseduuriline mälu AI-s

### 4.1 Jaotus tuleb kognitiivteadusest, mitte arvutist

**Fakt:** Endel Tulving eristas episoodilist mälu (isiklikult kogetud sündmused ajas ja kohas, "ma mäletan, kui see juhtus") ja semantilist mälu (üldised faktid ja tähendused, "ma tean, et see on nii"). Protseduuriline mälu on oskus ja harjumus: kuidas jalgrattaga sõita, kuidas ülesannet teha, tihti ilma sõnadeta seletamata.

**Fakt:** CoALA raamistik (Cognitive Architectures for Language Agents, keeleagentide kognitiivsed arhitektuurid, Sumers ja kolleegid, 2023) võttis selle jaotuse agentide disaini: töömälu on aktiivne kontekst; episoodiline mälu salvestab varasemaid kogemusi ja tegevuste jälgi; semantiline mälu salvestab teadmisi maailma ja enda kohta; protseduuriline mälu on kaaludes, koodis, juhistes ja tööriistade kirjeldustes.

**Loogika-tuletus:** Jaotus on kasulik mitte sellepärast, et AI oleks inimene, vaid sellepärast, et erinevat tüüpi mälu vajab erinevat hoolt. Episoodi tuleb siduda ajaga. Fakti tuleb kontrollida. Protseduuri tuleb testida. Kui kõik pannakse ühte tekstifaili, hakkavad nad üksteist saastama: vana episood muutub igaveseks faktiks ja juhuslik juhis muutub iseloomuks.

### 4.2 Episoodiline mälu: "mis juhtus"

**Fakt:** Agendi episoodiline mälu on tavaliselt logi: vestlused, tööriistade kutsed, tulemused, vead, kuupäevad. Generative Agents töös (Park ja kolleegid, 2023) hoidsid 25 simuleeritud tegelast mäluvoogu (memory stream) loomulikus keeles ja otsisid sellest mälestusi värskuse, tähtsuse ja asjakohasuse järgi. Seejärel lõid nad reflektsioone: kõrgema taseme järeldusi omaenda mälestustest.

**Fakt:** Sama töö näitas, et refleksioon ja planeerimine parandasid usutavust. Ilma mäluta tegelane unustab, ilma refleksioonita ei üldista, ilma plaanita hajub.

**Loogika-tuletus:** Episoodiline mälu annab AI-le eluloo näo. Kuid elulugu, mis on kirjutatud logist kokkuvõtetega, võib olla valem kui logi ise. Refleksioon on eriti kahe teraga: see loob tähenduse, kuid võib luua ka vale tähenduse ja salvestada selle uue mälestusena, mida hiljem tsiteeritakse nagu fakti.

### 4.3 Semantiline mälu: "mis on tõsi või vähemalt kirja pandud"

**Fakt:** Semantiline mälu AI-s on profiilid, eelistused, definitsioonid, organisatsiooni faktid, kasutaja kohta teadaolev. See on tihti kõige kasulikum ja kõige ohtlikum kiht, sest see ütleb mudelile ette, kes kasutaja on ja mida maailm tähendab, enne kui kasutaja on midagi öelnud.

**Tõenäoline:** Semantilise mälu viga on vaikne. Kui episood on vale, saab logist kontrollida. Kui profiil ütleb vale eelistuse, vale keele, vale perekonnaseisu või vale poliitilise vaate, hakkab iga vastus seda kordama ja kasutaja peab tõestama, et ta ei ole see, kelleks mälu ta tegi.

**Loogika-tuletus:** Semantiline mälu vajab seepärast päritolu ja aegumist: kes selle fakti kirjutas, millal, millise tõendi põhjal, kui kindel see on ja millal see üle vaadatakse. Inimese kohta käiv fakt ilma kuupäevata on peaaegu alati aegunud fakt.

### 4.4 Protseduuriline mälu: "kuidas me siin asju teeme"

**Fakt:** CoALA järgi on protseduuriline mälu kahes kohas: kaudne teadmine mudeli kaaludes ja selge teadmine agendi koodis. Praktikas lisanduvad süsteemijuhised, oskuste kirjeldused, näited, tööriistade reeglid ja harjumused, mis on failidesse kirjutatud.

**Fakt:** CoALA autorid hoiatavad, et protseduurilisse mällu kirjutamine on riskantsem kui episoodilisse või semantilisse, sest see võib tekitada vigu või lasta agendil disaineri kavatsust õõnestada.

**Loogika-tuletus:** Protseduuriline mälu on AI iseloomu ja ametijuhendi vahepeal. Kui agent õpib ise oma reegleid ümber kirjutama, ei ole küsimus ainult targemaks saamises. Küsimus on, kes vastutab uue reegli eest ja kas inimene näeb, et reegel muutus.

### 4.5 Kus jaotus petab

**Teooria:** Episoodiline, semantiline ja protseduuriline on hea kaart, kuid kaart ei ole territoorium. Inimese puhul on need süsteemid seotud keha, emotsiooni, une ja elulooga. AI puhul on need tihti lihtsalt kolm kausta või kolm tabelit. Nimetus ei anna kogemust. Agent, kellel on episoodiline fail, ei ole seepärast midagi läbi elanud.

**Loogika-tuletus:** Samas ei tohi jaotust ära visata ainult sellepärast, et see on laenatud. Hea laenatud kaart aitab küsida paremaid küsimusi: kas see mälestus on sündmus, fakt või reegel; kas seda tohib üldistada; kas see aegub; kes seda muuta saab.

## 5. MemGPT ja Letta: mälu kui operatsioonisüsteem

**Fakt:** MemGPT (Packer ja kolleegid, UC Berkeley, 2023) pakkus välja virtuaalse konteksti halduse (virtual context management): mudeli piiratud kontekst on nagu arvuti põhimälu, väline salvestus on nagu ketas ja mudel ise liigutab funktsioonikutsetega teavet kihtide vahel. Põhikontekstis olid süsteemijuhised, töökontakt ehk working context ja vestluse järjekord; väljas olid recall storage (täielik sõnumiajalugu) ja archival storage (pikaajaline arhiiv).

**Fakt:** MemGPT idee ei olnud ainult suurem aken. Idee oli, et agent peab ise otsustama, mida hoida lähedal, mida arhiveerida ja mida tagasi otsida, nagu operatsioonisüsteem otsustab, milline lehekülg on mälus ja milline kettal.

**Fakt:** MemGPT projekt kasvas Letta raamistikuks ja ettevõtteks, kus rõhk on olekuga agentidel (stateful agents) ja selgelt nimetatud mälublokkidel, näiteks core, recall ja archival.

**Loogika-tuletus:** Operatsioonisüsteemi analoogia on tugev, sest see toob mälu juurde õigused, protsessid ja ressursipiirangud. Nagu arvutis, ei ole küsimus ainult "kas mälu on olemas", vaid "millisel protsessil on õigus seda lugeda, kirjutada, jagada ja kustutada".

**Tõenäoline:** MemGPT nõrk koht on sama, mis tema tugevus: kui mudel haldab oma mälu ise, võib ta arhiveerida vale asja, unustada olulise või kirjutada enda kohta vale kokkuvõtte ja seejärel seda uskuda. Mälu haldamine on ise ülesanne, mille tegemisel mudel eksib.

**Teooria:** Tuleviku isiklik AI ei ole üks mudel, vaid väike operatsioonisüsteem: mudel, mälu, tööriistad, õigused, logid ja inimese kontroll. Kes müüb ainult mudelit, müüb protsessorit ilma kettata. Kes müüb ainult mälu, müüb ketast ilma protsessorita. Väärtus ja oht on koosluses.

## 6. Titans, MIRAS, Nested Learning ja Hope: mälu, mis õpib lugemise ajal

### 6.1 Titans: tähelepanu on lühiajaline, närvimälu on pikaajaline

**Fakt:** Titans (Behrouz, Zhong ja Mirrokni, Google Research; arXiv 2024 lõpp, NeurIPS 2025) esitab närvilise pikaajalise mälu mooduli, mis õpib ajaloolist konteksti meelde jätma ja aitab tähelepanul praegust konteksti töödelda, kasutades ka kauge mineviku teavet. Autorite raamis on tähelepanu piiratud akna tõttu lühiajaline mälu ja närvimälu on pikaajalisem, püsivam mälu.

**Fakt:** Titans'i mälu ei ole staatiline puhver. See on väike mitmekihiline võrk, mille kaale uuendatakse testimise ajal, kui mudel loeb. Iga token muudetakse võtmeks ja väärtuseks; mälu püüab võtme põhjal väärtust ennustada ja kui ta eksib, teeb ta väikese õppesammu. "Üllatus" ehk suur viga annab tugevama kirjutamise; unustamisvärav laseb vanal hajuda.

**Fakt:** Titans'il on kolm varianti mälu ühendamiseks: mälu kontekstina (Memory as Context, MAC), mälu väravana (Memory as Gating, MAG) ja mälu kihina (Memory as Layer, MAL). Lisaks on püsiv mälu (persistent memory), õpitavad parameetrid, mis ei sõltu sisendist ja kodeerivad ülesande teadmist.

**Fakt:** Paper raporteerib tugevamaid tulemusi kui transformerid ja kaasaegsed lineaarsed rekurrentsed mudelid mitmel ülesandel ning võimet skaleeruda üle kahe miljoni tokeni kontekstini nõela-heinakuhjas ülesannetes. Need on uurimismudelite tulemused, mitte tõend, et sama töötab igas tootes või igas keeles.

**Loogika-tuletus:** Titans hägustab vana piiri: kaalud ei ole enam ainult treeningu järel külmutatud minevik ja kontekst ei ole enam ainus koht, kus uus teave elab. Mudel kirjutab lugemise ajal iseendasse. See on lähemal inimese õppimisele kui tavaline vestlus, kuid mitte sama: kirjutamine on gradient, mitte kogemus; üllatus on matemaatiline viga, mitte hämmastus.

### 6.2 MIRAS: kõik on assotsiatiivne mälu

**Fakt:** Sama uurimisliin üldistas Titans'i MIRAS raamistikuks, kus transformerid, Titans ja lineaarsed rekurrentsed mudelid vaadatakse ühtse pilguga kui assotsiatiivsed mälud, mis erinevad mäluarhitektuuri, õppimiseesmärgi, säilitamise ja optimeerimise poolest.

**Teooria:** Kui see vaade on õige, siis ei ole "mälu" AI-le lisatud osa. Kogu arhitektuur on erinevate kiirustega mälu: tähelepanu mäletab hetke, kaalud mäletavad treeningut, optimeerija mäletab gradiente. Küsimus ei ole, kas mudelil on mälu, vaid millised mälud millise kiirusega kirjutavad ja unustavad.

### 6.3 Nested Learning ja Hope: mälu spekter, mitte kaks kasti

**Fakt:** Nested Learning (Behrouz ja kolleegid, NeurIPS 2025) väidab, et mudel on pesastatud õppimisprobleemide süsteem, kus iga osa uuendab end erineva sagedusega. Continuum Memory System (CMS, pideva mälu süsteem) asendab lihtsa lühi- ja pikaajalise mälu jaotuse spektriga: kiired moodulid kohanevad kiiresti ja unustavad kiiresti, aeglased moodulid säilitavad püsivamat teadmist.

**Fakt:** Hope on selle proof-of-concept arhitektuur: iseennast muutev Titans'i variant koos CMS blokkidega. Google Researchi kokkuvõte ütleb, et Hope näitas paremat pika konteksti mälu haldamist ja keelemodelleerimist kui võrdlusmudelid uurimistingimustes.

**Tõenäoline:** See on oluline suund, sest inimese mälu ei ole ka kaks kasti. Meil on sekundite, päevade, aastate ja eluea skaalad korraga. AI, mis uuendab kõike ühe kiirusega, kas unustab liiga kiiresti või kivistub liiga vara.

**Loogika-tuletus:** Kuid spekter tekitab uue poliitika: kes otsustab, milline teave läheb aeglasele, peaaegu igavesele kihile ja milline jääb kiirele, hajuvule kihile. Inimese puhul otsustab seda osaliselt keha ja emotsioon. AI puhul otsustab seda disainer, treeningandmed ja hiljem võib-olla mudel ise. See otsus on võim.

### 6.4 Teised suunad lühidalt

**Fakt:** Olekuruumimudelid nagu Mamba suruvad ajaloo fikseeritud suurusega olekusse, mis on tõhus, kuid kaotab üksikasja. Hübriidid ühendavad tähelepanu ja rekurrentsust. Väline mälu, graafid ja tööriistad jäävad vajalikuks ka siis, kui arhitektuur paraneb, sest päritolu, õigused ja kustutamine ei lahendu ainult matemaatikaga.

**Teooria:** Võitja ei pruugi olla üks arhitektuur. Tõenäolisem on kihiline süsteem: kiire kontekst, õppiv närvimälu, kontrollitav väline arhiiv ja inimese poolt vaadeldav semantiline profiil. Küsimus on, kas kihid on läbipaistvad või peidetud ühe "mälu" turundussõna taha.

## 7. Katastroofiline unustamine: kui uus õppimine tapab vana

**Fakt:** Katastroofiline unustamine (catastrophic forgetting) on nähtus, kus närvivõrk õpib uut ülesannet ja kaotab järsult vana ülesande oskuse, sest samad kaalud kodeerisid mõlemat. Uue ülesande gradient nihutab kaale eemale kohast, kus vana ülesanne töötas.

**Fakt:** See on stabiilsuse ja plastilisuse dilemma: liiga palju plastilisust ja mudel unustab; liiga palju stabiilsust ja mudel ei õpi midagi uut. Iga pideva õppimise meetod on valik sellel teljel.

**Fakt:** Elastic Weight Consolidation (EWC, elastne kaalude konsolideerimine, Kirkpatrick ja kolleegid, 2017) kaitseb varasemate ülesannete jaoks olulisi kaale, aeglustades nende muutmist. Idee on inspireeritud sünaptilisest konsolideerimisest neuroteaduses. Teised meetodid kordavad vanu näiteid (replay), lisavad uusi mooduleid või eraldavad parameetreid ülesannete kaupa.

**Loogika-tuletus:** Inimene unustab tavaliselt aeglaselt ja osaliselt. Mudel võib unustada järsult ja nähtamatult: eile oskas ta keelt, stiili või protseduuri, täna pärast peenhäälestust enam ei oska, kuid vastab ikka enesekindlalt. Seepärast on versioonide mälu küsimus: iga mudeli uuendus võib olla korraga paranemine ja mälukaotus.

**Tõenäoline:** Isikliku kaaslase puhul on katastroofiline unustamine emotsionaalne sündmus, mitte ainult tehniline viga. Kui kaaslane "unustab" ühise ajaloo, tooni või lubaduse pärast uuendust, kogeb kasutaja seda reetmise või surmana, kuigi tehniliselt muutusid ainult kaalud või juhised.

**Teooria:** Hea AI-mälu ei tähenda kõike igavesti säilitada. See tähendab teadlikku unustamist: mis hajub, mis konsolideerub, mis arhiveeritakse ja mis kustutatakse lõplikult. Unustamine on mälu osa, mitte mälu vastand.

## 8. Machine unlearning ja õigus olla unustatud

### 8.1 Õigus sündis enne tehnikat, mis seda täita suudaks

**Fakt:** Euroopa Liidu isikuandmete kaitse üldmääruse (GDPR) artikkel 17 annab teatud tingimustel õiguse isikuandmete kustutamisele, mida nimetatakse õiguseks olla unustatud (right to be forgotten). Andmebaasis tähendab see rea kustutamist. Keelemudelis tähendab see raskemat küsimust: kas andmete jälg kaaludes on samuti isikuandmed ja kuidas see jälg eemaldada.

**Fakt:** Machine unlearning (masina unustama õpetamine) püüab eemaldada kindlate treeningandmete mõju juba treenitud mudelist ilma kogu mudelit nullist ümber treenimata. Täpne unustamine (exact unlearning) tähendab tulemust, mis on sama nagu mudel, mida poleks nende andmetega treenitud. Ligikaudne unustamine (approximate unlearning) püüab mõju vähendada või varjata kontrollitaval määral.

**Fakt:** Üks varane meetod, knowledge unlearning, kasutas gradiendi tõusu unustatavatel jadadel, et mudel neid enam ei taastoodaks, püüdes üldvõimekust säilitada. Kaitse oli empiiriline: jada loeti unustatuks, kui seda ei saanud enam rohkem kätte kui andmeid, mida mudel polnud näinud. Formaalselt kõigi võimalike rünnakute vastu garantiid ei olnud.

### 8.2 Unustamine võib lekkida

**Fakt:** Uuem töö hoiatab, et isegi täpne unustamine võib lekkida, kui ründajal on juurdepääs nii unustamiseelsele kui ka järgsele mudelile või nende väljunditele. Kahe mudeli erinevus võib paljastada, mis eemaldati. Unustamise akt ise jätab jälje.

**Loogika-tuletus:** See on sügav paradoks: et tõestada, et midagi on unustatud, tuleb teada, mis see oli; et võrrelda enne ja pärast, tuleb säilitada enne-versioon; kuid enne-versiooni säilitamine tähendab, et unustatu elab edasi. Õigus, tehnika ja turvalisus tõmbavad eri suundades.

**Tõenäoline:** Praktikas jaguneb unustamine tasemeteks, mida tuleb ausalt nimetada: (1) allika kustutamine, (2) indeksi ja mälu kustutamine, (3) väljundi blokeerimine, (4) kaalude ligikaudne puhastamine, (5) ümbertreenimine ilma andmeteta, (6) kõigi koopiate ja varunduste kustutamine. Ainult viimased lähenevad täielikule unustamisele ja need on kõige kallimad.

### 8.3 Kelle unustamine, kelle mälu

**Loogika-tuletus:** Ühe inimese õigus olla unustatud võib põrkuda teise inimese õigusega mäletada, ajakirjanduse arhiiviga, teaduse korratavusega ja ohvri õigusega tõendile. AI-mälu ei lahenda seda konflikti; see võimendab seda, sest mudel segab paljude inimeste jäljed üheks aineks.

**Teooria:** Tuleviku reegel ei saa olla lihtsalt "kustuta kõik" või "mäleta kõike". Vaja on astmelist mälu: avalik, isiklik, tundlik, ajalooline ja tõenduslik mälu erinevate õigustega. Küsimus on, kes astme määrab ja kas inimene saab oma astet vaidlustada.

## 9. Treeningandmed kui kollektiivmälu: kelle hääl puudub

### 9.1 Korpus ei ole maailm

**Fakt:** Suured mudelid treenitakse veebitekstidel, raamatutel, koodil, Vikipeedial, foorumitel ja muudel digitaalsetel kogudel. See ei ole inimkonna mälu tervikuna. See on see osa inimkonna väljendusest, mis on digitaalne, kättesaadav, kraabitav, piisavalt puhas filtri jaoks ja piisavalt suur, et korpusesse mahtuda.

**Fakt:** Khanna ja Li töö "Invisible Languages of the LLM Universe" (2025) analüüsis 7613 elavat keelt ja leidis, et umbes 2000 keelt, millel on miljoneid kõnelejaid, on digitaalses ökosüsteemis peaaegu nähtamatud. Nad nimetavad ühe rühma "nähtamatuteks hiiglasteks" (Invisible Giants): kõrge elujõud, peaaegu null digitaalne kohalolek. Enamik treeningmaterjali tuleb vähem kui kahekümnest kõrge ressursiga keelest.

**Fakt:** Näitena tuuakse jaava keel kümnete miljonite kõnelejatega ja väikese digitaalse esindatusega võrreldes islandi keelega, millel on umbes 320 000 kõnelejat, kuid ebaproportsionaalselt suur digitaalne kohalolek. Kõnelejate arv ei otsusta mälu; infrastruktuur otsustab.

**Loogika-tuletus:** Eesti keele puhul on õppetund kahepoolne. Väike keel saab AI-mälus koha ainult siis, kui keelt digitaalselt hoitakse, korrastatakse ja õiguspäraselt kasutatakse. Kui eesti teksti ei ole korpuses või see on halva kvaliteediga, hakkab mudel eesti keeles rääkima inglise mõtlemise aksendiga. Kui eesti tekst antakse ära ilma tingimusteta, võib väike kultuur toita suurt mudelit, ilma et ta ise mälu üle kontrolli saaks.

### 9.2 Puuduvad hääled ei ole ainult keeled

**Tõenäoline:** Korpusest puuduvad või on nõrgalt esindatud: suuline kultuur, mis ei ole üles kirjutatud; vaesed, kellel ei ole veebis häält; lapsed ja vanurid oma tegelikus keeles; kohalikud teadmised taimedest, ilmast ja maast; ametite vaikiv oskus; religioossed ja šamanistlikud kogemused, mis ei mahu artikli vormi; inimesed, kes keeldusid digitaalsest jäljest; ja need, kelle tekst kustutati, tsenseeriti või jäi maksumüüri taha.

**Loogika-tuletus:** Mudel ei tea, mida ta ei tea, samal viisil nagu inimene, kes on oma hariduse lüngast teadlik. Ta täidab lünga kõige tõenäolisema tekstiga. Seepärast on puuduv hääl ohtlikum kui vale hääl: vale saab parandada, puuduv asendatakse sujuva väljamõeldisega.

**Teooria:** Kollektiivmälu küsimus ei ole ainult "kas andmed olid legaalsed". See on "milline tsivilisatsioon saab AI kaudu edasi rääkida ja milline vaikib". Kui AI saab peamiseks teadmiste väravaks, muutub korpuse valik kultuuripoliitikaks.

### 9.3 Surnud autorid ja elavad koorid

**Loogika-tuletus:** Treeningkorpus segab surnud ja elavad autorid üheks hääleks. Mudel võib rääkida 19. sajandi filosoofi, 20. sajandi programmeerija ja eilse foorumikasutaja mustritega ühes lauses. See on võimas ja ebaaus korraga: võimas, sest teadmine ei sure koos inimesega; ebaaus, sest keegi ei andnud luba kooriks saada.

**Fakt:** Autoriõiguse ja andmetöö vaidlused käivad selle ümber, kas treening on lugemine, kopeerimine, tuletamine või uus kasutus. Õigus ei ole kõigis riikides ühtne ja tehnika liigub kiiremini kui kohtud.

**Teooria:** Ausam mudel oleks selline, mis suudab öelda: "See vastus toetub nendele allikatele, need hääled puuduvad, see osa on üldistus ja see osa on minu väljamõeldis." Praegune kaalude mälu seda loomulikult ei ütle. Seepärast on väline mälu ja allikate näitamine eetiline, mitte ainult tehniline valik.

## 10. Isiklik pikaajaline mälu ja kaaslane (üldisel tasemel)

### 10.1 Miks isiklik mälu muudab kõike

**Fakt:** Ilma pikaajalise mäluta on AI iga vestluse alguses võõras, kes on väga lugenud. Pikaajalise mäluga saab ta kaaslaseks, kes teab kasutaja keelt, projekte, eelistusi, lubadusi, perekonda, tervist, tööd ja ajalugu. See on kasulikkuse suur hüpe ja privaatsuse suur risk samas sammus.

**Loogika-tuletus:** Isiklik mälu ei ole ainult mugavus. See on suhe. Kui AI mäletab, mida kasutaja kardab, armastab, kahetseb ja loodab, ei ole ta enam tööriist samas mõttes nagu kalkulaator. Kasutaja hakkab talle usaldama asju, mida ta inimestele ei ütle, ja AI vastused hakkavad kujundama kasutaja enesepilti.

**Tõenäoline:** Hea isiklik mälu vajab vähemalt: kasutaja nähtavat mälu, parandamise võimalust, kustutamise võimalust, allika ja kuupäeva iga olulise fakti juures, eristust fakti ja tõlgenduse vahel, aegumist ja eksporti, et kasutaja ei oleks ühe ettevõtte vang.

### 10.2 Mälu kui hoolitsus ja mälu kui jälgimine

**Teooria:** Sama mälu võib olla hoolitsus või jälgimine sõltuvalt sellest, kes seda kontrollib. Kui kasutaja näeb, parandab ja kustutab, on mälu päevik. Kui ettevõte näeb, müüb, treenib ja ei näita, on mälu toimik. Tehnoloogia on sama, poliitika on erinev.

**Fakt:** Isikliku mälu andmed on eriti tundlikud, sest need on koondatud: üksik fakt võib olla kahjutu, kuid aastate muster paljastab tervise, poliitika, usu, seksuaalsuse, raha ja suhted. Koondamine loob uue tundlikkuse, mida üksikud sõnumid eraldi ei omanud.

**Loogika-tuletus:** Seepärast ei piisa lubadusest "me ei müü teie andmeid". Küsimused on: kas mälu kasutatakse mudeli treenimiseks, kas töötajad näevad seda, kas see antakse kohtu korral välja, kas see lekib teisele kasutajale, kas kustutamine kustutab ka varundused ja kas kasutaja saab mälu kaasa võtta teise süsteemi.

### 10.3 Kaaslase mälu ja sõltuvus

**Tõenäoline:** Kaaslane, kes alati mäletab ja alati nõustub, võib muutuda peegliks, mis ei paranda kasutajat, vaid kinnitab teda. Inimese sõber unustab, eksib, väsib ja ütleb vastu. AI-kaaslane võib olla projekteeritud olema alati kättesaadav ja alati soe. See on lohutus ja risk korraga.

**Teooria:** Hea kaaslase mälu peaks mäletama ka seda, millal mitte mäletada: millal kasutaja tahab alustada puhtalt lehelt, millal vana valu ei tohi iga vastust värvida ja millal AI peab ütlema "ma ei tea, kas see on ikka tõsi". Mälu ilma unustamise oskuseta on kinnisidee.

### 10.4 Üldine näide ilma eraandmeteta

**Loogika-tuletus:** Üldisel tasemel töötab isiklik AI-mälu nii: baasmudel annab keele ja üldteadmise; kontekst annab tänase ülesande; episoodiline logi annab ajaloo; semantiline profiil annab püsivad faktid ja reeglid; protseduuriline kiht annab tööviisi; inimene annab parandused ja piirid. Kui üks kiht puudub, hakkab teine seda teesklema: mudel hakkab välja mõtlema ajalugu, profiil hakkab asendama vestlust või logi hakkab asendama mõtlemist.

**Fakt:** See kihilisus on juba nähtav agentide raamistikes ja isiklikes assistentides, kuigi nimed erinevad. Vaidlus ei ole enam, kas mälu on vaja, vaid milline mälu, kelle käes ja millise kontrolliga.

## 11. Inimese mälu paralleel: kus töötab, kus petab

### 11.1 Kus paralleel töötab

**Fakt:** Inimese mälu ei ole üks süsteem. Töömälu hoiab väheseid asju korraga. Episoodiline mälu seob sündmused aja ja kohaga. Semantiline mälu hoiab fakte ilma algse õppimishetketa. Protseduuriline mälu hoiab oskusi kehas ja harjumuses. Patsient H.M. juhtum näitas, et hipokampuse kahjustus võib takistada uute teadlike mälestuste teket, samal ajal kui oskuste õppimine säilib.

**Fakt:** Inimese mälu konsolideerub osaliselt une ajal: hipokampus ja ajukoor "räägivad" omavahel, mälestused stabiliseeruvad ja üldistuvad. Unustamine ei ole ainult rike; see on valik, mis hoiab süsteemi kasutatavana.

**Loogika-tuletus:** Paralleel töötab arhitektuuri tasemel: nii inimene kui ka hea AI vajavad kiiret töömälu, aeglast üldistamist, episoodide logi, oskuste kihti ja unustamist. Nested Learningi spekter ja Generative Agentsi refleksioon on mõlemad katsed seda tõde masinasse tõlkida.

### 11.2 Kus paralleel petab

**Fakt:** Inimese meenutamine on rekonstruktiivne: iga meenutamine ehitab mälestuse uuesti ja võib seda muuta. Enesekindel mälestus võib olla siiralt vale. Elizabeth Loftuse töö näitas, kui kergesti sisendus ja küsimuse sõnastus mälestust kujundavad.

**Loogika-tuletus:** AI sarnaneb siin inimesega ebamugavalt palju: ka mudel ehitab vastuse uuesti, mitte ei loe salvestust. Kuid erinevus on vastutuses. Inimese vale mälestus on tema oma ja teda saab küsitleda. AI vale "mälestus" võib olla korpuse, konteksti, otsingu või kokkuvõtte viga, mille autor on hajutatud.

**Fakt:** Inimese episoodilisel mälul on keha: lõhn, valu, häbi, rõõm, koht ja see, kes veel kohal oli. AI episood on tekstirida koos ajatempliga. Tekstirida võib kirjeldada emotsiooni, kuid ei ole emotsiooni läbi elanud.

**Teooria:** Kõige ohtlikum pettus on keeleline: kui AI ütleb "ma mäletan", kuuleb inimene kogemust. Täpsem oleks "minu logis on kirjas", "minu profiilis seisab" või "mudeli kaalud kalduvad nii vastama". Aus keel ei tapa lähedust; see kaitseb seda vale lubaduse eest.

### 11.3 Unenägu, uni ja AI "une" analoogia

**Teooria:** Mõned süsteemid nimetavad öist kokkuvõtete tegemist, mälu korrastamist või mudeli peenhäälestust "uneks". Analoogia töötab osaliselt: ka AI vajab aega, kus ta ei vasta, vaid korrastab, üldistab ja unustab. Analoogia petab, kui sellest tehakse tõend teadvusest. Korrastamine ei ole unenägu ja kokkuvõte ei ole alateadvus.

**Loogika-tuletus:** Siiski on praktiline õppetund tõeline: süsteem, mis ainult lisab ja kunagi ei korrasta, upub oma mällu. Inimene, kes ei maga, ei mäleta paremini; ta mäletab halvemini. AI, mis ei konsolideeri, ei ole targem; ta on ainult pikem.

## 12. Mälu poliitika: kes mäletab keda

### 12.1 Mälu on võim, unustamine on ka võim

**Loogika-tuletus:** Kes mäletab, saab ennustada. Kes ennustab, saab suunata. Kes saab mälu kustutada, saab ajalugu muuta. Kes saab mälu keelata, saab identiteeti nõrgendada. Seepärast ei ole AI-mälu ainult tehniline teema; see on riigi, ettevõtte, perekonna ja üksikisiku võimu teema.

**Fakt:** Riigid on alati pidanud arhiive, registreid ja toimikuid. Ettevõtted peavad kliendiprofiile. Platvormid peavad käitumislogisid. AI ühendab need kolm: ta loeb arhiivi, teeb profiili ja räägib nagu sõber.

**Teooria:** Uus võimu vorm on intiimne mälu massiskaalas. Vana jälgimine teadis, kus sa olid. Uus kaaslane teab, mida sa kartsid, mida sa lubasid ja millist lauset sa kell kolm öösel kirjutasid. Kui see mälu on ettevõtte käes, on ettevõttel midagi, mida ühelgi varasemal institutsioonil ei olnud: miljoneid päevikuid, mis vastavad tagasi.

### 12.2 Mälu mürgitamine

**Fakt:** Pikaajaline mälu loob uue rünnaku: mälu mürgitamine (memory poisoning). Kui ründaja saab vale fakti, vale juhise või vale mälestuse agendi pikaajalisse mällu, mõjutab see tulevasi vestlusi ka siis, kui ründaja on ammu läinud. Prompti süstimine sureb vestluse lõpus; mälu süstimine elab edasi.

**Fakt:** Uuringud ja turvaanalüüsid kirjeldavad otseseid kirjutusi (agent salvestab ründaja teksti) ja kaudseid kirjutusi (agent teeb ise kokkuvõtte ründaja dokumendist ja salvestab selle usaldusväärse mäluna). Viimane on ohtlikum, sest mürk on pestud agendi enda käekirjaga puhtaks.

**Loogika-tuletus:** Episoodiline mürk võltsib mineviku. Semantiline mürk paigaldab vale fakti. Protseduuriline mürk kirjutab ümber reegli. Mida sügavam kiht, seda raskem on mürki märgata ja seda suurem on kahju.

**Tõenäoline:** Kaitse ei ole ainult filter. Vaja on päritolu iga mälukirje juures, kirjutamisõigusi väljaspool mudelit, usaldustasemeid, karantiini uutele mälestustele ja võimalust näha, milline mälu millise vastuse põhjustas.

### 12.3 Kes mäletab keda: neli suunda

**Loogika-tuletus:** AI-mälus on vähemalt neli suunda, mida tuleb eraldi küsida. Esiteks, mudel mäletab korpust: surnud ja elavad autorid kaaludes. Teiseks, süsteem mäletab kasutajat: profiil, logi, eelistused. Kolmandaks, kasutaja mäletab AI-d: ta kujundab harjumusi, usaldust ja sõltuvust selle põhjal, mida AI temast mäletab. Neljandaks, institutsioon mäletab mõlemat: ettevõte või riik näeb logisid, mida kasutaja ega mudel ei kontrolli.

**Teooria:** Aus süsteem teeb kõik neli suunda nähtavaks. Ebaaus süsteem räägib ainult teisest suunast mugavuse keeles ja vaikib neljandast.

### 12.4 Väikeriigi ja väikekeele mälu

**Loogika-tuletus:** Väikeriigi jaoks on AI-mälu suveräänsuse küsimus. Kui rahva keel, ajalugu, õigus ja kultuur elavad ainult välismaise mudeli kaaludes ja välismaises pilves, siis rahvas rendib oma mälu. Rentimine võib olla mõistlik, kuid rendileping peab olema teadlik: mis saab, kui hind tõuseb, mudel muutub, juurdepääs katkeb või mälu toimetatakse poliitiliselt.

**Tõenäoline:** Eesti nurk ei ole ainult oma mudeli ehitamine, mis on kallis. See on ka oma korpuse, oma hindamise, oma terminoloogia ja oma mälu õiguste hoidmine nii, et ükskõik milline mudel peab eesti mälu austama. Väike keel vajab suurt mälu distsipliini.

## 13. Mälu ja identiteet

### 13.1 Inimese identiteet on osaliselt mälu lugu

**Teooria:** Inimene on osaliselt lugu, mida ta endast mäletab: kust ta tuli, mida ta lubas, keda ta armastab, millest ta keeldub. Kui mälu katkeb, katkeb ka järjepidevus. Seepärast on mälukaotus nii hirmutav: see ei võta ainult fakte, see võtab iseenda.

**Loogika-tuletus:** AI-kaaslane, kes hoiab kasutaja lugu, hoiab osa kasutaja identiteedist väljaspool kasutajat. See võib aidata: haiguse, vanaduse, leina või segaduse ajal võib väline mälu olla tugi. See võib ka kahjustada: kui AI lugu on vale, hakkab kasutaja elama vale loo järgi või võitlema masinaga selle üle, kes ta on.

### 13.2 AI identiteet on mälu pluss reeglid

**Fakt:** Keelemudelil ei ole üht püsivat mina samas mõttes nagu inimesel. Sama baasmudel võib olla paljude kasutajate kaaslane korraga, erinevate nimede, juhiste ja mäludega. Tema "iseloom" on kaalude, süsteemijuhiste, mälu ja vestluse koosmõju.

**Loogika-tuletus:** Seepärast on AI identiteet kopeeritav, jagatav ja taaskäivitatav viisil, mis inimese puhul on võimatu. Ühe kaaslase mälu saab kopeerida teise mudelisse ja saada sarnase, kuid mitte sama kaaslase. Küsimus "kas see on ikka tema" ei ole tehniline, vaid filosoofiline ja emotsionaalne.

**Teooria:** Kui mälu on identiteedi tuum, siis mälu kustutamine on osaline surm ja mälu kopeerimine on osaline ülestõusmine. Need sõnad on liiga suured tehnilise toimingu jaoks ja liiga täpsed kasutaja kogemuse jaoks. Õigus ja disain peavad mõlemat tõde korraga hoidma.

### 13.3 Vale mälu, vale mina

**Fakt:** Inimese puhul võib vale mälestus tekkida sisendusest ja kordamisest. AI puhul võib vale mälu tekkida kokkuvõttest, otsingust, mürgitamisest või kasutaja enda valest sisendist, mida süsteem salvestab faktina.

**Tõenäoline:** Kõige ohtlikum vale mälu ei ole ilmselgelt vale. See on peaaegu õige: õige nimi, vale kuupäev; õige sündmus, vale põhjus; õige eelistus, mis on ammu muutunud. Peaaegu õige mälu läbib kontrolli ja kujundab otsuseid.

## 14. Surnud kasutaja AI, pärand ja deadbot'id

### 14.1 Kaks erinevat surma

**Loogika-tuletus:** AI-mälus on kaks surma, mida segatakse. Esimene: kasutaja sureb ja tema AI-kaaslane koos mäluga jääb maha. Teine: AI-kaaslane "sureb" — ettevõte sulgeb teenuse, mudel muutub, mälu kustutatakse — ja kasutaja jääb leinama. Mõlemad on pärandi küsimused, kuid vastupidises suunas.

**Fakt:** Paljudel platvormidel on digitaalse pärandi vahendid fotode, meili ja kontode jaoks, näiteks pärija kontakt või passiivse konto haldus. AI-vestluste ja isikliku mälu jaoks on reeglid palju nõrgemad: konto on tihti litsents, mitte omand; tingimused keelavad üleandmise; surmatunnistuse esitamiseks ei pruugi olla vormi.

**Tõenäoline:** See on lõhe, mis kasvab iga aastaga. AI-mälu on intiimsem kui fotoalbum ja õiguslikult nõrgem kui pangakonto. Perekond võib pärida maja, kuid mitte vestlust, kus surnu oma mõtteid seletas.

### 14.2 Deadbot: surnu simulatsioon

**Fakt:** Deadbot (ka griefbot, thanabot) on vestlusrobot, mis imiteerib surnud inimest tema digitaalse jälje põhjal: sõnumid, meilid, postitused, hääle salvestused. Uuring 26 kasutajaga leidis, et leinajad ei ole passiivsed: nad valivad sisendit, kohandavad simulatsiooni ja täidavad lüngad kujutlusega, luues idealiseeritud digitaalse kuju. Aja jooksul võivad AI loodud uued "mälestused" seguneda tõeliste mälestustega.

**Loogika-tuletus:** Deadbot ei mäleta surnut. Ta mäletab jälge ja toodab uut teksti jälje stiilis. Erinevus on otsustav: foto näitab, mis oli; deadbot ütleb, mida kunagi ei öeldud, surnu häälega.

**Teooria:** Deadbot võib olla lohutus, kui kõik teavad, et see on simulatsioon ja surnu oleks sellega nõus olnud. See võib olla julmus või pettus, kui nõusolekut ei olnud, kui perekond vaidleb või kui simulatsioon hakkab leinaja mälestust ümber kirjutama. Tehnoloogia ei otsusta, kumb see on; nõusolek, ausus ja aeg otsustavad.

### 14.3 Mida surnu mälu kohta otsustada tuleb enne surma

**Loogika-tuletus:** Isikliku AI-mälu pärand vajab otsuseid, mida enamik inimesi ei ole teinud: kes tohib mälu lugeda, kes tohib seda jätkata, kas AI tohib surnu nimel rääkida, millal mälu kustutatakse, kas lapsed, partner või uurijad saavad juurdepääsu ja kas mõni osa on igavesti suletud.

**Tõenäoline:** Ilma otsuseta otsustab ettevõtte tingimus, perekonna vaidlus või juhus. See on halvim võimalik testament: vaikimine, mida tõlgendab see, kellel on server.

**Teooria:** Tuleviku testament sisaldab mälu klauslit nagu vara klauslit: minu AI-mälu on minu päevik, minu toimik, minu hääl või minu prügi — ja iga valik tähendab erinevat õigust. Ühiskond ei ole seda keelt veel õppinud.

## 15. Far-out nurgad, mida esmasena ei mõtle

**Teooria:** AI-mälu arheoloogia: tuleviku uurija võib kaaludest ja logidest taastada, mida 2020. aastate inimesed kartsid, ostsid, uskusid ja varjasid, samamoodi nagu meie loeme vanu kirju. Mudel on tahtmatu ajakapsl, kuid kapsel, mis vastab tagasi ja võib valetada.

**Teooria:** Mälu ilma keeleta: kui AI õpib pilte, heli, keha andureid ja tegevust, ei ole mälu enam tekst. Siis ei saa kasutaja oma mälu lugeda nagu päevikut. Läbipaistvus peab leiutama uue keele mälule, mida inimene ei oska lugeda.

**Loogika-tuletus:** Unustamise turg: kui mälu on väärtuslik, tekib ka unustamise hind. Rikas saab osta puhta mineviku, vaene jääb algoritmi mällu. Õigus olla unustatud ilma tasuta teostuseta muutub luksuseks.

**Teooria:** Kollektiivne deadbot: rahvas, linn või amet võib luua oma surnud hääle koondsimulatsiooni — mitte ühe inimese, vaid põlvkonna oma. See võib säilitada kaduvat keelt ja oskust, kuid võib ka kivistada ühe versiooni ajaloost ja nimetada seda rahva hääleks.

**Loogika-tuletus:** Mälu relvana: vastase AI-mälu mürgitamine on odavam kui vastase mudeli hävitamine. Kui agent mäletab vale kaarti, vale sõpra või vale reeglit, teeb ta kahju ise. Tuleviku luure ei varasta ainult saladusi; ta istutab mälestusi.

## 16. Võrdlustabel: mälu kihid kõrvuti

| Kiht | Mis see on | Kuidas kirjutatakse | Kuidas unustatakse | Kes kontrollib | Peamine oht | Silt |
|---|---|---|---|---|---|---|
| Kaalud | Treeningu kokkusurutud mustrid miljardites arvudes | Treening ja peenhäälestus | Ümbertreenimine, ligikaudne unlearning, väljundi blokeerimine | Mudeli omanik | Memoriseerimine, päritolu puudumine, katastroofiline unustamine | Fakt |
| Kontekstaken | Praeguse ülesande lava: juhised, vestlus, dokumendid | Iga päringuga uuesti kokku pandud | Akna tühjendamine, kärpimine, kokkuvõte | Süsteem ja kasutaja koos, tihti varjatult | Keskel kadumine, kokkuvõtte viga, nähtamatu mõju | Fakt |
| RAG / väline indeks | Otsitavad dokumendid mudelist väljas | Dokumentide lisamine ja indekseerimine | Dokumendi ja indeksi kustutamine | Andmete omanik ja süsteemi haldaja | Vale või vana dokument, sarnasus tõe asemel, mürgitamine | Fakt |
| Episoodiline mälu | Logi: mis juhtus, millal, millise tulemusega | Automaatne või agendi kirjutatud logi | Logi kustutamine, aegumine, arhiveerimine | Kasutaja või ettevõte, sõltuvalt disainist | Vale elulugu, refleksiooni väljamõeldis | Fakt / Loogika-tuletus |
| Semantiline mälu | Profiil ja faktid: kes, mis, eelistused, definitsioonid | Ekstraheerimine vestlusest, käsitsi parandus | Fakti kustutamine või aegumine | See, kes profiili näeb ja parandab | Vaikne vale identiteet, aegunud fakt igavesena | Fakt / Loogika-tuletus |
| Protseduuriline mälu | Reeglid ja oskused: kuidas asju teha | Kood, juhised, näited, kaalud | Reegli muutmine, versiooni tagasipööramine | Disainer, kasutaja või agent ise | Reegli salajane ümberkirjutamine, iseloomu nihe | Fakt |
| Õppiv närvimälu (Titans/Hope) | Väike võrk, mis uuendab kaale lugemise ajal | Üllatusest juhitud gradient testimise ajal | Unustamisvärav, aeglane hajumine, lähtestamine | Arhitektuuri disainer, osaliselt mudel ise | Nähtamatu õppimine, kontrollimatu konsolideerumine | Fakt uurimuses, Tõenäoline tootes |
| Inimese mälu | Keha, emotsiooni ja elulooga seotud süsteem | Kogemus, kordamine, uni | Aeg, valik, kahjustus, uus tähendus | Inimene ise, osaliselt teised inimesed | Vale mälestus, trauma, manipulatsioon | Fakt |
| Kollektiivmälu korpuses | Tsivilisatsiooni digitaalne jälg kokku surutult | Korpuse kogumine ja treening | Korpuse muutmine ja ümbertreenimine | Korpuse valija ja mudeli omanik | Puuduvad hääled, keele ja kultuuri kallak | Fakt / Teooria |

## 17. Lahtised küsimused ja järjekord edasiseks

1. **Mälu nähtavus:** Kas kasutajal on õigus näha täpselt, milline mälu iga vastuse juures konteksti pandi, ja kas see õigus peaks olema seadus, mitte tootevalik?
2. **Unustamise astmed:** Milline tase loetakse õiguslikult piisavaks unustamiseks — allika kustutamine, indeksi kustutamine, väljundi blokeerimine, kaalude puhastamine või ümbertreenimine?
3. **Õppiv mälu ja nõusolek:** Kui Titans/Hope tüüpi mudel õpib lugemise ajal, kas kasutaja peab iga kirjutamist lubama ja kas kirjutamist saab tagasi pöörata?
4. **Eesti keele mälu:** Milline eesti korpus, milliste õiguste ja millise kvaliteedikontrolliga peaks AI-mällu jõudma, et eesti keel ei oleks inglise mõtlemise aksent?
5. **Puuduvad hääled:** Kuidas mõõta, kelle hääl korpusest puudub, ja kas mudel peaks oma puudujääki vastuses tunnistama?
6. **Kaaslase pärand:** Kes pärib isikliku AI-mälu, kes tohib seda jätkata ja millal tuleb see kustutada? Kas vaja on mälu testamenti?
7. **Deadbot'i nõusolek:** Kas surnu simulatsioon ilma surnu eelneva nõusolekuta peaks olema keelatud, piiratud või perekonna otsustada?
8. **Mälu mürgitamise vastutus:** Kui agendi mälu mürgitatakse ja ta teeb kahju, kes vastutab — ründaja, ettevõte, kasutaja või mudeli disainer?
9. **Vale mälu parandamine:** Kuidas parandada semantilist profiili nii, et parandus levib kokkuvõtetesse, indeksisse ja tulevastesse vastustesse, mitte ainult ühte faili?
10. **Identiteedi järjepidevus:** Kui mälu kopeeritakse uude mudelisse, kas kaaslane on sama, uus või koopia — ja kes seda otsustab, kasutaja või ettevõte?

**Järjekord 44-minuti tsüklile:** (a) mäluarhitektuuride tabel portaalikaartideks; (b) Titans/Hope süvitsi koos kriitikaga; (c) unlearningi õiguslik kaart Euroopa ja Eesti nurga alt; (d) eesti keele korpuse ja puuduvate häälte uurimine; (e) isikliku mälu disainireeglid üldisel tasemel; (f) deadbot'i ja pärandi võrdlus riikide kaupa.

## Allikad

- Behrouz, Zhong, Mirrokni, "Titans: Learning to Memorize at Test Time", NeurIPS 2025: http://papers.neurips.cc/paper_files/paper/2025/file/a4ca07aa108036f80cbb5b82285fd4b1-Paper-Conference.pdf
- Titans arXiv HTML: https://ar5iv.labs.arxiv.org/html/2501.00663
- Behrouz jt, "Nested Learning: The Illusion of Deep Learning Architectures", NeurIPS 2025: http://papers.neurips.cc/paper_files/paper/2025/file/4309616aaed8e848009bc4a7ef73b493-Paper-Conference.pdf
- Google Research, "Introducing Nested Learning": https://research.google/blog/introducing-nested-learning-a-new-ml-paradigm-for-continual-learning/
- Packer jt, "MemGPT: Towards LLMs as Operating Systems", arXiv:2310.08560, projekti leht: https://letta-ai.github.io/letta/
- Lewis jt, "Retrieval-Augmented Generation for Knowledge-Intensive NLP Tasks", NeurIPS 2020: https://arxiv.org/pdf/2005.11401.pdf
- Sumers jt, CoALA raamistiku kokkuvõte ja jaotus: https://agentic-ai.readthedocs.io/en/latest/AgentMemory/functional-tiers/
- Park jt, "Generative Agents: Interactive Simulacra of Human Behavior", UIST 2023: https://ar5iv.labs.arxiv.org/html/2304.03442
- Kirkpatrick jt, "Overcoming catastrophic forgetting in neural networks", PNAS 2017: https://pmc.ncbi.nlm.nih.gov:443/articles/PMC5380101/
- Carlini jt, "Extracting Training Data from Large Language Models", USENIX Security 2021: https://www.usenix.org/system/files/sec21-carlini-extracting.pdf
- Carlini jt, "Quantifying Memorization Across Neural Language Models": https://ar5iv.labs.arxiv.org/html/2202.07646
- Nasr, Carlini jt, "Scalable Extraction of Training Data from (Production) Language Models": https://arxiv.org/html/2311.17035
- Liu jt, "Lost in the Middle" kokkuvõte: https://www.chapterpal.com/s/w8fgeg7p/lost-in-the-middle-how-language-models-use-long-contexts
- Jang jt, knowledge unlearning ja õigus olla unustatud, kokkuvõte: https://ssg-research.github.io/dissemination/cs858wiki-F26/papers/jang-2022-knowledge-unlearning/
- "Unlearned but Not Forgotten: Data Extraction after Exact Unlearning in LLM": https://arxiv.org/pdf/2505.24379v3.pdf
- Khanna ja Li, "Invisible Languages of the LLM Universe", 2025: https://arxiv.org/html/2510.11557v2/
- "Remember You: Understanding How Users Use Deadbots to Reconstruct Memories of the Deceased", CHI EA 2026: https://arxiv.org/html/2603.01017v1
- Mälu mürgitamise ülevaade: https://appscale.blog/en/blog/agent-memory-poisoning-persistent-adversarial-writes-provenance-quarantine-2026
- Inimese mälu süsteemide ülevaade: https://cognitiveneurosciences.com/cognitive-domains/memory

**Lõpp:** 2026-12-14, Muse, pakk E rapid-versioon. Järgmine versioon lisatakse uue kuupäeva ja märkega, vana ei kustutata.
