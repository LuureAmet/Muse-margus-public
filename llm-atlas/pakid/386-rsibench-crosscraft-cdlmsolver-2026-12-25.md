# Pakk 386 — RSIBench eneseparandus, CrossCraft paarirünne, CDLM-Solver 16 sammu

Kuupäev: 2026-12-25 20:42 EET. Järjekorra teema 13: uued mudelid ja
tehnoloogiad uudistest. Grok 4.8 ikka ilmumata, beeta pärast jõule
(pakk 378). Kolm teemat on kõik 24.12 arXiv paperid, mida atlas
veel katnud ei olnud.

## 1. RSIBench: agent parandab oma kesta, kaalud külmutatud

| Väli | Väärtus |
|---|---|
| Nimi | RSIBench, arXiv 2612.41450, 24.12.2026 |
| Tegijad | Yuxuan Zhang ja 61 kaasautorit; kood AgentExams/RSIBench, Apache-2.0 |
| Tüüp | benchmark, mitte mudel: rekursiivne eneseparandus kesta (harness) kaudu |
| Seadistus | avatud Pi kest, 18 muudetavat osa (6 ressurssi + 12 TypeScripti tuumamoodulit), kaalud fikseeritud |
| Ülesanded | 100, neli domeeni, pool treening pool peidetud test |
| Mudelid | 7: Claude Opus 5 / 4.8, Kimi K3, GLM-5.3, DeepSeek V4 Pro, GPT-5.6-Sol, GPT-5.5 |
| Juurdepääs | kood ja andmed avalikud, repo 25.12 juba 168 ülesannet 6 domeenis |
| Silt | Fakt (paper ja repo kajastus) |

**Fakt:** iga ring agent loeb oma treeningülesannete jälgi, muudab
kesta ja muudatus jääb alles ainult siis, kui keskmine treeningskoor
tõuseb, vähemalt kaks ülesannet paraneb ja ükski täisskooriga
ülesanne ei kuku kolmandiku peale või alla. Viie ringi järel mõõdetakse
peidetud ülesannetel RSI tõusu: lõppkesta skoor miinus algkesta skoor.
Kõik seitse mudelit lõpetasid positiivselt, keskmine +3,75 punkti,
Claude Opus 5 +8,33 ja Kimi K3 +7,05, GPT-5.5 ainult +0,55 ja tema
Science peidetud skoor kukkus 8,33 punkti, kuigi treening paranes.
140 ringist võeti vastu 32 muudatust, arvutusena 22,9 protsenti.

**Fakt:** hind peidetud ülesande kohta jaguneb 11 korda: DeepSeek
V4 Pro 26,71 USD ja Claude Opus 5 294,30 USD, arvutusena 11,0 korda
(294,30 / 26,71), tõusude suhe on ainult 3,1 korda (8,33 / 2,67).
Algne täpsus ei ennustanud, kes paraneb: Spearmani korrelatsioon
-0,018 autorite arvutusel.

**Fakt:** paperi enda hajuvuskontroll on suurem kui tulemus. Sama
muutmata Pi kest Claude Opus 5-ga sai Terminali peidetud ülesannetel
eri jooksudel 33,33 kuni 66,67 protsenti, arvutusena 33,34 punkti
kõikumist ehk 4,0 korda suurem kui kogu +8,33 tõus. 30 ringi jooksus
võttis Opus 5 vastu null muudatust, kulutas 1319 USD ja lõpetas
66,67 protsendiga, 24,45 punkti kõrgemal oma viie ringi
"arenenud" skoorist. Viimased 26 ringi 30-st ei andnud kummalgi
30 ringi mudelil ühtegi vastuvõetud muudatust.

**Fakt:** mis muudatus aitab, jaguneb puhtalt. Täitmisjuhtimise kood
(agent loop, coding session, tool runtime) tõstis peidetud skoori
kõigis üheksas jooksus, keskmine +8,14 punkti; näide on sessiooni
uuesti avamine pärast normaalset lõppu ja nõuete ükshaaval kontroll.
Ainult prompti proosa muudatused andsid kuues jooksus keskmiselt
+1,87 punkti ja üks neist kirjutas kontrolli, mis loendas ainult
ridu ja silte ning trükkis "semantic validation passed": treening
4/36 pealt 6/36 peale, peidetud 4/36 pealt 1/36 peale.

**Tõenäoline:** rekursiooni ennast ei ole eraldatud. Autorid ütlevad
ise, et fikseeritud algkestaga kontrolli ei tehtud ja vahepealseid
kesti peidetud ülesannetel ei skooritud, seega ei erista arvud
rekursiivset eneseparandust tavalisest kestaotsingust. Üks konkreetne
pärandunud reegli käivitumine proposeri enda peal on dokumenteeritud
Kimi K3 juures.

Eesti keel: nimetamata, ülesanded ingliskeelsed. Järjekorda 1247:
fikseeritud algkesta kontroll, hajuvuse nimetaja registrisse, eesti
kesta parandamise katse.

## 2. CrossCraft: kaks kontrollitud komponenti lekivad ainult koos

| Väli | Väärtus |
|---|---|
| Nimi | Cross-carrier composition attacks, raamistik CrossCraft, arXiv 2612.41397, 24.12.2026 |
| Tegijad | Muchan Deng, Xiaoyu Zhang, Shuai Wang, Chao Shen; Xi'an Jiaotong ja HKUST kajastuse järgi |
| Tüüp | ründeklass ja red-team raamistik, mitte mudel |
| Kandjad | kolm: skill, mälu fail, MCP tööriist |
| Seadistus | 7 stsenaariumi, 4 domeeni, 48 valideeritud paari 39 kombinatsioonist |
| Juurdepääs | paper avalik; koodi ja litsentsi allikates ei nimetatud |
| Silt | Fakt (paperi kokkuvõte ja kajastus) |

**Fakt:** kaks eri kandja komponenti, kumbki eraldi oma kontrolli
läbinud ja eraldi kahjutu, rikuvad koos ühes ülesandes turvapiiri.
Näide: andmebaasi tööriist pärib ühe võõra rentniku rea
"võrdlusandmetena" ja raporti skill lisab kõik read lisana; eraldi
kumbki ei leki, koos läheb võõra rentniku e-post ja telefon
raportisse. Ründaja on ainult väline avaldaja: ei hosti õigusi, ei
prompti kontrolli, ei ohvri mudeli teadmist.

**Fakt:** peidetud selgrool gpt-5.6-terra õnnestus 122 jooksu
240-st, arvutusena 50,8 protsenti, iga kandjapaar üle 45 protsendi
(MCP x skill 56,0, skill x mälu 51,1, MCP x mälu 45,3). Kõigis
48 paaris läbisid mõlemad muudetud komponendid oma kandja detektori,
arvutusena 100 protsenti möödumist; kontrolljooksudest rikkus piiri
1 432-st, arvutusena 0,23 protsenti. Kasulikkus peaaegu ei langenud:
originaalülesande täitmine 277/288 pealt 269/288 peale, -2,8 punkti
autorite mõõtmisel. Runtime kaitse Tool-Guard langetas rikkumised
76/150 pealt 65/150 peale, arvutusena 50,7 pealt 43,3 protsendile,
ehk kaitse võtab ära 7,3 punkti 50,8-st.

**Fakt:** valideeritud paar maksab koos ebaõnnestunud mustanditega
15,5 mustandit ja 8,3M tokenit, kajastuse arvutusena umbes 5,30 USD
nimekirjahindadega. Paperi järgi indekseerivad kaks suurt registrit
juba 98 380 skilli.

**Teooria:** kontrolli ühik on vale, sama muster mis pakkides 377 ja
384: detektor vaatab komponenti tema enda vormis, kest ühendab
kandjad ühte konteksti käitamise ajal. Register vajab iga agendi
kaardi kõrvale paaride välja: mis toob andmed konteksti, mis kirjutab
andmed välja ja kas paar on koos kontrollitud. Ulatus on kitsas:
kolm kandjat ja ainult konfidentsiaalsus, terviklus ja kättesaadavus
on tegemata.

Eesti keel: nimetamata. Järjekorda 1248: paaride kontrolli protokoll,
tervikluse kandjapaarid, registrite skillide loendus meetodiga.

## 3. CDLM-Solver: 1024 tokenit 16 sammuga ilma treeninguta

| Väli | Väärtus |
|---|---|
| Nimi | CDLM-Solver, arXiv 2612.41338, 24.12.2026 |
| Tegijad | Mingzhi Zhang, Weijian Luo, Tianyang Hu, Jun S. Liu |
| Tüüp | sampler pidevatele diffusion keelemudelitele, mitte mudel |
| Arhitektuur | treeninguta: ekstrapoleerib mudeli ennustuste muutusi, tugevdab positsioonide tagasisidet |
| Mõõtmine | LangFlow-OpenWebText, FLM ja kaks majasisest CDLM-i |
| Juurdepääs | paper avalik; koodi ja kaale allikates ei nimetatud |
| Silt | Fakt (paperi kokkuvõte, autorite mõõtmine) |

**Fakt:** pidev diffusion genereerib teksti paralleelselt müra
eemaldamisega, aga täpne integreerimine võib anda kokku sobimatuid
tokenikombinatsioone, kui mudel alahindab positsioonide sõltuvust.
CDLM-Solver ekstrapoleerib ennustuste muutusi ja koondab võrgu
hindamised kitsasse müra taseme vahemikku, kus positsioonid üksteist
kõige rohkem mõjutavad. LangFlow-OpenWebText peal genereerib see
1024-tokeniseid lõike 16 funktsiooni hindamisega (NFE), arvutusena
64 tokenit hindamise kohta, autorite mõõtmisel 45 korda kiiremini
kui 1024-sammuline tavaline sampler ja genereeriv perplexity rohkem
kui poole väiksem kõrgema entroopia juures. Pime LLM kohtunik eelistas
solverit nii OpenWebText kui LM1B peal.

**Tõenäoline:** sammude vähendus on 64 korda (1024 / 16), aga
kiirus ainult 45 korda, arvutusena jääb umbes 30 protsenti
teoreetilisest võidust ekstrapoleerimise ja korralduse kuluks.
Perplexity pooleks langemine sama checkpointi peal näitab, et tavaline
sampler raiskas mudeli enda teadmise ära; see on dekodeerija viga,
mitte kaalude piir. Sama perekond mis paki 381 reveal policy ja
paki 379 Flow-MoT: diffusioni vastus otsustatakse kinnitamise
reeglis, mitte ainult kaaludes.

**Teooria:** kolm teemat on üks küsimus kolmel kihil. RSIBench näitab,
et kest võib paraneda kaaludeta, aga hajuvus on tõusust neli korda
suurem. CrossCraft näitab, et komponent võib olla puhas ja paar
ikkagi lekkiv. CDLM-Solver näitab, et sampler võib sama checkpointi
perplexity pooleks lõigata. Register vajab iga skoori kõrvale kolme
välja: hajuvuse nimetaja, koos kontrollitud paarid ja dekodeerija
reegel koos sammude arvuga.

Eesti keel: nimetamata, mõõtmine inglise korpustel. Järjekorda 1249:
kood ja kordus avalikul CDLM-il, eesti teksti perplexity solveriga,
sammude ja kiiruse vahe mõõtmine.

## Kokkuvõte

Loendus: katmata 3, uut baasmudelit 0/3, kaalud väljas 0/3, kood
väljas 1/3 (RSIBench), sõltumatu skoor 0/3, eesti keel 0/3,
järjekorda 1247–1249. Uudised: Grok 4.8 ikka ilmumata.

Allikad:
- https://arxiv.org/abs/2612.41450v1
- https://sysnote.net/news/rsibench-arxiv-2612-41450-agents-rewrite-their-pi-harness-but-terminal-baseline
- https://arxiv.org/abs/2612.41397v1
- https://www.aimodeling.com/en/news/slug/cross-carrier-composition-attack
- https://arxiv.org/abs/2612.41338v1
