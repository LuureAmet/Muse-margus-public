# Pakk 369 — LLM-jp-4.2-8B, SenseNova Decision 4B, Ada 05

Valmis 2026-12-25 07:57 EET. Järjekorra ülemine teema 13 (uued mudelid
uudistest). Uudiste kontroll: Grok 4.8 ikka ilmumata, beeta pärast jõule
(pakk 362 seis püsib); Hy4.1 flash, Kirinki, ZONOS3, MOBIUS, Neutrino-2
juba kaetud. Katmata kolm: LLM-jp-4.2-8b-thinking (25.12, Jaapani
riiklik instituut), SenseNova Decision 4B (23.12, otsustusmudel) ja
Ada 05 (24.12, 804 parameetrit). Ühine joon: kolm suurust — 8,6B,
4B ja 804 parameetrit — ja igaüks avatud litsentsiga, aga igaüks
mõõdetud ainult oma tegija mõõdupuul.

## 1. llm-jp-4.2-8b-thinking — riiklik 8B jõuab Qwen3.5-9B tasemele

| Väljad | Väärtus |
|---|---|
| Nimi | llm-jp-4.2-8b-thinking |
| Firma / riik | National Institute of Informatics (NII), Large Language Model Research and Development Center, Jaapan |
| Release | 25.12.2026, LLM-jp-4.2 seeria esimene mudel; 32B-A3B ja 33B järgnevad valmimisel |
| Tüüp | dense thinking-mudel, 8 590 200 832 parameetrit, 32 kihti, kontekst 65 536 |
| Juurdepääs | kaalud HF-is, Apache 2.0; FP8 ja GGUF samuti Apache 2.0 |
| Eesti keel | nimetamata; tugevus jaapani keel |

**Fakt (NII enda mõõtmine):** viie valdkonna (teadmised, arutlemine,
kood, juhise järgimine, agendid) üldskoor 67,14, eelmine sama suurus
llm-jp-4.1-8b-thinking 55,45, arvutusena +11,69 punkti ühe
versiooniga. Võrdluses Qwen3.5-9B 67,02 (arvutusena vahe +0,12 ehk
viik) ja NII enda eelmine lipulaev llm-jp-4.1-33b-thinking 65,16
(arvutusena 8B võidab oma 33B eelkäijat 1,98 punktiga). Paranemise
põhjusena nimetab NII RL-treeningut ja palju suuremaid treeningandmeid;
nõrk koht jääb GPQA/AIME tüüpi arutlemine granite-4.2-8b ja
Qwen3.5-9B vastu ning 27B+ mudelitest jääb maha.

**Fakt:** hindamiskomplekt on jaapanikeskne: JamC-QA, JMMLU, MMLU-ProX
(JA, EN), JGPQA Diamond, JHumanEval, M-IFEval JA, Terminal-Bench 2.1,
SWE-bench Verified, BFCL V4; seaded reasoning_effort=high,
temperature 0,8. Embedding-parameetreid on 805 306 368, arvutusena
9,37 protsenti koguarvust. NII ütleb ise, et mudel on teadus- ja
arendustööks, mitte kohe tootmisteenusesse.

**Tõenäoline:** see on Gennai liini (pakk 114) kõrval teine Jaapani
riiklik tee: mitte hange erafirmadelt, vaid instituudi enda mudel
Apache 2.0 all. Eesti nurk: sama suurusklass ja sama litsents, mis
EstLLM-8B-l oleks võrreldav; jaapani mõõdupuu näitab, kuidas väike
keel saab oma komplekti (JGPQA, JHumanEval, M-IFEval JA), eesti
vastav komplekt on alles protokolli tasemel (pakid 37, 69).

Allikad: https://www.spectrumweb.co/news/llm-jp-4-2-8b-thinking-open-weights ;
https://aisourcenow.com/feed/en/s/20261225-jp-nii-llm-jp-4-2-8b ;
https://localmodelwatch.tsuchitsuchi.com/en/2026/12/25/llm-jp-4-2-8b-thinking-gguf/

## 2. SenseNova Decision 4B — otsustusmudel, mis ei kirjuta teksti

| Väljad | Väärtus |
|---|---|
| Nimi | SenseNova Decision 4B |
| Firma / riik | SenseTime, Hiina |
| Release | 23.12.2026 kaalud ja kood, GGUF Q8/Q4 24.12 |
| Tüüp | multimodaalne otsustusmudel, 4B, Qwen3.5-4B selgroog + ülesandepead |
| Kontekst | 262 144 tokenit teksti ja visuaali peale kokku |
| Juurdepääs | Apache 2.0 kaalud ja kood; ettevõtte API 0,042 USD / 1M sisendtokenit |
| Keeled | hiina ja inglise; eesti keel nimetamata |

**Fakt:** väljund ei ole tekst, vaid üks läbimine annab tõenäosused
kuni 255 kandidaadi peale, skoori, objekti kasti või video sündmuse
alguse/lõpu koos kvaliteedipeadega (IoU hinnang). BF16 fail 9,09 GB,
Q8 GGUF 4,502 GB ja Q4 2,763 GB pluss ühine 0,672 GB
visiooniprojektor ka tekstipäringul; 8-bit vajab 6,2 GB GPU mälu,
4-bit 3,24 GB tootja andmetel.

**Fakt (tootja mõõtmine):** Decision Index 0.4.1 avalik komplekt:
üldskoor 77,41, Vision Public 79,02 (11 benchmarki), Text Public
75,80 (37 benchmarki); arvutusena üldskoor on täpselt kahe osa
keskmine (79,02 + 75,80) / 2 = 77,41, mitte kaalutud 48 benchmarki
peale. Kategooriad: Tools and Automation 90,15, Language
Understanding 77,60, Retrieval and Classification 77,28, Arts and
Human Taste 69,11, Knowledge and Reasoning 65,30 — arvutusena vahe
tugevaima ja nõrgima vahel 24,85 punkti. Sõltumatut skoori ja avaliku
edetabeli rida veel ei ole; tootja hoiatab ise, et kõrge tõenäosus ei
garanteeri õigsust ja sarnased valikud moonutavad tulemust.

**Tõenäoline:** otsustusmudelite klass (pakk 36) sai Hiina avatud
esindaja, mille API hind 0,042 USD on arvutusena 42 protsenti Gemini
Decision 2 hinnast 0,10 USD (pakk 147), aga indeksite väljaanded
erinevad ja järjestust nendest arvudest teha ei saa. Registri väli:
üldskoori valem (kahe osa keskmine vs benchmarkide kaal) iga
otsustusmudeli kaardile, muidu võrreldakse eri nimetajaid.

Allikad: https://himiao.ai/en/news/2026-12-24-sensenova-decision-4b-review ;
https://i10x.ai/news/sensenova-decision-4b-open-multimodal-decision-model-benchmarks-laptop ;
https://www.spectrumweb.co/news/sensetime-sensenova-decision-4b-open-model

## 3. Ada 05 — kõne taastamine 804 parameetriga

| Väljad | Väärtus |
|---|---|
| Nimi | Ada 05 (william8989 / Cogitamus) |
| Release | 24.12.2026, Hugging Face |
| Tüüp | kõne akustiline kodeerija-dekooder, mitte tekstist kõne |
| Parameetrid | 804 float32, üks varjatud kiht 32 neuronit, ReLU; fail 3544 baiti |
| Juurdepääs | Apache 2.0 kood ja kaalud; puhas Go 1.26+ dekooder, GPU-d ei vaja |
| Eesti keel | nimetamata; treenitud ühe inglise rääkija peal |

**Fakt:** sisend ei ole tekst, vaid akustilised mõõtmised (heli kõrgus,
faas, sagedustasemed) JSON-is 5 ms kaadritega (ada04/1 vorm); väljund
taastab WAV-i säilitades intonatsiooni ja tempo. Ada 04 56 läbimise
peale lisab Ada 05 veel 72 sobitusläbimist ülekattega akendel.
168 testlausel spektraalviga 2,8843 protsenti Ada 04 3,3584 vastu,
arvutusena -14,1 protsenti; SNR 26,00 dB, heli kõrguse viga 0,715
centi. Treening: 854 lauset ühe rääkija CMU ARCTIC SLT andmestikust;
tundmatutele häältele üldistamine testimata. Tekstist kõnet ega
häälevahetust ei tee.

**Teooria:** atlase suurusskaala alumine ots: sama päeva kolmest
mudelist on Ada 05 arvutusena umbes 10,7 miljonit korda väiksem kui
LLM-jp-4.2-8B (8,59B / 804) ja mõlemad Apache 2.0. Parameetrite arv
üksi ei ütle ülesande kohta midagi: 804 parameetrit piisab ühe hääle
akustika taastamiseks, sest raske töö teeb mõõtmiste vorm ja 128
sobitusläbimist, mitte kaalud. Registrisse: läbimiste arv ja sisendi
vorm kaalu arvu kõrvale (võrdle pakk 368 efektiivsed parameetrid).

Allikad: https://neyrolearn.cloud/en/news/william8989--ada-05/

## Kokkuvõte loendusega

Loendusmeetod: uudiste kontroll 25.12 hommikul, katmata = INDEX-is
nimega otsing 0 tabamust. Katmata 3, uut baasmudelit 2/3 (LLM-jp-4.2,
SenseNova Decision; Ada 05 on akustiline dekooder), kaalud väljas
3/3, Apache 2.0 3/3, sõltumatu skoor 0/3, eesti keel 0/3.
Järjekorda 1196–1198.
