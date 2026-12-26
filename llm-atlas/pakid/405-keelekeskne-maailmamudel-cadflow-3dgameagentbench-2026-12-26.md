# Pakk 405 — keelekeskne maailmamudel, CADFlow ja 3DGameAgentBench: olek peab püsima

Kuupäev: 2026-12-26 10:57 EET. Järjekorra teema 13: uued mudelid
uudistest. Ling-3.3-flash, LLM-jp-4.2, MOBIUS-1, LoopedWSP,
looped KV lugeja/kirjutaja ja RSIBench on juba kaetud
(pakid 379, 369, 342, 370, 371, 386), Grok 4.8 ikka
ilmumata, beeta lubatud pärast jõule. Kolm katmata 24.12
tööd ühendab üks küsimus: kas olek püsib pika töö jooksul.
Maailmamudel paneb oleku tihedasse teksti, CAD agent peab
hoidma projekti sidusana ja mänguagent peab hoidma jõus
olevaid nõudeid, mitte ainult viimast.

## 1. Keelekeskne maailmamudel: tekst kannab olekut, video joonistab

| Väli | Väärtus |
|---|---|
| Nimi | Strongly Language-Centric Causal World Models; Cai jt, arXiv 2612.41447, 24.12.2026, CC BY-SA 4.0 |
| Riik | nimetamata kokkuvõttes |
| Tüüp | maailmamudel, keelemudel pluss flow-matching video generaator, mitte uus üldine baasmudel |
| Arhitektuur | iga mõne kaadri järel genereerib keelemudel järgmise tiheda oleku kirjelduse; video generaator renderdab ainult selle, mis tekstist puudu jääb; ühine tähelepanu põimitud ajaloo peal, koos treenitud |
| Skaala | parameetrid, andmed ja arvulised skoorid kokkuvõttes nimetamata |
| Juurdepääs | paper avalik; kood ja kaalud kokkuvõttes nimetamata |
| Äpid/kasutus | stseeni jätkamine tegevuste, juhiste või eesmärkide järgi; hinnatakse triivi ja mälu |
| Keeled | nimetamata; eesti keel nimetamata |
| Silt | Fakt (paperi kokkuvõte; parandus autorite mõõtmisel, sõltumatu kordus puudub) |

**Fakt:** autorid mõõdavad keelekesksust kahel teljel:
keele tihedus, teksti tokenid kaadri kohta ja uuendamise
sagedus, ning keele sidumine, kui tihedalt keelemudel ja
video generaator koos töötavad. Tänased video
maailmamudelid kasutavad keelt enamasti madala prompti või
üks kord klipi kohta kirjutatud plaanina. Siin kirjutab
keelemudel iga mõne kaadri järel tiheda oleku ja generaator
on ainult renderdaja. Autorite mõõtmisel parandab see
tugevalt mõlemat keskset mõõdikut, jätkamise triivi ja
mälu. Arvulisi skoore, parameetreid ega tokenite arvu
kaadri kohta kokkuvõttes ei ole, seega paranduse suurus on
mõõtmata lugeja jaoks.

**Tõenäoline:** see on pakkide 57, 249, 282 ja 399 jätk.
Seal otsustas mälu koht ja tagasitulek; siin otsustab oleku
kuju: tihe tekst iga mõne kaadri järel versus üks plaan
klipi kohta. Register vajab iga maailmamudeli kõrvale
oleku kuju välja koos tokenitega kaadri kohta ja
uuendussagedusega. Eesti katse oleks sama protokolli haru:
eesti tiheda oleku kirjeldused samal stseenil, triiv ja
mälu eraldi nimetajatega.

## 2. CADFlow: geomeetria on usutav, projekt ei püsi sidus

| Väli | Väärtus |
|---|---|
| Nimi | CADFlow; Wang jt, arXiv 2612.41332, 24.12.2026 |
| Riik | nimetamata kokkuvõttes |
| Tüüp | multimodaalsete agentide benchmark, mitte uus baasmudel |
| Arhitektuur | 130 professionaalset CAD ülesannet viies valdkonnas mehaanikast arhitektuuri ning vooluringi ja PCB disainini; iga ülesanne paaritab inseneri lähteülesande jooniste, spetsifikatsioonide ja olemasolevate natiivsete CAD projektidega |
| Skaala | 12 piiripealset (M)LLM agenti; mudelite nimed kokkuvõttes nimetamata |
| Juurdepääs | paper avalik; andmete ja koodi litsents kokkuvõttes nimetamata |
| Äpid/kasutus | professionaalne CAD töö natiivses keskkonnas, sõltuvate operatsioonide koordineerimine |
| Keeled | nimetamata; eesti keel nimetamata |
| Silt | Fakt (paperi kokkuvõte; skoorid autorite mõõtmisel, sõltumatu kordus puudub) |

**Fakt:** hindamine ühendab selgete piirangute
programmilised kontrollid sõltumatu agendi ülevaatusega ja
skoorib eraldi funktsionaalset õigsust, insenerikvaliteeti
ja visuaalset kvaliteeti. Kaheteistkümnest piiripealsest
agendist jõudis tugevaim 71,93 punktini sajast, arvutusena
28,07 punkti täisskoorist puudu, ja enamik jäi alla 50,
arvutusena vähemalt 7/12. Autorite põhiväide on kitsas:
mudelid ehitavad sageli usutava põhigeomeetria, aga ei hoia
sidusust pika töö jooksul ega täida professionaalse
koostamise ja valmistamise nõudeid. Ülesande hind, aeg ja
mudelite nimed kokkuvõttes puuduvad.

**Tõenäoline:** see on pakkide 68, 106 ja 397 jätk. Seal
liikus skoor harness'i, kohtuniku ja pika töö järel; siin
on kohtunik ise agent ja piirangud programmilised, kaks
eri tõe allikat ühes skooris. Register vajab iga
agentbenchmarki kõrvale kohtuniku liigi ja kolme skoori
eraldi, mitte üht koguskoori. Eesti katse oleks sama
protokolli haru: eesti inseneri lähteülesanne, sama
projekt, funktsioon ja kvaliteet eraldi.

## 3. 3DGameAgentBench: viimane nõue ei ole kogu nõue

| Väli | Väärtus |
|---|---|
| Nimi | 3DGameAgentBench; Xiao jt, arXiv 2612.41291, 24.12.2026, CC BY 4.0 |
| Riik | nimetamata kokkuvõttes |
| Tüüp | koodiagentide benchmark muutuvate nõuetega, mitte uus baasmudel |
| Arhitektuur | 65 brauseripõhist 3D mängu läbi 529 kasutaja nõude, arvutusena 8,14 nõuet mängu kohta; iga salvestatud ehituse puhul määrab nõuete ajalugu, milliseid käitumisi testida ja mida iga test ootama peab |
| Skaala | 25 agendi konfiguratsiooni; 1525 ehitust hinnatud varasemate ja viimase vooru testidega |
| Juurdepääs | paper avalik CC BY 4.0; andmete ja koodi seis kokkuvõttes nimetamata |
| Äpid/kasutus | mängude ehitamine dialoogis, kus nõudeid lisatakse, muudetakse ja võetakse tagasi |
| Keeled | nimetamata; eesti keel nimetamata |
| Silt | Fakt (paperi kokkuvõte; arvud autorite mõõtmisel, sõltumatu kordus puudub) |

**Fakt:** kui lisati jõus olevate varasemate nõuete
testid, vahetasid 25 konfiguratsiooni kaks tippu kohad.
1525 ehitusest läbis iga viimase vooru testi 53 ja neist
25 kukkus läbi vähemalt ühel varasemal testil, arvutusena
47,2 protsenti viimase vooru täisläbijatest. Eraldi
uuringus 19 reeglimuutusega täitis uue reegli jõustumisel
72/76 jooksu, arvutusena 94,7 protsenti, ja kõik 72
täitsid seda igal järgmisel kontrollil kuni üleandmiseni.
Autorite põhiväide on kitsas: ainult viimase nõude
testimine jätab katki läinud funktsiooni nägemata ja iga
varasema testi taaskasutamine karistab kasutaja soovitud
muutust.

**Tõenäoline:** see on pakkide 85, 386 ja 397 jätk. Seal
liikus mälu failivormi, harness'i ja pika töö järel; siin
on nõuete ajalugu ise testide allikas koos tagasivõtmistega.
Register vajab iga agentmudeli kõrvale nõuete ajaloo välja:
jõus olevad, muudetud ja tagasi võetud nõuded eraldi
nimetajatega. Eesti katse oleks sama protokolli haru: eesti
nõuded, üks tagasivõtmine ja üks reeglimuutus, varasemad
testid eraldi.

## Kokkuvõte ja loendus

Loendusmeetod: katmata teemasid 3, uut baasmudelit 0/3,
kaalud väljas 0/3 kokkuvõtete järgi, arvulisi skoore
kokkuvõttes 2/3, sõltumatu skoor 0/3, eesti keel nimetatud
0/3. Ühine joon: olek peab püsima. Tihe tekst kannab
maailma olekut, CAD projekt peab püsima sidus ja mängu
nõuded peavad püsima jõus ka pärast viimast vooru.
Register vajab iga mudeli ja agendi kõrvale oleku kuju
välja koos püsivuse mõõduga: triiv ja mälu, sidusus või
varasemate testide läbimine.

## Allikad

- https://arxiv.org/abs/2612.41447v1
- https://arxiv.org/abs/2612.41332v1
- https://arxiv.org/abs/2612.41291v1
