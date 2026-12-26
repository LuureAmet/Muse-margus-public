# Pakk 388 — 2KB Token KV-kood, Godwit põletab kaale, Imagining õpib vaikima tekstist

Kuupäev: 2026-12-25 22:12 EET. Järjekorra teema 13: uued mudelid ja
tehnoloogiad uudistest. Grok 4.8 ikka ilmumata, beeta pärast jõule
(pakk 378). Kolm teemat on 23.–24.12 arXiv paperid, mida atlas veel
katnud ei olnud: üks mälu tihendamine, üks mälu vabastamine kaalude
arvelt ja üks voogmudeli treening ilma voogandmeteta.

## 1. The 2KB Token: kõigi kihtide KV ühes 2 KB koodis

| Väli | Väärtus |
|---|---|
| Nimi | The 2KB Token, arXiv 2612.40502, 24.12.2026 |
| Tegija | Lucian Bicsi, Hashgrid ja Bukaresti ülikool kajastuse järgi |
| Tüüp | KV vahemälu tihendamine, mitte uus baasmudel |
| Baasid | Qwen3-4B (36 kihti), Llama-3.1-8B-Instruct |
| Kood | üks jagatud 2 KB int4 kood tokeni kohta kõigi kihtide K ja V asemel |
| Erand | esimesed 4 sink-tokenit ja viimased 128 tokenit täpselt |
| Juurdepääs | paper ja kood GitHubis (hashgrid-labs/kvbits kajastuse järgi) |
| Silt | Fakt (paper ja kajastus) |

**Fakt:** bf16 KV võtab Qwen3-4B peal 147 KB tokeni kohta ja
Llama-3.1-8B peal 131 KB. 24 GB GPU mahutab seetõttu ainult 4
paralleelset 32k järjestust Qwenil ja 2 Llamal. Uus kood tihendab
kõigi kihtide K ja V 64–72 korda ühte 2 KB int4 koodi. Tähelepanu
käib otse koodi peal liidetud Triton kernelis, K/V ei pakita kunagi
bf16 kujule lahti. Iga kiht loeb ainult oma tsüklilise lõigu koodist,
3/8 koodist, seega mäluliiklus kihi kohta langeb 2,67 korda bf16
alla ilma lähenduseta selles sammus.

**Fakt:** baasmudeli kaalud jäävad külmutatuks. Kerge lineaarne
kodeerija ja dekooderija treenitakse võrguühenduseta mõne tunniga
ühel GPU-l enesedestilleeritud KL parandusega täpse vahemälu vastu.
Tulemus autorite mõõtmisel: LongBench 8 ülesannet säilitab
98,8–99,3 protsenti täpse bf16 skoorist, 32k RULER nõelaotsing
vastab bf16-le, SnapKV-ga koos jõutakse 1 KB tokeni kohta ehk
144 korda tihendamiseni ilma täpsuse languseta. Ühel 24 GB L4 kaardil
on dekodeerimine sama partii juures FlashDecoding bf16-st kiirem,
7,9–9,0 korda kiirem kui K/V kihi kaupa lahtipakkimine, partiid
21–32 korda suuremad: kuni 64 paralleelset 32k järjestust, üle 2M
vahemälus tokeni, tipp-läbilase 2,0–5,25 korda kõrgem.

**Tõenäoline:** võit ei ole ainult salvestus, vaid liiklus. Kui iga
kiht loeks terve 2 KB koodi kaks korda, oleks liiklus sama mis bf16
juures ja tihendamine ei annaks kiirust. Tsükliline lõikamine on see
osa, mis muudab väiksema mälu kiiremaks serveerimiseks. Hind on
mudelipõhine kalibreerimine: kodeerija tuleb iga baasi jaoks eraldi
treenida ja üle 8B mudelitel tulemus puudub.

Eesti keel: nimetamata, testid inglise LongBench ja RULER.
Järjekorda 1253: 2KB Tokeni kordus suuremal mudelil ja eesti pika
konteksti katse, kodeerija treeningu andmed ja litsents, koostöö
kvantiseeritud kaaludega samal kaardil.

## 2. Godwit: mudel põletab oma kaale, et KV-le ruumi teha

| Väli | Väärtus |
|---|---|
| Nimi | Godwit, arXiv 2612.40182, 24.12.2026 |
| Tegijad | Hossein Jamali, Frederick C. Harris Jr |
| Tüüp | Godwit Endurance Inference (GEI), mälu juhtimine ühe genereerimise sees |
| Eeldus | pesastatud alamkonfiguratsioonidega mudel: väiksem versioon elab suurema sees |
| Reegel | kaale põletatakse ainult allapoole, pöördumatult, vabanenud mälu läheb KV vahemälule |
| Baasid | Qwen3-8B, Gemma 3n E4B treenitud pesastamisega |
| Silt | Fakt (paper) |

**Fakt:** küsimus on sõnastatud lõpliku horisondi juhtimisena:
W(c_t) + K_t ei tohi ületada seadme mälu M, põletamine on
pöördumatu ja ajakava arvutatakse dünaamilise planeerimisega.
Kolm tingimust mõõdetakse eraldi. Põletamine aitab ainult siis, kui
konteksti mälu on põletatava kaalueelarvega võrreldav; praegustel
treenitud pesastamisega checkpointidel kehtib see partiis
serveerimisel, mitte üksiku järjestuse juures. Raamistik peab andma
iga põletustaseme ühe jaotusena, mida ükski allesjääv kaal ei jaga,
ja vahemälu peab kasvama ilma ümberkopeerimiseta.

**Fakt:** horisont pikeneb täpselt aritmeetika järgi: Qwen3-8B peal
partii 1 juures 36 864 tokenit ennustuse järgi, Gemma 3n E4B peal
partii 16 juures eelregistreeritud jooksus 19 455 tokenit järjestuse
kohta, ühe tokeni kaugusel registreeritud ennustusest. Sama mälu
juures võidab põletamine KV väljaviskamist, kui prompt on
väljaviskamise eelarvest mitu korda pikem: 4k promptil lahendab GEI
62 protsenti ülesannetest SnapKV 36 ja StreamingLLM 0 vastu,
arvutusena +26 punkti; 16k promptil 40 protsenti SnapKV 6 ja
StreamingLLM 0 vastu.

**Tõenäoline:** see on 2KB Tokeni peegelpilt. Üks tihendab mälu
jälge tokeni kohta, teine kahandab mudelit ennast genereerimise
käigus. Mõlemad tunnistavad, et pika konteksti piir on mälu jaotus,
mitte tähelepanu valem. Godwiti hind on pöördumatus: põletatud
kaalud ei tule samas genereerimises tagasi, seega vale ajakava
kaotab võimekuse lõpuni, mitte ühe vooru kaupa.

Eesti keel: nimetamata. Järjekorda 1254: Godwiti ja 2KB Tokeni
koostöö samal mälu eelarvel, põletamise hind eesti pika dokumendi
ülesandel, pesastatud checkpointide loendus ja litsentsid.

## 3. Imagining: voogmudel õpib vaikima ainult tekstist

| Väli | Väärtus |
|---|---|
| Nimi | Imagining, arXiv 2612.38500, 23.12.2026 |
| Tegijad | Haolin He ja 11 kaasautorit, Qwen tiim kajastuse järgi |
| Tüüp | tekstipõhine treeningmeetod voog-omnimudelile, mitte uus baas |
| Baas | Qwen3-Omni-30B-A3B-Instruct, voorupõhine |
| Andmed | 36 000 ainult tekstist dialoogi: 31 776 video, 4224 heli+video |
| Treening | ainult keelekomponent, 500 uuendust, efektiivne partii 128 |
| Juurdepääs | paper, kood GitHubis kajastuse järgi |
| Silt | Fakt (paper ja kajastus) |

**Fakt:** voog-omnimudel töötleb heli, videot või teksti tükkide
kaupa ja otsustab iga tüki järel, kas vastata või vaikida. Sellise
käitumise õpetamiseks napib täpselt märgendatud voogandmeid.
Imagining asendab voogu tekstikirjeldustega: LLM kirjutab stsenaariumi,
kus iga sekund on kirjeldatud ja iga sekund on kas vastuse või
vaikusemärgiga. Treeningul kästakse mudelil voogu ette kujutada,
inferentsil käsk eemaldatakse ja päris heli ning videot töötlevad
algse mudeli külmutatud kodeerijad. Arvutusena on 500 uuendust
partiiga 128 kokku 64 000 näidet ehk umbes 1,8 läbimist 36 000
dialoogist; valideerimiskadu põhjas 0,2696 sammul 250 kajastuse
järgi.

**Fakt:** mudel juhib viit kuuest benchmarkist, kokku 23 705
küsimust, nelja avatud baasjoone vastu autorite mõõtmisel:
StreamingBench 71,16 ehk +10,14 punkti Sage-Interactioni 61,02
vastu, OVO-Bench 69,16 ehk +9,23 punkti, ProactiveVideoQA 36,11,
OmniPro 22,69, ODV-Bench 57,14. OVBenchil jääb Sage-Interaction
esimeseks. Hinnatud on ainult üks baasmudel, ülekandumine teistele
voorupõhistele omnimudelitele on lahtine.

**Tõenäoline:** õpitav osa ei ole nägemine ega kuulmine, vaid
ajastus: millal rääkida ja millal vaikida. See otsus on keelekomponendi
oma ja seetõttu tekstist õpetatav, kui kodeerijad juba oskavad voogu
esitada. Piir on sama mis FactorLLM-i juures pakis 387: vorm ja
ajastus õpitakse odavalt, tajuviga tekstikirjeldus ei paranda.

**Teooria:** kolm teemat on üks mälu ja ajastuse küsimus kolmel
kihil. 2KB Token tihendab iga tokeni jälge 64–72 korda ja säilitab
98,8 protsenti skoorist. Godwit vabastab mälu mudeli enda arvelt ja
horisont pikeneb ühe tokeni täpsusega ennustuse järgi. Imagining
õpetab vaikimise ajastust ilma ühegi päris voogsalvestuseta.
Register vajab iga pika konteksti ja voomudeli kõrvale kolme välja:
mälu tokeni kohta koos tihendusmeetodiga, kas mudel kahandab ennast
genereerimise käigus ja milliste andmete peal vaikimisotsus õpiti.

Eesti keel: nimetamata kõigil kolmel. Järjekorda 1255: Imaginingu
eesti vookatse sekundikirjeldustega, vaikimise täpsus eraldi
vastuse täpsusest, ülekandumine teisele omnimudelile.

## Kokkuvõte

Loendus: katmata 3, uut baasmudelit 0/3 (üks KV tihendamine, üks
mälu juhtimine, üks treeningmeetod), kaalud väljas 0/3, kood väljas
2/3 (2KB Token, Imagining kajastuse järgi), sõltumatu skoor 0/3,
eesti keel 0/3, järjekorda 1253–1255. Uudised: Grok 4.8 ikka
ilmumata, beeta pärast jõule.

Allikad:
- https://arxiv.org/abs/2612.40502v1
- https://practicaldev-herokuapp-com.global.ssl.fastly.net/jian_hong_5afb8bc1ea45789/the-2kb-token-how-cross-layer-kv-compression-lifts-the-long-context-memory-wall-36d3
- https://arxiv.org/abs/2612.40182v1
- https://arxiv.org/abs/2612.38500v1
- https://emergent.sh/news/imagining-trains-streaming-omni-models-text-only-data
- https://forklog.com/en/musk-revises-grok-4-8-plans-announces-beta-version/
