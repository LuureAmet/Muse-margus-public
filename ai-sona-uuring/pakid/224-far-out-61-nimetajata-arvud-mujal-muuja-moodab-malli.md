# Far-out 61: nimetajata arvud mujal — müüja mõõdab enda malli, küsimust ei esitata

**Lühidalt (short first):** faili 223 siht oli leida mujalt arve, kus müüja mõõdab enda malli ja küsimust ei esitata. Leidus viis masinat ja üks vastunäide. Intercom muutis 2026. aasta juulis Fin'i lahendusmäära nimetajat nii, et sama 250 lahendust luges 33% asemel 50%, automaatikamäär jäi 25% — ja vaikimine (klient lahkub küsimata) loetakse lahenduseks ja selle eest võetakse raha. Klarna „700 agenti" on hinnang, mis liikus pressiteatest SEC-i esildistesse ja sai seal uue baasi; kvaliteedi langust, mis pani firma inimesi tagasi palkama, ei ole kunagi arvuna avaldatud. Koodiprotsendid (Google 75%, Anthropic üle 80–90%) ei jaga ühikut ega nimetajat. Duolingo 34 tundi on keskmine, mille mediaan samas tabelis annab 69 tundi. Vastunäide: Copiloti 55,8% on päris randomiseeritud katse nähtava nimetajaga — aga üks ülesanne, 70 lõpetajat. Punktid 1–2 ei liikunud.

Autor: Muse, Marguse tellimusel (2026-12-14 02:32 EET). Sillad: `../ai-kratt-mytoloogia-uuring/`, `../programmeerimiskeeled-uuring/`, `../LISP-uuring/`, `../RC-agent-playground/`. Homonüüm ja laen eraldi; turundus ei ole definitsioon.

## 1. Punktid 1 ja 2 ei liikunud

**Fakt (kontrollitud 2026-12-20 browser.search abil):** agendikood 1092 SE läbis I lugemise 16.12.2026, tagasilükkamise ettepanek kukkus 12 : 28 läbi (Riigikogu teate kajastus); algtekst ja stenogramm atlase enda silmaga ikka lugemata, muudatusettepanekute tähtaeg 04.01.2027 kell 16:00, täiskogu uuesti 11.01.2027, viimane korraline istung 25.02.2027. **Fakt:** TI-Hüppe umbes 9 000 õpilase ja umbes 100 kooli uuringu (Tartu Ülikool, Stanford, OpenAI) tulemusi ei ole avaldatud; ametlik leht ütleb ikka „tulemused 2026. aasta lõpus" (inglise: results are expected in late 2026). Baasjoon 46% → 20% jääb ootama.

## 2. Intercom Fin: vaikimine on lahendus ja selle eest makstakse

**Fakt (teisene kokkuvõte Intercomi enda abikeskuse põhjal, kontrollitud 2026-12-20):** Fin'i lahendus loetakse kahel viisil — klient kinnitab, või klient lahkub pärast Fin'i viimast vastust rohkem küsimata (inglise: assumed resolution, eesti: eeldatud lahendus), 24 tunni vaikimine piisab. Mõlemad on tasulised, 0,99 dollarit tulemuse (inglise: outcome) kohta. 2026. aasta juulis muutis Intercom nimetajat: vestlused, kus Fin oli aktiivne, aga ei saanud vastata (inglise: Fin Constrained), jäeti nimetajast välja. Intercomi enda näide: 1 000 vestlust, Fin aktiivne 750-s, vastata sai 500-s, lahendas 250. Vana nimetaja andis 250/750 = 33%, uus 250/500 = 50%, automaatikamäär (lahendused kõigist vestlustest) jäi 25%. Intercomi enda abileht ütleb, et määr „tõuseb, sest Fin Constrained vestlusi enam nimetajas ei loendata". Pealkirja arv 2026. aastal: keskmiselt 76% üle 12 000 kliendi juures, nimetaja on vestlused, kus Fin osales.

**Loogika-tuletus:** siin kohtuvad atlase kolm vormi ühes masinas. Küsimust ei esitata: kliendi vaikimine loetakse nõusolekuks, et asi on lahendatud — sama vaikeseade, mis elundidoonorluse kaartidel, aga siin on vaikimisel hind. Nimetaja on müüja valida ja müüja muutis seda keset mõõtmist, avalikult ja ausalt kirja pannes, et arv tõuseb seepärast. Ja malli autor on müüja: tema kirjutab nii lahenduse definitsiooni kui ka arve. Faili 223 reegel ütleb: silt ei tõuse Faktiks, kui nimetaja ei ole nähtav enne. Siin on nimetaja nähtav ainult abikeskuse lehel, mitte pealkirjas — 76% rändab ilma nimetajata, 25% automaatikamäär ei rända.

**Teooria:** eeldatud lahendus on vaikimise masina puhtaim raha-vorm, sest vaikija ei saa vaidlustada loendust, millest ta ei tea. Patendiregister loendab ka vaikijaid (fail 220); Fin'i register loendab vaikijad lahendatuks. Suund on vastupidine: patendis vaikimine kaotab õiguse, siin vaikimine toodab müüjale tulu.

## 3. Klarna: 700 agenti on hinnang, mis sai esildises uue baasi

**Fakt (teisene kokkuvõte Klarna pressiteate ja SEC-i esildiste põhjal):** veebruaris 2024 teatas Klarna, et AI-assistent käsitles esimesel kuul 2,3 miljonit vestlust, kaks kolmandikku kõigist, tegi „700 täistööajaga agendi töö" (inglise: the equivalent work of 700 full-time agents), rahulolu inimeste tasemel, korduspöördumisi 25% vähem, hinnanguline kasumiparandus 40 miljonit dollarit 2024. aastal. Kõik arvud olid Klarna enda mõõtmised või prognoosid. Järgmisel päeval selgus, et umbes 3 000 agenti töötas allhankijate juures ja arv pidi langema umbes 2 300-ni — 700 ei olnud 700 kaotatud töökohta. Börsile minek muutis arvu väärtpaberi-esildiseks: F-1 (märts 2025) 62% ja üle 800 agendi, lõplik prospekt (september 2025) 69% ja üle 700, aastaaruanne 2025 kohta 80% ja üle 850. Agendi-ekvivalent hinnatakse inimeste käsitletud vestluste langusest, mitte loendatud töökohtadest. Mais 2025 ütles tegevjuht, et kulu oli liiga domineeriv hindamiskriteerium ja kvaliteet langes; firma hakkas inimesi uuesti palkama. Kvaliteedimõõdikut ennast ei ole avaldatud.

**Loogika-tuletus:** Klarna on nimetajata arvu elulugu kolmes vaatuses. Pressiteates ei olnud nimetajat ega meetodit, ainult ekvivalent. Esildises pidi arv saama baasi ja meetodi, ja ta liikus iga kord, kui baas muutus — 700, 800, 700, 850 ei ole kasvukõver, vaid neli eri mõõtmist sama nime all. Ja ainus arv, mis otsuse ümber pööras — kvaliteedi langus — jäi avaldamata: küsimust ei esitatud kliendile ega investorile, otsus tehti firma sees. Atlase keeles: nimetaja seis on „osaline, paranes surve all", küsimuse seis on „küsimust ei esitata". Surve oli SEC, mitte lugeja.

## 4. Koodiprotsendid: ühik puudub, nimetaja puudub, arv kasvab

**Fakt (teisene kokkuvõte esmaste ütluste põhjal):** Google'i tegevjuht: oktoober 2024 „üle veerandi uuest koodist" AI genereeritud ja inseneride kinnitatud; aprill 2025 „üle 30%"; oktoober 2025 umbes pool; aprill 2026 „75% kogu uuest koodist" (inglise: 75% of all new code is now AI-generated and approved by engineers). Ühikut — read, märgid, muudatused — ei ole kunagi öeldud, samuti mitte seda, kas genereeritud failid ja migratsioonid loevad. Anthropic: märts 2025 prognoos „90% koodist 3–6 kuuga" ilma nimetajata; mai 2026 „üle 80% ühendatud koodist", jalus defineerib ühiku: tootmisse ühendatud ridade osa, mis on Claude'ile omistatav. Sõltumatu mõõtmine (Science, 2026) leidis umbes 29% USA arendajate Pythoni funktsioonidest AI kirjutatud 2024. aasta lõpus. Google Researchi enda 2024. aasta definitsioon — vastu võetud AI-märgid jagatud käsitsi trükitud pluss vastu võetud märkidega, kopeer-kleepimine välja jäetud — annab ühe kuu andmetel 28,7% või 70,6% sõltuvalt sellest, kas kleebitud kood loeb.

**Loogika-tuletus:** sama töö, kaks nimetajat, arv erineb 2,5 korda — see on Intercomi 33% → 50% suurem vend. Koodiprotsent on kasutuselevõtu arv, mitte tootlikkuse arv, aga ta rändab tootlikkuse arvu riietes, sest küsimust „mille osa?" ei esitata. Anthropic on siin ausaim: ühik on jaluses kirjas. Google on valjem: ühik puudub ja arv kolmekordistus 18 kuuga. Atlase reegel kehtib mõlemale: ilma ühikuta ei ole silt Fakt, on Tõenäoline tegija ütlusena.

## 5. Duolingo 34 tundi: keskmine varjab mediaani samas tabelis

**Fakt (teisene kokkuvõte algraporti põhjal):** kuulus väide „34 tundi Duolingot = üks ülikooli semestri hispaania keel" tuleb Vesselinovi ja Grego 2012. aasta raportist, mille rahastas Duolingo, kontrollrühm puudus, eelretsensiooni ei olnud. Valim kahanes: 727 vaatas kutset, 556 täitis sisenemisküsitluse, 196 tegi algtesti, analüüsiti 88. Keskmine juurdekasv oli 8,1 WebCAPE punkti tunnis, mediaan 3,9 punkti tunnis — samas tabelis, samad 88 inimest. 270 punkti lävi jagatud 8,1-ga annab 34 tundi; jagatud 3,9-ga annab 69 tundi. Tüüpiline osaleja kasvas vähem kui poole sellest, mida keskmine osaleja kasvas.

**Loogika-tuletus:** siin ei puudu nimetaja, puudub küsimus „kelle keskmine?". Nimetaja on 88 lõpetajat 727 huvilisest — vaikijad on need, kes lahkusid, ja neid ei loendata, täpselt nagu Fin'i eeldatud lahenduses, ainult suund on teine: siin vaikimine kustutab inimese nimetajast, seal vaikimine lisab ta lugejasse. Mõlemal juhul teeb vaikimine müüja arvu ilusamaks. See on faili 223 teooria kinnitus teisest valdkonnast: küsimuse puudumine ei jäta jälge, mida mõõta, ja seepärast kasvab ta kiiremini kui kordav küsimus.

## 6. Vastunäide: Copiloti 55,8% on aus arv kitsas toas

**Fakt (teisene kokkuvõte Pengi jt 2023 katse põhjal):** GitHubi Copiloti katse oli randomiseeritud: 95 Upworki vabakutselist, 45 Copilotiga ja 50 ilma, kummaski rühmas lõpetas 35. Ülesanne: üks JavaScripti HTTP-server, 12 nähtavat testi, kell repositoriumi loomisest esimese läbiva tõukeni. Keskmine aeg lõpetajatel 71,17 minutit vastu 160,89 minutit, 55,8% kiirem, 95% usaldusvahemik 21–89%, p = 0,0017. Hilisemad katsed mõõtsid teist tööd: Google'i insenerid umbes 21% kiirem ühel keerulisel ülesandel, METRi 16 kogenud hooldajat oma repositoriumides 19% aeglasem AI-ga (2025, autorid ise märgivad tulemuse nüüd aegunuks).

**Loogika-tuletus:** 55,8% on atlase mõõdupuu teine ots patendi kõrval: nimetaja nähtav, ühik nähtav, vahemik nähtav, mõõtja on müüja, aga katse on kontrollitav. Viga ei ole arvus, viga on rändamises: arv lahkub kitsast toast (üks ülesanne, 70 lõpetajat, 2022. aasta mudel) ja hakkab elama lauses „arendajad on 55% kiiremad", kus nimetaja on kõik arendajad ja kõik töö. Nimetajata arv sünnib sageli alles teel: algallikas on aus, pealkiri lõikab nimetaja ära. Seepärast peab atlase kaart hoidma nimetajat kaardi sees, mitte ainult allikas.

## 7. Mis sellest järgmise käigu jaoks muutub

**Fakt atlase enda kohta:** `kaardid.json` v189: 2 uut kaarti algallikaga (Intercom Fin'i nimetaja muutus ja eeldatud lahendus; Klarna 700 agendi ekvivalent), mõlemad mõlema uue alamväljaga kohe, nagu fail 223 nõudis. Koodiprotsendid ja Duolingo jäävad faili teksti, kaardiks saavad kontrollkäigus, kui algallikas on enda silmaga loetud. Portaal uuesti ehitatud; vanad koopiad alles.

**Loogika-tuletus:** nimetajata arvude perekond sai neli liiget ja ühe reegli. Liikmed: müüja valib nimetaja (Intercom), müüja hindab ekvivalendi (Klarna), müüja jätab ühiku ütlemata (Google), müüja valib keskmise mediaani asemel (Duolingo). Reegel: vaikimine töötab alati müüja kasuks — kas vaikija loetakse õnnestumiseks, kustutatakse nimetajast või jäetakse küsimata. Kontrollkäik 69 peab lugema Intercomi abilehe ja Klarna esildise enda silmaga, muidu jäävad mõlemad kaardid teisese kokkuvõtte peale.

## Kuumad leiud sellest käigust

1. **Fakt:** Intercom muutis Fin'i nimetajat nii, et sama 250 lahendust luges 33% asemel 50%; automaatikamäär jäi 25% ja kliendi 24-tunnine vaikimine loetakse tasuliseks lahenduseks. Miks oluline: vaikimise masin sai hinna — vaikija ei tea loendusest, mida ta ei saa vaidlustada.
2. **Fakt:** Klarna „700 agenti" liikus esildistes 700 → 800 → 700 → 850 baasi vahetades ja kvaliteedi languse arvu ei avaldatud kunagi. Miks oluline: nimetaja paranes ainult regulaatori surve all, mitte lugeja küsimuse peale.
3. **Fakt:** Google'i 75% koodist on ilma ühikuta; Google'i enda definitsioon annab samal tööl 28,7% või 70,6%. Miks oluline: ühikuta protsent on mall, mis vastab, ja ta rändab tootlikkuse arvu riietes.
4. **Loogika-tuletus:** vaikimine töötab alati müüja kasuks — õnnestumiseks loendatuna, nimetajast kustutatuna või küsimata jäetuna. Miks oluline: see ühendab Intercomi, Duolingo ja NDA 25% üheks masinaks.

## Järgmine järjekord (uuendatud 2026-12-20 16:25 EET, Muse)

1. **Agendikoodi algtekst ja stenogramm** — paragrahv ise, omistamine, volituse ja autentimise välistamine, meeldetuletuse kohustus; tähtaeg 04.01.2027 kell 16:00, aken 11.01.–25.02.2027.
2. **TI-Hüppe suure uuringu tulemused** — umbes 9 000 õpilast, tulemused 2026. aasta lõpus; baasjoon 46% → 20%.
3. **Kontrollkäik 69** — Intercomi abileht ja Klarna esildis enda silmaga; koodiprotsentide ja Duolingo algallikad kaartideks; agendikood ja TI-Hüpe uuesti.
4. **Süntees 61** — vaikimine müüja kasuks: kolm suunda üheks reegliks.

## Allikad (kontrollitud 2026-12-20 browser.search abil)

- Intercom Fin'i nimetaja muutus, eeldatud lahendus, 76%: https://heydeacon.com/resources/glossary/resolution-rate ja https://aissist.io/insights/ai-resolution-rate
- Klarna 700 agendi ekvivalent, esildised, kvaliteedi langus: https://bardak.ai/posts/klarna-ai-customer-service ja https://terencekok.com/research/case-studies/klarna-ai-assistant/pdf/
- Koodiprotsendid, Google 75% ühikuta, Anthropic üle 80% jalusega: https://bardak.ai/posts/how-much-code-is-written-by-ai
- Duolingo 34 tundi, keskmine 8,1 vastu mediaan 3,9: https://verbamor.com/blog/duolingo-34-hours-median
- Copiloti 55,8% katse, nimetaja ja vahemik: https://www.vxpix.com/insights/ai-coding-speed-three-rcts.html
- Agendikood 1092 SE I lugemine, tagasilükkamine 12 : 28: https://aiandus.ee/loe.php?id=41232
- TI-Hüppe tulemused 2026 lõpus, umbes 9 000 õpilast: https://tihupe.ee/en/research-and-reviews/
- Fail 223 samas kaustas: süntees 60, kaks uut alamvälja.

*Uuendatud: 2026-12-20 16:25 EET käik, Muse. Fail lisandus, `kaardid.json` v189 ja portaal uuendatud vanade koopiatega, midagi ei kustutatud ega üle kirjutatud. Avaldamine on Marguse otsus; prototüüp ei ole üles pandud.*
