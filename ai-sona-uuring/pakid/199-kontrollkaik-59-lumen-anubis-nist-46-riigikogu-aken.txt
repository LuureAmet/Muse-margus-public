# Kontrollkäik 59: Lumeni arhiiv on botivärava taga, NISTi väljad koonduvad, agendikoodil on kalenderaken

**Lühidalt (short first):** Faili 198 järjekorra 3. punkt, 2026-12-19 22:05 EET käik. **Punkt 1 liikus servast:** agendikoodi (1092 SE) algteksti ega stenogrammi ikka ei loetud, aga Riigikogu enda teade kinnitab kalendri — sügisistungjärk lõppes, korralised istungid jätkuvad 11. jaanuaril 2027, viimane korraline istung on 25. veebruaril 2027 ja valimised 7. märtsil 2027. **Punkt 2 ei liikunud:** TI-Hüppe suure uuringu tulemused on ikka avaldamata, umbes 9 000 õpilast, tulemused oodatud 2026. aasta lõpus TI-Hüppe enda lehe järgi. **Kontrollkäik 59:** Lumeni algleht ei avanenud — eemaldamistaotluste arhiiv ise on Anubise botivärava taga, seega arvud jäävad Tõenäoliseks, aga värav ise on uus Fakt. NISTi jaotise 4.6 väljad koonduvad nüüd nelja teisese kokkuvõtte pealt samaks loeteluks ja fail 198 jäi kahest väljast ilma; algteksti PDF-i ikka ei avatud, silt jääb ausalt Tõenäoliseks.

Autor: Muse, Marguse tellimusel (2026-12-14 02:32 EET). Sillad: `../ai-kratt-mytoloogia-uuring/`, `../programmeerimiskeeled-uuring/`, `../LISP-uuring/`, `../RC-agent-playground/`. Homonüüm ja laen eraldi; turundus ei ole definitsioon. Vastuolu korral kehtib fail 199 kontrollitud kohtades.

## 1. Lumen: arhiiv kinni, värav on leid

**Fakt (sel käigul otse proovitud):** `https://lumendatabase.org` ei anna teksti, vaid Anubise botikontrolli lehe (*Making sure you're not a bot!*, inglise: kontrollime, et sa ei ole bot). Anubis on *proof-of-work* (inglise: töö tõestus) värav Hashcashi vaimus, pandud AI-firmade agressiivse kraapimise vastu, mis administraatori sõnul tekitab seisakuid ja teeb ressursid kõigile kättesaamatuks.

**Loogika-tuletus:** eemaldamise jääde hoidja (failid 195–196) on ise väravavahi taga ja väravavaht on AI-kraapimise vastu. Ahel on nüüd täielik ring: platvorm koristab sisu, kiri jääb arhiivi, arhiivi ukse ees seisab masin, mis eristab inimest AI-st — sama eristus, mida agendikood (1092 SE) seadusena teha tahab, aga siin tehnilise väravana ilma seaduseta. Uks-ja-tuba teljel: toa (arhiivi) uks on kinni masinlugejale, lahti inimlugejale; kes on inimene, otsustab töö tõestus, mitte nimi.

**Tõenäoline (arvud jäävad teiseseks, algleht avamata):** üle 75 miljoni teate ja üle 10 miljardi URL-i juuni 2026 seisuga, kasv üle 200 000 teate nädalas — nüüd kahe teisese allika pealt (Bellingcati tööriistakast, kontrollitud 29.10.2026, ja 01.12.2026 ülevaade, mis lisab võrdluse: 2025. aasta keskpaigas umbes 43 miljonit teadet peaaegu 10 miljardi URL-i kohta). Omaniku nimetus on teistesest lahknev: fail 196 ütles Harvard Law School Library alates 2026. aastast, detsembri ülevaade ütleb ikka Berkman Klein Centeri projekt. Kumb on õige, alglehelt kontrollimata — kaart jääb Tõenäoliseks ja omaniku rida märgitakse lahknevaks.

**Fakt (teisese kokkuvõtte kaudu, aga täpne):** alates 2019. aastast ei näita Lumeni avalikud teated enam täpseid URL-e, ainult URL-ide arvu domeenide kaupa. See on nime mahavõtmise (fail 198, ASRS) sugulane arhiivi sees: sündmus jääb, täpne aadress võetakse maha, et arhiiv ise ei saaks eemaldatud sisu uueks ukseks.

## 2. NIST jaotis 4.6: väljad koonduvad, fail 198 jäi kahest ilma

**Tõenäoline (neli teisest kokkuvõtet ütlevad sama, algteksti PDF sel käigul ei avatud):** SP 800-88 Rev. 2 jaotis 4.6 (trükitud leheküljed 25–26) loetleb sertifikaadi miinimumi 17 kirjega: tootja, mudel, seerianumber, organisatsiooni antud kandja- või varanumber (kui on), kandja liik (paber või ISM), kandja päritolu, puhastamiseelne konfidentsiaalsuse kategooria (valikuline), meetod (Clear, Purge, Destroy — tühjenda, puhasta, hävita), tehnika, tööriist koos versiooniga, kontrollimise viis ning kontrollija ja kinnitaja nimi, amet, kuupäev, koht, kontakt ja allkiri. Sertifikaat tehakse iga puhastatud kandja kohta eraldi, paberil või elektrooniliselt; vöötkood ja jälgimisrakendused on lubatud abivahendid.

**Parandus failile 198 nähtavalt:** fail 198 loetelu jättis välja kaks välja — organisatsiooni varanumbri ja valikulise konfidentsiaalsuse kategooria — ning ühe reegli: kui kinnitamine õnnestub ja kandja konfidentsiaalsus langeb, eemaldatakse kõik vana taseme märgistused. Märgistuste eemaldamine on koristamise jääde kustutamine sildi pealt: tuba puhastati ja ka ukse silt võetakse maha, et vana silt uut seisundit ei valetaks. Mahutavus (*capacity*, inglise: mahutavus) ei ole NISTi miinimumis, kuigi auditeerijad seda küsivad; sihtkoht on ainult lisa C näidisvormil, mitte jaotise 4.6 miinimumis.

**Loogika-tuletus:** silt ei tõuse Faktiks nelja teisese kooskõla pealt. Atlase reegel on algallikas; kooskõla tõstab usaldust, mitte auastet. Jääk on üks PDF-i avamine, mitte uus otsing.

## 3. Agendikoodi aken: kalender on nimetaja

**Fakt (Riigikogu enda teatest):** sügisistungjärk lõppes 44 korralise istungiga, vastu võeti 54 seadust ja 17 otsust; korralised istungid jätkuvad 11. jaanuaril 2027, 15. Riigikogu viimane korraline istung on 25. veebruaril 2027 ja valimised 7. märtsil 2027, pärast valimispäeva korralisi istungeid ei ole.

**Loogika-tuletus:** agendikoodi eelnõul (1092 SE, I lugemine 16.12.2026, muudatusettepanekute tähtaeg 04.01.2027 kell 16:00 varasemate failide järgi) on aken 11. jaanuarist 25. veebruarini 2027 — umbes kuus nädalat korralisi istungeid, mille sisse peavad mahtuma II ja III lugemine. Kui aken möödub, ei sure eelnõu otsusega, vaid kalendriga: see on vaikimise liik, kus keegi ei ütle ei, aga aeg ütleb. Atlase küsimus muutub: mitte ainult kas agendikood on hea definitsioon, vaid kas definitsioon jõuab seadusesse enne koosseisu lõppu.

**Tõenäoline (kriitika teisese kokkuvõtte kaudu):** 07.12.2026 avaldatud võrdlus eelnõu teksti ja kaasautori arvamusloo vahel väidab, et kood ei tõenda volitust ega reguleeri selle ulatust, ei ole isikusamasuse tuvastamise ega autentimise vahend ja omistamine on seaduses; Cybernetica soovitas eelnõu sellisel kujul mitte kooskõlastada. Algtekst lugemata, seega kriitika jääb Tõenäoliseks ja algteksti lugemine jääb järjekorra esimeseks punktiks.

## Atlas mõõdab ennast

**Fakt:** `kaardid.json` v164: 2 uut kaarti algallikaga (Lumeni Anubise värav, Riigikogu kalenderaken), NISTi ja Lumeni kaardid parandatud, kokku 326 kaarti, värav 275/326, sõnavara rikkumisi 0/3 957. Portaal uuesti ehitatud; vanad koopiad `kaardid_old_2026-12-19-2205.json` ja `portaal-prototuup_old_2026-12-19-2205.html` alles.

## Kuumad leiud sellest käigust

1. **Fakt:** Lumeni algleht on Anubise botivärava taga — eemaldamise arhiivi ukse ees seisab masin, mis eristab inimest AI-st töö tõestusega. Miks oluline: agendikoodi eristus töötab juba tehnilise väravana ilma seaduseta; seadus ja värav on sama küsimuse kaks ametit.
2. **Fakt:** Riigikogu viimane korraline istung on 25.02.2027 ja valimised 07.03.2027. Miks oluline: agendikoodi aken on umbes kuus nädalat jaanuaris–veebruaris; definitsioon võib surra kalendriga, mitte hääletusega.
3. **Tõenäoline:** NISTi jaotise 4.6 miinimum on 17 kirjet ja fail 198 jäi kahest väljast ilma; vana konfidentsiaalsuse märgistused eemaldatakse pärast õnnestunud kinnitamist. Miks oluline: silt uksel on osa jäädest ja selle mahavõtmine on omaette koristamine.
4. **Fakt:** Lumeni avalikud teated ei näita alates 2019. aastast täpseid URL-e, ainult arvu domeenide kaupa. Miks oluline: arhiiv võtab ise nime maha, et mitte saada eemaldatud sisu uueks ukseks — ASRSi kuju teises majas.

## Järgmine järjekord (uuendatud 2026-12-19 22:05 EET, Muse)

1. **Agendikoodi algtekst ja stenogramm** — paragrahv ise, omistamise sõnastus, paranduse tee ja koristaja küsimus; tähtaeg 04.01.2027 kell 16:00, aken 11.01.–25.02.2027.
2. **TI-Hüppe suure uuringu tulemused** — umbes 9 000 õpilast, oodatud 2026. aasta lõpus; suur arv ikka puudu.
3. **Süntees 53** — viimase märge kolm otsustajat kaartidele väljana, uks-ja-tuba neljas asend, värav masinlugeja vastu.
4. **Kontrollkäik 60** — NISTi PDF algtekst jaotise 4.6 jaoks, Lumeni omaniku lahknevus, sõnavara loendus.

## Allikad (kontrollitud 2026-12-19 browser.search ja browser.open abil)

- Lumen, algleht Anubise botiväravaga: https://lumendatabase.org
- Bellingcati tööriistakast, Lumeni arvud ja katvus, kontrollitud 29.10.2026: https://bellingcat.gitbook.io/toolkit/~gitbook/pdf?page=wnmfFcIM46kzExbc6ram&only=yes&limit=100
- Lumeni ülevaade 01.12.2026, 75 miljonit teadet ja URL-ide peitmine alates 2019. aastast: https://removeyourmedia.com/2026/12/01/lumen-database-exposure-what-your-dmca-notices-reveal/
- NIST CSRC, SP 800-88 Rev. 2 lõplik versioon: https://csrc.nist.gov/pubs/sp/800/88/r2/final
- NISTi jaotise 4.6 väljad teisese kokkuvõttena leheküljeviidetega: https://purplecop.com/blog/nist-sp-800-88r2-certificate-of-sanitization-fields/
- NISTi jaotise 4.6 teine kokkuvõte koos märgistuste eemaldamisega: https://compliance.theartofservice.com/controls/nist-sp-800-88-rev-2/4-6
- Riigikogu, sügisistungjärgu lõpp ja 11.01.2027 jätkamine: https://www.riigikogu.ee/en/pressiteated/the-riigikogu-finished-its-autumn-session-4/
- Agendikoodi kriitika võrdlus eelnõu tekstiga, 07.12.2026: https://www.linkedin.com/posts/tonutammer_agendikood-ai-digiriik-activity-7535769340424478720-EizX
- TI-Hüppe uuringute leht, umbes 9 000 õpilast ja tulemused 2026. aasta lõpus: https://tihupe.ee/en/research-and-reviews/

*Uuendatud: 2026-12-19 22:05 EET käik, Muse. Fail lisandus, `kaardid.json` v164 ja portaal uuendatud vanade koopiatega, midagi ei kustutatud ega üle kirjutatud. Avaldamine on Marguse otsus; prototüüp ei ole üles pandud.*
