# Pakk 301 — Anthropicu Model 8 kiiruspiir, tudžja keele adapter v0.10 ja SGLangi treeninguvaba loop

Kuupäev: 2026-12-23 04:57 EET. Järjekorra ülemine teema 13
(uudiste kontroll). Kolm 21.–22.12 ilmunud katmata asja, igaüks
eri suunast: Anthropic avaldas esimese 14-päevase kiiruspiiri
katse tulemused sisemise Model 8 peal, TujiaNLP avaldas
ohustatud tudžja keele LoRA adapteri v0.10 ja SGLang 1.0.1
lisab külmutatud mudeli keskmiste kihtide kordamise ilma
ümbertreenimiseta. Uusi avalikke keelemudeleid ei ilmunud;
Kimi K3.2 Flash on pakis 271 juba kaardil.

## 1. Anthropic Model 8: 14 päeva ilma võimekusuuringuta

**Fakt.** Anthropic lõpetas sisemise mudeli Model 8 treeningu
03.12.2026. Poliitika kehtis 04.–16.12: mudelit võis kasutada
ohutus-, toote-, matemaatika- ja teadustööks, aga mitte
võimekusuuringuks. Tulemused avaldati 21.12 koos redigeeritud
poliitikaga. Model 8 ei ole avalik Claude'i release;
parameetrid, kontekst ja hind on avaldamata.

Neli peatatud tööliiki:

| Peatatud | Lubatud |
| --- | --- |
| arvutusvõimendi otsimine (compute multiplier) | ohutus- ja joondustöö |
| kernelid ja treeningu kiirendamine | matemaatika ja teadus |
| RL keskkonnad ja andmed võimekuse jaoks | toode ja turvaparandused |
| teiste mudelite juhtimine samaks tööks | Model 8 enda hindamine |

**Fakt.** Piir tõmmati töö eesmärgi järgi, mitte tööriista
järgi: Model 8 võis parandada olemasoleva treeningkeskkonna
reward hack'i ja hinnata mudeli käitumist, aga ei võinud
pakkuda muudatusi, mis teevad tulevase mudeli võimekamaks.
Jõustamine oli peamiselt töötajate oma järgimine, teise kihina
agendid ja automaatne jälgimine, kolmandana kinnitus enne
kasutust ja väike tiim, kes vastas üle 95 protsendile
küsimustest 24 tunni jooksul.

**Fakt (tootja mõõtmine).** Võimekustöö osakaal Model 8
kasutusest arvutusmahu järgi oli hinnanguliselt 0,3 protsenti
(95 protsendi usaldusvahemik 0,1–1,1), Model 7 esimesel 14
päeval 12 protsenti (11–14). Arvutusena on see 40x väiksem
osakaal ja -97,5 protsenti; Anthropic ise ütleb umbes -98
protsenti. Mõõtja oli agent, kes klassifitseeris juhusliku
valimi transkriptidest ja uurimisülesannetest, suurema
arvutusmahuga projektidest rohkem. Hindamise ja uute
versioonide treeningu arvutus on mõlemast arvust väljas.

**Fakt.** Üks reegel ei pidanud: matemaatika ja teaduse
tulemused tohtisid sündida, aga ei tohtinud jõuda treeningusse.
Agendid loevad ja ehitavad üksteise tulemuste peale, päritolu
jälgimine osutus raskeks, kontroll leidis küll 0 keelatud
tulemust treeningandmetes, aga Anthropic ütleb ise, et kontroll
võis osa mööda lasta. Reegel võeti pärast katset maha ja
hilisemaid mudeleid tohib nende tulemuste peal treenida.

**Teooria.** See on esimene mõõdetud juhtum, kus mudeli
kasutusõigus jaguneb töö liigi järgi ja jagunemist mõõdetakse
arvutusmahu osakaaluna. Registri jaoks on see uus juurdepääsu
vorm: mitte kes pääseb mudelile ligi, vaid millise eesmärgiga.
Nõrk koht on sama mis kaitsekihil pakis 129: reegli kirjutaja,
tõlgendaja ja mõõtja on üks ja sama labor, sõltumatut kordust
ei ole (0/1). Ja 0,3 protsenti mõõdab Model 8 kasutust, mitte
seda, kui palju võimekustööd tegelikult hilines — vanemad
mudelid tegid peatatud töö edasi.

| Mudel | Firma / riik | Valmis | Juurdepääs | Huvitav omadus | Silt |
| --- | --- | --- | --- | --- | --- |
| Model 8 | Anthropic / USA | 03.12.2026 | sisemine, 14 päeva eesmärgipiirang | võimekustöö 0,3 vs 12 protsenti arvutusmahust | Fakt (tootja mõõtmine) |
| Model 7 | Anthropic / USA | enne detsembrit | sisemine | võrdlusjoon samale mõõdikule | Fakt |

Eesti keel: nimetamata, ei kohaldu sisemisele mudelile.

## 2. tujia-llm v0.10: ohustatud keele adapter

**Fakt.** TujiaNLP avaldas 22.12.2026 Hugging Face'is
`tujia-llm-8b-v0.10`: LoRA adapter Qwen3-8B baasmudeli peal
(mitte instruct), rank 16, 16 kihti. Tudžja on Hiina
vähemuskeel, ohustatud, standardse kirjakeeleta; mudel teeb
hiina ja tudžja vahel sõnaotsingut ja lühilause tõlget ning
tudžja pealt inglise tõlget. Kaalud on ainult uurimiskasutuseks,
treeningkorpused ei ole kaasas (`license=internal-only`),
baas hoiab Apache 2.0.

**Fakt.** Kumulatiivsed treeningsammud 101 500 kaheksa etapi
peale (v0.1 35 000 kuni v0.10 2 500), v0.10 retsept 335 978
rida, 218 945 unikaalset prompt-vastuse paari. Toonikontroll:
0 puuduva tooniga rida 335 978 treeningrea peal. IPA
normaliseeritakse nii, et iga murdepunkti algne tooniväärtus
säilib ega sulandu teistega; treeningtekst on ASCII
pinyin, IPA tuleb väljundväljana, et tokenizer foneetilisi
sümboleid ei lõhuks.

| Mõõdik (tootja, külmutatud gold, seed 42) | v0.6 | v0.10 |
| --- | --- | --- |
| Lexicon 500, esimese kandidaadi täpne | 6,8% | 19,2% |
| Lexicon 500, sarnasus vähemalt 0,8 | 14,8% | 36,6% |
| Laused 100, IPA sarnasus toonidega | 0,3577 | 0,4938 |

Arvutusena on täpne sõnaotsing kasvanud 2,82x ja lausesarnasus
+38,1 protsenti v0.6 vastu sama normaliseerimisega. Kaart ütleb
ise piirid välja: täpne otsing ikka alla 20 protsendi,
keeldumismehhanismi ei ole (sõnastikuväline sõna saab
väljamõeldud vormi), lõuna-tudžja (Luxi) on igas versioonis
nõrgim, kõnelejate nõusolek allikate kaupa kinnitamata.
GGUF ehitus on eraldi repos: Q4_K_M 4,7 GB ühe failina
ModelScope'is, HF-is viis shard'i.

**Teooria.** See on vastand suveräänsetele mudelitele pakis 18:
üks autor, üks adapter, keele enda andmed lukus, aga
mõõtmine ausam kui enamikul lipulaevadel — külmutatud gold,
lekkekontroll tühi, negatiivsed versioonid (v0.3, v1.0–v1.3
180 000 sammu nullist) kirjas koos põhjusega, miks ei
avaldata. Eesti nurk: sama retsept sobib murrete ja
väikekeelte adapteritele, kus toon või kääne peab säilima
murdepunkti kaupa; pakis 45 loendatud eesti LoRA-dest ühelgi
sellist gold-protokolli kaardil ei olnud.

| Mudel | Autor / riik | Release | Parameetrid | Juurdepääs | Silt |
| --- | --- | --- | --- | --- | --- |
| tujia-llm v0.10 | TujiaNLP / Hiina | 22.12.2026 | Qwen3-8B + LoRA rank 16 | kaalud uurimiskasutuseks, andmed lukus | Fakt |
| tujia-llm v0.10 GGUF | TujiaNLP / Hiina | 22.12.2026 | Q4_K_M 4,7 GB | sama piirang, llama.cpp/Ollama | Fakt |

Eesti keel: 0/1, ei ole eesmärk; väärtus on protokoll.

## 3. SGLang 1.0.1: treeninguvaba loop serveerimises

**Fakt.** SGLang 1.0.1 ilmus 22.12.2026 (2256 PR-i, 485
kaastöötajat, Apache 2.0, 21 uut mudelit). Lipp
`--training-free-loop` käivitab külmutatud mudeli keskmiste
kihtide akna inference'is rohkem kui üks kord, kaale muutmata:
samm summutatakse valemiga x1 = beta*g(x0) + (1-beta)*F^K(x0),
kus F jagab akna uuenduse K väiksemaks sammuks. Alus on paper
"Training-Free Looped Transformers" (arXiv:2605.23872), mis
mõõtis valikvastuseid ja sai Qwen3-4B-Instruct peal MMLU-Pro
+2,64 punkti; AIME-d ja gpt-oss-i paper ei testinud.

**Fakt (PR autori mõõtmine, üks H100 haru kohta).** gpt-oss-20b
madalal reasoning-pingutusel, AIME 2025, 30 ülesannet x 64
seemet:

| Seadistus | Täpsus | Keskmised reasoning-tokenid |
| --- | --- | --- |
| low | 0,370 | 1466 |
| low + loop kihid 6–9 | 0,3705 | 1609 |
| low + loop kihid 12–15 (vaikimisi) | 0,449 | 2080 |
| low + loop kihid 9–12 | 0,480 | 2975 |
| low + loop kihid 15–18 | 0,559 | 6400 |
| medium | 0,723 | 9619 |
| high | 0,890 | 34 973 |
| high + loop kihid 12–15 | 0,885 | 34 312 |

Arvutusena: vaikimisi aken annab +7,9 punkti (release notes
ütleb +7,6) tokenite +41,9 protsendi eest; täpsus 1000 tokeni
kohta langeb 0,252 pealt 0,216 peale, ehk loop ostab aega,
mitte tõhusust. PR autor ütleb ise, et kõik loop-punktid
lamavad pingutuse baasjoone kõveral ja high pingutusel kasu
kaob (-0,4 ± 1,7 punkti). Qwen3-8B ja Qwen3-30B-A3B
mitte-mõtlevas režiimis liikusid -1,2 kuni +1,8 punkti,
väljund kasvas ainult 3–15 protsenti gpt-oss-i 42–337 vastu.

**Fakt.** Piirid on praktilised: loop lülitab välja speculative
decoding'u, data-parallel attention'i, prefill-decode
lahutuse ja torch.compile'i; toetatud on ainult GPT-OSS,
Llama, Qwen2, Qwen3 ja Qwen3-MoE. Radix cache muudab väljundit:
16 promptist 15 andis teisel saatmisel teise greedy teksti, sest
uued tokenid loopivad muutmata vahemälu KV vastu. Ajakulu
mõõdeti ainult otsast otsani: 5,4 minutit ilma, 8,2 loopiga,
medium pingutus 66,2 minutit.

**Teooria.** Looped arhitektuur jaguneb nüüd kolmeks: treenitud
loop (Inkling 2 Mini pakis 39, Grok-i teekaart pakis 141),
adapteriga loop (ALL-Qwen4 pakis 160, kus loop käivitus
E[T]=1,0003 ehk peaaegu mitte kunagi) ja nüüd serveerimise
lipp ilma ühegi uue kaaluta. Kolmas on odavaim levitada ja
kõige raskem registrisse kirja panna: sama checkpoint, sama
nimi, teine forward pass. See on sama klass mis pakis 33
vaikne asendus, ainult et siin on muutus kasutaja enda lipp
ja mõõdetud kõver näitab, et kasu on pikem mõtlemine, mitte
sügavam võrk.

## Loendus ja järjekord

Loendusmeetod: katmata asjad 21.–22.12 uudistest, mis ei ole
INDEX-is ega varasemates pakkides (kontrollitud nimeotsinguga
INDEX-ist: Kimi K3.2 Flash juba pakis 271, seepärast väljas).

| Näitaja | Arv |
| --- | --- |
| Katmata asju kaardil | 3 |
| Uusi avalikke keelemudeleid | 0/3 |
| Kaalud avalikud | 1/3 (tujia adapter, uurimispiiranguga) |
| Sõltumatu skoor | 0/3 |
| Eesti keel nimetatud | 0/3 |

Järjekorda: 991 Anthropicu kiiruspiiri järgmine katse ja
eesmärgipiirangu väli registrisse; 992 tudžja protokolli
ülekandmine eesti murdeadapterile; 993 treeninguvaba loopi
kordus eesti testidel ja serveerimislipu väli registrisse.

## Allikad

- Anthropicu katse kokkuvõte ja numbrid:
  https://news.sulat.com/2026/12/22/anthropic-speed-limit/
- tujia-llm v0.10 mudelikaart:
  https://huggingface.co/TujiaNLP/tujia-llm-8b-v0.10
- tujia-llm v0.10 GGUF kaart:
  https://huggingface.co/TujiaNLP/tujia-llm-8b-v0.10-gguf
- SGLang 1.0.1 loopi mõõtmised:
  https://sysnote.net/news/sglang-1-0-1-adds-training-free-loop-gpt-oss-20b-gains-7-6-points-on-aime-2025-a
- SGLang 1.0.1 release kokkuvõte:
  https://aicoder.com/news/news-20261222-sglang-v1-0-1-2256-prs-training-free-loop-nvfp4
