# 118 — GigaChat 4 ja AliceAI Foundation sõltumatu hindamine

Kuupäev: 2026-12-17 12:27 EET. Järjekorra teema 98 (pakist 31).
Küsimus: kas MIT/Apache väited ja tootja skoorid peavad sõltumatu
kontrolli all, ja mida tegelikult mõõdetud on.

## Lühivastus

**Fakt:** Litsentsid peavad, aga perekond ei ole ühtne. GigaChat4
708B-A41B on MIT, 37B-A4B on mitteäriline litsents eraisikutele 1.0.
AliceAI-Foundation-80B-A3B-Base on Apache 2.0. Mõlemad kaardid
nimetavad keelteks vene ja inglise keele; eesti keelt ei nimetata.

**Fakt:** Sõltumatu skoor on olemas ainult GigaChat 4-l ja ainult
vene keeles. MERA Text 2.0 tabelis (29.11.2026, 57 mudelit) on
GigaChat4-708B-A41B 7. kohal skooriga 0,553, liider Gemini 3.7 Flash
0,678. Tulemuse esitas GigaChati tiim 21.11.2026, testid on privaatsed.
Artificial Analysis, LMArena ega LiveBench kirjet 17.12 seisuga ei
leitud; kõik ingliskeelsed benchmarkid on Sberi enda jooks.

**Fakt:** AliceAI Foundationil sõltumatut skoori ei leitud. Kõik
numbrid on Yandexi sisemine taristu, vLLM, temperatuur 0. Erinevus
GigaChatist: Yandex avaldas kaks oma benchmarki (WikiWebFacts,
HardMultiQA) koos protokolliga, seega kordus on võimalik, aga
tehtud seda avalikult ei ole leitud.

**Teooria:** Kaks vastupidist avatuse viga. GigaChat annab suure
mudeli vabaks ja väikese kinni, kogukond peseb väikese litsentsi
tuletises MIT-iks. Alice annab baasi vabaks, aga arhitektuur vajab
custom koodi ja llama.cpp patchi, mis ülesvoolu ei ole jõudnud —
litsents on avatud, ökosüsteem mitte.

## Kaardid

| Mudel | Firma | Riik | Release | Parameetrid | Juurdepääs | Äpid/kasutus |
|---|---|---|---|---|---|---|
| GigaChat4-708B-A41B | Sber (ai-sage) | Venemaa | 2026-11-26 | 708B kokku, umbes 41B aktiivne, 1 048 576 kontekst | HF kaalud MIT, FP8/BF16/GGUF, base + vahecheckpointid | GigaChat assistent, AI Studio API, on-premise |
| GigaChat4-37B-A4B | Sber (ai-sage) | Venemaa | 2026-11-26 | 37B kokku, umbes 3,8–4B aktiivne, 1 048 576 kontekst | HF kaalud, Noncommercial License for individuals 1.0 | kohalik üks GPU, uurimine |
| AliceAI-Foundation-80B-A3B-Base | Yandex | Venemaa | 2026-09-21, raport arXiv 2611.34529 25.11 | 80B kokku, umbes 3B aktiivne, 262 144 kontekst | HF kaalud Apache 2.0, base, chat template teadlikult puudub | fine-tune alus, tulevane Alice reasoning mudel |
| Alice AI LLM 235B | Yandex | Venemaa | 2025-10 | 235B MoE | kinnine | Alice assistent, otsing, API |

## 1. GigaChat 4: litsentsi lõhe ja sanktsioonikiht

**Fakt:** Kümme repot, viis suuruse kohta: instruct FP8/BF16/GGUF,
base BF16, vahecheckpointid. Kõik viis 708B repot MIT (1061 baiti
standardtekst), kõik viis 37B repot mitteäriline litsents (4402
baiti, HF silt ainult license: other). Mitteäriline litsents ulatub
ka väljunditeni, mitte ainult kaaludeni, ja keelab destillatsiooni.

**Fakt:** Kaalud ilmusid enne teadet: 37B checkpointid 16.11, neli
lõplikku repot 20.11, GGUF 21.–22.11, teade AI Journey konverentsil
26.11.2026. Safetensors loendus 710,2B ja 38,3B; nimiarvud 708B ja
37B on ümardused, mõlemad tõesed eri loendusmeetodiga.

**Fakt:** Arhitektuur hübriid: 64 kihti, 48 Gated DeltaNet + 16
MLA koos DeepSeek Sparse Attentioniga, 256 marsruuditud eksperti,
8 aktiivset + 1 jagatud, sõnavara 128 256. Kontekst 1 048 576 on
YaRN faktor 32 baasilt 32 768, mitte natiivselt treenitud pikkus.
Instant ja reasoning samas checkpointis, valik päringu kaupa.

**Fakt:** MIT ei tee mudelit lääne organisatsioonile automaatselt
kasutatavaks: PJSC Sberbank on USA OFAC SDN nimekirjas alates
06.04.2022, sanktsioonid ka EL-is ja Ühendkuningriigis. Litsents ja
sanktsioon on kaks eri kihti; register peab mõlemat kandma.

**Fakt:** Litsentsi pesemine tuletises on juba toimunud (paki 73
muster). agibeliver/GigaChat4-37B-Abliterated (15.12.2026) on
mitteärilise 37B baasi tuletis, silt license: mit, 1656
allalaadimist. skyzer4ever abliterated GGUF 9,8 tuhat allalaadimist
30 päevaga. Vastunäide samas ökosüsteemis: Xylolabs Tenstorrent ja
GGUF tuletised kannavad algset mitteärilist litsentsi edasi ja
nimetavad selle kaardil. Pesemine ei ole paratamatu, see on valik.

## 2. GigaChat 4: skoorid tootja tabelis ja väljaspool

**Fakt:** Tootja tabel reasoning-režiimis: SWE-bench Verified 80,89,
BFCL v4 79,55 (tabeli parim), IFBench 80,33, LiveCodeBench v6 88,82,
Terminal-Bench 2.0 71,26 ja 2.1 69,66, GPQA Diamond 82,83, HLE
23,91, DeepSWE 35,40, tau3-Banking 18,03. Agenttestid 7 tunni
piiriga ülesande kohta. Kaardi ja raporti vahel on lahknevusi:
tau2-Bench kaardil 83,31, raportis 79,64; AIME 2025 pass@8 96,67
versus keskmine 93,33.

**Fakt:** Sama tabeli sees on vahe suur: DeepSWE 35,40 vastu
DeepSeek V4.1-Flash 74,34 ja GLM-5.3 67,26; HLE 23,91 vastu 43,42;
tau3-Banking 18,03 vastu GLM-5.3 56,00. Tugevus on vormidistsipliin
ja tööriistakutsed (BFCL, IFBench, JSONSchemaBench 99,28), nõrkus
sügav teadmine ja pikk autonoomne kood.

**Tõenäoline:** Habri analüüsi kalibreerimine (27.–29.11.2026) paneb
mudeli Artificial Analysis Intelligence Index v5.0.2 skaalal umbes
14–18 punkti ja 43.–49. kohale, sest ükski kaheksast esile toodud
benchmarkist ei kattu indeksi üheksa testiga ja mitu on küllastunud
või lekkinud. See on sildamudelite kaudu ekstrapolatsioon, mitte
mõõtmine; vahemik 12–20 on aus piir.

**Fakt:** MERA Text 2.0 on ainus leitud välisskoor: 12 privaatset
vene testi, 57 mudelit, GigaChat 4 0,553 ja 7. koht 29.11.2026
seisuga, RussianRegions testis 1. koht, Characters testis 26. koht.
Piir: tulemuse esitas tootja tiim ise ja testid on privaatsed, seega
see on pool-sõltumatu — tabel on väline, jooks on oma.

**Fakt:** llmarena.ru pime võrdlus (112 mudelit, häälte lõige
09.11.2026) mõõdab eelmist põlvkonda: GigaChat 3.5 Elo 1121 ja
7. koht, Alice AI LLM 1069 ja 20. koht, liider 1199. GigaChat 4
seal veel ei ole. Vene pime areen on olemas, uus mudel sinna
jõudmata.

## 3. AliceAI Foundation: Apache baas, kinnine ökosüsteem

**Fakt:** 80B kokku, umbes 3B aktiivne (3,75 protsenti), 48 kihti
mustriga 3 Kimi Delta Attention + 1 gated full attention, iga kihi
järel 512 eksperdiga MoE, sõnavara 129 024, kontekst 262 144.
Treenitud nullist, 17,5T tokenit üldist eeltreeningut pluss kaks
kontekstilaiendust ja reasoning/agent etapp, Muon optimeerija,
Attention Residuals. Eelmine Alice AI LLM 235B jätkas Qwen3-235B-A22B
kaaludelt; Foundation on esimene nullist avalik baas.

**Fakt:** Tootja numbrid baasina: WikiWebFacts 86,5 ja HardMultiQA
67,9 (oma uued vene faktitestid, DeepSeek-V4-Flash-Base 83,2/65,4
ja Nemotron-3-Super 72,8/54,5 vastu), CultCat 86,5, EduBench vene
74,2, ExpertFactsQA õigus 49,6. Inglise pool nõrgem: TriviaQA 79,0
vastu Nemotron 89,8, MMLU-Pro 66,8. Reasoning zero-shot pass@8:
IMO-AnswerBench 88,7, LiveCodeBench v5–v6 82,9; pass@1 LiveCodeBench
60,4. pass@k ja pass@1 vahe on siin suur ja tabelis eraldi kirjas.

**Fakt:** Ablatsioonid on raporti tugev osa: iga konfiguratsioon
treeniti nullist 2T tokeniga. HardMultiQA 51,19 baasist 56,10
andmetega, 58,00 arhitektuuriga, 60,00 hüperparameetritega.
Andmed annavad suurima sammu, arhitektuur teise. Ka ebaõnnestunud
katsed on raportis kirjas.

**Fakt:** Tuletised 17.12 seisuga on ainult kvantiseerimised:
MLX 4-bit ja GGUF Q4_K_M (48,4 GB) ühelt kogukonna autorilt,
mõlemad 22.09.2026 paiku. GGUF vajab kohandatud llama.cpp patchi,
stock llama.cpp, Ollama ja LM Studio ei ole valideeritud, patch ei
ole ülesvoolu esitatud, MTP moodul on välja jäetud. Ametlikku
instruct versiooni ei ole, chat template on teadlikult seadmata,
LoRA näide vajab nelja 80 GB GPU-d. Apache 2.0 lubab müüa
fine-tune'i, aga keegi ei ole avalikult instruct tuletist teinud,
mida otsing leiaks — puudumine otsingus ei ole tõestus, et seda ei
ole, aga ökosüsteemi hõõrdumine on dokumenteeritud.

**Fakt:** Repo sisaldab ekspordikontrolli märkuse. Koos Sberi
sanktsioonikihiga on see registri väli: litsents, sanktsioon,
ekspordimärkus eraldi ridadena.

## 4. Võrdlus ja Eesti nurk

| Kiht | GigaChat 4 | AliceAI Foundation |
|---|---|---|
| Avatud artefakt | instruct + base + vahecheckpointid, kaks suurust | ainult base, üks suurus |
| Litsents | 708B MIT, 37B mitteäriline | Apache 2.0 |
| Välisskoor | MERA Text 2.0 0,553, 7/57, oma esitus | ei leitud |
| Oma benchmark avaldatud | ei | jah, WikiWebFacts + HardMultiQA protokolliga |
| Tuletised | abliterated, GGUF, MLX, Tenstorrent, SQL LoRA | MLX ja GGUF kvant, patch ülesvoolu jõudmata |
| Keeled kaardil | vene, inglise | vene, inglise |
| Eesti keel | ei nimetata, mõõtmata | ei nimetata, mõõtmata |

**Teooria:** Vene laborid on 2026 sügisel avanud rohkem kui lääne
tipud (täis kaalud, vahecheckpointid, oma benchmarkid), aga
mõõtmine jääb oma taristusse. Avatus ilma välismõõtmiseta annab
kontrollitavuse võimaluse, mitte kontrolli. GigaChati MERA esitus
näitab, et välistabelisse minnakse siis, kui kodune keel on tugev;
inglise areenid jäetakse vahele.

**Teooria:** Eesti jaoks on mõlemad mudelid vene-inglise baasid ilma
eesti numbrita. Väärtus ei ole mudel, vaid retseptid: Alice
ablatsioonijada (andmed, arhitektuur, hüperparameetrid igaüks 2T
tokeniga) ja GigaChati vahecheckpointide avaldamine. Eesti baasi
jaoks on 2T tokeni ablatsioon ENC 8,6B tokeni kõrval võimatu
skaala, aga järjekord — andmed enne arhitektuuri — on kopeeritav.

## 5. Uudiste kontroll

17.12.2026 uudised (Titanium, Hydra 1 Flash, Live Duplex 1,
raven-1, Muse Video/Image 2, Quokka 1) on juba järjekorras või
pakis 117. Uut lipulaeva viimase 45 minuti sees ei ilmunud.

## 6. Järjekorda lisatud

405. GigaChat 4 llmarena.ru ja MERA kordus 2027-01: kas 4. põlvkond
jõuab pimedasse areeni, Elo 3.5 1121 vastu, MERA koht pärast
detsembri release'e (pakist 118).
406. AliceAI Foundation instruct tuletiste loendus HF API-ga:
base_model silt, mitu instruct/LoRA/GGUF repot, kas llama.cpp patch
jõuab ülesvoolu (pakist 118).
407. Litsentsi pesemise register tuletistes: mitteäriline vanem,
MIT silt tuletisel, allalaadimised loendusmeetodiga, GigaChat 37B
ja InkubaLM näitel (pakist 118, ühendab paki 73).

## Allikad

- https://www.epyhia.com/sber-releases-gigachat-4-708b-moe-model-under-mit-license-but
- https://bitwidth.ai/guides/gigachat-4-open-weights-on-home-iron
- https://modelbrief.app/gigachat-4/
- https://nosov.ai/library/lib-2026-11-27-for-whom-the-gigachat-bell-tolls/
- https://checkroi.ru/blog/benchmark-mera/
- https://habr.com/ru/amp/publications/1110766/
- https://huggingface.co/agibeliver/GigaChat4-37B-Abliterated
- https://huggingface.co/Xylolabs/GigaChat4-37B-A4B-Tenstorrent-Tensix
- https://arxiv.org/abs/2611.34529v1
- https://huggingface.co/yandex/AliceAI-Foundation-80B-A3B-Base/blob/main/README_en.md
- https://yandex.com/company/news/2026-09-21
- https://huggingface.co/Yamada114514/AliceAI-Foundation-80B-A3B-Base-GGUF/blob/main/README.md
- https://ai.info/daily/2026-12-17
