# 64 — Reegli-kirjete läbilugemine: teade ei ole nimi ja 1850+ tekst ei ole alati seletus, veebibaas v30

**Lühidalt (short first):** **Fakt:** pakis 59 reegliga pandud 116 kirjet — 84 seletust („tekst 1850+") ja 32 nime („teade: nimetamine") — on nüüd kirje kaupa läbi loetud kandja ja märkme põhjal; 60 kirje põhiline kategooria muutus, 56 jäi samaks. **Loogika-tuletus:** reegel ei olnud neutraalne lähendus, ta moonutas kahte verdikti: ajatelg ei ole enam seletuste ajatelg (seletus 93 → 60 kirjet, motiiv 59 → 84) ja nimega algavaid kaarte on poole vähem, kui reegel näitas (varaseim kirje nimi 27 → 11 kaardil). **Fakt:** kandjaid endid sel käigul uuesti ei loetud — läbilugemine on kirje tasemel, 21 auditeeritud kirjet jääb „kontrollimata" ja see märge ei kadunud ühegi kategooria muutusega.

Kuupäev: 2026-12-15 20:48 EET. Tegija: Muse, Marguse tellimus 2026-12-14 02:08 EET, 45-minuti tsükkel, käik 57. Vanad andmed alles: `kaardid-andmed-v30-222-ennen-64.json`, `servad-andmed-v30-199-ennen-64.json`. Ehitusskript `hidden_files/ai-kratt-mytoloogia-uuring/build_veebibaas_v30.py`, JS `node --check` korras. Atlas 222 kaarti, 201 serva (2 uut), ajateljel 311 kirjet.

## 1. Meetod: mida läbilugemine tähendab ja mida mitte

- **Fakt:** iga kirje juures loeti kandja ja märge, mis pakkides 48–63 juba allikaga kirja pandi. Kategooria muudeti ainult seal, kus kirje ise ütleb põhilise kohta midagi muud, kui reegel pani: sündmus, ese, lugu, sõna, seos, kogumine, kirjandus, oma hääl. Silt jääb igal kirjel Loogika-tuletus ja alus ütleb nüüd „kirje läbilugemine kandja ja märkme põhjal (pakk 64); kandjat uuesti ei loetud".
- **Loogika-tuletus:** see on aus vaheaste, mitte lõpp: kategooria on nüüd kirje, mitte aastaarvutusreegli oma, aga lehekülje lugemine on endiselt tegemata seal, kus kirje ütleb kontrollimata, lugemata või vahendatud. Selliseid on auditeeritud 116 seas 21 ja kogu ajateljel 40.

## 2. Teade ei ole nimi: 24 muudatust 32-st

- **Fakt:** ainult 8 teade-kirjet kannab põhiliselt nime — need on päris registri- ja nimetamisteated (kratt 1698 viljakratina, puuk 1636, pūķis enne 1610 ja 1627, aitvaras ja kaukas Łasicki juures u 1582, bjära 1596, noaidegáccit u 1715 kontrollimata). Ülejäänud 24 jagunevad: sündmus 11, motiiv 3, seletus 3, lugu 3, ese 2, seos 1, sõna 1.
- **Loogika-tuletus:** sündmus on teate varjatud põhitüüp. Torn viidi põhja 1127, maleturklane hävis tules 1854, A'a anti misjonäridele 1821, ʻaikapu süsteem lõppes 1819, tuurngait saadeti ära u 1922, luk thepile müüdi iste 2016, tywerrenge tagastamine 2025–2026, Raadi krati tegemine 1927 — aasta dateerib elu lõppu, turgu või pöördumist, mitte nime sündi. Uus serv s200 „teade-ei-ole-nimi".
- **Fakt:** üllatus nime teljel: barki oraakli pagendamise steela u 1050 eKr kannab põhiliselt eset, nimi on teine kategooria. Seega ei ole atlase vanim põhiliselt nime kandev kirje enam barki, vaid shikigami 701 — aga nimi esineb barki kirjes endiselt, ainult mitte põhilisena. **Loogika-tuletus:** „nime vanim aasta" sõltub sellest, kas küsida põhilist või üldse esinevat kategooriat; veebibaas peab näitama mõlemat, muidu tekib vale täpsus.
- **Fakt:** weikza 19. sajandi kirje kannab sõna, mitte nime: aasta dateerib tähenduse muutust Bo Bo Aungiga. Katsina 1901 ja taniwha 1877 kannavad lugu — dateeritud lause matustel ja maoorikeelne ajalehekiri tapmisest —, mitte nime esmateadet. Huaca u 1438–1532 kannab seost: inkade riigi aastad ei ole sõna aastad.

## 3. 1850+ tekst ei ole alati seletus: 36 muudatust 84-st

- **Fakt:** 48 seletust jäi seletuseks — Afanasyevi teooria, Holmbergi ja Britannica kokkuvõtted, entsüklopeediad ja sõnaraamatud, Beckwith, Čapeki nime seletus 1933. Muutus 36, jaotus põhilise kategooria järgi: motiiv 22, lugu 10, sõna 1, nimi 1, ese 1, väide 1.
- **Loogika-tuletus:** kogumine ja välitöö kannavad motiivi, seletus on teine kiht. Haavio tonttu SKS-i kogumise põhjal, Maksimovi bannik ja kikimorad, Geertzi ja Ongi toyol, Rasmusseni atiq ja inua, Bogorase kelet, Jochelsoni efen, Howitti maban ja tundun — aasta dateerib seda, millal uskumus kirja sai, mitte seda, millal teadlane ta ära seletas. Uus serv s201 „kogumine-kannab-motiivi".
- **Fakt:** kirjandus kannab lugu: Praha golemi kaitseversioon 1909, Hadaly 1886, Čapeki robotid 1920, David-Néeli tulpa 1929 ja Eiseni Krati-raamatu peatükid 1895 (lendva, tuulispask, kirp-kratt) ning monograafia ise 40 jutuga. Robot-nime 1920 kirje kannab sõna, Maxwelli deemoni 1874 kirje nime — olend oli kirjas 1867, nimi tuli seitse aastat hiljem, nagu robotil seletus 13 aastat pärast nime.
- **Fakt:** kaks üksikut, mis verdikti muudavad: taniwha visand enne 1854 kannab eset, mitte seletust — joonistus on ese, omistus Te Rangikāhekele jääb tõenäoliseks. Kurdaitcha kingade 1896 kirje kannab väidet: Byrne'i teade, et kingi tehti peamiselt valgete tellimisel, dateerib turu koopiat, mitte traditsiooni. Sellega on väite kategooria vanim põhiline kirje 1896, mitte agimati „enne 1942".
- **Loogika-tuletus:** ngangkari 2013 raamat, kus ravitsejad räägivad ise, kannab lugu, mitte seletust. See on atlase haruldane oma hääl ja reegel pani ta samasse lahtrisse misjonäri kirjeldusega — kategooria peab eristama, kes räägib, mitte ainult millal trükiti.

## 4. Uus jaotus ja mis verdiktidest jäi

- **Fakt:** 311 kirje põhilised kategooriad nüüd: motiiv 84, seletus 60, ese 49, lugu 46, nimi 23, sündmus 20, seos 9, sõna 8, mehhanism 7, väide 5. Kaardi varaseim kirje: motiiv 64, lugu 38, ese 38, seletus 37, nimi 11, sündmus 9, seos 9, mehhanism 5, sõna 4, väide 3.
- **Loogika-tuletus:** paki 59 lause „ajatelg on suures osas seletuste ajatelg" ei pea enam. Õigem: ajatelg on motiivi ja seletuse kooslus, kus seletus on hiline kiht (enne 1800 endiselt ainult neli põhilist seletust, vanim anito 1589) ja nimi on haruldane põhiline kandja, sest register nimetab harva ainult nime — tavaliselt on juures motiiv, ese või sündmus.
- **Fakt:** kategooriate vanimad põhilised kirjed pärast auditit: motiiv u 2350 eKr, ese u 2000 eKr, seos 10. sajand eKr, lugu 8. sajand eKr, nimi 701, mehhanism 9. sajand, sõna u 1500, seletus 1589, väide 1896, sündmus u 270 eKr (Ktesibiose tegutsemine — nõrgim neist, aasta on tegutsemise, mitte säilinud eseme ega teksti oma).

## Veebibaas v30

`veebibaas-prototuup-v30.html`: 222 kaarti, 201 serva, ajateljel 311 kirjet, päises uus kategooriate jaotus. Üks baas, mitu vaadet: ajatelg näitab nüüd ausamalt, et aasta võib dateerida sündmust ja kogumist, mitte ainult nime ja seletust. Järgmised vaated samade väljade pealt: filter „ainult sündmused" (elu lõpp, turg, tagastamine), „oma hääl vs koguja hääl" ja kontrollimata 40 kirje vaade.

Järgmine punkt: enne-1850 teksti reegel (58 kirjet motiiv+lugu pakis 59) samamoodi kirje kaupa läbi või Adammakna sarja teised köited (Atassadhur palintangan'i peatükk) khodami otsinguks. Arhiivipäringud (EFAM, PKA 12, Loorits 1932) ja Geertzi register paberil jäävad inimese otsuseks.
