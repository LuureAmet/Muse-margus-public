# 02 — Entiteedid: lahtised otsad, terad, kaudne/praht (2026-12-22)

Deep worker 2/4. Ala: `sorm/protei-entities/` — INDEX tervikuna loetud,
41 entiteedifaili sirvimine (iga faili "Open questions" osa), tasks/,
relations/. Reeglid README järgi: midagi ei kustutata, põhifaile ei
muudeta, Fact/Likely/Theory/Logic-deduction täpselt.

## Arvud (Fact, kontrollitud 2026-12-22)

- `entities/` all 57 faili: **41 päris entiteeti** + 11 `_old_` koopiat
  + 5 README-d. INDEX-is 41 kirjet, failidega 1:1 (diff tühi).
- Kategooriad: direct 4, upper-managers 1, counterparties 3,
  similar-tech 8, partners 7, people-deal-time 8, events 7,
  laws-and-deals 2, hardware-tech 1, **places-countries 0** (ainult
  README — tühi kategooria, vt kiht 3).
- Conf INDEX-is: direct 7, strong 20, medium 9, similar 9, weak 2
  (mõni fail kahes loenduses conf-sõna kordumise tõttu; suund: ~27
  küpset, ~14 poolikut).
- `relations/relations.csv` 144 andmerida; `aliases-synonyms.md`
  207 rida, sh **60 "no file yet"** nime — need on terad (kiht 2).
- Kõigil 41 failil on "Open questions" osa (Seligdaril kaks, vana ja
  uuendatud — mõlemad alles). Ükski entiteet ei ole "suletud".

---

## Kiht 1 — Lahtised otsad entiteetide kaupa

Vorm: entiteet (fail) — mis tõestamata/puudu; järgmine samm; kes saab.
Kes: **M** = Muse worker, **AI** = teine AI side-docina, **Margus** =
ainult tema samm/otsus (ID, raha).

### Direct / omanikud — tuum, kõige tähtsamad lahtised otsad

1. **Protei Europa OÜ** (`entities/direct/protei-europa-ou.md:148`) —
   täpne 2022 ülemineku kuupäev+põhjus, kolmas juhatuseliige 2016–2022,
   kas Tallinn ise müüs DPI/SORM-i ja kellele (2021 mitte-EL kliendid
   97% nimetamata), 584 456 € muu tulu 2020, 250k laen kaks korda,
   Freynkmani isik, ComNews MWC-23 originaal lugemata, protei.ee ajalugu.
   Samm: registri kanne (kuupäev), arhiivilehed. Kes: M/AI; registri
   tasuline osa Margus.
2. **NTC Protei** (`entities/direct/ntc-protei.md:135`) — omanikud/
   direktor registris vs Kommersanti nimekiri, õiguslik seos
   NTC–Jordaania PROTEI–Protei Europa täna, kes omab Spetstekhnikat/
   Sigurd-Aity pärast 2025-12-31, ComNews 2020-10-14 + MWC-23
   originaalid lugemata. Kes: M/AI.
3. **NEOS LLC** (`entities/direct/neos-llc.md:132`) — 2022 osaluste
   jada teine registriallikas; Bogdanova/Veliev/Aksenov/Smirnov kes
   (ainult avalik); kliendid/lepingud/tulu/töötajad; tegevus pärast
   EGRUL viimast muutust 2026-07-17; НЕОС sanktsioonikontroll
   kirillitsas; ekspordiseos (pole leitud, otsimine lahti). Kes: M/AI.
4. **Protey Spetstekhnika** (`entities/direct/protey-spetstekhnika.md:150`)
   — **omanik pärast 2025-12-31 (võtmefakt, kordub 3 failis)**,
   protei-st.ru oma leht lugemata, Vene MIC toetuste nimekiri,
   EU FSF XML puudumine vs OJ olemasolu (Q36), registridokument
   ST = Spetstekhnika samasuse kohta, oma nime SORM/DPI toode või
   leping (pole leitud — negatiivne tõend, uurimine lahti). Kes: M/AI.
5. **Comunitat.tech, Andorra** (`entities/upper-managers/comunitat-tech-andorra.md:146`)
   — Andorra registrikirje (juhid, omanikud, kapital, aadress)
   login-müüri taga; kes maksis kellele 2022; otsene dokument
   Comunitat–NTC seose kohta (pole leitud); /protei/ nov 2023 arhiiv
   403; smartcity.services ajalugu. Kes: AI (seaduslik teine marsruut),
   Margus kui vaja konto/ID.

### Sündmused / sanktsioonid

6. **Andorra aktsionäri sisenemine 2023-09-01** (`entities/events/andorra-shareholder-entry-2023-09-01.md:150`)
   — sama 2022 kuupäev/hind/maksja/allkirjastajad, Comunitati omanikud,
   250k laen 2017 vs 2022 sama laen? Kes: M/AI.
7. **EU Spetstekhnika listing 2026-10-12** (`entities/events/eu-sanctions-spetstekhnika-2026-10-12.md:118`)
   — omanik pärast 2025-12-31, MIC nimekiri, FSF XML Q36, hilisem
   muudatus NTC/NEOS/Protei Europa kohta (pole leitud 2026-12-15 seisuga).
   Kes: M (nädalane jälgimine).
8. **EU trio Citadel/VAS/Norsi 2026-07-13** (`entities/events/eu-sanctions-citadel-vas-norsi-2026-07-13.md:124`)
   — Gachko ~70% omanikud (Q39), Ovchinnikovi sünniaeg (Q46, Ukraina
   NSDC/GUR väli lugemata), Fomini juhatused registrist, Protei
   SORM-põhjusega listing (pole leitud). Kes: M/AI.
9. **EU 22. pakett 2026-12-17** (`entities/events/eu-22nd-package-2026-12-17.md:160`)
   — 2026/2829 peegel-grep teise ahelana, Engineering Team/SD Electro
   ühine omanik (BY register), BTS Global tarnijad, Opet ülevaatus
   juuni 2027, kas key-enabling-technologies kriteeriumi kasutatakse
   LI/biomeetria peal. Kes: M/AI.
10. **Protey Afganistan 4G 2024** (`entities/events/protei-afghanistan-4g-core-2024.md:169`)
    — Vedomosti algtekst, kliendioperaator, 4 provintsi nimed, lepingu
    väärtus/maksetee, milline juriidiline isik eksportis ("Protey"
    lahendamata), SORM/LI funktsioon (dokumenteeritud vaikus, mitte
    puudumine), dari/pashto press. Kes: AI (keel), M.
11. **Protei–Movitel Kuuba 2024-03** (`entities/events/protei-movitel-cuba-agreement-2024-03.md:107`)
    — protei.ru märts 2024 algtekst/arhiiv, Moviteli hispaaniakeelne
    teade, Informática 2024/2026 programmid, kas võrk ehitati, tooted,
    väärtus. Kes: AI (es), M.
12. **T2 Volga hääl Protei tuumale 2026-11** (`entities/events/t2-volga-voice-protei-core-2026-11.md:131`)
    — T2 oma pressiteade algtekst, teine makroregioon, kas tuumal on
    SORM/PTS pealtkuulamismoodul (pole leitud, lahti), Dmitrievi/
    Plotnikovi isanimed, Basis INN/omanikud. Kes: M/AI (ru).

### Vastased / kliendid

13. **ETECSA Kuuba** (`entities/counterparties/etecsa-cuba.md:135`) —
    teine sõltumatu allikas ostja/müüja kohta, milline toode Kuubas,
    hankedokumendid, Informática 2026 ettekanne, Kuuba LI õiguslik alus
    (laws-faili kandidaat). Kes: AI (es), M.
14. **Nursat Kasahstan** (`entities/counterparties/nursat-kazakhstan.md:102`)
    — protei.me arhiivileht veebr 2024, KASE likvideerimisteate algtekst,
    JSC Arna täisnimi/seis/seos (stub tegemata), Kasahhi SORM õiguslik
    alus enne 2018, paigaldatud süsteemi varade järglane. Kes: M/AI.
15. **Seligdar Gold** (`entities/counterparties/seligdar-gold.md:133`) —
    milline kompleks/maardla, 2024–2026 laienemine, esimesed 4
    MTS-Protei projekti nimeliselt (Theory vajab algallikat), ALROSA
    Aikhal teine allikas + oma fail, nädalane kontroll 2026-12-24.
    Kes: M.

### Similar-tech — SORM tegijad ja naabrid

16. **Citadel** (`entities/similar-tech/citadel.md:107`) — NN varasem
    nimi/MFI liin, omanikud pärast veebr 2024 üleminekut, ainult
    Citadeli tulu, UK kontroll, IKS registri ajajoon, IKS-ajastu
    Nexign-Citadel ühisdokument (pole leitud). Kes: M/AI.
17. **Nexign** (`entities/similar-tech/nexign.md:126`) — WikiLeaks 2017
    algdokumendid + eituse tekst otse, LI/andmesäilituse moodul pärast
    2023, Storm Technologies mis/ miks OFAC seob, IKS ühisprojekt.
    Kes: M/AI.
18. **NtechLab/VisionLabs** (`entities/similar-tech/ntechlab-visionlabs.md:131`)
    — MKAO NTKh asutajad, BIS Federal Register algtekst, VisionLabs
    2023-12-27 teine registriallikas + VL Solutions + Hollandi B.V.
    KvK, Khanini/Laptevi praegused rollid, Safe City hange näo- +
    SORM-müüjaga koos (pole leitud). Kes: M/AI.
19. **VAS Experts** (`entities/similar-tech/vas-experts.md:120`) — Q39
    ülejäänud ~70% omanikud (EGRUL), Tereshchenko profiil, XELE/ANSV/
    SaoBacDau/Pakistan/Willcom päris paigaldused vs teated, 2025 tulu
    languse põhjus, SKAT 200+ teine allikas. Kes: M/AI.
20. **Norsi-Trans** (`entities/similar-tech/norsi-trans.md:138`) —
    Ovchinnikovi sünniaeg kolmas allikas (Q46), LLC vs CJSC 90%/65%
    pinge, tulu/töötajad, Vitok-OSINT teine allikas, nimetatud
    ekspordiklient, Yarovaya piloot. Kes: M/AI.
21. **Argus-M/Kaisant** (`entities/similar-tech/argus-m-kaisant.md:159`)
    — Kaisanti EGRUL vorm (direktor, asutajad, aadressi kaasüürnikud),
    OOO Argus-M ja NPP Argata INN, KB Germes eraldatus, OFAC/EU vorm
    Balandina+Ivanova kohta, Ukraina NSDC algtekst. Kes: M/AI.
22. **Global Voice Group** (`entities/similar-tech/global-voice-group-gvg.md:145`)
    — riigilepingute täisnimekiri, Cape Town/Seychelles/BVI kasusaajad
    algallikas, Kelni ORC, Ghana 2026 CEIR hanke võitja (müüja
    nimetamata — Protei müüb täpselt seda), Hiernaux. Kes: AI (en/fr), M.
23. **SearchInform** (`entities/similar-tech/searchinform.md:130`) —
    Küprose register, FSB litsentsi algtekst, Hafs/Metrix/CIPS EL
    partnerid, Aspire Tech identiteet, SDN/EU sanktsioonikontroll
    algnimekirjast (ainult veebiotsing tehtud), Lev/Leo Matveev
    samasus, Türgi partneri vastuolu. Kes: M/AI.

### Partnerid

24. **Bastion** (`entities/partners/bastion.md:143`) — OFAC leht id=41119
    otse, EGRUL omanikud praegu, Sevastyanovi isanimi, B2G kliendid
    nimeliselt, tulu algallikas, asutatud 2017 vs 2018, Korolevi
    praegune osalus. Kes: M/AI.
25. **TENET** (`entities/partners/tenet.md:131`) — teine sõltumatu seos
    INN 1658042795 ↔ RBS-100 (identiteet ainult Likely), sertifitseerimise
    tulemus + müük pärast 2021, Habr autori nimi, Protei poolne
    kinnitus, kontakt pärast 2021 (otsing negatiivne, mitte puudumine).
    Kes: M/AI.
26. **ITGLOBAL.COM** (`entities/partners/itglobalcom.md:186`) — tasuline
    KvK väljavõte 72889241 (**rahaotsus Margus**), Leontyevi tulemus/
    Hollandi asi, Delaware/Florida registrid, DMCC litsents/omanikud,
    StarNet LI valik kas kunagi sisse lülitatud, Noor Albidaya kuupäev/
    araabia nurk, VAS ülejäänud ~70% (Q39). Kes: M/AI + Margus (KvK).
27. **Clementvale Baltic** (`entities/partners/clementvale-baltic.md:182`)
    — Rozhnovi identiteet, Simonenko/Balt-forvard tegevus, Dublini CRO,
    nimetamata Vene operaatoriinvestor, Ventura Digital jurisdiktsioon,
    kas ükski Bubbletone operaator läks live, nexign.com partnerileht
    uuesti. Kes: M/AI.
28. **Silat** (`entities/partners/silat.md:182`) — Jordaania äriregister
    (õiguslik nimi, omanikud, juhid — lahendaks Diab/Jaber staatuse ja
    praeguse Protei seose), Delaware otsing Lewes aadressile, domeeni
    ajalugu, nimetatud PCEF klient/hange (ar/fr/es), Omaani register.
    Kes: AI (ar/en), M.
29. **DATYS Kuuba** (`entities/partners/datys-cuba.md:120`) — lepingu
    kuupäev/täistekst (es), nimetatud paigaldus/klient, omandistruktuur
    algallikas (GAESA Guess ainult), Mustelier Martini ametiaeg.
    Kes: AI (es), M.
30. **ALOE Systems** (`entities/partners/aloe-systems.md:121`) — Kanada
    äriregister + domeeni seis (elus vs suletud), NetBeholder
    algdokument + nimetatud ostja, MERA jagunemise genealoogia,
    Potapovi sild, ET Balti kontroll (ainult en+ru tehtud). Kes: M/AI.

### Inimesed (deal-time) — korduv muster: sanktsioonivormi kontroll võlgu

31. **Andrey Fetisov** (`entities/people-deal-time/andrey-fetisov.md:124`,
    conf:weak) — NTS lõpu kuupäev + järglaste ahel, Novaya-Europe
    originaal + teine allikas Bastioni nõuniku rollile, poja nimi/roll,
    sanktsioonistaatus täisnime järgi kontrollimata. Kes: M/AI.
32. **Anton Pinchuk** (`entities/people-deal-time/anton-pinchuk.md:171`) —
    TarMin U202000004 autori isik (isikunimi/elukoht), Pinchuk A.V.
    2005/2006 identiteet, FIPS algkirjed viiele registreeringule,
    Kommersant 2024 originaal 28,56% kohta, praegune osalus/roll.
    Kes: M/AI (et/ru).
33. **Daria Obukhova** (`entities/people-deal-time/daria-obukhova.md:116`)
    — isanimi/esineja bio (avaks ru-otsingu), sanktsioonivormi otsing
    võlgu, tööandja juriidiline isik + kas 2026 veel rollis, teine
    väljaanne. Kes: M/AI.
34. **Alexey Khitrov** (`entities/people-deal-time/alexey-khitrov.md:86`)
    — isanimi, seos Mikhail Khitroviga (allikas puudu), sanktsioonide
    koondnimekirja grep, SpeechPro US seis, ID R&D/Mitek tehingu
    algallikas. Kes: M/AI.
35. **Dmitry Markov** (`entities/people-deal-time/dmitry-markov.md:94`) —
    NIS GLONASS CEO lõpp + järglane, sanktsioonivormi kontroll võlgu,
    ERA-GLONASS roll, KvK VisionLabs B.V., Luxembourg Intema. Kes: M/AI.
36. **Alexander Ivanov** (`entities/people-deal-time/alexander-anatolyevich-ivanov.md:99`)
    — TAdviser presidiumi täpne sõnastus/kuupäev, Efremovi isanimi,
    Ostroum-Skobelev variandid, sanktsioonivormi kontroll võlgu. Kes: M/AI.
37. **Viktor Shlyapobersky** (`entities/people-deal-time/viktor-shlyapobersky.md:117`)
    — isanimi (E. lahti), praegune roll, TsNIIS labori järglane,
    Kryukov/Khegay/Zarubin/Beznosikov täisnimed RSL kirjest, nimetatud
    sertifitseerimisotsus (pole materjalis), sanktsioonivorm võlgu.
    Kes: M/AI.
38. **Alexander Khanin** (`entities/people-deal-time/alexander-khanin.md:91`)
    — MBZUAI külalisõppejõu algkinnitus, Polynome kliendid/rahastus/
    litsents, Kovalevi identiteet/roll, VisionLabs B.V. juhid (võlgu
    2026-12-13 alates), sanktsioonivorm võlgu. Kes: M/AI.

### Seadused / riistvara

39. **EU dual-use 2021/821** (`entities/laws-and-deals/eu-dual-use-reg-2021-821-technical-assistance-gap.md:145`)
    — Eesti Art. 8(4)/(5)/9 riiklikud meetmed + kogu strateegilise
    kauba seaduse teenuselitsentsi osad, teiste liikmesriikide Art. 8
    laiendused, kas Eestis on klastri nägudele tehnilise abi luba
    antud. Kes: M/AI.
40. **Eesti strateegilise kauba seadus §2(11)** (`entities/laws-and-deals/estonia-strategic-goods-act-section-2-11.md:122`)
    — Riigi Teataja elav tekst otse (ainult arhiivikoopia), komisjoni
    praktika/aastaaruanded: kas §2(11) inimõiguste alusel kunagi
    kasutatud (otsimata), DE AWV §§52a/b 2026 tekst, NL/FR võrdlused.
    Kes: M/AI (et/de).
41. **VoiceGrid** (`entities/hardware-tech/voicegrid.md:155`) — AVIS
    järgluse algallikas, ru nurk Protei/Citadel häälebioomeetria kohta
    (ainult en negatiivne), FinCEN/FBI algtekstid, nimetatud operaatori
    paigaldus. Kes: AI (ru/en), M.

### Ülesannete failide lahtised otsad (Fact)

- `tasks/TASKS-FOR-MUSE.md` — kõik 5 rida märkimata, sh aegunud:
  "verify seed stubs" (viimane stub täideti 2026-12-15 INDEX logi
  järgi — rida on vana, aga alles), side-docs nädalane ülevaatus,
  PLAN-CHANGELOG ajakohasus, hoiustamise manifest (Marguse heakskiit
  teisele koopiakohale). Kes: M, hoiustus Margus.
- `tasks/TASKS-FOR-OTHER-AIS.md` — keelesweepid 11/12 tehtud, **en
  tegemata**; lahti: ristviide sama tehing kahe keele vahel, sünonüümide
  kaart, riistvara SORM-1/2/3 tähendus, pre-SORM, already-implemented
  kaart, Nokia/Ericsson + Google/Android Theory tõendid vastu/poolt,
  leitud originaalide tõlge et/en, template v1.2 ettepanek. Kes: AI/M.

---

## Kiht 2 — Vb oluline (terad)

Väikesed detailid, mis võivad hiljem loeda. Kõik alles, märgistatult.

### Nimed ilma failita — 60 "no file yet" aliases-failis
`relations/aliases-synonyms.md` on terade põhiladu. Kõige kandvamad:
- **Protei õed**: Protey IT-Engineering (INN 7203447485, Bogdanova 40%),
  Protey Technologies/TL (INN 7802862459), mõlemad NEOS-ega sama aadress
  (rida 40–41); Vadim Sekeresh, SORM osakonna juht 2011, Likely =
  IT-Engineering direktor, tõestamata (rida 51).
- **Inimesed tuuma juures**: Maksim Kabanov (ST GD, EU isik 2903),
  Dmitry Gachko (EU 89, Q39), Sergey Ovchinnikov (EU 90, sünniaja
  konflikt EU 5.5.1955 vs OFAC 20.1.1980 — tsiteeri mõlemat),
  Mikhail Fomin (EU 91), Boris Korolev (Bastion asutaja, isa Sergei
  FSB — isa/poeg mitte segada), Severin Tarasov + Ella Perepechina
  (Comunitati kaudsed kasusaajad; Perepechina kohta avalikku tabamust
  ei leitud 2026-12-12).
- **Holdingud/omanikud**: IKS Holding (Citadel+Nexign kaasomanik
  ~2019–2022), MFI Soft (NN INN 5260146265), MegaFon (Nexign omanik),
  Rostelecom (51% ainult RTK Protei JV-st, MITTE NTC-st), MKAO NTKh,
  MWS AI, Garda group, FSB NTS.
- **Kliendid/kanalid ilma failita**: JSC Arna, Kazakhtelecom, Movitel,
  CN CEPLA, StarNet Moldova (LI valik litsentseeritud, sisselülitus
  tõestamata), Noor Albidaya/BitByte (Iraak), ALROSA Aikhal (ainult
  Reported), MTS (ainult tehinguaja inimesed, kõiki töötajaid ei
  profileeri), Mincom Cuba, Rostelecom Solar (ETECSA MoU 2025).
- **Uued terad 2026-12-19–22**: Eman Diab + Sam Jaber (Silat LinkedIn,
  roll ei-leitud en+ar), Kryukov Yu.S. + Khegay I.P. (2006 SORM
  käsiraamatu kaasautorid, täisnimed lahti), Efremov + Ostroum-Skobelev
  (Citadeli presidium, üks allikas), Polynome + Ivan Laptev, Konstantin
  Nikashov + Vitaly Potapov (ALOE), Ventura Digital Solutions,
  Basis/Bazis + RTK-TsOD, VL Solutions, NIS GLONASS, Mikhail Khitrov +
  Dmitry Dyrmovsky (STC), Alesya Mamchur (Rostelecomi pool, MITTE
  Protei inimene — varasem parandus).

### Do-not-merge hoiatused (Fact — need on failides kirjas, ära riku)
- STC Protei (NTC, INN 7825483961) ≠ STC TsRT/SpeechPro (7805093681);
  VoiceGrid on TsRT oma, mitte Protei.
- NEOS LLC ≠ NEOS GRUPP / AO NEOS / Nevos / Neos d.o.o.
- Protei Europa OÜ ≠ NTC Protei ≠ Jordaania PROTEI ≠ PROTEI.CO OÜ
  (põllumajandusfirma).
- Citadel (Moskva INN 9701012339) ≠ MFI Soft NN; Bastion ≠ IT Bastion
  ≠ Bastion Information Security OÜ (EE 16948250).
- Anton Pinchuk (NEOS 6%) ≠ TarMin U202000004 autor (tõestamata) ≠
  Pinchuk A.V. 2005/2006 (ainult initsiaalid) ≠ Kasahhi poksija.
- Maksim Kabanov ≠ Aleksandr Kabanov (EU isik 2569, Radiant-ek).
- Seligdar Gold ≠ nimetamata okt 2026 Sahha maardla ≠ ALROSA Aikhal.
- Movitel ≠ ETECSA (kaks eraldi Kuuba ust, DATYS kolmas).
- Fetisov Andrey Aleksandrovich ≠ korvpallur ≠ ECHR-i Fetisov;
  Ivanov Alexander Anatolyevich ≠ endine Rossvyazi juht (1999
  parandus failis).
- EU määrused: 2026/1708 (trio) ≠ 2026/2281 (Spetstekhnika) ≠
  2026/2846 (22. pakett) ≠ dual-use 2021/821 ≠ Eesti seadus.

### Nõrgad seosed, mis võivad kasvada (Likely/Theory, mitte Fact)
- **Theory**: Comunitat on holding-sõiduk, Digital Immortality nägu;
  Tarasovi seos sellega Theory.
- **Likely**: TENET INN identiteet; VoiceGrid→AVIS järglus;
  Shlyapobersky V.E. = 2005/2006 kaasautor; Khanini Polynome on
  VisionLabsist eraldi (korporatiivset seost pole leitud).
- **Guess ainult**: DATYS GAESA/ministeeriumi alluvus; Alexey ja
  Mikhail Khitrovi sugulus; Fetisovi Bastioni nõuniku roll
  (üks ahel, conf:weak).
- **Negatiivsed tulemused teradena** (dokumenteeritud vaikus, uurimine
  lahti): ühelgi similar-tech firmal pole dokumenteeritud Protei
  seost; Nexign-partneri väide on Likely conflation; Protei ST oma
  SORM toodet pole leitud; Afganistan/T2/Seligdar paigaldustel
  SORM moodulit pole dokumenteeritud. Need ei ole "pole olemas".

---

## Kiht 3 — Kaudne / praht (alles, märgistatult, ei kustuta)

1. **11 `_old_` koopiat** entities/ all (neos, ntc, protei-europa,
   spetstekhnika, comunitat, citadel, nexign, ntechlab, 3 sündmust;
   2026-12-13–15 stubid). Reegli järgi nähtavad koopiad, mitte praht
   kustutamiseks — aga lugemisel kasuta põhifaili, _old_ on ajalugu.
2. **Tühi kategooria** `entities/places-countries/` — ainult README,
   ühtegi koha/riigi faili, kuigi rel:place silte kasutatakse mujal
   (Seligdar, Afganistan, Kuuba). Kas täita (Kopli tn 81 on olemas
   mujal, `entities/places/` väljaspool seda baasi) või märkida
   teadlikult tühjaks. Kes: M otsus Margusega.
3. **Aegunud read aliases-failis**: vas-experts ja itglobalcom
   "no file yet" read on hilisemate ridadega asendatud (failid olemas
   2026-12-16/18), strateegilise kauba seaduse varane rida samuti.
   Alles ajaloo tõttu, aga lugeja peab teadma: kehtib hilisem rida.
4. **Seligdari kaks "Open questions" osa** ühes failis (rida 36 vana,
   rida 133 uuendatud) — loe uuendatut.
5. **Nõrgad/kaudsed entiteedid** (conf:weak/similar, kauge seos):
   Fetisov (weak), Clementvale (weak, kustutatud firma 2024),
   Argus-M/Kaisant (drooni-kommunikatsiooni naaber), GVG ja
   SearchInform (sama klass, Protei seos puudub), DATYS (partneri
   partner), VoiceGrid (2011 leht, teise STC toode), Khanin/Markov
   (similar-tech juhid). Alles hoida — klassikaart vajab neid — aga
   need ei ole Protei tuum.
6. **Korduvad lahtised otsad mitmes failis** (sama küsimus 2–3 kohas):
   Spetstekhnika omanik pärast 2025-12-31 (3 faili), Q39 VAS 70%
   (3 faili), Q46 Ovchinnikovi sünniaeg (2), Q36 FSF XML (2), 2022
   üleminek/250k laen (3), VisionLabs B.V. KvK (3), sanktsioonivormi
   kontroll (7 inimest). Üks vastus sulgeb mitu kohta korraga — seepärast
   top-ülesannetes eespool.
7. **relations.csv**: 144 rida, 16 rida nõrga/guess/theory
   confidence'iga — graafi kasutamisel ära loe neid faktiks.
8. **INDEX update-log** on pikk (2026-12-13–22 iga jooks) — ajalugu,
   mitte lugemisjärjekord; entiteetide seis on INDEX ülaosas.

---

## Kokkuvõte: küpsed vs poolikud

**Küpsed** (conf:direct/strong, algallikad loetud, lahtised otsad
detailid): Protei Europa, NTC Protei, NEOS, Spetstekhnika, Comunitat,
Citadel, VAS, Norsi-Trans, EU trio + Spetstekhnika + 22. pakett
sündmused, Andorra sündmus, Nursat, Seligdar, ITGLOBAL, Silat,
Afganistan, T2 Volga, mõlemad seadusefailid, Pinchuk, Ivanov.
**Poolikud** (conf:medium/similar/weak või üks ahel): ETECSA, Movitel,
TENET, Bastion, ALOE, DATYS, Clementvale, Fetisov, Obukhova, Khitrov,
Shlyapobersky, Nexign (väide+eitus), NtechLab/VisionLabs, Argus-M,
GVG, SearchInform, VoiceGrid, Markov, Khanin.
**Fact**: poolik ei tähenda vale — tähendab, et võtmefakt (omanik,
klient, registrikirje, sanktsioonivorm) on veel ühe allika kaugusel.

## Top ülesanded teistele AIdele (side-doc, mitte põhifaili otse)

1. **Sanktsioonivormi kontroll pakina**: OFAC/EU/UK koondnimekirjade
   grep 7 inimesele (Fetisov, Obukhova, Khitrov, Markov, Ivanov,
   Shlyapobersky, Khanin) + НЕОС kirillitsas + Balandina/Ivanova.
   Üks töö, sulgeb 8+ lahtist otsa. Enne seda ei kirjutata "unlisted".
2. **Spetstekhnika omanik pärast 2025-12-31** + protei-st.ru lugemine
   + Sigurd-Aity — sulgeb 3 faili võtmeküsimuse.
3. **Q39/Q46/Q36 pakk**: VAS ülejäänud ~70% EGRUL-ist, Ovchinnikovi
   sünniaeg Ukraina NSDC/GUR väljalt, EU FSF XML vs OJ.
4. **Registripakk**: Jordaania Silat, Kanada ALOE, Küpros SearchInform,
   Hollandi KvK VisionLabs B.V. (tasuline osa Marguse otsus),
   Delaware Lewes + ITGLOBAL CORP.
5. **Algtekstide pakk**: ComNews 2020-10-14 + MWC-23, Vedomosti
   Afganistan, protei.ru Movitel 2024-03, T2 pressiteade, WikiLeaks
   Nexign 2017 — igaüks ühe ahela asemel algallikaks.
6. **en keelesweep** (viimane tegemata) + ristviide sama tehing
   kahe keele vahel (tasks-failist).
7. **JSC Arna stub** + Kasahhi SORM õiguslik alus enne 2018 +
   Kuuba LI õiguslik alus — kolm väikest laws/counterparty faili.
