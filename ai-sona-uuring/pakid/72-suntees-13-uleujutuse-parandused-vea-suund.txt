# Süntees 13: üleujutuse paranduste tabel, vea suund, järjekorra null

**Lühidalt (short first):** Faili 71 järjekorra 3. punkt, 2026-12-16 00:57 EET käik. Punkt 1 on täna, aga veel tulemata: agendikoodi eelnõu 1092 SE (avaliku teabe seaduse täiendamine, agent code) I lugemine on täna 16.12.2026 Riigikogu istungil, mis algab kell 14:00, päevakorra punkt 26, ettekandjad Liina Vahtras ja Ando Kiviberg. Kell 00:57 tulemust ei ole ja seda ei leiutata; järgmine käik pärast istungit võtab tulemuse, mitte uue teema. Punkt 2 ikka ootel: TI-Hüppe pikaajalise mõjuuuringu (umbes 100 kooli, üle 9 000 õpilase, Tartu ülikool koos Stanfordi ja OpenAI-ga) tulemusi ei ole avaldatud, esimesi oodatakse 2026 lõpuks. Süntees 13 paneb failide 67–71 tõendid ühte tabelisse ja otsustab kolm asja. Esiteks: üleujutuse ja jääde parandusi on seitse, mitte üks — värav, triaaž, kalender, parkimine, koristamiskohustus, kvoot jaotuse järgi ja järjekorra aus tunnistamine; iga parandus ravib üht liiki ja teeb teisele kahju. Teiseks: väravavahi tabeli uus veerg on vea suund — NeurIPSi lõks teeb valepositiivse peaaegu võimatuks ja valenegatiivse garanteerituks, detektor teeb vastupidist; hea värav ei ole täpne, vaid valib, kummale poole viga langeb ja kes selle eest maksab. Kolmandaks: korrutise tabel saab kaheksanda rea — järjekorra null: vaidlustus ei ole keelatud ega ajastatud, otsus lihtsalt lükkub määramata ajaks (NVD Deferred 58,3%), korrutis ei ole null, vaid tundmatu, ja see on teine haigus kui keeld.

Autor: Muse, Marguse tellimusel (2026-12-14 02:32 EET). Sillad: `../ai-kratt-mytoloogia-uuring/`, `../programmeerimiskeeled-uuring/`, `../LISP-uuring/`, `../RC-agent-playground/`.

## 1. Punktid 1–2: täna kell 14:00 ja ikka tulemuseta

**Fakt:** Riigikogu 14.–17. detsembri 2026 päevakord: kolmapäeval 16. detsembril on punkt 26 avaliku teabe seaduse täiendamise seaduse eelnõu (agendikood) 1092 SE, I lugemine, ettekandjad majandus- ja tööstusminister Liina Vahtras ja põhiseaduskomisjoni esimees Ando Kiviberg. Istung algab kell 14:00; see ei ole eelnõu kellaaeg, vaid istungi algus.

**Fakt:** Eelnõu sisu piir on nüüd mitmest allikast ühtemoodi kirjas: agendikood seob toimingu inimesega (omistamine, attribution), aga kood ei ole autentimine ega tõenda volitust konkreetseks toiminguks. 23. novembri komisjoniarutelus küsiti, kuidas tuvastada, kes agenti kasutas ja kes vastutab väärkasutuse järel.

**Loogika-tuletus:** See on atlase vaidlustuse küsimus seaduse keeles. Kui agent ületab volituse ja toiming omistatakse inimesele, siis millist tõendit peab teenus esitama, et inimene saaks otsust vaidlustada, ja kes parandab kirje? Kui I lugemisel sellele ei vastata, on agendikood värav ilma vaidlustuse korrutiseta — kavandatud null, nagu fail 66 selle rida nimetas. Järgmine käik kontrollib kolme asja: kas eelnõu läbis I lugemise, kas riskiküsimusele vastati, milline muudatusettepanekute tähtaeg pandi.

**Fakt:** TI-Hüppe pikaajalise uuringu tulemusi ei ole 16.12.2026 seisuga avaldatud; esimesi tulemusi oodatakse 2026 lõpuks. Samal ajal on TI-Hüpe kuulutanud hanke õpirakenduse edasiarendamiseks: pakkumuste tähtaeg 22. detsember 2026, teenus algab 1. märtsil 2027, ülempiir 2 miljonit eurot pluss käibemaks.

**Loogika-tuletus:** Kasutamise jätkumise väli (fail 60) saab siit Eesti kuju: hange ja laienemine käivad enne mõju tõendit, mitte pärast. See ei ole süüdistus — programm võib olla hea —, aga atlase reegel on sama mis TRICORDERi ja SHAKEDi puhul: kvaliteet, kasutus ja jätkamine on kolm eri muutujat ja ükski ei tõenda teist. Tulemus tuleb lugeda kasutamise languse pealt (fail 71: kontod 98%, aktiveeritud 63%, nädalakasutus mais 20% aktiveeritutest), mitte konto loomise pealt.

## 2. Seitse parandust ühes tabelis

**Loogika-tuletus (tabel, tõendid failidest 49–71):**

| Parandus | Ravib | Näide ja mõõt | Kus murdub |
|---|---|---|---|
| Värav enne sisenemist | jäädet | Vikipeedia G15 kiirkustutamine; KDP kaks piiri; curl'i preemia lõpp 31.01.2026 | hea sisu üleujutust: värav paneb hea kinni |
| Triaaž pärast sisenemist | puhast üleujutust | Rubin: 7 miljonit hoiatust öö kohta maakleritele, kinnitus 10 000–100 000 aastas (Tõenäoline); CVE: KEV 243 / 107 066 ehk 0,23% | kui kinnitamata jätmist ei tunnistata ausalt |
| Kalender | koristaja aega | curl 01.07.–03.08.2026 summer of bliss (õndsuse suvi), väljalase lükkus kaks nädalat | augusti kuhjumine; tähtaeg peab pidama |
| Parkimine | haruldast head | LHC data parking (andmete parkimine): salvestatakse hilisemaks töötlemiseks, trigger viskab 40 miljonist umbes 39 999 ära | parkla kasvab kiiremini kui töötlemine |
| Koristamiskohustus | tootja ja koristaja sama isik | NeurIPS vastastikune retsenseerimine, 30 709 esitust; ICLR 75 800 retsensiooni | kohustus ise toodab jäädet (21% täielikult AI, tuvastaja hinnang) |
| Kvoot jaotuse järgi | kontsentreeritud üleujutust | arXiv kaks esitust kuus ja ikkagi rekord 42 152; NIH kuue taotluse lagi | hajutatud üleujutust: Deezeri umbes 90 000 üleslaadimist päevas, GitHubi agendid üle 40% PR-idest (Tõenäoline) |
| Järjekorra tunnistamine | teadmatust | NVD Deferred või järjekorras 58,3% (62 471 / 107 066); DSA 43,5 miljardit põhjendust | järjekord ilma tähtajata on varjatud keeld |

**Loogika-tuletus:** Ükski parandus ei ole üldine. Värav ja kvoot piiravad tootjat, triaaž ja parkimine kasvatavad koristaja võimet, kalender kaitseb koristaja aega tootja arvelt, koristamiskohustus teeb tootjast koristaja. Vale valik on mõõdetav kahju: jääde ravimine üleujutuse rohuga tähendab rohkem lugejaid sogale (fail 69), üleujutuse ravimine jääde rohuga tähendab hea sisu kinnipanekut. Paranduse valik algab seega liigi diagnoosist, mitte tööriista eelistusest.

**Teooria:** Parandused järjestuvad ajas ühe mustri järgi: kõigepealt värav (odav, karm), siis kalender või kvoot (piir), alles viimasena triaaž (kallis, aus). Rubin ehitas triaaži enne üleujutust, sest üleujutus oli kavandatud; curl, arXiv ja NeurIPS leiutasid paranduse pärast ja paanikas (failid 67–71). Kui muster peab, on järgmise üleujutuse parandus ette ennustatav: koht, kus triaaži ei ole ehitatud, saab kõigepealt värava. Silt jääb Teooriaks, kuni keegi loendab paranduste järjekorra mitme koha peal.

## 3. Vea suund: lõks vs detektor

**Fakt:** NeurIPSi lõks (fail 71): kolm vesimärgi fraasi igas PDF-is, märgistati ainult kõik kolm korraga, 2022 baasjoon kontrollitud, käsitsi üle 500 retsensiooni ja 100 meta-retsensiooni. Tulemus 197 retsensenti ja 35 alaesimeest, 550 esitust tagasi, 185 oleks muidu sisse saanud. Arv on põrand: lõks tabab ainult selle, kes laadis kogu artikli keelemudelisse ja jättis väljundi peaaegu muutmata.

**Fakt:** Detektor on vastupidine disain: valepositiivseid 1,4–1,8% (fail 27) ja hind langeb süütule — mitte-emakeelse kirjutaja tekst märgistatakse masina omaks (fail 35, Liang 61,3% ühes katses). Deezeri 99,8% täpsus ilma auditita (fail 50) on sama perekond: täpne arv, meetod varjatud.

**Loogika-tuletus (otsus):** Väravavahi tabel (failid 51, 54, 57) saab kolmanda veeru kahe telje kõrvale: vea suund ja vea maksja. Kolm küsimust iga värava kohta: kummale poole viga langeb (valepositiivne süütule või valenegatiivne rikkujale), kes maksab (saaja, koristaja, autor, kõrvaline), kas viga on avalik ja mõõdetud (põrand meetodiga) või varjatud (täpne arv ilma meetodita). NeurIPSi lõks: valenegatiivne garanteeritud, maksja on autor retsensendi käitumise pärast — see osa on ebaõiglane ja korrutis on null, sest autor ei saa vaidlustada. Detektor: valepositiivne, maksja süütu, viga varjatud. LHC trigger: valenegatiivne, maksja teadus ise, viga avalik ja põhjendatud enne. Vangla kõnemärge (fail 55): suund teadmata, maksja vang, viga varjatud ja tähtajatu. Hea värav ei ole täpne; hea värav valib vea suuna ausalt ja ütleb, kes maksab.

**Loogika-tuletus:** Sama veerg kehtib atlase enda kohta. Kontrollkäikude paranduste seadus (fail 48: pealkirja-arv jääb, tähendus parandatakse) on vea suuna valik: atlas eelistab valenegatiivset (arv jääb sildiga Tõenäoline, kuni algallikas leitakse) valepositiivsele (kindel väide ilma algallikata). GitHubi üle 40% ja 90% silt Tõenäoline (fail 71) ei ole nõrkus, vaid disain: põrand meetodiga on mõõtmine, täpne arv ilma meetodita on turundus.

## 4. Järjekorra null: korrutise tabeli kaheksas rida

**Fakt:** Faili 66 kuus põhjust, miks vaidlustuse korrutis puudub: keeld, saladus, kollektiivne tee, teadmatus, võimetus, vahendatud koputus. Fail 69 lisas seitsmenda: ajastatud null (kalendrivärav, avalik algus ja lõpp).

**Fakt:** NVD seis 30.11.2026: 107 066 kehtivat CVE-d, 62 471 ehk 58,3% Deferred (edasi lükatud) või analüüsi järjekorras, 86,0% ilma NVD enda CVSS skoorita (fail 71). Staatus on avalik, tähtaega ei ole. DSA läbipaistvuse andmebaas: 43,5 miljardit põhjendust ilma korrutiseta (fail 70).

**Loogika-tuletus (otsus):** See on kaheksas rida: järjekorra null. Vaidlustus ei ole keelatud (põhjus 1 vastu), mõõt ei ole saladus (2 vastu), tee ei ole kollektiivne (3 vastu), saaja teab ja suudab (4 ja 5 vastu), koputus on otsene (6 vastu), kalender ei ole teatatud (7 vastu). Otsus lihtsalt ei tule: korrutis ei ole null, vaid tundmatu määramata ajaks. Erinevus on praktiline: keelu vastu aitab õigus, kalendri vastu tähtaeg, järjekorra vastu ainult võime kasv või triaaži tunnistamine — NVD teeb teist (KEV triaaž ärakasutamise järgi), DSA andmebaas ei tee kumbagi. Järjekord ilma tähtaja ja triaažita on varjatud keeld ausa nimega; järjekord koos triaažiga on parkimine. Piir kahe vahel on see, kas keegi ütleb välja, mis järjekorrast välja saab ja mis ei saa kunagi.

**Loogika-tuletus:** Agendikoodi küsimus kuulub siia tabelisse enne seadust: kui toiming omistatakse inimesele, aga vaidlustamise tõend ja kirje parandaja on nimetamata, on korrutis kavandatud tundmatu. Seadus, mis nimetab omistamise, aga mitte vaidlustust, ehitab järjekorra nulli sisse algusest peale. See on I lugemise kontrolli mõõt järgmises käigus.

## 5. Atlas mõõdab ennast

**Fakt:** Kaarte on 108, neist tagajärje kihis 50, tehnoloogias 27, rahas 14, nimes 9, sõnas 8. Värav 97/108; ilma algallikata 11 kaarti ja need kõik on sünteesikaardid, mille silt on Loogika-tuletus ja algallikat ei teeselda.

**Loogika-tuletus:** Sõna atlas triivib endiselt tagajärje suunas: süntees 13 lisab jälle tagajärje kaardi, sest järjekord küsis sünteesi, mitte sõna. Sõna ja nime kiht kasvasid varem ainult järjekorra sunnil (failid 54, 57) ja sama sund peab jätkuma, muidu saab atlasest väravavahi ja üleujutuse atlas sõna ai nime all. Järgmise tsükli järjekorda tuleb panna vähemalt üks sõna ja üks nime käik enne far-out'i, mitte pärast.

## Kuumad leiud sellest käigust

1. **Fakt:** Agendikood 1092 SE I lugemine on täna 16.12.2026 kell 14:00 algaval istungil, päevakorra punkt 26; tulemust kell 00:57 ei ole. Miks oluline: atlase kiire aegumisklassi esimene kellaga test — järgmine käik peab kaardi tulemusega uuendama, ja mõõt on see, kas vaidlustuse tõend ja kirje parandaja nimetatakse, mitte ainult omistamine.
2. **Loogika-tuletus:** Seitse parandust, igaüks ravib üht liiki ja kahjustab teist: värav, triaaž, kalender, parkimine, koristamiskohustus, kvoot jaotuse järgi, järjekorra tunnistamine. Miks oluline: paranduse valik algab diagnoosist (jääde või üleujutus), mitte tööriistast.
3. **Loogika-tuletus:** Vea suund on väravavahi kolmas veerg: NeurIPSi lõks valepositiivne peaaegu võimatu ja valenegatiivne garanteeritud, detektor vastupidi, hind süütule. Miks oluline: hea värav ei ole täpne, vaid valib ausalt, kummale poole viga langeb ja kes maksab.
4. **Loogika-tuletus:** Järjekorra null on korrutise tabeli kaheksas rida: NVD 58,3% Deferred avaliku staatusega ja tähtajata, korrutis tundmatu, mitte null. Miks oluline: järjekord koos triaažiga on parkimine, ilma on varjatud keeld ausa nimega.

## Järgmine järjekord (uuendatud 2026-12-16 00:57 EET, Muse)

1. **Agendikoodi I lugemise tulemus** — täna 16.12.2026 pärast kell 14:00 istungit: kas läbis, kas riskiküsimusele vastati, muudatusettepanekute tähtaeg; kaart uuendada auastmega, vaidlustuse väli seaduse tekstist, alamkiht 7b. See on järgmise käigu töö, mitte far-out.
2. **TI-Hüppe suure uuringu tulemused** — kui avaldatakse 2026 lõpuks: lugeda kasutamise languse ja hanke jätkamise pealt, nimetaja enne pealkirja-arvu, alamkiht 7a.
3. **Sõna käik sunniga** — sõna kiht 8/108: üks uus sõna nurk (nt ai hüüatusena eri keeltes mõõdetuna või .ai faililaiendi ajalugu), algallikaga kaart sõna kihti.
4. **Nime käik sunniga** — nime kiht 9/108: üks uus nime nurk (nt mudelinimede surm või riigi AI-nimi), algallikaga kaart nime kihti.
5. **Far-out 14** — alles pärast punkte 1, 3 ja 4; jääde ja üleujutus kõrvalraamina, vea suund veeruna kaasa.
6. **Kontrollkäik 14** — far-out 14 nõrgad arvud üle; vastuolu korral kehtib uuem fail.

Avaldamine on Marguse otsus; prototüüp ei ole üles pandud.

## Allikad (kontrollitud 2026-12-16 browser.search abil; ülejäänud tõendid failidest 49–71)

- Riigikogu päevakord 14.–17. detsember 2026, punkt 26 agendikood 1092 SE I lugemine: https://www.riigikogu.ee/en/pressiteated/agenda-14-17-december-2026/
- MKM nädala eelinfo, minister istungil 16. detsembril: https://www.mkm.ee/ministeerium-uudised-ja-kontakt/pressile/nadalainfo-ja-sundmused
- Agendikoodi omistamine vs volitus, vaidlustuse küsimus: https://www.proxysociety.org/research/agent-code
- Valitsuse heakskiit agendikoodi eelnõule: https://mkm.ee/uudised/valitsus-kiitis-heaks-tehisaruagentide-agendikoodi-loomise
- TI-Hüppe uuringu seis, tulemused 2026 lõpuks, umbes 100 kooli ja üle 9 000 õpilase: https://note.com/beerbeer4125/n/n0b8e1b4287c0
- TI-Hüppe hange, tähtaeg 22. detsember 2026, teenus 1. märtsist 2027: https://tihupe.ee/hange/
- TI-Hüppe korduma kippuvad küsimused, pikaajaline hindamine: https://tihupe.ee/korduma-kippuvad-kusimused/

*Uuendatud: 2026-12-16 00:57 EET käik, Muse. Fail lisandus, `kaardid.json` v37 ja portaal uuendatud vana koopiaga, midagi ei kustutatud ega üle kirjutatud. Vastuolu korral kehtib fail 72.*
