# Pakk 394 — LLM-jp-Live, Qwen Audio 3.1 ja Apple 1B ASR: kuulamine kolmes hinnas

Kuupäev: 2026-12-26 02:42 EET. Järjekorra teema 13: uued mudelid ja
tehnoloogiad uudistest. Grok 4.8 ikka ilmumata: beeta lubatud pärast
jõule, kuupäeva, hinda ega benchmarki ei ole (pakk 378, uudiste
kontroll 25.–26.12). Ling-3.3-flash, Kimi K3.2 Flash ja llm-jp-4.2
on juba kaetud (pakid 379, 385, 369), seega neid ei korrata. Kolm
katmata kõneteemat 25.12 uudistest ja detsembri paperist, kõik sama
küsimuse kohta eri nurga alt: mis maksab kuulamine. Üks on avatud
prototüüp külmutatud keelemudeliga, teine kinnine API, mis on oma
indeksi odavaim, kolmas on ainult paper, aga kogu treeningretseptiga.

## 1. LLM-jp-Live: keelemudel külmutatud, treeniti ainult ühendus

| Väli | Väärtus |
|---|---|
| Nimi | LLM-jp-Live (Jaapani riiklik informaatikainstituut NII, 25.12.2026) |
| Riik | Jaapan |
| Tüüp | jaapani full-duplex kõnedialoog: kuulab ja räägib samal ajal, tagasisidehääled ja katkestamine 80 ms sammuga |
| Arhitektuur | külmutatud LLM-jp-4 8B Instruct + külmutatud Whisper large-v3 encoder + Kyutai Moshi Mimi codec; treenitud ainult LoRA adapterid, kõnekonnektor ja Depth Transformer, umbes 0,96B parameetrit |
| Treening | neli faasi, viimane RL ainult rääkimise ajastusele; umbes 50 000 tundi sünteetilist dialoogi tegija sõnul |
| Juurdepääs | Apache 2.0, allalaadimine 1,9 GB ainult treenitud osa; baasmudel, encoder ja codec tulevad eraldi; prototüüp, hostitud teenust ei ole |
| Silt | Fakt (tegija enda inimhindamine, väikesed valimid) |

**Fakt:** NII ei treeninud keelemudelit üldse. Treenitud osa on
arvutusena umbes 0,96B parameetrit külmutatud 8B kõrval ehk umbes
11 protsenti süsteemi keeleosast. Inimhindamises, kus hindajad
vestlesid mudelitega päriselt, võitis Live neli jaapani full-duplex
konkurenti (võidumäärad viiki arvestamata 100, 70, 81 ja 68
protsenti) ja 122B Haru vastu võitis 39 protsenti otsustatud
võrdlustest 34 paaril, üldskooris statistiliselt olulist vahet ei
olnud tegija sõnul. Valimid on väikesed (30–34 võrdlust paari
kohta) ja hindaja on tegija ise.

**Fakt:** hind on ka kaardil väljas. Tekstiskoor llm-jp-eval peal
langens 0,442 peale baasi 0,519 vastu, arvutusena -0,077 punkti ehk
-14,8 protsenti: kõnekiht sööb osa tekstivõimest, kuigi baas on
külmutatud. Kõneldud küsimustele vastatakse halvemini kui
kirjutatutele, pärisnimed ja numbrid on eriti nõrgad, hääl on üks
väljamõeldud hääl, mida vahetada ei saa, müra ja mitu kõnelejat on
piisavalt testimata. Baas on LLM-jp-4 8B Instruct, mitte samal
päeval ilmunud 4.2 (pakk 369): parem tekstimudel ja kuulav mudel
ilmunud paralleelselt, aga kuulav ei kasuta uut baasi.

**Tõenäoline:** see on pakkide 65, 153, 162 ja 393 jätk avatud
poolelt. Ajastus on oma treeningu sihtmärk, mitte kõrvalmõju, ja
selle retsept on nüüd Apache 2.0 all loetav. Eesti keel nimetamata;
mudel on jaapanikeelne.

## 2. Qwen Audio 3.1 Realtime Flash: indeksi odavaim, aga aeglane

| Väli | Väärtus |
|---|---|
| Nimi | Qwen Audio 3.1 Realtime Flash (Alibaba, AA mõõtmine 25.12.2026) |
| Riik | Hiina |
| Tüüp | kinnine kõnest kõnesse API mudel, tööriistakutsed |
| Parameetrid | avaldamata |
| Kontekst | 262 144 tokenit, eelkäija 40 960 vastu, arvutusena 6,4 korda; heliajalugu kuni 50 vooru või 300 s |
| Juurdepääs | API Singapuri ja Pekingi regioonis; Singapur 0,93 USD 1M helisisendi tokeni ja 1,87 väljundi kohta, Peking 0,848/1,696; mõtlemisrežiimi ei ole |
| Silt | Fakt (Artificial Analysis sõltumatu mõõtmine, 30 mudelit) |

**Fakt:** Speech to Speech indeksil 84,7 ja 12. koht 30 mudelist,
eelkäija 64,9 vastu arvutusena +19,8 punkti ühe põlvkonnaga.
Tööriistade τ-Voice 2.0 tõusis 28,0 pealt 76,0 protsendile,
arvutusena +48,0 punkti ehk 2,7 korda. Hind on indeksi madalaim:
0,49 USD sisendhelitunni kohta, järgmine kõrgema skooriga avalik
API mudel Realtime1-Mini (84,9, pakk 133) maksab 1,20, arvutusena
2,45 korda rohkem. Aga 0,49 ei ole hinnakiri: AA arvutab selle
fikseeritud 40 küsimuse komplekti kulust tunni peale skaleerituna,
päris arve sõltub sellest, kui palju mudel tagasi räägib.

**Fakt:** odavuse vastaspool on viivitus. Keskmine aeg esimese
helini 2,09 s, 30 mudelist teine kõige aeglasem. See ei ole sama
arv kui LLM-jp-Live 80 ms samm: üks on vastuse alguse ootus, teine
kuulamise ja rääkimise kellasamm. Registris peavad need eri
väljadel olema, muidu võrreldakse sammu ootusega. Eesti keelt
allikates ei nimetata.

**Tõenäoline:** kõneagendi hind kukub kiiremini kui viivitus.
Sada tundi sisendkõnet maksab selle mõõtmise järgi 49 USD; kes
vajab alla sekundi vastust, maksab ikka rohkem või võtab avatud
prototüübi riski.

## 3. Apple 1B ASR: retsept avalik, kaalud kinni

| Väli | Väärtus |
|---|---|
| Nimi | A Bag of Tricks for Training a Frontier LLM-Based 1B ASR Model (Apple autorid, arXiv 2612.15931, paper 10.12.2026, detsembri versioon 24.12) |
| Riik | USA |
| Tüüp | ingliskeelne kõnetuvastus: 375M akustiline encoder + adapter + keeledekoder, kokku 995M parameetrit |
| Treening | kolm astet: CTC eeltreening 48M tundi heli (98 protsenti pseudomärgendid), SFT 1M tundi, GRPO RL 6000 tundi inimese märgendatud heli, tasu negatiivne WER; 64 H100 |
| Juurdepääs | paper avalik; kaalude ja litsentsi kohta teade puudub |
| Silt | Fakt (autorite mõõtmine, üks jooks konfiguratsiooni kohta) |

**Fakt:** üheksa inglise testkomplekti keskmine WER 7,67 protsenti,
Parakeet-TDT v3 ees 0,72 punkti ja Whisper large-v3 (10,28) ees
arvutusena 2,61 punkti, aga Qwen3-ASR-1.7B (6,81, kaks korda
suurem) jääb ette. Kaks pöördepunkti retseptis: täisskaalal võidab
juhuslikult algväärtustatud oma dekoder eeltreenitud Qwen3-0.6B
dekodrit 0,11 punkti, kuigi väikesel skaalal oli vastupidi; ja
sama andme peal jätkuv SFT halvendab keskmist WER-i 0,96 punkti,
GRPO parandab 0,35 punkti. RL osa on arvutusena 6000 tundi
48M tunni kõrval ehk 0,0125 protsenti eeltreeningu helist.

**Fakt:** piirid on paperis endas väljas: ainult inglise keel,
ablatsioonid väiksemal skaalal kui lõppmudel, iga konfiguratsioon
üks jooks ja jooksuvahelist hajuvust ei mõõdetud, seega 0,11
punkti vahe võib olla müra sees. Eesti keelt ei ole.

**Tõenäoline:** Apple annab retsepti, mitte mudeli. See on
juurdepääsuvorm registrisse: meetod avatud, kaalud kinni, ja
väärtus on astmete järjekorras (CTC, siis SFT, siis GRPO väikese
puhta andme peal), mida teised saavad eesti keele peal korrata,
kui 48M tunni asemele pannakse pseudomärgendatud eesti heli.

## 4. Süntees ja loendus

**Teooria:** kuulamine jaguneb kolmeks hinnaks ja igaüks maksab eri
asjas. LLM-jp-Live maksab tekstiskooris (-14,8 protsenti) ja
saab avatud ajastusretsepti. Qwen Audio 3.1 maksab viivituses
(2,09 s) ja saab indeksi odavaima tunnihinna. Apple maksab
juurdepääsus (kaalud kinni) ja annab täisretsepti koos
ablatsioonidega. Register vajab iga kõnemudeli kõrvale kolme
välja: mis on külmutatud ja mis treenitud, hind koos arvutusmeetodiga
(hinnakiri versus komplektist skaleeritud) ning viivituse liik
(samm versus esimese heli ootus).

Loendusmeetod: katmata teemad 25.12 uudistest ja detsembri
paperist, juba kaetud lipulaevad välja arvatud. Katmata 3, uut
baasmudelit 0/3 (üks prototüüp külmutatud baasil, üks kinnine API,
üks paper), kaalud väljas 1/3 (LLM-jp-Live treenitud osa Apache
2.0), sõltumatu skoor 1/3 (Qwen Audio AA mõõtmisel), eesti keel
0/3. Uudised: Grok 4.8 ikka ilmumata, beeta pärast jõule.

## Allikad

- LLM-jp-Live, NII release 25.12.2026, ülevaade:
  https://supercrzy.com/news/japan-s-8b-voice-model-listens-while-it-talks-apache-2-0
- Qwen Audio 3.1 Realtime Flash, AA mõõtmine 25.12.2026:
  https://ifai.io/en/news/alibaba-qwen-audio-realtime-flash-lowest-cost
- Qwen Audio 3.1 hind ja viivitus, kokkuvõte:
  https://www.bam.dog/issues/2026-12-25
- Apple 1B ASR, arXiv 2612.15931:
  https://Arxiv.com/pdf/2612.15931
- Apple retsepti astmed, ülevaade:
  https://aiweekly.co/alerts/apple-paper-details-995m-asr-recipe-beating-parakeet-canary
