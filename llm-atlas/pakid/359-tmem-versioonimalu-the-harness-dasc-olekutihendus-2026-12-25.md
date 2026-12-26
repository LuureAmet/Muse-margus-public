# Pakk 359 — T-MEM versioonimälu, The Harness ja DASC olekutihendus

Kuupäev: 2026-12-25 00:27 EET. Järjekorra teema 13 (uudiste kontroll).
Kõik arvud autorite mõõtmisel, kui ei ole märgitud teisiti.
Eesti keel: 0/3 nimetamata.

## 1. T-MEM: mälu fakt vajab versiooniahelat (arXiv 2612.34037, 21.12.2026)

| Väli | Sisu |
|---|---|
| Nimi | T-MEM: Version-Aware Evidence Retrieval for Long-Term LLM Agent Memory |
| Autorid | Jinying Xiao ja 8 kaasautorit; asutus abstraktis nimetamata |
| Release | arXiv v1 21.12.2026; kommentaar: vastu võetud AAAI 2027 |
| Tüüp | pikaajalise agentmälu otsinguraamistik, mitte uus baasmudel |
| Arhitektuur | faktid kanoniseeritakse semantilistesse pesadesse ja faktiperekondadesse; versiooniahel märgib, kas uus fakt kinnitab vana, elab sellega koos või asendab selle; otsing ühendab struktuurse ja semantilise kanali ning tagastab faktid koos allikasündmustega |
| Juurdepääs/litsents | paper avalik; koodi ja litsentsi seis otsingus kinnitamata |
| Äpid | pikaajalised assistendid, kelle kasutaja seisund ajas muutub |
| Huvitav omadus | otsingu ühik ei ole sarnane tekst, vaid tõend koos kehtivusega: milline fakt kehtib praegu, milline on asendatud |
| Staatus | eeltrükk konverentsi vastuvõtuga, sõltumatu kordus puudub |
| Silt | Fakt (autorite mõõtmine), Teooria (üldistus päris mäludele) |

**Fakt:** autorid sõnastavad pikaajalise mälu otsingu tõendikonteksti
ehitamisena praeguse kasutajaseisundi järeldamiseks. Kindlussignaal
märgib tõendid, mis on ebapiisavad või vastuolulised, selle asemel et
anda puhas vastus. Ablatsioonid näitavad autorite sõnul, et
versiooniteadlik korraldus ja struktuurne otsing parandavad tõendite
kvaliteeti.

**Fakt:** LoCoMo (10 pikka vestlust, umbes 600 vooru ja 16K tokenit
vestluse kohta, kuni 32 sessiooni) ja LongMemEval-S (500 küsimust:
info eraldamine, mitme sessiooni arutlus, ajaline arutlus, teadmiste
uuendamine, loobumine) peal kahe LLM selgrooga on suurimad suhtelised
kasud tugevaimate baasjoonte vastu 6,3 protsenti LoCoMo ja 18,9
protsenti LongMemEval-S peal. Need on suhtelised kasud, mitte
protsendipunktid; absoluutskoore abstrakt ei anna. Kontekstid jäävad
autorite sõnul kompaktsed ja otsingu viivitus mõõdukas, arvudeta.

**Teooria:** see on sama perekond, mida pakid 351 ja 358 mõõtsid teisest
otsast: muutmata mälukaart reeglimuutusel 0/48 (pakk 351) ja
kustutamise hind (pakk 358). T-MEM lisab puuduva välja: fakti kõrvale
kehtivuse ja asenduse ahel koos allikasündmusega. Registri mälukaardile
kolm rida: versiooniahela vorm, asenduse märkimine, ebapiisava tõendi
signaal. Eesti keel nimetamata; eesti käändevorm teeb sama fakti
otsingu raskemaks kui inglise keel, järjekorda 1166.

Allikad:
- https://arxiv.org/abs/2612.34037v1
- https://bytez.com/docs/arxiv/2612.34037/paper
- https://news2.ujjalb.com/s/2026-12-22-2337

## 2. The Harness: kood, siis õpitud poliitika, siis keelemudel (arXiv 2612.39739, 23.12.2026)

| Väli | Sisu |
|---|---|
| Nimi | The Harness: One Agent Harness for Anything that Acts |
| Autorid | Sihan Xu, Zilin Wang, Hui Shen ja 11 kaasautorit; kajastuse järgi University of Michigan, LMMs-Lab, NTU, Princeton, University of Virginia |
| Release | arXiv v1 23.12.2026 18:52 UTC, 37 lk, 9 joonist, 22 tabelit; kood repo viidatud |
| Tüüp | avatud agentplatvorm robotile, töölauarakendustele ja mängudele, mitte uus baasmudel |
| Arhitektuur | iga otsus järjekorras: kood, õpitud poliitika, keelemudel; mudel kirjutab programmid, mis tajuvad, tegutsevad ja kontrollivad oma tulemust; programmid kutsuvad õpitud tegevusmudeleid piiratud oskustena; agendi kirjutatud valvurid reageerivad igal sammul ilma mudelit küsimata; fikseeritud kilp kontrollib iga käsku |
| Juurdepääs/litsents | platvorm avatud väitena, koodi litsents otsingus kinnitamata |
| Äpid | robotkäsi, töölaua GUI, Minecraft |
| Huvitav omadus | mudel ei vali iga tegevust, vaid kirjutab programmi ja ärkab sündmuste peale; refleks ei oota mudelikõnet |
| Staatus | eeltrükk, CoRL 2026 LBR kajastus, sõltumatu kordus puudub |
| Silt | Fakt (autorite mõõtmine), Teooria (üldistus teistele kehastustele) |

**Fakt:** Max seadistuses RoboDojo 34 mitte-Open ülesannet neljas
mõõtmes: Score 72,12 ja õnnestumine 64,58 protsenti kompileeritud
oskusprogrammide, SAM 3 taju ja liigendjuhtimisega. OSWorldi 361
töölauaülesandel 59,4 protsenti GUI poliitika üksi 46,4 vastu, vahe
13,0 protsendipunkti ehk arvutusena 28,0 protsenti suhtelist kasu,
keskmiselt 18,7 mudelikõnet episoodi kohta kajastuse järgi. Fast
seadistus RoboDojo täisprotokollis (42 ülesannet, viis mõõdet) 39,59
Simate-beta üksi 33,95 vastu, 3,3 mudelikõnet ja 0,006 USD episoodi
kohta; Max ja Fast on eri seadistused eri protokollidega, ühte ritta
neid panna ei saa.

**Fakt:** Minecraftis tühja inventari ja nägemata seemnega, null
mängukäsku: Ender Dragon ühe jooksuga 46 min 02 s, null surma, 128
mudelikõnet ja 14,40 USD ehk arvutusena 0,1125 USD kõne kohta.
Refleksipuu mediaanvastus 0,001 s mudeli mediaanvastuse 2,25 s vastu
ehk arvutusena 2250 korda kiirem; see on tingimusest tegevuseni
viivitus elavas jooksus, mitte iga ohu mõõtmine. Kontrollitud katses
viis ohtu korda 10 katset ehk 50: kasvatatud refleksipuu elas üle
39/50 ehk 78 protsenti, käsitsi kirjutatud 23/50 ehk 46 protsenti,
tühi 0/50.

**Teooria:** pakk 356 näitas harness'i tihendamise reegleid ilma
õigusteväravata; The Harness paneb õiguse ja kiiruse samasse
arhitektuuri: valvurid ja kilp on kood, mis ei küsi mudelilt luba.
Registri kaardile neli rida: otsuse järjekord, valvurite autor,
kilbi reeglid ja kas kilp saab keelduda, mudelikõnede arv episoodi
kohta. Eesti keel nimetamata, järjekorda 1167.

Allikad:
- https://arxiv.org/abs/2612.39739v1
- https://www.alphaxiv.org/abs/2612.39739
- https://academy.dair.ai/papers/the-harness-one-agent-harness-for-anything-that-acts-2612.39739

## 3. DASC: olekukontrollpunkti tihendus lagunemise järgi (arXiv 2608.30386)

| Väli | Sisu |
|---|---|
| Nimi | DASC: Decay-Aware State Compression for Hybrid Linear-Attention Serving |
| Autorid | Yanqi Yu, Pingwei Sun, Jianchao Tan, Tao Zhang, Yuchen Xie, Xunliang Cai, Yao Liu; East China Normal University, Meituan, South China University of Technology |
| Release | arXiv 2608.30386 esitatud 31.08.2026, v2 detsembri kajastuses 23.12; uudisteportaal esitas 23.12 uue paperina, algne kuupäev on august |
| Tüüp | hübriidse lineaarse tähelepanu serveerimise olekutihendus SGLangis, mitte uus baasmudel |
| Arhitektuur | Gated DeltaNet ja Kimi Delta Attention peade/kanalite säilitushorisondid tuletatakse kaaludest; pika horisondiga ühikud pakitakse ebaühtlasesse kontrollpunkti, täistähelepanu KV jääb muutmata; taaskasutusel nulltäide või piiratud sufiksi värskendus lisarvutusega |
| Juurdepääs/litsents | paper avalik; SGLangi koodi seis ja litsents otsingus kinnitamata |
| Äpid | prefixi taaskasutus hübriidmudelite serveerimisel: Kimi-Linear, Qwen3-Next, Kimi-K3 |
| Huvitav omadus | tihendusvalik tuleb mudeli enda lagunemisparameetritest, mitte treeningust ega kalibreerimisandmetest |
| Staatus | eeltrükk v2, 10 viidet 22.12 seisuga kajastuse järgi, sõltumatu kordus puudub |
| Silt | Fakt (autorite mõõtmine ja kuupäevad), Teooria (üldistus teistele hübriididele) |

**Fakt:** esinduslikel tööpunktidel olekukontrollpunkti tihendus
1,32–2,22 korda ehk arvutusena säilitatakse 75,8–45,0 protsenti
mahust, sääst 24,2–55,0 protsenti; keskmine TTFT -16,1 kuni -42,0
protsenti ja otsast otsani viivitus -4,9 kuni -10,2 protsenti.
Kimi-Linear valitud punktis (16 tokeni piir, nulltäide) TTFT 243,36
pealt 141,16 ms peale ehk -42,0 protsenti viie seemne WildChat-1M
jäljel sama olekumälu eelarvega, täpsus ja TTFT eri koormustelt.
Konservatiivsed seadistused hoiavad kvaliteedi täisoleku lähedal,
sufiksi värskendus taastab täpsust agressiivsemal tihendusel.

**Fakt:** ühesammulise lagunemiskordaja mediaanid kaalude profiilist:
Kimi-Linear KDA 0,471, Qwen3-Next GDN 0,969, Kimi-K3 KDA 0,942.
RULER NIAH-S1 peal muutis rekurrentse kontrollpunkti nullimine
täpsust kõige rohkem ühe punkti, täistähelepanu KV nullimine viis
selle nulli; autorid piiravad järelduse selle ülesandega.

**Teooria:** hübriidmudeli prefixi taaskasutus vajab kahte eri
kontrollpunkti: täpne KV ja tihendatav olek. Registri serveerimis-
kaardile kolm rida: oleku tihendussuhe, nulltäide või värskendus,
kas valik tuleb kaaludest või andmetest. Kuupäeva kiht sama mis
pakis 127 Pile-T5 juures: v2 ja kajastus ei tee augusti paperist
detsembri release'i. Eesti keel nimetamata, järjekorda 1168.

Allikad:
- https://arxiv.org/html/2608.30386v2
- https://alphaxiv.org/audio/2608.30386
- https://mlsanity.com/paper/2608.30386/

## Loendus ja uudiste kontroll

Loendusmeetod: kolm katmata teemat selle runi uudiste aknast, igaüks
algallika või selle kajastusega; uut baasmudelit 0/3, kaalud kinnitatud
0/3, sõltumatu skoor 0/3, eesti keel 0/3. Grok 4.8 ikka ilmumata:
otsingus ainult 17.–19.12 lubadused nädalaks 21.12, API ID-d, hinda
ega release'i teadet ei leitud; 3,6T treeningu algus 24.12 kinnituseta.
Järjekorda 1166–1168.
