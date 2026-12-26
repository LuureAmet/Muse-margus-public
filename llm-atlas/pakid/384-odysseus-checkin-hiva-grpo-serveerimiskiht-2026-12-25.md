# Pakk 384 — Odysseus ajastatud check-in, HiVa-GRPO Verilog, serveerimiskiht 25.12

Kuupäev: 2026-12-25 19:12 EET run. Järjekorra ülemine teema 13:
uued huvitava omadusega mudelid uudistest. Uudiste kontroll:
Ling-3.3-flash (pakk 379), LLM-jp-4.2 (pakk 369), Hy4.1 Flash
(pakid 336, 372), GLM-5.4 kaalud (pakk 317), Neutrino-2
(pakk 334), Agent-Venus (pakid 315, 340) ja Grok 4.8
nimevahetus (pakk 378, ikka ilmumata) on kaetud. Kolm
katmata teemat. Sildid: Fakt / Tõenäoline / Teooria täpselt.
Arvud tegija või autorite mõõtmisel, kui sõltumatut ei ole
nimetatud.

## 1. Odysseus — ajastatud check-in on usalduspiir, mitte funktsioon

| Väljad | Väärtus |
|---|---|
| Mudel | Odysseus, isemajutatud AI tööruum (mitte keelemudel; agendi kest kohaliku või API mudeli ümber) |
| Tegija / riik | Felix Kjellberg (PewDiePie), avatud 31.05.2026; riik nimetamata |
| Aeg | haavatavused leitud 03.06.2026, avalikustatud 16.12.2026, Hacker News 23.12 |
| Tüüp | vestlus, tööriistadega agendid, märkmed, ülesanded, kalender, e-post, ajastatud agendiülesanded |
| Arhitektuur | ajastatud check-in liidab RSS pealkirjad, CalDAV kutsed ja välise MCP väljundi üheks promptiks |
| Parameetrid | ei kohaldu; GitHub 96 541 tähte ja 2141 forki 23.12 seisuga |
| Juurdepääs / litsents | AGPL-3.0; parandus ainult vaheehituses 1.0.4-dev.s1 |
| Äpid / kasutused | isemajutamine oma riistvaral |
| Huvitav omadus | null-kliki kaugkäivitus RSS voo või kalendrikutse teksti kaudu |
| Päritolu | Endor Labs AI SAST skaneering, uurija Peyton Kennedy |
| Staatus | stabiilne 1.0.3 ja main parandamata 23.12 kontrollil |
| Silt | Fakt (nõuanded GHSA-hgm4-3pg8-wf52 ja GHSA-fhqp-jwrr-q4p5) |

**Fakt:** kriitiline nõuanne GHSA-hgm4-3pg8-wf52 (CWE-74,
CWE-77, CVSS vektor avaldamata): check-in failis
src/task_scheduler.py liidab Miniflux RSS pealkirjad, CalDAV
kutsed ja kuni 3000 tähemärki välise MCP serveri väljundit
üheks kasutajasõnumiks ning käivitab agenditsükli kõigi
tööriistadega (shell, Python, failide lugemine ja kirjutamine,
e-posti saatmine, MCP tööriistad), disabled_tools ja
relevant_tools tühjad. Inimene ei vaata pealt ja klõpsu ei ole
vaja. Tingimus: ajastatud ülesanded sees ja check-in loeb
välist sisu; ainult oma märkmeid lugev check-in on madala
riskiga nõuande enda järgi.

**Fakt:** teine nõuanne GHSA-fhqp-jwrr-q4p5 (CWE-79, mõõdukas):
mudeli genereeritud dokumendi pealkiri läheb töötlemata
tabBar.innerHTML sisse, jagatud dokumendi kaudu teise
kasutaja sessiooni. Endor Labs märkis sama päritolu
/api/shell/exec kutsed ja nimetas XSS-ist shelli hüppe
usutavaks ja kontrollimatuks. Sissetulev tekst ja väljuv
tekst on sama vea kaks poolt: kumbagi ei käsitleta andmetena.

**Fakt:** ajajoon on registri jaoks olulisem kui viga ise.
Skaneering leidis mõlemad teed 03.06.2026, kolm päeva pärast
avamist, aga klassifitseeris need enese-süstimiseks ja
enese-XSS-iks, kuni inimuurija nägi väliseid sisendeid.
Avalikustamiseni kulus arvutusena 196 päeva. Parandus
ühendati dev harule 11.12 (PR #7465, block_all_tools=True),
vaheehitus v1.0.4-dev.s1 ilmus 15.12, aga 23.12 kontrollil
olid main, :1.0.3 ja :latest ikka parandamata, arvutusena 12
päeva pärast paranduse ühendamist. Parandus ootab Harness V2
taga. Tärnide ja forkide suhe on arvutusena 45,1 tähte forki
kohta: populaarsus ei ole hoolduse mõõt.

**Tõenäoline:** ajastatud agendiülesanne muudab prompti
süstimise ajakava küsimuseks. Vestluses näeb kasutaja
sisendit; check-in loeb öösel väliseid vooge ilma vaatajata.
Register vajab iga agendikesta kaardi kõrvale välju: millised
välised allikad prompti lähevad, millised tööriistad on
ajastatud režiimis sees ja kas parandus on stabiilses
ehituses või ainult dev harus.

## 2. HiVa-GRPO — ära viska ülesandeid, mida mudel alati läbib või alati kukub

| Väljad | Väärtus |
|---|---|
| Mudel | CodeV-R1 (7B Verilog mudel) HiVa-GRPO treeninguga; meetod rakendatud veel kolmele Verilog mudelile ja ühele üldisele koodimudelile |
| Tegija / riik | Abdollahi, Ashrafi, Kamal, Pedram; riik kokkuvõttes nimetamata |
| Aeg | arXiv 2612.40506, 24.12.2026 |
| Tüüp | RL verifitseeritava tasuga (RLVR), GRPO variant riistvarakoodi genereerimisele |
| Arhitektuur | vihjega spetsifikatsioonid lahendamatutele, raskemad variandid omandatud ülesannetele, mõlemad poliitika peal kalibreeritud |
| Parameetrid | 7B klass; treeningülesandeid ainult 600 |
| Juurdepääs / litsents | paper CC BY 4.0; kaale ega koodi kokkuvõttes nimetatud ei ole |
| Äpid / kasutused | Verilog disain, simulatsiooniga kontrollitud testbench |
| Huvitav omadus | õppesignaal mõlemast äärmusest: alati läbitud ja alati kukutud grupid |
| Päritolu | GRPO, mis õpib ainult erineva tasuga rollout gruppidest |
| Staatus | paper, sõltumatut kordust ei ole |
| Silt | Fakt (autorite mõõtmine) |

**Fakt:** GRPO gradient tuleb ainult gruppidest, kus tasud
erinevad. Kui poliitika läbib iga rollout'i, gruppi ei ole;
kui kukub iga rollout'i, osaline tasu eelistab parimal juhul
veidi paremat vale disaini. Olemasolevad Verilog RL torud
viskavad need ülesanded ära. HiVa-GRPO teeb lahendamatud
ülesanded vihjega lihtsamaks ja omandatud ülesanded raskema
variandiga, millel on oma referentsdisain ja testbench ning
mis võetakse vastu ainult pärast simulatsioonikontrolli.
Meetod lisab ainult treeninggruppe, iga tavalise GRPO uuendus
jääb alles.

**Fakt:** 600 treeningülesandega jõuab CodeV-R1 VerilogEval
v2 peal 71,3 protsendile ja RTLLM v2 peal 71,2 protsendile
pass@1 autorite mõõtmisel, autorite sõnul uus tipp 7B Verilog
mudelite seas. Kolm teist RL või eelistusoptimeerimisega
treenitud Verilog mudelit võidavad 1,9–4,7 punkti ja üldine
koodimudel umbes 10 punkti. Sama arvu rollout'idega treenitud
tavaline GRPO jääb alla, aga kokkuvõte selle arvu ei anna:
vahe suurus on kokkuvõttes mõõtmata. Eesti keel ei kohaldu,
Verilog on riistvarakeel.

**Teooria:** ülesannete äraviskamine on sama viga mis
benchmarki küllastumine, ainult treeningu sees. Kui komplekt
jaguneb alati läbituks ja alati kukutuks, mõõdab treening
ainult keskmist riba ja tipp ei liigu. Register vajab iga RL
kaardi kõrvale välja: mis osa ülesannetest ei anna gradienti
ja mis nendega tehakse. See ühendab paki 152 vaikimise ja
paki 106 kontrollijate klassid treeningupoolega.

## 3. Serveerimiskiht 25.12 — mudel on valmis, mootor otsustab

| Väljad | Väärtus |
|---|---|
| Mudel | neli mootorit: Ollama 0.40.26, OpenAI Agents SDK 0.30.0, llama.cpp, vLLM ja SGLang GLM-5.4/Kimi K3 peal |
| Tegija / riik | Ollama, OpenAI, llama.cpp kogukond, vLLM, SGLang; riigid nimetamata |
| Aeg | aken 24.12 08:00 kuni 25.12 08:00 Pekingi aeg, kokkuvõte 25.12 |
| Tüüp | käituskeskkond ja agendi SDK, mitte uued baasmudelid |
| Arhitektuur | Ollama natiivne agenditugi ja JSON vestluse salvestus; Agents SDK jätkatav reasoning kontrollpunktiga |
| Parameetrid | ei kohaldu; GLM-5.4 INT8 kaalud 705,58 GiB 16 kiirendi peal |
| Juurdepääs / litsents | avatud mootorid; Agents SDK olekuskeem 1.29 vanematele workeritele loetamatu |
| Äpid / kasutused | kohalik serveerimine, agendid, GGUF teisendus |
| Huvitav omadus | looped mudeli GGUF: 28 kihti kaks korda, kaalud jagatud, attention olek eraldi |
| Päritolu | GLM-5.4 kaalud pakist 317, Kimi K3 vLLM parandus |
| Staatus | ühendatud muudatused, osa ainult sünteetilisel kontrollil |
| Silt | Fakt (ühendatud PR-id kokkuvõtte järgi) |

**Fakt:** Ollama 0.40.26 saab natiivse agenditoe ja JSON
vestluse salvestuse/laadimise käsuga run -x ning Responses
voogedastuses teksti ja reasoningi eraldi puhverdamise.
OpenAI Agents SDK 0.30.0 lisab valikulised elavad sisendid,
mida proovitakse uuesti ainult ohutult või järjekorras, ja
beeta jätkatava reasoningi tähtajaga: kontrollpunkt ei taga
lõppvastust. Vanemad workerid ei loe olekuskeemi 1.29.
Vestluse failivorm ja olekuskeem on agendi mälu versioonid,
sama küsimus mis pakis 85, aga mootori sees.

**Fakt:** llama.cpp GLM-5.4 GGUF teisendus ja teksti
inferents kasutavad 28 dekoodrikihti kaks korda, kaalud
jagatud ja attention olek eraldi. Sünteetiline viiekihiline
CPU kontroll leidis maksimaalse suhtelise L2 logit vea
0,00396 ehk arvutusena 0,396 protsenti; täis- ega
multimodaalset mudelit see ei kontrolli. Xe2 Vulkan INT8
tõstab autori Qwen4-35B-A3B Q4_K_M prompti kiiruse 2062
pealt 2609 tokenile sekundis Arc Pro B70 peal, arvutusena
+26,5 protsenti; dekodeerimist ega teisi GPU-sid see ei
tõesta.

**Fakt:** vLLM Kimi K3 FP8 indekseerija võidujooks: ühel
GB300-l hõivatud teise vooga langes valede logitite arv
490/3000 ja 140/1000 pealt nulli mõlemas testis, arvutusena
16,3 ja 14,0 protsenti enne parandust. SGLang dokumentatsioon
kontrollib 705,58 GiB INT8 kaale 16 Zhenwu 810E kiirendi
peal, arvutusena 44,1 GiB kiirendi kohta ehk 45,9 protsenti
96 GiB mahust; läbilase retsept sai GSM8K 1287/1319 ehk
arvutusena 97,6 protsenti, pika konteksti retsept läbis neli
32K–120K kontrolli. Läbilase arvu ei ole.

**Teooria:** kolm teemat on üks küsimus kolmel kihil. Odysseus
näitab, et kest otsustab, mis prompti läheb ja millised
tööriistad öösel sees on. HiVa-GRPO näitab, et treening
otsustab, millised ülesanded gradienti annavad. Mootorid
näitavad, et sama checkpoint annab erineva vastuse sõltuvalt
GGUF teisendusest, KV formaadist ja võidujooksu parandusest.
Register vajab iga kaardi kõrvale kolme välja: kesta
usalduspiir, treeningu äraviskamise reegel ja mootori
versioon koos kontrolli ulatusega. Kaalud üksi ei kirjelda
enam ühtegi neist.

Loendus: katmata 3, uut baasmudelit 0/3, kaalud väljas 0/3,
kood väljas 2/3 (Odysseus AGPL-3.0, mootorid), sõltumatu skoor
0/3, eesti keel 0/3, järjekorda 1241–1243. Uudised: Grok 4.8
ikka ilmumata, beeta pärast jõule.

Allikad:
- https://dev.to/axrisi/prompt-injection-in-ai-agents-pewdiepies-odysseus-rce-explained-4cpd
- https://audiotale.net/articles/ghsa-hgm4-3pg8-wf52-pewdiepies-odysseus-ai-agent-can-be-hijacked-by-an-rss-feed
- https://arxiv.org/abs/2612.40506v1
- https://www.needhelp.icu/blogs/ai-briefing-2026-12-25/
