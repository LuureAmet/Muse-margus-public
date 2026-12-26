# Pakk B — Transformer-plahvatus 2017–2022 ja firmade hulga kasv

Kirjutatud: 2026-12-14, Muse rapid research tööline, Margus Meigo LLM/keelemudelite atlasele.
Sildid: **Fakt** = allikaga kinnitatud; **Tõenäoline** = mitu allikat või tugev järeldus, aga mitte lõplikult tõestatud; **Teooria** = tõlgendus, mida tuleb veel kontrollida.
Piir: kaardistame ja kirjeldame ajalooliselt-tehnoloogiliselt, lekkinud kaalude allalaadimislinke ei jaga, uusi kontosid ei loo.

## Lühikokkuvõte (short first)

**Fakt:** 2017. aasta juunis avaldasid kaheksa Google'i teadlast artikli "Attention Is All You Need" ja Transformer oli olemas. Viie aastaga, 2022. aasta lõpuks, oli sellest ühest arhitektuurist saanud kogu keeletehnoloogia keskne masin: Google BERT ja T5, OpenAI GPT-1, GPT-2 ja GPT-3, DeepMind Gopher ja Chinchilla, Meta OPT ja Galactica, Microsofti ja NVIDIA Megatron-Turing NLG 530 miljardit parameetrit, Google PaLM 540 miljardit. Samal ajal muutus tegijate kaart: 2017 tegid märkimisväärseid mudeleid peamiselt Google, Microsoft, Facebook/Meta, Baidu, ülikoolid ja üks noor OpenAI; 2022 oli juurde tulnud terve uus kiht — Anthropic, Cohere, AI21 Labs, EleutherAI, Aleph Alpha, Stability AI, Character.AI, Adept, Hugging Face kui taristu-firma — ning Hiina, Korea, Venemaa ja Iisraeli laborid tegid oma 100–300 miljardi parameetriga mudeleid.

**Fakt:** Parameetrite kasv oli ebanormaalne isegi arvutitehnika ajaloos. BERT-Large oktoobris 2018 oli 340 miljonit parameetrit. PaLM aprillis 2022 oli 540 miljardit, umbes 1588 korda rohkem kolme ja poole aastaga. GPT-1 117 miljonilt 2018. aasta juunis jõuti PaLM-ini umbes 4615-kordse kasvuga vähem kui nelja aastaga.

**Teooria (keskne tõlgendus selles pakis):** Plahvatus ei olnud ainult mudelite, vaid kolme asja korraga plahvatus: (1) skaala — parameetrid ja compute kasvasid kiiremini kui andmed, kuni Chinchilla 2022 näitas, et suured mudelid olid alatreeritud; (2) juurdepääsu vormid — avatud kaalud, API-only, staged release, gated research access ja maha võetud demo said igaüks oma ajaloolise prototüübi just 2018–2022; (3) firmade sugupuu — Transformer-artikli autorid ja OpenAI/Google'i inimesed lahkusid ja tegid uued firmad, nii et 2022. aasta kaart on suures osas kahe-kolme labori diasporaa kaart.

## 1. Kuidas loendada: meetod enne arve

Plaani loendamisreegel kehtib täielikult: "mitu firmat / mitu mudelit" ei ole üks arv. Iga arv tuleb koos meetodiga.

### 1.1 Epoch AI notable models

**Fakt:** Epoch AI peab andmebaasi "notable AI models" — mudelid, mis on kas tipptasemel tulemusega, laialt kasutusele võetud või ajalooliselt olulised. See on toimetuslik otsus, mitte looduslik konstant. Stanford AI Index kasutab sama Epoch AI andmestikku notable mudelite loendamiseks. Allikad: https://theindexofai.com/charts ja https://hai.stanford.edu/ai-index/2024-ai-index-report/research-and-development

Epoch AI põhjal koostatud aastatabelid (kontrollitud 2026-12 seisuga avaldatud kokkuvõtetest; arvud võivad hilisemate lisandustega veidi muutuda):

| Aasta | Notable mudeleid kokku | Ainult tööstus | Tööstus+akadeemia | Ainult akadeemia | USA-ga seotud | Hiinaga seotud |
|---|---|---|---|---|---|---|
| 2017 | 55 | 26 | 10–11 | 18–19 | 29 (teises loenduses 17 ainult-USA) | 10 (teises 4 ainult-Hiina) |
| 2018 | 37 | 23 | 8–10 | 4–6 | 27 | 1 |
| 2019 | 68 | 30–31 | 21–24 | 12–14 | 56 | 6 |
| 2020 | 50 | 25–26 | 13–16 | 9–11 | 37 | 8 |
| 2021 | 79 | 46 | 22–23 | 9–10 | 54 | 21 |
| 2022 | 91 | 50–53 | 20–23 | 17 | 68 | 12 |

Allikad: https://factsfigs.com/projects/ai-tools/who-builds-notable-ai-models ; https://citoyenapp.com/en/analyses/ai-global ; https://aisafetytracker.org/capability/

**Fakt ja hoiatus:** Erinevad kokkuvõtted annavad samast Epoch andmestikust veidi erinevad arvud, sest (a) andmebaasi täiendatakse tagantjärele, (b) mitme riigi organisatsioonidega mudel loendatakse kas iga riigi alla või "mixed" alla, (c) sektoriklassifikatsioon muutub. Seepärast on tabelis vahemikud seal, kus allikad lahknevad. See ei ole viga, see ongi loendusmeetodi õppetund.

**Fakt:** Suund on kõigis loendustes sama ja tugev: akadeemia üksi tegi 2017 umbes kolmandiku notable mudelitest, 2018–2022 enamasti alla viiendiku; tööstus üksi kasvas 26-lt (2017) 50–53-le (2022). Stanford AI Index 2023 sõnastas 2022. aasta kohta karmimalt oma toonase Epoch väljavõttega: tööstus 32 notable mudelit, akadeemia 3. Allikas: https://systems-analysis.info/eng/The_2023_AI_Index_Report

**Teooria:** Erinevus 32 vs 50+ ei tähenda, et keegi valetab; see tähendab, et "notable" lävi ja andmebaasi seis muutusid. Atlase jaoks tuleb iga arv salvestada koos kuupäeva ja definitsiooniga, muidu tekib võlts täpsus.

### 1.2 Stanford Ecosystem Graphs: foundation models

**Fakt:** Stanford AI Index teine loendus, Ecosystem Graphs, loendab foundation mudeleid (mitte kõiki notable ML mudeleid). Selle järgi ilmus 2023. aastal 149 foundation mudelit, rohkem kui kaks korda rohkem kui 2022. aastal (72) ja ligi 38 korda rohkem kui 2019. aastal — mis annab 2019. aasta arvuks umbes 4. Avatud (open) osakaal: 33,3 protsenti 2021, 44,4 protsenti 2022, 65,7 protsenti 2023. Allikad: https://hai.stanford.edu/ai-index/2024-ai-index-report/research-and-development ja https://www.aau.edu/newsroom/ai-index-state-ai-13-charts

**Fakt:** Samas loenduses oli tööstuse osakaal foundation mudelite seas 2023. aastal 72,5 protsenti (108 mudelit), akadeemia 28, koostöö 9, valitsus 4. Kumulatiivselt alates 2019 juhtis riikidest USA (182), järgnesid Hiina (30) ja Ühendkuningriik (21) 2023. aasta seisuga.

**Tõenäoline:** Foundation-model loendus alahindab 2017–2020 perioodi, sest mõiste ise sündis alles 2021. aasta augustis Stanfordi CRFM raportiga ja varasemad mudelid (BERT, GPT-2) loendatakse tagantjärele valikuliselt. Epoch notable-loendus sobib 2017–2022 jaoks paremini, Ecosystem Graphs 2021+ jaoks.

### 1.3 Hugging Face Hub: mudelite hulk, mis ei ole firmade hulk

**Fakt:** Hugging Face asutati 2016 New Yorgis teismeliste chatboti firmana. Oktoobris-novembris 2018, kohe pärast BERT-i, avaldasid nad pytorch-pretrained-bert teegi, millest sai transformers teek. 2020 käivitati Model Hub. Hub ületas 10 000 mudeli piiri 2021. aasta alguses. Allikad: https://zsjunai.github.io/history-of-ai/en/houses/huggingface ja https://artificialisintelligentia.wiki/ai-timeline

**Teooria:** Hub-i arv mõõdab fine-tune'ide ja koopiate plahvatust, mitte uute laborite arvu. Aga just see on oluline: 2021–2022 ei kasvanud ainult firmade, vaid ka iga mudeli järeltulijate hulk. Üks BERT sünnitas tuhandeid variante (DistilBERT, RoBERTa perekond, keelespetsiifilised BERT-id, sealhulgas hiljem EstBERT). Atlase register peab eristama baasmudelit, fine-tune'i, distillatsiooni ja merge'i, muidu loendab Hub-i arv sama asja tuhat korda.

## 2. 2017–2018: üks artikkel, kaks haru

**Fakt:** Transformer sündis Google Brain / Google Research keskkonnas. Kaheksa autorit: Ashish Vaswani, Noam Shazeer, Niki Parmar, Jakob Uszkoreit, Llion Jones, Aidan N. Gomez, Łukasz Kaiser, Illia Polosukhin. Algne mudel oli tõlkemudel, umbes 65 miljonit parameetrit. Allikas: https://brendanjameslynskey.github.io/LLM_History_03_The_Transformer/

2018 hargnes arhitektuur kaheks suureks haruks, mis määrasid järgmised viis aastat:

- **Encoder-haru (mõistmine):** Google BERT, oktoober 2018. Maskeeritud keelemudel, kahesuunaline kontekst. BERT-Base 110 miljonit, BERT-Large 340 miljonit parameetrit. Avatud lähtekood ja kaalud. Allikas: https://www.articsledge.com/post/language-model
- **Decoder-haru (genereerimine):** OpenAI GPT-1, juuni 2018. 117 miljonit parameetrit, autoregressiivne, generative pre-training pluss fine-tuning. Paper ja kaalud avalikud.

**Fakt:** Samal ajal ei olnud väli ainult Google ja OpenAI. Microsoftil oli Turing programm ja Bing, Facebookil FAIR (hiljem Meta AI), Baidul ERNIE liin algas 2019, Amazonil Alexa meeskond, NVIDIA-l Megatron töö algas 2019. Ülikoolidest olid tugevad Toronto, Stanford, CMU, Tsinghua, Oxford. Aga compute koondumine oli juba näha: Epoch tabelis langes akadeemia-ainult osakaal 2017. aasta umbes 19-lt 2018. aasta 4–6-le.

**Teooria:** 2018 oli viimane aasta, kus üks ülikooli labor võis veel tipptasemel keelemudeli üksi teha ilma suure firma compute'ita. Pärast GPT-2 ja T5 sai treeningu hind otsustavaks ja firmade hulk hakkas kasvama mitte ülikoolide, vaid compute omanike ja nende lahkujate arvelt.

## 3. Google liin: BERT, T5, Meena, LaMDA, GLaM, PaLM

Google oli selle perioodi kõige laiem tegija: üks firma, mitu paralleelset laborit ja mudeliperekonda (Google Brain, Google Research, DeepMind Londondis, mis ühinesid alles 2023 Google DeepMindiks).

### 3.1 BERT ja otsing — esimene massikasutus

**Fakt:** Oktoobris 2019 teatas Google, et BERT parandab otsingupäringute mõistmist umbes iga kümnenda ingliskeelse otsingu puhul ja nimetas seda suurimaks otsingu hüppeks viie aasta jooksul. 2020. aastaks mõjutas BERT peaaegu kõiki ingliskeelseid päringuid. Allikas: https://www.articsledge.com/post/language-model

See on perioodi kõige olulisem "äpp" fakt: esimene miljardite kasutajateni jõudnud Transformer ei olnud chatbot, vaid nähtamatu otsingu mõistmiskiht. Kasutaja ei näinud mudelit, nägi ainult paremaid tulemusi. Sama muster kordus Bingis, kus Microsoft kasutas BERT-i alates 2019.

### 3.2 T5: kõik on text-to-text

**Fakt:** T5 (Text-to-Text Transfer Transformer), oktoober 2019, kuni 11 miljardit parameetrit, treenitud C4 korpusel (Colossal Clean Crawled Corpus, filtreeritud Common Crawl). Iga ülesanne — tõlge, klassifitseerimine, kokkuvõte — sõnastati tekstist teksti ülesandena. Avatud kaalud Apache 2.0 litsentsiga. Allikad: https://en.wikipedia.org/wiki/List_of_large_language_models ja https://www.thomaskalnik.com/llm-evolution

**Tõenäoline:** T5 ja C4 mõju oli suurem kui T5 enda kasutus: C4-st sai paljude hilisemate mudelite treeningandmete eeskuju ja "text-to-text" raamistus valmistas ette instruction-tuning ajastu (Flan-T5, oktoober 2022).

### 3.3 Meena ja LaMDA: dialoog, mida ei julgetud välja lasta

**Fakt:** Meena, jaanuar 2020, 2,6 miljardit parameetrit, Google'i dialoogimudel, treenitud sotsiaalmeedia vestlustel. LaMDA (Language Models for Dialog Applications) tutvustati Google I/O-l mais 2021, paper jaanuar 2022, 137 miljardit parameetrit, treenitud dialoogiandmetel, fine-tune'itud kvaliteedi, ohutuse ja põhjendatuse järgi, oskas kasutada väliseid tööriistu nagu otsing ja kalkulaator. Allikad: https://kipply.github.io/blog/transformer-taxonomy/ ja https://medium.com/@justinmilner/a-timeline-recap-of-llms-part-2-5c8bcbaf4427

**Fakt:** LaMDA ei jõudnud 2021–2022 avaliku tootena kasutajateni, kuigi Google-l oli see olemas enne ChatGPT-d. Juunis 2022 sai LaMDA kuulsaks Blake Lemoine'i "tundlikkuse" väite kaudu — ajalooliselt oluline, sest see näitas, et dialoogimudel oli Google sees piisavalt veenev, et tekitada sisemise ja avaliku vaidluse, aga toode jäi ikka välja laskmata.

**Teooria:** Google takistus ei olnud tehnoloogia, vaid otsingu äri ja maine risk. See on perioodi keskne strateegiline fakt: kõige rohkem compute'i ja andmeid omanud firma hoidis oma dialoogimudelit kinni, samal ajal kui OpenAI lasi GPT-3 API ja hiljem ChatGPT välja. Firmade hulga kasv 2020–2022 on osaliselt selle kinnipidamise tagajärg: inimesed lahkusid ja tegid selle, mida Google ei lasknud teha (Character.AI on otsene näide).

### 3.4 Switch, GLaM ja PaLM: skaala kolm suunda

**Fakt:** Switch Transformer, jaanuar 2021, 1,6 triljonit parameetrit Mixture-of-Experts (MoE) arhitektuuriga — esimene triljoni parameetriga mudel, aga iga token kasutas ainult osa ekspertidest. GLaM, detsember 2021, 1,2 triljonit parameetrit MoE, 1,6 triljonit tokenit. PaLM (Pathways Language Model), aprill 2022, 540 miljardit tihedat (dense) parameetrit, 780 miljardit tokenit, treenitud 6144 TPU v4 kiibil Pathways süsteemiga. Allikad: https://en.wikipedia.org/wiki/List_of_large_language_models ja https://dataku.ai/blog/google-palm-540b-parameters-in-context

**Fakt:** PaLM-i treeningkulu hinnati AI Indexis umbes 8 miljonile dollarile ja mudel oli 360 korda suurem kui GPT-2. Allikas: https://systems-analysis.info/eng/The_2023_AI_Index_Report

**Teooria:** MoE liin (Switch, GLaM) oli tehnoloogiliselt õige suund — hilisemad suured mudelid on valdavalt sparse — aga 2021–2022 avalik tähelepanu läks tihedatele mudelitele (GPT-3, PaLM, MT-NLG), sest parameetrite arv oli lihtne pealkiri. Atlase register peab alati eristama koguparameetreid ja aktiivseid parameetreid tokeni kohta, muidu võrdleb see Switchi 1,6 triljonit ja PaLM-i 540 miljardit valesti.

## 4. OpenAI liin: GPT-1, GPT-2 hirm ja GPT-3 API

### 4.1 GPT-2 staged release

**Fakt:** GPT-2 tutvustati 14. veebruaril 2019. 1,5 miljardit parameetrit, treenitud WebTextil: 40 gigabaiti, 8 miljonit veebilehte, mis koguti Redditis jagatud linkidest. OpenAI ei avaldanud täismudelit, viidates pahatahtliku kasutuse riskile — automatiseeritud desinformatsioon, spam, solvav tekst. Avaldati väiksem 124 miljoni parameetriga versioon. Seejärel astmeliselt: 355 miljonit mais 2019, 774 miljonit augustis 2019, täis 1,5 miljardit 5. novembril 2019. Allikad: https://en.wikipedia.org/wiki/Generative_pre-trained_transformer ja https://en.m.wikipedia.org/wiki/GPT-2

**Fakt:** Reaktsioon oli kahepoolne: osa kiitis vastutustundlikku avaldamist, osa nimetas seda turunduseks — "too dangerous to release" kui tähelepanu võitmine. Täismudeli avaldamise järel ei järgnenud nähtavat kuritarvituse lainet.

**Teooria:** GPT-2 staged release lõi juurdepääsu poliitika uue vormi, mis kordub kogu atlases: mudel on olemas, paper on avalik, aga kaalud on kinni. See vorm sündis siin, mitte ChatGPT ajal. Samuti sündis siin vastureaktsioon: EleutherAI asutati 2020 otseselt soovist teha GPT-3 tasemel mudel avatult, sest OpenAI hoidis kaale kinni.

### 4.2 GPT-3 ja API kui toode

**Fakt:** GPT-3 paper "Language Models are Few-Shot Learners" ilmus 28. mail 2020. 175 miljardit parameetrit, umbes 117 korda rohkem kui GPT-2, treenitud umbes 300 miljardi tokeni peal. Kaale ei avaldatud kunagi. 11. juunil 2020 avas OpenAI API ootenimekirjaga, novembris 2021 eemaldati ootenimekiri. Septembris 2020 sai Microsoft GPT-3 alusmudelile eksklusiivse litsentsi, teised said juurdepääsu API kaudu. Allikad: https://www.ainu.se/en/blog/gpt-3-and-the-scaling-laws/ ja https://hoshank.vercel.app/books/language-models/07-the-gpt-lineage/

**Fakt:** Enne GPT-3 oli jaanuaris 2020 ilmunud Kaplan jt "Scaling Laws for Neural Language Models" — võimuseadused, mis tegid skaala ennustatavaks investeeringuks, mitte katseks. See on firmade kasvu majanduslik mootor: kui suurem compute annab ennustatavalt parema mudeli, saab raha tõsta skaala lubaduse peale.

**Fakt:** Codex, juuli-august 2021, oli GPT-3 järeltulija, mida treeniti lisaks avalikule GitHubi koodile. GitHub Copilot, tehniline eelvaade 29. juuni 2021, üldine kättesaadavus 21. juuni 2022, oli esimene massiline tasuline LLM-toode enne ChatGPT-d. Allikad: https://vectoringai.com/posts/milestone/2020-2025-AI-Milestones.html ja https://educated.space/article/github-copilot

## 5. DeepMind: Gopher, RETRO, Chinchilla

DeepMind oli Londoni labor, Alphabet'i tütar, aga organisatsiooniliselt Google Brainist eraldi kuni 2023. aastani. Selle perioodi kolm tööd on igaüks omaette suund.

**Fakt:** Gopher, detsember 2021 avaldatud (treenitud tegelikult 2020. aasta lõpus), 280 miljardit parameetrit, 300 miljardit tokenit MassiveText korpusest, hinnatud 152 ülesandel. RETRO, detsember 2021, 7,5 miljardit parameetrit, aga kasutas genereerimise ajal välise 2 triljoni tokeni andmebaasi otsingut ja saavutas GPT-3 ja Jurassic-1 taseme umbes 25 korda vähemate parameetritega. Chinchilla, märts 2022, 70 miljardit parameetrit, 1,4 triljonit tokenit, sama compute kui Gopheril, aga ületas Gopherit, GPT-3, Jurassic-1 ja Megatron-Turing NLG-d enamikul ülesannetel. Allikad: https://systems-analysis.info/eng/Gopher_(Google) ja https://kipply.github.io/blog/transformer-taxonomy/

**Fakt:** Chinchilla järeldus: senised suured mudelid olid oluliselt alatreeritud. Compute-optimaalne treening nõuab parameetrite ja tokenite võrdset skaleerimist, umbes 20 tokenit parameetri kohta. GPT-3 oli treenitud umbes 1,7 tokeniga parameetri kohta, PaLM umbes 1,4-ga.

**Teooria:** Chinchilla on perioodi kõige alahinnatum pöördepunkt. See muutis küsimuse "kui suur mudel" küsimuseks "kui palju andmeid ja compute'i tasakaalus". Kõik hilisemad avatud mudelid, mis treenivad väiksemaid mudeleid palju kauem, on Chinchilla lapsed. Samas näitab RETRO teist teed, mida 2022 veel ei võetud: mälu väljaspool parameetreid. Atlase jaoks on RETRO varane tõend, et retrieval ei ole RAG-ajastu leiutis, vaid 2021 DeepMindi arhitektuurne valik.

## 6. Meta, Microsoft, NVIDIA: avatud kaalude ja superärvuti vastused

**Fakt:** Facebook/Meta FAIR avaldas RoBERTa juulis 2019 (BERT-i paremini treenitud versioon, 355 miljonit parameetrit) ja BART-i oktoobris 2019. Meta OPT (Open Pretrained Transformer), mai 2022, 125 miljonit kuni 175 miljardit parameetrit, GPT-3 arhitektuuri koopia, kaalud uurijatele mitmekaubandusliku litsentsiga, koos avaldatud treeningpäevikuga, kus olid kirjas kõik krahhid ja taaskäivitused. Galactica, november 2022, 120 miljardit parameetrit, treenitud teaduskirjandusel, demo võeti maha vähem kui nädalaga, sest see genereeris valesid ja kallutatud teaduslikku teksti. Allikad: https://en.wikipedia.org/wiki/List_of_large_language_models ja https://www.thomaskalnik.com/llm-evolution

**Fakt:** Microsoft Turing-NLG, veebruar 2020, 17 miljardit parameetrit, toonane suurim. NVIDIA Megatron-LM, august-september 2019, 8,3 miljardit parameetrit ja tensor-parallelismi tehnika suurte mudelite jagamiseks GPU-de vahel. Megatron-Turing NLG (MT-NLG), oktoober 2021, Microsofti ja NVIDIA ühistöö, 530 miljardit parameetrit, treenitud Selene superarvutil üle 2000 A100 GPU-ga umbes kolm kuud, üle 3 miljoni GPU-tunni. Kaale ei avaldatud. Allikad: https://en.wikipedia.org/wiki/List_of_large_language_models ja https://aiwiki.ai/wiki/megatron_lm

**Teooria:** Kolm firmat, kolm juurdepääsu filosoofiat samal aastal: MT-NLG oli puhas võimekuse demonstratsioon ilma tooteta; OPT oli teaduse avatus koos päevikuga; Galactica oli hoiatus, et avatud demo ilma piisava testimiseta võetakse maha. Galactica maha võtmine novembris 2022, mõni nädal enne ChatGPT-d, on atlase "surm" perspektiivi varane näide: mudel ei surnud tehniliselt, demo suri maine tõttu, kaalud jäid alles.

## 7. Uued firmad: teine laine 2019–2022

See on pakk B tuumküsimus: kuidas firmade hulk kasvas ja kus. Vastus ei ole "palju startupeid", vaid kindel sugupuu.

### 7.1 EleutherAI — vastureaktsioon kinnistele kaaludele

**Fakt:** EleutherAI algas juulis 2020 Discordi kogukonnana, asutajad Connor Leahy, Sid Black, Leo Gao. Detsembris 2020 avaldati The Pile, 800 gigabaidine avatud treeningkorpus. Märtsis 2021 GPT-Neo 1,3 ja 2,7 miljardit parameetrit, juunis 2021 GPT-J 6 miljardit parameetrit Apache 2.0 litsentsiga, veebruaris 2022 GPT-NeoX-20B, toonane suurim avatud keelemudel. Allikad: https://pub.towardsai.net/the-generative-ai-revolution-exploring-the-current-landscape-4b89998fcc5f?gi=1e837ddc9fc8 ja https://aimpact.prandi.net/en/years/2021/

**Teooria:** EleutherAI tõestas, et vabatahtlike kollektiiv TPU-de annetatud compute'iga suudab teha mudeli, mis on lähedal GPT-3 Curie tasemele. See murdis 2020. aasta uskumuse, et LLM on ainult hiidfirmade mäng. Ilma EleutherAI-ta ei oleks BLOOM-i ega hilisemat avatud kaalude kultuuri samal kujul.

### 7.2 AI21 Labs ja Cohere — API-firmad enne ChatGPT-d

**Fakt:** AI21 Labs asutati 2017 Tel Avivis, Iisraelis (Ori Goshen, Yoav Shoham, Amnon Shashua). Jurassic-1, august 2021, 178 miljardit parameetrit, müüdi API kaudu, rõhk kontrollitavusel. Wordtune oli nende kirjutusassistent. Cohere asutati 2019 Torontos, Kanadas (Aidan Gomez, Ivan Zhang, Nick Frosst), ettevõtetele suunatud LLM API, esimesed mudelid 2021. aasta lõpus. Allikad: https://phoenixcodingacademy.pythonanywhere.com/pages/Artificial%20Intelligence/llm-companies.md ja https://itdoeswhatnow.com/orgs/

**Fakt:** Mõlemad müüsid LLM-i API-na enne ChatGPT-d. See lükkab ümber levinud loo, et LLM-äri algas 2022 novembris. Äri algas 2020 GPT-3 API-ga ja 2021 oli juba vähemalt kolm API pakkujat: OpenAI, AI21, Cohere, lisaks Aleph Alpha Euroopas.

### 7.3 Anthropic — OpenAI lõhenemine

**Fakt:** Anthropic asutati jaanuaris 2021 endiste OpenAI töötajate poolt, juhtisid Dario Amodei (OpenAI uurimisdirektor) ja Daniela Amodei. Mai 2021 tõsteti 124 miljonit dollarit Series A, juhtinvestor Jaan Tallinn. 2021–2022 ei avaldatud avalikku mudelit; töö oli Constitutional AI ja ohutusuuringud, Claude ilmus alles märtsis 2023. Allikad: https://aimpact.prandi.net/en/years/2021/ ja https://www.tellworld.net/history/large-models

**Teooria:** Anthropic on perioodi kõige olulisem firma, mis ei avaldanud perioodi jooksul ühtegi avalikku mudelit. See näitab loendamise lõksu: mudelite loendus 2021–2022 ei näe Anthropicut, aga firmade ja raha loendus näeb. Atlase register peab sisaldama ka "vaikivaid" laboreid, kelle olemasolu on fakt, aga mudel veel mitte.

### 7.4 Stability AI, Aleph Alpha, Character.AI, Adept

**Fakt:** Stability AI asutati 2019 Londonis (Emad Mostaque). Stable Diffusion, august 2022, avatud kaaludega tekstist pildiks mudel, ei ole keelemudel, aga muutis avatud kaalude poliitikat kogu väljal ja tõstis oktoobris 2022 raha 1 miljardi dollari valuatsioonil. Aleph Alpha asutati 2019 Heidelbergis, Saksamaal, Luminous mudelid 2021, Euroopa suveräänsuse rõhk. Character.AI asutati 2021 Noam Shazeeri ja Daniel De Freitase poolt pärast Google'ist lahkumist. Adept tuli varjust välja aprillis 2022, asutajad Ashish Vaswani ja Niki Parmar. Allikad: https://artificialisintelligentia.wiki/ai-timeline ja https://engatica.com/blog/attention-is-all-you-need-authors/

### 7.5 Hugging Face ja BigScience BLOOM

**Fakt:** Hugging Face Series C mais 2022: 100 miljonit dollarit, 2 miljardi dollari valuatsioon. BigScience projekt, mida vedas Hugging Face ja Prantsuse arvutuskeskus, avaldas 12. juulil 2022 BLOOM-i: 176 miljardit parameetrit, 46 loomulikku ja 13 programmeerimiskeelt, avatud kaalud ja avalikud treeningandmed. Allikad: https://zsjunai.github.io/history-of-ai/en/houses/huggingface ja https://github.com/Morpher-io/ai-links-awesome-generative-ai

**Teooria:** BLOOM oli perioodi ainus tõeliselt mitmekeelne ja mitmeriigiline suur mudel, mis ei olnud ühe firma omand. See on vastumudel nii OpenAI API-le kui ka riiklikele suveräänsetele mudelitele.

## 8. Teised riigid: suveräänsed mudelid enne ChatGPT-d

**Fakt:** 2021. aasta lõpuks oli vähemalt viiel riigil peale USA oma 100+ miljardi parameetriga mudel:

- **Hiina:** Baidu ERNIE 3.0 Titan, detsember 2021, 260 miljardit parameetrit, toonane suurim Hiina tihe mudel, treenitud PaddlePaddle platvormil Peng Cheng Labi ja Baidu klastritel, teadmusega rikastatud eeltreening. Huawei PanGu 200 miljardit 2021, BAAI Wu Dao 2.0 1,75 triljonit parameetrit MoE mais 2021. Allikad: https://huggingface.co/papers/2112.12731 ja https://www.marktechpost.com/2021/12/29/baidu-and-pcl-team-introduce-ernie-3-0-titan-a-pre-training-language-model-with-260-billion-parameters/
- **Korea:** Naver HyperCLOVA, mai 2021, 204 miljardit parameetrit (tehnilises raportis ka 82 miljardi versioon), 560 miljardit tokenit, koreakeelse andme rõhk. LG EXAONE tutvustati 2021. aasta detsembris LG AI Research poolt multimodaalse mudelina; parameetrite arvuks on eri allikates nimetatud kuni 300 miljardit, aga see arv on vähem kindlalt dokumenteeritud kui HyperCLOVA oma. Silt: EXAONE suurus **Tõenäoline**, olemasolu ja ajastus **Fakt**. Allikas: https://en.wikipedia.org/wiki/List_of_large_language_models
- **Venemaa:** Yandex YaLM 100B, juuni 2022, 100 miljardit parameetrit, inglise-vene, Apache 2.0 avatud kaalud — üks suurimaid avatult avaldatud mudeleid sel ajal. Sberbank ruGPT-3 liin 2021. Allikas: https://en.wikipedia.org/wiki/List_of_large_language_models
- **Iisrael:** AI21 Jurassic-1 178 miljardit, vt eespool.
- **Saksamaa/Euroopa:** Aleph Alpha Luminous, 2021, saksakeelse ja Euroopa keelte rõhk, API müük valitsustele ja ettevõtetele.

**Teooria:** Suveräänsete mudelite loogika sündis enne ChatGPT-d, mitte pärast. Korea, Hiina ja Venemaa mudelid olid vastus küsimusele: mis juhtub, kui meie keele ja kultuuri andmed on ainult USA mudelites? Epoch loenduses paistab see Hiina notable mudelite hüppena 2021. aastal (21 mudelit, teiste loenduste järgi 14 ainult-Hiina), mis langes 2022. aastal tagasi 12-le (6 ainult-Hiina). **Tõenäoline** selgitus: 2021 oli Hiina suurte mudelite avaldamise aasta, 2022 hakkasid regulatsioon ja avaldamise ettevaatlikkus arvu vähendama, mitte võimekust.

## 9. Sugupuu: kes lahkus kust

**Fakt:** Transformer-artikli kaheksa autorit lahkusid kõik Google'ist. Ajakava: Illia Polosukhin lahkus 2017 ja asutas NEAR (algul koodikirjutamise AI, hiljem plokiahel); Aidan Gomez asutas Cohere 2019; Noam Shazeer lahkus oktoobris 2021 ja asutas Character.AI; Jakob Uszkoreit asutas Inceptive 2021 (Transformer mRNA disainiks); Ashish Vaswani ja Niki Parmar asutasid Adept 2022; Łukasz Kaiser läks OpenAI-sse; Llion Jones lahkus viimasena 2023 ja asutas Sakana AI Tokyos. Allikad: https://neuron-makers.pages.dev/chapters/22_attention_is_all_you_need/ ja https://www.meta-guide.com/long-road-to-chatgpt/the-eight

**Fakt:** OpenAI diasporaa: Dario ja Daniela Amodei ning rühm teisi lahkusid 2020. aasta lõpus ja asutasid Anthropicu jaanuaris 2021. DeepMind diasporaa: Mustafa Suleyman, DeepMindi kaasasutaja, asutas Inflection AI 2022 koos Reid Hoffmaniga. Google Brain diasporaa laiemalt: David Ha ja teised Sakana AI-sse, endised Google'i inimesed Adeptis ja Essential AI-s.

| Lahkuja(d) | Kust | Uus firma | Aasta | Riik |
|---|---|---|---|---|
| Illia Polosukhin | Google | NEAR | 2017 | USA/globaalne |
| Aidan Gomez | Google Brain (intern) | Cohere | 2019 | Kanada |
| Dario ja Daniela Amodei jt | OpenAI | Anthropic | 2021 | USA |
| Noam Shazeer, Daniel De Freitas | Google | Character.AI | 2021 | USA |
| Jakob Uszkoreit | Google | Inceptive | 2021 | USA |
| Ashish Vaswani, Niki Parmar | Google Brain | Adept | 2022 | USA |
| Mustafa Suleyman | DeepMind | Inflection AI | 2022 | USA |
| Llion Jones | Google | Sakana AI | 2023 (perioodi järel) | Jaapan |

**Teooria:** Firmade hulga kasv 2019–2022 ei ole juhuslike startupide kasv, vaid kolme emalabori — Google Brain, OpenAI, DeepMind — inimeste lahkumise kaart. Iga lahkumine viis kaasa teadmise, mida ei olnud paperites: kuidas suurt mudelit tegelikult treenida, millised vead tekivad, kui palju compute'i vaja on. See "vaikiv teadmine" on põhjus, miks uued firmad suutsid kohe suuri mudeleid teha, kuigi avalik teadus oli kõigile kättesaadav.

## 10. Mis äppides neid kasutati enne ChatGPT-d

**Fakt:** Enne 30. novembrit 2022 kasutasid sajad miljonid inimesed Transformer-mudeleid iga päev, enamasti teadmata:

1. **Otsing:** Google Search BERT alates oktoobrist 2019, hiljem MUM 2021; Bing BERT alates 2019. Nähtamatu kiht, suurim kasutajate arv.
2. **Kood:** GitHub Copilot Codexiga alates juunist 2021, tasuline alates juunist 2022. Esimene LLM, mille eest üksikisikud otse maksid.
3. **Kirjutamine ja turundus:** Jasper (algul Jarvis), veebruar 2021, GPT-3 peal, jõudis esimese aastaga umbes 45 miljoni dollari aastakäibeni; Copy.ai, Writesonic ja kümned teised GPT-3 API peal. AI21 Wordtune. Allikas: https://api.finexus.net/api/history/75027900-d69a-4ab9-ac66-cbf3892c63db/html
4. **Mängud ja lood:** AI Dungeon, algul GPT-2, siis GPT-3 peal, interaktiivne tekstiseiklus; see oli paljude esimene kokkupuude genereeriva mudeliga ja ka esimene sisu-moderatsiooni vaidlus GPT-3 kasutuses.
5. **Klienditugi ja otsing ettevõtetes:** Cohere ja AI21 API kliendid, OpenAI API peal ehitatud tugirobotid ja kokkuvõtte tööriistad. Üldsus neid ei näinud, aga ettevõtete raha liikus juba.
6. **Tõlge ja klaviatuur:** Google Translate Transformer alates 2017. aastast (GNMT järel), Gmail Smart Compose alates 2018 (algul LSTM, hiljem Transformer-põhised mudelid). Detailne äppide ajalugu on pakk D teema, siin ainult piirjoon.

**Teooria:** ChatGPT ei toonud LLM-i kasutusse, see tõi LLM-i nähtavaks. Enne seda oli mudel kas nähtamatu (otsing), professionaalne (Copilot), või API taga peidus (Jasper). Seepärast alahindab avalik mälu perioodi 2019–2022: tehnoloogia oli juba massikasutuses, aga ilma näo ja nimeta.

## 11. Mudelite põhitabel 2017–2022

| Mudel | Firma/labor | Riik | Aasta | Parameetrid | Juurdepääs |
|---|---|---|---|---|---|
| Transformer (algne) | Google Brain/Research | USA | 2017 | 65M | Paper, avatud kood |
| GPT-1 | OpenAI | USA | 2018 | 117M | Avatud kaalud |
| BERT-Large | Google | USA | 2018 | 340M | Avatud kaalud |
| GPT-2 | OpenAI | USA | 2019 | 1,5B | Staged release, lõpuks avatud |
| RoBERTa | Facebook FAIR | USA | 2019 | 355M | Avatud kaalud |
| Megatron-LM | NVIDIA | USA | 2019 | 8,3B | Paper, kaalud suletud |
| T5-11B | Google | USA | 2019 | 11B | Avatud kaalud |
| Meena | Google | USA | 2020 | 2,6B | Suletud |
| Turing-NLG | Microsoft | USA | 2020 | 17B | Suletud |
| GPT-3 | OpenAI | USA | 2020 | 175B | API only |
| Switch Transformer | Google | USA | 2021 | 1,6T MoE | Paper |
| GPT-Neo / GPT-J | EleutherAI | Globaalne kollektiiv | 2021 | 2,7B / 6B | Avatud kaalud |
| HyperCLOVA | Naver | Korea | 2021 | 204B | Suletud |
| Jurassic-1 | AI21 Labs | Iisrael | 2021 | 178B | API |
| Codex | OpenAI | USA | 2021 | GPT-3 järeltulija | API, Copilot |
| MT-NLG | Microsoft + NVIDIA | USA | 2021 | 530B | Suletud |
| GLaM | Google | USA | 2021 | 1,2T MoE | Suletud |
| Gopher | DeepMind | Ühendkuningriik | 2021 | 280B | Suletud, paper |
| RETRO | DeepMind | Ühendkuningriik | 2021 | 7,5B + väline mälu | Paper |
| ERNIE 3.0 Titan | Baidu + Peng Cheng Lab | Hiina | 2021 | 260B | Suletud |
| LaMDA | Google | USA | 2021/2022 | 137B | Suletud |
| GPT-NeoX-20B | EleutherAI | Globaalne | 2022 | 20B | Avatud kaalud |
| Chinchilla | DeepMind | Ühendkuningriik | 2022 | 70B | Suletud, paper |
| PaLM | Google | USA | 2022 | 540B | Suletud, hiljem API |
| OPT-175B | Meta | USA | 2022 | 175B | Uurijatele, mitmekaubanduslik |
| YaLM 100B | Yandex | Venemaa | 2022 | 100B | Avatud kaalud |
| BLOOM | BigScience / Hugging Face | Prantsusmaa/globaalne | 2022 | 176B | Avatud kaalud |
| Galactica | Meta | USA | 2022 | 120B | Demo maha võetud, kaalud alles |
| Stable Diffusion | Stability AI | Ühendkuningriik | 2022 | Pildimudel, mitte LLM | Avatud kaalud |

Allikad tabeli jaoks: https://en.wikipedia.org/wiki/List_of_large_language_models ; https://tokenusage.dev/publications/oct-26-model-sizes ; https://www.thomaskalnik.com/llm-evolution

## 12. Firmade kaart 2022 lõpus

**Fakt ja kokkuvõte:** 2022. aasta novembriks, vahetult enne ChatGPT-d, oli kaardil vähemalt neli kihti:

1. **Hiidfirmad oma laboritega:** Google (Brain + Research + DeepMind), Microsoft (+ OpenAI litsents), Meta, Amazon, NVIDIA, Baidu, Alibaba, Tencent, Huawei, Naver, LG, Yandex, Sberbank.
2. **Uued LLM-firmad:** OpenAI, Anthropic, Cohere, AI21 Labs, Aleph Alpha, Character.AI, Adept, Inflection AI, Stability AI.
3. **Avatud ökosüsteem:** EleutherAI, Hugging Face, BigScience, LAION.
4. **Vaikivad ja tulevased:** Anthropic ilma avaliku mudelita, Mistral veel asutamata (2023, endised DeepMind/Meta inimesed Pariisis), xAI veel olemas olemata.

**Teooria:** Järgmise perioodi (pakk C) firmade plahvatus ei alga tühjalt kohalt. Kõik ChatGPT-järgse aja suured mängijad peale Mistrali ja xAI olid 2022 lõpus juba olemas, paljudel oli mudel või API juba müügil. ChatGPT muutis raha ja tähelepanu hulka, mitte tegijate nimekirja nullist.

## 13. Viis kuuma leidu

1. **Fakt:** BERT otsingus 2019 oli esimene miljardikasutusega Transformer ja see oli nähtamatu. Miks oluline: LLM massikasutus algas kolm aastat enne ChatGPT-d, aga ilma kasutajaliideseta, seepärast avalik ajalugu algab valest kohast.
2. **Fakt:** GPT-2 staged release veebruaris-novembris 2019 lõi juurdepääsu poliitika vormi "paper avalik, kaalud kinni", ja EleutherAI sündis selle vastureaktsioonina. Miks oluline: avatud ja suletud mudelite vaidlus ei ole 2023. aasta leiutis, selle prototüüp on 2019.
3. **Fakt:** Chinchilla märtsis 2022 näitas, et GPT-3, Gopher ja PaLM olid kõik alatreeritud; 70B mudel 1,4 triljoni tokeniga ületas 530B MT-NLG. Miks oluline: skaala võidujooks muutus andmete ja tasakaalu võidujooksuks, ja kõik hilisemad tõhusad avatud mudelid on selle järelduse lapsed.
4. **Fakt:** Kõik kaheksa Transformer-artikli autorit lahkusid Google'ist ja asutasid või juhtisid vähemalt seitset firmat (Cohere, Character.AI, Adept, Inceptive, NEAR, Sakana AI, Essential AI). Miks oluline: firmade kaart 2022 on suures osas ühe labori diasporaa, mitte sõltumatute leiutiste kaart.
5. **Fakt:** 2021 lõpuks oli Hiinal, Koreal, Iisraelil ja Venemaal oma 100–260 miljardi parameetriga mudelid ning AI21 ja Cohere müüsid LLM API-t enne ChatGPT-d. Miks oluline: suveräänsed mudelid ja LLM-äri algasid enne ChatGPT-d; ChatGPT kiirendas, ei alustanud.

## 14. Järjekorra soovitused edasiseks

1. **Loenduse külmutamine:** salvestada Epoch AI andmebaasi seis kuupäevaga ja korrata tabel iga kvartali järel, et näha tagantjärele lisandusi. Ilma selleta ei saa arvude muutust tõlgendada.
2. **Vaikivad laborid 2021–2022:** Anthropicu sisemised mudelid, Google LaMDA sisemine kasutus, Amazon AlexaTM (20B, 2022) — mudelid, mis olid olemas, aga avalikku release'i ei saanud.
3. **EXAONE ja PanGu/Wu Dao kontroll:** parameetrite arvud ja treeningandmed on nõrgalt dokumenteeritud; vaja korea- ja hiinakeelseid algallikaid.
4. **BERT perekonna loendus:** mitu BERT varianti Hugging Face Hubis 2022 lõpuks oli ja millistes keeltes, sealhulgas eesti keele koht enne EstBERT-i.
5. **GPT-3 API majandus:** hinnad, kliendid, Jasper ja Copilot käive — esimene LLM turu suurus enne ChatGPT-d.
6. **RETRO ja retrieval liin:** miks 2021 arhitektuurne retrieval ei saanud 2022 standardiks ja kuidas see hiljem RAG-na tagasi tuli.
7. **Galactica ja LaMDA Lemoine juhtum** pakk E jaoks: maha võtmine ja sisemine leke kui juurdepääsu vormid.

## Allikad

- Epoch AI notable models kokkuvõtted: https://theindexofai.com/charts ; https://factsfigs.com/projects/ai-tools/who-builds-notable-ai-models ; https://citoyenapp.com/en/analyses/ai-global ; https://aisafetytracker.org/capability/
- Stanford AI Index: https://hai.stanford.edu/ai-index/2024-ai-index-report/research-and-development ; https://systems-analysis.info/eng/The_2023_AI_Index_Report ; https://www.aau.edu/newsroom/ai-index-state-ai-13-charts
- Mudelite ajalugu ja parameetrid: https://en.wikipedia.org/wiki/List_of_large_language_models ; https://tokenusage.dev/publications/oct-26-model-sizes ; https://www.thomaskalnik.com/llm-evolution ; https://www.articsledge.com/post/language-model
- GPT liin: https://en.wikipedia.org/wiki/Generative_pre-trained_transformer ; https://en.m.wikipedia.org/wiki/GPT-2 ; https://www.ainu.se/en/blog/gpt-3-and-the-scaling-laws/
- DeepMind: https://systems-analysis.info/eng/Gopher_(Google) ; https://kipply.github.io/blog/transformer-taxonomy/
- Firmad ja sugupuu: https://phoenixcodingacademy.pythonanywhere.com/pages/Artificial%20Intelligence/llm-companies.md ; https://itdoeswhatnow.com/orgs/ ; https://brendanjameslynskey.github.io/LLM_History_03_The_Transformer/ ; https://neuron-makers.pages.dev/chapters/22_attention_is_all_you_need/ ; https://www.meta-guide.com/long-road-to-chatgpt/the-eight
- EleutherAI, Anthropic, ajajoon 2021: https://aimpact.prandi.net/en/years/2021/ ; https://www.tellworld.net/history/large-models
- Hugging Face ja Stability: https://zsjunai.github.io/history-of-ai/en/houses/huggingface ; https://artificialisintelligentia.wiki/ai-timeline
- ERNIE: https://huggingface.co/papers/2112.12731 ; https://www.marktechpost.com/2021/12/29/baidu-and-pcl-team-introduce-ernie-3-0-titan-a-pre-training-language-model-with-260-billion-parameters/
- Äpid enne ChatGPT-d: https://api.finexus.net/api/history/75027900-d69a-4ab9-ac66-cbf3892c63db/html ; https://educated.space/article/github-copilot ; https://vectoringai.com/posts/milestone/2020-2025-AI-Milestones.html
