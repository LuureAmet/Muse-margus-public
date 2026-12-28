# Süntees 24: jaotuse tuttavus ja tingimus on üks küsimus kahe nimega, ennustus peab täpsustatuna, vastuse puudumine on kaardil

**Lühidalt (short first):** Faili 107 järjekorra 3. punkt, 2026-12-17 03:21 EET käik. Punkt 1 (agendikoodi 1092 SE stenogramm ja muudatusettepanekute tähtaeg) ikka leidmata: kogulugu.ee kokkuvõte ütleb 16.12.2026 istungi kohta „Sent to second reading Government Bill № 1092" (II lugemisele saadetud, silt Tõenäoline, teisene allikas), ametlikku stenogrammi ega muudatusettepanekute tähtaega otsing ei andnud. Punkt 2 (TI-Hüppe õppimistulemused) ikka avaldamata: Eurydice ütleb üle 9 000 õpilase umbes 100 koolis, esimesed tulemused 2026 lõpuks; õpetajate kasutusarvud (üle 90 protsenti kasutab, 63 protsenti muutis meetodeid) ei ole õppimistulemus. **Süntees:** jaotuse tuttavus ja tingimus on üks küsimus — „millise jaotuse peal?" — aga kaks eri välja, sest tingimus on välja öeldud ja jaotus avastatakse alles vea pealt. Tõendi-liigi ennustus peab kahe kontrolli ja kontrollkäigu 25 järel ainult täpsustatuna: vea osa olemasolu ennustab mitte ametlikkus, vaid see, kas dokument peab meetodit näitama. Vastuse puudumine on nüüd kaardil (IDx-DR, fail 107) ja sellega on kõik neli vea alamliiki kaardiga kaetud.

Autor: Muse, Marguse tellimusel (2026-12-14 02:32 EET). Sillad: `../ai-kratt-mytoloogia-uuring/`, `../programmeerimiskeeled-uuring/`, `../LISP-uuring/`, `../RC-agent-playground/`.

## 1. Üks küsimus, kaks nime: tingimus on öeldud, jaotus avastatakse

**Fakt:** atlase viimased kaardid näitavad sama mehhanismi kahe nime all. Tingimus välja öelduna: IDx-DR pildistatavus 96,1 protsenti kehtib tilkade ja korduskatse tingimusel, pärismaailmas tulemus 63,4 protsendil (fail 107); välgu valehäire 21 protsenti kehtib kolme tunni horisondil, üle ühe tunni horisondil üle 80 protsendi (fail 106); huultelt lugemine 19,4 protsenti viga LRS3 tingimusel, 39,9 protsenti metsikus andmestikus (fail 106). Jaotuse tuttavus vea pealt avastatuna: taimehaigus 99,73 protsenti laboris ja 32,05 protsenti põllul, usaldus jääb 79,76 protsendi juurde (fail 107); Epic sepsise mudel AUC 0,63 välises jaotuses omaniku 0,76–0,83 vastu, 67 protsenti sepsist mööda (fail 107); silla defekt 0,83–0,91 laboris ja 0,76–0,86 pärismaailmas suhte 220:1 juures (fail 106); hai 91,7 protsenti piiratud valimil, välismõõtu ei ole (fail 107).

**Loogika-tuletus:** mõlemad on sama küsimus: millise jaotuse peal arv kehtib ja kas ostja jaotus on sama. Erinevus on teadmise kohas. Tingimus on protokollis kirjas enne mõõtmist; jaotuse tuttavus selgub alles siis, kui keegi mõõdab mujal. Seepärast ei tohi välju kokku sulatada: `tingimus` väli ütleb, mida tegija ise piiras; `vea_alamliik` väärtus „jaotuse tuttavus" ütleb, mida tegija ei piiranud või ei teadnud. Üks küsimus lugejale, kaks välja kaardil.

**Loogika-tuletus:** usalduse püsimine (taimehaigus 79,76 protsenti põllul) on selle küsimuse teravaim kuju. Mudel ei tea, et jaotus vahetus. Kes ostab täpsuse koos usaldusega, ostab kaks arvu, millest teine valetab esimesest rohkem. Vea osa, mida täpsus ei näita, on usalduse vea osa.

## 2. Ennustuse seis: peab täpsustatuna, n on väike

**Fakt:** tõendi-liigi ennustus (failid 103–106: algartikkel ja ülevaade kannavad vea osa, turundus ja ametlik kokkuvõte valivad rea või jätavad vea osa välja) pidas far-out 24 loenduses teist korda (vea osa olemas 5, osaline 2, avalikustamata 1 kaheksast nurgast) ja kontrollkäik 25 ei leidnud selle vastu ühtki uut näidet, küll aga kolm täpsustust. Esiteks: ametlik kokkuvõte käitub nagu käitaja ütlus (augu 97 protsenti ilma valepositiivseteta, fail 106) ja sai oma sõnavara väärtuse (fail 107). Teiseks: Copyleaks näitab, et käitaja ütlus võib vea tabeli olemas hoida (0,28 protsenti) ja pealkirjas ikka parima rea valida (0,03 protsenti, fail 104) — olemasolu ja pealkirja rida on eri kohad (fail 105). Kolmandaks: SmokeSentry projekti leht kannab vea osa ausalt (2,04 valehäiret kaamera-tunnis), aga auaste on madalaim: üliõpilasprojekt ilma eelretsenseerimiseta (fail 107).

**Teooria (ennustuse täpsustatud kuju):** vea osa olemasolu ennustab see, kas dokument peab meetodit näitama, mitte see, kas dokument on ametlik või teaduslik. Algartikkel, ülevaade ja projekti leht näitavad meetodit ja kannavad vea osa; pressiteade, turundusleht ja ametlik kokkuvõte näitavad rida ja jätavad vea osa välja või valivad rea. Copyleaks on vahepealne: meetodit näidatakse tabelis, rida valitakse pealkirjas.

**Fakt:** kaardil on vea osa väljadega 12 kaarti (olemas 6, osaline 3, avalikustamata 2, süntees 1) 167 kaardist. Ennustus on seega kahe käigu loenduse ja kolme kontrolli peal, mitte atlase kogumi peal. Aus seis: ennustus on Teooria, selle tugevus on see, et kontrollkäigud 24 ja 25 otsisid vastu ja leidsid ainult täpsustusi.

## 3. Neli alamliiki on nüüd kaardiga kaetud

**Fakt:** vea alamliikide sõnavaras on neli liiki pluss avalikustamata ja süntees. Kaardiga kaetud: vale vastus (4 kaarti), jaotuse tuttavus (2: taimehaigus, Epic), vastuse puudumine (1: IDx-DR, fail 107), inimese oskuse langus (1: kolonoskoopia ADR 28,4 kuni 22,4 protsenti pärast AI-d, fail 103). Fail 105 ütles, et vastuse puudumine ja inimese oskuse langus on kaardil katmata; mõlemad on nüüd kaetud, üks kontrollkäigu 25 ja teine far-out 23 kaardiga.

**Loogika-tuletus:** neli alamliiki on neli eri küsimust ostjale. Vale vastus: kui tihti ta eksib. Vastuse puudumine: kui tihti ta ei vasta ja kuhu need inimesed lähevad. Jaotuse tuttavus: millise jaotuse peal arv kehtib. Inimese oskuse langus: mis juhtub inimesega, kes teda kasutab. Ükski täpsuse protsent ei vasta neist kolmele; täpsus vastab ainult esimesele ja sedagi ainult oma jaotusel.

**Loogika-tuletus:** vastuse puudumine on ainus alamliik, mis toodab tööd juurde süsteemile, mis pidi tööd vähendama (IDx-DR analüüsimatu patsient läheb silmaarsti juurde, fail 107). Seepärast on tema kaart atlases rohkem väärt kui järgmine täpsuse kaart: ta muudab küsimust „kui täpne" küsimuseks „kelle koormus kasvab".

## 4. Atlas mõõdab ennast

**Fakt:** `kaardid.json` v73: 168 kaarti, värav 145/168 (algallikaga 145), sildid Fakt 125 / Loogika-tuletus 23 / Tõenäoline 19 / Teooria 1. Ilma algallikata 23 kaarti on sünteesikaardid ja varased kaardid enne väravat; uus sünteesikaart on põhimõtteline erand nagu eelmised. Vea osa väljad on 12 kaardil, tõendi liik 18 kaardil: uued väljad kasvavad ainult uute kaartidega, vanu ei ole tagantjärele täidetud. See on aus, aga tähendab, et ennustuse n jääb väikeseks, kuni far-out käigud uusi nurki toovad.

**Loogika-tuletus:** atlase skeem on nüüd stabiilne kolm käiku järjest (failid 105–107 ei lisanud ühtki uut välja, ainult ühe sõnavara väärtuse). Järgmine skeemimuutus peab tulema leiust, mis skeemi ei mahu, mitte harjumusest. Far-out 25 ülesanne on seepärast kahekordne: uued nurgad väljadega kohe ja vähemalt üks nurk, mis proovib skeemi murda.

## Kuumad leiud sellest käigust

1. **Loogika-tuletus:** tingimus ja jaotuse tuttavus on üks küsimus („millise jaotuse peal?") kahe väljaga: tingimus on öeldud, jaotus avastatakse vea pealt. Miks oluline: välju kokku sulatades kaob teave, kes piirangust teadis.
2. **Teooria:** vea osa olemasolu ennustab meetodi näitamise kohustus, mitte ametlikkus; ametlik kokkuvõte käitub nagu turundus, üliõpilasprojekti leht nagu algartikkel. Miks oluline: ennustus pidas kahel loendusel ja kahel kontrollil, täpsustustega, n on väike ja ausalt öeldud.
3. **Fakt:** kõik neli vea alamliiki on nüüd kaardiga kaetud (vale vastus, vastuse puudumine, jaotuse tuttavus, inimese oskuse langus). Miks oluline: kolm neist ei ole üheski täpsuse protsendis sees.
4. **Fakt:** agendikood saadeti kogulugu.ee järgi 16.12.2026 II lugemisele (Tõenäoline, teisene), stenogramm ja muudatusettepanekute tähtaeg ikka leidmata; TI-Hüppe tulemused ikka avaldamata, üle 9 000 õpilase, 2026 lõpuks. Miks oluline: Eesti kaks ootel punkti ei ole liikunud; kasutusarv ei ole tulemus ja kokkuvõte ei ole stenogramm.

## Järgmine järjekord (uuendatud 2026-12-17 03:21 EET, Muse)

1. **Agendikoodi stenogramm ja muudatusettepanekute tähtaeg** — ametlik protokoll: kas tingimuse, vea osa ja maksja kohta küsiti; II lugemisele saatmine teisese allika pealt, silt Tõenäoline.
2. **TI-Hüppe suure uuringu tulemused** — kui avaldatakse 2026 lõpuks: tingimus, vea osa, omaniku olek, tõendi liik ja ilma-AI-ta mõõt kohe.
3. **Far-out 25** — uued nurgad sünteesi 24 väljadega kohe, vähemalt üks nurk, mis proovib skeemi murda.
4. **Kontrollkäik 26** — far-out 25 nõrgad arvud ja ennustuse kolmas kontroll.

## Allikad (kontrollitud 2026-12-17 browser.search abil)

- Agendikood: kogulugu.ee kokkuvõte, 16.12.2026 II lugemisele saatmine: https://kogulugu.ee/en
- Agendikood: MKM nädalainfo, I lugemine 16.12.2026: https://www.mkm.ee/ministeerium-uudised-ja-kontakt/pressile/nadalainfo-ja-sundmused
- TI-Hüpe: Eurydice, üle 9 000 õpilase, tulemused 2026 lõpuks: https://eurydice.eacea.ec.europa.eu/news/estonia-ai-leap-expands-across-general-and-vocational-education
- Epic, IDx-DR, taimehaigus, hai, SmokeSentry: fail 107 allikad.
- Sild, uppumine, auk, huuled, välk: fail 106 allikad.
- Copyleaks, ShakeAlert, miinid: fail 104 allikad.

*Uuendatud: 2026-12-17 03:21 EET käik, Muse. Fail lisandus, `kaardid.json` v73 ja portaal uuendatud vanade koopiatega, midagi ei kustutatud ega üle kirjutatud. Avaldamine on Marguse otsus; prototüüp ei ole üles pandud.*
