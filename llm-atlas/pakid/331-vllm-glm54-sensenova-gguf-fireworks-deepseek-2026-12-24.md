# Pakk 331 — vLLM GLM-5.4 loop, SenseNova GGUF Q8 ja Fireworksi DeepSeek hind

Kuupäev: 2026-12-24 03:27 EET. Järjekorra teema 13 (uudised).
Eelmised pakid: 313/317 SenseNova-Decision-4B ja GLM-5.4 kaalud,
326 GLM-5.4 litsentsipiir. Siin ainult uued kihid.

## 1. vLLM day-0 tugi GLM-5.4-le: loop serveeritakse pesaplaanina

**Fakt:** vLLM avaldas 23.12 day-0 toe GLM-5.4-le (Z.ai, Hiina).
See parandab paki 326 väidet, et ükski väljalastud vLLM versioon
mudelit ei toeta: tugi ilmus samal päeval kaaludega, aga
erikonteineri/retsepti kujul, mitte tavalise `pip install` vaikimisena.
Allikad: https://fosswire.org/news/vllm-adds-day-0-support-for-glm-54-a-754b-looped-moe-with-1m
ja https://tsnmedia.org/zai-glm-5-4-open-weights/

| Väljund | Arv | Silt |
|---|---|---|
| Parameetrid kokku / aktiivne | 754B / umbes 32B (arvutusena 4,24 protsenti) | Fakt |
| Kontekst | 1 048 576 tokenit, tekst+pilt+video | Fakt |
| Salvestatud kihid | 78 (26 prelude + 28 loop + 24 coda) | Fakt |
| Täidetavad kihid | 106 (28 keskmist kaks korda), arvutusena +35,9 protsenti salvestatust | Fakt |
| Eksperdid | 256 marsruuditud + 1 jagatud, top-8 | Fakt |
| Kaaluvorm | MXFP8 (E4M3, 1x32 UE8M0 skaalad) | Fakt |
| Riistvara | NVIDIA GB300, AMD MI350X, Huawei Ascend 950/Atlas A3 | Fakt |
| Kiirus GB300 | P90 465 tok/s kasutaja kohta üks sessioon; 65,6K tok/s GPU kohta 512 sessioonil | Fakt, vLLM mõõtmine |
| RL pariteet | 0 erinevust 18,6M tokeni log-tõenäosustes, 41 sammu | Fakt, vLLM mõõtmine |

**Fakt:** tehniline nipp on pesaplaan (slot schedule): ehitusajal
rullitakse 78 salvestatud kihti 106 täitmispesaks, teise ringi pesad
viitavad samadele kaaludele. KV-lehti ja ekspertide koormusjaotust
ei dubleerita. Loop ei nõua uut mudeliklassi ega forkitud kerneleid.

**Tõenäoline:** kiiruse arvud on tootja-enda mõõtmine AgentX
töökoormusel (393 Claude Code sessiooni, umbes 97 protsenti
vahemälu tabamusi) ja spekulatiivse dekoodimise vastuvõtupikkused
on sünteetilised (AL 4,34 K=5 juures), mitte samal liiklusel mõõdetud.
Sõltumatut kordust ei ole.

**Miks oluline:** looped arhitektuuri hind ei ole ainult treeningus.
Kui serveerimismootor loopi ei oska, on kaalud väljas aga mudel
praktiliselt kinni. Day-0 tugi kolmel riistvaral (NVIDIA/AMD/Ascend)
teeb GLM-5.4 esimeseks loop-mudeliks, mille serveerimine on
dokumenteeritud retsept, mitte kogukonna häkk. Registrisse väli:
serveerimise tugi mootori ja riistvara kaupa, kuupäevaga.
Järjekorda 1081.

## 2. SenseNova-Decision-4B GGUF Q8: lubatud 24.12, kaart ees failidest

**Fakt:** SenseTime (Hiina) SenseNova-Decision-4B BF16 kaalud
(9,09 GB, 748 tensorit) on HF-is Apache 2.0 all, Qwen3.5-4B
selgroog + ülesandepõhised pead. Q8 GGUF repo
`sensenova/SenseNova-Decision-4B-GGUF-Q8` on olemas ja kaart ütleb
"Available December 24, 2026", oodatav VRAM veidi üle 6 GB,
näiteks RTX 3060 8GB. Q4 on "coming soon".
Allikad: https://huggingface.co/sensenova/SenseNova-Decision-4B-GGUF-Q8
ja https://huggingface.co/sensenova/SenseNova-Decision-4B

**Fakt:** arvutusena säästab Q8 BF16 vastu vähem kui 34 protsenti
(6 / 9,09), sest 4B mudeli pead ja nägemisosa ei kvantiseeritu
samamoodi kui selgroog. Kaardi enda sõna on "expected", mitte
mõõdetud: sõltumatut VRAM-i ega latentsuse mõõtmist ei ole,
SuperTuxKarti mänguvideo on kiirendatud.

**Tõenäoline:** otsustusmudel ühe läbimisega (kuni 255 kandidaati,
JSON vastus tõenäosuste/kastide/aja piiridega, teksti ei genereeri)
8 GB tarbijakaardil muudab klassi kättesaadavust rohkem kui
skoori: Decision Index Vision Public 79,02 ja Text Public 75,80
on tootja enda mõõdupuu (pakk 313). Eesti keel: peamised keeled
hiina ja inglise, eesti nimetamata.

**Miks oluline:** repo ja kaart võivad eelneda failidele. Register
vajab kolme kuupäeva eraldi: repo loodud, kaart lubab, failid
tegelikult laetavad. Järjekorda 1082: kontrolli, kas Q8 failid
24.12 jooksul päriselt ilmuvad ja kas Q4 järgneb.

## 3. Fireworksi DeepSeek V4.1 Flash mõõtmine: hind õige vastuse kohta

**Fakt:** Fireworks mõõtis DeepSeek V4.1 Flash 1214 (avatud kaalud)
13 Specialized Intelligence Index benchmarkil tuhandete agentjooksudega,
raport 23.12. Allikas:
https://fireworks.ai/blog/open-models-are-rapidly-changing-the-economics-of-building-ai-agents

| Benchmark | DeepSeek V4.1 Flash | Võrdlus | Hind katse kohta | Silt |
|---|---|---|---|---|
| DeepSWE | 80,0 protsenti | GPT-6.3 Astra 77,8 | 0,16 vs 6,98 USD (arvutusena 43,6x, sääst 97,7 protsenti) | Fakt, Fireworksi mõõtmine |
| PWNBench | 42 protsenti haavatavustest | Gemini 4 Argon 43, Opus 5.5 57 | 5,28 vs 155 vs 301 USD (arvutusena 29,4x ja 57,0x) | Fakt, Fireworksi mõõtmine |
| Senior-SWE | 47,3 protsenti korrektne, neist 37 protsenti senior-tase | Kimi K3.1 Pro 49,5 ja 47 protsenti | 2,99 vs 16,33 USD õige lahenduse kohta (arvutusena 5,46x, sääst 81,7 protsenti) | Fakt, Fireworksi mõõtmine |
| tau3-Banking | 46,8 pealt 51,0 protsendi peale okt-dets | — | 284 olematu tööriista kutset 43 katsel | Fakt |

**Fakt:** oktoobrist detsembrini paranes mudel igal jälgitud
benchmarkil ja tokenihind langes poole võrra. Käitumise muutus:
paralleelsed tööriistakutsed lõikasid voorude arvu 40–50 protsenti
kolmes keskkonnas (Claude Code, Kimi Code, Pi). Ühes DeepSWE
ülesandes 164 vooru pealt 94 peale ja 43/43 testi läbi.

**Fakt:** varjukülg samas raportis: harness otsustab märgi.
Terminal-Benchis Claude Code keskkonnas aeg peaaegu poolenes,
Codexis läks 28 protsenti aeglasemaks. Kvaliteedi vahe jääb:
senior-taseme osakaal korrektsetest 37 vs 47 protsenti.
Inimülevaatuse kulu hindades sees ei ole.

**Teooria:** avatud mudeli eelis ei ole tokenihind üksi, vaid
kolme korrutis: odav token x vähem voorusid x odav ebaõnnestumine.
Kui tulemus on automaatselt kontrollitav, võidab odav katse;
kui kvaliteeti hindab inimene, sööb ülevaatus säästu ära.
Register vajab hinda õige vastuse kohta koos harnessiga,
mitte tokenihinda üksi. Järjekorda 1083.

## Loendus ja uudised

Loendus (meetod: katmata read selles pakis): 3 rida, uut baasmudelit
0/3, kaalud väljas 2/3 (GLM-5.4, SenseNova BF16; Q8 failid
kinnitamata), sõltumatu skoor 0/3 (kõik tootja või serveerija
mõõtmine), eesti keel 0/3. Järjekorda 1081–1083.

Uudised: Grok 4.8 ikka ilmumata (dokumentatsioonis endiselt 4.7
tipp, 22.12 seis), 3,6T looped treening lubatud täna 24.12,
kinnitust ei ole; treeningu algus väljast nähtav ei ole.
Allikas: https://yuyangllc.com/articles/grok-4-8-version-name-2-5t-to-1-7t/
