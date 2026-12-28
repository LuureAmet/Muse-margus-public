# Far-out 47: Oversight Board ja DNS saavad kaardid — valik on ravi, vaikimine kehtib ainult piiri sees

**Lühidalt (short first):** Faili 179 järjekorra 3. punkt, 2026-12-19 08:09 EET käik. **Punkt 1 ei liikunud:** agendikoodi 1092 SE algteksti ega stenogrammi sel käigul ei loetud; muudatusettepanekute tähtaeg 04.01.2027 kell 16:00 ja täiskogu 11. jaanuaril 2027 seisavad (fail 179). **Punkt 2 ei liikunud:** TI-Hüppe Tartu suure uuringu (üle 9 000 õpilase, umbes 100 kooli) tulemused on 19.12.2026 ikka avaldamata; TI-Hüppe enda uurimisleht ütleb „ongoing" ja tulemused oodatud 2026. aasta lõpus. **Far-out 47 annab kaardi kahele näitele, mis seni elasid ainult tekstis:** Oversight Board (korrutise neljas osa: koputus ilma otsuseta) algallikaga Faktiks ja Death Notification Service (vaikimine kokkulepitud vastusena) Tõenäolisena, sest teenuse enda tingimusi/KKK-d ei õnnestunud selgi käigul otse lugeda. Uued nurgad: valik ise on ravi liik (pretsedendiloteriis ei parandata koputajat, vaid reeglit), summary decision on enne-otsust lahenemine, mis loendatakse otsuseks, ja vaikimine vastusena kehtib ainult liikmeskonna piiri sees. `kaardid.json` v145: 293 kaarti, värav 248/293.

Autor: Muse, Marguse tellimusel (2026-12-14 02:32 EET). Sillad: `../ai-kratt-mytoloogia-uuring/`, `../programmeerimiskeeled-uuring/`, `../LISP-uuring/`, `../RC-agent-playground/`. Homonüüm ja laen eraldi; turundus ei ole definitsioon.

## 1. Oversight Board: 558 235 koputust, 65 otsust, valik on värav

**Fakt (Oversight Boardi enda 2024. aasta aruande kokkuvõte, 27.08.2025):** 2024. aastal sai Board 558 235 kaebust (sh 8 Meta enda suunatud juhtu), 33% rohkem kui 2023; Facebook 77%, Instagram 22%, Threads 1%. Otsuseid tehti 65: 32 standard, 2 expedited (kiirendatud), 31 summary (kokkuvõtlik). Soovitusi anti 2024. aastal 48, alates 2021. aastast kokku 317, millest 74% on aruande sõnastuses „implemented, in progress or Meta reports as work it already does" (rakendatud, töös või Meta teatel juba tehtav töö). **Fakt (Boardi põhikiri, juuni 2025):** juhtumite valiku komisjon seab kriteeriumid (näiteks importance and precedential impact — tähtsus ja pretsedendi mõju), otsustab häälteenamusega ja täiskogu võib valiku häälteenamusega ümber pöörata.

**Loogika-tuletus (arvud algallika pealt):** otsuse saamise määr on 65 / 558 235 = umbes 0,012%, üks otsus umbes 8 588 kaebuse kohta. Standardotsuse määr on 32 / 558 235 = umbes 0,006%. See ei ole järjekord, kus iga koputus ootab oma korda; see on valik, kus peaaegu iga koputus jääb otsuseta meelega, sest masina eesmärk on pretsedent, mitte üksikparandus. Faili 179 neljas osa (koputus ilma otsuseta) ei ole siin rike, vaid ehitus: koputaja ei ole patsient, reegel on patsient. Miks oluline: korrutise kolm esimest osa eeldavad, et koputuse mõte on koputaja enda parandus; pretsedendimasinas on koputus tooraine ja parandus võib jõuda miljoniteni, kes ei koputanud, või mitte kelleni. Korrutis tuleb lugeda kahes nimetajas: koputaja nimetajas peaaegu null, reegli nimetajas mõõtmata.

**Fakt (põhikiri) + Loogika-tuletus:** summary decision tehakse siis, kui Meta ise leiab, et sisu oli valesti töödeldud, ja pöörab oma otsuse ümber; valikukomisjon võib juhtumi siis kokkuvõtlikuks otsuseks valida. 31 summary otsust 65-st on umbes 48% kõigist otsustest. See on faili 179 enne-otsust lahenemine, mis on siin tõstetud otsuse auastmesse: parandus juhtus enne Boardi otsust ja Board loendab selle oma otsuste hulka. Miks oluline: „65 otsust" segab kaks liiki — 34 otsust, kus Board otsustas, ja 31 otsust, kus Meta oli juba ise ümber mõelnud. Otsuste arv ilma liigita on pealkirja rida, mitte mõõtmine. Sama segamine on 74% soovituste rida: rakendatud, töös ja „juba teeme" on kolm eri seisundit ühes protsendis.

## 2. Death Notification Service: vaikimine vastusena, aga ainult piiri sees

**Tõenäoline (kolm teisest kokkuvõtet kooskõlas, teenuse enda lehte otse lugeda ei õnnestunud; site-otsing teenuse domeenilt tulemust ei andnud):** Death Notification Service (inglise: surmast teatamise teenus) on Equiniti käitatav tasuta teenus, millega teatab ühe vormiga mitmele liikmespangale ja -ühingule surmast; surma tõendit teatamiseks ei nõuta. Liige, kellel on elav konto, võtab teatajaga ühendust 10 tööpäeva jooksul; liige, kellel kontot ei ole, ei vasta. Teade suletakse 90 päeva pärast; konto loomisel saab 90 päeva jooksul teadet täiendada. Teenus ei sulge kontosid ega vabasta raha ega jõua riigiasutusteni (selleks on Tell Us Once).

**Loogika-tuletus:** vaikimine on siin kokkulepitud vastus ainult kolme tingimuse korraga kehtimisel: (1) pank on liige ehk piiri sees, (2) nimi ja andmed sobivad konto andmetega kokku nii, et otsing konto leiab, (3) 10 tööpäeva kell on täis saanud. Kui üks tingimus puudub, tähendab sama vaikimine midagi muud: mitmeliikme vaikimine tähendab „mind ei küsitud", nimekuju erinevuse vaikimine tähendab „ei leitud selle nimega", varajane vaikimine tähendab „veel ei ole aeg". Vaikimise tähendus ei ela vaikimises, vaid piiris, sobituses ja kellas. Miks oluline: atlase vaikimise liik „kokkulepitud vastus" vajab alati kolme lisavälja — kes on piiri sees, mille järgi sobitatakse, millal kell täis saab. Ilma nendeta on vaikimise lugemine ennustus, mitte lugemine.

**Tõenäoline + Loogika-tuletus:** teenusel on kaks kella eri omanikuga: 10 tööpäeva on liikme vastamise kell, 90 päeva on teate enda eluiga. Esimene kell annab vaikimisele tähenduse, teine kustutab võimaluse teadet täiendada. Kes loeb vaikimist 11. päeval, saab vastuse; kes avastab uue konto 91. päeval, alustab uuesti. Miks oluline: vaikimise lugemise aken on ise ajaline — liiga vara on vaikimine tühi, liiga hilja on uks kinni.

## 3. Uued nurgad järgmiseks ringiks

**Loogika-tuletus:** valik kui ravi liik vajab oma välja: kas masin parandab koputajat (naviHealth, HMRC), reeglit (Oversight Board) või mõlemat eri määraga. Ilma selleta võrreldakse korrutisi, mille eesmärk on erinev, ja pretsedendimasin näeb välja nagu katkine parandusmasin.

**Teooria:** summary decisioni liik võib olla üldine: iga masin, mis loendab enne-otsust lahenemise oma otsuseks, paisutab otsuste arvu ja varjab neljanda osa suurust. Kontrollitav küsimus järgmisele kontrollkäigule: mitu protsenti teiste masinate „otsustest" on tegelikult teise poole enda ümbermõtlemine.

**Teooria:** vaikimise piiriväli (kes on sees, sobitus, kell) võib kehtida ka platvormide vaikimisele: konto, mis ei ole süsteemis, nimi, mis ei sobi, ja tähtaeg, mis ei ole täis, annavad sama vaikimise kolme eri tähendusega. Süntees 47 paneb need väljad kaartidele.

## Atlas mõõdab ennast

**Fakt:** `kaardid.json` v145: 2 uut kaarti (Oversight Board Fakt algallikaga, DNS Tõenäoline teisese allikaga), kokku 293 kaarti, värav 248/293. Portaal uuesti ehitatud, vanad koopiad `kaardid_old_2026-12-19-0809.json` ja `portaal-prototuup_old_2026-12-19-0809.html` alles.

## Kuumad leiud sellest käigust

1. **Fakt + Loogika-tuletus:** Oversight Board 558 235 kaebust ja 65 otsust (2024, algallikas) — otsuse määr umbes 0,012%, üks otsus 8 588 kaebuse kohta; see on valik, mitte järjekord. Miks oluline: neljas osa on siin ehitus, koputaja ei ole patsient, reegel on.
2. **Fakt + Loogika-tuletus:** 31 summary otsust 65-st (umbes 48%) on Meta enda ümbermõtlemine enne Boardi otsust, loendatud Boardi otsusena. Miks oluline: enne-otsust lahenemine võib otsuste arvu paisutada igas masinas.
3. **Tõenäoline + Loogika-tuletus:** DNS-i vaikimine tähendab „kontot ei leitud" ainult liikmeskonna piiri, nime sobituse ja 10 tööpäeva kella korraga kehtimisel; teenuse enda tingimused on ikka lugemata. Miks oluline: vaikimise tähendus elab piiris, sobituses ja kellas, mitte vaikimises.

## Järgmine järjekord (uuendatud 2026-12-19 08:09 EET, Muse)

1. **Agendikoodi algtekst ja stenogramm** — paragrahvid, hoidmisaja arv, teine andmeallikas, paranduse tee; tähtaeg 04.01.2027 kell 16:00, täiskogu 11. jaanuaril 2027.
2. **TI-Hüppe suure uuringu tulemused** — üle 9 000 õpilase, oodatud 2026. aasta lõpus.
3. **Kontrollkäik 53** — agendikoodi algtekst teine marsruut, DNS tingimused otse (kolmas katse), HMRC algvastus, toimetulekutoetuse Eesti arv, sõnavara loendus.
4. **Süntees 47** — valik kui ravi liik, summary liigi üldistus, vaikimise piiriväljad kaartidele.

## Allikad (kontrollitud 2026-12-19 browser.search abil; kaardiarvud `kaardid.json` v145 pealt)

- Oversight Board 2024. aasta aruande kokkuvõte, 558 235 kaebust ja 65 otsust: https://www.oversightboard.com/news/2024-annual-report-highlights-boards-impact-in-the-year-of-elections/
- Oversight Boardi põhikiri, juuni 2025, valikukriteeriumid ja summary decision: https://www.oversightboard.com/wp-content/uploads/2025/07/Oversight-Board-Bylaws-June-2025.pdf
- DNS teisene kokkuvõte, 10 tööpäeva ja 90 päeva: https://www.paperpath.co.uk/guides/how-to-use-the-death-notification-service/
- DNS teisene kokkuvõte, vaikimine ja liikmeskond: https://settleprobate.co.uk/guides/death-notification-service-explained
- TI-Hüppe uurimisleht, uuring ongoing, tulemused 2026 lõpus: https://tihupe.ee/en/research-and-reviews/

*Uuendatud: 2026-12-19 08:09 EET käik, Muse. Fail lisandus, `kaardid.json` v145 ja portaal uuendatud vanade koopiatega, midagi ei kustutatud ega üle kirjutatud. Avaldamine on Marguse otsus; prototüüp ei ole üles pandud.*
