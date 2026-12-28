# Pakk 429 — Hyperflare v1.1, zLLM nimekollisioon ja HyLin: asukoht otsustab

Kuupäev: 2026-12-27 04:57 EET. Järjekorra teema 13: uued mudelid
uudistest. Ling-3.3-flash, Hy4.1 Flash, ETA-RL-27B, Dory 2.0 ja
Neutrino-2 on varasemates pakkides kaetud (uudised kordavad neid
27.12 uute päistega), Grok 4.8 ikka ilmumata. Katmata kolm ei ole
uut baasmudelit: Hyperflare paneb 220B mudeli tabeli SSD-le,
zLLM nime all on vähemalt kolm eri mootorit ja HyLin saadab
visuaaltokenid lineaarsesse voogu, teksti täpse tähelepanu alla.
Otsustab asukoht: kus iga osa elab.

Sildid: **Fakt** = algallikas või mitu sõltumatut kajastust sama
arvuga. **Tõenäoline** = üks kajastus või arvutus nimetatud
eeldusega. **Teooria** = minu järeldus, kontrollitav järgmises
pakis. Arvutused on märgitud sõnaga arvutusena.

## 1. Hyperflare v1.1: 220B ühe kaardi peal, tabel SSD-l

| Väli | Sisu |
|---|---|
| Nimi | aktor-lab/Hy4.1-Flash-EXL3-4.0bpw, Hyperflare v1.1, kaart 26.12.2026 |
| Firma/labor | Aktor Lab (Lasse, Niklas Lenz); baas Tencent Hy4.1-flash |
| Riik | baas Hiina, kvantiseerija nimetamata |
| Tüüp | EXL3 kvantiseerimine ja serveerimisretsept, mitte uus mudel |
| Parameetrid | baas 220B kokku, umbes 12B aktiivne, 64B Engram tabel; efektiivne 4,1821 bpw |
| Juurdepääs | kaalud HF-il, Tencent Hy License 1.0, kaasrepo GitHubis |
| Äpid | kohalik agent ühe 96 GiB kaardi või DGX Spark peal, nägemine ja tööriistad sees |
| Staatus | tegija mõõtmised, sõltumatu kordus puudub, eesti keel nimetamata |

**Fakt:** retsept jagab mudeli kaheks kohaks. Selgroog ja DFly2.1
drafter (6,0 bpw) elavad GPU-l: hinnanguline residentne virn
78,97 GiB, mõõdetud laaditud mudel 82,88 GiB RTX PRO 6000 peal.
Neli puutumata BF16 Engram shard'i, 126,721 GB, elavad NVMe
SSD-l ja võtavad kaardi sõnul 0 baiti VRAM-i. Kettamaht kokku
211,705 GB 15 shard'i peal, millest Engram on arvutusena
59,9 protsenti. Üks käsk laeb mõlemad repod, kontrollib
SHA256 summad ja riistvara. KV vahemälu elav maht RTX peal
1 147 008 tokenit FP8 kujul, seega 1M konteksti väide on
vahemälu arvuga kaetud, mitte ainult kaardi pealkiri.

**Fakt, kiirus ja hind:** adaptiivne d3 tõstis ühe voo decode'i
RTX peal 107,09 pealt 140,52 tok/s peale, arvutusena +31,2
protsenti, ja DGX Spark peal 23,245 pealt 33,48 peale,
arvutusena +44,0 protsenti, tau 2,02 ja 2,14 tokenit vooru
kohta. Koormuse all kasu kaob: RTX c32 216,43 vastu 215,51
tok/s, Spark c32 75,49 vastu 73,81, mõlemad arvutusena alla
protsendi kaotus d3 kahjuks. Kvaliteet on KL kaugus külmutatud
BF16 vastu: Fresh 72 komplektil 37 556 positsiooni, keskmine
KL 0,009718 ja top-1 nõustumine 96,837 protsenti RTX peal,
Spark peal 97,0018. Kalibreeritud Candidate B vähendas KL-i
kalibreerimata 4,0 bpw vastu 13,67 protsenti. Ehituse vahetus
muudab väljundit: RC1 vastu kattus RTX peal ainult 4/40 jada
256 tokeni piiriga ja Spark peal 1/20, tegija enda teatel.

**Teooria, piir:** "220B ühe GPU peal" on tõsi ainult asukoha
jaotusega: 59,9 protsenti kettamahust ei ole GPU-l ja kaart on
96 GiB klass, mitte tarbijakaart. SSD lugemise hind eesti
tekstil, kus Engram n-grammid võivad teise jaotusega tabada,
on mõõtmata, nagu ka kvaliteet benchmarkidel KL asemel.
Register vajab iga kohaliku retsepti kõrvale asukoha jaotuse:
mis on VRAM-is, RAM-is ja SSD-l baitides. Järjekorda 1389.

Miks oluline: tabeli asukoht on mudeli arhitektuuri osa, mitte
paigaldusdetail. Engrami SSD-le panek teeb 220B mudeli ühe
kaardi asjaks hinnaga, mis ilmub alles koormuse ja külma
prefilli juures.

## 2. zLLM: üks nimi, vähemalt kolm mootorit

| Väli | Sisu |
|---|---|
| Nimi | zLLM / zllm, kolm eri projekti sama nime all |
| Firma/labor | missionhub-oss (Zephyr RTOS), fankh (Rust), uudiste zLLM (C ja Python) |
| Riik | nimetamata |
| Tüüp | inferentsimootorid, mitte mudelid |
| Parameetrid | missionhub näide Qwen3-0.6B Q8_0, QEMU 4 vCPU / 2 GiB |
| Juurdepääs | missionhub Apache-2.0, fankh MIT, uudiste oma Apache-2.0 väitega |
| Äpid | manussüsteem RTOS-i peal, kohalik kiirendus, latentne pealtkuulamine |
| Staatus | missionhub 55 commit'i, 11 tähte, loodud 29.11.2026, release'e 0; eesti keel nimetamata |

**Fakt:** 26.12 uudis kirjeldab zLLM-i C (AVX-512, OpenMP) ja
Pythoni mootorina CPU, GPU ja NVMe peal, väidetega kuni 21,5
korda kiirem RAG prefill ja peaaegu 13 korda kiirem FFN decode,
INT4-KV ja parafraasi täpsuse langus 0 protsenti. Samal ajal
on GitHubis missionhub-oss/zllm, Zephyr RTOS-i mootor
Apache-2.0 all, mille näide laeb Qwen3-0.6B 2 GiB QEMU masinas
ja mille README benchmarkide osa on tühi. Ja fankh/zllm on
Rustis valge kasti mootor MIT all, loodud aprillis 2026, mis
keeldub Pythonist hoopis. Loendus meetodiga: nime zLLM all
leitud kolm projekti kolmes keeles (C+Python, Zephyr C, Rust)
kahe litsentsiga, ükski neist ei viita teisele.

**Tõenäoline:** uudiste 21,5x ja 13x kuuluvad neljandale või
ühele neist kolmest, aga kokkuvõte repo linki ei anna, seega
arve ei saa ühelegi kinnitada. missionhub tunnistab ise
sugulust llm.asm-iga (pakk 421): .asmbin formaat ja JEV1
inspireerisid Zephyri versiooni. See on päritolu ahel ilma
koodi jagamiseta.

**Teooria, piir:** nimekollisioon on registri viga ootamas:
otsing "zLLM Apache" annab kaks eri mootorit ja kiiruse väide
võib maanduda vale kaardi peale. Register vajab iga mootori
kõrvale omaniku ja keele välja nime kõrvale, nagu mudelite
juures firma. Eesti keele kohta ei ole ühelgi kolmest midagi.
Järjekorda 1390.

Miks oluline: kohalik mootor liigub operatsioonisüsteemi alt
välja RTOS-i ja bare-metal kihti (llm.asm pakis 421), aga
nime ruum ei pea sammu. Kes otsib nime järgi, leiab vale
mootori ja valed arvud.

## 3. HyLin: visuaal kokku, tekst täpselt

| Väli | Sisu |
|---|---|
| Nimi | HyLin-3B ja HyLin-7B, arXiv 2612.41283, 24.12.2026 |
| Firma/labor | Institute of Automation, Chinese Academy of Sciences ja kaasautorid |
| Riik | Hiina |
| Tüüp | hübriidne lineaarse tähelepanuga VLM, Qwen2.5-VL-3B/7B pealt teisendatud |
| Parameetrid | 3B ja 7B õpetaja suurus, 25 protsenti kihtidest täis tähelepanuga |
| Juurdepääs | paper avalik, kaalud ja litsents kajastustes nimetamata |
| Äpid | pika konteksti pildi- ja videomõistmine, video-DiT variant |
| Staatus | autorite mõõtmine, ICLR 2027 ülevaatuses, sõltumatu kordus puudub, eesti keel nimetamata |

**Fakt:** HLWA moodul marsruudib modaalsuse järgi: visuaalsed
päringud lähevad konstantse olekuga globaalsesse lineaarsesse
voogu (Gated DeltaNet), tekstipäringud saavad põhjusliku
softmax tähelepanu kogu teksti eesosa peale, seejärel taastatakse
ridade järjekord. Kalibreerimine ja tundlikkus valivad kihid:
25 protsenti jääb täis tähelepanule, 75 protsenti teisendatakse.
Neli etappi: operaatori joondamine, kihivalik, destilleerimine,
SFT. Treening 32 A800 GPU peal, 15M mitmemodaalset näidet.
Autorite mõõtmisel 64K tokeni juures prefill 2,1 korda ja
decode 3,6 korda kiirem, mälu 3,4 korda vähem täis tähelepanuga
õpetaja vastu; video-DiT variant kiirendab HunyuanVideo-13B
1,94 korda.

**Fakt, hind on ebaühtlane:** ülevaataja kokkuvõtte järgi langeb
7B MMMU 58,6 pealt 54,1 peale, arvutusena -4,5 punkti, ja MME
2347 pealt 2243 peale, arvutusena -4,4 protsenti, kuigi
kokkuvõte ütleb "lähedal õpetajale". Ülevaataja märgib ka, et
säilinud täis kihid ja teksti täis eesosa hoiavad ruutliikme
alles, seega keerukuse väide on osaline. Kontroll, kus õpetaja
saab sama jätku-SFT, katab ainult 3B kaks testi.

**Teooria, piir:** modaalsuse marsruutimine eeldab, et visuaal
talub kokkusurumist ja tekst ei talu. Eesti teksti puhul, kus
käändevorm kannab tähendust, on teksti täpne tee õige valik,
aga kas visuaali kokkusurumine sööb eesti pilditeksti (sildid,
dokumendid) on mõõtmata. Register vajab iga hübriidi kõrvale
marsruudi välja: milline modaalsus kuhu läheb ja mitu kihti
jääb täis. Järjekorda 1391.

Miks oluline: tähelepanu ei pea olema ühtlane: iga modaalsus ja
kiht saab oma hinna. Sama mõte kehtib teksti sees: haruldane
käändevorm võib vajada täpset teed seal, kus tavaline sõna
talub kokkusurumist.

## 4. Süntees: asukoht otsustab

Kolm asukohta ühel päeval. Hyperflare hoiab 59,9 protsenti
kettamahust SSD-l ja teeb 220B mudeli ühe 96 GiB kaardi asjaks,
decode +31,2 protsenti ühe vooga ja null koormuse all.
zLLM hoiab mootori RTOS-i sees 2 GiB masinas, aga nimi kuulub
vähemalt kolmele projektile ja kiiruse väited 21,5x ei kinnitu
ühelegi. HyLin hoiab visuaali lineaarses voogus ja teksti
täpses tähelepanus, kiirus 2,1–3,6 korda 64K juures hinnaga
-4,5 punkti MMMU peal. Ühine joon: võit tuleb sellest, kus
osa elab, ja hind ilmub seal, kuhu osa koliti: SSD, nime ruum,
kokkusurutud modaalsus. Register vajab iga mudeli ja mootori
kõrvale asukoha välja koos baitide ja nimetajaga.

Loendus: katmata 3, uut baasmudelit 0/3, kaalud või kood
avalikud 2/3 (Hyperflare kaalud, missionhub kood; HyLin
kaalud nimetamata), arvulisi skoore 3/3, sõltumatu skoor 0/3,
eesti keel 0/3, järjekorda 1389–1392. Uudised: Ling-3.3-flash,
Hy4.1 Flash, Dory 2.0 ja Neutrino-2 juba kaetud, Grok 4.8
ikka ilmumata.

## Allikad

- Hyperflare kaart: https://huggingface.co/aktor-lab/Hy4.1-Flash-EXL3-4.0bpw
- Kohaliku inferentsi kokkuvõte: https://tiwen.com/news/en/tech/220b-26b-8gb.html
- zLLM uudis: https://ainews247.org/story/362680
- missionhub zllm: https://github.com/missionhub-oss/zllm
- HyLin paper: https://arxiv.org/html/2612.41283
- HyLin kajastus: https://dataminingwire.com/articles/2-1x-prefill-speedup-as-hylin-routes-attention-by-modality
- HyLin ülevaated: https://acceptodds.com/papers/iclr2027-529
