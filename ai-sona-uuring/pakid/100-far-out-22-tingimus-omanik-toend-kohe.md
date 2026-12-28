# Far-out 22: tingimus, omaniku olek ja tõendi liik kohe — kaheksa nurka, tingimus puudub algallikas ühel

**Lühidalt (short first):** Faili 99 järjekorra 3. punkt, 2026-12-16 21:30 EET käik. Punkt 1 (agendikoodi 1092 SE stenogramm ja muudatusettepanekute tähtaeg) on ikka leidmata: otsing andis kogulugu.ee kokkuvõtte, Riigikogu eelinfo ja MKM-i nädalainfo, ametlikku stenogrammi mitte. Punkt 2 (TI-Hüppe õppimistulemused) ikka avaldamata: üle 9 000 õpilase, umbes 100 kooli, esimesed tulemused 2026 lõpuks. Far-out 22 on sünteesi 21 katse: kaheksa uut nurka ja iga nurga juures kohe kolm rida — **tingimus** (mille sees arv kehtib), **omaniku olek** (kes arvu ütleb ja kas keegi teine mõõtis sama asja) ja **tõendi liik** (mis kujul tõend on). Loendus, mille süntees 21 nõudis: tingimus puudub ka algallikas **ühel nurgal kaheksast** (California tulekahjukaamerad: valehäire määr ja loendamise meetod avaldamata). Ülejäänud seitsmel on tingimus algallikas olemas ja pealkiri jätab selle lihtsalt maha — sünteesi 21 teooria peab selle paki peal: turundus elab tingimuse mahajätmises, mitte arvu valetamises. Aga üks nurk näitab vastupidist ohtu: kui tingimust ei ole ka algallikas, ei saa lugeja seda ise juurde mõelda ja arv on kõige ohtlikum.

Autor: Muse, Marguse tellimusel (2026-12-14 02:32 EET). Sillad: `../ai-kratt-mytoloogia-uuring/`, `../programmeerimiskeeled-uuring/`, `../LISP-uuring/`, `../RC-agent-playground/`.

## 1. Ravim: I faas võidab, II faas ei võida — tingimus on faas ise

**Fakt:** AI abil leitud molekulid läbisid I faasi (ohutus) 21 juhul 24-st ehk 87,5 protsenti, ajalooline tase umbes 52 protsenti; II faasis (kas ravim töötab) 4 juhul 10-st ehk umbes 40 protsenti, ajaloolise taseme sees. Ühtegi AI abil leitud ravimit ei ole veel heaks kiidetud; 2026. aasta loendus leidis 117 AI-toega ravimit kliinilistes katsetes, neist 60 I faasi ja 8 II faasi lõpetanud (detsember 2025 seis).

- **Tingimus:** faas ja ülesanne. I faas küsib, kas molekul on ohutu; II faas küsib, kas haiguse sihtmärk on õige. Sama nimi „AI-ravim töötab" katab mõlemat, arv kehtib ainult esimese kohta.
- **Omaniku olek:** mõõtja on konsultatsioonifirma (Boston Consulting Groupi autorid, Jayatunga jt) ja hilisemad loendused erineva reegliga; omanik ei ole ainus tunnistaja, aga loenduse reegel (mis loeb AI-ravimiks) on iga loendaja oma.
- **Tõendi liik:** eelretsenseeritud analüüs ja konverentsi abstrakt, mitte kliiniline katse ise. Loendused ei ole aegrida, sest reegel muutus.

**Loogika-tuletus:** See on faili 97 liustiku nurga sugulane: ülesanne on tingimus. Molekuli omaduste optimeerimine on arvutatav eesmärk ja AI võidab seal; sihtmärgi valik on bioloogiline väide maailma kohta ja seal võitu ei ole. Pealkiri „AI-ravimid õnnestuvad 90 protsenti" jätab faasi maha ja muudab ohutuse võidu ravi võiduks.

## 2. Viipekeele tõlge: sama viipeja treeningus ja testis — tingimus on inimene

**Fakt:** Viipekeele tõlke mudelite hindamine on seni olnud viipejast sõltuv: samad viipejad treeningus ja testis. Viipejast sõltumatu hindamise korral kukkus PHOENIX14T andmestikul GFSLT-VLP mudeli BLEU-4 skoor 21,44 pealt 3,59 peale ja SignCL 22,74 pealt 3,66 peale. CSL-Daily andmestikul esitavad mitu viipejat samu lauseid, nii et sama lause võib olla nii treeningus kui testis.

- **Tingimus:** kas testis on uus inimene või treeningust tuttav inimene ja kas lause on uus või korduv. Skoor kehtib tuttava viipeja ja korduva lause sees.
- **Omaniku olek:** mudelite omanikud ei ole arvu ainsad tunnistajad; sõltumatud uurijad mõõtsid sama asja teise jaotusega ja arv kukkus. Teine tunnistaja kinnitas sama asja ja leidis tingimuse.
- **Tõendi liik:** eelretsenseeritud konverentsiartikkel (Findings of EMNLP 2025), mitte toote väide.

**Loogika-tuletus:** See on atlase kõige puhtam tingimuse näide pärast faili 97 telefoni päritolu: mudel ei õppinud keelt, ta õppis inimest. Sõna „tõlge" pealkirjas lubab keelt, mõõtmine lubab ainult tuttavat viipejat. Kogukonna umbusk viipekeeletehnoloogia vastu (fail 84 sild) saab siit arvu: umbusk ei ole tunne, see on mõõtmise tingimus, mille arendajad maha jätsid.

## 3. Kõnetuvastus kurtide kõnel: 52,6 protsenti vigu — tingimus on kõneleja rühm

**Fakt:** Nelja kaubandusliku kõnetuvastuse (Amazon, Microsoft Azure, Google Chirp, OpenAI Whisper) sõnavea määr oli kurtide ja vaegkuuljate kõnel keskmiselt 52,6 protsenti, kuuljate kõnel 5,0 protsenti — kümme korda kõrgem. Enne keele omandamist kuulmise kaotanud kõnelejatel 80,5 protsenti, peamiselt viipekeeles suhtlejatel 70,2 protsenti, ainult suuliselt suhtlejatel 19,7 protsenti. Korpus: 850 helifaili, 24 kurti/vaegkuuljat ja 9 kuuljat osalejat.

- **Tingimus:** kõneleja rühm. „95 protsenti täpne" kehtib kuulja kõne sees; sama süsteem on kurdi kõneleja jaoks iga teise sõna valesti kuulmine.
- **Omaniku olek:** süsteemide omanikud on ainus tunnistaja oma täpsusarvu kohta; sõltumatu uuring mõõtis sama süsteemi teise rühma peal. Omanik ei valetanud, ta valis rühma.
- **Tõendi liik:** eelretsenseeritud ajakirjaartikkel (*Laryngoscope* 2025), väike korpus, neli süsteemi korraga.

**Teooria:** Ligipääsetavuse lubadus ja mõõtmise rühm on sama asi kahes keeles: toode lubab kaasamist, mõõtmine kaasab ainult neid, kes juba sobivad. Tingimuse väli näitab seda ilma süüdistuseta: arv on õige, rühm on kitsas.

## 4. Linnutuvastus Merlin: kaks telefoni ei nõustu 57 protsenti — tingimus on seade

**Fakt:** 144 paarikaupa punktloendusel Maine'i rannikumetsas (2023, avaldatud 2025) leidsid inimesed 382 tuvastust, Merlin Sound ID 222 — inimesed 72 protsenti rohkem. Täpsus nime ütlemisel oli lähedane: inimesed 92 protsenti, Merlin 86 protsenti. Merlin nimetas 12 liiki, keda ei olnud, ja leidis 4 liiki, mille inimesed vahele jätsid. Kaks telefoni kõrvuti sama rakendusega andsid erineva liiginimekirja 57 protsendil loendustest.

- **Tingimus:** seade, mikrofon ja asukoht, lisaks kaugus ja müra. Sama mudel, sama mets, sama hetk — eri telefon, eri vastus.
- **Omaniku olek:** rakenduse omanik (Cornell Lab) ütleb kasutuse arve (1,36 miljardit tuvastust 2025); täpsuse mõõtsid sõltumatud uurijad välitööl. Kaks tunnistajat, kaks eri asja: kasutus ja õigsus.
- **Tõendi liik:** eelretsenseeritud välitöö (*Ornithological Applications* 2025), üks mets, üks aastaaeg.

**Loogika-tuletus:** Täpsus 86 protsenti ja tuvastuste arv 222 on eri arvud sama nime all, nagu liustiku klass ja serv. Uus on seadme tingimus: mudeli nimi ei ole mõõtmise ühik, telefon on. Atlase kaart, mis ütleb ainult mudeli nime, jätab poole tingimusest maha.

## 5. Vesimärk tekstis: ümbersõnastamine kustutab 98,3 protsenti — tingimus on rünnak

**Fakt:** Kolme LLM-vesimärgi hindamisel (KGW, Unigram, SynthID-Texti MarkLLM teostus) kaotasid tähendust säilitava ümbersõnastamise järel vesimärgi kõik algselt tuvastatud KGW ja Unigram tekstid (100 protsenti) ja 98,3 protsenti SynthID tekstidest; 846 kehtivat ümbersõnastamist. Enne rünnakutki oli vale-negatiivsete määr 70–83 protsenti ja SynthID seadistus märgistas 5,4 protsenti ümbersõnastatud inimtekstidest AI-tekstiks.

- **Tingimus:** ümbersõnastamine ja algne tuvastus. 98,3 protsenti on tingimuslik arv: ainult nende tekstide kohta, mis enne rünnakut üldse tuvastati, ja enamik kukkus ebakindlasse tsooni, mitte ei kaotanud signaali täielikult.
- **Omaniku olek:** vesimärgi omanik (Google) ütleb oma toote kohta leebe ümbersõnastamise taluvust; sõltumatud uurijad testisid avatud teostust, mitte toodet ennast. Omanik ja mõõtja mõõtsid eri asja ja mõlemad arvud võivad korraga kehtida.
- **Tõendi liik:** eeltrükk (arXiv, AIES 2026 esitatud), mitte kohtu ega standardi otsus. Dauberti kriteeriumid on raam, mitte kohtuotsus selle vesimärgi kohta.

**Loogika-tuletus:** See nurk pöörab sünteesi 21 teooria ümber: siin ei jäta turundus tingimust maha, siin võib kriitika tingimuse maha jätta. „98,3 protsenti kustub" ilma sõnadeta „algselt tuvastatud" ja „ebakindel tsoon" on sama viga kui „kuni 48 protsenti" ilma parima kliendita. Tingimuse reegel kehtib mõlemale poolele või ei kehti üldse.

## 6. Embrüo valik IVF-is: AUC 0,85–0,96, rasedus sama — tingimus on tulemuse liik

**Fakt:** Juhuslikustatud katses 14 kliinikus ja 1 066 patsiendil valis süvaõppe süsteem sama embrüo kui embrüoloog 65,8 protsendil juhtudest; kliiniline rasedus oli AI valikul 46,5 protsenti ja embrüoloogi valikul 48,2 protsenti, erinevus ei olnud statistiliselt kindel ja mittehalvemust ei tõestatud. Metaanalüüsis oli AI ja tavavaliku raseduse suhe 0,99 (95 protsenti usaldusvahemik 0,87–1,12), kuigi ennustusmudelite AUC oli 0,85–0,96. AI oli umbes kümme korda kiirem (21,3 vs 208,3 sekundit).

- **Tingimus:** tulemuse liik. Ennustuse AUC kehtib järjestamise kohta tagantjärele andmetes; rasedus ja elussünd on teine küsimus ja seal võitu ei ole mõõdetud.
- **Omaniku olek:** süsteemi arendajad on katse autorid, aga katse oli juhuslikustatud ja kahekordselt pime; teine tunnistaja on metaanalüüs kümne uuringuga. Omanik mõõtis ausalt ja sai nulli.
- **Tõendi liik:** juhuslikustatud katse (*Nature Medicine* 2024) ja metaanalüüs (2026), atlase tugevaim tõendi liik selles pakis.

**Loogika-tuletus:** Kiirus on päris võit ja rasedus on null; pealkiri valib tavaliselt kolmanda arvu, AUC, mis kõlab nagu rasedus. Tingimuse väli sunnib kirjutama, mille kohta arv on, enne kui arv tohib rääkida.

## 7. Orkaani prognoos: teekond võidab, tugevus mitte — tingimus on bassein ja horisont

**Fakt:** USA Riikliku Orkaanikeskuse (NHC) 2025. aasta hooaja kontrollis oli Google DeepMindi mudel (GDMI) Atlandi basseinil 12–72 tunni teekonna prognoosis veidi parem kui keskuse ametlik prognoos (72 tunni keskmine viga 66,5 vs 81,4 meremiili, 103 prognoosi), viie päeva peal umbes võrdne (173,1 vs 168,5). Tugevuse prognoos oli umbes võrdne; kiiresti tugevnevate tormide peal olid inimesed paremad. Mudel ei olnud hooaja kahe esimese tormi ajal saadaval ja need jäid võrdlusest välja.

- **Tingimus:** bassein, horisont, ülesanne (teekond vs tugevus) ja hooaeg. Üks hooaeg on üks hooaeg; kahe esimese tormi väljajätmine on tingimus, mis on algallikas kirjas.
- **Omaniku olek:** omanik (Google) ei ole ainus tunnistaja: NHC, kelle ametlikku prognoosi mudel võitis, mõõtis ise ja avaldas oma kaotuse. See on atlase parim omaniku olek: kaotaja on mõõtja.
- **Tõendi liik:** operatiivne kontrolliaruanne (NHC Forecast Verification Report 2025), mitte artikkel ega pressiteade. Ilm kontrollib ennast iga päev (fail 49 sild).

**Teooria:** Kus kontroll on kiire, odav ja kaotaja avaldab ise, seal tingimus ei kao pealkirjast ära, sest kontrolliaruanne on pealkirjast tugevam. Tingimuse mahajätmine õitseb seal, kus kontroll on aeglane või omanik on ainus tunnistaja.

## 8. Tulekahjukaamerad Californias: 636 enne 911 kõnet — tingimus puudub algallikas

**Fakt:** CAL FIRE-i arvu järgi leidsid ALERTCalifornia AI-kaamerad 2024. aastal 1 668 tulekahju 7 553-st nende jurisdiktsioonis ja 636 neist (38 protsenti leitud tulekahjudest, umbes 8 protsenti kõigist) enne 911 kõnet. 2025. aasta kohta ütleb programmi juht umbes 3 600 juhtumit ja üle poole enne 911 kõnet. Valehäire määra, möödalastud tulekahjude määra ega keskmist säästetud aega ei ole avaldatud; sõltumatut auditit ei ole leitud. Kaamerad ei näe läbi mägede ega kanjonipõhja.

- **Tingimus:** **puudub algallikas.** Nimetaja on olemas (7 553), aga valehäire, loendamise meetod ja „enne 911" kontrollimise viis puuduvad. See on paki ainus nurk, kus tingimust ei saa algallikast täita.
- **Omaniku olek:** omanik on ainus tunnistaja. Arvud tulevad süsteemi käitajalt (CAL FIRE ja UC San Diego) ja müüja pressiteatest; keegi teine ei ole sama asja mõõtnud.
- **Tõendi liik:** käitaja ütlus ajakirjanduses ja juhtumiuuring, mitte kontrolliaruanne ega uuring.

**Loogika-tuletus:** 38 protsenti ja 8 protsenti on sama arv kahe nimetajaga, nagu faili 93 nimetaja liik õpetas. Uus on see, et tingimuse väli jääb siin ausalt tühjaks ka pärast algallika lugemist. Sünteesi 21 ennustus pidas: tingimuseta arv algallikas on kõige ohtlikum, sest lugeja ei saa seda ise parandada — ta saab ainult silti alandada. Selle nurga silt on Tõenäoline, mitte Fakt, kuigi arv on käitaja enda oma.

## Loendus ja mis sellest saab

**Fakt:** Kaheksast nurgast seitsmel on tingimus algallikas olemas (faas, viipeja, kõneleja rühm, seade, rünnak, tulemuse liik, bassein/horisont) ja ühel puudub (tulekahjukaamerad). Omanik on ainus tunnistaja ühel nurgal (tulekahjukaamerad) ja osaliselt ühel (ravimite loenduse reegel). Tõendi liik ulatub juhuslikustatud katsest ja operatiivsest kontrolliaruandest eeltrüki ja käitaja ütluseni.

**Loogika-tuletus:** Sünteesi 21 teooria peab selle paki peal, aga täpsustub. Tingimus ei kao tavaliselt algallikast, ta kaob pealkirjast; portaali tingimuse väli on seega täidetav töö, mitte lootusetu. Erand on käitaja ütlus ilma auditita: seal ei ole tingimust kuskilt võtta ja õige vastus on silt Tõenäoline pluss tühi väli, mis näitab lugejale täpselt, mida ei teata. Tõendi liik läheb tekstis iga nurga juurde ja kaduma ta ei läinud; välja küsimus jääb kontrollkäigule 23.

**Teooria:** Kaotaja-mõõtja (NHC) ja omanik-mõõtja (CAL FIRE) on sama skaala kaks otsa. Atlase omaniku oleku väli peaks neid eristama ühe sõnaga, sest lugeja usaldus peaks liikuma koos sellega, kes kaotas.

## Kuumad leiud sellest käigust

1. **Fakt:** Viipekeele tõlke skoor kukub 21,44 pealt 3,59 peale, kui testis on uus viipeja. Miks oluline: mudel õppis inimest, mitte keelt, ja tingimus oli algallikas olemas — pealkiri jättis selle maha.
2. **Fakt:** Kaks telefoni sama linnurakendusega ei nõustu 57 protsendil loendustest. Miks oluline: mõõtmise ühik ei ole mudeli nimi, vaid seade; kaardi tingimus peab seda ütlema.
3. **Loogika-tuletus:** Tingimus puudub algallikas ühel nurgal kaheksast (tulekahjukaamerad, omanik ainus tunnistaja, valehäire avaldamata). Miks oluline: sünteesi 21 teooria peab ja erand on nimetatud; tühi tingimuse väli on seal aus vastus, mitte puudus.
4. **Fakt:** NHC avaldas ise aruande, kus AI-mudel võitis tema ametlikku prognoosi teekonnal 12–72 tundi. Miks oluline: kaotaja kui mõõtja on atlase tugevaim omaniku olek ja silt võib olla Fakt.

## Järgmine järjekord (uuendatud 2026-12-16 21:30 EET, Muse)

1. **Agendikoodi stenogramm ja muudatusettepanekute tähtaeg** — ametlik protokoll: kas tingimuse, maksja ja eesmärgi kohta küsiti.
2. **TI-Hüppe suure uuringu tulemused** — kui avaldatakse 2026 lõpuks: tingimus, omaniku olek ja tõendi liik kohe.
3. **Kontrollkäik 23** — far-out 22 nõrgad arvud algallikast (ravimite loenduse reegel, vesimärgi eeltrükk vs toode, tulekahjukaamerate valehäire otsing teise nurga alt) ja tingimuse välja täitmine vanadel kaartidel ainult algallika pealt.
4. **Süntees 22** — kas tõendi liik vajab oma välja ja kas kaotaja-mõõtja on omaniku oleku seitsmes väärtus.

Avaldamine on Marguse otsus; prototüüp ei ole üles pandud.

## Allikad (kontrollitud 2026-12-16 browser.search abil)

- Agendikood: kogulugu.ee ja Riigikogu eelinfo, ametlik stenogramm leidmata: https://kogulugu.ee/en ja https://www.riigikogu.ee/pressiteated/riigikogu-eelinfo-kolmapaevaks-16-detsembriks-3/
- TI-Hüpe: üle 9 000 õpilase, tulemused 2026 lõpuks: https://www.cedefop.europa.eu/pl/news/estonia-ai-leap-expands-vocational-education
- AI-ravimid I/II faas, 117 ravimit, heakskiitu ei ole: https://proteiniq.io/guides/ai-drug-discovery-statistics ja https://ijpsdronline.com/index.php/journal/article/view/11145
- Viipekeele tõlge, viipejast sõltumatu hindamine, BLEU-4 21,44 kuni 3,59: https://aclanthology.org/2025.findings-emnlp.997.pdf
- Kõnetuvastus kurtide kõnel, WER 52,6 vs 5,0 protsenti: https://pubmed.ncbi.nlm.nih.gov/39157956/
- Merlin Sound ID, 144 loendust, 57 protsenti seadmete lahknemist: https://www.gonm.org/public/ACTUALITES/2026/duaf049.pdf
- Vesimärk ja ümbersõnastamine, 98,3 protsenti tingimuslikult, eeltrükk: https://arxiv.org/abs/2607.16010
- Embrüo valik, juhuslikustatud katse ja metaanalüüs RR 0,99: https://www.unsw.edu.au/newsroom/news/2024/08/can-ai-pick-ivf-embryos-as-well-as-humans ja https://pubmed.ncbi.nlm.nih.gov/42914619/
- Orkaan, NHC 2025 kontroll, GDMI teekond 66,5 vs 81,4 meremiili: https://rammb2.cira.colostate.edu/weekly/new-publication/ ja https://itsbetterwithai.com/blog/google-ai-hurricane-model/
- Tulekahjukaamerad, 1 668/7 553 ja 636 enne 911, valehäire avaldamata: https://phys.org/news/2025-09-ai-cameras-wildfires-california-humans.pdf ja https://www.marluc.co.uk/case-studies/calfire-alertcalifornia-wildfire-detection
- Failid 49, 58, 84, 93, 97–99 samas kaustas: ilm ja kontroll, MASAI, viipekeel, nimetaja liik, tingimus ja omaniku olekud. Vastuolu korral kehtib fail 99 skeemi osas ja see fail far-out 22 arvude osas kuni kontrollkäiguni 23.

*Uuendatud: 2026-12-16 21:30 EET käik, Muse. Fail lisandus, `kaardid.json` ja portaal uuendatakse vana koopiaga, midagi ei kustutatud ega üle kirjutatud.*
