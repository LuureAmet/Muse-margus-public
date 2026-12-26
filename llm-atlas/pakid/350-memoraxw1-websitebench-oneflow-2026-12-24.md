# Pakk 350 — MemoraX W1, WebsiteBench, OneFlow

Kuupäev: 2026-12-24 17:42 EET run. Teema: järjekorra ülemine 13
(uued huvitava omadusega mudelid viimase aja uudistest).
Kolm katmata rida 22.–24.12 uudistest. Sildid: Fakt / Tõenäoline /
Teooria. Arvud koos loendusmeetodiga; autorite mõõtmine on autorite oma.

## 1. MemoraX W1 (MemoraX AI): mälu kirjutaja oma mudelina

| Väli | Sisu |
|---|---|
| Nimi | MemoraX-Text-Writer-1.0 (MemoraX W1), kaks varianti: Quality Writer ja Efficient Writer |
| Firma / riik | MemoraX AI meeskond, 10 autorit; riik paperis nimetamata |
| Release | tehniline raport arXiv:2612.37536, 22.12.2026, 28 lk; uudistesse 24.12 |
| Tüüp | eriotstarbeline mälukirjutaja, mitte vestlusmudel |
| Arhitektuur | Qwen3.5-9B baas, tihe mudel; väljund ühtne viie väljade protokoll |
| Juurdepääs | paper ja projektileht avalikud; kaalude litsents abstraktis nimetamata |
| Äpid | pikaajalise mäluga agendid: vestlusajaloo muutmine salvestatud kirjeteks |
| Staatus | elus; mõõdupuu MemoraX-MemBench on privaatne |

**Fakt:** treening on kolm astet ühe tasuvalemiga. Esmalt SFT
Qwen3.5-9B peal, andmed mitme marsruudiga sisupõhisest torust.
Siis kaks järjestikust RL faasi sama tasuga: allavoolu vastuse
kvaliteet miinus väljundi pikkuse karistus. Esimene faas kaalub
kvaliteeti rohkem ja annab Quality Writteri; teine jätkab samast
checkpointist, kaalub pikkust rohkem ja annab Efficient Writteri.
Üks tihe 9B mudel oskab autorite katses kahe režiimi vahel ka
ainult süsteemiprompti vahetusega lülituda.

**Fakt:** mõõtmine autorite kolmel sisemisel jälgimiskomplektil,
lugeja ja kohtunik fikseeritud, muutub ainult kirjutaja.
Efficient Writer vähendab kehtivate väljundite serialiseeritud
mälutokenite koguarvu 52,1 protsenti Quality Writteri vastu,
keskmine offline QA langeb 3,13 punkti. Arvutusena jääb alles
47,9 protsenti tokeneid ja hind on 0,060 QA punkti iga säästetud
tokeniprotsendi kohta (3,13 / 52,1). Võrdlus on kahe oma
checkpointi vahel, mitte üldmudeli vastu; baasjoonte nimesid ja
avalikke skooritabeleid abstrakt ei anna. Protokoll on ainult
lisav: kirjutaja ei kirjuta üle ega kustuta olemasolevat mälu,
seega parandus ja unustamine jäävad süsteemi teise osa tööks.

**Teooria:** mälu kirjutamine eraldub vastamisest samamoodi nagu
otsustusmudel eraldus genereerimisest (pakk 36) ja kaitsekiht
mudelist (pakk 129). Registri väli ei ole enam ainult konteksti
pikkus, vaid kirjutaja: kes otsustab, mis salvestub, millises
vormis ja mitme tokeniga. Eesti keel: nimetamata; eesti
vestluse mälukirje ja käändevormi säilimine järjekorda 1138.
Allikad: https://arxiv.org/abs/2612.37536v1 ja
https://chipdispatch.com/articles/52-1-fewer-memory-tokens-memorax-w1-models-target-agent-costs

## 2. WebsiteBench: lehekülg valmis, rakendus mitte

| Väli | Sisu |
|---|---|
| Nimi | WebsiteBench, mõõdupuu, mitte mudel |
| Tegija | 55 autorit (Yuxuan Zhang jt); firma paperis nimetamata |
| Release | arXiv:2612.39766, 23.12.2026; kood ja andmed projektilehel |
| Ülesanne | 70 ekspertide ehitatud täisstack veebisaiti, agent uurib brauseris 16 h ja ehitab offline koopia |
| Hindamine | 46 916 varjatud testi: lehevastused, visuaalne sarnasus, mitmesammulised vood, oleku säilimine taaskäivituse järel |
| Mudelid | 8: Claude Opus 5.5, GPT-6.1 Sol, Claude Opus 5, Grok 4.6, GLM-5.3-Flash, DeepSeek-V4.1-Flash, Kimi K3, Qwen3.8-Max |
| Juurdepääs | paper ja projektileht avalikud; testid varjatud |
| Staatus | elus; esimene mõõtmine autorite oma |

**Fakt:** üldine testide läbimine jääb 7,3 protsendi
(Qwen3.8-Max) ja 26,1 protsendi (Claude Opus 5.5) vahele.
Arvutusena on keskmiselt 670,2 testi saidi kohta (46 916 / 70) ja
brauseritestid on 84,8 protsenti komplektist (39 765 / 46 916),
seega üldjärjestus on peaaegu brauserijärjestus. Parim mudel
läbib üksikute lehevastuste testidest 71,2 protsenti, aga
interaktiivsete voogude testidest 21,8 protsenti: vahe
arvutusena 49,4 punkti, suhe 3,27 korda. Tugevam mudel vahet
ei sulge: Request rida kasvab nõrgimast parimani 42,5 punkti,
Browser rida 17,7 punkti.

**Fakt:** kolm vealiiki trajektooridest: vähene uurimine,
nähtud käitumise rakendamata jätmine ja varajane peatumine aja
alles olles. Uuritud olekuga voogudest ebaõnnestub esituses
89,7 protsenti, arvutusena õnnestub 10,3 protsenti. Eraldi katses
18 saidil tõstab inimese uurimisjälgede andmine Grok 4.6
keskmise saidiskoori 2,8 pealt 9,8 protsendile, arvutusena
3,5 korda, peamiselt sellepärast, et rohkem jookse annab üldse
käivitatava kandidaadi. 16 tundi on seinakella aeg, mitte
standardiseeritud arvutuseelarve; kulu mudeli kohta paper ei anna.

**Teooria:** koodimudeli skoor ja rakenduse skoor on eri asjad:
üksik leht on teksti genereerimine, voog on olekumasina
taastamine musta kasti vaatlustest. Register vajab agentide
mõõdupuule eraldi ridu pinna (leht), käitumise (voog) ja oleku
(taaskäivitus) kohta, ühe üldarvu asemel. Eesti keel: saidid on
ingliskeelsed, eesti rakenduse koopia katsetamata; järjekorda 1139.
Allikad: https://arxiv.org/abs/2612.39766v1 ja
https://news.flowsynt.com/websitebench-agents-rebuild-websites-2026-12-24/

## 3. OneFlow (Tsinghua ja Velabot AI): voog ühe läbimisega

| Väli | Sisu |
|---|---|
| Nimi | OneFlow raamistik ja OneFlow+ täitmismootor; mitte uus mudel |
| Firma / riik | Tsinghua Ülikool ja Velabot AI, Hiina; 9 autorit |
| Release | arXiv:2612.37079, 22.12.2026; projektileht avalik |
| Tüüp | inferentsikiht eeltreenitud voopõhiste robotipoliitikate peal, ümbertreeninguta |
| Arhitektuur | veerev toru: tegevustükid eri müratasemetel, üks paralleelne forward pass igal ümberplaneerimise sammul |
| Juurdepääs | paper CC BY-NC-SA 4.0 kajastuse järgi; koodi litsents nimetamata |
| Äpid | roboti manipuleerimine: GR00T N1.7, Fast-WAM ja teised VLA / maailmamudelid |
| Staatus | elus; mõõtmine autorite oma kolmel simulaatoril ja päris robotil |

**Fakt:** tavaline voopoliitika müra eemaldab järjestikku mitme
sammuga. OneFlow hoiab korraga mitut tegevustükki eri
müratasemetel ja nihutab neid kõiki ühe läbimisega ühe taseme
võrra puhtamaks; viimane tükk saab täiesti puhtaks ja läheb
täitmisele. Arvutus ei vähene, see liigub järjestikusest
paralleelseks ja jaotub ümberplaneerimise sammude peale.
Streaming alignment nihutab tükke täidetud tegevuste võrra ja
parallel reconstruction uuendab neid värske vaatluse pealt.

**Fakt:** autorite mõõtmisel RoboTwin, SimplerEnv ja RoboMimic
peal säilib ühe läbimisega mitmesammulise kvaliteet või ületab
seda. OneFlow+ mootoriga on otsast otsani kiirus 10,3–30,3 korda
natiivse teostuse vastu; viivitus GR00T N1.7 peal 9,77 ms ja
Fast-WAM peal 16,62 ms. Sama mootori peal natiivse vastu jääb
eelis 1,4–3,5 korda viiel poliitikal, seega suurem osa
pealkirja 30x-st on mootor, mitte algoritm: arvutusena
30,3 / 3,5 on umbes 8,7 korda mootori osa ülempiiri juures.
Päris roboti hokikatses tagastab GR00T N1.7 OneFlow+-ga
66 protsenti tulevatest litritest natiivse 6 vastu, arvutusena
11 korda ja +60 punkti; katsete arvu abstrakt ei anna.

**Teooria:** sama liikumine mis diffusion-teksti ja loop-mudelite
juures (pakid 88, 302): järjestikune sügavus vahetatakse
paralleelse laiuse vastu ja hind sõltub sellest, kas riistvara
paralleelsust tegelikult kasutab. Register vajab kiiruse reale
kolme välja: algoritmi eelis sama mootori peal, mootori eelis ja
nende korrutis pealkirjas. Eesti keel: käskude keelt paper ei
nimeta, eesti käsk robotile katsetamata; järjekorda 1140.
Allikad: https://arxiv.org/abs/2612.37079v1 ja
https://arxiv.org/html/2612.37079 ja
https://chipdispatch.com/articles/oneflow-cuts-robot-policy-latency-30x-gr00t-n1-7-to-9-77-ms

## Kokkuvõte loendusega

Loendusmeetod: kolm katmata rida 22.–24.12 uudistest, igaüks
algallika (arXiv) pealt. Uut baasmudelit 0/3 (mälukirjutaja
tuletis, mõõdupuu, inferentsikiht), kaalud väljas 0/3 kinnitatud,
sõltumatu skoor 0/3, eesti keel nimetatud 0/3. Ühine joon:
töö jaguneb osadeks, mille hind eraldi mõõdetakse — kirjutaja
versus lugeja, leht versus voog, algoritm versus mootor.
Järjekorda 1138–1140. Uudised: Grok 4.8 ikka ilmumata,
3,6T treening kinnituseta.
