# Pakk 368 — Recurloop, Neuronpedia loop-tõlgendatavus, Amazon Ora

Valmis 2026-12-25 07:12 EET. Järjekorra ülemine teema 13 (uued mudelid
uudistest). Uudiste kontroll: Grok 4.8 ikka ilmumata, beeta pärast jõule
(pakk 362 seis püsib); Hy4.1 flash ja MOBIUS juba kaetud (pakid 336, 342).
Katmata kolm: Recurloop Transformer (arXiv 02.12, atlasesse seni jõudmata),
Neuronpedia loop-tõlgendatavuse release 23.12 ja Amazon Ora (15.12,
katmata). Ühine joon: olek, mis liigub kas kihist kihti, tokenist tokenisse
või kaadrist tegevusse, ilma et kaalud kasvaksid.

## 1. Recurloop Transformer — loop ka kahes suunas

| Väljad | Väärtus |
|---|---|
| Nimi | Recurloop Transformer |
| Autorid / asutused | Feng, Shen, Liu jt; Zhongguancun Academy / Zhongguancun Institute of AI, USTC, Pekingi ülikool jt (Hiina) |
| Release | arXiv:2612.03907, 02.12.2026; mudelid, andmed ja kood avaldatud |
| Tüüp | base keelemudel, neli skaalat 113M / 400M / 766M / 1,3B unikaalset parameetrit |
| Arhitektuur | vertikaalne loop (jagatud kihid tokeni sees) + horisontaalne tagasiside (eelmise tokeni lõppolek järgmise sisendisse) |
| Juurdepääs | kaalud, andmed, kood avalikud; litsentsi otsing ei kinnitanud |
| Eesti keel | nimetamata |

**Fakt:** tavaline looped transformer kordab kihte ühe tokeni sees, iga
järgmine token alustab uuesti ja näeb minevikku ainult attentioni kaudu.
Recurloop lisab horisontaalse tee: tokeni t lõppolek h antakse tokenile
t+1. Naiivne ühendamine kahjustab tulemust autorite ablatsioonis; töötav
retsept on kolm osa koos: väravaga RMS-ümberskaleeritud tagasiside, kaks
ebavõrdset voogu (üks hoiab puutumata embeddingut, teine saab ajaloo
tugevusega 0,3) ja perioodiline mitmeläbimise ajakava.

**Fakt (autorite mõõtmine):** kõigil neljal skaalal võidab Recurloop nii
tavalist kui looped baasi nii samade tokenite kui samade FLOPs juures.
FLOP-tõhusus kuni 2,39 korda (2,0 korda ilma andmete kordamiseta),
treeningu seinakella kiirus H100 peal 1,64–1,85 korda. 1,3B juures
FLOPs-võrdluses CORE22 44,02 looped 35,87 vastu (arvutusena +8,15
punkti), Extended46 +9,76, GSM8K 73,24 versus 59,67 (+13,57), kuigi
valideerimiskadu on identne 1,30 versus 1,30. Kümne ülesande keskmises
55,65 ületab Qwen3.5-2B-Base 53,60 ja võidab kõiki nelja matemaatika-
ja koodibenchmarki.

**Fakt (autorite mõõtmine):** oleku jälgimine on koht, kus horisontaalne
tee end õigustab. Entity Tracking (Boxes, 5012 küsimust 716 maailmas):
kastidel, mille sisu muudeti vähemalt korra, saavad tavaline ja looped
mõlemad 4,9 protsenti (nad kopeerivad algolekut), Recurloop 24,1
protsenti, arvutusena 4,92 korda. Nulloperatsiooni kastidel on tavaline
transformer ikka parim 89,3 protsendiga: tagasiside aitab muutust, mitte
kopeerimist. CRUXEval-O Direct (koodi väljund ilma mõtlemistekstita,
800 funktsiooni): 24,3 / 30,9 / 34,8 protsenti; üheksa ja enama rea
programmides jääb Recurloop 18,1 looped 19,3 alla.

**Fakt:** 1,3B mudelil on 1,293B unikaalset parameetrit, aga ühe
läbimise efektiivne arv 4,113B, arvutusena 3,18 korda rohkem kui
salvestatud kaalud; treeningus 4,2–5,1 korda rohkem aktiivseid FLOPs
tokeni kohta kui tavalisel transformeril. Järeldus (inference) vajab
eraldi režiimi: full-prefix decoding kahe läbimisega tõstab nelja
ülesande keskmise 52,67 peale, +7,57 punkti ühe läbimise vastu, säilitades
87–93 protsenti ühe läbimise decode kiirusest (148,1 versus 159,5 tok/s,
batch 1, üks H100). Parallel KV vahemälu annab naiivse ümberarvutuse
vastu 18,9–33,2 korda.

**Tõenäoline:** see on detsembri loop-laine (GLM-5.4, Grok 4.8 ajuvahetus,
Inkling 2 Mini, ZAYA1.5, ALL-Qwen4) esimene kontrollitud tõend, et
horisontaalne olek lisab midagi, mida vertikaalne loop üksi ei anna, ja
et kasu koondub oleku jälgimisse, mitte keelemudeli kadusse. Skaala piir
on selge: tõend lõpeb 1,3B juures, lipulaeva skaalal on horisontaalne
tee katsetamata. Registri väli: unikaalsed parameetrid, efektiivsed
parameetrid läbimise kohta ja läbimiste arv kolme eraldi arvuna.

Allikad: https://arxiv.org/abs/2612.03907 ;
https://arxiv.org/html/2612.03907 ;
https://www.ozercemkelahmet.com/articles/recurloop-transformer-cross-token-recurrence-explained ;
https://indrajitswain.substack.com/p/loop-the-layers-loop-the-tokens

## 2. Neuronpedia — loop mudel saab tõlgendatavuse taristu

| Väljad | Väärtus |
|---|---|
| Nimi | Neuronpedia Looped Transformers release |
| Firma | Neuronpedia (Johnny Lin), USA |
| Release | 23.12.2026 |
| Sihtmudel | Inkling 2 Mini (Thinking Machines), nüüd platvormi vaikimisi mudel Gemma 2 asemel |
| Maht | üle 750 GB artefakte |
| Juurdepääs | avatud artefaktid ja veebitööriistad |
| Eesti keel | nimetamata |

**Fakt:** 7M neuroni ja attention-pea dashboardi kõigil 48 lahtirullitud
kihil (24 salvestatud kihti, keskmine 12 kolm korda), 14M selgitust ja
skoori, arvutusena täpselt 2 selgitust neuroni kohta, sest positiivne ja
negatiivne aktivatsioon selgitatakse eraldi; skoorijaks uus Jev
otsustusmudel. Lisaks Jacobian ja J++ läätsed, kolm BatchTopK Matryoshka
SAE-d, steering ja inference 105 tok/s, attention visualiseerija.

**Fakt (tootja varased leiud):** selgitusskoor kui tõlgendatavuse
jäme asendaja: prelude kihid 0–5 kõrgeimad, SAE-d kohe järel, iga loopi
eelviimane kiht (16, 28, 40) järgmine, iga 6-kihilise ploki esimene kiht
tavaliselt madalaim. Tokenizeri eripära: Inkling 2-l puuduvad
tühikuga algavad tokenid, umbes 14 protsendil 10k levinumast inglise
sõnast on ainult tühikuta variant, teistel mudelitel alla 1 protsendi.
Polüsemantilisus steeringu demos: üks neuron kihis 8 süttib võrdselt
kookospähklitele, jõululaupäevale ja lõhele.

**Teooria:** loop ei ole tõlgendatavuse jaoks üks kiht mitu korda, vaid
48 eraldi kihti, mille kaalud on võrdsed: sama neuroni kolm esinemist
saavad kolm dashboardi ja nende erinevus on mõõdetav suurus. See on
esimene kord, kus loop-laine saab avaliku mõõtmiskihi, mitte ainult
tootja benchmarki. Piir: selgitusskoor on asendaja, Jev skoorija enda
täpsus loomulikul tokenijaotusel on sõltumatult mõõtmata, ja 750 GB
artefaktide litsentsi otsing ei kinnitanud.

Allikad: https://www.neuronpedia.org/blog/looped-transformers ;
https://betabriefing.ai/channels/the-bandwidth-bound/briefings/2026-12-24/

## 3. Amazon Ora — robotmudel keelemudeli sees, avatud kaaludega

| Väljad | Väärtus |
|---|---|
| Nimi | Ora (ROMA perekond) |
| Firma / riik | Amazon Frontier AI & Robotics (FAR), UC Berkeley, Carnegie Mellon; USA |
| Release | 15.12.2026, kuus checkpointi Hugging Face'is |
| Tüüp | vision-language-action (VLA), 9B, baas Qwen3.5-9B |
| Arhitektuur | üks tokenivoog: kaamerakaadrid, tekstiline arutlus ja mootorikäsud koos; 32 kihti, 24 Gated DeltaNet lineaarset + 8 full-attention GQA kihti |
| Juurdepääs | Apache 2.0 kõigil kuuel checkpointil (BF16/FP8/NVFP4, poliitika + DFlash2 drafter) |
| Kontekst | 1M tokenit, 5–10 min pidevat suhtlust |
| Äpp | kahe käe juhtimine 30 Hz, 167 ms sammueelarve |
| Eesti keel | nimetamata |

**Fakt:** Ora arutleb sõnades ja juhib kahte robotkätt samas voogus,
eraldi tegevuseksperti ei ole. Treening umbes 13 000 tundi inimese
teleoperatsiooni. Simulaatori RL tõstis 29 ülesande (ABC komplekt)
keskmise 45,3 pealt 72,6 protsendile, arvutusena +27,3 punkti, tootja
enda mõõtmisel. Väline katse: 188 elavat katset kohapeal kirjutatud
ülesannetega, 31 protsenti lõpetas täielikult (arvutusena umbes 58
katset), otseses võrdluses 65 võitu ja 16 kaotust, arvutusena 4,06
korda, parim avatud mudelite seas ja ikka kaks ebaõnnestumist kolmest.

**Fakt:** võrdlus GPT-6.2 Astra 28,3 ja Claude Fable 5.2 17,7 protsendiga
ABC ülesannetel on projekti lehel märgitud ainult viiteks: need tegutsesid
nullkatsega tööriistakõnede kaudu pausitud simulaatoris, Ora oli treenitud
samadele ülesandeperekondadele ja jooksis elavalt. Tehniline raport,
treeningkood ja RL taristu on kaardil ikka "tulemas"; API ei ole.

**Tõenäoline:** Amazon hoiab kahte rada korraga: kinnine FAR-1 majas
sees ja avatud Ora väljas, mõlemad sama teesi peal, et robotioskused
peavad elama standardse keelemudeli sees, mitte selle kõrval. Apache 2.0
Qwen baasil on puhas ahel, erinevalt mitmest detsembri litsentsilõhest
(pakid 340, 367). Registri väli: tegevussagedus ja sammueelarve
millisekundites mudelikaardile, sest robotmudeli kiirus ei ole tok/s.

Allikad: https://embodiedwire.com/amazon-far-ora-9b-open-weight-robot-model ;
https://i10x.ai/news/ora-robot-model-open-weights-amazon-far-9b-30-hz-benchmarks ;
https://physicalaiwire.com/article/amazon-far-ora-open-weight-robot-model-2026-12-15 ;
http://thetomorrowpost.com/article/ora-open-robot-brain-thinks-aloud

## Loendus ja järjekord

Loendusmeetod: katmata release'id selle runi uudistekontrollist
(25.12 hommik), igaüks ühe kirjena. Katmata 3, uut baasmudelit 1/3
(Ora; Recurloop on arhitektuuripere, Neuronpedia taristu), kaalud väljas
2/3 (Recurloop, Ora), sõltumatu skoor 1/3 (Ora elav katse), eesti keel
0/3. Järjekorda 1193–1195.

1193. Recurloop sõltumatu kordus ja eesti katse: 1,3B checkpointi
olekujälgimine eesti käskudega, horisontaalse tee litsents algallikast,
skaala üle 1,3B (pakk 368).
1194. Neuronpedia Jev skoorija täpsus ja Inkling 2 Mini tokenizeri
tühikulünk eesti sõnade peal: mitmel eesti sõnal puudub tühikuga variant
(pakk 368).
1195. Ora tehnilise raporti ilmumine ja sõltumatu viivitusmõõtmine
odavama GPU peal, teine robotplatvorm YAM kõrval (pakk 368).
