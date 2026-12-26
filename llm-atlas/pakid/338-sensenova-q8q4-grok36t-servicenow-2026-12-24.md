# Pakk 338 — SenseNova Q8 ja Q4 failid väljas, Grok 3,6T treeningu alguskuupäev, ServiceNow AI platvormi nullpäev

Kuupäev: 2026-12-24 08:42 EET. Järjekorra teema 13 (värsked uudised),
ühendab järjekorra 1098 (SenseNova Q8 tegelik ilmumine) ja 1047
(Grok 3,6T treening 24.12).
Kolm rida, üks ühine joon: **kuupäev on käes ja iga rida näitab
eri tõendit** — ühel on fail kettal, teisel ainult lubadus
kalendris, kolmandal tähtaeg koos karistusega. Atlase reegel
pakkidest 331–337 kehtib edasi: kuupäev ja artefakt on kaks
erinevat sündmust.

## 1. SenseNova-Decision-4B Q8 ja Q4 — lubatud fail on kohal, Q4 tuli koos

**Fakt:** SenseTime'i otsustusmudel SenseNova-Decision-4B
(Qwen3.5-4B selgroog, tekst/pilt/video, 256K kontekst, Apache 2.0)
ilmus BF16 kaaludega 23.12; Q8 GGUF lubati 24.12 ja kaart ütles
veel hommikul "kaalud tulemas" (pakid 336–337). Nüüd on ametlikes
repodes kolm ehitust: BF16, GGUF Q8_0 ja GGUF Q4_K_M. Q4 pidi
kaardi järgi tulema "varsti" pärast Q8-t, aga jõudis samal päeval
— lubadusest üks samm ees, mitte taga.

| Ehitus | Põhifail | Nägemisprojektor | Kokku kettal | Staatus 24.12 |
|---|---|---|---|---|
| BF16 safetensors | 9,094 GB | sees | 9,094 GB | väljas 23.12 |
| GGUF Q8_0 | 4,502 GB | 0,672 GB | 5,174 GB | väljas 24.12 |
| GGUF Q4_K_M | 2,763 GB | 0,672 GB | 3,435 GB | väljas 24.12 |

Arvutused: Q8 kogumaht on 5,174 / 9,094 = **56,9 protsenti**
BF16-st, Q4 on 3,435 / 9,094 = **37,8 protsenti**. Projektor ei
kvantiseerita koos põhifailiga: tema osa kasvab Q8 juures
0,672 / 5,174 = **13,0 protsendini** ja Q4 juures
0,672 / 3,435 = **19,6 protsendini** allalaadimisest. Ametlik CLI
laeb mõlemad failid käivitamisel ka puhta teksti näite puhul,
nii et tekstikasutaja maksab nägemisosa mälu ikka kinni.
Kaardi "veidi üle 6 GB VRAM-i, RTX 3060 8GB" on endiselt
ootus, mitte mõõtmine: ükski sõltumatu allikas ei ole 24.12
seisuga Q8 ega Q4 ehitust 8 GB kaardil jooksutanud, ja tippmälu
sõltub konteksti pikkusest, pildi eraldusvõimest ja kaadrite
arvust.

**Fakt (tootja mõõtmised, korduseta):** Decision Index 0.4.1
Vision Public 79,02 (11 benchmarki, tootja sõnul 4B klassi
esimene) ja Text Public 75,80; mediaanviivitus 41 ms teksti ja
125 ms visuaali peal nimetamata ühe kaardi GPU-l. Mudel ei
genereeri teksti: üks läbimine annab tõenäosused 1–255
kandidaadi peale, jah/ei ja 1–10 skoori, pildi piirdekasti ja
video ajatemplid. SuperTuxKarti demo on kiirendatud kordus,
mitte reaalaja tõend.

**Teooria:** otsustusmudeli väärtus ei ole faili suurus, vaid
see, et väljund ei saa olla vigane JSON — kandidaatide nimekiri
on sisend, mitte mudeli väljamõeldis. See on sama joon mis
pakis 36 (Jev/Clef) ja pakis 333 (Baseteni prefill-otsus):
otsus ilma decode'ita. Eesti nurk: eesti keel on kaardil
nimetamata ja eesti otsuse kalibreerimine mõõtmata; Q4 fail
3,435 GB teeb kohaliku eesti katse odavaks, aga kalibreerimise
küsimus (pakk 174: ECE vahemik 0,6–17,1 protsenti) jääb
lahtiseks ka siin.

## 2. Grok 3,6T — treeningu alguskuupäev on täna, artefakti ei ole

**Fakt:** Musk ütles 17.–18.12 postitustes ja kordas 22.12:
Grok 4.8 on 1,7T mudel RL etapis ja peaks ilmuma sel nädalal,
1,8T looped mudel lõpetab eeltreeningu sel nädalal ja ilmub
Grok 4.9-na umbes kolme–nelja nädala pärast, 3,6T looped mudel
alustab treeningut 24.12 kahekordse kontekstiga. 3,6T ei lähe
serveerimisse — Musk'i enda sõnul liiga suur tõhusaks
serveerimiseks — vaid saab õpetajaks ja RL hindajaks väiksematele
mudelitele (pakk 319). 24.12 hommiku seisuga ei ole xAI
avaldanud ühtegi mudelikaarti, benchmarki, hinda ega API
dokumentatsiooni ühegi kolme kohta; kogu ajakava allikas on
Musk'i X postitused teiste vahendusel.

| Mudel | Parameetrid | Roll | Lubatud aeg | Tõend 24.12 |
|---|---|---|---|---|
| Grok 4.8 | 1,7T | serveeritav lipulaev | sel nädalal | RL väide, kaarti ei ole |
| Grok 4.9 | 1,8T looped | serveeritav | 3–4 nädalat | eeltreening lõppemas, väide |
| nimetu | 3,6T looped | õpetaja + RL hindaja | treening algab 24.12 | kuupäev kalendris |

Arvutused: 3,6T on täpselt **2,0x** 1,8T õpetatavast mudelist
ja 3,6 / 1,7 = **2,12x** Grok 4.8-st. Nimi Grok 4.8 liikus
septembri 2,5T kandidaadilt detsembri 1,7T peale, arvutusena
**-32 protsenti** parameetreid sama nime all (pakk 319) — nimi
ei ole mudeli identiteet, sama õppetund mis pakis 33.
"Looped" on mõlema 1,8T ja 3,6T juures silt ilma definitsioonita:
ei ole teada, mitu korda kihtide blokk kordub ega kas tegemist
on sama mehhanismiga mis GLM-5.4 Loop Transformeril (78
salvestatud kihti, 106 arvutuskihti, pakk 331).

**Tõenäoline:** õpetajamudel on oma klass ja atlas on seda
varem kaardistanud (pakk 97: AlexaTM, Nova Premier, DeepSeek
üle 40 õpetaja). Uus on suhe: õpetaja on kaks korda suurem kui
kõige suurem serveeritav mudel samas laboris ja labor ütleb
selle avalikult välja. **Teooria:** kui 3,6T kunagi ei serveerita,
ei saa tema kvaliteeti kunagi otse mõõta — nähtav on ainult
õpilaste paranemine, ja selle põhjuse omistamine õpetajale
versus andmetele versus RL-le jääb labori väiteks. Eesti keel
on kõigi kolme juures nimetamata; Grok 4.7 dokumentatsioonis
uusim mudel oli 23.12 ikka 4.7 hinnaga 2/6 USD.

## 3. ServiceNow AI Platform nullpäev — agentide platvormi sandbox katki

**Fakt:** ServiceNow avaldas 17.12 CVE-2026-138442: AI Platformi
(endine Now Platform) script-sandboxi põgenemine, CVSS 9,3,
CWE-470 unsafe reflection. Autentimata ründaja saab sandboxi
piirangutest mööda ja käivitada suvalist koodi instantsil.
ServiceNow tuvastas piiratud ärakasutamise enne parandust,
uuendas ise hostitud instantsid ja andis paranduse partneritele
ning self-hosted klientidele (advisory KB3241765, perekonnad
Yokohama, Zurich, Australia, Brazil). CISA lisas vea 22.12 KEV
kataloogi: USA föderaalagentuuridel on tähtaeg 25.12 — kolm
päeva lisamisest — koos kohustusliku forensilise triaažiga, kas
sissemurre eelnes parandusele. Ransomware kasutamine on
märge "teadmata". Samas advisorys olid CVE-2026-129922 (XSS,
kõrge) ja CVE-2026-133518 (juurdepääsu kontroll, keskmine),
mille ärakasutamist ei teata.

Arvutused: platvorm majutab tootja sõnul üle 100 000 ettevõtte
AI äpi ja on kasutusel 85 protsendil Fortune 500 firmadest,
arvutusena **425 firmat** viiesajast. See on teine sama klassi
viga viie kuu jooksul: juulis 2026 kasutati ära CVE-2026-6875,
samuti pre-auth sandboxi põgenemine samas platvormis. Kaks
sündmust ei ole veel sari, aga klass kordub: sandbox, mis peab
hoidma skripti (nüüd ka agendi genereeritud koodi) piirides,
on platvormi nõrk koht.

**Teooria:** see on atlase varjatud mudelite kihi (pakid 22, 70,
76) turvapeegel. Kui mudel kirjutab koodi, mida platvorm
käivitab, ei ole sandbox enam arendaja mugavus, vaid mudeli
väljundi ja ettevõtte süsteemide vaheline piir. Autentimata
põgenemine tähendab, et piiri ei ründa isegi mudel, vaid
välisvõrk otse. Eesti nurk: millised Eesti asutused või firmad
ServiceNow AI Platformi self-hosted kujul jooksutavad ja kas
parandus on peal, ei ole avalikust allikast teada — hostitud
instantsid uuendas tootja ise, risk on self-hosted poolel.

## Kokkuvõte loendusega

Loendusmeetod: kolm rida, igaüks üks kuupäevaga seotud sündmus
24.12 seisuga. Failiga tõendatud 1/3 (SenseNova Q8+Q4, Q4
lubatust varem), lubadus ilma artefaktita 1/3 (Grok 3,6T
treeningu algus), tähtaeg koos kohustusega 1/3 (ServiceNow
parandus 25.12). Uut keelemudelit 0/3, kaalud avalikud 1/3,
sõltumatu mõõtmine 0/3, eesti keel nimetatud 0/3. Järjekorda
1102–1104.

Allikad:
- https://digintoai.com/en/articles/sensenova-decision-4b-game-npc-testing-gguf-q8-q4-481891379602
- https://huggingface.co/sensenova/SenseNova-Decision-4B-GGUF-Q8
- https://aiintelreport.com/frontier-models/sensenova-decision-4b-releases-apache-weights-for-structured-prediction
- https://aitoolsrecap.com/Blog/musk-grok-roadmap-36t-training-christmas-eve
- https://news.nakoda.ai/article/musk-grok-1-8t-looped-model-training-3-6t-teacher
- https://www.bleepingcomputer.com/news/security/servicenow-warns-of-ai-platform-zero-day-exploited-in-attacks/
- https://www.infosecurity-magazine.com/news/cisa-christmas-deadline-servicenow/
- https://tsnmedia.org/servicenow-ai-platform-kev/
