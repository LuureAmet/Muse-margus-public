# Pakk H — register, baasi disain ja huvitavate omaduste kataloog

LLM ja keelemudelite atlas, rapid pakk H.
Koostatud: 2026-12-14 öösel EET, Muse rapid tööline.
Plaani alus: `00-rapid-plan-ja-perspektiivid.md`.
Sildid: **Fakt** = allikaga kontrollitav, **Tõenäoline** = tugev järeldus mitmest
allikast, **Teooria** = tõlgendus või prognoos, **Loogika-järeldus** = definitsioonist
parataamatult tulenev järeldus. Iga loendusarv käib koos meetodiga: kes loendas,
mida loendas, millal loendas. Ilma meetodita arv on selles atlases kehtetu.

See pakk ei korda pakke A–G, vaid annab atlasele mõõteriistad:
loendusmetoodika, kaardi skeemi täienduse koos taksonoomiaga, huvitavate
omaduste kataloogi, portaali vaated ja 45 minuti järjekorra.

---

## 1. Loendusmetoodika: kuidas üldse lugeda „mitu firmat / mitu mudelit"

### 1.1 Põhiprobleem: üks küsimus, vähemalt kuus eri objekti

**Loogika-järeldus:** küsimusele „mitu keelemudelit maailmas on" ei ole üht
vastust, sest sõna „mudel" tähendab eri loendustes eri objekti:

1. **Arhitektuur / idee** — näiteks Transformer (2017), LSTM (1997), BitNet.
   Neid on kümneid kuni sadu, ja nende sünd on haruldane sündmus.
2. **Treeningrun / checkpoint** — üks konkreetne treenimine kindlate kaaludega,
   näiteks GPT-3 175B, Llama 3.1 405B. Neid on tuhandeid avalikke, palju rohkem
   avaldamata.
3. **Release / toode** — sama checkpoint eri nimede, suuruste ja litsentsidega
   välja antuna. Üks treening võib anda kümme release'i, üks release võib
   sisaldada mitut checkpointi (MoE eksperdid, eri kvantimised).
4. **Repo / fail** — Hugging Face'i üks mudeli repo. See võib olla peegel,
   kvantiseeritud koopia, LoRA adapter, merge, test, tühi katse või päris uus
   treening. Neid on miljoneid.
5. **Paper / arXiv release** — kirjeldus, mitte tingimata kaalud. Üks mudel võib
   anda mitu paperit, üks paper võib kirjeldada mudelit, mida kunagi välja ei
   antud.
6. **Firma / labor / organisatsioon** — juriidiline või sotsiaalne üksus, mis
   võib teha ühe mudeli või tuhat, võib olla ülikooli labor, tütarfirma,
   konsortsium, anonüümne kollektiiv või üks inimene garaažis.

Iga loendusallikas valib ühe neist objektidest ja vaikib teistest. Atlase reegel
on seepärast: **kunagi ära kirjuta arvu ilma objektita**. Õige lause on
„Epoch AI loendas 2025. aasta kohta 111 notable mudelit" või „Hugging Face'i
Hubis oli 2025. aasta lõpus 2 264 880 avalikku mudeli repot", mitte „2025
tehti 111 / 2,2 miljonit mudelit". Mõlemad arvud on tõesed ja mõlemad valetavad,
kui nad üksi seisavad.

### 1.2 Epoch AI notable models: kureeritud tipp

**Fakt:** Epoch AI peab andmebaasi „Data on AI models", kus eraldi kiht on
„notable" mudelid: mudelid, mis saavutasid state-of-the-art tulemuse, on
kõrgelt tsiteeritud (üle 1000 tsiteeringu), ajalooliselt olulised või laialt
kasutatud. Andmebaas ulatub tagasi umbes 1950. aastani, aga Epoch ise ütleb, et
kattuvus enne 2010. aastat on hõre. Kogu baasis on üle 3700 mudeli kirje,
notable kihis umbes 1100 mudelit (1102–1104 eri lugemistel 2026. aasta
detsembris; arv liigub, sest baasi täiendatakse pidevalt). Notable mudelitest
873 avaldati aastatel 2010–2025. Allikad:
https://ourworldindata.org/how-much-computation-data-and-parameters-go-into-todays-ai-models
ja https://factsfigs.com/projects/ai-tools/who-builds-notable-ai-models

**Fakt:** aasta kaupa näeb Epoch nii: 2010. aastal 10 notable mudelit, 2016.
aastal 49, 2023. aastal 119, 2025. aastal 111. 2025. aasta 111 mudelist tegid
firmad 102 ehk umbes 92 protsenti; akadeemia osa on pärast 2023. aastat peaaegu
nullilähedane. 2026. aasta osaline lugemine (kuni 10. novembrini) andis 101
mudelit, neist 99 firmadelt. Allikas:
https://factsfigs.com/projects/ai-tools/who-builds-notable-ai-models

**Fakt:** riigi kaupa andis Epoch 2025. aasta kohta (elav baas, loetud 2026.
aasta detsembris) USA organisatsioonidele 66, Hiinale 36 ja Lõuna-Koreale 8
notable mudelit, kokku 111. Stanford AI Indexi trükitud versioon samade andmete
kohta ütleb USA 59, Hiina 35, Lõuna-Korea 8. Erinevus ei ole viga, vaid ajastus:
Epoch lisab mudeleid tagantjärele edasi, AI Index külmutab ühe hetke.
Allikad: https://aiadoption.org/data/notable-ai-models-by-country/ ja
https://hai.stanford.edu/assets/files/ai_index_report_2026_chapter_1_research_development.pdf

**Fakt:** juurdepääsu kaupa: 2025. aasta 111 notable mudelist 47 ilmus avatud
kaaludega, 56 ainult API-na, 8 jäi avaldamata. 2026. aasta osalises lugemises
105 mudelist 38 avatud kaaludega, 59 API-only. Allikas:
https://aisafetytracker.org/capability/

Mida Epoch mõõdab hästi: **tipu ajalugu**. Kes tegi läbimurde, millal, mis
riigis, kui palju arvutusvõimsust kulus. Epoch on ainus allikas, kus on koos
treeningcompute, parameetrid, andmemaht ja organisatsioon pikas ajateljes.

Kus Epoch valetab või vaikib:

- **Kureerimine on toimetuslik otsus.** „Notable" ei ole loodusseadus. Mudel,
  mis oli ühes kultuuris või ühes äpis tohutult oluline, aga ei teinud
  benchmarki rekordit ega saanud 1000 tsiteeringut, võib puududa. **Tõenäoline:**
  ingliskeelne ja lääne nähtavus on baasis üleesindatud.
- **Tagantjärele täiendamine muudab minevikku.** 2023. aasta arv võib 2026.
  aastal olla suurem kui 2024. aastal loetuna. Aastate võrdlus peab seepärast
  kasutama sama lugemiskuupäeva väljavõtet.
- **Parameetrite saladus.** 1104 notable mudelist 736-l on mingi parameetrite
  arv, aga ainult 425-l on arv, mille päritolu saab arendaja, paperi või mudeli
  kaardini tagasi viia. Frontier mudelite puhul on avalikustamine peaaegu
  peatunud: uuemate suurte mudelite suurust me sisuliselt ei tea, baasis on
  hinnangud siltidega „likely" ja „speculative". Allikas:
  https://alansalomon.ai/ai-museum/the-disclosure-gap
- **Firma ei võrdu mudel.** Epoch loendab mudeleid, mitte firmasid. Google'il on
  2014–2025 kokku 194 notable mudelit, Alibaba'l 28, aga see ei ütle, mitu
  firmat maailmas keelemudeleid teeb. Üks firma võib anda 20 mudelit aastas,
  kakssada firmat ei anna ühtki notable mudelit. Allikad:
  https://aiadoption.org/google-ai-statistics/ ja
  https://aiadoption.org/alibaba-ai-statistics/

Atlase kasutus: Epoch on meie **selgroog tipu ja firmade sugupuu jaoks**, aga
iga Epoch'i arv kirjutatakse koos lugemiskuupäevaga ja sõnaga „notable".

### 1.3 Hugging Face: reposid, mitte mudelid

**Fakt:** Hugging Face'i Hubi avalike mudeli repode arv kasvas nii:
30. detsembril 2022 loendur 108 473; detsembri 2023 lõpus 450 208;
25. septembril 2024 ületati miljon; juuli 2025 lõpus üle 1,8 miljoni;
oktoobris 2025 2 126 833; 2025. aasta lõpus 2 264 880; 3. augustil 2026
2 963 204; 14. augustil 2026 3 011 630; 7. detsembril 2026 loeti Hubi listist
3 305 776. Aasta lisandused: 2022 umbes 100 000, 2023 umbes 342 000,
2024 umbes 630 000, 2025 täpselt loetuna 1 184 880 — rohkem kui kõik eelnevad
aastad kokku. Allikad:
https://huggingface.co/blog/ivanfioravanti/three-million-models-and-counting ja
https://research.strata2signal.com/a-short-history-of-hugging-face/index.html

**Fakt:** 2025. aasta kevade / 2026. aasta kevade raporti järgi kasvas Hub
2025. aastal 13 miljoni kasutajani, üle 2 miljoni avaliku mudeli ja üle
500 000 avaliku datasetini. Keskmine allalaaditud avatud mudeli suurus kasvas
827 miljonilt parameetrilt 2023. aastal 20,8 miljardini 2025. aastal, samal
ajal kui mediaan liikus ainult 326 miljonilt 406 miljonini. Allikas:
https://aggr.aymericbeaumet.com/items/huggingface-co/2026-03-17-state-of-open-source-on-hugging-face-spring-2026/

**Fakt:** kolme miljoni repo sees on taskide jaotus umbes selline (2026. aasta
oktoobri lugemine): text-generation umbes 419 000, text-classification umbes
123 000, text-to-image umbes 111 000, reinforcement learning umbes 78 000,
vision-language umbes 41 000, kõnetuvastus umbes 37 000. Transformeripõhiseid
on umbes 700 000. Allikas: https://arxiv.org/html/2612.12042

Mida Hub mõõdab hästi: **avatud ökosüsteemi pulss**. Kui palju inimesi midagi
üles laeb, kui kiiresti fine-tune'i, merge'i, kvantimise ja LoRA kultuur
paljuneb, millised baasmudelid saavad järeltulijaid. Hubi `createdAt` ajatempel
teeb kasvu kõvera täpselt taastatavaks.

Kus Hub valetab:

- **Repo ei ole mudel.** Üks baasmudel võib anda tuhandeid repoid: GGUF
  kvantimised igas bitisügavuses, AWQ, GPTQ, EXL2, peeglid, „uncensored"
  variandid, merge'id, LoRA-d, testid, katkised üleslaadimised. **Tõenäoline:**
  üle 90 protsendi repodest on tuletised, mitte uued treeningud. Seda toetab
  mediaani ja keskmise lahknevus ning taskide jaotus.
- **Vaikimine vastupidises suunas.** Suletud API mudelid, firmasiseseid mudelid,
  Hiina platvormidel (ModelScope) ja mujal elavad mudelid Hubis ei ole. Hubi
  kasv ei tähenda, et suletud maailm kahaneks.
- **Kustutamine ja ümbernimetamine.** Loendur on hetkeseis, mitte ajalugu.
  Maha võetud mudel kaob loendusest, kuigi ajaloos ta oli olemas. Atlase jaoks
  on see põhjus hoida oma registrit, mitte laenata Hubi loendurit tõena.
- **Automaatne üleslaadimine.** Skriptid, mis iga checkpointi üles laevad,
  paisutavad arvu ilma ühegi uue ideeta.

Atlase kasutus: Hub on meie **tuletiste ja kogukonna mõõt**, eriti küsimusele
„milline baasmudel sai elavaks sugupuuks". Arv kirjutatakse alati kujul
„avalikku repot Hubis, kuupäev".

### 1.4 Stanford AI Index: Epoch'i tõlgendus, mitte iseseisev loendus

**Fakt:** Stanford AI Index kasutab notable mudelite jaoks Epoch AI kureeritud
andmestikku ja ütleb seda ise otse: see on käsitsi kureeritud valik, mitte
kõigi AI mudelite loendus ega kogu arendustegevuse kaart. 2025. aasta raporti
järgi (2024. aasta andmed) tegi USA 40, Hiina 15 ja Prantsusmaa 3 notable
mudelit; tööstus tegi 55 notable mudelit ja akadeemia 2024. aastal null.
Kümnendi kokkuvõttes juhtis Google 187 mudeliga, järgnesid Meta 82 ja
Microsoft 39. 2026. aasta raporti järgi (2025. aasta andmed) tegi tööstus üle
90 protsendi notable mudelitest, akadeemia 2 ja tööstus 93 loendatud juhul;
suurimad panustajad olid OpenAI 20, Google 14 ja Alibaba 11 mudeliga.
Allikad:
https://hai.stanford.edu/assets/files/ai_index_report_2026_chapter_1_research_development.pdf
ja https://raw.githubusercontent.com/sermakarevich/chunker/HEAD/output/ai_report_2025/content/L2/ai-index-2025-technical-ecosystem-synthesis.md

Mida AI Index mõõdab hästi: **võrdlus riikide ja sektorite vahel ühes
külmutatud hetkes**, koos investeeringute, patentide, publikatsioonide ja
talendi andmetega. Hiina juhib publikatsioonide mahus, tsiteeringutes ja
patentides, USA juhib notable mudelites — see lahknevus ise on leid.

Kus AI Index valetab: ta pärib kõik Epoch'i piirid ja lisab oma: raport ilmub
aasta hiljem, riigi omistamine käib organisatsiooni asukoha järgi (mitte
uurijate päritolu ega rahastuse järgi), ja meedia tsiteerib arvu ilma sõnata
„notable". **Loogika-järeldus:** kui keegi ütleb „India tegi 2025. aastal null
AI mudelit", siis ta valetab meetodiga: õige lause on „India organisatsioonidel
oli Epoch'i notable listis 2025. aastal null mudelit", samal ajal kui Indial on
umbes 9 protsenti maailma AI publikatsioonidest. Allikas:
https://shubhobm.github.io/docs/SwadeshAI.pdf

### 1.5 arXiv release'id: ideede voog, mitte mudelite voog

**Fakt:** arXiv sai 2025. aastal 284 486 uut esitust, 16,6 protsenti rohkem kui
2024. aastal (244 031), keskmiselt umbes 780 päevas. Kategooria cs.CL
(Computation and Language) kasvas 2015. aasta 832 listingust 2025. aasta
23 767 listinguni, 28,6 korda; cs.AI kasvas samal ajal 40,4 korda. Ainult
2023. ja 2024. aastal kasvas cs.CL igal aastal umbes poole võrra, ChatGPT
järgselt; 2025. aasta kasv aeglustus umbes 15 protsendini, aga ei peatunud.
Allikad: https://parityai.pro/data/arxiv-ai-papers-share-2010-2026 ja
https://mousse-project.org/nlp-trends-2026/ ja
https://publishingresearchconsortium.com/arxiv-submissions-per-year/

**Fakt:** meetodi erinevus paistab ka siin: primary category järgi loendades on
cs.CL 2025. aasta arv 16 942, cross-listinguid kaasa lugedes 23 704–23 767.
Mõlemad on „cs.CL paperite arv 2025. aastal". Allikas:
https://www.summarizepaper.com/en/guides/arxiv-statistics/

Mida arXiv mõõdab hästi: **uurimisrinde liikumist ja sõnavara**. Näiteks sõna
„LLM" esines 2022. aastal 4,4 protsendis cs.CL abstraktidest, 2023. aastal
31,7 protsendis ja 2025. aastal 55,3 protsendis. See on keele ja tähelepanu
ajalugu, mida ükski mudeli register ei näita. Allikas:
https://mousse-project.org/nlp-trends-2026/

Kus arXiv valetab: paper ei ole release. Paljud paperid kirjeldavad meetodit
ilma kaaludeta, paljud release'id (eriti suletud firmade omad) ei saa kunagi
paperit, ja üks mudel võib anda kümme paperit. Lisaks on arXiv ingliskeelne ja
akadeemilise kultuuri peegel: firma, mis ei avalda, on arXiv'is nähtamatu,
kuigi ta võib turul domineerida.

### 1.6 Teised loendused, mida atlas kasutab ettevaatlikult

- **API kataloogid ja ruuterid** (OpenRouter ja sarnased). Mõõdavad, mitu
  mudelit on ühel hetkel raha eest kutsutav. See on **turu loendus**: mudel,
  mis on kataloogis, on elus majanduslikult; mudel, mis kataloogist kaob, on
  sageli surnud ka siis, kui kaalud kuskil alles on. Valetab selles, et üks
  mudel esineb mitme pakkuja juures ja hinnad muutuvad kiiremini kui ajalugu.
- **Firma registrid ja rahastusandmed.** „Mitu firmat teeb keelemudeleid"
  küsimusele vastab ainult käsitsi peetav register: firma asutamine, esimene
  release, ost, pankrot, vaikne sulgemine. Ükski automaatne loendus seda ei
  anna, sest enamik firmasid ei tee notable mudelit ja paljud mudelid tulevad
  firmadest, mille põhitegevus on midagi muud (otsing, sotsiaalmeedia,
  e-kaubandus, kiibid).
- **Oma register.** Atlase enda loendus on seitsmes meetod: iga mudel, mille
  me kaardile paneme, koos põhjendusega, miks ta kaardile sai. See ei ole
  maailma loendus, vaid **valiku ajalugu**, ja nii tuleb teda ka nimetada.

### 1.7 Firmade hulga kasv: kuidas seda üldse ausalt näidata

**Loogika-järeldus:** firmade hulka ei saa ühel joonel näidata, sest „firma"
laguneb vähemalt neljaks kihiks, mis kasvavad eri kiirusega:

1. **Frontier laborid** — käputäis organisatsioone, kes treenivad suurimaid
   mudeleid. Epoch'i järgi on see kiht koondunud: 2025. aastal andsid kolm
   suurimat panustajat (OpenAI, Google, Alibaba) 45 notable mudelit. Siin hulk
   ei kasva, vaid koondub.
2. **Avatud kaalude väljaandjad** — kümned kuni sajad firmad ja laborid, kes
   annavad välja kasutatavaid baas- või instruct-mudeleid (Mistral, Qwen/Alibaba,
   DeepSeek, Meta, AI2, Euroopa ja Aasia laborid). See kiht kasvas pärast
   LLaMA leaki plahvatuslikult.
3. **Tuletiste tegijad** — tuhanded üksikisikud ja väikesed tiimid, kes teevad
   fine-tune'e, merge'e, LoRA-sid ja kvantimisi. Hubi miljonid repod on
   peamiselt see kiht.
4. **Varjatud kasutajad** — firmad, kes kasutavad keelemudeleid oma äpi sees
   ilma mudelit välja andmata: klaviatuurid, otsing, tõlge, soovitused,
   modereerimine. See kiht on kõige suurem ja kõige vähem loendatud; pakk D
   käsitleb seda ajalooliselt.

Atlase reegel firmade kohta: iga firma kaardil on **esimese release'i kuupäev,
viimase release'i kuupäev, riik, rahastuse tüüp ja saatus** (elus, ostetud,
suletud, vaikne). Kasvu graafik tehakse kihtide kaupa, mitte ühe summana.
Vastasel juhul seguneb koondumine tipus ja plahvatus põhjas üheks
tähenduseta kõveraks.


---

## 2. Mudeli kaardi skeemi täiendus ja taksonoomia

Plaani skeem on: Nimi | firma/labor | riik | release kuupäev | tüüp |
arhitektuur | parameetrid | kontekst | treeningandmed | juurdepääs/litsents |
äpid/kasutused | huvitav omadus | päritolu | staatus | allikad | silt.

See on hea algus, aga rapid pakkide kogemus näitab, et kaardil peab olema
rohkem välju, muidu hakkavad töötajad infot vabateksti peitma ja hiljem ei saa
filtreerida. Täiendus allpool ei asenda plaani skeemi, vaid laiendab seda.
Kohustuslikud väljad on need, ilma milleta kaart baasi ei pääse; ülejäänud
võivad olla „teadmata", aga väli ise peab olemas olema, et teadmata oleks
nähtav, mitte vaikimine.

### 2.1 Kaardi väljad, rühmitatuna

**Identiteet**

- `id` — atlase sisemine püsiv tunnus, näiteks `llm-000123`. Nimi muutub,
  id ei muutu kunagi.
- `nimi` ja `aliasid` — kõik nimed, mille all mudel on liikunud, kaasa arvatud
  koodnimi, API nimi ja kogukonna hüüdnimi.
- `versioon` — kas tegu on perekonna, põlvkonna või ühe checkpointiga.
  Perekond (Llama), põlvkond (Llama 3.1) ja checkpoint (Llama 3.1 8B Instruct)
  on kolm eri kaarti, seotud vanema-lapse suhtena.
- `firma_labor`, `riik`, `rahastus` — kes tegi, kus, kelle rahaga. Riik on
  organisatsiooni asukoht; kui uurijad või rahastus on teisest riigist, läheb
  see eraldi märkesse, mitte riigi välja segama.

**Aeg**

- `paper_kuupaev`, `release_kuupaev`, `api_kuupaev`, `kaalud_kuupaev`,
  `leak_kuupaev`, `maha_votmise_kuupaev`. Üks kuupäev valetab alati: Galactica
  paper ja maha võtmine olid päevade kaugusel, LLaMA kaalud lekisid enne
  ametlikku avatud release'i, paljud mudelid on API-s kuude kaupa enne
  kaalude ilmumist või vastupidi.

**Tehnika**

- `arhitektuur` — Transformer decoder, encoder, encoder-decoder, MoE, SSM/Mamba,
  RWKV, diffusion-tekst, hübriid, n-gram, HMM ja nii edasi.
- `parameetrid_kokku`, `parameetrid_aktiivsed` — MoE puhul mõlemad; dense
  mudelil on nad võrdsed. Kui arv on hinnang, käib juurde silt ja allikas.
- `kontekst_reklaamitud`, `kontekst_moodetud` — vaata omaduste kataloogi
  pika konteksti osa: reklaamitud ja tegelikult kasutatav kontekst erinevad
  sageli kahekordselt.
- `tokenizer`, `sonastik` — tokenizer on sugupuu sõrmejälg: sama tokenizer
  reedab päritolu ka siis, kui firma seda ei ütle.
- `treeningtokenid`, `treeningcompute`, `treeningandmed` — igaühel oma silt:
  avaldatud, hinnatud, oletus, teadmata.
- `modaliteedid` — tekst, pilt, heli, video, kood, tegevused; sisend ja väljund
  eraldi.

**Juurdepääs ja õigus**

- `juurdepaasu_klass` — vaata taksonoomiat allpool.
- `litsents` — täpne nimi, mitte „avatud". Llama Community License, Apache 2.0,
  MIT, gated, research-only ja suletud on eri maailmad.
- `piirangud` — region-lock, export control, kasutuskeelud, vanusepiirang,
  riiklik ban.

**Päritolu ja sugupuu**

- `vanemad` — millest tehtud: baasmudel, õpetaja (distillatsioon), merge'i
  koostisosad, LoRA baas.
- `tegemisviis` — treenitud nullist, fine-tune, instruct-tune, RLHF/RLAIF,
  distillatsioon, merge/soup, kvantimine, abliteratsioon, jätkuv treening.
- `litsentsi_ahel` — kas tuletise litsents on vanemaga kooskõlas või vaidluse
  all. Märkida faktina, mitte moraalina.

**Kasutus ja elu**

- `apid_kasutused` — mis toodetes tegelikult töötas, ka varjatult.
- `huvitav_omadus` — üks kuni kolm silti omaduste kataloogist, pluss vaba
  lause, miks just see mudel on huvitav.
- `staatus` ja `staatuse_kuupaev` — vaata taksonoomiat.
- `surma_pohjus` — asendatud, suletud, pankrot, ost, ban, leak'i järel maha
  võetud, lihtsalt unustatud.

**Tõendus**

- `allikad` — URL-id koos lugemiskuupäevaga.
- `silt` — Fakt / Tõenäoline / Teooria iga olulise välja kohta, mitte ainult
  kogu kaardi kohta.
- `kaardi_versioon` — kes kaarti muutis, millal, mida. Marguse reegel: iga
  uuendus näitab kuupäeva, kellaaja ja tegija; vana versioon ei kao.

### 2.2 Tüüpide taksonoomia

Mudeli tüüp ei ole üks silt, vaid mitu telge korraga. Üks mudel võib olla
korraga instruct, reasoning, multimodaalne ja tööriistakasutusega. Seepärast
on tüüp kaardil siltide kogum, mitte üks valik.

- **Rolli telg:** base (toores jätkaja), instruct/chat (käsku täitev),
  reasoning (pika mõttekäiguga), embedding (vektor), reranker, klassifikaator,
  tõlkemudel, koodimudel, agendi mudel (tööriistad ja tsüklid), rollimängu /
  tegelase mudel.
- **Arhitektuuri telg:** n-gram, HMM, RNN/LSTM, Transformer encoder,
  Transformer decoder, encoder-decoder, MoE, SSM/Mamba, RWKV, diffusion,
  hübriid, 1-bit/ternaarne, muu.
- **Suuruse telg:** tiny (alla 1B), small (1–10B), medium (10–100B),
  large (üle 100B kokku), frontier (oma aja tipp, sõltumata arvust).
  Frontier on ajalooline silt: GPT-2 oli 2019 frontier, täna on ta tiny.
- **Modaliteedi telg:** ainult tekst, vision-language, heli-tekst, kõne-kõne,
  video, tegevus/robotika, valk/DNA/aegrida kui „keel" laiemas mõttes.
- **Treeningu telg:** nullist, jätkuv, fine-tune, adapter, merge,
  distilleeritud, sünteetilise andmega, self-play, RL-ga lihvitud.

### 2.3 Juurdepääsu klassid

See on atlase kõige poliitilisem telg ja seepärast peab ta olema kõige
täpsem. Klassid, avatumast suletumani:

1. **Open source täielikult** — kaalud, kood ja andmed või andmete retsept
   avalikud, permissiivne litsents. Haruldane.
2. **Open weights permissiivne** — kaalud avalikud, Apache/MIT tüüpi litsents,
   andmed suletud. Näiteks paljud Qwen ja Mistral release'id.
3. **Open weights piiranguga** — kaalud avalikud, aga litsents piirab
   ärilist kasutust, suurust või tuletisi. Llama perekond on klassikaline
   näide.
4. **Gated** — kaalud olemas, aga konto, nõusolek või taotlus on vahel.
   Juurdepääs on tühistatav.
5. **API-only** — mudelit saab kutsuda, kaale ei saa. Enamik frontier mudeleid.
6. **Toote sees varjatud** — mudel töötab äpis, kasutaja ei tea tema nimegi.
   Klaviatuurid, otsing, modereerimine. Ajalooliselt kõige massilisem klass.
7. **Paper-only** — kirjeldatud, kaale ega API-t ei ole. Palju akadeemilisi
   mudeleid ja mõned kuulsad „olemas, aga kättesaamatud" juhtumid.
8. **Leaked** — kaalud väljas ilma loata. Kaardistame ajaloo ja tehnoloogia,
   ei jaga allalaadimislinke. LLaMA 2023 on pöördepunkt kogu avatud
   ökosüsteemile.
9. **Unofficial / kogukonna tuletis** — uncensored, abliterated, rollimängu
   fine-tune'id, merge'id. Õiguslik staatus varieerub, tehnoloogiliselt on
   nad päris mudelid ja kuuluvad atlasesse.
10. **Banned / region-locked / export-controlled** — mudel on olemas, aga
    riik, sanktsioon või platvorm keelab juurdepääsu osale maailmast.
11. **Maha võetud / suletud** — oli avalik, enam ei ole. Kaalud võivad kogukonna
    käes edasi elada; see vahe on kaardil eraldi märgitud.

**Loogika-järeldus:** juurdepääsu klass on ajas muutuv, mitte mudeli olemus.
Sama mudel võib liikuda paper-only klassist API-only klassi, sealt leaked
klassi ja lõpuks open weights klassi. Kaardil on seepärast juurdepääsu
ajalugu kuupäevadega, mitte üks silt.

### 2.4 Staatused

- **Elus** — aktiivne release, API või kaalud kättesaadavad ja hooldatud.
- **Elus, aga asendatud** — kättesaadav, aga firma ise suunab uuemale.
- **Vaikne** — ei ole suletud, aga pikka aega ei ole midagi toimunud.
  Vaikimine ei ole surm; silt ütleb just seda.
- **Suletud** — API või toode ametlikult lõpetatud, kuupäev teada.
- **Maha võetud** — avalik release tagasi võetud, sageli päevade jooksul.
- **Leaked ja elab kogukonnas** — ametlikult olematu, praktiliselt kõikjal.
- **Banned** — keeld on aktiivne vähemalt ühes suures jurisdiktsioonis.
- **Kadunud** — teame, et oli, aga kaale, koodi ega täpset kirjeldust ei ole
  säilinud. Kadunud mudelid on ajaloo osa ja nende kaart on eriti väärtuslik,
  sest keegi teine neid ei kaardista.
- **Legend / kinnitamata** — kuulujutt, mille kohta ei ole piisavat tõendit.
  Kaart olemas, silt Teooria, tõendite puudumine kirjas.

### 2.5 Firma kaart

Mudelite kõrval vajab baas firma kaarti: nimi ja aliasid, asutamine, riik,
asutajad ja kust nad tulid, rahastus, mudelite loend, äpid, saatus. Inimeste
liikumine on sageli tähtsam kui firma ise: Anthropic sündis OpenAI-st
lahkunud inimestest. Sugupuu on seepärast kahekihiline: mudelite sugupuu ja
inimeste sugupuu.

---

## 3. Huvitavate omaduste kataloog näidetega

„Huvitav" ei ole maitseasi, kui me ta lahti kirjutame. Mudel on atlase mõttes
huvitav, kui tal on omadus, mis muudab seda, mida keelemudeliga teha saab,
kui palju see maksab, kus ta joosta saab või kes teda teha saab. Allpool on
kaksteist omaduste perekonda. Igaühel on: mis see on, miks oluline, näited,
ja kuidas teda kaardil mõõta. 45 minuti tsükkel võtab edaspidi iga kord ühe
omaduse ja otsib uusi kandjaid.

### 3.1 Tiny ja on-device: mudel, mis elab sinu seadmes

**Mis:** alla miljardi kuni mõne miljardi parameetriga mudel, mis jookseb
telefonis, brauseris, autos või Raspberry Pi peal ilma pilveta.
**Miks oluline:** privaatsus, kiirus ilma võrguta, hind null iga päringu kohta,
ja poliitiline fakt — on-device mudelit ei saa serverist välja lülitada.
**Näited:** Phi perekonna väikesed mudelid, Gemma väikesed variandid,
SmolLM, Qwen väikesed variandid, Apple'i seadmesisesed mudelid, llama.cpp
peal jooksvad kvantiseeritud mudelid üldse. Ajalooline eelkäija on kogu
klaviatuuri ja autocomplete'i maailm: väike mudel, mis oli juba enne ChatGPT-d
miljardites seadmetes.
**Mõõtmine kaardil:** parameetrid, faili suurus gigabaitides, RAM-i vajadus,
tokenit sekundis nimetatud seadmel, kas töötab lennurežiimis.
**Silt:** Fakt, et on-device kiht on kasutajate arvu poolest suurim;
Tõenäoline, et ta on ka kõige vähem kaardistatud, sest firmad ei reklaami
seadmesisese mudeli nime.

### 3.2 1-bit ja ternaarsed mudelid: BitNet

**Fakt:** Microsoft Researchi BitNet b1.58 (paper veebruar 2024) treenib mudeli
nullist nii, et iga kaal on ternaarne: miinus üks, null või pluss üks. See on
logaritmiliselt 1,58 bitti kaalu kohta. Aktivatsioonid on 8-bitised.
Matemaatiliselt kaob peaaegu kogu korrutamine: jääb liitmine ja lahutamine.
Paperi väitel jõuab b1.58 alates umbes 3B suurusest täisprecisiooni mudeliga
samale perplexity ja ülesannete tasemele sama suuruse ja tokenite arvu juures,
kasutades 2,6–3,3 korda vähem mälu ja olles 1,2–2,4 korda kiirem; energia
hinnang matrix-korrutuse kohta oli 71,4 korda väiksem 7 nm kiibil.
Allikas: https://ar5iv.labs.arxiv.org/html/2402.17764

**Fakt:** 14. aprillil 2025 anti välja BitNet b1.58 2B4T: umbes 2–2,4 miljardit
parameetrit, treenitud 4 triljoni tokeni peal, MIT litsents, esimene ametlik
avatud natiivne 1-bit mudel selles skaalas. bitnet.cpp raamistik väidab CPU-l
1,37–5,07 korda kiirendust ja et 100B BitNet mudel jookseb ühel CPU-l
5–7 tokenit sekundis, inimese lugemiskiiruse tempos. Oluline ausus märkus
mudeli kaardil: tavaline transformers teek ei anna kiirust, vaja on spetsiaalset
bitnet.cpp kerneli. Allikad: https://github.com/microsoft/BitNet ja
https://huggingface.co/microsoft/bitnet-b1.58-2B-4T/blame/480c6f0141c56fc5a1634662b7e92ec2eed3f3ad/README.md

**Miks oluline:** kui kaal on 1,58 bitti, muutub riistvara küsimus. GPU ei ole
enam ainus tee; CPU, telefon ja tulevane spetsiaalkiip tulevad mängu. Null
kaalude hulgas annab ka feature filtering'u: mudel saab õppida osa ühendusi
välja lülitama.
**Teooria:** 1-bit on kas frontier'i tulevik või elegantne kõrvaltee, sõltuvalt
sellest, kas keegi ehitab talle riistvara. Ajalugu näitab, et arhitektuur
võidab tavaliselt koos riistvaraga, mitte üksi.
**Mõõtmine kaardil:** bitti kaalu kohta, kas natiivselt treenitud või
kvantiseeritud pärast treeningut (need on eri asjad), kernel, CPU kiirus.

### 3.3 Merge ja model soup: mudelite segamine ilma treeninguta

**Fakt:** Wortsman ja kaaslased näitasid 2022. aastal „model soups" retsepti:
sama baasi pealt eri hüperparameetritega fine-tune'itud mudelite kaalude
keskmine on sageli parem kui parim üksik mudel, ilma lisakuluta inference'i
ajal. ViT-G soup jõudis 90,94 protsendi ImageNet top-1 täpsuseni, oma aja
rekord. Allikas:
https://medium.com/@izzetcansorna/model-merging-combining-many-fine-tuned-models-into-one-without-training-d65bf3ab9f8d

**Fakt:** meetodite perekond kasvas kiiresti: task arithmetic (Ilharco 2023,
fine-tune miinus baas võrdub task vector, mida saab liita ja lahutada),
TIES-Merging (Yadav 2023, trimmi, vali märk, ühenda), DARE (Yu 2024,
juhuslikult viska enamik muutusi ära ja skaleeri ülejäänud üles), SLERP
kahe mudeli sfääriline interpolatsioon. Tööriist MergeKit tegi sellest
kogukonna igapäevase praktika. Allikad:
https://mlinterviewnotes.com/courses/finetuning/18-model-merging-and-composition/
ja https://mikekappel.com/reports/runtime/model-merging-refers-to-combining-multiple-trained-neural/

**Miks oluline:** merge on odavaim „uus mudel" üldse: ei GPU-d, ei andmeid,
ainult kaalude aritmeetika. Suur osa Hubi miljonitest repodest on merge'id.
See muudab ka sugupuu mõistet: mudelil võib olla viis vanemat korraga.
**Piir:** merge töötab ainult sama baasi järeltulijate vahel. Eri päritolu
mudeleid keskmistades saad prügi, sest neuronitel ei ole ühist identiteeti.
**Mõõtmine kaardil:** koostisosad ja nende kaalud, meetod, kas merge on
dokumenteeritud või salajane retsept.

### 3.4 LoRA ja adapterite ökosüsteem

**Mis:** LoRA (Low-Rank Adaptation) külmutab baasmudeli ja treenib ainult
väikese madala astmega maatriksipaari iga kihi kõrvale. Adapter võib olla
mõnekümne megabaidi suurune, baas gigabaitides. Üks baas, tuhat adapterit:
keelele, stiilile, tegelasele, domeenile, pildigeneratsioonile.
**Miks oluline:** LoRA tegi fine-tune'i tarbijakaubaks. Inimene, kes ei saa
treenida baasmudelit, saab treenida adapteri ühe GPU-ga õhtuga. S-LoRA ja
Punica tüüpi süsteemid teenindavad tuhandeid adaptereid ühe baasi peal.
**Näited:** Alpaca-LoRA laine 2023, rollimängu ja tegelaste LoRA-d,
Stable Diffusion LoRA-d pildimaailmas (sama idee, teine modaliteet),
LoRAX adapterite ühendamine.
**Mõõtmine kaardil:** adapteri suurus, rank, baasmudel, kas adapter on
baasi sisse sulatatud (merged) või eraldi laetav. **Tõenäoline:** adaptereid
on maailmas rohkem kui baasmudeleid mitme suurusjärgu võrra ja peaaegu keegi
ei loenda neid eraldi; atlas peab loendama.

### 3.5 Sünteetilised andmed: mudel õpetab mudelit

**Fakt:** Self-Instruct (Wang 2022) alustas umbes 175 inimese kirjutatud
seemneülesandest ja lasi mudelil endal uusi ülesandeid ja vastuseid
genereerida. Stanford kasutas seda 2023. aasta märtsis Alpaca tegemiseks:
Llama-7B fine-tune 52 002 GPT-3.5 genereeritud juhis-vastus paariga, kogukulu
alla 600 dollari. Allikad:
https://neelmishra.github.io/blog/mlops/sota-frontiers/synthetic-data-llm.html
ja https://www.machinelearningatscale.com/blog/synthetic-data-generation-llms/

**Fakt:** Microsofti Phi perekond näitas vastupidist skaalat: Phi-1 (1,3B)
treeniti umbes 7 miljardi tokeni peal, millest umbes 1 miljard oli
GPT-3.5/4 genereeritud „õpiku kvaliteediga" sünteetiline Pythoni materjal ja
ülejäänu tugevalt filtreeritud veeb. Phi-1 saavutas HumanEvalil 50,6 protsenti,
ületades palju suuremaid mudeleid. Phi-4 (detsember 2024, 14B) treeningsegus oli
sünteetiline osa juba suurim üksik osa. Allikad:
https://www.rugvailabs.com/tracks/track-05-transformers/synthetic-data-generation
ja https://neelmishra.github.io/blog/mlops/sota-frontiers/synthetic-data-llm.html

**Miks oluline:** kui andmed saavad otsa või on liiga mustad, hakkab mudel
tootma oma õppematerjali. See muudab küsimust „kelle andmete peal treenitud"
küsimuseks „kelle mudeli väljundi peal treenitud" — distillatsiooni ahel.
**Risk, faktina:** sünteetiline andmestik pärib õpetaja vead ja eelarvamused;
Self-Instruct parandab käsku täitmist, mitte faktitäpsust.
**Mõõtmine kaardil:** sünteetilise osa protsent, õpetaja mudel, filtreerimise
meetod, kas väljund on kontrollitud (näiteks kood käivitatud ja testitud).

### 3.6 Self-play ja self-improvement: mudel mängib iseendaga

**Mis:** mudel genereerib kandidaate, kontrollija (reegel, test, reward model,
teine mudel) valib head, mudel treenib nende peal ja kordab. AlphaGo loogika
keele ja matemaatika peal.
**Näited:** reasoning mudelite RL treening kontrollitavate ülesannetega
(matemaatika, kood), DeepSeek-R1 tüüpi puhas RL ilma inimese SFT seemneta
(pakk C ja E käsitlevad ajalugu), STaR meetod (genereeri põhjendus, hoia
õiged), Constitutional AI (mudel kritiseerib ja parandab oma vastuseid
põhimõtete järgi), self-consistency ja verifier mudelid.
**Miks oluline:** see on esimene mehhanism, kus mudeli paranemine ei vaja
proportsionaalselt rohkem inimese tööd, vaid rohkem arvutust ja head
kontrollijat. Piir on kontrollija: kus tõde ei ole mehaaniliselt kontrollitav,
hakkab self-play oma vigu kinnitama.
**Teooria:** self-improvement'i lagi on kontrollija kvaliteet, mitte
generaatori suurus. Seepärast on huvitavad mudelid sageli need, kelle
kontrollija on uus, mitte need, kelle generaator on suurem.
**Mõõtmine kaardil:** kontrollija tüüp, tsüklite arv, kas inimene on ahelas,
kas paranemine on mõõdetud väljaspool treeningülesandeid.

### 3.7 Pikk kontekst: reklaamitud aken ja tegelik mälu

**Fakt:** Meta Llama 4 Scout (aprill 2025) reklaamib 10 miljoni tokeni
konteksti, 17B aktiivset parameetrit MoE arhitektuuris, treenitud 256K
konteksti peal ja iRoPE meetodiga inference'i ajal ekstrapoleeritud.
Gemini perekond hoiab umbes 1–2 miljoni tokeni akent, GPT ja Claude
perekonnad umbes 1 miljoni tokeni piiri. Allikad:
https://aiwiki.ai/wiki/llm_context_window_comparison ja
https://letsdatascience.com/blog/long-context-models-working-with-1m-token-windows

**Fakt:** mõõtmised näitavad, et mudelid kasutavad usaldusväärselt umbes
50–65 protsenti reklaamitud aknast (NVIDIA RULER benchmarki põhjal, märts
2026 kokkuvõte). Scouti 10M reklaami kõrval on RULER efektiivne hinnang
umbes 5–6,5M ja mõned sõltumatud testid näitavad nõrka tulemust juba 128K
juures keerukatel otsinguülesannetel. Allikad:
https://techjacksolutions.com/ai-tools/rankings/llms-by-context-window/ ja
https://silentroom.media/the-stack/llm-context-window

**Miks oluline:** pikk kontekst asendab osa RAG-ist ja osa mälu arhitektuurist:
kogu koodibaas, kogu raamatukogu, kogu vestlusajalugu ühes päringus. Aga
kontekst ei ole mälu: iga päring loeb kõik uuesti, hind ja latentsus kasvavad.
**Mõõtmine kaardil:** reklaamitud kontekst, treeningkontekst, mõõdetud
efektiivne kontekst koos benchmarki nimega, maksimaalne väljund, hind täisakna
kohta. Kaardil on need neli eri välja, muidu võrdleme reklaami mõõtmisega.

### 3.8 Kiirus ja riistvara: Groq, Cerebras ja SRAMi panus

**Fakt:** Groq LPU ja Cerebras WSE tegid sama panuse: hoia kaalud kiibi
SRAMis, mitte välises HBM mälus, sest inference'i pudelikael on mälu
ribalaius. Cerebras WSE-3 on üks terve vahvel: umbes 900 000 tuuma, 44 GB
SRAMi, umbes 21 PB/s ribalaius, süsteem umbes 27 kW. Groq levitab mudeli
sadade väikeste LPU kiipide peale, igaühel umbes 230 MB SRAMi esimeses
põlvkonnas. Allikad:
https://www.spheron.network/blog/groq-lpu-vs-cerebras-wse-cheapest-inference-2026/
ja https://tensorcore.si/cerebras-vs-groq/

**Fakt:** mõõdetud kiirused 2026. aasta võrdlustes: Cerebras Llama 3.3 70B
umbes 2100–2500 tokenit sekundis kasutaja kohta, Groq samal mudelil umbes
294–750 sõltuvalt mõõtjast; gpt-oss-120B Cerebrasel umbes 2700–3000,
Groqil umbes 490, tüüpiline GPU pilv umbes 100–300 tokenit sekundis.
Meetodi hoiatus: tootja enda võrdlus ja sõltumatu Artificial Analysis
mõõtmine erinevad kuni kahekordselt. Allikas:
https://www.spheron.network/blog/groq-lpu-vs-cerebras-wse-cheapest-inference-2026/

**Miks oluline:** kiirus muudab kasutusviisi. 50 tokenit sekundis on
vestluskaaslane, 2000 tokenit sekundis on otsingumootor, agent, kes teeb
sada sammu minutis, või hääleliides ilma pausita. Kiirus on ka majandus:
kiirem inference tähendab odavamat tokenit ja rohkem katsetamist.
**Mõõtmine kaardil:** tokenit sekundis kasutaja kohta koos mudeli, konteksti
ja mõõtjaga; time-to-first-token; kas kiirus on ühe kasutaja või koondläbilase
arv. Ilma nende kolme asjata on kiirusnumber reklaam.

### 3.9 Mälu-arhitektuurid: kontekstist kaugemale

**Mis:** viisid, kuidas mudel mäletab rohkem kui üks aken: KV cache'i
taaskasutus ja kokkusurumine, retrieval (RAG), pikaajaline vektorimälu,
episoodiline mälu agendi raamistikus, SSM/Mamba olek, mis kannab kokkuvõtet
kaasa, test-time training, kus mudel õpib lugemise ajal, ja Titans/Hope
tüüpi arhitektuurid, mis uuendavad mälu inference'i ajal (sõna „ai" atlas
käsitleb neid sügavamalt, siin lingime).
**Miks oluline:** kontekst on töömälu, mitte pikaajaline mälu. Päris assistent
vajab mälu, mis elab üle sessiooni, unustab õigesti ja teab, kust teadmine
tuli. See on ka koht, kus keelemudel ja krati küsimus kohtuvad: kes mäletab,
see on järjepidev tegija.
**Näited:** MemGPT/Letta tüüpi mäluhierarhia, ChatGPT ja Claude toodete
pikaajaline mälu funktsioonina (mudel pluss süsteem), Mamba olekuruum,
RWKV korduv olek.
**Mõõtmine kaardil:** mälu tüüp, kas mälu on kaaludes, kontekstis, välises
baasis või olekus; kas kasutaja saab mälu näha ja kustutada; kas mälu on
mudeli või toote omadus. **Loogika-järeldus:** enamik „mälu" on täna toote,
mitte mudeli omadus ja kaart peab seda ütlema.

### 3.10 Multimodaalsus: keel ei ole enam ainus keel

**Mis:** mudel võtab vastu või toodab pilti, heli, videot, tegevust samas
tokenivoolus või ühendatud enkoodrite kaudu.
**Näited:** GPT-4V ja järglased, Gemini natiivne multimodaalsus (tund video,
üksteist tundi heli ühes päringus Gemini 1.5 Pro demonstratsioonis), Qwen-VL,
LLaVA kogukonna tee, Whisper kõnest tekstiks, kõne-kõne mudelid.
Allikas pika konteksti ja modaliteedi kohta:
https://groundy.com/articles/million-token-context-window-what-can-you-actually/
**Miks oluline:** multimodaalne mudel ei ole keelemudel pluss lisad; ta muudab,
mis on „token" ja mis on „keel". Atlase piir on siin teadlikult poroosne:
pakk G käsitleb sarnaseid tehnoloogiaid, pakk H märgib ainult, et kaardil
on modaliteet oma telg.
**Mõõtmine kaardil:** sisendmodaliteedid, väljundmodaliteedid, kas
multimodaalsus on natiivne treening või adapter, iga modaliteedi kontekst.

### 3.11 Tööriistakasutus ja agendi omadused

**Mis:** mudel kutsub funktsioone, käivitab koodi, sirvimist, otsingut,
arvutit; hoiab plaani ja parandab vigu tsüklis.
**Näited:** Toolformer (mudel õpib ise, millal API-t kutsuda), ReAct muster,
function calling API-des, computer-use mudelid, koodiagendid. Huvitav ei ole
siin ainult mudel, vaid mudel pluss tööriistade kirjeldused pluss tsükkel.
**Miks oluline:** tööriistakasutus muudab mudeli vastajast tegijaks ja toob
sisse uue vea klassi: õige jutt, vale tegevus. Atlase jaoks on agendi mudel
oma tüüp, mitte instruct mudeli hüüdnimi.
**Mõõtmine kaardil:** tööriistade tüübid, kas treenitud tööriistadele või
promptitud, tsükli pikkus, kas mudel kontrollib oma tegevuse tulemust.

### 3.12 Odavus: hind kui omadus

**Mis:** tokeni hind, treeningu hind ja riistvara hind langevad kiiremini kui
võimekus kasvab. Odav mudel, mis on piisavalt hea, võidab kalli mudeli, mis
on parem, peaaegu igas massikasutuses.
**Näited:** DeepSeek perekonna hinnasurve, väikesed avatud mudelid, mis
jooksevad tasuta kodus, API hinnad, mis langesid GPT-3 ajastu kümnetelt
dollaritelt miljoni tokeni kohta sentideni väikestel mudelitel.
**Fakt kontekstina:** Epoch'i järgi oli 2025. aasta juuniks ainult 33 avalikult
teadaolevat mudelit treenitud GPT-4 skaalas (vähemalt 10 astmel 25 FLOP-i).
Tipus on kallis ja haruldane, põhjas on odav ja massiline; mõlemad on ajalugu.
Allikas: https://fruitpunch.ai/machine-learning-statistics
**Mõõtmine kaardil:** hind miljoni sisend- ja väljundtokeni kohta koos
kuupäevaga, treeningu hinnanguline hind, minimaalne riistvara kodus
jooksmiseks. Hind ilma kuupäevata on kaardil kehtetu.

---

## 4. Portaali ja baasi vaated hilisemaks: disain, mitte kood

Baas elab praegu markdown failides: kõigepealt sisu ja skeem, siis portal.
Disain pannakse praegu kirja, sest skeemi väljad sõltuvad vaadetest.

### 4.1 Ajatelg

Horisontaalne telg 1948 kuni täna, logaritmiline või murdunud skaala, sest
1948–2017 on hõre ja 2023–2026 on tihe. Iga mudel on punkt release kuupäeva
juures, värv juurdepääsu klassi järgi, suurus parameetrite või compute järgi.
Eraldi kihid: paper, kaalud, leak, maha võtmine. Küsimus, millele ta vastab:
millal miski tegelikult juhtus ja mis juhtus korraga.
Vajab välju: kõik kuupäevad, juurdepääsu klass, parameetrid, firma.

### 4.2 Firmade kaart ja sugupuu

Kaks vaadet ühes: firma leht (asutamine, inimesed, mudelid, saatus) ja
sugupuu graaf, kus servad on „asutajad tulid siit", „ostis selle", „mudel
pärineb sellest". Inimeste liikumine on siin sama tähtis kui mudelite
pärinemine. Küsimus: kust uued firmad tegelikult tulevad ja kuhu vanad kaovad.
Vajab välju: firma kaart tervikuna, mudeli vanemad, tegemisviis.

### 4.3 Mudelite sugupuu

Graaf, kus sõlm on mudel ja serv on päritolu: fine-tune, distillatsioon,
merge (mitu vanemat), kvantimine, adapter. Merge teeb graafist võrgu, mitte
puu, ja portal peab seda ausalt näitama, mitte puud teesklema. Värv
juurdepääsu klassi järgi näitab, kus avatud maailm suletud maailmast
toitub ja vastupidi. Küsimus: kelle õlgadel iga mudel seisab.
Vajab välju: vanemad, tegemisviis, litsentsi ahel, tokenizer.

### 4.4 Riikide kaart

Maailmakaart, kus iga riik on värvitud valitud mõõdiku järgi: notable
mudeleid Epoch'i järgi, avatud release'e, firmasid meie registri järgi,
publikatsioone. Mõõdiku valik on nähtav ja vahetatav, sest iga mõõdik annab
eri võitja: USA notable mudelites, Hiina publikatsioonides ja patentides,
väikesed riigid uurijate tiheduses. Küsimus: kus keelemudelid sünnivad ja
millise mõõdiku järgi.
Vajab välju: riik, firma, release kuupäev, juurdepääsu klass.

### 4.5 Omaduste filter ja võrdlustabel

Kataloogi omadused siltidena: tiny, 1-bit, merge, LoRA, sünteetiline,
self-play, pikk kontekst, kiire, mälu, multimodaalne, tööriistad, odav.
Kasutaja filtreerib: „näita avatud kaaludega mudeleid, mis jooksevad
telefonis ja toetavad eesti keelt". Võrdlustabel paneb kaks kuni viis mudelit
kõrvuti kõigi väljadega, sildid nähtaval. Küsimus: milline mudel sobib minu
ülesandele ja mis hinnaga.
Vajab välju: huvitav omadus sildid, kõik tehnilised väljad, hind kuupäevaga.

### 4.6 Loenduste vaade: arvud koos meetodiga

Eraldi leht, mis näitab kõiki suuri arve kõrvuti koos meetodiga: Epoch
notable, Hub repod, arXiv cs.CL, AI Index riigid, meie registri kaartide arv.
Iga arv juures: kes loendas, mida, millal, link. Graafikud ei sega meetodeid
ühele teljele. Küsimus: miks eri allikad annavad eri arvu ja kellel on õigus.
Vastus: kõigil, igaüks oma objekti kohta.
Vajab: loendusmetoodika osa sellest pakist, uuendatav tabel.

### 4.7 Surma ja kadumise vaade

Mudelid ja firmad, kes surid, võeti maha, keelati või kadusid, kuupäeva ja
põhjusega. See vaade on atlase eripära: teised registrid kustutavad surnud,
meie näitame neid. Küsimus: mis juhtub mudeliga pärast kuulsust.
Vajab välju: staatus, staatuse kuupäev, surma põhjus, juurdepääsu ajalugu.

### 4.8 Eesti nurk

Vaade, mis filtreerib: eesti keele toetus, TartuNLP ja Eesti laborid,
tokenizeri tõhusus eesti keelele, sovereign mudelite küsimus väikese riigi
jaoks. Küsimus: kus on eesti keel selles maailmas ja mis maksab tema
kohalolek.
Vajab välju: keeled, tokenizer, riik, hind.

---

## 5. 45 minuti tsükli järjekorra laiendus

Iga teema on üks 45 minuti run: uus pakk, INDEXi uuendus, lühiraport siltidega. Järjekord on segatud (loendus, omadus, firma, riik, surm, Eesti), et atlas ei kalduks ühte nurka:

1. **Epoch'i baasi enda ajalugu**
2. **Hubi tuletiste anatoomia**
3. **BitNet ja 1-bit perekond sügavuti**
4. **Merge'i meistrid**
5. **LoRA ökosüsteemi loendus**
6. **Sünteetiliste andmete ahel**
7. **Self-play reasoning**
8. **Pika konteksti aus mõõtmine**
9. **Kiiruse riistvara**
10. **Mälu arhitektuurid**
11. **Tiny mudelite meistrivõistlused**
12. **Odavuse ajalugu**
13. **Frontier laborite koondumine**
14. **Avatud kaalude väljaandjate loendus**
15. **Varjatud mudelid täna**
16. **Mudelite surm**
17. **Leak'ide ajalugu tehnoloogiliselt**
18. **Uncensored ja abliterated perekond**
19. **Hiina avatud laine**
20. **Euroopa sovereign katsed**
21. **Väikeste keelte mudelid**
22. **Araabia, India, Jaapan, Korea mudelid**
23. **Embedding ja reranker maailm**
24. **Kõne ja heli mudelid**
25. **Koodimudelite sugupuu**
26. **Valgu, DNA ja aegrea „keelemudelid"**
27. **Diffusion tekst ja mitte-Transformerid**
28. **Tokenizerite ajalugu**
29. **Benchmarkide ajalugu ja saastumine**
30. **API kataloogide turuloendus**
31. **Firma sugupuud inimeste kaudu**
32. **Riiklikud ja sõjalised keelemudelid**
33. **Rollimängu ja tegelase mudelid**
34. **Mudelid mängudes**
35. **Unustamine ja andmete eemaldamine**
36. **Energia ja vesi**

Iga run lisab järjekorda vähemalt ühe uue leitud teema.

---

## 6. Viis kuuma leidu

1. **Fakt:** „mitu mudelit" arvud erinevad nelja suurusjärgu võrra ja kõik
   on tõesed: Epoch loendas 2025. aasta kohta 111 notable mudelit, Hugging
   Face'i Hubis lisandus samal aastal 1 184 880 avalikku repot ja aasta lõpus
   oli repoid 2 264 880. Erinevus ei ole viga, vaid objekt: tipp versus
   tuletiste ökosüsteem. Miks oluline: iga atlase arv ilma meetodita on
   propaganda, ka meie enda oma.
2. **Fakt:** akadeemia on frontier'ist peaaegu kadunud. Epoch'i järgi tegid
   firmad 2025. aasta 111 notable mudelist 102, AI Indexi järgi oli
   akadeemia osa 2 mudelit tööstuse 93 vastu. Miks oluline: keelemudelite
   ajalugu pärast 2023. aastat on firmade ajalugu; ülikoolide roll on
   meetodites, hindamises ja inimestes, mitte suurimates treeningutes.
3. **Fakt:** BitNet b1.58 2B4T (aprill 2025) on esimene ametlik avatud
   natiivne 1-bit mudel 2B skaalas, MIT litsentsiga, treenitud 4 triljoni
   tokeni peal, ja bitnet.cpp väidab 100B mudeli jooksmist ühel CPU-l
   lugemiskiiruses. Miks oluline: kui kaal on 1,58 bitti, ei ole GPU enam
   ainus värav ja on-device maailm muutub.
4. **Fakt:** pikk kontekst on osaliselt reklaam. Llama 4 Scout reklaamib
   10 miljonit tokenit, treeniti 256K peal ja mõõdetud efektiivne kasutus on
   RULERi järgi umbes 50–65 protsenti reklaamitud aknast mudelite üldises
   mustris. Miks oluline: kaardil peavad reklaamitud, treenitud ja mõõdetud
   kontekst olema kolm eri välja, muidu võrdleme lubadust mõõtmisega.
5. **Teooria:** merge, LoRA ja sünteetilised andmed on koos loonud teise
   mudelite tootmisviisi, kus uus mudel ei vaja uut treeningut ega uusi
   andmeid, vaid vanemaid, adaptereid ja õpetaja väljundit. Hubi miljonid
   repod on selle tootmisviisi jälg. Miks oluline: firmade ja mudelite
   loendamine ainult baastreeningute järgi jätab nägemata koha, kus enamik
   mudeleid tegelikult sünnib.

---

## Allikad

- https://factsfigs.com/projects/ai-tools/who-builds-notable-ai-models
- https://aiadoption.org/data/notable-ai-models-by-country/
- https://aisafetytracker.org/capability/
- https://ourworldindata.org/how-much-computation-data-and-parameters-go-into-todays-ai-models
- https://alansalomon.ai/ai-museum/the-disclosure-gap
- https://hai.stanford.edu/assets/files/ai_index_report_2026_chapter_1_research_development.pdf
- https://raw.githubusercontent.com/sermakarevich/chunker/HEAD/output/ai_report_2025/content/L2/ai-index-2025-technical-ecosystem-synthesis.md
- https://huggingface.co/blog/ivanfioravanti/three-million-models-and-counting
- https://research.strata2signal.com/a-short-history-of-hugging-face/index.html
- https://aggr.aymericbeaumet.com/items/huggingface-co/2026-03-17-state-of-open-source-on-hugging-face-spring-2026/
- https://arxiv.org/html/2612.12042
- https://mousse-project.org/nlp-trends-2026/
- https://parityai.pro/data/arxiv-ai-papers-share-2010-2026
- https://publishingresearchconsortium.com/arxiv-submissions-per-year/
- https://www.summarizepaper.com/en/guides/arxiv-statistics/
- https://ar5iv.labs.arxiv.org/html/2402.17764
- https://github.com/microsoft/BitNet
- https://mlinterviewnotes.com/courses/finetuning/18-model-merging-and-composition/
- https://mikekappel.com/reports/runtime/model-merging-refers-to-combining-multiple-trained-neural/
- https://neelmishra.github.io/blog/mlops/sota-frontiers/synthetic-data-llm.html
- https://www.machinelearningatscale.com/blog/synthetic-data-generation-llms/
- https://aiwiki.ai/wiki/llm_context_window_comparison
- https://techjacksolutions.com/ai-tools/rankings/llms-by-context-window/
- https://www.spheron.network/blog/groq-lpu-vs-cerebras-wse-cheapest-inference-2026/
- https://tensorcore.si/cerebras-vs-groq/
- https://fruitpunch.ai/machine-learning-statistics

Uuendatud: 2026-12-14, Muse rapid tööline, pakk H.
Järgmine samm: süntees 1 kasutab selle paki loendusreegleid ja taksonoomiat;
45 minuti tsükkel alustab järjekorra teemast 1 või INDEXi järjekorra järgi.
