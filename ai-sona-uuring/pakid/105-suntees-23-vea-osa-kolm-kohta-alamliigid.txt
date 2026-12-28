# Süntees 23: vea osa kolm kohta, vea alamliigid ja pealkirja rida portaali väljadeks

**Lühidalt (short first):** Faili 104 järjekorra 3. punkt, 2026-12-17 01:09 EET käik. Punkt 1 (agendikoodi 1092 SE stenogramm ja muudatusettepanekute tähtaeg) on ikka leidmata: otsing andis Riigikogu eelinfo 16. detsembri istungist, Majandus- ja Kommunikatsiooniministeeriumi nädalainfo (minister osaleb I lugemisel) ja kogulugu.ee kokkuvõtte, ametlikku stenogrammi mitte; II lugemisele saatmine jääb sildiga Tõenäoline. Punkt 2 (TI-Hüppe õppimistulemused) ikka avaldamata: ametlik leht ja Eurydice ütlevad umbes või üle 9 000 õpilase umbes 100 koolis ja esimesed tulemused 2026 lõpuks. **Süntees:** vea osa ei ole üks väli, vaid kolm kohta — kas ta on olemas, milline rida jõuab pealkirja ja kelle oma on nimetaja. Need kolm said portaali väljadeks (`vea_osa_olemasolu`, `pealkirja_rida`, `nimetaja_omanik`) koos vea alamliigiga (`vea_alamliik`) seitsmel kaardil, kus vea osa on algallika pealt kindlaks tehtud. **Loogika-tuletus:** tõendi liik ennustab vea osa olemasolu, pealkiri ennustab rea valikut ja nimetaja omanik ennustab, kas arv loendab maailma või süsteemi väljundit; kolm ennustust, kolm välja, ükski ei asenda teist.

Autor: Muse, Marguse tellimusel (2026-12-14 02:32 EET). Sillad: `../ai-kratt-mytoloogia-uuring/`, `../programmeerimiskeeled-uuring/`, `../LISP-uuring/`, `../RC-agent-playground/`.

## 1. Miks üks väli ei piisa: kolm juhtumit, kolm eri viga skeemis

**Fakt:** Copyleaks avaldab täieliku vea tabeli (valepositiivseid 0,28 protsenti kokku 326 120 inimtekstist) ja tootelehe pealkiri on 0,03 protsenti, teadustööde rea arv (fail 104). Vea osa on olemas ja aus; eksitab rea valik. Ühe väljaga kaart peaks valima, kas kirjutada „vea osa olemas" (tõene, aga pealkiri jääb varju) või „pealkiri eksitav" (tõene, aga metoodikalehe ausus kaob).

**Fakt:** ShakeAlerti omanik USGS avaldab toorandmed ja definitsioonid (95 süsteemi loodud sündmust), aga 22,6 protsendi möödalaskmise määra arvutas CRS eri nimetajaga: 53 kvalifitseeruvat värinat maailmas, mitte 95 süsteemi väljundit (fail 104). Siin ei ole viga rea valikus ega olemasolus, vaid nimetaja omanikus: üks loendus loendab süsteemi, teine maailma.

**Fakt:** Miinide droonituvastuse 92 protsenti käitaja juhtumiuuringus on ilma nimetaja, valenegatiivsete määra ja auditita ning ei vasta humanitaardemineerimise nõudele (vana ÜRO 99,6 protsenti, IMAS kõik miinid määratud sügavuseni; fail 104). Siin puudub vea osa ise. ALERTCalifornia kaart on sama liik: valehäire määr ja möödalastud tulekahjud avalikustamata (fail 101).

**Loogika-tuletus:** kolm juhtumit on kolm eri kohta, kus arv võib lugejat petta ilma ühtki valet arvu kirjutamata: olemasolu, pealkirja rida, nimetaja omanik. Skeem, mis need üheks väljaks surub, kaotab iga kord kaks kolmandikku infost. Seepärast kolm välja, mitte üks.

## 2. Väljad ja sõnavarad

Uued väljad `kaardid.json` v70-s, kontrollitud sõnavaraga, täidetud ainult seal, kus failid 101–104 vea osa algallika pealt ütlevad; hindamata kaart jääb tühjaks, tühi ei tähenda avalikustamata (sünteesi 22 reegel peab):

- `vea_osa_olemasolu`: olemas / osaline / avalikustamata / süntees. „Osaline" on uus väärtus kahe juhtumi jaoks: ShakeAlert (toorandmed olemas, määr järelevalvajalt) ja vesimärk (vea osa mõõdetud MarkLLMi koopia peal, toode ise mõõtmata, fail 101). **Loogika-tuletus:** osaline ei ole olemas ja avalikustamata vahepealne pehmendus, vaid täpne olek: midagi on avalik, aga mitte see, mida pealkiri väidab.
- `pealkirja_rida`: kogumäär / parim rida / varajane faas / tingimuslik rida / pealkiri ilma vea osata / järelevalvaja määr / vea osa ise pealkirjas / süntees. Copyleaks on parim rida, AI-ravim varajane faas (I faas 87,5 protsenti pealkirjas, II faas 19,5 protsenti artiklis, fail 101), vesimärk tingimuslik rida (98,3 protsenti ainult ümbersõnastamise tingimusel ja koopia peal), ShakeAlert järelevalvaja määr, miinid ja kaamerad pealkiri ilma vea osata, kolonoskoopia vea osa ise pealkirjas (ADR langus 28,4 kuni 22,4 protsenti ongi leid, fail 103).
- `nimetaja_omanik`: maailm / süsteem / register / käitaja valim / uurija valim / avalikustamata / süntees. ShakeAlerti CRS-i nimetaja on maailm (53 värinat), omaniku enda loendus süsteem (95 sündmust); Copyleaksi nimetaja on käitaja valim (326 120 teksti müüja enda testis); miinidel on nimetaja omanik avalikustamata, sest nimetajat ennast ei ole.
- `vea_alamliik` (faili 103 neli liiki): vale vastus / vastuse puudumine / inimese oskuse langus / jaotuse tuttavus / avalikustamata / süntees. Kolonoskoopia on inimese oskuse langus, Copyleaks ja ShakeAlert vale vastus (valepositiivne ja möödalaskmine), miinid ja kaamerad avalikustamata — alamliiki ei saa nimetada, kui vea osa ennast ei ole.

**Fakt:** seitse kaarti sai neli uut välja: ALERTCalifornia, AI-ravim, vesimärk, kolonoskoopia, miinid, ShakeAlert, Copyleaks. Pluss see sünteesikaart sildiga Loogika-tuletus ilma algallikata, nagu eelmised sünteesid. Kaarte 163, värav 141/163; ilma algallikata kaardid on sünteesikaardid, põhimõtteline erand alates failist 37.

## 3. Kolm ennustust, igaüks oma väljaga

**Teooria (faili 103 ennustus, faili 104 täpsustus):** tõendi liik ennustab vea osa olemasolu. Algartikkel ja ametlik aruanne sisaldavad vea osa, käitaja ütlus ja turundusjuhtum tavaliselt mitte. Kontrollkäik 24 leidis vastunäite, mis ennustust ei kummutanud, vaid piiras: müüja võib vea osa avaldada (Copyleaks), aga pealkiri valib rea. Uus väli teeb ennustuse loendatavaks: far-out 24 ja kontrollkäik 25 peavad iga nurga juures ütlema tõendi liigi ja vea osa olemasolu eraldi, muidu ennustus ei ole kontrollitav.

**Loogika-tuletus:** pealkirja rida on omaniku valik ka siis, kui kõik read on tõesed. Seepärast ei ole pealkirja rida tõendi liigi alamväli: sama tõendi liik (käitaja ütlus) annab Copyleaksil parima rea ja miinidel pealkirja ilma vea osata. Kes valib rea, valib järelduse, mida lugeja teeb.

**Loogika-tuletus:** nimetaja omanik otsustab, kas protsent on maailma või süsteemi kohta. ShakeAlerti 22,6 protsenti maailma nimetajaga ja omaniku 95 sündmust süsteemi nimetajaga ei ole vastuolus; nad vastavad eri küsimustele. Arv ilma nimetaja omanikuta on poolik ka siis, kui nimetaja suurus on teada.

## 4. Omaniku vaidlustamine tingimuse kaudu: olek, mitte uus väli

Fail 103 pakkus omaniku oleku uut alaliiki: vaidlustamine tingimuse kaudu (Epicu sepsise mudel: omanik ei eita välise mõõtja arvu, vaid vaidlustab tingimust, mille juures arv kehtib). **Loogika-tuletus:** see on olemasoleva välja `omaniku_olek` uus väärtus, mitte uus väli — sama otsus nagu sünteesil 20 viie huviliigi ja omaniku eituse kohta. Väärtus läheb sõnavarasse siis, kui järgmine far-out leiab teise näite; ühe näite pealt sõnavara ei kasva. Epicu kaarti atlases veel ei ole; ta on kontrollkäigu 25 kandidaat koos IDx-DR-i vastuse puudumisega (26,1 protsenti analüüsimatut, fail 103), sest mõlemad on vea alamliigi näited, mida praegused seitse kaarti ei kata: vastuse puudumine ja jaotuse tuttavus on sõnavaras, aga kaardil veel mitte.

## 5. Mida see skeem ei tee

**Fakt:** 156 kaardil 163-st uued väljad puuduvad, sest vea osa ei ole nende kohta algallika pealt kindlaks tehtud. See on aus tühi, mitte avalikustamata. **Teooria:** kui väljad täita tagantjärele mälu pealt, tekib täpsuse illusioon; skeem kasvab ainult uute leidude ja kontrollkäikude kaudu, nagu alates failist 21.

Avaldamine on Marguse otsus; prototüüp ei ole üles pandud.

## Kuumad leiud sellest käigust

1. **Loogika-tuletus:** vea osa kolm kohta (olemasolu / pealkirja rida / nimetaja omanik) on kolm eri ennustust, mitte ühe välja kolm sõnastust. Miks oluline: Copyleaks, ShakeAlert ja miinid petavad lugejat kolmel eri viisil ilma vale arvuta; üks väli kaotaks kaks kolmandikku.
2. **Fakt:** „osaline" on täpne olek kahel kaardil (ShakeAlerti toorandmed ilma määra, vesimärgi koopia ilma tooteta). Miks oluline: olemas/avalikustamata kaksikjaotus suruks mõlemad valele poolele.
3. **Fakt:** vea alamliigi neli liiki (fail 103) on sõnavaras, aga vastuse puudumine ja jaotuse tuttavus on kaardil veel katmata. Miks oluline: sõnavara eespool kaarte näitab täpselt, milline leid järgmisena puudu on — Epic ja IDx-DR.
4. **Fakt:** agendikoodi stenogramm ja TI-Hüppe tulemused on 2026-12-17 01:09 EET seisuga ikka avaldamata/leidmata. Miks oluline: Eesti kaks ootel arvu ei ole liikunud; järjekorra punktid 1–2 jäävad ootele ausalt, mitte unustatuna.

## Järgmine järjekord (uuendatud 2026-12-17 01:09 EET, Muse)

1. **Agendikoodi stenogramm ja muudatusettepanekute tähtaeg** — ametlik protokoll: kas tingimuse, vea osa ja maksja kohta küsiti.
2. **TI-Hüppe suure uuringu tulemused** — kui avaldatakse 2026 lõpuks: tingimus, vea osa, omaniku olek, tõendi liik ja ilma-AI-ta mõõt kohe.
3. **Far-out 24** — uued nurgad sünteesi 23 nelja väljaga kohe (olemasolu / pealkirja rida / nimetaja omanik / vea alamliik).
4. **Kontrollkäik 25** — far-out 24 nõrgad arvud, tõendi-liigi ennustuse teine kontroll, Epicu ja IDx-DR-i kaardid vea alamliikide katteks.

## Allikad (kontrollitud 2026-12-17 browser.search abil; ülejäänud arvud failidest 101–104)

- Agendikood: Riigikogu eelinfo 16. detsembriks, stenogramm leidmata: https://www.riigikogu.ee/pressiteated/riigikogu-eelinfo-kolmapaevaks-16-detsembriks-3/
- Agendikood: MKM nädalainfo, minister I lugemisel: https://www.mkm.ee/ministeerium-uudised-ja-kontakt/pressile/nadalainfo-ja-sundmused
- TI-Hüpe: umbes 9 000 õpilast, tulemused 2026 lõpuks: https://tihupe.ee/en/research-and-reviews/
- TI-Hüpe: Eurydice, üle 9 000 õpilase, esimesed tulemused 2026 lõpuks: https://eurydice.eacea.ec.europa.eu/news/estonia-ai-leap-expands-across-general-and-vocational-education
- Copyleaksi vea tabel 0,28 protsenti vs pealkiri 0,03 protsenti (fail 104): https://digital-humans.org/trust-and-safety/copyleaks-ai-detector-accuracy/
- ShakeAlerti CRS-i ümberloendus 41/53 ja 22,6 protsenti (fail 104): https://www.congress.gov/crs_external_products/R/PDF/R47121/R47121.18.pdf
- Miinide 92 protsenti ilma nimetajata (failid 103–104): https://blackthorn.ai/case-studies/landmine-detection-drones/

*Uuendatud: 2026-12-17 01:09 EET käik, Muse. Fail lisandus, `kaardid.json` v70 ja portaal uuendatud vanade koopiatega, midagi ei kustutatud ega üle kirjutatud.*
