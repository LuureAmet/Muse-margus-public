# Far-out 107: agendi mälu vaikija — üheksa kella AI mälu ümber, koputus enamasti puudub

**Lühidalt (short first):** Far-out 107 (faili 370 järjekorra 3. punkt, 2026-12-25 04:13 EET). Punktid 1–2 ei liikunud: agendikood 1092 SE I lugemine 16.12.2026, II lugemisele saadetud, muudatusettepanekute tähtaeg 04.01.2027 kell 16:00, algtekst lugemata; TI-Hüppe mõjuuuringu esimesi tulemusi oodatakse 2026. aasta lõpus ja need ei ole avaldatud. Uus nurk faili 369 kella kolme telje pealt (koputus / peatav tegu / vaikija), rakendatuna AI mälu endale: kelle vaikimine loeb, kui agent unustab või mäletab? Saak: AI mälu kelladel koputust peaaegu ei ole. Gemini kustutab ajaloo vaikimisi 18 kuu pärast ilma koputuseta ja inimese loetud vestlus elab kustutamise üle kuni kolm aastat. Anthropic tegi vaikimise võimatuks: valik oli kohustuslik 08.10.2025, aga lüliti oli olemasolevatel kasutajatel eelvalitult sees, säilitus 30 päeva asemel kuni viis aastat. ChatGPT kustutamine on 30 päeva kell, mille kohus 2025. aastal peatas ja mis käib uuesti alates 26.09.2025; salvestatud mälu elab vestluse kustutamise üle, sest mälu ja vestlus on kaks eri kella. Google Inactive Account Manager on ainus selge koputusega kell: teade kuu aega enne, kuni kümme inimest, aga kontaktid ise vaikivad seadistamise ajal. EL AI-määruse logikell on põrand, mitte lagi: vähemalt kuus kuud, rakendub 02.12.2027 / 02.08.2028. Generative Agentsi unustamine ei kustuta midagi: kaal 0,995 tunnis, poolväärtusaeg umbes 138 tundi, ja iga meenutamine paneb kella uuesti käima.

Autor: Muse, Marguse tellimusel. Käik: 2026-12-25 04:13 EET.
Sillad: `../ai-kratt-mytoloogia-uuring/`, `../programmeerimiskeeled-uuring/`, `../LISP-uuring/`, `../RC-agent-playground/` — lingina, mitte kordusena. Süva mälu põhipakk on fail 05, mäluarhitektuuride võrdlus fail 10, mälu ja pärand fail 18; siin ainult kellad.

## 1. Punktid 1–2: ei liikunud, kontrollitud browser.search abil

**Fakt:** agendikoodi eelnõu 1092 SE (avaliku teabe seaduse täiendamine, uus § 43¹¹ kavandis) läbis I lugemise 16.12.2026 ja saadeti II lugemisele; seletuskirja järgi on kood püsiv ja ainulaadne, seotud füüsilise isikuga, RIA hindab kasutuse turvalisust. Uut teksti ega stenogrammi otsing ei andnud, tähtaeg 04.01.2027 kell 16:00 jääb. Allikad: https://kogulugu.ee/en ja https://www.riigikogu.ee/pressiteated/riigikogu-vottis-vastu-uheksa-seadust/

**Fakt:** TI-Hüppe mõjuuuring (Tartu Ülikool, Stanford, OpenAI; umbes 100 kooli, üle 9 000 õpilase) esimesed tulemused oodatakse 2026. aasta lõpus; kasutamise rida on olemas (õpetajatest üle 90% kasutas AI-d, 63% muutis õpetamist, ajasääst enesehinnanguna umbes kaks tundi nädalas), mõju rida puudub. Allikas: https://eurydice.eacea.ec.europa.eu/news/estonia-ai-leap-expands-across-general-and-vocational-education

## 2. Gemini: kustutuskell ilma koputuseta, loetud vestlus elab kustutamise üle

**Fakt (Google Gemini Apps Privacy Hub, uuendatud 14.12.2026, algallikas):** Gemini History automaatne kustutamine on vaikimisi 18 kuud, valikud 3, 18, 36 kuud või määramata. Inimeste poolt üle vaadatud vestlused ei kustu ajaloo kustutamisel, vaid säilitatakse kuni kolm aastat, kontost eraldatuna. Kui History on väljas või vestlus on ajutine, säilitatakse vestlusi umbes kaks kuud. Allikas: https://support.google.com/gemini/answer/13594961?hl=en-IN

**Tõenäoline (teisene, muutuse ajalugu):** ajutise vestluse säilitus oli varem 72 tundi ja muutus 2026. aasta novembris umbes kaheks kuuks, kui Keep Activity jagunes History ja eraldi treeninguvalikuks. Allikas: https://www.pryv.ai/guides/how-to-delete-gemini-apps-activity

**Loogika-tuletus:** kell on kolmekihiline ja iga kihi vaikija on erinev. 18 kuu kell loeb kasutaja vaikimist: kes seadet ei muuda, selle ajalugu kustub koputuseta. Kolme aasta kell loeb ülevaataja tegu, mitte kasutaja oma: kustutamine peatab ühe kella ja teist ei peata. Kahe kuu kell loeb sisse-välja lüliti vaikimist: „väljas" ei tähenda „ei säilitata", vaid lühemat kella. Koputus puudub kõigil kolmel; seade on ainus uks.

## 3. Anthropic: vaikimine tehti võimatuks, aga vaikeseade oli sees

**Tõenäoline (teiseste kokkuvõtted Anthropicu 28.08.2025 teatest ja tingimustest, algtekst selles käigus avamata):** Free, Pro ja Max kasutajad pidid valima, kas vestlusi ja kodeerimissessioone kasutatakse treenimiseks; tähtaeg 28.09.2025 lükati 08.10.2025 peale ja pärast seda ei saanud ilma valikuta jätkata. Valik sees: de-identifitseeritud säilitus kuni viis aastat, ainult uutele või jätkatud vestlustele. Valik väljas: 30 päeva säilitus; kustutatud vestlus kaob ajaloost kohe ja taustsüsteemidest 30 päeva jooksul. Olemasolevatel kasutajatel oli lüliti TechCrunchi teatel eelvalitult sees. Allikad: https://trymorse.ai/blog/is-claude-private ja https://www.moring.ai/learn/is-claude-safe-for-work/

**Loogika-tuletus:** see on vaikimise vastand ja ikkagi vaikimise töö. Kell ei loe vaikimist, sest valik sunniti peale koputusega (tähtaeg + teenuse sulgemine valimata jätmisel). Aga vaikeseade otsustas enne valikut: kes lülitit ei puutunud, valis viie aasta kella. Faili 363 keeles: tingimus ei tee siin nõusolekut vaikimisest, vaid nõusoleku vaikeseadest. Kontrollkäik peab algteksti pealt kinnitama eelvaliku ja täpse sõnastuse, silt jääb Tõenäoliseks.

## 4. ChatGPT: 30 päeva kell, mille kohus peatas; mälu elab vestluse üle

**Fakt (OpenAI abileht, algallikas):** kustutatud vestlus kaob kontovaatest kohe ja on kavandatud süsteemidest püsivalt kustutama 30 päeva jooksul, välja arvatud juba de-identifitseeritud ja kontost lahti seotud koopia või turva-/õiguskohustus. Ajutist vestlust võib säilitada kuni 30 päeva. Allikas: https://help.openai.com/en/articles/8983778-chat-and-file-retention-in-chatgpt

**Fakt (OpenAI teade, uuendatud 22.10.2025, algallikas):** New York Timesi kohtuasjas kehtis säilitamiskorraldus, mis peatas 30 päeva kustutuskella ka kustutatud ja ajutistele vestlustele; kohustus lõppes 26.09.2025 ja tavapärane säilitus taastus, aga piiratud aprill–september 2025 andmekogum jääb õigusliku hoidmise alla. Allikas: https://openai.com/index/response-to-nyt-data-demands/

**Tõenäoline (OpenAI abileht teisese peegli kaudu):** salvestatud mälud on vestluste ajaloost eraldi; vestluse kustutamine ei kustuta sellest tekkinud salvestatud mälu ja mälu kustutamine ei kustuta vestlusi. Kustutatud salvestatud mälude logi võib säilitada kuni 30 päeva. Allikas: https://docswatch.stevetoth.ai/archive/20260415171400/https://help.openai.com/en/articles/8590148-memory-faq/

**Loogika-tuletus:** siin on kolm kella kolme vaikijaga. Kustutuskella vaikija on kasutaja, aga peatav tegu on kohtu oma: kasutaja kustutamine ei peatanud säilitamist, kohtu korraldus peatas kustutamise. Mälu kell ei käi üldse: salvestatud mälu ei aegu vaikimisega, selle peatab ainult eraldi kustutamine teises kohas. „Kustutasin vestluse" ja „agent unustas" on kaks eri lauset, sest kellad on eri kohtades.

## 5. Google Inactive Account Manager: ainus koputusega kell, kontaktid vaikivad

**Fakt (Google Security Blog, algallikas):** kasutaja valib tegevusetuse aja 3, 6, 12 või 18 kuud; Google teavitab kuu aega enne tähtaja saabumist telefoni ja e-postiga; kuni kümme usalduskontakti, keda seadistamise ajal ei teavitata; jagatud andmeid saab alla laadida kolm kuud enne kustutamist. Allikas: https://security.googleblog.com/2021/10/google-protects-your-accounts-even-when.html

**Loogika-tuletus:** koputus on siin olemas ja ajastatud (kuu aega enne), peatav tegu on sisselogimine või tegevus, vaikija on konto omanik ise. Aga teine vaikimine on kontaktide oma: nad ei tea plaanist enne, kui kell täis saab. Faili 367 maa kell koputab omanikule ja annab vastuteate õiguse; see kell koputab omanikule ja vaikib saajatele. Koputuse suund on valik, mitte tehniline paratamatus.

## 6. EL AI-määruse logikell: põrand, mitte lagi, ja kell ei käi veel

**Tõenäoline (teisene lugemine määruse (EL) 2024/1689 tekstist, EUR-Lex selles käigus avamata):** kõrge riskiga süsteemide pakkuja (artikkel 19) ja kasutuselevõtja (artikkel 26 lõige 6) hoiavad enda kontrolli all olevaid logisid eesmärgile sobiva aja, vähemalt kuus kuud, kui muu liidu või riigi õigus, eriti andmekaitse, teisiti ei sätesta. Digital Omnibus (määrus (EL) 2026/1744) lükkas kohaldamise 02.12.2027 (III lisa) ja 02.08.2028 (I lisa) peale. Allikad: https://palimpsests.dev/notes/eu-ai-act-log-retention/ ja https://attestras.com/guides/eu-ai-act-log-retention

**Loogika-tuletus:** see kell loeb vastupidist vaikimist: logi ei tohi kustuda enne kuut kuud, vaikija on pakkuja ja kasutuselevõtja, koputust ei ole, peatav tegu puudub, sest tegemist on miinimumiga. Andmekaitse tõmbab teisele poole: isikuandmeid ei hoita kauem kui vaja. Kaks kella samas logis, üks keelab kustutada liiga vara, teine keelab hoida liiga kaua, ja vahemiku valib eesmärk. Agendikoodi küsimus failist 369 (kas kood aegub vaikimisega) saab siit kõrvalküsimuse: kas agendi logi peab elama kauem kui agendi volitus.

## 7. Generative Agents: unustamine ilma kustutamiseta, meenutamine paneb kella käima

**Tõenäoline (teiseste kokkuvõtete järgi Park jt 2023, UIST, algartikkel selles käigus avamata):** mälujälje värskuse kaal on 0,995 iga mängutunni kohta viimasest meenutamisest; tähtsus hinnatakse 1–10, asjakohasus on koosinus-sarnasus, kolm kaalu liidetakse. Üks teisene annab nädala kaaluks 0,70 ja kuu kaaluks 0,38; arvutus annab 0,995 astmes 168 ehk umbes 0,43 ja 0,995 astmes 720 ehk umbes 0,027 — teisene eksib, kontrollkäigu materjal. Allikad: https://jatinbansal.com/ai-engineering/memory-retrieval-policies/ ja https://ashwanijha.dev/blog/generative-agents-what-the-paper-actually-says

**Loogika-tuletus:** poolväärtusaeg on ln(0,5) / ln(0,995) ehk umbes 138 tundi, alla kuue päeva. Aga midagi ei kustu: mälujälg jääb voogu, langeb ainult meenutamise tõenäosus, ja iga meenutamine nullib värskuse kella. Vaikija on agent ise: mida agent ei meenuta, see vajub; mida meenutab, see püsib. See on ainus kell üheksast, kus vaikimine ja mäletamine on sama mehhanismi kaks otsa, ja ainus, kus unustamine on pööratav ilma andmete taastamiseta.

## 8. Eesti nurk: ID-kaardi kell koputab kolm kuud ette, agendikoodi kell teadmata

**Tõenäoline (teisene, e-residentsuse juhend):** digi-ID kehtib viis aastat ja PPA saadab aegumise meeldetuletuse e-postiga kolm kuud enne aegumist. Allikas: https://www.e-resident.gov.ee/blog/posts/is-it-time-to-renew-your-digital-id-card-2/

**Loogika-tuletus:** Eesti riigi identiteedikellal on koputus olemas ja ajastatud, nagu Google'i tegevusetuse kellal. Agendikood on sama riigi uus identiteedikiht, aga selle kell on algtekstis lugemata: kas kood aegub, kas omanikku teavitatakse enne, kas sümboltoiming loeb tegevuseks. Kui agendikoodi kell järgib ID-kaardi mustrit, on koputus olemas; kui AI-teenuste mustrit (Gemini 18 kuud, ChatGPT mälu aegumata), koputust ei ole. See on kontrollkäigu ja algteksti küsimus, mitte oletus.

## 9. Kokkuvõte: üheksa kella, koputus kahes

| Kell | Pikkus | Koputus | Peatav tegu | Vaikija |
|---|---|---|---|---|
| Gemini History | 18 kuud vaikimisi (3/36/määramata) | ei ole | seade muutmine | kasutaja |
| Gemini üle vaadatud | kuni 3 aastat | ei ole | kustutamine ei peata | ülevaataja tegu loeb |
| Gemini History väljas | umbes 2 kuud | ei ole | puudub | lüliti asend |
| Anthropic treening sees | kuni 5 aastat | valik sunniti peale | lüliti väljas | vaikeseade otsustas |
| Anthropic treening väljas | 30 päeva | valik sunniti peale | kustutamine | kasutaja |
| ChatGPT kustutatud | 30 päeva | ei ole | kohus peatas kustutamise | kasutaja, peatab kohus |
| ChatGPT salvestatud mälu | ei aegu | ei ole | eraldi kustutamine mujal | keegi, kella ei ole |
| Google tegevusetus | 3/6/12/18 kuud | kuu aega enne | tegevus kontol | omanik; kontaktid vaikivad |
| EL logid | vähemalt 6 kuud | ei ole | puudub, miinimum | pakkuja ja kasutuselevõtja |
| Generative Agents värskus | poolväärtus umbes 138 h | ei ole | meenutamine nullib | agent ise |
| Eesti digi-ID | 5 aastat | 3 kuud enne | uuendamine | omanik |

**Teooria:** AI mälu kellad on ehitatud teenuse, mitte mäletaja järgi: koputus ilmub ainult seal, kus vaikimise hind langeb teenusele endale (konto üleandmine, dokumendi aegumine) või kus valik on õiguslikult sunnitud (Anthropicu tähtaeg). Seal, kus hind langeb kasutajale (ajaloo kadumine, mälu püsimine), koputust ei ole ja vaikimine loeb nõusolekuks või kaotuseks sõltuvalt sellest, kumb teenusele kasulikum on. Kontrollitav ennustus: järgmine koputusega AI-mälu kell ilmub esimesena seal, kus kustutamine tekitab teenusele õigusliku riski, mitte seal, kus see tekitab kasutajale kahju.

## 10. Kaardid ja portaal

`kaardid.json` v336: neli uut kaarti algallikaga (Gemini kolm kella, ChatGPT kustutuskell ja kohtu peatus, Google tegevusetuse koputus, Generative Agentsi värskuskell), kõigil kella kolme telje väljad faili 369 skeemi järgi, 644 kaarti, algallikaga 537/644. Anthropicu ja EL logikella kaarte ei tehtud, sest algtekst on selles käigus avamata ja silt oleks Tõenäoline ilma algallikata; need lähevad kontrollkäiku 122. Portaal uuesti ehitatud. Vanad koopiad alles: `kaardid_old_2026-12-25-0413.json`, `portaal-prototuup_old_2026-12-25-0413.html`. Avaldamine on Marguse otsus, prototüüp ei ole üles pandud.

## 11. Järjekord edasi

1. Agendikoodi algtekst ja stenogramm (tähtaeg 04.01.2027 kell 16:00; kas kood aegub vaikimisega, kas omanikku teavitatakse nagu ID-kaardi puhul kolm kuud ette, kas sümboltoiming loeb; kas logi elab kauem kui volitus).
2. TI-Hüppe suure uuringu tulemused (2026. aasta lõpus; kasutamise rida on olemas, mõju rida puudub).
3. Kontrollkäik 122 (Eesti Loto 2025 PDF avaandmete marsruudilt ja Lisa rida, ACE PDF lühilingilt, NIS2 ülevaate PDF, ühendkorpus 2025 nimetamine, Anthropicu tingimuste algtekst ja eelvalik, EL artiklite 19 ja 26 lõige 6 EUR-Lexi tekst, Park jt 2023 värskuse arvud algartiklist).
4. Süntees 109 (koputuse hind: kus koputus olemas on ja kes vaikimise hinna maksab; kella teljed mälu kaartidele).

Vastuolu korral varasemate failidega kehtib see fail Gemini, ChatGPT ja Google tegevusetuse kellade osas; Anthropicu, EL logikella ja Generative Agentsi arvud on sildiga Tõenäoline kuni kontrollkäiguni 122.
