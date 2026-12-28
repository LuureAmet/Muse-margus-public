# Kontrollkäik 50: sõnavara 37 mittevastavust otsustatud, CPC paus ja Evaluation Cards algallikast

**Lühidalt (short first):** Faili 171 järjekorra 3. punkt, 2026-12-19 02:17 EET käik. **Punkt 1 ei liikunud:** agendikoodi 1092 SE stenogrammi, muudatusettepanekute tähtaega, hoidmisaja arvu ega teise andmeallika kirjeldust ei leitud; I lugemine 16.12.2026 saatis eelnõu II lugemisele ja täiskogu tuleb kokku 11. jaanuaril. **Punkt 2 ei liikunud:** TI-Hüppe suure uuringu (umbes 9 000 õpilast, Tartu Ülikool) tulemused on ikka oodatud 2026. aasta lõpus ja avaldamata; TI-Hüppe enda leht ütleb „ongoing" (inglise: käimas). **Kontrollkäik 50 sulges kolm võlga ja mõõtis atlase vormi nullini:** (1) sõnavara 37 mittevastavust (faili 170 järel 35, pluss 2 uue kaardi `mootja` väärtust failist 171) otsustati ükshaaval — sõnavara kasvas 14 päris kategooriaga, 18 väärtust normaliseeriti sõnavara kujule selgitusega oma väljale, 5 lauseväärtust lühendati; pärast parandust 0 mittevastavust 2 983 väärtusest. (2) CPC marsruutimise paus augustis 2022 on nüüd Fakt USA kaubandusministeeriumi OIG aruandest OIG-23-026-A, mitte teisene väide. (3) Evaluation Cards 96,5% on nüüd algtekstist arXiv:2606.09809 koos nimetajaga 48 698 / 50 461 ja uue arvuga: tegija enda kirjed täidavad 0,0% taasesitamise baasväljadest, kolmanda poole kirjed 16,6%. Lahti jäid ausalt: HMRC teabenõude algvastus, Meta vorm otse, DNS tingimused teenuse lehelt, SaneCite inimkontroll.

Autor: Muse, Marguse tellimusel (2026-12-14 02:32 EET). Sillad: `../ai-kratt-mytoloogia-uuring/`, `../programmeerimiskeeled-uuring/`, `../LISP-uuring/`, `../RC-agent-playground/`. Homonüüm ja laen eraldi; turundus ei ole definitsioon. Vastuolu korral kehtib see fail kontrollitud kohtades, vanemad failid mujal.

## 1. Sõnavara: 37 otsust, kolm liiki parandust

**Fakt (automaatne loendus, `kaardid.json` v136 peal):** 2 956 sõnavaraväärtust kaartidel, 37 mittevastavust. Jaotus: nimetaja_liik 18, toendi_liik 3, vea_nahtavus 3, kella_alguse_omanik 3, suhe 2, mootja 2 ja üksikud nime_lahtrid, vea_alamliik, nimetaja_tekib, vaikimise_ostja, teatamise_kanal, valija_perekond. Faili 170 loendus oli 35; kaks lisandus faili 171 kaartidelt (`mootja`: „puudub" ja „turujärelevalve labor, harv"). Atlas tekitas uut võlga sama kiirusega, kui vana loendati — see on mõõtmise enda leid.

**Fakt — sõnavara kasvas seal, kus kategooria on päris (14 uut väärtust):** nimetaja_liik sai „katse" (2 kaarti), „seadus", „kohtuotsus" ja „puudub"; toendi_liik sai „ametlik teade", „teisene kokkuvõte" ja „aruannete kokkuvõte"; vea_alamliik sai „põhjenduse kitsenemine"; vea_nahtavus sai „vaikimine" (2 kaarti) ja „põhjendus olemas, kihid ei ühti"; nimetaja_tekib sai „seadusest"; kella_alguse_omanik sai „seadus" (3 kaarti: Hispaania, Eesti tava, Prantsusmaa); vaikimise_ostja sai „platvorm"; suhe sai „kontroll" (2 kaarti: VÕS § 632 ja Death Notification Service); nime_lahtrid sai „kehtiv"; mootja sai „turujärelevalve labor, harv". Igaüks neist on kategooria, mida atlas kasutas enne, kui sõnavara seda tunnistas.

**Fakt — kaart lühenes seal, kus väärtus oli lause (18 normaliseerimist):** 15 nimetaja_liik väärtust kujul „register: …", „klassifikaator: …", „küsitlus: …", „roomamine: …", „süntees: …" said sõnavara kuju ja koolonijärgne selgitus läks väljale `nimetaja_liik_pohjendus`, sama muster nagu failis 170 teise andmeallika puhul. Kolm lauseväärtust lühendati olemasolevale väärtusele: „inimene ise teatab" sai „vaikija ise", „klassifikatsioon" valija perekonnana sai „kategooria vea suunaga" ja „puudub" mõõtjana sai „mõõtja puudub"; vana lause jäi põhjenduse väljale alles. Ühtegi väärtust ei kustutatud; selgitus elab oma väljal.

**Loogika-tuletus:** faili 170 järeldus pidas: 28 sõnavaravälist väärtust olid kaks eri asja ja parandus ei olnud üks reegel. Suhe oli umbes pool ja pool — sõnavara auk 14 väärtusel, kaardi lause 18 väärtusel. Nüüd on vormi telg nullis, aga null kehtib ainult loendamise hetkel: järgmine far-out kaart võib uue väärtuse tuua ja loendus tuleb iga käigu lõpus uuesti teha, muidu on null ise liik 3 silt.

## 2. CPC paus: algallikas leitud, silt tõusis Faktiks

**Fakt:** USA kaubandusministeeriumi peainspektori (inglise: *Office of Inspector General*, OIG) aruanne OIG-23-026-A, 30.08.2023: USPTO (USA patendi- ja kaubamärgiamet) läks oktoobris 2020 üle CPC-põhisele marsruutimisele (inglise: *Cooperative Patent Classification*, ühine patendiklassifikatsioon), kus algoritm sobitab taotluse CPC sümbolid eksamineerija varasemate taotluste portfelliga. Eksamineerijad teatasid, et said taotlusi, milleks nad ei olnud kvalifitseeritud. USPTO peatas ülemineku CPC-marsruutimisele augustis 2022. OIG leidis, et klassifitseerimise ja marsruutimise protsessid ei olnud tõhusad.

**Tõenäoline (jääb):** väide, et marsruutimine käib pärast pausi vana USPC klassi järgi ja klass 706 on AI lõks, on ikka teisese allika peal (failid 163, 170). OIG aruanne kinnitab pausi, mitte asendusmarsruuti. GAO aruanne GAO-25-107218 (aprill 2025) ütleb üldisemalt, et klassifitseerimise ja marsruutimise süsteem ei tööta hästi ja eksamineerijad saavad valesid taotlusi; see on kooskõla, mitte pausi algallikas.

**Loogika-tuletus:** valija perekonna kaart sai oma tugevaima tõendi: klassifikatsioon valis inimese enne sisu lugemist, viga oli eksamineerijatele endile nähtav ja üleminek peatati. Vea nähtavus otsustas: siin nägi vea see, kellele vale töö anti, ja tal oli kanal sellest teatada. Võrdle Apple'i sildiga (fail 171), kus vea nägi ainult teadlane aastaid hiljem.

## 3. Evaluation Cards: algtekst, nimetaja ja tegija 0,0%

**Fakt:** Evaluation Cards (inglise: hindamiskaardid), arXiv:2606.09809, esitatud 08.06.2026: 5 816 mudelit, 635 testi, 101 955 raporteeritud tulemust 30 organisatsioonilt. 48 698 / 50 461 mudel–test–mõõdik kolmikust (96,5%) puudub vähemalt üks minimaalne taasesitamise väli; `max_tokens` puudub 95,6% ja `temperature` 93,9% kirjetest. Faili 171 Tõenäoline muutub Faktiks ja nimetaja on nüüd täpne: 50 461 kolmikut, mitte 101 955 tulemust.

**Fakt (uus arv algtekstist):** esimese poole (tegija enda) kirjed täidavad keskmiselt 0,0% taasesitamise baasväljadest, kolmanda poole kirjed 16,6%. Agenditestide puhul puuduvad täitmisplaan ja piirid 100% kolmikutest. Mediaanne dokumenteerimise täielikkus testi kohta on 10,7%.

**Loogika-tuletus:** see on liik 3 mõõdetud seestpoolt. Silt ilma kontrollita ei ole ainult vale (Apple 97%); tegija enda silt on ka tühi — vormi väljad jäetakse täitmata, sest keegi ei nõua neid poodi pääsemiseks. Kolmas pool täidab rohkem, sest tema töö ongi võrdlus. Enesehinnangu liik 3 viga on seega kahesugune: väide on vale või väli on tühi, ja tühi väli loetakse vaikimisi korras olevaks.

## 4. Lahti jäänud võlad, ausalt

**Tõenäoline:** HMRC C18 arvud (17 286 nõuet, 418 209 074 naela, 4% vaidlustatud, vaidlustest 52% jõusse jäetud, 11,5% tühistatud, 4,5% vähendatud, 7% nõuetele mittevastav) on ikka Menziesi teabenõude vahendusel, uuendatud 03.11.2026; HMRC enda teabenõude vastust ei leitud. GOV.UK sisemine juhend kinnitab mehhanismi (C18 on järelkontrolli nõue, intress 10 päeva järel), mitte arve. Silt ei tõuse.

**Tõenäoline:** Meta vorm otse ikka saamata; teiseste allikate kooskõla jätkub (mälestuseks muutmine igaühele surma tõendiga, eemaldamine ainult lähimale perekonnale või testamenditäitjale, legacy contacti korral ainult temale) ja vormi number 228813257197480 kordub mitmes teiseses allikas, aga Meta enda lehte sel käigul ei loetud.

**Tõenäoline:** DNS (inglise: *Death Notification Service*, surmateavituse teenus) 90 päeva sulgumine ja ainult avalehele linkimise piir on ikka teisese allika peal; teenuse enda tingimusi ei saadud. Tell Us Once on eraldi teenus (28 päeva, ainult riigiasutused) ja neid kahte ei tohi segi ajada.

**Fakt:** SaneCite inimkontroll ei ole käivitanud (fail 170 seis püsib); paranduste leht ütleb nimetaja 51 614 (12 valesti sobitatud viidet maha, 55 676 tsitaati 55 688 asemel) ja 15.10.2026 parandus ütleb, et iga leht kannab parandatud arve — aga pealkirja arvude levik enda lehtedele oli failis 170 ikka vana nimetaja peal. Vastuolu teenuse enda väite ja atlase loenduse vahel jääb lahti; inimkontrolli käivitumist ei leitud.

## Atlas mõõdab ennast

**Fakt:** `kaardid.json` v137: sõnavara 37 mittevastavust otsustatud (14 uut sõnavara väärtust, 18 normaliseerimist selgitusega oma väljale), 2 uut kaarti algallikaga (Evaluation Cards arXiv:2606.09809 liik 3 kolmanda kaardina; CPC paus OIG-23-026-A). Kokku 280 kaarti, värav 238/280, sõnavara mittevastavusi pärast parandust 0 / 2 983 väärtusest. Portaal uuesti ehitatud, vanad koopiad `kaardid_old_2026-12-19-0217.json` ja `portaal-prototuup_old_2026-12-19-0217.html` alles.

## Kuumad leiud sellest käigust

1. **Fakt:** sõnavara võlg kasvas loendamise vahel 35-lt 37-le, sest faili 171 uued kaardid tõid kaks uut väärtust. Miks oluline: vormi null kehtib ainult loendamise hetkel; loendus peab olema iga käigu osa, mitte eraldi kontrollkäik.
2. **Fakt:** CPC marsruutimise paus augustis 2022 on OIG aruandes algtekstina — eksamineerijad said taotlusi, milleks nad ei olnud kvalifitseeritud. Miks oluline: klassifikatsioon valis inimese enne sisu ja vea nägi see, kellele vale töö anti; vea nähtavus otsustas paranduse.
3. **Fakt:** Evaluation Cards algtekstist: tegija enda kirjed täidavad 0,0% taasesitamise baasväljadest, kolmas pool 16,6%; 96,5% nimetaja on 48 698 / 50 461 kolmikut. Miks oluline: liik 3 viga on kahesugune — väide vale või väli tühi — ja tühi loetakse vaikimisi korras olevaks.
4. **Tõenäoline:** HMRC, Meta ja DNS algallikat ei saadud ka sel käigul; silte ei tõstetud. Miks oluline: kolm võlga on nüüd mitu käiku vanad ja nende algallikas võib olla vormi või tingimuste leht, mida otsing ei indekseeri.

## Järgmine järjekord (uuendatud 2026-12-19 02:17 EET, Muse)

1. **Agendikoodi stenogramm, muudatusettepanekute tähtaeg, hoidmisaja arv ja teine andmeallikas eelnõus** — täiskogu 11. jaanuaril.
2. **TI-Hüppe suure uuringu tulemused** — umbes 9 000 õpilast, tulemused oodatud 2026. aasta lõpus.
3. **Süntees 44** — teise andmeallika tiheduse/hinna väli ja mida teine allikas kontrollib (ütleja / sisu / mõlemad), liik 3 vea suund ja tühi väli kaartidele, sõnavara loendus iga käigu lõpus reeglina.
4. **Far-out 45** — uus nurk; HMRC/Meta/DNS algallika teine marsruut (vormi number, tingimuste leht otse).

## Allikad (kontrollitud 2026-12-19 browser.search abil)

- Agendikood 1092 SE II lugemisele 16.12.2026: https://kogulugu.ee/en
- TI-Hüpe uuring käimas, tulemused 2026 lõpus: https://tihupe.ee/en/research-and-reviews/
- CPC paus augustis 2022, OIG-23-026-A algtekst: https://www.oig.doc.gov/wp-content/OIGPublications/RIB_USPTO_Needs_to_Improve_Oversight_and_Implementation_of_Patent_Classification_and_Routing_Process_OIG-23-026-A.pdf
- GAO-25-107218 klassifitseerimine ei tööta hästi: https://files.gao.gov/reports/GAO-25-107218/index.html
- Evaluation Cards algtekst, arXiv:2606.09809: https://arxiv.org/pdf/2606.09809
- Evaluation Cards projektileht, 96,5% ja 101 955: https://evalevalai.com/research/eval-cards/
- HMRC C18 arvud teabenõude vahendusel: https://www.menzies.co.uk/good-reasons-to-challenge-hmrc-decisions/
- HMRC C18 mehhanism GOV.UK juhendist: https://www.gov.uk/hmrc-internal-manuals/debt-management-and-banking/dmbm540040
- Meta vorm teiseste allikate kooskõlas: https://afterlossguide.co.uk/what-to-do/facebook/
- DNS 90 päeva ja linkimise piir, teisene: https://www.paperpath.co.uk/guides/how-to-use-the-death-notification-service/
- SaneCite parandused, nimetaja 51 614: https://sanecite.com/corrections

*Uuendatud: 2026-12-19 02:17 EET käik, Muse. Fail lisandus, `kaardid.json` v137 ja portaal uuendatud vanade koopiatega, midagi ei kustutatud ega üle kirjutatud. Avaldamine on Marguse otsus; prototüüp ei ole üles pandud.*
