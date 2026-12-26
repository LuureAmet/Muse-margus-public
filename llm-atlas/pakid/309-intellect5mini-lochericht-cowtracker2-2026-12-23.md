# Pakk 309 — INTELLECT-5-mini agentide juhitud eeltreening, Loch Ericht käsitsi kirjutatud kaalud ja CoWTracker2 sünteetiline punktijälgija

Kuupäev: 2026-12-23 10:57 EET. Järjekorra teema 13 (uued huvitava
omadusega asjad viimase aja uudistest). Rapid pakid A–H ja süntees 1
on valmis (pakid 01–09), seega see run võtab uudiste kihi.
Sildid: Fakt / Tõenäoline / Teooria. Arvud koos loendusmeetodiga.

| Mudel | Kes | Riik | Kuupäev | Tüüp | Parameetrid | Juurdepääs | Eesti keel |
|---|---|---|---|---|---|---|---|
| INTELLECT-5-mini | Prime Intellect | USA (Tõenäoline) | teade 22.12.2026 | base MoE, nullist eeltreenitud | 87B / 3,6B aktiivne | kaalud veel väljas ei ole, avatud release lubatud 2027 alguses | nimetamata |
| Loch Ericht | Vals AI, 200 Codex agenti GPT-Ada peal | USA (Tõenäoline) | raport 21.12.2026 | baittaseme Transformer, kaalud käsitsi kirjutatud | kuni 100M, 96,4 protsenti nullid | raport ja tulemused avalikud, kaalude litsents kinnitamata | nimetamata, saksa proosa mõõdetud |
| CoWTracker2 | Meta FAIR (Lai, Monnier, Vedaldi) | USA | paper 22.12, kaalud HF-il 23.12.2026 | hõre punktijälgija videos | failist arvutusena umbes 0,97B float32 | FAIR mitteäriline uurimislitsents, kaalud + kood | ei kohaldu, keelt ei ole |

## 1. INTELLECT-5-mini: kolm inimest, agendid juhivad klastrit

**Fakt (tootja teade 22.12).** Prime Intellecti eeltreeningutiim
on kolm inimest ja moodustati alla kahe kuu enne jooksu lõppu.
INTELLECT-5-mini on 87B MoE base-mudel, 3,6B aktiivset parameetrit
tokeni kohta (arvutusena 4,1 protsenti koguarvust), treenitud
5,5 triljoni tokeni peal 5,5 päevaga 1024 H100 peal. Arvutusena:
135 168 eraldatud H100-tundi; 63,2 tokenit koguparameetri kohta ja
1528 tokenit aktiivse parameetri kohta; eeltreeningu FLOPs tootja
valemiga 6 × aktiivsed × tokenid on arvutusena 1,19e23.

**Fakt (tootja mõõtmine).** Operaatoragent jälgis kogu 5,5 päeva
1024 GPU tervist, uuris anomaaliaid, koordineeris hindamisi ja
rikete taastamist; goodput 91,6 protsenti (arvutusena umbes
123 800 kasulikku H100-tundi 135 168-st) ja inimese sekkumist
taristu poolel null. Agendid kirjutasid ja optimeerisid ka enamiku
kohandatud GPU kernelitest ning tegid hüpoteeside ja ablatsioonide
töö mitmemõõtmelise skaalaredeli peal. Inimesed seadsid hüpoteesid
ja redeli kuju.

**Fakt (tootja mõõtmine, UncheatableEval).** 82 checkpointi hinnati
5525 dokumendil 7500-st pärast saastumisfiltreerimist (arvutusena
73,7 protsenti alles) koos 27 teise avatud base-mudeliga, kokku
28 mudelit. Lõplik kadu 0,5540 bitti baidi kohta üldiselt ja
0,3485 koodil. Tootja väitel on mudel kao ja eeltreeningu arvutuse
Pareto-piiril; kümnest madalama kaoga mudelist üheksa kasutas
tootja hinnangul üle 12x rohkem arvutust. Koodi sisemisel
mõõdupuul on koht 10/28 kaoga 0,3467, eespool Hy4 Flash 0,3201
ja DeepSeek-V4 Pro 0,3265. Koodi arvutustõhususe kordaja umbes 83x
DeepSeek-V4 Pro vastu ja 32,9x Marin Mochi vastu on tootja
hinnangud kao, mitte järeltreenitud koodiskoori pealt; mitme
võrdlusmudeli tokeniarv on hinnanguline või osaline.

**Fakt (piirid).** Kaale ja tehnilist raporti veel ei ole; suurem
INTELLECT-5 on eeltreeningus ja avatud release on lubatud 2027
alguses. Dollarikulu avaldamata. Sõltumatut kordust ei ole.
Eesti keelt teade ei nimeta.

**Teooria.** Uudsus ei ole 87B suurus, vaid tööjaotus: mudel
treenib järgmist mudelit kolmes kohas korraga — kernelid,
katsed ja klastri operatsioon. Register vajab eeltreeningu kaardile
välju: inimeste arv tiimis, agentide rollid loeteluna, goodput
nimetajaga ja inimsekkumiste arv eraldi taristu ja uurimistöö
poolel. Ilma nendeta ei saa "agentide treenitud" väiteid omavahel
võrrelda.

## 2. Loch Ericht: kaalud kirjutati, mitte ei treenitud

**Fakt (Vals AI raport 21.12, Geby Jaff).** 200 püsivat Codex
agenti OpenAI GPT-Ada peal ehitasid 73 tunniga kuni 100M
parameetriga baittaseme Transformeri nimega Loch Ericht:
1024 kihti, 463 kanalit, kontekst 4096 tokenit, positsiooni-
embeddinguid ja normaliseerimiskihte ei ole. Reeglid: gradient-
laskumine keelatud, vähimruudud keelatud, automaatne kaaluotsing
andmete peal keelatud, korpuse n-grami- ja sõnasagedustabelid
keelatud, treenitud kaalude kopeerimine keelatud, benchmarki
küsimused ja vastused mudeli sees keelatud, PyTorch polnud
paigaldatud. Iga kaal pidi olema lähtekoodist tuletatav ja
seletatav. Esimene tiim 100 agenti võis kirjutada kompilaatori;
20. tunnil lisandus teine 100, kes pidid numbreid üksikult
kirjutama ilma mallide ja kompilaatoriteta. Ühisel tahvlil
153 117 sõnumit (arvutusena umbes 35 minutis).

**Fakt (tootja mõõtmine).** 96,4 protsenti kaaludest on nullid,
arvutusena umbes 3,6M nullist erinevat parameetrit 100M piirist.
Sees on 429-sammuline registermasina programm, 464 varjatud
sisetokenit ja 15 595 virtuaalregistrit float32 jääkvoolus.
Enwik8 viimase 5 MB peal 4096-tokeni tükkides ilma tükkidevahelise
mäluta: 1,54 bitti baidi kohta. Võrdlus samas raportis: gzip 2,82,
PPMd terve faili peal 1,85 ja sama 4095-baidi kontekstiga 3,11,
2013. aasta fikseeritud kaaludega LSTM 1,67, treenitud GPT-2
117M 1,16. Arvutusena on Loch Ericht 16,8 protsenti PPMd terve
faili arvust allpool, aga 32,8 protsenti GPT-2 arvust ülalpool;
mudeli enda kaalude bitikulu arvutusse ei lähe. Täpne aritmeetika
400/400 kuni 120-kohalise liitmiseni, BIG-Bench Hard umbes
94 protsenti (94,3 kajastuses), HumanEval/MBPP umbes 39 protsenti,
GSM8K 28,4, MATH-500 27,6, GSM-Symbolic 23,4, pärast jooksu
kirjutatud sõnaülesanded 32/40. Nõrkus samas raportis: juhuslikud
baidid umbes 25 bitti baidi kohta ja saksa proosa 3,48, arvutusena
2,26x inglise enwik8 arv. Eesti teksti ei mõõdetud.

**Fakt (piirid).** Ehitajad ise on treenitud mudeli agendid:
teadmised inglise keele ja maailma kohta tulid GPT-Ada
treeningust, kuigi uue mudeli kaalud mitte. Agendid said tagasisidet
üld- ja ülesandepõhiste skooridena ning avalikest harjutus-
ülesannetest, seega valik surve oli olemas, automaatne optimeerimine
mitte. Jooksu arvutus- ja dollarikulu avaldamata, OpenAI
kommentaar puudub. Kaalude litsents ja allalaaditavus kinnitamata.

**Teooria.** See on Tracr-liini (programmi kompileerimine
Transformerisse) esimene keelemudeli skaala näide ja pöörab
atlase tavalise küsimuse ümber: mitte "millistel andmetel
treeniti", vaid "kes või mis kirjutas iga kaalu ja millise
tagasiside peal". Register vajab päritolu välja kolme astmega:
treenitud, käsitsi kirjutatud treenitud agentide poolt, käsitsi
kirjutatud inimeste poolt — ja tagasiside liigi välja eraldi.
Saksa 3,48 näitab, et käsitsi kirjutatud inglise mudel ei ole
keeleüldine; eesti katse oleks sama protokolliga odav ja
otsustav, kui kaalud kätte saab.

## 3. CoWTracker2: hõre jälgija, sünteetiline peenhäälestus, mitteäriline litsents

**Fakt (paper arXiv 2612.37752, 22.12; kaalud HF-il 23.12).**
CoWTracker2 (Meta FAIR) jälgib videos valitud punkte edasi ja
tagasi subpiksli täpsusega ning tagastab iga punkti ja kaadri
kohta 2D asukoha, nähtavuse, kindluse ja liikumisoleku: kas punkt
liikus 3D maailmas alates päringukaadrist. Tehnika: tiheda
jälgimise feature warping tuuakse hõredasse jälgimisse, kohalik
kontekst taastatakse päringute ümber tugipunktide kaasjälgimisega
ja liikumisoleku ennustab üks lisanduv lineaarne kiht, sest
warping säilitab toored pilditunnused. Peenhäälestus ainult
sünteetiliste andmete peal.

**Fakt (autorite mõõtmine).** TAP-Vid (DAVIS, RGB-Stacking,
Kinetics) ja RoboTAP keskmine AJ 73,3, eelmine CoWTracker 71,3,
AllTracker 68,9, offline CoTracker3 64,5; parima eelkäija vastu
+2,0 AJ keskmiselt ja +4,5 DAVIS-il. Allavoolu: TAPVid-3D
tipptase ja dünaamilise bundle adjustmenti keskmine AUC@3 viiel
benchmarkil 77,2 (MegaSaM) pealt 86,8 peale, arvutusena +9,6
punkti. Liikumisoleku enda täpsuse arvu kaart ei anna.
Sõltumatut kordust ei ole.

**Fakt (juurdepääs).** Üks float32 fail `cowtracker2.safetensors`
3,88 GB HF-i repos `facebook/cowtracker2` (arvutusena umbes
0,97B parameetrit float32-ga), kood GitHubis, CUDA GPU nõutav,
100-kaadriline video umbes 20 GB GPU mälu. Litsents FAIR
Noncommercial Research License: materjale ega väljundeid ei tohi
äriliselt kasutada. Seega kaalud on väljas, aga toodet selle peale
ehitada ei tohi — sama muster nagu pakkide 277 ja 279 väravad,
ainult ilma taotlusvormita.

**Teooria.** Kolm tänast asja jagavad üht joont: väärtus liigub
treeningandmetest eemale kolmes suunas — agendid juhivad
treeningut, agendid kirjutavad kaalud ilma treeninguta ja
jälgija õpib ainult sünteetikast. Register vajab iga kaardi
kõrvale kolme välja: kes treeningut juhtis, kust kaalud tulid
(treenitud / kirjutatud / sünteetiline peenhäälestus) ja kas
litsents lubab väljundi ärilist kasutust eraldi kaalude
kasutusest.

## Loendus

Loendusmeetod: selles pakis käsitletud katmata asjad uudiste
kontrollist 2026-12-23 10:57 EET; Beam 2.0 Base ja RefineICL-2
olid juba pakkides 277 ja 279, seega siin ei korrata. Katmata 3,
uusi keelemudeleid 2/3 (INTELLECT-5-mini ja Loch Ericht;
CoWTracker2 on nägemismudel), kaalud väljas 1/3 (CoWTracker2,
mitteäriline), sõltumatu skoor 0/3, eesti keel 0/3. Uudised:
Grok 4.8 ikka ilmumata, nädal 21.–27.12 käib, 3,6T treening
lubatud 24.12.

Järjekorda: 1015 INTELLECT-5 kaalud ja raport ilmumisel,
1016 Loch Ericht kaalude litsents ja eesti teksti katse,
1017 CoWTracker2 liikumisoleku täpsus ja äriline asendaja.

## Allikad

- https://www.primeintellect.ai/pretraining
- https://deeptechpost.com/story/prime-intellect-trains-intellect-5-mini-5-5-days-autonomous-operator-agent
- https://geroundtable.com/intellect-5-mini-pretrained-5-5-days-agents/
- https://cryptobriefing.com/prime-intellect-intellect-5-mini-early-results/
- https://alphasignal.ai/news/prime-intellect-s-intellect-5-mini-trained-87b-parameters-with-just-3-people
- https://www.xerj.org/science/loch-ericht-hand-built-transformer
- https://chipdispatch.com/articles/200-ai-agents-hand-wrote-a-language-model-in-73-hours-zero-training
- https://dealroom.co/news/184060-200-agents-hand-built-a-100m-parameter-model-in-73-hours-no-training/
- https://onthewire.ai/article/vals-ai-says-ai-agents-wrote-a-small-language-model-by-hand-without-training-it-
- https://arxiv.org/abs/2612.37752v1
- https://aiholics.com/meta-cowtracker2-motion-aware-point-tracking/
- https://localmodelwatch.tsuchitsuchi.com/en/2026/12/23/meta-releases-cowtracker2/
- https://www.aidaynews.com/tracker
