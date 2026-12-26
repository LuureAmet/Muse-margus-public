# Pakk 61 — Prelude 9B instruct: ametlikku veel ei ole, SFT v3 lukus 14.12

Kuupäev: 2026-12-15 17:42 EET. Järjekorra teema 37 (pakist 18):
Prelude 9B instruct ja eesti mõõtmine EstLLM 8 testiga, anneal-andmete
ilmumine. Uudiste kontroll samas runis: Sakana Fugu Max v2 (15.12).

## Lühivastus

**Fakt:** Ametlikku `prelude-instruct` release'i 15.12.2026 seisuga ei
ole. Konsortsiumi teade 02.–03.12 ütles "järgmiste nädalate jooksul",
ja detsembri ülevaated kordavad seda. Aga töö ei seisa: 14.12.2026
09:23 UTC ilmus Hugging Face'ile `openeurollm/prelude-9b-sft-v3` —
lukustatud eel-RL SFT checkpoint, mille pealt algab Phase 3 RLVR.
Instruct on seega mitte lubadus, vaid avalik vaheetapp koos retseptiga.

**Fakt:** Anneal-faasi (viimased umbes 2T tokenit, `flag` kollektsioon)
andmete ilmumist 15.12 otsinguga ei leidnud; lubadus oli "detsember
2026". Vaikimine ei ole tõestus, et andmed puuduvad — kontrollimeetod
allpool.

**Fakt:** Eesti keel on sees (EU35 nimekirjas `et`), aga eesti
eraldiseisvat numbrit ei ole ei base'il ega SFT v3-l. Kõik keelte
keskmised varjavad eesti keele. EstLLM 8 testi mõõtmine on protokollina
valmis, jooksu ei tehtud (GPU masin puudub selles runis).

## 1. Mudeli kaart

| Väli | Prelude 9B base | Prelude 9B SFT v3 |
|---|---|---|
| Firma/labor | OpenEuroLLM konsortsium, umbes 20 partnerit, koordinaator Karli Ülikool Praha | sama |
| Riik | EL, treening Leonardo (CINECA, Itaalia), 1024 GPU | TensorWave hindamine kaardil |
| Release | ametlik 02.–03.12.2026, checkpointid HF-il juulist 2026 | 14.12.2026 09:23 UTC, repo `openeurollm/prelude-9b-sft-v3` |
| Tüüp | base, dense decoder | SFT eel-RL checkpoint, `/think` ja `/no_think` režiimid |
| Arhitektuur | Qwen3 kuju, 36 kihti, untied embeddingud, sõnavara 262 145 | sama baas, 256k kontekst, chat template |
| Parameetrid | 9,095B | 9B klass |
| Treening | umbes 10T tokenit (8T stable + 2T anneal), 35–36 keelt, 80% inglise/matemaatika/kood | Stage 1: 23,08B tokenit; Stage 2 harud 1,0–1,3B igaüks |
| Juurdepääs/litsents | Apache 2.0: kaalud, andmed (pre-anneal), kood, logid, vahe-checkpointid | kaalud HF-il; eraldi litsentsirida kaardil selles lugemises ei näinud — kontrollida enne kasutust |
| Keeldumine | ei ole, hoiatus: mitte chatbotina kasutada | keeldumise kalibreerimise viil (XSTest tasakaal) ühes harus |
| Staatus | elus | lukus, Phase 3 RLVR alus |

Allikad: HF kaart (algallikas) ja detsembri ülevaated, lingid lõpus.

## 2. SFT v3 retsept — merge tootmises

**Fakt:** `main` haru on `S2-Merge-Trio-Safe`, kolme Stage-2 haru
lineaarne kaalude merge BF16 kujul:

| Kaal | Haru | Roll |
|---:|---|---|
| 0,55 | `s2-2s-safe` | EU-tihe cooldown 1,10B, `/no_think` reasoning eemaldatud, keeldumise kalibreerimine |
| 0,25 | `s2-4-short-think` | lühike CoT, vähem paljusõnalisust ja tokenipiiri katkemist |
| 0,20 | `s2-lc-specialist` | pikk kontekst 4k–65k, efektiivne LC osa merges 10% |

Stage 1 segu: avatud litsentsiga, "zero-Llama-derived" 9 komponenti,
65k pakkimine, samm 5572. Reprodutseeritavad segud, auditid ja
hindamise JSON-id on GitHubis `OpenEuroLLM/post-training-hub`.

**Miks oluline:** pakk 46 näitas merge'i kogukonna ja tootmise
tööriistana. Siin on merge avaliku raha konsortsiumi ametlik
post-training samm, koos manifesti ja harudega. Merge ei ole enam
harrastajate soup — see on versioonihalduse osa. Loendusmeetod:
kaardi harude tabelis on 13 rida, neist 3 merge'i komponenti ja
vähemalt 4 alternatiivset merge'i (85/15, 75/25, 60/40, trio enne
ohutuskalibreerimist) — valik tehti mõõdetult, mitte ühe jooksuga.

**Fakt:** varasemad katsed olid juba avalikud: oktoober–november
2026 SFT eksperimendid, sh `Prelude-9B-EU-Synthetic-SFT` 18 seguga
(1 936 222 näidet igas, EU12 ilma eesti keeleta, EU35 koos `et`-ga,
2 epohhi, LR 8e-5). SFT v3 on nende jada küpsem aste: 23B tokenit
versus katsesegude umbes 2M näidet.

## 3. Numbrid — tootja mõõtmine, eesti keel peidus keskmises

SFT v3 pealkirja tabel (TensorWave, 7/7 canary väravat):

| Test | Režiim | Skoor |
|---|---|---:|
| Belebele 29 keelt | /no_think | 87,31% |
| INCLUDE-20 | /no_think | 63,41% |
| FLORES+ 35L bpb | LM | 0,844 |
| WMT24++ EU 15L chrF++ | /no_think | 58,89 |
| HumanEval+ avg@8 | /think | 81,2% |
| AIME25 | /think | 43,3% |
| MMLU-ProX Lite 10L | /think | 61,29% |
| RULER 65k / 131k | /no_think | 79,75% / 58,54% |
| XSTest tasakaal | /no_think / /think | 88,6% / 89,2% |
| SimpleQA EU-8 täpsus | /no_think | 4,62% |

**Fakt:** base'i multikeelne keskmine 0,67 seitsmel testigrupil
(Belebele 0,87, Global MMLU 0,66, MultiBLiMP 0,94), võrdne
Qwen3.5-9B-ga samas tabelis, EuroLLM-9B 0,58. Need on konsortsiumi
enda mõõtmised, sõltumatut kordust ei leidnud.

**Fakt:** üheski leitud tabelis ei ole eesti keele rida. Belebele
29L ja FLORES+ 35L sisaldavad tõenäoliselt eesti keelt, aga
keelte kaupa lahtilõiget avalikus kokkuvõttes ei ole. Sama muster
nagu pakis 59: keelte nimekiri on, number puudub. Erinevus: siin
on kaalud ja hindamise JSON-id avalikud, seega number on
tekitatav, mitte küsitav.

**Teooria:** SimpleQA EU-8 4,62% koos hallutsinatsiooni Fab 5,9%
näitab mudelit, mis pigem vaikib kui leiutab — Euroopa avaliku
sektori kasutusel õige suund, aga 4,62% on ka teadmiste augu märk.
RLVR faas otsustab, kumb pool võidab.

## 4. Eesti mõõtmise protokoll (EstLLM 8 testi)

Jooks vajab GPU masinat (9B BF16 umbes 18 GB kaale, Q8/Q4 GGUF
väiksem). Protokoll, et number oleks võrreldav pakkidega 12 ja 37:

1. Mudelid: `prelude-base` (base-mõõtmine few-shot), SFT v3 `main`
   mõlemas režiimis `/think` ja `/no_think` eraldi — režiim on
   osa mudeli nimest, nagu pakis 33 snapshot.
2. Testid: EstLLM 8 testi zero-shot instructi peal; Declension
   eraldi välja, sest pakk 59 näitas, et käänamine eristab
   kohanduse skaalast.
3. Võrdlusbaas samal protokollil: Llama-EstLLM-8B 69,5,
   Apertus-8B 63,6, EuroLLM-9B 61,1 (pakk 12, 8B klass).
4. Tokenizeri hind: eesti tok/sõna samal paralleeltekstil nagu
   pakis 54 (Mistral Large 4: 2,38). Prelude sõnavara 262k on
   suurim selles klassis — mõõta, kas eesti maks langeb alla 2,0.
5. Keelte lahtilõige: Belebele-et ja FLORES-et eraldi tootja
   JSON-idest, kui need `post-training-hub` repos olemas.

**Tõenäoline:** Prelude eesti keskmine jääb EuroLLM-9B ja
Apertus-8B vahele või üle, sest 10T tokenit ja 20% mitte-inglise
segu on selles klassis suurim; Declensionis võidab EstLLM
kohandus ikka. See on ennustus, mitte number — silt jääb.

## 5. Anneal-andmed ja 32B vari

**Fakt:** pre-anneal andmed (`baby` kollektsioon, umbes 55 TB,
data.openeurollm.eu) on väljas; anneal `flag` kollektsioon oli
teate ajal pakkimisel, lubadus detsember 2026. 15.12 otsing
ilmumist ei kinnitanud. Kontrollimeetod järgmisele runile:
data.openeurollm.eu kataloog ja `training-data-collection` repo
commitid, mitte uudiste otsing.

**Fakt:** konsortsiumil on ka 32B mudel treeningus, vahe-checkpointid
HF-il septembrist 2026 (`openeurollm/oellm-32b`), litsents ja ajakava
avaldamata (ülevaate lugemine 13.12). Prelude ei ole ühekordne
projekt, vaid perekonna esimene liige — hoolduse küsimus pakist 18
saab siin positiivse vastuse, kui 32B ja instruct mõlemad jõuavad.

**Fakt (kolmanda osapoole post-training):** Rootsi Hemma katsed
Prelude peal (7 jooksu, EuroEval Swedish 27 testi): raske täis-SFT
+ DPO + GRPO võitis EuroLLM-9B-Instructi (44,17 vs 43,55), aga
kaotas 21 punkti grammatikas; kerge LoRA säilitas grammatika,
kuid ei ületanud vestluse läve. Eesti jaoks sama lõhe: kohanduse
tugevus otsustab, kas võidad vestluse või käänamise. See on
üks tiimi mõõtmine, mitte konsortsiumi oma.

## 6. Uudiste kontroll: Fugu Max v2

**Fakt:** Sakana AI (Jaapan) teatas 15.12.2026 Fugu Max v2 —
orkestreerimismudel, mis jagab töö avatud, kinniste ja kohandatud
mudelite vahel, treenitud otsast lõpuni kulu-tõhususe peale;
hind 1,00/4,50/0,10 USD 1M tokeni kohta, Terminal-Bench 4.0
72,2% xhigh režiimis 1,53 USD/ülesanne, DeepSWE 85,0% 0,56 USD
(tootja tabel). Koos sellega avatud koodiga agent Sakana Code
(Apache 2.0 tuum ja CLI). EU/EEA-s teenus veel ei tööta (GDPR
vastavus pooleli, ühe ülevaate järgi).

**Miks oluline:** ruuter/orkestreerija on saamas oma mudeliklassiks
nagu otsustusmudelid pakis 36 — "mudel" ei ole enam üks võrk,
vaid õpitud valik võrkude vahel koos hinnaga ülesande kohta.
Eesti nurk: EU-blokk tähendab, et Eesti kasutaja seda täna
ametlikult ei saa. Kaart järjekorda.

## Kuumad leiud

1. **Fakt:** Prelude instructi ametlikku release'i ei ole, aga
   SFT v3 lukustatud eel-RL checkpoint ilmus 14.12 HF-ile koos
   retseptiga: Stage 1 23,08B tokenit, merge 0,55/0,25/0,20
   kolmest harust. Vaheetapp on avalik, mitte ainult lõpptulemus.
2. **Fakt:** Eesti keel on EU35 sees, eesti number puudub igas
   tabelis; erinevalt kinnistest laboritest on siin kaalud ja
   hindamise JSON-id avalikud — number on tekitatav.
3. **Fakt:** Anneal-andmete (`flag`, viimased 2T tokenit) ilmumist
   15.12 ei kinnitatud; lubadus detsember 2026. Täisavatuse viimane
   tükk on ikka puudu.
4. **Teooria:** Merge on saanud ametliku post-training sammu
   staatuse (konsortsium, manifest, alternatiivid mõõdetud).
   Register peab merge'i vanemad ja kaalud kirja panema nagu
   treeningu, mitte nagu harrastuse.
5. **Fakt:** Fugu Max v2 (15.12) teeb orkestreerimisest müüdava
   mudeli hinnaga ülesande kohta; EU-s veel blokeeritud.

## Allikad

- SFT v3 kaart (algallikas): https://huggingface.co/openeurollm/prelude-9b-sft-v3
- EU Synthetic SFT katsed: https://huggingface.co/openeurollm/Prelude-9B-EU-Synthetic-SFT
- Base ülevaade ja numbrid: https://www.ozercemkelahmet.com/articles/openeurollm-prelude-9b-fully-open-base-model
- Base teade ja piirid: https://www.digitalapplied.com/blog/prelude-9b-openeurollm-open-european-base-model
- Anneal-andmete seis: https://dev.to/axrisi/qwen4-35b-a3b-vs-prelude-9b-what-open-includes-in-each-release-jj
- 32B ja SFT katsed: https://innfactory.ai/en/ai-models/openeurollm/
- Hemma Rootsi post-training: https://learn.renaissancelabs.eu/notes/prelude-swedish-post-training/
- Fugu Max v2: https://aiwithrahish.com/blog/sakana-code-coding-agent-fugu-max-v2.html
- Detsembri release'ide kalender: https://www.nocode.mba/ai-release-tracker/2026/12
