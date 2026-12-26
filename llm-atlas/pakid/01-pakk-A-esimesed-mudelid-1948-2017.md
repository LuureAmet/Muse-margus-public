# Pakk A — Esimesed keelemudelid 1948–2017: Shannonist Transformerini

Kuupäev: 2026-12-14. Autor: Muse rapid-tööline, Marguse LLM/keelemudelite atlas.
Sildid: **Fakt** = allikaga kinnitatud. **Tõenäoline** = tugev järeldus, otsene tõend puudub või on kaudne. **Teooria** = tõlgendus, mida tuleb veel kontrollida.

## Lühidalt, märgitud lühidalt

**Fakt:** Keelemudel ei sündinud ChatGPT-ga ega isegi Transformeriga. Tema ülesanne pandi paika 1948–1951 Bell Labsis: ennusta järgmine sümbol eelmiste põhjal ja mõõda, kui üllatav tekst on. Järgmised 55 aastat olid peamiselt üks ja sama idee paremate loendustabelitega: n-gram mudelid kõnetuvastuses ja masintõlkes. 2003 asendas Bengio meeskond Montrealis loendustabeli närvivõrguga, mis õpib sõnade vektorid koos ennustamisega. 2013 tegi Google selle idee odavaks (word2vec), 2014 õppisid kaks LSTM-võrku tõlkima otsast lõpuni ja attention õppis tagasi vaatama. 12. juunil 2017 viskas Google'i kaheksa autorit korduvuse üldse ära ja jättis alles ainult attentioni: Transformer, 65 miljonit parameetrit baasmudelis, 213 miljonit suures.

**Fakt:** Kogu selle aja oli keelemudel enamasti varjatud osa teisest tootest: dikteerimisprogrammis, tõlkemootoris, otsingus, klaviatuuris, assistendis. Inimene ei näinud mudelit, ta nägi äppi. See on selle paki kõige tähtsam joon: firmade ajalugu tuleb lugeda äppide kaudu.

**Tõenäoline:** Laborite arv kasvas lainetena, mitte sujuvalt. 1948–1970: üksikud kohad (Bell Labs, MIT, Stanford, IBM). 1970–1990: umbes kümmekond tõsist kõne- ja tõlkegruppi, peamiselt USA-s, pluss mõned Euroopas. 1990–2010: kümned ülikoolid ja firmad, sest statistiline meetod levis ja andmeid tuli juurde. 2010–2017: sadade kaupa meeskondi, sest närvivõrgud, GPU-d ja avatud kood tegid sisenemise odavaks. Täpne loendus sõltub definitsioonist; allpool on iga arvu juures meetod kirjas.

## 1. Piir: mis on keelemudel ja mis ei ole

Keelemudel on süsteem, mis annab tekstijadale tõenäosuse: kui tõenäoline on see sõna, täht või token eelmiste järel. Sellest ühest oskusest tuleb peaaegu kõik muu. Kui mudel teab, mis sõna tuleb tõenäoliselt järgmisena, saab ta teksti jätkata, vigast teksti parandada, kõnetuvastuses õige variandi valida ja tõlkes voolava lause eelistada kohmakale.

**Fakt:** ELIZA (1966) ei ole keelemudel. Ta ei anna tõenäosusi ega õpi andmetest. Ta otsib käsitsi kirjutatud mustreid ja peegeldab kasutaja lause küsimusena tagasi. Sama kehtib enamiku varaste chatbotide kohta. Nad kuuluvad siia pakki ainult piiri näitamiseks ja selleks, et hiljem mitte segada vestlusprogrammi ajalugu keelemudeli ajalooga.

**Fakt:** Ka embedding ehk sõnavektor ei ole ise keelemudel. word2vec, GloVe ja fastText õpivad iga sõna jaoks numbrirea. Need on keelemudeli sugulased ja tööriistad, mitte ennustajad samas mõttes. Aga ilma nendeta ei oleks hilisemaid mudeleid sündinud, seepärast on nad siin sees, selgelt märgituna.

**Teooria:** Atlase jaoks on kasulik hoida kolm liini eraldi: (1) tõenäosusmudelid, mis ennustavad järgmist üksust; (2) esitusmudelid, mis õpivad sõnade ja lausete vektoreid; (3) vestlusprogrammid, mis kasutavad reegleid, otsingut või hiljem keelemudelit. Paljud segadused tulevad sellest, et kõiki kolme nimetatakse tagantjärele ühtemoodi "AI-ks".

Allikad: https://hoshank.vercel.app/books/language-models/01-from-shannon-to-ngrams/ ; https://www.geschichte-der-informatik.de/articles/chatbots_before_chatgpt/

## 2. Shannon, Bell Labs, 1948 ja 1951: ülesanne ja mõõt

**Fakt:** Claude Shannon töötas USA-s Bell Labsis, telefonifirma AT&T uurimislaboris. Juulis ja oktoobris 1948 ilmus Bell System Technical Journalis "A Mathematical Theory of Communication". Shannon käsitles teksti statistilise protsessina: allikas saadab sümboleid ükshaaval ja iga sümboli tõenäosus sõltub eelmistest. Ta andis mõõdu nimega entroopia: kui üllatav on keskmine järgmine sümbol, mõõdetuna bittides.

**Fakt:** Samas artiklis näitas Shannon "lähendusi inglise keelele". Esimene aste: juhuslikud tähed. Järgmine: tähed inglise keele sagedusega. Siis tähepaarid, kolmikud, sõnad ja sõnapaarid. Mida rohkem statistikat mudel arvestab, seda rohkem näeb juhuslikult genereeritud tekst välja nagu päris inglise keel. See on generatiivse keelemudeli idee algkuju: vali järgmine sümbol tõenäosuste järgi, korda.

**Fakt:** 1951 ilmus "Prediction and Entropy of Printed English". Shannon lasi inimestel arvata järgmist tähte, kui eelmine tekst oli näha, ja hindas selle põhjal inglise keele entroopiat. Tulemus: pika konteksti korral umbes üks bitt tähe kohta, redundants umbes 75 protsenti. Lihtsamalt: inglise tekst on väga ennustatav. Suur osa sellest, mida kirjutame, on keele struktuuri poolt juba ette määratud.

**Fakt:** Varasem versioon sellest mõttest oli 1945. aasta salajases krüptograafia memorandumis ja ilmus avalikult 1949. aastal pealkirjaga "Communication Theory of Secrecy Systems". Keelemudeli esimene kasutus ei olnud vestlus ega kirjandus. See oli šifrite ja side küsimus: kui ennustatav on keel, siis kui palju teavet tekst tegelikult kannab ja kui palju on kordust.

**Tõenäoline:** Shannoni kõige kestvam panus ei olnud üks mudel, vaid kaks asja koos: ülesanne (ennusta järgmist) ja mõõt (kui hästi sa ennustad). Hilisem perplexity, millega keelemudeleid siiani võrreldakse, on selle mõõdu otsene järeltulija. Iga hilisem mudel, ka kõige suurem, teeb treeningus sisuliselt sama mängu: arva järgmine token ära, saa karistus üllatuse eest.

**Fakt:** Firma ja riik: Bell Labs, USA. Äpp: otsest tarbijaäppi ei olnud. Kasutus oli sideinseneeria ja krüptograafia. Laborite arv sel hetkel: üks keskne koht, kus idee formuleeriti, kuigi statistilist keeleuurimist tehti ka mujal.

Allikad: https://sites.socsci.uci.edu/~rfutrell/readings/shannon1951prediction.pdf ; https://hoshank.vercel.app/books/language-models/01-from-shannon-to-ngrams/ ; https://secsig.org/research-library/computer-science/information-theory/

## 3. Markov, n-gram ja loendamise ajastu

**Fakt:** N-gram mudel on Shannoni idee kõige lihtsam töövorm. Bigram vaatab ühte eelmist sõna, trigram kahte, 5-gram nelja. Tõenäosused saadakse loendamisest: mitu korda see sõnajada korpuses esines, jagatud sellega, mitu korda esines selle algus. Nimi tuleb Markov'i ahelast: järgmine olek sõltub ainult piiratud arvust eelmistest olekutest, mitte kogu ajaloost.

**Fakt:** N-gram mudeli tugevus on lihtsus ja kiirus. Nõrkus on samuti selge. Esiteks ei näe ta kaugele: trigram ei mäleta lause algust. Teiseks ei tunne ta sõnade sarnasust: "kass" ja "kiisu" on tema jaoks sama erinevad kui "kass" ja "karburaator", kui loendused seda ei näita. Kolmandaks plahvatab võimalike jadade arv: 100 000 sõna suuruse sõnavara korral on kümne sõna jadadel umbes 10 astmel 50 võimalust. Ükski korpus ei kata seda.

**Fakt:** Selle plahvatuse vastu leiutati smoothing ehk silumine: osa tõenäosusest antakse nägemata jadadele, et mudel ei ütleks kunagi "võimatu" asja kohta, mis lihtsalt ei juhtunud treeningtekstis olema. Tuntud nimed on Kneser-Ney silumine (1990. aastad, Saksamaa) ja hiljem Google'i Stupid Backoff (2007), mis oli meelega lihtne, sest andmeid oli nii palju, et keerukas silumine tasus vähem ära.

**Fakt:** 2006 avaldas Google Web 1T 5-gram korpuse: umbes 1,025 triljonit tokenit veebitekstist, 95 miljardit lauset, 13,6 miljonit erinevat sõna, 1,18 miljardit erinevat 5-grammi. Andmed koguti 2006. aasta jaanuaris ja anti uurijatele Linguistic Data Consortiumi kaudu. Autorid Thorsten Brants ja Alex Franz töötasid Google'i masintõlke meeskonnas, USA-s.

**Fakt:** 2007 kirjeldas sama Google'i meeskond mudeleid kuni 2 triljoni tokeni ja 300 miljardi n-grammini. See on loendamise ajastu tipp: mudel ei ole närvivõrk, vaid hiiglaslik tabel koos kiire otsinguga. Kasutus: Google Translate'i inglise keele mudel, kõnetuvastus, õigekirja parandus, otsing.

**Tõenäoline:** Google'i triljoni sõna õppetund oli sama, mis hiljem LLM-ide õppetund, ainult varasemas vormis: rohkem andmeid võidab sageli targemat valemit. Brants ja Franz ütlesid selle välja lihtsalt: ei ole sellist andmeid nagu rohkem andmeid. See lause liigub läbi kogu atlase.

Allikad: https://catalog.ldc.upenn.edu/docs/LDC2006T13/readme.txt ; https://www.norvig.com/ngrams/ch14.pdf ; https://www.kdnuggets.com/news/2006/n15/30i.html

## 4. IBM, Jelinek ja kõnetuvastus: keelemudel saab töökoha

**Fakt:** 1971 pani IBM kokku töörühma, mis soovitas luua pideva kõnetuvastuse grupi. 1972 alustas see grupp IBM Thomas J. Watson Research Centeris, USA-s, Frederick Jelineki juhtimisel. Jelinek oli Tšehhi päritolu USA teadlane, kes tuli Cornellist. Samal ajal käivitas USA kaitseministeeriumi ARPA kõnemõistmise programmi, kus osalesid muu hulgas Carnegie Mellon, BBN ja SRI.

**Fakt:** Jelineki grupp pööras kõnetuvastuse statistiliseks dekodeerimiseks. Küsimus ei olnud "millist reeglit grammatika ütleb", vaid "milline sõnajada on selle heli korral kõige tõenäolisem". Selleks on vaja kahte mudelit: akustilist mudelit, mis ütleb, kuidas sõnad kõlavad, ja keelemudelit, mis ütleb, millised sõnajadad on üldse tõenäolised. IBM-i grupp võttis kasutusele just need terminid: acoustic model ja language model. Ka perplexity kui ülesande raskuse mõõt tuli sellest ringist.

**Fakt:** Umbes 1978 hakkas grupp ehitama Tangora süsteemi: 5000 sõna sõnavara, trigram-keelemudel, HMM akustiline mudel, IBM-i sisekirjavahetuse laused. Hiljem kasvas sõnavara umbes 20 000 sõnani. Tangora oli dikteerimismasin: inimene rääkis pausidega sõnade vahel, masin kirjutas. See oli laborisüsteem, mitte massitoode, aga ta näitas, et statistiline tee töötab päris tekstil.

**Fakt:** HMM ehk varjatud Markovi mudel sai 1980. aastatel kõnetuvastuse põhitööriistaks. Matemaatika tuli Leonard Baumilt 1960. aastate lõpus. Carnegie Mellonis kasutasid James Baker ja Janet Baker HMM-i kõne jaoks; IBM avastas rakenduse iseseisvalt. HMM ühendas heli, häälikud ja sõnad üheks tõenäosusmudeliks.

**Fakt:** Dragon Systems asutati 1982 USA-s James ja Janet Bakeri poolt, kes olid varem IBM-is töötanud. Juunis 1997 tuli Dragon NaturallySpeaking: esimene massitoode, mis tundis ära pidevat kõnet ilma sõnadevaheliste pausideta, sõnavara umbes 23 000 sõna. IBM vastas augustis 1997 ViaVoice'iga. Aasta lõpuks oli kahe firma peale müüdud üle 75 000 koopia. See on hetk, mil keelemudel jõudis poeriiulile, kuigi karbil ei seisnud sõna "keelemudel".

**Fakt:** Dragon müüdi 2000. aastal Belgia firmale Lernout and Hauspie, mis läks pankrotti. Õigused liikusid ScanSoftile, mis võttis 2005 nimeks Nuance. Nuance'ist sai kõnetehnoloogia suurim müüja: telefonide automaatvastajad, autode hääljuhtimine, hiljem Siri kõnetuvastus. Microsoft ostis Nuance'i 2021–2022 umbes 19,7 miljardi dollari eest. Üks sugupuu näitab kogu ajastu mustrit: ülikool, suur labor, idufirma, pankrot, koondumine ühe katuse alla.

**Tõenäoline:** 1980. aastate lõpuks tegeles tõsise statistilise kõnetuvastusega maailmas umbes 10–20 gruppi: IBM, Dragon, BBN, SRI, Carnegie Mellon, MIT, AT&T Bell Labs, Philips (Holland), CSELT (Itaalia), Cambridge (Suurbritannia) ja mõned Jaapani laborid. Meetod: nimetatud siin ja allikates kui tooteni või tugeva süsteemini jõudnud. See ei loe kõiki ülikoolikursusi ega paberil jäänud ideid.

Allikad: https://preview.aclanthology.org/credits/J09-4004.pdf ; https://en.wikipedia.org/wiki/Frederick_Jelinek ; https://en.wikipedia.org/wiki/speech-to-text ; https://www.technologyreview.com/1998/09/01/236899/enter-the-dragon/amp/

## 5. Statistiline masintõlge: sama mudel, teine töö

**Fakt:** Masintõlge oli üks esimesi arvutite rakendusi. 7. jaanuaril 1954 näitasid Georgetowni ülikool ja IBM New Yorgis süsteemi, mis tõlkis 60 valitud vene lauset inglise keelde. Sõnavara oli 250 sõna ja reegleid kuus. Demo oli korraldatud nii, et see õnnestuks. Järgmised aastakümned valitsesid käsitsi kirjutatud reeglid ja tulemused jäid nõrgaks.

**Fakt:** 1949 oli Warren Weaver juba soovitanud tõlget käsitleda nagu šifri lahtimuukimist ja kasutada Shannoni infoteooriat. Idee jäi ootama andmeid ja arvutusvõimsust. 1980. aastate lõpus ja 1990. aastate alguses võttis IBM Watsoni meeskond selle uuesti üles: Peter Brown, Stephen Della Pietra, Vincent Della Pietra, Robert Mercer ja teised. Süsteemi nimi oli Candide. Andmed olid Kanada parlamendi Hansardi inglise-prantsuse protokollid.

**Fakt:** IBM Models 1–5 (1993) õppisid sõnade vastavusi paralleeltekstist. Tõlge valiti nii: iga inglise lause on võimalik tõlge, vali see, mille tõenäosus on suurim. Selle tõenäosuse üks osa on inglise keele mudel: voolav lause võidab kohmaka. Teine osa on tõlkemudel: sõnad peavad vastama lähtele. See on Jelineki kõnetuvastuse valem uues kohas: heli asemel on prantsuse lause.

**Fakt:** 2003 tuli fraasipõhine statistiline tõlge: Philipp Koehn, Franz Josef Och ja Daniel Marcu. Üksikute sõnade asemel tõlgiti sõnatükke. Och liikus RWTH Aachenist (Saksamaa) Google'isse. 28. aprillil 2006 avas Google Translate statistilise araabia-inglise tõlke. 2007 tuli avatud lähtekoodiga Moses (Koehn ja teised, Edinburgh), millest sai uurijate standardtööriist.

**Fakt:** Fraasipõhine süsteem töötas Google Translate'is 2016. aastani, Microsoft Translatoris samuti 2016. aastani, Yandexis hübriidina 2017. aastani. See tähendab: umbes kümme aastat tõlkis maailma kõige kasutatum tõlketeenistus n-gram keelemudeli ja fraasitabelitega. Kasutaja nägi äppi, sees oli loendamine.

**Tõenäoline:** Tõlge oli keelemudelile parem kool kui vestlus. Tõlkes on õige vastus olemas ja viga on mõõdetav. Vestluses ei ole ühte õiget vastust. Seepärast tulid peaaegu kõik suured arhitektuurihüpped enne 2017. aastat tõlke kaudu: seq2seq, attention ja Transformer ise.

Allikad: https://en.wikipedia.org/wiki/Statistical_machine_translation ; https://www.edgechat.ai/statistical-machine-translation. ; https://www.aieti.eu/enti/machine_translation_ENG/entry.html

## 6. Piiripealsed vestlusprogrammid: ELIZA, PARRY, Jabberwacky, Cleverbot

**Fakt:** ELIZA kirjutas Joseph Weizenbaum MIT-s 1964–1966. Kuulsaim skript DOCTOR mängis Rogeriani psühhoterapeuti: leia võtmesõna, peegelda lause küsimuseks. Programm jooksis IBM 7094 peal ajajagamisega ja inimesed rääkisid temaga teleprinteri kaudu. Weizenbaum ise oli häiritud, kui kergesti inimesed omistasid programmile mõistmist. Sellest tuleb mõiste ELIZA efekt: sorav väljund ei ole tõend arusaamisest.

**Fakt:** PARRY kirjutas psühhiaater Kenneth Colby Stanfordi tehisintellekti laboris, valmis 1972. PARRY mängis paranoilist patsienti ja tal oli sisemine seisund: hirmu, viha ja umbusu arvud, mis muutusid vestluse käigus. 18. septembril 1972 ühendati ELIZA DOCTOR ja PARRY ARPANETi kaudu omavahel rääkima. Transkript ilmus RFC 439-na. Kaks reeglitel töötavat programmi vestlesid võrgus, kumbki ei mõistnud teist.

**Fakt:** A.L.I.C.E. (1995, Richard Wallace, USA) kasutas AIML reegleid, kümneid tuhandeid mustreid. Jabberwacky oli teine tee: Briti programmeerija Rollo Carpenter alustas ideega 1982 Sinclair ZX81 peal, pani selle veebi 1997. Jabberwacky ei kasutanud käsitsi kirjutatud reegleid. Ta salvestas, mida inimesed talle kirjutasid, ja vastas uutele kasutajatele varasemate kasutajate lausetega sarnases olukorras. 2008 sai sellest Cleverbot.

**Tõenäoline:** Jabberwacky ja Cleverbot on atlases huvitav vahevorm: mitte keelemudel, sest nad ei genereeri uut lauset tõenäosuste järgi, vaid otsivad salvestatud vastuste hulgast. Aga nad õppisid rahva käest ja paranesid andmetega. Idee, et vestlus ise on treeningandmed, oli umbes kümme aastat varajane. Sama idee tuli tagasi XiaoIce'i ja hiljem RLHF-i kaudu, kuigi tehnika oli teine.

**Fakt:** Loebneri auhind, iga-aastane Turingi testi võistlus alates 1991, hoidis reeglipõhiseid vestlusprogramme elus veel siis, kui uurimistöö oli mujale liikunud. SmarterChild (2001, AOL Instant Messenger) rääkis miljonite teismelistega, aga tema taga olid reeglid ja andmebaasiotsingud, mitte keelemudel.

Allikad: https://www.geschichte-der-informatik.de/articles/chatbots_before_chatgpt/ ; https://www.paperchat.co/blog/history-of-chatbots-eliza-to-llms

## 7. Bengio 2003: närvivõrk asendab tabeli

**Fakt:** Veebruaris 2003 ilmus Journal of Machine Learning Researchis Yoshua Bengio, Réjean Ducharme, Pascal Vincenti ja Christian Jauvini "A Neural Probabilistic Language Model". Meeskond oli Université de Montréal, Kanada. Esimene versioon esitati NIPS 2000 konverentsil.

**Fakt:** Mudeli kolm liigutust: (1) igale sõnale õpitakse numbrirea ehk vektor, katsetes 30, 60 või 100 mõõdet, sõnavara umbes 17 000 sõna; (2) järgmise sõna tõenäosus arvutatakse närvivõrguga eelmiste sõnade vektoritest, katsetes kuni viis sõna konteksti; (3) vektorid ja võrgu kaalud õpitakse koos, ühe treeninguga. Sarnased sõnad saavad sarnased vektorid, sest nad aitavad ennustada sarnaseid jätke. Seda ei öelda mudelile ette, see tekib ülesandest.

**Fakt:** Andmed olid Brown korpus (umbes 1,18 miljonit sõna) ja Associated Pressi uudised 1995–1996 (umbes 14 miljonit treeningsõna). Parim närvimudel võitis parimat silutud n-gram mudelit perplexity järgi umbes 24 protsenti Brownil koos trigrammiga segatuna ja umbes 8 protsenti AP uudistel. Hind oli kõrge: viis läbimist AP andmetest võttis umbes kolm nädalat 40 protsessoril ja 99,7 protsenti arvutusest läks väljundkihti, mis hindab kõiki sõnavara sõnu korraga. Suurima võrgu suurus oli umbes 100 megabaiti, parameetreid suurusjärgus 12 miljonit.

**Fakt:** Bengio mudel ei jõudnud kohe äppi. Ta oli liiga aeglane treenida ja liiga aeglane kasutada võrreldes tabeliga. Aga ta näitas, et tabeli saab asendada funktsiooniga, mis üldistab nägemata lausetele. Kõik hilisemad närvi-keelemudelid on selle idee järeltulijad, ka Transformer: embedding-tabel sisendis, softmax väljundis, treening järgmise sõna ennustamisega.

**Tõenäoline:** 2003–2010 oli närvi-keelemudel väike uurimisvaldkond: Montreal, mõned Euroopa ja USA grupid, kõnetuvastuse laborid, kes proovisid närvimudelit n-grami kõrvale segada. Meetod: avaldatud tööde ja tuntud laborite järgi, mitte ametliku registri järgi. Plahvatus tuli alles siis, kui arvutus muutus odavaks ja keegi tegi treeningu kiireks.

Allikad: https://hoshank.vercel.app/books/language-models/01-from-shannon-to-ngrams/ ; https://elemedex.maurosantelli.com.ar/en/dex/neural-lm/ ; https://www.chriswirz.com/reviews/neural-probabilistic-language-model-bengio/index.html

## 8. RNN, LSTM ja Mikolov: mudel mäletab järjekorda

**Fakt:** Korduvvõrk ehk RNN loeb teksti ükshaaval ja kannab varjatud seisundit edasi. Jeffrey Elman näitas 1990, et selline võrk õpib sõnade järjekorra mustreid. Probleem oli treening: pika jada korral gradient kas kahaneb olematuks või plahvatab. Võrk unustab kauge mineviku.

**Fakt:** LSTM ehk Long Short-Term Memory avaldasid Sepp Hochreiter ja Jürgen Schmidhuber 1997, Saksamaa ja Šveitsi ringkonnast. LSTM-il on eraldi mäluvoog ja väravad, mis otsustavad, mida meelde jätta, mida unustada ja mida välja lugeda. See lahendas pika sõltuvuse probleemi piisavalt hästi, et sellest sai järgmise kahe aastakümne põhitööriist. GRU, lihtsam väravatega variant, tuli Cho ja teistelt Montrealist 2014.

**Fakt:** Tomas Mikolov, Brno tehnikaülikool Tšehhis, avaldas 2010 koos kaasautoritega korduvvõrgu keelemudeli, mis võitis n-gram mudeleid kõnetuvastuse ülesannetes. Tema RNNLM tööriist levis laialt. Mikolov liikus Google'isse ja hiljem Facebook AI Researchi. Ühe inimese tee Tšehhist Google'isse ja Facebooki näitab, kui väike oli väli veel 2010. aastate alguses: samad nimed korduvad igas peatükis.

**Fakt:** 2011 treenisid Ilya Sutskever, James Martens ja Geoffrey Hinton Torontos tähemärgipõhist korduvmudelit, mis genereeris teksti täht tähe haaval. 2015 tegi Andrej Karpathy, Stanford, selle kuulsaks blogipostitusega "The Unreasonable Effectiveness of Recurrent Neural Networks" ja avatud koodiga char-rnn. LSTM kirjutas võlts-Shakespeare'i ja võlts-C-koodi. See ei olnud toode, aga see oli hetk, kui paljud programmeerijad nägid esimest korda, et keelemudel genereerib struktuuri, mida keegi ei olnud talle reeglina kirjutanud.

**Fakt:** Samal ajal jõudis LSTM toodetesse varjatult: kõnetuvastus, tõlge, klaviatuuri ennustus, otsingu automaatlõpetus. 2012 asendasid sügavad närvivõrgud kõnetuvastuses akustilise mudeli osa (Hinton ja teised, Microsoft, Google, IBM, Toronto). Keelemudel jäi alguses sageli n-gramiks, sest see oli kiire ja töökindel.

Allikad: https://www.theaicompendium.com/5-DL/sequence-models.html ; https://arxiv.org/pdf/1506.02078 ; https://github.com/kjw0612/awesome-rnn

## 9. word2vec, GloVe, fastText: tähendus geomeetriana

**Fakt:** 16. jaanuaril 2013 avaldasid Tomas Mikolov, Kai Chen, Greg Corrado ja Jeffrey Dean Google'ist artikli "Efficient Estimation of Word Representations in Vector Space". word2vec viskas Bengio mudelist välja kalli peidetud kihi ja jättis alles embedding-tabeli koos lihtsa ennustusülesandega. CBOW ennustab sõna naabrite järgi, skip-gram ennustab naabreid sõna järgi. Tulemus: head vektorid 1,6 miljardi sõna pealt vähem kui päevaga. Põhikatsed kasutasid Google News korpust, umbes 6 miljardit tokenit ja miljon sõna sõnavara.

**Fakt:** Oktoobris 2013 lisas teine artikkel, autorite hulgas Ilya Sutskever, negatiivse valimi: mudel ei pea iga kord hindama kõiki sõnu, piisab eristada päris naaber juhuslikest sõnadest. Google avaldas C-koodi ja valmis vektorid (GoogleNews-vectors-negative300, 300 mõõdet). Kuulus näide: kuningas miinus mees pluss naine maandub kuninganna lähedale. Aritmeetika vektoritel näitas, et suhe võib olla suund ruumis.

**Fakt:** 2014 vastas Stanford: Jeffrey Pennington, Richard Socher ja Christopher Manning avaldasid GloVe. GloVe loendab kõigepealt kogu korpuse sõnade koos esinemised ja sobitab vektorid nende loenduste logaritmidele. Andmed ulatusid 840 miljardi tokenini Common Crawlist. Stanford avaldas valmis vektorid 50–300 mõõtmega.

**Fakt:** 2016 avaldas Facebook AI Research fastTexti: Armand Joulin, Edouard Grave, Piotr Bojanowski ja Tomas Mikolov, Pariisi ja USA meeskond. fastText esitab sõna tähe-n-grammide summana. Seepärast saab ta vektori ka sõnale, mida ta pole kunagi näinud, ja töötab hästi rikkaliku morfoloogiaga keeltes. Facebook avaldas valmis vektorid 157 keelele, sealhulgas eesti keelele, treenitud Wikipedia ja Common Crawli peal, 300 mõõdet. Facebook kasutas fastTexti teksti klassifitseerimiseks 19 keeles koos DeepTextiga.

**Tõenäoline:** 2013–2018 algas peaaegu iga närvi-NLP süsteem valmis embedding-tabeliga. See oli esimene laialt jagatud "mudeli osa", mida teised laadisid alla ja ehitasid oma süsteemi alla. Open weights kultuuri eelkäija ei olnud suur keelemudel, vaid sõnavektorite fail.

**Fakt:** Eesti nurk: eesti keel sai fastText vektorid samas paketis 157 keelega. Eesti keele jaoks on alamsõna idee eriti oluline, sest sõnavormide arv on suur ja tervete sõnade loendamine jätab palju vorme nägemata. See on tehniline põhjus, miks subword-tokeniseerimine hiljem eesti keelele kasuks tuli.

Allikad: https://hoshank.vercel.app/books/language-models/02-word2vec-and-embeddings/ ; https://aiwiki.ai/wiki/word2vec ; https://en.wikipedia.org/wiki/FastText ; https://engineering.fb.com/2018/12/05/ai-research/fair-fifth-anniversary/ ; https://huggingface.co/facebook/fasttext-et-vectors/blob/main/README.md

## 10. Seq2seq ja attention, 2014: kaks võrku ja tagasivaade

**Fakt:** Juunis 2014 avaldasid Kyunghyun Cho ja teised Montrealist RNN encoder-decoder mudeli tõlke jaoks. Septembris 2014 avaldasid Ilya Sutskever, Oriol Vinyals ja Quoc Le Google'ist "Sequence to Sequence Learning with Neural Networks". Üks sügav LSTM loeb lähte lause ja surub selle üheks vektoriks. Teine sügav LSTM kirjutab sellest vektorist tõlke, sõna haaval. Neli kihti, 1000 ühikut kihis, 1000-mõõtmeline embedding, sõnavara 160 000 lähte- ja 80 000 sihtkeeles. Parameetreid umbes 380 miljonit. WMT 2014 inglise-prantsuse tõlkes BLEU 34,8, fraasipõhine süsteem 33,3. Lähte lause sõnade järjekorra pööramine parandas tulemust märgatavalt.

**Fakt:** Ühe vektori pudelikael oli ilmselge: pikk lause ei mahu ühte numbrirreasse ilma kadudeta. 1. septembril 2014 avaldasid Dzmitry Bahdanau, Kyunghyun Cho ja Yoshua Bengio Montrealist attentioni: decoder vaatab iga sõna kirjutades tagasi kõigile encoderi seisunditele ja kaalub, milline lähte osa on praegu oluline. Artikkel "Neural Machine Translation by Jointly Learning to Align and Translate" esitati ICLR 2015 konverentsil. 2015 süstematiseeris Minh-Thang Luong Stanfordi ja Google'i ringis attentioni variandid, sealhulgas odavama korrutispõhise skoori.

**Fakt:** Septembris 2016 pani Google tootmisse GNMT, Google Neural Machine Translation: 8 LSTM kihti encoderis, 8 decoderis, 1024 ühikut kihis, attention ja jääkühendused. Inimhindajate võrdluses vähenesid tõlkevead keskmiselt umbes 60 protsenti võrreldes fraasipõhise tootmissüsteemiga. Esimesena läks tootmisse hiina-inglise tõlge Google Translate'is. Microsoft Translator läks närvitõlkele samuti 2016, Skype Translator kasutas kõnetuvastust ja närvitõlget koos.

**Tõenäoline:** 2014–2017 oli encoder-decoder LSTM koos attentioniga vaikimisi arhitektuur peaaegu kõige jaoks, kus väljund oli jada: tõlge, kokkuvõte, kõnetuvastus (Listen, Attend and Spell, Google, 2016), pildi kirjeldus, dialoog. Laborite arv kasvas kiiresti, sest retsept oli avalik ja kood liikus GitHubis. Loendusmeetod: kui lugeda meeskondi, kes avaldasid seq2seq-variandi või panid selle tootesse, on neid 2017. aastaks sadade kaupa; kui lugeda ainult suuri tootmisse jõudnud süsteeme, on neid kümneid.

Allikad: https://www.edgechat.ai/sequence-to-sequence-learning ; https://vivarium.sh/wiki/wiki/Seq2seq.html ; https://www.ultralytics.com/glossary/sequence-to-sequence-models

## 11. Assistendid mudeli poolelt: Siri, Cortana, Alexa, Google Assistant, XiaoIce

**Fakt:** Siri algus oli SRI Internationali tehisintellekti keskuses USA-s, DARPA CALO programmi rahaga. Siri Inc asutati 2007, Apple ostis selle 2010 ja pani 14. oktoobril 2011 iPhone 4S-i. Kõnetuvastus litsentsiti Nuance'ilt. Sisemine ehitus oli torujuhe: heli serverisse, kõnetuvastus tekstiks, kavatsuse ja väljade tuvastus, dialoogihaldur, vastus mallidest ja teenuste kutsetest. Keelemudel oli kõnetuvastuse sees ja häälestatud assistendi sõnavarale, näiteks kontaktidele ja restoraninimedele. Vaba genereerimist ei olnud.

**Fakt:** Google Now tuli 27. juunil 2012 Android 4.1-ga. Microsoft Cortana tuli aprillis 2014 Windows Phone 8.1-ga, taga Bing. Amazon Echo kuulutati välja 6. novembril 2014, Alexa taga olid ostetud firmad Evi (küsimus-vastus) ja Ivona (kõnesüntees). Google Assistant kuulutati välja 18. mail 2016, Google Home tuli USA-s müüki 4. novembril 2016. Kõigil neljal oli sama põhimuster: kõnetuvastus, kavatsuse tuvastus, reeglid ja teenused, kõnesüntees. Erinesid andmed, teenused ja hääl.

**Fakt:** Teine liin oli sotsiaalne vestlus. Microsofti XiaoIce käivitati Hiinas mais 2014 WeChati ja Weibo peal. Microsoft teatas umbes 40 miljonist kasutajast, hiljem räägiti sadadest miljonitest. XiaoIce'i tuum oli suures osas otsing: kandidaatvastused koguti avalikest vestlustest ja hiljem XiaoIce'i enda vestlustest, 2018. aastaks üle 30 miljardi küsimuse-vastuse paari. Jaapanis oli sama liin Rinna nime all.

**Fakt:** 23. märtsil 2016 pani Microsoft Twitterisse Tay, XiaoIce'i idee USA versiooni 18–24-aastastele. Umbes 16 tunni ja umbes 96 000 säutsu järel võeti Tay maha, sest koordineeritud kasutajad õpetasid ta postitama vihkavat sisu. Detsembris 2016 tuli Zo, tugevasti piiratud järeltulija. See on atlase jaoks tehniline, mitte moraalne õppetund: süsteem, mis õpib elavalt avalikust sisendist, on rünnatav oma kasutajate kaudu.

**Tõenäoline:** Assistendid näitasid 2011–2016, et kõnetuvastus ja kavatsuse tuvastus on tooteküpsed, aga avatud vestlus ei ole. Kasutaja kogemus oli "assistent", mudeli tegelikkus oli torujuhe paljudest väikestest mudelitest ja reeglitest. Suur keelemudel tuli assistentidesse alles hiljem ja asendas torujuhtme osi ükshaaval.

Allikad: https://topgeoagencies.net/research/geo-aeo-history/the-voice-interlude ; https://www.codesota.com/learn/lessons/2-2-voice-assistant ; https://aiwiki.ai/wiki/siri ; https://epoch.founden.co/events/microsoft-tay ; https://magazine.wharton.upenn.edu/issues/spring-summer-2019/understanding-algorithims-and-artificial-intelligence/

## 12. Transformer, 12. juuni 2017: korduvus visatakse välja

**Fakt:** 12. juunil 2017 avaldasid kaheksa autorit arXivis artikli "Attention Is All You Need": Ashish Vaswani, Noam Shazeer, Niki Parmar, Jakob Uszkoreit, Llion Jones, Aidan Gomez, Łukasz Kaiser ja Illia Polosukhin. Asutused: Google Brain, Google Research ja Toronto ülikool, töö tehtud Google'is. Kõik kaheksa märgiti võrdseteks panustajateks, järjekord juhuslik. Artikkel esitati NIPS 2017 konverentsil Long Beachis.

**Fakt:** Transformer on encoder-decoder ilma korduvuse ja konvolutsioonita. Iga kiht on multi-head self-attention pluss feed-forward võrk, jääkühenduste ja layer normalizationiga. Encoderis ja decoderis kumbaski kuus kihti. Baasmudel: mõõde 512, kaheksa attention-pead, 65 miljonit parameetrit, treening 100 000 sammu, umbes 12 tundi ühel masinal kaheksa NVIDIA P100 GPU-ga. Suur mudel: mõõde 1024, 16 pead, 213 miljonit parameetrit, 300 000 sammu, umbes 3,5 päeva.

**Fakt:** Ülesanne oli masintõlge. WMT 2014 inglise-saksa: BLEU 28,4 suurel mudelil, üle kahe punkti parem kui varasem parim. Inglise-prantsuse: 41,8. Andmed: umbes 4,5 miljonit lausepaari saksa suunas, 36 miljonit prantsuse suunas. Sõnavara oli alamsõnaüksustes: umbes 37 000 byte-pair tokenit saksa suunas, 32 000 wordpiece tokenit prantsuse suunas. Kood avaldati Google'i Tensor2Tensor teegis.

**Fakt:** Miks see töötas paremini kui LSTM: iga sõna saab otse vaadata igat teist sõna, tee pikkus on üks samm, ja treening on paralleelne, sest sõnu ei pea ükshaaval läbi käima. LSTM pidi lause järjest läbi lugema. GPU-le sobib paralleelne töö. See üks inseneriotsus muutis skaala majandust: suurem mudel tähendas rohkem paralleelset arvutust, mitte pikemat ootamist.

**Teooria:** Transformeri sündi loetakse sageli ühe artikli hetkeks. Tegelikult oli see kolme liini kokkusaamine: Bengio embedding ja softmax (2003), Bahdanau attention (2014) ja Google'i tootmisskaala ning GPU-infrastruktuur (2016 GNMT kogemus). Artikkel ise ütleb, et Uszkoreit pakkus korduvuse asendamist self-attentioniga ja Shazeer pakkus scaled dot-product attentioni, multi-head jaotuse ja positsiooni esituse. Üks firma, kaheksa inimest, kolm varasemat ideed.

**Fakt:** 2017 lõpuks ei olnud Transformer veel vestlusmudel ega üldine assistent. Ta oli tõlkemudel. Tema kaks poolt, encoder ja decoder, said hiljem eraldi elud: encoderist kasvas BERT-liin, decoderist GPT-liin. See on järgmise paki teema.

Allikad: https://infra.pidoku.co.in/inference-engineering/landmark-papers/02-attention-is-all-you-need/ ; https://computervisiononline.com/explains/attention-is-all-you-need-paper/ ; https://neurohive.io/en/guides/transformer-architecture/

## 13. Firmade ja laborite kasv, loendusega

Meetod: loendan siin nimetatud, tooteni või selge süsteemini jõudnud kohti iga ajastu kohta. See ei ole ametlik register. Ülikoolikursused, üksikud artiklid ilma süsteemita ja salajased programmid jäävad välja. Seepärast on arvud alampiirid, mitte täpsed kogusummad.

| Ajastu | Kes tegeles, näited | Hinnanguline hulk | Kus |
|---|---|---|---|
| 1948–1965 | Bell Labs, MIT, IBM, Georgetown | üksikud, umbes 5–10 kohta | peaaegu ainult USA |
| 1966–1985 | IBM Watson, Carnegie Mellon, BBN, SRI, MIT, Stanford, Dragon, Philips, CSELT, Cambridge | umbes 10–20 tõsist gruppi | USA, Holland, Itaalia, Suurbritannia |
| 1986–2002 | eelmised pluss Nuance, Microsoft, AT&T, RWTH Aachen, Edinburgh, Montreal, Toronto, Jaapani laborid | kümned, umbes 30–80 meeskonda | USA, Kanada, Euroopa, Jaapan |
| 2003–2012 | Google, Microsoft, IBM, Facebook algus, Baidu algus, kümned ülikoolid, avatud tööriistad Moses, RNNLM, SRILM | sadade kaupa artiklimeeskondi, kümneid tootemeeskondi | USA, Kanada, Euroopa, Hiina algus |
| 2013–2017 | Google Brain, DeepMind, Facebook AI Research, Microsoft Research, Baidu, Amazon, Apple, OpenAI (2015), ülikoolid igal pool | sadu meeskondi, umbes 10 suurt tööstuslaborit | USA, Kanada, Suurbritannia, Prantsusmaa, Hiina |

**Fakt:** OpenAI asutati detsembris 2015. DeepMindi ostis Google 2014. Facebook AI Research loodi 2013, Pariisi labor 2015. Need kolm kuupäeva näitavad, et 2013–2015 muutus keelemudel ülikooliteemast suurfirmade võistluseks.

**Tõenäoline:** Kasvu mootor ei olnud üks leiutis. Neli asja tulid kokku: andmed (veeb, paralleeltekst, kõne), arvutus (GPU), avatud kood ja valmis osad (embeddingud, tööriistad) ning toode, mis maksis arved (tõlge, otsing, assistent, reklaam). Kui üks neist puudus, jäi mudel laborisse, nagu Bengio 2003.

Allikad: https://preview.aclanthology.org/credits/J09-4004.pdf ; https://engineering.fb.com/2018/12/05/ai-research/fair-fifth-anniversary/ ; https://en.wikipedia.org/wiki/Statistical_machine_translation

## 14. Viis kuuma leidu

1. **Fakt:** Keelemudeli ülesanne ja mõõt pandi paika 1948–1951, enne kui oli arvuteid, mis seda hästi lahendaksid. Shannon mõõtis inglise keele umbes ühe biti peale tähe kohta. **Miks oluline:** iga hilisem mudel treenib sama mängu. Kui keegi ütleb, et LLM on täiesti uus asi, on õige vastus: skaala on uus, ülesanne on 78 aastat vana.

2. **Fakt:** Sõna "language model" ja mõõt perplexity tulid IBM-i kõnetuvastusgrupist 1970. aastatel, mitte vestlusprogrammidest. ELIZA oli kuulsam, aga keelemudel sündis dikteerimismasinas. **Miks oluline:** atlase sugupuu tuleb joonistada kõne ja tõlke kaudu, mitte chatbotide kaudu. Chatbot oli pikka aega kõrvaltee.

3. **Fakt:** Google'i 2006. aasta mudel oli triljon tokenit loendamistabelit, 2017. aasta Transformer 65–213 miljonit parameetrit närvivõrku. Vahepeal ei kasvanud ainult suurus, muutus mudeli liik: tabelist funktsiooniks. **Miks oluline:** "suurem" ei ole üks telg. Andmete hulk, parameetrite hulk ja arhitektuur on kolm eri telge ja neid tuleb atlases eraldi loendada.

4. **Tõenäoline:** Jabberwacky (1997) ja XiaoIce (2014) näitasid enne LLM-e, et vestlusandmed ise on treeningvara. Tay (2016) näitas sama asja teist poolt: elav õppimine avalikust sisendist on rünnatav. **Miks oluline:** hilisem RLHF ja kasutajate tagasiside ei tulnud tühjalt kohalt. Küsimus "kes õpetab mudelit pärast release'i" on vana ja sellel on juba 2016. aasta vastus koos hinnaga.

5. **Fakt:** Transformer sündis tõlkemudelina ühe firma sees, kaheksa autori tööna, ja tema baasversioon treenis 12 tunniga kaheksal GPU-l. **Miks oluline:** plahvatus pärast 2017 ei tulnud sellest, et idee oleks olnud salajane või kallis. Artikkel ja kood olid avalikud ja baasmudel oli odav. Plahvatus tuli sellest, et retsept oli kopeeritav ja skaala tasus ära.

## 15. Soovitused 45-minuti tsüklile

1. **DARPA programmid ja rahastus:** kes maksis 1971–2017 kõne ja tõlke eest, kui palju, ja millised firmad sündisid sellest rahast. Ilma rahata ei ole sugupuud.
2. **N-gram mudelid äppides:** klaviatuurid (T9, SwiftKey), otsingu automaatlõpetus, Gmaili varased soovitused, õigekirjakontroll. Varjatud mudelid enne närvivõrke.
3. **Ida-Euroopa ja väikesed keeled:** Brno, Praha, Tartu ja teised kohad, kust tuli inimesi ja meetodeid. Mikolov ei ole juhus, tema taga on kool.
4. **Kõnetuvastuse firmade surmad:** Lernout and Hauspie pankrot, Dragon ja Nuance koondumine, Philips Speech. Mudelite surm on sama tähtis kui sünd.
5. **Attentioni eelkäijad:** alignment mudelid tõlkes 1990–2013, IBM Models joondamine, ja kuidas sellest sai Bahdanau attention. Üks selge sugupuu.
6. **Varased närvi-vestlusmudelid 2015–2017:** Google'i Neural Conversational Model (2015), Microsofti ja Facebooki dialoogitöö, enne Transformerit. Mis töötas, mis ei töötanud ja miks neid tootesse ei pandud.
7. **Eesti keele koht enne 2017:** TartuNLP algus, eesti keele korpused, fastText eesti vektorite kvaliteet ja kasutus. Eesti nurk vajab oma kaarti, mitte ühte lauset.

## Lõppnoot meetodi kohta

**Fakt:** Selles pakis on iga suure väite juures firma, riik, aasta ja äpp, kus see teada on. Kus äppi ei olnud, on see öeldud. Kus arv on hinnang, on meetod kirjas.

**Teooria:** Ajalugu 1948–2017 ei ole sirge tõus. See on kolm lainet: loendamine (1948–2006), vektorid ja korduvus (2003–2016) ja attention (2014–2017). Iga laine jättis eelmise osad alles. Transformeris on siiani Bengio embedding-tabel ja Shannoni ülesanne. Atlas peaks seda kihilisust näitama, mitte asendama iga ajastut järgmisega.
