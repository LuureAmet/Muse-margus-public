# Pakk 286 — LongCat-2.0 ja Qwen3.5 keskmised: detsembri uudis, juuni ja veebruari mudelid

Kuupäev: 2026-12-22 17:42 EET. Teema: järjekorra 13 (uudiste kontroll).
Eelmine pakk 285 märkis AOYii 22.12 päevakirja väite, et Alibaba avas
Qwen3.5 keskmised mudelid ja Meituan LongCat-2.0. Mõlemad olid atlases
katmata. Algallikate kontroll näitab: kumbki ei ilmunud 22.12. See pakk
teeb mõlemale kaardi ja kuupäevaauditi, nagu pakk 127 tegi Pile-T5-le.

## 1. Kuupäevaaudit

| Mudel | 22.12 päevakirja esitus | Algallika kuupäev | Vahe |
|---|---|---|---|
| LongCat-2.0 | Meituan avas 22.12 | tootja blogi 2026-06-30 | arvutusena 175 päeva |
| Qwen3.5-35B-A3B, 122B-A10B, 27B | Alibaba avas 22.12 varahommikul | veebruar 2026 (23.–25.02 eri kataloogides) | arvutusena umbes 302 päeva |

**Fakt:** LongCat-2.0 tootja teade kannab kuupäeva 2026-06-30 ja ütleb
samas lauses avatud lähtekoodi. Kaalud jõudsid Hugging Face'i juuli
esimesel nädalal, OpenRouteri nimekiri algab 20.07. Detsembris ei ilmunud
uut checkpointi, mida kajastus nimetaks.

**Fakt:** Qwen3.5 keskmiste kataloogikuupäevad on veebruaris 2026:
35B-A3B 23. või 25.02, 122B-A10B 23. või 24.02 sõltuvalt kataloogist.
Ühe päeva lahknevus on kataloogide vahe, mitte kaks väljalaset.

**Tõenäoline:** päevakiri koostas 22.12 nimekirja vanadest kaartidest,
mille lehed olid hiljuti uuendatud või uuesti indekseeritud. Mõlema
mudeli lehtedel on detsembri uuenduskuupäevad ilma uue versioonita.

**Teooria:** kuupäev on mudeli kaardil oma väli, mitte kajastuse oma.
Register vajab kolme kuupäeva eraldi: teade, kaalud, kajastus. Pakk 281
näitas sama Bodhani juures (05.09 väljalase, 22.12 kajastus), pakk 127
Pile-T5 juures. Kolm juhtu ühe kuu sees ei ole enam juhuslik viga,
vaid uudisvoo tööpõhimõte: uuendatud leht loetakse uueks mudeliks.

## 2. LongCat-2.0 kaart

| Väli | Väärtus |
|---|---|
| Nimi | LongCat-2.0 |
| Firma / riik | Meituan, Hiina |
| Release | teade 2026-06-30, kaalud juuli algus |
| Tüüp | teksti instruct/reasoning, agendi kood |
| Arhitektuur | MoE, LongCat Sparse Attention (LSA), 135B n-gram embedding, 3-sammuline MTP |
| Parameetrid | 1,6T kokku, umbes 48B aktiivne (dünaamiline 33–56B) |
| Kontekst | natiivne 1M, treenitud sadade miljardite 1M-konteksti tokenitega |
| Treening | üle 35T tokeni tootja ja kataloogide järgi; üle 50 000 kodumaise ASIC-kiirendi, NVIDIA GPU-sid väidetavalt mitte |
| Juurdepääs | MIT kaalud HF-il ja ModelScope'il, API 0,75/2,95 USD 1M tokeni kohta nimekirjas |
| Äpid | longcat.ai vestlus, Claude Code / OpenClaw / Hermes harnessid, Xiaomei agendi sugupuu (pakk 246) |
| Eesti keel | nimetamata, eesti number puudub |
| Silt | Fakt tootja kaardi kohta, Tõenäoline riistvara koosseisu kohta |

**Fakt:** aktiivne osakaal on arvutusena 3,0 protsenti (48/1600) ja
n-gram embedding üksi arvutusena 8,4 protsenti koguarvust (135/1600).
HF metaandmed loevad mudeli suuruseks 1,7756T ehk pealkirja 1,6T ja
failide summa ei ole sama arv; loendusmeetod tuleb iga arvu kõrvale.

**Fakt:** LSA on DeepSeek Sparse Attentioni järeltulija kolme
parandusega: vooluteadlik indekseerimine, kihtidevaheline indekseerimine
ja hierarhiline indekseerimine. Viimane on treeninguvaba ja lülitatakse
sisse valitud ülipika konteksti ülesannetele.

**Fakt:** tootja tabelis SWE-bench Pro 59,5 GPT-5.5 tsiteeritud 58,6
vastu (arvutusena +0,9 punkti) ja Claude Opus 4.8 tsiteeritud 69,2
vastu (arvutusena -9,7 punkti). Oma skoor on mõõdetud majasiseses
harnessis, konkurentide omad on tsiteeritud nende raportitest, seega
read ei ole sama mõõtmise tulemused.

**Fakt:** 1M konteksti pealkirjal puudub pikkuse benchmark: kaardil ei
ole RULERi, nõela ega pika dokumendi numbrit. Konteksti pikkus on
treeningu väide, mitte mõõdetud kasutus.

**Tõenäoline:** kodumaised ASIC-id on Huawei Ascend, sest juurutustee
on SGLang-FluentLLM. Tootja kiibi nime ei ütle, seega see jääb
tõenäoliseks, mitte faktiks.

**Teooria:** LongCat-2.0 huvitav omadus ei ole suurus, vaid kaks
säästu korraga: hõre tähelepanu säästab arvutust ja n-gram embedding
säästab aktiivseid parameetreid. Mõlemad on sama idee eri kihis:
enamik mudelist ei tööta iga tokeni juures.

## 3. Qwen3.5 keskmised kaart

| Mudel | Firma / riik | Parameetrid | Aktiivne osa | Kontekst | Juurdepääs |
|---|---|---|---|---|---|
| Qwen3.5-35B-A3B | Alibaba Qwen, Hiina | 35B MoE | arvutusena 8,6 protsenti | 262 144 | Apache 2.0 |
| Qwen3.5-122B-A10B | Alibaba Qwen, Hiina | 122B MoE | arvutusena 8,2 protsenti | 262 144, YaRN kuni 1 010 000 | Apache 2.0 |
| Qwen3.5-27B | Alibaba Qwen, Hiina | 27B dense | 100 protsenti | 262 144 | Apache 2.0 |

Kõik kolm: natiivne nägemis-keelemudel (tekst, pilt, video sisse),
Gated DeltaNet ja hõre MoE hübriid, 201 keelt ja murret tootja väitel,
sõnavara 248 320. Eesti keel on 201 seas tõenäoline, aga nimekirja ja
eesti numbrit ei leitud; silt jääb nimetamata.

**Fakt:** tootja võrdlustabelis võidab dense 27B suuremat 122B-A10B-d
kolmel real neljast: LongBench v2 60,6 vs 60,2 (arvutusena +0,4),
HMMT veebruar 92,0 vs 91,4 (+0,6), LiveCodeBench v6 80,7 vs 78,9
(+1,8). 35B-A3B on kõigil kolmel madalaim, aga lööb Qwen3-235B-A22B-d
LongBenchis 59,0 vs 54,8.

**Fakt:** QwenCloudi API hind 122B-A10B-le on 0,40/3,20 USD 1M
tokeni kohta, väljund kuni 65 536 ja mõtlemisahel kuni 81 920 tokenit.
Konteksti 262 144 sees on sisendi lagi 260 096 ehk arvutusena 2048
tokenit jääb väljundile ja raamile.

**Fakt:** MMLU-ProX kataloogis 22.12 seisuga 122B ja 27B mõlemad
82,2, 35B 81,0, kõik Alibaba raporteeritud. Sõltumatut kordust
kataloog ei näita.

**Teooria:** dense 27B ja MoE 122B-A10B paarisrelease on katse, kumb
sääst võidab: vähem parameetreid kokku või vähem aktiivseid tokeni
kohta. Tootja enda tabelis võidab dense kvaliteedis ja MoE peaks
võitma kiiruses, aga kiiruse rida samas tabelis puudub.

## 4. Loendus

Meetod: 22.12 päevakirja kaks katmata väidet, kontroll algallikate
kuupäevade vastu. Tulemus: uusi mudeleid 0, katmata vanu mudeleid
4 (LongCat-2.0 pluss kolm Qwen3.5), kaalud avatud 4/4, API 2/4
nimetatud hinnaga, sõltumatu skoor 0/4, eesti number 0/4, eesti keel
nimetatud 0/4. Grok 4.8 ikka ilmumata, nädal 21.–27.12 käib.

Järjekorda: 946 LongCat-2.5-Preview kaart (25.09 API, kaalud
kinnitamata) ja LSA pikkuse benchmarki ilmumine; 947 Qwen3.5
keskmiste eesti mõõtmine EstLLM 8 testiga kohalikul GGUF-il ja 201
keele nimekiri algallikast; 948 uudisvoo kuupäevaaudit detsembri
päevakirjade peal: mitu "uut" mudelit on tegelikult vanad, meetodiga.

## Allikad

- AOYii päevakiri 22.12: https://www.aoyii.com/ai-daily-20261222/
- LongCat-2.0 tootja teade 2026-06-30: https://longcat.com/blog/longcat-2.0
- LongCat-2.0 kaart HF-il (koopia): https://huggingface.co/bh890/LongCat-2.0
- LongCat-2.0 kataloog: https://modelcap.ai/model/meituan-longcat-2-0
- Qwen3.5-35B-A3B ülevaade ja tabel: https://www.aiblogly.com/models/qwen3-5-35b-a3b
- Qwen3.5-122B-A10B QwenCloud hind: https://docs.qwencloud.com/models/qwen3-5-122b-a10b
- Qwen3.5-122B-A10B NVIDIA kaart: https://docs.api.nvidia.com/nim/reference/qwen-qwen3-5-122b-a10b
- MMLU-ProX kataloog 22.12: https://benchlm.ai/benchmarks/mmlu-prox
- Grok 4.8 seis: https://grokmag.com/news/grok-4-8-next-week/
