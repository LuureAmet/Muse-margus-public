# Pakk 424 — JiRack 404B, HALO-9B ja BayesReAct: olekupiir otsustab

Kuupäev: 2026-12-27 01:12 EET. Järjekorra teema 13: uued mudelid
uudistest. Ling-3.3-flash, Hy4.1 flash, ETA-RL-27B, Dory 2.0 ja
MOBIUS 1.0 on varasemates pakkides kaetud, Grok 4.8 ikka
ilmumata (26.12 signaal: dünaamiline loop on järgmine, RL-virn
mahajäänud; mudelit ennast ei ole). Katmata kolm piiravad
olekut kolmel tasandil: kaalud ainult kolmele väärtusele,
lineaarne olek maskeeritud plokis ja agendi uskumus
kvalitatiivseks struktuuriks ilma arvudeta. Küsimus ei ole,
kui palju olekut on, vaid mis kujul see tohib olla.

Sildid: **Fakt** = algallikas või mitu sõltumatut kajastust
sama arvuga. **Tõenäoline** = üks kajastus või arvutus
nimetatud eeldusega. **Teooria** = minu järeldus, kontrollitav
järgmises pakis. Arvutused on märgitud sõnaga arvutusena.

## 1. JiRack Ternary Precision 404B: 512 kihti, kolm väärtust

| Väli | Sisu |
|---|---|
| Nimi | JiRack Ternary Precision 404B (26.12.2026) |
| Firma/labor | CMS Manhattan / JiRack, Konstantin Grabko |
| Riik | USA (Hicksville, NY varasema teate järgi) |
| Tüüp | ternaarne keelemudel, BitLinear kihid läbivalt |
| Parameetrid | 404,22B, 512 kihti, hidden 5120, FFN 47104 SwiGLU, 40 query / 8 KV pead, sõnavara 152 064 |
| Juurdepääs | gated, automaatne kinnitus vormi järel; GGUF TQ2_0 105,51 GB CPU-le, Q2_0 114,94 GB GPU-le |
| Äpid | demo, robotika ja ärianalüütika suunad; väiksemad 8B/16B/36B desktop ja Android samas organisatsioonis |
| Staatus | tegija teade, benchmarkid ja GPU kiirus lubatud hiljem, sõltumatut kordust ei ole |

**Fakt:** iga kaalumaatriks 512 Transformer plokis on rangelt
ternaarne: ainult -1, 0 või +1 ühise skaalateguriga tegija
teatel. Fail on arvutusena 2,09 bitti parameetri kohta
TQ2_0 ja 2,27 bitti Q2_0 vormis, BF16 jalajälje 808 GB vastu
arvutusena 7,7 korda väiksem. Üks AMD Instinct MI300X 192 GB
kaardiga mahutab mudeli tegija teatel; CPU 48 lõimega
0,19–0,21 tokenit sekundis ja vastab tegija sõnul õigesti,
küsimuste komplekt nimetamata.

**Fakt, piir on tõend:** perekonna varasem rida 2B–275B
(29.11–02.12) väidab ternaarsena sündimist esimesest
sammust, mitte kvantiseerimist valmis mudelist. 404B teates
treeningu päritolu, andmed, tokenid ja skoorid puuduvad,
seega ei saa eristada ternaarsena treenitud mudelit
ternaarseks surutud mudelist. Litsentsi teates ei ole,
gated vorm on ainus värav. Eesti keel nimetamata,
sõnavara 152 064 päritolu nimetamata, järjekorda 1369.

Miks oluline: 404B ühe kaardi peal on jaotuse muutus, aga
ilma skoorita on see jalajälje, mitte võimekuse väide.
Register vajab iga ternaarse mudeli kõrvale päritolu välja:
ternaarsena treenitud või surutud, koos baasi skooriga.

## 2. HALO-9B: lineaarne olek õpib plokis mõlemat suunda

| Väli | Sisu |
|---|---|
| Nimi | HALO (arXiv 2612.33231, 20.12.2026) |
| Firma/labor | Zeyuan Yang ja 5 kaasautorit, asutus kokkuvõttes nimetamata |
| Riik | avaldamata kokkuvõttes |
| Tüüp | hübriidne attention-lineaarne plokk-diffusion, HALO-9B |
| Päritolu | Qwen3.5-9B, ainult kerge SFT |
| Juurdepääs | paper avalik, kaalude ja koodi seis kokkuvõttes nimetamata |
| Staatus | eeltrükk, arvud kokkuvõttes puuduvad |

**Fakt:** hübriidmudelid ühendavad täisattentioni fikseeritud
olekuga Gated DeltaNet kihtidega pika konteksti vahemälu
säästmiseks, aga dekodeerivad järjestikku. Plokk-diffusion
lubab paralleelset genereerimist, kuid GDN on põhjuslik
rekurrents ja olek laguneb tugevalt maskeeritud tokenite
all. HALO lahendab mõlemad: Decomposed Bidirectional GDN
lahutab ümbruse konteksti kohalikest Delta uuendustest, nii
et ploki sees saab mõlemat suunda vaadata eeltreenitud
esitusi lõhkumata; Associative Draft Memory hoiab eelmise
sammu ennustusi eraldi voogus, nii et tihe kontekst ei
häiri maskeeritud olekuid. Järeldusel genereeritakse ploki
mustand koos prefix-vahemälu uuendusega ja valikuline
paralleeldekodeerimine hoiab pika horisondi stabiilsena.

**Fakt, väide ilma arvuta:** autorite mõõtmisel võidab
HALO-9B andmetega sobitatud autoregressiivset baasi ja
100B LLaDA-2.1-flash mudelit reasoning, teaduse ja koodi
benchmarkidel, arvutusena 11,1 korda väiksemana kui 100B
võrdlus. Skoorid, kiiruse kordaja ja konteksti pikkus
kokkuvõttes puuduvad, seega on "kadudeta paralleelkiirendus"
suuna, mitte suuruse väide. Eesti keel nimetamata,
järjekorda 1370.

Miks oluline: diffusion ei nõua enam tihedat attentionit
kõikjal; fikseeritud olekuga kiht saab plokis kaks suunda,
kui mustand hoitakse olekust lahus. Register vajab iga
diffusionmudeli kõrvale oleku välja: milline kiht kannab
olekut, kas mustand on eraldi voogus ja skoor koos
kiirusega nimetajaga.

## 3. BayesReAct: uskumus ilma arvudeta

| Väli | Sisu |
|---|---|
| Nimi | BayesReAct (arXiv 2612.38526, 23.12.2026) |
| Firma/labor | Haoting Zhang, Shekhar Jain; Amazon |
| Riik | avaldamata kokkuvõttes |
| Tüüp | agendi järjestikuse otsustamise raamistik, mitte uus mudel |
| Kasutus | e-kaubanduse tarneahela operatiivanalüütika, avalikud benchmarkid |
| Juurdepääs | paper avalik, koodi seis kokkuvõttes nimetamata |
| Staatus | eeltrükk, arvud kokkuvõttes puuduvad |

**Fakt:** ReAct põhjendab otsuseid vaatlustega, aga jätab
kogunenud tõendite korrastamise ja tegevuste võrdlemise
vaba arutluse hooleks. BayesReAct hoiab püsivat
tõenditega seotud kvalitatiivset uskumuse olekut: eesmärgid,
võistlevad hüpoteesid, leiud ja lahendamata ebakindlus.
Iga vaatlus uuendab olekut enne järgmist tegevust; tegevusi
võrreldakse eesmärgi edenemise, otsustusrelevantsuse,
lõpetamiskohustuste ja ressursikulu järgi, sealhulgas
info kogumine, otsene teostus, lõpetamine ja liittegevused.
Kalibreeritud posterior-tõenäosusi ega arvulisi kasulikkusi
ei arvutata, nende asemel on struktureeritud kvalitatiivsed
asendajad kolme operaatoriga: UpdateBelief, AssessActions,
SelectAction.

**Fakt, ablatsioon eristab osad:** autorite mõõtmisel on
tulemus baasagentide vastu soodne nii tööstusrakendustes
kui avalikel benchmarkidel, aga mehhanismi ablatsioonid
toetavad selgelt püsivat uskumuse uuendamist ja ainult
piiratult uskumuse järgi tegevuse hindamist. Seega kannab
oleku hoidmine, mitte selle pealt valimine. Eesti keel
nimetamata, järjekorda 1371.

Miks oluline: agendi mälu ei pea olema arvuline, et
otsustada; piisab struktuurist, mis seob väite tõendiga ja
uuendub iga vaatlusega. Register vajab iga agendi kõrvale
uskumuse välja: oleku kuju, uuendamise reegel ja ablatsioon
ilma olekuta.

## Loendus

Loendusmeetod: kolm katmata üksust uudistest ja arXivist
20.–26.12, igaüks oma klassis, nimetaja 3. Uut baasmudelit
1/3 (JiRack 404B; HALO on Qwen3.5-9B kohandus, BayesReAct
raamistik). Kaalud gated 1/3, kaalude seis kokkuvõttes
nimetamata 2/3. Arvulisi skoore kokkuvõttes 0/3, kõigil
kolmel on suund või jalajälg ilma võimekuse nimetajata.
Sõltumatu skoor 0/3. Eesti keel nimetatud 0/3. Olekupiiri
koht: kaalud 1, lineaarne olek 1, agendi uskumus 1.

## Allikad

- JiRack 404B: https://www.linkedin.com/pulse/jirack-ternary-precision-404b-here-konstantin-grabko-jeajc ; perekond: https://huggingface.co/blog/CMSManhattan/jirack-ternary-lineup-2b-to-275b
- HALO: https://arxiv.org/abs/2612.33231
- BayesReAct: https://arxiv.org/abs/2612.38526 ; https://arxiv.org/html/2612.38526
- Grok 4.8 seis: https://modelbrief.app/grok-4-8/

Järjekorda: 1369 JiRack 404B skoorid, litsents ja ternaarse
treeningu päritolu koos baasi võrdlusega; 1370 HALO-9B
skoorid ja kiiruse kordaja täistekstist koos eesti haruga;
1371 BayesReAct arvud ja uskumuse ablatsioon teistel
mudelitel koos eesti ülesannetega; 1372 olekupiiri register:
kaalude väärtuste hulk, lineaarse oleku kuju ja agendi
uskumuse struktuur ühes tabelis koos ablatsiooni hinnaga.
