# Pakk G — Sarnased tehnoloogiad: mitte ainult LLM

Kirjutatud: 2026-12-14, Muse rapid research tööline, Margus Meigo LLM/keelemudelite atlasele.
Sildid: **Fakt** = avalikult dokumenteeritud; **Tõenäoline** = tugev järeldus mitmest allikast;
**Teooria** = tõlgendus või prognoos, mitte tõestatud. Aastad on release- või paperi-aastad,
kui ei ole öeldud teisiti. Kiirus- ja kvaliteedinumbrid on sageli tootja enda mõõtmised —
need on märgitud nii, mitte sõltumatu tõena.

## Miks see pakk olemas on

**Fakt:** avalik jutt räägib "keelemudelist" peaaegu ainult ühes tähenduses: decoder-only
Transformer, mis ennustab järgmist tokenit ja vestleb. Tegelik maastik on palju laiem.
Sama matemaatiline tuum — järjestus sisse, esitus või järjestus välja, treening ennustamise
või vastandamise (contrastive) kaudu — töötab teksti, pildi, heli, koodi, valgu, DNA,
aegrea ja kasutaja klikkide peal. Mõned neist tehnoloogiatest on vanemad kui LLM,
mõned sündisid LLM-i kõrvaltootena, mõned on otsene vastus LLM-i nõrkustele: aeglane
autoregressiivne genereerimine, kasvav KV-cache, suurus, hind, ainult-tekst piir.

**Teooria (atlase tööreegel):** LLM-i piir ei ole looduseseadus, vaid turunduse ja
harjumuse piir. Kui mudel tokeniseerib midagi ja õpib järjestuse struktuuri, on ta
keelemudeli sugulane, isegi kui "keel" on aminohapped või elektri tarbimine. Seepärast
kaardistab see pakk iga tüübi juures kolm asja: esindajad ja firmad, huvitav omadus,
ning koht, kus piir LLM-iga hägustub. See viimane on kõige olulisem: just piirialadel
sünnivad uued tooted — otsing, mis kasutab embeddingut ja rerankerit enne LLM-i;
telefon, kus SLM vastab ilma serverita; hääl, kus audio tokenid muudavad kõne tekstiks
samas mudelis.

## 1. Embedding mudelid — tekst vektoriks

**Fakt:** embedding mudel ei genereeri teksti, vaid surub teksti üheks arvvektoriks nii,
et sarnase tähendusega tekstid satuvad ruumis lähestikku. Sugupuu: word2vec (Google,
2013, Mikolov jt) andis igale sõnale ühe fikseeritud vektori; GloVe (Stanford, 2014)
faktoriseeris koos-esinemise maatriksi; fastText (Facebook AI, 2016) lisas subword
tükid, nii et ka nägemata sõna sai vektori. BERT (Google, 2018) tegi vektori
kontekstist sõltuvaks, aga tema [CLS] vektor ei olnud sarnasusotsinguks treenitud.
Sentence-BERT (TU Darmstadt, Reimers ja Gurevych, 2019) lahendas selle siamese
võrguga: iga lause kodeeritakse eraldi, võrdlus on odav koosinus. Ilma selleta oleks
10 000 lause paaride võrdlus nõudnud umbes 50 miljonit cross-encoder läbimist.

**Fakt:** 2022–2024 muutus embedding omaette tööstusharuks. Microsoft E5, Pekingi BAAI
BGE ja BGE-M3 (üle 100 keele, 8192 tokenit), Alibaba GTE, Jina AI jina-embeddings,
Cohere embed-v3, OpenAI text-embedding-3-small/large (2024, 1536/3072 dimensiooni).
Huvitav omadus on Matryoshka Representation Learning (2022): vektori esimene osa
(256 dimensiooni) kannab juba põhitähendust, ülejäänu lisab peensust — salvestust saab
kärpida ilma ümbertreenimata. Teine omadus: instruction-tuned embeddingud (E5-instruct,
GTE-Qwen2-7B) võtavad ülesande kirjelduse promptina, st embedding mudel hakkab
käituma nagu LLM. Kolmas: decoder-põhised embeddingud (E5-Mistral-7B, 2023) näitavad,
et vestlusmudeli keha saab ümber õpetada ainult vektorite tootjaks.

**Piir hägustub:** RAG-süsteemis on embedding mudel see, kes otsustab, mida LLM üldse
näeb. Vale embedding = LLM vastab valede dokumentide põhjal, kuigi LLM ise on hea.
**Tõenäoline:** paljud "LLM on rumal" kaebused ettevõtetes on tegelikult embedding
või tükeldamise (chunking) vead. Allikad: https://www.codesota.com/learn/lessons/1-1-text-embeddings
ja https://developerdiaries.me/RAG/embedding-models/

## 2. Encoder-only mudelid — BERT sugupuu, lugejad

**Fakt:** encoder-only mudel loeb kogu sisendi mõlemas suunas korraga ja toodab
arusaamist, mitte uut teksti. BERT (Google, oktoober 2018, 110M/340M parameetrit)
treenis masked language modelinguga: peida sõna, ennusta see mõlema poole kontekstist.
Järglased parandasid igaüks üht viga. RoBERTa (Facebook AI, 2019) näitas, et BERT oli
alatreeritud: rohkem andmeid, pikem treening, next-sentence-prediction ära. ALBERT
(Google, 2019) jagas parameetreid kihtide vahel. DistilBERT (Hugging Face, 2019)
destilleeris 40% väiksema ja 60% kiirema õpilase. ELECTRA (Google/Stanford, 2020)
õppis igast positsioonist, mitte ainult peidetutest, tuvastades asendatud tokeneid.
DeBERTa (Microsoft, 2020) eraldas sisu ja positsiooni attentionis ning ületas
SuperGLUEl inimese taseme. XLM-RoBERTa (Facebook, 2019) treenis 100 keele peal —
selle sugulased on ka eesti keele mudelite (EstBERT jt, TartuNLP liin) tehniline alus,
mida pakk F eraldi vaatab.

**Fakt:** pärast aastaid decoderite varjus tuli encoderite taassünd. ModernBERT
(Answer.AI ja LightOn, detsember 2024) tõi encoderisse LLM-ajastu leiutised: RoPE
positsioonid, vahelduv lokaalne/globaalne attention, FlashAttention, 8192 tokeni
kontekst, treening 2 triljonil tokenil koos koodiga. NeoBERT (2025, 250M) ja
mmBERT (Johns Hopkins, 2025, 3 triljonit tokenit, 1833 keelt) jätkasid sama liini.
Huvitav omadus: encoder on klassifitseerimises, NER-is ja otsingus endiselt odavam ja
kiirem kui LLM-i promptimine — üks läbimine, üks vastus, ei mingit genereerimist.

**Piir hägustub:** Ettin uuring (Johns Hopkins ja LightOn, 2025) treenis sama andmestiku
peal encoder- ja decoder-mudelid 17M–1B skaalas ning leidis, et kumbki hoiab eelist
oma ülesannetel ja ühe teiseks ümberõpetamine töötab halvasti. **Teooria:** "lugeja"
ja "kirjutaja" ei ole üks mudel kahe promptiga, vaid kaks erinevat elundit; tulevane
süsteem kasutab mõlemat, nagu inimene loeb ja kirjutab erinevalt.
Allikad: https://aiwiki.ai/wiki/text_classification_models ja
https://primo.ai/wiki/Bidirectional_Encoder_Representations_from_Transformers_(BERT)

## 3. Väikesed mudelid (SLM) — LLM taskus

**Fakt:** SLM ei ole ametlik klass; tavaliselt mõeldakse alla umbes 10B parameetri
mudelit, mis jookseb telefonis, sülearvutis või ühel tarbija GPU-l. Esindajad:
Microsoft Phi perekond (Phi-1 1.3B 2023; Phi-3-mini 3.8B aprill 2024, treenitud
3.3 triljonil tugevalt filtreeritud ja sünteetilisel tokenil; Phi-4 14B detsember
2024), Google Gemma (2B/7B veebruar 2024; Gemma 3 1B–27B märts 2025, multimodaalne;
Gemma 3 270M august 2025 ühe ülesande peenhäälestuseks), Meta Llama 3.2 1B/3B
(september 2024, destilleeritud ja kärbitud suurematest), Alibaba väikesed Qwenid,
Hugging Face SmolLM2/SmolLM3 (135M–3B, avatud treeningretsept), Mistral Ministral.
Kinnised, aga massiliselt levinud: Apple umbes 3B on-device mudel Apple Intelligence
taga (2024, 2-bit quantization-aware training, ülesandepõhised adapterid) ja Google
Gemini Nano Androidis.

**Fakt:** SLM-ide kvaliteedihüpe ei tulnud arhitektuurist, vaid andmetest: filtreeritud
veeb + suure mudeli tehtud sünteetiline õpikulaadne tekst + destillatsioon. Phi liini
väide on, et väike mudel heade andmetega lööb suure mudeli halva andmestikuga
sihtülesannetel. Huvitav omadus on majanduslik: SLM fine-tune'ituna ühele ülesandele
võib lüüa frontier LLM-i promptituna — Microsofti juhtumiuuringus 95.86% vs GPT-4-turbo
88.22% sisemisel tarneahela tööriistal (tootja enda mõõtmine).

**Piir hägustub:** SLM on LLM igas tehnilises mõttes; piir on ainult suurus ja
kasutuskoht. **Tõenäoline:** enamik tulevasi "AI" päringuid maailmas ei lähe kunagi
suurde mudelisse — need lahendatakse seadmes, sest see on odav, kiire ja privaatne.
Suur mudel jääb kohtunikuks ja õpetajaks. Allikad:
https://aiwiki.ai/wiki/small_language_model ja https://greenai.guide/articles/small-language-models/

## 4. MoE — mixture of experts, hõre hiiglane

**Fakt:** MoE asendab ühe suure feed-forward võrgu paljude "ekspertidega" ja ruuter
saadab iga tokeni ainult mõne eksperdi juurde. Idee on vana: Jacobs, Jordan, Nowlan
ja Hinton 1991. Kaasaegne vorm: Shazeer jt Google Brainis jaanuar 2017, "Outrageously
Large Neural Networks", 137B parameetrit LSTM-i sees, viis kuud enne Transformerit.
GShard (Google, 2020) viis MoE Transformerisse, Switch Transformer (Google, 2021)
lihtsustas top-1 ruutingule ja skaleeris üle triljoni parameetri, GLaM (Google, 2021)
1.2T parameetrit 64 eksperdiga, GPT-3 kvaliteet umbes kolmandiku energiaga.
Avatud maailma tõi selle Mistral Mixtral 8x7B (detsember 2023): 47B kokku, umbes 13B
aktiivne tokeni kohta, top-2 ruuting. DeepSeek viis disaini edasi: palju väikeseid
peeneteralisi eksperte + üks alati aktiivne jagatud ekspert + auxiliary-loss-free
tasakaalustamine; DeepSeek-V3 (detsember 2024) 671B kokku, 37B aktiivne, 256 ruuditavat
eksperti. 2025 sai MoE avatud frontier mudelite vaikimisi valikuks: Qwen3, Llama 4,
Kimi K2 (Moonshot, 1T kokku, 32B aktiivne), OpenAI gpt-oss.

**Huvitav omadus:** MoE lahutab teadmiste mahu arvutuskulust. Mudel võib "teada" palju,
aga iga token maksab vähe. Hind on mälu: kõik eksperdid peavad kuskil elama, isegi kui
neid harva kasutatakse — seepärast on MoE serveris hea ja telefonis halb.

**Piir hägustub:** MoE ei ole eraldi mudelitüüp, vaid LLM-i sisemine korraldus. Aga
atlase jaoks on ta eraldi peatükk, sest ta muudab loendamist: "671B mudel" ja "37B
mudel" on sama mudel kahe erineva mõõduga. **Teooria:** eksperdid ei ole inimlikud
erialad (üks ekspert ei ole "matemaatik"); ruuting õpib jaotuse, mis on inimesele
suures osas loetamatu, kuigi mõnes analüüsis paistavad keele- ja koodieksperdid.
Allikad: https://www.neurals.ca/ai-algorithms/moe/ ja
https://beomyongchoi.github.io/en/blog/evolution-moe/

## 5. SSM, Mamba ja RWKV — RNN-i tagasitulek

**Fakt:** Transformeri attention kasvab konteksti ruuduga ja KV-cache kasvab iga
tokeniga. State space model (SSM) tuleb juhtimisteooriast: varjatud olek areneb ajas
ja iga samm maksab sama palju, mälu on konstantne. S4 (Gu, Goel, Re; Stanford, 2021–2022)
kasutas HiPPO maatriksit pika mälu jaoks ja võitis pikkadel järjestustel, aga keeles
jäi Transformerist maha, sest tema üleminekumaatriksid olid fikseeritud — mudel ei
saanud sisu põhjal otsustada, mida meeles pidada. Mamba (Albert Gu ja Tri Dao,
detsember 2023) tegi parameetrid sisendist sõltuvaks (valikumehhanism, selective scan)
ja treenis riistvarateadliku paralleelskanniga. Autorite mõõtmistel vastas Mamba-3B
kaks korda suurematele Transformeritele ja inference oli umbes 5 korda suurema
läbilaskega. Mamba-2 (mai 2024) näitas matemaatiliselt, et selektiivne SSM ja
maskeeritud lineaarne attention on sama asja kaks kirjutusviisi (SSD duaalsus).

**Fakt:** RWKV (Peng jt, 2023, avatud kogukond) lähenes teiselt poolt: lineaarne
attention, mida saab treenida paralleelselt nagu Transformerit ja jooksutada
rekurrentselt nagu RNN-i, konstantse mäluga tokeni kohta; skaleeriti 14B-ni, omal
ajal suurim tihe RNN. Microsoft RetNet (2023) ja Together Hyena (2023) on sama
perekonna sugulased. Praktiline tulemus ei olnud Transformeri surm, vaid hübriidid:
AI21 Jamba (2024) vaheldab Mamba kihte attention kihtidega suhtes umbes 7:1 ja lisab
MoE; sarnaseid hübriide on teinud Mistral, TII, NVIDIA, IBM, Zyphra ja Tencent.

**Huvitav omadus:** SSM/RWKV olek on fikseeritud suurusega kokkuvõte minevikust —
mudel ei saa tagasi vaadata täpse sõnastuse juurde, nagu attention saab. See on
ühtaegu kiirus ja unustamine. **Teooria:** pika konteksti "mälu" jaguneb kaheks
erinevaks asjaks: täpne meenutamine (attention, otsing) ja kokku surutud arusaamine
(SSM olek). Inimese mälu meenutab rohkem teist; dokumentide töötlus vajab esimest.
Allikad: https://aiwiki.ai/wiki/mamba ja
https://hoshank.vercel.app/books/engine-room/18-beyond-attention/

## 6. Teksti diffusion mudelid — kirjutamine parandamisena

**Fakt:** diffusion keelemudel ei kirjuta vasakult paremale, vaid alustab maskeeritud
või mürarikkast tekstist ja puhastab seda iteratsioonides, paljusid tokeneid korraga.
Liin: D3PM (2021), Diffusion-LM (2022), SEDD ja MDLM (2024), siis skaala. LLaDA
(Renmin ülikool ja Ant Group, veebruar 2025) on 8B masked diffusion mudel, treenitud
nullist 2.3 triljonil tokenil, autorite järgi Llama 3 8B tasemel. Inception Labs
Mercury (2025) oli esimene kommertsskaala diffusion LLM; tootja mõõtmistel umbes
1109 tokenit sekundis ühel H100-l, kuni 10 korda kiirem sarnase kvaliteediga
autoregressiivsest mudelist. Google DeepMind Gemini Diffusion (mai 2025, uurimis-
eelvaade) raporteeris umbes 1479 tokenit sekundis ja koodikvaliteeti Gemini 2.0
Flash-Lite lähedal. ByteDance Seed Diffusion (2025) sihtis koodi, HKU ja Huawei
Noah's Ark Dream 7B (2025) avatud kaaludega. Hiljem: LLaDA-MoE ja LLaDA 2.0
(Ant Group, 2025, umbes 100B MoE), Mercury 2 (2026, tootja väitel esimene
reasoning-võimeline diffusion mudel), Google DiffusionGemma (juuni 2026, avatud
kaalud, 26B MoE 3.8B aktiivsega).

**Huvitav omadus:** diffusion mudel saab parandada juba kirjutatud osa ja täita
suvalises järjekorras — seepärast on ta loomulik koodi ja teksti toimetamiseks,
mitte ainult jätkamiseks. LLaDA puhul märgiti reversal curse ülesannete paremat
lahendamist: kui mudel õpib "A on B", ei pea ta eraldi õppima "B on A", sest suund
ei ole lukustatud. **Tõenäoline:** diffusion ei tapa autoregressiooni, vaid võtab
ära kiirust nõudvad nišid (koodi autocomplete, madala latentsusega agentide sammud),
kus 1000 tokenit sekundis muudab toote olemust.

**Piir hägustub:** Block Diffusion (Cornell, 2025) interpoleerib kahe maailma vahel:
plokkide kaupa autoregressiivne, ploki sees diffusion. Piir ei ole sein, vaid nupp.
Allikad: https://aiwiki.ai/wiki/diffusion_language_models ja
https://github.com/ai4s-research/awesome-diffusion-llm

## 7. JEPA ja world models — ennusta tähendust, mitte piksleid

**Fakt:** JEPA (Joint-Embedding Predictive Architecture) on Yann LeCuni programm
(Meta FAIR; positsioonipaber 2022): ära ennusta toorandmeid (piksleid, tokeneid),
ennusta teise encoderi abstraktset esitust. I-JEPA (Meta, 2023) peidab pildiblokke
ja ennustab nende esitusi nähtavast kontekstist, ilma käsitsi augmentatsioonideta;
ViT-Huge treeniti ImageNetil alla 72 tunniga 16 A100 peal. V-JEPA (Meta, veebruar
2024) viis sama video peale: üle 2 miljoni sildistamata video, ei teksti ega
pikselrekonstruktsiooni. V-JEPA 2 (juuni 2025, 1.2B) treeniti üle miljoni tunni
interneti video peal ja V-JEPA 2-AC kohandati alla 62 tunni robotivideoga
planeerimiseks: robot kujutab kandidaat-tegevuste tulemust esitusruumis ja valib
tegevuse, mille ennustus on eesmärgipildile lähim; laboritestides 65–80% edu
pick-and-place ülesannetel, planeerimine umbes 16 sekundit tegevuse kohta ühel
GPU-l (Meta enda raport). LeCun lahkus Metast 2025. aasta lõpus ja asutas AMI Labs
world modelite ehitamiseks.

**Huvitav omadus:** JEPA on teadlikult anti-LLM: LeCuni väide on, et järgmise tokeni
ennustamine ei anna füüsikalist maailmamudelit ega planeerimist. JEPA mudelil ei ole
sõnavara ega lauseid; tal on olekuruum. **Teooria:** kui see liin õnnestub, jaguneb
"AI" kaheks sugupuuks — keeleline (LLM) ja maailmaline (world model) — ning agendi
aju on nende liit, mitte üks neist. Kui ei õnnestu, jääb JEPA tugevaks
enesekontrollitud visiooni meetodiks.

**Piir hägustub:** VL-JEPA ja keele-JEPA katsed (2025–2026) toovad teksti samasse
esitusruumi; samal ajal õpivad video genereerimise mudelid (Sora liin) maailma
pikslite kaudu. Kaks teed sama eesmärgi poole. Allikad:
https://cloudparts.dev/concepts/jepa/ ja
https://www.optim.vc/catching-up-on-yann-lecun-jepa-world-models-ami-labs-and-the-war-against-llms/

## 8. Kõne- ja helimudelid — heli tokeniteks

**Fakt:** kõnetuvastuse (ASR) murdepunkt oli Whisper (OpenAI, september 2022):
encoder-decoder Transformer, treenitud 680 000 tunni nõrgalt sildistatud veebiaudio
peal, 96+ keelt, transkriptsioon ja tõlge inglise keelde ühes mudelis, avatud kaalud
esimesest päevast, suurused 39M–1.55B. Whisper ei loe lainekuju, vaid log-mel
spektrogrammi — heli kui pilti. Enne seda: wav2vec 2.0 (Facebook, 2020) ja HuBERT
(Meta, 2021) õppisid sildistamata audiost esitusi; Conformer (Google, 2020) jäi
paljudesse tootmissüsteemidesse.

**Fakt:** genereerimise poolel muutis kõik neural audio codec. SoundStream (Google,
2021) ja EnCodec (Meta, 2022) suruvad heli vähesteks diskreetseteks tokeniteks
(residual vector quantization). Kui heli on tokenid, saab heli keelemudeliga
genereerida: AudioLM (Google, 2022), VALL-E (Microsoft, jaanuar 2023; 60 000 tundi
LibriLight, 3 sekundi näidisest zero-shot häälekloonimine koos emotsiooni ja ruumi
akustikaga), MusicGen (Meta, juuni 2023; tekstist muusika EnCodec tokenite
ennustamisena), Moshi (Kyutai, 2024; full-duplex, kuulab ja räägib korraga, Mimi
codec 12.5 Hz). TTS vana liin — WaveNet (DeepMind, 2016, toorlainekuju
autoregressioon), Tacotron 2 (Google, 2017), FastSpeech — asendus codec-LM ja
flow-matching mudelitega (F5-TTS 2024). Kommertslikult: ElevenLabs, Suno, Udio.

**Huvitav omadus:** codec on heli tokenizer; tema valik määrab, mida mudel üldse
öelda saab, nagu teksti tokenizer määrab sõnavara. **Piir hägustub:** GPT-4o liini
mudelid (OpenAI, mai 2024) treenivad teksti, pilti ja heli ühes võrgus, nii et
ASR + LLM + TTS kaskaad kaob. Kõne ei ole enam LLM-i sisend-väljund seade, vaid
tema emakeel koos tekstiga. Allikad: https://aiwiki.ai/wiki/audio_models ja
https://www.llms.blog/posts/what-are-audio-tokens-how-language-models-learned-to-hear-and-talk

## 9. Vision-language mudelid (VLM) — silmad LLM-ile

**Fakt:** VLM sugupuu algab pildikirjeldusest (CNN + RNN, 2015) ja murdub CLIPiga
(OpenAI, 2021): pildi- ja tekstoencoder treenitud kontrastivselt 400 miljoni
pilt-tekst paari peal ühisesse embedding ruumi; zero-shot klassifitseerimine
promptiga. Sugulased: ALIGN (Google, 2021, 1B mürarikkast paari), SigLIP (Google,
2023, sigmoid kadu). Generatiivne VLM sündis 2022–2023 retseptiga: külmutatud
CLIP/SigLIP encoder + väike connector + valmis LLM. Flamingo (DeepMind, 2022)
kasutas cross-attentionit, BLIP-2 (Salesforce, 2023) Q-Formerit, LLaVA (2023)
ainult lineaarset projektsiooni ja GPT-4 tehtud instruction andmeid — lihtsus
võitis ja sai avatud maailma vaikimisi retseptiks. Qwen-VL liin (Alibaba, 2023–2025)
lisais dünaamilise resolutsiooni, grounding'u ja teksti lugemise pildilt ning on
tugevaim avatud VLM perekond. GPT-4V (OpenAI, 2023) tõi VLM kommertstootesse;
Gemini ja Claude vision ning Llama vision järgnesid.

**Huvitav omadus:** connector on väike (1M–200M parameetrit), aga otsustab, kui palju
visuaalset detaili LLM üldse näeb; pilt muutub 256–1024 visuaalseks tokeniks ja
võistleb kontekstiruumis tekstiga. **Piir hägustub:** "natiivsed" multimodaalsed
mudelid treenivad kõik modaalsused koos algusest peale, nii et VLM ja LLM ei ole
enam kaks mudelit, vaid üks mudel kahe sisendiga. **Tõenäoline:** eraldi VLM
kategooria kaob atlases aja jooksul ja jääb ainult omadusena mudelikaardil:
millised modaalsused sees, millised väljas. Allikad:
https://en.wikipedia.org/wiki/Vision_Language_Models_(VLM) ja
https://www.paperpeel.com/articles/top-papers-vision-language-models

## 10. Koodimudelid — esimene erialane LLM

**Fakt:** kood oli esimene domeen, kus keelemudel muutus igapäevaseks tööriistaks.
CodeBERT ja GraphCodeBERT (Microsoft, 2020) olid encoderid koodi mõistmiseks.
Codex (OpenAI, 2021) fine-tune'is GPT liini GitHubi koodil ja sai GitHub Copiloti
mootoriks; tema paper tõi HumanEval testi ja pass@k mõõdiku, mida kogu väli siiani
kasutab. AlphaCode (DeepMind, 2022) näitas valimi- ja filtreerimisskaala
võistlusprogrammeerimises. Avatud liin: CodeT5 (Salesforce, 2021), CodeGen
(Salesforce, 2022, kuni 16B), StarCoder (BigCode konsortsium — Hugging Face ja
ServiceNow, 2023; 15.5B, The Stack, fill-in-the-middle, hoolikas andmehaldus
opt-out ja litsentsifiltritega), Code Llama (Meta, 2023; Llama 2 jätkutreening
koodil, kontekst kuni 100k), DeepSeek-Coder (2024; nullist 2 triljonil tokenil,
repo-taseme järjestus sõltuvuste järjekorras), Qwen2.5-Coder (Alibaba, 2024; kuus
suurust, üle 5 triljoni tokeni, sünteetilised andmed). 2025–2026 nihkus fookus
RL-treeningule ja SWE-agentidele ning diffusion koodimudelitele.

**Huvitav omadus:** koodimudelite erinevus ei ole arhitektuuris (peaaegu kõigil sama
decoder Transformer), vaid andmetes: deduplikatsioon, saastatuse eemaldamine testidest,
repo-kontekst, fill-in-the-middle eesmärk. Kood on ka ainus "keel", kus vastust saab
automaatselt kontrollida — kompilaator ja testid on odav tõe oraakel. Seepärast
arenes reasoning ja agentne töö esimesena koodis.

**Piir hägustub:** üldine frontier LLM on tänapäeval ka parim koodimudel paljudel
ülesannetel; eraldi koodimudel elab seal, kus vaja on odavat, kiiret, lokaalset
autocomplete'i (väikesed Qwen-Coder ja StarCoder2 variandid editoris). **Teooria:**
koodimudelite ajalugu on eelvaade igale erialale — esmalt üldmudel, siis spetsialist,
siis üldmudel neelab spetsialisti, spetsialist jääb servale kiiruse pärast.
Allikad: https://www.paperpeel.com/articles/top-papers-code-generation-llms ja
https://mbrenndoerfer.com/writing/code-llm-training-fill-in-middle-tokenization-objectives/the-historical-arc-of-code-models

## 11. Valgu- ja DNA-"keelemudelid" — bioloogia kui tekst

**Fakt:** valgu järjestus on 20 aminohappe tähestik, DNA 4 tähe tähestik — mõlemad on
sõna otseses mõttes järjestused, mille peal keelemudeli retsept töötab. ESM liin
(Meta FAIR): ESM-2 (2022–2023, 8M–15B) on masked protein language model, treenitud
UniRef valkudel; tema esitustest loetakse välja struktuur ilma joondamiseta
(ESMFold). ESM3 (EvolutionaryScale, Meta spinout, 2024; kuni 98B) on multimodaalne:
järjestus, struktuur ja funktsioon ühtsete tokenitena, suudab genereerida uusi
funktsionaalseid valke prompti järgi. DNA poolel: DNABERT (2021), Nucleotide
Transformer (InstaDeep, NVIDIA, TUM; 2023), HyenaDNA (Stanford Hazy Research, 2023;
konvolutsiooniline, väga pikk kontekst), Evo (Arc Institute, 2024; 7B, StripedHyena,
131k nukleotiidi kontekst, bakterite ja arheede genoomid) ja Evo 2 (Arc Institute ja
NVIDIA, 2025; kuni 40B, 8.8–9.3 triljonit nukleotiidi, kontekst kuni 1 miljon
aluspaari, kõik eludomeenid, avatud kaalud). Raku tasemel: Geneformer (2023) ja
scGPT käsitlevad geene tokenitena.

**Huvitav omadus:** Evo 2 kontekst (1M aluspaari) on pikem kui enamikul teksti
LLM-idel ja tema "sõnavara" on 4 tähte — mudel peab kogu struktuuri ise avastama.
ESM-2 puhul ilmneb struktuur järjestusest ilma, et keegi oleks seda õpetanud:
**Fakt** mõõtmise tasemel, **Teooria** tõlgenduse tasemel, kas see on "arusaamine".

**Piir hägustub:** need on keelemudelid ilma keeleta — sama treening (maskeeritud või
järgmise tokeni ennustus), sama Transformer või hübriid, teine tähestik. Atlase jaoks
on see tõestus, et meetod on üldine järjestuse õppimine, mitte keele maagia.
Allikad: https://generativeailab.org/l/life-sciences/what-are-biological-foundation-models-and-why-do-they-matter/1267/
ja https://bioinformatics.science/ai

## 12. Aegrea ja soovitussüsteemide transformerid

**Fakt:** aegrea foundation mudelid teevad prognoosimise zero-shot: treeni kord
miljonitel jadadel, prognoosi nägemata jada ilma ümberõppeta. TimeGPT (Nixtla, 2023,
kinnine API) oli esimene toode; siis avatud laine: TimesFM (Google, 2023–2024;
decoder-only, 200M, 100B punkti korpus, patch-tokenid), Chronos (Amazon, 2024;
väärtused bin'itakse 4096 tokeni sõnavaraks ja T5 ennustab järgmist bin'i — sõna
otseses mõttes keelemudel numbrite peal), Moirai (Salesforce, 2024; any-variate
encoder, suvaline muutujate arv), Lag-Llama (2024, Llama arhitektuur lag-feature'itega),
Moment ja Timer. Teised põlvkonnad (Chronos-Bolt ja Chronos-2 2024–2025, TimesFM 2.5,
Moirai 2.0) liikusid patchide, kvantiilide ja kovariaatide suunas ning muutusid
väiksemaks: Moirai 2.0 small on 11.4M parameetrit.

**Fakt:** soovitussüsteemid on Transformeri teine suur varjatud kodu. DLRM (Facebook,
2019) ja selle järglased töötavad iga päev miljardite soovituste peal; järjestus-
mudelid (BERT4Rec 2019, SASRec, HSTU Meta 2024) käsitlevad kasutaja ajalugu
järjestusena nagu lauset ja ennustavad järgmist eset nagu järgmist tokenit.
**Tõenäoline:** soovitussüsteemide arvutusmaht maailmas on LLM-ide omast suurem,
aga nähtamatu, sest toode on "sööt", mitte vestlus.

**Piir hägustub:** Chronos on keelemudel, mille keel on arvud; soovitaja on
keelemudel, mille keel on kasutaja teod. Mõlemad näitavad, et "järgmise tokeni
ennustus" on üldine järjestuse mudel, mitte teksti omadus. Allikad:
https://www.codesota.com/guides/time-series-forecasting ja
https://pythonparatrading.com/en/python-trading-course/level-5/chronos-timesfm-moirai-kronos-families/

## 13. Otsingu rerankerid ja klassifikaatorid — vaiksed otsustajad

**Fakt:** kaasaegne otsing ja RAG on kaheastmeline. Esimene aste (BM25, embedding
bi-encoder) toob miljonitest dokumentidest odavalt top 50–200. Teine aste, reranker,
loeb päringu ja iga kandidaadi koos cross-encoderiga (tavaliselt BERT/MiniLM/DeBERTa
suurune Transformer) ja järjestab uuesti. Nogueira ja Cho (2019) näitasid BERT
rerankeriga MS MARCO edetabelis umbes 27% suhtelist MRR@10 paranemist. ColBERT
(Khattab ja Zaharia, Stanford, 2020) on vahepealne: üks vektor iga dokumendi tokeni
kohta, late interaction MaxSim — täpsem kui bi-encoder, odavam kui cross-encoder,
aga indeks on kümneid kordi suurem. Avatud rerankerid: cross-encoder/ms-marco-MiniLM,
BAAI bge-reranker-v2-m3; API-d: Cohere Rerank, Voyage, Jina, Mixedbread. RankGPT
(2023) näitas, et LLM ise saab rerankida nimekirja välja kirjutades, ja destilleeris
selle väikeseks mudeliks. Anthropicu Contextual Retrieval katsed: parem retrieval
vähendas top-20 ebaõnnestumist 49%, rerankeriga koos 67% (tootja raport).

**Fakt:** klassifikaatorid on sama perekonna igapäevatöö: spam, toksilisus, sisu
modereerimine, pileti marsruutimine, keele tuvastus — enamasti fine-tune'itud
encoderid, sest üks läbimine ja üks silt on odav ja mõõdetav. LLM promptimine võtab
üle zero-shot ja keerulised juhtumid, aga massis jääb encoder.

**Piir hägustub:** reranker otsustab, mida LLM loeb; klassifikaator otsustab, kas
LLM üldse kutsutakse. **Teooria:** tegelik "AI süsteem" on ahel väikestest mudelitest
suure ümber ja atlase register peaks iga toote puhul küsima kogu ahelat, mitte ainult
kõige suuremat mudelit. Allikad: https://aiwiki.ai/wiki/reranker ja
https://www.ultralytics.com/glossary/reranker

## 14. Tokeniseerijad — omaette tehnoloogia, mitte eeltöötlus

**Fakt:** tokenizer otsustab, kuidas tekst tükkideks lõigatakse, enne kui mudel midagi
näeb — ja see otsus on külmutatud mudeli sisse kogu eluks. Põhiperekonnad: BPE
(byte-pair encoding; Gage 1994 andmekompressioonina, Sennrich jt 2015–2016 masintõlkesse;
byte-level BPE GPT-2-st alates, 256 baidi baas, tundmatut tokenit ei ole), WordPiece
(Schuster ja Nakajima, Google, 2012; BERT perekond), SentencePiece (Kudo ja Richardson,
Google, 2018; töötleb toorteksti ilma keelespetsiifiliste reegliteta, BPE või Unigram
algoritm; T5, Llama 1/2, mBART), tiktoken (OpenAI, 2022; Rustis kirjutatud kiire
byte-level BPE encoder, cl100k_base GPT-3.5/4 jaoks umbes 100k sõnavara, o200k_base
GPT-4o jaoks umbes 200k). Sõnavara suurus kasvas 50k (GPT-2) pealt 128k (Llama 3) ja
256k (Gemma) peale — suurem sõnavara surub teksti lühemaks, eriti koodi ja haruldaste
keelte jaoks, aga embedding maatriks kasvab.

**Huvitav omadus:** tokenizer on keelepoliitika. Inglise keele peal treenitud BPE
lõikab eesti keele sõnad paljudeks tükkideks: sama tekst maksab rohkem tokeneid,
mahub vähem konteksti ja mudel näeb sõna struktuuri halvemini. **Fakt:** see on
mõõdetav iga mudeli puhul eraldi ja atlase mudelikaardil peaks olema väli "eesti
keele tokenite hind võrreldes inglise keelega". Byte-level ja tokenizer-vabad
mudelid (MambaByte, ByT5 liin) püüavad tükeldamisest üldse lahti saada, makstes
pikema järjestusega.

**Piir hägustub:** audio codec, pildi patch'id, DNA üksikud alused, aegrea patch'id —
kõik on tokenizerid. Küsimus "mis on token" on iga modaalsuse esimene disainivalik
ja sageli tähtsam kui arhitektuur. Allikad:
https://neelmishra.github.io/blog/mlops/llm-fundamentals/tokenization.html ja
https://systeminternals.dev/llm/tokenization/

## 15. Kvantiseerimine ja inference mootorid — mudeli elu pärast release'i

**Fakt:** mudel ei ela paperis, vaid inference mootoris. llama.cpp (Georgi Gerganov,
10. märts 2023, kümme päeva pärast LLaMA kaalude leket) näitas, et 7B mudel jookseb
4-bit kvantiseerituna MacBookil ilma GPU ja Pythonita, puhtas C/C++-s GGML teegi peal.
GGUF formaat (august 2023) pakkis kaalud, tokenizeri ja metaandmed ühte faili ja sai
lokaalse LLM-i de facto standardiks; Ollama, LM Studio, GPT4All ja KoboldCpp jooksevad
selle peal. Kvantiseerimise liin: Q8_0, Q4_0, k-quantid (Q4_K_M on tavaline
maguspunkt), i-quantid importance matrixiga 2–3 bitini. Serveri poolel: vLLM
(UC Berkeley, 2023; PagedAttention, KV-cache lehekülgedena nagu virtuaalmälu) ja
SGLang optimeerivad paljude kasutajate läbilaset; TensorRT-LLM (NVIDIA) ja
FlashAttention (Dao jt, 2022) on kerneli taseme alus. Speculative decoding kasutab
väikest mudelit mustandina ja suurt kontrollijana.

**Huvitav omadus:** kvantiseerimine muudab mudelit ennast: 4-bit versioon ei ole sama
mudel väiksemana, vaid lähedane sugulane oma vigadega, eriti haruldastes keeltes ja
matemaatikas. **Tõenäoline:** enamik inimesi, kes "jooksutavad Llamat kodus",
jooksutavad tegelikult kvantiseeritud varianti, mille kvaliteeti originaali
benchmarkid ei kirjelda täpselt. Atlase register peaks seepärast loendama ka
kvantiseeritud release'id ja mootori toe: mudel, mida ükski mootor ei toeta, on
praktiliselt surnud, ükskõik kui hea paper.

**Piir hägustub:** mootor ja mudel sulavad kokku — MoE ruuting, Mamba olek, diffusion
sammud nõuavad igaüks oma inference loogikat. "Mudel" tootes on alati mudel + tokenizer
+ kvantiseerimine + mootor + promptivorming. Allikad:
https://sepahsalar.org/research/llama-cpp/ ja https://buildwithaitoday.com/wiki/llama-cpp

## Kokkuvõte: üks tuum, palju kehasid

**Fakt:** kõiki neid tüüpe ühendab kolm valikut: mis on token, mis on ennustamise
eesmärk ja mis on järjestuse segaja (attention, SSM olek, konvolutsioon, diffusion
samm). Embedding kaotab genereerimise ja võidab otsingu. Encoder kaotab kirjutamise
ja võidab lugemise kiiruse. SLM kaotab teadmiste laiuse ja võidab koha seadmes. MoE
kaotab mälu ja võidab arvutuse. Mamba/RWKV kaotab täpse meenutamise ja võidab
konstantse mälu. Diffusion kaotab lihtsa järjestuse ja võidab paralleelsuse ja
parandamise. JEPA kaotab keele ja sihib maailma. Audio ja VLM lisavad modaalsusi
tokenite kaudu. Kood, valk, DNA, aegrida ja soovitused näitavad, et tähestik võib
olla ükskõik mis. Reranker ja klassifikaator on ahela vaiksed lülid. Tokenizer ja
inference mootor otsustavad, kas mudel üldse elab päris maailmas.

**Teooria:** järgmine suur nihe ei pruugi olla suurem LLM, vaid nende osade uus
kombinatsioon: SLM seadmes + embedding ja reranker mälus + diffusion mustand +
LLM kohtunik + world model planeerija. Atlas peaks seepärast iga uue mudeli puhul
küsima mitte ainult "kui suur ja kui tark", vaid "milline keha, milline token,
milline koht ahelas".

## 5 kuuma leidu

1. **Fakt:** diffusion tekst jõudis 2025–2026 kommertsskaalani (Mercury, Gemini
Diffusion, LLaDA 8B nullist, LLaDA 2.0 umbes 100B MoE, DiffusionGemma avatud
kaaludega) kiirusega üle 1000 tokeni sekundis tootjate mõõtmistel. **Miks oluline:**
autoregressioon ei ole enam ainus viis teksti genereerida; kiirus muudab agentide
ja autocomplete'i majandust. Allikas: https://aiwiki.ai/wiki/diffusion_language_models
2. **Fakt:** encoderid tulid tagasi — ModernBERT (2024, 8192 konteksti, 2T tokenit),
NeoBERT ja mmBERT (1833 keelt) näitavad, et lugemismudelid ei surnud, vaid ootasid
LLM-ajastu tehnikaid. **Miks oluline:** otsing, klassifitseerimine ja eesti keele
mudelid elavad encoderite peal. Allikas: https://aiwiki.ai/wiki/text_classification_models
3. **Fakt:** MoE muutus 18 kuuga kurioosumist vaikimisi valikuks (Mixtral 2023,
DeepSeek-V3 671B/37B 2024, Qwen3/Llama 4/Kimi K2/gpt-oss 2025). **Miks oluline:**
mudeli suurusest rääkimine ilma aktiivsete parameetriteta on nüüd eksitav.
Allikas: https://www.neurals.ca/ai-algorithms/moe/
4. **Fakt:** bioloogia "keelemudelid" on frontier skaalas: ESM3 98B (EvolutionaryScale)
ja Evo 2 40B 1M aluspaari kontekstiga (Arc Institute) genereerivad valke ja DNA-d
nagu teksti. **Miks oluline:** keelemudeli meetod on üldine järjestuse õppimine;
tähestik ei pea olema inimkeel. Allikas: https://bioinformatics.science/ai
5. **Tõenäoline:** tegelik toode on ahel, mitte üks mudel — embedding + reranker
otsustavad, mida LLM näeb (Anthropicu katsetes 49–67% vähem retrieval ebaõnnestumisi),
SLM vastab seadmes, klassifikaator väravdab. **Miks oluline:** atlase register peab
kaardistama ahelaid ja vaikseid mudeleid, mitte ainult vestlusmudeleid.
Allikas: https://aiwiki.ai/wiki/reranker

## Järjekorra soovitused (45 minuti tsüklile)

1. Embedding mudelite süvakaart: MTEB edetabeli ajalugu, eesti keele embeddingud
(TartuNLP, multilingual E5/BGE-M3 eesti keelel), Matryoshka ja binary quantization.
2. Diffusion teksti jälgimine: Mercury ja LLaDA uued versioonid, sõltumatud
kiirusemõõtmised vs tootja väited, koodi-diffusion eraldi.
3. Mamba/RWKV hübriidide register: Jamba, Falcon Mamba, Zamba, Griffin — kes
tegelikult tootes kasutab ja kus SSM kaotab (täpne meenutamine testid).
4. Audio tokenite kaart: codecide võrdlus (EnCodec, DAC, Mimi, SoundStream),
full-duplex mudelid, eesti keele ASR/TTS mudelid ja nende päritolu.
5. Tokenizeri poliitika: eesti keele tokenite hind mudelite kaupa mõõdetuna,
tokenizer-vabad mudelid (ByT5, MambaByte, MegaByte) ja nende seis.
6. Inference mootorite ja kvantiseerimise kaart: vLLM vs SGLang vs llama.cpp,
1-bit mudelid (BitNet), kvantiseerimise kvaliteedikadu eesti keelel.
7. JEPA/world model jälgimine: AMI Labs, V-JEPA järglased, video world modelid
(Genie liin) ja nende kokkupuude LLM agentidega.
8. Aegrea ja soovitussüsteemide varjatud hiiglased: HSTU ja Meta/Google/TikTok
järjestusmudelid, Chronos/TimesFM uued versioonid.
9. Valgu/DNA mudelite register koos litsentside ja juurdepääsuga, ESM ja Evo
järglased, ühe raku mudelid (Geneformer, scGPT).
10. Rerankerite ja klassifikaatorite kaart RAG ahelas: ColBERT uued versioonid,
LLM rerankerid, eesti keele rerankerite olemasolu või puudumine.
