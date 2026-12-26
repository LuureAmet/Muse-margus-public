# Pakk 69 — Eesti koodiülesannete komplekt: disain 50 ülesandega, hind lahenduse kohta

Valmis 2026-12-15 23:42 EET run. Järjekorra teema 48 (pakist 20).
Uudiste kontroll: 15.12 õhtuse trackeri viimased release'id (Sage-Decision-1.5,
Fugu Max v2, PixVerse V7, Nemotron 3.5 Decision, Dubbing v2.5) on atlases
juba kaardistatud või järjekorras; uut kohe kaarti väärivat mudelit viimase
45 minuti uudistest ei tulnud, seega võeti järjekorra ülemine teema.

## Lühidalt

**Fakt:** Eesti keele kohta on mõõdupuu olemas (EstLLM 8 testi, Belebele-et,
IFEval-et), aga eesti *koodi* kohta mõõdupuud ei ole. EstLLM-8B jätkuv
eeltreening sisaldas Python-Edu 3,3 miljardit tokenit umbes 35 miljardist
ehk 9,4 protsenti, aga hindamiskomplektis koodiülesannet ei ole
(allikas 4). Kood on treeningus sees, mõõtmises väljas.

**Fakt:** Kaks mõõtmist näitavad, kus eesti auk tegelikult on. Tõlgitud
SWE-bench üheteistkümnes keeles andis keskmiselt ainult 1,3 protsendipunkti
inglisest madalama tulemuse (Hofman jt 2025, viidatud allikas 2).
Terminal-Bench-LILT seevastu ehitas 300 ülesannet kümnes keeles, kus
probleem on keele enda andmetes (kodeering, normaliseerimine, sorteerimine,
kultuurilised kokkulepped), ja tugevaim mudel lahendas 63,1 protsenti;
käskluse inglise keelde tõlkimine liigutas tulemust kõige rohkem 7
protsendipunkti (allikas 1, 2). Järeldus disainile: **käskluse keel ei ole
pudelikael, andmed on.**

**Teooria:** Eesti komplekt ei tohi olla HumanEval eesti keelde tõlgitud.
See mõõdaks tõlke lugemist, mis on juba peaaegu lahendatud. Väärtus on
ülesannetes, kus õige vastus sõltub eesti andmete omadustest: tähestiku
järjekord õ ä ö ü-ga, koma kümnendkohana, isikukoodi kontrollsumma,
EE IBAN, kuupäeva vorm, mitmuse ja osastava käände valik arvu järel,
NFC/NFD normaliseerimine, semikooloniga CSV.

## 1. Mida teised on mõõtnud (meetodiga)

| Komplekt | Ülesandeid | Keel (inimkeel) | Mida mõõdab | Tulemus |
|---|---|---|---|---|
| MultiPL-E | HumanEval 164 + MBPP, 18 programmeerimiskeelt | inglise käsklus | sama ülesanne eri programmeerimiskeeles | pass@k, konteineris testid |
| X-HumanEval-X | HumanEval tõlgituna | hiina vs inglise käsklus | käskluse keele kallutatus | hiina käsklus vähemalt -13 protsendipunkti pass@1, 9 mudelit |
| Multilingual prompts (2026) | 460 (230 Python + 230 Java) | hiina, hindi, hispaania, itaalia, inglise | õigsus + koodi kvaliteet | inglise ei võida alati; mõju sõltub mudelist ja programmeerimiskeelest |
| SWE-bench tõlgituna (Hofman 2025) | SWE-bench 11 keeles | 11 keelt | agendi parandus tõlgitud issue peal | keskmiselt -1,3 protsendipunkti inglise vastu |
| Terminal-Bench-LILT (2026) | 300, 30 keele kohta, 10 keelt | emakeelne käsklus + inglise kontroll | keele andmete töötlemine terminalis | tipp 63,1%, inglise käsklus liigutab kuni 7 punkti |
| CodeMixBench | BigCodeBench segakeelega | hindi-inglise, hispaania-inglise, hiina pinyin-inglise | segakeele taluvus | pass@1 langeb, väikestel mudelitel rohkem |

Allikad: 1, 2, 5, 6, 7, 8. Arvud on iga komplekti oma meetodiga, omavahel
ei liitu. Eesti keel ei ole üheski neist sees — **Fakt** loetletud
keeltenimekirjade järgi.

**Tõenäoline:** vanem -13 punkti hiina käskluse pealt ja uuem -1,3 punkti
tõlgitud SWE-benchil ei ole vastuolu, vaid ajatelg: käskluse mõistmine
paranes mudelitega, andmete töötlemine ei paranenud samas tempos, sest
seda ei mõõdeta ega treenita eraldi.

## 2. Komplekti disain: 50 ülesannet, viis plokki

Põhimõte: iga ülesanne on deterministlikult kontrollitav (testid või
faili täpne võrdlus), ilma inimkohtunikuta. Iga ploki juures on sama
ülesanne inglise käsklusega kontrollina, et eristada käskluse keelt
andmete keelest — LILT-i ablatsiooni järgi.

### Plokk A — tõlgitud üldülesanne, eesti käsklus (10)

Kümme värsket funktsiooniülesannet (mitte HumanEvali koopiad, saastumise
tõttu), käsklus eesti keeles, kood Pythonis. Mõõdab ainult käskluse
mõistmist. Oodatav vahe inglise kontrolliga väike; kui vahe on suur, on
see ise leid.

### Plokk B — eesti andmed (10)

1. Isikukoodi kontrollsumma ja sünnikuupäeva lugemine (sünteetilised koodid).
2. EE IBAN-i kontroll mod-97 ja vormindamine neljakaupa.
3. Eesti tähestiku järjekorras sorteerimine (õ ä ö ü lõpus, mitte a/o/u variandid).
4. Kümnendkoma ja tuhandete eraldaja: "1 234,56" lugemine ja kirjutamine.
5. Kuupäev "15.12.2026" ja "15. detsember 2026" mõlemas suunas, koos käändes kuunimega.
6. Arvu järel õige vorm: 1 fail, 2 faili, 5 faili, 11 faili, 21 faili (osastav).
7. Telefoninumber +372 normaliseerimine eri kirjaviisidest.
8. Postiindeksi ja aadressi lahtivõtmine (tänav, maja, korter, linn).
9. Raha ümardamine ja käibemaksu lahtiarvutus sendi täpsusega, koma vormis väljund.
10. Nime käänamine lihtsatel juhtudel (Tartu → Tartusse/Tartus, Pärnu → Pärnusse).

### Plokk C — kodeering ja lokaat (10)

1. NFC vs NFD: õ ühe märgina vs o + tilde, võrdlus ja parandus.
2. Windows-1257 / ISO-8859-15 faili lugemine UTF-8-ks, õ ä ö ü š ž säilimisega.
3. Semikooloniga CSV koma-kümnendkohaga, jutumärkide sees semikoolon.
4. Mojibake parandus: "Ãµ" tagasi õ-ks, kahekordne kodeering.
5. Failinimede normaliseerimine: ä → a või ae kokkuleppe järgi, kokkupõrgete lahendus.
6. Sorteerimine et_EE lokaadiga vs koodipunkti järjekorraga, vahe näitamine.
7. Suurtähtedeks muutmine eesti tähtedega, sh š ž.
8. Teksti otsing ilma diakriitikuteta: "ohtu" leiab "õhtu", aga mitte vale sõna.
9. Reavahetus ja BOM: CRLF + BOM faili puhastamine.
10. JSON eesti tekstiga: ensure_ascii valik ja tagasilugemise võrdsus.

### Plokk D — repo parandus eesti issue peal (10)

Sünteetilised väikesed repod (mitte avalikud GitHubi issue'd, saastumise
tõttu), issue eesti keeles, parandus peab läbima peidetud testid.
Näited: sorteerimine vale järjekorraga, kuupäeva parsimine USA vormis,
kümnendkoma lõikamine, isikukoodi valideerimise servajuhtum, CSV
eraldaja. Mõõdab agendi tööd, mitte ainult funktsiooni kirjutamist.

### Plokk E — terminali ülesanne (10)

LILT-i stiilis: failid ette antud, tulemus on fail või väljund, kontroll
deterministlik. Näited: logifailidest eesti nimede loendus normaliseerimisega,
duplikaatide leidmine NFC/NFD erinevusega, aruande koostamine koma-vormis
arvudega, vigase kodeeringuga failide parandus kataloogis.

## 3. Valimi suurus: 50 on piloot, mitte edetabel

**Fakt (arvutus, Wilsoni 95% vahemik, binaarne lahendus):**

| Ülesandeid | Lahendus 50% juures vahemik | Pool-laius | Lahendus 80% juures pool-laius |
|---|---|---|---|
| 20 | 29,9–70,1% | 20,1 punkti | 16,8 punkti |
| 30 | 33,2–66,8% | 16,8 punkti | 13,9 punkti |
| 50 | 36,6–63,4% | 13,4 punkti | 10,9 punkti |
| 100 | 40,4–59,6% | 9,6 punkti | 7,8 punkti |
| 200 | 43,1–56,9% | 6,9 punkti | 5,5 punkti |

50 ülesandega ei saa eristada mudeleid, mis erinevad vähem kui umbes
15–20 punkti, kui võrrelda sõltumatult. Paarisvõrdlus samadel ülesannetel
(McNemar, ainult erinevad tulemused loevad) on tugevam, aga ikkagi
piloodi täpsus.

**Teooria / disainiotsus:** 50 käsitsi kirjutatud ülesannet on mall, iga
mall genereerib parameetritega 4 varianti (teised nimed, arvud, kuupäevad),
kokku 200 jooksu. Variandid ei ole sõltumatud, seega raporteeritakse
mõlemad: malli tase (50) ja jooksu tase (200) eraldi, mitte üks arv.
Kolm katset ülesande kohta temperatuuriga, pass@1 keskmine ja pass@3
eraldi — üks katse mõõdab õnne, kolm mõõdab mudelit.

## 4. Hind lahenduse kohta

Valem iga mudeli kohta, kõik väljad raportisse:

- hind katse kohta = sisendtokenid x sisendhind + väljundtokenid x väljundhind
  (mõtlemistokenid väljundi sees, vahemälu osakaal eraldi real, paki 67 õppetund)
- hind lahendatud ülesande kohta = kogukulu / lahendatud ülesannete arv
- koos: aeg katse kohta, tokenid katse kohta, ebaõnnestumise liik

**Näide arvutusena (Teooria, hinnad on stsenaariumid, mitte ühegi mudeli
tegelik hinnakiri):** 50 ülesannet, üks katse.

| Stsenaarium | Sisend/väljund tokenit katse kohta | Hind 1M kohta (sisend/väljund) | Katse hind | 50 katset | Lahendatud hind 60% juures |
|---|---|---|---|---|---|
| Odav avatud API | 2000 / 3000 | 0,20 / 0,80 USD | 0,0028 USD | 0,14 USD | 0,0047 USD |
| Keskmine | 2000 / 6000 | 1 / 5 USD | 0,032 USD | 1,60 USD | 0,053 USD |
| Lipulaev | 2000 / 10 000 | 3 / 15 USD | 0,156 USD | 7,80 USD | 0,26 USD |

**Fakt arvutusest:** kogu komplekti üks jooks maksab ka lipulaeva
stsenaariumis alla 8 dollari; takistus ei ole raha, vaid ülesannete
kirjutamine ja kontrollijate õigsus. Kolm katset ja 200 varianti
korrutavad umbes 12 korda, ikka alla 100 dollari mudeli kohta
lipulaeva stsenaariumis. Kohaliku avatud mudeli hind on GPU aeg ja elekter,
raporteeritakse sekundite ja vatt-tundidena, mitte dollarina ümber
arvutatuna ilma meetodita.

## 5. Kandidaadid: avatud vs kinnised

| Klass | Näited atlasest | Juurdepääs | Mida võrdlus näitab |
|---|---|---|---|
| Eesti kohandus | EstLLM-8B-Instruct | kaalud avalikud | kas eesti CPT aitab eesti andmete plokis B/C |
| Euroopa mitmekeelne | EuroLLM-9B / 1.5-9B | kaalud avalikud (SFT litsents lahtine, pakk 62) | mitmekeelsus ilma eesti kohanduseta |
| Avatud üldmudel | Qwen4-35B-A3B, DeepSeek V4.1-Flash-1214 | kaalud avalikud | skaala vs kohandus |
| Kinnine koodispetsialist | MAI Code 2.1 (API puudub, pakk 67) | ainult Copiloti sees | mõõdetavus ise on tulemus: ilma API-ta komplekti ei jookse |
| Kinnine lipulaev | GPT-6.3 Astra klass | API | lagi, mille vastu avatud mõõdetakse |

**Teooria:** huvitavaim tulemus ei ole koguskoor, vaid plokkide muster.
Kui EstLLM võidab plokid B/C ja kaotab A/D, on kohandus andmete, mitte
koodi asi. Kui lipulaev kaotab ploki C kodeeringuülesanded väikesele
mudelile, on see LILT-i mustri eesti kordus: andmete töötlemine ei järgi
üldist koodiedetabelit.

## 6. Saastumise ja aususe reeglid

- Ülesanded kirjutatakse värskelt, mitte ei tõlgita avalikku komplekti
  (SWE-bench Verified õppetund, pakk 68: kuldplaastrid taastoodetavad).
- Pool komplektist avalik, pool peidetud; peidetud osa vahetatakse
  kord kvartalis, avalik osa jääb võrdluseks.
- Iga ülesande juures kanaarilind-string ja loomise kuupäev.
- Kontrollija versioon raporteeritakse koos skooriga (Terminal-Bench 4.1
  õppetund pakist 68: kontrollija muutus liigutas 162 skoori 11 550 katsest).
- Scaffold üks kõigile: sama agendi kest, sama tööriistade komplekt,
  sama katsete arv; labori enda scaffold eraldi real, mitte segamini.
- Ebaõnnestumise liigid: vale vastus, süntaksiviga, ajapiir, keeldumine,
  vale vorm (koma vs punkt, järjekord), kontrollija viga. Vormivead
  eraldi, sest eesti plokkides on vorm sisu.

## 7. Mida see pakk ei teinud

Komplekti ennast ei ehitatud ega ühtegi mudelit ei jooksutatud; see on
disain. Järgmine samm on 50 ülesande kirjutamine koos testidega ja
pilootjooks kahel mudelil (üks avatud, üks API), et kontrollida
kontrollijate õigsust enne suuremat jooksu. Eesti andmete reeglid
(isikukoodi kontrollsumma algoritm, IBAN, sorteerimisjärjekord) tuleb
enne kirjutamist algallikast üle kontrollida, mitte mälust.

## Allikad

1. Terminal-Bench-LILT paper: https://arxiv.org/abs/2608.28641v1
2. LILT tutvustus ja Hofman jt 2025 viide: https://aurora.lilt.com/blog/terminal-bench-lilt-multilingual-coding-benchmark
3. MultiPL-E: https://arxiv.org/pdf/2208.08227
4. EstLLM-8B kaart, treeningusegu ja hindamine: https://huggingface.co/tartuNLP/llama-estllm-prototype-0825
5. X-HumanEval-X / multilingual bias: https://research.cuhk.edu.hk/en/publications/exploring-multi-lingual-bias-of-large-code-models-in-code-generat/
6. Multilingual prompts, 460 ülesannet: https://arxiv.org/abs/2607.14816
7. CodeMixBench: https://arxiv.org/abs/2505.05063v1
8. Eesti LLM benchmark, 7 andmestikku ilma koodita: https://aclanthology.org/2026.lrec-1.335.pdf
9. Uudiste kontroll 15.12 tracker: https://spacesheep.dev/@osomishka/ai-model-releases-tracker
