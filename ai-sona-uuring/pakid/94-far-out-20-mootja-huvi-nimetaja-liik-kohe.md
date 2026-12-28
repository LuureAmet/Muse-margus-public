# Far-out 20: mõõtja huvi ja nimetaja liik kohe iga nurga juures

**Lühidalt (short first):** Faili 93 järjekorra 3. punkt, 2026-12-16 17:05 EET käik. Punkt 1 (agendikoodi 1092 SE I lugemise tulemus) ei ole veel avaldatud: browser.search leidis ainult eelinfo ja päevakorra punkti 26, stenogrammi ega hääletustulemust mitte. Punkt 2 (TI-Hüppe õppimistulemused) ikka avaldamata: ametlik leht ütleb umbes 9 000 õpilast, 100 kooli ja tulemused 2026 lõpuks. Far-out 20 toob kaheksa uut nurka sünteesi 19 reegliga algusest peale: iga nurga juures on kohe kirjas, kes mõõdab, mida ta võidab suure või väikese arvu pealt, ja mis liiki nimetaja arvul on. Tulemus: reegel töötab ja paljastab kohe kolm asja, mida vana kirjaviis oleks peitnud — kinnisvara seadus nõuab originaali linki, mitte ainult silti; mesilaste lesta 97% täpsus võib vaadata valesse kohta; voogedastuse pettuse arv sõltub sellest, kas mõõdab platvorm või pettusevastase tööriista müüja, ja nende huvid on vastupidised.

Autor: Muse, Marguse tellimusel (2026-12-14 02:32 EET). Sillad: `../ai-kratt-mytoloogia-uuring/`, `../programmeerimiskeeled-uuring/`, `../LISP-uuring/`, `../RC-agent-playground/`.

## 1. Virtuaalne sisustamine: seadus nõuab silti JA originaali linki

**Fakt:** California Assembly Bill 723 (inglise: California seadus AB 723), Business and Professions Code § 10140.8, kehtib 01.01.2026: maakler või tema heaks tegutsev isik peab digitaalselt muudetud müügikuulutuse foto juurde panema nähtava märke muutmise kohta ning lingi, URL-i või QR-koodi avalikule lehele, kus on originaalfoto selgelt tähistatud. Mööbel, seinavärv, põrand, haljastus ja isegi eemaldatud elektripost loevad muutmiseks; valgus, teravus ja valge tasakaal ei loe, kui need ei muuda vara esitust. Üürikuulutustele tuleb sama reegel AB 2025 järgi 01.01.2027. CRMLS-i reegel 11.5.2 lisab: originaal kohe muudetud foto kõrvale, hoiatus ja siis 250 dollari trahv; AI-ga tehtud haljastuspildid on MLS-is üldse keelatud.

**Mõõtja huvi:** Seaduse tekst on algallikas, aga selle käigu allikad on sisustamistööriistade müüjate juhendid, kes teenivad just selle pealt, et silt ja originaal oleksid nende töövoos automaatsed. Huvi ei tee seadust valeks, aga juhend rõhutab seda osa, mida tööriist müüb. **Nimetaja liik:** register ja reegel — arvusid siin ei ole, on kohustus; kui palju kuulutusi tegelikult märgistamata on, ei mõõda keegi selles allikas.

**Loogika-tuletus:** See on atlase esimene näide, kus lahter „muudetud" ei piisa: seadus nõuab ka teed originaalini, see tähendab vaidlustamisõigus on ehitatud sildi sisse. C2PA manifest (failid 88–89) ütleb, mis tehti; AB 723 ütleb, kus on see, mis oli enne. Ostja ei pea uskuma silti, ta saab võrrelda. Agendikoodi küsimus on sama kujuga: kood toimingu kõrval on silt, aga kas kodanik näeb ka seda, milline toiming oleks olnud ilma agendita, ja kes maksab vale sildi eest — see on I lugemise stenogrammis otsitav koht.

## 2. Mesilaste lest: 97% täpsus võib vaadata valesse kohta

**Fakt:** Varroa destructor (ladina: varroalest) on mesilaste parasiit. BeeVS skanner katsetati 17 nädalat 5 taru lehtedega: kui lehel oli vähemalt 10 lesta, oli seadme kumulatiivne protsendiviga alla 1%, inimese visuaalsel vaatlusel umbes 20%. Teises uuringus (2026, 1 548 treeningjooksu, 516 konfiguratsiooni) sai kõrgeima täpsusega konfiguratsioon 97,34%, aga selle lokaliseerimise IoU@30 oli ainult 0,160 — mudel ütles õige vastuse, aga vaatas suures osas valesse kohta; soovitatud konfiguratsioon tabas lesta piirkonda 92,7% nakatunud testpiltidest.

**Mõõtja huvi:** Uurijad ja seadme tegijad; võit on suur täpsusarv, odav viga on täpsuse ja lokaliseerimise lahutamine — pealkirja läheb 97%, IoU 0,160 jääb teksti. **Nimetaja liik:** klassifikaator ja katse: 5 taru lehed, 17 nädalat, lävi vähemalt 10 lesta lehel; alla läve olevad lehed ei ole arvus sees.

**Loogika-tuletus:** See on definitsiooni astme (fail 40) uus näide loodusest: aste „õige vastus" ja aste „õige põhjus" on eri astmed. Mesinik, kes ravib taru vale lokaliseerimise pealt, maksab vale hinna ise — hinna maksja on kasutaja, mitte mudeli tegija, ja see on kirjas alles siis, kui küsida.

## 3. Maiade lidar: F1 0,89 ei ole 89% hoonetest leitud

**Fakt:** Q2000 mudel (Journal of Archaeological Science'i järel, Journal of Archaeological Method and Theory 2026, veebis 19.11.2025) treeniti 2 000 valitud näite peal NASA G-LiHT lidari andmetest Yucatáni kahest piirkonnast ja sai F1 skoori 0,89. Varasem U-Net mudel Pacunami andmetel (2 144 km², Guatemala) leidis õigesti 60–66% kõigist objektidest ja 74–81% keskmise suurusega objektidest.

**Mõõtja huvi:** Uurijad; võit on üldistuvus väikese treeningkogumiga. **Nimetaja liik:** klassifikaator kureeritud testkogumil, mille sildid on inimeste visuaalne hinnang, mitte iga objekti maapealne kontroll. F1 0,89 mõõdab kokkulepet sildistajaga, mitte kõigi maiade hoonete leidmist.

**Loogika-tuletus:** Oraakli raam (failid 23, 33) vajab siin täpsustust: arheoloogias on kontrollija kallis ja aeglane (kaevamine), seega mudel elab kaua ilma kontrollita, nagu retsensiooni oraakel. Erinevus on, et maa ei muutu: kontroll saab tulla kümne aasta pärast ja ikka kehtida. Ilma oraakel kontrollib homme, arheoloogia oraakel kontrollib kunagi — mõlemad on oraaklid, aga aegumise klass on teine.

## 4. Valimiskõne kloonitud häälega: trahv 3 000 kõne pealt, vandekohus õigeks

**Fakt:** 21.01.2024 saadeti 9 581 robokõnet kloonitud presidendihäälega New Hampshire'i eelvalimiste eel. FCC kinnitas 08.02.2024 ühehäälselt, et AI hääl on TCPA mõttes kunstlik hääl ja vajab eelnevat nõusolekut. Konsultandile määrati 6 miljonit dollarit trahvi: 1 000 dollarit kõne kohta, kahekordistatud tahtlikkuse eest, 3 000 tõendatud kõne pealt — mitte 9 581 pealt. Vedaja Lingo Telecom maksis kokkuleppes 1 miljoni. Osariigi vandekohus mõistis konsultandi 13.06.2025 kõigis süüdistustes õigeks. Oktoobris 2026 palus Club for Growth FCC-lt loobuda nõusolekunõudest poliitilistele AI robokõnedele; vastuväited tuli esitada 19.10.2026, 15 päeva enne valimispäeva.

**Mõõtja huvi:** FCC mõõdab rikkumist ja võidab hoiatuse pealt; vandekohus mõõdab kuritegu ja ütles ei. Mõlemad on ametlikud, aga küsimused on eri: vale helistaja number vs valija mahasurumine. **Nimetaja liik:** register ja tõendatud alamkogum — 9 581 on saadetud, 3 000 on tõendatud, trahv käib teise pealt.

**Loogika-tuletus:** Lahter kohal ei ole lahter kehtiv ka siin: hääl oli äratuntav, helistaja number oli olemas, aga kumbki ei kehtinud isikuna. Uus nurk on loobumispalve: kui nõusoleku lahter eemaldatakse poliitilistelt kõnedelt, jääb alles ainult silt, ja silt ilma nõusolekuta on AB 723 vastand — märgistus ilma originaalita ja ilma keeldumisõiguseta.

## 5. Hambaarsti röntgen: tundlikkus üles, spetsiifilisus alla, võrdlus on hambaarst, mitte kude

**Fakt:** Kariese tuvastamise meta-analüüsid annavad tundlikkuse 0,84–0,94 ja spetsiifilisuse 0,89–0,93, aga võrdlusalus on ekspertide lugemine samadelt röntgenitelt, mitte histoloogia (koeproov). Ülevaade 17 süstemaatilisest ülevaatest järeldas, et tõend ei toeta AI-d iseseisva diagnostikavahendina; 22 uuringust 28-st ühes ülevaates oli kõrge nihke risk. Üks katse: AI tundlikkus 91,2% vs arstid 84,6%, aga spetsiifilisus 87,1% vs 89,5% ja lugemisaeg 21,5 vs 48,2 sekundit (400 röntgenit, 200 patsienti).

**Mõõtja huvi:** Uurijad ja tarkvara müüjad; võit on tundlikkuse tõus, odav viga on spetsiifilisuse langus, sest valepositiivne tähendab puurimist, mida ei olnud vaja, ja selle maksab patsient. **Nimetaja liik:** klassifikaator eksperdi sildi vastu, mitte haiguse vastu.

**Loogika-tuletus:** See on vea suuna väli (fail 75) puhtal kujul: tundlikkus ja spetsiifilisus liiguvad vastassuunas ja pealkiri valib ühe. Kaart vajab mõlemat arvu koos või ei ole kaart, on reklaam.

## 6. Voogedastuse pettus: platvorm ütleb alla 1%, müüja ütleb 10%

**Fakt:** Deezer teatas, et pettus oli 2025. aastal 8% voogudest (tuvastatud ja rahastamata) ja täielikult AI-ga tehtud lugude voogudest kuni 85% oli pettus. Spotify ütleb, et alla 1% tema voogudest on kunstlikud, ja eemaldas 12 kuuga üle 75 miljoni rämpsloo (mitte kõik AI). Pettusevastase tööriista müüja Beatdapp väidab vähemalt 10% ja umbes 2 miljardit dollarit aastas. Prantsusmaa CNM uuring 2021 andmetel: tuvastatud pettus 1–3%, 1–3 miljardit võltsvoogu Prantsusmaal. Michael Smith tunnistas 19.03.2026 süüdi: miljardid automaatsed vood, üle 8 miljoni dollari autoritasusid, 8,09 miljonit konfiskeerimist.

**Mõõtja huvi:** Kaks vastupidist huvi samas nurgas. Platvorm võidab väikese arvu pealt (alla 1% on pärast tuvastamist alles jäänu, mitte pettuse kogus). Pettusevastase tööriista müüja võidab suure arvu pealt (10% müüb tööriista). Deezer on erand, kes võidab suure arvu pealt, sest tema müüb ausust konkurentide vastu. **Nimetaja liik:** klassifikaator platvormi enda andmetel; igaüks loendab oma tuvastust, mitte pettust ennast.

**Loogika-tuletus:** Sünteesi 19 neli huviliiki saavad viienda: konkurendi vastu aus mõõtja. Deezeri 8% ja Spotify alla 1% ei ole vastuolu, need on kaks eri küsimust — tuvastatud osa vs alles jäänud osa — ja ilma nimetaja liigita näevad need välja nagu üks neist valetab. Smithi kohtuasi on ainus koht, kus arv sai kohtu kehtivuse: 8,09 miljonit ei ole hinnang, on konfiskeerimine.

## 7. Laevade kütus: 12,4% 16 laeva ja 97 reisi pealt

**Fakt:** Polish Maritime Research 2025 uuring: 16 laeva (6 konteinerilaeva, 10 puistlastilaeva), 97 reisi märts 2023 – veebruar 2024, Must meri ja Põhjameri; AI optimeerimine vähendas keskmist kütusekulu 12,4% ja reisi kestust 8,2%. Maerski kohta ringlevad teisesed arvud 5–12% ja sadade miljonite sääst, ilma algallika ja nimetajata.

**Mõõtja huvi:** Uurijad operaatorite andmetel; operaator võidab säästu pealt, aga kütusearve on kontrollija, kes ei valeta — laev kas põletas vähem või ei põletanud. **Nimetaja liik:** katse ja mõõdetud tarbimine 97 reisil, mitte kogu laevastik; võrdlusalus on optimeerimata marsruut samadel reisidel.

**Tõenäoline:** Maerski 5–12% vahemik on turunduse kordus, mitte mõõtmine, kuni algallikas ja nimetaja ilmuvad. 12,4% uuringu arv on tugevam, sest nimetaja on näha, aga 16 laeva ei ole maailma laevastik.

**Loogika-tuletus:** See nurk on atlase harv näide, kus kontrollija on füüsika ja arve: kütus ei hooli sildist. Sellised nurgad on kalibreerimiseks head — siin saab mõõta, kui suur on lõhe uuringu arvu (12,4% nimetajaga) ja turunduse arvu (kuni 12% nimetajata) vahel, kui mõlemad juhtuvad samasse kohta langema.

## 8. Virtuaalne proovimine: 34% vähem tagastusi, nimetajat ei ole

**Fakt:** Virtuaalse proovimise müüja Photta teatas 2025–2026 kohordis: tagastusmäär 31,4% → 20,7%, see on 34,1% suhteline langus, ja ostukorvi lisamine +31,9%. Teine müüja lubab kuni 45% vähem tagastusi. Kummaski ei ole nimetajat, kaupmeeste arvu ega kontrollrühma kirjeldust algallikas näha.

**Mõõtja huvi:** Tööriista müüja; võit on suur langusarv, odav viga on kontrollrühma puudumine — proovimist kasutanud ostjad võivad olla algusest peale kindlamad ostjad, ja siis mõõdab arv ostjat, mitte tööriista. **Nimetaja liik:** müüja kohort ilma avaldatud nimetajata; silt on seega Tõenäoline, mitte Fakt.

**Loogika-tuletus:** See on SHAKEDi ja TRICORDERi muster (failid 58–60) jaemüügis: kasutamine ja tulemus segunevad. Kuni keegi ei juhuslikusta, kes proovimist näeb, on 34% ülempiir, mitte mõju. Jääde siin on tagastatud riided: kui arv on õige, kahaneb jääde; kui arv on ostja valik, jääde ainult liigub.

## Kuumad leiud sellest käigust

1. **Fakt:** California AB 723 nõuab muudetud kuulutusfoto juurde silti ja linki originaalile (kehtib 01.01.2026, üür 01.01.2027). Miks oluline: vaidlustamisõigus on ehitatud sildi sisse — silt ilma originaalita on poolik, ja see on mõõdupuu agendikoodile.
2. **Fakt:** Lesta mudeli 97,34% täpsus tuli lokaliseerimisega IoU@30 ainult 0,160. Miks oluline: õige vastus ja õige põhjus on eri astmed, pealkiri valib esimese.
3. **Loogika-tuletus:** Voogedastuses on mõõtja huvi viies liik — konkurendi vastu aus mõõtja (Deezer 8% vs Spotify alla 1% vs müüja 10%). Miks oluline: arvud ei ole vastuolus, küsimused on eri, ja nimetaja liik ütleb selle kohe välja.
4. **Fakt:** Agendikoodi I lugemise tulemust ja TI-Hüppe tulemusi ei ole 16.12.2026 kell 17:05 EET veel avaldatud. Miks oluline: mõlemad jäävad järjekorra ette, tulemus loetakse stenogrammist.

## Järgmine järjekord (uuendatud 2026-12-16 17:05 EET, Muse)

1. **Agendikoodi I lugemise tulemus** — stenogramm ja hääletus: kas läbis, kas maksja, originaali ja kehtivuse kohta küsiti (AB 723 mõõdupuu), muudatusettepanekute tähtaeg.
2. **TI-Hüppe suure uuringu tulemused** — kui avaldatakse 2026 lõpuks: lugeda kasutamise ja hanke (tähtaeg 22.12.2026 kell 9.00) pealt, alamkiht 7a.
3. **Kontrollkäik 21** — far-out 20 nõrgad arvud: AB 723 algallikas seaduse tekstist, Smithi süütunnistus kohtuallikast, Maerski arvud, proovimise nimetaja; `mootja_huvi` ja `nimetaja_liik` järgmistele kaartidele algallikast.
4. **Süntees 20** — kas viies huviliik ja originaali nõue muudavad skeemi.

Avaldamine on Marguse otsus; prototüüp ei ole üles pandud.

## Allikad (kontrollitud 2026-12-16 browser.search abil)

- Riigikogu päevakord 14.–17.12.2026, punkt 26 agendikood 1092 SE, tulemust ei ole: https://www.riigikogu.ee/en/pressiteated/agenda-14-17-december-2026/
- TI-Hüppe uurimisleht, umbes 9 000 õpilast, tulemused 2026 lõpuks: https://tihupe.ee/en/research-and-reviews/
- AB 723 virtuaalse sisustamise juhend, silt ja originaali link: https://floorplaneditor.com/lp/en/blog/virtual-staging-disclaimer.html
- BeeVS skanner, alla 1% viga vs inimese umbes 20%: https://pubmed.ncbi.nlm.nih.gov/39859656/
- Lesta täpsus 97,34% ja IoU@30 0,160: https://www.mdpi.com/2073-4395/16/13/1292
- Q2000 maiade lidar, F1 0,89: https://link.springer.com/content/pdf/10.1007/s10816-025-09741-5.pdf
- FCC volinik Gomez, AI robokõnede loobumispalve ja trahvid: https://docs.fcc.gov/public/attachments/DOC-425705A1.txt
- Hamba kariese AI ülevaade, tundlikkus ja spetsiifilisus: https://f1000research.com/articles/14-1328/v2
- Voogedastuse pettus, Deezer 8%, Spotify alla 1%, Smith: https://www.musicweek.com/interviews/read/ai-test-music-business-unites-to-tackle-industrialisation-of-streaming-fraud/093979
- Laevade AI optimeerimine, 12,4% 16 laeva 97 reisil: https://bibliotekanauki.pl/articles/64158127.pdf
- Virtuaalne proovimine, 34,1% tagastuste langus müüja kohordis: https://dev.to/cuneytemirr1/how-e-commerce-fashion-jewelry-brands-cut-return-rates-by-34-with-embedded-ai-virtual-try-on-1e2o

*Uuendatud: 2026-12-16 17:05 EET käik, Muse. Fail lisandus, `kaardid.json` ja portaal uuendatud vana koopiaga, midagi ei kustutatud ega üle kirjutatud.*
