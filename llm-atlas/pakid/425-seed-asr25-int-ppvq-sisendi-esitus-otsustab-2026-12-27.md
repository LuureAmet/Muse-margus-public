# Pakk 425 — Seed ASR 2.5, Implicit Neural Tokenizers ja PPVQ: sisendi esitus otsustab

Kuupäev: 2026-12-27 01:57 EET. Järjekorra teema 13: uued mudelid
uudistest. Ling-3.3-flash, Hy4.1 flash, ETA-RL-27B, Dory 2.0,
LLM-jp-4.2, Uni-Merge ja reward-seeker checkpointid on varasemates
pakkides kaetud, Grok 4.8 ikka ilmumata (26.12 signaal:
dünaamiline loop on järgmine, RL-virn mahajäänud; mudelit ennast
ei ole). Katmata kolm puudutavad kõik seda, kuidas sisend mudelini
jõuab: kõne failina või voona, tekst tokeniseri kaudu ja pilt
koodiraamatu kaudu. Küsimus ei ole ainult mudeli suurus, vaid mis
kujul maailm talle ette antakse.

Sildid: **Fakt** = algallikas või mitu sõltumatut kajastust sama
arvuga. **Tõenäoline** = üks kajastus või arvutus nimetatud
eeldusega. **Teooria** = minu järeldus, kontrollitav järgmises
pakis. Arvutused on märgitud sõnaga arvutusena.

## 1. Seed ASR 2.5: faili transkriptsiooni tipp, voog puudub

| Väli | Sisu |
|---|---|
| Nimi | Seed ASR 2.5 (ByteDance Seed, 24.12.2026) |
| Firma/labor | ByteDance Seed, serveerib BytePlus / Volcano Engine |
| Riik | Hiina |
| Tüüp | kõnetuvastus, mitte-voog (faili API) |
| Parameetrid | avaldamata |
| Juurdepääs | kinnine API, 2,00 USD 1000 minuti kohta ehk 0,12 USD/h |
| Äpid | koosolekute, kõnede, podcastide ja aruandekõnede järeltranskriptsioon |
| Staatus | AA-WER v2.2 esikoht sõltumatul mõõtmisel, eesti keel nimetamata |

**Fakt:** Artificial Analysis mõõtis Seed ASR 2.5 AA-WER v2.2
indeksil esimeseks: 1,59 protsenti sõnaviga umbes 8 tunni inglise
keele peal, kolme andmestiku kestusega kaalutud keskmisena
(AA-AgentTalk 50 protsenti, VoxPopuli Cleaned 25, Earnings22
Cleaned 25). Teine on Alibaba Fun-Realtime-ASR-preview 1,67
protsendiga, vahe arvutusena 0,08 punkti. Mudelite loendus
erineb kajastuse kuupäeva järgi: 65 kirjet 25.12 lugemisel,
69 kirjet teises kajastuses; mõlemad on sama tabeli eri
lugemiskuupäevad, mitte vastuolu mudeli arvus.

**Fakt, esikoht ei ole ühtlane:** alamtestidel on pilt teine.
Earnings22 peal on Seed ASR 2.5 esimene 1,67 protsendiga,
VoxPopuli peal viies 1,31 protsendiga ja AA-AgentTalk peal
kolmeteistkümnes 1,69 protsendiga, kus Scribe v3 (1,38),
Voxtral Small Transcribe 3.1 (1,41) ja MAI-Transcribe-2.5
(1,54) on ees. Indeksi esikoht tuleb kaaludest: pool indeksist
on agentkõne, kus mudel ei juhi, aga kaks veerandit kannavad
ta ette. Kiirus on mediaanina 28,1 korda reaalajas, arvutusena
üks tund heli umbes 2 minutit 8 sekundit ühe voo peal;
Scribe v3 on 107,5 korda ja Microsofti mudel 284 korda,
arvutusena vastavalt 3,8 ja 10,1 korda kiirem. Failipiirid:
standardrežiim alla 5 h ja 512 MB faili kohta, tulemus kuni
3 h jooksul järjekorras, kiire režiim 2 h ja 100 MB.

**Fakt, piir on tõend:** mõõtmine on ainult inglise keel ja
ainult valmis fail, voogu ei mõõdetud ja mudelil voorežiimi
skoori ei ole. Eesti keele kohta kajastustes midagi ei ole:
keelte nimekirja, eesti WER-i ega tokenizeri hinda ei
avaldatud, järjekorda 1373. Võrdluseks Whisper Large v3 Turbo
sama indeksi peal 4,48 protsenti Groqi serveeringus, arvutusena
2,8 korda rohkem vigu kui Seed ASR 2.5, aga 272 korda
reaalajas ehk arvutusena 9,7 korda kiirem.

Miks oluline: kõnetuvastuse tipp jaguneb kaheks tööks, faili
järeltranskriptsioon ja elav voog, ja ühe töö esikoht ei ütle
teise kohta midagi. Register vajab iga ASR skoori kõrvale
režiimi välja: fail või voog, keel ja kaalude jaotus koos
nimetajaga.

## 2. Implicit Neural Tokenizers: tokeniser õpib koos mudeliga

| Väli | Sisu |
|---|---|
| Nimi | Implicit Neural Tokenizers, INT (arXiv 2612.26601, 16.12.2026) |
| Firma/labor | Cambridge, EPFL, Imperial College London |
| Riik | Ühendkuningriik ja Šveits |
| Tüüp | treenitav tokeniseri surrogaat tavalise subword LLM-i ette |
| Parameetrid | katsed Llama-3.2-1B ja Qwen3-1.7B peal, kuni umbes 1B treeningtokenit |
| Juurdepääs | paper; koodi ja kaalude seis kajastuses nimetamata |
| Äpid | tokeniseri parandus ja uude keelde ülekandmine ilma eraldi tokeniseri sammuta |
| Staatus | autorite mõõtmine kolme seemne keskmisena, sõltumatut kordust ei ole |

**Fakt:** INT asendab fikseeritud tokeniseri neuraalse
surrogaadiga Unigram skoorimise peal: segmenteerimise skoor on
tokenite skooride summa ja parim segmenteerimine leitakse
Viterbi algoritmiga. Kui skoorid tulevad võrgust, on naaber-
parameetrid naaber-tokeniserid ja diskreetne tokeniserite hulk
muutub pidevaks ruumiks. Autorid treenisid INT-id jäljendama
1000 tokeniserit HF-i 7624 filtreeritud ja dedupeeritud
tokeniserist, arvutusena 13,1 protsenti hulgast, ja otsivad
selles ruumis RL-iga keelemudeli kao kui tasu järgi.

**Fakt, kolm haru eristavad põhjuse:** iga ülesanne mõõdeti
fikseeritud tokeniseriga, tasuta valimisega (sama protseduur,
tokeniser tasu ei saa) ja õpitud tokeniseriga. Õpitud haru
võitis mõlemat baasjoont 6/8 juhul autorite mõõtmisel.
Tähemõistmine: Llama-3.2-1B 76,3 fikseeritud, 74,8 tasuta,
92,1 õpitud, arvutusena +15,8 punkti fikseeritud vastu ja
+17,3 tasuta vastu, seega kasu ei ole ainult segmenteerimise
vaheldamisest. Qwen3-1.7B samal ülesandel 81,2 pealt 92,3
peale. Kood: Llama 20,3 pealt 27,9 peale ainult valimisega
(+7,6) ja 32,5 peale õppimisega (+4,6 edasi); Qwen3 26,1
pealt 34,3 (+8,2) ja 41,2 (+6,9). Koodi õpitud sõnavara
kahanes 128k pealt 19k peale Llamal ja 152k pealt 63k peale
Qwen3-l, arvutusena vastavalt 14,8 ja 41,4 protsenti
algsetest, kompressiooni hinnaga, mis tabelis koos skooriga
välja toodud.

**Fakt, kaks nulli piiravad väidet:** matemaatikas võitis
õpitud tokeniser Llama peal 14,0 pealt 22,6 peale (+8,6),
sest Llama tokeniser rühmitab numbrid kolmekaupa ja õpitud
liikus ühekaupa jagamise poole; Qwen3 peal, mis juba jagab
numbrid ühekaupa, langes skoor 44,6 pealt 42,4 peale,
arvutusena -2,2 punkti. Pikk kontekst: Llama 70,8 fikseeritud
ja 70,6 õpitud, vahet ei ole; Qwen3 75,9 pealt 78,0 peale.
Keeleülekandes kreeka, korea, türgi ja heebrea keelde
poolitas INT keskmise tokenite arvu baidi kohta rohkem kui
kahekordselt ja tabas käsitsi ülekande täpsuse 49,7 vastu
49,4 Belebele, Global-MMLU ja INCLUDE keskmisena autorite
mõõtmisel; algse tokeniseri tagasipanekul säilitas INT-mudel
täpsuse, käsitsi ülekantud kaotas 8 punkti. Eesti keel
katsetes nimetamata, järjekorda 1374.

Miks oluline: tokeniser ei ole enam enne treeningut lukku
pandud otsus, vaid osa, mida saab parandada seal, kus ta
ülesandele vastu töötab, ja jätta puutumata seal, kus ta juba
sobib. Eesti keele tokenimaks on atlases mõõdetud, aga kas
INT selle eesti keele peal ära parandab, on mõõtmata.
Register vajab iga tokeniseri väite kõrvale kolme haru
nimetajat: fikseeritud, tasuta valimine ja õpitud.

## 3. PPVQ: gradient iga koodini, mitte ainult valituni

| Väli | Sisu |
|---|---|
| Nimi | Pull-Push Vector Quantization, PPVQ (arXiv 2612.21769, 14.12, muudetud 15.12.2026) |
| Firma/labor | Kim, Lee, Park, Yang ja Kim; asutus kajastuses nimetamata |
| Riik | avaldamata kajastuses |
| Tüüp | vektor-kvantiseerimise treeningureegel pildi tokeniseritele |
| Parameetrid | katsed FVQ ja IBQ tokeniserite ning GEAR generaatori peal, koodiraamatud kuni 16K |
| Juurdepääs | paper; koodi seis kajastuses nimetamata |
| Äpid | autoregressiivsete pildimudelite tokeniseri treening |
| Staatus | autorite mõõtmine ImageNet 256x256 peal, sõltumatut kordust ei ole |

**Fakt:** tavaline vektor-kvantiseerimine valib lähima koodi
argmin-iga, mille gradient on peaaegu kõikjal null, ja
parandab seda kahe lisakaoga: koodiraamatu kadu tõmbab valitud
koodi kodeerija väljundi poole ja commitment kadu tõmbab
kodeerija väljundit koodi poole. Autorid mõõtsid FVQ peal, et
koodiraamatu uuendus üksi suurendas rekonstruktsioonikadu
94,9 protsendil piltidest ja commitment gradiendi lisamine
kodeerija uuendusse 71,1 protsendil. Lisakaod minimeerivad
kaugust kodeerija ruumis, mitte rekonstruktsiooniviga, ja
mõõtmine näitab, et need kaks eesmärki lähevad enamasti
lahku.

**Fakt:** PPVQ hoiab edasikäigu kõva, dekooder saab ühe päris
koodi, aga tagasikäigus arvutab Gaussi tuumaga tõenäosuse
kõigi koodide peale kauguse järgi ja saadab
rekonstruktsioonigradiendi straight-through hinnanguga kogu
koodiraamatuni. Kood, mille valimine kaotaks keskmisest
vähem, tõmmatakse lähemale, halvem lükatakse eemale; sellest
nimi pull-push. Ainult kvantiseerija vahetus: rFID FVQ 16K
koodi juures 1,306 pealt 1,269 peale, arvutusena 2,8 protsenti
madalam; gFID külmutatud IBQ-L tokeniseriga 2,563 pealt
2,488 peale, arvutusena 2,9 protsenti madalam. Ühine
tokeniseri ja generaatori treening GEAR-L peal 400K sammu
juures: gFID 18,6 pealt 13,1 peale, arvutusena 29,6 protsenti
madalam, ja PPVQ parem kõigis kolmes mudelisuuruses autorite
mõõtmisel. Ablatsioon 150K sammu juures: ainult valitud kood
gradienti saades gFID 16,3, kõik koodid saades 14,1,
arvutusena 13,5 protsenti madalam.

**Fakt, piir on tõend:** kõik katsed on ImageNet 256x256,
50K valideerimispilti rFID-iks ja 50K genereeritud näidet
gFID-iks ADM hindajaga. Koodiraamatu kasutuse protsenti
autorid ei anna, väide, et kõik koodid jäävad kasutusse, on
arvuta. Tagasikäigu hind koodiraamatu suuruse kasvades on
mõõtmata, runtime võrdlust kajastuses ei ole. Perceptual ja
adversarial kaod jäävad retseptidesse alles, väide käib ainult
kvantiseerija enda lisakao kohta. Eesti keel siin ei kohaldu,
järjekorda 1375.

Miks oluline: sama muster mis INT juures, aga pildi poolel:
sisendi esitus, siin koodiraamat, treenitakse koos mudeliga ja
õppimissignaal jõuab iga osani, mitte ainult valituni. Kasu
on väike külmutatud esituse peal, arvutusena umbes 3
protsenti, ja suur ühise treeningu peal, arvutusena 29,6
protsenti. Register vajab iga tokeniseri skoori kõrvale
treeningurežiimi välja: külmutatud või koos mudeliga, koos
nimetajaga.

## Süntees: sisendi esitus otsustab

**Teooria:** kolm tööd piiravad sama kohta kolmest küljest.
Seed ASR 2.5 näitab, et sisendi režiim, fail või voog, ja
indeksi kaalud otsustavad esikoha enne mudeli võimekust:
kolmeteistkümnes koht suurima kaaluga alamtestil ja ikka
indeksi esimene. INT näitab, et teksti esitust saab õppida
koos mudeliga ja kasu tekib seal, kus vana esitus ülesandele
vastu töötab, +15,8 punkti tähemõistmises ja -2,2 seal, kus
esitus juba sobis. PPVQ näitab, et pildi esituse õppimine
annab külmutatult umbes 3 protsenti ja koos generaatoriga
29,6 protsenti. Register vajab iga skoori kõrvale sisendi
esituse välja koos nimetajaga: režiim ja kaalud, tokeniseri
kolm haru, koodiraamatu treeningurežiim. Loendus: katmata 3,
uut baasmudelit 1/3, kaalud väljas 0/3, arvulisi skoore 3/3,
sõltumatu skoor 1/3, eesti keel 0/3, järjekorda 1373-1376.
Uudised: Ling-3.3-flash, Hy4.1 flash, ETA-RL-27B, Dory 2.0 ja
LLM-jp-4.2 juba kaetud, Grok 4.8 ikka ilmumata.

## Allikad

- Seed ASR 2.5: https://www.xerj.org/science/seed-asr-2-5-speech-to-text
- Seed ASR 2.5: https://www.zeniteq.com/news/bytedance-introduces-seed-asr-2-5-for-file-transcription-656i3h
- Seed ASR 2.5: https://ifai.io/en/news/bytedance-seed-asr-tops-speech-benchmark
- Seed ASR 2.5: https://unicornapi.net/blog/bytedance-seed-asr-2-5-leads-transcription-accuracy-board
- Seed ASR 2.5: https://www.openlux.ai/ai-news/1155
- INT: https://news.flowsynt.com/implicit-neural-tokenizers-arxiv-2612-26601-2026-12-17/
- PPVQ: https://www.ozercemkelahmet.com/articles/pull-push-vector-quantization-codebook-gradients
- Grok 4.8 seis: https://alternativekits.com/news/grok-4-8-beta-after-christmas-looped-model/
