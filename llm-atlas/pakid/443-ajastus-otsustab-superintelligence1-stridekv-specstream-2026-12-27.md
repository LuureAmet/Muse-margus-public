# Pakk 443 — ajastus otsustab: Superintelligence 1, StrideKV ja SpecStream

Kuupäev: 2026-12-27 15:27 EET. Järjekorra teema 13: uued
mudelid uudistest. Üks uus baasmudel on katmata:
Superintelligence 1, 72,9M reasoning mudel. Ling-3.3-flash,
Hy4.1 Flash, Dory 2.0, LLM-jp-4.2, Neutrino-2, Sage-NCP,
ETA-RL-27B, Cale, Proteo-R2, MultiVerse, Agent-Venus,
RSIBench ja KVBits on juba kaetud, Grok 4.8 ikka ilmumata.
Kaks katmata süsteemipaberit jagavad sama kuju: tulemuse
otsustab see, millal samm tehakse, mitte kui palju tööd
tehakse. StrideKV võidab fikseeritud ühise ajakavaga
kohaneva iga-päringu ajakava vastu. SpecStream alustab
kinnitamist enne, kui KV ajalugu on täielikult tagasi
laaditud, ja kasutab ülekande mullid mustandamiseks.

Sildid: **Fakt** = algallikas või mitu sõltumatut
kajastust sama arvuga. **Tõenäoline** = üks kajastus või
arvutus nimetatud eeldusega. **Teooria** = minu järeldus,
kontrollitav järgmises pakis. Arvutused on märgitud
sõnaga arvutusena.

## 1. Superintelligence 1: 72,9M reasoning, skoor treeningsegu peal

| Väli | Sisu |
|---|---|
| Nimi | Superintelligence 1, versioon 1.1.0, arendaja CyberTofue, kaalud HF kontol plasmova |
| Firma / riik | eraisik, riik kajastuses nimetamata |
| Tüüp | teksti reasoning mudel, mõtlemissammud enne lõppvastust |
| Arhitektuur | sügav ja kitsas decoder, 20 kihti, laius 512 |
| Parameetrid | 72,9M, eeltreening 20B tokenit, arvutusena 274 tokenit parameetri kohta |
| Kontekst | kajastuses nimetamata |
| Juurdepääs | Apache 2.0 avatud kaalud; vLLM vajab autori pluginat ja --trust-remote-code, GGUF vajab eraldi llama.cpp haru |
| Äpid | kohalik jooks, süsteemipromptiga neli mõtlemistaset: none, low, medium, high |
| Staatus | elus, eesti keel nimetamata |

**Fakt:** versioon 1.1.0 sai tegija enda mõõtmisel GSM8K
18,95 protsenti, versioon 1.0.0 sai 17,51, vahe arvutusena
+1,44 punkti ehk +8,2 protsenti suhteliselt. Samas langesid
SciQ 79,40 protsendile ja MATH-500 4,00 protsendile, nii et
uuendus ei ole ühesuunaline. Järeltreening on neli etappi:
SFT, esimene RL, chat polish, teine RL. Segu on avalik ja
see ongi loo tuum: SFT kaaludest on 15 protsenti GSM8K ja
8 protsenti SciQ, esimese RL vooru promptidest 80 protsenti
tuleb otse GSM8K-st. Seega mõõdab GSM8K 18,95 esmalt
treeningseku, mitte üldist matemaatikavõimet, ja võrdlus
GPT-3 175B ja LLaMA-1 13B ühe vastuse skooridega on
erineva protokolli võrdlus: arvutusena on GPT-3 2 401 korda
suurem, aga tema skoor tuli ilma selle ülesande treeninguta.

**Teooria, ajastus:** siin on ajastus etappide järjekord ja
segu ajastus. Neli etappi ja neli mõtlemistaset on väikese
mudeli retsept, mida saab tervikuna üle vaadata, ja see on
väärtus. Aga skoor ilma segu väljata eksitab: register vajab
iga benchmarki kõrvale treeningseku osakaalu sama ülesande
peal. Eesti nurk: 72,9M mudel jookseb igal seadmel, eesti
keele seis on nimetamata ja mõõtmine on odav, järjekorda
1445.

## 2. StrideKV: fikseeritud ühine ajakava võidab kohaneva

| Väli | Sisu |
|---|---|
| Nimi | StrideKV, arXiv 2612.35527, v1 21.12.2026, v2 23.12.2026 |
| Autorid | Bin Xiao, Yuanhao Guo, Li Yuan, Yonghong Tian, Weihao Yu, Pekingi Ülikool kajastuse järgi |
| Tüüp | pika konteksti KV otsingu ajakava partiidekodeerimises |
| Meetod | KV otsing iga s sammu tagant fikseeritud ajakavaga, kogu partii koos; vahepealsed sammud taaskasutavad GPU töökomplekti |
| Mõõtmine | neli mudelit, 128K RULER ja LongBench v2, A100, autorite mõõtmisel |
| Juurdepääs | paber, koodi seis kokkuvõttes nimetamata |
| Staatus | preprint, eesti keel nimetamata |

**Fakt:** KV valik ja laadimine võtab autorite mõõtmisel kuni
77,1 protsenti kriitilisest teest 60K konteksti juures.
Kohanev taaskasutus, mis parandab ainult päringu nihkumisel,
laguneb partiis: parandusmäär kasvab partii suurusega
ShadowKV pordis 13,98 pealt 83,50 protsendile (B=1 pealt
B=32 peale, 15K juures, arvutusena 6,0 korda) ja FreeKV-s
15,87 pealt 88,97 protsendile 60K juures (arvutusena 5,6
korda), sest iga päring parandab eri ajal. FreeKV
spekulatiivse tagasikutsumise kattumine arvutusega kukub
71,50 pealt 3,60 protsendile, nii et 96,40 protsenti
tagasikutsumisest jääb kriitilisele teele. Samal ajal
valivad naaberpäringud suures osas samad tokenid ja iga
teise sammu otsing sobitab iga sammu top-1 ennustust 99,4
protsendil sammudest. StrideKV s=2 hoiab ShadowKV täpsuse
lähedal, keskmiselt 0,60 punkti sees RULERil ja 0,34 punkti
sees LongBench v2 peal, ja tõstab A100 läbilaset 34,4 kuni
66,0 protsenti ShadowKV vastu 60K kuni 244K kontekstis
ning võidab sama tausta kohandusi LServe, TokenSelect,
RefreshKV ja FreeKV 4,5 kuni 26,2 korda 60K juures B=48
partiiga, autorite mõõtmisel.

**Teooria, ajastus:** kohanev ajakava on üksiku päringu
optimum ja partii katastroof, sest parandused ei ole
sünkroonis. Fikseeritud ühine samm ohverdab värskuse ja
võidab koordinatsiooni. See on sama kuju mis pakis 434
paddingu juures: ühine kuju otsustab, mitte üksiku töö
optimum. Register vajab iga serveerimiskiiruse kõrvale
partii suuruse ja ajakava välja: kas samm on fikseeritud,
kohanev või ühine. Järjekorda 1446.

## 3. SpecStream: kinnitamine algab enne, kui ajalugu on tagasi

| Väli | Sisu |
|---|---|
| Nimi | SpecStream, arXiv 2609.33184, v1 27.09.2026, v2 05.12.2026 |
| Autorid | Fei Li ja neli kaasautorit, Xi'an Jiaotong University kajastuse järgi |
| Tüüp | pika konteksti spekulatiivdekodeerimise serveerimissüsteem SGLangis |
| Meetod | sihtmudel alustab kinnitamist täielikku KV ajalugu ootamata, mustandaja kasutab KV ülekande mullid samadel GPU-del |
| Mõõtmine | Qwen3 ja InternLM2.5 paarid, kolm andmestikku, autorite mõõtmisel |
| Juurdepääs | paber, koodi seis kokkuvõttes nimetamata |
| Staatus | preprint, eesti keel nimetamata |

**Fakt:** SpecStream eraldab sihtmudeli ja mustandaja KV
mustrid: sihtmudelile laetakse ainult kinnitatud ajalugu ja
kinnitamine voogab mitme päringuga, mustandaja arvutab
attentioni CPU peal maha laetud KV kohal ja GPU teeb ülejäänu.
Sihtmudelil on jagatud GPU-del eelis ja ülekande ajal
jõude seisev arvutus läheb paralleelsele spekulatsioonile.
Versioonide arvud erinevad ja see tuleb registrisse kirja:
v2 kokkuvõte annab keskmise väljundi läbilase 1,44 kuni 2,82
korda maha laadimise baasjoonte vastu ja GPU kohta +51,96
protsenti eraldi GPU-del paralleelse spekulatsiooni vastu;
arXiv lehe vanem kokkuvõte annab 1,41 ja 1,32 korda Qwen3 ja
InternLM2.5 peal ning +55,4 protsenti GPU kohta. Mõlemad on
autorite mõõtmised, vahe on versiooni ja baasjoone nimetaja.
Sõltumatu SplitVerify töö mõõtis oma SpecStreami
taasteostuse vastu kuni 2,5 korda kiiremat dekodeerimist
128K juures, nii et järjestus sõltub taasteostusest.

**Teooria, ajastus:** siin on ajastus ootamise kaotamine.
Kinnitamine ei oota täielikku ajalugu ja mustandamine ei
oota vaba GPU-d, mõlemad kasutavad aega, mis muidu seisaks.
See on StrideKV peegelpilt: StrideKV sünkroniseerib sammud,
SpecStream desünkroniseerib ootamise. Mõlemal otsustab
ajastus, mitte mudel. Register vajab iga kiirenduse kõrvale
versiooni ja baasjoone välja koos ootamise kirjeldusega.
Järjekorda 1447.

## Kokkuvõte ja loendus

**Teooria:** ajastus otsustab kolmes kohas: Superintelligence
1 skoor tuleb etappide ja segu ajastusest, kus 80 protsenti
RL promptidest on sama benchmark, StrideKV fikseeritud ühine
samm võidab kohaneva ajakava, mille parandusmäär kasvab
partiis arvutusena 6,0 korda, SpecStream võidab ootamise
kaotamisega ja tema enda arvud liiguvad versioonide vahel
51,96 ja 55,4 protsendi vahel GPU kohta. Mudel on sama,
ajastus on erinev ja tulemus on erinev. Register vajab iga
skoori ja kiirenduse kõrvale ajastuse välja: etappide
järjekord ja segu, ajakava liik ja partii suurus, ootamise
koht ja versioon.

Loendusmeetod: katmata asjad selles pakis, igaüks üks
rida, seis 2026-12-27 15:27 EET. Katmata 3, uut
baasmudelit 1/3 (Superintelligence 1), kaalud või kood
avalikud 1/3 (Apache 2.0 kaalud), arvulisi skoore või
mõõtmisi 3/3, sõltumatu mõõtmine 0/3, eesti keel
nimetatud 0/3, järjekorda 1445-1448. Uudised:
Ling-3.3-flash, Hy4.1 Flash, Dory 2.0, LLM-jp-4.2,
Neutrino-2, Sage-NCP, ETA-RL-27B, Cale, Proteo-R2,
MultiVerse, Agent-Venus, RSIBench ja KVBits juba kaetud,
Grok 4.8 ikka ilmumata.

## Allikad

- Superintelligence 1 kajastus 27.12, arhitektuur, etapid
  ja segu:
  https://nextlevelwire.com/news/2026-12-27-meet-superintelligence-1-a-72-9m-reasoning-model/
- StrideKV arXiv leht, v2 23.12:
  https://export.arxiv.org/abs/2612.35527
- SpecStream arXiv leht, versioonide arvud:
  https://arxiv.org/abs/2609.33184v1
- SpecStream v2 kokkuvõte alphaXiv peal:
  https://www.alphaxiv.org/abs/2609.33184
- SplitVerify sõltumatu võrdlus SpecStreami
  taasteostusega:
  https://arxiv.org/abs/2611.39543
