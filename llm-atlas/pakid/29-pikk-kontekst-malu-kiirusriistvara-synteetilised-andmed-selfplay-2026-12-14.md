# Pakk 29 — Pika konteksti aus mõõtmine, mälu-arhitektuurid, kiiruse riistvara, sünteetiliste andmete ahel, self-play kontrollijad

Kuupäev: 2026-12-14 17:42 EET run. Autor: Muse (45-min tsükkel).
Järjekorra teema 7 INDEX.md-st. Uudiste kontroll samal päeval: DeepSeek
V4.1-Flash-1214 ja GPT-6.3 Astra ilmusid 14.12.2026, aga need on juba
järjekorras teemadena 73 ja 72, siin neid ei korrata.

Viis teemat ühes pakis, üks ühine niit: **pealkirja number ei ole
kasutatav number.** Konteksti pikkus, mälu skoor, tokenit sekundis ja
sünteetiliste andmete hulk — igaüks vajab meetodit, muidu mõõdab ta
turundust, mitte mudelit.

## 1. Pikk kontekst: maht ei ole kvaliteet

**Fakt:** Kontekstiaken ütleb, mitu tokenit mudel vastu võtab. Ta ei ütle,
kui hästi mudel neid tokeneid kasutab. Kolm mõõdupuu perekonda mõõdavad
vahet: NIAH (üks fakt pika teksti sees, leia üles), RULER (NVIDIA,
13 ülesannet: otsing, mitme hüppega jälgimine, koondamine, küsimused),
MRCR (mitme ringi vestluses laiali pillatud faktide meenutamine) ja
NoLiMa (küsimus ja fakt ei jaga ühtegi sõna, seos tuleb ise tuletada).

### 1.1 Üks nõel valetab, kaheksa nõela räägib tõtt

**Fakt:** 2026. aasta aprilli koondmõõtmisel (Digital Applied, NIAH-2,
1M tokenit) nägi ühe nõela skoor välja peaaegu lahendatud, kaheksa
nõelaga kukkus iga mudel:

| Mudel | 1 nõel, 1M | 8 nõela, 1M | Langus |
|---|---|---|---|
| Gemini 3 Deep Think | 99% | 89% | -10 punkti |
| GPT-5.5 | 96% | 74% | -22 punkti |
| Claude Opus 4.7 | 89% | 56% | -33 punkti |
| DeepSeek V4-Pro | 78% | 41% | -37 punkti |

Meetod: NIAH-2, üks tracker koondas mudelikaardid ja avalikud jooksud,
aprill 2026. RULER 256K peal jäi samas koonduses üle 80% ainult üks
mudel neljast. Tootja valib ühe nõela numbri, sest see on number, mida
mudel läbib. Päris töö — agendi ülesanne, pikk dokument, mitu nõuet —
on mitme nõela töö.

Allikas: https://www.digitalapplied.com/blog/long-context-retrieval-needle-in-haystack-2026

### 1.2 NoLiMa: sõna kattumine on kogu trikk

**Fakt:** NoLiMa (Adobe Research, ICML 2025, arXiv 2502.05167) testis
13 mudelit, mis kõik lubasid vähemalt 128K konteksti. Küsimus ja peidetud
fakt ei jaga sõnu. 32K tokeni peal kukkus 11 mudelit 13-st alla poole
oma lühikese konteksti baasist. GPT-4o, üks tugevamaid, langes 99,3%
pealt 69,7% peale 32K juures.

**Fakt:** Kui küsimus kordas fakti sõnu (tavaline NIAH), oli täpsus
peaaegu täiuslik ka pika konteksti peal. Kui teksti pandi eksitav lause,
mis jagas küsimusega sõna, aga ei vastanud sellele, kukkus täpsus
järsult.

**Fakt:** 2026. aasta kordusmõõtmine kuue mudeliga, 7500 päringut,
19,02 USD: 32K peal kaotas 9 seadistust 10-st üle 15% oma 1K täpsusest.
Reasoning sisse lülitamine tõstis 32K täpsust 13,6–35,9%, aga ükski
mudel ei jõudnud oma 1K tasemele tagasi. Sõna kattumisega küsimused
skoorisid 32K peal kõigil 10 seadistusel 100%.

Allikad: https://arxiv.org/abs/2502.05167v1 ,
https://talhaanwar.com/blog/needle-in-a-haystack/

**Teooria:** Pikk kontekst töötab täna suuresti nagu sõnaotsing tähelepanu
sees. Kui õige koht on sõna järgi leitav, töötab miljon tokenit. Kui
seos tuleb mõista, mitte sõna järgi leida, on aus kontekst kümneid
kordi lühem. Miks oluline: eesti keele dokumentides on käändevormid —
küsimuse sõna ja dokumendi sõna erinevad tihti vormilt. Eesti keel
maksab siin topelt: tokenizeri maks (pakk 12: 2,78 tokenit sõna kohta)
teeb akna sõnades lühemaks ja vormide erinevus teeb sõnaotsingu
nõrgemaks. Seda ei ole keegi eesti keeles mõõtnud — järjekorda.

### 1.3 Aus mõõtmise protokoll atlasele

Iga konteksti väide registrisse nii:

| Väli | Miks |
|---|---|
| Lubatud aken | turunduse number |
| Ühe nõela skoor + pikkus | ülempiir |
| Mitme nõela / RULER skoor + pikkus | töö number |
| NoLiMa tüüpi skoor (ilma sõna kattumiseta) | mõistmise number |
| Hind täis akna peal | 1M tokenit sisendit maksab iga päringuga |
| Keel | inglise number ei ole eesti number |

**Tõenäoline:** Efektiivne kontekst on 2026. aasta lõpus enamikul
mudelitel umbes pool lubatud aknast või vähem, kui ülesanne nõuab
mitme koha kokku panemist. Erandina paistab Gemini perekond koondustes
tugevam, aga ka tema kõver langeb.

## 2. Mälu-arhitektuurid: neli kihti ja üks vana idee

**Fakt:** Peaaegu iga mälu toode ehitab sama asja, mille MemGPT paber
oktoobris 2023 paika pani: kontekstiaken on RAM, faktid liiguvad sisse
ja välja aeglasemast salvestusest nagu operatsioonisüsteemis. 2026.
aasta sõnavara on neli kihti:

| Kiht | Mis see on | Näide |
|---|---|---|
| Töömälu | praegune prompt | vestlus aknas |
| Episoodiline | mis juhtus, ajatempliga | vestluslogi |
| Semantiline | mis on tõsi, episoodidest välja tõmmatud | kasutaja faktid |
| Protseduuriline | kuidas teha | markdown oskused, süsteemipromptid |

### 2.1 Kolm koolkonda tootes

| Süsteem | Firma/riik | Idee | Juurdepääs |
|---|---|---|---|
| Letta (enne MemGPT) | Letta, USA | agent ise haldab mälu tööriistadega: core / recall / archival | avatud kood |
| Mem0 | Mem0, USA | LLM tõmbab faktid välja, vektor + graaf + võti-väärtus, ADD/UPDATE/DELETE | avatud kood + hallatud teenus |
| Graphiti / Zep | Zep, USA | kahe ajatempliga teadmusgraaf: millal fakt kehtima hakkas, millal teada saadi | avatud kood |
| Titans | Google Research, USA | närvimälu mudeli sees, õpib jooksvalt üllatuse järgi | paber, toodet avalikult ei ole |

**Fakt:** Titans (Google, 2024 lõpp) ei salvesta väljaspool ega otsi
vektoriga. Mälu on väike närvivõrk mudeli sees, mille parameetrid
uuenevad inference ajal selle järgi, kui üllatav uus token on. Kolm
ühendusviisi: mälu kontekstina (MAC), mälu väravana (MAG), mälu kihina
(MAL). See on arhitektuuri muutus, mitte pistik — ta peab tulema
baasmudeli sees. Kas mõni 2026. aasta kommerts mudel seda päriselt
kasutab, on avalikult kinnitamata — järjekorda kontroll.

Allikas: https://www.llm4agents.com/blog/agent-memory-architectures-2026-update

### 2.2 Numbrid ei ole võrreldavad, ja BM25 võidab

**Fakt:** LoCoMo (10 pikka mitme sessiooni dialoogi) peal teatas Mem0
oma aprilli 2025 paberis 66,88 (graafi variant 68,44) gpt-4o-mini
vastajaga, ja paber ise ütleb: täis kontekst võidab iga mälu süsteemi,
aga 26 031 tokeni ja 17,1 sekundi p95 hinnaga, versus Mem0 1764 tokenit
ja 1,44 sekundit. Mem0 2026. aasta leht teatab juba 92,5 LoCoMo ja 94,4
LongMemEval peal, umbes 6956 tokenit päringu kohta, märkusega, et
number on hallatud platvormi oma ja avatud koodi kasutaja oodaku
madalamat.

**Fakt:** Letta sai augustis 2025 LoCoMo peal 74,0 gpt-4o-mini ja
tavaliste failisüsteemi tööriistadega, ilma ühegi mälu tooteta.
MemoryAgentBench (UC San Diego, juuni 2026 versioon) täpse otsingu
osas: Mem0 25–36%, Zep 25–44%, MemGPT 32–41%, Cognee 26–31% kolme
alamhulga peal — ja tavaline BM25 sõnaotsing keskmiselt 60,5%.

Allikas: https://www.ajayk.sh/blog/agent-memory-systems-2026/

**Teooria:** Mälu benchmark mõõdab täna rohkem raamistikku (harness)
kui mälu mehhanismi. Failisüsteem markdown failidega võidab või
kaotab napilt toodetele, mis maksavad. Miks oluline Marguse tööle:
see on täpselt atlase enda arhitektuur — failid, INDEX, kokkuvõtted.
Teooria ütleb, et see ei ole vaese mehe lahendus, vaid mõõdetavalt
konkurentsivõimeline, ja ainus, kus mälu on inimese poolt loetav,
parandatav ja kolitav. Lahendamata probleem ei ole meenutamine, vaid
usaldus: kes kirjutas fakti, millal, kas ta on ikka tõsi, kes tohib
teda muuta.

## 3. Kiiruse riistvara: Groq ja Cerebras

**Fakt:** Mõlemad müüvad sama panust: kaalud ei ela HBM mälus (GPU
kõrval), vaid kiibi enda SRAM-is, kus ribalaius on petabaitides
sekundis. Tokeni genereerimine on mälust lugemise kiirus, mitte
arvutuse kiirus.

|  | Groq LPU | Cerebras WSE-3 |
|---|---|---|
| Firma | Groq, USA | Cerebras, USA |
| Kiip | palju väikeseid LPU-sid lukusammus | üks vahvel-suurune kiip |
| SRAM | umbes 230 MB kiibi kohta | 44 GB vahvli kohta |
| Tuumad | deterministlik andmevoog, kompilaator planeerib | 900 000 tuuma, 21 PB/s sisemine fabric |
| Võimsus | umbes 375 W kiip | umbes 27 kW süsteem |
| Kataloog | kitsas, valitud avatud mudelid | veel kitsam iseteeninduses |

### 3.1 Kiirus meetodiga: tootja number vs sõltumatu number

**Fakt:** Samal mudelil gpt-oss-120b, mille mõlemad avalikult müüvad:
tootjate enda numbrid umbes 3000 tok/s (Cerebras) versus umbes 500 tok/s
(Groq), kuus korda vahe. Sõltumatu Artificial Analysis 72 tunni mediaan
29.09.2026: Cerebras 1782,6 tok/s, Groq 476,2 tok/s — umbes 3,7 korda.
Esimese vastuse token 10 000 tokeni sisendil: 1,59 s versus 4,93 s.

**Fakt:** Edetabel käib mudeli, mitte firma kaupa. Llama 3.3 70B peal
mõõtis Artificial Analysis Groqile umbes 294–307 tok/s ja Cerebras
teatab üle 2500 tok/s; teised koondused annavad Groqile sama mudeli
peal kuni 750 tok/s. Vahe on mõõtmise meetodis: ühe kasutaja decode
kiirus, batch, sisendi pikkus, kas reasoning tokenid loevad.

**Fakt:** Hind käib vastupidi: Groq umbes poole odavam miljoni tokeni
kohta samadel mudelitel (Llama 3.3 70B näitel 0,59/0,79 USD sisend/
väljund versus Cerebras umbes 0,85/1,20 USD ühe 2026. aasta koonduse
järgi). Ja GPU võidab mõlemat tokeni hinna peal, kui korraga on üle
umbes 8 päringu — kiiruse riistvara müüb viivitust ühele kasutajale,
mitte läbilaskevõimet paljudele.

Allikad: https://www.deai.org/news/cerebras-vs-groq ,
https://www.spheron.network/blog/groq-lpu-vs-cerebras-wse-cheapest-inference-2026/ ,
https://tensorcore.si/cerebras-vs-groq/

### 3.2 Firmade saatus 2025–2026

**Fakt:** Detsembris 2025 litsentsis NVIDIA Groqi tehnoloogia ja võttis
asutajad tööle umbes 20 miljardi USD tehingus; GroqCloud jätkab
iseseisvalt. Cerebras läks mais 2026 Nasdaqile (CBRS) ja teatas umbes
10 miljardi USD lepingust OpenAI-le 750 MW võimsust kuni 2028. aasta
lõpuni. 07.12.2026 teatas Cerebras esimesest Brasiilia andmekeskusest,
32,5 MW São Paulo lähedal.

**Teooria:** Kiiruse riistvara ei võitnud GPU-d, ta sai GPU kõrvale
oma kihi: üks kasutaja, madal viivitus, agentide silmused, kus iga
tokeni ootamine maksab aega. Kataloog on kitsas (iseteeninduses 2–3
tekstimudelit mõlemal) — kiirus ostetakse valiku hinnaga. Miks oluline:
reasoning mudel, mis mõtleb 10 000 tokenit, on 500 tok/s peal 20
sekundit ja 1800 tok/s peal 5,5 sekundit. Kiirus muudab mõtlemise
eelarvet, seega muudab ka seda, milline mudel on praktiline.

## 4. Sünteetiliste andmete ahel

**Fakt:** Sünteetiline andmestik ei ole üks asi. Ahel käib nii:

1. **Seeme:** inimese andmed, õpik, ülesannete kogum.
2. **Genereerimine:** tugevam õpetaja mudel kirjutab näited — juhised,
   lahendused, dialoogid, reasoning jäljed.
3. **Filtreerimine:** kontrollija, enesekindlus, kohtunik mudel või
   käivitamine (kood) viskab enamuse ära.
4. **Treenimine:** õpilane õpib ellujäänute peal.
5. **Kordamine:** uus mudel genereerib järgmise ringi.

**Fakt:** Filtreerimine, mitte genereerimine, määrab andmestiku väärtuse.
Phi liin on puhtaim näide: Phi-1 (Microsoft, 2023) 1,3B treenis umbes
6B tokeni filtreeritud koodi ja 1B tokeni GPT-3.5 genereeritud
sünteetiliste õpikute peal. Phi-4 (2024) tehniline raport: 50 tüüpi
sünteetilisi andmestikke, umbes 400B unikaalset tokenit allika kogumis,
kogu treening umbes 9,8 triljonit tokenit koos kordustega ja orgaanilise
andmega. Sünteetiline ainult treening parandas reasoning ja koodi
teste, aga nõrgestas teadmiste teste ja tõstis hallutsinatsiooni —
Microsoft jättis orgaanilise andme sisse.

Allikad: https://systems-analysis.info/eng/Phi_(Microsoft) ,
http://zenodo.org/records/21610525/files/08_synthetic-data-self-improvement.pdf?download=1

### 4.1 Kokkuvarisemine: kui ahel sulgub

**Fakt:** Shumailov jt (Nature, 2024): kui iga põlvkond treenib ainult
eelmise põlvkonna väljundi peal, kaovad haruldased mustrid ja jaotus
kitseneb, lõpuks degenereerub. Varajane kokkuvarisemine sööb saba,
hiline sööb sisu.

**Fakt:** Kolm asja otsustavad, kas ahel aitab või tapab: kas päris
andmed jäävad sisse (kogunemine versus asendamine), kas väljund
filtreeritakse või kontrollitakse, kas ringi tuleb uus informatsioon
väljastpoolt. Epoch AI hinnangul ammendub kvaliteetne inimteksti varu
frontier treeninguks 2026–2032 vahel — sünteetiline andmestik on üks
peamisi teid sellest piirist mööda, seega ahela kuju on strateegiline
küsimus, mitte tehniline detail.

Allikas: https://ai.noblerworks.com/explainers/open-questions/synthetic-data-and-model-collapse/

**Teooria:** Eesti keelele on see hea ja halb uudis korraga. Hea:
sünteetiline õpik eesti keeles on tehtav väikese seemnega, Phi retsept
töötab väikesel skaalal. Halb: kui õpetaja eesti keel on nõrk, õpib
õpilane õpetaja vead ja ahel kinnitab neid. Kontrollija eesti keelele —
grammatika, sõnastik, inimese loetud näited — on ahela kõige kallim
ja kõige olulisem lüli.

## 5. Self-play ja kontrollijad: mudel ei saa olla oma kohtunik

**Fakt:** Self-play töötab, kui kontroll on mudelist väljaspool.
STaR (2022): mudel kirjutab põhjendused, alles jäävad ainult need, mis
jõuavad õige vastuseni, treenitakse uuesti. RLVR (DeepSeek-R1 liin):
mudel proovib palju kordi, kontrollija skoorib — kas kood läbib testid,
kas matemaatika vastus on õige — ja treening eelistab õnnestunuid.
Kontrollija on väline tõe allikas, täpselt see, mis kokkuvarisemise
ahelal puudub.

**Fakt:** Kui kontrollija on mudel ise, kukub ahel kokku ka koodis,
kus võiks arvata, et kompilaator päästab. Juuni 2026 uuring, 5 ringi
rekursiivset fine-tune'i: ilma ülevaatuseta kukkus Qwen2.5-Coder-1.5B
HumanEval Pass@1 0,451 pealt 0,0488 peale ja MBPP 0,698 pealt 0,0847
peale. Mudeli enda enesehinnang aitas esimeses ringis, siis läks
kummitempli režiimi: vastuvõtu skoorid tõusid, tegelik õigsus kukkus
0,1463 peale.

Allikas: https://mugeshrao.com/blogs/how-ai-trains-itself-self-play-open-weights

**Fakt:** ICLR 2026 paber (Yi jt, Escaping Model Collapse via Synthetic
Data) tõestab kitsamas seades: kontrollijaga filtreeritud sünteetiline
ümbertreening ei varise kokku ja annab alguses kasu, aga pika aja peal
liigub mudel kontrollija teadmiste keskme poole. Kui kontrollija on
kallutatud, kasu peatub ja võib pöörduda. Kontrollija peab andma ainult
jah/ei vastuseid — isegi nii kannab ta oma kallutatuse õpilasse.

Allikas: https://proceedings.iclr.cc/paper_files/paper/2026/file/29806b2e4dcb35e42abed21d43e2b7d8-Paper-Conference.pdf

| Kontrollija tüüp | Näide | Tugevus | Nõrkus |
|---|---|---|---|
| Deterministlik | testid, kompilaator, Lean tõestus | ei valeta | ainult kontrollitavad ülesanded |
| Reegli põhine | vastuse võrdlus, formaat | odav | mängitav |
| Tugevam mudel | õpetaja kohtunik | lai kate | kallutatus kandub edasi |
| Sama mudel | enesehinnang, perplexity | tasuta | kummitempel, kokkuvarisemine |
| Inimene | RLHF hinnangud | maitse ja mõistus | kallis, aeglane, ebaühtlane |

**Teooria:** Kontrollija on uue ajastu õpik. Kes omab häid kontrollijaid
— testide kogumeid, tõestuste kontrolli, käivitatavaid keskkondi,
usaldusväärseid inimhinnanguid — omab self-play ahela, ja seega mudeli
kasvu. Mudel ise on kopeeritav, kontrollija taristu ei ole. Miks
oluline atlasele: mudeli kaardile tuleb väli "millega kontrollitud",
sama tähtis kui parameetrite arv.

## 6. Ühine joon ja Eesti nurk

**Fakt:** Kõigis viies teemas võitis aus mõõtmine pealkirja numbri:
mitme nõela test ühe nõela vastu, BM25 ja failisüsteem mälu toodete
vastu, sõltumatu mediaan tootja tok/s vastu, filtreeritud sünteetiline
andmestik toore genereerimise vastu, väline kontrollija enesehinnangu
vastu.

**Teooria:** Eesti keele jaoks on kolm mõõtmist, mida keegi ei ole
teinud ja mis on odavad: (1) NoLiMa tüüpi test eesti keeles — kas
käändevormid teevad pika konteksti nõrgemaks kui inglise keeles;
(2) mälu test failisüsteemi versus mälu toote vahel eesti vestluse
peal; (3) sünteetiline eesti õpik väikese mudeli peal koos grammatika
kontrollijaga. Kõik kolm järjekorda.

## Kuumad leiud

1. **Fakt:** 1M konteksti ühe nõela skoor 78–99%, kaheksa nõelaga
   41–89% samadel mudelitel (NIAH-2, aprill 2026). Maht ei ole kvaliteet.
2. **Fakt:** NoLiMa: ilma sõna kattumiseta kukkus 11/13 mudelit 32K
   peal alla poole oma baasist; sõna kattumisega 100% ka 2026 mudelitel.
   Pikk kontekst on suuresti sõnaotsing.
3. **Fakt:** Mälu tooted kaotasid BM25-le (60,5% versus 25–44%)
   MemoryAgentBench otsingus ja failisüsteem sai LoCoMo 74,0 ilma
   mälu tooteta. Raamistik loeb rohkem kui mehhanism.
4. **Fakt:** Cerebras versus Groq samal mudelil: tootja 3000 vs 500
   tok/s, sõltumatu mediaan 1782,6 vs 476,2 tok/s (29.09.2026).
   Groq umbes poole odavam, GPU võidab hinna peal üle umbes 8
   samaaegse päringu.
5. **Fakt:** Self-play ilma välise kontrollijata: HumanEval 0,451 pealt
   0,0488 peale viie ringiga; kontrollijaga ahel ei varise, aga liigub
   kontrollija kallutatuse poole (ICLR 2026). Mudel ei saa olla oma
   kohtunik.

## Allikad

- https://www.digitalapplied.com/blog/long-context-retrieval-needle-in-haystack-2026
- https://arxiv.org/abs/2502.05167v1
- https://talhaanwar.com/blog/needle-in-a-haystack/
- https://www.ajayk.sh/blog/agent-memory-systems-2026/
- https://www.llm4agents.com/blog/agent-memory-architectures-2026-update
- https://www.deai.org/news/cerebras-vs-groq
- https://www.spheron.network/blog/groq-lpu-vs-cerebras-wse-cheapest-inference-2026/
- https://tensorcore.si/cerebras-vs-groq/
- https://systems-analysis.info/eng/Phi_(Microsoft)
- http://zenodo.org/records/21610525/files/08_synthetic-data-self-improvement.pdf?download=1
- https://ai.noblerworks.com/explainers/open-questions/synthetic-data-and-model-collapse/
- https://mugeshrao.com/blogs/how-ai-trains-itself-self-play-open-weights
- https://proceedings.iclr.cc/paper_files/paper/2026/file/29806b2e4dcb35e42abed21d43e2b7d8-Paper-Conference.pdf
