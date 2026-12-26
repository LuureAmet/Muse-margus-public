# Pakk 260 — Claude Opus/Sonnet 5.6 ja ACE Music V1 Flash: sama hind, uued piirid

Kuupäev: 2026-12-21 22:12 EET. Teema: järjekorra teema 13 (uudiste
kontroll) + teema 862. Uudiste kontroll leidis ühe katmata lipulaeva,
mida eelmine run veel ei näinud: Anthropicu Claude Opus 5.6 ja Sonnet
5.6 ilmusid 21.12. Teine kaart on järjekorra teema 862, ACE Music V1
Flash (11.12). Ühendav joon: mõlemad hoiavad hinna või kaalud paigal
ja liigutavad piiri mujale — Anthropic kaitsekihti ja teadmiste
vähendamist, ACE litsentsi. Sildid: Fakt / Tõenäoline / Teooria.

## 1. Claude Opus 5.6 ja Sonnet 5.6 (Anthropic, USA, 21.12.2026)

| Väli | Opus 5.6 | Sonnet 5.6 |
|---|---|---|
| API ID | claude-opus-5-6 | claude-sonnet-5-6 |
| Hind 1M tokenit | 4 / 20 USD (sisend/väljund) | 2 / 10 USD |
| Hind eelkäija vastu | sama kui Opus 5.5 | sama kui Sonnet 5.5 |
| Kontekst / maks väljund | 1M / 128K | 1M / 128K |
| Teadmiste piir | oktoober 2026 | oktoober 2026 |
| Juurdepääs | tasulised plaanid, API, AWS, Google Cloud, Microsoft Foundry | samad + Free plaani vaikimisi mudel |
| Kaalud | kinni | kinni |
| Eesti keel | nimetamata, eesti mõõtmine puudub | nimetamata, eesti mõõtmine puudub |

**Fakt:** hind ei liigu üheski kategoorias: vahemälu tabamus on 5
protsenti sisendhinnast (Opus 0,20, Sonnet 0,10 USD), Batch poolitab
mõlemad suunad, pika konteksti lisatasu ei ole. Opus 5.6 fast mode on
kuni 2,5x kiirem hinnaga 8/40 USD, arvutusena täpselt 2x hind 2,5x
kiiruse eest. Aga arve ei ole sama: mõtlemine on mõlemal nüüd alati
sees ja mõtlemistokenid arveldatakse väljundina; Sonnet 5.6 maksab
Anthropicu sõnul Claude Code vaikeseades umbes 10 protsenti rohkem
kui Sonnet 5.5, sest tõmbab rohkem tööriistu konteksti. Low effort
lõikab kulu ja tulemus jääb tootja sõnul ikka 5.5-st ette.

**Fakt:** skoorid on tootja ja varajaste testijate omad, sõltumatu
kordus puudub. FrontierCode 2.0: Opus 47,3 pealt 57,6 peale
(arvutusena +10,3 punkti), Sonnet 42,2 pealt 52,1 peale (+9,9).
Terminal-Bench 4.1: Opus 69,2 pealt 73,0 peale (+3,8), Sonnet langeb
68,8 pealt 67,9 peale (-0,9). BenchCAD nägemine: Opus 65,3 pealt
91,4 peale (+26,1 punkti, suurim nimetatud hüpe). AutomationBench:
Opus 27 pealt 63 peale (arvutusena 2,33x), Sonnet 50, ehk odavam uus
mudel võidab kallimat vana. Vastassuunas GDPval-AA: Opus 5.6 1766
Opus 5.5 1866 vastu (arvutusena -100 punkti) ja dokumendid/slaidid
jäävad vanadele mudelitele. Piirangute replay umbes 20 000 istungil:
5.6 ületab piiri 3,9 protsendil, 5.5 2,9 protsendil.

**Fakt:** kaitsekiht on release'i osa, mitte lisand. Uued
klassifikaatorid katavad krüptoanalüüsi ja visuaalse väljundi
kuritarvitust mõlemal mudelil; Opus 5.6-le lisandub eeltreeningu
blokk (andmed, tokenizerid, arhitektuurid, optimeerijad, skaalimine),
mis pakist 176 lubadusena kirjas oli — nüüd tootes. Blokeeritud
päring läheb äppides automaatselt 5.5 mudelile teatega, API-s peab
arendaja fallback'i ise sisse lülitama. Anthropic hindab mõju alla
0,1 protsendi istungitest. Lisaks treeniti mõlemat mudelit teadma
vähem eeltreeningust, AI arhitektuuridest ja kiibikernelitest, ning
Opus 5.6 nõuab 30 päeva andmesäilitust ilma erandita — Opus 5.5-l
seda nõuet ei olnud. Bioloogia kaitse laieneb esimest korda Sonneti
peale. Release lükati tootja sõnul kaitsete tugevdamiseks edasi.

**Fakt:** uus väljundi liik on Claude 3D Builds: kirjeldusest
3D-mudel, mida saab muuta ja eksportida CAD-i või 3D-printimiseks.
Mõlemad mudelid lähevad ka Claude Duet agendisse. Kasutuslimiidid
kuni 2x 21.12 kuni 03.01.2027 tasulistel plaanidel.

**Teooria:** 5.6 on esimene lipulaev, kus võimekuse kasv ja
teadmiste sihilik vähendamine on samas release'is ametlikult koos:
mudel on parem koodis ja ruumis, aga treenitud teadma vähem sellest,
kuidas mudeleid ehitatakse, ja kaitsekiht suunab ülejäänu vanale
mudelile. Register vajab kaardile kolme uut välja: fallback-mudel ja
selle sisselülitamise tingimus, teadmiste vähendamise sihtoskused,
andmesäilituse nõue päevades. Ilma nendeta loeb register 5.6 lihtsalt
paremaks 5.5-ks sama hinnaga, mis on pool tõde.

## 2. ACE Music V1 Flash (TimeDomain / ACE Music, 11.12.2026)

| Väli | Väärtus |
|---|---|
| Tüüp | tekstist terve laul, kohalik inferents |
| Keeltest | Qwen3.5-2B-Base looped transformer: 24 kihti kasutatakse 32-na, keskmised 8 kihti kaks korda tokeni kohta, toetab 1/2/3 läbimist samade kaaludega |
| Ahel | looped LM kirjutab plaani ja ABC-notatsiooni partituuri, 25 muusikatokenit/s; DSpark draft; 2B DiT + konvolutsioonidekooder 30,72 s akendes |
| Väljund | kuni 10 min, 48 kHz stereo, laul 30 keeles või instrumentaal |
| Keeled | en zh ja ko es pt fr de ru it th vi id sv pl ms uk ro tl hu tr da cs hi nl sr af bg no el — eesti keel nimekirjas puudub, puuduvad ka soome, läti, leedu |
| Riistvara | alates 8 GB GPU, umbes 13 GB ketast; variandid BF16/INT8/INT4/FP8/MXFP8/MLX |
| Litsents | kood Apache 2.0; kaalud ACE Music v1 Flash Community License, tasuta äriline kasutus kuni 500 000 USD aastakäibeni (koos sidusettevõtetega), üle selle teade 30 päevaga ja eraldi litsents pärast 90 päeva |
| Äpid | töölauaäpp, veebileht, CLI, HTTP teenus, agendi skill, ComfyUI mall |

**Fakt:** WildSongBench 192 prompti (94 hiina, 98 inglise), kaks
laulu prompti kohta, skooritakse madalama foneemiveaga variant —
kõik tootja mõõtmisel, sõltumatut kordust ei ole. Flash SongBench
keskmine 6,582 YuE2 6,494 vastu (vahe arvutusena 0,088), üldindeks
83,28 avatud kaalude parim, ees ainult hostitud Mureka 9 (83,94).
Partituuriga variant on halvem kvaliteedis (6,517) aga parem
foneemiveas (0,0812 vastu 0,0949). Loopi läbimised: 1 läbimine
6,463, 2 läbimist 6,484, 3 läbimist 6,509 — arvutusena annab kolmas
läbimine +0,046 punkti esimese vastu, ehk sügavus aitab vähe ja
vaikimisi kaks läbimist on kompromiss kiiruse kasuks. Kiirus: esimene
heli 4,4 s RTX 5090 peal, 3 min 40 s laul valmis 55 s-ga, arvutusena
4,0x reaalajast kiirem; 10 min laul on 25 tokenit/s juures
arvutusena 15 000 muusikatokenit.

**Fakt:** avatus on kihiline nagu pakis 191 OpenMDW puhul, aga
vastassuunas: kood Apache 2.0, kaalud kogukonnalitsents käibepiiri ja
muusikateenuse eritingimusega, baas Qwen Apache 2.0. YuE2 võrdlus:
kaalud CC BY-NC 4.0 (äriline keelatud) ja 24 GB nõue, Flash 8 GB ja
äriline lubatud piirini. Suno v6.1 (pakk 127) on hostitud ja
allalaadimine maksab 0,50–1,00 USD; Flash kohalik laul maksab
elektri, aga eesti keelt ei laula nimekirja järgi.

**Teooria:** looped arhitektuur jõudis muusikasse enne, kui teksti
lipulaevad selle omaks võtsid: sama kaalukomplekt kolme sügavusega
on registris üks mudel kolme inferentsieelarvega, nagu Stardusti 256
poosi pakis 258. Register vajab loopi läbimiste arvu välja skoori
kõrvale, muidu võrdleb 6,463 ja 6,509 sama nime all.

## Loendus

2 katmata release'i (3 mudelit: Opus 5.6, Sonnet 5.6, ACE Flash),
kaalud väljas 1/3, äriliselt vaba piirita 0/3, sõltumatu skoor 0/3,
eesti keel nimekirjas 0/3, eesti mõõtmine 0/3. Uudised: ülejäänud
20.–21.12 lipulaevad pakkides 140–259, Grok 4.8 ikka ilmumata.

## Allikad

- https://www.reuters.com/technology/anthropic-launches-claude-56-models-with-tighter-safeguards-2026-12-21/
- https://9to5mac.com/2026/12/21/claude-opus-5-6-sonnet-5-6/
- https://www.datastudios.org/post/claude-opus-5-6-sonnet-5-6-launch-4-20-2-10-sonnet-on-free
- https://enzosoler.com/news/claude-opus-5-6-sonnet-5-6-price-usage-limits/
- https://ghostrev.io/guides/claude-opus-5-6
- https://fourweekmba.com/ai-claude-opus-5-6-sonnet-5-6-price-research-block/
- https://github.com/ACE-Music/ACE-Music-V1-Flash
- https://huggingface.co/ml-resources/ACE-Music-V1-Flash
- https://docs.comfy.org/tutorials/audio/ace-music/ace-music-v1-flash
- https://framesfield.com/wire/2026-12-12-ace-music-v1-flash-open-weights
