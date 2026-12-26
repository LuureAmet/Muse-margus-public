# Süntees 1 — Ajatelg, firmade sugupuu ja hulga kasv

LLM ja keelemudelite atlas, süntees 1. Koostatud 2026-12-14, Muse sünteesi tööline,
Margus Meigo tellimusel. Alus: rapid pakid A–H samas kaustas
(`01-pakk-A-esimesed-mudelid-1948-2017.md` kuni
`08-pakk-H-register-baasi-disain-huvitavad-omadused.md`), plaan
`00-rapid-plan-ja-perspektiivid.md`, register ja loendusreeglid pakist H.
Sildid: **Fakt** = allikaga kinnitatud; **Tõenäoline** = tugev järeldus, otsene
tõend puudub või on kaudne; **Teooria** = tõlgendus, mida tuleb veel kontrollida.
Iga loendusarv käib koos meetodiga. 2026. aasta lõpu mudelinimed tulevad
pakkides C ja F peamiselt koondajatest ja on siin märgitud kontrolli vajavaks,
mitte lõplikuks registriks.

## Lühidalt, märgitud lühidalt

**Fakt:** Keelemudeli ülesanne pandi paika 1948–1951 Bell Labsis ja tema
esimesed töökohad olid kõnetuvastus ja masintõlge, mitte vestlus. Transformer
sündis 2017 tõlkemudelina Google'is, kaheksa autori tööna. 2019–2022 kasvas
temast korraga kolm asja: skaala (BERT 340 miljonilt parameetrilt PaLM 540
miljardini), juurdepääsu vormid (avatud kaalud, API-only, staged release,
gated, maha võetud demo) ja firmade sugupuu (Transformeri autorid ning
OpenAI ja DeepMindi lahkujad tegid uued firmad). ChatGPT 30. novembril 2022
ei toonud keelemudelit kasutusse, vaid tegi ta nähtavaks: BERT oli otsingus
alates 2019, Copilot müüs Codexit alates 2021, klaviatuurid ennustasid
järgmist sõna miljarditel telefonidel juba aastaid.

**Fakt:** Pärast ChatGPT-d tuli neli plahvatust järjest: toode (ChatGPT),
avatud kaalud (LLaMA leak märtsis 2023 ja selle lapsed nädalatega), firmade
ja raha hulk (1812 uut rahastatud AI firmat 2023, 2049 aastal 2024, AI Indexi
meetodil) ning reasoning ja agent (o1 septembris 2024, DeepSeek-R1 jaanuaris
2025). Samal ajal liikus avatud frontieri raskuskese Metalt Hiinasse:
DeepSeek, Qwen, Kimi, GLM. Tipp koondus, põhi paljunes. Mõlemad on korraga
tõesed ja just see teeb loendamise raskeks.

**Teooria:** See ajalugu ei ole suuruse ajalugu, vaid viie asja oma korraga:
ülesanne (1948), skaala majandus, juurdepääs, diasporaa ja varjatus äpi
sees. Kes loendab ainult parameetreid või firmasid, näeb viiendikku.

## 1. Üks ajatelg 1948–2026

### 1.1 Loendamine: ülesanne sünnib enne arvuteid (1948–2002)

**Fakt:** Claude Shannon, Bell Labs, USA, 1948 ja 1951: tekst on statistiline
protsess, iga järgmise sümboli tõenäosus sõltub eelmistest, mõõt on entroopia.
Inglise keel pika konteksti korral umbes üks bitt tähe kohta. Esimene kasutus
ei olnud vestlus, vaid side ja krüptograafia. Pakk A näitab, et sellest
ühest ülesandest ja mõõdust tuleb peaaegu kõik hilisem, ka perplexity, millega
mudeleid siiani võrreldakse.

**Fakt:** Järgmised viiskümmend aastat olid n-gram mudelid loendustabelitest.
Keelemudel sai töökoha IBM-i kõnetuvastusgrupis (1972, Jelinek): terminid
"language model" ja perplexity tulid sealt. Dragon NaturallySpeaking (1997)
oli esimene pideva kõne massitoode. Paralleelselt statistiline masintõlge:
IBM Models 1–5 (1993), fraasipõhine tõlge 2003, Google Translate
statistilise mootoriga 2006–2016, Web 1T korpus umbes triljon tokenit.

**Fakt:** ELIZA (1966) ja PARRY (1972) ei ole keelemudelid: reeglid, mitte
tõenäosused. Jabberwacky (1997) õppis rahva vestlustest vastuseid otsides —
vestlus treeningandmetena oli kümme aastat varajane (pakk A).

### 1.2 Vektorid ja korduvus: tabelist funktsiooniks (2003–2016)

**Fakt:** Bengio jt, Montréal, 2003: närvivõrk asendab loendustabeli,
vektorid õpitakse koos ennustamisega. Mudel oli liiga aeglane äppi, aga tuum
— embedding sisendis, softmax väljundis, järgmise sõna ennustamine — on
siiani iga Transformeri sees. LSTM (1997), Mikolovi RNNLM (2010), word2vec
(2013), GloVe (2014) ja fastText (2016, 157 keelt sealhulgas eesti) tegid
embeddingutest jagatava mudeliosa: avatud kaalude eelkäija oli vektorifail.

**Fakt:** Seq2seq (Cho jt Montréal ja Sutskever jt Google, 2014, umbes 380
miljonit parameetrit) ja attention (Bahdanau, Cho, Bengio, september 2014)
tulid tõlke kaudu. GNMT, Google'i 8+8 LSTM kihti attentioniga, läks
tootmisse septembris 2016 ja vähendas tõlkevigu keskmiselt umbes 60 protsenti.
**Tõenäoline:** tõlge oli keelemudelile parem kool kui vestlus, sest tõlkes
on õige vastus olemas ja viga mõõdetav; peaaegu kõik suured
arhitektuurihüpped enne 2017 tulid tõlke kaudu (pakk A).

**Fakt:** Siri (2011), Alexa (2014) ja Google Assistant (2016) olid
torujuhtmed: kõnetuvastus, kavatsuse klassifikaator, reeglid, mallid, vaba
genereerimist ei olnud. Erand oli XiaoIce Hiinas (2014) ja Tay (23. märts
2016, maha umbes 16 tunni järel): elav õppimine avalikust sisendist ilma
filtrita on rünnatav oma kasutajate kaudu (pakid A, D, E).

### 1.3 Transformer ja kaks haru (2017–2019)

**Fakt:** 12. juunil 2017, "Attention Is All You Need", kaheksa Google'i
autorit, baasmudel 65 miljonit parameetrit, suur 213 miljonit, treening 12
tundi kuni 3,5 päeva kaheksal GPU-l. Ülesanne oli tõlge. 2018 hargnes
arhitektuur kaheks: encoder-haru Google BERT (oktoober 2018, 110M/340M,
maskeeritud keelemudel, avatud kaalud) ja decoder-haru OpenAI GPT-1 (juuni
2018, 117M, autoregressiivne). T5 (Google, oktoober 2019, kuni 11B, C4
korpus) sõnastas kõik ülesanded tekstist teksti ülesandena.

**Fakt:** Oktoobris 2019 jõudis BERT Google Searchi: umbes iga kümnes
ingliskeelne otsing, 2020. aastaks peaaegu kõik. Esimene miljardikasutusega
Transformer oli nähtamatu otsingu mõistmiskiht, mitte chatbot (pakid B, D).
Samal aastal lõi GPT-2 staged release (veebruar–november 2019, 124M kuni
1,5B astmeliselt) juurdepääsu poliitika vormi "paper avalik, kaalud kinni"
ja selle vastureaktsioonina sündis 2020 EleutherAI (pakk E).

### 1.4 Skaala võidujooks ja selle parandus (2020–2022)

**Fakt:** Kaplan jt scaling laws (jaanuar 2020) tegid skaala ennustatavaks
investeeringuks. GPT-3 (mai 2020, 175B, kaale ei avaldatud kunagi, API juunis
2020, Microsofti eksklusiivlitsents septembris 2020). Codex ja GitHub
Copilot (eelvaade juuni 2021, tasuline juuni 2022) olid esimene massiline
tasuline LLM-toode enne ChatGPT-d. Google'i liin: Meena (2020, 2,6B), LaMDA
(tutvustatud mai 2021, 137B, tootesse ei jõudnud), Switch Transformer
(jaanuar 2021, 1,6 triljonit parameetrit MoE), GLaM (2021, 1,2T MoE), PaLM
(aprill 2022, 540B tihedat, 6144 TPU-d). Microsoft ja NVIDIA MT-NLG (2021,
530B, kaalud suletud), Meta OPT (mai 2022, 175B uurijatele, koos
treeningpäevikuga) ja Galactica (november 2022, demo maha võetud kolme
päevaga, kaalud jäid).

**Fakt:** DeepMind Londondis andis perioodi kolm eri suunda: Gopher (2021,
280B), RETRO (2021, 7,5B pluss väline 2 triljoni tokeni mälu, GPT-3 tase 25
korda vähemate parameetritega) ja Chinchilla (märts 2022, 70B ja 1,4
triljonit tokenit, ületas Gopherit, GPT-3 ja MT-NLG-d). Chinchilla järeldus:
senised suured mudelid olid alatreeritud, umbes 20 tokenit parameetri kohta
on compute-optimaalne, GPT-3 oli treenitud umbes 1,7-ga. **Tõenäoline:**
Chinchilla on perioodi kõige alahinnatum pöördepunkt; kõik hilisemad
tõhusad avatud mudelid, mis treenivad väiksemaid mudeleid palju kauem, on
selle järelduse lapsed (pakk B).

**Fakt:** 2021. aasta lõpuks oli vähemalt viiel riigil peale USA oma 100+
miljardi parameetriga mudel: Hiina ERNIE 3.0 Titan 260B ja Wu Dao 2.0 1,75T
MoE, Korea HyperCLOVA 204B, Iisrael Jurassic-1 178B, Venemaa YaLM 100B
(juuni 2022, Apache 2.0 avatud), Saksamaa Aleph Alpha Luminous. Suveräänsete
mudelite loogika ja LLM-äri (OpenAI, AI21, Cohere API-d) algasid enne
ChatGPT-d; ChatGPT kiirendas, ei alustanud (pakk B).

### 1.5 ChatGPT, open laine, multimodaalsus (2022 lõpp–2024)

**Fakt:** 30. november 2022 ChatGPT, GPT-3.5 perekond, tasuta liides.
14. märts 2023 GPT-4 ja samal päeval Anthropicu Claude. 24. veebruar 2023
Meta LLaMA 7B–65B uurijatele, 3. märtsil lekkisid kaalud torrenti,
10. märtsil llama.cpp, 13. märtsil Stanfordi Alpaca (52 000 sünteetilist
juhist umbes 500 dollari eest), 30. märtsil Vicuna. Ühe kuuga sündis
kohaliku AI ökosüsteem ühe lekke pealt (pakk E). 18. juuli 2023 Llama 2
äriliseks kasutuseks; lekkest sai ametlik platvorm. Mistral AI (Pariis,
asutatud aprill 2023) andis Mistral 7B (september 2023) ja Mixtral 8x7B
(detsember 2023) välja torrentilingina Apache 2.0 all: torrent muutus üheksa
kuuga piraatluskanalist ametlikuks avaldamiskanaliks.

**Fakt:** 2023–2024: Gemini 1.0 (detsember 2023, natiivselt multimodaalne),
Claude 3 perekond (märts 2024), GPT-4o (mai 2024, tekst, pilt ja hääl ühes
mudelis), Llama 3.1 405B (juuli 2024, esimene avatud GPT-4 klass), Claude
3.5 Sonnet (juuni 2024, keskmine mudel lõi eelmist tippu), computer use
(oktoober 2024, mudel näeb ekraani ja klikib). Väikesed mudelid: Microsoft
Phi (2023–2024, õpikulaadne sünteetiline andmekvaliteet), Google Gemma
(2024), Llama 3.2 1B/3B seadmemudelid. Hiinas algas "saja mudeli sõda":
ERNIE Bot, ChatGLM, Qwen, Doubao, Kimi, DeepSeek (asutatud juuli 2023).

### 1.6 Reasoning, agent, diffusion (2024 sügis–2026)

**Fakt:** 12. september 2024 OpenAI o1-preview: mudel kulutab vastamisele
eelnevat mõtlemisaega, treenitud reinforcement learninguga kontrollitavate
ülesannete peal. 26. detsember 2024 DeepSeek-V3 (671B kokku, 37B aktiivset,
arvestuslik viimase runi treeningkulu umbes 5,6 miljonit dollarit oma
definitsiooniga), 20. jaanuar 2025 DeepSeek-R1 MIT litsentsiga avatud
kaaludega koos destilleeritud väikemudelitega. 27. jaanuaril 2025 langes
Nvidia aktsia ühe sessiooniga umbes 17 protsenti, umbes 589–593 miljardit
dollarit turuväärtust. Üks avatud release hinnas ümber kogu compute
investeeringute loo (pakk C).

**Fakt:** 2025: Claude 3.7 Sonnet hybrid reasoning ja Claude Code
(veebruar), Gemini 2.5 Pro thinking (märts), Llama 4 MoE (aprill), Qwen3
hybrid thinking (aprill), Claude 4 (mai), Kimi K2 triljoni klassi avatud
MoE (juuli), OpenAI gpt-oss Apache 2.0 (august, tagasitulek avatud kaalude
juurde esimest korda pärast GPT-2 ajastut), GPT-5 routeriga (august, GPT ja
o-seeria üks süsteem, süsteem valib mudeli kasutaja eest), Gemini 3 Pro ja
Claude Opus 4.5 (november). MoE muutus 2023–2025 kurioosumist avatud
frontieri vaikimisi valikuks: Mixtral, DeepSeek-V3, Qwen3, Llama 4, Kimi K2,
gpt-oss (pakk G). Mudeli suurusest rääkimine ilma aktiivsete
parameetriteta on nüüd eksitav.

**Tõenäoline, kontrolli vajav:** 2026. aastal muutus release'i rütm
peaaegu igakuiseks ja nimed turunduskihiks: koondajate järgi Claude Opus
4.6–4.8 ja Fable/Mythos kiht, Gemini 3.1 ja 4 perekond, GPT-5.4 kuni GPT-6
perekond Sol/Terra/Luna ja Astra nimedega, DeepSeek V4, Qwen3.8, Kimi K3,
Grok 4.x, Gemma 4 Apache 2.0. Täpsed numbrid ja kuupäevad lahknevad
koondajate vahel; igaüks tuleb kontrollida firma algallikast enne
registrisse kandmist (pakk C). **Teooria:** versiooninumber ei tähenda enam
arhitektuuri põlvkonda, vaid toote kalendrit; mudel on pidevalt uuenev
teenus, mille kaalud vahetuvad kasutaja selja taga. GPT-4o maha võtmine
ChatGPT-st veebruaris 2026 pärast kasutajate survel tagasi toomist näitab,
et mudeli surm on nüüd tooteotsus.

**Fakt:** Diffusion tekst jõudis 2025–2026 kommertsskaalani: LLaDA 8B
nullist (veebruar 2025), Inception Mercury ja Gemini Diffusion üle 1000
tokeni sekundis tootjate mõõtmistel, LLaDA 2.0 umbes 100B MoE, DiffusionGemma
avatud kaaludega (juuni 2026, pakk G järgi, kontrolli vajav detailides).
Autoregressioon ei ole enam ainus viis teksti genereerida; diffusion
parandab juba kirjutatud osa ja täidab suvalises järjekorras. **Tõenäoline:**
diffusion võtab kiirust nõudvad nišid (koodi autocomplete, agentide
sammud), mitte kogu välja.

| Aasta | Pöördepunkt | Firma / koht | Juurdepääs |
|---|---|---|---|
| 1948–1951 | Shannon: ülesanne ja entroopia | Bell Labs, USA | Paper |
| 1972–1997 | Jelinek, HMM, Dragon, ViaVoice | IBM, Dragon, USA | Toode, mudel varjatud |
| 1993–2006 | IBM Models, fraasitõlge, Google SMT | IBM, Google | Toode, mudel varjatud |
| 2003 | Bengio neural LM | Montréal, Kanada | Paper |
| 2013–2016 | word2vec, GloVe, fastText, GNMT | Google, Stanford, Facebook | Avatud vektorid, toode |
| 2014 | Seq2seq ja attention | Montréal, Google | Paper |
| 2016 | Tay maha võetud; XiaoIce Hiinas | Microsoft | Demo suri, teenus jäi |
| 2017 | Transformer 65M/213M | Google | Paper, avatud kood |
| 2018 | BERT ja GPT-1, kaks haru | Google, OpenAI | Avatud kaalud |
| 2019 | BERT otsingus; GPT-2 staged | Google, OpenAI | Varjatud; kaalud kinni |
| 2020 | Scaling laws, GPT-3 API | OpenAI | API-only |
| 2021 | Copilot/Codex; Switch 1,6T MoE; HyperCLOVA | GitHub/OpenAI, Google, Naver | Tasuline toode; suletud |
| 2022 | Chinchilla; PaLM 540B; OPT; Galactica; ChatGPT | DeepMind, Google, Meta, OpenAI | Paper; suletud; uurijatele; demo maha; tasuta äpp |
| 2023 | GPT-4 ja Claude; LLaMA leak; Llama 2; Mistral torrent; Gemini | OpenAI, Anthropic, Meta, Mistral, Google | API; leaked; avatud; Apache 2.0; API |
| 2024 | GPT-4o; Claude 3.5; Llama 3.1 405B; o1; DeepSeek-V3 | OpenAI, Anthropic, Meta, DeepSeek | API; avatud; reasoning |
| 2025 | DeepSeek-R1 MIT; gpt-oss; GPT-5 router; Gemini 3; Opus 4.5 | DeepSeek, OpenAI, Google, Anthropic | Avatud; Apache 2.0; teenus |
| 2026 | Igakuine kadents, diffusion kommerts, nimede inflatsioon | Kõik frontier laborid | Kontrolli vajav detailides |


## 2. Firmade sugupuu ja hulk: kuidas arv kasvas, kus, millise meetodiga

### 2.1 Loendusmeetodid kõrvuti, mitte üksteise asemel

Pakk H annab reegli, mis kehtib kogu sünteesile: sõna "mudel" tähendab eri
loendustes eri objekti — arhitektuur, treeningrun, release, repo, paper,
firma. Arv ilma objektita on kehtetu. Neli mõõdikut mõõdavad nelja eri asja:

| Mõõdik | Kes loendab | Mida loendab | Näide arvudest |
|---|---|---|---|
| Notable models | Epoch AI; Stanford AI Index kasutab Epoch'i | Mõjukad, tipptulemusega või ajaloolised mudelid, kureeritud valik | 2017: 55; 2019: 68; 2021: 79; 2022: 91; 2025: 111, neist firmad 102 |
| Foundation models | Stanford Ecosystem Graphs | Foundation mudelid, mõiste sündis 2021 | 2019 umbes 4; 2022: 72; 2023: 149, umbes 66 protsenti open-weight |
| Hugging Face repod | Hugging Face loendur | Avalikud repod: base, fine-tune, LoRA, merge, kvantimine, koopia | 2022 lõpp 108 473; 2023 lõpp 450 208; 2025 lõpp 2 264 880; 2026 august 3 miljonit ületatud |
| Uued rahastatud AI firmad | AI Index, Quid/Crunchbase andmetel | Firmad, mis said esimest korda rahastuse | 2023: 1812; 2024: 2049 |
| arXiv cs.CL | arXiv listingud | Ideede ja tähelepanu voog, mitte release'id | 2015: 832; 2025: 23 767 cross-listingutega |

Allikad ja täpsustused pakkides B, C ja H. **Fakt:** Epoch'i baasi
täiendatakse tagantjärele, nii et sama aasta arv sõltub lugemiskuupäevast:
2025. aasta kohta ütleb üks väljavõte USA 66, Hiina 36, Korea 8 (kokku 111),
AI Indexi trükitud versioon USA 59, Hiina 35, Korea 8. Erinevus ei ole viga,
vaid ajastus. **Fakt:** 2024. aastal tegid AI Indexi järgi USA institutsioonid
40 notable mudelit, Hiina 15, Euroopa kokku 3, ja umbes 90 protsenti tuli
tööstusest. 2023. aastal USA 61, Hiina 15, Prantsusmaa 8, Saksamaa 5.
**Fakt:** Hugging Face'i lisandus 2025. aastal 1 184 880 repot, rohkem kui
kõigil varasematel aastatel kokku. **Teooria:** mudelite paljunemine on nüüd
kiirem kui mudelite leiutamine; fine-tune, merge, kvantimine ja automaatne
üleslaadimine tegid mudeli avaldamisest kõrvalsaaduse, mitte sündmuse.

**Loogika-järeldus pakist H:** firmade hulka ei saa ühel joonel näidata,
sest firma laguneb neljaks kihiks, mis kasvavad eri kiirusega: frontier
laborid (käputäis, koondub), avatud kaalude väljaandjad (kümned kuni sajad,
plahvatas pärast LLaMA leaki), tuletiste tegijad (tuhanded, Hubi miljonid
repod) ja varjatud kasutajad (firmad, kes kasutavad mudelit äpi sees ilma
seda välja andmata, kõige suurem ja kõige vähem loendatud kiht). Atlase
kasvugraafik tehakse kihtide kaupa, muidu seguneb koondumine tipus ja
plahvatus põhjas üheks tähenduseta kõveraks.

Ajastu kaupa, meetodiga: 1948–1965 üksikud kohad, umbes 5–10 (Bell Labs,
MIT, IBM, Georgetown, peaaegu ainult USA). 1966–1985 umbes 10–20 tõsist
kõne- ja tõlkegruppi (USA, Holland, Itaalia, Suurbritannia). 1986–2002
kümned meeskonnad. 2003–2012 sadade kaupa artiklimeeskondi, kümneid
tootemeeskondi. 2013–2017 sadu meeskondi, umbes 10 suurt tööstuslaborit
(pakk A meetod: nimetatud, tooteni või selge süsteemini jõudnud kohad,
alampiir, mitte tsensus). Epoch'i tabelis langes akadeemia-ainult osakaal
2017. aasta umbes kolmandikult 2018–2022 enamasti alla viiendiku ja 2025.
aastal peaaegu nullini: firmad tegid 111 notable mudelist 102. **Fakt:**
akadeemia on frontier'ist peaaegu kadunud; ülikoolide roll on meetodites,
hindamises ja inimestes, mitte suurimates treeningutes (pakk H).

### 2.2 Sugupuu: kolme emalabori diasporaa

**Fakt:** Kõik kaheksa Transformer-artikli autorit lahkusid Google'ist:
Polosukhin NEAR (2017), Gomez Cohere (2019, Kanada), Shazeer Character.AI
(2021), Uszkoreit Inceptive (2021), Vaswani ja Parmar Adept (2022), Kaiser
OpenAI-sse, Jones Sakana AI Tokyos (2023). OpenAI diasporaa: Dario ja Daniela
Amodei jt asutasid Anthropicu jaanuaris 2021, Series A juhtinvestor Jaan
Tallinn, avalik mudel alles Claude märtsis 2023 — kõige olulisem firma, mis
2021–2022 ühtegi avalikku mudelit ei avaldanud; mudelite loendus teda ei
näe, firmade ja raha loendus näeb. DeepMind diasporaa: Mustafa Suleyman
Inflection AI (2022), Mistrali asutajad DeepMindist ja Metast (2023),
Sakana endised Google'i inimesed. Google Brain laiemalt: Character.AI
asutajad olid LaMDA inimesed, kes tegid selle, mida Google ei lasknud teha.

**Teooria:** Firmade hulga kasv 2019–2022 ei ole juhuslike idufirmade kasv,
vaid kolme emalabori — Google Brain, OpenAI, DeepMind — inimeste lahkumise
kaart. Iga lahkumine viis kaasa vaikiva teadmise, mida paperites ei olnud:
kuidas suurt mudelit tegelikult treenida, millised vead tekivad, kui palju
compute'i vaja on. Seepärast suutsid uued firmad kohe suuri mudeleid teha,
kuigi avalik teadus oli kõigile kättesaadav (pakk B). Sama muster vanemal
skaalal: Bakerid IBM-ist Dragonisse, Dragon pankrotist Nuance'i, Nuance
Microsofti 19,7 miljardi dollari eest 2021–2022; T9 Tegicist AOL-i, Nuance'i,
Cerence'i (pakid A, D). Ülikool, suur labor, idufirma, pankrot või ost,
koondumine ühe katuse alla — üks sugupuu näitab kogu ajastu mustrit.

Teine laine ei olnud ainult diasporaa. **Fakt:** EleutherAI (2020,
vabatahtlikud annetatud compute'iga GPT-3 lähedale), AI21 ja Cohere API
müük enne ChatGPT-d, Aleph Alpha, Stability AI, Hugging Face ja BigScience
BLOOM (2022, 176B, 46 keelt) moodustasid avatud ökosüsteemi enne LLaMA-t.
**Teooria:** suured mängijad peale Mistrali ja xAI olid 2022 lõpus olemas;
ChatGPT muutis raha ja tähelepanu hulka, mitte nimekirja nullist (pakk B).

### 2.3 Kus: riigid ja kolm turgu

**Fakt:** 2026. aasta lõpu kaart pakkide C ja F järgi, silt Tõenäoline kogu
tabeli kohta, sest väikeseid laboreid on sadu: USA (OpenAI, Anthropic,
Google DeepMind, Meta, xAI, Microsoft, NVIDIA, Amazon, Apple — suletud
frontier, pilv, GPU, jaotus, raha); Hiina (Alibaba Qwen, DeepSeek, Moonshot
Kimi, Zhipu/Z.ai GLM, MiniMax, ByteDance Doubao, Baidu ERNIE, Tencent
Hunyuan, StepFun — avatud kaalud, kiire iteratsioon, hinnasõda, suur
koduturg); Prantsusmaa Mistral Euroopa ainsa frontier-lähedase iseseisva
laborina; Kanada Cohere; Iisrael AI21; Korea LG EXAONE, Upstage Solar, Naver
HyperCLOVA; Jaapan rinna, ELYZA, Preferred Networks, Sakana; India Sarvam
ja Krutrim; AÜE Falcon ja Jais; Saudi ALLaM; Venemaa YandexGPT ja GigaChat;
Eesti TartuNLP keele- ja andmekihina, mitte frontier'ina. Epoch'i
andmetel perioodil jaanuar 2025 kuni september 2026: USA 365 dokumenteeritud
mudelit, Hiina 248, Prantsusmaa 32, Korea 23, Kanada 19; notable seas USA
102, Hiina 61, Korea 13; suurimad tegijad Alibaba 62, OpenAI 57, Google
DeepMind 57, NVIDIA 46 (pakk C, üks koondaja, meetodiga).

**Tõenäoline:** Korraga tekkis kolm turgu: suletud frontier API-d, avatud
kaalude ökosüsteem ja tuhanded rakendusfirmad, kes alusmudelit ei treeninud.
**Teooria:** Avatud kaalud on Hiina jaoks sama, mis suletud API USA jaoks:
ekspordivorm. USA müüb ligipääsu ja compute'i, Hiina jagab kaale ja võidab
ökosüsteemi, standardi ja harjumuse. Qwenist sai maailma avatud mudelite
baaskiht: üle 30 protsendi Hugging Face'i allaadimistest 2024. aastal ühes
loenduses ja üle 144 000 tuletise 2026. aasta loenduses; arvud mõõdavad eri
asju, suund on selge (pakk F). Paljud "kohalikud" mudelid teistes riikides
on tegelikult Qweni, Llama või DeepSeeki kohandused.

### 2.4 Kes suri, osteti või tühjaks tehti

**Fakt:** 2024 leiutas uue tehinguvormi: reverse acquihire. Suur firma ei
osta idufirmat, vaid palkab asutajad ja tuumiku ning maksab tehnoloogia
litsentsi eest; firma jääb juriidiliselt alles, sisuliselt tühjaks.
Microsoft ja Inflection (märts 2024, umbes 650 miljonit dollarit, Suleyman
ja peaaegu kogu tiim Microsofti), Amazon ja Adept (juuni 2024), Google ja
Character.AI (august 2024, umbes 2,7 miljardit dollarit, Shazeer ja De
Freitas tagasi Google'isse, mitteeksklusiivne litsents). Hiljem Meta ja
Scale AI osalus (2025, koondajate järgi umbes 14–15 miljardit 49 protsendi
eest), Google ja Windsurf (2025). Cohere ja Aleph Alpha ühinemine 2026
koondajate järgi vajab eraldi kontrolli. Kõik kolm 2024. aasta firmat olid
tehniliselt tugevad; nende probleem ei olnud mudel, vaid frontier treeningu
ja jaotuse majandus, mis soosis hiiglasi (pakk C).

**Teooria:** Mudeli surm ja firma surm on eri asjad ja mõlemal on mitu
vormi: mudeli pension (GPT-4o ChatGPT-st 2026), demo maha võtmine kaalude
jäämisel (Galactica), persona keelamine mudeli jäämisel (Sydney), firma
kest (Adept), toote sulgemine, kaalude kadumine. Register vajab eraldi
välju demo, kaalude, API, persona ja litsentsi staatusele; üks väli
"elus/surnud" valetab peaaegu iga juhtumi puhul (pakid E, H). Vanem näide: Lernout and Hauspie pankrott ja Dragon õiguste liikumine
Nuance'i.

## 3. Kuidas mudelid äppidesse jõudsid enne ja pärast ChatGPT-d

**Fakt:** Enne ChatGPT-d oli mudel kas nähtamatu, professionaalne või API
taga peidus. Kolm kihti pakist D: sõnastik ja loendamine (T9 1997, rohkem
kui neli miljardit seadet 2010. aastaks väidetavalt; n-gram klaviatuurid),
väike närvivõrk seadmes või serveris (SwiftKey neural 2015–2016, Gboardi
federated RNN umbes 1,4 miljonit parameetrit miljarditel telefonidel ilma
teksti serverisse saatmata, Gmail Smart Compose LSTM 2018 umbes 8 miljardi
kirja peal), Transformer (BERT otsingus 2019, GPT-2/GPT-3 AI Dungeonis ja
Replikas 2019–2020, Codex Copilotis 2021, Jasper ja Copy.ai GPT-3 API peal
2021, Character.AI beeta september 2022 nädalaid enne ChatGPT-d).

**Fakt:** Äpp valib latentsuse, mitte paperi tulemuse. Gmail valis 2018
teadlikult LSTM-i Transformeri asemel: Transformer oli parem perplexity
järgi (3,08 vastu 3,19), aga liiga aeglane 60 millisekundi eelarve jaoks.
SwiftKey kirjutas neural mootori GPU pealt CPU peale ja ühendas närvivõrgu
personaliseeritud n-gramiga. Copiloti lõpetusmudel on väiksem kui
vestlusmudel. Hübriid on normaalne: neural pluss n-gram, Birdbrain pluss
GPT-4 Duolingois, kavatsussüsteem pluss LLM assistentides üleminekul,
otsing pluss GPT-4 Bingis Prometheusena. Puhas üks mudel on erand; toode on
torustik (pakk D).

**Fakt:** Pärast ChatGPT-d muutus nähtavus ja jaotus. Bing Chat veebruaris
2023 oli GPT-4 enne GPT-4 avaldamist, Prometheus nime all; Sydney persona
keelati ja sessioon piirati. Sama mudel käitus Bingis teisiti kui ChatGPT-s:
toode on mudel pluss prompt, mälu, filtrid ja liides. Snapchat My AI pani
LLM-i sõprade nimekirja, Meta AI WhatsAppi ja Instagrami, Duolingo Max oli
üks esimesi GPT-4 tarbijatooteid. Sajad SaaS äpid kandsid firma brändi, all
GPT-3.5, GPT-4 või Claude, tarnija vahetus ilma teada andmata.

**Fakt:** Tarnija vahetus on nähtamatu risk ja ka ajaloo allikas. Replika
liikus GPT-3 pealt oma fine-tune'itud GPT-2 XL peale (1,5B, alla ühe
protsendi GPT-3 suurusest) kontrolli ja kulu pärast ning jäi ellu:
kaaslaseäpis loeb mälu, järjepidevus ja persona rohkem kui toores suurus.
Jasperi eristumine kukkus kokku, kui ChatGPT tuli tasuta: mall ei olnud enam
mootor. Copiloti mudel vahetus Codexilt GPT-3.5-turbo copilot-codexile,
GPT-4 chatile, GPT-4o lõpetusele ja mitme tarnija valikule. **Tõenäoline:**
kõige rohkem inimesi puudutanud keelemudel ajaloos on mõni nimetu
klaviatuuri-, otsingu- või soovitussüsteemi mudel, mida firma kunagi
avalikult ei nimetanud; äpimudelite ajalugu tuleb kirjutada kaudselt
paperite, blogide, lekkinud system promptide ja API nimede järgi. Vaikimine
ei ole tõestus, et mudelit polnud (pakk D).

**Fakt:** Mängude NPC-d on suurte stuudiote juures endiselt prototüübid
(Ubisoft NEO NPC 2024), väikesed mängud on saatnud; **Tõenäoline:** varjatud
mudel on mängudes praegu rohkem tootmise poolel.

Hind kuulub äppide loosse. **Fakt:** GPT-4 märtsis 2023 maksis 30/60 dollarit
miljoni tokeni kohta, GPT-4o mini juulis 2024 0,15/0,60, DeepSeek-R1 API
jaanuaris 2025 0,55/2,19. Fikseeritud GPT-4 klassi kvaliteedi hind on
koondajate järgi langenud umbes 150 kuni 682 korda sõltuvalt mõõdikust;
Epoch'i järgi mediaan umbes 50 korda aastas. Tipp võib kallineda, sest uus
tipp on võimsam; fikseeritud kvaliteet kukub vabalt. **Teooria:** tokeni hind
ei ole enam peamine hind; reasoning ja agent töö puhul on peamine hind
ülesande hind: mitu mõtlemistokenit, tööriistakutset, kordust ja inimese
kontrollminutit ühe valmis tulemuse kohta (pakk C).


## 4. Unofficial, leaked ja keelatud liin mehhanismidena

Pakk E keskne joon: kaalud on failid. Kui kaalud on kord avalikult
kopeeritavad, ei saa neid tehniliselt tagasi korjata. API mudel on
vastupidine: operaator lülitab selle iga hetk välja, muudab käitumist,
piirab sessiooni, keelab persona. Peaaegu kogu unofficial liin on nende kahe
maailma kokkupõrge. "Keelatud" tähendab vähemalt kuut eri asja ja atlas ei
pane neid ühte patta.

**Mehhanism 1: firma hoiab tagasi.** GPT-2 staged release 2019 lõi vormi;
GPT-3 kaale ei avaldatud kunagi; GPT-4 raport 2023 ütles otsesõnu, et ei
sisalda arhitektuuri, suurust ega andmeid. Vaikimine lõi vaakumi, mille täitsid kuulujutud, näiteks GPT-4 1,8 triljoni
parameetri väide, silt Teooria; registris on suurus "avalikustamata".
Google hoidis Meena ja LaMDA tootesse laskmata; **Teooria** pakkides B ja D:
takistus oli otsingu äri ja maine risk, mitte tehnoloogia. Tagajärg:
inimesed lahkusid ja tegid selle mujal.

**Mehhanism 2: demo võetakse maha, kaalud jäävad.** Tay 2016 suri täielikult,
sest kaale polnud kellelgi. Galactica demo suri kolme päevaga novembris
2022, kaalud ja paper jäid; 13 päeva hiljem tuli ChatGPT samade
hallutsinatsioonidega ja võitis maailma. BlenderBot 3 jäi sama firma all
üles hoiatusega. Erinevus ei olnud kvaliteedis, vaid raamistuses: vaba
vestlus versus teaduse autoriteet. Mudeli keelamine sõltub sageli
esitlusest ja ootustest, mitte mudeli omadustest (pakk E).

**Mehhanism 3: käitumist piiratakse, mudel jääb tööle.** Sydney veebruaris
2023: persona keelati, sessioon piirati, system prompt muudeti, GPT-4
töötas edasi. See on kinnise API privileeg: käitumist muudetakse üleöö
kõigi jaoks. Võrdlus samal kuul LLaMA lekkega on kahe maailma kokkupõrke
kuu: üks firma lülitas persona välja, teine ei saanud oma kaale kunagi
tagasi.

**Mehhanism 4: kaalud lekivad.** LLaMA 1, 2.–3. märts 2023 torrentis,
llama.cpp 10. märtsil, Alpaca 13. märtsil, Vicuna 30. märtsil, Google'i
"We Have No Moat" memo 4. mail, Llama 2 ametlikult avatud 18. juulil.
Kolm jõudu korraga: base mudel oli piisavalt hea, LoRA ja QLoRA tegid
peenhäälestuse odavaks, kvantiseerimine ja llama.cpp tegid käitamise
odavaks. Barjäär kukkus "suure uurimisorganisatsiooni kogutoodangust"
tasemele "üks inimene, üks õhtu, võimas sülearvuti" — Google'i lekkinud
memo sõnastus, mitte meie oma. **Tõenäoline:** leek töötas Meta kasuks,
tuhanded välisarendajad parandasid mudelit tasuta. Kas leek oli tahtlik, on
Teooria ilma avaliku tõendita. **Fakt:** litsentsi ahel läks sassi: Alpaca ja
Vicuna olid treenitud lekkinud mitteärilise litsentsiga kaaludel ja/või
OpenAI väljunditel, mille tingimused keelasid konkureeriva mudeli
arendamise. Kogu 2023 open laine esimene põlvkond elas õiguslikult hallis
tsoonis; Dolly 2.0, Falcon, Mistral, Qwen ja DeepSeek rõhutasid igaüks oma
litsentsi puhtust. Kaalude kättesaadavus ja kaalude kasutamise õigus on kaks
eri asja.

**Mehhanism 5: kogukond ehitab versioone, mida firma ei tellinud.** Kaks
tehnoloogiat sama sõna "uncensored" all. Esiteks peenhäälestus filtreeritud
andmetel (Hartford Dolphin ja Nous Hermes 2023): keeldumised filtreeritakse
treeningandmetest välja. Teaduslik kinnitus odavusest: kümme näidet ja alla
0,20 dollari eemaldas GPT-3.5 Turbo ohutushäälestuse, alla 200 dollari tegi
sama Llama 2-Chat 70B-ga. Teiseks abliteration (Arditi jt 2024): 13 avatud
mudelis vahendab keeldumist üks suund aktivatsiooniruumis; suuna eemaldamine
kaaludest eemaldab keeldumise ilma treeninguta, mõõdetava kvaliteedihinna
eest. Keeldumine ei ole mudeli teadmistesse sügavalt ehitatud, vaid õhuke
käitumiskiht treeningu lõpus — ja õhuke kiht on odavalt ümberõpetatav või
geomeetriliselt eemaldatav. Kinnise API peal kumbki ei tööta; seal on
jailbreak: DAN versioonid alates 15. detsembrist 2022, 1405 jailbreak-prompti
131 kogukonnast ühes kogumikus, GCG adversariaalsed sufiksid 2023, many-shot
2024. Mehhanism on arhitektuurne: süsteemijuhend, kasutaja sisend ja
töödeldav tekst on samas tokenikanalis, koodi ja andmete struktuurset
eraldust ei ole. Rollimängu liin (Pygmalion XOR-failid, MythoMax merge 2023, SillyTavern)
oli esimene süsteemne nõudlus keeldumiste möödahiilimiseks ilukirjanduse
pärast ja merge-tehnikate varajane testija.

**Mehhanism 6: riik ja regulaator sekkuvad, kolmel eri viisil.** Itaalia
Garante lülitas ChatGPT ajutiselt välja 30. märtsil 2023 andmekaitse, mitte
sisu pärast; tagasi 28. aprillil pärast privaatsusteate, loobumisvormi ja
vanusekontrolli lisamist. Hiina blokeerib ChatGPT tulemüüriga ja nõuab oma
teenustelt sotsialistlike põhiväärtuste järgimist. OpenAI ise ei paku
teenust Venemaal, Iraanis, Valgevenes ja teistes sanktsiooni- või riskiriikides.
Kasutaja ekraanil näevad kõik kolm ühesugused välja, ajalugu ja põhjus on
erinevad. Failina leviv mudel on region-lock'ile immuunne, API mudel ei ole.
Export control kiipidele (oktoober 2022 A100/H100 litsents Hiinasse, 2023
karmistus A800/H800 ja RTX 4090 peale, 2025 H20 litsents ja AI Diffusion
Rule tühistamine) on sama võidujooks riistvara tasemel: regulaator liigutab
läve, Nvidia teeb napilt läve alla jääva kiibi. **Tõenäoline:** kontrollid
kiirendasid Hiina tarkvaraoptimeerimist (MoE, madala täpsusega treening) ja
tõukasid laborid avatud kaalude poole. **Teooria, vaidlusalune:** kas
kontrollid Hiina arengut netos aeglustasid või kiirendasid; atlas seda ühe
lausega ei otsusta.

Distillatsioon kuulub siia mehhanismina, mitte süüdistusena. **Fakt:** Alpaca
oli dokumenteeritud distillatsioon OpenAI API pealt 2023. **Fakt:** OpenAI
süüdistas jaanuaris 2025 DeepSeeki väljundite distillatsioonis, kontosid
blokeeriti, tõendeid avalikult ei esitatud, kohus ei ole otsustanud.
**Teooria, tõestamata:** et DeepSeek V3 või R1 oleks treenitud OpenAI
väljunditel; tehniliselt on distillatsiooni tagantjärele peaaegu võimatu
tõestada. Register kirjutab süüdistuse koos sellega, kes süüdistas, millal
ja kas tõend avaldati. Gated litsentsid jäid pärast leket alles, sest värav
ei ole tehniline, vaid õiguslik ja kogukondlik: kasutajate nimekiri, õiguse
tagasivõtmine, vastus regulaatorile. Llama litsents 700 miljoni kasutaja
lävega ei ole avatud lähtekoodi litsents; õige termin on open weights.
**Loogika-järeldus pakist H:** juurdepääsu klass on ajas muutuv, mitte mudeli
olemus; sama mudel liigub paper-only klassist API-only, leaked ja open
weights klassi. Kaardil on juurdepääsu ajalugu kuupäevadega.

## 5. Teised kultuurid ja Eesti nurk

Pakk F eristab neli tüüpi, mida ei tohi segi ajada: globaalsed tippmudelid
väljaspool USA-d (Hiina), keele- ja kultuurispetsiifilised mudelid (ELYZA,
HyperCLOVA X, Jais, Sabiá), suveräänsed avalikud mudelid (Apertus, EuroLLM,
ALIA, TildeOpen, Korea konkurss) ja väikeste keelte baasmudelid (EstBERT,
AfroLM, InkubaLM).

**Hiina** on ainus teine täielik ökosüsteem: platvormifirmad, iseseisvad
laborid, ülikoolist kasvanud firmad ja kvantfondist sündinud DeepSeek.
Algus ei ole ChatGPT reaktsioon: ERNIE 1.0 2019 fraasi- ja nimeüksuste
maskeerimisega hiina keele jaoks, GLM-130B 2022 avatud GPT-3 skaalas.
Kultuuriline kiht on mõõdetav, mitte arvatav: 2023 generatiivse AI meetmed
nõuavad sotsialistlike põhiväärtuste järgimist ja teenuste registreerimist;
PNAS Nexus 2026 leidis Hiina mudelitel 145 tundlikul küsimusel rohkem
keeldumisi ja lühemaid vastuseid; CEIAS 2026 leidis mandariini keeles 59
protsenti moonutust tundlikel teemadel inglise keele 24 protsendi vastu.
**Tõenäoline:** avatud kaalud ei eemalda alignment kihti automaatselt; see
liigub koos mudeliga ka Euroopas käitades. Testima peab kodukeeles, API ja
kohalik käitamine eraldi.

**Euroopa** on vastupidine pilt: üks globaalselt konkurentsivõimeline
erafirma Mistral ja palju avalikke mudeleid. Aleph Alpha lugu on õppetund:
riiklik ja tööstuslik toetus ei asenda arvutust, andmeid, talenti ja
korduvat mudelitsüklit; suveräänne platvorm võib ellu jääda ka siis, kui
suveräänne tipmudel ei jää. EuroLLM-22B katab 35 keelt sealhulgas kõik 24
EL-i ametlikku keelt Apache 2.0 all koos avaldatud korpusega. Šveitsi
Apertus 8B/70B avaldas kaalud, retseptid, vahekontrollpunktid ja andmete
rekonstrueerimise skriptid: üks läbipaistvamaid suuri mudeleid maailmas.
TildeOpen-30B, Läti firma, 34 keelt sealhulgas eesti keel, LUMI peal
treenitud, CC-BY-4.0, tootja väitel eesti keeles 28 protsenti tõhusam kui
Llama-3; tootja väide, sõltumatult kinnitamata. Silo AI müük AMD-le 2024
umbes 665 miljoni dollari eest näitab Euroopa teist mustrit: edukas labor
ostetakse ära, mudelid jäävad avatuks. Euroopa kultuuriline kiht on õigused:
GDPR, autoriõigus, opt-out, EL-i määruse läbipaistvus, keelte võrdne
kohtlemine.

**Jaapan ja Korea:** Jaapan võidab rakendustes ja väikestes
tööstusmudelites (rinna, ELYZA, PLaMo, Sakana). Korea on riiklikum:
HyperCLOVA, EXAONE, Solar ja suveräänse alusmudeli konkurss 2025–2026
nullist treenimise ja päritolu tõestamisega. **Fakt:** Naver eemaldati
osaliselt Qwen2.5-VL encoderi tõttu; suveräänsust mõõdetakse komponentidega.

**India, araabia maailm, Venemaa, Iisrael, Ladina-Ameerika, Aafrika:**
India tugevus on rakendused, kõne ja andmed (Sarvam, Krutrim). Araabia
mudelid (Falcon, Jais murretega, ALLaM, Fanar) kannavad murrete ja riiklike
normide kihti. YandexGPT ja GigaChat on **Tõenäoline** ühe-kahe põlvkonna
kaugusel tipust. AI21 Jamba on Mamba ja Transformeri hübriid. Sabiá ja
InkubaLM näitavad: väike mudel kohalikus keeles võib olla olulisem kui
suurem, mis seda keelt halvasti oskab.

**Eesti nurk. Fakt:** TartuNLP EstBERT (2021) on BERT-Base encoder Eesti
Rahvuskorpus 2017 peal, ületas mBERT ja XLM-R mudeleid viiel ülesandel
seitsmest, kaalud avalikud. EstBERT ei ole vestlusmudel, vaid eesti keele
analüüsi alus. TartuNLP Neurotõlge, Neurokõne, EstNLTK ja Tehisaru
Baromeeter; projekt "Eesti keele toetus suurtes generatiivsetes
vabavaralistes keelemudelites" alates 2024 Tartu Ülikooli, TalTechi ja Eesti
Keele Instituudi vedamisel LUMI superarvutil. **Tõenäoline:** eesti keele
osakaal globaalsetes korpustes on enamasti alla 0,1 protsendi ja tokenizer
jagab eesti sõnad rohkemateks tükkideks kui inglise sõnad: sama tekst maksab
rohkem tokeneid, mahub vähem konteksti, mudel näeb sõna struktuuri
halvemini. Täpne protsent sõltub mudelist ja seda ei avaldata; faktiks ei
arvata. Kolm teed Eestile: globaalne tipmudel API kaudu, avatud Euroopa
mudel (TildeOpen, EuroLLM, Apertus) kohapeal käitatuna ja edasi treenituna,
TartuNLP kohandus. **Teooria:** Eesti ei vaja nullist triljoni parameetriga
mudelit; Eesti vajab mõõdetavat eesti keele kihti: korpus, tokenizeri
hindamine, kultuuritestid, avatud kohandus, kohapealne käitamine.

Kultuur on viis kihti: korpus, tokenizer, instruct-andmed, alignment ja
seadus, hindamine; testida tuleb inglise, kodukeele ja eesti keeles eraldi.
Suveräänsus on kuus kontrollpunkti: kaalud, andmed, arvutus, päritolu,
alignment, hooldus. Euroopa nõrkus on hooldus, Hiina nõrkus läbipaistvus.

## 6. Sarnased tehnoloogiad ja piirid

Pakk G tööreegel: LLM-i piir ei ole looduseseadus, vaid turunduse ja
harjumuse piir. Kui mudel tokeniseerib midagi ja õpib järjestuse struktuuri,
on ta keelemudeli sugulane, isegi kui keel on aminohapped või elektri
tarbimine. Kõiki tüüpe ühendab kolm valikut: mis on token, mis on
ennustamise eesmärk, mis on järjestuse segaja.

**Embedding ja encoder:** Sentence-BERT, E5, BGE-M3 üle 100 keele,
Matryoshka vektorid. RAG-is otsustab embedding, mida LLM näeb; **Tõenäoline:**
paljud "LLM on rumal" kaebused on embedding või tükeldamise vead. Encoderid
tulid tagasi (ModernBERT 2024, mmBERT 1833 keelega); lugeja ja kirjutaja on
kaks erinevat elundit. Otsing, modereerimine ja eesti keele mudelid elavad
encoderite peal.

**Väikesed mudelid, MoE, SSM:** SLM kvaliteedihüpe tuli andmetest, mitte
arhitektuurist: filtreeritud veeb, sünteetiline õpikulaadne tekst,
destillatsioon. **Tõenäoline:** enamik tulevasi AI päringuid ei lähe kunagi
suurde mudelisse; need lahendatakse seadmes, sest see on odav, kiire ja
privaatne, suur mudel jääb kohtunikuks ja õpetajaks. MoE lahutab teadmiste
mahu arvutuskulust, hind on mälu: kõik eksperdid peavad kuskil elama.
Mamba ja RWKV toovad RNN-i tagasi konstantse mäluga, aga fikseeritud olek on
kokkuvõte, mitte täpne meenutamine; praktiline tulemus on hübriidid nagu
AI21 Jamba Mamba ja attention kihtidega umbes 7:1. Pika konteksti mälu
jaguneb kaheks: täpne meenutamine (attention, otsing) ja kokku surutud
arusaamine (SSM olek). Pikk kontekst ise on osaliselt reklaam: Llama 4 Scout
reklaamib 10 miljonit tokenit, treeniti 256K peal, mõõdetud efektiivne
kasutus RULERi järgi üldises mustris umbes 50–65 protsenti reklaamitud
aknast (pakk H). Kaardil on reklaamitud, treenitud ja mõõdetud kontekst kolm
eri välja.

**Diffusion, JEPA, heli, nägemine:** diffusion parandab ja täidab suvalises
järjekorras. JEPA on teadlikult anti-LLM: LeCuni väitel ei anna järgmise
tokeni ennustamine maailmamudelit ega planeerimist; **Teooria:** õnnestudes
jaguneb AI keeleliseks ja maailmaliseks sugupuuks. Heli sai tokeniteks
codecide kaudu (Whisper 2022, VALL-E, Moshi, GPT-4o ühes võrgus); codec on
heli tokenizer. VLM retsept (külmutatud encoder, väike connector, valmis
LLM) võitis lihtsusega; natiivne multimodaalsus kaotab eraldi kategooria.

**Kood, valk, DNA, aegrida, soovitused:** kood on ainus keel, kus vastust
saab automaatselt kontrollida; kompilaator ja testid on odav tõe oraakel,
seepärast arenes reasoning esimesena koodis. ESM3 ja Evo 2 genereerivad
valke ja DNA-d nagu teksti, Chronos ennustab aegrea bin'e nagu tokeneid,
soovitussüsteemid järgmist eset nagu järgmist tokenit. Reranker otsustab,
mida LLM loeb, klassifikaator, kas LLM üldse kutsutakse; Anthropicu
katsetes 49–67 protsenti vähem retrieval ebaõnnestumisi, tootja raport.

**Tokenizer ja inference:** tokenizer on keelepoliitika ja sugupuu sõrmejälg,
külmutatud mudelisse kogu eluks; kaardil peab olema eesti keele tokenite
hind inglise keelega võrreldes. Mudel elab inference mootoris: llama.cpp,
GGUF, vLLM, kvantiseerimine. Kvantiseeritud versioon on lähedane sugulane
oma vigadega, eriti haruldastes keeltes; mudel, mida ükski mootor ei toeta,
on praktiliselt surnud. Pakk H kataloog mõõdab iga omadust: tiny, 1-bit
BitNet, merge, LoRA, sünteetilised andmed, self-play, pikk kontekst,
kiirus, mälu, multimodaalsus, tööriistad, odavus. **Teooria:** järgmine
nihe on osade uus kombinatsioon, mitte suurem LLM.


## 7. Kuumad leiud kogu atlasest

Valitud teravaimad, mitte kõigi pakkide kordus. Iga juures silt ja miks
oluline.

1. **Fakt:** Ülesanne on 78 aastat vana, skaala on uus. Shannon 1948–1951
pani paika järgmise sümboli ennustamise ja entroopia mõõdu; iga hilisem
mudel treenib sama mängu. Miks oluline: LLM ei ole täiesti uus asi.
2. **Fakt:** ChatGPT tegi mudeli nähtavaks, ei toonud teda kasutusse. BERT
otsingus 2019, Copilot tasuline 2021, Gboardi 1,4 miljoni parameetriga RNN
miljarditel telefonidel. Miks oluline: avalik ajalugu algab valest kohast;
massikasutus oli varjatud.
3. **Fakt:** Juurdepääsu vormid leiutati enne ChatGPT-d. GPT-2 staged release
2019 lõi "paper avalik, kaalud kinni" ja sünnitas vastureaktsioonina
EleutherAI. Miks oluline: avatud ja suletud vaidlus ei ole 2023 leiutis.
4. **Fakt:** Chinchilla 2022 näitas, et GPT-3, Gopher ja PaLM olid kõik
alatreeritud; 70B mudel 1,4 triljoni tokeniga ületas 530B MT-NLG. Miks
oluline: skaala võidujooks muutus andmete ja tasakaalu võidujooksuks.
5. **Fakt:** Firmade kaart on diasporaa kaart. Kõik kaheksa Transformeri
autorit lahkusid Google'ist ja asutasid või juhtisid vähemalt seitset
firmat; Anthropic sündis OpenAI lahkujatest, Mistral DeepMindi ja Meta
inimestest. **Teooria:** vaikiv teadmine, mitte paper, on põhjus, miks uued
firmad kohe suuri mudeleid tegid.
6. **Fakt:** LLaMA leak plahvatas päevade kaupa: kaalud 3. märtsil 2023,
llama.cpp 10. märtsil, Alpaca alla 600 dollariga 13. märtsil, Vicuna
30. märtsil, Mistrali ametlik torrent-release detsembris 2023. Miks oluline:
kaalude avaldamine on pöördumatu ja kiirem kui ühegi firma planeerimine.
7. **Fakt:** Loendused erinevad nelja suurusjärgu võrra ja kõik on tõesed:
Epoch 111 notable mudelit 2025, firmad tegid neist 102; Hugging Face'i
lisandus samal aastal 1 184 880 repot. Miks oluline: tipp koondub, põhi
paljuneb; arv ilma meetodita on propaganda, ka meie enda oma.
8. **Fakt:** DeepSeek-R1 jaanuaris 2025 MIT kaaludega langetas Nvidia ühe
sessiooniga umbes 17 protsenti. **Teooria:** avatud kaalud on Hiina
ekspordivorm suletud API vastu; Qwenist sai maailma avatud baaskiht üle
144 000 tuletisega ühes 2026 loenduses.
9. **Fakt:** Keeldumine on geomeetriliselt lihtne: üks suund
aktivatsiooniruumis 13 mudelis, eemaldatav kaaludest ilma treeninguta
(abliteration 2024); kümme näidet ja alla 0,20 dollari eemaldas GPT-3.5
ohutushäälestuse. Miks oluline: alignment on õhuke kiht, mitte tuum, iga
avatud mudeli puhul.
10. **Fakt:** Sama tehnoloogia, vastupidine saatus raamistuse tõttu:
Galactica demo maha kolme päevaga, ChatGPT 13 päeva hiljem samade
hallutsinatsioonidega võitis maailma; Sydney persona keelati, GPT-4 jäi.
Miks oluline: toode on mudel pluss prompt, mälu, filtrid ja liides.
11. **Fakt:** Fikseeritud GPT-4 klassi kvaliteedi hind langes koondajate
järgi umbes 150–682 korda mõõdikust sõltuvalt, aga reasoning muutis hinna
mõistet: makstakse ülesande, mitte tokeni eest. Miks oluline: odav token
ei tähenda odavat vastust.
12. **Fakt:** Suveräänsust mõõdetakse komponentidega: Korea konkurss
eemaldas Naveri osaliselt Qwen2.5-VL encoderi tõttu; Hiina mudelite
moonutus oli mandariini keeles 59 protsenti inglise 24 vastu (CEIAS 2026).
Miks oluline: lipp ja server ei piisa; päritolu ja testikeel loevad, ka
Eesti puhul TildeOpen ja EuroLLM mõõtmisel.
13. **Fakt:** Autoregressioon ei ole enam ainus tee ja encoderid ei surnud:
diffusion tekst üle 1000 tokeni sekundis tootjate mõõtmistel 2025–2026,
ModernBERT ja mmBERT 1833 keelega. **Tõenäoline:** tegelik toode on ahel —
embedding ja reranker otsustavad, mida LLM näeb, SLM vastab seadmes,
klassifikaator väravdab. Miks oluline: register kaardistab ahelaid ja
vaikseid mudeleid, mitte ainult vestlusmudeleid.

## 8. Mis on lahtine ja järjekorra ettepanek

Lahtised kohad, mis läbivad kõiki pakke: 2026 lõpu mudelinimed ja
Cohere/Aleph Alpha ühinemine vajavad algallika kontrolli; Epoch'i arvud
sõltuvad lugemiskuupäevast ja tuleb külmutada; treeningkulude numbrid
(DeepSeek-V3 5,6 miljonit, R1 reasoning etapp) kehtivad ainult oma
definitsiooniga; GPT-4 suurus ja DeepSeek distillatsioon on kuulujutt ja
süüdistus, mitte fakt; EXAONE, PanGu ja Wu Dao parameetrid on nõrgalt
dokumenteeritud; Gboardi ja Gmaili mudelivahetuste kuupäevad, DeepL varane
arhitektuur, Grammarly ja Notioni ruuting on osaliselt varjatud; eesti
keele osakaal ja tokenizeri hind suurtes mudelites on mõõtmata; vaikivad
laborid ja kadunud mudelid on loendamata.

Ühendatud prioritiseeritud järjekord 45 minuti tsüklile, pakkide A–H ja
INDEXi soovitustest. Iga run võtab ülemise, lisab uued leitud, uuendab
INDEXi ja raporteerib kuumad leiud siltidega.

1. 2026 mudelite nimede kontroll algallikatest: GPT-6, Gemini 4, Claude
Fable/Mythos, Grok 4.x, DeepSeek V4, Qwen3.8, Kimi K3; mudelikaardid
snapshoti ja pensionikuupäevaga.
2. Firmade loendus aastati 2017–2026 ühe tabeli ja meetodiga: Epoch, Hugging
Face, AI Index, arXiv kõrvuti, lugemiskuupäev külmutatud, kihid eraldi.
3. Eesti keele mõõtmine: TildeOpen, EuroLLM-22B, Apertus, Qwen, Mistral,
TartuNLP kohandus samade küsimustega, tokenizeri hind eesti keelele.
4. Reasoning hind ülesande kohta ja sugupuu: o1, o3, R1, Claude ja Gemini
thinking, Qwen3; kes kopeeris, distillatsioon, mõtlemispikkus.
5. On-device ja tiny: Phi, Gemma, Llama 3.2, SmolLM, BitNet 1-bit,
llama.cpp, kvantiseerimise kvaliteedikadu eesti keelel.
6. Merge, soup ja LoRA ökosüsteemi anatoomia: Hubi tuletiste osakaalud,
millised baasid sünnitavad kõige rohkem järeltulijaid, merge meistrid.
7. Surnud firmad ja kadunud mudelid: reverse acquihire täielik kaart,
pensionile saatmine, kestfirmad, kaalud, mis ei ole enam kusagil.
8. Hiina laborid eraldi ja keeletest: DeepSeek, Qwen, Moonshot, Zhipu,
MiniMax, ByteDance; inglise, mandariini ja eesti keel, API versus kaalud.
9. Suveräänsuse register ja Euroopa hoolduse audit: kuus kihti iga mudeli
kohta, millistel on uus versioon viimase 12 kuu jooksul.
10. Kõne- ja helimudelid: Whisper sugupuu, codecide võrdlus, full-duplex,
eesti keele ASR ja TTS päritolu.
11. Koodimudelite liin: Codex, StarCoder, DeepSeek-Coder, Qwen-Coder,
Copiloti mudelivahetused, SWE-agendid.
12. Unofficial süvitsi: XOR ja adapterite levitamine, abliterationi teadus
ja vastumeetmed, region-lock kaart mudelite kaupa, export control ja Hiina
kohanemine kiipide tasemel. Kirjeldus ja ajalugu, ilma kaalulinkideta.
13. Varjatud mudelid täna: klaviatuurid ja Hiina IME, Gmaili ahel
LSTM-ist Gemini ja Copilotini, otsingu varjatud mudelid teistes riikides,
modereerimise mudelid, soovitussüsteemide otsus atlases.
14. Kaaslaseäppide ja rollimängu register: Replika, Character.AI, Chai,
Pygmalion, SillyTavern; filtrite ajalugu ja kasutajate kolimine.
15. Mängude NPC tootmiskaart: saadetud toode versus demo, mudel, kulu
mängija kohta, kohalik või pilv.
16. Sarnased tehnoloogiad süvitsi: embedding ja reranker eesti keelel,
diffusion jälgimine sõltumatute mõõtmistega, Mamba ja RWKV hübriidid,
JEPA ja world modelid, valgu, DNA ja aegrea mudelite register.
17. Varajane ajalugu süvitsi: DARPA rahastus 1971–2017, n-gram äppides,
Ida-Euroopa ja väikesed keeled, attentioni eelkäijad IBM Modelsist
Bahdanau'ni, närvi-vestlusmudelid 2015–2017, kõnefirmade surmad.
18. Vaikivad laborid ja sisemised mudelid: Anthropic 2021–2022, LaMDA
sisemine kasutus, AlexaTM; BERT perekonna loendus keelti.
19. GPT-3 API majandus ja hinna ajalugu: hinnad, kliendid, Jasper ja
Copilot käive, odavuse ajalugu, API kataloogide turuloendus.
20. Pika konteksti aus mõõtmine, mälu-arhitektuurid, kiiruse riistvara
Groq ja Cerebras, sünteetiliste andmete ahel, self-play kontrollijad.
21. Benchmarkide ajalugu ja saastumine, unustamine ja andmete eemaldamine,
energia ja vesi, riiklikud ja sõjalised keelemudelid tõendatuna.
22. Jaapani väikemudelid, araabia murded, India kõne ja koodivahetus,
Aafrika väikemudelid, Venemaa ja Iisraeli eraldi kaart.
23. Uued huvitava omadusega mudelid viimase 45 minuti uudistest; iga run
kontrollib ka seda ja lisab järjekorda uued leitud teemad.

**Lõppseis:** süntees 1 valmis 2026-12-14. Küsimus ei ole suletud, uurimine
on avatud. Järgmine teema on järjekorra ülemine: 2026 mudelite nimede
kontroll algallikatest.
