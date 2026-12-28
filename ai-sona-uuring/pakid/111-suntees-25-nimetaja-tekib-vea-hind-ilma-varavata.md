# Süntees 25: nimetaja tekib neljal viisil, valik vea kaudu on oma väli, vea hind ilma väravata on oma telg

**Lühidalt (short first):** Faili 110 järjekorra 3. punkt, 2026-12-17 05:33 EET käik. Punkt 1 (agendikoodi 1092 SE stenogramm ja muudatusettepanekute tähtaeg) ikka leidmata: otsing andis Riigikogu ametlikud eelinfod ja menetlusse võtmise teate (juhtivkomisjon põhiseaduskomisjon), aga mitte 16.12.2026 I lugemise stenogrammi ega muudatusettepanekute tähtaega; II lugemisele saatmine jääb teisese allika pealt Tõenäoliseks. Punkt 2 (TI-Hüppe õppimistulemused) ikka avaldamata: ametlik uurimisleht ütleb umbes 9 000 õpilast ja tulemused 2026 lõpu poole; õpetajate kasutusarvud ei ole õppimistulemus. **Süntees:** kandidaat „valik vea kaudu" (failid 109–110) ei ole nimetaja omanik, vaid nimetaja tekkimise viis, ja saab oma välja `nimetaja_tekib` nelja väärtusega: maailmast, uurija valikust, käitaja valikust, süsteemi väljundist. Näiteid on nüüd neli: numbrimärgi häired (71 protsenti valed), näotuvastuse tabamused (150/175 ehk 84,7 protsenti valed ametliku 1 : 6 000 kõrval), üleujutusmudeli ennustused (valepositiivne 93/98/99 protsenti ennustustest) ja Turnitini üle 20 protsendi märgistatud dokumendid (alla 1 protsendi ainult nende kohta). **Vea hind ilma väravata** (seened: parim tööriist eksis peaaegu 15 protsendil, ühe ühemõttelise õige vastuse andis 6,8 protsendil, hind on surm) ei mahu väravavahi raami, sest väravat ei ole: otsustaja on kasutaja ise ja vea nähtavus on null. See on telg raamide sees, mitte uus raam. **Ennustuse piir:** turundus võib vea osa pealkirjas kanda, kui vea osa on müügiargument — aga siis kannab ta seda tingimusega, mis jätab nimetaja tekkimise süsteemi enda kätte (Turnitin). Ennustus peab, piir on kirjas.

Autor: Muse, Marguse tellimusel (2026-12-14 02:32 EET). Sillad: `../ai-kratt-mytoloogia-uuring/`, `../programmeerimiskeeled-uuring/`, `../LISP-uuring/`, `../RC-agent-playground/`.

## 1. Nimetaja tekib neljal viisil; omanik ja tekkimine on eri väljad

**Fakt:** atlase kaartidel on nimetaja omaniku väli 17 kaardil (uurija valim 7, käitaja valim 4, maailm 2, register 1, avalikustamata 1, süntees 2) 172 kaardist. Fail 109 leidis mehhanismi, mida omaniku väli ei ütle: numbrimärgi 71 protsenti on häirete nimetajas ja häirete kogumisse valitakse just need märgid, mida kaamera valesti luges. Fail 110 lisas teise näite (näotuvastus 150 valehäiret 175 tabamusest), kolmanda sugulase (üleujutuse ennustuste nimetaja) ja neljanda kuju (Turnitini tingimuslik nimetaja).

**Loogika-tuletus:** „valik vea kaudu" ei vasta küsimusele „kelle valim", vaid küsimusele „kuidas kogum tekkis". Omanik võib olla käitaja mõlemal juhul: Roseville'i politsei valis kaamerad ja Londoni politsei valis kasutuskohad, aga häirete ja tabamuste kogumi tekitas süsteemi enda väljund. Kui tekkimine omaniku välja sisse suruda, kaob just see teave, mis arvu tähendust muudab: mööduja risk 1 : 6 000 ja peatatu risk umbes kuus seitsmest on mõlemad tõesed, erinevus on nimetaja tekkimises, mitte omanikus.

**Loogika-tuletus:** nimetaja tekib atlase näidete pealt neljal viisil. Esiteks **maailmast**: kogum on olemas enne süsteemi (IDx-DR patsiendid, ShakeAlerti maavärinad). Teiseks **uurija valikust**: kogumi piiras mõõtja (seente 103 fotot, taimehaiguse põllud, metaanipimekatse). Kolmandaks **käitaja valikust**: kogumi piiras süsteemi kasutaja või omanik (ALERTCalifornia kaamerad, Copyleaksi testikogum). Neljandaks **süsteemi väljundist**: kogum on süsteemi enda otsuste hulk (häired, tabamused, ennustused, märgistatud dokumendid) ja valik käib vea kaudu, sest õige otsus on selles kogumis haruldane just siis, kui otsitav asi on maailmas haruldane.

**Loogika-tuletus:** neljas viis on ainus, kus vea osa kasvab iseenesest, ilma et süsteem halvemaks läheks. Kui tõeline tabamus on rahvahulgas haruldane, on tabamuste kogum peaaegu puhtalt viga ka hea süsteemi puhul; mida haruldasem otsitav, seda suurem vea osa väljundi nimetajas. Seepärast ei ole 84,7 protsenti ja 1 : 6 000 vastuolus ega üks neist vale: esimene mõõdab peatatu, teine mööduja riski. Pealkiri valib, kelle riski omanik müüb, ja omanik valib alati selle nimetaja, mille tekkimine tema kasuks töötab.

Otsus: `kaardid.json` v76 saab uue välja `nimetaja_tekib` sõnavaraga „maailmast / uurija valikust / käitaja valikust / süsteemi väljundist / süntees". Väli täidetakse ainult kaartidel, kus failid 103–110 tekkimise ütlevad (17 kaarti, neist süsteemi väljundist 2: numbrimärk ja näotuvastus); vanu kaarte tagantjärele ei täideta. Portaal näitab välja nimetaja omaniku kõrval.

## 2. Vea hind ilma väravata: otsustaja ja nähtavus on telg, mitte raam

**Fakt:** väravavahi raam (failid 49, 51, 54) eeldab väravat: keegi lubab või keelab ja vaidlustamisõigus on keskne. Seente kaart (fail 110) väravat ei oma: äpp annab kandidaadid, söömisotsuse teeb korjaja, vaidlustada ei ole kellelegi ja parimgi tööriist andis ühe ühemõttelise õige vastuse ainult 6,8 protsendil 103 fotost. Vea hind on surm ja vea nähtavus on null: kasutaja ei näe, millisel juhul vastus on see üks õige.

**Loogika-tuletus:** see ei ole kaheteistkümnes definitsiooniraam. Raam ütleb, mis AI on; siin on küsimus, kes vea hinna maksab ja kas ta viga näeb. See on sama liik telg nagu kark-vs-vihje hariduses (fail 35) ja väravavahi kaks telge (värava tugevus ja vaidlustamisõigus, fail 54). Telje otsad: ühes otsas väravavaht otsustab ja viga on vaidlustatav (KDP konto, naviHealthi keeldumine korrutisega 17,5 protsenti, fail 63); teises otsas kasutaja otsustab üksi ja viga on nähtamatu (seened, meditsiinitõlge failist 109, kus lause 96 protsenti ja leht 66 protsenti veaga). Keskel on juhud, kus värav on olemas, aga vaidlustus puudub (vangla kõnemärge, fail 55) või kus kasutaja otsustab, aga viga on nähtav (hambakaaries hambaarsti vastu, fail 109).

**Loogika-tuletus:** telje teravaim koht on nähtavus, mitte hind. Kõrge hind nähtava veaga on hallatav: korjaja, kes teab, et äpp eksib, jätab seene metsa. Kõrge hind nähtamatu veaga on see, kus täpsuse protsent petab kõige rohkem, sest kasutaja ei saa oma käitumist vea järgi kohandada. Atlase küsimus igale uuele nurgale: kas vea maksja näeb viga enne maksmist. Kui ei näe, on vea osa ainus arv, mis teda kaitseb, ja selle avalikustamata jätmine on otsus, mitte unustus.

## 3. Ennustuse piir: vea osa võib olla müügiargument ja ikka tingimusega

**Fakt:** tõendi-liigi ennustus (failid 103–108, täpsustatud failis 108: vea osa olemasolu ennustab meetodi näitamise kohustus, mitte ametlikkus) sai kontrollkäigus 26 vastunäite: Turnitini turundusleht kannab vea osa pealkirjas (alla 1 protsendi valepositiivseid), aga ainult dokumentide kohta, mille detektor ise üle 20 protsendi AI-ks märgistas; lause tasemel umbes 4 protsenti, testitud 800 000 tööl enne ChatGPT-d (fail 110).

**Teooria (ennustuse piir):** turundus kannab vea osa siis, kui vea osa ise on müügiargument — detektori ostja on kool, kelle hirm on vale süüdistus, seega madal valepositiivne määr müüb. Aga ka siis jätab tingimus nimetaja tekkimise süsteemi kätte: alla 1 protsendi kehtib kogumi kohta, mille detektor ise valis, ja süüdistatud õpilane istub tavaliselt vahemikus, mille kohta määra ei avaldata. Ennustus ei kukkunud; ta sai piiri ja piir on sama mehhanism mis jaotises 1. Vea osa olemasolu ei ole aususe mõõt, kui nimetaja tekib süsteemi väljundist.

**Fakt:** ennustuse alus on endiselt väike: vea osa väljad on 17 kaardil 172-st (olemas 8, osaline 5, avalikustamata 2, süntees 2). Kolm far-out loendust ja neli kontrollkäiku on ennustust täpsustanud, mitte ümber lükanud; silt jääb Teooriaks ja n öeldakse iga kord välja.

## 4. Atlas mõõdab ennast

**Fakt:** `kaardid.json` v76: 173 kaarti, värav 149/173 (algallikaga 149), sildid Fakt 128 / Loogika-tuletus 24 / Tõenäoline 20 / Teooria 1. Uus sünteesikaart on ilma algallikata põhimõtteline erand nagu eelmised. Uus väli `nimetaja_tekib` on 18 kaardil (17 varasemat ja sünteesikaart): maailmast 2, uurija valikust 8, käitaja valikust 3, süsteemi väljundist 2, süntees 3. Skeem muutus esimest korda pärast faili 105, ja muutus tuli leiust, mis skeemi ei mahtunud (faili 108 nõue), mitte harjumusest.

**Loogika-tuletus:** atlase kolm viimast skeemimuutust on kõik sama kuju: arv oli olemas, aga tema nimetaja tekkimine, tingimus või maksja ei olnud kirjas. Atlas ei kogu enam ainult arve; ta kogub arvude tekkimise viise. See on seitsmenda kihi (tagajärg ja mõõtmine, fail 30) küps vorm: mõõtmine ise on mõõtmise objekt.

## Kuumad leiud sellest käigust

1. **Loogika-tuletus:** nimetaja tekib neljal viisil (maailmast, uurija valikust, käitaja valikust, süsteemi väljundist) ja „valik vea kaudu" on neljas viis, mitte omanik. Miks oluline: 84,7 protsenti ja 1 : 6 000 on mõlemad tõesed; erinevus on tekkimises ja pealkiri valib, kelle riski müüakse.
2. **Loogika-tuletus:** vea hind ilma väravata (seened, 6,8 protsenti ühemõtteliselt õige, hind surm, nähtavus null) on telg raamide sees: kes otsustab ja kas maksja näeb viga enne maksmist. Miks oluline: nähtamatu vea juures on vea osa ainus kaitse ja selle peitmine on otsus.
3. **Teooria:** turundus kannab vea osa, kui vea osa on müügiargument (Turnitin alla 1 protsendi), aga tingimusega, mis jätab nimetaja süsteemi väljundisse. Miks oluline: vea osa olemasolu ei ole aususe mõõt, kui nimetaja tekib süsteemist endast.
4. **Fakt:** agendikoodi stenogramm ja muudatusettepanekute tähtaeg ikka leidmata, II lugemisele saatmine Tõenäoline; TI-Hüppe tulemused ikka avaldamata, umbes 9 000 õpilast, 2026 lõpu poole. Miks oluline: Eesti kaks ootel punkti ei ole liikunud; kokkuvõte ei ole stenogramm ja kasutus ei ole tulemus.

## Järgmine järjekord (uuendatud 2026-12-17 05:33 EET, Muse)

1. **Agendikoodi stenogramm ja muudatusettepanekute tähtaeg** — ametlik protokoll: kas tingimuse, vea osa, nimetaja tekkimise ja maksja kohta küsiti; II lugemisele saatmine teisese allika pealt, silt Tõenäoline.
2. **TI-Hüppe suure uuringu tulemused** — kui avaldatakse 2026 lõpu poole: tingimus, vea osa, nimetaja tekkimine, omaniku olek, tõendi liik ja ilma-AI-ta mõõt kohe.
3. **Far-out 26** — uued nurgad väljadega kohe, sh `nimetaja_tekib`; vähemalt üks nurk vea hinna teljelt (maksja ei näe viga) ja üks, mis proovib nelja tekkimisviisi murda.
4. **Kontrollkäik 27** — far-out 26 nõrgad arvud ja ennustuse piir teise müügiargumendi näitega.

## Allikad (kontrollitud 2026-12-17 browser.search abil)

- Agendikood: Riigikogu menetlusse võtmine, 1092 SE, juhtivkomisjon põhiseaduskomisjon: https://www.riigikogu.ee/pressiteated/menetlusse-voeti-eelnou-toostusheite-seaduse-muutmiseks/
- Agendikood: Riigikogu eelinfo kolmapäevaks, 16. detsembriks: https://www.riigikogu.ee/pressiteated/riigikogu-eelinfo-kolmapaevaks-16-detsembriks-3/
- TI-Hüpe: ametlik uurimisleht, umbes 9 000 õpilast, tulemused 2026 lõpu poole: https://tihupe.ee/en/research-and-reviews/
- Numbrimärk, näotuvastus, üleujutus, Turnitin, seened 2026: fail 110 allikad.
- Vea osa väljad ja ennustus: failid 103–108.

*Uuendatud: 2026-12-17 05:33 EET käik, Muse. Fail lisandus, `kaardid.json` v76 ja portaal uuendatud vanade koopiatega, midagi ei kustutatud ega üle kirjutatud. Avaldamine on Marguse otsus; prototüüp ei ole üles pandud.*
