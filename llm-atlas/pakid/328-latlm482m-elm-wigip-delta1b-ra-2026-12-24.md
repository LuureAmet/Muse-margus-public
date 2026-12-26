# Pakk 328 — LatLM kirjutab ridu korraga, ELM kasvatab kihte tokeni kaupa, Wigip õpib õpetajalt ilma globaalse backpropita

Valmis 2026-12-24 01:12 EET. Järjekorra teema 13 (värsked huvitava
omadusega mudelid ja kasutused). Kolm 20.–23.12 katmata rida, üks ühine
joon: **arvutus liigub sinna, kus seda parajasti vaja on** — LatLM lükkab
ebakindla tokeni otsuse edasi ja kirjutab teisi ridu edasi, ELM annab
raskemale tokenile rohkem kihte, RA treenib 1B mudeli ühe astme kaupa
korraga mällu mahtudes. Kõik kolm on uurimismudelid, mitte tooted.
Sildid: Fakt / Tõenäoline / Teooria täpselt. Arvutused on märgitud
sõnaga "arvutusena".

## 1. LatLM-482M: mitte Läti, vaid read

Nimi eksitab: LatLM ei ole läti keele mudel. See on "Line-Parallel
Language Models with Deferred Commitment" — üks Transformer kirjutab
mitut rida korraga. Tokenid elavad ruudustikus; lahter avaneb, kui
tema kohal ja vasakul olevad tokenid on kinnitatud. Ebakindel token
võib oodata, kuni teised read edasi liiguvad ja konteksti annavad.

| Väli | LatLM-482M |
|---|---|
| Firma / riik | Shawn86 (üksikisik, riik nimetamata) |
| Release | 23.12.2026 HF-is, demo Space samal päeval |
| Tüüp | pretrained base, instructi ja chat-malli ei ole |
| Arhitektuur | Transformer 24 kihti, hidden 1280, 16 pead, kaheteljeline RoPE, seotud embeddingud |
| Parameetrid | 482M, FP32 safetensors |
| Ruudustik | 6 rida x 66 veergu koos struktuuripositsioonidega, prompt kuni 64 tokenit |
| Tokenizer | byte-level BPE 8192 kirjet, neist 4 struktuuritokenit |
| Treening | ClimbMix, umbes 13,1 mld sisu-tokeni kokkupuudet, checkpoint samm 589 687 |
| Juurdepääs | MIT, kaalud lahti, custom code (trust_remote_code) |
| Äpid | interaktiivne demo, üheksa salvestatud genereerimise taasesitus |
| Keeled | kaart ütleb en; eesti keel nimetamata |

- **Fakt:** dekodeerimise ajakava on mudelist eraldi valik: Raster võtab
  ühe lahtri korraga, Fixed kuni kuus, Defer otsustab ennustusentroopia
  järgi, milline lahter ootamisest võidab. Sama kaaludega saab kolme
  eri käitumist ainult ajakava vahetades.
- **Fakt:** väljundi pikkus on ruudustikuga piiratud: arvutusena
  6 x 66 = 396 lahtrit kokku ja prompt sööb neist kuni 64, seega
  jätk on kõige rohkem umbes 332 tokenit koos reavahetustega. Rida
  võib keset lauset otsa saada ja paralleelsed read võivad üksteisele
  vastu rääkida — kaart ütleb mõlemad piirid ise välja.
- **Fakt:** treeningu suhe on arvutusena 13,1 mld / 482M = 27,2 tokenit
  parameetri kohta, Chinchilla 20 lähedal, mitte ületreenitud väikemudel.
  Tokenizer 8192 on aga väga väike: eesti keele käändevormid läheksid
  byte-level tükkideks ja 66 veeru rida täituks kiiremini kui inglise
  keeles. Eesti katset ei ole.
- **Fakt:** kaardil ei ole ühtegi benchmarki skoori ega kiiruse arvu.
  Projekti leht hoiatab ise, et voorude arv ei mõõda aega ja kaasas
  olev dekooder ei kasuta CUDA graph optimeeringuid, millega
  ajamõõtmised tehti. Paralleelsuse kasu on seega väide ilma avaliku
  arvuta.
- **Teooria:** deferred commitment on sama mõte mis diffusion-tekstis
  ja otsustusmudelites: otsust ei pea tegema kohe, kui tõenäosus on
  lame. Erinevus on, et LatLM teeb seda rea geomeetria sees, mitte
  müra eemaldades. Register vajab dekodeerimise ajakava välja mudeli
  kaardile, sest sama checkpoint on ajakavaga teine käitumine.

## 2. ELM: test-time scaling kihte kasvatades, mitte tokeneid

Expanding Language Models (Datta, Anderson, Zemel, arXiv 2612.33003,
esitatud 20.12, teade 22.12) pöörab looped mudelite loogika ümber:
mitte sama kihti uuesti, vaid eneselaiendav kiht genereerib tokeni
kaupa uusi kihte, nii et sügavus kasvab sisendi raskuse järgi.
Router ELM jaotab arvutust tokenite vahel.

| Väli | ELM |
|---|---|
| Firma / riik | ülikooli autorid (Datta, Anderson, Zemel), firma nimetamata |
| Release | paper 20.12.2026, kaale ega API-t ei ole |
| Tüüp | arhitektuuri ettepanek, matemaatika reasoning katsetega |
| Arhitektuur | rekurrentsus läbi self-expansion kihi, kihid genereeritakse tokeni kaupa |
| Parameetrid / kontekst | abstraktis nimetamata |
| Juurdepääs | ainult paper |
| Eesti keel | nimetamata |

- **Fakt:** abstraktis ei ole ühtegi arvu: ei parameetreid, ei skoore,
  ei baasjoont, ei latentsust. Väide "tugev test-time scaling
  matemaatikas" ja "arvutusoptimaalne jaotus" on autorite oma ilma
  avaliku nimetajata. See on sama liik mis pakis 327: pealkiri on
  tõene ainult oma nimetaja sees, siin nimetajat ei avaldata.
- **Fakt:** autorid positsioneerivad ELM-i looped mudelite vastu,
  nimetades loopimist struktureerimata ja kontrollimatuks. Detsembri
  looped laine (GLM-5.4 pakis 326, Dory2.0 pakis 302, Grok 4.9 lubadus)
  teeb sama asja fikseeritud kordusega; ELM-i erinevus on, et korduse
  sisu genereeritakse, mitte ei korrata.
- **Tõenäoline:** dünaamiline sügavus tokeni kaupa on serveerimisele
  raske: batchi tokenid vajavad eri arvu kihte, mis lõhub fikseeritud
  kujuga kerneli eelduse. Kas kasu jääb alles päris riistvaral, on
  paperi avalikust osast vastamata.
- **Teooria:** kolm test-time scaling teed on nüüd kõrvuti: rohkem
  tokeneid (reasoning ahel), samad kihid uuesti (loop) ja uued kihid
  tokeni kaupa (ELM). Register vajab scalingu telje välja: token,
  loop või sügavus, koos sellega, kes jaotuse otsustab — mudel,
  ruuter või kasutaja effort-nupp.

## 3. Wigip Delta-1B ja Representational Assimilation: õpetaja ilma kaale kopeerimata

Representational Assimilation (Krushna Dere, Wigip Research, Zenodo
23.12) treenib juhuslikult initsialiseeritud 1,024B hübriidi ilma
globaalse backpropagationita: õpilane lõigatakse astmeteks, iga aste
õpib lokaalselt külmutatud Transformeri õpetaja esituste vastu
(Procrustes joondus, PCA k=256 sihtmärk), üks aste korraga mälus.

| Väli | Wigip Delta-1B (RA-26b) |
|---|---|
| Firma / riik | Wigip Research, üks autor, riik nimetamata |
| Release | paper 23.12.2026, kaalud HF-is |
| Arhitektuur | 24 kihti: 18 Conv1d-GRU + 6 RoPE-GQA, 75 protsenti attentionita |
| Parameetrid | 1,024B, sõnavara 151 936 |
| Õpetaja | WeiboAI/VibeThinker-1.5B, ainult treeningus, kustutatud enne hindamist, 0 kopeeritud kaalu |
| Treening | FineWeb-Edu 20,97M tokenit (10,49M RA + 10,49M seam-weld polish) |
| Juurdepääs | kaalud lahti HF-is, kood Apache 2.0 |
| Eesti keel | nimetamata, inglise proosa |

- **Fakt:** puhas 0-GBP etapp annab autori mõõtmisel held-out PPL
  155,93 sobitatud end-to-end baasjoone 248,96 vastu samal 10,49M
  tokenil, arvutusena -37,4 protsenti, tipp-VRAM 7,95 GB baasjoone
  28,51 GB vastu ehk 3,59x vähem. Shuffled-target kontroll on
  1315,55 PPL ehk sihtmärgi sisu, mitte protseduur, kannab kasu.
- **Fakt:** avaldatud checkpoint ei ole puhas RA: seam-weld polish
  lisab teise 10,49M tokenit ja tõstab VRAM-i 18,39 GB peale, PPL
  100,72. Pealkirja "zero global backpropagation" kehtib esimese
  poole kohta; teine pool on tavaline treening. Kaks etappi tuleb
  registris eraldi kirjutada, nagu pakis 327 MemKerneli salve ja
  abimudelid.
- **Fakt:** skaala on tõestus, mitte mudel: arvutusena 20,97M tokenit
  1,024B parameetri kohta on 0,020 tokenit parameetri kohta, umbes
  1000x vähem kui Chinchilla 20. Õpetaja ise on FineWeb-Edu proosal
  domeeniväline (PPL 1000,41) ja autor ütleb ise, et õpilane ei
  väida õpetajast parem olemist. Järgmine samm RA-27 lubab 50–100M
  tokenit Qwen2.5-3B õpetajaga.
- **Fakt:** RA-38 jooks tasuta Kaggle 2x T4 peal jõuab 84,48 PPL ja
  26,38 protsenti järgmise tokeni täpsuseni 56,36M tokeniga 6,76 GB
  VRAM-is. 1B mudeli eeltreening tarbijariistvaral on siin mõõdetud
  väide, mitte lubadus, aga ainult autori enda protokollil.
- **Teooria:** RA on destillatsiooni sugulane, kus kopeeritakse
  esituste geomeetriat, mitte väljundjaotust ega kaale. Litsentsi
  ahelas on see uus liik: õpetaja kaale ei ole, aga õpetaja esitused
  on treeningu sihtmärk. Register vajab päritolu välja täpsustust:
  kaalud, väljundid või esitused.

## Kokkuvõte ja loendus

Loendusmeetod: kolm 20.–23.12 katmata rida uudiste ja arXiv/HF
kontrollist, igaühel algallikas (HF kaart, projekti leht, arXiv
abstrakt, OpenAlex/Zenodo abstrakt). Uut avalikku toodet 0/3, kaalud
lahti 2/3 (LatLM MIT, Wigip HF), ainult paper 1/3 (ELM), sõltumatu
skoor 0/3, eesti keel nimetatud 0/3. Uudised: Grok 4.8 ikka
ilmumata, 3,6T treeningu algus lubatud täna 24.12 kinnituseta,
SenseNova-Decision-4B GGUF Q8 lubatud täna (pakk 313).

Järjekorda: 1072 LatLM ajakavade kiiruse ja kvaliteedi sõltumatu
mõõtmine ning eesti katse väikese tokenizeriga; 1073 ELM täisteksti
arvud ja serveerimise hind dünaamilise sügavusega; 1074 RA-27
skaala ja esituste päritolu litsentsi ahelas.

## Allikad

- LatLM-482M HF kaart: https://huggingface.co/Shawn86/LatLM-482M
- LatLM projekti leht: https://szhan311.github.io/latlm-page/
- LatLM demo Space: https://huggingface.co/spaces/Shawn86/LatLM-Demo
- ELM arXiv 2612.33003: https://asixiv.org/abs/arxiv/2612.33003
- RA OpenAlex/Zenodo: https://openalex.org/W7253993295
- Wigip Delta-1B HF kaart: https://huggingface.co/TheAIdude303/wigip-delta-1b-ra26b
