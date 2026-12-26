# Pakk 342 — MOBIUS 1.0 otsustusmudel, ZAYA1.5-8B-Diffusion, Inferrax eksperdivahemälu

Kuupäev: 2026-12-24 11:42 EET run. Järjekorra teema 13 (uued mudelid uudistest).
Rapid A–H ja süntees 1 on valmis (pakid 01–09), seega jätkub 45-min tsükkel.
Katmata kontroll: MOBIUS, Inferrax ja ZAYA1.5-8B-Diffusion esinesid
INDEX.md-s 0 korda (grep, 2026-12-24).

## 1. MOBIUS 1.0: üks lugemine, 128 otsust, null väljundtokenit

| Väli | Sisu |
|---|---|
| Nimi | MOBIUS 1.0 (vllm-sr/mobius-1) |
| Firma/labor | vLLM Semantic Router meeskond, AMD Instinct treening |
| Riik | nimetamata (avatud projekt, vLLM ökosüsteem) |
| Release | 2026-12-24, tootja blogi ja HF kaalud samal päeval |
| Tüüp | multimodaalne otsustusmudel, teksti ei genereeri |
| Arhitektuur | kahesuunaline lugemine ühe korraga, iga küsimus oma readout-positsioonil ühe readout-maatriksi kaudu; selgroog Muse Glimmer 1.5 (GitHubi issue järgi) |
| Parameetrid | umbes 28,4B koos nägemistorniga; keelemudel 26,51B, readout-pea 1,7M |
| Kontekst | 65 536 positsiooni sisendile ja pikimale küsimusele |
| Juurdepääs | Apache-2.0, BF16/FP8/INT4 kaalud HF-is, tasuta API ja Space |
| Äpid | ruuterid, agendid, kaitsekihid, torud; tootja häälagent Möbi ruudib iga vooru ühe MOBIUSe lugemisega |
| Silt | Fakt (tootja algallikas), kiirused tootja mõõtmisel |

**Fakt:** ühe sisendi (tekst, JSON, pilt, video, PDF) kohta saab küsida
1–128 küsimust üheksas tüübis: choice, yes/no, score, extract, span,
verify, relation (96 suhetüüpi), box, track. Iga vastus tuleb
tõenäosusega, väljundtokeneid on API näites 0. Kuus laiendust
(extract, span, verify, relation, box, track) istuvad külmutatud tuuma
peal oma adapterite ja peadega, tuuma vastused jäävad tootja sõnul
täpselt samaks. Iga laiendus lisab umbes 0,1B parameetrit, relation
umbes 0,3B.

**Fakt, arvutusena:** viivitus tootja mõõtmisel (2000 tokeni tekst,
BF16, üks AMD Instinct MI325X): 1 küsimus 299 ms, 8 küsimust 333 ms,
128 küsimust 1,5 s. Seitsme lisaküsimuse piirhind on (333-299)/7 =
4,9 ms küsimuse kohta. 128 küsimust maksab 1500/299 = 5,0 korda ühe
küsimuse hinna, ehk 11,7 ms küsimuse kohta keskmisena. Kalibreerimine
ECE 0,03 tootja avaliku komplekti tagasihoitud poolel; sõltumatut
kordust ei ole.

**Fakt:** kvantvariandid: FP8 umbes 36 GiB ja sama vastus BF16-ga
99,3 protsendil küsimustest, INT4 keelemudeli kaalud 15,7 GB ja tipp
umbes 21 GiB, aga remote code pakib iga kaalu lahti kihi jooksmise
ajal, seega aeglasem. BF16 vajab tootja sõnul üht umbes 64 GB GPU-d.

**Teooria:** otsustusmudelite klass (pakk 36) saab siin uue kuju:
mitte üks küsimus ühe kutse kohta, vaid küsimuste pakett ühe lugemise
kohta. Registri hind peab seega olema kaheosaline: lugemise hind
sisendi kohta pluss küsimuse piirhind (siin arvutusena 4,9 ms).
Ilma selleta näeb 128 küsimust välja 128 korda kallim, kuigi
mõõdetuna on see 5,0 korda. Eesti keel tootja materjalis nimetamata.

## 2. ZAYA1.5-8B-Diffusion: sama mudel draftib ja kontrollib

| Väli | Sisu |
|---|---|
| Nimi | ZAYA1.5-8B-Diffusion |
| Firma/labor | Zyphra (San Francisco) |
| Riik | USA |
| Release | 2026-12-10 (uudistes uuesti 24.12, kuupäeva audit) |
| Tüüp | enesespekulatiivne diffusion-keelemudel, kood ja agendid |
| Arhitektuur | CCA attention + top-1 MoE, 40 kihti, 16 eksperti kihis; üks forward: 8 kausaalset kontrollpositsiooni + 16 maski lõuend |
| Parameetrid | 8,8B kokku, 1,3B aktiivne tokeni kohta; diffusion-pead +0,67B, checkpoint 9,5B |
| Kontekst | 131 072 tokenit |
| Juurdepääs | Apache-2.0 kaalud HF-is |
| Äpid | agenttöö, vLLM single_forward konfiguratsioon |
| Silt | Fakt (tootja kaart kajastuste kaudu), skoorid tootja mõõtmisel |

**Fakt:** iga pass kontrollib 7 draft-tokenit kausaalselt ja täidab
samal ajal 16 maski lõuendi ühe diffusion-sammuga järgmise drafti
jaoks; rank-256 Markovi pea parandab drafti logitid. Keskmiselt
võetakse vastu 2,2 drafti 7-st, arvutusena 31,4 protsenti, ja pass
kinnitab umbes 3,2 tokenit ühe asemel. Tootja väide: väljundjaotus
jääb samaks mis tavalisel autoregressiivsel dekodeerimisel, ka
temperatuuriga.

**Fakt, arvutusena:** kiirus tootja mõõtmisel ühel NVIDIA B200-l FP8
(478 prompti kuni 32k, väljund kuni 4096): 1 päring 1215 tok/s ja
2,1 korda kiirem kui autoregressiivne sama kaaludega; 4–64 päringut
1,7–1,8 korda; 128 päringut 25 468 tok/s ja 1,4 korda. Kiirendus
kahaneb koormuse all arvutusena (2,1-1,4)/2,1 = 33,3 protsenti.
Aktiivne osa on 1,3/8,8 = 14,8 protsenti koguarvust; diffusion-peade
lisakulu on 0,67/8,8 = 7,6 protsenti checkpointist. SWE-bench
Verified 61,1 protsenti tootja harnessis, mõtlemine sunnitult sees,
sõltumatut kordust ei ole. Keeltest deklareeritud ainult inglise.

**Tõenäoline:** see on pakis 88 diffusion-hübriidide protokolli uus
rida: kiirendus ei tule eraldi draft-mudelist (nagu Ling-3.3 dspark
pakis 340, kus sihtmudel puudus), vaid samade kaalude teisest
rollist. Võrdlus peab seega mõõtma vastuvõtumäära keele kaupa:
eesti tekstil võib 31,4 protsenti langeda ja koos sellega kogu
2,1 korda väide. Tehniline raport lubatud, ilmumata.

## 3. Inferrax: eksperdid on vahemälu, mitte mälu

| Väli | Sisu |
|---|---|
| Nimi | Inferrax v0.1.0 (repo erfanzar/inferrax, algselt inferrex) |
| Firma/labor | üksikarendaja, avatud lähtekood |
| Riik | nimetamata |
| Release | repo loodud 2026-12-22, postitus 2026-12-23 |
| Tüüp | järeldusmootor, mitte mudel: Rust + Metal 4.1, Apple Silicon |
| Arhitektuur | MLX SafeTensors mmap otse kettalt, SLRU eksperdivahemälu fikseeritud GPU plaatides, OpenAI ja Anthropic HTTP/SSE server ühes binaaris |
| Mudelid | Mistral Large 5 95B-A7B, Qwen4 MoE, Qwen3.5/Qwen3-Next, ainult tekst |
| Juurdepääs | MIT, macOS Apple Silicon, Metal 3 tagavaratee M1–M4 peal |
| Silt | Fakt (autori README ja sõltumatu auditi arvutus), kiirused autori mõõtmisel |

**Fakt, arvutusena:** Mistral 5 95B-A7B checkpoint on kettal
46,55 GiB, 512 eksperti kihis, token aktiveerib 10 ehk 1,95
protsenti ekspertidest. Inferrax hoiab tipu 23,19 GiB peal
(2,27 jagatud kaalud MXFP4 + 19,00 eksperdivahemälu + 1,92 KV ja
areenid), arvutusena 49,8 protsenti checkpointi suurusest, ja
dekodeerib autori mõõtmisel 91,1 tok/s, 1,55 korda kiiremini kui
täismälus MLX 42,6 GiB peal. Eksperdivahemälu on arvutusena
19,00/23,19 = 81,9 protsenti kogu jalajäljest: mälu suurus on
liugur, mitte jah/ei küsimus. Qwen4-35B-A3B peal 182,8 tok/s
MLX-i 81,5 vastu (2,24 korda) ja DFlash2 spekulatsiooniga
274,9 tok/s (3,37 korda), autori mõõtmisel M5 Max 64 GiB peal,
128 väljundtokenit, soojad kaalud.

**Fakt:** sõltumatu audit kontrollis aritmeetika ja Zipfi
vahemälusimulatsiooni, aga mootorit ei jooksutanud (Linux, mootor
Apple Silicon ainult). 32–36 GiB Mac on siht, mitte mõõdetud
tulemus: kõik jooksud on autori 64 GiB M5 Max pealt. Külmkäivitus,
131 072 konteksti KV surve ja mitme päringu teenindamine on
mõõtmata. Repo 7 commiti ja 265 testi loomise järel kahe päevaga.

**Teooria:** koos chonk.cpp-ga (pakk 179, eksperdivahemälu
24 GB RTX 3090 peal) on see teine sõltumatu tõend samast nihkest:
MoE tegi parameetrite arvu salvestusprobleemiks, mitte
mäluprobleemiks. Registrisse kuulub seega eksperdivahemälu osa
jalajäljest ja vahemälu tabamismäär, mitte ainult mudeli suurus.
Eesti keele kohta mootor midagi ei ütle, keel on mudeli oma.

## Loendus ja järjekord

Loendusmeetod: kolm katmata rida uudistest ja kuupäeva auditist,
igaüks kontrollitud INDEX.md grepiga (0 esinemist). Uut
baaskeelemudelit 1/3 (ZAYA1.5-8B-Diffusion, 10.12), otsustusmudelit
1/3 (MOBIUS 1.0, 24.12), mootorit 1/3 (Inferrax). Kaalud väljas
2/3 (MOBIUS Apache-2.0, ZAYA Apache-2.0), sõltumatu skoor 0/3
(Inferraxi audit kontrollis aritmeetikat, mitte kiirust), eesti
keel 0/3.

Järjekorda:
1114. MOBIUS 1.0 sõltumatu kordus ja eesti otsused: ECE 0,03 ja
piirhind 4,9 ms küsimuse kohta teise harnessiga, paki 171
protokolli 1000 eesti paari ühe lugemise pakettidena, laienduste
tuuma-muutmise väite test (pakk 342, ühendab pakid 36, 171, 174).
1115. ZAYA1.5-8B-Diffusion vastuvõtumäär eesti tekstil: kas
31,4 protsenti drafti vastuvõttu ja 2,1 korda kiirus peavad
eesti keeles, tehnilise raporti ilmumine, single_forward
koormuse kõver sõltumatult (pakk 342, ühendab pakid 88, 340).
1116. Inferrax 32 GiB Maci tegelik mõõtmine: külmkäivitus,
131k konteksti KV surve, vahemälu tabamismäär ja liuguri
kõver alla 19 GiB, võrdlus chonk.cpp-ga sama mudeli peal
(pakk 342, ühendab pakid 14, 179).

Uudiste kontroll: Hy4.1 flash ja GLM-5.4 kaalud on pakkides
336 ja 317/326 juba kaetud; Grok 4.8 ikka ilmumata, 3,6T
treeningu algus 24.12 kinnituseta.

## Allikad

- https://vllm-sr.ai/blog/mobius-1-0-one-read-every-decision/
- https://tsnmedia.org/vllm-semantic-router-mobius-1/
- https://github.com/vllm-project/semantic-router/issues/9802
- https://www.spke.com/en/ai/article/13179
- https://aicoreupdates.com/article/zaya1-5-8b-diffusion-review-free-agent-model-2-1x-faster
- https://www.ozercemkelahmet.com/articles/zaya1-5-8b-diffusion-self-speculative-decoding
- https://dev.to/erfan_zarechavoshi/building-a-rust-metal-41-llm-engine-that-runs-a-95b-a7b-moe-in-23-gib-ram-on-apple-silicon-185k
- https://dev.to/frankchu/i-audited-a-95b-moe-running-in-23-gib-of-ram-14gl
- https://fervorai.dev/articles/inferrax-95b-ai-model-23gb-mac-expert-cache/
- https://chipdispatch.com/articles/95b-parameter-moe-in-23-gib-inferrax-engine-outruns-mlx-3-37x
