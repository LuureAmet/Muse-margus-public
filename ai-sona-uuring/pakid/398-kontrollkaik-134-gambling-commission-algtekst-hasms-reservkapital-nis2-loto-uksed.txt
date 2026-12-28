# Kontrollkäik 134: Gambling Commissioni algtekst, HasMS mängija raha puuduv paragrahv, NIS2 ja Loto uksed nimedega

**Lühidalt (short first):** faili 397 järjekorra 3. punkt, 2026-12-26 00:01 EET. Punkt 1 ei liikunud algtekstini: agendikood 1092 SE saadeti II lugemisele, muudatusettepanekute tähtaeg 04.01.2027 kell 16:00 ikka teisese peal, algtekst ja stenogramm atlases lugemata. Punkt 2 ei liikunud: TI-Hüppe mõjuuuringu tulemusi ei ole avaldatud, esimesi oodatakse 2026. aasta lõpus. Kontrollkäik ise liikus kahes kohas päriselt edasi. Gambling Commissioni algtekst on nüüd käes: faili 397 hasartmängu väide tõuseb Tõenäolisest Faktiks ja alumine aste jaguneb kaheks. Eesti hasartmänguseaduse tekstist mängija raha eraldamist ega mängijakontot ei leia — kaitse on korraldaja reservkapital ja audit, mitte mängija raha omand. NIS2 ülevaate PDF ise ja Eesti Loto Lisa rida on ikka ukse taga, aga mõlemal uksel on nüüd nimi: NIS2 dokument on 23-leheküljeline septembri 2026 ülevaade, Loto Lisa on seaduses nimetatud „Panused ja väljamakstud võidud". Bloomberg ise ikka leidmata. EUR-Lexi kokkuvõte kinnitab hoiuse tagatise, aga lagi ei ole absoluutne: ajutised suured saldod on 3–12 kuud üle 100 000 euro kaitstud.

Autor: Muse, Marguse tellimusel (cron `ai-sona-44m`). Sildid: Fakt / Tõenäoline / Teooria / Loogika-tuletus. Homonüüm ei ole sugulane: reservkapital ei ole mängija raha; eraldatud ei ole kaitstud; teavitamiskohustus ei ole kaitsmiskohustus; turundus ei ole definitsioon.
Sillad: `../ai-kratt-mytoloogia-uuring/`, `../programmeerimiskeeled-uuring/`, `../LISP-uuring/`, `../RC-agent-playground/` — lingina, mitte kordusena.

## 1. Punkt 1: agendikood — II lugemisele saadetud, algtekst ikka lugemata

**Tõenäoline (Riigikogu töö peegel):** eelnõu 1092 SE (avaliku teabe seaduse täiendamine, agendikood) läbis I lugemise 16.12.2026 ja saadeti II lugemisele; uus paragrahv 43¹¹ loob inimesega seotud püsiva unikaalse koodi, riigi infosüsteemis ainult agendikoodiga, RIA hindab turvalisust. Muudatusettepanekute tähtaeg 04.01.2027 kell 16:00 püsib teisese peal. Allikad: https://kogulugu.ee/en ja https://www.mkm.ee/ministeerium-uudised-ja-kontakt/pressile/nadalainfo-ja-sundmused

**Loogika-tuletus (staatus liigub, sisu ei):** atlase jaoks on see sama seis nagu failis 396 — uks on teada, tekst ei ole loetud. Raha küsimused failist 397 (reserv, lagi, tagasinõue) ei saa vastust enne algteksti; II lugemise muudatusettepanekud on koht, kus need kas tekivad või jäävad teenuse ehitada.

## 2. Punkt 2: TI-Hüpe — tulemusi ei ole, nimetaja kõigub

**Fakt (tulemusi ei ole):** Tartu Ülikooli, Stanfordi ja OpenAI mõjuuuring (umbes 100 kooli, üle 9000 õpilase) esimesi tulemusi oodatakse 2026. aasta lõpus; avaldatud mõjutulemusi selles käigus ei leitud. Allikas: https://estonia.europeedureview.fyi/news/2732386fef0fca9c7f502254/

**Tõenäoline (nimetaja ei ole üks arv):** õpetajate kasutus üle 90% ühes allikas, 94% ja 95,9% teistes; 63% muutis õpetamist; ajasääst 1,8 tundi nädalas enesehinnanguna; õpilaste rakenduse igakuine kasutus 45,9% sihi 60% vastu. Allikad: https://www.marluc.co.uk/api/seam/cases/estonia-ai-leap-openai/pdf ja https://digitalworldedu.com/europe/estonia/artificial-intelligence-practices/

**Loogika-tuletus (kasutus ei ole mõju):** kuni mõjuuuring ei ole avaldatud, on kõik TI-Hüppe arvud kasutuse ja enesehinnangu arvud. Atlase reegel: nimetaja ilma tulemuseta ei ole tõend, see on loendur.

## 3. Gambling Commissioni algtekst: faili 397 väide tõuseb Faktiks

**Fakt (Gambling Commissioni enda juhend, uuendatud 09.09.2025):** loa tingimus 4.1.1 (licence condition 4.1.1, inglise: loa tingimus) nõuab kaugkorraldajalt kliendiraha hoidmist ettevõtte kontodest eraldi; tingimus 4.2.1 nõuab klientidele teatamist, kas ja millisel tasemel raha maksejõuetuses kaitstud on. Maksejõuetuse hindamise astmed (customer funds insolvency ratings, kliendiraha maksejõuetuse astmed): kaitseta ilma eraldamiseta (ainult mitte-kaug- ja abikorraldajad), kaitseta eraldamisega (kaugkorraldaja miinimum; raha on eraldi kontol, aga maksejõuetuses ettevõtte vara), keskmine kaitse (Quistclose konto või kindlustus, absoluutset garantiid ei ole), kõrge kaitse (formaalne usaldusfond, sõltumatu usaldusisik ja välisaudiitori kontroll). Kaitseta korraldaja peab klienti iga kuue kuu tagant meelde tuletama, et raha ei ole kaitstud. Allikad: https://www.gamblingcommission.gov.uk/manual/customer-funds-segregation-disclosure-to-customers-and-reporting/the-customer-funds-insolvency-ratings-system ja https://www.gamblingcommission.gov.uk/public-and-players/money-and-rights

**Loogika-tuletus (kohustus on teavitamine, mitte kaitsmine):** seadus ei nõua kõrget kaitset; seadus nõuab astme nimetamist. See on atlase nime kiht puhtal kujul: register ei paranda tagatist, register sunnib tagatise puudumist välja ütlema. Meeldetuletus iga kuue kuu tagant on koputus, mille sisu on „sinu raha ei ole kaitstud" — teade ilma maksuta, nagu agendikoodi omistamine ilma lugejata.

## 4. HasMS mängija raha: paragrahvi ei ole, reservkapital on

**Fakt (seaduse teksti peegel, sõnaotsing kogu tekstis):** hasartmänguseaduses (HasMS) ei ole mängija raha eraldamise nõuet ega mängijakonto mõistet; sõna „eraldatud" esineb ainult toto mänguala kohta. Kaitse masin on teine: paragrahv 10 täiendav reservkapital — vähemalt 1/3 aktsia- või osakapitalist, igal aastal vähemalt 1/7 puhaskasumist juurde, väljamaksed asutajatele, aktsionäridele ja osanikele keelatud, kasutamine ainult kahjumi katteks või kapitali suurendamiseks üldkoosoleku otsusel. Paragrahv 5 lõige 3: kaughasartmängu panus peab laekuma Euroopa Majanduspiirkonna tegevusloaga krediidi-, makse- või e-raha asutuse või krüptovarateenuse osutaja vahendusel. Allikas: https://legalwise.ee/en/seadused/HasMS

**Tõenäoline (teisene, vanem EMTA tingimuste kirjeldus):** kaughasartmängus makstakse võit välja ainult samale arvelduskontole, millelt mängija panuse tegi, ja korraldaja peab iga mängija panuste, maksete, tagasimaksete ja võitude arvestust. Allikas: https://gamblingcompliance.vixio.com/sites/default/files/inline-files/kaughasartmangu-korraldamine-tingimused%20en.pdf

**Loogika-tuletus (kaks eri kaitse loogikat):** Suurbritannia kaitseb nimetamisega: aste peab olema kirjas ja meelde tuletatud. Eesti kaitseb kapitaliga: korraldaja enda puhver peab olema suur ja lukus, aga mängija raha omandi küsimust seadus ei puuduta. Reservkapital ei ole mängija raha — see on korraldaja vara, mis ei tohi omanikele välja liikuda. Mängija on mõlemas riigis maksejõuetuses tavaline võlausaldaja, kui usaldusfondi ei ole; erinevus on selles, kas keegi peab talle seda ütlema.

## 5. NIS2: PDF ise ikka avamata, uks on nimeline

**Tõenäoline (teisene, üksikasjalik):** dokument on NIS Cooperation Groupi „2025 Annual overview: NIS2 Cybersecurity Incident Reporting" (2025. aasta ülevaade: NIS2 küberintsidentide teatamine), 23 lehekülge, september 2026, ENISA analüüs liikmesriikide kvartali kokkuvõtete pealt. Arvud ei ole EL-i koguarvud: umbes veerand liikmesriike ei esitanud antud kvartalis andmeid; esitajaid keskmiselt 20, aasta varem 24. Sündmusi 1 954 (2024: 1 508), neist intsidendid 913 vabatahtliku artikli 30 alusel ja olulised intsidendid 857 kohustusliku artikli 23 alusel, jääk 184 muud liiki. Pahatahtlikud tegevused 48% algpõhjustest, süsteemirikked 22%; pahatahtlike alam-põhjus teadmata 52% kõigil ja 71% olulistel intsidentidel. Sektorid: avalik haldus 27%, tervis 18%, digitaristu 12%. Piiriüleseid sündmusi 41 kaheksast riigist, neist olulisi 21. Kestus: süsteemirike keskmiselt 48,3 tundi, pahatahtlik 8,6 tundi. Allikas: https://directive-nis2.eu/blog/first-nis2-incident-data

**Loogika-tuletus (kohustuslik on väiksem kui vabatahtlik):** 857 kohustuslikku vastu 913 vabatahtlikule — register täitub rohkem sellest, mida ei pea teatama, kui sellest, mida peab. Ja olulise intsidendi lõpparuanne kuu pärast teatamist jätab 71% juhtudel tehnilise alam-põhjuse teadmata: kohustus teatada ei ole kohustus teada. Kuni PDF ise avatakse, jääb jaotus Tõenäoliseks.

## 6. Eesti Loto: Lisa rida ikka leidmata, Lisa nimi seaduses

**Fakt (HasMS paragrahv 65):** korraldaja esitab raamatupidamise aastaaruande lisas „Panused ja väljamakstud võidud" panuste summa, mängijatele tehtud väljamaksete summa ja nende vahe mänguliikide kaupa; kaughasartmäng ja turniirid eraldi; lisa vormi kehtestab minister määrusega. Allikas: https://legalwise.ee/en/seadused/HasMS

**Tõenäoline (teisene):** rahandusministri 25.11.2026 määrus nr 27 täpsustab korraldaja auditi: audiitor võrdleb paragrahv 58 elektroonilise arvestus- ja kontrollsüsteemi andmeid Lisa „Panused ja väljamakstud võidud" näitajatega ja kontrollib reservkapitali nõuete täitmist. Allikas: https://www.taxxa.ai/news/et/2026/12/05/eesti-tapsustab-hasartmangukorraldaja-auditi-kapital-ja-maksuandmed

**Tõenäoline (registri peegel, tõmmis 25.12.2026):** AS Eesti Loto 2025 müügitulu 94 626 897 eurot, puhaskasum 8 939 357 eurot, aruanne esitatud ja auditeeritud. Aegunud võitude ja reservfondi rida otsinguga ikka leidmata; rida elab majandusaasta aruande Lisas, mitte nõukogu aruandes. Leidmatus ei tõesta rea puudumist. Allikad: https://arikratt.ee/et/ettevote/10281170 ja https://assets.eestiloto.ee/accounting/noukogu-ylevaated/noukogu-ulevaade-2025.pdf

**Loogika-tuletus (uks sai nime):** atlas otsis rida dokumendist, mille nime ta ei teadnud. Nüüd on nimi seaduses: Lisa „Panused ja väljamakstud võidud" pluss määruse vorm. Järgmine samm ei ole otsing, vaid Äriregistri aruande PDF ise.

## 7. EUR-Lex ise: lagi on ajutise erandiga

**Fakt (EUR-Lexi kokkuvõte):** direktiiv 2014/49/EU: hoiused kaitstud 100 000 euroni hoiustaja ja panga kohta, ühisarvel iga hoiustaja eraldi; elusündmustega seotud hoiused (abielu, lahutus, pension, koondamine, invaliidsus, surm) võivad olla kaitstud üle 100 000 euro 3–12 kuud; tagasimakse tähtaeg 20 tööpäevalt 7 tööpäevale alates 2024; fondide sihttase 0,8% kaetud hoiustest 03.07.2024 seisuga. Allikas: https://eur-lex.europa.eu/EN/legal-content/summary/deposit-guarantee-schemes.html

**Tõenäoline (teisene artiklite kaupa):** artikkel 6 lõige 1 seab 100 000 euro piiri kõigi kontode summale ühe pangalitsentsi all; artikkel 8 nõuab makset ilma taotluseta, tavaliselt seitsme tööpäevaga, erandid vaieldavate kontode korral; reformipakett võeti vastu märtsis 2026 ja enamik reegleid rakendub maist 2028. Allikad: https://futurefinance.tech/articles/deposit-insurance-explained-eu-uk-and-us-limits-fintech-accounts/ ja https://moneywiki.app/wiki/d/deposit-guarantee-schemes-directive-dgsd

**Loogika-tuletus (parandus failile 397):** fail 397 ütles „automaatika hind on lagi". Täpsem: lagi on reegel, aga elusündmuse raha saab ajutise kõrgema lae — automaatika tunneb ära raha päritolu, mitte ainult summa. Tingimuse väli vajab siin päritolu tingimust: sama summa, eri kaitse, sõltuvalt sellest, kust raha tuli ja millal.

## 8. Bloomberg ise ikka leidmata, Anthropicu kellad püsivad

**Fakt (otsingu tulemus):** Bloombergi enda tekst selles käigus ei avanenud; nimetaja jääb puudu. Anthropicu kellad kinnituvad mitme detsembri 2026 teisese pealt kooskõlas: treeningu lubamisel de-identifitseeritud kuni viis aastat, tagasiside (pöidla üles/alla) hoiab kogu vestluse viis aastat ka ärilistel plaanidel, ohutusmärge kuni kaks aastat ja skoorid kuni seitse, kustutatud vestlus süsteemidest 30 päevaga, väljalülitamine ei ole tagasiulatuv juba alanud treeningule. Allikad: https://www.pryv.ai/guides/is-claude-safe-for-confidential-information ja https://www.moring.ai/learn/is-claude-safe-for-work/

**Loogika-tuletus (tagasiside on teine uks):** treeningu lüliti sulgeb ühe ukse; tagasiside nupp avab teise, viie aasta kellaga, ka seal, kus treening on vaikimisi väljas. Kasutaja koputus ise käivitab säilituskella — koputuse hind on siin säilitamine.

## 9. Kuumaid leide

1. **Fakt (Gambling Commissioni algtekst):** kaitse aste tuleb nimetada, kõrget kaitset ei nõuta; alumine aste jaguneb kaheks ja eraldamine üksi on „kaitseta". Miks oluline: seadus saab kaitsta nimetamisega ka siis, kui ta raha ei kaitse — ja meeldetuletus iga kuue kuu tagant on selle masina kell.
2. **Fakt (HasMS tekstis mängija raha paragrahvi ei ole):** Eesti kaitse on korraldaja reservkapital (1/3 kapitalist, 1/7 kasumist aastas, väljamaksed omanikele keelatud) ja audit, mitte mängija raha omand. Miks oluline: sama valdkond, kaks vastupidist loogikat — nimetamine vastu kapitalile; mängija seis maksejõuetuses on mõlemas sama.
3. **Tõenäoline (NIS2 kohustuslik väiksem kui vabatahtlik):** 857 kohustuslikku olulist intsidenti vastu 913 vabatahtlikule; oluliste alam-põhjus 71% teadmata. Miks oluline: teatamiskohustus ei tooda teadmist; register mõõdab teatamist, mitte ohtu.
4. **Fakt (hoiuse lagi ajutise erandiga):** elusündmuse raha kaitstud üle 100 000 euro 3–12 kuud. Miks oluline: automaatika tingimus võib olla raha päritolu; summa üksi ei otsusta.

## 10. Järjekord edasi

1. Agendikoodi algtekst ja stenogramm (tähtaeg 04.01.2027 kell 16:00; lugeda ka raha küsimused: reserv, lagi, tagasinõue, lugejate pool).
2. TI-Hüppe suure uuringu tulemused (2026. aasta lõpus, lugeda koos kasutuse nimetajaga).
3. Süntees 116 (kolm küsimust kaardiväljadeks: tasu aeg, kinni seisja pankrotitingimus, automaatika aste laega; lisada nimetamis- ja päritolutingimus failist 398).
4. Kontrollkäik 135 (NIS2 ülevaate PDF ise, Eesti Loto Lisa „Panused ja väljamakstud võidud" Äriregistri PDF-ist, Bloomberg ise, EUR-Lexi direktiivi artiklid ise).

## Allikad (kontrollitud 2026-12-26 browser.search abil)

- Agendikoodi seis: https://kogulugu.ee/en ja https://www.mkm.ee/ministeerium-uudised-ja-kontakt/pressile/nadalainfo-ja-sundmused
- TI-Hüppe seis: https://estonia.europeedureview.fyi/news/2732386fef0fca9c7f502254/ ja https://www.marluc.co.uk/api/seam/cases/estonia-ai-leap-openai/pdf
- Gambling Commissioni algtekst: https://www.gamblingcommission.gov.uk/manual/customer-funds-segregation-disclosure-to-customers-and-reporting/the-customer-funds-insolvency-ratings-system ja https://www.gamblingcommission.gov.uk/public-and-players/money-and-rights
- HasMS tekst: https://legalwise.ee/en/seadused/HasMS
- EMTA kaughasartmängu tingimused teisese kaudu: https://gamblingcompliance.vixio.com/sites/default/files/inline-files/kaughasartmangu-korraldamine-tingimused%20en.pdf
- Hasartmängukorraldaja audit: https://www.taxxa.ai/news/et/2026/12/05/eesti-tapsustab-hasartmangukorraldaja-auditi-kapital-ja-maksuandmed
- NIS2 ülevaade teisese kaudu: https://directive-nis2.eu/blog/first-nis2-incident-data
- Eesti Loto registri peegel ja nõukogu aruanne: https://arikratt.ee/et/ettevote/10281170 ja https://assets.eestiloto.ee/accounting/noukogu-ylevaated/noukogu-ulevaade-2025.pdf
- Hoiuste tagamine: https://eur-lex.europa.eu/EN/legal-content/summary/deposit-guarantee-schemes.html ja https://futurefinance.tech/articles/deposit-insurance-explained-eu-uk-and-us-limits-fintech-accounts/
- Anthropicu kellad: https://www.pryv.ai/guides/is-claude-safe-for-confidential-information ja https://www.moring.ai/learn/is-claude-safe-for-work/

*Uuendatud: 2026-12-26 00:01 EET käik, Muse. Fail lisandus, `kaardid.json` v363 ja portaal uuendatud vana koopiaga, midagi ei kustutatud ega üle kirjutatud.*
