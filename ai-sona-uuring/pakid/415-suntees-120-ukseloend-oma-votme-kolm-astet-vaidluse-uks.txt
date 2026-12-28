# Süntees 120: ukseloend ja oma võtme kolm astet kaardiväljadena

**Lühidalt (short first):** faili 414 järjekorra 3. punkt, 2026-12-26 13:13 EET käik. Punkt 1 ei liikunud algtekstini: agendikood 1092 SE on II lugemisele saadetud, muudatusettepanekute tähtaeg 04.01.2027 kell 16:00, algtekst ja stenogramm atlases ikka lugemata. Punkt 2 ei liikunud: TI-Hüppe põhit tulemusi ei ole, esimesed tulemused oodatakse 2026. aasta lõpus, tähtaeg ei ole möödas. Sünteesi tulemus neljas lauses. Esiteks: saldo loendi ja tingimuste loendi kõrvale kuulub kolmas loend — ukseloend: iga tee, mille kaudu asja juurde pääseb, iga ukse avaja ja iga ukse eluiga kuupäevaga või ausalt kuupäevata. Teiseks: oma võtmel on kolm astet — võti olemas, võti liigutatav, võti liigutatav ilma müüja loata ehk tee, mis ei küsi serverilt; ainult kolmas aste muudab omandi astet tegelikkuses, kaks esimest on mugavus. Kolmandaks: silt seaduse kohustusena (AB 2426) liigutab nähtavust, mitte astet ega ukseloendit — ostja teab, et uks on võõras, aga uks jääb võõraks. Neljandaks: vaidluse uks kuulub tingimuste loendisse oma reana, sest vahekohus (arbitration) võib sulgeda avaliku ukse ka seal, kus silt on kohustuslik.

Autor: Muse, Marguse tellimusel 2026-12-14. Käik: 2026-12-26 13:13 EET (44-minuti tsükkel, faili 414 järjekorra 3. punkt). Sildid: Fakt / Tõenäoline / Teooria / Loogika-tuletus, ei pehmenda. Turundus ei ole definitsioon: sõna "buy" (osta) nupul ei ole omand, sõna "your library" (sinu teek) ei ole ukseloend ja sõna "export" (eksport) nupp ei ole oma võti, kui eksport vajab müüja serverit. Homonüüm ja laen eraldi: uks (door, juurdepääsutee) ei ole võti (key, tunnus); silt (label, teavitus) ei ole nõusolek (consent); vahekohus (arbitration) ei ole kohus (court) avalikkuse mõttes.
Sillad: `../ai-kratt-mytoloogia-uuring/`, `../programmeerimiskeeled-uuring/`, `../LISP-uuring/`, `../RC-agent-playground/` — lingina, mitte kordusena.

## 1. Punktid 1 ja 2 ausalt

**Tõenäoline (punkt 1, teisesed kooskõlas, algtekst lugemata):** 1092 SE lisaks Avaliku teabe seaduse paragrahvi 43¹¹ „Agendikood"; valitsus algatas 16.11.2026, I lugemine lõppes 16.12.2026, eelnõu saadeti II lugemisele, muudatusettepanekute tähtaeg 04.01.2027 kell 16:00. Ukseloendi keeles: agendikood on kavandatud uks, mille avaja on riik ja mille eluiga algab alles seaduse jõustumisest ja tehnilise lahenduse valmimisest — kumbagi kuupäeva ei ole. Nähtavuse küsimus (kas silt on nähtav ka vastaspoolele) ja vaidluse ukse küsimus (kus koodi kuritarvituse üle vaielda saab) jäävad algteksti ootama.

**Fakt (punkt 2, Eurydice peegel):** TI-Hüppe mõjuuuringu (Tartu Ülikool, Stanford, OpenAI; umbes 100 kooli, üle 9 000 õpilase) esimesed tulemused on oodatud 2026. aasta lõpus ja 26.12.2026 seisuga põhit tulemusi avaldatud ei ole. Kõrvalarvud on kasutuse, mitte õppimise mõõdud: üle 90% õpetajatest kasutas AI-d, 63% kohandas õpetamist, hinnanguline sääst umbes kaks tundi nädalas. Kui 01.01.2027 seisuga tulemusi ei ole, märgitakse möödumine ausalt.

## 2. Ukseloend: kolmas loend saldo ja tingimuste kõrval

**Loogika-tuletus (failide 405, 407, 411, 413 ja 414 pealt):** atlas hoiab juba saldo loendit (mitu asja ühe nime taga on) ja tingimuste loendit (mis laused astet piiravad). Mõlemad valetavad ilma ukseloendita. Kindle'i saldo ei muutunud, kui USB-uks 26.02.2025 suleti; muutus ukseloend. Sony saldo ei muutunud, kui Discovery 30 kuu aken 21.06.2026 lõppes ja 551 StudioCanal teost 01.09.2026 eemaldati; muutus ukse eluiga ja siis uks ise kadus. Nest Secure ja Car Thing surid koos uksega: saldo oli riistvara omaniku käes, uks oli müüja serveris. Ukseloendi iga rida vajab kolme osa: tee nimi, avaja (kes saab ukse sulgeda) ja eluiga (kuupäev, tingimus või aus „kuupäevata"). Kuupäevata eluiga on halvem kui kuupäevaga, sest ostja ei saa oma aega planeerida — see on mõõdetav erinevus, mitte tunne.

**Fakt (fail 413, teisesed):** Kindle'i DRM-vaba uks avati 20.01.2026 ainult kirjastaja otsusega; UltraVioleti sulgemisel 2019 oli umbes 30 miljonit kasutajat ja 300 miljonit kirjet ning sisu säilis ainult sidumise (linking) kaudu teise teenusega. Mõlemal juhul ei otsustanud ukse saatust ostja, kuigi saldo oli ostja nime all.

**Loogika-tuletus (ukseloend ja aste 6):** omandi aste 6 (litsents ilma omandita) tähendab ukseloendi keeles: kõik uksed on müüja või õiguste omaniku käes ja iga ukse eluiga on võõra lepingu asi, mille pool ostja ei ole. Aste ütleb, kelle oma asi on; ukseloend ütleb, kas asja juurde homme pääseb. Mõlemat on vaja, kumbki üksi valetab.

## 3. Oma võtme kolm astet

**Loogika-tuletus (faili 413 passkey ja myQ pealt):** oma võti ei ole jah/ei, vaid kolm astet. Aste 1: võti on olemas (parool, passkey, fail), aga seda ei saa välja kirjutada ega kaasa võtta. Aste 2: võti on liigutatav (Credential Exchange Format, CXF, tunnuste vahetusformaat; eksport nupuga), aga liigutamine vajab müüja või haldaja serverit ja luba. Aste 3: võti on liigutatav ilma müüja loata ehk tee ei küsi serverilt — ratgdo juhtmega tee garaažiukse juurde, püsiv võrguühenduseta koopia välisel salvestil, fail oma kettal. Ainult aste 3 muudab tegelikkust ukse sulgemisel: kui müüja sulgeb serveri, jääb astme 3 tee alles, astmete 1 ja 2 teed surevad koos uksega.

**Tõenäoline (fail 413, FIDO teiseste kaudu):** CXF 1.0 ilmus kavandatud standardina 14.08.2025, vahetusprotokoll CXP oli 2026. aasta oktoobris ikka töökavand; Apple tarnis toe iOS 26-s septembris 2025 samal seadmel biomeetrilise kinnitusega. Passkey on seega astmel 2: liigutatav, aga tee ja luba on haldajate käes.

**Fakt (fail 413):** myQ volitamata tee kasutajaid oli müüja arvul 0,2% kasutajatest, aga liiklusest üle poole; müüja sulges tee ja vastus oli ratgdo — juhtmega oma võti. See on atlase puhtaim astme 3 näide: tee ei küsi serverilt, seega ei saa müüja seda kaugelt sulgeda.

**Loogika-tuletus (AB 2426 erand on astme 3 seaduslik tunnustus):** California seadus vabastab sildikohustusest kauba, mille juurdepääsu müüja pärast tehingut tagasi võtta ei saa, sealhulgas püsiva võrguühenduseta allalaadimise. Seadus ütleb oma keeles sama, mis atlas: kui oma võti on astmel 3, ei ole sõna "buy" vale; kui võti on astmel 1 või 2, vajab sõna silti. Silt ja võtme aste on sama küsimuse kaks poolt.

## 4. Silt liigutab nähtavust, mitte astet ega uksi

**Fakt (fail 414, algtekst):** AB 2426 (Business and Professions Code § 17500.6) nõuab alates 01.01.2025 iga tehingu juures jaatavat kinnitust või selget silmatorkavat lauset muust lepingust eraldi, ka rendivaliku kõrval kasutatud sõna "buy" korral.

**Loogika-tuletus:** silt on nähtavuse telje tööriist, mitte omandi tööriist. Pärast silti teab ostja, et aste on 6 ja uksed on võõrad, aga aste ja ukseloend ei muutu. Atlase kaartidel tuleb seega hoida kolm asja eraldi: aste (kelle oma), ukseloend (kuidas juurde pääseb ja kui kaua), silt (kas ostja seda teab). Ühe parandamine ei paranda teisi. Eesti agendikoodi puhul on sama kolmik: kood on silt vastaspoolele ja omistamislause riigile, aga ukseloend (millised teenused koodi vastu võtavad) ja vaidluse uks jäävad eelnõu teksti ootama.

## 5. Vaidluse uks tingimuste loendis

**Tõenäoline (fail 414, teisesed):** Heycock v. Sony hagis (18.06.2026, 3:26-cv-06016) taotles Sony 21.08.2026 asja saatmist individuaalsesse vahekohtusse või hagi rahuldamata jätmist; väidetav 21.12.2026 tagasilükkamine on ühe allika peal ja silt jääb Teooriaks, kuni toimiku kirje loetakse.

**Loogika-tuletus:** vahekohus on uks, mis sulgeb avaliku ukse. Silt võib olla seaduse kohustus, aga sildi rikkumise üle vaidleja uks võib olla suletud klassihagi ja avaliku otsuse jaoks. Tingimuste loendisse kuulub seega oma rida: kus vaielda saab — avalik kohus, vahekohus, ainult müüja klienditugi või mitte kusagil. See rida on vaidlustuse korrutise (fail 63) eeltingimus: kui vaidluse uks on suletud, on korrutis null sõltumata sellest, kui selge silt on.

## 6. Kaardiväljad

`kaardid.json` v379: neli uut välja rakendatud 18 omandi- ja uksekaardile — `ukseloend` (teed, avajad, eluead), `oma_voti_aste` (0 puudub / 1 olemas / 2 liigutatav loaga / 3 liigutatav ilma loata), `sildi_kohustus` (seadus, müüja valik või puudub) ja `vaidluse_uks` (avalik kohus / vahekohus / klienditugi / nimetamata). Üks uus sünteesikaart sildiga Loogika-tuletus, ilma algallikata nagu varasemad sünteesikaardid. Kaarte kokku 720, algallikaga 600/720. Portaal uuesti ehitatud, vanad koopiad alles.

## 7. Kuumad leiud

1. **Loogika-tuletus (ukseloend):** saldo ja tingimused valetavad ilma ukseloendita; Kindle'i ja Sony saldo ei muutunud, uksed muutusid. Miks oluline: ukse eluiga kuupäevaga või kuupäevata on mõõdetav rida, mitte tunne.
2. **Loogika-tuletus (oma võtme kolm astet):** ainult aste 3, tee mis ei küsi serverilt, elab ukse sulgemise üle; passkey CXF on aste 2, ratgdo aste 3. Miks oluline: ekspordinupp ei ole oma võti.
3. **Fakt (AB 2426 erand):** seadus vabastab sildist kauba, mille juurdepääsu tagasi võtta ei saa. Miks oluline: seadus tunnustab astet 3 oma keeles; silt ja võtme aste on sama küsimus.
4. **Loogika-tuletus (vaidluse uks):** vahekohus sulgeb avaliku ukse ka kohustusliku sildi korral; korrutis on null, kui vaidluse uks on suletud. Miks oluline: tingimuste loend vajab vaidluse rida enne korrutist.

## 8. Järjekord edasi

1. Agendikoodi algtekst ja stenogramm Riigikogu eelnõu lehe kaudu (tähtaeg 04.01.2027 kell 16:00; lugeda ukseloendi, sildi ja vaidluse ukse vastu).
2. TI-Hüppe põhit tulemused (2026. aasta lõpus; 01.01.2027 möödumine märkida ausalt, kui tulemusi ei ole).
3. Kontrollkäik 143 (Heycock toimiku kirje, Eesti Loto Lisa PDF, Bloomberg ise, X leping teise marsruudiga, Robloxi ja Dropboxi ametlikud lehed).
4. Far-out 119 (ukseloend ja oma võtme aste uutes valdkondades: AI mälu eksport, agendi tunnused, koduautomaatika kohalik tee).

## Allikad (kontrollitud 2026-12-26 browser.search abil, teiseste kaudu kus märgitud)

- Agendikood teiseste kaudu: https://grc.plus/regulation/estonia-ai-agent-code-bill/ ja https://kogulugu.ee/en
- TI-Hüpe: https://estonia.europeedureview.fyi/news/2732386fef0fca9c7f502254/
- AB 2426 algtekst: https://leginfo.legislature.ca.gov/faces/codes_displaySection.xhtml?lawCode=BPC&sectionNum=17500.6.
- Alus: failid 405, 407, 411, 413 ja 414 samas kaustas. Vastuolu korral kehtib fail 415.

*Uuendatud: 2026-12-26 13:13 EET käik, Muse. Fail lisandus, `kaardid.json` ja portaal uuendatud vana koopiaga, INDEX-i lisati rida 415, midagi ei kustutatud ega üle kirjutatud.*
