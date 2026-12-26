# Pakk 87 — Kolm otsingumudelit, null eesti keelt: Nemotron 3.5 Embed/Rerank, SPECTER3, Bilge-embedding-1B

Kuupäev: 2026-12-16 13:12 EET. Teema INDEX järjekorrast nr 67 (pakist 25):
Nemotron 3.5 Embed/Rerank ja SPECTER3 sõltumatu kontroll; Bilge-embedding-1B
suveräänse embeddingu näitena. Jätkab pakki 86 (eesti otsingu mõõtmine):
seal oli kuus kandidaati, siin kolm uut perekonda nende kõrvale.

## 0. Lühivastus

**Fakt:** Kolm detsembris 2026 avaldatud otsingumudeli perekonda, kolm eri
suveräänsuse kuju, ja ükski ei hinda eesti keelt. Nemotron 3.5 Embed hindas
34 keelt tekstis ja 18 keelt pildis — eesti keel ei ole kummaski nimekirjas,
soome on mõlemas. SPECTER3 on ingliskeelne teaduse ja patentide otsing.
Bilge-embedding-1B on türgi keele oma mudel inglise ja koodi kõrvaltoega.
Eesti otsingu auk pakist 86 ei täitunud ühegagi neist; täitus teadmine,
kuidas teised riigid ja firmad augu täidavad.

**Fakt:** Sõltumatut kordusmõõtmist ei ole ühelgi kolmest leitud
2026-12-16 seisuga. Kõik skoorid allpool on tootja mõõtmised, kui ei ole
öeldud teisiti. Kogukonna GGUF/MLX teisendused näitavad, et kaalud liiguvad,
aga ei ole kvaliteedi kordusmõõtmine.

## 1. Kaardid

| Mudel | Firma/labor | Riik | Release | Tüüp | Parameetrid | Kontekst | Vektor | Juurdepääs/litsents | Äpid/kasutus |
|---|---|---|---|---|---|---|---|---|---|
| Nemotron 3.5 Embed 8B/1B | NVIDIA | USA | HF 20.10.2026, paber 01.12.2026 | embedding, tekst + dokumendipilt | 8,38B / umbes 1B | 32 768 tokenit | 4096 mõõdet (8B), kärbitav | OpenMDW-1.1, äriline lubatud | NIM konteiner, RAG, agentide otsing |
| Nemotron 3.5 Rerank 8B | NVIDIA | USA | 2026-10/11, NIM 2.4 | reranker, punktikaupa | 8B | kuni 32 768 tokenit | skoor, mitte vektor | OpenMDW-1.1 | kandidaatide ümberjärjestamine enne agenti |
| SPECTER3 small/base/large/late | Allen Institute for AI (Ai2) | USA | 08.12.2026 | embedding, teadus + patendid | 270M / 0,6B / 4B / 0,6B | 32 000 tokenit (late 8192) | 640 / 1024 / 2560 mõõdet; late tokenikaupa 128 | Apache 2.0, andmed+kood kaasas | Semantic Scholar tüüpi otsing, uurimisagendid |
| Bilge-embedding-1B | TÜBİTAK BİLGEM | Türgi | 11.12.2026 | embedding, türgi keel | umbes 1,27B | 8192 tokenit, treening 2048 | 2048 mõõdet, Matryoshka puudub | bilge-community-1.0 (Apache 2.0 + lisatingimused) | türgi RAG, klassifitseerimine, klasterdamine, oma taristu |

Allikad: arXiv 2612.02850, NVIDIA HF mudelikaart, Ai2 teade 08.12.2026,
bilge.gov.tr ja HF kaart. URL-id osa 7 all.

## 2. Nemotron 3.5 Embed/Rerank — pilt sama indeksisse

**Fakt:** Nemotron 3 Embed (juuli 2026) tegi mitmekeelse tekstivektori.
Nemotron 3.5 Embed lisas dokumendipildi — skaneeritud leht, slaid, tabel,
graafik — nii, et tekstivektorid jäävad samaks. See on praktiline omadus:
olemasolevat tekstiindeksit ei pea uuesti ehitama, pildid tulevad samasse
ruumi juurde. Päring on tekst, dokument võib olla tekst, pilt või mõlemad.

**Fakt:** Baas ei ole NVIDIA oma nullist mudel: 8B tekstiosa on Mistrali
Ministral-3-8B-Instruct-2512 (Apache 2.0), nägemisosa Pixtral. NVIDIA kiht
on kohandus, otsingutreening, kärpimine ja destilleerimine 1B suuruse jaoks.
Litsents on OpenMDW-1.1, baasi Apache 2.0 märge kaardil eraldi. Registris
on see sama muster nagu pakis 73: litsentsiahelal on kaks kihti, kitsam
tingimus tuleb lugeda mõlemast.

**Fakt:** Tootja väide: tipp RTEB peal, ViDoRe v3 üksikvektori klassis ja
ViDoRe v3.1 rerankingu hindamisel, edetabeli seis 30.11.2026. MIRACL Vision
72,6 nDCG@10 (8B) teisejärgulise kokkuvõtte järgi. Reranker lisamine tõstis
agendi otsingu kvaliteeti umbes 2,1 punkti ja vähendas agendi tokenikulu
umbes 13–14 protsenti tootja katses (10 dokumenti otsingu kohta mõlemas
harus, rerankingu harus 50 kandidaati enne valikut).

**Fakt:** Tokenisäästu arvutus ei sisalda embedding- ja reranking-arvutust.
See on sama lõks nagu pakis 29: hind õige vastuse kohta peab sisaldama
kõiki kihte. 8B reranker iga 50 kandidaadi peal on omaette GPU-töö;
sääst on agendi kontekstis, kulu on otsingukihis. Kumb võidab, sõltub
päringute arvust ja agendi mudeli hinnast, mitte pealkirjast.

**Fakt:** Indeksi hind arvutusena: 1 miljon lõiku, 4096 mõõdet, fp16 =
8,19 GB ainult vektorid. Kärbituna 1024 mõõtme peale 2,05 GB. Kaart lubab
kärpimist algusest lõigates ja uuesti normaliseerides. Pakis 86 oli eesti
korpuse näide 100k lõiku 1024 mõõtmega 204,8 MB; Nemotron 8B täismõõdus
oleks samal korpusel 819,2 MB. Vektori mõõde on registri väli, mitte
detail: see korrutab iga dokumendi hoidmiskulu.

**Fakt:** Eesti keel puudub 34 hinnatud keele seast. Soome, bulgaaria,
rumeenia, ukraina, vene on sees. Kaart ütleb, et mudel võib toetada rohkem
keeli kui hinnatud — see on väide ilma numbrita. Pakis 86 Harrier nimetas
eesti keele 42 keele seas ilma skoorita; Nemotron ei nimeta eesti keelt
üldse. Nimekirjas olemine ja mõõdetud number on kaks eri asja, mõlemad
puuduvad siin.

## 3. SPECTER3 — spetsialist, kes ütleb oma piiri välja

**Fakt:** Ai2 avaldas 08.12.2026 neli mudelit ja SPECTER-Bench komplekti:
54 testikogumit, 11 treeningülesannet, patendid sees, päringud Asta
uurimisagendi logidest. Kontekst 32 000 tokenit SPECTER2 512 vastu — terve
artikkel ühe vektorina, mitte ainult pealkiri ja kokkuvõte.

**Fakt:** Ükski neljast ei ole nullist treenitud. Small ja base on
Microsofti Harrier 270M ja 0,6B fine-tune, large on Octen-Embedding-4B,
late on Perplexity pplx-embed-v2-late-0,6b. Sugupuu on kaardil ausalt
väljas. See on 2026 otsingumudeli normaalne kuju: üldine baas kellegi
teiselt, domeenikiht peale, mõõdupuu kaasas.

**Fakt:** Tootja numbrid SPECTER-Bench peal: large nDCG@10 0,845 ja
Recall@100 83,8 protsenti, base 0,828 ja 82,4 protsenti. Ai2 ise nimetab
piirid: large jääb alla rerankerile, kellelt ta õppis, treeningust
väljajäänud ülesannetel; kõik mudelid skoorivad madalamalt päringutel,
mis on treeningandmetest uuemad; mudelid on ingliskeelsed ja ei ole
üldotstarbelised. Piiride nimetamine kaardil on haruldane ja registris
väärtuslik: see on tootja enda tunnistus, kus number ei kehti.

**Fakt:** Late variant hoiab iga tokeni kohta eraldi 128-mõõtmelise
vektori. Arvutusena: 8000-tokeniline artikkel fp16 kujul on umbes
2,05 MB vektoriruumina ühe dokumendi kohta, base ühe vektoriga umbes
2 KB. Vahe on umbes 1000 korda. Late sobib täpseks sobitamiseks väikesel
korpusel või rerankingu asendajaks, mitte miljoni dokumendi indeksiks.
Sama arvutus käib iga tokenivektori mudeli kohta registris.

**Tõenäoline:** SPECTER3 väärtus Eestile ei ole mudel, vaid vorm:
mõõdupuu, treeningandmed, kood ja piirid ühes release'is Apache 2.0 all.
Eesti otsingu protokoll pakist 86 vajab sama paketti: korpus, päringud,
hindamiskood ja aus piiride loetelu. Ilma selleta on iga eesti number
ühekordne väide.

## 4. Bilge-embedding-1B — suveräänne embedding riigi käest

**Fakt:** TÜBİTAK BİLGEM avaldas 11.12.2026 Bilge perekonna: viis mudelit
kataloogis, kolm allalaaditavat (9B base, 27B tõlkija Gemma 3 peal,
embedding 1B), kaks "jälgi edasi" (1B base, 27B chat). Vestluslehekülge
ega hostitud API-t ei ole: kaalud alla, oma taristusse, andmed ei liigu
TÜBİTAK-ile. See on suveräänsuse jaotuskanal, mitte ainult mudel.

**Fakt:** Embedding on Bilge-1B dekooder, millel kausaalne mask eemaldatud:
iga token näeb konteksti mõlemalt poolt, keskmine pooling, L2
normaliseerimine, 2048 mõõdet, kuni 8192 tokenit, kontrasttreening 2048
tokeni peal. Matryoshka kärpimist ei ole — hoida tuleb kõik 2048 arvu.
Arvutusena 1 miljon lõiku fp16 = 4,10 GB, Nemotron 8B täismõõdust pool,
kärbitud Nemotronist kaks korda rohkem. Kärpimise puudumine on hind,
mida kaart ausalt ütleb.

**Fakt:** Tootja number: TR-TEB 47 andmestikku, üldkeskmine 68,22,
klassifitseerimine 81,05, klasterdamine 45,52, otsing 60,86, kuni 3B
klassis esikoht kaardi tabelis. Sõltumatut kordust ei leitud. TR-TEB ise
on oluline: türgi keelel on oma 47-andmestikuline mõõdupuu, eesti keelel
on MTEB sees üks klassifitseerimisülesanne (pakk 86). Mõõdupuu olemasolu
on suveräänsuse osa, mitte lisa.

**Fakt:** Litsents bilge-community-1.0 on Apache 2.0 koos lisatingimustega,
27B mudelitel Gemma tingimused. "Avatud kaalud" ei ole üks asi: Bilge,
Nemotron OpenMDW-1.1 ja SPECTER3 Apache 2.0 on kolm eri luba. Registris
loeb litsentsi tekst, mitte silt "open".

**Teooria:** Bilge on Eesti jaoks kõige õpetlikum kolmest, kuigi türgi
keel eesti otsingut ei aita. Riik tegi korraga: oma tokenizeriga baasi,
embeddingu sama baasi pealt, oma mõõdupuu, oma litsentsi ja jaotuse ilma
API-ta. Eesti kombinatsioon pakist 18 oli täisavatud baas + eesti kiht +
äriline hooldus; Bilge näitab neljandat osa: riiklik embedding ja
mõõdupuu, mida iga asutus oma serveris jooksutab. TartuNLP EstLLM kõrvale
puudub täpselt see: eesti embedding oma mõõdupuuga (pakk 86 auk).

## 5. Võrdlus ja loendus

Loendusmeetod: kolm perekonda, mis avaldati 2026-10-20 kuni 2026-12-11
vahemikus ja mille kaardid loeti 2026-12-16. Mudelite arv perekonnas:
Nemotron 3.5 Embed 2 suurust + Rerank 1 (8B; 1B rerankerit kaardil ei
kinnitatud), SPECTER3 4, Bilge kataloogis 5, allalaaditavaid 3.
Checkpointide loendus ja perekondade loendus on eri arvud.

| Küsimus | Nemotron 3.5 | SPECTER3 | Bilge |
|---|---|---|---|
| Kes maksab treeningu | firma (NVIDIA) | mittetulundus (Ai2) | riik (TÜBİTAK) |
| Baas | Mistral Ministral-3 | Harrier / Octen / Perplexity | oma 1B, nullist |
| Eesti keel hinnatud | ei (34 keelt, et puudub) | ei (inglise) | ei (türgi, inglise, kood) |
| Mõõdupuu kaasas | ei, tootja tabelid | jah, SPECTER-Bench + andmed + kood | TR-TEB tabel, andmed kaardil kinnitamata |
| Sõltumatu kordus leitud | ei | ei | ei |
| Jaotus | HF + NIM konteiner | HF + GitHub | allalaadimine, API puudub |

**Fakt:** Kõik kolm ehitavad kellegi teise või oma varasema baasi peale ja
lisavad otsingukihi. Ükski ei treeni embeddingut nullist suurel skaalal
selles release'is peale Bilge baasi, mis on 1B. Otsingumudeli majandus on
kohandamise majandus.

## 6. Uudiste kontroll 2026-12-16

**Fakt:** Täna ilmus Loyal 6GB (Loyal AI, USA): Qwen3.8-27B peal 26,90B
parameetrit, peaaegu kõik kaalud ternaarsed (-1, 0, +1), üks 6,16 GB GGUF
fail 53,8 GB 16-bitise vastu, suhe 8,7 korda, Apache 2.0, kontekst
262 144 tokenit. Tootja numbrid kuuel assistendi testil ületavad algset
Qwen3.8-27B (näiteks tau3-bench 84,2 vastu 72,8), aga koodi, matemaatika
ja inglise keele väliseid keeli ei mõõdetud, pilt kadus, vaja on
patched llama.cpp ehitust, treening jätkub. See on 1-bit/ternaartee
(pakk 14) uus checkpoint, mitte tõestus: sõltumatu kordus ja eesti number
puuduvad. Järjekorda.

**Fakt:** Ora 9B robotmudel (Berkeley, CMU, Amazon FAR, 15.12.2026,
Qwen3.5-9B baas, avatud kaalud) ja Doubao Seed 2.2 Turbo Volcano Engine
Ark peal (16.12) lähevad järjekorda kaartidena. Seed-World 1.0 ja
Seedance 2.6 on juba järjekorras pakist 85.

## 7. Allikad

- Nemotron paber: https://arxiv.org/abs/2612.02850
- Nemotron kaart: https://huggingface.co/nvidia/Nemotron-3.5-Embed-8B-BF16/blob/main/README.md
- SPECTER3 kokkuvõtted Ai2 teatest 08.12.2026: https://ainewsway.com/news/ai2-opens-specter3-for-paper-patent-search ja https://alphasignal.ai/news/ai2-releases-specter3-boosting-scientific-search-recall-by-15-points
- SPECTER-Bench andmestik: https://huggingface.co/datasets/allenai/specter-bench
- Bilge ametlik: https://www.bilge.gov.tr/home/
- Bilge ülevaade kaartidest: https://freakyjolly.com/bilge-turkish-open-models-guide/
- Loyal 6GB kaart: https://huggingface.co/LoyalAI/loyal-6gb
- Uudiste digest 16.12: https://agipulse.org/digest/2026-12-16?lang=en

## 8. Järjekorda lisatud

- Nemotron 3.5 Embed eesti katse paki 86 protokollil koos rerankeriga:
  kas 34 keele väline eesti keel töötab soome/ruumeenia naabruse pealt,
  hind 50 kandidaadi rerankingu kohta koos arvutusega.
- Loyal 6GB sõltumatu kordus ja eesti mõõtmine: EstLLM 8 testi, kiirus
  8/12/24 GB masinatel, patched llama.cpp hind, võrdlus Bonsai 2.5 27B.
- Ora 9B kaart algallikast: Qwen3.5-9B baas, tegevustokenid, litsents.
- Doubao Seed 2.2 Turbo kaart: Volcano Engine Ark hind ja keeled,
  ühendab teema 165.
