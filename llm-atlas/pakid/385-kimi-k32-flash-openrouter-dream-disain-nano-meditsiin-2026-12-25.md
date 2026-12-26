# Pakk 385 — Kimi K3.2 Flash OpenRouteri marsruut, DREAM disainikaart, nano-meditsiinimudel

Kuupäev: 2026-12-25 19:57 EET. Järjekorra teema 13: uued mudelid
uudistest. Grok 4.8 ikka ilmumata, beeta pärast jõule (pakk 378).

## 1. Kimi K3.2 Flash sai ise-teenindatava marsruudi enne oma API-t

| Väli | Väärtus |
|---|---|
| Nimi | Kimi K3.2 Flash, ID `moonshotai/kimi-k3.2-flash` |
| Firma / riik | Moonshot AI, Hiina |
| Release | teade 22.12.2026 (pakk 271); OpenRouteris 25.12.2026 |
| Tüüp | multimodaalne reasoning, tekst/pilt/video sisse, tekst välja |
| Parameetrid | avaldamata |
| Kontekst | 1 048 576 tokenit, väljund kuni 943 718 |
| Juurdepääs / hind | OpenRouter 0,30 / 1,20 USD 1M tokeni kohta, vahemälu lugemine 0,006; üks pakkuja, Moonshot ise |
| Äpid | Kimi Work, Kimi Code, Kimi.ai, Kimi äpp |
| Staatus | API marsruut elus; oma Kimi API ikka müügi kaudu; kaalud lubatud, väljas ei ole |
| Silt | Fakt (OpenRouteri kirje ja teated 25.12) |

**Fakt:** pakis 271 oli hind teatatud, aga API platvormil mudelit ei
olnud. 25.12 läks mudel OpenRouteris elavaks sama hinnaga:
0,30 sisend, 1,20 väljund, 0,006 vahemälu lugemine 1M tokeni kohta.
Arvutusena on vahemälu lugemine 50 korda odavam kui tavaline sisend
(0,30 / 0,006). Pakkujaid on üks, Moonshot ise, ruuter ei vali
midagi. Läbilase umbes 108–113 tok/s ja viivitus 1,22–1,70 s on
OpenRouteri enda mõõtmised eri lugemistel, mitte sõltumatu test.

**Fakt:** Moonshoti enda Kimi API ei müü mudelit ikka ise-teenindusega,
dokumentatsioon saadab müügi juurde. ByteDance'i Volcano Engine müüb
seda alates 23.12 Ark Agent Plani sees Mandri-Hiinas. Üks mudel, kolm
marsruuti kolme erineva väravaga: ruuter avalik, oma API müügivärav,
Hiina pilv plaani sees. EL-i regioonisisest marsruuti OpenRouteri
kirje järgi ei ole.

**Tõenäoline:** kaalude lubadus "lähinädalatel" püsib, aga HF reposid
25.12 seisuga ei leitud. Sõltumatut skoori ei ole, hind üksi ei ütle
ülesande hinda.

Eesti keel: nimetamata. Järjekorda 1244: kaalude ilmumine, eesti
mõõtmine OpenRouteri kaudu, EL marsruut.

## 2. DREAM: mudelikaart ilma mudelita

| Väli | Väärtus |
|---|---|
| Nimi | DREAM (Hitelcy/DREAM) |
| Firma / riik | Lumen, riik nimetamata, silt region:us |
| Release | kaart 25.12.2026 07:10 UTC |
| Tüüp | base, disain |
| Arhitektuur | 24 blokki: 20 gated state-mixer + 4 täistähelepanu libiseva aknaga; d_model 1280, 50k BPE |
| Parameetrid | siht 500M, treenimata |
| Kontekst | siht 2M tokenit, enamasti fikseeritud olekus |
| Juurdepääs / litsents | Apache 2.0 silt, allalaadimisi 0, kaale ei ole |
| Huvitav omadus | adjuster muudab inferentsi ajal kaale ja struktuuri, kontrollija held-tokenitel |
| Staatus | disain; treener, tokenizer, kood, checkpointid ja hindamised tegemata |
| Silt | Fakt (kaardi enda tekst) |

**Fakt:** kaart ütleb ise: "Nothing is trained yet". Mõtlemistasemed
0–4 valib mudel ise, kasutaja lülitit ei ole; tasemed 3–4 võivad
muuta parameetreid ja konteksti. Live adjuster pakub inferentsi ajal
kaalude ja struktuuri muudatusi, õpitud ennustaja hindab kao muutust,
kontrollija mõõdab held-tokenitel ja ainult paranev muudatus jääb.
Oma append-only parameetrivorm räsidega ja Rusti optimeerija nimede
kaupa. Esimene andmestik FineWeb-Edu 10B tokenit, arvutusena 20
tokenit parameetri kohta, umbes 3e19 FLOPs ja 300 GPU-tundi Kaggle
2x T4 peal, umbes 10 nädalat kvoodi järgi.

**Teooria:** see on registeri jaoks uus liik: kaart enne mudelit.
HF loendus loeb selle mudeliks (kind: Model, Apache 2.0), aga kaale,
koodi ega skoori ei ole. Sama muster mis Kairos pakis 382, aga
vastupidine: Kairos oli vana paper uue release'i sildiga, DREAM on
aus disain tulevase mudeli sildiga. Loendus peab eristama kaardi,
kaalude ja skoori olemasolu.

Eesti keel: nimetamata, 50k BPE eesti kate teadmata. Järjekorda
1245: esimene checkpoint, adjusteri kontrolli protokoll, kas
held-tokenite kontrollija ei leki treeningusse.

## 3. Nano-meditsiinimudel 51,5M: õpetaja andmed võidavad suuruse

| Väli | Väärtus |
|---|---|
| Nimi | nimetu nano-meditsiinimudel (Hsiao ja Dutta) |
| Firma / riik | teaduspaper, arXiv 2612.39824, 23.12.2026 |
| Tüüp | decoder-only meditsiini QA, nullist |
| Parameetrid | 51,5M; võrdlus BioGPT 347M |
| Treening | umbes 318 000 sünteetilist näidet, õpetaja Qwen3-14B |
| Juurdepääs | paper; kaalude ja litsentsi seis kokkuvõttes nimetamata |
| Äpp | ROBOTIS OP3 humanoidrobot, seadmes |
| Staatus | autorite mõõtmine, sõltumatu kordus puudub |
| Silt | Fakt (paperi kokkuvõte) |

**Fakt:** kuldstandardi komplektil ChatGPT-5 kohtunikuga 38 protsenti
õigeid vastuseid BioGPT 13 protsendi vastu. Arvutusena on mudel
6,7 korda väiksem (347 / 51,5) ja skoor 2,9 korda kõrgem (38 / 13).
Hindamine kolmes kihis: treeningkomplekti meenutus, parafraasi
üldistamine, teadmise üldistamine. Inglise voolavus ja grammatika
üle 90 protsendi kõigil tasemetel autorite mõõtmisel.

**Tõenäoline:** võit tuleb õpetaja sünteetilisest andmest ja
ülesande kitsusest, mitte arhitektuurist: BioGPT on üldine
biomeditsiini mudel, nano on treenitud täpselt QA vormile. 38
protsenti on absoluutselt madal ja kohtunik on mudel, mitte arst.
Kuldstandardi suurus ja kattuvus sünteetiliste näidetega on
kokkuvõttes nimetamata.

**Teooria:** väikese mudeli tee on sama mis pakis 107 eesti õpikul:
filtreeritud sünteetika ja kontrollija otsustavad rohkem kui
parameetrid. Eesti meditsiini QA nano sama retseptiga on teostatav
ühe GPU peal, aga kohtuniku ja kuldstandardi ehitus on töö.

Eesti keel: puudub, ainult inglise. Järjekorda 1246: kaalud ja
litsents, kuldstandardi suurus ja kattuvus, eesti nano retsept.

## Kokkuvõte

**Teooria:** kolm teemat on üks küsimus kolmel kihil. Kimi näitab,
et marsruut võib ilmuda enne oma API-t ja kaale. DREAM näitab, et
kaart võib ilmuda enne mudelit. Nano näitab, et skoor võib ilmuda
ilma suuruseta, kui õpetaja andmed ja kohtunik on paigas. Register
vajab iga kaardi kõrvale kolme välja: marsruudi värav, artefakti
olemasolu (kaart/kaalud/kood/skoor eraldi) ja kohtuniku päritolu.

Loendus: katmata 3, uut baasmudelit 1/3 (nano treenitud; Kimi
marsruudiuuendus, DREAM disain), kaalud väljas 0/3, sõltumatu skoor
0/3, eesti keel 0/3, järjekorda 1244–1246. Uudised: Grok 4.8 ikka
ilmumata.

Allikad:
- https://openrouter.ai/moonshotai/kimi-k3.2-flash-20261221
- https://runtimewire.com/article/kimi-k3-2-flash-gets-self-serve-api-access-through-openrouter
- https://intelligenz-welt.de/en/articles/kimi-k3-2-flash-api-preise/
- https://huggingface.co/Hitelcy/DREAM
- https://arxiv.org/abs/2612.39824v1
