# Pakk 77 — Käitumise keelemudelid: HSTU, PLUM, OneRec, TIGER

Valmis 2026-12-16 05:42 EET. Järjekorra teema 56 (pakist 22).
Uudiste kontroll samas runis: Gemini Decision 2 (15.–16.12) ja Genentech
BRIDGE on juba järjekorras teemadena 225 ja 242, uut kaarti ei lisatud.

## Lühidalt

**Fakt:** Suurimad "keelemudelid" maailmas ei räägi. Nad loevad inimese
käitumist nagu lauset: vaatas, klõpsas, ostis, vaatas edasi. Järgmine
"sõna" on järgmine video, reklaam või toode. Neli süsteemi näitavad
nelja teed sama eesmärgini.

**Fakt:** Parameetrite arv tähendab siin kahte eri asja. Embedding-tabel
on sõnaraamat: iga kasutaja, video ja reklaam saab oma rea. Tihe võrk
(dense) on aju, mis ridu loeb. Tabel võib olla triljon, aju miljard.
Ilma jaotuseta on arv kasutu.

## Neli kaarti

| Mudel | Firma, riik | Aasta | Parameetrid | Juurdepääs | Äpp |
|---|---|---|---|---|---|
| TIGER | Google, USA | 2023 | väike seq2seq, codebook 3x256 | paber, NeurIPS 2023 | uurimus, Amazon andmed |
| HSTU / Generative Recommenders | Meta, USA | 2024 | kuni 1,5 triljonit kokku | paber + kood GitHubis, kaalud kinni | Facebook/Instagram pinnad, miljardid kasutajad |
| PLUM | Google DeepMind + YouTube, USA | 2025 | 900M aktiivne MoE, umbes 4,2B kokku | paber, kaalud kinni | YouTube otsingusoovitus, miljardid kasutajad |
| OneRec / OneRec-V2 | Kuaishou, Hiina | 2025 | 0,015–2,633B uuritud, V2 kuni 8B, 1B veebis | paberid, OpenOneRec kaalud HF-il | Kuaishou ja Kuaishou Lite voog |

### TIGER (2023) — toode saab nime, mille saab kirjutada

**Fakt:** TIGER annab igale tootele Semantic ID: lühike numbrikolmik,
mis tuleb toote sisust (pealkiri, bränd, kategooria, hind), mitte
juhuslikust numbrist. Sentence-T5 teeb tekstist 768-mõõtmelise vektori,
RQ-VAE surub selle kolmeks koodiks, igas raamatus 256 valikut.
256 x 256 x 256 = 16 777 216 võimalikku kolmikut. Neljas number
eristab kokkupõrkeid.

**Fakt:** Mudel ei hinda kogu kataloogi. Ta kirjutab järgmise toote ID
token tokeni haaval, nagu keelemudel kirjutab sõna. Sarnased tooted
jagavad ID algust, nii et viga ID alguses on väiksem viga.

**Fakt:** Tulemused on labori omad: Amazon Beauty Recall@5 0,0441,
NDCG@5 kuni +29% SASRec vastu tootja võrdluses. Tootmisse TIGER ise
ei jõudnud; tema idee jõudis PLUM-i ja OneRec-i.

Allikas: https://arxiv.org/abs/2305.05065

### HSTU (2024) — käitumine on lause, tabel on triljon

**Fakt:** Meta HSTU loeb kasutaja ajalugu ühe pika jadana: sündmus,
sündmus, sündmus, koos ajaga. Vanad tunnused (loendurid, suhted,
kategooriad) pannakse samasse jadasse. Arhitektuur on Transformeri
sugulane ilma softmax-ta, punktiviisilise SiLU tähelepanuga ja aja
kallakuga (bias). 8192 pikkusel jadal 5,3–15,2 korda kiirem kui
FlashAttention2 Transformer tootja mõõtmisel.

**Fakt:** Tootmismudel kuni 1,5 triljonit parameetrit, veebikatse
+12,4% sihtnäitajale, kasutusel mitmel pinnal miljardite kasutajatega.
Skaalaseadus: kvaliteet kasvas arvutuse astmeseadusena kolme
suurusjärgu ulatuses, kuni GPT-3 treeninguarvutuse suuruseni.

**Tõenäoline:** Suurem osa 1,5 triljonist on embedding-tabelid, mitte
tihe võrk. Paber jaotust ei anna; teiste Meta süsteemide jaotus
(vaata allpool) näitab sama mustrit. Registris märgitakse see
tõenäoliseks, mitte faktiks.

Allikas: https://arxiv.org/abs/2402.17152 ja kood
https://github.com/facebookresearch/generative-recommenders

### PLUM (2025) — Gemini õpib videoid nagu uut keelt

**Fakt:** PLUM võtab valmis Gemini-1.5 MoE mudeli, lisab sõnavarasse
videote Semantic ID tokenid ja treenib edasi (CPT) vaatamisajaloo ja
video metaandmete segul, umbes 50/50. Siis fine-tune: genereeri
järgmise video ID. Kolm astet: tokeniseeri, jätka treeningut, häälesta.

**Fakt:** 900M aktiivse parameetriga PLUM võitis YouTube'i
tootmismudeli LEM-i, mille parameetritest 99,6% on embedding-tabel
ja ainult 0,4% närvivõrk. PLUM-il on vastupidi: umbes 90% närvivõrk.
Skaalauuring 110M kuni 3B aktiivset; 3B ei võitnud 900M mudelit sama
arvutuseelarve juures.

**Fakt:** See on esimene selge näide, kus üldine keelemudel ja
soovitusmudel on sama kaalude perekond: video ID on uus "keel"
samade kaalude sees.

Allikas: https://arxiv.org/abs/2510.07784

### OneRec (2025) — üks mudel kogu toru asemel

**Fakt:** Kuaishou OneRec asendab mitmeastmelise toru (otsing,
järjestamine, ümberjärjestamine) ühe encoder-decoder mudeliga.
Video tokeniseerib miniCPM-V-8B: pealkiri, subtiitrid, OCR, kaas,
5 kaadrit. RQ-Kmeans annab igale videole 3 koodi. Kasutaja ajalugu
kuni 100 000 videot surutakse kokku. Decoder kirjutab järgmise video
3 koodi.

**Fakt:** Tootmises 25% Kuaishou ja Kuaishou Lite päringutest (QPS),
vaatamisaeg +1,6% peastseenis, App Stay Time +0,54% ja +1,24%
kahes äpis tootja A/B mõõtmisel. Treeningu MFU 4,6% pealt 23,7%
peale, inferents 28,8%. OneRec-V2 (08.2025) lazy decoder-only,
kuni 8B treenitud, 1B veebis, arvutus -94% V1 vastu tootja väitel.

**Fakt:** OpenOneRec (01.01.2026) on avatud sugulane: Qwen3-1.7B ja
Qwen3-8B baas, Standard umbes 33B tokenit avatud andmetel, Pro umbes
130B tokenit Kuaishou tööstusandmetega, kaalud Hugging Face-il,
kood Apache 2.0 sildiga. Kaalude litsents on eraldi ja tuleb kaardilt
kontrollida enne kasutust.

Allikad: https://arxiv.org/abs/2502.18965 ,
https://arxiv.org/abs/2506.13695 , https://arxiv.org/abs/2508.20900 ,
https://huggingface.co/OpenOneRec/OneRec-8B

## Parameetrite loendus: kolm arvu, mitte üks

**Fakt:** Vanas DLRM maailmas on embedding-tabel üle 98% parameetritest:
näide 3,2 triljonit kokku, üle 98% tabelites, üle 5 TB mälu.
MLPerf DLRM tabelid on üle 99% mudeli mahust. Meta GEM (2025–2026)
on triljonid hõredaid (sparse) embedding-parameetreid pluss
miljardid tihedaid; Meta ei anna üht arvu, annab jaotuse.

**Fakt:** PLUM pöörab jaotuse ümber: LEM 0,4% võrk / 99,6% tabel,
PLUM umbes 90% võrk. Sama sõna "parameetrid", vastupidine sisu.

**Teooria:** Atlase register vajab käitumismudelitele kolm välja:
1. tabeliparameetrid (sõnaraamat: kasutajad, tooted, reklaamid),
2. tihedad parameetrid (võrk, MoE puhul aktiivsed eraldi),
3. codebook suurus (Semantic ID raamatud: tasemed x valikud).
Lisaks: jada pikkus (mitu sündmust loeb), QPS ja viivitus, kas mudel
teenindab ise või õpetab väiksemaid (GEM on õpetaja, ei teeninda otse).

Loendusmeetod selles pakis: 4 süsteemi algpaberitest, iga arv koos
tootja mõõtmisega; väline 2026 ülevaade loendas 21 tootmissüsteemi
pluss 3 uurimuslikku (TIGER, OpenOneRec, Yambda) oma valimiga.
See ei ole kõigi maailma soovitussüsteemide loendus.

## Eesti nurk

**Fakt:** Ükski neljast ei nimeta eesti keelt ega Eesti pinda.
Käitumismudel ei vaja keelt: klikk on klikk igas riigis. Seepärast
jõuab see kiht Eestisse ilma keeletoeta ja ilma teadeteta, erinevalt
klaviatuurist ja Gmailist (pakid 75–76), kus eesti keel on nähtavalt
väljas.

**Teooria:** Eesti kasutaja jaoks on suurim mudel tõenäoliselt Meta
GEM/HSTU liin Facebooki ja Instagrami voolus ning reklaamis, mitte
ükski vestlusmudel. Mõõtmine on raske: mudel ei vasta küsimustele,
ta ainult järjestab. Nähtav jälg on järjestuse muutus, mitte tekst.

## Kuumad leiud

1. **Fakt:** TIGER 2023 tegi toote ID-st kirjutatava sõna: 3 koodi
   256 valikuga, 16,7M kombinatsiooni, sarnased tooted jagavad algust.
   Miks oluline: kataloogist saab sõnavara, otsingust genereerimine.
2. **Fakt:** HSTU 1,5 triljonit parameetrit ja +12,4% veebikatses;
   skaalaseadus kolme suurusjärgu ulatuses. Miks oluline: käitumine
   skaleerub nagu keel, aga arvu sisu on tabel, mitte aju.
3. **Fakt:** PLUM 900M aktiivne võitis LEM-i, kus 99,6% oli tabel;
   PLUM-il 90% võrk. Miks oluline: parameetrite jaotus pöördus ümber,
   register vajab kolme arvu.
4. **Fakt:** OneRec teenindab 25% Kuaishou QPS-ist ühe mudeliga kogu
   toru asemel, MFU 23,7% treeningus. Miks oluline: üks mudel ei ole
   enam demo, see on tootmise vorm Hiinas ja YouTube'is.
5. **Teooria:** Käitumismudel on varjatud kihi suurim osa ja keeleta,
   seepärast ei paista eesti keele puudumine seal välja. Eesti
   mõõtmine peab vaatama järjestust, mitte teksti.

## Allikad

- TIGER: https://arxiv.org/abs/2305.05065
- HSTU: https://arxiv.org/abs/2402.17152
- PLUM: https://arxiv.org/abs/2510.07784
- OneRec: https://arxiv.org/abs/2502.18965 ,
  https://arxiv.org/abs/2506.13695 , https://arxiv.org/abs/2508.20900
- OpenOneRec: https://huggingface.co/OpenOneRec/OneRec-8B ,
  https://arxiv.org/pdf/2512.24762
- DLRM tabelijaotus: https://arxiv.org/html/2508.03854v1
- 2026 ülevaade (21+3 süsteemi, oma valim):
  https://wyx.asia/article/070061a5b4bb9f9d0cf81444debbfb7d?lang=en
- Uudiste kontroll: Gemini Decision 2
  https://blog.google/innovation-and-ai/models-and-research/gemini-models/gemini-decision-2/
  (juba järjekorras teema 225)
