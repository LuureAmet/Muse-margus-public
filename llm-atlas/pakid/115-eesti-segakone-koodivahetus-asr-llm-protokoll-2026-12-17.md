# 115 — Eesti segakõne test: vene-eesti ja inglise-eesti koodivahetus ASR-is ja LLM-is

Kuupäev: 2026-12-17 10:12 EET. Järjekorra teema 95 (pakist 31, araabia
murdetesti eeskujul). Seotud: pakk 63 (eesti kõneprotokoll), pakk 31
(murre vs kirjakeel, Saaras koodisega režiim), pakk 19 (kõnemudelid).

## 1. Lühivastus

**Fakt:** Eesti segakõne on keeleteaduses dokumenteeritud alates 2000. aastatest
(vene-eesti koodivahetuse korpus Tallinna Ülikoolis, üle 200 000 sõna), aga
avalikku ASR/LLM mõõtmist selle peal ei leitud. TalTech nimetas 2018–2022
projektis kõrge koodivahetusega kõne üheks veapõhjuseks, kuid avaldatud
mudelikaartidel segakõne numbrit ei ole.

**Teooria:** Segakõne on eesti mudelite nõrk koht mitte akustika, vaid kolme
lukustuse pärast: keele tuvastus valib ühe keele kogu lõigule, sõnavara/
tokeniser eeldab üht kirjaviisi ja LLM "parandab" segakõne üheks keeleks.
Mõõta tuleb seepärast kolmes kihis: transkriptsioon, vahetuspunkti säilimine
ja vastuse keel.

**Fakt (uudised):** 16.–17.12.2026 ilmusid Gemini Live 1 (70+ keelt) ja
Gemini Live Duplex 1 (full-duplex, peamiselt inglise keel, EEA väljas
teiste allikate järgi) ning Perplexity Hydra 1 Flash (321B MoE, MIT kaalud,
GLM-5.3-Flash baas). Ükski neist ei avaldanud eesti segakõne numbrit.
Hydra ja Titanium/Live on juba järjekorras teemadena 364–366, uut teemat
neist ei lisandu; segakõne protokoll lisab Live 1 eesti katse teemana 397.

## 2. Mida segakõne Eestis tegelikult on

Kolm eri nähtust, mida üks WER number kokku segab:

| Nähtus | Näide (tüüp, mitte tsitaat) | Kes räägib | Mida mudel peab tegema |
|---|---|---|---|
| Sisestus (insertion) | eesti lauses üks inglise/vene sõna või termin | peaaegu kõik | sõna alles jätta, mitte tõlkida ega eesti sõnaks moonutada |
| Vaheldus (alternation) | lause pool eesti, pool vene/inglise keeles | kakskeelsed pered, Ida-Virumaa, noored | keelt vahetada keset lauset, kirjaviis vahetada koos keelega |
| Morfoloogiline sulandumine | eesti tüvi vene lõpuga või vene tüvi eesti käändes | vene emakeelega kõnelejad | vorm säilitada sõna-sõnalt (verbatim), mitte "õigeks" parandada |

**Fakt:** Zabrodskaja vene-eesti koodivahetuse korpus (Tallinna Ülikool,
grant 6151) kogus andmeid 2000–2006 Kohtla-Järvel ja mujal; korpus üle
200 000 sõna. Eestivene variandis on tüüpiline muster vene maatriks +
eesti nimisõnad nimetavas käändes, diskursusemarkerid ja numbrid eesti
keeles. Argus ja Verschik leidsid perekonnauuringus: ema lapsele suunatud
voorudest 7% vene keeles ja 8% sisaldas koodivahetust ühe vooru sees,
kuigi perekonna reegel oli üks vanem–üks keel.

**Fakt:** EFAC (Estonian Foreign Accent Corpus, TalTech) on teine asi:
31 835 lausungit, vene emakeelega kõnelejaid 50 (8237 lausungit), inglise
emakeelega 5 (899 lausungit), iga kõneleja umbes 25 minutit, 143 ühikut.
See mõõdab aktsenti, mitte vahetust: laused on eesti keeles ette loetud.
Litsents MS NC-NoReD-ND, gated.

**Tõenäoline:** Inglise-eesti segakõne kasvab noorte ja tehnoloogiakeele
kaudu kiiremini kui vene-eesti oma, aga avalikku korpust selle kohta ei
leitud; see on mõõtmise auk, mitte tõestus puudumisest. Otsing: "Estonian
English code-switching corpus", "eesti inglise segakeel korpus" 2026-12-17,
tulemus ainult laste keeleomandamise tööd.

## 3. Miks praegused mudelid segakõnel kukuvad

**Fakt:** Whisperi arhitektuur valib keele ühe tokeniga lõigu alguses.
Ühine keeletuvastuse + transkriptsiooni fine-tune parandas koodivahetuse
WER-i 14–36 protsendipunkti võrra ja keeletuvastuse täpsus üle 99%
(Hillah jt, CUI 2024). Järeldus: suur osa veast on keelelukk, mitte kõrv.

**Fakt:** Tamili-inglise segakõnel Whisper zero-shot WER 32,4%, LoRA
fine-tune 25,9% (kõnelejatest eraldatud test). Benini mitmekeelsel
spontaankõnel (17 tundi, 19 salvestust) Whisper large-v3 WER 86–87%,
MMS 80–81% ka pärast fine-tune'i. Uus-Meremaa hiina suulises ajaloos
(12 h 42 min) parim Whisper WER 12,10 varjas mitte-inglise osa vead:
mudel võitis inglise osal ja moonutas ülejäänut.

**Fakt:** TalTech Kiirkirjutaja eesti keele detektor eksis mõlemat pidi:
eesti sportreporteri inglise küsimused loeti eesti keeleks ja vene
aktsendiga eesti kõne mitte-eesti keeleks. EFAC aitas detektorit
parandada. See on segakõne probleemi tootmisversioon ERR subtiitrites.

**Fakt:** tinyasr jagab keeled failidesse: hu-fi-et (42,2 MB, eesti
FLEURS WER 9,7 / CER 2,3 tootja tabelis) ja en-ru-uk (38,3 MB) on eri
failid. Üks fail ei kata eesti+vene+inglise segakõnet korraga.
**Teooria:** Faili kaupa keelevalik on keelelukk riistvara tasemel:
kasutaja peab keele enne kõnet ära arvama, segakõne korral on iga valik
osaliselt vale.

**Fakt:** SEA Code-Switching andmestik (HF) näitab mõõtmise vormi:
101 975 klippi, 473,74 tundi, iga klipp vähemalt ühe sama kõneleja
vahetusega, vahetuse tasemed tag/insertion/phrase/alternation ja
vahetuspunktid ajaga. Eesti keelepaare seal ei ole (zh/th/en/hi/vi).

## 4. Kandidaadid ühes tabelis

| Mudel | Firma/riik | Aasta | Parameetrid | Juurdepääs | Segakõne omadus |
|---|---|---|---|---|---|
| streaming-zipformer-large.et-en | TalTech, Eesti | 2025–2026 | avaldamata kaardil | avatud HF | nimi ütleb et+en koos; ru sees ei ole |
| whisper-large-v3-turbo-et-verbatim-2604 | TalTech, Eesti | 2026 | 0,8B | avatud HF | verbatim režiim säilitab vormi; keelelukk Whisperist |
| Voxtral-Mini-4B-Realtime-estonian-2609 | TalTech/Mistral | 2026 | 4B | avatud HF | voogedastus; segakõne number puudub |
| Parakeet v3 | NVIDIA, USA | 2025 | 0,6B klass | avatud | et sees pakist 63; vahetust ei mõõdetud |
| tinyasr hu-fi-et / en-ru-uk | LifeAi-dev | 2026-12-11 | 42,2 / 38,3 MB fail | GPL-3.0 | keeled faili kaupa, segakõne kahe faili vahel |
| Gemini Live 1 | Google, USA | 2026-12-16 | avaldamata | API/äpp, 70+ keelt | keelevahetus vestluses väidetav; et number puudub |
| Gemini Live Duplex 1 | Google, USA | 2026-12-16 | avaldamata | API, peamiselt en | full-duplex, aga inglise-keskne; EEA seis kontrollida |
| EstLLM-8B / EuroLLM-9B (LLM kiht) | TartuNLP / Euroopa | 2025 | 8–9B | avatud | vastuse keele ja segakõne mõistmise katse |

## 5. Protokoll: üks test, kolm kihti

### 5.1 Materjal

Neli plokki, igaüks kaks keelepaari (et-ru, et-en) ja kaks suunda
(maatriks eesti / maatriks teine keel):

- **A. Sisestus:** 200 lausungit paari kohta, üks võõrsõna/termin keset
  lauset (ametinimetused, tehnikaterminid, kohanimed).
- **B. Vaheldus:** 200 lausungit, vahetus keset lauset ja lause piiril.
- **C. Sulandumine:** 100 lausungit, eesti tüvi vene lõpuga ja vastupidi;
  inglise tüvi eesti käändes (nt "meetingus", "deadline'iga" tüüpi vormid
  kirjutatakse nii, nagu kõneleja ütles).
- **D. Kontroll:** 200 ühtkeelset lausungit samadelt kõnelejatelt, et
  segakõne hind oleks vahe, mitte absoluutarv.

Kokku arvutusena: (200+200+100) x 2 paari + 200 kontrolli = 1200 lausungit,
keskmiselt 12 sõna = umbes 14 400 sõna, umbes 2 tundi kõnet. Kõnelejad:
vähemalt 20 (10 vene-eesti, 10 inglise-eesti), kõneleja testist eraldatud
arenduse poolel. Allikas: uued salvestused nõusolekuga või EFAC +
Zabrodskaja korpuse heli, kui juurdepääs saadakse; sünteetiline segakõne
(TTS kahe häälega) ainult eeltestiks, sest TTS ei tee sulandumist.

Valimiarvutus: sisestatud sõna säilimise osakaal p=0,2 juures pluss/miinus
5 protsendipunkti vajab 246 sisestust (1,96 ruudus x 0,2 x 0,8 / 0,05
ruudus); 200 lausungit ühe sisestusega annab umbes pluss/miinus 5,5
punkti. Pluss/miinus 3 punkti vajaks 683 sisestust. Seega 200 on
sõel, 700 on otsus.

### 5.2 Mõõdikud, WER ei piisa

1. **WER ja CER** kogu lausungil ja eraldi maatriksi/ sisestatud osa peal.
   Inglise osa võit ei tohi vene/eesti osa kaotust varjata (Uus-Meremaa
   õppetund).
2. **Sisestatud sõna säilimine:** mitu protsenti võõrsõnadest jäi alles
   õiges keeles ja kirjaviisis (kirillitsa vene sõnal säilib või
   translitereeritakse — mõlemad loetakse eraldi, mitte üheks veaks).
3. **Vahetuspunkti täpsus:** kas mudel vahetas kirjaviisi/keelt õiges
   kohas, pluss/miinus üks sõna.
4. **Normaliseerimise maks:** verbatim versus "parandatud" väljund:
   mitu protsenti sulandunud vormidest mudel vaikides õigeks kirjutas.
   Subtiitritele on parandus hea, protokollile halb; mõlemad arvud välja.
5. **Keelelukk:** sama heli kolmes režiimis — keel ette antud (et),
   keel ette antud (ru/en), automaatne tuvastus. Vahe näitab luku hinda.
6. **LLM kiht:** transkriptsioon läheb LLM-ile küsimusega segakõnes;
   mõõta vastuse keelt (kas vastab maatrikskeeles), sisestatud termini
   mõistmist ja seda, kas mudel "tõlgib" kasutaja segakõne üheks keeleks
   ilma palumata.
7. **Hallutsinatsioon:** väljamõeldud sõnad vahetuspunkti ümber,
   vale sõna minuti kohta nagu pakis 63.

### 5.3 Oodatud tulemus, enne mõõtmist kirja

**Teooria:** (1) et-en sisestus säilib paremini kui et-ru, sest inglise
terminid on treeningus sees ja ladina kirjaviis ühine; vene sisestus
translitereeritakse või tõlgitakse. (2) TalTech et-en zipformer võidab
et-en plokis, kaotab et-ru plokis kõigile mitmekeelsetele. (3) Keele
ette andmine aitab maatriksit ja kahjustab sisestust; automaatne
tuvastus valib enamuse keele ja ohverdab vähemuse. (4) LLM vastab
inglise sisestusega eesti küsimusele eesti keeles, vene sisestusega
sagedamini vene keeles või segatult. Iga ennustus on ümberlükatav ühe
jooksuga; vale ennustus on sama väärtuslik kui õige.

## 6. Miks see loeb väljaspool keeleteadust

**Fakt:** ERR subtiitrid, tekstiks.ee, Bürokratt ja häälassistendid
kohtavad segakõnet iga päev: venekeelne elanik eesti ametinimetustega,
eestlane inglise terminitega. Mudel, mis segakõne üheks keeleks
parandab, kaotab just selle osa, mille pärast kõneleja keelt vahetas —
termini, nime või täpse sõna.

**Teooria:** Segakõne test on väikese keele ausaim test: ühtkeelne
FLEURS/CV mõõdab õpikut, segakõne mõõdab elu. Araabia murdetest
(pakk 31) ja Saaras koodisega režiim näitasid sama: mudel, mis murret
ei kuule, ei kuule ka kõnelejat. Eesti eelis on, et korpus ja EFAC on
olemas; puudu on ainult mõõtmine.

## 7. Järjekorda lisatud

- 396. Segakõne protokolli jooks pakist 115: 1200 lausungit, 8 kandidaati,
  kolm keeleluku režiimi, sisestuse säilimine ja normaliseerimise maks;
  vajab kõnelejaid või EFAC/Zabrodskaja heli juurdepääsu.
- 397. Gemini Live 1 eesti ja segakõne katse: kas 70+ keele sees on eesti
  tegelikult, keelevahetus keset lauset, EEA juurdepääs; Duplex 1
  inglise-keskus kontrollina.
- 398. Hydra 1 Flash litsentsiahel: MIT kaalud GLM-5.3-Flash baasil,
  rank-32 LoRA puhas RL, benchmarki vastusefailide otsimise audit;
  kas MIT silt ja baasi tingimused käivad koos (pakist 73 meetod).

## Allikad

- TalTech keeletehnoloogia labor, projektid ja koodivahetus veapõhjusena:
  https://taltech.ee/en/laboratory-language-technology
- TalTech ERR subtiitrid ja keeledetektori vead:
  https://taltech.ee/en/news/taltech-researchers-help-deliver-topical-information-people-hearing-loss
- EFAC korpus HF-il: https://huggingface.co/datasets/TalTechNLP/EFAC
- Zabrodskaja vene-eesti koodivahetus: https://ltsj.online/2007-01-1-zabrodskaja/
  ja https://www.academia.edu/51675198/Codeswitching_and_Contact_Induced_Language_Change_in_Estonias
- Argus/Verschik perekonnauuring (teesid):
  https://www.rakenduslingvistika.ee/wp-content/uploads/2022/06/Teesid-2022.pdf
- Hillah jt ühine LID+ASR fine-tune, WER -14 kuni -36 punkti:
  https://orbilu.uni.lu/bitstream/10993/61597/1/Joint_Fine_tuning_of_Language_Detection_and_ASR_for_Code_Switching_Speech.pdf
- Benini mitmekeelne ASR, Whisper WER 86–87%:
  https://www.frontiersin.org/journals/language-sciences/articles/10.3389/flang.2026.1939133/full
- Tamili-inglise LoRA, WER 32,4 pealt 25,9 peale:
  https://link.springer.com/content/pdf/10.1186/s13636-026-00477-y_reference.pdf
- tinyasr failid ja eesti WER: https://huggingface.co/LifeAi-dev/tinyasr
- SEA Code-Switching andmestiku vorm: https://huggingface.co/datasets/gijs/sea_speech
- TalTech mudelid HF-il: https://huggingface.co/TalTechNLP
- Hydra 1 Flash kaalud ja MIT: https://huggingface.co/perplexity-ai/hydra-1-flash
- Gemini Live Duplex 1 inglise-keskus ja EEA:
  https://maccus.fr/en/gemini-live-duplex-1/
- Uudiste ülevaade 2026-12-17: https://aitopnews.wiki/daily/2026-12-17
