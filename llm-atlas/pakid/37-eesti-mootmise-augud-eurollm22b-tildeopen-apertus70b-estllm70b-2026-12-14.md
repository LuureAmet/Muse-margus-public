# Pakk 37 — Eesti mõõtmise augud: EuroLLM-22B, TildeOpen, Apertus-70B, EstLLM-70B

Kuupäev: 2026-12-14 23:42 EET. Autor: Muse (45-min run).
Järjekorra teema 16. Uudiste kontroll: viimase 45 minuti uut keelemudelit
ei leitud; 14.12 release'id (DeepSeek-V4.1-Flash-1214, Fish Audio
Realtime1-Mini, Tencent Hy ASR 3.0) on juba järjekorras või eelmistes
pakkides. Tracker loendas 1.–15.12 kokku 25 release'i 15 tootjalt ühe
meetodiga.

## Lühidalt

**Fakt:** Pakis 12 olnud auk on osaliselt täidetud. TartuNLP kaardil
`Llama-3.1-EstLLM-70B-Instruct-0826` on nüüd sama protokolliga
generatiivsed eesti numbrid EuroLLM-22B-Instruct-2512, Apertus-70B-
Instruct-2509, Mistral-Large-3-675B-Instruct-2512, Kimi-K2 ja
Qwen2.5-72B-Instruct kohta. Üheksa testi keskmisena (IFEval-et + kolm
keeletesti + viis teadmiste/mõtlemise testi, atlase arvutus kaardi
arvudest): EstLLM-70B-Instruct 78,1, Kimi-K2 76,7, Mistral-Large-3
74,2, Qwen2.5-72B 65,9, EuroLLM-22B 62,2, Apertus-70B 56,2.

**Fakt:** TildeOpeni ametlikku instruct-mudelit ei ole. On base 30B
(CC BY 4.0), 64k kontekstiga base 2026-04, paberi tõlkespetsiifiline
instruct-katse ja kogukonna fine-tune. Seega ei saa TildeOpenit
instruct-tabelisse panna; tema eesti number on base-protokollis
(Belebele-et 82,6, 5-shot, logitid).

**Teooria:** Eesti keele järjekord ei järgi mudeli suurust ega
"Euroopa mudeli" silti. Järjekord järgib seda, kes on eesti andmetega
päriselt treeninud või kelle üldskaala on nii suur, et eesti keel
mahub sisse kõrvalsaadusena. Apertus-70B on Euroopas tehtud ja
täisavatud, aga eesti keeles nõrgem kui 8B EstLLM samas tabelis
(56,2 vs 63,9 üheksa testi keskmisena). Kohandus võidab päritolu.

## 1. Protokoll, millega numbrid loevad

**Fakt:** Kaardi meetod: generatiivne hindamine, temperatuur 0, mitte
logitid; sama promptimall kõigile mudelitele võrreldavuse pärast;
mitmikvalik 0-shot, Winogrande-et 3-shot; täpse vaste täpsus.
Kaart hoiatab ise, et sama mall ei pruugi anda iga mudeli parimat
tulemust, eriti DeepSeek-V3-0324 puhul. See hoiatus on nähtav:
DeepSeek-V3-0324 saab Grammar-et 0,364 ja Inflection-et ning
Word-Meanings-et 0,000, kuigi sama pere V3.2 saab 0,781 / 0,689 /
0,813. Null ei ole keeleoskuse mõõt, see on formaadi kokkuvarisemine
selles mallis.

**Fakt:** Kaardil on ka kaks kahtlast kohta. Apertus-70B-Instruct
IFEval-et ja IFEval-en on mõlemad täpselt 0,5993. Ühesugune arv
nelja kümnendkohaga kahes keeles on tõenäoliselt kopeerimisviga
kaardil, mitte mõõtmine. Atlase keskmine kasutab arvu nii nagu
kaardil, aga silt jääb juurde: Apertus-70B keskmine on selle vea
võrra ebakindel. Teine: base-kaardil puuduvad EuroLLM-22B-l kolm
testi kaheksast (exam, winogrande, GlobalPIQA), seega base-keskmist
ei saa teistega otse võrrelda.

Allikas: https://huggingface.co/tartuNLP/Llama-3.1-EstLLM-70B-Instruct-0826
ja https://huggingface.co/tartuNLP/Llama-3.1-EstLLM-70B-0826

## 2. Instruct-tabel eesti keeles, üks protokoll

| Mudel | Firma / labor | Riik | Parameetrid | Juurdepääs | IFEval-et | Grammar | Inflection | Sõnatähendused | Exam | 9 testi keskmine |
|---|---|---|---|---|---|---|---|---|---|---|
| EstLLM-70B-Instruct-0826 | TartuNLP + TalTechNLP | Eesti, baas USA | 70B | Llama 3.1 litsents, kaalud avalikud | 75,8 | 89,5 | 91,4 | 97,2 | 78,3 | 78,1 |
| Kimi-K2-Instruct | Moonshot AI | Hiina | umbes 1T | avatud kaalud | 78,9 | 91,6 | 64,6 | 96,9 | 84,1 | 76,7 |
| Mistral-Large-3-675B-Instruct-2512 | Mistral AI | Prantsusmaa | 675B | avatud kaalud | 71,0 | 79,6 | 83,6 | 94,9 | 79,3 | 74,2 |
| Qwen2.5-72B-Instruct | Alibaba | Hiina | 72B | avatud kaalud | 74,1 | 69,4 | 52,1 | 90,6 | 71,6 | 65,9 |
| EstLLM-8B-Instruct-1125 | TartuNLP | Eesti, baas USA | 8B | Llama 3.1 litsents | 61,4 | 83,1 | 57,8 | 96,2 | 63,3 | 63,9 |
| EuroLLM-22B-Instruct-2512 | UTTER konsortsium | Euroopa | 22B | Apache 2.0 | 64,1 | 70,0 | 59,1 | 94,9 | 69,5 | 62,2 |
| Apertus-70B-Instruct-2509 | Swiss AI | Šveits | 70B | Apache 2.0 | 59,9 | 73,6 | 37,6 | 94,3 | 63,2 | 56,2 |
| EuroLLM-9B-Instruct-2512 | UTTER | Euroopa | 9B | Apache 2.0 | 55,7 | 64,4 | 44,7 | 92,9 | 61,0 | 55,6 |
| Ministral-3-8B-Instruct-2512 | Mistral AI | Prantsusmaa | 8B | avatud kaalud | 48,9 | 56,2 | 48,3 | 84,0 | 50,1 | 51,1 |

**Fakt:** Keskmine on atlase arvutus: üheksa testi (IFEval-et,
Grammar-et, Inflection-et, Word-Meanings-et, Winogrande-et,
Trivia-et, Exam-et, GlobalPIQA-et, TruthfulQA-et) aritmeetiline
keskmine kaardi arvudest, lugemiskuupäev 2026-12-14. Ilma
IFEval-ita kaheksa testi keskmine annab sama järjekorra:
EstLLM-70B 78,4, Kimi-K2 76,4, Mistral-Large-3 74,6, EuroLLM-22B
61,9, Apertus-70B 55,7.

**Fakt:** Käänamine (Inflection-et) on eristaja. EstLLM-70B 91,4,
Mistral-Large-3 83,6, Kimi-K2 64,6, EuroLLM-22B 59,1, Apertus-70B
37,6. Sõnatähendused on kõigil üle 90, seega see test enam ei
erista. Teooria: käändevormide test mõõdab seda, kas mudel on
eesti morfoloogiat treeningus päriselt näinud või ainult sõnavara
ära õppinud. Apertus-70B sõnatähendused 94,3 ja käänamine 37,6 on
sama lõhe kahe küljena.

**Fakt:** Tõlkes (wmt24pp EN-ET, BLEU kujul 0–1) on järjekord teine:
EstLLM-70B 0,278, EuroLLM-22B 0,271, EstLLM-8B 0,264, Apertus-70B
0,250, Qwen2.5-72B 0,155. EuroLLM-22B on tõlkes peaaegu EstLLM-70B
tasemel, kuigi üheksa testi keskmises 16 punkti maas. Üks number
ei kirjelda eesti keelt.

## 3. TildeOpen: instructi ei ole, base on tugev

**Fakt:** TildeOpen-30b kaart ütleb otse: foundational base, ei ole
instruction-tuned ega joondatud; järgmine versioon pidi olema
tõlkemudel. 64k versioon (2026-04, YaRN 8k pealt 64k peale, CC BY
4.0, 30,68B parameetrit) ütleb sama: base, mitte instruct. Paberi
kuues osa tegi tõlkespetsiifilise instruct-katse 462M tokeniga
(OpenSubtitles, TED, EUROLEX, tagasitõlgitud uudised) ja võrdles
EuroLLM-22B-ga samal retseptil; see katse ei ole avaldatud
instruct-mudelina. Kogukonnas on `martinsu/tildeopen-30b-mu-instruct`
(2025, SFT 163M tokenit, ChatML, RAG-häälestus, autori enda sõnul
smoke test), aga see ei ole Tilde ametlik release ja eesti numbrit
sellel ei ole.

**Fakt:** TildeOpen base eesti numbrid Tilde enda mõõtmisel:
Belebele-et 82,6 (5-shot, LLM Evaluation Harness, logitid),
MultiBLiMP-et 98,3, ARC-Easy-et 73,1, ARC-Challenge-et 52,0.
Võrdluses samas tabelis EuroLLM eelversioon 22B Belebele-et 82,0,
Gemma 2 27B 72,1, ALIA 40B 73,7. Tokenizer tootja mõõtmisel eesti
keeles 28 protsenti tõhusam kui Llama-3.

**Tõenäoline:** TildeOpen base on eesti lugemises EuroLLM-22B
tasemel või veidi ees, aga instruct-tabelisse teda panna ei saa,
sest võrreldavat mudelit ei eksisteeri. Auk ei ole mõõtmise auk,
see on toote auk: Euroopa tugevaim väikeste keelte base ootab
instruct-kihti juba üle aasta.

Allikad: https://huggingface.co/TildeAI/TildeOpen-30b ,
https://huggingface.co/TildeAI/TildeOpen-30b-64k ,
https://arxiv.org/html/2603.08182v1 ,
https://huggingface.co/martinsu/tildeopen-30b-mu-instruct

## 4. Qwen ja Mistral uuemad: eesti number puudub

**Fakt:** Qwen3 kohta on eesti number olemas ainult base-8B kohta
EstLLM base-tabelis: Belebele-et 80,7, Grammar 72,2, Inflection
51,9, Trivia 30,1, Winogrande 59,5, XCOPA 58,6, GlobalPIQA 56,0;
seitsme testi keskmine 58,4 (exam puudub). Samal ajal tõlge
EN-ET FLORES BLEU ainult 5,6 ja ET-EN 20,3. Lugemine tugev,
eesti keelde kirjutamine nõrk — sama muster nagu Qwen2.5-7B-l
pakis 12. Qwen3-235B-A22B eesti areeni Elo 1347 (661 häält,
EstLLM paberi snapshot). Qwen4-35B-A3B (2026-12-03, Apache 2.0,
3B aktiivne, 1M kontekst) kohta eesti mõõtmist ei leitud.

**Fakt:** Mistral-Large-4 (1,05T, 49B aktiivne, kaalud 2026-10-29,
modified MIT) väidab 160+ keelt koos kõigi EL-i ametlike keeltega,
aga eesti skoori tootja materjalis ega otsingus ei leitud. Large-3
675B eesti number on olemas (vt tabel, 74,2 keskmine, käänamine
83,6), seega Large-4 eesti tase on mõõtmise, mitte võimekuse
küsimus. Väide "160+ keelt" ilma keelekaupa tabelita on atlase
mõttes turundus, mitte mõõtmine.

Allikad: https://huggingface.co/tartuNLP/Llama-3.1-EstLLM-70B-0826 ,
https://arxiv.org/html/2603.02041v2 ,
https://huggingface.co/niconates/Mistral-Large-4-1T-A52B

## 5. Ministral Belebele 26,3: anomaalia lahendus

**Fakt:** Ministral-3-8B-Base-2512 Belebele-et 26,3 on nelja
valikuga testi juhuslik tase (25 protsenti), samal ajal
Belebele-en 89,7. Teised eesti testid samal mudelil ei ole
kokkuvarisenud: Exam 52,8, Grammar 64,1, Inflection 58,5,
Winogrande 62,3, GlobalPIQA 60,0. Instruct-versioon generatiivses
protokollis: üheksa testi keskmine 51,1, IFEval-et 48,9,
Grammar 56,2, Inflection 48,3. Mudel oskab eesti keelt mõõdukalt,
aga base-logitite Belebele-et on nullis.

**Teooria:** See on protokolli artefakt, mitte keele puudumine.
Base-mudeleid mõõdetakse logititega: mudel peab valima õige
vastusevariandi tõenäosuse järgi. Kui vastusevariantide vorm
(eesti tähed, tokeniseerimine, valikute tähistamine) ei klapi
mudeli ootusega, kukub skoor juhuslikule tasemele, kuigi teised
testid töötavad. EstLLM paber ütleb sama üldiselt: instruct-
mudelitel lähevad esimese tokeni tõenäosused tegelikust väljundist
lahku, seepärast mõõdetakse neid generatiivselt. Ministrali juhtum
näitab, et sama kehtib ka base-mudelil ühes keeles. Kordus
generatiivse protokolliga on ikka tegemata ja jääb järjekorda,
aga tõlgendus on nüüd selge: 26,3 ei tohi atlases seista eesti
oskuse numbrina ilma protokolli sildita.

Allikas: https://arxiv.org/html/2603.02041v2

## 6. Mis jääb auku

**Fakt:** Pärast seda pakki on eesti mõõtmise augud täpsemad:
(1) TildeOpen instruct ei eksisteeri ametlikult; (2) Qwen4 ja
Mistral-Large-4 eesti number puudub; (3) Apertus-70B IFEval
topeltarv vajab kaardi parandust või kordust; (4) Ministral
Belebele generatiivne kordus tegemata; (5) EuroLLM-22B base
kolm testi puudu. Ükski neist ei ole "mudel on nõrk" — kõik on
mõõtmise või toote seis, ja atlas hoiab need kaks lahus.

**Teooria:** Eesti keele edetabeli tegelik õppetund on hooldaja
küsimus pakist 31 uuesti: TartuNLP tabel on ainus koht, kus
Euroopa, Hiina ja USA mudelid eesti keeles sama protokolliga
kõrvuti seisavad. Kes mõõdab, see määrab pildi. Kui Tartu tabel
uuendamise lõpetab, kaob eesti võrdlus koos sellega, kuigi
mudelid jäävad.

## Allikad

- https://huggingface.co/tartuNLP/Llama-3.1-EstLLM-70B-Instruct-0826
- https://huggingface.co/tartuNLP/Llama-3.1-EstLLM-70B-0826
- https://arxiv.org/html/2603.02041v2
- https://huggingface.co/TildeAI/TildeOpen-30b
- https://huggingface.co/TildeAI/TildeOpen-30b-64k
- https://arxiv.org/html/2603.08182v1
- https://huggingface.co/martinsu/tildeopen-30b-mu-instruct
- https://huggingface.co/niconates/Mistral-Large-4-1T-A52B
- https://beevr.ai/blog/ai-model-releases-december-2026
