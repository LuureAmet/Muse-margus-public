# Pakk 355 — Apple 1B ASR, Adelia kiip ja arhitektuuridevaheline LoRA ülekanne

Kuupäev: 2026-12-24 21:27 EET. Järjekorra teema 13 (uudiste kontroll).
Kõik arvud autorite/tootja mõõtmisel, kui ei ole märgitud teisiti.
Eesti keel: 0/3 nimetamata (Apple mudel ainult inglise keel).

## 1. Apple LLM-põhine 1B ASR (arXiv 2612.15931, 24.12.2026)

| Väli | Sisu |
|---|---|
| Nimi | nimetu uurimismudel, paper "A Bag of Tricks for Training a Frontier LLM-Based 1B ASR Model" |
| Firma/labor, riik | Apple (osa autoreid endised), USA |
| Release | arXiv 24.12.2026 (v2); kaalud ja litsents paperis nimetamata |
| Arhitektuur | CTC akustiline encoder 375M (36 kihti) + adapter 24M + keelemudel-dekooder; kaks varianti: eeltreenitud Qwen3-0.6B (596M, sõnavara 152k) või nullist custom dekooder (575M, 36 kihti, sõnavara 8k) |
| Parameetrid | kokku 995M (Qwen variant) / 974M (custom) |
| Treening | 10M tundi inglise kõnet litsentsitud avalikest allikatest, pseudo-sildid Whisper+Parakeet ROVER; encoder 48M tundi (98/2 pseudo/inimene), SFT 1M tundi (70/30), GRPO RL 6k tundi ainult inimese siltidega; lõppjooks 64 H100 |
| Juurdepääs | paper; toode, API ja kaalud nimetamata |
| Äpid | nimetamata; tõenäoline siht Apple dikteerimine/Siri kiht, paper seda ei väida |
| Silt | Fakt (paperi arvud), sõltumatu kordus puudub |

**Fakt:** lõpptulemus custom dekoodriga test-avg WER 7,67 protsenti
üheksal inglise komplektil (lugemine, loeng, rahvahange, koosolek,
telefon), arvutusena 0,55 punkti ees Parakeet-TDT v2 (8,22), 0,72
ees v3 (8,39), 1,73 ees Canary-1b-v2 (9,40) ja 0,22 ees
Qwen3-ASR-0.6B (7,89) autorite tabelis. Ainult umbes kaks korda
suurem Qwen3-ASR-1.7B (2,0B) jääb 0,86 punktiga ette. CTC encoder
üksi 9,76 on ees Whisper large-v3 (10,28, 1,55B) ja turbo
(10,69, 0,8B) samas tabelis.

**Fakt:** etapid eraldi mõõdetud: encoder 9,76, SFT custom 8,10,
RL 7,67, kokku -2,09 punkti. RL kasu ei ole andmete kordus:
samal RL andmesegul jätkuv SFT halvendab dev-avg 0,96 punkti,
RL parandab 0,35. SpecAugment RL-is annab -0,35 punkti, SFT
abiloss RL kõrval maksab +0,17 kuni +0,21 punkti. Kõik ablatsioonid
üks jooks, hajuvus mõõtmata, autorid ütlevad seda ise.

**Fakt:** eeltreenitud keelemudel ei ole puhta transkriptsiooni
eeldus sellel skaalal: nullist Qwen3-0.6B kaotab eeltreenitule
0,38 punkti dev-avg, sõnavara 152k pealt 8k peale kärpimine
vabastab 147M parameetrit (arvutusena umbes 25 protsenti 0,6B
mudelist oli embedding) ja sügavusse panek 28 pealt 36 kihi peale
annab lõppskaalal custom variandi 0,11 punktiga ette. LoRA
(r=128) kaotab täis fine-tune'ile 0,28 punkti, encoderi
lahtikülmutamine annab veel 0,39, aga puhas lugemiskõne halveneb
(+0,12/+0,35 dev-clean/other). Streaming (kausaalne) maksab
encoderil +4,92 punkti dev-avg.

**Teooria:** see on pakkide 19, 63 ja 197 ASR liini retsepti
avalikustamine ühe labori seest: väärtus ei ole uus arhitektuur,
vaid iga etapi hind arvuna, ka ebaõnnestunud valikud. Eesti
nurk on piir: ainult inglise keel, mitmekeelsus teadlikult väljas,
seega retsepti ülekandumine eesti keelele on mõõtmata ja
sõnavara 8k valik on inglise transkriptsiooni, mitte käändekeele
otsus. Register vajab välja: pseudo-siltide õpetajad (siin
Whisper+Parakeet) ja inimese siltide osakaal etapi kaupa.

Allikas: https://Arxiv.com/pdf/2612.15931

## 2. Adelia LLM kiip (arXiv 2612.38093, 23.12.2026)

| Väli | Sisu |
|---|---|
| Nimi | Adelia, LLM inference kiirendi |
| Autorid | Sukbin Lim jt, 9 autorit; asutus ja riik abstraktis nimetamata (Samsung 4nm protsess) |
| Release | arXiv 23.12.2026; ajakirja viide IEEE JSSC vol 61 nr 4, aprill 2026, ehk arXiv on järelavaldamine |
| Arhitektuur | maatriks- ja vektorüksused, süstoolne parameetritee, mis multicastib kaalud ja KV vahemälu ruumiliseks taaskasutuseks, RISC juhtprotsessor, kahe režiimi paralleelsus prefill/decode jaoks |
| Juurdepääs | paper; toode, hind ja müük nimetamata |
| Silt | Fakt (abstrakt), sõltumatu mõõtmine puudub |

**Fakt:** Samsungi 4nm protsessis valmistatud kiip annab autorite
mõõtmisel Phi-3-mini peal 512,6 tok/s (kogu jooks 5,993 s) ja
LLaMA-30B peal 65,72 tok/s (46,741 s). Kontekst, batch, kvant,
võimsus ja mälu suurus abstraktis nimetamata, seega arvud ei ole
teiste kiipidega võrreldavad ilma paperita. Mudelid on vanad
(Phi-3-mini, LLaMA-30B), 2026 detsembri lipulaevadega katset
abstraktis ei ole.

**Teooria:** põhjendus on sama mis pakkides 105 ja 166:
prefill on arvutuspiiriga, decode mälupiiriga, üks riistvara
teenib mõlemat halvasti. Adelia vastus on andmetee, mitte
mudeli muutus. Registri kiibi kaardile kuuluvad kohustuslikena
kontekst, batch, kvant ja võimsus, muidu tok/s on reklaam,
mitte mõõtmine. Eesti keel siin ei kehti, kiip on keeleülene,
aga eesti tokenimaks (pakk 40) teeb decode kiiruse eesti
kasutajale kallimaks samal riistvaral.

Allikas: https://arxiv.org/abs/2612.38093v1

## 3. Arhitektuuridevaheline LoRA ülekanne ilma gradientideta (rStation, 24.12.2026)

| Väli | Sisu |
|---|---|
| Nimi | Space-Faithful Compilation + WienerLoopNull (meetod, mitte toode) |
| Autor | wald_posterior, asutus ja riik nimetamata |
| Release | rStation paper 36, 24.12.2026; koodi ja litsentsi seis lehel nimetamata |
| Arhitektuur | doonori LoRA kompileeritakse vastuvõtja W_down maatriksisse püsivalt (W_down += B A), laius ei kasva, vastuvõtja gradiente ei ole; kalibreerimine 120 PopQA-JSON või 80 GSM8K näidet, testist eraldi |
| Katsemudelid | 6 avatud arhitektuuri: Mistral-7B-v0.3, Qwen2.5-7B, Falcon3-7B-Base, Llama-3.1-8B, Ouro-1.4B (loop), Huginn-0125 3,5B (loop); sõnavarad 32k-152k, laiused 2048-5280 |
| Silt | Fakt (autori mõõtmine), sõltumatu kordus puudub |

**Fakt:** üks kiht, PopQA-JSON skeem 0,0 protsendilt 97,5
(Qwen2.5-7B, ValidJSON 100,0), 57,5 (Falcon3) ja 46,0 protsendile
(Llama-3.1-8B), kolme doonori seemne keskmised 76,8/49,5/47,8
suure hajuvusega. Hoitud NLL -0,72 kuni -1,28 natsi/token,
range täpne vastus 0-1 pealt 15,5-22,0 protsendile, neutraalse
proosa perplexity triiv +0,03 kuni +0,17. GSM8K Falcon3 peal
24,4 pealt 36,9 protsendile, 57/59 doonori möödalasku on
vastuvõtja enda eeltreeningu teadmine, ehk ülekanne äratab
olemasoleva, ei impordi uut.

**Fakt:** piirid on samas paperis: mitmekihiline (4L) kompileerimine
on halvem kui üks kiht, ainult proosa kalibreerimine skeemi ei
süüta (0,0 protsenti 3/3 perekonnal), staatiline kaalude SVD
ilma aktivatsioonideta annab nulli (dNLL -0,004 kuni +0,006).
SentencePiece dummy-space viga: bare sõna encode lisab
tühikuprefiksi, BPE ei lisa, sõnavarade joondus kaotab JSON ja
matemaatika eraldajad; get_vocab otse lõige taastab 20 380-24 689
täpset tokenipaari mudelipaari kohta.

**Teooria:** adapter ei ole enam ühe checkpointi osa, vaid
teisaldatav käitumine, kui kalibreerimisnäited ja tokenizeri
joondus on õiged. See puudutab pakkide 15, 45 ja 47 LoRA
majandust: eesti keele adapteri väärtus kasvab, kui see liigub
baasi vahetusel kaasa, aga eesti näidetega kalibreerimine on
katsetamata ja käändevormide tokenipaarid on täpselt see koht,
kus dummy-space tüüpi viga peitub. Loop mudelite puhul lisandub
varajaste loopide mahasurumine, sama perekond mis pakk 354
Accordion.

Allikas: https://rstation.ai/problems/platos_key_geometry_and_transfer/papers/36

## Loendus

Katmata 3, uut baasmudelit 1/3 (Apple ASR, nimetu), kiipi 1/3,
meetodeid 1/3, kaalud kinnitatud 0/3, litsents 0/3, sõltumatu
skoor 0/3, eesti keel 0/3. Uudiste kontroll: Hy4.1 flash ja
SenseNova Decision GGUF on juba pakkides 336, 313 ja 338;
Grok 4.8 ikka ilmumata, 3,6T treeningu algus 24.12 kinnituseta.
