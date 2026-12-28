# Pakk 428 — LiveDraft, Blink ja Superintelligence 1: koondamine otsustab

Kuupäev: 2026-12-27 04:12 EET. Järjekorra teema 13: uued mudelid
uudistest. Ling-3.3-flash, Hy4.1 Flash, ETA-RL-27B, CDLM
Flow-MoT ja ReSink on varasemates pakkides kaetud, Grok 4.8
ikka ilmumata (26.12 Muski märkus dünaamilisest loopist ja RL
virna mahajäämusest, mudelit, hinda ega kaarti ei ole).
Katmata kolm koondavad kõik olemasolevat, mitte ei lisa uut
suurt mudelit: LiveDraft hoiab väljundit muudetava mustandina
ja kontrollib seda iga kaadri vastu, Blink keskmistab tokenite
vektoreid ilma ühegi tähelepanukihita, Superintelligence 1
hääletab kaheksa katse vahel. Otsustab koondamise reegel ja
see, kas nimetaja on aus.

Sildid: **Fakt** = algallikas või mitu sõltumatut kajastust sama
arvuga. **Tõenäoline** = üks kajastus või arvutus nimetatud
eeldusega. **Teooria** = minu järeldus, kontrollitav järgmises
pakis. Arvutused on märgitud sõnaga arvutusena.

## 1. LiveDraft: väljund mustandina, mitte ühe korra kirjutatuna

| Väli | Sisu |
|---|---|
| Nimi | LiveDraft (arXiv 2612.40183, esitatud 24.12.2026) |
| Firma/labor | Pengan Chen ja 10 kaasautorit; Hongkongi Hiina ülikool, Fudan, Carnegie Mellon, LIGHTSPEED |
| Riik | Hongkong, Hiina, USA |
| Tüüp | treeninguta inferentsiraamistik voog-nägemis-keelemudelitele |
| Parameetrid | ei ole mudel; töötab iga autoregressiivse VLM peal, katsetatud 8–32B selgroogudel |
| Juurdepääs | kood GitHubis (cpa2001/LiveDraft), litsents kokkuvõttes nimetamata, repo ligipääs kajastuses kinnitamata |
| Äpid | otse videokommentaar, GUI agendid, reaalaja mänguagendid |
| Staatus | autorite mõõtmine, eelretsenseerimata, sõltumatu kordus puudub, eesti keel nimetamata |

**Fakt:** tavaline voogmudel kirjutab iga uuenduse nullist
(trigger-then-decode). LiveDraft hoiab praegust väljundit
muudetava mustandina: iga uus kaader kontrollib mustandit ühe
paralleelse edasikäiguga, tokenitaseme kontroll leiab kohad,
mida uus tõend ümber lükkab, enese-spekulatiivne uuesti
genereerimine kasutab kehtivat eesosa ettepanekutena
paralleelselt ja kokkuleppevärav otsustab, kas mustand
parandatakse kohapeal või kinnitatakse uue sündmusena.
Treeningut ei ole, vaja on ainult tokenite tõenäosusi ja
vahemälus konteksti.

**Fakt, kiirus kahe kihina:** kolme selgroo peal (Qwen3-VL-8B,
LiveStar-8B, InternVL3-9B) 200 videot, 1 kaader sekundis,
82 protsendi sündmuste katvuse juures interpoleeritult on
LiveDraft autorite mõõtmisel 2,7–4,4 korda kiirem kui
LiveStarPro. Aga autorid ise lahutavad selle: 2,1–2,3 korda
tuleb LiveStarPro dekodeerimise kolimisest Hugging Face
Transformersilt vLLM peale, LiveDrafti oma osa vLLM baasi
vastu on 1,3–2 korda. Qwen3-VL-8B peal 1,26 kaadrit sekundis
LiveStarPro, 2,66 vLLM baas, 5,27 LiveDraft ehk arvutusena
1,98 korda vLLM baasi vastu. Kvaliteet tõuseb koos kiirusega:
GPT-5.4 mini kohtunikuna täpsus 4,98 kümnest vLLM baasi 4,03
vastu ehk arvutusena +0,95 punkti ja +23,6 protsenti, ja
autorite sõnul paranevad kõik viis telge (täpsus, täielikkus,
sujuvus, lühidus, järjekindlus) kõigil kolmel selgrool.

**Fakt, agentidel on pilt segasem:** LivingScreeni 499
ülesandel langeb GUI agendi inferentsiaeg ülesande kohta 48
protsenti Qwen3-VL-8B ja 56 protsenti InternVL3-9B peal, aga
edu liigub eri suunas: Qwen3-VL-8B 33,00 pealt 32,13 peale
ehk arvutusena -0,87 punkti, InternVL3-9B 9,89 pealt 10,15
peale ehk +0,26 punkti. Mänguagentidel (153 ülesannet, 33
mängu) tõuseb interaktsioonisagedus 1,86 korda mõlemal
mudelil ja edu koos sellega: Qwen3-VL-32B 15,69 pealt 18,30
peale, Qwen3.5-9B 15,03 pealt 16,99 peale. Regeneratsiooni
ajal pannakse sissetulevad kaadrid järjekorda, seega kiire
sündmuste jada võib mustandi vanaks teha enne parandust.

**Teooria, piir:** pealkirja 2,7–4,4 korda on kahe asja summa
(mootori vahetus ja mustandi reegel) ja autorid ütlevad selle
ise välja, mis on aus, aga registris peab kiirus olema kahe
reana: mootor ja reegel eraldi. Teine piir on kohtunik:
täpsuse tõus on GPT-5.4 mini hinnang, mitte inimese oma, ja
parandused loeti vastusteks, seega katvuse nimetaja soosib
süsteemi, mis parandab tihti. Eesti keele kohta midagi ei ole:
kas mustandi kontroll töötab eesti kommentaaril sama
lävega, on mõõtmata. Järjekorda 1385.

Miks oluline: voogväljund ei pea olema ühe korra kirjutatud
otsus, see võib olla mustand, mida tõend parandab. Sama
mõte kehtib tekstiagentidele: hoia vastust mustandina ja
kontrolli uue tõendi vastu, ära kirjuta iga kord nullist.
Register vajab iga voomudeli kõrvale mustandi reegli ja
kiiruse jaotuse mootori ja reegli vahel.

## 2. Blink: tabel ja keskmine, tähelepanu null

| Väli | Sisu |
|---|---|
| Nimi | blink-8M, blink-multilingual-64M, blink-code-16M; tehniline raport arXiv 2612.40504, 26.12.2026 |
| Firma/labor | Minish (Thomas van Dongen, Stephan Tulkens, Model2Vec autorid) |
| Riik | nimetamata kajastustes |
| Tüüp | staatiline embedding: tokenivektorite keskmine, tähelepanu ja feed-forward kihte ei ole |
| Parameetrid | 7,7M inglise, 64,0M mitmekeelne (250 000 x 256 tabel), 16,0M kood |
| Juurdepääs | kaalud Hugging Face-il MIT litsentsiga, mitmekeelne ilmus 17.11.2026, raport 26.12 |
| Äpid | otsing, sarnasus, bitext kaevandamine CPU peal ilma GPU-ta |
| Staatus | tootja mõõtmine mteb 2.27.1 peal, sõltumatu kordus puudub, eesti keel 100+ keele seas eraldi nimetamata |

**Fakt:** staatiline mudel on üks tabel: iga token saab
256-mõõtmelise vektori ja teksti embedding on tokenite
vektorite keskmine. Mitmekeelne tabel on 250 000 tokenit,
64,0M parameetrit, 256 MB float32 kujul, pool eelmise
potion-multilingual-128M suurusest. Retsept on kõigil kolmel
mudelil sama viis sammu: domeeni oma ahne tokenizer,
algväärtus õpetaja (bge-m3) lookupist PCA ja SIF kaaluga,
lause-embeddingute destilleerimine, kontrasttreening
kõvade negatiividega, kaalude keskmistamine (mitmekeelsel
0,8 kontrast + 0,2 destilleeritud). Kõik kolm treeniti ühe
tarbijaklassi GPU peal raporti järgi. Kaks detaili kannavad:
tokenizer sisaldab 57 kirja kõik tähed ja lõikab pikad
märgijadad, nii et midagi ei lähe [UNK] alla (tavaline
WordPiece kaotas 10 protsenti tai ja 23 protsenti lao
märkidest), ja iga keel saab fikseeritud juhusliku koodi,
mis volditakse tabelisse null inferentsihinnaga.

**Fakt, skoorid tootja mõõtmisel:** MTEB Multilingual v2
131 ülesannet 256 mõõtme juures keskmine 51,60, bekko-static
48,37 sama mõõtme juures ja 50,18 oma täie 1024 mõõtme
juures, potion-multilingual-128M 47,67. Vahe bekko vastu
arvutusena +3,23 punkti poole väiksema tabeliga. Inglise
väljajätmisel (96 ülesannet) 51,38 teiste parima 47,39 vastu
ehk +3,99 punkti. Tugevus on ebaühtlane: bitext kaevandamine
57,03 teiste parima 48,50 vastu ehk +8,53 punkti, STS 67,47,
aga otsing 47,52 bekko 47,62 vastu ehk arvutusena -0,10
punkti, viik. Keelekood tõstab keeletuvastuse 26,3 pealt
64,9 peale ehk +38,6 punkti hinnaga 0,07 punkti keskmisest
mujal: kontrasttreening tõlgete peal kustutab keeleinfo ja
kood paneb selle tagasi.

**Teooria, piir:** keskmine kaotab sõnajärje ja eituse ulatuse,
seega otsingu viik ja bitexti suur võit on sama mehhanismi
kaks külge: keskmine sobib seal, kus tähendus on kott, mitte
lause. Eesti keelt ei ole üheski loetud allikas eraldi
nimetatud, kuigi 100+ keelt ja 57 kirja teevad selle
tõenäoliseks; eesti käändevormide jaotumine 250 000 tokeni
sees ja skoor paki 86 protokollil on mõõtmata. Kiiruse arve
kaardil ei ole, kuigi CPU lookup on kogu müügipunkt. Järjekorda
1386.

Miks oluline: embedding ei vaja transformerit, kui tabel ja
keskmine on hästi treenitud, ja 256 MB MIT mudel jookseb
igas kohas. Register vajab iga embeddingumudeli kõrvale
aktiivsete parameetrite arvu (siin null), tabeli suuruse ja
selle, kas keeleinfo on sees või kustutatud.

## 3. Superintelligence 1: nimi suurem kui mudel, paber ausam kui nimi

| Väli | Sisu |
|---|---|
| Nimi | Superintelligence 1, Hugging Face 26.12.2026 |
| Firma/labor | tegija kajastuses nimetamata |
| Riik | nimetamata |
| Tüüp | väike reasoning keelemudel nullist treenitud |
| Parameetrid | 72,9M, kontekst 2048 tokenit, GGUF alates 50,8 MB |
| Juurdepääs | Apache 2.0 kaalud ja kood GitHubis, laadimine nõuab trust_remote_code |
| Äpid | arhitektuurikatsete liivakast, servaseade |
| Staatus | skoorid tegija enda mõõtmised, sõltumatu kordus puudub, eesti keel nimetamata |

**Fakt:** mudel on treenitud nullist 20 miljardi tokeni peal
ehk arvutusena 274 tokenit parameetri kohta, seejärel SFT ja
kaks RL vooru, kogu virn dokumenteeritud. Tegija skoorid:
GSM8K üks katse 18,95 protsenti, kaheksa katse hääletusega
23,58 protsenti ehk arvutusena +4,63 punkti ja +24,4
protsenti suhteliselt; MATH-500 4,00 pealt 7,20 peale ehk
+3,20 punkti. Kaardi võrdlustabelis on LLaMA-1 13B 17,8,
Gemma 1 2B 17,7 ja GPT-3 175B 15,6 protsenti, kust tuleb
2400 korda suurema raam: arvutusena 175 miljardit jagatud
72,9 miljoniga on 2401. Võrdlusmudelid on peamiselt
2020–2023 aastast.

**Fakt, treeningu segu on osa tulemusest:** SFT segu nimetab
GSM8K, Hendrycks MATH, SciQ ja AI2 ARC nimepidi, neli
benchmarkiperekonda, mida kaart seejärel raporteerib.
Treening benchmarki treeningjaotuse peal on tavaline
praktika ja kaart kirjeldab RL voorudes kõrvale jäetud
hindamist, aga matemaatika tekstülesannete peal peenhäälestatud
ja RL-ga häälestatud mudel, keda mõõdetakse matemaatika
tekstülesannetega, on näidanud formaadi õppimist, mitte
üldist reasoningut. Avaldatud korduskäsk katab kuus
log-tõenäosuse ülesannet (ARC, SciQ ja teised) ega sisalda
GSM8K ega MATH-500, kahte genereerimisbenchmarki, mille peal
release seisab. Kontekst 2048 tokenit ja trust_remote_code
on praktilised piirid: GGUF 50,8 MB on arvutusena umbes
kolmandik BF16 kaaludest (72,9M korda 2 baiti on 145,8 MB).

**Teooria, piir:** nimi väidab piiri, kaart ise parandab selle
18,95 protsendiga. Kasulik osa on täielik väike virn, mida
saab otsast lõpuni lugeda, ja muudetavad reasoning
pingutustasemed 72,9M mudelis. Hääletuse kasu (+4,63 punkti
kaheksa katsega) on koondamise hind arvuna: sama mudel,
kaheksa korda arvutust, veerand rohkem õigeid vastuseid.
Eesti keelt ei ole. Järjekorda 1387.

Miks oluline: väikese mudeli kaart, mis nimetab oma
treeningsegu, ütleb täpselt, milliste testide jaoks õpiti.
Register vajab iga skoori kõrvale treeningsegu ja selle, kas
korduskäsk katab pealkirja benchmarki.

## 4. Süntees: koondamine otsustab

Kolm koondamisreeglit ühel päeval. LiveDraft koondab ajas:
mustand püsib ja tõend parandab seda, kiirus 1,3–2 korda
reegli enda osa mootori vahetuse kõrval ja täpsus +0,95
punkti kohtuniku mõõtmisel, aga GUI edu liigub selgroo järgi
eri suunas. Blink koondab ruumis: tokenite keskmine ilma
tähelepanuta võidab bitexti +8,53 punktiga ja viigistab
otsingus -0,10 punktiga, keelekood paneb kustutatud info
tagasi +38,6 punkti eest 0,07 punkti hinnaga. Superintelligence
1 koondab katsete vahel: kaheksa katse hääletus annab +4,63
punkti GSM8K peal, aga treeningsegu nimetab sama benchmarki.
Ühine joon: koondamine on odav ja mõõdetav, aga igaüks
peidab nimetaja, mille autor kas ütleb välja (LiveDrafti
mootori osa, SI1 segu) või jätab ütlemata (Blinki kiirus,
eesti keel kõigil kolmel). Register vajab iga skoori kõrvale
koondamisreegli välja koos nimetajaga: mis koondati, mitu
korda, skoor enne ja pärast, kes kohtunik on.

Loendus: katmata 3, uut baasmudelit 1/3 (Superintelligence 1),
kaalud või kood avalikud 3/3 (Blink MIT, SI1 Apache 2.0,
LiveDraft kood), arvulisi skoore 3/3, sõltumatu skoor 0/3,
eesti keel 0/3, järjekorda 1385–1388. Uudised: Ling-3.3-flash,
Hy4.1 Flash, ETA-RL-27B, CDLM Flow-MoT ja ReSink juba
kaetud, Grok 4.8 ikka ilmumata.

## Allikad

- LiveDraft arXiv: https://arxiv.org/abs/2612.40183v1
- LiveDraft kajastus arvudega: https://dataphoenix.info/news/livedraft-streaming-vlm-speculative-revision
- LiveDraft kiiruskajastus: https://dataminingwire.com/articles/livedraft-cuts-streaming-vlm-latency-by-2-7-4-4x-without-retraining
- Blink raport: https://arxiv.org/html/2612.40504
- Blink mitmekeelne kaart kajastuses: https://mixpeek.com/model/minishlab/blink-multilingual-64M
- Blink retsepti lahtikirjutus: https://nowucca.com/research/blink-multilingual-64m-static-embeddings/
- Superintelligence 1 kajastus: https://supercrzy.com/news/a
- Grok 4.8 seis: https://modelbrief.app/grok-4-8/
