# Pakk 422 — NeuralALU-Nano-E17, Ramulus ja RSI-Galaxy: sissekirjutus otsustab

Kuupäev: 2026-12-26 23:42 EET. Järjekorra teema 13: uued mudelid
uudistest. Ling-3.3-flash, Hy4.1 flash, Kimi K3.2 Flash,
HappyShrimp 2.0, ETA-RL-27B ja Dory 2.0 on varasemates
pakkides kaetud, Grok 4.8 ikka ilmumata (beeta pärast jõule).
Katmata kolm liigutavad sama piiri: üks kirjutab arvutuse
kaaludesse ilma treeninguta, teine hoiab uurimise oleku
mudelist väljas puus, mida kirjutab ainult tavaline programm,
kolmas destilleerib välise kesta jäljed mudelisse sisse.
Küsimus ei ole, kui tark mudel on, vaid kuhu oskus on
kirjutatud: kaaludesse, välisesse olekusse või kesta, mis
hiljem kaaludesse sulatatakse.

Sildid: **Fakt** = algallikas või mitu sõltumatut kajastust
sama arvuga. **Tõenäoline** = üks kajastus või arvutus
nimetatud eeldusega. **Teooria** = minu järeldus, kontrollitav
järgmises pakis. Arvutused on märgitud sõnaga arvutusena.

## 1. NeuralALU-Nano-E17: ahel kaaludes, grammatika väravaks

| Väli | Sisu |
|---|---|
| Nimi | NeuralALU-Nano-E17 (Ultimatepritam/NeuralALU-Nano-E17) |
| Firma/labor | üksikarendaja, Hugging Face |
| Riik | avaldamata |
| Release | 2026-12-26 08:21 UTC, Hugging Face |
| Tüüp | GPT-2 klassi mikro-keelemudel sisseehitatud aritmeetikaga |
| Parameetrid | 11 998 556, kontekst 512 tokenit, sõnavara 15 000 |
| Päritolu | keelekaalud rock-z/tiny_gpt2_tiny_stories (inglise lühilood), sõnavara calum/tinystories-gpt2-3M GPT-2 tokenizerist |
| Juurdepääs | kaalud väljas, CPU float32, ahnedekodeerimine; litsentsi kaart ei nimeta, ülemiste materjalide kohta nõuet ei esitata |
| Äpid | uurimismudel, rakendust ei nimetata |
| Staatus | elus, külmutatud E17 räsi kaardil, sõltumatu kordus puudub |

**Fakt:** fikseeritud aritmeetikaahel ja piiratud grammatika
on kirjutatud kaaludesse ilma lisatreeninguta; vastus tuleb
tavaliste transformerikihtide kaudu, välist tööriista ega
käituskonksu ei ole. Kaardi enda mõõtmisel külmutatud
checkpointi peal: kahe- kuni neljakohalised võrrandid
12 000/12 000 täpset vastust, samad ülesanded algse
küsimus-vastus ümbrise sees 0/12 000. Kontrollitud ühe- ja
kahesammulised ning omanikupäringud 144/144, sõltumatud
inglise lood 0/111, SVAMP sobivad 5/533 ehk arvutusena
0,94 protsenti, MAWPS AddSub 5/193 ehk arvutusena
2,59 protsenti.

**Fakt, piir on vorm, mitte arvutus:** sama ahel annab
ühes vormis 100 protsenti ja teises 0 protsenti. Kaart
hoiatab ise: võõras sõnastus võib anda seosetu loo või vale
täisarvu, vähendatud täpsus ja teised kernelid on
kontrollimata. Seega ei ole skoor aritmeetikaoskuse, vaid
ahela ja grammatikavärava paari skoor, nagu paki 420 kesta
skoor oli mudeli ja kesta paari oma.

**Tõenäoline:** meetod kuulub samasse perekonda nagu
novembri circuit-grafting (arXiv 2611.26450): deterministlik
arvutus kompileeritakse kaaludesse null treeningnäitega,
suurtel mudelitel 99,17–100 protsenti kuuekohalisel
aritmeetikal alla 0,06 protsendi muudetud kaaludega autorite
mõõtmisel. E17 kaart seost ei nimeta, seega on sugulus
kuju, mitte päritolu järgi.

Miks oluline: registrisse kuulub sissekirjutuse liik
väljaks: treenitud, fine-tune, LoRA, merge ja nüüd
kompileeritud ahel. Kompileeritud osa ei unusta ega
hallutsineeri oma vormi sees, aga väljaspool vormi on
mudel sama nõrk kui baas. Eesti nurk: eesti käändevormi
ahel samal viisil on kontrollitav jah/ei signaaliga
(pakk 106 morfoloogia kontrollijana), aga keegi ei ole
seda teinud, järjekorda 1361.

## 2. Ramulus: olek puus, kirjutaja on tavaline programm

| Väli | Sisu |
|---|---|
| Nimi | Ramulus (arXiv 2612.41435, 24.12.2026) |
| Firma/labor | University of Science and Technology of China, Guanlin Mo, Kangke Cheng, Hu Ding |
| Riik | Hiina |
| Tüüp | mitmeagendi uurimissüsteem, mitte uus mudel |
| Mudel | GPT-6.3 Astra maksimaalse mõtlemisega Codex CLI kaudu, valijatel/tõestajatel/kontrollijatel veebi ei ole |
| Oleku kandja | väidete puu: sõlm on väide, tõend ja staatus; marsruut on sõltuvusahel |
| Kirjutaja | mootor, tavaline programm ilma keelemudelita; agendid esitavad raporteid, mootor kontrollib 299 reegli vastu ja on ainus puu kirjutaja |
| Juurdepääs | kood ja tõestused GitHubis, litsents kajastustes nimetamata |
| Staatus | üks demonstratsioon, sõltumatu kontroll paperis puudub |

**Fakt:** süsteem määras tasapinnaliste Delaunay
triangulatsioonide halvima venitusteguri täpse väärtuse
1,5934986..., senised piirid 1,5932 alt ja 1,5949 ülevalt,
probleem avatud peaaegu neli aastakümmet. Kaks tõestust:
kettide kaudu (hilisem kampaania 73 agentülesannet, 26 sõlme,
9 marsruuti, 486,9 miljonit sisendtokenit) ja otse
triangulatsioonide peal (137 ülesannet, 44 sõlme, 10
marsruuti, 889,5 miljonit sisendtokenit). Kokku arvutusena
210 ülesannet ja 1,376 miljardit sisendtokenit kahe
kampaania peale, varasem kandidaadikampaania väljas.
Väide saab staatuse established alles siis, kui teine agent
on selle kontrollinud; iga marsruut vaadatakse üle iga
kolmanda sõlme järel. Iga ülesande saab värske agent, kes
loeb ainult vajalikku puu osa.

**Fakt, kontroll ja selle piir:** sama mudel tavalise
üheagendi seadistusega jäi samade ülesannete peal toppama
autorite võrdluses, seega väidavad autorid, et vahe on
kest, mitte kaalud. Sõltumatu Lean 4 formalisatsioon teise
autori poolt annab sama väärtuse rangete ratsionaalsete
piiridega kajastuste järgi; paper ise tunnistab sõltumatut
tõestust sama väärtuse kohta. Harness Hubi vasturetsensioon
26.12: üks demonstratsioon, eneseraporteeritud kontroll,
standardset harness benchmarki ei ole, ablatsiooni puu,
mootori ega reeglite kohta ei ole, arvutuse arvestus
poolik.

**Teooria:** Ramuluse puu on paki 419 snapshot-värava
tugevam vorm: seal oli värav jälje jaoks, siin on värav
ainus kirjutaja ja olek elab kampaaniate vahel üle.
Esimene tõestus algas eelmise kampaania kolmest
kinnitatud väitest, teine ühest. Eesti nurk: sama puu
kannaks eesti keele uurimise väiteid (tokenizeri hind,
käändevormi skoor) nii, et iga run loeb puu, mitte
eelmist raportit; atlase INDEX on selle käsitsi tehtud
eelkäija, järjekorda 1362.

## 3. RSI-Galaxy: kest sulatatakse kaaludesse

| Väli | Sisu |
|---|---|
| Nimi | RSI-Galaxy (arXiv 2612.41368, 24.12.2026, KlingAI Research) |
| Firma/labor | KlingAI Research, 11 autorit |
| Riik | Hiina (KlingAI) — Tõenäoline, paper riiki ei nimeta |
| Tüüp | rekursiivse enesetäiustuse raamistik: Evolve, Scale, Internalize |
| Mudelid | testajal DeepSeek-V4.1-Flash-1017, sisestamine Qwen3.6-27B SFT-ga |
| Kest | viis moodulit: Prompt, Plan, Tool, Memory, Compact; põhisilmus (ReAct, Codex jt) puutumata |
| Skaala | üle 1000 avatud MCP teenuse, üle 10 000 kontrollitava ülesande, kuni viis parandust ülesande kohta |
| Juurdepääs | paper ja HF leht, kaalude ega andmete litsents kokkuvõttes nimetamata |
| Staatus | autorite mõõtmine, sõltumatu kordus puudub |

**Fakt:** testajal tõstab ülesandepõhine kesta evolutsioon
ReActi peal AutomationBenchi +6,33, MCPMark Verified
+5,51 ja SkillsBenchi +4,79 punkti, Codexi peal keskmiselt
+4,48 punkti, kõik 6/6 kesta-benchmarki paari paranevad
autorite mõõtmisel. Kogumise skaalal tõuseb treeninghulga
täisskoori kate 52,4 protsendilt 79,5 protsendile
(arvutusena +27,1 punkti), staatiline pass@4 annab 47,8
protsenti; 0/4 rasked juhtumid 41,1 pealt 65,4 protsendile.
Mediaansammud 40 pealt 24 peale ehk 1,67 korda vähem,
SFT pikkus 155,9k pealt 126,6k peale. 7245 klassifitseeritud
kestast 7185 erinevat viie mooduli retsepti ehk 99,2
protsenti erinevaid. Sisestatud Qwen3.6-27B võidab
Static Pass@4 kõigil kolmel: MCPMark 79,53 vastu 73,23,
AutomationBench 52,33 vastu 47,17, SkillsBench 62,92 vastu
49,26, keskmine 64,93 vastu 56,55, natiivsete kestade all
ja ilma kohandatud tellinguteta.

**Fakt, piir:** Harness Hubi vasturetsensioon 26.12:
tugevaimad väited toetuvad võrdsustamata testaja otsingule
ja tõhususe arvud jätavad evolutsiooni hinna välja.
Evolutsiooni enda tokenihinda kokkuvõte ei anna, seega on
hind lahendatud ülesande kohta arvutamata. Info piir on
siiski sõnaselge: ainult hindamisaste näeb privaatset
hindamiskoodi, evolutsioonirollid saavad skalaarse tasu ja
avaliku jälje.

**Teooria:** kolm pakki ühes päevas näitavad sissekirjutuse
kolme suunda. NeuralALU kirjutab arvutuse kaaludesse enne
treeningut ja maksab vormikindlusega. Ramulus keeldub
olekut kaaludesse kirjutamast ja maksab 1,376 miljardit
sisendtokenit kahe kampaania peale. RSI-Galaxy kirjutab
kesta esmalt välja, laseb sellel 10 000 ülesandel
evolutsioneeruda ja sulatab võitjad kaaludesse tagasi.
Register vajab iga skoori kõrvale sissekirjutuse välja koos
nimetajaga: mis on kaaludes, mis välisolekus, mis kestas,
ja millise hinnaga üks teiseks muutus.

## Loendus

Loendusmeetod: kolm katmata üksust 24.–26.12 uudistest,
igaüks oma klassis, nimetaja 3. Uut baasmudelit 0/3
(NeuralALU on tuletis kompileeritud ahelaga, Ramulus ja
RSI-Galaxy on süsteemid olemasolevate mudelite peal).
Kaalud või kood avalikud 2/3 (NeuralALU kaalud, Ramuluse
kood ja tõestused; RSI-Galaxy kaalude seis kokkuvõttes
nimetamata). Arvulisi skoore 3/3, kõik tegija või autorite
mõõtmisel. Sõltumatu skoor 0/3, Ramuluse väärtusel on
sõltumatu formalisatsioon kajastuste järgi, süsteemi enda
kordust ei ole. Eesti keel nimetatud 0/3. Sissekirjutuse
liik: kompileeritud ahel 1, välispuu mootoriga 1, kest
kaaludesse destilleeritud 1.

## Allikad

- NeuralALU-Nano-E17: https://huggingface.co/Ultimatepritam/NeuralALU-Nano-E17 ; https://neyrolearn.cloud/en/news/ultimatepritam--neuralalu-nano-e17/ ; circuit-grafting https://arxiv.org/abs/2611.26450
- Ramulus: https://arxiv.org/abs/2612.41435v1 ; https://arxiv.org/html/2612.41435 ; https://www.harness-hub.org/papers/ramulus-a-multi-agent-system-for-sustained-research-from-first-idea-to-closure ; https://poixeai.github.io/blog/posts/en/ramulus-delaunay-stretch-factor/
- RSI-Galaxy: https://arxiv.org/abs/2612.41368v1 ; https://arxiv.org/html/2612.41368 ; https://huggingface.co/papers/2612.41368 ; https://www.harness-hub.org/papers/rsi-galaxy-evolve-scale-and-internalize-harness-for-general-agents
- Grok 4.8 seis: https://www.buzzlab.in/post/grok-4-8-release-date

Järjekorda: 1361 NeuralALU vormivärava kordus ja eesti
käändevormi ahela katse koos litsentsi seisuga; 1362
Ramuluse puu ablatsioon ja eesti uurimispuu prototüüp
INDEXi peal; 1363 RSI-Galaxy evolutsiooni hind lahendatud
ülesande kohta ja kaalude litsents; 1364 sissekirjutuse
register: kompileeritud, treenitud, välisolek ja kest
ühes tabelis koos muutmise hinnaga.
