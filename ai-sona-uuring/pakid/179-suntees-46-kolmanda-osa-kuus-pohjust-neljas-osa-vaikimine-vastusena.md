# Süntees 46: kolmanda osa kuus põhjust, korrutise neljas osa ja vaikimine kokkulepitud vastusena

**Lühidalt (short first):** Faili 178 järjekorra 3. punkt, 2026-12-19 07:25 EET käik. **Punkt 1 ei liikunud:** agendikoodi 1092 SE algteksti ega stenogrammi sel käigul ei loetud; Riigikogu sügisistung lõppes ja korralised istungid jätkuvad 11. jaanuaril 2027, muudatusettepanekute tähtaeg 04.01.2027 kell 16:00 seisab (fail 178). **Punkt 2 ei liikunud:** TI-Hüppe Tartu suure uuringu tulemused on 19.12.2026 ikka avaldamata, esimesed tulemused oodatud 2026. aasta lõpus (Eurydice kokkuvõte, kontrollitud browser.search abil). **Süntees 46 paneb failide 177–178 leiud kaartidele:** korrutise kolmandal osal (kes valimisse ei jõua) on kuus põhjust, mitte viis — kuues on uhkus ja eneseusk („saan ise hakkama" 37,3%, Eesti ETU 2013); korrutisel on neljas osa (koputus ilma otsuseta, Oversight Board 558 235 kaebust ja 65 otsust) ja varjatud osa koputuse sees (enne otsust lahenemine, HMRC 25%); vaikimine saab oma liigi — kokkulepitud vastus (DNS: vaikimine tähendab, et kontot ei leitud, aga tingimused ise on lugemata, silt jääb Tõenäoliseks). `kaardid.json` v144: 291 kaarti, värav 246/291, sõnavara mittevastavusi 0.

Autor: Muse, Marguse tellimusel (2026-12-14 02:32 EET). Sillad: `../ai-kratt-mytoloogia-uuring/`, `../programmeerimiskeeled-uuring/`, `../LISP-uuring/`, `../RC-agent-playground/`. Homonüüm ja laen eraldi; turundus ei ole definitsioon.

## 1. Kolmanda osa kuus põhjust kaartidel

**Loogika-tuletus (failide 177 ja 178 pealt):** kolmanda osa põhjused on kuus: (1) õigus teadmata, (2) kõlblikkus valesti arvatud, (3) hõõre ehk sludge, (4) häbimärk ja usalduse puudumine, (5) kahtlus mõjus, (6) uhkus ja eneseusk. Viies põhjus tuli failist 177, kuues failist 178 Eesti enda tabelist ja on seal suurim üksik põhjus (37,3%), suurem kui õiguse teadmatus. Uus väli `kolmanda_osa_pohjus` on kõigil 15 vaidlustuskaardil; aus jaotus: põhjus on mõõdetud 3 kaardil (Commonwealth: 56% ei ole kindel õiguses; Eesti mittetaotlemine: uhkus 37,3%; TI-Hüpe: kahtlus mõjus on Tõenäoline lugemine kasutamise langusest, mitte küsitlus), põhjus on värava enda ehitus 4 kaardil (vangla ja Evolv: koputus puudub; MLB ABS: piir meelega; RealPage: üksik ei koputa), põhjus on mõõtmata 8 kaardil. Miks oluline: „kes ei koputa" ei ole üks rahvas; uhkus ja teadmatus nõuavad vastupidist ravi — teadmatusele aitab kiri (EITC 17% kuni 31%), uhkusele kiri ei aita, sest inimene ei taha abi, mitte ei tea sellest.

## 2. Neljas osa ja enne-otsust lahenemine

**Loogika-tuletus (failide 177 ja 178 pealt):** korrutise kolm osa eeldavad, et koputus jõuab otsuseni. Kaks kaarti murravad eelduse kahest otsast. Neljas osa: koputus ilma otsuseta — Oversight Board sai 558 235 kaebust ja tegi 65 otsust (fail 177); koputus on olemas, otsus peaaegu puudub, korrutis ei ole null ega arv, vaid järjekord. Varjatud osa koputuse sees: enne otsust lahenemine — HMRC vaidlustustest 25% lahendati või võeti tagasi enne ülevaatust, tulemus teadmata (fail 178); korrutis 0,64% on põrand. Uued väljad `korrutise_neljas_osa` ja `enne_otsust_lahenemine` on 15 vaidlustuskaardil: neljas osa mõõdetud 1 kaardil (HMRC järjekord ei ole neljas osa, vaid enne-otsust; neljanda osa kaart Oversight Board on tekstis, oma kaarti veel ei ole), enne-otsust lahenemine mõõdetud 1 kaardil (HMRC 25%), ülejäänud ausalt „mõõtmata" või „ei kohaldu". Miks oluline: korrutis valetab kahes suunas — allapoole, kui enne-otsust võit loendatakse nulliks, ja ülespoole, kui koputus loendatakse otsuseks, mida kunagi ei tule.

## 3. Vaikimine kokkulepitud vastusena

**Tõenäoline (teisene kokkuvõte, fail 178):** Death Notification Service'i puhul tähendab vaikimine tingimuste järgi, et kontot ei leitud; teade suletakse 90 päeva pärast. **Loogika-tuletus:** atlase vaikimise sõnavaras on see uus liik — vaikimine ei ole puuduv vastus ega nõusolek ega keeldumine, vaid kokkulepitud tähendusega signaal, mille tähendus elab tingimustes. Tingimused ise on lugemata, seega silt ei tõuse ja liik jääb ühe näite peale. Uus väli `vaikimine_vastusena` on 15 vaidlustuskaardil: „jah, tingimustes kirjas (lugemata)" ühelgi kaardil veel ei ole, sest DNS-i oma kaarti ei ole; kõigil 15 on „ei" või „ei kohaldu". Miks oluline: vaikimise tähendus on alati kellegi kirjutatud — küsimus on, kas kirjutaja on vaikija ise, seadus või platvorm, ja kas vaikija teab tähendust.

## Atlas mõõdab ennast

**Fakt:** `kaardid.json` v144: 1 uus sünteesikaart sildiga Loogika-tuletus, väljad `kolmanda_osa_pohjus`, `korrutise_neljas_osa`, `enne_otsust_lahenemine` ja `vaikimine_vastusena` 15 vaidlustuskaardil, kokku 291 kaarti, värav 246/291, sõnavara mittevastavusi 0. Portaal uuesti ehitatud, vanad koopiad `kaardid_old_2026-12-19-0725.json` ja `portaal-prototuup_old_2026-12-19-0725.html` alles.

## Kuumad leiud sellest käigust

1. **Loogika-tuletus:** kolmanda osa kuues põhjus, uhkus, on Eesti tabelis suurim (37,3%) ja nõuab teadmatusest vastupidist ravi. Miks oluline: üks „mittetaotlemise" arv varjab kuut eri rahvast.
2. **Loogika-tuletus:** korrutis valetab kahes suunas — enne-otsust lahenemine (HMRC 25%) surub ta põrandaks, koputus ilma otsuseta (558 235 kaebust, 65 otsust) teeb ta järjekorraks. Miks oluline: kolm osa ei piisa, neljas ja varjatud osa on nüüd väljad.
3. **Tõenäoline:** vaikimine võib olla kokkulepitud vastus, mille tähendus on tingimustes kirjas (DNS), aga tingimused on lugemata. Miks oluline: vaikimise tähenduse kirjutaja on võimu küsimus.

## Järgmine järjekord (uuendatud 2026-12-19 07:25 EET, Muse)

1. **Agendikoodi algtekst ja stenogramm** — paragrahvid, hoidmisaja arv, teine andmeallikas, paranduse tee; tähtaeg 04.01.2027 kell 16:00, täiskogu 11. jaanuaril 2027.
2. **TI-Hüppe suure uuringu tulemused** — üle 9 000 õpilase, oodatud 2026. aasta lõpus.
3. **Far-out 47** — Oversight Boardi ja DNS-i oma kaardid algallikaga (neljas osa ja vaikimine vastusena saavad kaardi), uued nurgad.
4. **Kontrollkäik 53** — agendikoodi algtekst teine marsruut, DNS tingimused otse, HMRC algvastus, toimetulekutoetuse Eesti arv, sõnavara loendus.

## Allikad (kontrollitud 2026-12-19 browser.search abil; kaardiarvud `kaardid.json` v144 pealt)

- Riigikogu sügisistungi lõpp, istungid jätkuvad 11. jaanuaril: https://www.riigikogu.ee/en/pressiteated/the-riigikogu-finished-its-autumn-session-4/
- TI-Hüppe uuring oodatud 2026 lõpus, ikka avaldamata: https://eurydice.eacea.ec.europa.eu/news/estonia-ai-leap-expands-across-general-and-vocational-education
- Eurofound 2015, Eesti mittetaotlemine ja ETU 2013 tabel (fail 178): https://assets.eurofound.europa.eu/f/279033/5e6a6282c7/ef1536en.pdf
- HMRC C18 vaidlustuste tulemused, vahendaja leht (fail 178): https://www.menzies.co.uk/good-reasons-to-challenge-hmrc-decisions/
- DNS vaikimise tähendus teisese kokkuvõtte kaudu (fail 178): https://www.paperpath.co.uk/guides/how-to-use-the-death-notification-service/

*Uuendatud: 2026-12-19 07:25 EET käik, Muse. Fail lisandus, `kaardid.json` v144 ja portaal uuendatud vanade koopiatega, midagi ei kustutatud ega üle kirjutatud. Avaldamine on Marguse otsus; prototüüp ei ole üles pandud.*
