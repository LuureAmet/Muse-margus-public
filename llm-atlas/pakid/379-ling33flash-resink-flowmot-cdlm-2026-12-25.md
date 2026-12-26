# Pakk 379 — Ling-3.3-flash kaalud väljas, ReSink parandab hübriidi mäluõmbluse, Flow-MoT pidev diffusion

Kuupäev: 2026-12-25 15:27 EET run. Järjekorra ülemine teema 13:
uued huvitava omadusega mudelid uudistest. Kolm katmata teemat.
Sildid: Fakt / Tõenäoline / Teooria täpselt. Arvud tegija või
autorite mõõtmisel, kui sõltumatut ei ole nimetatud.

## 1. Ling-3.3-flash — sihtmudel ilmus, aga teadet ei ole

Pakis 340 oli seis: mustand Ling-3.3-flash-dspark olemas, sihtmudelit
Ling-3.3-flash otsing ei leidnud. Nüüd on sihtmudel olemas.

| Väljad | Väärtus |
|---|---|
| Mudel | Ling-3.3-flash, native multimodal MoE |
| Tegija / riik | inclusionAI (Ant Group), Hiina |
| Aeg | kaalud HF-is 24.12.2026, kaart kirjutatud 25.12; ametlikku Ant Ling teadet, changelog'i, API-d ega hinda kajastuse ajal ei olnud |
| Parameetrid | kokku 564B kaardi tabelis (sissejuhatus ütleb 560B), aktiivne 25B tokeni kohta, arvutusena 4,4 protsenti koguarvust |
| Arhitektuur | hybrid-linear MoE, 72 kihti: 63 KDA + 9 compressed sparse attention, 512 marsruuditud eksperti (8 aktiivset + 1 jagatud), qwen3_moe_vit nägemistorn, sõnavara 157 184 |
| Kontekst | 1 048 576 tokenit natiivselt |
| Sisend / väljund | tekst, pilt, video sisse; tekst välja; heli ei võta |
| Juurdepääs | MIT, gated ei ole, FP8 566,7 GB 53 shardis; SGLang pildid amd64+arm64 25.12, vLLM PR ühendatud samal hommikul; soovitus 8 x 141 GB GPU või 4 x GB300 |
| Äpid / kasutus | hosted API puudub, HF inference provideri peal ei ole, hind avaldamata |
| Eesti keel | nimetamata |
| Staatus | elus, kaalud väljas, teade puudub |

**Fakt (tegija kaart):** AA Intelligence Index v5.1.1 skoor 41
Ling-3.2-flash 30 vastu, arvutusena +11 punkti ehk +36,7 protsenti
samal parameetriskaalal. Terminal-Bench-Science 0.1 19,1 pealt
39,0 protsendile, HLE Diamond 18,5 pealt 37,1 peale,
AutomationBench-AA 64,4 pealt 78,7 peale, GDP.pdf täisnõue
24,8 pealt 38,0 protsendile. AA-Omniscience hallutsinatsioon
34,7 pealt 20,8 protsendile, arvutusena -13,9 punkti ehk -40,1
protsenti, täpsus 31,8 pealt 34,0 peale.

**Fakt (piirid kaardil endal):** 41 on ainult kaardi sees
taasavaldatud graafikus, AA avalikul lehel rida kajastuse ajal ei
olnud. SkillsBench ülesannetest muudeti 32/87 ehk arvutusena
36,8 protsenti (19 hindamisrubriiki, 13 juhist/materjali),
Toolathlon 28/108 ehk arvutusena 25,9 protsenti, koodiread
jooksid Claude Code all. DSpark mustandi repo, millele quickstart
viitab, andis 25.12 kajastuse järgi 401, kuigi teine kajastus
nimetab mustandit olemasolevaks — mustandi kättesaadavus on
seega kinnitamata, mitte fakt. Kiiruse mõõtmist avalikult ei ole.

**Tõenäoline:** release järjekord on siin pööratud: mustand enne
sihtmudelit (pakk 340), kaalud enne teadet, kaart enne API-d ja
hinda. Register vajab iga release kõrvale neli kuupäeva eraldi:
mustand, kaalufail, kaart, teade/API. Üks kuupäev kaotab selle
jada. MIT ilma käibe- ja MaaS-piirita eristab Lingi GLM-5.4 ja
Mistral 5 litsentsidest samal nädalal, aga 566,7 GB FP8 ja
8 GPU soovitus tähendab, et avatus on õiguslik, mitte kodune.

## 2. ReSink — hübriidi kordussilmus tuleb ühe tokeni õmblusest

| Väljad | Väärtus |
|---|---|
| Tehnoloogia | ReSink, training-free parandus hübriid-LLM serveerimisele |
| Tegija | Mingfei Lu jt, University of Technology Sydney juhitud; arXiv 2612.32186, esitatud 19.12.2026, HF Daily #1 25.12 |
| Ulatus | 18 checkpointi, 9 hübriidperekonda (Mamba-2, Gated DeltaNet, Kimi Delta Attention + softmax attention), 7 KV eviction poliitikat, 3 hõredat ruuterit |
| Mehhanism | ainult piirtoken hinnatakse nullise lineaarse olekuga, järgmised tokenid saavad prefiksiolekud muutmata |
| Hind | alla 0,7 protsenti viivitust autorite mõõtmisel, 0 lisanduvat KV kohta, 0 erimärki, kood vLLM/SGLang muutmata mootoritesse |
| Eesti keel | nimetamata |

**Fakt (autorite mõõtmine):** põhjus on mehhanism, mitte häälestus.
Nulline algolek muudab iga piirissõna jagatud sink-võtmeks ja
nullist erinevaks sink-väärtuseks; lühikese konvolutsiooni või
rekurrentse oleku kandmine üle eviction-õmbluse kustutab selle
päästiku kihtide kaupa. Puhta attention kontrollid jäävad samades
tingimustes stabiilseks. Qwen3.8-27B PG-19 voog 1M tokeni juures
4K liikuva aknaga: ReSink perplexity 11,40, parandamata
17,44–18,67, arvutusena 1,53–1,64 korda kõrgem. Qwen3.6
24 vooru dialoogis kordussilmus 50,0 pealt 0,0 protsendile igal
voorul. Pika video puhul kõigi visuaalsete KV kirjete eemaldamisel
Video-MME 33,78 pealt 52,59 peale (arvutusena +18,81 punkti) ja
MLVU 32,07 pealt 58,77 peale (arvutusena +26,70 punkti) nulli
visuaalse KV kohaga. Mõtlemisjälje libiseva aknaga keskmine
GSM8K/MATH-500/HumanEval 67,34 pealt 72,21 peale (arvutusena
+4,87 punkti), silmus 17,2 pealt 9,2 protsendile. RULER 1M
nulli ajaloolise KV-ga: silmus 80,3 pealt 0,0 protsendile,
QA täpsus 0,7 pealt 21,3 peale.

**Fakt (vastunäide lisas):** serveerimiskatses Qwen3.5-9B,
64 päringut, LongBench 16K–24K sisend, 256 väljundipiir,
10 protsendi libisev aken: vLLM silmus 20,31 pealt 7,81 peale ja
goodput 4,52 pealt 5,67 päringule sekundis, aga SGLang silmus
20,31 pealt 23,44 peale ja goodput 5,00 pealt 4,84 peale.
Pealkirja 4,2–5,0 korda goodput ei kehti seega iga mootori ja
koormuse peal; mootor ja koormus on skoori osa.

**Tõenäoline:** hübriidi 1M kontekst ei ole üks omadus, vaid kaks
otsust: kui palju KV-d hoitakse ja kas õmblus parandatakse.
ReSink ei too kadunud fakte tagasi — RULER QA 21,3 protsenti
nulli KV-ga näitab, et stabiilsus ja täpne otsing on eri asjad.
Register vajab pika konteksti kõrvale KV eelarve, õmbluse
paranduse ja mootori väljad. Ling-3.3-flash 63 KDA kihti teeb
selle otse asjakohaseks sama päeva lipulaevale, aga kas Ling
serveerimisel sama viga näitab, on mõõtmata.

## 3. Flow-MoT — pidev diffusion võidab sama checkpointi AR versiooni

| Väljad | Väärtus |
|---|---|
| Mudel | Flow Mixture-of-Transformers (Flow-MoT), pidev diffusion keelemudel (CDLM) |
| Tegija | Yujian Chen jt; arXiv 2612.40371v1, 25.12.2026 |
| Baas | eeltreenitud Qwen3-0.6B checkpoint kohandatud, mitte nullist |
| Arhitektuur | kahevooline: kausaalne prefiksikodeerija + eraldi Transformer järgmise tokeniploki pidevate esituste ühiseks müravabastuseks |
| Dekodeerimine | Intrinsic Adaptive Commitment (IAC): kindlus müravabastuse trajektooril otsustab, mitu juhtivat tokenit kinnitatakse |
| Kaalud / litsents / API | kokkuvõttes nimetamata |
| Eesti keel | nimetamata |

**Fakt (autorite mõõtmine):** ilma next-token prediction
kontrollita HumanEval pass@1 52,44 protsenti ja GSM8K 78,85
protsenti. Kontrollrühm Qwen-SFT on sama checkpoint sama
juhisandmestikuga AR viisil peenhäälestatud: 50,61 ja 78,01.
Vahe arvutusena +1,83 ja +0,84 punkti. See on puhtam võrdlus
kui tavaline diffusion väide, sest baas ja andmed on samad,
muutub ainult genereerimise viis. Plokisuurusega B=64 ja
10 müravabastussammuga treenitud mudel annab mustandina
keskmiselt 15,97/13,98 vastuvõetud tokenit ettepaneku kohta
HumanEval/GSM8K peal range ahne kontrolliga oma NTP peaga ja
28,33/25,78 top-p kontrolli ning ühe tokeni parandusega.

**Tõenäoline:** diffusion ei pea AR mudelit asendama, et võita:
sama mudel on korraga generaator ja spekulatiivse dekodeerimise
mustand. Aga tõend lõpeb 0,6B skaalal kahel ülesandel, vahed on
alla 2 punkti ja kiiruse arvu tokenites sekundis kokkuvõttes ei
ole — vastuvõetud tokenid ettepaneku kohta ei ole veel kiirus.
Register vajab diffusion rea kõrvale kontrollrühma tüübi
(sama checkpoint/samad andmed või võõras baas), plokisuuruse,
sammude arvu ja kinnitamise reegli.

## Kokkuvõte loendusega

Loendusmeetod: kolm katmata uudist 25.12 kontrollist, igaüks ühe
kaardina; arvud tegija või autorite mõõtmisel, kui sõltumatut ei
ole nimetatud.

| Mõõt | Arv |
|---|---|
| Katmata teemasid | 3 |
| Uut baasmudelit | 1/3 (Ling-3.3-flash; ReSink parandus, Flow-MoT Qwen3-0.6B kohandus) |
| Kaalud väljas | 1/3 (Ling MIT; ReSink ja Flow-MoT kaalud nimetamata) |
| Sõltumatu skoor | 0/3 |
| Eesti keel nimetatud | 0/3 |
| Järjekorda lisatud | 1226–1228 |

**Teooria:** kolm teemat on sama küsimus kolmel kihil: mis
juhtub õmblusel. Lingi release õmblus on ajaline (mustand,
kaalud, kaart, teade eri päevadel), ReSink õmblus on mälu sees
(üks piirtoken kustutab sink'i), Flow-MoT õmblus on ploki sees
(kinnitamine otsustab, kus paralleelne mustand saab järjestikuseks
tekstiks). Register vajab iga kaardi kõrvale õmbluse väljad: mis
ühendatakse, mis võib õmblusel kaduda ja kes seda mõõtis.
Uudised: Grok 4.8 ikka ilmumata, beeta pärast jõule.

## Allikad

- Ling-3.3-flash HF kaart: https://huggingface.co/inclusionAI/Ling-3.3-flash
- Ling-3.3-flash kajastus: https://zglg.work/en/ai/news/2026-12-25-ling-3-3-flash-ships-open-weights-on-hugging-face-mit-license-564-5b-paramete
- Ling-3.3-flash teine kajastus: https://tpsreport.news/news/ling-3-3-flash-inclusionai-multimodal-moe-1m-context
- ReSink kokkuvõte: https://aigcnews.cn/papers/8f98e387334dbe5b2e579598476b632a/read
- ReSink arvud: https://chipdispatch.com/articles/1m-test-resink-holds-11-40-perplexity-and-zero-repetition-loops
- ReSink vastunäide lisast: https://developerscodex.com/resink-kv-cache-eviction/
- Flow-MoT / CDLM: https://thegistofit.app/paper/2612.40371v1
