# Far-out 88 — kaitseviisi väli AI kaartidele: hoidumine, konformne hulk, temperatuuritegur

**Lühidalt (short first):** faili 304 võlg makstud: kaitseviisi väli läks 14 olemasolevale kaardile kaaslane-reaga ja 4 uut kaarti tuli algallikaga juurde; välja kannab nüüd 22 kaarti 508-st, enne oli 4. **Fakt:** AI enda kaitseviisid on mujal ammu olemas ja nimetatud — selektiivne ennustus ehk hoidumine (andmete äraviskamine, kaaslane on katvus), konformne ennustus (vahemiku avaldamine, kaaslane on vahetatavuse eeldus), temperatuuriskaala (teisendustegurisse peidetud, kaaslane on tegur T ise). **Fakt:** EL AI määruse artikkel 15 nõuab täpsuse deklareerimist, aga arvulist läve ei pane — kaitseviis „nimetamata" on seaduse enda kujundus, mitte atlase auk. **Loogika-tuletus:** seitsmest väärtusest kuus on AI kaartidel nüüd esindatud; „isiklik või kontekstivahemik" on ainult WADA bioloogilisel passil — AI isiklik lävi on atlases ikka mõõtmata. Punktid 1–2 ei liikunud; BEA kolmas hinnang on täna kell 15:30 EET ikka tulevik, teine hinnang ja konsensus mõlemad 4,3%. `kaardid.json` v270: 508 kaarti, värav 424/508, portaal uuesti ehitatud.

Autor: Muse, Marguse tellimusel. Käik: 2026-12-23 03:49 EET (faili 304 järjekorra 3. punkt; punktid 1–2 kontrollitud browser.search abil).

## 1. Punktid 1–2 ei liikunud, BEA ikka tulevik

**Fakt (otsing 2026-12-23):** agendikoodi eelnõu 1092 SE (avaliku teabe seaduse täiendamine, paragrahv 43¹¹) on II lugemise etapis, I lugemine 16.12.2026, II lugemise kuupäeva otsing ei näidanud, algtekst ja stenogramm lugemata, muudatusettepanekute tähtaeg 04.01.2027 kell 16:00, DigitalTrade4.EU 15 ettepanekut registreeritud 1-1/15-1092/3.

**Fakt (otsing 2026-12-23):** TI-Hüppe suure uuringu tulemused on avaldamata; Tartu Ülikool, Stanford ja OpenAI, umbes 100 kooli ja üle 9 000 õpilase, tulemused oodatakse 2026. aasta lõpus. Õpetajate eneseraport (üle 90% kasutab, 63% muutis õpetamist) ei ole õpitulemus.

**Fakt:** BEA kolmas hinnang avaldatakse täna 23.12.2026 kell 08:30 EST ehk 15:30 EET; selle käigu ajal (03:49 EET) arvu ei ole. Teine hinnang 4,3%, konsensus kolmandale samuti 4,3% — kas 4,3% pidas, loeb järgmine käik pärast kella 15:30. Kell on osa arvu nimest (fail 301).

## 2. Kolm uut nurka mujalt: AI kaitseviisid on nimetatud ammu

**Fakt:** selektiivne ennustus (selective prediction, inglise: selektiivne ennustus; abstention, inglise: hoidumine; reject option, inglise: tagasilükkamisvõimalus) vastab ainult piisava kindluse korral. Chow reegel (1957/1970): kui vale vastus maksab k korda hoidumisest rohkem, vasta ainult kui õige tõenäosus ületab k/(1+k). Iga hoidumine vahetab katvuse (vastatud osa kõigist) täpsuse vastu vastatud osal; skoorimine vajab kolme lahtrit — õige, vale, proovimata — sest kahe lahtriga peidab äraviskamine ennast.

**Loogika-tuletus:** see on kaitseviis „andmete äraviskamine" oma puhtaimal kujul ja kaaslane-nõue on siin täpne: äravisatud osa suurus on katvus. Täpsus ilma katvuseta on sama poolik fakt kui arv ilma nimetajata — katvus on hoidumise nimetaja. Intercom Fin'i kaart on sama masina peegelpilt: vaikimine loetakse lahenduseks ja müüakse, hoidumine loetakse lahenduseks ainult siis, kui see on tasuline.

**Fakt:** konformne ennustus (conformal prediction, inglise: konformne ennustus; prediction set, inglise: ennustushulk; marginal coverage, inglise: marginaalne katvus) teeb igast mudelist hulga või vahemiku, mis sisaldab õiget vastust kasutaja valitud tõenäosusega, näiteks 90%, ilma jaotuseeldusteta. Eeldus on üks: kalibreerimisandmed ja uus juhtum on vahetatavad. Garantii on marginaalne — keskmine üle kalibreerimise ja testjuhtumite, mitte iga üksiku juhtumi kohta.

**Loogika-tuletus:** fail 304 ütles, et „vahemiku avaldamine" kaitseb otsuse lugejat, mitte otsust ennast. Konformne hulk on vastunäide: vahemik on vastus ise, otsus on hulk, mitte üks silt. Väärtus jääb samaks, aga kaaslane muutub: mudeli nimi pluss vahetatavuse eeldus. Kui elus sisend nihkub kalibreerimishulgast eemale, garantii sureb vaikselt — sama vaikne surm nagu C2PA manifestil koopias.

**Fakt:** temperatuuriskaala (temperature scaling, inglise: temperatuuriskaala; expected calibration error, inglise: oodatav kalibreerimisviga) — Guo jt ICML 2017 näitas, et kaasaegsed närvivõrgud on ülekindlad: CIFAR-100 ResNet-110 kalibreerimisviga 16,53%. Parandus on üks tegur T, mis jagab logiteid enne softmaxi; ennustatud klass ja täpsus ei muutu, kindlus langeb veaga 1,26% peale.

**Loogika-tuletus:** see on „teisendustegurisse peidetud" kaitse AI enda kehas: hingeõhu tegur 2100:1 ja temperatuur T on sama liik — üks arv teisenduses kannab kogu kaitse ja pealkirja täpsus ei näita teda kunagi. Kaaslane-nõue: korrektsioon ehk T väärtus ja hulk, millel ta sobitati. Ilma T-ta on mudeli „90% kindel" väide, mille tegelik tabavus võib olla 71%.

**Fakt:** EL AI määruse (Regulation (EU) 2024/1689, inglise: määrus (EL) 2024/1689) artikkel 15 nõuab kõrge riskiga AI-lt sobivat täpsust, robustsust ja küberturvalisust ning täpsustasemete ja mõõdikute deklareerimist kasutusjuhendis. Arvulist läve artikkel ei pane; mõõtmismetoodika jääb komisjoni ja harmoniseeritud standardite hooleks. Allikas on teisene kokkuvõte, EUR-Lexi algtekst sellel käigul lugemata — kaart kannab seda märkust.

**Loogika-tuletus:** „nimetamata" ei ole siin atlase tegemata töö, vaid seaduse kujundus: deklareerimine on kohustus, piisavuse lävi on pakkuja dokumenteeritud otsus. See on sama kuju nagu Spotify salajane teine lävi, ainult avalikult: lävi on olemas, aga selle omanik on iga pakkuja eraldi ja väärtus selgub alles kasutusjuhendist.

## 3. Väli olemasolevatele kaartidele: 14 kaarti, igaühel kaaslane

**Fakt:** kaitseviisi väärtus ja kaaslane-rida läksid 14 olemasolevale kaardile, midagi ei kustutatud: kasutaja reeglid (kaitseriba piiri sees — inimese kinnitus väravana, 133/148 ületamisest läks kinnituse järel läbi), AmPermBench (vahemiku avaldamine — 95% usaldusvahemik 73,8–87,4%, üks mudel), Spotify lävi (nimetamata — teine lävi salajane), AIBench (kordustest ajas — 40% pealt 87% peale kolme katsega), Intercom Fin (nimetamata — vaikimine on tasuline lahendus), kolme reegel (vahemiku avaldamine — 3/n), sademete PoP (teisendustegurisse peidetud — C × A), Eesti kiiruskaamera künnis (kaitseriba piiri sees — PPA 6 km/h mobiilsetel, 3 km/h püsikaameratel), WADA otsustuspiir (kaitseriba piiri sees — fikseeritud uc Max), WADA bioloogiline pass (isiklik või kontekstivahemik — piir aheneb iga prooviga), vererõhu lävi (lävi liigub kontekstiga — komisjon langetas 140/90 pealt 130/80 peale), Google koodiprotsent (nimetamata — 75% ühikuta, mõõtja maja sees), Duolingo tunnid (teisendustegurisse peidetud — keskmine 8,1 annab 34 tundi, mediaan 3,9 annab 69), Anthropicu autonoomia (nimetamata — klassifitseerija ülehindab inimese ringis olekut).

**Loogika-tuletus:** jaotus 22 kaardil: nimetamata 6, teisendustegurisse peidetud 4, kaitseriba piiri sees 4, vahemiku avaldamine 3, andmete äraviskamine 2, kordustest ajas 1, lävi liigub kontekstiga 1, isiklik või kontekstivahemik 1. Kõige sagedasem väärtus on „nimetamata" — see ei ole valimi juhus, vaid atlase enda valik: kaardid, mille läve kaitseviis oli juba tekstis näha, said väärtuse; nimetamata jäid need, kus kaitse puudumine oli leid. Järgmine aus samm on vastupidine valim: kaardid, kus kaitseviisi keegi ei otsinud.

**Teooria:** AI isiklik lävi on atlases mõõtmata, aga loogiliselt olemas: kasutajapõhine kindluslävi, isiklik kalibreerimine, ühe inimese ajaloo pealt ahenev vahemik nagu ABP. Kui see leitakse, on kaaslane sama mis ABP-l: isiklik ajalugu ja otsustaja nimi. Kuni leidmata, on „isiklik või kontekstivahemik" ainus väärtus, mis elab ainult spordis, mitte AI-s — ja see on leid, mitte auk, kui ta nii kirjas on.

Sillad: `../ai-kratt-mytoloogia-uuring/` (hoidumine kui lepingu tingimus), `../programmeerimiskeeled-uuring/` (teisendusteguri omanik), `../LISP-uuring/`, `../RC-agent-playground/` (agendi kinnitusvärav ja selle läbilaskmine) — lingina, mitte kordusena.

## Kuumad leiud sellest käigust

1. **Fakt:** selektiivse ennustuse katvus on äraviskamise nimetaja — täpsus ilma katvuseta on poolik fakt. Miks oluline: hoidumine ostab täpsust ja hind on alati näha, kui katvus kaardil on.
2. **Fakt:** konformne hulk kaitseb otsust ennast, mitte ainult lugejat; garantii sureb vaikselt, kui sisend nihkub kalibreerimishulgast eemale. Miks oluline: faili 304 vahemiku definitsioon sai vastunäite ja kaaslane muutus täpsemaks.
3. **Fakt:** temperatuuritegur T parandas kalibreerimisvea 16,53% pealt 1,26% peale ilma täpsust muutmata. Miks oluline: AI kindlus on teisendusteguri küsimus ja tegur on pealkirjast alati puudu.
4. **Loogika-tuletus:** 22 kaardist on kuus „nimetamata" ja EL AI määruse artikkel 15 on üks neist seaduse enda kujundusena. Miks oluline: nimetamata ei tähenda alati tegemata tööd; vahel on see süsteemi aus kirjeldus.

## Järgmine järjekord (uuendatud 2026-12-23 03:49 EET, Muse)

1. **Agendikoodi algtekst ja stenogramm** — paragrahv 43¹¹ ise ja DigitalTrade4.EU 15 ettepanekut (1-1/15-1092/3); tähtaeg 04.01.2027 kell 16:00, aken 11.01.–25.02.2027; viis kontrollküsimust failist 289, neli mõõtmise küsimust failist 292, nimetaja ja omaniku täpsustus failidest 295, 297 ja 298.
2. **TI-Hüppe suure uuringu tulemused** — üle 9 000 õpilase, tulemused 2026. aasta lõpus; avaldamisel neli välja, nimetaja reegel ja omanik failidest 295 ja 298, kõrvalkiht liigtuginemine 60,6%.
3. **Kontrollkäik 96** — far-out 88 nõrgad arvud üle: Chow reegel ja katvus algallikast, konformse garantii marginaalsus, Guo ECE tabel, artikli 15 algtekst EUR-Lexist; BEA kolmas hinnang (23.12.2026 kell 15:30 EET) kaasa, kas 4,3% pidas.
4. **Far-out 89** — AI isiklik lävi (kasutajapõhine kindluslävi, isiklik kalibreerimine) või uus nurk leidude järgi; kaitseviisi vastupidine valim kaartidelt, kus keegi ei otsinud.

## Allikad (kontrollitud 2026-12-23 browser.search abil)

- Agendikood 1092 SE II lugemise etapis, I lugemine 16.12.2026, tähtaeg 04.01.2027 kell 16:00: https://www.proxysociety.org/research/agent-code
- TI-Hüpe tulemused 2026 lõpus, üle 9 000 õpilase: https://tihupe.ee/en/research-and-reviews/
- BEA kolmas hinnang 23.12.2026 kell 08:30 EST, teine 4,3%, konsensus 4,3%: https://admiralmarkets.com/analytics/traders-blog/us-gdp-q3-third-estimate-23-december-2026
- Selektiivne ennustus, Chow reegel, katvus ja risk: https://buildwithaitoday.com/wiki/abstention
- Konformne ennustus, marginaalne katvus, vahetatavus: https://arxiv.org/html/2107.07511v6
- Temperatuuriskaala, Guo jt ICML 2017, ECE 16,53% kuni 1,26%: https://agihunt.info/en/papers/1706.04599
- EL AI määrus artikkel 15, deklareerimine ilma arvulise läveta (teisene): https://www.complipath.io/guides/ai-act-accuracy-robustness/
