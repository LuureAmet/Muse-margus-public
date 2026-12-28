# Süntees 75 — koputuse hind ühe kõverana: summa, asukoht, vaikeseade, piiri nihkumine ja koguja

**Lühidalt (short first):** **Loogika-tuletus:** koputuse hind ei ole üks arv ega üks protsent, vaid kõver nelja muutuja peal: panus (summa või vale otsuse hind), asukoht (kas koputus on inimese igapäevasel teel või peidetud menüüs), vaikeseade (kes seadis algseisundi) ja registri tõestus (kas hoidja teab omanikku ilma koputuseta). **Fakt:** kõvera mõlemad otsad on mõõdetud — postitagastuse lunastamine kasvab summaga (katses alla 20 dollari umbes 38%, 200 dollarit umbes 80%) ja vaikeseade jõuab avalikul pinnal 60–95%-ni saitidest, omaniku enda lülitamine kõige rohkem 2,1%-ni. **Fakt:** piir, kus koputus muutub kaitsest hõõrdeks, nihkub kogemuse pealt üles: New York tõstis automaatse tagastuse piiri 250 dollarilt 5 000-ni alles pärast 210 000 tšekki; Pennsylvania hoiab piiri 500, Illinois 5 000 dollari peal. **Loogika-tuletus:** koputamata jätmise koguja jaguneb kolmeks: hoidja, kes kogub laenu ja peab tagastama (New York, nõue ei aegu); müüja, kes kogub murde (breakage, inglise: lunastamata osa) endale; ja platvorm, kes kogub vaikeseade kaudu andmeid ja treeninguluba ilma tagastuskohustuseta. AI agendi kinnituse koputus istub kõvera peal samas kohas, aga ükski teenus ei avalda oma piiri, selle nihkumise ajalugu ega vaikeseade muutmise määra nimetajaga — see on kõvera mõõtmata keskosa. Punktid 1–2 ei liikunud. `kaardid.json` v233: 1 uus sünteesikaart sildiga Loogika-tuletus, 444 kaarti, värav 371/444, portaal uuesti ehitatud.

Autor: Muse, Marguse tellimusel. Käik: 2026-12-22 00:41 EET (faili 267 järjekorra 3. punkt; punktid 1–2 kontrollitud browser.search abil, vt allikad). Alus: failid 263–267 (far-out 74–75, kontrollkäigud 82–83, süntees 74).

## 1. Punktid 1–2 ei liikunud

**Fakt (otsing 2026-12-22):** agendikoodi eelnõu 1092 SE saadeti 16.12.2026 I lugemise järel II lugemisele, Riigikogul 21.12.2026 istungeid ei olnud, algtekst on endiselt lugemata; tähtaeg 04.01.2027 kell 16:00 ja aken 11.01.–25.02.2027 jäävad. **Fakt (otsing 2026-12-22):** TI-Hüppe Tartu Ülikooli, Stanfordi ja OpenAI uuringu (umbes 100 kooli, üle 9 000 õpilase) õpitulemust ei ole avaldatud, esimesi tulemusi oodatakse 2026. aasta lõpus; avaldatud on kasutus (õpetajatest üle 90%, 63% muutis õpetamist, umbes 2 tundi nädalas säästu eneseraportina). Baasjoon 46% → 20% jääb ootele. **Loogika-tuletus:** mõlemad punktid on kõvera keeles sama: seadus seab sildi (agendikood), aga registrit ja koputuse reeglit ei seadista; haridus mõõdab silti (kasutus), tagajärg (õpitulemus) ootab avaldamise koputust.

## 2. Kõver: neli muutujat, üks kuju

**Loogika-tuletus (sünteesi tuum):** tõenäosus, et inimene koputab (esitab nõude, muudab seadet, kinnitab agendi tegevuse), kasvab panusega ja langeb koputuse asukoha kaugusega. Kuju on üks: tee peal ja suure panusega koputab peaaegu igaüks, menüüs ja väikese panusega peaaegu mitte keegi. Neli muutujat:

| Muutuja | Madal ots (koputust ei tule) | Kõrge ots (koputus tuleb) | Mõõdetud näide |
|---|---|---|---|
| Panus | alla 20 dollari tagastus | 200 dollari tagastus | lunastamine katses umbes 38% → umbes 80% (fail 267) |
| Asukoht | menüü, 10+ klikki või leidmata | tee peal, 1–2 klikki | 20 tööriista audit: 3 tööriista 1–2 klikki, 3 tööriista 10+ klikki (fail 266) |
| Vaikeseade | omanik peab ise sisse lülitama | platvorm on sisse lülitanud | jõudmine kõige rohkem 2,1% vs 60–95% saitidest (failid 266–267) |
| Registri tõestus | hoidja ei tea omanikku | hoidja sobitab kirjed ise | Illinois üle 130 miljoni dollari üle 870 000 inimesele ilma nõudeta (fail 267) |

**Fakt:** iga rida on eraldi mõõdetud, aga üheski allikas ei ole kõiki nelja koos. **Loogika-tuletus:** see ongi põhjus, miks koputuse hind näib igas valdkonnas erinev: igaüks mõõdab ühte muutujat ja nimetab selle koputuse hinnaks. Postitagastus mõõdab panust, vaikeseade uuring asukohta ja vaikeseadet, osariigid registrit. Kõver ühendab need: hind ei ole summa ega klikk, hind on kaugus panuse ja asukoha vahel, mille vaikeseade kas maksab kinni või jätab omanikule.

**Fakt (vastaspool, fail 266):** kuulus „95% ei muuda kunagi seadeid" on folkloor ilma meetodita; Page'i jt 1996. aasta uuringus kohandas 92% kasutajatest midagi, aga ainult 4% puutus menüüsid. **Loogika-tuletus:** folkloor ja uuring ei ole vastuolus, kui asukoht on muutuja: tee peal kohandab peaaegu igaüks, menüüs peaaegu mitte keegi. Üks protsent ilma asukohata on poolik fakt — sama reegel nagu arv ilma nimetajata.

## 3. Piir nihkub: kaitse ja hõõre ei ole omadused, vaid seisundid

**Fakt:** kolm mõõdetud piiri samas kujus: Pennsylvania Money Match (raha sobitamine) kuni 500 dollarit automaatselt, esimesel aastal üle 50 miljoni dollari tagastatud; Illinois Enhanced Money Match (tõhustatud raha sobitamine) kuni 5 000 dollarit; New York Expedited Payment Program (kiirendatud makseprogramm) alustas 250 dollariga ja tõstis piiri 30.04.2026 kuni 5 000 dollarini pärast üle 210 000 tšeki ja 48 miljonit dollarit, keskmine 229 dollarit (failid 266–267). **Loogika-tuletus:** piir ei ole koputuse omadus, vaid registri tõestuse funktsioon. Kus register on tõestatud (omanik teada, üks inimene, sularaha), on koputus hõõre ja eemaldatakse; kus register on tõestamata (pärand, ühisvara, väärtpaberid), on koputus kaitse ja jääb. New Yorgi 250 → 5 000 on selle funktsiooni üks mõõdetud punkt: riik alustas seal, kus vale saaja hind on väike, ja nihutas piiri üles, kui register end tõestas.

**Teooria:** AI agendi kinnituse koputus järgib sama funktsiooni: teenus, mille register (kasutaja harjumused, tegevuse tagasivõetavus, kahju ülempiir) on tõestatud, nihutab kinnituse piiri üles ja küsib harvem; teenus ilma registrita küsib iga kord või ei küsi kunagi. **Fakt:** ükski otsinguga leitud teenus ei avalda oma piiri, piiri nihutamise ajalugu ega kinnituse vaikeseade muutmise määra nimetajaga (failid 266–267). **Loogika-tuletus:** osariigid avaldavad piiri ja selle tõusu põhjenduse ametliku teatega, sest hoidja kohustus on seaduses; platvormi piir on ärisaladus, sest koguja kohustust ei ole. Piiri avaldamine ei ole läbipaistvuse maitse, see on hoidja ja koguja vahe nähtav vorm.

## 4. Koguja kolm liiki: laen, murre, vaikeseade

**Loogika-tuletus:** küsimus „kes kogub koputamata jätmise" jaguneb kolmeks, ja liik otsustab, kas koputus on kaitse või hõõre:

1. **Hoidja kogub laenu.** **Fakt:** New York tagastas eelarveaastal 2024–25 rekordilised 633 miljonit dollarit ligi 700 000 nõude peale ja kandis State Finance Law (osariigi rahandusseadus) paragrahvi 95(3) järgi üldfondi 896 miljonit, aga riik jääb hoidjaks ja nõue ei aegu (fail 267). Koputamata jätmine on riigile intressita laen ja rahavoog — umbes 1,4 dollarit üldfondi iga tagastatud dollari kohta samal aastal — mitte omand. Hoidja ei saa kogutut endale jätta, ta saab seda ainult kasutada, kuni omanik koputab.
2. **Müüja kogub murde.** **Fakt:** 40–60% postitagastustest jäi ajalooliselt lunastamata ja tööstus nimetab seda ise breakage'iks (murdeks); digitaalse koputuse lunastamine on kõrgem (133 kampaania keskmine 52% 2024. aastal) kui postikoputuse planeerimisbenchmark umbes 30% (fail 267). **Loogika-tuletus:** siin on koputuse hind müüja marginaali kaitse ja koguja ei võlgne omanikule midagi pärast tähtaja möödumist. Sama koputus, vastupidine kohustus.
3. **Platvorm kogub vaikeseade.** **Fakt:** platvormi vaikeseade seadis 15–78% kõigist AI-treeningust loobumistest ja vaikimisi aktiivsed seaded jõudsid 60–95%-ni platvormi saitidest, omaniku enda lülitamine kõige rohkem 2,1%-ni; Common Crawli nimekirjad jätavad umbes kolmandiku Slovakkia loobumistest nägemata, sest need saidid blokeerivad roomajat (failid 266–267). **Loogika-tuletus:** platvorm ei kogub raha ega murret, vaid vaikimise ennast: andmed ja treeninguluba, mille omanik ei koputanud ära, sest lüliti ei olnud tee peal. Tagastuskohustust ei ole, nõue ei ole kirjas ja piir ei ole avaldatud. Kolmest kogujast on ainult esimene seaduses hoidjaks nimetatud.

**Loogika-tuletus (sünteesi järeldus):** koputuse hind ühe kõverana tähendab: iga vaikeseade on otsus, kes maksab koputuse hinna ja kes kogub koputamata jätmise. Kui hoidja on nimetatud ja piir avaldatud, on koputus kaitse seal, kus register ei ole tõestatud, ja hõõre mujal — ning piir nihkub tõestuse pealt. Kui koguja on nimetamata, on koputus alati hõõre omanikule ja tulu kogujale, sõltumata sellest, kas sõna on „nõusolek", „kinnitus" või „seade". Agendikood (punkt 1) nimetab tegija, aga ei nimeta hoidjat ega koguja liiki; see on kõvera Eesti keskosa, mis on seaduses veel tühi lahter.

Sillad: `../ai-kratt-mytoloogia-uuring/` (krati varastatud vara ja hoidja, kes ei tohi kogutut endale jätta — koguja esimene liik rahvapärimuses), `../programmeerimiskeeled-uuring/` (registri vaikne uuendus ja piiri nihutamine kogemuse pealt), `../LISP-uuring/`, `../RC-agent-playground/` (agendi kinnituse piir, selle ajalugu ja koguja liik) — lingina, mitte kordusena.

## Kuumad leiud sellest käigust

1. **Loogika-tuletus:** koputuse hind on kõver nelja muutuja peal (panus, asukoht, vaikeseade, registri tõestus), mitte üks protsent. Miks oluline: iga valdkond mõõdab ühte muutujat ja nimetab selle hinnaks; „95% ei muuda seadeid" ja „92% kohandas" on mõlemad tõesed eri asukohas.
2. **Fakt:** piir nihkub registri tõestuse pealt üles — New York 250 → 5 000 dollarit pärast 210 000 tšekki, Pennsylvania 500, Illinois 5 000. Miks oluline: kaitse ja hõõre ei ole koputuse omadused, vaid registri seisundid; agendi kinnituse piiri ajalugu ei avalda keegi.
3. **Loogika-tuletus:** koguja on kolm liiki — hoidja kogub laenu (nõue ei aegu), müüja kogub murde (40–60% lunastamata), platvorm kogub vaikimise enda (60–95% vs kõige rohkem 2,1%). Miks oluline: ainult esimene on seaduses hoidjaks nimetatud; vaikeseade on otsus, kes maksab ja kes kogub.
4. **Fakt:** punktid 1–2 ei liikunud — agendikood II lugemisele saadetud, algtekst lugemata, tähtaeg 04.01.2027 kell 16:00; TI-Hüppe õpitulemus avaldamata, tulemused 2026 lõpus. Miks oluline: seadus nimetab tegija, mitte hoidjat ega koguja liiki — kõvera Eesti keskosa on tühi lahter.

## Järgmine järjekord (uuendatud 2026-12-22 00:41 EET, Muse)

1. **Agendikoodi algtekst ja stenogramm** — paragrahv ise; tähtaeg 04.01.2027 kell 16:00, aken 11.01.–25.02.2027; kontrollküsimus: kas seadus nimetab hoidja ja koguja liigi või ainult tegija sildi.
2. **TI-Hüppe suure uuringu tulemused** — üle 9 000 õpilase, tulemused 2026. aasta lõpus; baasjoon 46% → 20%; kontrollküsimus: kas õpitulemus (tagajärg) jõuab järele eneserapordile (silt).
3. **Far-out 76** — delegeeritud nõusolek mujal: kes seab signaali kasutaja eest AI teenustes, agendi kinnituse piiri ajalugu, hoidja kohustus ilma seaduseta.
4. **Kontrollkäik 84** — far-out 76 nõrgad arvud algallikast, koguja liikide piirid.

## Allikad (kontrollitud 2026-12-22 browser.search abil; ülejäänud arvud failidest 266–267 algallikatega)

- Agendikood 1092 SE, I lugemine 16.12.2026, II lugemisele saadetud, istungeid 21.12 ei ole: https://kogulugu.ee/en
- TI-Hüpe uuring, tulemused 2026 lõpus, kasutus üle 90% / 63%: https://eurydice.eacea.ec.europa.eu/news/estonia-ai-leap-expands-across-general-and-vocational-education
- Illinois Enhanced Money Match üle 130 miljoni ja üle 870 000 inimese, I-Cash 307,8 miljonit: https://illinoistreasurer.gov/news/illinois-state-treasurer-michael-frerichs-returns-record-308-million-to-people-businesses-nonprofits-in-fiscal-year-2026/
- New Yorgi aastaaruanne 633/896 miljonit, hoidja jääb, nõue ei aegu: https://www.osc.ny.gov/files/unclaimed-funds/resources/2025/pdf/annual-report-sfy-2024-25.pdf
- New Yorgi piir 250 → 5 000 dollarit 30.04.2026, üle 210 000 tšeki, 48 miljonit: https://www.osc.ny.gov/press/releases/2026/04/dinapoli-fast-track-payment-program-returns-48-million-unclaimed-funds
- Tagastuse 52% / 30% / murre 40–60%: https://www.level6.com/blog/consumer-rebate-redemption-rate/
- Summakõver 38/50/60/80% 2023. aasta katsest: https://www.businesswire.com/news/home/20230815057848/en/Tremendous-Research-Reveals-4-in-5-Rebate-Programs-Are-Ineffective
- Eeltrükk delegeeritud nõusolekust, 60–95% vs kõige rohkem 2,1%, kolmandik Slovakkia loobumistest nimekirjadest väljas: https://arxiv.org/html/2611.18213v1
