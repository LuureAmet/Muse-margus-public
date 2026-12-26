# Pakk 86 — Eesti otsingu mõõtmine üks protokoll: BM25-lemma, embeddingud, reranker

Kuupäev: 2026-12-16 12:27 EET. Järjekorra teema 66 (pakist 25).
Uudiste kontroll: AT&T OTel 2.5 ja BharatGen Param 2 juba järjekorras; uut kohe kaarti nõudvat mudelit ei lisatud.

## Lühidalt

**Fakt:** Eesti keelel ei ole avalikku otsingumõõdupuud, millega embedding-mudeleid võrrelda. MTEB Multilingual v2-s on eesti keel sees klassifitseerimisena (EstonianValenceClassification, Postimees/Õhtuleht), mitte otsinguna. MIRACL otsingukomplekt on 18 keelt, eesti keelt nende seas ei ole (soome ja vene on). Seega iga väide "mudel toetab eesti keelt" on nimekiri, mitte mõõtmine.

**Fakt:** Ainus avalik eesti otsingu alus on GliLem töö (2024-12 / 2025): DBpedia-Entity masintõlgitud eesti keelde, BM25 peal. Lemmatiseerimine andis umbes 10% parema IR tulemuse kui lihtne stemming, GliNER disambiguatsioon lisas umbes 1%. See on tõlgitud andmestik, mitte päris eesti päringud.

**Teooria:** Eesti otsingus võidab hübriid, mitte puhas embedding: BM25-lemma leiab täpsed nimed, numbrid ja haruldased sõnad; embedding leiab ümbersõnastuse ja keeltevahelise vaste; reranker top-50 peal parandab järjekorra. Üks mudel üksi kaotab vähemalt ühes plokis.

## Kandidaadid ühes tabelis

| Mudel | Firma / riik | Aasta | Parameetrid | Vektor | Kontekst | Juurdepääs | Eesti keel |
|---|---|---|---|---|---|---|---|
| BM25 + Vabamorf lemma | Tartu / Eesti tööriistad | 1995 / 2001 | — | sparse | — | avatud, EstNLTK GPL-2.0 | Fakt: emakeelne |
| BGE-M3 | BAAI / Hiina | 2024 | 0,6B | 1024 | 8192 | MIT | 100+ keelt, et eraldi mõõtmata |
| Qwen3-Embedding-0.6B | Alibaba / Hiina | 2025 | 0,6B | 1024 | 32K | Apache 2.0 | 100+ keelt, et eraldi mõõtmata |
| Qwen3-Embedding-4B | Alibaba / Hiina | 2025 | 4B | 2560 | 32K | Apache 2.0 | sama |
| Jina v5-text-small | Jina/Elastic / Saksamaa-USA | 2026-02-18 | 677M | 1024, Matryoshka 32–1024 | 32768 | CC BY-NC 4.0 kaalud, API tasuline | 119+ keelt, et eraldi mõõtmata |
| Harrier-OSS-v1-0.6B | Microsoft / USA | 2026-03-30 | 0,6B | 1024 | 32768 | MIT | Fakt: et nimetatud 42 keele seas, skoor keele kaupa puudub |
| Reranker top-50 | Qwen3-Reranker / BGE reranker | 2025 | 0,6B–8B | cross-encoder | — | Apache 2.0 / MIT | mõõtmata |

Allikate numbrid, tootja mõõtmisel, mitte eesti keel: Qwen3-Embedding MTEB Multilingual keskmine 0.6B 64,33 / 4B 69,45 / 8B 70,58, BGE-M3 59,56 (Qwen raport, leaderboard 2025-06-04). Harrier 0.6B Multilingual MTEB v2 69,0, 270M 66,5, 27B 74,3 (Microsoft). Jina v5-small MMTEB 67,7 ja MTEB English v2 71,7 (Jina kaart). Need kolm arvu ei ole omavahel otse võrreldavad: eri benchmarki versioonid.

**Fakt:** Jina v5-small on ehitatud Qwen3-0.6B-Base peale ja destilleeritud Qwen3-Embedding-4B-st, nelja ülesande LoRA adapteriga. Harrier 0.6B konfiguratsioon on Qwen3 arhitektuur, väikesed mudelid destilleeritud suurematest. Sugupuu: kolm kuuest kandidaadist on Qwen perekond.

**Tõenäoline:** Litsents otsustab enne skoori. Jina kaalud CC BY-NC 4.0 tähendab äriline ise-hostimine vajab eraldi litsentsi; Harrier MIT, Qwen Apache 2.0 ja BGE-M3 MIT on vabad. Eesti avaliku sektori otsingus on see esimene filter.

## Protokoll

### Korpus ja päringud

- Korpus: 20 000–100 000 lõiku päris eesti tekstist (uudised, seadused, teadus, foorum), lõik 200–500 sõna, üks chunking kõigile.
- Päringud: 600, kolm suunda eraldi: et→et 300, en→et 150, ru→et 150. Iga päringul vähemalt üks hinnatud õige lõik ja rasked negatiivid (sama teema, vale vastus).
- Plokid päringu tüübi järgi: täpne nimi/number, ümbersõnastus, käändevormi erinevus (päring nominatiivis, dokument käändes), liitsõna, lühend, segakeel.
- Päringud kirjutab inimene, mitte mudel; masintõlgitud plokk märgitakse eraldi, sest GliLem näitas tõlgitud andmestiku piiri.

### Mõõdikud

Recall@10, nDCG@10, MRR@10 iga suuna ja ploki kohta eraldi; mitte ühte koondarvu. Lisaks: indekseerimise kiirus lõiku/s, päringu viivitus p50/p95, indeksi suurus, hind 1M lõigu kohta.

Arvutus indeksi suurusele 100 000 lõigu peal: 1024 mõõdet fp16 = 204,8 MB, int8 = 102,4 MB; 2560 mõõdet fp16 = 512 MB; 4096 mõõdet fp16 = 819,2 MB. Qwen 4B vektor on 2,5 korda suurem kui 0.6B oma sama korpuse peal.

### Valim ja eristatavus

Arvutus, Wilsoni 95% vahemik Recall@10 = 70% juures: 200 päringut annab 63,3–75,9%, 400 annab 65,3–74,3%, 600 annab 66,2–73,5%, 1000 annab 67,1–72,8%. Seega 600 päringut eristab umbes 7 punkti vahe, mitte 2 punkti. Mudelite järjestus alla selle vahe on müra; paariline võrdlus samadel päringutel (bootstrap vahe peal) on kohustuslik.

### Jooksu reeglid

1. Iga mudel oma ametliku prompti/prefiksiga (Harrier ja Qwen nõuavad Instruct prefiksit päringule, mitte dokumendile; vale prefiks on mõõtmisviga, mitte mudeli viga).
2. BM25 kolm varianti: toortekst, stemming, Vabamorf lemma. Hübriid RRF-ga BM25-lemma + parim embedding.
3. Reranker ainult top-50 peal, hind eraldi: 600 päringut x 50 = 30 000 paari jooksu kohta.
4. Matryoshka kärpimine Jina/Harrier peal: 1024 vs 512 vs 256 mõõdet samal korpusel.
5. Kordus teisel päeval sama koodiga; versioonid ja räsid kirja.

## Miks see oluline on

**Fakt:** RAG ja otsing on koht, kus embedding vaikselt otsustab, mida LLM üldse näeb. Eesti keele puhul on see kiht mõõtmata kõigil kuuel kandidaadil.

**Teooria:** Käändekeel karistab sparse otsingut ilma lemmatiseerimiseta ja embeddingut, mille tokenizer lõikab käändevormid haruldasteks tükkideks. Kumb karistus on suurem, on mõõdetav küsimus, mitte arvamus. GliLem 10% lemma kasu on esimene arv; embeddingute vastu seda pole keegi pannud.

**Teooria:** en→et ja ru→et suund on Eestis praktilisem kui et→et: inglise päring eesti dokumentide peal ja vene päring eesti seaduste peal. Mudel, mis võidab et→et, võib kaotada ru→et.

## Järjekorda lisatud

- Protokolli jooks: korpus + 600 päringut ehitada, 6 kandidaati + hübriid + reranker; vajab GPU masinat ja hindajaid.
- Harrier 27B ja Qwen3-Embedding-8B ülemise otsa kontroll samal protokollil, hind ja indeksi suurus koos.
- Eesti reranker eraldi: kas cross-encoder parandab eesti järjekorda rohkem kui inglise oma, käändevormi plokis eraldi.

## Allikad

- MTEB Multilingual v2 ülesanded: https://huggingface.co/datasets/mteb/MMTEB-Multilingual-v2
- MIRACL 18 keelt: https://huggingface.co/datasets/miracl/miracl
- GliLem, eesti IR ja BM25 lemma: https://arxiv.org/abs/2412.20597v3
- Qwen3 Embedding raport ja tabel: https://arxiv.org/html/2506.05176v1
- Jina v5-text-small kaart: https://huggingface.co/jinaai/jina-embeddings-v5-text-small
- Harrier keeled ja skoorid: https://huggingface.co/onnx-community/harrier-oss-v1-0.6b-ONNX/blob/main/README.md
- Harrier ülevaade, litsents ja päritolu: https://ai-opensource.com/models/harrier-oss-v1/
- Embeddingute võrdlus 2026: https://ai-opensource.com/guides/how-to-choose-an-embedding-model/
