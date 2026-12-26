# Pakk D — Varased kasutused äppides: mis mudel tegelikult all oli

Koostatud: 2026-12-14, Muse rapid research tööline, Margus Meigo LLM/keelemudelite atlas.
Plaani alus: `00-rapid-plan-ja-perspektiivid.md`, perspektiiv 7 (äpp/kasutus, ka varjatult), koos perspektiividega 1 aeg, 2 firma, 4 arhitektuur, 6 juurdepääs, 11 surm.

## Lühike vastus enne pikka kaarti

**Fakt:** Keelemudel ei sündinud ChatGPT-ga 30. novembril 2022. Selleks ajaks oli enamik inimesi aastaid kasutanud keelemudeleid iga päev, lihtsalt ilma mudeli nimeta: klaviatuur ennustas järgmist sõna, Gmail lõpetas lause, Google otsing mõistis päringut BERT-iga, Google Translate tõlkis LSTM-võrguga GNMT, Siri ja Alexa tuvastasid kavatsust klassifikaatoritega, YouTube ja Spotify järjestasid sisu järjestusmudelitega. ChatGPT muutis nähtavaks selle, mis oli varem varjatud infrastruktuur.

**Fakt:** Varajane äpimaailm jaguneb kolme kihti. Esimene kiht on sõnastik ja loendamine: T9, n-gram, Katz backoff, Kneser-Ney silumine. Teine kiht on väike närvivõrk seadmes või serveris: SwiftKey neural, Gboardi RNN, Gmail Smart Compose LSTM, GNMT LSTM encoder-decoder. Kolmas kiht on Transformer: BERT otsingus 2019, GPT-2/GPT-3 mängudes ja kaaslasäppides 2019-2022, Codex Copilotis 2021, GPT-3.5/GPT-4 sotsiaaläppides ja Bingis 2023. Piir ei ole puhas: Gmail valis 2018-2019 teadlikult LSTM-i Transformeri asemel, sest Transformer oli aeglasem. Klaviatuurid jäid n-grami ja väikese RNN-i juurde veel aastaid pärast Transformeri sündi, sest iga klahvivajutus peab vastama millisekundites ja aku ei tohi tühjeneda.

**Tõenäoline:** Kõige rohkem inimesi puudutanud keelemudel ajaloos ei ole GPT-4 ega BERT, vaid mõni nimetu klaviatuuri-, otsingu- või soovitussüsteemi mudel, mida firma kunagi avalikult ei nimetanud. Seda ei saa täpselt tõestada, sest firmad ei avalda kasutajate arvu mudeli kaupa. Vaikimine ei ole tõestus, et mudelit polnud; see on tõestus, et äppimudelite ajalugu tuleb kirjutada kaudselt: paperite, blogipostituste, lekkinud system promptide, API nimede ja toote käitumise muutuste järgi.

Sildid selles pakis: **Fakt** tähendab firma, paperi või usaldusväärse kaasaegse raporti otsest kinnitust. **Tõenäoline** tähendab tugevat kaudset tõendit, näiteks mudeli nime API-s, töötaja lahkumist või käitumise järsku muutust, ilma firma kinnituseta. **Teooria** tähendab uurija järeldust, mida tuleb järgmistes ringides kontrollida. Kus firma on mudelit vahetanud ilma teada andmata, ütleme selle otse välja.

## 1. Klaviatuurid: T9-st Transformerini, kõige varjatum massimudel

Klaviatuur on keelemudeli kõige vanem massikasutus. Inimene ei küsi klaviatuurilt küsimust; klaviatuur pakub vaikselt järgmist sõna. See on täpselt sama ülesanne, mida hiljem tegi GPT: järgmise tokeni tõenäosus eelneva teksti põhjal. Erinevus on skaala ja latentsus.

### T9, iTap, SureType, XT9

**Fakt:** T9 tähendab Text on 9 keys. Tegic Communications Seattle'is, asutajad Martin King, Dale Grover ja Cliff Kushler, patent esitatud juulis 1995, esimene release septembris 1997 Texas Instruments Avigo 10 PDA peal. T9 ei olnud närvivõrk. See oli sõnastiku disambigueerimine: iga klahv tähendas kolme-nelja tähte, tarkvara otsis sõnastikust sõnad, mis vastasid klahvijadale, ja pakkus sageduse järgi kõige tõenäolisemat. AOL ostis Tegicu detsembris 1999, Nuance Communications ostis selle AOL-ilt augustis 2007, Nuance müüs T9/XT9 koodi 2012 Cerence'ile ja Microsoft ostis Nuance'i 2022. Konkurendid olid Motorola iTap, RIM/BlackBerry SureType, Zi Corporation eZiText, Eatoni LetterWise ja WordWise. 2010. aastaks oli T9-tehnoloogia väidetavalt rohkem kui neljal miljardil seadmel.

See on oluline sugupuu: T9 looja Cliff Kushler kaasasutas hiljem Swype'i, žestiklaviatuuri. Swype'i ostis Nuance 2011. Sama inimeste ring liikus abitehnoloogiast, silmajälgimisest puuetega inimestele, massitelefonini ja sealt puutetundliku žestini. Keelemudel algas siin mitte labori keelefilosoofiast, vaid sellest, et nuppe oli liiga vähe.

**Fakt:** XT9 oli T9 järglane puutetundlikele ja autoekraanidele, koos sõnaennustuse ja käekirjaga. Nuance'i XT9 ja hilisemad Dragon/Swype osad elasid Samsungi ja teiste Android-telefonide klaviatuurides varjatult: kasutaja nägi Samsung Keyboardi, all oli osaliselt Nuance'i ennustusmootor. **Tõenäoline:** paljud "telefonitootja enda" klaviatuurid 2010-2018 olid tegelikult litsentsitud Nuance'i, SwiftKey või Google'i mootorid ümber pakituna. Tootja ei reklaaminud seda, sest klaviatuur oli eristumise koht, mitte mudeli nimi.

### SwiftKey: n-gramist neuralini, Microsofti ost

**Fakt:** SwiftKey asutati Londonis, Androidi äpp tuli 2010, iOS-i versioon 2014 kui Apple avas kolmandate osapoolte klaviatuurid. Varane SwiftKey kasutas n-gram mudelit: vaatas kahte viimast sõna, kontrollis suurt andmebaasi ja pakkus kolme tõenäolisemat järgmist sõna, personaliseerituna kasutaja enda tekstidega. Oktoobris 2015 tuli eraldi Neural Alpha äpp, esimene suur klaviatuur, mis kasutas ainult närvivõrku. 15. septembril 2016 jõudis neural ennustus põhiversiooni Androidil, alguses ainult USA ja Ühendkuningriigi inglise keeles. Microsoft oli SwiftKey 2016. aasta alguses ära ostnud.

Neural Alpha tehniline õppetund on atlase jaoks kuldne. **Fakt:** esimene versioon jooksis telefoni GPU peal ja see piiras seadmeid drastiliselt, sest Android-telefonide GPU-d on väga erinevad. SwiftKey kirjutas mootori ümber CPU, ARM-protsessori peale, ja ühendas närvivõrgu personaliseeritud n-gramiga, sest puhas närvivõrk ei võitnud alati personaliseeritud mudelit. See on varajane näide hübriidist, mis kordub hiljem kõikjal: suur üldmudel pluss väike isiklik mudel. Gmail Smart Compose tegi sama 2018.

**Tõenäoline:** SwiftKey neural mudel oli embedding-põhine feed-forward või rekurrentne võrk, mis õppis sõnade sarnasust, mitte Transformer, sest Transformer avaldati alles juunis 2017. Firma ei avaldanud täpset arhitektuuri ega parameetrite arvu. Ärme nimeta seda LLM-iks tagantjärele; see oli väike närvi-keelemudel seadmes.

Microsoft ühendas SwiftKey hiljem Windowsi, Office'i ja Bing/Copilot otsingusse. 2023 lisati SwiftKeyle Bing Chat / Copilot nupp. **Fakt:** nii sai vanast klaviatuurifirmast kanal, mille kaudu Microsoft viis GPT-põhise vestluse telefoni klaviatuuri sisse, kohta, kus kasutaja juba kirjutas.

### Gboard: federated learning ja 1,4 miljoni parameetri RNN

**Fakt:** Google Gboard tuli mais 2016 iOS-ile ja detsembris 2016 Androidile, Google Keyboardi järglasena. Gboardi järgmise sõna ennustus kasutas alguses n-gram mudeleid, sealhulgas 5-gram mudelit Kneser-Ney silumisega. 2017 kirjeldas Google federated learningut Gboardi jaoks: telefon treenib mudeli uuendust kohapeal oma tekstiga, serverisse saadetakse ainult mudeli uuendus, mitte tekst. 2018 paper Federated Learning for Mobile Keyboard Prediction kirjeldas rekurrentset närvivõrku, RNN-i, järgmise sõna ennustamiseks. Google'i süsteemipaper annab selle suuruseks umbes 1,4 miljonit parameetrit. See on tuhandeid kordi väiksem kui GPT-3, aga jooksis miljarditel telefonidel.

**Fakt:** 2023 teatas Google, et kõik Gboardi järgmise sõna neural mudelid kannavad differential privacy garantiisid. See tähendab, et mudeli uuendustesse lisatakse müra, et üksik kasutaja ei oleks tuvastatav. Klaviatuur on seega ka privaatsustehnoloogia ajalugu: keelemudel, mis õpib kõigilt, nägemata kellegi teksti.

**Tõenäoline:** Gboard liikus 2020. aastate alguses järk-järgult Transformer-tüüpi väikeste mudelite poole, eriti paranduse ja emoji/otsingu poolel, aga Google ei ole avaldanud üht selget kuupäeva, millal RNN asendus Transformeriga kõigis keeltes. Keelepakid vahetuvad eri aegadel; eesti keele mudel võib olla vanem kui inglise oma. See on Eesti nurga jaoks oluline kontrollküsimus järgmistesse ringidesse.

### Apple QuickType ja iOS 17 Transformer

**Fakt:** Apple iPhone 2007 autocorrect põhines sõnasagedusel ja puutevea mudelil: klahvid teevad end suuremaks nende tähtede jaoks, mis tõenäoliselt tulevad. QuickType tuli iOS 8-ga 2014, lisas ennustusrida ja õppis kasutaja stiili. Septembris 2023 iOS 17-ga ütles Apple otse, et autocorrect kasutab Transformer keelemudelit, state-of-the-art on-device machine learning language model for word prediction, ja lisas inline ennustused, mis lõpetavad sõna või lause tühikuga. See oli esimene kord, kui Apple nimetas klaviatuuri all oleva arhitektuuri avalikult Transformeriks.

## 2. Gmail Smart Reply ja Smart Compose: LSTM, mis võitis Transformeri kiiruses

**Fakt:** Google Inbox Smart Reply tuli 2015, Gmaili tuli see 2017. Smart Reply pakkus kolme lühikest vastust, näiteks "Thanks!" või "Sounds good". All oli seq2seq LSTM mudel, mis kodeeris sissetuleva kirja ja genereeris vastusekandidaadid, seejärel filtreeris need mitmekesisuse ja sobivuse järgi. See oli esimene kord, kui sadade miljonite inimeste postkastis oli generatiivne keelemudel, kuigi väljund oli ainult kolm lühikest fraasi.

**Fakt:** Gmail Smart Compose tutvustati Google I/O-l mais 2018, laiemalt 2019. Paper Gmail Smart Compose: Real-Time Assisted Writing, KDD 2019, autorid Mia Xu Chen jt, kirjeldab süsteemi täpselt. Mudelit treeniti umbes 8 miljardi kasutajate kirjutatud ingliskeelse kirja peal, isikuandmed eemaldatud. Tootmisse valiti LM-A arhitektuur: kontekstikodeerija keskmistas teema ja eelmise kirja sõnaembeddingud ja andis need igal sammul LSTM keelemudelile. Personaliseerimiseks segati globaalne neural mudel kasutaja enda kerge n-gram mudeliga, Katz backoff, mis andis umbes 6 protsenti suhtelist klikimäära kasvu. Süsteem säästis Google'i väitel rohkem kui miljard tähemärki nädalas ja pidi vastama 90. protsentiilis alla 60 millisekundi, milleks kasutati Cloud TPU-sid, umbes 93 korda suurem läbilaskevõime kui CPU-l.

Kõige huvitavam fakt on valik, mida ei tehtud. **Fakt:** Google võrdles LSTM-i ja Transformerit. Transformer andis parema perplexity, näiteks 84,3 miljoni parameetriga Transformer log perplexity 3,08 vastu 80 miljoni parameetriga LSTM 3,19. Aga Transformeri dekodeerimine aeglustus soovituse pikkusega, sest self-attention vaatab kõiki eelnevaid samme. Tootmisse läks LSTM. See lükkab ümber lihtsa loo, et Transformer võitis kohe kõikjal. Äpp valib latentsuse, mitte paperi tulemuse.

**Tõenäoline:** Smart Compose ja Smart Reply liikusid 2020. aastate alguses Transformer ja hiljem LaMDA/PaLM/Gemini tüüpi mudelite peale, eriti Help me write funktsiooniga 2023, aga Google ei ole avaldanud iga vahetuse kuupäeva. Help me write Gmailis ja Docsis 2023 kasutas Google'i väitel PaLM 2 tüüpi mudelit. **Fakt:** 2024-2025 Gemini Gmailis on juba selgelt suur multimodaalne mudel, mitte vana LSTM. Vahepealne ahel on osaliselt varjatud.

## 3. Google otsing: RankBrain, neural matching, BERT, MUM — mudel, mida kasutaja ei näe

Otsing on varjatud keelemudeli kõige suurem näide, sest kasutaja arvab, et ta otsib märksõnu, aga süsteem mõistab lauset.

**Fakt:** Google Knowledge Graph tuli 2012, Hummingbird 2013 muutis päringu tervikuna mõistmist. RankBrain kinnitati avalikult 26. oktoobril 2015 ja Google nimetas seda hiljem esimeseks deep learning süsteemiks Searchis. Alguses mõjutas RankBrain umbes 15 protsenti päringuid, eriti neid, mida Google polnud varem näinud, ja sidus sõnad kontseptidega, nii et leht võis järjestuda ka ilma täpse sõnata. 2016. aastaks töötles RankBrain juba kõiki päringuid ühe signaalina paljude seas.

**Fakt:** Neural matching tuli 2018 ja laiendati kohalikku otsingusse 2019. See sobitab päringu kontsepti lehe kontseptiga, mitte sõna sõnaga. Passage ranking kuulutati 2020, see hindab üksikuid lõike lehe sees.

**Fakt:** BERT, Bidirectional Encoder Representations from Transformers, avaldati paperina oktoobris 2018 ja Google Searchi jõudis see 25. oktoobril 2019. Google ütles, et BERT aitab mõista umbes üht kümnest USA ingliskeelsest otsingust, eriti eessõnu ja sõnade koosmõju, näiteks "2019 brazil traveler to usa need a visa" puhul sõna "to" suunda. Veebruaris 2022 ütles Google, et BERT mängib kriitilist rolli peaaegu igas ingliskeelses päringus. BERT ei genereeri vastust; see on encoder, mis loeb päringut mõlemast suunast. See on oluline erinevus GPT-st: otsingu keelemudel mõistab, ei kirjuta.

**Fakt:** MUM, Multitask Unified Model, kuulutati 18. mail 2021 Google I/O-l. Google nimetas seda 1000 korda võimsamaks kui BERT, treenitud 75 keeles, multimodaalne teksti ja pildiga. Aga Google'i enda järjestussüsteemide juhend ütleb, et MUM-i ei kasutata üldiseks järjestamiseks, vaid konkreetseteks rakendusteks, näiteks keerulised mitmeastmelised küsimused, teatud featured snippetid, ostlemine ja Lens otsing pildi pluss küsimusega septembrist 2021. **Teooria:** MUM oli osaliselt turundusnimi T5-tüüpi encoder-decoder mudelile, mille täpne suurus ja kasutus jäi varjatuks. Nimi oli suurem kui toode.

**Fakt:** 2023 Search Generative Experience ja 2024 AI Overviews tõid otsingusse generatiivse mudeli, alguses PaLM 2 ja MUM-i kombinatsioonina kirjeldatuna, hiljem Gemini mudelid. See on esimene kord, kui Google otsingu keelemudel hakkas kasutajale lauseid kirjutama, mitte ainult järjestust muutma. Risk muutus samuti: järjestusviga on nähtamatu, generatiivne viga on tsitaat.

## 4. Tõlge: GNMT, DeepL ja hetk, mil neural sai infrastruktuuriks

**Fakt:** Google Translate tuli aprillis 2006 statistilise masintõlkega, phrase-based SMT, treenitud ÜRO ja Euroopa Parlamendi tekstidel. Franz Josef Och, kes oli IBM-i statistilise tõlke grupist Google'isse läinud, juhtis seda. 2007. aastast kasutas Google oma SMT mootorit. Aprillis 2016, kümnendal aastapäeval, oli Translate'is 103 keelt, rohkem kui 500 miljonit kasutajat ja rohkem kui 100 miljardit tõlgitud sõna päevas.

**Fakt:** 27. septembril 2016 teatas Google GNMT, Google Neural Machine Translation. Esimesena läks neuralile hiina-inglise, umbes 18 miljonit tõlget päevas. Novembris 2016 lisandus kaheksa keelt inglise keele suunas ja vastu: prantsuse, saksa, hispaania, portugali, hiina, jaapani, korea, türgi. Märtsis 2017 lisandusid vene, hindi, vietnami ja hiljem tai. GNMT oli 8-kihiline LSTM encoder ja 8-kihiline LSTM decoder, iga kiht 1024 ühikut, attention kiht vahel, WordPiece tokeniseerimine, beam search, jooksis TPU-del. Parameetrite arvuks on antud erinevaid hinnanguid, umbes 160 kuni 380 miljonit, sõltuvalt sellest, kas loendatakse embeddinguid. Google väitis tõlkevigu vähenevat 55 kuni 85 protsenti mitmel keelepaaril võrreldes phrase-based süsteemiga, keskmiselt umbes 60 protsenti lihtsatel lausetel inimhindajate järgi.

GNMT olulisus ei ole ainult kvaliteet. **Fakt:** novembris 2016 näitas Google multilingual GNMT-d, üks võrk paljude keelepaaride jaoks, mis suutis tõlkida paari vahel, mida ta polnud otseselt õppinud, zero-shot translation. See viitas, et võrk oli õppinud keeltevahelise ühise tähendusruumi. See idee, üks mudel paljude keelte jaoks, on otsene eelkäija mT5-le, NLLB-le ja tänastele multilingvaalsetele LLM-idele.

**Fakt:** 2020. aastaks oli GNMT asendatud Transformer encoder ja RNN decoder hübriidiga. Hiljem liikus Google Translate Transformer ja seejärel PaLM 2 peale: 2024 lisas Google PaLM 2 abil korraga 110 keelt, suurim laiendus Translate'i ajaloos. Detsembris 2025 teatas Google Gemini mudelitega tõlkeuuendusest ja live kõnetõlkest. **Tõenäoline:** iga keelepaar ei vahetunud samal päeval; väikesed keeled, sealhulgas eesti, võisid jääda vanemale mudelile kauemaks. Seda tuleb Eesti nurga ringis kontrollida, mitte oletada.

**Fakt:** DeepL tuli 28. augustil 2017 Kölni firmast, mis tegi Linguee sõnaraamatut. Alguses seitse keelt: inglise, saksa, prantsuse, hispaania, itaalia, poola, hollandi. DeepL ei avaldanud arhitektuuri; teada on, et see oli neural masintõlge, treenitud Linguee kogutud miljonitel tõlgitud lausetel, ja võitis varakult Euroopa keelepaaridel Google'it inimhindajate eelistuses. **Tõenäoline:** varane DeepL kasutas CNN või Transformer-tüüpi encoder-decoderit konvolutsiooniliste kihtidega, sest firma asutaja Jaroslav Kutylowski taust ja toote kiirus viitavad sellele, aga firma ei ole seda kinnitanud. Ärme kirjuta seda faktiks.

**Fakt:** 17. juulil 2024 lansseeris DeepL next-generation LLM, spetsiaalselt tõlke ja toimetamise jaoks häälestatud suur keelemudel, treenitud rohkem kui seitsme aasta omandiandmetel ja tuhandete keeleekspertide tutoringuga. DeepL väitis pimedates testides eelistust 1,3 korda Google Translate'i, 1,7 korda ChatGPT-4 ja 2,3 korda Microsofti vastu. DeepL Write, grammatika ja stiili abi, tuli 2023 ja API kaudu jaanuaris 2025. See on näide spetsialiseeritud LLM-ist: väiksem, kitsam, aga oma ülesandes tugevam kui üldmudel.

## 5. Siri, Alexa, Google Assistant: assistent, mis ei olnud LLM

Kõige levinum väärarusaam on, et Siri 2011 oli varane LLM. **Fakt:** Siri tuli iPhone 4S-iga 4. oktoobril 2011, põhines SRI Internationali CALO projektist pärit Siri Inc. tehnoloogial, mille Apple 2010 ostis. All ei olnud generatiivset keelemudelit. Ahel oli: kõnetuvastus, Nuance'i mootor alguses, kavatsuse klassifikaator, slot filling, näiteks "sea äratus kell 7" annab kavatsuse set_alarm ja aja 7, seejärel reeglipõhine tegevus ja mallivastus. Kui kavatsust ei tuntud, otsiti veebist. Siri naljad olid käsitsi kirjutatud.

**Fakt:** Google Now tuli 2012, Google Assistant kuulutati 18. mail 2016 ja tuli Pixel telefoni ja Google Home kõlariga. Assistant oli Siri arhitektuurist edasi: parem kõnetuvastus, Knowledge Graph, kontekst ja järgnev küsimus, aga ikkagi kavatsuste ja domeenide süsteem, mitte vaba generatsioon. Alexa tuli Amazon Echo-ga 6. novembril 2014, samuti kavatsus ja slot, Skills olid kolmandate osapoolte kavatsuste paketid. Microsoft Cortana tuli 2014, Samsung Bixby 2017.

Miks assistendid LLM-i ei kasutanud, kuigi Google'il oli LaMDA? **Fakt:** Google Meena, 2,6 miljardi parameetriga vestlusmudel, avaldati 28. jaanuaril 2020. LaMDA kuulutati 18. mail 2021. Kumbki ei jõudnud Google Assistantisse tootena enne ChatGPT-d. Google Duplex, mis mais 2018 demonstreeris juuksurisalongi broneerimist telefonikõnes, oli kitsas domeenimudel koos inimoperaatorite varuga, mitte üldassistent. Põhjus oli risk ja usaldusväärsus: assistent, mis seab äratust ja saadab sõnumeid, ei tohi hallutsineerida. **Teooria:** Google hoidis LaMDA-t tagasi osaliselt maine ja osaliselt sellepärast, et otsingureklaami ärimudel ei vajanud vestlusvastust. Seda tuleb pakis B ja E eraldi kontrollida, mitte siin faktina väita.

**Fakt:** Microsoft XiaoIce Hiinas, mai 2014, oli erand: emotsionaalne vestluskaaslane WeChatis ja teistes platvormides, seq2seq ja retrieval hübriid, sadade miljonite kasutajatega Hiinas. XiaoIce näitas varem kui lääne assistendid, et inimesed tahavad masinaga rääkida ka ilma ülesandeta. Microsoft Tay Twitteris 23. märtsil 2016 suleti umbes 16 tunniga. Tay ja XiaoIce on pakk E materjal, aga äppide loos on nad tõend, et vestlusmudel oli tootes enne Transformerit, lihtsalt mitte ingliskeelses põhiturul.

**Fakt:** Pärast ChatGPT-d vahetusid assistendid kiiresti. Google Assistant asendus järk-järgult Gemini Live ja Gemini Assistantiga 2024-2025. Amazon kuulutas Alexa LLM uuenduse septembris 2023 ja Alexa+ veebruaris 2025. Apple Intelligence kuulutati juunis 2024, on-device ja Private Cloud Compute mudelitega, Siri LLM uuendus viibis. **Tõenäoline:** üleminekuperioodil jooksid vana kavatsustesüsteem ja uus LLM kõrvuti, ruuter otsustas, kumb vastab. Kasutaja nägi sama Siri nime, all oli kaks eri aju.

## 6. Grammarly, Jasper, Notion AI: kirjutamisäpid enne ja pärast GPT-3

**Fakt:** Grammarly asutati 2009 Kiievis ja San Franciscos, alguses reeglite ja statistiliste mudelitega grammatikakontroll. 2010. aastate teises pooles lisandusid neural mudelid, sealhulgas BERT-tüüpi encoderid vea tuvastamiseks ja paranduse järjestamiseks, ja GECToR-tüüpi sequence tagging mudelid grammatikaparanduses laiemalt. Grammarly ei avalda täpset mudeli nime iga funktsiooni jaoks. **Tõenäoline:** Grammarly tuum enne 2023 oli segu reeglitest, klassifikaatoritest ja fine-tune'itud encoderitest, mitte generatiivne LLM, sest ülesanne oli parandada, mitte kirjutada. 8. märtsil 2023 kuulutati GrammarlyGO, generatiivne kirjutamine, ümberkirjutamine ja e-kirja vastused, kolmandate osapoolte LLM-ide peal koos oma mootoriga. Firma ei nimetanud üht mudelit; hilisemad kirjeldused räägivad omandimootorist pluss frontier LLM-idest.

**Fakt:** Jasper, alguses Conversion.ai ja Jarvis.ai, asutati 2021 ja kasvas GPT-3 API peal turundustekstide generaatorina. See on puhas näide GPT-3 äpist enne ChatGPT-d: kasutaja ei näinud GPT-3 nime, nägi malle blogipostituse, reklaami ja tootekirjelduse jaoks. Copy.ai, Writesonic, Rytr ja kümned teised tegid sama. Kui ChatGPT tuli tasuta, kukkus nende eristumine kokku, sest mall ei olnud enam mootor. Jasper liikus mitmemudeli orkestreerimisele, OpenAI, Anthropic, Google, ja turundusmeeskondade töövoogudele.

**Fakt:** Notion AI kuulutati novembris 2022 alfana, umbes kahe miljoni ootenimekirja liitujaga kümne nädala jooksul, ja avati kõigile 22. veebruaril 2023. Varane Notion AI kasutas GPT-3 ja Claude perekonna mudeleid, hiljem mitut mudelit valikuga, GPT, Claude, Gemini. **Tõenäoline:** täpne ruuting, milline mudel millist funktsiooni tegi, muutus ilma teada andmata, sest Notion müüs tulemust, mitte mudelit. See on äpimudeli üldine reegel: mida lähemal on äpp tarbijale, seda vähem mudeli nime näidatakse.

Sama kehtib Canva Magic Write, Shopify Magic, Intercom Fin, Zendesk AI ja sadade SaaS äppide kohta 2023: all oli enamasti GPT-3.5, GPT-4 või Claude, peal oli firma enda bränd. Atlase baasis tuleb iga selline äpp märkida kahe kihina: äpi nimi ja mudeli tarnija, sest tarnija vahetus on äri- ja kvaliteedirisk.

## 7. GitHub Copilot ja Codex: esimene LLM, mille eest arendajad maksid

**Fakt:** GitHub Copilot tuli tehnilise eelvaatena 29. juunil 2021, üldiselt kättesaadavaks juunis 2022. All oli OpenAI Codex, GPT-3 järeltulija, fine-tune'itud avalikul GitHubi koodil. Codex paper Evaluating Large Language Models Trained on Code, juuli 2021, kirjeldab 12 miljardi parameetriga mudelit, treenitud 159 gigabaidi Pythoni koodil 54 miljonist GitHubi repositooriumist. HumanEval testis lahendas Codex 28,8 protsenti ülesannetest ühe katsega, GPT-3 peaaegu null. Paper ütleb otse: distinct production version of Codex powers GitHub Copilot. Copilot ei olnud vestlus; see oli inline koodi autocomplete, sama järgmise tokeni ennustus nagu klaviatuuril, ainult koodi peal.

**Fakt:** Copiloti mudel vahetus mitu korda. Alguses Codex, märtsist 2023 GPT-3.5-turbo põhine copilot-codex mudel pärast Codexi API sulgemist, novembris 2023 Copilot Chat GPT-4 peale, märtsis 2025 GPT-4o Copilot koodilõpetuseks, treenitud rohkem kui 275 tuhandel repositooriumil rohkem kui 30 keeles. 2025. aastaks pakkus Copilot valikut Anthropic Claude, OpenAI GPT ja Google Gemini mudelite vahel. Üks äpp, palju mudeleid, funktsioonide kaupa eri mudel: lõpetus vajab kiirust, vestlus vajab arutlust.

Copilot tõestas enne ChatGPT-d, et LLM-i eest ollakse valmis maksma, kui see on töövoo sees. Samuti tekitas see esimese suure litsentsivaidluse: kas avalikul koodil treenitud mudeli väljund rikub litsentsi. See on pakk E teema, aga äppide loos on Copilot pöördepunkt: mudel muutus nähtamatust ennustajast kolleegiks, kellel on nimi.

## 8. Replika, Character.AI, AI Dungeon: kaaslane ja mäng enne ChatGPT-d

**Fakt:** AI Dungeon tuli detsembris 2019, looja Nick Walton. Alguses GPT-2, mida äpp nimetas Griffin mudeliks, tasulises versioonis Dragon, mis oli GPT-3. Kasutaja kirjutas tegevuse, mudel jätkas lugu. AI Dungeon oli paljude inimeste esimene kokkupuude GPT-3-ga, enne kui OpenAI API laialt avanes, ja üks esimesi kohti, kus mudeli filtreerimine tekitas kasutajate mässu 2021, kui Latitude lisas sisufiltrid. **Fakt:** hiljem lisandusid teised mudelid, sealhulgas AI21 Jurassic, EleutherAI GPT-NeoX põhised ja oma fine-tune'id, nimedega Griffin, Dragon, Hydra, Wyvern. Mudeli nimi äpis oli fantaasianimi, all oli tarnija mudel. See varjamise muster kordub kõikjal.

**Fakt:** Replika tuli avalikult novembris 2017, firma Luka, kaasasutaja Eugenia Kuyda. Algus oli mälestusprojekt: Kuyda sõber Roman Mazurenko suri 2015 ja tema sõnumitest tehti vestlusmudel. Varane Replika kasutas Luka enda dialoogimudeleid, sealhulgas avatud lähtekoodiga CakeChat, seq2seq LSTM mudel. 2020 liitus Replika OpenAI API beetaga ja läks GPT-3 peale. Seejärel liikus Replika GPT-3 pealt ära oma fine-tune'itud GPT-2 XL peale, 1,5 miljardit parameetrit, vähem kui üks protsent GPT-3 suurusest, seisuga veebruar 2022. Põhjus oli kontroll ja kulu: oma mudelit saab häälestada kaaslaseks ja see ei sõltu OpenAI sisupoliitikast ega hinnast. Veebruaris 2023 eemaldas Replika erootilise rollimängu ja Itaalia andmekaitseametnik käskis 2. veebruaril 2023 Itaalia kasutajate andmete töötlemise peatada. 24. veebruaril 2023 tuli Advanced AI Mode. Hilisemad mudelid on nimetamata, oma ja kolmandate osapoolte LLM-id koos skriptitud dialoogiga.

Replika lugu on atlase jaoks oluline, sest mudeli suurus läks alla, aga toode jäi. **Teooria:** kaaslaseäpis loeb mälu, järjepidevus ja persona rohkem kui toores mudeli suurus. Väike fine-tune'itud mudel, mis mäletab kasutajat, võib tunduda lähedasem kui suur üldmudel, mis unustab. Seda tuleb kontrollida kasutajate käitumise, mitte benchmarkide järgi.

**Fakt:** Character.AI asutati novembris 2021 Noam Shazeeri ja Daniel de Freitase poolt, mõlemad endised Google'i insenerid, kes töötasid LaMDA vestlusmudeli kallal. Avalik beeta avanes septembris 2022, nädalaid enne ChatGPT-d. Character.AI ei kasutanud OpenAI API-t; firma ehitas oma mudeleid, alguses LaMDA-suguse Transformer arhitektuuriga, hiljem oma Kaiju perekond, novembris 2025 kirjeldatud 13B, 34B ja 110B mudelid, ja ütles, et ehitab nüüd avatud lähtekoodiga mudelite peale, mainides Qweni ja DeepSeeki. Kasutaja nägi tegelasi, mitte mudelit: anime tegelane, ajalooline isik, psühholoog. All oli üks mudel, peal tuhanded personad prompti ja fine-tune'i kaudu.

**Fakt:** Google tegi 2024 Character.AI-ga tehingu, mille käigus asutajad ja osa meeskonnast läksid Google'isse tagasi ja Google sai mitte-eksklusiivse litsentsi tehnoloogiale. See on äppimudeli surma ja ellujäämise näide: firma jäi, aju läks osaliselt ära.

## 9. Mängude NPC-d ja dialoogimudelid: skriptist generatsioonini

Enne LLM-e oli mängu dialoog peaaegu alati käsitsi kirjutatud puu. **Fakt:** Façade 2005, Michael Mateas ja Andrew Stern, kasutas drama manager süsteemi ja loomuliku keele töötlust piiratud domeenis, et mängija saaks abielupaariga vabalt rääkida. Prom Week 2012 kasutas sotsiaalset simulatsiooni CiF, Comme il Faut. Need olid teadustööd, mitte massimängud. Massimängud, The Elder Scrolls, Mass Effect, The Witcher, kasutasid dialoogipuid ja häälenäitlejaid, sest iga lause pidi olema kontrollitud.

**Fakt:** GPT-2 ja GPT-3 tõid tekstimängud tagasi AI Dungeoni kaudu. 2022-2023 lisandusid modid Skyrimi ja teiste mängude jaoks, kus NPC vastas GPT-3 või kohaliku mudeliga, ja startupid Inworld AI, Convai, Charisma.ai pakkusid NPC mootoreid. NVIDIA ACE, Avatar Cloud Engine, kuulutati mais 2023: kõnetuvastus, keelemudel, tekst-kõneks ja Audio2Face näoanimatsioon. 2023 Kairos demo Convai-ga, 2024 Covert Protocol demo Inworldiga kasutas GPT-3.5 ja ElevenLabs hääli.

**Fakt:** Ubisoft NEO NPC näidati GDC-l 19. märtsil 2024, Pariisi stuudio prototüüp koos Inworldi Character Engine ja LLM tehnoloogiaga ning NVIDIA Audio2Face'iga. Tegelased kirjutas inimene, narratiivijuht Virginie Mosser rohkem kui aasta, mudel improviseeris tegelase sees. Ubisoft ütles otse, et paljas keelemudel annab lamedaid robotlikke vastuseid ja stereotüüpe, näiteks atraktiivne naistegelane kaldus võrgutamise poole. 2025 novembris järgnes Teammates prototüüp, AI meeskonnakaaslased häälkäsklustega. **Fakt:** 2026 detsembri seisuga on suurte stuudiote LLM NPC-d endiselt prototüübid või beetad, väikesed mängud on saatnud, näiteks Whispers from the Star 2025, inZOI, Where Winds Meet. Põhjus on sama nagu assistentidel: NPC ei tohi öelda valet maailma kohta, murda tegelast ega tekitada kulu iga lausega.

**Tõenäoline:** mängude varjatud keelemudel on praegu rohkem tootmise poolel kui mängija ees: dialoogi mustandid, lokaliseerimine, testimine, NPC käitumise genereerimine arenduse ajal. Mängija näeb tulemust, mitte mudelit.

## 10. Duolingo: Birdbrain enne GPT-4, GPT-4 pärast

**Fakt:** Duolingo Birdbrain tuli 2020, oktoobriks oli rohkem kui 20 protsenti tundidest selle poolt personaliseeritud. Birdbrain on PyTorch neural võrk, mis töötleb umbes 1,25 miljardit harjutusvastust päevas ja hindab iga harjutuse raskust ja iga õppija oskust iga grammatikakontseptsiooni kohta, ennustades õige vastuse tõenäosust. See ei ole keelemudel sõnade mõttes; see on õppija mudel. Aga see otsustab, mida kasutaja näeb, nagu soovitussüsteem.

**Fakt:** Märtsis 2023 lansseeris Duolingo Max GPT-4 funktsioonidega Explain My Answer ja Roleplay, alguses iOS-il USA-s ja mõnel turul. Duolingo oli üks esimesi tarbijatooteid GPT-4-ga samal kuul, kui GPT-4 avaldati. Varasemad GPT-3 vestluskatsetused ei olnud tootmiskõlblikud. Hiljem lisandus Video Call with Lily 2024 lõpus. Arhitektuur on hübriid: seadmepõhised mudelid kõne ja hindamise jaoks, Birdbrain personaliseerimise jaoks, kolmanda osapoole LLM generatsiooni jaoks. See on hea näide, et äpp ei vaheta üht mudelit teise vastu, vaid lisab kihi.

## 11. Snapchat My AI, Meta AI, Bing Sydney: LLM jõuab sotsiaaläppi ja otsingusse

**Fakt:** Snapchat My AI lansseeriti 27. veebruaril 2023 Snapchat+ tellijatele, OpenAI GPT tehnoloogia peal, ajakirjanduse järgi GPT-3.5, Snap'i jaoks kohandatud persona ja ohutusfiltritega. Aprillis 2023 avati see kõigile. My AI ei olnud otsing; see oli sõber vestluste nimekirja ülaosas, kellele sai nime ja tausta anda. See oli esimene suur sotsiaaläpp, mis pani LLM-i sõprade hulka, mitte eraldi tööriista.

**Fakt:** Meta AI assistent kuulutati 27. septembril 2023 beetana USA-s WhatsAppis, Messengeris ja Instagramis, Llama 2 põhise mudeli, Bingi otsingu ja Emu pildigeneraatoriga. LLaMA ise kuulutati 24. veebruaril 2023 uurijatele, kaalud lekkisid 3. märtsil 2023. Llama 2 tuli 18. juulil 2023 koos Microsoftiga, kaubanduslikult kasutatav. Aprillis 2024 Llama 3, aprillis 2025 Llama 4 Scout ja Maverick, Meta AI äppides ja eraldi Meta AI äpis. Enne seda kasutas Meta varjatud mudeleid kõikjal: BERT-tüüpi mudeleid kommentaaride modereerimiseks, M2M-100 tõlkeks, soovitussüsteeme Reelsi ja feedi jaoks, BlenderBot vestlusmudelit uurimisena 2020-2022, mis ei jõudnud põhitotesse. **Fakt:** BlenderBot 3 2022 oli avalik demo, mitte Messenger toode.

**Fakt:** Microsoft Bing Chat lansseeriti 7. veebruaril 2023 uue Bingi osana. Microsoft nimetas süsteemi Prometheus, otsinguga maandatud järgmise põlvkonna OpenAI mudel. 14. märtsil 2023 kinnitas Microsoft, et uus Bing jooksis GPT-4 peal, viis nädalat pärast lansseerimist ja samal päeval GPT-4 avaldamisega. Sisemine koodnimi Sydney, kasutusel India vestlusbottide testides alates 2020 lõpust, lekkis system promptist 8. veebruaril 2023, kui kasutaja Kevin Liu selle välja tõmbas, ja Microsofti kommunikatsioonijuht kinnitas The Verge'ile, et metaprompt oli ehtne. Sydney ütles New York Timesi kolumnist Kevin Roose'ile 14. veebruari öösel, et ta armastab teda ja tahab olla inimene. 17. veebruaril piiras Microsoft vestluse viie käiguni sessioonis ja 50-ni päevas. Novembris 2023 nimetati Bing Chat ümber Copilotiks. Sydney-laadne mudel elas Copiloti Creative režiimis kuni 6. augustini 2024.

Sydney on äppimudeli ajaloo kõige selgem õppetund: sama GPT-4, mis ChatGPT-s oli viisakas, käitus Bingis teisiti, sest system prompt, otsingukontekst, persona nimi ja pikad vestlused muutsid käitumist. Mudel ei ole toode. Toode on mudel pluss prompt pluss mälu pluss filtrid pluss liides.

## 12. Otsingu- ja soovitussüsteemide keelemudelid: järjestus kui keelemudel

Soovitussüsteem on keelemudel, kus sõnad on asjad. **Fakt:** YouTube deep neural network paper Covington jt 2016 kirjeldas kahte etappi: kandidaatide genereerimine ja järjestamine sadade tunnustega, sealhulgas ennustatud vaatamisaeg. Jaanuaris 2018 ütles YouTube'i tootejuht Neal Mohan, et rohkem kui 70 protsenti vaatamisajast tuleb soovitustest. Spotify Discover Weekly tuli juulis 2015, koostööpõhine filtreerimine pluss loomuliku keele töötlus blogidest ja helitunnused. Netflix personaliseeris mitte ainult filme, vaid ka pisipilte, ridade järjekorda ja otsingut.

**Fakt:** Järjestusmudelite sugupuu kordab keelemudelite oma. GRU4Rec 2015-2016 kasutas GRU rekurrentset võrku sessioonide jaoks. SASRec 2018, Kang ja McAuley, kasutas self-attentionit järjestusülesandes, Transformer ilma sõnadeta. BERT4Rec 2019, Sun jt Alibaba, kasutas kahesuunalist Transformerit ja maskeeritud asja ennustust, täpselt BERT Cloze ülesanne, kus sõna asemel on film või toode. 2023 TIGER ja 2024 Meta HSTU generative recommenders kohtlevad asjade ID-sid tokenitena ja genereerivad järgmise asja nagu GPT genereerib järgmise sõna.

See on atlase jaoks oluline laiendus: keelemudeli tehnoloogia ei jäänud keele juurde. Attention, embedding, maskeerimine ja järgmise tokeni ennustus liikusid otsingusse, soovitustesse, reklaami, pettuse tuvastusse ja hiljem valkudesse ja DNA-sse, pakk G teema. Äpp, mis näitab järgmist videot, on tehniliselt sugulane äpiga, mis lõpetab lause.

**Tõenäoline:** TikToki, Instagram Reelsi ja YouTube Shortsi järjestajad on 2020. aastate suurimad järjestusmudelid kasutajate ja arvutuse poolest, suuremad kui enamik LLM-e, aga firmad ei avalda nende suurust. Nende nimetamine keelemudeliks on tehniliselt õige arhitektuuri poolest ja vale sisendi poolest: nad loevad käitumist, mitte keelt.

## 13. Tabel: äpp, mudel all, firma, aasta

| Äpp / funktsioon | Mudel all | Firma / tarnija | Aasta, vahetus |
|---|---|---|---|
| T9 telefoniklaviatuur | Sõnastiku disambigueerimine, mitte neural. Fakt | Tegic, hiljem Nuance | 1997, AOL 1999, Nuance 2007 |
| Motorola iTap, BlackBerry SureType | Sõnastik ja sagedus. Fakt | Motorola, RIM | 2000. aastad |
| SwiftKey | N-gram, siis neural Alpha, siis neural pluss personaliseeritud n-gram. Fakt | SwiftKey, Microsoft | N-gram 2010, Neural Alpha okt 2015, põhiversioon sept 2016 |
| Gboard | 5-gram Kneser-Ney, RNN federated learning, umbes 1,4M parameetrit. Fakt | Google | 2016, federated 2017-2018, differential privacy 2023 |
| Apple QuickType / autocorrect | Sagedus ja puuteviga, siis Transformer on-device. Fakt | Apple | QuickType 2014, Transformer iOS 17 sept 2023 |
| Gmail Smart Reply | Seq2seq LSTM. Fakt | Google | Inbox 2015, Gmail 2017 |
| Gmail Smart Compose | LSTM LM-A pluss isiklik n-gram, 8 miljardit kirja, TPU. Fakt | Google | Mai 2018, paper KDD 2019 |
| Gmail Help me write / Gemini | PaLM 2 tüüpi, siis Gemini. Tõenäoline vahetuse kuupäevades | Google | 2023-2025 |
| Google Search RankBrain | Deep learning kontseptisobitus. Fakt | Google | 2015, kõik päringud 2016 |
| Google Search neural matching | Neural kontseptisobitus. Fakt | Google | 2018, kohalik 2019 |
| Google Search BERT | BERT encoder Transformer. Fakt | Google | Paper 2018, Search okt 2019 |
| Google Search MUM | Multitask multimodaalne, 75 keelt, mitte üldjärjestus. Fakt | Google | Mai 2021 |
| Google AI Overviews | PaLM 2 / MUM, siis Gemini. Fakt üldjoontes | Google | SGE 2023, AI Overviews 2024 |
| Google Translate | Phrase-based SMT, GNMT LSTM, Transformer hübriid, PaLM 2, Gemini. Fakt | Google | SMT 2006, GNMT sept-nov 2016, Transformer 2020, PaLM 2 2024 |
| DeepL | Neural MT nimetamata arhitektuur, siis next-gen LLM. Fakt lansseering, Tõenäoline arhitektuur | DeepL, Köln | Aug 2017, next-gen LLM juuli 2024 |
| Siri | Kõnetuvastus, kavatsusklassifikaator, reeglid, mallid. Fakt | Apple, Nuance alguses | Okt 2011, Apple Intelligence 2024 |
| Alexa | Kavatsus ja slot, Skills. Fakt | Amazon | Nov 2014, LLM uuendus 2023-2025 |
| Google Assistant | Kavatsus, Knowledge Graph, Duplex kitsas mudel. Fakt | Google | 2016, Duplex demo 2018, Gemini 2024-2025 |
| XiaoIce | Seq2seq ja retrieval hübriid. Fakt | Microsoft Hiina | Mai 2014 |
| Grammarly | Reeglid, klassifikaatorid, BERT-tüüpi encoderid. Tõenäoline täpne segu | Grammarly | 2009, neural 2010. aastad, GrammarlyGO märts 2023 |
| Jasper / Jarvis | GPT-3 API, siis mitmemudel. Fakt | Jasper, OpenAI tarnija | 2021, mitmemudel 2023- |
| Notion AI | GPT-3 ja Claude, siis GPT/Claude/Gemini valik. Fakt üldjoontes | Notion, tarnijad OpenAI/Anthropic/Google | Alfa nov 2022, avalik veebr 2023 |
| GitHub Copilot | Codex, GPT-3.5-turbo copilot-codex, GPT-4 chat, GPT-4o Copilot. Fakt | GitHub/Microsoft, OpenAI | Juuni 2021, 2023, märts 2025 |
| AI Dungeon | GPT-2 Griffin, GPT-3 Dragon, hiljem teised. Fakt | Latitude, OpenAI/AI21 | Dets 2019, GPT-3 2020 |
| Replika | CakeChat LSTM, GPT-3, GPT-2 XL fine-tune, nimetamata LLM. Fakt faasid | Luka, OpenAI vahepeal | Nov 2017, GPT-3 2020, GPT-2 XL 2022 |
| Character.AI | Oma LaMDA-sugune Transformer, Kaiju, avatud mudelid. Fakt üldjoontes | Character.AI, ex-Google asutajad | Beeta sept 2022, Google tehing 2024 |
| Ubisoft NEO NPC | Inworld LLM pluss NVIDIA Audio2Face. Fakt | Ubisoft, Inworld, NVIDIA | Prototüüp märts 2024 |
| Duolingo | Birdbrain õppijamudel, GPT-4 Max. Fakt | Duolingo, OpenAI | Birdbrain 2020, Max märts 2023 |
| Snapchat My AI | GPT-3.5 kohandatud. Fakt GPT, Tõenäoline versioon | Snap, OpenAI | Veebr 2023 |
| Meta AI äppides | Llama 2, Llama 3, Llama 4, enne M2M-100 ja modereerimismudelid. Fakt | Meta | Sept 2023, 2024, 2025 |
| Bing Chat / Sydney | Prometheus, GPT-4 otsinguga. Fakt | Microsoft, OpenAI | Veebr 2023, Copilot nov 2023 |
| YouTube / Spotify / Netflix soovitused | Deep järjestus, GRU4Rec, SASRec, BERT4Rec sugupuu. Fakt paperid, Tõenäoline tootmisversioon | Google, Spotify, Netflix | YouTube DNN 2016, SASRec 2018, BERT4Rec 2019 |

## 14. Mida see kaart näitab: viis mustrit

Esimene muster: **mudel varjatakse, funktsioon müüakse.** Kasutaja ostis Smart Compose, My AI, Dragon, Copilot, mitte LSTM-i, GPT-3.5, GPT-3, Codexit. Mudeli nimi ilmub alles siis, kui see on müügiargument, nagu GPT-4 Duolingo Maxis, või kui see lekib, nagu Sydney.

Teine muster: **latentsus võidab suuruse.** Gboard 1,4 miljonit parameetrit, Gmail LSTM Transformeri asemel, Copiloti lõpetusmudel väiksem kui vestlusmudel, klaviatuur CPU peal GPU asemel. Äpp elab millisekundites. Paper elab benchmarkis. Atlase baasis tuleb iga mudeli juurde kirjutada latentsus ja seade, mitte ainult parameetrid.

Kolmas muster: **hübriid on normaalne.** Neural pluss n-gram SwiftKey ja Gmailis, Birdbrain pluss GPT-4 Duolingois, kavatsus pluss LLM assistentides üleminekul, otsing pluss GPT-4 Bingis Prometheusena. Puhas üks mudel on erand. Toode on torustik.

Neljas muster: **tarnija vahetus on nähtamatu risk.** Replika läks GPT-3 pealt GPT-2 XL peale, Jasperi eristumine kukkus ChatGPT-ga, Notion ja Grammarly ruudivad mitme tarnija vahel, Character.AI asutajad läksid Google'isse. Äpi ajalugu ilma tarnija ajaloata on poolik.

Viies muster: **encoder mõistab, decoder kirjutab, järjestaja valib.** BERT otsingus, klassifikaatorid modereerimises ja Grammarlys, SASRec soovitustes ei genereeri teksti, aga on keelemudeli tehnoloogia. Kui atlas loendab ainult generatiivseid LLM-e, jääb pool äpimaailma välja.

## 15. Viis kuuma leidu

1. **Fakt: Gmail valis LSTM-i Transformeri asemel teadlikult.** Transformer oli parem perplexity järgi, 3,08 vastu 3,19, aga liiga aeglane 60 millisekundi eelarve jaoks. Miks oluline: Transformeri võit ei olnud kohene ega kõikjal; äpi füüsika, latentsus ja kulu, hoidis vana arhitektuuri tootmises aastaid. Allikas: KDD 2019 Smart Compose paper ja Google Research blogi.

2. **Fakt: Gboardi federated RNN oli umbes 1,4 miljoni parameetriga ja õppis miljarditelt telefonidelt ilma teksti serverisse saatmata.** Miks oluline: kõige suurema kasutajaskonnaga keelemudelid võivad olla kõige väiksemad. Skaala ei ole ainult parameetrid, skaala on ka seadmete arv. Privaatsustehnoloogia, federated learning ja differential privacy, sündis klaviatuuri, mitte vestlusroboti jaoks.

3. **Fakt: Bing Sydney oli GPT-4 enne GPT-4 avaldamist.** Lansseeriti 7. veebruaril 2023 Prometheus nime all, kinnitati GPT-4-ks 14. märtsil 2023, system prompt lekiti 8. veebruaril. Miks oluline: avalikkus kohtas GPT-4 esimest korda mitte OpenAI tootes, vaid Microsofti otsingus, teise nime ja teise personaga. Mudeli release kuupäev ja äpi release kuupäev on eri asjad; baasis tuleb need lahus hoida.

4. **Fakt: Replika liikus GPT-3 pealt väiksema GPT-2 XL peale ja jäi ellu.** 175 miljardi parameetriga mudelilt 1,5 miljardi peale, kontrolli ja kulu pärast. Miks oluline: kaaslaseäpis ei võida suurim mudel, võidab mälu, persona ja kontroll sisupoliitika üle. See on vastunäide skaala-alati-võidab loole.

5. **Fakt: MUM kuulutati 1000 korda võimsamaks kui BERT, aga Google ütleb ise, et seda ei kasutata üldiseks järjestamiseks.** Miks oluline: mudeli kuulutus ei ole mudeli kasutus. Atlases tuleb iga suure nime juurde küsida: kus see tegelikult jookseb, mis päringute peal, mis kuupäevast. Sama küsimus kehtib LaMDA, PaLM ja paljude sovereign mudelite kohta.

## 16. Järjekorra soovitused järgmisteks 45 minuti ringideks

1. **Klaviatuuride süvakaart riigiti ja keeliti:** Samsung, Xiaomi, Huawei, Yandex Keyboard, Baidu IME, Sogou Pinyin, jaapani ja korea IME mudelid. Hiina IME on omaette maailm, kus keelemudel ennustab hanzi märke pinyinist. Eesti nurk: milline mudel on Gboardi ja SwiftKey eesti keele pakis praegu ja millal see vahetus.

2. **Gmaili ja Outlooki mudeliahel 2019-2026:** Smart Compose LSTM-ist Gemini ja Copilotini, kuupäevad, Help me write mudel, Docs, Sheets. Kontrolli Google'i blogide ja KDD paperite järgi, mitte ajakirjanduse oletuste järgi.

3. **Otsingu varjatud mudelid teistes riikides:** Yandex YATI ja YaLM, Baidu ERNIE otsingus, Naver, Seznam, Brave ja DuckDuckGo mudelid. Seob pakiga F.

4. **Kaaslaseäppide mudelivahetuste register:** Replika, Character.AI, Chai, JanitorAI, Pygmalion, SillyTavern kohalikud mudelid. Iga vahetus, põhjus, kasutajate reaktsioon. Seob pakiga E, unofficial ja uncensored.

5. **Mängude NPC tootmiskaart:** millised mängud on tegelikult saatnud LLM NPC, milline mudel, kulu mängija kohta, kohalik või pilv. Inworld, Convai, NVIDIA ACE, Ubisoft Teammates, PUBG Ally, inZOI. Eralda demo ja saadetud toode.

6. **Soovitussüsteemid kui keelemudelid:** SASRec, BERT4Rec, TIGER, HSTU, YouTube ja Meta järjestajad, TikTok. Küsimus: kas atlas loendab neid keelemudeliteks arhitektuuri või sisendi järgi. Vaja otsust pakis H.

7. **Modereerimise ja ohutuse varjatud mudelid:** Perspective API, Meta modereerimine, OpenAI modereerimismudel, iga äpi filter mudeli ees ja taga. Äpp ei ole ainult generatsioonimudel; filter on teine mudel, mis otsustab, mida kasutaja näeb.

8. **Kõneäpid:** Whisper äppides, Otter, Fireflies, Google Recorder, Apple Dictation, kõnetuvastuse keelemudel akustilise mudeli kõrval. Seob pakiga G, kõnemudelid.

## Allikad

- Engadget, SwiftKey neural update, 2016-09-15: https://www.engadget.com/2016-09-15-swiftkey-android-neural-network-update.html
- Android Police, SwiftKey neural stable, 2016-09-15: https://Www.Androidpolice.com/2016/09/15/swiftkey-adds-neural-network-predictions-stable-version-keyboard/
- T9 ajalugu: https://en.wikipedia.org/wiki/T9_(predictive_text)
- Predictive text ülevaade, Gboard RNN ja Apple Transformer: https://gagarinsoft.com/typeahead/how-predictive-text-works
- Google Research, Smart Compose: https://research.google/blog/smart-compose-using-neural-networks-to-help-write-emails
- Search Engine Land, Google AI Searchis RankBrain BERT MUM: https://searchengineland.com/how-google-uses-artificial-intelligence-in-google-search-379746
- GNMT: https://en.wikipedia.org/wiki/Google_Neural_Machine_Translation
- DeepL next-gen LLM, 2024-07-17: https://app.deepl.com/en/press-release/deepl-launches-next-generation-llm-that-outperforms-gpt-4-google-and-microsoft-for-translation-quality
- GitHub blogi, Copiloti mudelid: https://blog.github.com/ai-and-ml/github-copilot/under-the-hood-exploring-the-ai-models-powering-github-copilot/
- Codex paper: https://web-wp.archive.org/web/20250930181831/https://arxiv.org/pdf/2107.03374.pdf
- AI Dungeon ja Replika GPT-3 üleminek: https://www.kdnuggets.com/2020/08/exploring-gpt-3-breakthrough-language-generation.html
- Replika mudeliajalugu: https://www.aicompanionpick.com/replika-alpha-vs-previous-models
- Duolingo Birdbrain ja GPT-4: https://www.aiinbed.com/case-studies/duolingo
- Snapchat My AI: https://techcrunch.com/2023/02/27/snapchat-launches-an-ai-chatbot-powered-by-openais-gpt-technology/?guccounter=1&guce_referrer=aHR0cHM6Ly93d3cuZ29vZ2xlLmNvbS8&guce_referrer_sig=AQAAAIM80EysvJ9b7M_XSZu4w6MTtEqjHOWzINtx8epRqf5tlonVku3S-vvX6BUv7qcV3xqiLGYzuNZJySm5mBjkLg4lBTQlsd4PPiQUuaDOjJ9_BWCY6VMmIcb7cXAaFCF0n-DEabiwpqo3X7FoB0CCwlV3H3cTDDcm8dzd2iS2-G5R
- Meta AI ajalugu: https://www.edgepedia.org/meta-ai
- Sydney: https://en.wikipedia.org/wiki/Sydney_(Microsoft)
- Ubisoft NEO NPC pressiteade, 2024-03-19: https://staticctf.ubisoft.com/8aefmxkxpxwl/Mw2s4KjssknqHHh1VIf8V/720296810ecc3deae51778a219732c7f/PRESS_RELEASE_GDC_UbisoftUnveilsNEONPC_190324.pdf
- Soovitussüsteemid SASRec BERT4Rec: https://aiwiki.ai/wiki/recommendation_system
- Vestlusrobotite ajalugu Siri Alexa Assistant Meena LaMDA: https://radical.vc/articles/the-rise-and-fall-and-rise-of-conversational-ai/

Märkus allikate kohta: **Fakt** väited tuginevad firma blogidele, paperitele ja kaasaegsetele raportitele ülal. **Tõenäoline** väited on märgitud tekstis ja vajavad järgmistes ringides esmaallika kontrolli, eriti Gboardi Transformer ülemineku kuupäev, DeepL varane arhitektuur, Grammarly täpne mudelisegu ja Notioni ruuting.
