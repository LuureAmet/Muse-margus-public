# Pakk 423 — WAM vs VLA, MacroFit ja WEDex: lisajärelevalve otsustab

Kuupäev: 2026-12-27 00:27 EET. Järjekorra teema 13: uued mudelid
uudistest. Ling-3.3-flash, Hy4.1 flash, ETA-RL-27B, Dory 2.0 ja
MOBIUS 1.0 on varasemates pakkides kaetud, Grok 4.8 ikka
ilmumata. Katmata kolm on kõik 24.12 arXivist ja liigutavad
sama piiri: baasmudel ei otsusta üksi, otsustab lisasignaal
tema kõrval. Robotipoliitikal on see tuleviku kaadrite
ennustamine ainult treeningus, 4-bit kvantiseerimisel
väljundvea hindamine Hessiani järgi kaaluvea asemel,
piiripealsel mudelil kahe käe juhtimisel kalibreerimine ja
käeasendite raamatukogu kestas. Küsimus ei ole, kumb
arhitektuur on parem, vaid milline lisajärelevalve on
kaasas ja mis juhtub, kui see ära võtta.

Sildid: **Fakt** = algallikas või mitu sõltumatut kajastust
sama arvuga. **Tõenäoline** = üks kajastus või arvutus
nimetatud eeldusega. **Teooria** = minu järeldus, kontrollitav
järgmises pakis. Arvutused on märgitud sõnaga arvutusena.

## 1. WAM vs VLA: videojärelevalve on kogu vahe

| Väli | Sisu |
|---|---|
| Nimi | WAM Beats VLA on Most Tasks in a Controlled Comparison (arXiv 2612.41454, 24.12.2026) |
| Firma/labor | Ying Wu ja 8 kaasautorit, asutus kokkuvõttes nimetamata; kood github.com/iPPLab/WAM-vs-VLA |
| Riik | avaldamata kokkuvõttes |
| Tüüp | kontrollitud võrdlus, mitte uus baasmudel: Q-VLA versus W-WAM |
| Selgrood | Qwen3-VL-8B versus Wan2.2-TI2V-5B külmutatud 5,7B UMT5-XXL tekstikodeerijaga |
| Tegevusekspert | mõlemal sama disain, umbes 638M parameetrit, eraldi treenitud |
| Andmed | samad robotidemonstreerimised ja sama treeningukava mõlemale |
| Juurdepääs | kood avalik, kaalude litsents kokkuvõttes nimetamata |
| Staatus | eeltrükk, üks selgroog kummastki paradigmas, iga seadistus üks treening |

**Fakt:** W-WAM ennustab tuleviku kaadreid ainult treeningus,
järeldusel genereerivad mõlemad tegevuse praegusest
vaatlusest otse. Autorite mõõtmisel võidab W-WAM 62 ülesannet
114-st LIBERO, RoboTwini ja RoboCasa peal, 20 viiki,
arvutusena kaotab 32 ja võidab 54,4 protsenti ülesannetest.
Üldedu kõigil kolmel kõrgem: LIBERO 97,30 versus 96,25,
RoboTwin 91,91 versus 89,06, RoboCasa 60,25 versus 57,25
protsenti. Häirete all vahe kasvab: LIBERO-Plus 29/40 ja
LIBERO-Pro 32/40 võitu, eduvahe 1,05 punktilt 6,43 ja 9,08
punktile. Päris robotil neli ülesannet: 78 versus 72
protsenti tavakatsetel ja 40 versus 26,67 protsenti
segajatega, arvutusena vahe segajatega 13,33 punkti.

**Fakt, ablatsioon pöörab tulemuse:** videojärelevalve
eemaldamisel jääb W-WAM Q-VLA-le alla kõigis kuues
benchmarki ja andmemahu seadistuses; järelevalve lisamine
tõstab edu 10,65–16,00 punkti. Andmemahu kahekordistamine
epohhide poolitamisega RoboCasal tõstab W-WAM-i 60,25 pealt
64,92 peale ja langetab Q-VLA 57,25 pealt 51,50 peale.
Tuleviku videotokenite kasutamine ka järeldusel annab veel
+0,50 kuni +4,67 punkti, aga maksab viivitusega.

**Fakt, piir on tausta muutus:** LIBERO-Plus taustamuutuse
all on W-WAM 39,41 versus Q-VLA 79,37 protsenti, arvutusena
-39,96 punkti, samas kui keelemuutuse all on W-WAM parem.
Videojärelevalve õpetab stseeni jätkumist ja seob poliitika
taustaga tugevamini. Eesti nurk: eestikeelne käsk
keelemuutuse haruna on sama protokolliga mõõdetav, keegi ei
ole teinud, järjekorda 1365.

Miks oluline: paradigma nimi (VLA versus WAM) ei ole
põhjus, põhjus on treeningu lisasignaal. Register vajab iga
poliitika kõrvale lisajärelevalve välja koos ablatsiooniga:
mis signaal, ainult treeningus või ka järeldusel, ja skoor
ilma selleta.

## 2. MacroFit: väljundviga otsustab, mitte kaaluviga

| Väli | Sisu |
|---|---|
| Nimi | MacroFit (arXiv 2612.40738, 24.12.2026) |
| Firma/labor | Lin Zhao ja 7 kaasautorit, AMD Instinct MI355X mõõtmine |
| Riik | avaldamata kokkuvõttes |
| Tüüp | MXFP4 W4A4 kvantiseerimise makroskaala meetod, mitte uus mudel |
| Mudelid | Qwen3-8B, Gemma-4-12B, Qwen3.5-35B-A3B |
| Juurdepääs | meetod paperis, koodi ja litsentsi seis kokkuvõttes nimetamata |
| Äpid | vLLM serveerimine AMD riistvaral |
| Staatus | eeltrükk, täpsusarvud kokkuvõttes puuduvad |

**Fakt:** MXFP4 plokiskaalad E8M0 vormis on ainult kahe
astmed. MacroFit jagab ühe makrofaktori väljundrea kohta,
nii et GEMM tuum skaleerib valmis skalaarkorrutise ühe korra
epiloogis osaliste korrutiste asemel. Rea jagamine piirab
ühisotsingu 16 kandidaadile rea laiusest sõltumata.
Kandidaate hinnatakse võrguühenduseta kvantiseeritud
kalibreerimisaktiveerimiste tiheda empiirilise Hessiani
järgi ja valitakse faktor, mis minimeerib kaaludest
põhjustatud väljundvea, mitte kaalude rekonstrueerimisvea
nagu varasem MBS. Järeldusel jäävad tavalised MXFP4
kaaluplokid pluss üks lisafaktor rea kohta.

**Fakt, hind on mõõdetud, kasu suurus ei ole kokkuvõttes:**
autorite mõõtmisel langetab MacroFit WikiText-2 perplexityt
ja tõstab kuue ülesande keskmist täpsust MBS-i vastu kõigil
kolmel mudelil, aga arvud kokkuvõttes puuduvad. Qwen3-8B
serveerimisel vLLM-iga AMD Instinct MI355X peal maksab
reapõhine skaala ainult 0,44 protsenti väljundläbilaset
MXFP4 round-to-nearest vastu. Seega on hinna pool
nimetajaga, kasu pool suunaga ilma suuruseta.

**Tõenäoline:** meetod kuulub samasse perekonda nagu paki
415 GLUQuant: mõlemad valivad kvantiseerimise geomeetria
väljundi, mitte kaalu enda järgi, ja mõlemad hoiavad
kalibreerimise mõju väikese. Erinevus on koht: GLUQuant
muudab ekspertide baasi, MacroFit ainult rea faktorit
standardi sees, seega jääb formaat MXFP4 ühilduvaks.
Eesti nurk: eesti kalibreerimistekstiga Hessiani valik ja
EstLLM 8 testi on paki 43 protokolli jätk, järjekorda 1366.

Miks oluline: 4-bit formaadi piir ei ole bittide arv, vaid
skaala kuju ja vea mõõtmise koht. Register vajab iga kvandi
kõrvale vea sihtmärgi välja: kaaluviga või väljundviga,
kalibreerimiskorpus ja läbilase hind nimetajaga.

## 3. WEDex: kest otsustab, kordus paljastab

| Väli | Sisu |
|---|---|
| Nimi | WEDex (arXiv 2612.40532, 24.12.2026) |
| Firma/labor | WorldEngine AI Inc., Boqian Li ja 6 kaasautorit |
| Riik | avaldamata kokkuvõttes |
| Tüüp | päris roboti benchmark, mitte uus mudel |
| Robot | kaks seitsmeliigelist kätt, kummalgi viie sõrmega 20 liigesega Wuji Hand 2 |
| Mudelid | 7 piiripealset, igaüks pakkuja kõrge mõtlemisseadega, robotitreeninguta |
| Juurdepääs | kesta kood github.com/worldEngineDev/WEDex-Harness, ülesandekaardid ja videod projekti blogis |
| Staatus | eeltrükk, üks robot ja üks kest |

**Fakt:** iga mudel näeb otsusel kolme kaamerapilti ja
tekstseisundit ning vastab tööriistakutsetega, mis
lokaliseerivad punkte, liigutavad käsi ja vormivad sõrmi,
15 tööriista samas kestas kõigile. 33 ülesannet, 4305
katset kokku, inimkohtunik hindab iga katset sammude
rubriigi järgi, iga mudel iga ülesannet 10 korda täiskestas.
Autorite mõõtmisel parim GPT-6.3 Astra 149/330 ehk 45,2
protsenti, nõrgim Gemini 4 Carbon 4,8 protsenti, arvutusena
vahe 9,4 korda sama kesta peal. Üle 40 protsendi
täiskesta katsetest ei lõpeta ühtki rubriigi sammu ja
takerdumine on kõige sagedam seal, kus hoitav ese peab
teisele esemele mõjuma, näiteks võti lukku.

**Fakt, kordus on nõrgem kui tipp:** parim mudel lahendab
22 ülesannet vähemalt korra, aga ainult 5 ülesannet kõigil
kümnel katsel; üheksa ülesannet ei lahenda ükski mudel
kunagi. Valmisoleku teade ei ole tõend: Claude Opus 5.5
eksib valmis ütlemisel 14/33 juhul, arvutusena 42,4
protsenti, Gemini 4 Neon 3 ja GPT-6.3 Astra 5 protsenti.
Kesta ablatsioon 19 tuumülesandel: sügavuse eemaldamine
üksi edu ei langeta, sügavuse ja kalibreerimise koos
eemaldamine langetab 10,8 punkti, käeasendite raamatukogu
eemaldamine keskmiselt 6,8 punkti, aga mitte parimal
mudelil.

**Teooria:** kolm pakki ühes öös näitavad lisajärelevalve
kolme kohta. WAM-is on see treeningu sees ja järeldusel
nähtamatu, aga ablatsioon pöörab järjestuse kõigis kuues
seadistuses. MacroFit-is on see võrguühenduseta valik
enne serveerimist ja maksab 0,44 protsenti läbilaset.
WEDex-is on see kesta sees iga otsuse juures ja selle
eemaldamine maksab 6,8–10,8 punkti, samas kui mudelite
vahe sama kesta peal on 9,4 korda. Register vajab iga
skoori kõrvale lisajärelevalve välja koos nimetajaga: mis
signaal, kus see elab (treening, valik, kest), skoor ilma
selleta ja korduse jaotus tipu kõrval.

## Loendus

Loendusmeetod: kolm katmata üksust 24.12 arXivist, igaüks
oma klassis, nimetaja 3. Uut baasmudelit 0/3 (WAM on
võrdlus olemasolevate selgroogude peal, MacroFit meetod,
WEDex benchmark). Kood avalik 2/3 (WAM ja WEDex kest;
MacroFit kood kokkuvõttes nimetamata). Arvulisi skoore 3/3,
kõik autorite mõõtmisel. Sõltumatu skoor 0/3. Eesti keel
nimetatud 0/3. Lisajärelevalve koht: treening 1, valik
enne serveerimist 1, kest 1. Ablatsioon arvuga 2/3 (WAM
videojärelevalve, WEDex kest; MacroFit kasu suurus
kokkuvõttes puudub).

## Allikad

- WAM vs VLA: https://arxiv.org/abs/2612.41454v1 ; https://huggingface.co/papers/2612.41454 ; http://changhyunchoi.com/paper/p/2612.41454/
- MacroFit: https://arxiv.org/abs/2612.40738v1 ; https://kongchang.com/en/articles/macrofit-row-wise-macro-scaling-for-mxfp4-quantization-with-near-zero-inference-overhead
- WEDex: https://arxiv.org/abs/2612.40532v1 ; https://arxiv.org/html/2612.40532 ; https://peasant98.github.io/digest/2612.40532/

Järjekorda: 1365 WAM keelemuutuse ja eesti käsu haru koos
taustamuutuse pöördega; 1366 MacroFit täpsusarvud
täistekstist ja eesti kalibreerimise haru; 1367 WEDex
korduse ja valmisoleku vea register teistele benchmarkidele
koos eesti käsu haruga; 1368 lisajärelevalve register:
treening, valik ja kest ühes tabelis koos ablatsiooni
hinnaga.
