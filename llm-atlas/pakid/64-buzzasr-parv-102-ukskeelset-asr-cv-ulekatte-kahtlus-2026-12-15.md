# Pakk 64 — BuzzASR parv: 102 ükskeelset ASR mudelit ja Common Voice ülekatte kahtlus

Kuupäev: 2026-12-15 19:57 EET. Järjekorra teema 43 (pakist 19):
BuzzASR parv, treeningu/testi ülekatte kontroll eesti CV25 WER 0,52
juures, Goldfish teksti roll.
Uudiste kontroll samas runis: ProteinMoE 16B (Nature Methods
15.12.2026) ja Gradium Phonon tiny TTS järjekorda teemadeks 203-204.

## Lühivastus

**Fakt:** BuzzASR on 102 ükskeelset kõnetuvastajat, igaüks
Whisper-large-v3 (1,55B) fine-tune ühele FLEURS keelele.
LeMN Lab, UC San Diego koos EleutherAI-ga; paber arXiv:2609.09554,
Findings of EMNLP 2026. Kaks retsepti: SFT (lihtne fine-tune,
Whisperi tokeniser jääb) ja FFT (uus ükskeelne tokeniser +
tekstiga multitask fine-tune + kõne fine-tune). Iga keele jaoks
valitakse parem valideerimiskomplektil. Tootja kokkuvõte:
Whisperist parem 77/102 keeles paberi kombineeritud mõõduga
(CER keskmiselt üle 2,8 korda madalam), HF org-kaardi teise
loendusega 89/102 FLEURS-is üksi. Kaks arvu, kaks meetodit —
mõlemad kirjas, kumbki ei asenda teist. Avatud süsteemide seas
parim CER 27/102 keeles kombineeritud FLEURS + Common Voice
testil, tootja võrdluses Whisperi, Omnilingual 1B/7B, MMS-i,
Qwen3-ASR-i ja Cohere Transcribe'i vastu.

**Fakt:** Eesti kaart (BuzzASR/estonian, FFT retsept, MIT):
FLEURS CER 3,27 / WER 13,87 (Whisper zero-shot CER 3,41);
Common Voice 25 CER 0,22 / WER 0,52 (Whisper CER 7,46);
kombineeritud CER 1,4 / WER 5,55. FLEURS-i paranemine on
väike (3,41 pealt 3,27 peale, umbes 4 protsenti), Common Voice
paranemine on 34-kordne CER-is. Sama mudel, sama keel, kaks
testi — erinevus on testis, mitte mudelis.

**Tõenäoline, tugev:** CV25 number 0,52 ei mõõda üldist eesti
kõnetuvastust. Mustri kontroll teistel kaartidel näitab sama
kuju: zulu CV CER/WER 0,0/0,0, amhari 0,02/0,08, islandi
0,15/0,32, eesti 0,22/0,52, slovaki 0,37/1,44, bulgaaria
0,36/1,44, pandžabi 0,39/1,49 — aga inglise 6,94/14,72 ja
portugali 4,31/11,58, mõlemad Whisperi zero-shot CER-ist
halvemad või samal tasemel. Väikese korpusega keeled on
nulli lähedal, suure korpusega keeled normaalsed. Paber ütleb,
et treeningandmed piiratakse 100 tunniga. Eesti Common Voice
valideeritud osa on umbes 62 tundi (70 salvestatud, 1127
kõnelejat; Mozilla statistika vahendatud loendus 09.12.2026) —
alla 100 tunni piiri. Kui treening võeti valideeritud ämbrist
(validated.tsv), mitte ametlikust train jaotusest, mahub kogu
valideeritud osa koos testiga piirangu sisse ja testiklipid on
treeningus nähtud. Inglise valideeritud osa on tuhandeid
tunde, 100 tunni valim puutub testiklippe harva — skoor jääb
normaalseks. See üks mehhanism seletab kogu mustri korraga.

**Teooria, alternatiivid:** (1) Ametlik CV jaotus on kõneleja-
ja lausepõhiselt lahus (üks kõneleja ja üks lause ühes
jaotuses), seega puhas train jaotus ei anna lause- ega
kõnelejaülekatet. (2) Goldfish teksti roll: FFT teksti-
multitask ja tokeniser treenitakse ükskeelsel tekstil
(Goldfish korpus). Eesti Goldfish täiskomplekt on 61 MB
teksti; CV laused pärinevad osaliselt Vikipeediast ja
Goldfish tekst võib sisaldada testilauseid tekstina. See
annab keelemudeli eelise, aga üksi ei seleta 34-kordset CER
langust ega zulu 0,0 skoor. (3) Domeenikohandus: CV on
loetud kõne samast lausevarust ja samadest salvestus-
tingimustest; see seletab osa, mitte nullilähedust.
Koodi, mis näitaks täpset jaotuse valikut, selles runis
avalikust allikast ei leitud — projekti leht ütleb ainult
"held-out FLEURS and CommonVoice test sets". Seega silt jääb
Tõenäoline, mitte Fakt, kuni kood või sõltumatu jooks
otsustab. Dokumenteeritud vaikimine jaotuse kohta on ise
negatiivne tõend: kaart nimetab andmestiku ja piiri, aga
mitte jaotust.

## 1. Mudeli kaart

| Väli | BuzzASR/estonian |
|---|---|
| Firma/labor, riik | LeMN Lab, UC San Diego + EleutherAI, USA |
| Release | 2026-09 (arXiv 09.09.2026, v2 04.10.2026), EMNLP 2026 Findings |
| Tüüp | ükskeelne ASR, Whisper-large-v3 fine-tune |
| Parameetrid | 1,55B, sama mis Whisper-large-v3 |
| Juurdepääs/litsents | avatud kaalud HF-il, MIT kaardil |
| Retsept | FFT: ükskeelne tokeniser + teksti-multitask + kõne |
| Treening | FLEURS + Common Voice 25.0, piir 100 h; tekst Goldfish korpusest |
| Äpid/kasutused | kogukonna GGUF/MLX/Core ML/whisper.cpp versioonid; 39 000+ allalaadimist parve peale org-kaardi loendusega |
| Huvitav omadus | üks spetsialist keele kohta, tokeniser 2,38 pealt 5,04 märki/tokeni mediaanina parve peal, umbes 1,6 korda kiirem dekodeerimine |
| Staatus | elus; CV skoor kahtluse all, FLEURS skoor usutav |
| Silt | Fakt kaardi kohta; Tõenäoline ülekatte kohta |

Parve loendus meetodiga: 102 mudelit = 102 FLEURS keelt, üks
mudel keele kohta, valitud kahe retsepti hulgast. See ei ole
204 mudelit, kuigi treeniti mõlemad retseptid; avaldatud on
valitu. 25 keelel Common Voice puudub, neil on ainult FLEURS
number — ja kaartidel paistab see -100,0 kohatäitena (wolof,
maori, khmer, kannada jt), mis on andmevormi artefakt, mitte
skoor. Registrisse peab -100 minema tühja väljana, mitte
arvuna.

## 2. Tokeniseri ja Goldfish teksti roll

**Fakt:** FFT vahetab Whisperi mitmekeelse BPE ükskeelse vastu.
Parve mediaan: 2,38 märki tokeni kohta Whisperil, 5,04
BuzzASR tokeniseritel, mediaankasv 2,18 korda, keskmine
kompressioonikasv 3,3 korda, kuni 21,7 korda. Dekodeerimine
kiireneb kirjasüsteemiti: ladina 1,59x, kirillitsa 1,75x,
araabia 1,98x, muud 3,51x (mediaan keelte peal, kombineeritud
test). Eesti keel on ladina kirjas ja Whisperi tokeniser oli
talle juba talutav — FLEURS-i väike paranemine sobib sellega:
tokeniser ei olnud eesti keele pudelikael, kõneandmed olid.

**Fakt:** Goldfish on omaette parv: 1154 ükskeelset
GPT-2 stiilis keelemudelit 350 keelele, suurim 125M
parameetrit, andmevahemikud 5 MB kuni 1 GB ja täiskomplekt
(350 + 288 + 166 + 83 + 267 = 1154 mudelit loendusmeetodina).
215 keelel oli see esimene avalik ükskeelne keelemudel.
Eesti täiskomplekt ekk_latn_full: 124 770 816 parameetrit,
61,02 MB toorteksti, sõnavara 50 000, kontekst 512 tokenit.
BuzzASR kasutab Goldfish korpuse teksti, mitte Goldfish
mudeli kaale: tokeniser treenitakse tekstil ja FFT
tekstietapp õpetab dekodeerijale keelt ilma helita.

**Teooria:** Kaks parve koos on üks idee kahes kihis: väike
ükskeelne mudel või kohandus võidab suure mitmekeelse seal,
kus mitmekeelne jaotab mahu õhukeselt. Goldfish 125M võidab
perplexity-s XGLM 4,5B, BLOOM 7,1B ja MaLA-500 10B ühiste
keelte peal tootja mõõtmisel; BuzzASR 1,55B võidab
Omnilingual 7B 42/102 keeles CER-is. Eesti keelele on see
sama õppetund mis EstLLM kohandusel pakis 12: kohandus
võidab mitmekeelsuse üksi, aga ainult siis, kui mõõtmine on
aus.

## 3. Ülekatte kontroll: mida saaks otsustada

Kolm kontrolli, odavamast kallimani:

1. **Koodi lugemine.** Kui treeningkood laeb CV valideeritud
   ämbri ja lõikab 100 tundi, on ülekatte fakt. Kui laeb
   ametliku train jaotuse, langeb peamine teooria ära ja
   jääb Goldfish teksti + domeeni seletus. Selles runis
   koodi avalikust kohast ei leitud; projekti leht ja paber
   ütlevad "test splits" ja "held-out", jaotuse valikut
   nimetamata.
2. **Sõltumatu eesti jooks.** BuzzASR/estonian pakis 63
   protokolli plokkidele A-F: jutusaated, spontaanne kõne,
   degradeeritud heli. Kui WER jutusaadetel on TalTech
   tasemel (umbes 6-10) või halvem, on CV number domeeni-
   või ülekatteartefakt, mitte üldine võime. Kui ka
   jutusaated annavad alla 2, on mudel päriselt tugev ja
   kahtlus langeb.
3. **Lauseülekatte mõõtmine.** CV25 eesti testilausete
   otsimine Goldfish eesti tekstist ja treeninglausetest
   täpse ja lähisduplikaadi meetodiga. See mõõdab teksti-
   kanali osa eraldi helikanalist.

Kuni kontrollini on atlase reegel: BuzzASR eesti number
registris on FLEURS WER 13,87 (CER 3,27), CV25 0,52 läheb
kirja koos ülekattekahtluse sildiga, kombineeritud 5,55 ei
kasutata, sest see segab usutava ja kahtlase testi üheks
arvuks. Sama reegel kogu parvele: kombineeritud skoor on
saastunud seal, kus CV osa on nullilähedane ja korpus alla
100 tunni.

**Fakt, vastukaal:** FLEURS-i osa ei näita ülekatte märki.
Eesti FLEURS CER 3,27 vs Whisper 3,41 ja org-kaardi
sõltumatu Cloudflare Workers AI turbo võrdlus FLEURS-is:
BuzzASR CER 2,9 vs turbo 3,4. Mudel on eesti keeles
Whisperist mõõdukalt parem, mitte 34 korda. Ka parve
üldväide ei kuku koos CV numbriga: 77/102 ja 27 SOTA on
kombineeritud mõõdud ja vajavad CV osa puhastamist, aga
FLEURS-i 89/102 org-kaardi loendus jääb alles. Üks saastunud
testiosa ei tee parve kasutuks; see teeb kombineeritud
edetabeli kasutuks.

## 4. Uudiste kontroll 15.12.2026 õhtu

**Fakt:** ProteinMoE avaldati Nature Methods-is 15.12.2026
(doi 10.1038/s41592-026-03410-5): 16B MoE valgu keelemudel,
36 plokki, 8 eksperti, top-2 ruuter, 28 protsenti ehk 4,6B
aktiivset tokeni kohta, treenitud 1,2 triljonil aminohappel
UniRef90 ja ColabFoldDB peal; järeldus-FLOP-id -67,7
protsenti, kuni 3 korda kiirem, sama perplexity 60 protsenti
vähemate treeningtokenitega tootja mõõtmisel. Kaalud HF-il,
kood ModelGenerator paketis; ärinimi GenBio AI AIDO
platvormil GB.Protein. Sama nimi, kaks silti — registri
teema pakist 33. Kaart järjekorda teemaks 203.

**Fakt:** Gradium avaldas 15.12.2026 Phonon perekonna:
4,5M, 6,8M ja 13M inglise on-device TTS mudelit, allalaadimine
alates 11,5 MB (q8) trackeri loendusega. Tiny TTS klass
pakist 19 (Phonon Nano 8,4 MB oli järjekorras teemas 44);
uus perekond ühendatakse samasse kaarti, järjekorda teemaks
204. Muud 15.12 release'id (Sage-Decision-1.5, Mochi 2,
PixVerse V7, Nemotron 3.5 Decision, HappyOyster 1.5) on juba
järjekorras või pakkides 54-63 kaetud.

## Allikad

- BuzzASR paber: https://arxiv.org/abs/2609.09554
- BuzzASR org-kaart: https://huggingface.co/BuzzASR
- BuzzASR eesti kaart: https://huggingface.co/BuzzASR/estonian
- BuzzASR tehniline ülevaade: https://lemn-lab.github.io/buzz-asr/overview/
- Goldfish paber (LREC 2026): https://lrec.elra.info/lrec2026-main-300
- Goldfish eesti mudel: https://huggingface.co/goldfish-models/ekk_latn_full
- Common Voice jaotused: https://common-voice.github.io/common-voice-docs/en/datasets/
- ProteinMoE: https://www.nature.com/articles/s41592-026-03410-5
- Detsembri release'ide tracker: https://tpsreport.news/changelog
