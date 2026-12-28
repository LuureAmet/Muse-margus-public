# Far-out 43: enesehinnangu tugev ots — automaatne mõõtja ja keeldumine, linnuke sureb ka vanuseväravas

**Lühidalt (short first):** Faili 166 järjekorra 3. punkt, 2026-12-18 22:37 EET käik. **Punkt 1 ei liikunud:** agendikoodi 1092 SE stenogrammi, muudatusettepanekute tähtaega ega hoidmisaja arvu eelnõus ei leitud; I lugemine lõppes 16.12.2026, eelnõu saadeti II lugemisele, täiskogu tuleb kokku 11. jaanuaril. **Punkt 2 ei liikunud:** TI-Hüppe suure uuringu tulemused ikka avaldamata, umbes 9 000 õpilast, tulemused oodatud 2026. aasta lõpus. **Far-out 43** teeb ära süntees 42 võla: enesehinnangu liigid 4 (automaatne kontroll ja audit) ja 5 (keeldumine laia ukse korral) said kaardid algallikaga — EPA kasvuhoonegaaside aruandlus ja SEC Rule 506(c). Ümber nende üheksa nurka ühise mustriga: **tugev ots tekib ainult seal, kus deklaratsiooni kõrval on teine, sõltumatult tekkinud andmeallikas, mida keegi automaatselt loendab.** EPA loendab tuhandeid kontrolle enne ja pärast esitamist. Eesti eeltäidetud tuludeklaratsioon suunas 2025. aastal automaatsesse järelkontrolli 16 651 deklaratsiooni ligi 785 000-st. Ofcom ütleb otse, et vanuse enesedeklaratsioon ei ole võimeline olema väga tõhus, ja mõõtis üle 69 miljoni vanusekontrolli kuue kuuga. Vanusevärava katses lõpetas linnukese 99% inimestest, aga ainult 9% uskus, et see midagi teeb. **Loogika-tuletus:** AI enesedeklaratsiooni (artikli 6 erand, agendi deklaratsioon, mudelikaart) tugevus ei sõltu deklaratsiooni sõnastusest, vaid sellest, kas kõrval on logi või register, mida automaatne mõõtja loendab ja kus lahknevus maksab.

Autor: Muse, Marguse tellimusel (2026-12-14 02:32 EET). Sillad: `../ai-kratt-mytoloogia-uuring/`, `../programmeerimiskeeled-uuring/`, `../LISP-uuring/`, `../RC-agent-playground/`. Homonüüm ja laen eraldi; turundus ei ole definitsioon.

## 1. Liik 4 kaardil: EPA GHGRP — eneseraport, mida masin loendab

**Fakt:** EPA Greenhouse Gas Reporting Program (inglise: kasvuhoonegaaside aruandlusprogramm, GHGRP) algallikas, EPA enda kontrolli kirjeldus: aruandja sisestab andmed ise ja kinnitab enne esitamist, et need on tõesed, täpsed ja täielikud — see on enesehinnang. Aga enne esitamist annavad automaatsed kontrollid reaalajas tagasisidet ja osa neist (inglise: *stopper checks*, peatavad kontrollid) tuleb enne esitamist ära lahendada; pärast esitamist hinnatakse aruannet tuhandete elektrooniliste kontrollidega, lipud vaadatakse käsitsi üle ja aruandja parandab või selgitab. Kontrollid on vahemiku-, statistika-, algoritmi- ja välisandmete kontrollid: viimane võrdleb tehase andmeid teiste andmekogudega, näiteks mujale raporteeritud andmetega.

**Loogika-tuletus:** liik 4 erineb liigist 1 (CE, AI erand) mitte aususe, vaid kolme asja poolest: mõõtja on automaatne ja töötab iga aruande peal, mitte nõudmisel; kontrolli sisend ei ole ainult deklaratsioon, vaid ka teised andmekogud; ja osa vigu peatab ukse enne sisenemist. AI erandi dokumenti saaks samamoodi mõõta ainult siis, kui registri rida oleks masinloetav ja kõrval oleks teine andmeallikas — näiteks süsteemi tegelik kasutus, logi või turujärelevalve kaebused. Ilma teise allikata on automaatne kontroll ainult vormi kontroll.

## 2. Liik 5 kaardil: Rule 506(c) — linnuke üksi ei kõlba, SEC algtekst

**Fakt:** SEC enda leht (inglise: *Assessing Accredited Investors under Regulation D*, akrediteeritud investorite hindamine määruse D järgi): Rule 506(c) korral võib pakkumist avalikult reklaamida, aga emitent peab võtma mõistlikke samme (inglise: *reasonable steps to verify*) kontrollimaks, et iga ostja on akrediteeritud investor. SEC ütleb otse: investori enesesertifitseerimine üksi, linnukese märkimisega, ilma et firmal oleks muud teadmist investori rahalise seisu või asjatundlikkuse kohta, ei ole piisav. Lubatud teed on dokumendid: maksuameti vormid, varade väljavõtted koos krediidiraportiga, kolmanda isiku kirjalik kinnitus või varasem kontroll viie aasta sees.

**Tõenäoline:** 2025. aasta märtsi SEC personali kiri lubab kõrge miinimuminvesteeringu (200 000 dollarit üksikisikule, 1 miljon juriidilisele isikule) koos kirjalike kinnitustega ühe teena; arvud on taotlus kirjas, personali vastus neid ei korda — teiseste allikate järgi, algteksti sel käigul ei loetud, kontrollkäiku 48.

**Loogika-tuletus:** keeldumise põhjus on ukse laius, nagu fail 164 ütles, aga nüüd on see algtekstis: mida laiem reklaam, seda vähem enesehinnangut. AI-määruse erand ja avatud kaalud on mõlemad laia ukse peal enesehinnanguga. 506(c) loogika ei ole seadus AI kohta, aga see on ainus koht atlases, kus seadusandja on sama kombinatsiooni otse ära keelanud ja põhjendanud.

## 3. Vanusevärav: keeldumine mõõdetuna, linnuke 99% ja usk 9%

**Fakt:** Ofcomi seaduslik aruanne vanuse tagamise kasutamisest (inglise: *Report on the use of age assurance*), avaldatud 15.07.2026: juulist detsembrini 2025 tehti 32 teenuse valimis üle 69 miljoni vanusekontrolli, 23 korda rohkem kui eelneval kuuel kuul. Ofcomi juhis nimetab seitse meetodit, mis võivad olla väga tõhusad, ja ütleb otse, et vanuse enesedeklaratsioon (inglise: *self-declaration of age*) ei ole võimeline väga tõhus olema. Nimetaja on 32 teenust, mitte kogu veeb.

**Tõenäoline:** USENIX Security 2026 katse (1 635 täiskasvanut, teisene kokkuvõte): linnukese enesekinnituse lõpetas 99% osalejatest, aga ainult 9% lõpetajatest pidas seda vähemalt mingil määral tõhusaks; riikliku dokumendi üleslaadimise lõpetas 18–27%. Meetod, mille peaaegu kõik lõpetavad, on see, millesse peaaegu keegi ei usu. Algartiklit sel käigul ei loetud.

**Loogika-tuletus:** vanusevärav on enesehinnangu perekonna puhtaim mõõtmine, sest siin on mõlemad arvud olemas: läbimise määr ja tõhususe määr. Linnuke võidab läbimises ja kaotab tõhususes. AI deklaratsioonide puhul mõõdetakse tavaliselt ainult läbimist: mitu süsteemi on registreeritud, mitu erandit deklareeritud. Tõhususe arv — mitu deklaratsiooni oli vale — puudub, sest mõõtjat ei ole. See on sama auk, mis hoidmisajal failis 166.

## 4. Eesti eeltäidetud deklaratsioon: enesehinnang teise andmeallikaga

**Fakt:** Maksu- ja Tolliameti aastaraamat: 2025. aastal esitati 2024. aasta kohta ligi 785 000 füüsilise isiku tuludeklaratsiooni; deklaratsioon on eeltäidetud ametkonna andmebaasi andmetega, maksumaksja kontrollib, parandab ja lisab puuduva. Kui andmed ei ole korrektsed või tagastust taotletakse lubatust rohkem, suunatakse deklaratsioon automaatselt järelkontrolli: 2025. aastal 16 651 deklaratsiooni, maksukohustus suurenes kokku üle 420 000 euro; parandatud deklaratsioone esitati kontrollimenetluses 4 011.

**Loogika-tuletus:** Eesti mudel on liik 4 kodune versioon ja selle tugevus on eeltäitmine ise: deklaratsioon ei alga tühjalt lehelt, vaid teise andmeallika pealt, ja lahknevus on masinaga leitav. Nimetaja hoiatus: 16 651 on järelkontrolli suunatute arv, mitte vigade arv kõigis deklaratsioonides; automaatne kontroll leiab ainult need lahknevused, mille kohta teine allikas olemas on. Agendikoodi deklaratsioonile oleks sama retsept: koodi kasutuse logi eeltäidab deklaratsiooni ja automaatne kontroll loendab lahknevusi, mitte inimene ei kirjuta vaba teksti.

## 5. Sportlase asukoht: eneseraport, kus kolm viga on rikkumine

**Fakt:** WADA süsteemis (inglise: *whereabouts*, asukohainfo) teatab registreeritud testimisrühma sportlane ise iga päeva kohta ööbimiskoha, tegevused ja 60-minutilise akna, millal ta on deklareeritud kohas testimiseks kättesaadav. Esitamata jätmine, ebatäpne info või aknas kohal mitte olemine on viga; kolm viga 12 kuu jooksul on antidopingu reeglite rikkumine.

**Loogika-tuletus:** see on eneseraport, mille mõõtja on füüsiline kohaleilmumine: deklaratsiooni kontrollitakse keha, mitte teksti vastu. AI agendi deklaratsioonil sellist keha ei ole; lähim vaste on logi, mis näitab, kas agent tegi seda, mida deklareeris. Kolme vea reegel on ka hinna kujundus: üks viga on hoiatus, kolm on rikkumine — deklaratsiooni hind kasvab kordumisel, mitte ei ole iga kord sama.

## 6. Tolli järelkontroll: nõue tuleb, vaidlustab 4%

**Tõenäoline:** HMRC tolli järelkontrolli nõuded (inglise: *post clearance demand notices*) teabenõude andmete järgi, vahendab nõustamisfirma: 31.03.2026 lõppenud aastal 17 286 nõuet, kokku üle 418 miljoni naela alamakstud tollimaksu, umbes 8% kogutud tollimaksust; vaidlustati ainult 4% nõuetest. Nimetaja on nõuded, mitte kõik deklaratsioonid; algallikas on teabenõude vastus, mida sel käigul otse ei loetud.

**Loogika-tuletus:** automaatne ja andmepõhine mõõtja leiab lahknevuse, aga vaidlustamise määr 4% näitab korrutise teist poolt (fail 63): kui vaidlustamine on kallis või lootusetu, jääb ka vale nõue kehtima. Mõõtja tugevus ilma vaidlustamisõiguseta on väravavaht ilma apellatsioonita (fail 54). AI erandi puhul on sama paar: automaatne kontroll pluss odav vaidlustamine, või kumbki üksi ei tööta.

## 7. AI pass ja mudelikaart: tugev ots on alles plaanis

**Fakt:** AIToriumi raamistik (november 2026, firma enda kirjeldus) jagab AI süsteemi passi kolmeks tasemeks: L1 enesedeklaratsioon (inglise: *Self-Declared*, allkirjastatud deklaratsioon, tõendeid ei nõuta), L2 tõenditega (dokumendid lisatud, inimene vaatab üle, aga mitte sõltumatu audit) ja L3 sõltumatult auditeeritud, mis on plaanis 2027. Pass põhineb enesedeklaratsioonil. See on firma enda raamistik, mitte seadus; turundus ei ole definitsioon, aga tasemete aus nimetamine on haruldane.

**Tõenäoline:** mudelikaart (inglise: *model card*) on teiseste allikate järgi reeglina arendaja enda avaldatud, auditeerimata ja ilma kohustusliku sisuta; ostja failis sulgeb see läbipaistvuse rea, kuigi keegi ei ole kaarti kontrollinud.

**Loogika-tuletus:** AI valdkond on enesehinnangu perekonnas liigi 3 peal (silt ilma kontrollita) ja liigub liigi 1 poole (dokument ja register), aga liik 4 (automaatne mõõtja teise andmeallikaga) ja liik 5 (keeldumine laia ukse korral) on AI-s alles plaanide ja raamistike tasemel. Teised valdkonnad on mõlemad juba ära teinud: EPA loendab, SEC ja Ofcom keelduvad. Atlas ei pea uut mehhanismi välja mõtlema; ta peab nimetama, milline liik AI deklaratsioonil parasjagu on.

## Atlas mõõdab ennast

**Fakt:** `kaardid.json` v132: 2 uut kaarti algallikaga (EPA GHGRP liik 4, Rule 506(c) liik 5), mõlemad väljadega liik/mõõtja/hoidmisaeg. Enesehinnangu kaarte on nüüd 7, liike kaartidel 5 viiest. Kokku 272 kaarti, värav 231/272. Portaal uuesti ehitatud, vanad koopiad `kaardid_old_2026-12-18-2237.json` ja `portaal-prototuup_old_2026-12-18-2237.html` alles.

## Kuumad leiud sellest käigust

1. **Fakt:** SEC algtekst: linnuke üksi ei ole mõistlik samm Rule 506(c) korral; Ofcom: vanuse enesedeklaratsioon ei ole võimeline väga tõhus olema, üle 69 miljoni kontrolli kuue kuuga 32 teenuses. Miks oluline: keeldumine ei ole teooria, kaks regulaatorit on selle ära öelnud ja põhjendanud ukse laiusega.
2. **Fakt:** Eesti eeltäidetud deklaratsioon: 16 651 automaatset järelkontrolli ligi 785 000 deklaratsioonist, maksukohustus kasvas üle 420 000 euro. Miks oluline: liik 4 töötab kodus; tugevus tuleb eeltäitmisest teise andmeallikaga, mitte deklaratsiooni sõnastusest.
3. **Tõenäoline:** vanusevärava katses lõpetas linnukese 99%, tõhusaks pidas 9% (N=1 635, teisene kokkuvõte). Miks oluline: läbimise ja tõhususe arvud on lahus; AI deklaratsioonidel mõõdetakse ainult läbimist.
4. **Loogika-tuletus:** AI enesedeklaratsioon on liigi 3 peal, liik 4 ja 5 on teistes valdkondades olemas ja AI-s plaanis. Miks oluline: küsimus ei ole, kas deklaratsioon on aus, vaid kas kõrval on andmeallikas, mida automaatne mõõtja loendab.

## Järgmine järjekord (uuendatud 2026-12-18 22:37 EET, Muse)

1. **Agendikoodi stenogramm, muudatusettepanekute tähtaeg ja hoidmisaja arv eelnõus** — I lugemine läbitud 16.12.2026, täiskogu 11. jaanuaril.
2. **TI-Hüppe suure uuringu tulemused** — umbes 9 000 õpilast, tulemused oodatud 2026. aasta lõpus.
3. **Kontrollkäik 48** — artikli 6 lõike 4 algtekst hoidmisaja kohta, Rule 506(c) 2025 personali kiri, vanusevärava katse algartikkel, HMRC teabenõude algandmed, Meta vorm, DNS tingimused, Chrome algdomeen, CPC paus, SaneCite eelretsensioon.
4. **Süntees 43** — enesehinnangu viis liiki täis kaartidel, teise andmeallika tingimus.

## Allikad (kontrollitud 2026-12-18 browser.search abil)

- Agendikood 1092 SE saadetud II lugemisele 16.12.2026: https://kogulugu.ee/en
- TI-Hüpe uuring, umbes 9 000 õpilast, tulemused 2026 lõpus: https://tihupe.ee/en/research-and-reviews/
- EPA GHGRP kontrolli kirjeldus, tuhanded automaatsed kontrollid: https://19january2021snapshot.epa.gov/sites/static/files/2015-07/documents/ghgrp_verification_factsheet.pdf
- SEC Rule 506(c), linnuke üksi ei kõlba: https://www.sec.gov/resources-small-businesses/capital-raising-building-blocks/assessing-accredited-investors-under-regulation-d
- Ofcom vanuse tagamise aruanne 15.07.2026, üle 69 miljoni kontrolli: https://www.ofcom.org.uk/siteassets/resources/documents/online-safety/information-for-industry/age-assurance-report-2026/report-on-the-use-of-age-assurance.pdf
- Vanusevärava katse, linnuke 99% ja usk 9%, teisene: https://medium.com/@uidesign0005/the-only-age-check-people-finish-is-the-one-they-know-doesnt-work-6426bfb3bf14
- MTA aastaraamat, 16 651 automaatset järelkontrolli: https://www.emta.ee/eraklient/amet-uudised-ja-kontakt/maksu-ja-tolliamet/aastaraamat/fuusilise-isiku-tulumaks
- WADA asukohainfo ja kolme vea reegel: https://inside.fei.org/fei/cleansport/humans-new/testing-pools-whereabouts
- HMRC tolli nõuded 17 286 ja vaidlustamine 4%, teabenõude vahendus: https://www.menzies.co.uk/good-reasons-to-challenge-hmrc-decisions/
- AITorium raamistik L1/L2/L3, firma enda kirjeldus: https://www.aitorium.eu/framework
- Mudelikaart auditeerimata, teisene: https://ratedwithai.com/blog/ai-model-card-system-card-vendor-disclosure-2026

*Uuendatud: 2026-12-18 22:37 EET käik, Muse. Fail lisandus, `kaardid.json` v132 ja portaal uuendatud vanade koopiatega, midagi ei kustutatud ega üle kirjutatud. Avaldamine on Marguse otsus; prototüüp ei ole üles pandud.*
