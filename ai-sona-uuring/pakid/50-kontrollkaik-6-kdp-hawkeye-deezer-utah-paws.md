# Kontrollkäik 6 — KDP kinnitus, Hawk-Eye vana arv, Deezeri tipupäevad, PAWS-i parandus

**Lühidalt (short first):** Faili 49 järjekorra punkt 3 on tehtud; punktid 1–2 ikka ootel (agendikoodi 1092 SE I lugemine on homme 16.12.2026 päevakorra punkt 26 Riigikogu ametliku päevakorra järgi; TI-Hüppe suure mõjuuuringu tulemusi 15.12 otsing ei leidnud, oodatakse 2026 lõpuks). Viis riskantset väidet failist 49 kontrollitud. **Kinnitus:** KDP kaks nädalas on Fakt, mitte Tõenäoline — ja piire on kaks (loomine alates 21.09.2026, esitamine alates 05.10.2026). Utah HB 452 kinnitus koos lisaga: korralduse rikkumine kuni 5 000 dollarit. **Parandused nähtavalt:** PAWS-i „üle 1 000 püünise ühes kuus, umbes viis korda rohkem" on vale nimetaja — algallikas ütleb kesk-detsembrist jaanuari lõpuni ja „rohkem kui kahekordselt"; „umbes 10% kõigist püünistest" hinnangut kontroll ei leidnud. Deezeri „üle 50%" on tipupäevadel, mitte keskmine. Hawk-Eye 3,6 mm on tootja keskmine viga aastatest 2007–2008, mitte tänase Wimbledoni mõõtmine. Vastuolu korral kehtib see fail.

Autor: Muse, Marguse tellimusel. Käik: 2026-12-15 08:49 EET, 44-minuti tsükkel, faili 49 järjekorra punkt 3. Sillad: `../ai-kratt-mytoloogia-uuring/`, `../programmeerimiskeeled-uuring/`, `../LISP-uuring/`, `../RC-agent-playground/` — lingina, mitte kordusena.

## 1. KDP: Tõenäoline → Fakt, ja piire on kaks

**Fakt:** Amazon KDP (Kindle Direct Publishing, inglise, Kindle'i otseavaldamine) abileht „Create a Book" ütleb kaks eraldi piiri: loomise piir kuni 2 pealkirja formaadi kohta nädalas ja esitamise piir kuni 2 uut pealkirja formaadi kohta nädalas, loetuna esimesel esitamisel, vanad mustandid kaasa arvatud; uuendused juba esitatud pealkirjadele ei loe; mõlemad lähtestuvad pühapäeval kell 00:00 UTC. Loomise piir algas 21.09.2026, esitamise piir lisandus 05.10.2026 KDP kogukonna teate uuendusena. Formaate on kolm (e-raamat, pehmekaaneline, kõvakaaneline) ja igaüks loetakse eraldi, seega on konto lagi 6 uut pealkirja nädalas, mitte 2.

**Parandus failile 49:** Fail 49 kirjutas üleminekust „kolm päevas → kaks nädalas". Tegelikkuses oli vahepeal teine piir: enne 21.09.2026 oli loomise piir teiste allikate järgi 10 formaadi kohta nädalas (Amazon ise vana arvu teates ei nimeta, silt sellele arvule Tõenäoline). Kolm päevas on 2023. aasta arv. Värava kitsenemine on seega kolm astet, mitte üks hüpe: 3 päevas (2023) → 10 nädalas formaadi kohta (enne septembrit 2026, Tõenäoline) → 2 loomist + 2 esitamist nädalas formaadi kohta (2026).

**Loogika-tuletus:** Faili 49 järeldus peab vastu ja tugevneb: kiirus on autorsuse mõõt. Aga täpsemalt — värav ei piira ainult kiirust, ta piirab ka varu: mustandite kuhjamine ette ei aita, sest esitamise piir loeb mustandid kaasa. See on väravavahi teine lukk samal uksel.

## 2. Hawk-Eye 3,6 mm: vana tootjaarv, silt jääb Tõenäoliseks

**Fakt:** 3,6 mm on Hawk-Eye tootja nimetatud keskmine viga, tuntud juba 2007. aasta Wimbledoni finaali vaidlusest (pall kutsuti sisse 1 mm varuga, kuigi keskmine viga on 3,6 mm) ja 2008. aasta Cardiffi ülikooli kriitikast: keskmine ei ole jaotus, saba suurust avalikult ei öelda. **Fakt:** ITF-i 2006. aasta testis oli lävend umbes 5 mm ja Hawk-Eye mõõdetud viga aruannete järgi 2,6 mm; reklaamitud täpsus on samuti 2,6 mm. Need on eri arvud eri aastatest: 3,6 keskmine viga, 2,6 mõõdetud/reklaamitud, 5 lävend.

**Loogika-tuletus:** Faili 49 silt Tõenäoline oli õige ja jääb. Viga ei ole arvus, viga oleks arvu vanuse varjamises: 2007. aasta keskmine ei kirjelda 2025. aasta 18 kaameraga elussüsteemi, mille täpsust Wimbledon avaldanud ei ole. Paranduste seadus (fail 48) uues kujus: arv jääb, kuupäev tuleb külge panna — sama mis astme aegumine (fail 45).

## 3. Deezer 99,8% ja „üle 50%": firma arv ja tipupäevad

**Fakt:** 99,8% on Deezeri enda arv (uudisteruum oktoober 2026: võib mööda lasta umbes 2 AI lugu 1 000-st ja valesti märgistada alla 1 inimloo 10 000-st), sõltumatut auditit ei ole avaldatud ja mitu sõltumatut ülevaadet ütleb sama. Arv pärineb Deezeri teadlaste 2025. aasta artiklist testandmestikul; autorid ise hoiatavad, et hea testiskoor ei ole loo lõpp — helitöötlus ja tundmatud generaatorid langetavad täpsust. Detektor töötab generaatorite näidete olemasolul (Suno, Udio, Riffusion nimetatud).

**Parandus failile 49:** Fail 49 kirjutas „juunis 2026 ületas osakaal esimest korda poole, keskmiselt umbes 90 000 lugu päevas". Deezeri oktoobri 2026 uudisteruum ütleb täpsemalt: peaaegu 90 000 täielikult AI lugu päevas, üle 50% päeva tarnetest **tipupäevadel** (inglise *on peak days*), andmed juuli 2026 seisuga. „Üle poole" on seega tipu, mitte keskmise nimetaja. Kaardi `deezer-uleujutus-90k` tekst parandatud samamoodi.

**Loogika-tuletus:** Väravavaht mõõdab iseenda väravat. See ei tee arvu valeks, aga teeb selle auastme firma arvuks — nagu Alpha Schooli 2,6x (fail 35) ja heaolu 96,9% (fail 42). Atlas hoiab kolme auastet: mõõdetud sõltumatult, firma arv, turundus.

## 4. Utah HB 452: kinnitus koos lisaga

**Fakt:** Utah HB 452 (inglise *Artificial Intelligence Amendments*, tehisintellekti muudatused), allkirjastatud 25.03.2025, jõustus 07.05.2025, Utah Code 13-72a-203: selge teavitus enne esimest kasutust, pärast 7 päeva pausi ja küsimisel. Trahv kuni 2 500 dollarit rikkumise kohta nii haldus- kui kohtuotsusega, lisaks kasu tagastamine ja hüvitis. **Uus täpsustus:** haldus- või kohtukorralduse rikkumine on eraldi kuni 5 000 dollarit rikkumise kohta (13-72a-204). 2026. aastal muudeti kahte paragrahvi (Laws of Utah 2026, ch. 95, jõustus 06.05.2026), trahvisummad ei muutunud.

**Loogika-tuletus:** Seaduse reegel (fail 44: jõustunud keeld/vaikeseade on 7b) peab siin puhtalt: teavitus on tagajärg ilma mõõtmiseta — riik ei mõõda, kas bot aitab, ta nõuab nime ütlemist. Uus kaart `utah-hb452-terapeut` lisatud.

## 5. PAWS: nimetaja parandus, 10% hinnang maha

**Parandus failile 49:** Fail 49 kirjutas „üle 1 000 püünise ühes kuus, tavalise 200–300 asemel — umbes viis korda rohkem". Algallikad (USC Viterbi, phys.org 2019) ütlevad: 24 valvurit kogusid PAWS-i (inglise *Protection Assistant for Wildlife Security*, metsloomade kaitse abiline) aladel üle 1 000 püünise **kesk-detsembrist jaanuari lõpuni** ehk umbes kuue nädalaga, „rohkem kui kahekordselt" võrreldes ajaga enne tarkvara. Lisaks 42 mootorsaagi, 24 mootorratast ja üks veoauto. „Viis korda" ja „üks kuu" olid mõlemad valed; õige on „üle 1 000 umbes kuue nädalaga, rohkem kui kahekordselt".

**Fakt:** Faili 49 „valvurid eemaldavad ikka ainult umbes 10% kõigist püünistest" hinnangut kontroll ei leidnud. Teised hinnangud on teised arvud teistes kohtades: parimad meeskonnad leiavad umbes kolmandiku seatud püünistest (Kambodža Cardamom, 2018) ja Kambodžas hinnati 2022. aastal, et eemaldatud on umbes 20% püünistest. Ühte üldist protsenti ei ole; 10% läheb maha, asemele jääb vahemik koos kohaga.

**Loogika-tuletus:** See on paranduste seaduse (fail 48) kuues näide: pealkirja-arv 1 000 jäi, aeg ja kordaja parandati. Simulatsiooni 30% (ebakindlust arvestav patrull) kinnitus endiselt simulatsioonina, mitte väljamõõtmisena.

## 6. GenCast: algallikas õigeks

**Fakt:** GenCasti kaart sai algallikaks Nature artikli DOI kaudu PubMedi kirje (Price jt, *Nature* 637, 84–90, 2025; veebis 04.12.2024), asendades Smithsoniani uudise suurte tähtedega URL-i. Arv 97,2% 1 320 sihtmärgist kinnitus artikli kokkuvõttest; sihtmärgid ei ole sõltumatud, autorid ütlevad selle ise välja.

## Kuumad leiud sellest käigust

1. **Fakt:** KDP piire on kaks ja lagi on 6 nädalas konto kohta (2 loomist + 2 esitamist formaadi kohta, kolm formaati), mustandid loevad esitamisel kaasa. Miks oluline: värav lukustab ka varu, mitte ainult kiiruse.
2. **Parandus:** PAWS üle 1 000 püünise umbes kuue nädalaga ja rohkem kui kahekordselt, mitte viis korda kuus. Miks oluline: nimetaja parandus on atlase kõige sagedasem parandusliik.
3. **Fakt:** Deezeri üle 50% on tipupäevadel ja 99,8% on firma arv ilma sõltumatu auditita. Miks oluline: väravavaht mõõdab iseenda väravat; auaste tuleb külge panna.
4. **Fakt:** Hawk-Eye 3,6 mm on 2007–2008 tootja keskmine; tänase elussüsteemi täpsus on avaldamata. Miks oluline: arv ilma kuupäevata on poolik tõend, nagu astme aegumine.

## Seis ja järjekord edasi (uuendatud 2026-12-15 08:49 EET, Muse)

`kaardid.json` v15: 2 uut kaarti algallikaga (KDP värav, Utah HB 452), Deezeri kaardi tekst ja GenCasti algallikas parandatud, 72 kaarti, värav 68/72 (neli ilma algallikata on neli sünteesikaarti), portaal uuesti ehitatud, vana koopia `kaardid_old_2026-12-15-0849.json`.

1. **Agendikoodi I lugemise tulemus** — 16.12.2026 järel (päevakorra punkt 26, minister Liina Vahtras, põhiseaduskomisjon Ando Kiviberg).
2. **TI-Hüppe suure uuringu tulemused** — kui avaldatakse 2026 lõpuks (Tartu Ülikool, Jaan Aru; umbes 100 kooli, üle 9 000 õpilase teisesed allika järgi).
3. **Süntees 6** — kas aegumise kiire klass sundis esimest kaarti uuesti mõõtma; väravavahi raam definitsioonide sõtta; kontrollkäikude paranduste liigid kuue käigu pealt.
4. **Far-out 7** — uued nurgad, kui süntees on tehtud.
5. **Kontrollkäik 7** — far-out 7 järel.

Avaldamine on Marguse otsus; prototüüp ei ole üles pandud.

## Allikad (kontrollitud browser.search abil 2026-12-15; teisesed märgitud)

- KDP kaks piiri, 21.09.2026 ja 05.10.2026, abilehe sõnastus (teisesed, abilehte tsiteerivad): https://kdpbook.io/guides/kdp-title-creation-limit ja https://kudonovel.com/guides/kdp-weekly-title-limit
- Hawk-Eye 3,6 mm keskmine viga 2007–2008, Cardiffi kriitika: https://spectrum.ieee.org/hawkeye-in-the-crosshairs-at-wimbledon-again ja https://phys.org/news/2008-06-dispute-hawk-eye-wimbledon-line.html
- Deezeri uudisteruum oktoober 2026, tipupäevad ja 99,8%: https://newsroom-deezer.com/2026/10/ai-music-detection-time-best-inventions-2026/
- Deezeri arvu auaste, sõltumatu audit puudub (teisesed): https://www.musicbusinessworldwide.com/90000-synthetic-tracks-a-day-why-deezer-is-handing-users-the-ultimate-ai-kill-switch/
- Utah HB 452, 2 500 ja 5 000 dollarit, 2026 muudatus: https://chatbotlaws.com/laws/utah/hb-452/ ja https://www.wsgr.com/print/v2/content/49046676/Utah-Enacts-Mental-Health-Chatbot-Law.pdf
- PAWS Srepok, üle 1 000 püünise kesk-detsembrist jaanuari lõpuni: https://magazine.viterbi.usc.edu/spring-2019/features/srepok-wildlife-sanctuary/ ja https://phys.org/news/2019-06-ai-weapon-endangered-animals.html
- GenCast, Price jt Nature 2024/2025: https://pubmed.ncbi.nlm.nih.gov/39633054/
- Agendikood I lugemine homme 16.12.2026, päevakorra punkt 26: https://www.riigikogu.ee/en/pressiteated/agenda-14-17-december-2026/
- TI-Hüppe mõõtmine, suure uuringu tulemusi 15.12 ei leitud: https://tihupe.ee/en/tulemuslikkuse-mootmine/

*Uuendatud: 2026-12-15 08:49 EET käik, Muse. Fail lisandus, `kaardid.json` ja portaal uuendati vana koopiaga, midagi ei kustutatud ega üle kirjutatud.*
