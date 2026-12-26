# 294 — GUDRUN norra otsustusvärav ja OmniVoice GGUF 646 keelega

Valmis 2026-12-22 23:42 EET. Kaks 22.12 katmata asja: norra uudiste
relevantsusvärav otsustusmudelite klassist (pakk 36) ja aprilli
646-keele TTS-mudeli GGUF-pakend, mille keelte nimekirjas on ka eesti
keel. Ühendab pakid 36 ja 174 (otsustusmudelid ja kalibreerimine),
171 (eesti otsustusmõõtmise protokoll), 19 ja 197 (kõnemudelid),
293 (pakendi tõend).

## 1. GUDRUN (Ingriid-ai, 22.12)

**Fakt:** Hugging Face repo `Ingriid-ai/gudrun-9b-public`, avaldatud
22.12.2026 00:16 UTC. Relevantsusvärav norra uudistele: sisend on üks
relevantsusprofiil (mida organisatsioon jälgida tahab) ja üks artikkel,
väljund on üks arv `p_relevant` vahemikus 0 kuni 1. Teksti ei genereeri,
iga paar on üks forward pass. Kaart ütleb ise koha: aeglasema ja
kallima kohtuniku (suur LLM või inimene) ees, laseb läbi lugemist
väärt artiklid ja peatab ülejäänud.

| Väli | Väärtus |
|---|---|
| Baas | Qwen3.5-9B-Base, revisioon `68c46c4b3498877f3ef123c856ecfde50c39f404` |
| Meetod | LoRA rank 16 + skoorimispea, Unslothi decision-model treener |
| Küsimus peale | "Er denne saken relevant for denne relevansprofilen?" |
| Keel | norra (bokmål ja nynorsk) |
| Sisend | kuni 4096 tokenit; artikli keha lõigatakse 4000 märgi pealt, profiili kokkuvõte 800 märki, nimekirjad 25 kirjet x 200 märki |
| Testi average precision | 0,949; treenimata baas 0,441 |
| Soovitatud lävi | 0,33, esialgne, kaart käsib oma andmetel seada |
| Riistvara | CUDA GPU, laadimine ja skoorimine 30 GB mälu piiri sees bf16 peal |
| Litsents | kaalud CC BY-NC 4.0, baas Apache 2.0 |

**Fakt:** treeningu kasu on kaardil baasi vastu välja öeldud: average
precision 0,441 pealt 0,949 peale, arvutusena +0,508 punkti ehk 2,15x.
See on sama tõendivorm mis pakis 291 (nõrkus pealkirja kõrval) ja
174 (kalibreerimise kordus): lugeja näeb, mida LoRA ja pea juurde
andsid. Aga kalibreerimise arvu (ECE või sarnast) kaardil ei ole ja
lävi 0,33 on sõnaselgelt esialgne. Otsustusmudelite klassis (pakid 36,
174, 187, 188) on just kalibreerimine mõõdik, mis eristab järjestuse
tõenäosusest: AP ütleb, et asjakohased artiklid on eespool, aga mitte,
kas 0,72 tähendab 72 protsenti. Näide kaardil annab paarile 0,72 ja
0,0, läve 0,33 peal läbib üks kahest.

**Fakt:** sisendi vorm on versioonilukus. Unsloth mässib sisendi oma
prompti ja selle versioon on sisendi vormi osa: laadija keeldub teisest
versioonist kui `unsloth==2026.12.3`, kui `strict_versions=False` ei
anta. Vormistaja `gudrun/textfmt.py` kontrollib `format_id` vastavust
`gate.json` failiga. See on pakendi tõend teises vormis kui pakis 293:
mitte kaalude räsi, vaid formaadi versioon, mis keeldub vaikselt
valesti töötamast. Artikli avaldamiskuupäeva ei kasutata kunagi ja
kaart ütleb ise: mitte lõplikuks otsuseks, mitte teistele keeltele,
mitte kuupäevast sõltuvatele küsimustele; artikli tekst on
usaldusväärsuseta sisend ja prompt injection on testimata.

**Teooria:** GUDRUN on väikese keele otsustusmudeli esimene puhas
näide atlases: üks keel, üks küsimus, üks arv, baas Hiinast, pea
Norras. Eesti vaste oleks sama retsept EstLLM või Qwen baasil eesti
uudiste relevantsusele, ja paki 171 protokoll (1000 paari, täpsus ja
ECE eraldi) mõõdaks seda, mida GUDRUNi kaart mõõtmata jätab:
kalibreerimist. Register vajab otsustuskaardile välju: AP baasi
vastu, kalibreerimise arv või selle puudumine, läve päritolu
(tootja esialgne vs oma andmetel seatud) ja sisendivormi versioonilukk.

## 2. OmniVoice GGUF (Bobbykelvin, 22.12; upstream Xiaomi k2-fsa, aprill 2026)

**Fakt:** Hugging Face repo `Bobbykelvin/OmniVoice-GGUF`, avaldatud
22.12.2026 15:06 UTC. See on GGUF-pakend `omnivoice.cpp` C++17/GGML
pordile, mitte uus mudel: upstream OmniVoice (Xiaomi next-gen Kaldi
tiim k2-fsa) ilmus aprillis 2026, paper arXiv 2604.00688. Zero-shot
TTS 646 keeles, 24 kHz mono, jookseb CPU, CUDA, ROCm, Metal ja Vulkan
peal. Arhitektuur paperi järgi: diskreetne masked diffusion
(difusioon-keelemudeli stiilis) kahesuunaline Transformer, mis
kaardistab teksti otse mitme koodiraamatu akustilisteks tokeniteks,
vahepealset tekst-semantika-akustika toru ei ole. Selgroog Qwen3-0.6B
eeltreenitud kaaludest algväärtustatud. Treening 581 000 tundi ainult
avatud lähtekoodiga andmeid, arvutusena keskmiselt umbes 899 tundi
keele kohta, jaotus keeliti paperi tabelis, mitte ühtlane.

| Variant | Baas (Qwen3 0,6B) | Tokenizer (HuBERT + DAC + RVQ) | Kokku arvutusena |
|---|---|---|---|
| F32 | 2,46 GB | 734 MB | 3,19 GB |
| BF16 | 1,23 GB | 373 MB | 1,60 GB |
| Q8_0 | 656 MB | 289 MB | 945 MB |
| Q4_K_M | 407 MB | 252 MB | 659 MB |

**Fakt:** kaks faili laetakse koos ja tokenizer ei kvantiseeru
ühtlaselt: RVQ koodiraamatud ja projektsioonid jäävad F32 peale
kõigis variantides, Snake aktiveerimise alpha F32, joondamata
konvolutsioonituumad F16 Q-variantides. Arvutusena on tokenizeri osa
Q8_0 paarist 30,6 protsenti ja Q4_K_M paarist 38,2 protsenti: mida
tugevam kvantiseerimine, seda suurem osa kettal on heliosa, mida
puutuda ei tohi. Sama muster mis pakis 293 (projektor 1,65x
keelemudelist) ja pakis 139 (embedding osa): servapakendi hind ei ole
keelemudeli hind.

**Fakt:** eesti keel on 646 keele nimekirjas sees (keelte tabeli
kajastus voicedex.dev peal loetleb Estonian; upstreami tabelis on
keeliti ISO 639-3 kood ja treeningtunnid). Eesti tundide arv ja eesti
kvaliteedinumber selles runis algallikast kinnitamata: paperi
kvaliteediarvud on tootja mõõtmine, sõltumatut eesti katset ei leitud.
Hääledisaini režiim on treenitud ainult hiina ja inglise andmetel ja
üldistub teistele keeltele ebastabiilselt, häälekloonimine on
stabiilne režiim. Litsentsiahel: kood Apache 2.0, kaalud CC-BY-NC 4.0
treeningandmete piirangute pärast, GGUF teisendused kannavad sama
mitteärilist tingimust, Higgs Audio v2 koodek Apache 2.0, GGUF
tööriist MIT. Neli kihti nelja litsentsiga ühes pakendis, kitsaim
(kaalud) määrab kasutuse, nagu pakis 73.

**Teooria:** 646 keelt ühe 0,6B selgroo peal on keelekatvuse
äärmus: katvus loetakse nimekirja, mitte kvaliteedi järgi, ja eesti
keel on sees ilma eesti numbrita nagu Velvet2 24 EL keele seas pakis
284. Vahe on selles, et OmniVoice tabel annab keeliti treeningtunnid,
nii et katvuse väide on kontrollitav tundide kaupa, Velvetil keelte
osakaalu ei olnud. Register vajab keelekatvuse välja kolmes kihis:
nimekirjas sees, treeningtunnid keele kohta, mõõdetud kvaliteet keele
kohta. Eesti TTS katse protokoll (kloonimine eesti referentsiga,
arusaadavus ASR-iga tagasi mõõdetuna) läheb järjekorda.

## Kuumad leiud

1. **Fakt:** GUDRUN (22.12) on norra relevantsusvärav: Qwen3.5-9B-Base
   + LoRA rank 16 + skoorimispea, üks arv paari kohta, AP 0,949 baasi
   0,441 vastu (arvutusena 2,15x), lävi 0,33 esialgne, kalibreerimise
   arvu ei ole, sisendivorm Unsloth 2026.12.3 versioonilukus.
2. **Fakt:** OmniVoice GGUF (22.12) pakendab aprilli Xiaomi k2-fsa
   646-keele zero-shot TTS-i: Qwen3-0,6B selgroog masked diffusion
   arhitektuuris, 581k tundi avatud andmeid, Q8_0 paar arvutusena
   945 MB, millest tokenizer 30,6 protsenti; eesti keel nimekirjas
   sees, eesti number puudub.
3. **Teooria:** mõlemad on väikese keele kiht suure baasi peal: norra
   pea Hiina baasil ühe küsimusega, eesti keel 646 seas ilma
   numbrita. Register vajab otsustuskaardile kalibreerimise ja läve
   päritolu välju ning keelekatvusele kolme kihti (nimekiri, tunnid,
   mõõdetud kvaliteet).

Loendus: katmata 2 asja 22.12-st, uusi baasmudeleid 0 (üks adapter+pea,
üks GGUF-pakend), kaalud 2/2, API 0/2, äriliselt vabad 0/2 (mõlemad
CC BY-NC 4.0 kaalud Apache 2.0 baasi/koodi peal), sõltumatu skoor 0/2,
eesti keel nimekirjas 1/2, eesti number 0/2. Uudised: Grok 4.8 ikka
ilmumata, nädal 21.–27.12 käib; ülejäänud 22.12 lipulaevad pakkides
263–293.

## Järjekorda

970. GUDRUN sõltumatu kordus ja kalibreerimine: AP ja ECE norra
testil, läve 0,33 täpsus/saagis, prompt injection artikli tekstis,
eesti vaste retsept paki 171 protokolliga (pakk 294, ühendab pakid 36,
171 ja 174).
971. OmniVoice eesti katse: eesti treeningtunnid upstreami tabelist,
kloonimine eesti referentsiga, arusaadavus eesti ASR-iga tagasi,
Q8_0 vs Q4_K_M kvaliteedivahe eesti keeles (pakk 294, ühendab pakid
19, 63 ja 197).
972. Keelekatvuse kolme kihi register: nimekirjas sees, treeningtunnid
või osakaal keele kohta, mõõdetud kvaliteet keele kohta detsembri
mudelitel loendusmeetodiga (pakk 294, ühendab pakid 121, 264 ja 284).

## Allikad

- https://huggingface.co/Ingriid-ai/gudrun-9b-public
- https://huggingface.co/Bobbykelvin/OmniVoice-GGUF
- https://arxiv.org/html/2604.00688v3
- https://voicedex.dev/models/k2-fsa/tts/k2-fsa/OmniVoice
