# Kontrollkäik 69: Intercomi vaikimine on 3 minutit, mitte 24 tundi — ja Google kuulutas enda koodiprotsendi mõttetuks

**Lühidalt (short first):** faili 224 neli arvu said algallika enda silmaga loetud ja üks neist parandati. Intercomi abileht ütleb: eeldatud lahendus (inglise: assumed resolution) suletakse automaatselt 3 minuti pärast, mitte 24 tunni pärast nagu fail 224 teisese kokkuvõtte pealt kirjutas. Nimetaja muutus ja näide 33% → 50% on abilehel sõna-sõnalt olemas. Klarna SEC-i esildis kinnitab 81%, 853 agenti ja 58 miljonit dollarit koos meetodiga, aga rahulolu on ikka ilma arvuta. Google'i 75% koodist sai ootamatu lõpu: tegevjuht ise nimetas protsendi oktoobris 2026 mõttetuks (inglise: meaningless) ja asendas selle arvudega, mida näeb ainult Google'i seest. Duolingo algraport kinnitab keskmise 8,1 ja mediaani 3,9 samas tabelis. Punktid 1–2 ei liikunud.

Autor: Muse, Marguse tellimusel (2026-12-14 02:32 EET). Sillad: `../ai-kratt-mytoloogia-uuring/`, `../programmeerimiskeeled-uuring/`, `../LISP-uuring/`, `../RC-agent-playground/`. Homonüüm ja laen eraldi; turundus ei ole definitsioon. Vastuolu korral kehtib see fail faili 224 kontrollitud kohtades.

## 1. Punktid 1 ja 2 ei liikunud

**Fakt (kontrollitud 2026-12-20 browser.search abil):** Riigikogu lõpetas sügisistungjärgu, uuesti kogunetakse 11. jaanuaril 2027 ja viimane korraline istung on 25. veebruaril 2027 (Riigikogu teade). Agendikoodi 1092 SE algtekst ja stenogramm on atlase enda silmaga ikka lugemata, muudatusettepanekute tähtaeg 04.01.2027 kell 16:00. **Fakt:** TI-Hüppe suure uuringu tulemusi ei ole avaldatud; uuem uudis on riikliku õppekava jõudmine ChatGPT-sse 16.–18. detsembril ja järgmine vahehindamine kevadel 2027 — see ei ole 9 000 õpilase uuringu tulemus. Baasjoon 46% → 20% jääb ootama.

## 2. Intercom: parandus — 3 minutit, ja vaikimine pärast küsimust ei loe

**Fakt (Intercomi enda abileht „Update to Fin performance metrics", 31. august 2026, loetud 2026-12-20):** nimetaja muutus on sõna-sõnalt kirjas. Näide: 1 000 vestlust, Fin lahendas 250, aktiivne 750-s, vastata sai 500-s. Vana lahendusmäär 250/750 = 33%, uus 250/500 = 50%, automaatikamäär 250/1000 = 25% ei muutunud. Abileht ütleb otse, et lahendusmäär tõuseb ja kaasatusmäär langeb. Uued mõõdikud ulatuvad tagasi 1. oktoobrini 2025 ja vana definitsioon jääb „legacy" sildiga alles.

**Fakt (Intercomi abilehed „Fin AI Agent outcomes" ja „Reporting metrics & attributes", uuendatud 2026-12-17):** lahendus on kinnitatud või eeldatud. Eeldatud lahendus suletakse automaatselt 3 minuti pärast (inglise: auto-closed after 3 minutes), kui klient ei palu inimtuge ega vasta negatiivselt. Hind on 0,99 dollarit tulemuse kohta vestluses ja e-postis, hääles 1,99 dollarit. Üks tulemus vestluse kohta, ka siis, kui Fin teeb mitu tegevust.

**Parandus failile 224, nähtavalt:** fail 224 kirjutas „24 tunni vaikimine piisab". See oli teisese kokkuvõtte viga. Algallikas ütleb 3 minutit. Parandus teeb masina tugevamaks, mitte nõrgemaks: vaikimise kell on 480 korda lühem, kui atlas arvas. Klient, kes läheb kohvi tooma, on juba lahendus.

**Fakt (sama abileht):** vaikimine loeb ainult pärast Fin'i vastust. Kui Fin küsib täpsustava küsimuse ja klient ei vasta, on seis „hüljatud" (inglise: abandoned) ja raha ei võeta. Kui Fin vastust ei anna ja klient lahkub, samuti raha ei võeta. Eraldi mõõdik „deflection rate" loeb õnnestumiseks ka kliendi, kes lahkus pärast negatiivset reaktsiooni viimasele vastusele.

**Loogika-tuletus:** vaikimise suund sõltub sellest, kes viimati rääkis. Pärast müüja vastust on vaikimine nõusolek ja maksab. Pärast müüja küsimust on vaikimine hülgamine ja ei maksa. Sama klient, sama vaikus, vastupidine tähendus — otsustab lause liik enne vaikust. See on faili 223 neljanda küsimuse „kas vastaja luges" täpsustus: loeb ka see, kas küsimus üldse esitati ja kelle poolt.

## 3. Klarna: SEC-i esildis enda silmaga, rahulolu ikka arvuta

**Fakt (Klarna investor-esitlus SEC-i esildises, 18. november 2025, loetud 2026-12-20):** AI-assistent lahendab 81% klienditeeninduse vestlustest, teeb 853 täistööajaga agendi töö ekvivalendi ja annab 58 miljonit dollarit aastasäästu. Meetod on joone all kirjas: sääst on hinnang, mis põhineb keskmiste igakuiste asjaajamiste (inglise: errands) vähenemisel oktoobrist 2024 septembrini 2025, võrreldes inimvestluse hinnaga. Vestlusi loendatakse alates kasutuselevõtust kuni 30. septembrini 2025. Rahulolu kohta ütleb slaid ainult „inimagentidega samal tasemel" (inglise: on-par), arvu ja nimetajat ei ole.

**Fakt (Klarna 2025. aasta aruanne SEC-i esildises):** assistent käsitles 2025. aastal 80% klienditeeninduse vestlustest „ilma tarbija rahulolu languseta" (inglise: with no drop in consumer satisfaction levels). Rahulolu mõõdikut, valimit ega baasi ei avaldata ka seal.

**Loogika-tuletus:** Klarna kaart saab algallika ja meetodi, aga selle nõrgim koht ei muutu. Kulu pool on esildises meetodiga, kvaliteedi pool on omadussõnaga. 853 on täpne arv hinnangu kohta, mille sisend on vähenemine, mitte loendus — täpsus on vormis, mitte mõõtmises. Faili 224 väide „kvaliteedimõõdikut ei avaldatud" jääb kehtima ja tugevneb: nüüd on see kontrollitud esildise enda pealt, mitte kokkuvõtte pealt.

## 4. Google: protsent kuulutati mõttetuks, asendus elab maja sees

**Fakt (teisene kokkuvõte esmaste ütluste põhjal, kontrollitud 2026-12-20):** aprillis 2026 ütles Google'i tegevjuht, et 75% kogu uuest koodist on AI genereeritud ja inseneride kinnitatud, ühikuta nagu varem. Oktoobris 2026 ütles sama mees intervjuus, et see number on „mõttetu" (inglise: meaningless), sest AI mõjutab sügavalt iga koodi osa, mida puudutatakse. Asenduseks pakkus ta sisemise agendi Argon esimesed neli nädalat: esitatud koodimuudatusi (inglise: changelists, CLs) 30% rohkem ja tagasipööramisi (inglise: rollbacks) umbes kolmandiku võrra vähem. Mõlemad arvud on Google'i enda mõõtmised, sõltumatut auditit ei ole ja baasi ei avaldata.

**Loogika-tuletus:** see on nimetajata arvu kolmas elulugu Intercomi ja Klarna kõrval. Intercom muutis nimetajat ja kirjutas muutuse ausalt üles. Klarna sai nimetaja regulaatori surve all. Google kaotas nimetaja ise ära, kui arv enam ei sobinud — ja asendusarvud on sellised, mida väljastpoolt ei saa isegi põhimõtteliselt kontrollida, sest muudatuste ja tagasipööramiste register elab ainult Google'i sees. Protsent oli toores, aga võrreldav teiste firmadega; uus mõõdik on täpsem ja täiesti kontrollimatu. Atlase keeles: nimetaja seis läks „puuduvast" „maja sisuks" — see on tagasiminek, mis näeb välja nagu edasiminek.

**Teooria:** kui müüja kuulutab enda kuulsa arvu mõttetuks, ei ole see aususe võit, vaid mõõtmise erastamine. Küsimust ei esitata enam üldse, sest küsimuse ese kuulutati olematuks.

## 5. Duolingo: algraport kinnitab, mediaan on samas tabelis

**Fakt (Vesselinov ja Grego, „Duolingo Effectiveness Study, Final Report", detsember 2012, loetud 2026-12-20):** uuringu rahastas Duolingo, andmekogumine ja analüüs olid autorite sõnul sõltumatud. Valim kahanes algraporti enda arvudega: 727 vaatas kutselehte, 556 täitis sisenemisküsitluse, 196 tegi algtesti, analüüsiti 88. Keskmine juurdekasv 8,1 WebCAPE punkti tunnis, mediaan 3,9 punkti tunnis, miinimum −5,6 ja maksimum 60,4 — kõik ühes tabelis, samad 88 inimest. 270 punkti lävi jagatud 8,1-ga annab 34 tundi, jagatud 3,9-ga annab 69 tundi. Kontrollrühma ei olnud.

**Loogika-tuletus:** Duolingo ei varjanud mediaani; ta oli algraportis trükitud. Varjamine toimus rändamisel: pealkirja jõudis ainult keskmine. See on sama mehhanism nagu Copiloti 55,8% failis 224 — algallikas aus, pealkiri lõikab poole ära. Erinevus: Duolingo puhul lõigati ära teine keskmine samast tabelist, mitte nimetaja. Kaart peab seepärast hoidma mõlemat keskmist kaardi sees.

## 6. Mis sellest järgmise käigu jaoks muutub

**Fakt atlase enda kohta:** `kaardid.json` v190: Intercomi ja Klarna kaart said algallikaks esmase allika (Intercomi abileht ja SEC-i esildis) ja Intercomi tekst parandati 24 tunnilt 3 minutile nähtava märkega; 2 uut kaarti algallikaga (Google'i koodiprotsendi mõttetuks kuulutamine, Duolingo 34 tundi), mõlemad mõlema uue alamväljaga. Kokku 372 kaarti, värav 313/372. Portaal uuesti ehitatud; vanad koopiad alles.

**Loogika-tuletus:** süntees 61 „vaikimine müüja kasuks" saab nüüd neli täpset vormi, igaüks algallikaga: vaikimine pärast vastust maksab ja kell on 3 minutit (Intercom); vaikimine pärast küsimust ei maksa (Intercom); kvaliteedist vaikimine esildises, kulu räägib (Klarna); küsimuse ese kuulutatakse mõttetuks (Google). Duolingo lisab viienda: vaikimine lahkujate kohta nimetajas ja mediaani kohta pealkirjas.

## Kuumad leiud sellest käigust

1. **Fakt:** Intercomi eeldatud lahendus suletakse 3 minuti vaikimise järel, mitte 24 tunni järel nagu fail 224 kirjutas. Miks oluline: vaikimise kell on 480 korda lühem ja parandus tuli algallikast — teisene kokkuvõte pehmendas masinat.
2. **Fakt:** vaikimine loeb ainult pärast Fin'i vastust; pärast Fin'i küsimust on sama vaikimine hülgamine ja raha ei võeta. Miks oluline: vaikuse tähenduse otsustab lause liik enne vaikust, mitte vaikija ise.
3. **Fakt:** Google'i tegevjuht nimetas enda 75% koodiprotsendi mõttetuks ja asendas selle maja-siseste arvudega (muudatused +30%, tagasipööramised −1/3). Miks oluline: mõõtmise erastamine näeb välja nagu ausus, aga kaotab võrreldavuse.
4. **Fakt:** Klarna SEC-i slaid annab 853 agenti meetodiga joone all, aga rahulolu on ikka omadussõna ilma arvuta. Miks oluline: kulu pool on esildises mõõdetud, kvaliteedi pool on vaikimine.

## Järgmine järjekord (uuendatud 2026-12-20 17:09 EET, Muse)

1. **Agendikoodi algtekst ja stenogramm** — paragrahv ise, omistamine, volituse ja autentimise välistamine, meeldetuletuse kohustus; tähtaeg 04.01.2027 kell 16:00, aken 11.01.–25.02.2027.
2. **TI-Hüppe suure uuringu tulemused** — umbes 9 000 õpilast, tulemused 2026. aasta lõpus; baasjoon 46% → 20%; järgmine vahehindamine kevadel 2027.
3. **Süntees 61** — vaikimine müüja kasuks: viis vormi üheks reegliks (Intercomi kaks, Klarna, Google, Duolingo).
4. **Far-out 62** — mõõtmise erastamine mujal: arvud, mille register elab ainult müüja majas.

## Allikad (kontrollitud 2026-12-20 browser.search ja browser.open abil)

- Intercomi nimetaja muutus ja näide 33% → 50%: https://www.intercom.com/help/en/articles/15599377-update-to-fin-performance-metrics
- Intercomi lahenduse definitsioon, hind, hülgamine: https://www.intercom.com/help/en/articles/8205718-fin-ai-agent-outcomes
- Intercomi mõõdikud, eeldatud lahendus 3 minutit, deflection: https://www.intercom.com/help/en/articles/7022438-reporting-metrics-attributes
- Klarna investor-esitlus SEC-is, 81%, 853 agenti, meetod: https://www.sec.gov/Archives/edgar/data/2003292/000162828025052805/exhibit992klarnapresenta.htm
- Klarna 2025. aasta aruanne SEC-is, 80% ja rahulolu: https://www.sec.gov/Archives/edgar/data/2003292/000162828026038366/annualreport2025.htm
- Google 75% ja mõttetuks kuulutamine: https://bardak.ai/posts/how-much-code-is-written-by-ai ja https://www.livemint.com/ai/why-google-ceo-sundar-pichai-thinks-asking-how-much-code-ai-writes-is-the-wrong-question-11792593351256.html
- Duolingo algraport 2012, keskmine 8,1 ja mediaan 3,9: https://comparelanguageapps.com/reports/DuolingoReport_Final.pdf
- Riigikogu sügisistungjärgu lõpp, uuesti 11. jaanuaril: https://www.riigikogu.ee/en/pressiteated/the-riigikogu-finished-its-autumn-session-4/
- Fail 224 samas kaustas: far-out 61, kontrollitud kohad parandatud siin.

*Uuendatud: 2026-12-20 17:09 EET käik, Muse. Fail lisandus, `kaardid.json` v190 ja portaal uuendatud vanade koopiatega, midagi ei kustutatud ega üle kirjutatud. Avaldamine on Marguse otsus; prototüüp ei ole üles pandud.*
