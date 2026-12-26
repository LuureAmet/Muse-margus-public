# Pakk 116 — DictaLM 3.0 ja EstLLM ühe protokolliga: nikud versus käänamine, servamudel, peegelpilt 75/25

Kuupäev: 2026-12-17 10:57 EET run. Järjekorra teema 96 (pakist 31).
Allikad algallikatest: Dicta release leht ja tehniline raport (arXiv
2602.02104), EstLLM mudelikaardid ja paber (arXiv 2603.02041).
Uudiste kontroll: 17.12 hommiku release'id (Gemini Titanium, Hydra 1
Flash, Live 1 / Duplex 1, Guardian 1 Decider, raven-1, Parse 5.1,
Claude Duet) on juba järjekorras teemadena 355–398; uut lipulaeva
viimase tunni jooksul ei ilmunud.

## 1. Kaks perekonda kõrvuti

| Väljad | DictaLM 3.0 | EstLLM |
| --- | --- | --- |
| Tegija | DICTA mittetulundus + DDR&D / Iisraeli riiklik NLP programm | TartuNLP + TalTechNLP, rahastus Eesti keeletehnoloogia programm 2018–2027 |
| Riik / keel | Iisrael, heebrea + inglise | Eesti, eesti + inglise |
| Suurused | 1,7B / 12B / 24B | 8B (kaks baasi) / 70B |
| Baasid | Qwen3-1.7B, Nemotron Nano V2 12B (hübriid-SSM), Mistral Small 3.1 24B | Llama 3.1 8B ja 70B, Apertus 8B |
| Arhitektuurid ühes perekonnas | 3 eri baasi, üks neist hübriid-SSM | 2 baasi, mõlemad Transformer |
| CPT maht | umbes 150B tokenit release lehel, paberis umbes 100B heebrea + 30B inglise | 8B: 35,7B tokenit; 70B: umbes 60B tokenit |
| Emakeele osakaal CPT-s | 75% heebrea | 8,6B / 35,7B = 24,1% eesti (arvutus kaardilt) |
| Emakeele tokenid | umbes 100B heebrea | 8,6B eesti (ENC) |
| Kontekst | 65k tokenit natiivne, umbes 26k heebrea sõna | CPT järjestus 4096; päritud 128k kaardil kinnitamata |
| Variandid | base + instruct + thinking (1,7B ja 24B thinking), tööriistakutsed kõigil chat mudelitel | base + instruct (SFT + DPO, chat-vector merge), reasoning varianti ei ole |
| Litsents | Apache 2.0 kõigil | Llama 3.1 Community License; Apertus haru Apache 2.0 |
| Mõõdupuu | Open Hebrew LLM Leaderboard (6 ülesannet) + Hebrew Chat Leaderboard (5 ülesannet) | EstLLM 8 testi (Belebele, Exam, Grammar, Declension, Trivia, WinoGrande, XCOPA, GlobalPIQA) |
| Keelespetsiifiline ülesanne | nikud ehk vokaalimärkide lisamine | Declension / inflection ehk käänamine |
| Äpp | chat.dicta.org.il, GGUF ja Unsloth märkmikud | HF kaalud, Tehisaru Baromeeter tasumudel 70B peal |

**Fakt:** Segud on peaaegu täpne peegelpilt. Dicta CPT on 75%
emakeel ja 25% inglise; EstLLM-8B CPT on 24,1% eesti ja ülejäänu
inglise, kood ja matemaatika (Cosmopedia v2 6,9B, FineMath4+ 9,5B,
Python-Edu 3,3B, instruct korpused 7,4B). Arvutus kaardilt:
8,6 / 35,7 = 24,1%.

**Fakt:** Emakeele tokenite vahe on 11,6 korda arvutusena
(100B heebrea / 8,6B eesti). CPT kogumaht on 3,6–4,2 korda
(130–150B / 35,7B; release leht ütleb umbes 150B, paber umbes
100B + 30B — lahknevus on registris märgitud, mitte silutud).

**Teooria:** Peegelpilt ei ole valik, see on varu. Heebrea korpus
100B tokenit tuli avatud korpustest, oma veebikraapimisest,
skaneeritud raamatutest ja partnerite sisemistest andmetest.
Eesti avalik tekst on ENC 8,6B tokenit ja see on sisuliselt kogu
varu (pakk 109). Dicta saab treenida emakeele peal ja hoida
inglise 25%-ga; EstLLM peab hoidma üldvõimekuse inglise ja
matemaatika replay-ga, sest eesti osa lõpeb ühe epohhiga.
Sama retsept, vastupidine segu — piir on korpus, mitte meetod.

## 2. Morfoloogia ülesanne: kus CPT kasu koondub

**Fakt:** Nikud on Dicta tabeli kõige teravam eristaja. 1,7B
instruct nikud 52,76, sama suuruse Qwen3-1.7B (think) 2,93 —
18,0 korda arvutusena. 24B thinking 86,86, Llama-3.3-70B-Instruct
4,05 — 21,4 korda, kuigi Llama on peaaegu kolm korda suurem.
12B instruct 76,12, gemma-3-12b-it 51,78, Qwen3-14B 4,73.
Üldmudel ei tea, et ülesanne olemas on; keelemudel teab.

**Fakt:** Käänamine on EstLLM tabeli eristaja, aga pehmem.
EstLLM-8B inflection 61,9 baasi Llama-3.1-8B 58,7 vastu (+3,2
punkti arvutusena); EstLLM-70B 92,58 baasi 87,5 vastu (+5,1).
Apertus-EstLLM-8B 52,3 on oma baasi joone allpool võrreldes
Llama haruga. Eesti käänamine on valikvastuse vormis, nikud on
generatiivne: iga sõna juurde tuleb märk kirjutada. Vorm
otsustab, kui suur vahe nähtavale tuleb.

**Fakt:** Dicta base kasu koondub faktidesse ja keelde: 24B
IL-Facts +24,2 punkti (58,5 pealt 82,7 peale), keskmine +6,5
(66,0 pealt 72,5 peale), QA -1,3. 12B keskmine +12,8 (53,7 pealt
66,5 peale), Winograd +15,5. 1,7B keskmine +8,2 (43,3 pealt 51,5
peale), SNLI +21,1. Väiksem baas võidab CPT-st rohkem: +12,8 ja
+8,2 vastu +6,5 lipulaeval.

**Teooria:** Üks protokoll mõlemale perekonnale vajab generatiivset
morfoloogia plokki, mitte ainult valikvastust. Eesti pool on
Declension generatiivne vorm pakist 109 (uudissõnad, tüvemuutus);
heebrea pool on nikud. Mõõdetav ennustus: generatiivne käänamine
näitab EstLLM ja üldmudeli vahet suuremana kui 3,2–5,1 punkti,
sest valikvastus laseb üldmudelil ära arvata. Kui vahe ei kasva,
on käänamine inglise baasis juba sees ja CPT kasu on mujal.

## 3. Servamudel ja kvantiseerimine

**Fakt:** Dicta perekonna alumine ots on 1,7B instruct ja thinking,
mõeldud tarbijariistvarale; EstLLM alumine ots on 8B. Eesti
servamudelit alla 8B selles perekonnas ei ole.

**Fakt:** 16.12.2026 ilmus kogukonna GGUF DictaLM-3.0-1.7B-Instruct
Q3_K_M telefoniväljaandena: 0,94 GB, Q4_K_M 1,11 GB ei mahu
brauserilehe mällu. Importance matrix arvutati heebrea ja inglise
Vikipeedia tekstil. Perplexity kinni hoitud Vikipeedia tekstil,
12 tükki 512 tokenit: heebrea Q8_0 6,62, Q4_K_M 6,93, Q3_K_M 7,47;
inglise 10,43, 10,90, 11,34. Arvutusena Q3 tõstab heebrea
perplexity 12,8% ja inglise 8,7% Q8 vastu — emakeel maksab
kvantiseerimisel rohkem, sama muster pakist 43 eesti keele
ennustusega, siin mõõdetud.

**Teooria:** Eesti 1,7B klassi servamudel on perekonna puuduv
liige, mitte tehniline võimatus: baas Qwen3-1.7B on sama, mida
Dicta kasutas, litsents Apache 2.0, ENC 8,6B tokenit on 1,7B
mudelile mitu epohhi. Piir on kordamise piir pakist 107 (kuni
4 epohhi peaaegu tasuta) ja hooldaja valik, mitte andmed.
Dicta näitab, et servamudel ja lipulaev ühes perekonnas on
ühe CPT retsepti kolm baasi, mitte kolm projekti.

## 4. Tokenizeri hind mõlemal

**Fakt:** Dicta 65k konteksti on umbes 26k heebrea sõna, arvutusena
2,5 tokenit sõna kohta. Eesti hind on 2,26 tokenit sõna kohta
pakist 12 ja Mistral Large 4 peal 2,38 pakist 54. Mõlemad keeled
maksavad inglise vastu üle kahe korra; kontekst sõnades on pool
tokenite arvust.

**Teooria:** Kaardiväli "kontekst sõnades emakeeles" on mõlema
perekonna juures ausam kui tokenite arv. Dicta avaldab selle ise
(26k sõna), EstLLM kaart ei avalda. Register: kontekst tokenites
ja sõnades, tokenizeri hind mõõdetuna, CPT järjestuse pikkus
eraldi päritud aknast.

## 5. Üks protokoll kahele perekonnale

1. Morfoloogia generatiivselt: nikud heebrea, käänamine eesti
   uudissõnadega; 400 ülesannet, täpne vaste ja lemma skoor eraldi.
2. Faktid: IL-Facts ja Trivia-et sama vormiga, 400 küsimust.
3. Tõlge mõlemat pidi emakeel-inglise, chrF ja inimhindaja valim.
4. Kokkuvõte ja Winograd mõlemas keeles.
5. Inglise säilimine: MMLU, IFEval, MATH samadel mudelitel —
   Dicta 24B inglise tabel on olemas (MMLU 85,93, IFEval 88,17),
   EstLLM inglise rida on õhem.
6. Serva hind: Q8/Q4/Q3 perplexity emakeeles ja inglises, faili
   suurus, kiirus telefonis; imatrix emakeele tekstil versus üldine.
7. Tokenizer: tokenit sõna kohta samal tekstil, kontekst sõnades.

**Fakt:** Mõlemad perekonnad on CPT perekonnad, mitte nullist
treenitud: kolm ja kaks baasi, üks retsept. Suveräänsus on siin
korpuse, mõõdupuu ja hooldaja oma, baas on renditud — sama joon
pakkidest 95 ja 114 (Takane Cohere peal, Viridian täisavatud
erandina).

## 6. Järjekorda lisatud

- Eesti 1,7B servamudeli retsept Dicta eeskujul: Qwen3-1.7B baas,
  ENC epohhid kordamispiirini, nikud-laadne generatiivne
  käänamistest, Q3/Q4 perplexity eesti keeles (pakist 116).
- Generatiivne käänamine versus valikvastus: kas vahe kasvab
  3,2–5,1 punkti pealt nikudi 18–21 korra suunas (pakist 116).
- Dicta CPT kogumahu lahknevus 150B versus 130B ja andmete
  päritolu osakaalud: avatud, kraabitud, raamatud, partnerid
  (pakist 116).

## Allikad

- https://dicta.org.il/dicta-lm-3
- https://arxiv.org/pdf/2602.02104
- https://huggingface.co/ADVEU/DictaLM-3.0-1.7B-Instruct-Q3_K_M-GGUF
- https://huggingface.co/tartuNLP/Llama-3.1-EstLLM-8B-Instruct-1125
- https://huggingface.co/tartuNLP/Llama-3.1-EstLLM-8B-0525
- https://huggingface.co/tartuNLP/Llama-3.1-EstLLM-70B-Instruct-0826
- https://huggingface.co/tartuNLP/Llama-3.1-EstLLM-70B-0826
- https://arxiv.org/pdf/2603.02041v2
