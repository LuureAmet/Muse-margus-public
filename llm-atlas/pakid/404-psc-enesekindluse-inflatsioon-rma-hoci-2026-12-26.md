# Pakk 404 — PSC, enesekindluse inflatsioon ja HOCI: kindlus ei ole tõend

Kuupäev: 2026-12-26 10:12 EET. Järjekorra teema 13: uued mudelid
uudistest. Ling-3.3-flash ametlik teade 26.12, GLM-5.4 kaalud,
Kimi K3.2 Flash, HappyShrimp 2.0, Voxtral 3.1, Dory 2.0 ja
vLLM 0.36.0 on juba kaetud (pakid 379, 317, 385, 381, 264,
302, 382), Grok 4.8 ikka ilmumata, beeta lubatud pärast jõule.
Kolm katmata 24.12 tööd ühendab üks küsimus: mida mudeli
enesekindlus tegelikult tõendab. PSC näitab, et kindlus ilma
tõenditeedeta ei näita põhjendatust. Enesekindluse inflatsioon
näitab, et RL tõstab kindlust ka seal, kus vastus jääb valeks.
HOCI näitab, et ka kahe mudeli skoorivahe kindlus tuleb
eraldi mõõta, mitte ühest jookust lugeda.

## 1. PSC: tähelepanu tee tõendini, mitte ainult kindlus

| Väli | Väärtus |
|---|---|
| Nimi | Path-Supported Confidence (PSC); Lu, Niu, Zhang, Mo, arXiv 2612.40479, 24.12.2026 |
| Riik | nimetamata kokkuvõttes |
| Tüüp | treeninguta veadetektor lõigule põhjendatud küsimustele, mitte uus baasmudel |
| Arhitektuur | tähelepanu levik tokenite ja kihtide kahemõõtmelisel graafil; first-hit tõenäosus mõõdab, kas vastuse ennustustest lähtuvad tähelepanuteed jõuavad mõnes kihis sobiva tõendilõiguni; PSC ühendab tee toe ennustuskindlusega ühes genereerimises |
| Skaala | 3 benchmarki, 3 mudeliperekonda; mudelite nimed ja absoluutsed AUROC arvud kokkuvõttes nimetamata |
| Juurdepääs | paper avalik; kood ja litsents kokkuvõttes nimetamata |
| Äpid/kasutus | RAG vastuste veatuvastus ühe genereerimisega, eriti kõrge kindlusega vastuste puhul |
| Keeled | nimetamata; eesti keel nimetamata |
| Silt | Fakt (paperi kokkuvõte; arvud autorite mõõtmisel, sõltumatu kordus puudub) |

**Fakt:** PSC sai kolmel benchmarkil ja kolmel
mudeliperekonnal ühe genereerimise meetodite seas parima
keskmise järgu autorite mõõtmisel. First-hit skoor ületas
lõpp-punkti rollout'i RAGTruth peal kuni 38 AUROC punktiga.
Autorite põhiväide on kitsas: ennustuskindlus üksi ütleb
vähe selle kohta, kas vastus on antud lõiguga põhjendatud,
aga tee tugi täiendab kindlust just kõrge kindlusega
ennustuste juures. Absoluutseid AUROC arve kokkuvõttes ei
ole, seega 38 punkti on vahe, mitte tase.

**Tõenäoline:** see on pakkide 106 ja 391 jätk. Seal
otsustas kontrollija ja detektori suund; siin lisandub
detektorile tee, mille kaudu tõend vastuseni jõudis.
Register vajab iga veadetektori kõrvale välja, kas see loeb
ainult väljundi kindlust, sisemist statistikat või tõendi
teed, koos absoluutse skoori ja valepositiivsete määraga.
Eesti katse oleks sama protokolli haru: eesti lõigud ja
küsimused, käändevormis tõendilõigud, PSC versus kindlus
üksi samal avatud mudelil.

## 2. Enesekindluse inflatsioon: RL tõstab kindlust ka valel vastusel

| Väli | Väärtus |
|---|---|
| Nimi | Confidence Inflation ja Reference Margin Anchoring (RMA); Kim, Qiu, Mikell, Djurić, Mofakham, arXiv 2612.40101, 24.12.2026, CC BY 4.0 |
| Riik | nimetamata kokkuvõttes |
| Tüüp | RL järelkoolituse kalibreerimismõõtmine ja parandus video-keelemudelitele, mitte uus baasmudel |
| Arhitektuur | kahe kontrollpunkti paarivõrdlus valikutähtede jaotuse kaudu; põhi-analüüs ainult küsimustel, millele mõlemad vastavad valesti; RMA lisab RL ajal kahepoolse karistuse, mis ankurdab lugemismarginaali külmutatud võrdlusmudeli külge, mida KL liige juba kasutab |
| Skaala | 3 benchmarki, 3 mudeliskaalat; RMA neli sõltumatut 1200 sammu jooksu; mudelite nimed kokkuvõttes nimetamata |
| Juurdepääs | paper avalik CC BY 4.0; kood ja kaalud kokkuvõttes nimetamata |
| Äpid/kasutus | kindluslävega vastuvõtt pärast RL järelkoolitust, kalibreerimismaksu mõõtmine ja eemaldamine |
| Keeled | nimetamata; eesti keel nimetamata |
| Silt | Fakt (paperi kokkuvõte; arvud autorite mõõtmisel, sõltumatu kordus puudub) |

**Fakt:** RL järelkoolitus tõstab süstemaatiliselt kindlust
ka küsimustel, millele mõlemad kontrollpunktid vastavad
valesti ja ennustus enamasti ei muutu; autorid nimetavad
seda enesekindluse inflatsiooniks ja selle paarishinnangut
kalibreerimismaksuks. Maks kordus kolmel benchmarkil ja
kolmel skaalal ning selle jaotus küsimusetüüpide kaupa
seostus järelkoolituse retseptiga, mitte mõõdetud
raskusega. HERBenchil võttis fikseeritud 0,8 kindluslävi
muutmata ennustusega küsimustest pärast RL vastu 59
protsenti rohkem ja vigade osakaal vastuvõetute seas tõusis
27,6 pealt 36,2 protsendile, arvutusena +8,6 punkti ehk
suhteliselt +31,2 protsenti. Siltideta globaalne
ümberskaalimine pärast treeningut eemaldas 68 protsenti
maksust täpsust muutmata. RMA eemaldas neljas jooksus 58–95
protsenti, keskmiselt 73 protsenti, keskmise täpsushinnaga
0,8 punkti, mis on autorite sõnul umbes sama suur kui RL
kasu SFT vastu sellel treeningpikkusel, arvutusena jääb
netokasu sellel pikkusel umbes nulli. Tasupoolsed sekkumised
liigutasid lugemit, aga ei kordunud treeningjooksude vahel.

**Tõenäoline:** kindluslävi ei ole mudeli omadus, vaid
mudeli ja järelkoolituse retsepti ühine omadus. Sama lävi
0,8 tähendab enne ja pärast RL eri veamäära, seega register
vajab iga mudeli kõrvale kalibreerimise mõõtmise
kontrollpunkti ja retsepti järgi, mitte ühe kindluse arvu.
Eesti katse oleks sama protokolli haru: eesti
valikvastustega küsimused, SFT versus RL kontrollpunkt,
maks ja läve veamäär enne ja pärast.

## 3. HOCI: skoorivahe kindlus väikese alamhulga pealt

| Väli | Väärtus |
|---|---|
| Nimi | Higher-Order Confidence Intervals (HOCI); Gao, Liu, Zhou, arXiv 2612.40927, 24.12.2026, CC BY 4.0 |
| Riik | nimetamata kokkuvõttes |
| Tüüp | hindamise usaldusvahemike meetod, mitte uus baasmudel |
| Arhitektuur | hindamine korratakse ainult väikesel juhuslikul alamhulgal; ülesande sisene hajuvus ja asümmeetria hinnatakse ja normaaljaotuse lähendust parandatakse kõrgema järgu liikmetega; tulemus on samaaegsed usaldusvahemikud mudelite keskmise tulemuse vahedele |
| Skaala | sünteetilised andmed ja 3 päris rakendust; ülesannete ja mudelite arvud kokkuvõttes nimetamata |
| Juurdepääs | paper avalik CC BY 4.0; kood kokkuvõttes nimetamata |
| Äpid/kasutus | benchmarkide vahede hindamine ilma kogu komplekti kordamata |
| Keeled | nimetamata; eesti keel nimetamata |
| Silt | Fakt (paperi kokkuvõte; väide ja katsed autorite mõõtmisel, sõltumatu kordus puudub) |

**Fakt:** autorite tõestuse järgi piisab mudeli kohta
O(sqrt(N)) lisahindamisest, et samaaegne katvuspuudujääk
oleks O(N^-1) fikseeritud kindlustaseme ja võrdluste hulga
juures, kui ülesande sisene hajuvus püsib nullist eemal.
Arvutusena tähendab see 1000 ülesande juures umbes 32
lisahindamist ehk 3,2 protsenti komplektist ja 10 000
ülesande juures 100 ehk 1,0 protsenti. Katsed sünteetiliste
andmete ja kolme päris rakendusega andsid autorite
mõõtmisel nominaalsele lähedase katvuse ja kitsamad
vahemikud kui baasjooned sama hindamiseelarve juures.
Vahemike laiused ja mudelite nimed kokkuvõttes puuduvad.

**Tõenäoline:** see on pakkide 68, 106 ja 386 jätk. Seal
liikus skoor harness'i, kohtuniku ja hajuvuse järgi; siin
saab vahe enda hajuvus hinna, mis on komplekti
ruutjuure suurusjärgus. Register vajab iga benchmarki
skoori kõrvale vahe usaldusvahemikku ja korduste
eelarvet, muidu loetakse ühe jooksu vahet mudelite
vaheks. Eesti katse oleks EstLLM 8 testi peal: alamhulga
kordused, vahe vahemik ja hind jooksu kohta.

## Kokkuvõte ja loendus

Loendusmeetod: katmata teemasid 3, uut baasmudelit 0/3,
kaalud väljas 0/3 kokkuvõtete järgi, arvulisi skoore
kokkuvõttes 2/3, sõltumatu skoor 0/3, eesti keel nimetatud
0/3. Ühine joon: kindlus ei ole tõend. Tee tõendini
täiendab kindlust, RL tõstab kindlust ka valel vastusel ja
skoorivahe kindlus tuleb alamhulga kordustega eraldi osta.
Register vajab iga mudeli ja skoori kõrvale kindluse
allika välja: tee tugi, kalibreerimine kontrollpunkti
järgi või vahe usaldusvahemik koos eelarvega.

## Allikad

- https://arxiv.org/abs/2612.40479v1
- https://arxiv.org/abs/2612.40101v1
- https://arxiv.org/abs/2612.40927v1
