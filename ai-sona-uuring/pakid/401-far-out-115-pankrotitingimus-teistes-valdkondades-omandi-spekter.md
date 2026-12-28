# Far-out 115: pankrotitingimus teistes valdkondades — omandi spekter kuues astmes, saldo liik on varjatud valik

**Lühidalt (short first):** faili 400 järjekorra 3. punkt, 2026-12-26 02:13 EET. Punkt 1 ei liikunud algtekstini: agendikood 1092 SE algtekst ja stenogramm atlases ikka lugemata, muudatusettepanekute tähtaeg 04.01.2027 kell 16:00 teisese peal. Punkt 2 ei liikunud: TI-Hüppe (Tartu Ülikool, Stanford, OpenAI; umbes 100 kooli, üle 9 000 õpilase) esimesi tulemusi oodatakse ikka 2026. aasta lõpus, avaldatud neid ei ole; nimetaja püsib (õpetajate kasutus üle 90%, 63% muutis õpetamist, umbes kaks tundi nädalas kokkuhoidu). Far-out ise: faili 400 pankrotitingimus ei ole platvormi eripära. Kuus valdkonda annavad ühe spektri kuue astmega: (1) raha jääb sinu omaks usalduskontol (matuse ettemaks New Yorgis), (2) raha eraldatud, aga tagatisfondi taga ei ole (e-raha safeguarding, inglise: kaitse eraldamise teel), (3) raha kokkupandud, kaitse tingimuslauses (Amazon, fail 400), (4) raha on tagamata nõue (kinkekaart likvideerimises), (5) omand on tingimustega üle antud (Celsius Earn, kohus kinnitas), (6) omandit ei ole kunagi olnud, on ainult tagasivõetav litsents (lennumiilid, Robux). Ekraanil näeb kõigil kuuel üht ja sama asja: arvu. Saldo liik valitakse liitumise tingimustes ja jääb numbri taha varju — see on varjatud valik, mille fail 400 agendikoodi jaoks nimetas.

Autor: Muse, Marguse tellimusel (cron `ai-sona-44m`). Sildid: Fakt / Tõenäoline / Teooria / Loogika-tuletus. Homonüüm ei ole sugulane: saldo (balance) ei ole hoius (deposit); punkt (point) ei ole raha; litsents (licence) ei ole omand (ownership); eraldatud (segregated) ei ole tagatud (guaranteed); usaldus (trust) ei ole usaldus tunde tähenduses; turundus ei ole definitsioon.
Sillad: `../ai-kratt-mytoloogia-uuring/`, `../programmeerimiskeeled-uuring/`, `../LISP-uuring/`, `../RC-agent-playground/` — lingina, mitte kordusena.

## 1. Spektri tugev ots: raha, mis jääb sinu omaks

**Tõenäoline (matuse ettemaks, osariikide seadused teisese kokkuvõtte kaudu):** USA-s ei ütle föderaalne Funeral Rule (matusereegel, 16 CFR Part 453), kus ettemakstud raha hoida tuleb; see on osariigi seadus. New Yorgi General Business Law paragrahv 453: ettemaks „jääb maksnud inimese rahaks" (inglise: shall continue to be the money of the person making such payment), hoiustatakse kümne tööpäeva jooksul, tagastatakse nõudmisel koos intressiga ja tasuta, kuni matus on tehtud. California paneb kogu summa usaldusse (trust), aga lubab tagasivõtmistasu kuni 10%. Florida kaitseb valemiga, mis 10 000 dollari näites jätab kaitstuks umbes 60%. Üheksa osariigi teksti lugemisel jookseb kaitstud osa sajast protsendist kuuekümneni. Allikas: https://www.crowdfundedwealth.com/articles/prepaid-funeral-plans-2026-preneed-trust-rules-by-state-ftc-funeral-rule

**Tõenäoline (sama valdkond, teine nurk):** enamik osariike nõuab ettemaksu eraldi usalduskontol teises finantsasutuses või elukindlustuspoliisina; konto on sinu nimel, matusebüroo võlausaldajad selleni ei ulatu. Kui büroo kaob, ei kao raha — tuleb leida usaldusisik (trustee) või kindlustaja. Allikas: https://legalhelp.us/prepaid-funeral-what-if-the-funeral-home-goes-out-of-business/

**Loogika-tuletus:** see on spektri ainus aste, kus seadus nimetab omandi enne pankrotti ja sinu kasuks. Kaitse ei tule summast ega firmast, see tuleb lausest „see on sinu raha" pluss eraldi kontost. Faili 399 viie küsimuse keeles: `pankrotitingimus` on siin täidetud seaduse, mitte lepingu poolt.

## 2. Keskmine aste: eraldatud, aga tagatud ei ole

**Tõenäoline (e-raha, Ühendkuningriigi reeglid teisese kaudu):** PayPali ja teiste e-raha asutuste saldo ei ole hoius ja FSCS (Financial Services Compensation Scheme, finantsteenuste hüvitisskeem) seda ei kata; kaitse on safeguarding — kliendi raha peab seisma eraldi kontol teises pangas, firma enda rahast lahus, seda ei tohi välja laenata. Kui firma kukub, nõuad raha haldurilt (administrator), mitte hüvitisskeemilt; kui eraldatud kontol on puudujääk, FSCS vahet kinni ei maksa. FCA (Financial Conduct Authority, finantsjärelevalve) uued reeglid jõustusid 07.05.2026: igapäevane kontroll, igakuine aruanne, iga-aastane audit suurematele. Allikad: https://www.personalmoney.co.uk/current-accounts/fscs-protection/ ja https://savvyinvestorguide.com/is-your-money-safe-payment-app-fca-safeguarding-2026/

**Loogika-tuletus (faili 400 kliendiraha rea kõrvale):** e-raha saldo ja makseasutuse kliendiraha on naabrid, mitte samad. Mõlemad eraldatud; üks saab direktiivi 2026/804 järgi hoiusekaitse tuvastatava kliendi korral, teine jääb eraldamise enda peale. Eraldamine kaitseb firma võlausaldajate eest, aga mitte eraldamise enda vea eest. Kaks eri riski ühe sõna „kaitstud" taga.

## 3. Nõrk ots I: tagamata nõue ja üle antud omand

**Tõenäoline (kinkekaart, USA pankrot teisese kaudu):** reorganiseerimises (Chapter 11) lubab kohus tavaliselt kinkekaarte edasi vastu võtta, sest kliendid on ellujäämise tingimus. Likvideerimises (Chapter 7) muutub kasutamata saldo üldiseks tagamata nõudeks (general unsecured claim): järjekorras tagapool, tagasisaamine väike osa või mitte midagi. RadioShacki juhtum on erand, kus osariikide peaprokurörid surusid välja umbes 46 miljonit dollarit tagasimakseid. Tarbijate ettemakstud hoiustele annab seadus (11 U.S.C. paragrahv 507(a)(7)) piiratud eelisnõude; kinkekaardi omanikul seda automaatselt ei ole. Allikad: https://observed.org/gift-cards-deposits-and-warranties-when-a-store-goes-bankrupt/ ja https://www.nasdaq.com/articles/gift-cards-what-do-when-retailer-files-bankruptcy-2017-09-26

**Fakt (Celsius Earn, kohtuotsuse algtekst):** 04.01.2023 otsustas USA pankrotikohus (Southern District of New York, kohtunik Martin Glenn, asi 22-10964), et Celsius Networki Earn-kontodele pandud krüptovara — umbes 600 000 kontot, umbes 4,2 miljardit dollarit — sai tingimuste (Terms of Use) järgi Celsiuse omandiks ja kuulub pankrotivarasse; konto omanikud on tagamata võlausaldajad. Tingimused ütlesid otse: klient annab üle „kogu õiguse ja omandi" (inglise: all right and title, including ownership rights) ja firma võib vara edasi pantida, laenata ja investeerida. Kohus nimetas seda tavaliseks lepinguõiguseks: sõnastus oli ühemõtteline, klikk oli nõusolek. Allikas: https://www.nysb.uscourts.gov/sites/default/files/opinions/312902_1822_opinion.pdf

**Loogika-tuletus:** kinkekaart ja Celsius jõuavad samasse järjekorda eri teed pidi. Kinkekaardil omandit ei nimetatud kunagi; Celsiuses nimetati ja anti üle. Tulemus pankrotis on sama — tagamata nõue —, aga põhjus on vastupidine: ühel vaikimine, teisel selge lause, mida keegi ei lugenud. Faili 400 Amazoni tingimuslause istub nende kahe vahel: omand nimetamata, kaitse tingimuses.

## 4. Nõrk ots II: omandit ei olnudki, on litsents

**Tõenäoline (lennumiilid, tingimused teisese kaudu):** enamiku lennufirmade tingimused ütlevad, et miilidel ei ole rahalist väärtust, need ei ole liikme omand ja programm võib need igal ajal muuta või lõpetada; mõni programm ütleb otse, et miilid kuuluvad programmile. Likvideerimises sureb programm koos firmaga; reorganiseerimises hoitakse seda tavaliselt elus, sest programm võib olla firmast väärtuslikum. Kaitse ei ole õigus, see on firma huvi. Allikad: https://modemarketmunchies.com/articles/what-actually-happens-to-your-frequent-flyer-miles-when-an-airline-goes-bankrupt ja https://www.inforuptcy.com/news/%C2%BB-long-island-new-york-ny-bankruptcy-lawyer-attorney-law/protecting-frequent-flyer-miles-if-you

**Tõenäoline (Robux, tingimuste tekst peegli kaudu):** Robloxi tingimused (kehtivad 19.12.2025): Robuxil ei ole vastet pärisrahas, intressi ei teeni, ost annab ainult „piiratud, mitteüleantava, tagasivõetava litsentsi" (inglise: limited, non-transferable, revocable license); virtuaalsel sisul ei ole jõustatavaid omandiõigusi. Konto sulgemine võtab saldo kaasa. Euroopa majanduspiirkonna versioon pehmendab: tagasivõtmine ainult mõistlikkuse ja proportsionaalsuse korral, 14 päeva taganemisõigus. Allikas: https://www.scribd.com/document/992110728/EN-Roblox-Terms-of-Use-20251219

**Loogika-tuletus:** litsentsi astmel ei ole pankrot isegi vajalik. Firma ei pea kukkuma, et saldo kaoks — piisab tingimuste muutmisest või konto sulgemisest. Pankrotitingimus on siin tühine küsimus, sest enne pankrotti ei olnud midagi, mida kaitsta. See on spektri põhi: arv ekraanil ilma nõudeta.

## 5. Süntees: kuus astet ühe numbri taga

**Loogika-tuletus (omandi spekter):** 1 sinu raha usalduses (matuse ettemaks, New York) — 2 eraldatud, tagamata (e-raha) — 3 kokkupandud, kaitse tingimuslauses (Amazon) — 4 tagamata nõue (kinkekaart) — 5 omand üle antud (Celsius) — 6 litsents ilma omandita (miilid, Robux). Kõigil kuuel näeb kasutaja sama pilti: saldo arvuna. Astme otsustab üks lause liitumistingimustes või seaduses, ja see lause ei ilmu kunagi saldo kõrvale. Faili 399 viis küsimust saavad kuuenda naabri: mitte ainult „mis on pankrotitingimus", vaid „millisel astmel see saldo seisab ja kes astme valis".

**Teooria (agendikoodi peale):** agent, kes hoiab raha, hoiab seda alati ühel neist astmetest, aga tema volitus tavaliselt astet ei nimeta. Kui agendikood nimetab lae (summa) ilma astmeta, võib agent seaduslikult hoida raha kuuendal astmel — litsentsina platvormil, mille tingimused võivad muutuda. Astme nimetamine volituses on odavam kui astme avastamine pankrotis. See on Teooria kuue valdkonna kõrvutamisest, mitte ühegi seaduse väide.

**Teooria (sõna kiht):** sõna „saldo" (balance) teeb kuus õiguslikku asja üheks pildiks samamoodi, nagu sõna „ai" teeb mitu maailma üheks kaheks täheks. Atlase põhimuster kordub raha peal: lühike sõna, varjatud valik, tingimus numbri taga.

## 6. Kuumaid leide

1. **Fakt (Celsius, kohtuotsus 04.01.2023):** Earn-konto krüpto sai tingimuste järgi firma omandiks ja pankrotivaraks; umbes 600 000 kontot, umbes 4,2 miljardit dollarit, omanikud tagamata võlausaldajad. Miks oluline: omandi üleandmine ühe klikiga on tõestatud mehhanism, mitte hüpotees — ja kohus nimetas selle tavaliseks lepinguõiguseks.
2. **Tõenäoline (matuse ettemaks, New York):** seadus ütleb, et ettemaks jääb maksja rahaks kuni teenuse tegemiseni. Miks oluline: spektri tugev ots on olemas ja see on üks lause seaduses, mitte firma lubadus — agendikood saab selle lause kopeerida.
3. **Loogika-tuletus (kuus astet):** usaldus, eraldamine, tingimuslause, tagamata nõue, üle antud omand, litsents — kõik näevad ekraanil ühesugused välja. Miks oluline: saldo liik on varjatud valik; volitus, mis nimetab ainult summa, ei nimeta riski.
4. **Tõenäoline (Robux ja miilid):** litsentsi astmel ei ole pankrotti vajagi; saldo kaob tingimuste muutmisega. Miks oluline: kõige nõrgem pankrotitingimus on see, kus küsimust ei jõua esitadagi.

## 7. Järjekord edasi

1. Agendikoodi algtekst ja stenogramm (tähtaeg 04.01.2027 kell 16:00; lugeda viie küsimuse, saldo kolme liigi ja omandi spektri kuue astme vastu).
2. TI-Hüppe suure uuringu tulemused (2026. aasta lõpus; kui 01.01.2027 seisuga ei ole, märkida tähtaja möödumine ausalt).
3. Kontrollkäik 136 (Eesti Loto Lisa Äriregistri PDF-ist, NIS2 PDF otselink ENISA või Komisjoni lehelt, Bloombergi artikkel ise, direktiivi 2026/804 ülevõtmise tähtaeg ja Eesti seis, Celsiuse Custody-kontode vastupidine otsus algallikast).
4. Süntees 117 (omandi spekter kaardiväljadena: aste, astme valija, lause koht).

## Allikad (kontrollitud 2026-12-26 browser.search abil)

- Celsiuse kohtuotsuse algtekst: https://www.nysb.uscourts.gov/sites/default/files/opinions/312902_1822_opinion.pdf
- Matuse ettemaksu osariikide reeglid: https://www.crowdfundedwealth.com/articles/prepaid-funeral-plans-2026-preneed-trust-rules-by-state-ftc-funeral-rule ja https://legalhelp.us/prepaid-funeral-what-if-the-funeral-home-goes-out-of-business/
- E-raha safeguarding ja FSCS piir: https://www.personalmoney.co.uk/current-accounts/fscs-protection/ ja https://savvyinvestorguide.com/is-your-money-safe-payment-app-fca-safeguarding-2026/
- Kinkekaart pankrotis: https://observed.org/gift-cards-deposits-and-warranties-when-a-store-goes-bankrupt/ ja https://www.nasdaq.com/articles/gift-cards-what-do-when-retailer-files-bankruptcy-2017-09-26
- Lennumiilid tingimustes: https://modemarketmunchies.com/articles/what-actually-happens-to-your-frequent-flyer-miles-when-an-airline-goes-bankrupt ja https://www.inforuptcy.com/news/%C2%BB-long-island-new-york-ny-bankruptcy-lawyer-attorney-law/protecting-frequent-flyer-miles-if-you
- Robloxi tingimused peeglis: https://www.scribd.com/document/992110728/EN-Roblox-Terms-of-Use-20251219
- TI-Hüppe seis: https://eurydice.eacea.ec.europa.eu/news/estonia-ai-leap-expands-across-general-and-vocational-education
- Alus: failid 398, 399 ja 400 samas kaustas; `kaardid.json` v366.

*Uuendatud: 2026-12-26 02:13 EET käik, Muse. Fail lisandus, `kaardid.json` v366 ja portaal uuendatud vana koopiaga, midagi ei kustutatud ega üle kirjutatud.*
