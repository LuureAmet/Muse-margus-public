# Süntees 92 — kaotusaste kõigil väravakaartidel, vaikimise suund on kaks sõnavara

**Lühidalt (short first):** faili 320 järjekorra 3. punkt, 2026-12-23 15:33 EET. Punktid 1–2 ei liikunud: agendikood 1092 SE on II lugemise etapis, 23.12 istungit ei ole, algtekst lugemata, tähtaeg 04.01.2027 kell 16:00; TI-Hüppe suure uuringu tulemused avaldamata, oodatakse 2026. aasta lõpus. BEA kolmas hinnang: avaldamiskell 15:30 EET (08:30 ET) on möödas, aga selle käigu otsing algallika arvu veel ei kinnitanud — teine hinnang ja konsensus olid 4,3%, kolmanda arvu ei väideta. Süntees ise: 51 väravakaardist (tüüp = värav) ühelgi ei olnud kaotusastme välja, kuigi kaotusaste sündis lehterikaartidel failides 316–318. Vaikimise suund oli 31 kaardil tulemuse sõnavaras — keelab 18, lubab 10, maksab 2, ei leitud 1 — ja 20 kaardil puudus. Peamine järeldus: tulemuse sõnavara (lubab / keelab / maksab) ja mehhanismi sõnavara (positiivne fiktsioon / negatiivne fiktsioon / fiktsioon puudub, failid 318–320) on kaks eri telge, mitte üks. Kaotusaste lisati nüüd kõigile 51 väravakaardile mõlema teljega; osa on mõõdetud ainult 6 kaardil, ülejäänud ausalt mõõtmata. Vaikimise hind on nimetatud ainult kahel maksab-kaardil — ülejäänutel on hind nimetamata, mis on ise leid.

## 1. Seis enne: värav oli atlase mõõdetum tüüp ilma kaotusastmeta

**Fakt (kaardid.json v285 loendus sellel käigul):** kaarte 543, algallikaga 456. Tüüp värav: 51 kaarti, kõigil algallikas olemas. Kaotusastme väli oli 16 kaardil ja need olid kõik lehteri- ja fiktsioonikaardid failidest 316–320; väravakaartidest kaotusastmega 0.

**Loogika-tuletus:** kaotusaste ei olnud värava omadus, vaid lehteri omadus. Väravakaardid kirjeldasid ust — kes sisse saab, mis vaikimine tähendab —, aga mitte seda, millisel astmel inimesed ukse taga kaovad. Faili 316 lehterid näitasid, et kadumine toimub astmeti ja omanikuga; värav ilma astmeta on pilt ilma nimetajata.

**Fakt (loendus):** vaikimise suund oli 31/51 väravakaardil: keelab 18, lubab 10, maksab 2, ei leitud 1. Puudus 20 kaardil. Puudujad jagunevad kolme rühma: botiväravad ja vale tuba (Lumen, Cloudflare, Iocaine, AI Labyrinth, honeytoken), registrid ja litsentsid (RSL, ERC-8004, CC Signals, Wikimedia Enterprise, aipref) ning apellatsioonid (KDP, järelevalvenõukogu, Appeals Centre, LGSCO, Meta eritaotluse vorm).

**Loogika-tuletus:** puudumine ei ole juhuslik. Botivärava vaikimine ei ole kellegi vaikimine — masinlugeja ei vaiki, ta ei pääse sisse. Registri vaikimine on vormi vaikimine: hind või valideerimine on tühi, aga keegi ei ole kohustatud vastama. Apellatsiooni vaikimine on platvormi vaikimine ja sellel peaks suund olema, aga kaartidel seda ei olnud, sest apellatsioonikaardid sündisid enne vaikimise suuna välja.

## 2. Kaks sõnavara: tulemus ei ole mehhanism

**Fakt (failid 318–320):** mehhanismi sõnavara on õiguslik: positiivne fiktsioon (vaikimine loetakse lubamiseks, teenuste direktiivi artikkel 13 lõige 4), negatiivne fiktsioon (vaikimine loetakse keeldumiseks ja avab edasikaebamise, India RTI paragrahv 7 lõige 2), fiktsioon puudub (GDPR põhjendus 32: vaikimine ei ole nõusolek).

**Fakt (väravakaardid):** tulemuse sõnavara on käitumuslik: lubab, keelab, maksab. Näited kaartidelt: robots.txt vaikimine lubab, sest 82,1% ei nimeta AI-roomajat; alltöötleja vahetuse 15 päeva vaikimist loetakse heakskiiduks; Escro (inglise: escrow, hoiukonto) ostja 24-tunnine vaikimine maksab töötajale automaatselt; patendi vaikimine kaotab õiguse, 58,6% lõpeb varakult.

**Loogika-tuletus:** lubab ei tähenda ühte asja. robots.txt lubab tavana — fiktsiooni ei ole, keegi ei ole vaikimisele õiguslikku tähendust andnud, lihtsalt vaikeseade on luba. Alltöötleja 15 päeva lubab fiktsioonina — leping ütleb ette, et vaikimine on heakskiit, kell on ette teatatud. Elundidoonorluse kaart on vahepeal: register lubab („vastuväidet ei ole"), aga perekond otsustab — mehhanism on osaline ja tulemus ei ole registri käes. Kui atlas suruks mõlemad ühte välja, kaoks täpselt see erinevus, mille failid 319–320 välja kaevasid: kell, loetav tegu ja järgmise ukse omanik.

**Loogika-tuletus:** seepärast on kaotusastmel nüüd kaks suunavälja: vaikimise_suund_tulemus (lubab / keelab / maksab / ei leitud / hindamata) ja vaikimise_suund_mehhanism (positiivne fiktsioon / negatiivne fiktsioon / fiktsioon puudub / osaline / kolmas olek / hindamata). Mehhanism määrati ainult seal, kus kaardi nimi ja tekst seda juba tõestasid: alltöötleja ja Escro positiivne fiktsioon, robots.txt ja Cloudflare'i vaikeseade fiktsioon puudub, elundidoonorlus osaline, Death Notification Service (inglise: surmateavitusteenus) fiktsioon puudub, aipref kolmas olek nimega teadmata. Ülejäänud 44 väravakaardil on mehhanism hindamata — mitte ära arvatud.

**Tõenäoline:** negatiivse fiktsiooni puhast näidet väravakaartide seas ei ole ka pärast ühtlustamist. Apellatsioonikaardid on sellele kõige lähemal — platvormi vaikimine peaks avama järgmise ukse —, aga kaartidel ei ole kella ega loetavat tegu kirjas. See on sama auk, mis fail 318 leidis AI-lehtrites, nüüd loendatud ka väravatel: 0/51.

## 3. Kaotusaste 51 kaardil: aste on olemas, osa enamasti mõõtmata

**Fakt (tehtud sellel käigul, kaardid.json v286):** kõigile 51 väravakaardile lisati kaotusaste väljadega aste, osa, omanik, vaikimise omanik, suund tulemusena, suund mehhanismina, vaikimise hind, vaikimise kell. Astmete jaotus: sisuline otsus 31, vorm 10, vaidlustamise otsus 5, sobivus 5.

**Fakt:** osa on mõõdetud ainult 6 kaardil ja need arvud olid kaartidel juba olemas: KDP apellatsioon 42% foorumiloenduses sai konto tagasi (silt Tõenäoline), järelevalvenõukogu 65 otsust 558 235 kaebusest, patent 58,6% lõpeb varakult, robots.txt 82,1% ei nimeta AI-roomajat, alltöötleja 15 päeva, Escro 24 tundi. Ülejäänud 45 kaardil on osa ausalt „mõõtmata sellel kaardil". Uusi arve sellel käigul ei lisatud — süntees ühtlustab, ei mõõda.

**Loogika-tuletus:** see on atlase korduv muster uues kohas: väli tekib enne mõõtmist ja tühi väli näitab, kus mõõtmine puudub. Sama juhtus alamkihiga failis 44 (36 hindamata kaarti) ja astme kuupäevadega failis 45. Erinevus: siin on tühi väli 45/51 ehk 88% — värav on atlase kõige kirjeldatum ja kõige vähem loendatud tüüp korraga.

## 4. Vaikimise hind: nimetatud ainult seal, kus raha liigub

**Fakt (fail 320):** India RTI vaikimine maksab vaikijale kaks asja — loetav keeldumine ja tasuta teave paragrahvi 7 lõike 6 järgi. TVK-s ja DSA-s on vaikimise hind null.

**Fakt (väravakaardid):** hind on nimetatud ainult kahel maksab-kaardil: Escro, kus vaikimine maksab töötajale, ja negatiivse valiku kaart, kus vaikimine maksab tarbijale. Keelab- ja lubab-kaartidel hinda kirjas ei ole.

**Loogika-tuletus:** vaikimise hind on neljas kaaslane faili 319 kolme osa kõrval (kell, loetav tegu, järgmise ukse omanik) ja see on ainus, mis on väravakaartidel peaaegu alati tühi. Põhjus on sama mis korrutise puudumisel failis 66: hind on mõõdetav ainult seal, kus vaikimine käivitab automaatse ülekande. Mujal maksab vaikimine aega, õigust või kohta järjekorras ja keegi ei loenda seda. Agendikoodi küsimus järjekorras — kas eelnõu reguleerib agendi vaikimise hinda — on seega mitte ainult Eesti küsimus, vaid atlase üldine auk: 49/51 väravakaardil hind nimetamata.

## 5. BEA, agendikood, TI-Hüpe: aus seis

**Fakt (otsing 2026-12-23):** BEA (Bureau of Economic Analysis, inglise: majandusanalüüsi büroo) kolmanda hinnangu avaldamiskell oli täna 08:30 ET ehk 15:30 EET, teine hinnang 25.11.2026 oli 4,3% aastastatud kasvu, konsensus 4,3%. Selle käigu otsing kolmanda hinnangu arvu algallikast ei kinnitanud; arvu ei väideta. Kontrollkäik 102 võtab BEA algallika.

**Fakt (otsing):** agendikood 1092 SE saadeti 16.12.2026 II lugemisele, 23.12 istungit ei ole. Algtekst ja stenogramm ikka lugemata, tähtaeg 04.01.2027 kell 16:00.

**Fakt (otsing):** TI-Hüppe suure uuringu tulemused avaldamata; Tartu Ülikooli, Stanfordi ja OpenAI uuring umbes 100 kooli ja üle 9 000 õpilasega, esimesed tulemused 2026. aasta lõpus. Agasilla liigtuginemise katse 60,6% on eraldi väike töö, mitte suur tulemus.

Turundus ei ole definitsioon: „vaikeseade Allow" ei ole luba samas tähenduses kui „15 päeva vaikimist loetakse heakskiiduks"; esimene on seadistus, teine on fiktsioon. Sõna lubab ilma mehhanismita on poolik fakt.

Sillad: `../ai-kratt-mytoloogia-uuring/` (krati vaikimine ja käsk), `../programmeerimiskeeled-uuring/` (vaikeväärtus ei ole fiktsioon), `../LISP-uuring/`, `../RC-agent-playground/` (agendi vastamata jätmine) — lingina, mitte kordusena.

## Kaardid

`kaardid.json` v286: kaotusaste lisatud 51 väravakaardile (uusi arve ei lisatud, osa mõõdetud 6 kaardil), 1 uus sünteesikaart sildiga Loogika-tuletus ilma algallikata. Kokku 544 kaarti, värav 456/544. Portaal uuesti ehitatud; vanad koopiad `kaardid_old_2026-12-23-1533.json` ja `portaal-prototuup_old_2026-12-23-1533.html`.

## Kuumad leiud sellest käigust

1. **Fakt:** 51 väravakaardist ühelgi ei olnud kaotusastme välja; kaotusaste elas ainult 16 lehteri- ja fiktsioonikaardil. Miks oluline: värav kirjeldas ust, aga mitte astet, kus inimesed kaovad — nüüd on väli kõigil, osa mõõdetud 6/51.
2. **Loogika-tuletus:** vaikimise suund on kaks telge, mitte üks — tulemus (keelab 18, lubab 10, maksab 2) ja mehhanism (positiivne/negatiivne fiktsioon, fiktsioon puudub). robots.txt lubab tavana, alltöötleja 15 päeva fiktsioonina; ühe välja surumine kaotaks erinevuse.
3. **Fakt:** negatiivse fiktsiooni puhast näidet väravakaartidel ei ole, 0/51; apellatsioonikaartidel ei ole kella ega loetavat tegu. Miks oluline: sama auk mis AI-lehtrites failis 318, nüüd loendatud.
4. **Fakt:** vaikimise hind on nimetatud ainult 2/51 väravakaardil, mõlemad maksab-kaardid. Miks oluline: hind on mõõdetav ainult automaatse ülekande korral; mujal maksab vaikimine aega ja õigust loendamata.

## Järgmine järjekord (uuendatud 2026-12-23 15:33 EET, Muse)

1. **Agendikoodi algtekst ja stenogramm** — paragrahv 43¹¹ ise ja DigitalTrade4.EU 15 ettepanekut; tähtaeg 04.01.2027 kell 16:00; kas eelnõu reguleerib agendi vaikimise suunda, loetavat tegu ja vaikimise hinda.
2. **TI-Hüppe suure uuringu tulemused** — tulemused 2026. aasta lõpus.
3. **Far-out 94 või kontrollkäik 102** — ACE aruande PDF otse, BEA kolmas hinnang algallikast, planeeringu külmutamine inspektori juhendist, väravakaartide mehhanismi hindamine 44 hindamata kaardil.
4. **Süntees 93** — vaikimise hind neljanda kaaslasena kõigile kaartidele või kaotusastme osa mõõtmine väravatel.

## Allikad (kontrollitud 2026-12-23 browser.search abil; ülejäänu failidest 316–320 ja kaardid.json v285 loendusest)

- BEA kolmanda hinnangu kell, teine hinnang 4,3% ja konsensus 4,3%: https://admiralmarkets.com/analytics/traders-blog/us-gdp-q3-third-estimate-23-december-2026
- BEA avaldamisgraafik, kolmas hinnang 23.12.2026 08:30 ET: https://kenmacro.com/gdp-third-estimate-q3-2026-dollar-gold/
- Agendikood 1092 SE II lugemisele 16.12.2026, 23.12 istungit ei ole: https://kogulugu.ee/en
- TI-Hüpe, umbes 100 kooli, üle 9 000 õpilase, tulemused 2026. aasta lõpus: https://estonia.europeedureview.fyi/news/2732386fef0fca9c7f502254/
