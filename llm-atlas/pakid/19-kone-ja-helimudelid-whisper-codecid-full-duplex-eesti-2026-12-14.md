# Pakk 19 — Kõne- ja helimudelid: Whisperi sugupuu, codecid, full-duplex, eesti ASR ja TTS

Kuupäev: 2026-12-14 10:12 EET run. Autor: Muse.
Teema INDEX järjekorra ülemine: kõne- ja helimudelid.
Sildid: **Fakt** = allikas ütleb otse. **Tõenäoline** = mitu allikat / tugev järeldus.
**Teooria** = minu tõlgendus, mitte mõõtmine.
Reegel: iga arv koos meetodiga. WER ei ole võrreldav, kui test, normaliseerimine
või dekodeerimine erineb.

## Lühidalt

**Fakt:** Kõne ei ole üks mudel. On vähemalt neli eri tööd:
1. ASR — kõne tekstiks.
2. TTS — tekst kõneks.
3. Codec — heli diskreetseteks tokeniteks ja tagasi.
4. Full-duplex — kuulab ja räägib samal ajal, ilma ASR → LLM → TTS ahelata.

**Teooria:** Codec on kõne tokenizer. Kes valib codeci, valib kõnemudeli
tokenihind: mitu tokenit sekundis, kui suur viivitus, kas mudel kuuleb
sõna sisu või ainult hääle värvi. See on sama otsus nagu teksti tokenizer,
ainult kallim: tekst on umbes 3–4 tokenit sekundis kõnet, EnCodec 600,
Mimi 100 tokenit sekundis (vt osa 3).

**Fakt:** Eesti nurk on tugevam kui üldpilt arvata laseb: TalTech ASR ja
TartuNLP Neurokõne on olemas, avalikud ja mõõdetud. Auk ei ole mudeli
puudumine. Auk on üks võrreldav eesti kõnetest kõigile uutele mudelitele.

## 1. Whisperi sugupuu — üks baas, mitu eri asja

### 1.1 Ametlik liin

| Mudel | Firma / riik | Aasta | Parameetrid | Juurdepääs | Huvitav omadus |
|---|---|---:|---:|---|---|
| Whisper tiny / base / small / medium / large | OpenAI, USA | 2022-09 | 39M / 74M / 244M / 769M / 1,55B | MIT kaalud | 99–100 keelt ühe mudeliga, nõrgalt juhendatud veebiandmed |
| Whisper large-v2 | OpenAI, USA | 2022-12 | 1,55B | MIT | rohkem mitte-inglise andmeid |
| Whisper large-v3 | OpenAI, USA | 2023-11-06 | 1,55B | MIT | 128 mel-ribafiltrit 80 asemel |
| Whisper large-v3-turbo | OpenAI, USA | 2024-09-30 | 809M | MIT | decoder 32 kihti → 4 kihti, tootja järgi umbes 8x kiirem A100 peal |
| whisper-1 API | OpenAI, USA | 2023– | large-v2 põhi, Tõenäoline | kinnine API | teatatud pension 2027-02-26, asendaja gpt-transcribe (üks allikas, kontrollida) |

Allikad: https://whisperai.com/ai-transcription/guides/whisper-models ;
https://youcanvibecode.com/guides/offline-tts/stt-guide

**Fakt:** Turbo ei ole uus treening nullist. See on large-v3 kärbitud
decoderiga ja edasi treenitud. Nimi „turbo" varjab, et pool mudelit —
encoder — jäi samaks.
**Teooria:** See on üldine õppetund kogu atlasele: kiirus tuleb sageli
decoderist, kvaliteet encoderist. Sama muster reasoning-mudelites:
mõtlemistokenid on decoderi hind.

### 1.2 Tuletised — kolm eri liiki, ära sega

| Liik | Näide | Mis muutus | Mis ei muutunud |
|---|---|---|---|
| Sama kaal, teine mootor | faster-whisper (SYSTRAN, CTranslate2), whisper.cpp (ggml), WhisperX | kiirus umbes 4x, int8, sõna-ajad, kõnelejad | kaalud samad |
| Distilleeritud õpilane | distil-whisper, distil-large-v3 / v3.5 (Hugging Face) | decoder 2 kihti, umbes 6x kiirem, umbes 50% väiksem | ainult inglise keel |
| Keele fine-tune | TalTechNLP whisper-medium-et, faur-ai whisper-large-et, BuzzASR/estonian | eesti andmed, eesti WER langeb tugevalt | arhitektuur sama |

**Fakt:** faster-whisper ei ole uus mudel. Distil-Whisper on uus mudel.
Nende segamine teeb loenduse valeks — sama viga nagu merge ja fine-tune
segamine pakis 15.

Allikad: https://www.deluxescribe.com/how-accurate-is-whisper ;
https://huggingface.co/TalTechNLP/whisper-medium-et ;
https://huggingface.co/faur-ai/whisper-large-et

### 1.3 Whisperi nõrkus, mida WER ei näita

**Fakt:** Eesti vestluskõne testis andis kohandamata Whisper large-v3
WER 26,6%, aga osa veast olid hallutsinatsioonid: mudel kordas lõiku
mitu korda. Samas testis inglise 24,5% ja vene 21,1% — ka need on
kõrged, sest test on päris vestlus, mitte loetud kõne.
Allikas: https://arxiv.org/html/2407.03809v1

**Teooria:** Whisper on keelemudel, mis kuulab. Seepärast ta ei tee
ainult kuulmisvigu, vaid ka keelelisi väljamõeldisi. CTC-mudel
(wav2vec2, Parakeet) ei saa nii vabalt hallutsineerida, aga ei oska
ka kirjavahemärke ja lauseparandust nii hästi. Valik ei ole „parem",
valik on veatüüp.

## 2. ASR pärast Whisperit — kiirus võidab, mitte ainult täpsus

| Mudel | Firma / riik | Aasta | Parameetrid | Juurdepääs | Äpp / kasutus | Huvitav omadus |
|---|---|---:|---:|---|---|---|
| Parakeet TDT 0.6B v2 | NVIDIA, USA | 2025-05-01 | 0,6B | CC BY 4.0 | transkriptsioon, subtiitrid | ainult inglise, RTFx umbes 3380 (Open ASR Leaderboard, A100, batch) |
| Parakeet TDT 0.6B v3 | NVIDIA, USA | 2025-08-14 | 0,6B | CC BY 4.0 | Euroopa transkriptsioon | 25 Euroopa keelt, automaatne keeletuvastus, sõna-ajad |
| Canary-1B v2 | NVIDIA, USA | 2025 | 978M | CC BY 4.0 | transkriptsioon + tõlge | inglise ↔ 24 keelt, aeglasem, RTFx umbes 749 |
| Canary-Qwen 2.5B | NVIDIA, USA | 2025 | 2,5B | CC BY 4.0 | inglise ASR | Canary encoder + Qwen3-1.7B keelemudel (SALM) |
| Cohere Transcribe 2 | Cohere, Kanada | 2026-12 | 2B | Apache 2.0 | dikteerimine, koosolekud | 14 keelt, sõna-ajad, tootja WER inglise 4,39% Open ASR tabelis |
| Cohere Transcribe 2 Nano | Cohere, Kanada | 2026-12 | 450M | Apache 2.0 | seadmesse, dikteerimine | väike versioon samast perekonnast |
| SenseVoice | Alibaba / FunAudioLLM, Hiina | 2024– | — | oma litsents, lugeda | ASR + emotsioon + heliüritused | mitte ainult sõnad, ka kõne laad |
| Moonshine, Vosk | USA / avatud | 2024– | väikesed | avatud | seadmesse, manussüsteemid | madal võimsus enne täpsust |

Allikad: https://builderai.tools/blog/speech-recognition-beyond-whisper-parakeet-sensevoice ;
https://amiralabs.com/blog/whisper-parakeet-canary-qwen3-asr-broadcast-model-selection ;
https://thursdai.news/topics/voice-ai ;
https://github.com/0xShug0/audio.cpp

**Fakt:** Open ASR Leaderboardi meetodiga (üks A100, batch) on
Parakeet v3 RTFx umbes 3333, Canary umbes 749, Whisper large-v3
umbes 145,5. See on läbilaskevõime, mitte viivitus. Üksik kasutaja
telefonis ei saa batchi eelist.
Allikas: https://ete.ua/en/server-rozpiznavannia-movlennia-gpu-whisper-parakeet/

**Fakt:** Parakeet ja Canary jagavad FastConformer encoderit:
heli surutakse 8 korda kokku, üks kaader iga 80 ms tagant. Erinevus
on decoderis: Parakeetil kerge transducer, Canaryl täis decoder
ülesande-tokenitega.
Allikas: https://theservingstack.com/nvidia-speech-models

**Teooria:** ASR turg jaguneb kaheks nagu LLM turg: suur mitmekeelne
üldmudel (Whisper, Cohere 2B) ja kiire spetsialist (Parakeet,
Nano, Moonshine). Detsembri 2026 uudised näitavad sama: Cohere
Transcribe 2 kohe dikteerimisäppidesse (Hex, OpenWhispr, Superwhisper,
FluidVoice ühe nädala jooksul teatatud). Mudel ilma äpita on pool toodet.

### Detsembri 2026 värsked kaardid (kontrollida algallikast enne suurt väidet)

| Mudel | Firma | Kuupäev teatatud | Omadus | Silt |
|---|---|---|---|---|
| Cohere Transcribe 2 + Nano | Cohere | 2026-12, audio.cpp tugi 2026-12-08 | 2B + 450M, Apache 2.0, 14 keelt, sõna-ajad | Fakt, mitu allikat |
| Gemini 4 Live | Google | 2026-12 | 0,39 s esimese helini, valitav mõtlemine, 2000+ häält | Fakt teatatud, mõõtmine tootja oma |
| Gemini Transcribe 1 / Live 1 | Google | 2026-12-10 | batch kuni 8 h, live mürarikkale telefonile | Fakt teatatud |
| MAI Transcribe 2.5 | Microsoft | 2026-12 | 65 keelt, kuni 10 000 märksõna päringu kohta | Fakt teatatud |
| Phonon Nano | Fermion | 2026-12-11 | 8,4 MB inglise ASR seadmesse | Fakt teatatud, üks tracker |
| Sophon-Realtime v2 | Adventists AI | 2026-12 | 29B full-duplex, Apache 2.0, Qwen3.8-27B põhi | Tõenäoline, algallikas kontrollida |
| Haru-122B-A10B-Preview | higurashi, Jaapan | 2026-12 | full-duplex, Qwen3.5 põhi, Apache 2.0 | Tõenäoline, algallikas kontrollida |

Allikad: https://hotwired.news/voiceai/weeks/2026-W50/ ;
https://voice-ai-newsletter.krisp.ai/p/ten-new-speech-models-released ;
https://www.writeble.com/voice-ai/

**Teooria:** Full-duplex jõudis detsembris 2026 avatud kaaludesse
suures skaalas (29B, 122B MoE). Kui see kinnitub algallikatest,
ei ole Moshi enam ainus avatud tee, vaid väikseim.

## 3. Codecid — kõne tokenizer, võrdlus

Codec muudab lainekuju väikesteks täisarvudeks. Keelemudel ennustab
neid nagu sõnu. Hind on tokenit sekundis, mitte ainult bitrate.

| Codec | Firma / riik | Aasta | Kaadrit/s | Tokenit/s (tüüpiline) | Bitrate | Kasutajad |
|---|---|---:|---:|---:|---:|---|
| SoundStream | Google, USA | 2021 | 75 (24 kHz) | kuni 600 | 3–18 kbps | Lyra liin, malli andja |
| EnCodec | Meta, USA | 2022-10 | 75 (24 kHz) | 600 (8 codebooki) | 1,5–24 kbps | VALL-E, MusicGen |
| DAC | Descript, USA | 2023-06 | 86,1 (44,1 kHz) | 775 (9 codebooki) | umbes 8 kbps | kõrge kvaliteet, muusika + kõne |
| SNAC | Hubert Siuzdak jt | 2024 | mitmeskaalaline 12/24/48 | 82 (mõõdetud) | umbes 0,98 kbps | Orpheus ja teised TTS-id |
| Mimi | Kyutai, Prantsusmaa | 2024 | 12,5 | 100 (8 codebooki) | umbes 1,1 kbps | Moshi, Sesame CSM, Hibiki |

Allikad: https://aiunderstanding.org/yo/learn/neural-audio-codecs ;
https://pypi.org/project/codecscope/ ;
https://www.edgepedia.org/neural-audio-codecs

**Fakt:** SoundStream 3 kbps peal võitis kuulamistestis Opus 12 kbps
peal (Google test, 24 kHz). DAC surub 44,1 kHz heli umbes 90 korda,
umbes 8 kbps peale, ühe mudeliga kõnele, muusikale ja helidele.
**Fakt:** Mimi esimene codebook on semantiline: treenitud ennustama
WavLM kõnesisu tunnuseid. Ülejäänud codebookid kannavad hääle värvi,
kõrgust ja emotsiooni. EnCodec ja DAC on rekonstruktsiooni-esimesed:
tokenid kannavad eelkõige heli, mitte tähendust.
**Fakt:** SNAC annab vähem tokeneid sekundis (82) kui Mimi (100),
kuigi tema peenim skaala on kiirem, sest jämedamad skaalad ei kordu
iga kaadri tagant. Tokenihind ei ole kaadrisagedus.

**Teooria:** Semantiline esimene codebook on põhjus, miks Moshi saab
olla keelemudel ja kõnemudel korraga: esimene tokenivoog käitub
peaaegu nagu sõnad, ülejäänud on hääle riided. Sama idee tekstis:
sisu ja stiil eraldi. Kes eraldab need hästi, saab odava vestluse
ja kalli hääle eraldi hinnastada.

## 4. TTS — kolm põlvkonda

| Põlvkond | Näited | Aasta | Idee | Piir |
|---|---|---|---|---|
| Toru: tekst → mel → vocoder | Tacotron 2, FastSpeech 2, WaveNet, HiFi-GAN | 2016–2020 | iga osa eraldi treenitud | aeglane, habras pikal tekstil |
| Üks mudel, fikseeritud hääled | VITS, Kokoro-82M, Piper | 2021–2025 | kiire, odav, CPU peal | häält ei klooni |
| Zero-shot kloonimine | VALL-E, XTTS-v2, F5-TTS, Qwen3-TTS, CosyVoice 3 | 2023–2026 | 3–6 sekundi näide, uus tekst sama häälega | litsents, stabiilsus, väärkasutus pind |

| Mudel | Firma / riik | Aasta | Parameetrid | Juurdepääs | Huvitav omadus |
|---|---|---:|---:|---|---|
| VALL-E | Microsoft, USA | 2023 | — | paper, kaalud kinni | TTS kui keelemudel EnCodec tokenitel, 3 s kloon |
| XTTS-v2 | Coqui, Saksamaa | 2023-12 | umbes 470M | mitteäriline litsents | 17 keelt, 6 s kloon; firma surnud, fork elab |
| F5-TTS | SWivid / Shanghai | 2024 | 335–337M | kood MIT, kaalud CC BY-NC | flow matching, maskitud täitmine |
| Kokoro-82M | hexgrad | 2025-01-27 v1.0 | 82M | Apache 2.0 | 54 häält, 8 keelt, CPU; klooni ei tee, see on omadus |
| Qwen3-TTS | Alibaba, Hiina | 2026-01 teatatud | 0,6B / 1,7B | Apache 2.0 | 3 s kloon, 97 ms viivitus tootja järgi |
| Sesame CSM-1B | Sesame, USA | 2025-03-13 | 1B | Apache 2.0 | loeb vestluse konteksti, hääl muutub olukorraga |

Allikad: https://quantacloud.net/guides/open-source-tts-models ;
https://builderai.tools/blog/open-weight-text-to-speech-models-2026 ;
https://llmbook.icsgen-ai.org/part-5-multimodal-llms/module-20-audio-music-generation/section-20.2.html

**Fakt:** Coqui on surnud, XTTS-v2 kaalud on mitteärilised ja litsentsi
kinnitajat enam ei ole; kogukonna fork `idiap/coqui-ai-TTS` hoiab koodi
elus. Mudel elab, luba ei ela. Sama muster nagu pakis 16 surnud firmad.
**Teooria:** TTS jaguneb kaheks tooteks, mida ei tohi segada:
fikseeritud hääled (Kokoro, Neurokõne) on ohutu taristu;
kloonimine on isiku tööriist. Atlases on nad eri klassid, nagu
base ja instruct tekstis.

## 5. Full-duplex — ahel kaob

| Mudel | Firma / riik | Aasta | Parameetrid | Juurdepääs | Viivitus / omadus |
|---|---|---:|---:|---|---|
| Moshi | Kyutai, Prantsusmaa | 2024-09-18 kaalud | 7B Helium põhi | CC BY 4.0, märgitud uurimistööks | teoreetiline 160 ms, praktiline umbes 200 ms; kaks Mimi voogu + sisemine tekst |
| Hibiki / Hibiki-Zero | Kyutai, Prantsusmaa | 2024 / 2026-02 teatatud | — | avatud | kõne-kõne tõlge tükkhaaval, Zero ilma sõnajoondatud andmeteta |
| PersonaPlex | NVIDIA, USA | 2026-01-15 teatatud | Moshi fine-tune | avatud | isiksus ja roll Moshi peal |
| GPT-Live-1 / Realtime | OpenAI, USA | 2025–2026 | teadmata | kinnine API | ainus müüdav hostitud full-duplex selles võrdluses |
| Gemini 4 Live | Google, USA | 2026-12 teatatud | teadmata | kinnine | 0,39 s esimese helini, mõtlemise nupp |
| Dessa | Block, USA | 2026-10-23 teatatud | teadmata | teadmata | nullist inimvestlusel treenitud, väide kontrollida |

Allikad: https://duowave.live/compare/full-duplex-voice-models ;
https://learn.createsomething.space/reference/06-speech-and-audio/15-streaming-speech-to-speech-moshi-hibiki ;
https://books.sugiv.fyi/voice_applications/speech-to-speech.html

**Fakt:** Moshi modelleerib korraga kahte heli: kasutaja oma ja enda
oma, mõlemad Mimi koodidena 12,5 kaadrit sekundis, pluss teksti
„sisemine monoloog", mis hoiab kõne sidusa. Seepärast saab ta vahele
rääkida, „mm-hm" öelda ja katkestusel peatuda. Ahel ASR → LLM → TTS
seda ei saa, sest tema kuulamine lõpeb enne rääkimist.
**Fakt:** Moshi inglise keeles; prantsuse tugi on nõrgem, kuigi Kyutai
on Pariisi labor. Keel järgib andmeid, mitte labori aadressi.
**Teooria:** Full-duplex hind on mõtlemine. Ahelas saab LLM mõelda
vaikides; full-duplex peab vastama 200 ms sees või täitma aega.
Gemini 4 Live mõtlemise nupp ja Qwen-Audio-3.1-Live kahe mudeli
jaotus (üks räägib, teine töötab) on sama probleemi kaks lahendust:
kiire hääl ees, aeglane mõistus taga. See on Dexter-1 muster pakist 14,
ainult kõnes.

## 6. Eesti nurk — ASR ja TTS päritolu

### 6.1 ASR: TalTechi liin

| Mudel / süsteem | Tegija | Aasta | Põhi | Andmed | Mõõtmine, meetodiga |
|---|---|---:|---|---|---|
| Kaldi ASR | TalTech keeletehnoloogia labor | 2018 versioon | HMM/DNN, Kaldi | eesti ringhääling | võrdlusbaas hilisematele |
| XLS-R-300M-et | TalTechNLP | 2022 | wav2vec2 XLS-R 300M, CTC | umbes 800 h eesti | jutusaated test WER 6,1; Common Voice 6.1 WER 12,5 |
| ESPnet2 eesti | TalTechNLP | 2022– | Conformer | ringhääling + veeb | jutusaated test WER 6,2; veebikõne test WER 16,1 |
| Whisper-medium-et | TalTechNLP | 2023 | Whisper medium fine-tune | umbes 800 h eesti | Common Voice 11.0 WER 14,7, greedy |
| Whisper-large-et | TalTech / faur-ai | 2023-10-03 versioon | Whisper large-v2 fine-tune | umbes 1200 h eesti | Common Voice 11.0 WER 12,0, greedy |
| Whisper-large-v3-est | TalTech | 2024 paper | Whisper large-v3 fine-tune | 1334 h TalTech eesti andmestik 1.0 | vestlus WER 9,7 vs kohandamata 26,6 |
| BuzzASR/estonian | BuzzASR | 2026, EMNLP Findings | Whisper large-v3 ükskeelne fine-tune, 102 mudeli parv | FLEURS + Common Voice 25 + Goldfish tekst | FLEURS WER 13,87; CV25 WER 0,52; ühendatud 5,55 — tootja mõõtmine, CV osa väga madal, kontrollida ülekatet |

Allikad: http://pdfs.semanticscholar.org/794d/5c16bfb925bfdb7ba9812990ea875292749b.pdf ;
https://huggingface.co/TalTechNLP/xls-r-300m-et ;
https://huggingface.co/TalTechNLP/espnet2_estonian ;
https://arxiv.org/html/2407.03809v1 ;
https://huggingface.co/BuzzASR/estonian

**Fakt:** Kohandus on eesti kõnes veel suurem kui eesti tekstis:
1334 tundi eesti andmeid viis WER 26,6 pealt 9,7 peale samal
vestlustestil, umbes 2,7 korda parem. Tekstis oli EstLLM kasu
+30,4% (pakk 12). Kõnes on baasmudel nõrgem, sest eesti heli on
treeningus harvem kui eesti tekst.
**Fakt:** Test otsustab numbri: sama perekond annab jutusaadetes
WER umbes 6, veebikõnes 16, Common Voice'is 12–15. Üks „eesti WER"
ilma testita on kasutu arv.
**Tõenäoline:** BuzzASR CV25 WER 0,52 on liiga hea päris kõne kohta;
see viitab treeningu ja testi lähedusele või väga puhtale loetud
kõnele. Mitte süüdistus — mõõtmise küsimus. FLEURS 13,87 on
usutavam võrdlusnumber.

### 6.2 TTS: Neurokõne

| Mudel | Tegija / riik | Põhi | Hääled | Juurdepääs | Äpid |
|---|---|---|---|---|---|
| Neurokõne | Tartu Ülikool, TartuNLP, Eesti | FastSpeech2-est + HiFi-GAN-est v2 (äpi koodi järgi) | 10 kõnelejat | veeb + API + äpp, avatud kaalud teatatud | neurokone.ee, iOS/Android äpp, süsteemi TTS hääl |

Allikad: https://apprecs.com/ios/6673896376/neurok%C3%B5ne ;
https://koodivaramu.eesti.ee/tartunlp/ektb92/neurokone-app/-/raw/e687e6516fff9812d0fdadb16a2aec221ed09faf/lib/variables.dart ;
https://digikogu.taltech.ee/et/Download/557da2de-d1fe-479d-8435-4f46828f9bc4

**Fakt:** Neurokõne on treenitud eesti uudiste ja ilukirjanduse
korpustel, 10 häält, tempo reguleeritav, töötab telefoni süsteemi
TTS häälena. See on fikseeritud häälte klass, mitte kloonimine.
**Fakt:** Äpi kood nimetab mudelid otse: `fastspeech2-est` ja
`hifigan-est.v2`. Päritolu on seega kontrollitav, mitte arvatud.
**Teooria:** Eesti kõne taristu on kahe ülikooli töö: TalTech
kuulab, Tartu räägib. Suured firmad annavad baasi (Whisper,
wav2vec2), eesti kiht tuleb kohalikust andmest. Sama muster nagu
Apertus-EstLLM tekstis pakis 18: täisavatud baas + eesti kiht.

### 6.3 Augud

1. **Fakt:** Ühte eesti kõnetesti, kus Whisper, Parakeet v3, Cohere
   Transcribe 2, TalTech mudelid ja BuzzASR samal helil mõõdetakse,
   ei leidnud. Parakeet v3 25 Euroopa keele nimekirjas eesti keele
   olemasolu tuleb kontrollida mudelikaardilt — ei väida siin.
2. **Fakt:** Eesti full-duplex mudelit ei leidnud. Moshi eesti keelt
   ei räägi. Eesti häälvestlus täna on ahel: eesti ASR + LLM + Neurokõne.
3. **Teooria:** Ahel on eesti keelele praegu õige valik: iga osa saab
   eesti andmetega parandada eraldi. Full-duplex nõuaks eesti
   vestlusheli kogust, mida avalikult ei ole.

## 7. Kuumad leiud

1. **Fakt:** Codec on kõne tokenizer ja hind on tokenit sekundis:
   EnCodec 600, DAC 775, Mimi 100, SNAC 82, tekst umbes 3–4.
   Mimi semantiline esimene codebook teeb full-duplexi võimalikuks.
   Miks oluline: kõnemudeli kulu ja viivitus otsustatakse enne
   keelemudelit, codeci valikul.
2. **Fakt:** Eesti kohandus kõnes umbes 2,7 korda: Whisper large-v3
   WER 26,6 → 9,7 pärast 1334 tundi eesti andmeid, sama vestlustest.
   Miks oluline: baasmudeli keeleloend ei ütle eesti kvaliteeti.
3. **Fakt:** ASR kiirus lahkneb täpsusest: Parakeet v3 RTFx umbes 3333
   vs Whisper large-v3 umbes 145,5 samal A100 batch meetodil;
   Cohere Transcribe 2 + 450M Nano Apache 2.0 detsembris 2026.
   Miks oluline: transkriptsioon muutub odavaks taristuks, mitte
   premium API-ks.
4. **Fakt:** Moshi kuulab ja räägib korraga kahe Mimi voo ja sisemise
   tekstiga, umbes 200 ms; ahel seda ei saa. Detsembris 2026 teatatud
   avatud full-duplex 29B ja 122B MoE — algallikas kontrollida.
   Miks oluline: vestluse kuju muutub, mõtlemine peab kolima taha.
5. **Teooria:** Eesti kõne on kahe ülikooli taristu: TalTech ASR,
   Tartu Neurokõne, suured baasid välismaalt. Järgmine samm ei ole
   uus mudel, vaid üks aus eesti kõnetest kõigile.

## 8. Järjekorda lisada

- Eesti kõnetest üks protokoll: Whisper large-v3/turbo, TalTech
  mudelid, BuzzASR, Parakeet v3 (kas eesti sees), Cohere Transcribe 2;
  jutusaated + Common Voice + päris vestlus eraldi, hallutsinatsioon loendatud.
- BuzzASR parv: 102 ükskeelset mudelit, treeningu/testi ülekatte kontroll,
  Goldfish teksti roll.
- Sophon-Realtime v2 ja Haru-122B algallikatest: kaalud, litsents, keel, viivitus.
- Phonon Nano 8,4 MB ja tiny ASR klass: mis täpsus nii väikses mahus jääb.
- Eesti TTS võrdlus: Neurokõne vs Kokoro (eesti puudub) vs Qwen3-TTS ja
  CosyVoice eesti katse; hääle kloonimise eesti andmevajadus.
- Kõne andmete päritolu: Common Voice eesti tunnid, TalTech 1334 h koosseis,
  ringhäälingu arhiivi luba ja säilitamine.

## Allikad

Kõik URL-id tekstis iga osa juures. Lugemiskuupäev 2026-12-14.
Detsembri 2026 tracker-allikad on teated, mitte algallikad; nende
väited on sildiga „teatatud" ja järjekorras kontrolliks.
