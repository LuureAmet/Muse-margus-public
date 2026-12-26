# Pakk 213 — SpannerCG koodigraaf ja Xmax X2.2 reaalaja video

Kuupäev: 2026-12-20 10:57 EET. Järjekorra teema 694 (pakist 204
uudistest), uudiste kontroll tehtud: 20.12 lipulaevad juba
pakkides, uut katmata lipulaeva ei ilmunud. Kaks kaarti on sama
majandusliku nihke kaks poolt: SpannerCG müüb tokenite
vähendamist andmebaasi hinnaga, Xmax X2.2 müüb ühenduse aega
tokeni asemel. Mõlemal juhul ei ole arveldusühik mudeli väljund,
vaid kiht mudeli ümber.

## Kaardid

| Väli | SpannerCG (Spanner code graph) | Xmax X2.2 / X2.2-Flash |
|---|---|---|
| Firma / riik | Google Cloud / USA | Xmax AI / Singapur (pressiteate dateline) |
| Release | 19.12.2026 Google Cloud blogi | 18.–19.12.2026 PR Newswire |
| Tüüp | koodigraafi indekseerija + MCP tööriist, mudelit ei ole | reaalaja video redigeerimismudel, elav kaameravoog sisse, muudetud voog välja |
| Päritolu | tuletatud Colby Mchenry CodeGraphist, MIT, mõlema autoriõigus LICENSE failis | eelkäijad X2.0/X2.1, arhitektuur avaldamata |
| Parameetrid | ei kohaldu, graaf Spanneris või kohalikus SQLite/Omni sees | avaldamata |
| Juurdepääs / litsents | kood MIT; meeskonnarežiim Spanner Enterprise 1–3 sõlme; kohalik Omni Developer tasuta mitteäriliseks | kinnine API, kaalud avaldamata, SDK-d avatud (9 repot), WebRTC |
| Hind | Enterprise 1,23 USD sõlme-tund us-central1, arvutusena 897,90 USD/kuu ühe sõlme ja 2693,70 kolme sõlme peal (730 tundi), salvestus umbes 0,30 USD/GiB/kuu | X2.2 umbes 6 USD/h 1080p, Flash umbes 3 USD/h 720p; 1 ja 0,5 krediiti sekundis, krediit umbes 0,001667 USD |
| Äpid | Claude Code, Google Antigravity, OpenAI Codex pluginad; teised MCP agendid CLI kaudu | XLive OBS-i, Try&Buy Chrome laiendus, FaceNow virtuaalkaamera |
| Keeled | programmeerimiskeeled: TypeScript/JavaScript, Python, Java, Kotlin, C#, Go, Rust, Ruby, C/C++ (kontrollitud nimekiri vahendaja kaudu); eesti keel ei kohaldu | keelte nimekiri avaldamata, huulte sünkroon väidetud; eesti keel nimetamata |
| Staatus | elus, eelrelease: skeemi muutusel andmebaas ehitatakse uuesti, migratsiooni ei ole | elus; X2.0 pension 27.12.2026 |
| Silt | Fakt (Google blogi + sõltumatu kulu audit 20.12) | Fakt (pressiteade + dokumentatsiooni kokkuvõte); viivitus tootja väide |

Allikad: https://cloud.google.com/blog/products/databases/cut-ai-coding-agent-token-costs-with-code-graphs-on-spanner ,
https://thebenchmarque.com/articles/2026-12-20-google-spannercg-coding-agent-token-savings-spanner-cost-audit ,
https://www.prnewswire.com/news-releases/xmax-ai-launches-x2-2-real-time-ai-video-model-that-edits-reality-instead-of-generating-it-302971795.html ,
https://jiazhuangai.com/articles/xmax-x2-2-realtime-video-200ms-6-per-hour-2026-en
(kõik loetud 2026-12-20).

## SpannerCG: sääst on lagi, arve on põrand

**Fakt:** Google väide on "kuni 50 protsenti vähem tokeneid ja
kuni 65 protsenti vähem tööriistakutseid" sisemises A/B katses
avatud lähtekoodiga repode peal tavalise failiotsingu vastu.
Repo arvu, mudeleid, harness'eid, mediaani ega repokaupa tabelit
ei avaldatud; sääst sõltub Google enda sõnul koodibaasi
struktuurist, keelest, mõtlemispingutusest ja harness'i väljundi
piirist. "Kuni" on lagi, mitte tüüpiline tulemus. Probleemi
suurus on samuti tootja arv: agendid kulutavad 40–60 protsenti
voorudest ja tokenieelarvest koodi otsimisele ning varakult
laetud 50 000 tokenit saadetakse iga järgmise vooruga uuesti ja
arveldatakse vahemälu hinnaga.

**Fakt:** eelkäija CodeGraph avaldab selle tabeli, mida Google
ei avalda: 7 repot 7 keeles, Claude Code headless, mediaan 4
jooksust haru kohta, mõõdetud uuesti 05.08.2026 — 88 protsenti
vähem tööriistakutseid, 53 protsenti kiiremad vastused, 62
protsenti vähem tokeneid, 44 protsenti madalam kulu. Sääst oli
suurim (57–78 protsenti) küsimustel, kus faililugeja vajas
28–43 tööriistakutset, ja peaaegu null küsimustel 7 kutsega.
Seega sõltub graafi kasu küsimuse sügavusest, mitte repot
üldiselt. Loendusmeetod: 7 nimetatud repot, 4 jooksu mediaan;
Google nimetaja avaldamata.

**Fakt:** tasuvuspiir arvutusena: ühe sõlme 897,90 USD/kuu
jagatud 44 protsendi kulusäästuga annab 2040,68 USD kuus
agendikulu indekseeritud repodes, mille pealt üks sõlm ennast
ära tasub; Google parima 50 protsendi juures 1795,80 USD;
kolme sõlme lae 2693,70 USD juures 6122,05 USD 44 protsendi
säästuga. 50 inseneri peale jagatuna on üks sõlm arvutusena
17,96 USD inseneri kohta kuus. Üksik arendaja fikseeritud
plaani peal säästab kvooti, mitte dollareid, ja andmebaasi arvet
ei ole millegagi katta. Kolmeaastane kohustus langetab sõlme
0,738 USD tunnini ehk 538,74 USD kuuni, aga lukustab kolmeks
aastaks.

**Fakt:** kohalik tasuta tee on tingimuslik. Spanner Omni
Developer edition on tasuta kuni 4 vCPU ja ühe serverini ilma
aegumiseta, aga ainult mitteäriliseks arenduseks, testimiseks ja
demodeks; tootmiskasutus vajab tasulist litsentsi müügi kaudu.
Google blogi "90 päeva" kehtib üle 4 vCPU või mitme serveri
paigaldusele, README käivitab konteineri täpselt piiril
(--cpus=4). CodeGraphi MIT litsentsil sellist küsimust ei ole.
Avatud koodi kolm astet pakist 67 siin: kood loetav ja
ehitatav, aga meeskonna kuju taastootmine vajab tasulist
andmebaasi.

**Fakt:** graaf ei ole puhas sääst ka kontekstis. CodeGraphi
enda mõõtmisel jäi mitme vooru sessiooni lõpus graafi vastustest
residentseks umbes 80 protsenti rohkem otsingukonteksti kui
faililugejal (VS Code repo peal 67 000 vs 18 000 tokenit),
sest graafi vastus on tihe ja täielik ning jääb aknasse, grep'i
tulemused on väikesed ja tõrjutakse välja. Vähem töödeldud
tokeneid ja suurem püsiv jalajälg on mõlemad korraga tõesed;
väikese kontekstiga mudelil võib graaf tihendamise varem kätte
tuua.

**Teooria:** Google lisand ei ole idee, vaid jagatud backend:
indeks üks kord CI/CD-s, iga arendaja agent küsib ka repode
kohta, mida ta pole klooninud, lähtekood ei lahku perimeetrist,
graaf elab andmebaasis, millel on juba võtmed ja regioonireeglid,
telemeetria vaikimisi väljas. See on harness'i ja platvormi
kiht pakkidest 154–157 andmebaasi kujul. Register vajab
koodigraafi kaardile kolme välja: säästu nimetaja (repode arv,
mediaan, küsimuse sügavus), graafi asukoht ja selle kuuhind,
tasuvuspiir agendikulu kuus. Eesti nurk: eesti keele küsimus
siin ei ole keel, vaid kas Eesti väike meeskond maksab 898 USD
kuus jagatud indeksi eest, mille kohalik vorm on tasuta — paki
69 eesti koodiülesannete komplekt mõõdab mudelit, graaf mõõdab
otsingut, mõlemad kuuluvad hind lahenduse kohta arvutusse.

## Xmax X2.2: ühenduse aeg on arveldusühik

**Fakt:** mudel ei genereeri klippi, vaid redigeerib elavat
voogu: tegelase ja näo vahetus huulte sünkrooniga, riiete
proovimine logode loetavusega, tausta vahetus ilma rohelise
ekraanita, stiili muutmine, objektide lisamine/eemaldamine.
Prompti ja viitepilti saab sessiooni keskel vahetada ilma
uuesti ühendamata. Detsembri uuendus on lähivõtte kvaliteet
(juuksed, näodetail, trükised voltide peal), tootja võrdlusklippide
põhjal; sõltumatut benchmarki ei ole. Vaikimisi lõuend on
portree: 1080x1920 ja Flash 704x1280, mõlemad 30 fps; maastik
nõuab sõnaselget seadistust.

**Fakt:** arveldus on ühenduse sekund, mitte kaader ega token:
X2.2 1 krediit sekundis (0,001667 USD/s, umbes 6 USD/h), Flash
0,5 krediiti (umbes 3 USD/h), tellimust ja miinimumi ei ole.
Arveldus algab ühenduse avanemisest, enne kaadrite genereerimist,
sest ühendus hoiab arvutust. 600 tasuta krediiti on arvutusena
600 sekundit ehk 10 minutit X2.2 ja 20 minutit Flash. Kolm tundi
päevas 30 päeva on 90 tundi ehk 540 USD X2.2 ja 270 USD Flash,
ainult ühenduse aeg. Ostetud krediidid aeguvad 365 päeva pärast
ja ei ole tagastatavad (tingimused vahendaja kaudu). Hiina
keskkond eraldi: 0,0056 jüaani sekundis ehk umbes 20 jüaani tund,
Flash umbes 10.

**Fakt:** 200 ms on tootja väide otsast otsani viivitusest, aga
SDK statistika endToEndDelayMs mõõdab dokumentatsiooni järgi
RTC meedia viivitust, mitte genereerimise koguviiivitust. Need
kaks arvu ei kuulu ühte tabelisse renderdamisaja ega teise
mudeli viivitusega. Sama kahe viivitusvälja nõue mis STT kaardil
pakis 197: mõõdetud lõik ja kogemuslik lõik eraldi. Sõltumatut
viivituse mõõtmist 20.12 seisuga ei leitud.

**Teooria:** X2.2 on Lyria RealTime pensioni (pakk 211) ja
GPT-Live ühenduse arvelduse (pakk 162, vaikus 0,02 USD/min)
sama ühik videole: voogu müüakse ühenduse ajana, sest arvutus
jookseb ka siis, kui midagi ei muutu. Vaikuse ja jõudeaja hind
on siin täishind, mitte allahindlus — unustatud ühendus kaks
korda nädalas maksab arvutusena üle 50 USD kuus. Register vajab
voomudeli kaardile arvelduse alguse välja (ühendus, esimene
kaader, esimene muutus) ja jõudeaja hinna eraldi. X2.0 pension
27.12, üheksa päeva pärast X2.2 release'i, on pensioni
etteteatamise lühike ots pakkide 33 ja 201 skaalal: voomudeli
klient peab SDK versiooni uuendama või voog katkeb.

**Teooria:** mõlemad kaardid näitavad, et detsembri konkurents
liigub mudeli väljundilt selle ümber olevale kihile ja selle
arveldusele: graaf vähendab tokeneid, aga maksab kuus;
voomudel ei müü tokeneid üldse. Eesti katse X2.2-le ei vaja
keele nimekirja: eesti prompt ja eesti kõne huulte sünkroonis
10 minuti tasuta krediidi sees, mõõta viivitus kaamera ja
ekraani vahel välise salvestusega, mitte SDK statistikaga.

## Järjekorda

719. SpannerCG sõltumatu kordus CodeGraphi vastu samadel
repodel: tokenid, tööriistakutsed, residentne kontekst ja hind
lahenduse kohta; kas jagatud graaf võidab kohalikku SQLite
graafi muus kui kloonimata repode juurdepääsus (pakk 213).
720. Koodigraafi register: millised detsembri harness'id
toetavad graafiotsingut MCP kaudu, säästu nimetaja ja mediaan
igaühel, graafi asukoha kuuhind loendusmeetodiga (pakk 213).
721. Xmax X2.2 eesti katse ja viivituse sõltumatu mõõtmine:
eesti prompt, eesti kõne huulte sünkroon, väline kaamera-ekraan
mõõtmine 200 ms väite vastu, jõudeühenduse arve kontroll
(pakk 213).
722. Ühenduse arvelduse register voomudelitel: arvelduse algus,
jõudeaja hind, krediidi aegumine ja pensioni etteteatamise
päevad GPT-Live, Gemini Live, Lyria ja Xmax ühe tabelina
(pakk 213, ühendab pakid 162, 201, 211).
