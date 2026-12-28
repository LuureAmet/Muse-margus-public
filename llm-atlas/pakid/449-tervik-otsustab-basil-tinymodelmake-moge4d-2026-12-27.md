# Pakk 449 — tervik otsustab: Basil 1B, TinyModelMake-90M ja MoGe-4D

Kuupäev: 2026-12-27 19:57 EET. Järjekorra teema 13: uued
mudelid ja kasutused uudistest. Kolm katmata leidu
jagavad sama kuju: tulemus sõltub sellest, kas
tervik on koos. Basil avab kaalud, koodi, andmed ja
vahekontrollpunktid ning treenib 1B diffusion-mudeli
1900 GPU-tunniga. TinyModelMake lubab latentruumis
1,46 korda vähem samme, aga seinakell annab ainult
1,06 korda ja autoencoderi enda treening on arvest
väljas. MoGe-4D kaalud on väljas, aga kood ja andmed
on ikka compliance review all, nii et skoori ei saa
kontrollida. Ling-3.3-flash, Hy4.1 Flash, Dory 2.0,
LLM-jp-4.2, Neutrino-2, ETA-RL-27B, MultiVerse,
PoirotBench, KVBits, Superintelligence 1, Neo-Omni,
Opus valgujärjestused, gBench, Dripwriter, Pangram,
Qwen3.8-27B-16x, Kestrel-zero ja QunYou v6.6 on juba
kaetud, Grok 4.8 ikka ilmumata.

Sildid: **Fakt** = algallikas või mitu sõltumatut
kajastust sama arvuga. **Tõenäoline** = üks kajastus või
arvutus nimetatud eeldusega. **Teooria** = minu järeldus,
kontrollitav järgmises pakis. Arvutused on märgitud
sõnaga arvutusena.

## 1. Basil 1B: diffusion-mudel nullist ühe sõlme peal

| Väli | Sisu |
|---|---|
| Nimi | Basil 1B, Rhine AI Lab, Baseli ülikool, Šveits |
| Release | arXiv 2612.37545, 22.12.2026, kaalud ja kood väljas |
| Arhitektuur | uniform-state block diffusion, plokk 32 tokenit, looped DiT |
| Parameetrid | 1 000 251 648, 14 füüsilist plokki, edasikäik 29 plokki |
| Treening | umbes 89B tokenit, umbes 1900 H200 GPU-tundi, umbes 2 x 10^21 FLOPs |
| Juurdepääs | kaalud, treeningu ja järeltreeningu kood, andmed, vahekontrollpunktid |
| Staatus | inglise keel ainult, eesti keel nimetamata, ohutushindamine tegemata |

**Fakt:** Basil on treenitud nullist, sugupuus ei ole
ühtegi eeltreenitud kaalu. Tokenid jagunevad: 43,7B
eeltreening, 35,8B fine-tuning, 9,5B decay, siis RL
48K ülesande peal. Arvutusena 89 tokenit parameetri
kohta. Eeltreening ja SFT jooksid ühel sõlmel, kaheksa
H200 peal, umbes 1500 GPU-tundi, RL lisas umbes 410.
Autorite hinnangul kulus SDAR-1.7B treeningule 185 ja
LLaDA-1.5-8B treeningule 55 korda rohkem arvutust.
Need kordajad on autorite hinnang, mitte mõõtmine.

**Fakt:** täpsus ja kiirus liiguvad koos dekodeerimise
režiimiga, tegija mõõtmisel ühel H200-l, batch 1,
2483 küsimust neljal testil. Üks token korraga: umbes
50,00 protsenti ja umbes 330 tok/s. Soovitatud FP8
gated_of: 49,71 protsenti ja 1185 tok/s, arvutusena
3,59 korda kiirem ja -0,29 punkti. TSD checkpointi
kõige kiirem punkt: 47,10 protsenti ja 1459 tok/s,
arvutusena 4,42 korda kiirem ja -2,90 punkti. Keskmine
50,9 protsenti on SDAR-1.7B 50,8 ja LLaDA-1.5-8B 50,4
tasemel, Gemma-3-1B 48,2 ees. Piir on kaardil ausalt:
GPQA-Diamond 26–31 protsenti, juhuse 25 lähedal, mudel
teab matemaatikast ja koodist väljas vähe.

**Tõenäoline:** Basil on registeri jaoks haruldane
tervik: iga etapi tokenid ja GPU-tunnid on kirjas,
vahekontrollpunktid väljas, dekodeerimise iga
tööpunkt skooriga koos. Diffusion ei ole siin
laborimäng, vaid 1185 tok/s ühe kaardi peal batch 1
juures. Aga skoor on nelja testi keskmine matemaatikas
ja koodis, inglise keeles. Eesti keele kohta ei ütle
see midagi. Järjekorda 1469.

## 2. TinyModelMake-90M: sammud ei ole seinakell

| Väli | Sisu |
|---|---|
| Nimi | TinyModelMake-90M-v1, Kuantum-ai1, 27.12.2026 |
| Tüüp | kaaluruumi autoencoder, mitte keelemudel ise |
| Parameetrid | 90,5M, encoder 6 ja decoder 12 Transformer kihti |
| Latent | 256 kaalu tokeni kohta kokku 128 latentväärtuseks, arvutusena 2 korda |
| Treening | umbes 3,24B kaalutokenit HF checkpointidest, 2 x T4, FP16 |
| Litsents | Apache 2.0 kaardi järgi |
| Staatus | varane katse, fine-tuning testimata, eesti keel nimetamata |

**Fakt:** idee on optimeerida keelemudeli kaale mitte
otse, vaid latentruumis külmutatud decoderi kaudu.
Katse: juhuslikult algväärtustatud Spark1-27M
arhitektuur, 524 288 teksttokenit optimeerijasammu
kohta. AdamW jõudis sihtlossini 150 sammuga ja 1027
sekundiga kahel T4-l. Latent jõudis sinna 103 sammuga
ja 964 sekundiga. Arvutusena sammude kiirendus 1,46
korda, seinakella kiirendus 1,06 korda, sääst 63
sekundit ehk arvutusena 6,1 protsenti ajast.

**Fakt:** piirangud on kaardil kirjas. Üks jooks, üks
seed. Õppemäärad häälestamata. Spark1 kaalud olid
autoencoderi treeningandmetes, nii et arhitektuur ei
ole nägemata. Autoencoderi enda treeningu kulu ei ole
arvesse võetud. Kiirendus tasub ainult suurte
optimeerijasammude juures.

**Tõenäoline:** 1,46 ja 1,06 vahe on kogu lugu.
Sammude arv mõõdab optimeerijat, seinakell mõõdab
süsteemi, ja autoencoderi treening mõõdaks tervikut.
Register vajab iga treeningukiirenduse kõrvale kolme
arvu: sammud, seinakell ja abimudeli enda kulu koos
selle jaotamisega mitme treeningu peale. Ilma
kolmandata on kiirendus poolik. Järjekorda 1470.

## 3. MoGe-4D: kaalud väljas, kood ja andmed mitte

| Väli | Sisu |
|---|---|
| Nimi | MoGe-4D, Microsoft, kaalud HF-il 27.12.2026 |
| Tüüp | video 4D rekonstruktsioon, mitte keelemudel, sarnane tehnoloogia |
| Parameetrid | umbes 1,27B, DINOv2 algväärtus, kaalud umbes 2,5 GB |
| Arhitektuur | suur kontekstencoder loeb jada korra, 80M query encoder vastab kaadripaaridele |
| Litsents | CC BY-NC 4.0, äriline kasutus keelatud, väravata |
| Staatus | kood ja RigIDTrack andmed compliance review all, kuupäevata |

**Fakt:** mudel võtab tavalise RGB video ja ennustab,
kus lähtekaadri pikslid sihthetkel meetrilises 3D
ruumis asuvad. Samast käigust tulevad sügavus,
kaamera parameetrid ja punktide trajektoorid läbi
klipi. Query encoder on arvutusena 6,3 protsenti
koguparameetritest, nii et iga uus kaadripaar ei loe
videot uuesti. Autorite mõõtmisel skoor 77,22 kuuel
benchmarkil, järgmine meetod V-DPM 72,65, vahe
arvutusena 4,57 punkti ehk 6,3 protsenti suhteliselt.
Treeningklipid olid kuni 32 kaadrit, stabiilsus
väidetakse 500 kaadri peal, arvutusena 15,6 korda
pikem jada kui treeningus. Treening 64 A100 peal.

**Fakt:** tervik ei ole koos. Kaardil ei ole
installimisjuhist ega minimaalset riistvara, GitHubi
link andis 27.12 not-found vea. Projekti leht ütleb
koodi ja RigIDTrack andmete kohta coming soon,
compliance review, kuupäeva ei ole. Üks kuuest
benchmarkist on RigIDTracki enda testiosa, sama
meeskonna generaator, millega treeniti. Sõltumatut
kontrolli kaalude kõrval ei ole. Nõrkused on autorite
sõnul objektide piirid, õhukesed struktuurid ja
järsud liikumised.

**Tõenäoline:** allalaaditav ei ole käivitatav ja
käivitatav ei ole kontrollitav. Kaalud tõestavad
mudeli olemasolu, kood ja andmed tõestaksid skoori.
Register vajab iga release'i kõrvale terviku välja:
kaalud, kood, andmed, installimisjuhis ja litsents
eraldi, igaüks kuupäevaga. MoGe-4D seis on 1/5 koos
litsentsiga 2/5. Järjekorda 1471.

## Kokkuvõte

**Teooria:** tervik otsustab kolmes kohas. Basil
annab terve ahela nullist 1900 GPU-tunnini ja
dekodeerimise tööpunktid 330 pealt 1459 tok/s peale
täpsuse hinnaga arvutusena -0,29 kuni -2,90 punkti.
TinyModelMake annab 1,46 korda vähem samme, aga
seinakell ainult 1,06 korda ja abimudeli treening on
arvest väljas. MoGe-4D annab kaalud ja skoori 77,22,
aga koodi ja andmeteta ei saa kumbagi kontrollida.
Release ei ole üks asi, release on osade nimekiri
kuupäevadega. Register vajab iga mudeli kõrvale
terviku välja: kaalud, kood, andmed, juhis, litsents
ja iga kiirenduse kõrvale sammud, seinakell ja
abikulu.

Loendus: katmata 3 leidu, uut baasmudelit 2/3
(Basil ja MoGe-4D, TinyModelMake on abimudel),
kaalud avalikud 3/3, kood avalik 2/3, andmed avalikud
1/3, arvulisi skoore 3/3, sõltumatu skoor 0/3, eesti
keel 0/3. Uudised: Ling-3.3-flash, Hy4.1 Flash, Dory
2.0, LLM-jp-4.2, Neutrino-2, ETA-RL-27B, MultiVerse,
PoirotBench, KVBits, Superintelligence 1, Neo-Omni,
Opus valgujärjestused, gBench, Dripwriter, Pangram,
Qwen3.8-27B-16x, Kestrel-zero ja QunYou v6.6 juba
kaetud, Grok 4.8 ikka ilmumata.

## Allikad

- Basil 1B kaart, Rhine-AI, Hugging Face:
  https://huggingface.co/Rhine-AI/basil-1b
- Basil 1B paper, arXiv 2612.37545, 22.12.2026:
  https://arxiv.org/abs/2612.37545v1
- Basil kood, GitHub: https://github.com/Rhine-AI-Lab/basil
- TinyModelMake-90M-v1 kaart, Kuantum-ai1, Hugging
  Face, 27.12.2026:
  https://huggingface.co/Kuantum-ai1/TinyModelMake-90M-v1
- MoGe-4D kaalude kajastus, SUPERCRZY, 27.12.2026:
  https://supercrzy.com/news/microsoft-posts-moge-4d-weights-the-code-is-still-missing
