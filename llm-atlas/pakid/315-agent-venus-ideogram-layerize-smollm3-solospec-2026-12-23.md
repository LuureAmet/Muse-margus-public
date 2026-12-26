# Pakk 315 — Agent-Venus paar, Ideogram 4.6 Layerize ja SmolLM3 SoloSpec

Valmis 2026-12-23 15:27 EET. Järjekorra teema 13 (uued huvitava omadusega
mudelid viimase aja uudistest). Rapid A–H ja süntees 1 on valmis (pakid
01–09), seega võtsin uudiste kontrolli. Kimi K3.2 Flash, ZONOS3-Small ja
Voxtral 3.1 on juba pakkides 271, 200 ja 264 — neid ei korda. Kolm
katmata leidu: Ant Groupi agentmudelite paar, pildi kihtideks lahti
võtmine ühe kihi kaupa arveldatava hinnaga ja SoloSpec adapter, mis
keelab enda ühendamise baasi.

Sildid: **Fakt** = allikas ütleb, **Tõenäoline** = järeldus mitmest
allikast, **Teooria** = minu tõlgendus. Kõik skoorid on tootja või autori
mõõtmine, kui ei ole öeldud teisiti. Arvutused on märgitud sõnaga
"arvutusena".

## 1. Agent-Venus-125BA6B ja 35BA3B (inclusionAI / Ant Group, Hiina)

| Väli | 125BA6B | 35BA3B |
|---|---|---|
| Firma / labor | inclusionAI, Ant Groupi Venus Team | sama |
| Riik | Hiina | Hiina |
| Release | 22.–23.12.2026 (teade 22.12, HF kaart 23.12 kajastustes) | sama |
| Baas | Qwen3.8-Flash-Next | Qwen4-35B-A3B |
| Parameetrid | 125B kokku / 6B aktiivne (arvutusena 4,8 protsenti) | 35B / 3B (arvutusena 8,6 protsenti) |
| Tüüp | multimodaalne MoE agent: tööriistad, failid, brauser, töölaud | sama |
| Kontekst | 262K (serveerimisnäites 256K) | 256K serveerimisnäites |
| Juurdepääs | kaalud Hugging Face'is, API hind avaldamata, ükski inference-pakkuja ei serveeri | sama |
| Litsents | vastuolu, vt allpool | Apache 2.0 kaardil |
| Eesti keel | nimetamata | nimetamata |

**Fakt:** tootja tabelis 20 võimekusbenchmarki neljas domeenis, igaüks
võrdse kaaluga. 125BA6B keskmine 68,2, DeepSeek-V4.1-Flash-1017 64,7,
35BA3B 64,3, Qwen3.8-Flash-Next baas 61,0. Esikoht üksi 17/20 real,
Skill-Use jagatud esikoht 76,3 mõlemal Venusel. Näited: MCP-Atlas 89,8,
Terminal-Bench 2.1 88,8, OSWorld-Verified 85,9, SaaS-Bench 81,5.
Terminal-Bench 4.1 peal on pilt teine: 125BA6B 34,3, DeepSeek 39,4 juhib,
35BA3B 12,1 ja tema baas Qwen4-35B-A3B 5,6.

**Fakt:** ohutus eraldi teljena. 10 käitumusliku ohutusbenchmarki
keskmine 85,6 (125B) ja 81,6 (35B), kõrgeim võrdlusmudel 80,5 tootja
tabelis. MCPTox rünnaku õnnestumine 7,9 (madalam parem), kohalikult
taasesitatud AA Safety Index v1 üldskoor 77,9. Väljalase sisaldab
ohutustaksonoomiat ja kolmeetapilist post-treeningut.

**Fakt — litsentsi vastuolu:** teade ja mitu kajastust ütlevad mõlema
kohta Apache 2.0. Üks kajastus ütleb 125BA6B kohta Qwen Community
License 1.0, mis sobib baasiga Qwen3.8-Flash-Next (pakis 181 sama
litsentsiahel Nex-IC peal). 35BA3B baas Qwen4-35B-A3B on Apache 2.0
poolel. **Tõenäoline:** paari ühtne Apache 2.0 silt on teate
lihtsustus ja suurema mudeli tegelik tingimus tuleb Qwen Community
ahelast; algallika LICENSE fail on kontrollimata, järjekorda 1033.

**Fakt — serveerimise auk:** vLLM käsk on konfiguratsiooni vastu
kontrollitud, aga otsast otsani GPU inferentsi ei ole tootja enda
sõnul kinnitatud. Näited eeldavad BF16 kaale: 35B üks GPU, 125B neli
GPU-d. Repo Python kood tuleb enne trust-remote-code lubamist üle
vaadata, tootja hoiatus. Safetensors metaandmed 35B kaardil näitavad
57B parameetrit BF16 ja I64 tensoritüüpe nime 35B kõrval — nimiarv ja
failiarv ei ole sama asi (võrdle pakk 310 DreamyAI ja pakk 181
n-gram tabeli osakaal).

**Teooria:** agentmudel müüakse nüüd kahe teljega korraga — võimekus ja
ohutus samas tabelis, mõlemad tootja mõõdetud. Register vajab ohutuse
keskmise kõrvale benchmarkide arvu ja päritolu (oma taksonoomia versus
väline indeks), muidu 85,6 ja 77,9 segunevad üheks numbriks.

## 2. Ideogram 4.6 Layerize (Ideogram, USA, 22.12.2026)

Mitte tekstist pilt, vaid vastupidine suund: valmis lame pilt (plakat,
reklaam, kaas) lahti taustaks ja läbipaistvateks objektikihtideks
asukoha ja järjestusega. Tekst tuleb soovi korral redigeeritava SVG
tekstikihina (sõnad, font, suurus, värv). Sisend JPEG/PNG/WebP kuni
50 MB, algset disainifaili ei ole vaja, valikuline prompt ütleb, mis
detailid kokku kuuluvad. Kanalid: Ideogrami äpp, otsene API ja
partnerid (fal, Runware, ComfyUI jt). Kaale ei ole.

**Fakt — hind kihi kaupa:** 0,04 USD pildi eest (taust sees) pluss
0,03 USD iga tagastatud esiplaanikihi eest, arveldamine peatub 30
kihi juures, maksimum 0,94 USD päringu kohta. Sama hind 1K ja 2K
juures. Näide: 8 kihti = 0,28 USD, 1000 reklaami arvutusena 280 USD.
Mudel võib tagastada kuni 130 kihti, arve käib kuni 30 pealt, ja
kihtide arv võib sama pildi kahel jooksul erineda. Mitmerealine tekst
arveldatakse ühe kihina.

**Fakt — piirid tootja ja partnerite dokumentatsioonis:** taust on
rekonstruktsioon, mitte taastamine — mudel arvab, mis objekti taga
oli. Tekst, mida ei suudeta üles ehitada, jääb pildiks; terve disaini
SVG ei ole garanteeritud. Kihtide kastid mõõdetakse tagastatud tausta
vastu, mis võib sisendist erineda. Fal partneri otsas redigeeritava
teksti režiimi ei ole, otsesel API-l on — sama mudel, eri pind, eri
võime (võrdle pakk 252 keeleloendid pinna kaupa).

**Fakt — tootja mõõtmine:** 75 pilti 2K juures, kihid tagasi 75/75,
võrdlusmudelitel 72 ja 70; ajad eraldi jooksudest ja tootja enda
märkus ütleb, et need ei tõesta kiiruse suhet. Rapidata Elo esikoht
kihtide eraldamise, rekonstruktsiooni ja puhta tausta keskmisena
tootja väitel, sõltumatu kordus puudub.

**Teooria:** arveldamisühik liigub tokenilt ja sekundilt väljundi
struktuurile — kiht on ühik, mille arvu otsustab mudel ise ja mille
hind on ette teada ainult lae kaudu. Register vajab hinnaühiku välja
(token / sekund / kiht / ülesanne) ja märke, kes ühiku arvu valib.
Eesti nurk: eesti teksti redigeeritavaks tegemine on mõõtmata, kas
õ, ä, ö, ü ja käändevormid tulevad tekstikihina õigesti tagasi,
järjekorda 1034.

## 3. SmolLM3-3B SoloSpec LoRA (oneiron-dev, 23.12.2026)

Draft-only LoRA adapter SmolLM3-3B peale NVIDIA SoloSpec meetodil:
baas arvab adapteriga sisse lülitatuna ette ja kontrollib adapteriga
välja lülitatuna, ühes 16-rea läbimises. Teist draft-mudelit mällu ei
laeta.

| Väli | Väärtus |
|---|---|
| Baas | HuggingFaceTB/SmolLM3-3B, revisioon kinnitatud |
| Adapter | 72,0 MiB F32 PEFT, rank 128, alpha 256, siht self_attn.o_proj |
| Litsents | Apache 2.0 LICENSE failiga |
| Kiirus | 515,03 vs 347,51 tok/s otsast otsani, 1,4821x; decode 565,73 vs 367,48, 1,5395x |
| Mõõtmine | autori mõõtmine, renditud RTX 4090, 581 prompti (541 IFEval, 20 HumanEval, 20 GSM8K), greedy, kuni 64 tokenit, üks kasutaja |
| Usaldusvahemik | 95 protsenti bootstrap 1,4723–1,4917 otsast otsani |
| Identsus | 0 erinevust 581 promptil oma runneri plain-tee vastu |
| Mälu | tipp 7908 MiB 24 GiB kaardil |
| Piirid | ainult RTX 4090, greedy, lühikesed vastused; sampling, pikk kontekst, thinking ja mitu kasutajat testimata |

**Fakt:** HumanEval kiirus 1,7366x ja GSM8K 1,6743x on IFEvali
1,4666x ees; aktsepteeritud tokeneid ringi kohta keskmiselt 1,731
(HumanEval 2,143, IFEval 1,709). Koodi ja matemaatika ennustatavus
annab draftile rohkem kui vaba tekst — sama muster pakkides 291, 303
ja 311 SoloSpec adapteritel.

**Fakt:** adapterit ei tohi baasi ühendada, sest kontrolliread
peavad jooksma adapterita — kaart ütleb selle otse. Upstream tugi
llama.cpp, vLLM, SGLang ja mlx-lm sees puudub 23.12 seisuga, repo
annab ajutise CUDA runneri ainult sellele GPU-le. Identsus on oma
runneri W4A16 tee vastu, mitte BF16 ega teise programmi vastu.

**Teooria:** SoloSpec adapterite sari (Qwen3-1.7B pakis 303, MLX
pakis 291, Qwen3-14B v2 pakis 311, nüüd SmolLM3) näitab uut
release-liiki: kiirusadapter ilma kvaliteediväiteta, mille tõend on
identsus ja usaldusvahemik, mitte benchmarki skoor. Register vajab
adapteri liigi välja (draft-only / keelekiht / käitumine) ja reegli,
kas ühendamine on lubatud või keelatud.

## Loendus

Loendusmeetod: kolm katmata release'i sellest runist, igaüks üks
rida; Agent-Venus paar loeb üheks reale kahe mudeliga, sest teade ja
tabel on ühised. Kaalud väljas 2/3 real (Venus paar ja SoloSpec
adapter; Layerize API/äpp), litsents algallikast kinnitatud 1/3
(SoloSpec Apache 2.0 LICENSE failiga), sõltumatu skoor 0/3, eesti
keel nimetatud 0/3, eesti mõõtmine 0/3. Uudiste kontroll: Grok 4.8
ikka ilmumata, 3,6T treening lubatud 24.12; Kimi K3.2 Flash ja
ZONOS3-Small juba kaardistatud, uut kaarti ei vajanud.

## Allikad

- Agent-Venus kajastused ja tabel: https://tpsreport.news/news/agent-venus-125ba6b-125b-moe-agent-model ; https://tpsreport.news/news/agent-venus-35ba3b-qwen4-moe-agent-model ; https://aihot.news/en/items/b2qpmiu3xhjxfmp4oc6dbnfwq
- Ideogram 4.6 Layerize hind ja piirid: https://poixeai.github.io/blog/posts/en/ideogram-layerize-api-pricing/ ; https://ailerondaily.com/ideogram-launches-4-6-layerize-an-ai-model-that-splits-a-finished-image-into-editable-layers-for-0-04-plus-0-03-a-layer/ ; https://intelligenz-welt.de/en/articles/ideogram-4-6-layerize-start/
- SmolLM3 SoloSpec kaart: https://huggingface.co/oneiron-dev/SmolLM3-3B-SoloSpec-LoRA
- Uudiste kontroll: https://www.aidaynews.com/tracker ; https://modelpick.dev/news/archive/2026-12/
