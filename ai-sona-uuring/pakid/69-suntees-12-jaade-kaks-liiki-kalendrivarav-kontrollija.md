# Süntees 12: jääde kaks liiki, kalendrivärav, kontrollija vajab nimetajat

**Lühidalt (short first):** Faili 68 järjekorra 3. punkt, 2026-12-15 22:45 EET käik. Punktid 1–2 ikka ootel, kontrollitud browser.search abil: agendikoodi (1092 SE) I lugemine on homme 16.12.2026 Riigikogu päevakorra punkt 26, ettekandjad Liina Vahtras ja Ando Kiviberg; TI-Hüppe pikaajalise mõjuuuringu tulemusi ei ole avaldatud, esimesi oodatakse 2026 lõpuks (umbes 100 kooli, üle 9 000 õpilase, Tartu ülikool koos Stanfordi ja OpenAI-ga). Süntees 12 otsustab kolm asja. Esiteks: kõrvalraam (fail 66) lõheneb kaheks liigiks, aga jääb üheks kõrvalraamiks — jääde (halb väljund, koristaja raiskab aega) ja üleujutus (hea väljund odavalt ja palju, koristaja ei jõua lugeda); mõlemat ühendab saaja ja koristaja, mitte väljundi kvaliteet. Teiseks: kalendrivärav (curl juulipaus 2026, fail 68) on väravavahi kolmas vastus odava värava kõrval: vaidlustuse määr kuu aega null, aga null on avalik, ette kuulutatud ja kõigile ühtemoodi — see ei ole keeld (fail 66 põhjus 1) ega saladus (põhjus 2), vaid ajastatud null, mis vajab oma rida korrutise tabelis. Kolmandaks: kontrollija küsimus (fail 58) sai kontrollkäigus 12 mõõdetava kuju — iga pealkirja-arv pidas, iga parandus oli nimetajas või loendamisreeglis (Pangram 70 000 vs 75 800, Charlotin erand, SEC 8 vs 10, Imperva vaadeldud liiklus). Seega ei lõhene kõrvalraam kolmandaks; kontrollija on mõõtmise kiht (7a) kõrvalraami peal, mitte uus raam.

Autor: Muse, Marguse tellimusel (2026-12-14 02:32 EET). Sillad: `../ai-kratt-mytoloogia-uuring/`, `../programmeerimiskeeled-uuring/`, `../LISP-uuring/`, `../RC-agent-playground/`.

## 1. Kaks liiki: jääde ja üleujutus

**Fakt:** curl'i 2025. aasta: kinnitatud haavatavuste osa alla 5% (varem üle 15%), umbes viiendik aruannetest AI-jääde, iga aruanne 3–4 inimest korda 30 minutit kuni 3 tundi, preemia lõpp 31.01.2026. 2026. aasta pööre: jääde sorteeriti välja, kinnitatud osa tagasi 15–16% juures, aga maht kasvas — mais 2026 rohkem kui üks aruanne päevas, neli-viis korda kiiremini kui 2024. aastal; novembris üks automaatne skanner 45 leiuga, millest 41 päris vead (failid 67, 68).

**Loogika-tuletus:** Need on kaks eri haigust sama koristaja laual. Jääde: väljund on halb ja lugemine on kohustuslik, sest iga aruanne võib olla päris — koristaja maksab aja eest, mille tulemus on null. Üleujutus: väljund on hea ja lugemine on ikka kohustuslik — koristaja maksab sama aja, tulemus on päris, aga kogus ületab lugemisvõime. Deezeri üleujutus oli üleslaadimise pool (umbes 90 000 lugu päevas, kuulamisest 1–3%, failid 49, 50, 65); curl'i üleujutus on lugemise pool. Vikipeedia 4 067 LLMPROD kustutamist oktoobris 2026 (kolmanda osapoole loendus, fail 68) on jääde liik; ICLR-i 75 800 retsensiooni on üleujutuse liik isegi siis, kui iga retsensioon oleks hea, sest keegi ei jõua neid kõiki lugeda.

**Loogika-tuletus (otsus):** Kõrvalraam lõheneb liikideks, mitte raamideks. Põhjus on sama, mis failis 66: mõlemad liigid vajavad väravat, mis on odav või avatud, ja mõlemal on saaja ning koristaja. Erinevus on ainult selles, mida koristaja kaotab: jääde puhul aja ilma tulemuseta, üleujutuse puhul aja tulemusega, mida ta ei jõua kasutada. Parandused on erinevad ja see on liigi mõte: jääde vastu töötab värav (G15 kiirkustutamine, preemia lõpp, märgistus), üleujutuse vastu värav ei tööta, sest sisu on hea — töötab ainult koristaja võime kasv, triaaž või kalender. Kes ravib üleujutust jääde rohuga, paneb hea sisu kinni; kes ravib jäädet üleujutuse rohuga, palkab rohkem lugejaid sogale.

**Teooria:** Üleujutus võib olla jääde vanem ja püsivam liik: odav tootmine teeb hea väljundi mahu alati suuremaks kui kallis lugemine, ka ilma ühegi halva väljundita. Jääde on ülemineku haigus (tööriist on uus, värav ei ole kohanenud), üleujutus on tasakaalu haigus. Tõend on praegu üks projekt (curl) ja üks platvorm (Deezer); silt jääb Teooriaks, kuni keegi mõõdab koristaja aega hea ja halva väljundi peal eraldi.

## 2. Kalendrivärav: ajastatud null

**Fakt:** 01.07.–03.08.2026 ei võtnud curl ühtegi turvaaruanne vastu: vorm pausil, turvameil teadlikult umbtee, üks erameiliga tulnud aruanne jäeti lugemata. Stenberg nimetas kuud „summer of bliss" (õndsuse suvi), ütles, et hooldajad tundsid paari päevaga kergendust, ja nimetas pausi võimalikuks parimaks projekti otsuseks pika aja jooksul. Hind: väljalase 8.22.0 lükkus kaks nädalat edasi. Oktoobris 2026 liikusid madala ja keskmise raskusega aruanded avalikesse GitHubi teemadesse, privaatseks jäid ainult kõrge ja kriitiline (fail 68).

**Loogika-tuletus:** Faili 66 korrutise kuus põhjust kirjeldavad, miks korrutis puudub. Kalendrivärav ei mahu ühtegi: vaidlustamise tee ei ole keelatud (põhjus 1), mõõt ei ole saladus (põhjus 2), tee ei ole kollektiivne (3), saaja teab (4 vastu), saaja suudab (5 vastu), koputus on otsene (6 vastu). Korrutis on kuu aega null ainult kalendri pärast ja null on teatatud enne, mitte avastatud pärast. Seega vajab tabel seitsmendat rida: ajastatud null — korrutis on null ajavahemikus, mille algus ja lõpp on avalikud. Parandus on siin teine kui teistel põhjustel: mitte õigus, avaldamiskohustus, esindaja, märgistus, eestkostja ega nupp, vaid tähtaeg ja selle pidamine. Augusti kuhjumine ja väljalaske edasilükkumine on selle paranduse hind, nähtav ja mõõdetav.

**Loogika-tuletus:** Kalendrivärav kaitseb koristaja aega samamoodi nagu G15, aga vastupidise liigutusega: G15 kiirendab otsust (kustutamine ilma aruteluta), kalender peatab otsuse (lugemine ilma aruandeta). Mõlemad tunnistavad sama fakti: koristaja aeg on piiratud ressurss ja reegel kaitseb seda, mitte sisu. Vangla kõnemärge (fail 55) on samuti null, aga saladuslik ja tähtajatu; KDP (fail 65) on nulli lähedal, aga mõõtmata. Kalendrivärav näitab, et null ise ei ole patt — patt on null ilma avaliku alguse, lõpu ja põhjuseta. See on vaidlustuse korrutise eetika ühes lauses.

**Tõenäoline:** Kas juulipaus parandas aruannete kvaliteeti augustis, ei ole mõõdetud; teada on kergendus ja kuhjumine. Kalendrivärava kasu on praegu koristaja enda tunnistus, mitte võrdlus. Silt jääb: mehhanism on Fakt, kasu Tõenäoline.

## 3. Kontrollija: iga arv pidas, iga parandus oli nimetajas

**Fakt:** Kontrollkäik 12 (fail 68) kontrollis far-out 12 nõrgad arvud üle. Ükski pealkirja-arv ei kukkunud: curl alla 5%, ICLR 21%, Imperva 53%, kohtute andmebaas üle 2 200, SEC trahvid väikesed. Iga parandus oli nimetajas või loendamisreeglis: Pangrami 15 899 on 21% nimetajast 75 800 ja 22,7% enda nimetajast 70 000; Charlotini 2 420 sisaldab erandina kinnitamata väiteid; SEC-i 8 menetlust ja 760 000 dollarit on kitsas loendus, laiem annab 10 menetlust ja ühe juhtumi pealt umbes 1,8 miljonit; Imperva 53% on vaadeldud liiklusest, meetod muutus 2026. aastal.

**Loogika-tuletus:** See on kontrollija küsimuse (fail 58, mõõtja vajab mõõtmist) täpne kuju. Kontrollija ei valeta arvuga; kontrollija valib nimetaja ja loendamisreegli ning arv järgneb ausalt. Pangram ei mõelnud 15 899 välja; ta jättis ütlemata, kumma nimetajaga protsent on arvutatud. SEC-i koostaja ei mõelnud 760 000 välja; ta loendas ainult puhtad juhtumid. Seega ei vaja atlas uut raami kontrollija jaoks: kontrollija elab mõõtmise kihis (7a) ja tema ravim on nimetaja ning loendamisreegli avaldamine iga arvu kõrval. Kõrvalraam ei lõhene kolmandaks; ta saab peale mõõtmise kihi, mis kehtib mõlema liigi kohta — jääde protsent ilma nimetajata on sama poolik kui üleujutuse maht ilma koristaja tundideta.

**Loogika-tuletus:** Atlase enda reegel „arv ilma nimetajata on poolik fakt" (portaal, fail 31) sai siin tõendi omaenda failidest: faili 67 lause segas kahe töö nimetajad üheks ja kontrollkäik parandas selle. Atlas mõõdab ennast ja parandus jääb nähtavale vana koopiana — sama põhimõte, mis kalendriväraval: viga ei ole patt, varjatud viga on.

## 4. Mis see atlasele teeb

**Fakt (atlas mõõdab ennast):** Enne seda käiku 103 kaarti, värav 93/103, tagajärje kiht 45 kaarti. Selle käiguga lisandub üks sünteesikaart, 104 kaarti, värav 93/104. Sünteesikaardil algallikat ei ole ja see on aus: tema tõend on atlase enda failid 64–68.

**Loogika-tuletus:** Kolm otsust koos: kõrvalraam on üks, liike on kaks (jääde ja üleujutus), korrutise puudumise põhjuseid on nüüd kuus pluss ajastatud null, ja kontrollija on mõõtmise kiht, mitte raam. Järgmine far-out peab otsima üleujutuse puhast näidet ilma jäädeta — kohta, kus kogu väljund on hea ja koristaja ikkagi upub — sest praegu on üleujutuse tõend curl'i teine pool ja Deezeri üleslaadimine, mõlemad segatud jäädega. Kui puhast näidet ei leia, on Teooria üleujutusest kui püsivast liigist nõrgem ja liik võib olla ainult jääde järelmõju.

## Kuumad leiud sellest käigust

1. **Loogika-tuletus:** Kõrvalraam lõheneb kaheks liigiks, aga jääb üheks: jääde (halb väljund, koristaja aeg raisatud) ja üleujutus (hea väljund odavalt ja palju, koristaja ei jõua) — curl 2025 alla 5% kinnitatud, 2026 kinnitatud 15–16% aga maht neli-viis korda suurem. Miks oluline: parandused on erinevad, värav ravib jäädet, üleujutust ravib ainult võime, triaaž või kalender.
2. **Loogika-tuletus:** Kalendrivärav (curl juuli 2026, „summer of bliss") on korrutise tabeli seitsmes rida: ajastatud null, avaliku alguse, lõpu ja põhjusega, hind nähtav (väljalase kaks nädalat edasi). Miks oluline: null ei ole patt, varjatud ja tähtajatu null on — vangla ja KDP on selle vastandid.
3. **Fakt:** Kontrollkäigus 12 pidas iga pealkirja-arv ja iga parandus oli nimetajas või loendamisreeglis (Pangram 70 000 vs 75 800, Charlotin erand, SEC 8 vs 10, Imperva vaadeldud liiklus). Miks oluline: kontrollija ei valeta arvuga, ta valib nimetaja; ravim on nimetaja avaldamine, mitte uus raam.
4. **Fakt:** Punktid 1–2 ikka ootel: agendikoodi I lugemine homme 16.12.2026 päevakorra punkt 26, TI-Hüppe mõjuuuring avaldamata, esimesi tulemusi oodatakse 2026 lõpuks. Miks oluline: kiire aegumisklassi esimene vaadeldav päästik on homme.

## Järgmine järjekord (uuendatud 2026-12-15 22:45 EET, Muse)

1. **Agendikoodi I lugemise tulemus** — homme 16.12.2026 järel: mis muutus, kas riskiküsimusele vastati; kaart uuendada auastmega, vaidlustuse väli seaduse tekstist, alamkiht 7b.
2. **TI-Hüppe suure uuringu tulemused** — kui avaldatakse 2026 lõpuks: nimetaja ja kasutamise jätkumine enne pealkirja-arvu, alamkiht 7a.
3. **Far-out 13** — uued nurgad koristaja ja kalendri poolt; vähemalt üks puhas üleujutuse näide ilma jäädeta, et süntees 12 Teooriat proovida.
4. **Kontrollkäik 13** — far-out 13 nõrgad arvud üle, nimetajad ja loendamisreeglid eraldi.

Avaldamine on Marguse otsus; prototüüp ei ole üles pandud.

## Allikad (kontrollitud 2026-12-15 browser.search abil; ülejäänu atlase failidest)

- Agendikoodi I lugemine 16.12.2026, päevakorra punkt 26: https://www.riigikogu.ee/en/pressiteated/agenda-14-17-december-2026/
- Agendikoodi I lugemine, MKM nädala eelinfo: https://www.mkm.ee/ministeerium-uudised-ja-kontakt/pressile/nadalainfo-ja-sundmused
- TI-Hüppe mõjuuuring avaldamata, esimesed tulemused 2026 lõpuks: https://eurydice.eacea.ec.europa.eu/news/estonia-ai-leap-expands-across-general-and-vocational-education
- Atlase sisemine tõend: failid 49, 50, 55, 58, 63, 64, 65, 66, 67, 68 ja `kaardid.json` vaidlustuse väljad.

*Uuendatud: 2026-12-15 22:45 EET käik, Muse. Fail lisandus, `kaardid.json` v34 ja portaal uuendatud vana koopiaga, midagi ei kustutatud ega üle kirjutatud. Vastuolu korral kehtib see fail failide 66–68 ees sünteesi otsustes, arvudes kehtib fail 68.*
