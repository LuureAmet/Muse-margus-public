# Pakk 189 — Apertus-70B IFEval topeltarv 0,5993 ja EuroLLM-22B base augud TartuNLP tabelites

Valmis 2026-12-19 16:57 EET run. Järjekorra teema 117 (pakist 37).
Uudiste kontroll: 19.12 pealkirjad (GPT-Live-1.2, Gemini Helium,
Muse Glimmer 1.5, Anthropicu võimekuslagi, INTELLECT-4, chonk.cpp)
on pakkides 161–188 kaetud; uut katmata keelemudelit ei ilmunud.
Anthropicu Rattle (verifitseerimiskeel, mitte keelemudel) läheb
järjekorda 647.

Allikad: TartuNLP EstLLM-70B-Instruct kaart
https://huggingface.co/tartuNLP/Llama-3.1-EstLLM-70B-Instruct-0826
(loetud 19.12, crawl 22.11.2026), EstLLM-70B base kaart
https://huggingface.co/tartuNLP/Llama-3.1-EstLLM-70B-0826
(crawl 19.12.2026), eval.cards IFEval
https://eval.cards/evals/swissai-apertus-evals/ifeval ,
EuroLLM-22B blogi https://huggingface.co/blog/eurollm-team/eurollm-22b .

## 1. Topeltarv püsib

**Fakt:** TartuNLP instruct-kaardil on swiss-ai/Apertus-70B-Instruct-2509
IFEval-et 0,5993 ja IFEval-en 0,5993 — täpselt sama nelja kümnendkohaga
arv mõlemas tabelis. Parandust ega kordust 19.12 seisuga ei ole;
kaardi crawl on 22.11.2026, seega muudatust pärast seda see lugemine
ei näe.

**Fakt (loendusmeetod):** mõlemas IFEval tabelis koos esineb 19 mudelit.
Inglise ja eesti vahe (en miinus et) on neist 17-l positiivne,
mediaan 0,1796 (EuroLLM-22B-Instruct), vahemik 0,0849 (Llammas)
kuni 0,4309 (Llama-3.1-8B). Kaks erandit: Apertus-70B vahe 0,0000 ja
vana salamandra-7b-instruct vahe -0,1906 (et 0,5195, en 0,3289).

| Mudel | Firma | Riik | Parameetrid | IFEval-et | IFEval-en | Vahe |
|---|---|---|---|---|---|---|
| Apertus-70B-Instruct-2509 | Swiss AI | Šveits | 70B | 0,5993 | 0,5993 | 0,0000 |
| Apertus-8B-Instruct-2509 | Swiss AI | Šveits | 8B | 0,5484 | 0,7808 | 0,2324 |
| EuroLLM-22B-Instruct-2512 | UTTER | EL | 22B | 0,6414 | 0,8210 | 0,1796 |
| EstLLM-70B-Instruct-0826 | TartuNLP | Eesti | 70B | 0,7581 | 0,9147 | 0,1566 |
| Llama-3.3-70B-Instruct | Meta | USA | 70B | 0,7705 | 0,9281 | 0,1576 |

**Fakt:** Apertus-70B inglise arv 0,5993 on madalam kui kõigil
teistel vähemalt 8B mudelitel tabelis (järgmine madalaim
salamandra-2606 0,7588; allpool on ainult Llammas 0,4373 ja vana
salamandra-7b 0,3289) ja madalam kui tema enda 8B õe inglise skoor
0,7808, kuigi eesti skooris on 70B õest ees (0,5993 vs 0,5484).
Ükski teine perekond tabelis ei pööra suuruse järjestust keele järgi
ümber.

**Tõenäoline:** üks kahest lahtrist on kopeerimisviga ja tõenäolisemalt
inglise lahter on eesti arvu koopia. Põhjendus: eesti 0,5993 sobib
järjestusse (EuroLLM-22B 0,6414 ja Apertus-8B 0,5484 vahel), inglise
0,5993 ei sobi kuhugi. Swiss AI enda IFEval (instruction-level loose,
n=541) on eval.cards järgi Apertus 70B Instructil 80,0 protsenti;
strict on loose'ist tavaliselt madalam, aga mitte 20 punkti.
**Teooria:** õige inglise strict jääb vahemikku 0,70–0,78 ehk vahe
eesti skooriga oleks tavaline 0,10–0,18. Seda saab kinnitada ainult
kordusjooks sama promptimalliga, temperatuur 0.

## 2. Tabelis on veel vormivigu, kaart tunnistab ühte

**Fakt:** kaart hoiatab ise, et sama promptimall ei anna iga mudeli
parimat ja see puudutab eriti DeepSeek-V3-0324. Selle rea eesti
arvud: grammar-et 0,364, inflection-et 0, word-meanings-et 0,
GlobalPIQA-et 0,04 — nullid on vormi, mitte teadmise mõõt.
**Fakt:** samasuguseid üksikuid kokkuvarisemisi on tabelis veel,
hoiatuseta: EuroLLM-22B-Instruct GlobalPIQA-en 0,21 vastu et 0,51;
salamandra-7b-instruct-2606 TruthfulQA-en 0,0465 vastu et 0,2191;
Llammas GlobalPIQA-en 0 vastu et 0,01. Loendusmeetod: lahtrid, kus
inglise skoor on eesti skoorist üle 0,15 madalam samal testil;
neid on vähemalt kolm peale DeepSeeki rea.
**Teooria:** TartuNLP tabel on ühtse malli mõõtmine ja selle tugevus
(võrreldavus) on ühtlasi nõrkus: malli sobimatus loetakse mudeli
nõrkuseks. Registrisse kuulub iga arvu kõrvale malli sobivuse lipp,
muidu rändab vormiviga edasi mudeli kaardile nagu Apertuse topeltarv.

## 3. EuroLLM-22B base kolm auku püsivad, pluss terve inglise rida

**Fakt:** EstLLM-70B base kaardi eesti logits-tabelis (8 testi) on
utter-project/EuroLLM-22B-2512 real kolm kriipsu: exam-et,
winogrande-et, GlobalPIQA-et. Ülejäänud viis: belebele-et 0,8133,
grammar-et 0,9030 (tabeli parim, märgitud **0.9030*** — kolm
tärniga, vormiviga), inflection-et 0,6186, trivia-et 0,4238,
xcopa-et 0,79.
**Fakt:** inglise logits-tabelis (belebele-en, MMLU-Redux, winogrande)
EuroLLM-22B rida üldse puudub, kuigi EuroLLM-9B rida on sees.
Tõlketabelis on EuroLLM-22B sees (flores en-et 19,89, et-en 22,33).
Seega puudub base mudelil 3 eesti lahtrit ja 3 inglise lahtrit,
kokku 6 lahtrit 13-st.
**Fakt:** võrdluseks on samas tabelis kriipse ka teistel: Qwen2.5-72B
exam-et, gemma-3-27b-pt exam-et, gemma-3-12b-pt exam-et +
winogrande-et + GlobalPIQA-et, Qwen3-8B-Base exam-et. Exam-et
puudub 5 real 16-st; EuroLLM-22B on ainus, kellel puudub ka terve
inglise rida.
**Fakt:** Apertus-70B base rida puudub base tabelist samuti täielikult;
sees on ainult Apertus-8B-2509 ja tartuNLP/Apertus-EstLLM-8B-1125
(eesti CPT Apertuse peal, belebele-et 0,788, grammar-et 0,834).
70B base võrdlus EuroLLM-22B base vastu on seega TartuNLP tabelist
tegemata mõlemalt poolt.
**Tõenäoline:** augud on arvutusaja, mitte põhimõtte küsimus: puuduvad
testid on need, mida hiljem lisati (GlobalPIQA, winogrande-et
3-shot) või mis on kallid (exam-et). Täitmine vajab GPU-jooksu,
mitte uut andmestikku; järjekorda 645–646.

## 4. Mida see atlasele tähendab

**Teooria:** eesti mõõtmise pudelikael ei ole enam mudelite puudus
vaid tabeli hügieen: üks kopeeritud lahter (Apertus), vähemalt neli
vormiviga ilma liputa ja kuus tühja lahtrit ühel mudelil. Keskmine
eesti skoor pakist 37 (Apertus-70B 56,2, EuroLLM-22B 62,2) ei muutu,
aga IFEval-en lahtrit ei tohi registris kasutada enne kordust.
