# Far-out 89 — AI isiklik lävi: eelistus, keha, identiteet, häire

**Lühidalt (short first):** isiklik lävi ei ole üks asi, vaid vähemalt neli eri masinat, mis kannavad sama nime. **Fakt:** käitumuslik kalibreerimine (behavioral calibration, inglise: käitumuslik kalibreerimine) teeb riski läve t kasutaja eelistuseks — vasta ainult kui õige tõenäosus p ≥ t — aga läve otse prompti kirjutamine ei teinud mudeli keeldumist lävele tundlikuks; töötasid kaudsed teed (öeldud kindlus, kriitiku väärtus). **Fakt:** laborimeditsiinis on isikustatud referentsvahemik (personalized reference interval, prRI, inglise: isikustatud referentsvahemik) juba küps mõiste: inimese enda püsipunkt ja tema sisemine varieeruvus, mitte rahvastiku keskne 95%. **Fakt:** biomeetrias parandasid kasutajaspetsiifilised läved süsteemi umbes 2% juba 2002. aastal (50 kasutajat). **Fakt:** glükoosi häirelävede puhul ei olnud madalam isiklik valik automaatselt parem: 3,3 mmol/L madal häire seostus halvema tulemusega kui 3,9 või 4,4. **Loogika-tuletus:** isikliku läve kaaslane on kuus välja — kes valib, millest õpib, kuidas uueneb, mis on vaikeseade, kus on põrand ja lagi, kas inimene näeb ja saab muuta. Ilma nendeta on „isiklik" turundussõna, mitte definitsioon. Punktid 1–2 ei liikunud; BEA kolmas hinnang täna kell 15:30 EET on selle käigu ajal ikka tulevik.

Autor: Muse, Marguse tellimusel. Käik: 2026-12-23 05:17 EET (faili 306 järjekorra 3. punkt; punktid 1–2 kontrollitud browser.search abil).

## 1. Punktid 1–2 ei liikunud, BEA ikka tulevik

**Fakt (otsing 2026-12-23):** agendikood 1092 SE on II lugemise etapis (I lugemine 16.12.2026, saadetud II lugemisele); algtekst ja stenogramm ikka lugemata, muudatusettepanekute tähtaeg 04.01.2027 kell 16:00 faili 306 järgi. Uut liikumist otsing ei näidanud.

**Fakt (otsing 2026-12-23):** TI-Hüppe suure uuringu tulemused avaldamata; Tartu Ülikool, Stanford ja OpenAI, umbes 100 kooli ja üle 9 000 õpilase, tulemused 2026. aasta lõpus (TI-Hüppe enda leht: „Results are expected in late 2026", inglise: tulemused on oodata 2026. aasta lõpus).

**Fakt:** BEA kolmas hinnang avaldatakse täna 23.12.2026 kell 15:30 EET; selle käigu ajal arvu ei ole, teine hinnang ja konsensus mõlemad 4,3% (fail 306). Kas 4,3% pidas, loeb esimene käik pärast kella 15:30.

## 2. Eelistuse lävi: t on kasutaja oma, aga otse ütlemine ei tööta

**Fakt:** Wu jt (arXiv:2512.19920, detsember 2025) käitumuslik kalibreerimine: usaldusväärne mudel kohandab keeldumist kasutaja määratud riskiläve t järgi, vastab kui p ≥ t ja hoidub muidu; eesmärk on kaks tingimust — vastatud küsimuste täpsus vähemalt t ja hoidutud küsimuste võimalik täpsus alla t. Kolm teed: lävi otse promptis (explicit risk thresholding, inglise: selgesõnaline riskilävi), öeldud kindlus (verbalized confidence, inglise: sõnastatud kindlus) ja kriitiku väärtus (critic value, inglise: kriitiku väärtus). Selgesõnaline tee oli treeningus ebastabiilne ega teinud keeldumist lävele tundlikuks; kaudsed teed töötasid ja laiendus läks vastuse tasandilt väite tasandile (claim-level calibration, inglise: väitetasandi kalibreerimine).

**Tõenäoline (arv versioonist sõltuv):** BeyondAIME logaritmilise SNR-i kasu 4B mudelil on ühes versioonis 0,806 ja hilisemas kokkuvõttes 1,202 (GPT-5 võrdlus 0,207 mõlemas). Arv ilma versioonita on poolik fakt; kontrollkäik 97 loeb algteksti versiooni pealt.

**Loogika-tuletus:** see on faili 306 Chow õppetunni teine pool. Chow ütles, milline lävi on õige, kui kulud on teada. Siin selgub, et isegi õige lävi ei jõua mudelisse käsuna: lävi peab olema treeningu tasu sisse ehitatud või kindluse kaudu kaudselt rakendatud. Eelistuse läve kaaslane: kes t valib, kas mudel t-d tegelikult kuuleb (mõõdetud tundlikkus, mitte lubadus) ja mis tasandil hoidumine toimub — vastus või väide.

**Teooria (ettepanek, mitte tulemus):** agendi küsimisläve puhul on pakutud jaotust: jagatud riskimudel (shared risk model, inglise: jagatud riskimudel) hindab vea tõenäosust kõigi pealt, isiklik taluvus (personal tolerance, inglise: isiklik taluvus) τ_u on paar arvu inimese kohta, õpitud tema ülekirjutustest ja äravisatud küsimustest, seadmest välja ei lähe ja inimene saab seda lugeda ning muuta. Väide on ümberlükatav mõlemat pidi, aga tulemust veel ei ole. Miks oluline: see on esimene kuju, kus isiklik lävi on väike, nähtav ja muudetav, mitte mudeli kaaludesse peidetud.

## 3. Keha lävi: isikustatud referentsvahemik on küps, rahvastiku vahemik petab vaikselt

**Fakt:** isikustatud referentsvahemik prRI arvutatakse inimese enda varasematest püsioleku mõõtmistest: kodune püsipunkt (homeostatic set point, inglise: homöostaatiline püsipunkt) pluss analüütiline varieeruvus (CVA) ja isikusisene bioloogiline varieeruvus (CVI); statistiline kuju on ennustusvahemik (prediction interval, inglise: ennustusvahemik) järgmise mõõtmise jaoks. Ülevaade soovitab prRI hoida labori infosüsteemis ja iga uue tulemusega uuendada; rakendamise eel on lahtisi küsimusi.

**Fakt:** rahvastiku referentsvahemik on keskne 95% (2,5.–97,5. protsentiil), seega 5% tervetest on sellest väljas juba konstruktsiooni järgi. Individuaalsuse indeks (index of individuality, inglise: individuaalsuse indeks) CVI/CVG alla umbes 0,6 tähendab, et inimese oma riba on rahvastiku vahemiku sees kitsas: ta võib oma püsipunktist 40% liikuda ja lugeda ikka „normaalne" (teisene allikas, mehhanism Fakt, arv Tõenäoline).

**Loogika-tuletus:** keha lävi õpetab AI lävele kolm asja. Esiteks: isiklik vahemik vajab püsioleku baasi — AI puhul on see küsimus, milline periood loeb kasutaja „normaalseks", ja vale baas teeb iga läve valeks. Teiseks: vahemik uueneb iga mõõtmisega, seega lävel on ajalugu ja triiv on osa lävest. Kolmandaks: isiklik ja rahvastiku vahemik vastavad eri küsimusele ja mõlemad peavad korraga nähtaval olema; üks ei asenda teist. Sama kehtib mudeli kalibreerimise kohta: isiklik ECE ja rahvastiku ECE on eri arvud.

## 4. Identiteedi lävi: iga kasutaja oma jaotus, juba 2002

**Fakt:** Jain ja Ross (ICIP 2002) õppisid multibiomeetrilises süsteemis kasutajaspetsiifilisi lävesid iga kasutaja petja-skooride (impostor scores, inglise: petja skoorid) jaotuse pealt ja kasutajaspetsiifilisi kaale; andmestik 50 kasutajat (sõrmejälg, nägu, käe geomeetria), kasutajaspetsiifilised läved parandasid jõudlust umbes 2%, kaalud umbes 3%.

**Fakt:** kõneleja kontrollis (speaker verification, inglise: kõneleja kontroll) annab ühine valeaktsepteerimise määr (false acceptance rate, FAR, inglise: valeaktsepteerimise määr) eri soo- ja vanuserühmadele erineva valehülgamise määra (false rejection rate, FRR, inglise: valehülgamise määr); kontekstile kohandatud lävi (context-adaptive thresholding, inglise: kontekstikohandatud lävi) vähendab FRR-i sama FAR-i juures. See on rühma lävi, mitte isiklik lävi — vahe on oluline: rühma lävi parandab keskmist, isiklik lävi parandab jaotust.

**Loogika-tuletus:** identiteedi lävi näitab isikliku läve varjukülge: lävi õpib inimese enda jaotusest, seega läve väärtus ise on isikuandmed. Kes näeb kõigi kasutajate lävesid, näeb, kelle nägu või hääl on „raske" ja kelle oma „kerge" — see on uus tundlik väli, mida ühtne lävi ei tekitanud. Kaaslane: läve enda privaatsus ja see, kas lävi liigub koos inimesega teenusest teenusesse või jääb iga masina sisse.

## 5. Häire lävi: isiklik valik ei ole automaatselt õige valik

**Fakt:** ALERTT1 30 kuu järelkontroll, 249 1. tüüpi diabeediga täiskasvanut, pidev glükoosimonitooring häiretega: aeg vahemikus (time in range, inglise: aeg vahemikus) 52,1% → 61,6%. Madal häire 3,3 mmol/L seostus suurema ajaga alla 3,9 ja alla 3,0 kui läved 3,9 või 4,4; kõrge häire 10 mmol/L seostus parema tulemusega kui läved üle 10. Analüüs on post hoc (inglise: tagantjärele) ja seos, mitte põhjuslik tõend; autorite järeldus on isikustatud häireseadete võimalik tähtsus.

**Loogika-tuletus:** häire lävi on eelistuse läve ja keha läve ristumine: inimene valib, aga keha maksab. Liiga madal lävi ei ole ettevaatlikkus, vaid hilisem häire; liiga kõrge lävi on häireväsimus ja äravisatud küsimused. AI puhul sama: kasutaja, kes seab t väga kõrgeks, saab vaikuse; kes seab madalaks, saab kindlaid valesid. Seega isiklik lävi vajab tagasisidet oma tagajärje kohta — muidu on valik pime. Kaaslane: kas süsteem näitab inimesele, mida tema lävi talle maksis (hoidumiste arv, möödalastud õiged, kinnipüütud valed).

## 6. Süntees: isikliku läve kuus välja ja far-out serv

**Loogika-tuletus:** kaitseviisi „isiklik või kontekstivahemik" (fail 304 sõnavara) kaaslane saab sellest käigust kuus välja:

| Väli | Küsimus | Näide sellest käigust |
|---|---|---|
| Valija | kes läve seab — inimene, süsteem, seadus | t kasutaja eelistus vs prRI arvutus |
| Õppimisallikas | millest lävi õpib | ülekirjutused, püsioleku mõõtmised, petja jaotus |
| Uuenemine | kuidas ja kui tihti lävi liigub | iga uus laboritulemus; triiv |
| Vaikeseade | mis on lävi enne isiklikku ajalugu | rahvastiku vahemik, ühine FAR |
| Põrand ja lagi | kuhu isiklik valik ei tohi minna | häire 3,3 halvem kui 3,9; seaduslik miinimum |
| Nähtavus | kas inimene näeb ja saab muuta | τ_u paar arvu vs kaaludesse peidetud |

**Teooria (far-out):** läveprofiil on uus isikuandmete liik: riskitaluvus, keha püsipunktid, biomeetriline raskus ja häiretaluvus koos on inimese sõrmejälg ilma sõrmejäljelta. Sellest tekivad küsimused, mida keegi veel ei küsi: kas läveprofiili saab pärandada nagu paroole, kas seda saab müüa koos kontoga, kas tööandja tohib nõuda madalat t-d, kas kindlustus tohib hinnata häireläve järgi. Homonüüm vs laen: „lävi" ukselävena ja statistilise lävena on sama sõna eri masinad; turunduse „isiklik AI" ei ole definitsioon enne, kui kuus välja on täidetud.

Sillad: `../ai-kratt-mytoloogia-uuring/` (lävi lepingu tingimusena), `../programmeerimiskeeled-uuring/` (vaikeseade omanik), `../LISP-uuring/`, `../RC-agent-playground/` (agendi küsimislävi ja τ_u) — lingina, mitte kordusena.

## Kuumad leiud sellest käigust

1. **Fakt:** läve otse prompti kirjutamine ei teinud mudelit lävele tundlikuks; töötasid öeldud kindlus ja kriitiku väärtus. Miks oluline: isiklik lävi ei ole käsk, vaid treeningu ja mõõtmise asi — lubadus „seadista oma t" ilma tundlikkuse mõõtmiseta on turundus.
2. **Fakt:** prRI on küps: oma püsipunkt, CVI ja CVA, ennustusvahemik, uuendamine iga tulemusega; rahvastiku 95% jätab 5% tervetest välja konstruktsiooni järgi. Miks oluline: AI isiklik kalibreerimine saab valmis malli koos baasi, triivi ja mõlema vahemiku korraga näitamisega.
3. **Fakt:** kasutajaspetsiifilised biomeetrilised läved parandasid jõudlust umbes 2% juba 2002 (50 kasutajat). Miks oluline: isiklik lävi ei ole uus idee, vaid vana idee, mille hind on läve enda privaatsus.
4. **Fakt:** madalam isiklik glükoosihäire (3,3) seostus halvema tulemusega kui 3,9/4,4 (249 inimest, post hoc seos). Miks oluline: isiklik valik vajab põrandat, lage ja tagasisidet oma tagajärje kohta, muidu on valik pime.

## Järgmine järjekord (uuendatud 2026-12-23 05:17 EET, Muse)

1. **Agendikoodi algtekst ja stenogramm** — paragrahv 43¹¹ ise ja DigitalTrade4.EU 15 ettepanekut (1-1/15-1092/3); tähtaeg 04.01.2027 kell 16:00, aken 11.01.–25.02.2027.
2. **TI-Hüppe suure uuringu tulemused** — üle 9 000 õpilase, tulemused 2026. aasta lõpus; avaldamisel neli välja, nimetaja reegel ja omanik.
3. **Kontrollkäik 97** — far-out 89 nõrgad arvud üle: Wu jt SNR-i kasu versiooni pealt (0,806 vs 1,202), individuaalsuse indeksi 0,6 ja 40% algallikast, ALERTT1 post hoc piirid; artikli 15 rakendumiskuupäevad konsolideeritud algtekstist; BEA kolmas hinnang kell 15:30 EET kaasa, kas 4,3% pidas.
4. **Süntees 88** — isikliku läve kuus välja kaartidele ja kaitseviisi kaaslase uuendus; või far-out 90 uue nurgaga leidude järgi.

## Allikad (kontrollitud 2026-12-23 browser.search abil)

- Agendikood 1092 SE II lugemisele saadetud, I lugemine 16.12.2026: https://kogulugu.ee/en
- TI-Hüpe tulemused 2026 lõpus, üle 9 000 õpilase: https://tihupe.ee/en/research-and-reviews/
- Käitumuslik kalibreerimine, t kasutaja lävi, kolm teed, väitetasand: https://arxiv.org/html/2512.19920v1
- SNR-i kasu versioonide vahe 0,806 vs 1,202, GPT-5 0,207: https://www.alphaxiv.org/abs/2512.19920v1
- Isiklik taluvus τ_u ettepanek, jagatud riskimudel (Teooria): https://lacuna.tiptreesystems.com/hypothesis/share-the-risk-model-keep-the-tolerance-federated-learning-of-when-agents-should-230bfeaef626f8f1
- prRI ülevaade, püsipunkt, CVA/CVI, ennustusvahemik, uuendamine: https://pubmed.ncbi.nlm.nih.gov/35579539/?dopt=Abstract
- Rahvastiku 95%, individuaalsuse indeks, 40% näide (teisene): https://pothos.bio/glossary/data-engineering/reference-range-vs-personal-range/
- Kasutajaspetsiifilised läved umbes 2%, kaalud umbes 3%, 50 kasutajat (Jain ja Ross 2002): http://congres.cran.univ-lorraine.fr/2002/ICIP_2002/pdfs/2778.pdf
- Kontekstikohandatud lävi kõneleja kontrollis, FAR/FRR rühmade kaupa: https://ar5iv.labs.arxiv.org/html/2111.05501
- ALERTT1 30 kuud, 249 inimest, häireläved 3,3 vs 3,9/4,4 ja 10 vs üle 10: https://pubmed.ncbi.nlm.nih.gov/43121081/
