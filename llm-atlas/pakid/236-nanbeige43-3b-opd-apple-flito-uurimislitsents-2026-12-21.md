# Pakk 236 — Nanbeige4.3-3B ja Apple FLiTo: õpetaja samm ja uurimislitsents

Valmis 2026-12-21 04:12 EET. Uudiste kontroll: 20.–21.12 lipulaevad
(INTELLECT-4, Cascade-3, Glimmer 1.5, 3FS vnext) on juba pakkides
140–235. Selles pakis kaks katmata detsembri release'i: järjekorra
teema 429 (Apple FLiTo) ja Nanbeige4.3-3B, mis oli atlasesse jõudnud
ainult looped-laine loenduse reana pakis 141.

| Mudel | Firma / labor | Riik | Release | Parameetrid | Juurdepääs | Äpid |
|---|---|---|---|---|---|---|
| Nanbeige4.3-3B | Nanbeige (Kanzhun / BOSS Zhipin) | Hiina | 08.–09.12.2026 HF | 3B mitte-embedding, 4,17B kokku | Apache 2.0 kaalud, GGUF/FP8/INT4 | agent-harnessid, kohalik |
| Apple FLiTo | Apple ML Research + UC Riverside | USA | 14.12.2026 HF, 15.12 GitHub | checkpointid 3,61–7,02 GB | kaalud uurimislitsents, kood eraldi | demo, ComfyUI tuletis |

## 1. Nanbeige4.3-3B: arhitektuur sama, treeningus uus samm

**Fakt:** Nanbeige4.3-3B on looped Transformer (22 kihti kaale jookseb
kaks korda), 3B mitte-embedding parameetrit, kokku 4,17B, kontekst
524 288 tokenit. Baas on Nanbeige4.2-3B, arhitektuur ei muutunud.
Muutus on treeningus: SFT ja RL vahele lisati on-policy distillation
(OPD) õpetajalt Nanbeige4.3-33B (oktoobri release, arvutusena 11x
õpilasest suurem).

**Fakt:** OPD mehhanism tootja kaardi järgi: mitme vooru trajektoorid
lõigatakse assistendi voorude piiridelt, mõtlemise ja mittemõtlemise
vormid segatakse, ebaõnnestumisest taastumise juhtumid (tööriista
vead, kordussilmused) ja kriitilised struktuursed voorud (planeerimine,
kokkuvõte, lõpetamine) kaalutakse üles. Õpilane kirjutab iga vooru
ise, õpetaja annab tokenitaseme reverse-KL signaali ja vastuse taseme
tasu kaalub voorud ümber. Valitakse voorud, kus õpetaja on hea ja
õpilane nõrk.

**Fakt:** tootja mõõtmisel 41 benchmarki keskmine 50,67, järgmine
Spark-X2.6-4B 39,25 ja MiniCPM5-15B-A2.5B 39,19. Pika horisondi
ülesannetel on vahe suurim: DeepSWE 21,24, Terminal-Bench 4.1 12,15,
OfficeQA-Pro v2 25,56, kus sama suurusklassi rivaalid on enamasti
0–3,33. Sõltumatult mõõdetud on AA Intelligence Index 15, kõrgeim
alla 20B avatud kaalude seas (MiniCPM5-15B-A2.5B 11). Ülejäänud
skoorid on tootja omad, mõtlemine sees ja preserve_thinking sees.
Mõtlemine väljas keskmine 32,96 (19 kontori- ja süvauuringu testi),
ikka üle mõtlemisega rivaalide samas klassis (Spark 31,89).

**Fakt:** litsents Apache 2.0, ametlikud FP8/INT8/INT4/GGUF ja Dflash2
variandid, ametlikku API-d ega hinda ei ole. Kogukonna tuletised
ilmusid päevadega: GGUF kvantid KL-mõõtmisega (Q4_K_M keskmine KL
0,089 BF16 vastu, kogukonna mõõtmine H200 peal) ja abliterated
versioon, kus HarmBench-200 keeldumine langes 91,0 pealt 0,5
protsendile ja MMLU muutus -0,33 punkti (autori paarikaupa mõõtmine).

**Tõenäoline:** see on pakis 97 (õpetajamudelite klass) ja pakis 123
(Bienenelfe +OPD 65,3 versus RL 65,5) liini puhtaim näide: OPD ei
anna alati võitu, siin annab, sest õpetaja ja õpilane on sama perekond
ja andmevalik sihib vooru taseme nõrkust, mitte üldist teksti.
Register vajab õpetaja välja koos suhtega (11x) ja OPD asukoha välja
(SFT järel, RL ees). Eesti keel nimetamata, tokenizeri keeled kaardil
loetlemata.

## 2. Apple FLiTo: kaalud väljas, toode keelatud

**Fakt:** FLiTo (Fast High-Fidelity 3D Generation via Image
Supervision) teeb ühest pildist 3D Gaussians väljundi (.spz/.ply,
valikuline .glb võrk). See on destilleeritud LiTo mudelist (ICLR
2026, 25 Heun sammu): FLiTo genereerib latentsed tokenid 1 või 4
sammuga, LiTo dekodeerija teeb 3D. Repo sisaldab viis generaatorit:
1-sammuline, kaks 4-sammulist eri initsialiseerimisega ja kaks
õpetaja checkpointi. Sisend 518x518.

**Fakt:** tootja mõõtmisel (50 Objaverse objekti keskmine, tokenite
genereerimine pluss dekodeerimine, tausta eemaldus ja salvestus
väljas): 1-sammuline 0,2 s B200 peal ja 3,2 s M5 Max MacBookil,
õpetaja 5,1 s ja 188 s. Arvutusena kiirendus Macil 58,8x, B200 peal
25,5x. Projekti leht väidab FID 47 protsenti parem kui tugevaim
baasjoon ja 67,5 ms B200 peal, baasjoont nimetamata ja mõõtmise
ulatust selgitamata; kaardi 0,2 s ja lehe 67,5 ms vahe on
selgitamata. Paperit ei ole: kaardi arXiv link on kohatäide
XXXX.XXXXX. Sõltumatut hindamist ei leitud.

**Fakt:** litsents on kihiline ja äriline kasutus on väljas. Kaalud
Apple Machine Learning Research Model litsentsi all: ainult
mitteäriline teadus ja akadeemiline arendus, toote arendus ja äriline
teenus välistatud. Kood eraldi Apple tarkvaralitsentsiga. Demo
vaikimisi tausta eemaldaja BRIA RMBG-2.0 on mitteäriline, treeningu
kohtunik CC BY-NC-4.0, näidised CC BY-NC-ND 4.0, DINOv2 Apache 2.0.
Kogukonna ComfyUI sõlm vahetas tausta eemaldaja Apache 2.0 vastu,
aga kaalude litsents jääb.

**Teooria:** FLiTo on pakis 57 (maailmamudelid) ja pakis 191
(OpenMDW) liini vastasnäide: kaalud on allalaaditavad, aga
kasutusõigus on kitsam kui paljudel gated mudelitel. Register vajab
kaalude kõrvale kasutusõiguse välja (äriline / uurimine / territoorium
/ käibepiir) iga kihi kohta eraldi: kaalud, kood, sõltuvused,
väljund. Eesti keel ei puutu asjasse, sisend on pilt; tekstikäsk
puudub, seega LLM juhitava tööriistana on see puhas väljundivormi
näide pakist 225.

## Kokku

| Näitaja | Nanbeige4.3-3B | FLiTo |
|---|---|---|
| Uus asi | OPD samm SFT ja RL vahel | 1-sammuline destillatsioon 25 sammu pealt |
| Skoor | tootja 50,67 / 41 testi, AA 15 sõltumatult | tootja FID -47 protsenti, baasjoon nimetamata |
| Kaalud | Apache 2.0, äriliselt vaba | uurimislitsents, äriline keelatud |
| Sõltumatu kordus | AA indeks jah, ülejäänu ei | ei |
| Eesti keel | nimetamata | ei puutu, pildisisend |

**Teooria:** kaks mudelit on sama detsembri mustri kaks otsa:
Nanbeige annab kaalud ja õiguse koos, aga skoor on enamasti tootja
oma; Apple annab kaalud ilma õiguseta ja skoori ilma paperita.
Loendusmeetod: kaks katmata detsembri release'i (üks järjekorrast,
üks uudiste kontrollist), kaalud väljas 2/2, äriliselt vaba 1/2,
sõltumatu skoor osaliselt 1/2, eesti keel nimetatud 0/2.

## Allikad

- https://huggingface.co/Xylolabs/Nanbeige4.3-3B-GGUF
- https://huggingface.co/hletrd/Nanbeige4.3-3B-Uncensored
- https://quidproquo.cc/posts/daily/2026-12-09-model-nanbeige-nanbeige4-3-3b-en/
- https://llmmodels.org/news/lab/huggingface/
- https://mer.vin/news/apple-flito-one-step-image-to-3d-in-0-2-seconds-with-research-weights/
- https://news.flowsynt.com/apple-flito-image-to-3d-2026-12-18/
- https://ai-oriens.com/en/news/apple-flito-image-to-3d/
- https://github.com/DenisKochetov/ComfyUI-FLiTo
