# Pakk 229 — TinkerBench: agent treenib mudelit; NVIDIA Dynamo 1.8 sidecar

Valmis 2026-12-20 22:57 EET. Järjekorra teema 13 (uudiste kontroll): 19.–20.12
lipulaevad on pakkides 140–228, katmata jäid kaks 18.12 release'i — mõõdupuu,
kus hinnatav on treener, ja serveerimiskiht, mis kolis mootori kõrvale.

## 1. TinkerBench (Thinking Machines Lab, 18.12.2026)

**Fakt:** 20 ülesannet Proximaliga, 10 avalikku (GitHub, Harbor Hub, HF),
10 varjatud; täiskomplekt Artificial Analysisi käes TinkerBench-AA
edetabelina. Iga ülesanne: kasutusjuht, toorandmed, 250 USD Tinkeri
krediiti, internetita. Agent valib avatud baasmudeli nimekirjast, teeb
andmetest treeningandmed, ehitab oma hindamise, treenib Tinkeril (SVG
näites LoRA) ja esitab checkpointi; lõppskoor peidetud komplektil.
Skoor on Pareto lift 0–100: kui palju fine-tune'itud mudel lükkab
jõudluse ja hinna piiri edasi, normaliseeritud hüpoteetilise täiusliku
ja 1000x odavama mudeli liftiga. Tulemus on 3 sõltumatu jooksu keskmine.
Allikas: https://thinkingmachines.ai/news/tinkerbench/

| Treener (harness) | Lift | Jõudluse kasv | Kulu langus | Tinker USD | Inferents USD | Kokku arvutusena | Aeg |
|---|---|---|---|---|---|---|---|
| GPT-6.3 Astra (Codex 0.163.0) | 31,4 | +28,2 | 29x | 242 | 32 | 274 | 6,5 h |
| Fable 5.2 (Claude Code 2.1.154) | 28,7 | +27,9 | 23x | 232 | 131 | 363 | 14,9 h |
| Opus 5.5 (Claude Code) | 26,9 | +25,5 | 19x | 224 | 36 | 260 | 9,8 h |
| GPT-6.2 Astra (Codex) | 24,6 | +21,5 | 19x | 247 | 30 | 277 | 3,7 h |
| Gemini 4 Neon (Antigravity 1.5.27) | 24,2 | +23,5 | 18x | 237 | 36 | 273 | 8,6 h |
| Haiku 5.5 (Claude Code) | 16,5 | +11,2 | 13x | 158 | 3 | 161 | 6,3 h |
| Kimi K3.1 Pro (Kimi Code 2.10.0) | 12,4 | +6,0 | 12x | 108 | 21 | 129 | 3,4 h |
| DeepSeek V4.1 Flash 1214 (OpenCode 2.5.1) | 11,1 | +6,0 | 15x | 97 | 1 | 98 | 6,3 h |
| Inkling 2 Small (OpenCode) | 11,0 | +3,9 | 11x | 145 | 1 | 146 | 10,6 h |

Tabel on tootja oma, 13 treenerist 9 rida siin; täistabel algallikas.
AA edetabel annab samadele madalamad arvud (Astra 30,5, Fable 27,2):
2 jooksu 3 asemel, oma Stirrup harness, 22 h piir — AA ütleb ise, et
arvud ei ole otse võrreldavad. Mõõdupuu omaniku ja harness'i väljad
paki 228 registrisse on siin elus näide: sama agent, sama ülesanded,
skoor liigub harness'i ja jooksude arvuga.

**Fakt (tootja väide):** parimad agendid tõstavad jõudlust keskmiselt
umbes 30 protsenti ja fine-tune'itud mudel teeb ülesande umbes 1 protsendi
frontier-mudeli inferentsikuluga; vahemik 10–218x odavam inferents.
Eelarve katse: 3 mudelit, 4 ülesannet, 10 kuni 1000 USD — skoor kasvab
kuluga, küllastumise punkti postitus ei nimeta.

**Arvutus:** kogukulu liftipunkti kohta: Astra 274/31,4 = 8,73 USD,
Fable 363/28,7 = 12,65, DeepSeek 98/11,1 = 8,83, Haiku 161/16,5 = 9,76.
Odavaim treener ei ole punkti kohta odavaim: DeepSeek kulutab eelarvest
ainult 97/250 ehk 38,8 protsenti ja jääb lifti 11,1 peale, Astra kulutab
242/250 ehk 96,8 protsenti. Aeg on oma hind: Fable 14,9 h versus Astra
6,5 h, arvutusena 2,3x, skoor madalam. Käitumise analüüs tootja sõnul:
kõrgema skooriga agendid kulutavad rohkem aega hindamisele ja andmetele,
mitte treeningule endale.

**Teooria:** see on esimene mõõdupuu atlases, kus hinnatav ei vasta,
vaid ehitab vastaja. Skoor kuulub paarile (treener + harness + eelarve),
mitte mudelile; register vajab treeneri kaardile välju: eelarve, kulutatud
osa, jooksude arv, aeg ja kas hindamine oli agendi enda ehitatud.
Eesti nurk: ükski 20 ülesandest ei ole eesti keeles nimetatud. Eesti
variant on ehitatav samal mallil: toorandmed ENC-st, peidetud hindamine
EstLLM 8 testiga, baasid EuroLLM-9B / EstLLM-8B / Qwen3.8-27B, eelarve
250 USD — aga Tinkeri hinnakiri ja eesti baaside olemasolu Tinkeril on
kontrollimata, protokoll järjekorda.

## 2. NVIDIA Dynamo 1.8.0 sidecar (18.12.2026)

**Fakt:** Dynamo on NVIDIA avatud hajutatud serveerimiskiht (ruuter,
KV-vahemälu teadlik jaotus, disaggregation). Versioon 1.8.0 lisab
sidecar-režiimi: mootor (vLLM, SGLang või TensorRT-LLM) jookseb
muutmata oma konteineris, Rust sidecar samas Kubernetes pod'is
registreerib mootori Dynamo Discovery'sse ja vahendab päringuid mootori
avaliku, semantilise versiooniga gRPC liidese kaudu. Liidesed tehti koos
mootorite tiimidega; vendor-neutraalne osa on OpenEngine (Generate,
GetLoad, SubscribeKvEvents, Abort jt), paketid crates.io peal
(vllm-proto, sglang-api-types, openengine). Vana in-process Python
backend jääb alles. Release notes: 746 merge'itud PR-i, 152 kaastöölist
alates v1.7.1.post1; mootorid vLLM 0.35.0, SGLang 1.0.0, TensorRT-LLM
1.4.0rc5. Allikad: NVIDIA tehniline blogi 18.12 (developer.nvidia.com,
pealkiri "Run Any Inference Engine in Its Own Container with a More
Modular Dynamo"), release notes https://github.com/ai-dynamo/dynamo/releases/tag/v1.8.0

**Fakt (tootja mõõtmine):** sidecar'i oma töö 200 000 tokeni päringul
2 ms, tootja sõnul umbes 0,1 protsenti 2 s TTFT-st. SemiAnalysis AgentX
koormus GB200 NVL72 peal, mudel DSV4.1 Flash: sidecar andis kõrgel
paralleelsusel 20 protsenti rohkem tokeneid kui in-process Dynamo.
Graafiku arvud umbes 820 000 versus 700 000 tok/s kiibi kohta annavad
arvutusena +17,1 protsenti, teksti 20 protsendiga täpselt ei klapi —
sama muster mis pakis 218: pealkiri ja graafik lahknevad ilma valeta,
nimetaja (paralleelsus, päringute jaotus) avaldamata.

**Fakt (release notes):** frontend'i päringute pakkimine lõikas mediaan
kliendi TTFT 62,7 protsenti CPU-küllastunud frontend'il sama läbilaske
juures. KV indeksi olek ploki kohta 139 pealt 84 baidile, arvutusena
-39,6 protsenti; vLLM sidecar'i residentmälu 1361 pealt 941 MiB peale
8,4M vahemälustatud ploki juures, arvutusena -30,9 protsenti. Router
oskab eelistada töötajat, kellel prefix on CPU mälus (kaal 0,75);
planner mängib salvestatud liikluse uuesti läbi; /v1/messages
vaikimisi sees. Audit loendab 27 breaking change'i ja HTTP 422 vigu —
sidecar on GA kolmele mootorile, aga embedding ja otsustusmudelite
endpointid on veel töös, pildi/video/heli tugi sõltub mudelist ja
mootori frontend'ist.

**Teooria:** serveerimiskiht teeb sama liigutuse mis kaitsekiht pakis
227 ja graaf pakis 213: võimekus kolib kaalude ümbert liidesesse.
Mootor ja ruuter uuenevad nüüd eraldi, hind on versioonitud leping
(OpenEngine), mille iga uus mootor peab ellu viima. Register vajab
mootori kaardile välju: liidese vorm (in-process / sidecar / oma API),
lepingu versioon, millised endpointid puuduvad (embedding, otsus) ja
kas tootja kiirusarv on graafikuga kooskõlas. Eesti keel: Dynamo ei
nimeta keeli, keelekiht elab mudelis; eesti serveerimiskatse on
EstLLM-8B vLLM sidecar'i taga versus paljas vLLM, TTFT ja tok/s samal
GPU-l — protokoll järjekorda.

## Kokkuvõte

Mõlemad release'id nihutavad hinnatavat ühikut: TinkerBenchis on ühik
treeneri eelarve ja aeg, Dynamos mootori ja ruuteri vaheline leping.
Kaalud ei muutu kummaski. Loendus: 2 kaarti, uusi mudeleid 0, mõõdupuu
1, serveerimiskiht 1; sõltumatu skoor TinkerBenchil AA kaudu olemas
(teine harness), Dynamol sõltumatut kordust ei ole. Eesti keel
nimetatud 0/2.
