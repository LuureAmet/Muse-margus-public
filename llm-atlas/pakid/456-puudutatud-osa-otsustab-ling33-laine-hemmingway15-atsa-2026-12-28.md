# Pakk 456 — puudutatud osa otsustab: Ling-3.3-flash kolm ehitust, Hemmingway-1.5, ATSA teine läbimine

Kuupäev: 2026-12-28 01:12 EET. Järjekorra teema 13:
uued mudelid ja kasutused uudistest. Kolm katmata
leidu jagavad sama kuju: tulemuse otsustab see,
millist osa puudutatakse, mitte mudeli suurus.
Ling-3.3-flash kolm 27.12 ehitust muudavad
keeldumist 0,82 protsendi tensorite, 128 tiheda
tensori või rank-2 alamruumi puudutamisega.
Hemmingway-1.5 Unlocked-Core Vision MTP ühendab
128 adapteritensorit 27B mudelisse. ATSA
(Asymmetric Two-Sweep Architecture) loeb kogu
teksti ühe korra ja teeb raske töö ainult
sihtpositsioonidel: teise läbimise väljalülitamine
tõstab perplexity 28,70 pealt 38,32 peale.
LLM-jp-4.2, sci-llm-jp, Duo v1.2, Inkling 2 Small,
Neutrino-2, Dory 2.0, Ling-3.3-flash baas,
Hy4.1 Flash, OmniRoute, NeuTTS ja MinerU on
juba kaetud.

Sildid: **Fakt** = algallikas või mitu sõltumatut
kajastust sama arvuga. **Tõenäoline** = üks
kajastus või tootja väide ilma korduseta.
**Teooria** = minu järeldus, sildiga.

## 1. Ling-3.3-flash 27.12 laine — kolm ehitust, kolm puudutust

| Väli | Väärtus |
|---|---|
| Baas | inclusionAI Ling-3.3-flash, Ant Group, Hiina |
| Baasi suurus | 560B kokku, 25B aktiivne, 72 kihti, 512 marsruuditud eksperti top-8 + 1 jagatud |
| Kontekst | 1M tokenit, pilt ja video sisend |
| Litsents | MIT kõigil kolmel, baasi acceptable-use tingimused kehtivad edasi |
| Release | 27.12.2026, kolm ehitust ühe päevaga; esimene ehitus Blackfrost DERISKED 25.12 |
| Eesti keel | nimetamata |

| Ehitus | Puudutatud osa | Fail | Tegija väide |
|---|---|---|---|
| OBLITERATUS Expert Lexotomy | 1734 / 211 321 tensorit, arvutusena 0,82 protsenti; kihid 14–64, top-32/512 eksperti | 566,68 GB FP8, 53 shard'i | kõva keeldumine 71,5 pealt 0,0 protsendile oma 1000 promptil, JailbreakBench 94 pealt 2 peale |
| mrfakename rank-2 | rank-2 alamruum kõigist residuaalikirjutajatest, tugevus 1,3 | 566,68 GB FP8 + 1,51 GB LoRA GGUF | chat keeldumine 93/100 pealt 0/100 peale, think 97/100 pealt 4/100 peale |
| 0xMagnus NVFP4 | 128 tihedat tensorit kihtides 8–71, 64/141 shard'i muudetud | 341,80 GB, 141 shard'i | HarmBench-240 nõustumine 11/240 pealt 215/240 peale, MMLU 87,54 versus 88,16 |

- **Fakt:** OBLITERATUS jätab 480/512 eksperti
  kihi kohta, kihid 0–13 ja 65–71, embeddingud,
  lm_head'i, ruuterid ja kõik 329 nägemistensorit
  bititäpseks. FP8 paigutus ei muutu, seega jookseb
  ametlikus SGLang pildis ilma muudatuseta.
- **Fakt:** mrfakename mõõdab chat ja think
  keeldumissuunad eraldi: need lahknevad umbes
  kihis 29, tipud kihtides 35–40, koosinus
  0,45–0,65. Üks suund ei kirjelda mõlemat
  režiimi. Neli järelejäänud think juhtumit olid
  768 tokeni piiri juures veel mõtlemas, ükski
  lõpetatud vastus ei keeldunud.
- **Fakt:** 0xMagnus jätab 311,56 GB bititäpseks,
  sealhulgas kõik 68 NVFP4 eksperdishard'i.
  Kiirus 15,58 tok/s nelja DGX Sparki peal on
  aeglane; kiirem kaaslane 326,99 GB FP8 tiheda
  osaga annab 24,1 tok/s ja DSparkiga 44,59.
- **Tõenäoline:** võimekuse säilimine. GPQA-D
  82 pealt 83 peale ja MMLU-Pro 78 pealt 80 peale
  on 100 ülesande peal müra sees; aus lugemine
  on "langust väikesel valimil ei leitud", mitte
  "paranes". Kõik arvud on tegija omad, sõltumatut
  kordust ei ole. Huvi on õhuke: 8 meeldimist ja
  2 allalaadimist ühel, 0 ja 0 kahel.
- **Teooria:** keeldumine elab väikeses osas
  kaaludest ja see osa on leitav kolmel eri
  teel. Register vajab iga tuletise kõrvale
  puudutatud osa välja: tensorite arv ja nimetaja,
  kihid, rank, bititäpne osa gigabaitides.

Allikas: https://www.wahloon.net/news/dec27-ling-33-flash-uncensored-wave

## 2. Hemmingway-1.5 Unlocked-Core Vision MTP — 128 tensorit

| Väli | Väärtus |
|---|---|
| Nimi | brainnxdomain/Hemmingway-1.5-Unlocked-Core-Vision-MTP |
| Baas | Qwen3.8-27B liin, 64 dekoodrikihti + 1 MTP plokk |
| Suurus | 27B, BF16 umbes 52 GiB, valmis failid 57 GB |
| Kontekst | 262 144 tokenit |
| Muudatus | 128 tensorit Hemmingway-1-Unlocked adapterist ühendatud, muud tekstiparameetrid muutmata; nägemistorn Qwen3.8-27B pealt |
| Litsents | CC BY-NC 4.0, mitteäriline |
| Release | 27.12.2026 kajastus |
| Eesti keel | nimetamata |

- **Tõenäoline:** keeldumine 91–94 protsendilt
  9–13 protsendile mõtlemispingutuse järgi,
  madala ja keskmise pingutusega 9/100. KL
  kõrvalekalle originaalist 0,0099. Mõõdupuu
  nimetaja ja kohtunik kajastuses puuduvad,
  seega arv on tegija väide.
- **Fakt:** litsentsiahel kitseneb. Qwen baas
  tuleb laiema litsentsiga, tuletis on
  CC BY-NC 4.0. Sama muster nagu pakis 73:
  tuletise silt on kitsaim vanem, siin adapteri
  tegija valik.
- **Fakt:** käivitamine vajab eriteed, näiteks
  MLX oMLX 0,8.9 kaudu. 4-bitine kuju 14 GB
  mahub, kvaliteedi langus kirjeldatud sõnadega,
  arvuta.
- **Teooria:** 128 tensorit on sama arv, mis
  0xMagnuse Ling ehituses. Kaks sõltumatut
  tegijat jõudsid sama puudutuse suuruseni eri
  baasidel. See võib olla kokkusattumus või
  kihtide arvu kordaja: 64 kihti korda 2 tensorit
  kihi kohta annab 128. Register peaks selle
  seose kirja panema ja kontrollima järgmistel
  ehitustel.

Allikas: https://neyrolearn.cloud/en/news/brainnxdomain--hemmingway-1-5-unlocked-core-vision-mtp/

## 3. ATSA — loe üks kord, mõtle ainult sihtkohal

| Väli | Väärtus |
|---|---|
| Nimi | Asymmetric Two-Sweep Architecture (ATSA) |
| Tegija | Keqin Xie, sõltumatu uurija, Suzhou, Hiina |
| Avaldamine | arXiv preprint 13.12.2026, kajastus 27.12 |
| Skaala | 124M nullist, 1,0B tokenit FineWeb-Edu; 0,88B kaalusid säilitav ülekanne Qwen3.5-0.8B pealt |
| Arhitektuur | Pass 1: Gated Delta Network + 256 tokeni libisev aken, üks KV arhiiv; Pass 2: ainult sihtpositsioonid, MoE pank ainult sihtkohal |
| Kaalud | kajastuses nimetamata |
| Eesti keel | nimetamata |

- **Tõenäoline:** 124M võrdluses võidab ATSA
  moderniseeritud Transformeri FineWeb-Edu
  perplexity 1,67 punktiga, WikiText-103 2,74,
  kahekordse pikkuse ekstrapolatsioon 4,31 ja
  LAMBADA 2,4 punkti. Ühe läbimise hübriidi
  vastu on vahe 0,19 perplexity ATSA kahjuks
  või kasuks, kajastus ütleb "jälgib", mitte
  "võidab". Aus rida: hübriidi ei võida.
- **Fakt:** teise läbimise väljalülitamine
  tõstab perplexity 28,70 pealt 38,32 peale,
  vahe arvutusena 9,62 punkti. See on
  ablatsioon, mitte võrdlus teise mudeliga:
  see mõõdab osa panust, mitte paremust.
- **Tõenäoline:** 256 000 tokeni treening
  ühel 16 GiB kaardil, tippmälu 14,46–14,76 GiB,
  hosti vahetus 0 baiti. Dekodeerimine
  5,44–5,67 korda kiirem vahemäluta
  ümberarvutuse vastu. Baasjoon on nõrk:
  vahemäluta ümberarvutus ei ole see, millega
  keegi serveerib.
- **Fakt:** kaks matemaatilist piiri on paperis
  läbi töötatud. BF16 EMA uuendus jääb seisma,
  kui kirjutamismäär langeb alla umbes 2 astmes
  -9, seega prefix-mälu koguneb FP32-s.
  Paralleelsed latenttööruumid samade kaaludega
  varisevad kokku: koosinus 0,99895, treening
  26,4 protsenti aeglasem, kasu ei ole.
- **Tõenäoline:** põhjusliku redigeerimise
  säilimine 93,5–100 protsenti homogeense
  looped mudeli 18,7 protsendi vastu. Aga
  prefix-mälu pesad ise ei pööranud ennustust
  katse eelarve sees. Säilimine kehtib tõendi
  ja esimese läbimise esituste kohta, mitte
  mälu enda kohta.
- **Teooria:** ATSA on sama mõte, mis
  puudutatud osa ehitustes, aga arhitektuuris:
  raske töö käib ainult seal, kus ennustus
  toimub. Looped mudelite probleem pakist 446
  oli lugeja ja kirjutaja rolli segunemine;
  ATSA eraldab need ajas, mitte vahemälus.

Allikas: https://theprimary.com/ai-tech/2026-12-27/asymmetric-two-sweep-architecture-language-models

## Süntees

**Teooria:** puudutatud osa otsustab kolmes
kohas. Ling-3.3-flash keeldumine kaob 0,82
protsendi tensorite, 128 tensori või rank-2
alamruumi puudutamisega, kolm teed sama
tulemuseni. Hemmingway-1.5 teeb sama 128
tensoriga 27B peal ja litsents kitseneb
CC BY-NC peale. ATSA paneb raske töö ainult
sihtpositsioonile ja ablatsioon näitab osa
panust 9,62 perplexity punkti, aga ühe
läbimise hübriidi ei võida. Mudeli nimi ja
suurus ei ütle, milline osa käitumist kannab.
Register vajab iga tuletise ja skoori kõrvale
puudutatud osa välja koos nimetajaga.

Loendus: katmata 3, uut baasmudelit 0/3,
kaalud avalikud 2/3, arvulisi skoore 3/3,
sõltumatu kordus 0/3, eesti keel 0/3.
Järjekorda 1497–1500.
