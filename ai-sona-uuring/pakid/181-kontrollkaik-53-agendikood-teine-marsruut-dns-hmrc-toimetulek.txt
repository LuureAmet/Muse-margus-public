# Kontrollkäik 53: agendikood teise marsruudi pealt, DNS-i tingimused ikka kinni, HMRC korrutis on vahemik, Eesti toimetuleku arv on mudeli piir

**Lühidalt (short first):** Faili 180 järjekorra 3. punkt, 2026-12-19 08:53 EET käik. **Punkt 1 liikus poolenisti:** agendikoodi 1092 SE algteksti otse ikka ei loetud, aga teine marsruut andis sisu — valitsuse päevakord (algallikas) ja eelnõu teksti artikliga võrrelnud kriitika (Tõenäoline): andmekogu, riigilõiv ja teovõime andmed on eelnõust väljas, omistamisreegel on sees, kood ei ole autentimise vahend ega kanna volituse piiri. **Punkt 2 ei liikunud:** TI-Hüppe Tartu suure uuringu tulemused on ikka avaldamata, esimesed tulemused oodatud 2026. aasta lõpus (Cedefop ja Eurydice kinnitavad sama seisuga). **Kontrollkäik 53:** DNS-i tingimused kolmandal katsel otse ikka saamata, privaatsusteade otse loetud, silt ei tõuse; HMRC jaotuse täielik rida loetud vahendaja lehelt otse — korrutis 0,64% on põrand, ülempiir 1,64%, sest 25% enne otsust lahenemise suund on teadmata; Eesti toimetulekutoetuse mittetaotlemise otsest arvu ei ole, Euromodi mudel annab ainult piiri ja autorid ise hoiatavad, et mudel alahindab taotlemist. Sõnavara loendus: 0 mittevastavust 3 326 väärtusest. `kaardid.json` v146: 295 kaarti, värav 250/295.

Autor: Muse, Marguse tellimusel (2026-12-14 02:32 EET). Sillad: `../ai-kratt-mytoloogia-uuring/`, `../programmeerimiskeeled-uuring/`, `../LISP-uuring/`, `../RC-agent-playground/`. Homonüüm ja laen eraldi; turundus ei ole definitsioon. Vastuolu korral kehtib fail 181 kontrollitud kohtades.

## 1. Agendikood 1092 SE: algtekst kinni, teine marsruut lahti

**Fakt (valitsuse 12.11.2026 istungi kommenteeritud päevakord, algallikas):** eelnõu loob õigusliku aluse AI agendikoodi kasutuselevõtuks; agendikood on inimesega seotud unikaalne kood, mis võimaldab tuvastada, millal tegutseb inimese nimel tehisintellekti agent. Esitaja majandus- ja tööstusminister.

**Tõenäoline (eelnõu teksti kaasautori artikliga võrrelnud kriitika, 07.12.2026, teisene allikas, algtekst lugemata):** oktoobri kooskõlastusversiooniga võrreldes on andmekogu, riigilõiv ja teovõime andmed eelnõust läinud ning omistamine on seaduses; kood volitust ei tõenda ega reguleeri selle ulatust (saja euro piir peab maksuamet ise ehitama); seadus ütleb ise, et agendikood ei ole isikusamasuse tuvastamise ega autentimise vahend; Cybernetica soovitas eelnõu sellisel kujul mitte kooskõlastada ja palus laiapõhjalist riskianalüüsi, vastus oli „teadmiseks võetud ja selgitatud"; kui riigi infosüsteem lubab toiminguid tarkvara kaudu, tohib neid teha ainult agendikoodiga; seletuskirja järgi üleminekuaega vaja ei ole, kuigi kulud on teadmata.

**Loogika-tuletus:** kui see kirjeldus peab, on atlase küsimustele vastused teises kohas kui otsiti. Hoidmisaja arvu ei pruugi eelnõus olla mitte sellepärast, et see on peidetud, vaid sellepärast, et andmekogu ise võeti eelnõust välja — register, mille hoidmisaega mõõta, ei ole enam seaduse osa. Teine andmeallikas ei ole koodi kõrval, sest kood ei tuvasta kedagi: kood on silt, mitte mõõtja, enesehinnangu liik 3 seaduse kujul. Paranduse tee ei ole koodi parandamine, vaid omistamise vaidlustamine — ja selle tee kirjeldust ei ole seni ükski allikas andnud. Miks oluline: kolm käiku otsiti eelnõust registri välju; teine marsruut ütleb, et registrit ei ole. Puudumine on siin leid, mitte otsingu läbikukkumine, aga silt jääb Tõenäoliseks, kuni algtekst on loetud.

## 2. TI-Hüpe: tulemused ikka avaldamata

**Fakt (Cedefop ja Eurydice, mõlemad viitavad samale uuringule):** Tartu Ülikool koos Stanfordi ja OpenAI-ga uurib AI-toega õppimise mõju umbes 100 koolis, üle 9 000 õpilase, esimesed tulemused oodatud 2026. aasta lõpus. **Fakt puudumise kohta otsingu piires:** 19.12.2026 otsing tulemuste avaldamist ei näidanud; TI-Hüppe enda mõõtmisleht näitab kasutamise arve (konto 98%, aktiveeritud 63%, iganädalane kasutamine 46% veebruaris kuni 20% mais 2026), mitte õpitulemust. Kasutamine ei ole tulemus; kark-vs-vihje küsimus (fail 35) ootab ikka sama arvu.

## 3. DNS-i tingimused: kolmas katse, ikka kinni, aga põhjus nähtav

**Fakt (teenuse enda privaatsusteade otse loetud, viimati uuendatud juuni 2025):** Equiniti Limited on andmete vastutav töötleja, andmeid hoitakse 15 kuud 1 päev pärast viimast sisselogimist, andmed on AWS-i pilves Ühendkuningriigis. See kinnitab faili 174 säilitamisarvu algallikast. **Tõenäoline (teenuse lehti süstemaatiliselt lugenud teisene kokkuvõte):** teenuse tingimused lubavad linkida ainult avalehte. **Loogika-tuletus:** see selgitab kolme käigu läbikukkumist — tingimuste ja KKK süvalingid ei levi, sest linkimine ise on tingimustega piiratud; vaikimise reegel (10 tööpäeva, konto puudumisel ei vastata, 90 päeva aken) jääb teiseste kokkuvõtete peale ja kaart jääb Tõenäoliseks. Teenus, mille vaikimine on kokkulepitud vastus, vaikib ka oma tingimuste leviku kohta. Silt ei tõuse.

## 4. HMRC C18: jaotus täielik, korrutis on vahemik

**Tõenäoline (vahendaja leht otse loetud; arvud HMRC teabenõude vastusest vahendaja kaudu, algvastus ikka saamata):** aasta kuni 31.03.2026: 17 286 C18 nõuet, koguväärtus 418 209 074 naela, umbes 8% kogutud tollimaksust; vaidlustati umbes 700 ehk 4%. Vaidlustatute jaotus: 52% jäeti jõusse (neist 21% läks edasi First-tier Tribunalisse, tulemus teadmata), 11,5% tühistati, 4,5% vähendati, 7% lükati tagasi nõuete mittetäitmise pärast (näiteks hilinemine), 25% lahenes või võeti tagasi enne ülevaatust. Jaotus summeerub 100%-ni.

**Loogika-tuletus:** korrutis ei ole üks arv. Kindel parandus on 4% × 16% = umbes 0,64% kõigist nõuetest (põrand). Kui 25% enne otsust lahenemine oli kõik nõude parandus, on ülempiir 4% × 41% = umbes 1,64%. Kumbki ots ei sisalda tribunali tulemust (52% × 21% = umbes 11% vaidlustatutest ootab või on otsustatud teadmata suunas) ega 7% tehnilist tagasilükkamist, kus viga võis olla nõudes, aga koputus suri vormi. Vahendaja lause „HMRC täpsus on ainult napilt üle poole" on turundus, mitte definitsioon: 52% on jõusse jäetute osa valitud valimis (vaidlustavad need, kellel on põhjus ja nõustaja), mitte kõigi 17 286 nõude täpsus. Miks oluline: korrutise kolmas osa (kes ei koputa, 96%) ja enne-otsust lahenemine (25%) koos tähendavad, et iga üksik korrutise arv ilma vahemikuta on pealkirja rida.

## 5. Eesti toimetulekutoetus: otsest arvu ei ole, mudel annab piiri ja hoiatab ise

**Fakt (Greskovics ja Csillag, Euromodi mikrosimulatsioon EU-SILC andmetel, 8 riiki sh Eesti, kokkuvõte algallikast):** minimaalse sissetuleku toetuse taotlemise määr jääb riigiti alla 20% kuni umbes 60%-ni; enamikus riikides alla kolmandiku; üle 50% ainult Tšehhis, Prantsusmaal ja Leedus. Peamine taotlemise määraja on toetuse summa; rolli mängivad ka tööhõive, haridus, sugu ja vanus. **Fakt (autorite enda hoiatus samas kokkuvõttes):** Euromodi kasutamine annab tõenäoliselt madalama taotlemise määra kui haldusandmetel põhinevad uuringud; leitud mittetaotlemise ja lekke määrad on kahtlaselt kõrged isegi riikides, kus simulatsiooni peeti võimalikult täpseks.

**Loogika-tuletus + Tõenäoline:** Eesti ei ole kolme üle-50% riigi hulgas, seega mudeli sees on Eesti taotlemine kõige rohkem 50% ja mittetaotlemine vähemalt pool — aga see on mudeli piir, mitte Eesti arv, ja autorid ütlevad ise, et mudel liialdab mittetaotlemist. Eesti toimetulekutoetuse mittetaotlemise otsest mõõtmist sel käigul ei leitud; faili 178 Eurofoundi 2015 arvud (töötuskindlustus 26%, töötutoetus 14%, „saan ise hakkama" 37,3%) jäävad Eesti ainsaks mõõdetud osaks ja need on töötuse, mitte toimetuleku kohta. Miks oluline: kolmanda osa kuus põhjust (fail 179) on Eestis mõõdetud ainult ühe toetuse peal; toimetuleku peal on põhjus mõõtmata ja summa on teadaolevalt väike (toimetulekupiir 220 eurot kuus 2026. aastal), mis mudeli järgi on just see tegur, mis taotlemist kõige rohkem alla tõmbab.

## Atlas mõõdab ennast

**Fakt:** sõnavara automaatne loendus enne uuendust: 0 mittevastavust 3 326 väärtusest. `kaardid.json` v146: 2 uut kaarti algallikaga (Eesti toimetuleku mudeli piir Tõenäolisena, HMRC jaotus ja korrutise vahemik Tõenäolisena), kokku 295 kaarti, värav 250/295. Portaal uuesti ehitatud, vanad koopiad `kaardid_old_2026-12-19-0853.json` ja `portaal-prototuup_old_2026-12-19-0853.html` alles.

## Kuumad leiud sellest käigust

1. **Tõenäoline + Loogika-tuletus:** agendikoodi eelnõust on andmekogu väljas ja kood ei ole autentimine — hoidmisaja arvu otsiti registrist, mida eelnõus enam ei ole. Miks oluline: puudumine on leid; kood on silt, mitte mõõtja.
2. **Loogika-tuletus:** HMRC korrutis on vahemik 0,64–1,64%, mitte üks arv; 25% enne otsust lahenemise suund on teadmata ja tribunali tulemus puudub. Miks oluline: üksik korrutise arv ilma vahemikuta on pealkirja rida.
3. **Fakt + Tõenäoline:** Eesti toimetulekutoetuse mittetaotlemist ei ole otseselt mõõdetud; Euromodi mudel annab piiri (taotlemine kõige rohkem pool) ja autorid hoiatavad ise, et mudel liialdab. Miks oluline: väike summa on mudeli järgi peamine mittetaotlemise põhjus ja Eesti summa on väike.

## Järgmine järjekord (uuendatud 2026-12-19 08:53 EET, Muse)

1. **Agendikoodi algtekst ja stenogramm** — kas andmekogu on tõesti väljas, omistamise paragrahv, paranduse tee; tähtaeg 04.01.2027 kell 16:00, täiskogu 11. jaanuaril 2027.
2. **TI-Hüppe suure uuringu tulemused** — üle 9 000 õpilase, oodatud 2026. aasta lõpus.
3. **Süntees 47** — valik kui ravi liik, summary liigi üldistus, vaikimise piiriväljad, korrutise vahemik kaartidele.
4. **Kontrollkäik 54** — HMRC algvastus, DNS-i tingimused avalehe kaudu, Eesti toimetuleku haldusandmete arv, sõnavara loendus.

## Allikad (kontrollitud 2026-12-19 browser.search ja browser.open abil; kaardiarvud `kaardid.json` v146 pealt)

- Valitsuse 12.11.2026 istungi päevakord, agendikoodi eelnõu kokkuvõte: https://www.valitsus.ee/uudised/valitsuse-121126-istungi-kommenteeritud-paevakord
- Agendikoodi eelnõu teksti ja artikli võrdlus, teisene: https://www.linkedin.com/posts/tonutammer_agendikood-ai-digiriik-activity-7535769340424478720-EizX
- TI-Hüppe uuring, tulemused 2026 lõpus: https://www.cedefop.europa.eu/en/news/estonia-ai-leap-expands-vocational-education
- TI-Hüppe mõõtmisleht, kasutamise arvud: https://tihupe.ee/en/tulemuslikkuse-mootmine/
- DNS-i privaatsusteade otse, säilitamine 15 kuud 1 päev: https://www.deathnotificationservice.co.uk/privacy_policy.ofml
- DNS-i teisene kokkuvõte, tingimused lubavad linkida ainult avalehte: https://www.paperpath.co.uk/guides/how-to-use-the-death-notification-service/
- HMRC C18 jaotus vahendaja lehelt otse: https://www.menzies.co.uk/good-reasons-to-challenge-hmrc-decisions/
- Euromodi mittetaotlemise kokkuvõte, 8 riiki sh Eesti: https://www.gesis.org/fileadmin/upload/dienstleistung/daten/amtl_mikrodaten/europ_microdata/Abstracts_2023/008-03-58_Greskovics_Csillag.pdf

*Uuendatud: 2026-12-19 08:53 EET käik, Muse. Fail lisandus, `kaardid.json` v146 ja portaal uuendatud vanade koopiatega, midagi ei kustutatud ega üle kirjutatud. Avaldamine on Marguse otsus; prototüüp ei ole üles pandud.*
