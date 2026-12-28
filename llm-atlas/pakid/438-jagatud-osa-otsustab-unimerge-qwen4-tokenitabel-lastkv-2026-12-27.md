# Pakk 438 — jagatud osa otsustab: Uni-Merge Qwen4, staatiline tokenitabel ja LastKV

Kuupäev: 2026-12-27 11:42 EET. Järjekorra teema 13: uued
mudelid uudistest. Uut baasmudelit 27.12 uudistes ei ole:
Ling-3.3-flash, Hy4.1 Flash, Neutrino-2, Sage-NCP,
ETA-RL-27B, LLM-jp-4.2 ja Dory 2.0 on juba kaetud,
Grok 4.8 ikka ilmumata (viimane sõna 24.12: 1,8T looped
beeta pärast jõule, kuupäeva, hinna ja mudeli ID-ta).
Katmata kolm asja jagavad üht kuju: midagi, mida iga osa
enne eraldi hoidis, pannakse ühiseks. Uni-Merge sulatab
10 spetsialisti ühte checkpointi, staatiline tokenitabel
asendab ruuteri ühise harjumusega ja LastKV laseb kõigil
kihtidel lugeda ühe, viimase kihi KV-vahemälu. Otsustab
jagatud osa ja selle nimetaja, mitte kogusuurus.

Sildid: **Fakt** = algallikas või mitu sõltumatut
kajastust sama arvuga. **Tõenäoline** = üks kajastus või
arvutus nimetatud eeldusega. **Teooria** = minu järeldus,
kontrollitav järgmises pakis. Arvutused on märgitud
sõnaga arvutusena.

## 1. Uni-Merge-Qwen4-35B-A3B-General-10in1: 10 spetsialisti, üks checkpoint

| Väli | Sisu |
|---|---|
| Nimi | Uni-Merge-Qwen4-35B-A3B-General-10in1, inclusionAI, 27.12.2026 |
| Firma / riik | Ant Group inclusionAI, Hiina; baas Qwen4-35B-A3B, Alibaba |
| Tüüp | sparse-MoE hübriid merge, esimene Uni-Merge perekonnas |
| Skaala | 35B kokku, 3B aktiivne; 10 spetsialisti: 3 täiskaalu BF16 + 7 LoRA või kirurgilist adapterit, 6 keelemudelit + 4 multimodaalset |
| Juurdepääs | Apache-2.0, üks BF16 checkpoint; GGUF Q4_K_M, Q5_K_M, Q6_K, Q8_0 koos nägemisprojektoritega eraldi repos |
| Staatus | tootja kaart kajastuse kaudu, eesti keel nimetamata |

**Fakt:** repo loodi 27.12 kell 01:32 UTC ja kaart
märgib litsentsiks Apache-2.0. Merge meetod on
Base-Anchored Zero-Init CalibFlow, ümbertreeningut ei
ole ja inferentsi lisakulu kaardi sõnul ei ole.
Tootja enda arvud: 19 tuumbenchmarki keskmine tõuseb
baasi 75,13 pealt 77,64 protsendile, vahe +2,51
punkti, ja merge võidab baasi 14 benchmarkil 22-st,
arvutusena 63,6 protsenti ridadest. Kaotused on kaardil
samuti näha: AIME-2025 langeb 77,50 pealt 67,50 peale,
-10,00 punkti, GPQA-Diamond 76,26 pealt 74,75 peale ja
OR-Bench 51,81 pealt 49,67 peale. Sõltumatut kordust ei
ole ja spetsialistide nimesid kajastus ei loetle, seega
litsentsiahel 10 vanema kaupa on kontrollimata, kuigi
kaart ütleb, et kõik 10 on Apache-2.0.

**Teooria, jagamine:** merge keskmine varjab sama
asja, mida pakk 436 näitas keskmise juures: +2,51
punkti keskmises koos -10 punkti matemaatikas tähendab,
et jagatud checkpoint ostab laia paranemise ühe
terava oskuse hinnaga. Küsimus ei ole, kas merge töötab,
vaid milline spetsialist AIME languse eest vastutab ja
kas kaalude muutmine ühe vanema osakaalus taastab selle
ilma keskmist kaotamata. Eesti keel on mõõtmata kahel
tasandil: kas eesti keel elab ühes 10 spetsialistist või
mitte üheski, ja kas merge lahjendab seda nii nagu
AIME-t. Register vajab iga merge'i kõrvale vanemate
nimekirja koos vormiga (täiskaal või adapter), osakaalu
ja halvima rea välja keskmise kõrvale. Järjekorda 1425.

## 2. Look It Up: ruuteri asemel staatiline tokenitabel

| Väli | Sisu |
|---|---|
| Nimi | Look It Up: A Static Token Table Carries Most of a Routed FFN's Gain, arXiv 2612.39962, 23.12.2026 |
| Autorid | Daniel Zhang, Zheng (Winston) Ma, Jiazhen Chen, Jiacheng Chen, Ali Ghodsi; Waterloo ülikool ja Beijing Institute of Technology |
| Tüüp | meetod, mitte mudel: MoE ruuteri asendus tokeni ID tabeliga |
| Skaala | GPT-2 stiilis mudelid 51M, 124M ja 350M; igas kihis fikseeritud tuum pluss 4 rühma, token avab keskmiselt umbes 2 |
| Juurdepääs | paper; koodi ja kaalude seis kajastuses nimetamata |
| Staatus | autorite mõõtmine inglise tekstil, eesti keel nimetamata |

**Fakt:** kõigepealt treenitakse doonormudel päris
ruuteriga, siis loetakse ruuteri harjumus 8 miljoni
tokeni pealt tabeliks: iga tokeni ja kihi kohta jah-ei
rida, millised rühmad avanevad. Doonor visatakse ära ja
uus mudel treenitakse fikseeritud tabeliga nullist;
tokeni ID otsustab rühmad, rühmad ise töötlevad tokenit
ikka kontekstis. Tulemus autorite mõõtmisel: 124M
juures taastab tabel 85,2 protsenti ruuteri lossivõidust
tavalise GPT-2 vastu, 51M juures peaaegu kogu võidu ja
350M juures uuesti 85 protsenti. Kontroll, kus read
vahetatakse sama rühmade arvu ja sarnase sagedusega
tokenite vahel, langetab taastumise 124M juures 59,7
protsendile, arvutusena 25,5 punkti vähem: loeb, millised
tokenid parameetreid jagavad, mitte ainult mitu rühma
avaneb. Piirid autorite endi sõnul: mudelid kuni 350M,
inglise tekst, tabeli jooksud kasutasid veidi rohkem
treeningarvutust, sest ruuter avab sihtväärtusest veidi
vähem rühmi, võrdse arvutuse vahe mõõtmata, ja tabel
vajab enne treenitud doonorit.

**Teooria, jagamine:** ruuteri töö on osaliselt
avastamine, millised tokenid peavad parameetreid
jagama, ja see avastus mahub tabelisse, mis ei loe
konteksti. Kui see peab ka suuremas skaalas, on osa
MoE võidust sõnavara struktuur, mitte dünaamiline
otsus, ja serveerimine saab ruuteri arvutuse ja
tasakaalustamise probleemi tabeli vastu vahetada.
Eesti nurk on terav: käändevormid on eri tokenid, seega
tabel otsustab, kas "majale", "majast" ja "majaga"
jagavad rühmi või õpivad eraldi; inglise keele peal
tehtud tabel seda ei näita. Register vajab iga MoE
skoori kõrvale ruuteri vormi välja: dünaamiline,
staatiline tabel või hübriid, koos doonori ja tabeli
ehitamise tokenite arvuga. Järjekorda 1426.

## 3. LastKV: kõik kihid loevad viimase kihi KV-vahemälu

| Väli | Sisu |
|---|---|
| Nimi | Last Layer KV Cache is All You Need (LastKV), Zefan Cai jt, UW-Madison ja Adobe Research, COLM 2026 ER Workshop Spotlight |
| Tüüp | arhitektuuri ja vahemälu meetod, mitte baasmudel |
| Skaala | keelemudelid 124M, 760M ja 3B; ka video 1.3B ja NVS |
| Juurdepääs | avatud kood GitHubis, vLLM tugi; litsents kajastuses nimetamata |
| Staatus | autorite mõõtmine ja üks kriitiline korduslugemine, eesti keel nimetamata |

**Fakt:** vanemad lõpetatud tükid hoiavad ainult
viimase kihi KV-d ja iga kiht järgmistes tükkides
attendib sellele: tokeneid ei visata ära ja
lisamälutokeneid ei lisata, püsiv KV salvestus liigub
1/L poole, kus L on kihtide arv. Mõõdetud: 3B mudeli
128K konteksti KV langeb 36,000 pealt 3,750 GiB peale
4K tükkidega A100 peal, arvutusena 9,6 korda ja
89,6 protsenti vähem; vLLM-is H100 peal vanem ajalugu
128 pealt 4 KiB peale tokeni kohta, arvutusena 32
korda. Ablatsioonid 124M juures: eelmise tüki
segamine eemaldamine langetab RULER keskmise 17,52
pealt 12,17 peale, -5,35 punkti, ja rekurrentse
tagasiside eemaldamine 9,43 peale, arvutusena
-8,09 punkti ehk 46,2 protsenti; viimase kihi jagamine
võidab varasemate kihtide jagamist. Hinnad samuti
mõõdetud: treening +7,8 kuni +13,5 protsenti 4K ja 8K
tükkide juures, aga 1K tükkide juures 2,11 korda
aeglasem samm; 124M saba loss on kõrgem, 3,1067 vastu
3,0869, ja 760M RULER vahe on 0,1 punkti, 34,3 vastu
34,2. Arvud mõõdavad ainult füüsilist KV eraldust,
kaalud ja tööruum on väljas, ja tihe attention jääb
O(T ruudus). max-num-seqs 64 juures kasvab keskmine
logprob vahe 0,011 peale, põhjus teadmata.

**Teooria, jagamine:** LastKV ja 2KB Token pakist 388
on sama liikumine kahelt poolt: kihtide eraldi mälu
asendatakse ühe jagatud esitusega ja küsimus on, mis
informatsioon jagamisel kaob. LastKV vastus on, et
kaotus elab tükkide piiridel ja rekurrentsuses, mitte
tokenite äraviskamises, sest ablatsioonid näitavad
kohta, kus skoor kukub. Eesti pikk kontekst, näiteks
seaduse või haldusdokumendi käändevormide viited üle
tükipiiri, on koht, kus piiriefekt võib keele kaupa
erineda. Register vajab iga KV-skoori kõrvale jagamise
vormi välja: milline kiht või kood jagatakse, tüki
suurus, segamine ja rekurrentsus sees või väljas, koos
nimetajaga, kas mõõdeti ainult KV eraldust või kogu
mälu. Järjekorda 1427.

## Kokkuvõte ja loendus

**Teooria:** jagatud osa otsustab kolmes kohas:
checkpoint jagab 10 spetsialisti üheks ja maksab
terava oskuse langusega, tabel jagab tokenid rühmadesse
ilma konteksti lugemata ja hoiab 85,2 protsenti ruuteri
võidust, vahemälu jagab ühe kihi KV kõigile kihtidele
ja maksab tükipiiri ja treeningu hinnaga. Ühine küsimus
on alati sama: mis kaob jagamisel ja milline rida seda
näitab. Register vajab iga skoori kõrvale jagamise
välja koos nimetajaga: mis jagatakse, kelle vahel ja
halvim rida keskmise kõrval.

Loendusmeetod: katmata asjad selles pakis, igaüks üks
rida, seis 2026-12-27 11:42 EET. Katmata 3, uut
baasmudelit 0/3, kaalud või kood avalikud 2/3
(Uni-Merge kaalud, LastKV kood), arvulisi skoore 3/3,
sõltumatu skoor 0/3, eesti keel nimetatud 0/3,
järjekorda 1425-1428. Uudised: Ling-3.3-flash, Hy4.1
Flash, Neutrino-2, Sage-NCP, ETA-RL-27B, LLM-jp-4.2
ja Dory 2.0 juba kaetud, Grok 4.8 ikka ilmumata.

## Allikad

- Uni-Merge-Qwen4-35B-A3B-General-10in1 kajastus
  tootja kaardist:
  https://aigemscout.com/news/inclusionai-unimerge-qwen4-35b-a3b-general-10in1
- Look It Up selgitus arXiv 2612.39962 põhjal:
  https://noe-bnsk.vercel.app/stories/token-table/index.html
- LastKV kriitiline korduslugemine, projekt ja kood:
  https://cherryquant.com/2026/12/27/lastkv-hype-vs-reality-2026/
- Grok 4.8 seis, beeta pärast jõule:
  https://alternativekits.com/news/grok-4-8-beta-after-christmas-looped-model/
