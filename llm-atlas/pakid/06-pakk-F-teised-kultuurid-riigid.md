# Pakk F — Teiste kultuuride ja riikide keelemudelid

Kirjutatud: 2026-12-14, Muse rapid research tööline, Marguse LLM/keelemudelite atlasele.
Siltide reegel: **Fakt** = allikaga kinnitatud; **Tõenäoline** = mitu allikat või tugev järeldus, kuid mitte otse tõestatud; **Teooria** = tõlgendus, mida tuleb eraldi kontrollida. Uuemate 2026. aasta mudelite nimed ja kuupäevad on võetud detsembri 2026 ülevaadetest ja mudelikaartide kokkuvõtetest; iga selline rida vajab baasi kandmisel esmase allika kontrolli, sest versioonid vahetuvad nädalatega.

## 0. Lühike kaart enne detaili

**Fakt:** Keelemudelite maailm ei ole enam ühe riigi ega ühe keele lugu. 2019–2022 tegid paljud riigid oma BERT-i-laadseid ja GPT-laadseid mudeleid peamiselt selleks, et nende keel üldse masinõppesse jõuaks. 2023. aastal muutus pilt: ChatGPT järel tahtis iga suur tehnoloogiafirma, ülikoolikonsortsium ja valitsus oma generatiivset mudelit. 2024–2026 lisandus kolmas laine: suveräänsus. Küsimus ei olnud enam ainult „kas mudel oskab meie keelt“, vaid „kes kontrollib kaale, andmeid, arvutust, litsentsi, hostimist ja seda, milliseid vastuseid mudel keeldub andmast“.

Selles pakis on neli erinevat mudelitüüpi, mida ei tohi segi ajada:

1. **Globaalsed tippmudelid väljaspool USA-d**, eelkõige Hiina Qwen, DeepSeek, GLM, Kimi, MiniMax ja Doubao. Need võistlevad maailma tipuga, mitte ainult koduturuga.
2. **Keele- ja kultuurispetsiifilised mudelid**, näiteks jaapani ELYZA, korea HyperCLOVA X, araabia Jais ja ALLaM, brasiilia Sabiá. Nende väärtus on murretes, viisakusvormides, kohalikes eksamites, õigus- ja halduskeeles ning selles, mida ingliskeelne korpus ei sisalda.
3. **Suveräänsed avalikud mudelid**, näiteks Šveitsi Apertus, EuroLLM, Hispaania ALIA, Läti TildeOpen ja Korea riiklik konkurss. Neid rahastab sageli riik või Euroopa Liit, kaalud on avatud ja dokumentatsioon rõhutab andmete päritolu, litsentsi ning kohapeal käitamist.
4. **Väikeste keelte baasmudelid ja kohandused**, näiteks EstBERT, AfroLM ja InkubaLM. Need ei ole alati vestlusmudelid; sageli on need encoder-mudelid klassifitseerimiseks, nimeüksuste leidmiseks, tõlkeks või aluseks, millele hiljem generatiivne kiht ehitatakse.

**Teooria:** Järgmise kümnendi tegelik jagunemine ei ole „avatud versus suletud“, vaid neli kihti korraga: kes treenis baasmudeli, kelle andmetel, kelle kiipidel ja kelle reeglite järgi mudel vastab. Mudel võib olla avatud kaaludega, kuid treenitud teise riigi seaduste järgi; või suletud API, kuid hostitud koduriigis ja auditeeritav. Seepärast tuleb atlase baasis iga mudeli juures eraldi hoida päritolu, andmed, arvutus, litsents, hostimine ja alignment-reeglid.

## 1. Hiina — ainus teine täielik ökosüsteem

Hiina erineb kõigist teistest siin käsitletud piirkondadest selle poolest, et seal ei ole ühte riiklikku mudelit, vaid terve tööstus: platvormifirmad, iseseisvad laborid, ülikoolist välja kasvanud firmad ja kvantfondist sündinud DeepSeek. **Fakt:** 2026. aasta lõpu ülevaadetes loetletakse vähemalt üheksa Hiina arendajat, kelle mudelid on globaalse tipu lähedal: DeepSeek, Alibaba Qwen, Moonshot Kimi, Zhipu ehk Z.ai GLM, MiniMax, ByteDance Doubao/Seed, Tencent Hunyuan/Hy, Baidu ERNIE ja StepFun. Lisaks on Baichuan, 01.AI Yi, ModelBest MiniCPM, Xiaomi MiMo ja Ant Groupi mudelid.

### 1.1 Ajalugu: BERT-i ajastust avatud kaalude vallutamiseni

Hiina keelemudelite algus ei ole ChatGPT reaktsioon. Baidu ERNIE 1.0 ilmus 2019. aasta kevadel BERT-i-laadse eeltreenitud mudelina, kus maskeeriti mitte ainult üksikuid märke, vaid fraase ja nimeüksusi. See oli hiina keele jaoks oluline, sest hiina kirjamärkide ja sõnapiiride käsitlus erineb inglise keelest. ERNIE 3.0 aastal 2021 ühendas teksti ja teadmusgraafi ning auto-encoding ja autoregressive lähenemise. Tsinghua ja Zhipu GLM-130B aastal 2022 oli 130 miljardi parameetriga avatud hiina-inglise mudel, mille eesmärk oli näidata, et avatud mudel võib GPT-3 skaalas töötada. Need varased mudelid olid sageli uurimistöö ja platvormi infrastruktuur, mitte tarbijavestlus.

2023. aasta märtsis tõi Baidu ERNIE Bot-i kui esimese suure Hiina ChatGPT analoogi. Samal kevadel tulid ChatGLM-6B, Alibaba Tongyi Qianwen ehk Qwen ja Tencent Hunyuan. Qwen-7B avatud kaalud ilmusid 3. augustil 2023; Yi-34B novembris 2023; DeepSeek LLM ja DeepSeek Coder samuti 2023. aasta lõpus. ByteDance Doubao kasvas tarbijarakendusena 2023–2024 ja selle mudeliperekond toodi Volcano Engine kaudu ettevõtetele 2024. aasta mais odava API-ga, mis käivitas Hiina hinnasõja.

**Fakt:** DeepSeek R1 jaanuaris 2025 muutis Hiina mudelite rahvusvahelist staatust: reasoning-mudel, avatud kaalud ja väga madal API-hind näitasid, et tippvõimekus ei vaja tingimata USA suletud mudeli ärimudelit. Qwenist sai samal ajal maailma enim tuletatud avatud perekond. Üks 2026. aasta loendus ütleb, et Qwen moodustas 2024. aastal üle 30 protsendi Hugging Face'i mudeliallaadimistest; teine loendus leidis 2026. aasta augustis Hugging Face'is üle 144 000 Qwenist tuletatud mudeli. Need arvud mõõdavad erinevaid asju ja neid ei tohi üheks „Qweni turuosaks“ kokku sulatada, kuid suund on selge.

### 1.2 Hiina tabel

| Riik | Firma / labor | Mudeliperekond | Algus | Juurdepääs ja märkus |
|---|---|---|---|---|
| Hiina | Baidu | ERNIE | 2019; ERNIE Bot 2023 | Pikka aega suletud API ja Baidu tooted; ERNIE 4.5 ja hilisemad osaliselt avatud kaaludega |
| Hiina | Alibaba | Qwen / Tongyi Qianwen | vestlus 2023; avatud Qwen-7B 2023 | Väiksemad ja keskmised sageli Apache 2.0; suurimad Max-mudelid võivad olla API-only või erilitsentsiga |
| Hiina | DeepSeek | DeepSeek LLM, V2/V3, R1, V4 | 2023; R1 2025 | Avatud kaalud, sageli MIT; odav API; MoE ja MLA arhitektuur |
| Hiina | Zhipu AI / Z.ai | GLM, ChatGLM | GLM-130B 2022; ChatGLM 2023 | Segamudel: väiksemad avatud, lipulaevad ajuti API enne kaale, erilitsentsid |
| Hiina | Moonshot AI | Kimi | 2023–2024 | Pikk kontekst ja agendid; uuemad Kimi mudelid avatud kaaludega erilitsentsi all |
| Hiina | MiniMax | MiniMax, M1/M2/M3 | 2021 firma; mudelid 2023– | Multimodaalne, pikk kontekst, avatud kaalud kogukonnalitsentsiga; ka hääl ja video |
| Hiina | 01.AI | Yi | 2023 | Yi-6B/34B avatud; Yi-Large suletud API; hiljem ettevõtteplatvormi suund |
| Hiina | Tencent | Hunyuan / Hy | 2023 | WeChat ja Tencent Cloud; Hunyuan-Large 389B/52B aktiivset avatud 2024, Tencent litsents |
| Hiina | ByteDance | Doubao / Seed | rakendus 2023; API 2024 | Peamiselt suletud; suur tarbijakasutus, Seed on uurimistiim |
| Hiina | Baichuan, StepFun, ModelBest | Baichuan, Step, MiniCPM | 2023– | Baichuan ja MiniCPM avatud väiksemad mudelid; StepFun multimodaalne |

Allikad: [Hiina mudelite võrdlus 2026](https://geotoolbox.ai/blog/chinese-ai-models-compared), [Hiina laborite juhend](https://blog.prompt20.com/posts/chinese-ai-labs-complete-guide/), [Hiina avatud kaalude ajatelg](https://notebookfield.com/posts/chinese-open-weights-timeline/), [Hiina mudelite register](https://www.tellworld.net/topics/china/models).

### 1.3 Mida Hiina mudelites kultuuriliselt näha on

Esiteks keel ise. Hiina mudelid treenitakse suure hiina- ja ingliskeelse korpusega; tokenizer ja sõnavara on hiina keele jaoks optimeeritud. See annab eelise hiina teksti mõistmisel, kuid ei tähenda, et mudel oleks ainult hiinakeelne: Qwen ja DeepSeek on tugevad ka koodis, matemaatikas ja paljudes teistes keeltes.

Teiseks seaduslik alignment. **Fakt:** Hiina 2023. aasta augustis jõustunud generatiivse tehisaru teenuste ajutised meetmed nõuavad, et teenused järgiksid sotsialistlikke põhiväärtusi ega toodaks sisu, mis ohustab riigi julgeolekut, õõnestab riigivõimu või kahjustab rahvuslikku ühtsust. Avalikud teenused peavad läbima registreerimise ja turvahindamise. 2024–2025 tehnilised standardid täpsustasid testiküsimusi, keeldumismäärasid ja märksõnaloendeid. See ei ole ainult rakenduse filter; see mõjutab treeningandmete valikut, annotaatorite juhiseid, RLHF-i ja hindamist.

Kolmandaks mõõdetav käitumine. **Fakt:** PNAS Nexus 2026 uuring võrdles Hiina ja väljaspool Hiinat arendatud mudeleid 145 poliitiliselt tundlikul küsimusel ja leidis Hiina mudelitel oluliselt rohkem keeldumisi, lühemaid vastuseid ja ebatäpseid vastuseid. Uuring ise ütleb, et see ei tõesta põhjuslikku seost regulatsiooniga. CEIAS 2026 test 5760 küsimusega leidis, et mõju kandub ka teiste riikide kohta käivatele küsimustele ja on mandariini keeles tugevam kui inglise keeles: kümne tundlikema teema puhul tõusis moonutuse määr inglise 24 protsendilt mandariini 59 protsendini. Need on konkreetsed mõõtmised, mitte üldine arvamus.

**Tõenäoline:** Avatud kaalud ei eemalda seda kihti automaatselt. Kui alignment on treenitud kaaludesse, liigub see koos mudeliga ka siis, kui kasutaja käitab seda Euroopas. Fine-tune võib käitumist muuta, kuid baasmudeli andmevalik ja instruct-tuning jäävad nähtavaks. Samas ei ole kõik Hiina mudelid ühesugused: mudel, versioon, keel ja API versus kohalik käitamine annavad erineva tulemuse. Atlase jaoks tuleb seega iga Hiina mudeli juurde märkida testikeel ja kas vastus tuli API-st või avatud kaaludest.

Allikad: [PNAS Nexus uuring](https://pmc.ncbi.nlm.nih.gov/articles/PMC12910507/), [CEIAS raport](https://ceias.eu/chinese-llms-and-the-spillover-effects-of-political-alignment/).

## 2. Euroopa — üks tippfirma, palju avalikke mudeleid

Euroopa pilt on Hiinast vastupidine: üks globaalselt konkurentsivõimeline erafirma, Prantsusmaa Mistral AI, ja selle kõrval palju ülikoolide, superarvutite ja riikide rahastatud avatud mudeleid. **Fakt:** Mistral asutati 2023. aasta aprillis endiste Meta ja Google DeepMindi teadlaste poolt. Mistral 7B ja Mixtral 8x7B tegid firma kiiresti avatud kaalude sümboliks; hilisemad Mistral Large, Medium, Small, Ministral, Codestral, Magistral ja multimodaalsed mudelid liikusid segamudelini: väiksemad Apache 2.0, suuremad Mistrali erilitsents või API. 2026. aasta ülevaated nimetavad Mistral Large 4 umbes triljoni parameetriga MoE-mudeliks; see vajab baasis esmase mudelikaardi kontrolli.

Saksamaa Aleph Alpha asutati Heidelbergis 2019. aastal, enne ChatGPT-d. Selle Luminous perekond oli suunatud ettevõtetele ja avalikule sektorile, rõhuga seletatavusel ja Euroopa keeltel. 2023. aastal kogus firma suure rahastuse, kuid 2024. aastal nihkus fookus tipmudeli treenimiselt PhariaAI platvormile ja reguleeritud sektorite juurutusele. Pharia-1-LLM-7B on väiksem avatud või piiratud litsentsiga mudel. 2026. aastal teatati Aleph Alpha ja Kanada Cohere'i ühinemisest või tihedast koostööst; täpne õiguslik vorm vajab kontrolli. **Teooria:** Aleph Alpha lugu on Euroopa suveräänsuse õppetund: riiklik ja tööstuslik toetus ei asenda arvutust, andmeid, talenti ja korduvat mudelitsüklit. Suveräänne platvorm võib ellu jääda ka siis, kui suveräänne tipmudel ei jää.

Avalikud Euroopa mudelid on teistsugused. EuroLLM konsortsium, mida juhivad Portugali ja teised ülikoolid koos Unbabeliga, avaldas EuroLLM-9B ja EuroLLM-22B; viimane katab 35 keelt, sealhulgas kõik 24 EL-i ametlikku keelt, Apache 2.0 litsentsiga ja avaldatud treeningkorpusega. OpenEuroLLM on suurem EL-i rahastatud konsortsium, mille eesmärk on avatud mudelid kõigis EL-i keeltes, kuid selle lipulaev on korduvalt hilinenud arvutuse kättesaadavuse tõttu. Šveitsi Apertus, mille tegid EPFL, ETH Zürich ja CSCS, avaldati 2025. aastal 8B ja 70B suuruses, Apache 2.0, koos treeningretseptide, vahekontrollpunktide ja andmete rekonstrueerimise skriptidega; see on üks läbipaistvamaid suuri mudeleid maailmas. Hispaania ALIA ja Salamandra, Saksamaa Teuken-7B, Poola Bielik, Portugali AMALIA ja Läti TildeOpen näitavad sama mustrit: riik või EL annab superarvuti aja, ülikool või väike firma treenib mudeli, kaalud avatakse.

### 2.1 Euroopa ja Põhjamaad tabelis

| Riik / piirkond | Firma / labor | Mudel | Aasta | Juurdepääs ja märkus |
|---|---|---|---|---|
| Prantsusmaa | Mistral AI | Mistral 7B, Mixtral, Large, Small, Ministral | 2023– | Segamudel; väiksemad Apache 2.0, suuremad erilitsents/API |
| Saksamaa | Aleph Alpha | Luminous, Pharia-1, Kolibri/Bienenelfe | 2019 firma; Luminous 2021– | Ettevõtte ja avaliku sektori platvorm; osa kaale avatud piirangutega |
| Saksamaa / EL | OpenGPT-X konsortsium | Teuken-7B | 2024–2025 | 24 EL-i keelt, avatud kaalud, versiooniti erinev litsents |
| EL / Portugal juhtimisel | EuroLLM konsortsium | EuroLLM-9B, EuroLLM-22B | 2024–2025 | Apache 2.0, korpus avaldatud |
| EL | OpenEuroLLM | Prelude ja tulevased mudelid | 2025– | EL-i rahastus, EuroHPC arvutus, lipulaev hilinenud |
| Šveits | EPFL, ETH Zürich, CSCS | Apertus 8B/70B | 2025; 1.5 2026 | Apache 2.0, retseptid ja kontrollpunktid avalikud |
| Hispaania | Barcelona Supercomputing Center | Salamandra, ALIA | 2024– | Apache 2.0, katalaani ja hispaania rõhk |
| Läti / Baltikum | Tilde | TildeOpen-30B | 2025 | CC-BY-4.0, 34 keelt, LUMI peal treenitud |
| Soome | Silo AI, TurkuNLP, HPLT | Poro, Viking | 2023–2024 | Apache 2.0, põhjamaade keeled, LUMI |
| Rootsi | AI Sweden | GPT-SW3 | 2023–2024 | Avatud kaalud AI Sweden litsentsiga, skandinaavia keeled |
| Norra | Oslo Ülikool, Rahvusraamatukogu, NTNU | NorBERT, NorMistral, NB-GPT, NorwAI | 2020– | Segamudel; osa Apache 2.0, osa taotlusega |
| Taani | ülikoolid ja ettevõtted | Danoliterate, Danish Foundation Models | 2024– | Taani keele korpused ja mudelid, valdavalt uurimistöö |
| Poola | SpeakLeash jt | Bielik | 2024– | Avatud kaalud, poola keel |

Allikad: [Euroopa mudelite võrdlus](https://euroboxx.eu/european-ai-tools-comparison/), [suveräänsete mudelite register](https://getleadwave.io/blog/sovereign-llms), [avatud mudelite programmid](https://@github.com/rioyokotalab/awesome-open-llms), [Viking](https://www.amd.com/en/blogs/2024/viking-7b-13b-33b-sailing-the-nordic-seas-of-multilinguality.html), [TildeOpen](https://www.globenewswire.com/news-release/2025/10/15/3166901/0/en/Latvian-AI-company-Tilde-enters-the-global-AI-race-with-a-European-multilingual-model-and-safeguards-against-disinformation.html).

Põhjamaade eripära on avalik infrastruktuur. GPT-SW3 treeniti Rootsi ja skandinaavia tekstidel, Poro soome ja inglise keelel, Viking laiendas selle taani, norra, rootsi, islandi ja soome keelele. Need mudelid ei võistle globaalse tipuga, kuid nad tõestavad, et väikese keele jaoks saab treenida mudeli, mille andmed, litsents ja hostimine on teada. **Fakt:** Silo AI müüdi 2024. aastal AMD-le umbes 665 miljoni dollari eest. See näitab Euroopa teist mustrit: edukas labor ostetakse USA või Kanada firma poolt, isegi kui mudelid jäävad avatuks.

Kultuuriline kiht Euroopas on vähem tsensuur ja rohkem õigused: GDPR, autoriõigus, andmete opt-out, EL-i tehisaru määruse läbipaistvus, keelte võrdne kohtlemine. Apertus ja EuroLLM rõhutavad treeningandmete seaduslikkust ja dokumentatsiooni. TildeOpen lisab väite, et mudelisse on ehitatud kaitse Vene desinformatsiooni vastu; see on tootja väide, mida tuleb atlases märkida tootja väitena, mitte sõltumatult tõestatud omadusena.

## 3. Jaapan ja Korea — sarnane keel, erinev riiklik strateegia

Jaapanil on pikk keeletehnoloogia ajalugu: Kyoto ja Tohoku ülikoolide jaapani BERT 2019. aastal, rinna GPT-2 2021. aastal, seejärel 2023. aastal plahvatuslikult palju avatud mudeleid. Jaapani mudelite raskus on keel ise: kanji, hiragana, katakana, viisakusastmed, ärikeel ja kontekstist sõltuvad laused. Üldine ingliskeelne mudel võib jaapani keelt osata, kuid kohalik mudel võidab sageli ametlikes dokumentides, klienditeeninduses ja kultuurilistes nüanssides.

rinna sai alguse Microsoft Japani vestlus-AI-st ja iseseisvus 2020. aastal. Selle jaapani GPT-2, GPT-NeoX, Nekomata ja Youko mudelid on olnud avatud kogukonna baasiks. ELYZA, Tokyo ülikooli Matsuo laborist välja kasvanud ja 2024. aastal KDDI gruppi läinud firma, tegi ELYZA-japanese-Llama-2 ja Llama-3 perekonnad: võttis avatud baasmudeli, lisas jaapani jätkutreeningu ja instruct-andmed. Preferred Networks, 2014. aastal asutatud süvaõppe firma, avaldas PLaMo-13B 2023. aastal ja hiljem PLaMo perekonna ettevõtetele; selle tugevus on tööstus, robootika ja teadusarvutus, mitte tarbijavestlus. Lisaks on NII LLM-jp, Tokyo Tehnoloogiainstituudi ja AIST-i Swallow, CyberAgent CALM, NTT tsuzumi, NEC cotomi, SoftBank Sarashina, Rakuten AI ja Sakana AI. Sakana on eriline: endised Google'i teadlased, sealhulgas Transformeri artikli kaasautor Llion Jones, uurivad mudelite ühendamist ja evolutsioonilisi meetodeid, mitte ainult suuremat treeningut.

Korea on riiklikum ja suurem. Naver HyperCLOVA ilmus 2021. aastal korea keele suure mudelina, HyperCLOVA X 2023. aastal vestluse ja ettevõtte API-na. LG AI Research EXAONE algas 2021. aastal, EXAONE 3.0 avati 2024. aastal ja hilisemad K-EXAONE mudelid kasvasid MoE skaalasse. Upstage Solar algas dokumendi-AI firmana, Solar 10.7B ja Solar Pro said tuntuks tõhususe poolest. Kakao Kanana, SK Telecom A.X ja NCSoft VARCO lisavad platvormimudeleid.

**Fakt:** Korea valitsuse suveräänse alusmudeli projekt muutis 2025–2026 konkurssi: firmad pidid treenima mudeli nullist, tõestama päritolu ja avaldama kaalud. 2026. aasta suvel avaldasid LG K-EXAONE 2.0, SK Telecom A.X K2 ja Upstage Solar Open 2 suured MoE kaalud Apache 2.0 või Apache-laadse litsentsiga. Naver eemaldati konkursilt osaliselt seetõttu, et selle visiooniencoder kasutas külmutatud Qwen2.5-VL kaale. See on oluline tehniline detail: suveräänsus ei tähenda ainult kaalude asukohta, vaid ka seda, kas iga komponent on ise treenitud.

| Riik | Firma / labor | Mudel | Aasta | Juurdepääs ja märkus |
|---|---|---|---|---|
| Jaapan | rinna | Japanese GPT-2, GPT-NeoX, Nekomata, Youko | 2021– | Avatud kaalud, vestlus ja tegelased |
| Jaapan | ELYZA / KDDI | ELYZA-japanese-Llama-2/3 | 2023– | Avatud tuletised ja ettevõtte mudelid |
| Jaapan | Preferred Networks | PLaMo | 2023– | Osa avatud kogukonnalitsentsiga, Prime API/on-premise |
| Jaapan | NII | LLM-jp | 2023– | Apache 2.0, uurimiskonsortsium |
| Jaapan | Tokyo Tech / AIST | Swallow | 2023– | Jaapani jätkutreening avatud baasmudelitel |
| Jaapan | NTT, NEC, SoftBank, Rakuten | tsuzumi, cotomi, Sarashina, Rakuten AI | 2023– | Peamiselt ettevõtte/API, osa avatud |
| Korea | Naver Cloud | HyperCLOVA, HyperCLOVA X | 2021; 2023 | API ja ettevõtte juurutus, osa SEED kaale avatud |
| Korea | LG AI Research | EXAONE, K-EXAONE | 2021– | Osa avatud uurimislitsentsiga, K-EXAONE Apache 2.0 |
| Korea | Upstage | Solar | 2023– | Solar Open avatud, Solar Pro API |
| Korea | SK Telecom | A.X | 2024– | A.X K2 avatud Apache 2.0 riiklikus konkursis |
| Korea | Kakao, NCSoft | Kanana, VARCO | 2023– | Platvormi ja mängude/ettevõtte mudelid |

Allikad: [Jaapani ja Korea mudelid](https://flexicloud.co/blogs/japanese-korean-ai-models-gpus), [Korea mudelite jälgija](https://asiaai.fyi/guides/south-korea-frontier-models-tracker/), [Jaapani avatud mudelite ülevaade](https://jxiv.jst.go.jp/index.php/jxiv/preprint/download/682/2035).

**Tõenäoline:** Jaapan võidab rakendustes ja väikestes tööstusmudelites, Korea avatud suurte kaalude ja riikliku koordineerimisega. Kumbki ei ole veel Hiina ja USA tipu tasemel üldmudelis, kuid mõlemad on oma keeles tugevamad, kui globaalne edetabel näitab, sest edetabelid on sageli ingliskeelsed.

## 4. India, araabia maailm, Venemaa ja Iisrael

India probleem on mitmekeelsus: 22 põhiseaduslikku keelt, sadu murdeid, koodivahetus inglise keelega ja tohutu häälekasutus. Sarvam AI ehitab India keelte, kõne ja ettevõtte rakenduste mudeleid; Sarvam-1 oli 2 miljardi parameetriga avatud mudel, hilisemad Sarvam-M ja Sarvam-105B on suuremad ja osaliselt suletud. Krutrim, Ola asutaja Bhavish Aggarwali firma, sai India esimeseks tehisaru ükssarvikuks ja ehitab Krutrim mudeleid ning pilve. AI4Bharat, BharatGen, Soket Labs ja teised teevad avalikke andmestikke ja mudeleid. **Fakt:** IndiaAI missioon toetab arvutust ja kodumaiseid mudeleid, kuid India tugevus on praegu rakendused, kõne ja andmed, mitte üks globaalne tipmudel.

Araabia maailmas on raha ja riiklik tellimus tugevad. Araabia Ühendemiraatide Technology Innovation Institute avaldas Falcon 7B ja 40B 2023. aastal avatud kaaludega; Falcon sai rahvusvaheliselt tuntuks, kuigi selle araabia keele tugi oli alguses piiratud. Jais, mille tegid Inception/G42, MBZUAI ja Cerebras, algas Jais-13B-ga 2023. aastal araabia-inglise mudelina ja kasvas Jais 2 ja Jais 3 perekonnaks murrete toega. Saudi Araabia SDAIA ALLaM on araabia-inglise mudel, mille 7B versioon on avatud ja suurem versioon HUMAIN Chat rakenduses. Katari Fanar lisab araabia kultuuri ja islami teadmiste rõhu. Siin on kultuuriline kiht selge: mudel peab tundma formaalset araabia keelt, murdeid, araabia-inglise koodivahetust ja usulisi tekste, kuid ka riiklikke norme selle kohta, kuidas tundlikke teemasid käsitleda.

Venemaal on kaks suurt tegijat: Yandex YandexGPT ja Sberi GigaChat. YandexGPT algas 2023. aastal Yandexi otsingu, Alice assistendi ja ettevõtte API mudelina; varasem YaLM 100B oli 2022. aastal avatud vene-inglise mudel. GigaChat algas 2023. aastal Sberi vestlusmudelina, hiljem avaldati osa GigaChat kaale avatult. **Fakt:** Sanktsioonid, kiipide piirangud ja talentide väljavool on Venemaa mudelite arengut aeglustanud. **Tõenäoline:** Vene mudelid on vene keeles kasutatavad ja riigi jaoks olulised, kuid globaalsest tipust ühe-kahe põlvkonna kaugusel. Nende alignment järgib Vene seadusi ja riiklikku narratiivi; seda tuleb mõõta samamoodi nagu Hiina mudelite puhul, mitte eeldada.

Iisraeli AI21 Labs asutati 2017. aastal. Selle Jurassic mudelid olid varased suured API-mudelid, Jamba perekond 2024. aastal ühendas Mamba SSM-i ja Transformeri hübriidarhitektuuri pika konteksti jaoks. Jamba 1.5 ja Jamba 2 on ettevõtte ja avatud kaalude segamudel. Iisraeli eripära ei ole heebrea keel üksi, vaid arhitektuuri uuendus ja ettevõtte müük USA turule. DictaLM ja HeBERT katavad heebrea keelt spetsiifilisemalt.

| Riik | Firma / labor | Mudel | Aasta | Juurdepääs ja märkus |
|---|---|---|---|---|
| India | Sarvam AI | Sarvam-1, Sarvam-M, Sarvam-105B | 2024– | Osa avatud, suuremad API; India keeled ja kõne |
| India | Krutrim / Ola | Krutrim-1/2 | 2023– | Suletud API ja pilv, India keeled |
| India | AI4Bharat, BharatGen | IndicTrans, BharatGPT jm | 2020– | Avalikud andmed ja mudelid, mitte üks lipulaev |
| AÜE | TII | Falcon | 2023– | Avatud kaalud Falcon litsentsiga, hiljem araabia versioonid |
| AÜE | Inception/G42, MBZUAI, Cerebras | Jais | 2023– | Avatud kaalud, araabia murded |
| Saudi Araabia | SDAIA / HUMAIN | ALLaM | 2024– | 7B avatud, suurem rakenduses |
| Katar | QCRI | Fanar | 2025– | Araabia kultuur, osa avatud |
| Venemaa | Yandex | YaLM, YandexGPT | 2022; 2023– | YaLM avatud, YandexGPT API/tooted |
| Venemaa | Sber | GigaChat | 2023– | API, osa kaale avatud |
| Iisrael | AI21 Labs | Jurassic, Jamba | 2021; 2024– | API ja avatud Jamba variandid, Mamba-Transformer hübriid |

Allikad: [riikide mudelite loend](https://nairobionline.com/articles/countries-with-their-own-artificial-intelligence-ai-models-a-global-list.html), [araabia mudelid](https://flexicloud.co/blogs/arabic-llms-middle-east-ai-models), [globaalne võrdlus](https://www.genese-ai.com/en/chapitre-7).

## 5. Lõuna-Ameerika ja Aafrika — väikesed mudelid, suur keeleline töö

Lõuna-Ameerikas on Brasiilia Maritaca AI Sabiá perekond portugali keele mudel, mida müüakse API-na ja kasutatakse MariTalk rakenduses. Sabiá treenimine rõhutab Brasiilia portugali keelt, kohalikke eksameid ja õiguskorpust. Latam-GPT on Tšiili CENIA juhitud pan-Ladina-Ameerika projekt, mille eesmärk on hispaania keele ja piirkonna kultuuri mudel kohalike andmetega; see on rohkem koostöö ja andmekogumise projekt kui valmis tipmudel. BERTimbau, PTT5 ja teised varasemad portugali mudelid näitavad, et piirkonna keeletehnoloogia algas encoder-mudelitega.

Aafrikas on keelte arv tohutu ja andmed napid. Masakhane kogukond ehitas andmestikke ja mudeleid Aafrika keelte jaoks. AfroLM 2022. aastal eeltreeniti 23 Aafrika keelel encoder-mudelina. Lelapa AI InkubaLM 2024. aastal on 0,4 miljardi parameetriga väike generatiivne mudel viiele keelele: isiZulu, Yoruba, Hausa, suahiili ja isiXhosa. Nigeeria N-ATLAS ja teised riiklikud projektid püüavad katta sadu kohalikke keeli. **Fakt:** Need mudelid ei võistle parameetrite arvus; nende uuendus on andmete kogumine, koodivahetuse käsitlus ja mudeli käitamine odaval riistvaral.

**Teooria:** Aafrika ja Ladina-Ameerika mudelite tähtsus kasvab siis, kui hinnatakse mitte ainult ingliskeelset matemaatikat, vaid seda, kas mudel suudab teenindada inimest tema keeles, murdes ja kultuurilises kontekstis. Väike mudel, mis töötab kohalikus keeles ja kohalikus serveris, võib olla ühiskondlikult olulisem kui suurem mudel, mis seda keelt halvasti oskab.

## 6. Eesti nurk — EstBERT, TartuNLP ja eesti keel suurtes mudelites

Eesti keele lugu on väikese keele klassikaline probleem: kõnelejaid on umbes miljon, teksti on palju vähem kui inglise keeles, morfoloogia on rikas ja sõnavormid muutuvad. Seetõttu ei saa eesti keelt lihtsalt ingliskeelse mudeli peale lisada ja oodata sama kvaliteeti.

**Fakt:** Tartu Ülikooli keeletehnoloogia rühm TartuNLP avaldas EstBERT-i 2021. aastal. See on BERT-Base arhitektuuriga encoder-mudel, treenitud Eesti Rahvuskorpus 2017 peal, mis sisaldas Eesti viitekorpust 1990–2008, veebikorpusi 2013 ja 2017 ning Vikipeedia korpust. EstBERT ületas mitmekeelseid mBERT ja XLM-R mudeleid viiel ülesandel seitsmest: sõnaliigi märgendamine, morfoloogia, nimeüksused, tekstiklassifikatsioon ja sentiment. Kaalud on Hugging Face'is avalikud. EstBERT ei ole vestlusmudel; see on alus eesti keele analüüsiks.

TartuNLP töö ei piirdu EstBERT-iga. Neurotõlge on eesti keele masintõlge, Neurokõne kõnesüntees, EstNLTK keeletöötlusvahendid ja Tehisaru Baromeeter võrdleb suurte mudelite eesti keele oskust. 2024. aastal algas projekt „Eesti keele toetus suurtes generatiivsetes vabavaralistes keelemudelites“, mida veavad Tartu Ülikool, TalTech ja Eesti Keele Instituut riikliku programmi „Eesti keeletehnoloogia 2018–2027“ rahastusel. Eesmärk on lisada eesti keele tugi avatud baasmudelile, treenides LUMI superarvutil Soomes. 2025. aasta ülevaade ütleb, et esimene aasta keskendus andmete kogumisele ja testikomplektidele, teine aasta baasmudelite treenimise jätkamisele.

| Riik | Firma / labor | Mudel / projekt | Aasta | Juurdepääs ja märkus |
|---|---|---|---|---|
| Eesti | TartuNLP / Tartu Ülikool | EstBERT | 2021 | Avatud kaalud, encoder, eesti keele analüüs |
| Eesti | TartuNLP | Neurotõlge, Neurokõne | 2019– | Avalikud teenused ja mudelid tõlke/kõne jaoks |
| Eesti | Tartu Ülikool, TalTech, EKI | Eesti keele tugi generatiivsetes mudelites | 2024– | Riiklik projekt, LUMI, avatud baasmudeli kohandus |
| Läti / Eesti jaoks oluline | Tilde | TildeOpen-30B | 2025 | CC-BY-4.0, eesti keel 34 keele seas |
| EL | EuroLLM konsortsium | EuroLLM-22B | 2025 | Apache 2.0, eesti keel EL-i keelte seas |
| Šveits | Swiss AI Initiative | Apertus | 2025 | Apache 2.0, üle 1000 keele, eesti keele kvaliteet eraldi mõõta |

Allikad: [EstBERT artikkel](https://aclanthology.org/2021.nodalida-main.2.pdf), [EstBERT mudelikaart](https://huggingface.co/tartuNLP/EstBERT/blob/main/README.md), [Tartu Ülikooli projekt](https://cs.ut.ee/et/sisu/teadlased-opetavad-keelemudelitele-eesti-keelt-ja-kultuuri), [EKI ülevaade 2025](https://eki.ee/uudis/ulevaade-millised-keeletehnoloogia-arendused-said-tanavu-eestis-hoo-sisse/).

Kuidas eesti keel suurtes mudelites sees on? **Fakt:** GPT, Claude, Gemini, Llama, Mistral, Qwen ja teised suured mudelid oskavad eesti keelt mingil tasemel, sest nende treeningandmetes on veebiteksti, Vikipeedia, raamatuid ja tõlkeid. **Tõenäoline:** Eesti keele osakaal on enamikus globaalsetes korpustes väga väike, sageli alla 0,1 protsendi, ja tokenizer jagab eesti sõnad rohkemateks tükkideks kui inglise sõnad. Selle tulemus on puisem keel, vead käänetes, liitsõnades ja kultuurilistes viidetes. Täpne protsent sõltub mudelist ja seda ei avaldata; atlases ei tohi seda arvata faktiks.

Eesti jaoks on kolm teed. Esimene on kasutada globaalset tipmudelit API kaudu: parim üldvõimekus, kuid andmed ja reeglid väljaspool Eestit. Teine on avatud Euroopa mudel nagu TildeOpen, EuroLLM või Apertus, mida saab Eestis või EL-is käitada ja eesti andmetega edasi treenida. Kolmas on TartuNLP ja partnerite kohandus, kus eesti keele andmed, testid ja kultuur on teadlikult sees. **Teooria:** Eesti ei vaja nullist treenitud triljoni parameetriga mudelit; Eesti vajab mõõdetavat eesti keele kihti: kvaliteetset korpust, tokenizeri hindamist, kultuuriteste, avatud kohandust ja võimalust mudelit kohapeal käitada. See on sama õppetund nagu Korea konkursil: päritolu ja mõõtmine loevad rohkem kui loosung.

## 7. Kuidas kultuur ja keel treeningandmetes näha on

Kultuur ei ole mudelis üks lüliti. See on vähemalt viis kihti:

1. **Korpus.** Millised raamatud, ajalehed, foorumid, seadused, eksamid ja veebilehed treeningusse jõudsid. Araabia mudel, mis treenib murrete peal, erineb mudelist, mis treenib ainult formaalse araabia keele peal. Jaapani mudel, mis näeb ärikirju, erineb mudelist, mis näeb ainult Vikipeediat.
2. **Tokenizer.** Kui keel jagatakse ebaefektiivselt tükkideks, maksab kasutaja rohkem tokeneid ja mudel näeb sõna struktuuri halvemini. TildeOpen väidab morfoloogiarikaste keelte jaoks kohandatud tokenizeri eelist; Jais rõhutab araabia sõnavara; Hiina mudelid hiina märkide käsitlust.
3. **Instruct-andmed.** Kes kirjutas näidisküsimused ja vastused, millises keeles ja milliste normidega. Siin tekib viisakus, keeldumiste stiil ja see, kas mudel vastab kohaliku eksami või USA eksami formaadis.
4. **Alignment ja seadus.** Hiina generatiivse tehisaru meetmed, EL-i autoriõigus ja GDPR, Korea päritolunõue, Saudi ja AÜE riiklikud normid, Venemaa seadused. Need ei ole ainult filtri reeglid; need kujundavad andmete valikut.
5. **Hindamine.** Kui mudelit testitakse inglise keeles, näeb see hea välja ka siis, kui kohalik keel on nõrk. Seepärast on olulised kohalikud testid: Brasiilia eksamid Sabiá jaoks, araabia murdetestid Jaisi jaoks, eesti keele baromeeter TartuNLP jaoks.

**Fakt:** Sama mudel võib eri keeltes erinevalt käituda. CEIAS leidis Hiina mudelitel mandariini keeles tugevama poliitilise moonutuse kui inglise keeles. **Tõenäoline:** Sama kehtib ka teiste riikide mudelite kohta: kohalik keel aktiveerib kohalikud normid, andmed ja keeldumised tugevamini. Atlase testides tuleb seega iga mudelit küsida vähemalt inglise keeles, kodukeeles ja eesti keeles, ning tulemused eraldi kirja panna.

## 8. Suveräänsete mudelite poliitika tehniliselt

Suveräänsus ei ole üks omadus. Tehniliselt koosneb see kuuest kontrollpunktist:

| Kiht | Küsimus | Näide |
|---|---|---|
| Kaalud | Kas kaalud on alla laetavad ja millise litsentsiga? | Apertus Apache 2.0; Doubao suletud; Qwen segamudel |
| Andmed | Kas treeningandmete päritolu on dokumenteeritud? | EuroLLM korpus avalik; enamik tipmudeleid ei avalda |
| Arvutus | Kus mudel treeniti ja kus seda käitatakse? | TildeOpen ja Poro LUMI peal; Korea riiklik arvutus |
| Päritolu | Kas mudel on nullist treenitud või tuletatud? | Korea konkurss eemaldas Naveri Qwen encoderi tõttu |
| Alignment | Kelle reeglite järgi mudel keeldub? | Hiina meetmed, EL-i õigus, Saudi normid |
| Hooldus | Kes mudelit uuendab ja kui kaua? | Aleph Alpha platvorm versus ühekordne uurimismudel |

**Teooria:** Kõige tugevam suveräänne mudel ei ole tingimata kõige suurem, vaid see, mille kõiki kihte saab kontrollida ja mille hooldus jätkub pärast projekti lõppu. Euroopa nõrkus on hooldus: projekt lõpeb, mudel jääb Hugging Face'i, kuid järgmist versiooni ei tule. Hiina tugevus on hooldus ja turu suurus, nõrkus läbipaistvus ja alignmenti eksport. Korea üritab mõlemat ühendada riikliku konkursi ja avatud kaaludega. Eesti jaoks on realistlik eesmärk avatud baasmudel koos eesti kihiga, mida saab igal aastal uuendada.

## 9. Viis kuuma leidu

1. **Fakt:** Qwenist on saanud maailma avatud mudelite baaskiht. Üle 30 protsendi Hugging Face'i allaadimistest 2024. aastal ja üle 144 000 tuletise 2026. aasta loenduses tähendavad, et Hiina mudel ei ole enam ainult Hiina toode, vaid globaalne infrastruktuur. Miks oluline: paljud „kohalikud“ mudelid teistes riikides on tegelikult Qweni, Llama või DeepSeeki kohandused.
2. **Fakt:** Korea riiklik konkurss eemaldas Naveri osaliselt Qwen2.5-VL encoderi kasutamise tõttu. Miks oluline: suveräänsust hakatakse mõõtma komponentide päritoluga, mitte ainult lipu ja serveri asukohaga.
3. **Fakt:** Hiina mudelite poliitiline alignment on mõõdetav ja keelesõltuv. CEIAS: mandariini keeles 59 protsenti moonutust tundlikel teemadel versus 24 protsenti inglise keeles. Miks oluline: avatud kaalud kannavad alignmenti edasi; testima peab kodukeeles.
4. **Fakt:** TildeOpen-30B, Läti firma mudel, katab 34 keelt sealhulgas eesti keele, treeniti LUMI peal ja avaldati CC-BY-4.0 litsentsiga. Tootja väidab eesti keeles 28 protsenti paremat tõhususust kui Llama-3. Miks oluline: Eesti jaoks võib Baltikumi mudel olla praktilisem kui kauge tipmudel, kui väide sõltumatult kinnitub.
5. **Fakt:** Apertus ja EuroLLM avaldavad mitte ainult kaalud, vaid ka retseptid, korpused ja kontrollpunktid. Miks oluline: see on uus avatuse tase, kus mudelit saab uurida ja taastada, mitte ainult käitada. **Teooria:** Järgmine konkurentsieelis väikestele riikidele ongi selline läbipaistvus koos kohaliku keelekihiga.

## 10. Järjekorra soovitused 45 minuti tsüklile

1. **Eesti keele mõõtmine:** testi TildeOpen, EuroLLM-22B, Apertus, Qwen, Mistral ja TartuNLP kohandust samade eesti küsimustega: käänded, liitsõnad, kultuur, õigus, murre ja koodivahetus. Salvesta vastused ja tokenite arv.
2. **Hiina mudelite keeletest:** sama küsimustik inglise, mandariini ja eesti keeles DeepSeek, Qwen, GLM ja Kimi avatud kaaludele; märgi keeldumised ja raamistus eraldi.
3. **Korea konkursi järelkontroll:** K-EXAONE, A.X ja Solar päritolu, litsents ja kas kaalud on tõesti nullist treenitud.
4. **Jaapani väikemudelid:** rinna, ELYZA, PLaMo ja LLM-jp võrdlus ärikeeles ja viisakusvormides; GENIAC programmi tulemused.
5. **Araabia murded:** Jais, ALLaM, Falcon Arabic ja Fanar formaalse araabia, Egiptuse, Levandi ja lahe murrete testis.
6. **India kõne ja koodivahetus:** Sarvam ja Krutrim hindi-inglise ja tamili-inglise segakeeles.
7. **Aafrika väikemudelid:** InkubaLM ja AfroLM järelmudelid, andmestikud ja käitamine odaval riistvaral.
8. **Euroopa hoolduse audit:** millistel Euroopa mudelitel on viimase 12 kuu jooksul uus versioon, millised on projektina lõppenud.
9. **Venemaa ja Iisraeli eraldi kaart:** YandexGPT, GigaChat, Jamba arhitektuur ja juurdepääs Euroopast.
10. **Suveräänsuse register:** iga mudeli kuue kihi tabel atlase baasi, et „suveräänne“ ei oleks loosung, vaid mõõdetav väli.

## Allikate lühinimekiri

- Hiina: https://geotoolbox.ai/blog/chinese-ai-models-compared ; https://blog.prompt20.com/posts/chinese-ai-labs-complete-guide/ ; https://notebookfield.com/posts/chinese-open-weights-timeline/ ; https://pmc.ncbi.nlm.nih.gov/articles/PMC12910507/ ; https://ceias.eu/chinese-llms-and-the-spillover-effects-of-political-alignment/
- Euroopa: https://euroboxx.eu/european-ai-tools-comparison/ ; https://getleadwave.io/blog/sovereign-llms ; https://www.amd.com/en/blogs/2024/viking-7b-13b-33b-sailing-the-nordic-seas-of-multilinguality.html ; https://www.globenewswire.com/news-release/2025/10/15/3166901/0/en/Latvian-AI-company-Tilde-enters-the-global-AI-race-with-a-European-multilingual-model-and-safeguards-against-disinformation.html
- Jaapan ja Korea: https://flexicloud.co/blogs/japanese-korean-ai-models-gpus ; https://asiaai.fyi/guides/south-korea-frontier-models-tracker/ ; https://jxiv.jst.go.jp/index.php/jxiv/preprint/download/682/2035
- Araabia ja teised: https://flexicloud.co/blogs/arabic-llms-middle-east-ai-models ; https://nairobionline.com/articles/countries-with-their-own-artificial-intelligence-ai-models-a-global-list.html ; https://www.genese-ai.com/en/chapitre-7
- Ladina-Ameerika ja Aafrika: https://www.regulaite.eu/images/pdf/Amado2025.pdf ; https://aclanthology.org/2022.sustainlp-1.11.pdf ; https://arxiv.org/pdf/2408.17024
- Eesti: https://aclanthology.org/2021.nodalida-main.2.pdf ; https://huggingface.co/tartuNLP/EstBERT/blob/main/README.md ; https://cs.ut.ee/et/sisu/teadlased-opetavad-keelemudelitele-eesti-keelt-ja-kultuuri ; https://eki.ee/uudis/ulevaade-millised-keeletehnoloogia-arendused-said-tanavu-eestis-hoo-sisse/
