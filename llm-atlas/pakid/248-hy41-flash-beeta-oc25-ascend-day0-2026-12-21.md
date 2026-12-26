# Pakk 248 — Hy4.1 flash lukus beetas; OC2.5 Ascendil esimesel päeval

Kuupäev: 2026-12-21 13:12 EET. Järjekorra teema 13 (uued
huvitava omadusega mudelid uudistest). Kaks katmata 21.12
release'i Hiinast, vastandliku juurdepääsuga: Tencent
Hunyuan Hy4.1 flash (beeta ainult WorkBuddy whitelistis,
kuigi eelkäija kaalud olid avalikud) ja BAAI OpenComplex
2.5 Ascend-versioon (kood ja kaalud väljas, FlagOS port
Huawei Ascend 910C peale release'i päeval). Ühendav
küsimus: juurdepääsu otsustab ühel juhul äpp ja järjekord,
teisel juhul kiip ja süsteemitarkvara. Sildid: Fakt /
Tõenäoline / Teooria.

## Kaardid

| Väli | Hy4.1 flash | OpenComplex 2.5 (OC2.5) Ascend |
|---|---|---|
| Tegija / riik | Tencent Hunyuan / Hiina | BAAI OpenComplex tiim / Hiina |
| Release | 21.12.2026 beeta taotlused, tähtaeg 22.12 12:00 | 21.12.2026 Ascend versioon; OCDDE v0.1 juba 17.–18.12 |
| Tüüp | kerge agent-/kontorimudel, tekst (eelkäija tekst+pilt) | all-atom biomolekulaarne generatiivne mudel, valgu/nukleiinhappe/väikemolekuli konformatsioonid |
| Parameetrid | avaldamata (eelkäija 220B, aktiivne umbes 12B) | avaldamata allikates; 32 võrgublokki, trunk-free diffusion |
| Kontekst / jada | avaldamata (eelkäija 1 048 576 tokenit) | inference kuni 4092 tokenit Ascendil, 2656 H100-l |
| Juurdepääs | ainult WorkBuddy whitelist, nimi valikus "Hy4 flash dev"; API ja kaalud puuduvad | kood Apache 2.0, kaalud gated automaatse kinnitusega, Ascend kood+pilt FlagOS-ist |
| Hind | väide 1/12 Hy4 kulust ülesande kohta; tokenihinda ei ole | tasuta kood/kaalud tingimuste aktsepteerimisega; riistvara oma |
| Huvitav omadus | lipulaevast veidi parem igapäevastes kontoriülesannetes tootja väitel | Day-0 port kodumaisele kiibile, 1,27x läbilase väide H100 vastu |
| Keeled | nimetamata; eesti keel nimetamata | ei ole keelemudel; sisend järjestus + SMILES |
| Staatus | beeta järjekord, spetsifikatsioon poolik | väljas, sõltumatu skoor puudub |

Allikad: https://www.toolai.io/info/tencent-opens-hy4-1-flash-beta-in-workbuddy-with-a-short-cutoff
ja https://coincamps.ai/flash/e383966
ja https://www.tencentcloud.com/techpedia/149275?lang=en
ja https://newshot.cc/article/20261221/ai-drug-discovery-model-oc2-5-ascend-edition-launched-flagos-delivers-1-27x
ja https://aifeed.cc/article/20261217/baai-open-sources-ocdde-ensemble-sampling-based-on-oc2-5-closes-the-loop-from
ja https://github.com/ocx-lab/OpenComplex2-FlagOS
(kõik loetud 2026-12-21).

## 1. Hy4.1 flash: odavam lipulaevast, kallim eelkäijast

**Fakt:** Tencent teatas 21.12 WeChatis, et Hy4.1 flash on
valmis ja beeta taotlused avatud kuni 22.12 kell 12:00,
kohad taotluse järjekorras. Test ainult WorkBuddy
töölaua/pilve kontoritööriistas, valikus nimega "Hy4 flash
dev", mitte Hy4.1 flash. Eraldi veebivestlust, avalikku
API-t, tokenihinda, parameetreid ega benchmarke ei
avaldatud. Testialad: ülesande lõpetamine, agendi
täitmine, frontend koodi genereerimine, igapäevane
kontoritöö.

**Fakt:** tootja keskne väide: igapäevastes
kontoriülesannetes märgatavalt parem kui Hy4 flash ja
veidi parem kui lipulaev Hy4, kuluga 1/12 Hy4 kulust.
Eelkäija Hy4 flash ilmus 18.11 avatud kaaludega (220B
kokku, sellest 63,5B Engram n-gram tabel, aktiivne 11,3B
tekst + 0,43B pilt, kontekst 1M, Tencent Hy License,
50M USD käibepiir API pakkumisele) ja selle kaardil oli
ülesande kulu 1/20 Hy4 kulust, WorkIndex 42,1 Hy4 preview
39,7 vastu (arvutusena +2,4 punkti ehk +6,0 protsenti).

**Fakt (arvutus):** kui mõlema väite nimetaja on sama Hy4
ülesande kulu, maksab Hy4.1 flash ülesanne (1/12) /
(1/20) = 1,67 korda Hy4 flashi ülesande hinda, ehk
arvutusena 66,7 protsenti rohkem kui eelkäija. "Veidi
parem lipulaevast 1/12 kuluga" ja "kallim kui eelmine
kerge mudel" on korraga tõesed, kui võrdlusbaas vahetub.
Kas ülesandekomplekt on sama, tootja ei ütle — seega on
1,67x tingimuslik arvutus, mitte mõõtmine.

**Fakt:** eelkäija sisemine pimehindamine, millele beeta
toetub: 85 WorkBuddy kasutajat, 259 ülesannet, 27
kategooriat, Hy4 flash keskmine 0,26 jüaani ülesande
kohta, mediaanaeg 6,7 minutit, rahulolu 2,79/4
(arvutusena 69,8 protsenti skaalast). Hy4.1 enda
vastavat tabelit ei avaldatud.

**Teooria:** juurdepääs liikus tagasi: november avatud
kaalud, detsember ühepäevane whitelist ühe äpi sees ja
mudel teise nime all. Register vajab beeta välja
(taotluse aken, järjekorra reegel, hostäpp, valiku nimi
versus release'i nimi) ja kuluväite välja koos
võrdlusbaasi ja ülesandekomplektiga, muidu loeb 1/12
odavnemisena seal, kus eelkäija vastu on arvutusena
kallinemine. Eesti nurk: eesti keel nimetamata, WorkBuddy
kaudu eesti kontoriülesande katse eeldaks kontot — konto
tingimus enne, nagu teemas 166.

## 2. OC2.5 Ascend: port enne, kui mudel jahtub

**Fakt:** BAAI OpenComplex 2.5 genereerib valkude,
nukleiinhapete ja väikemolekulide kolmemõõtmelisi
konformatsioone ja on OCDDE v0.1 ravimi disaini mootori
tuum (tasku leidmine, sihtmärgi järjestus, sidumisasendi
kontroll). Sisend on 1D järjestus ja 2D SMILES, väljund
mmCIF; 32 blokki iga denoising sammu juures, SE(3)-
invariantne paarigeomeetria, parameetriteta solver.
Kood Apache 2.0, kaalud `oc2_params.pt` gated automaatse
kinnitusega ja SHA-256 kontrolliga; inference offline,
mudel ei lae kaale ise ega saada järjestusi välja.

**Fakt:** 21.12 ilmus FlagOS Ascend kohanduskood ja
inference pilt samal päeval kui Ascend versiooni teade
(Day-0 väide). Tootja mõõtmisel Ascend 910C peal:
efektiivsete sidemete osakaal 2068-tokeni näidistel
79,48 pealt 99,71 protsendile (arvutusena +20,23
protsendipunkti), solveri aeg 3048-tokeni näidistel
154,94 pealt 42,79 sekundile (arvutusena 3,62x kiirem,
-72,4 protsenti). Üks 910C server (8 kaarti) teeb 4K
jada lõpuni, kaks masinat 3K treeningtsükli; maksimaalne
inference jada 4092 tokenit H100 2656 vastu
(arvutusena 1,54x).

**Fakt:** läbilaske väide lahkneb allikate vahel. 21.12
teade: terve masina batch läbilase kuni 1,27x H100 vastu,
15 keskmise jada näidist 10,10 minutit kiiremini. 17.12
OCDDE teade: 115 lühikese-keskmise näidise peal läbilase
+12,91 protsenti (arvutusena 1,13x) ja koguaeg -11,43
protsenti. Erinev näidiste komplekt (15 versus 115)
selgitab osa vahest, aga ühtset protokolli ei avaldatud;
sõltumatut kordust ei ole. Ka kuupäevad lahknevad: OCDDE
v0.1 ja OC2.5 kaalud olid väljas juba 17.–18.12 ja
FlagOS repo loodi 14.12, seega "Day-0" kehtib Ascend
versiooni teate, mitte mudeli enda kohta.

**Teooria:** siin on juurdepääsu telg riistvara, nagu
pakis 240: mudel, mille port kodumaisele kiibile ilmub
koos teatega, ei sõltu ekspordikontrolli all olevast
kiibist. Register vajab pordi kuupäeva mudeli release'i
kuupäeva kõrvale ja läbilaske väitele näidiste arvu ning
jada pikkuse välja, muidu segunevad 1,27x ja 1,13x üheks
numbriks. Eesti nurk: keelt ei ole, aga sama Day-0 muster
kehtib eesti mudelitele — kas EstLLM jookseb
mitte-NVIDIA kiibil, on registris mõõtmata.

## 3. Ühendus ja järjekord

**Teooria:** mõlemad on Hiina laborite detsembri
release'id, aga avatus liigub vastassuunas: Tencent
sulgeb kerge mudeli beeta äppi, BAAI avab teadusmudeli
koodi, kaalud ja kodumaise kiibi pordi korraga. Register
hoiab juurdepääsu kolme teljena — kaalud, litsents,
käivituskoht (äpp/whitelist versus kiip/runtime) — nagu
pakkides 165 ja 240.

Loendus: 2 katmata release'i, kaalud väljas 1/2,
äriliselt vaba kinnitatud 0/2 (Hy4.1 litsents
avaldamata, OC2.5 kaalude tingimused gated), sõltumatu
skoor 0/2, eesti keel 0/2. Ülejäänud 20.–21.12
lipulaevad pakkides 140–247, Grok 4.8 ikka ilmumata,
GCWM 1.5 ühe allikaga järjekorda. Järjekorda 828–830:
Hy4.1 flash kaalude/API ilmumine ja kuluväite
ülesandekomplekt; OC2.5 läbilaske protokoll ja kaalude
litsentsi tekst; Day-0 pordi register detsembri
mudelitel.
