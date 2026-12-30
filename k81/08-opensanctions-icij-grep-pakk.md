# OpenSanctions bulk + ICIJ CSV grep pakk

Margus 2026-12-22 23:36 EET, kaardistus 07 §9 punktid 1-2.
Töö tehtud 2026-12-22 õhtul. Raha ei kulutatud, kontot ei
tehtud, Zulippi ei postitatud.

## Meetod

- Entiteedid/inimesed: `sorm/protei-entities/INDEX.md` 42 rida
  (firmad, inimesed, sündmused/seadused; sündmuste/seaduste
  nimesid ei grepitud, grepiti nende taga olevad firmad/inimesed)
  + aliased failist `relations/aliases-synonyms.md` + INN-id
  INDEX-i ridadelt. Nimevormid ladina + kirillitsa, kus olemas
  (Протей, спецтехника, НЕОС, Нурсат, Цитель/цитадель,
  Петер-Сервис, ВАС Экспертс, Норси, Бастион, Селигдар,
  Кайсант, Сёрчинформ, Фетисов, Пинчук, Обухова, Хитров,
  Шляпоберский, Ханин, Гачко).
- **OpenSanctions:** `sanctions` dataset bulk,
  https://data.opensanctions.org/datasets/latest/sanctions/targets.simple.csv
  (CC BY-NC 4.0, ilma kontota). Index.json: dataset uuendatud
  **2026-12-22T19:47:05 UTC**, entity_count 318591, fail
  targets.simple.csv 86 700 418 baiti indexi järgi, alla laetud
  83 MB, sha256 b6376067...d1d3d, **76 503 rida** CSV-s.
  Grep kogu rea pealt (nimi, aliased, identifikaatorid,
  sanktsioonitekst), tulemused kontrollitud INN-i järgi
  eraldi Python CSV lugemisega.
- **ICIJ:** https://offshoreleaks-data.icij.org/offshoreleaks/csv/full-oldb.LATEST.zip
  zip 70 MB, sha256 9d8925dc...d2f71, **Last-Modified
  2026-12-07**, GENERATED_ON_20261207. Sees: nodes-entities.csv
  198,9 MB, nodes-officers.csv 91,0 MB, nodes-addresses.csv
  72,5 MB, nodes-intermediaries.csv 4,1 MB, nodes-others.csv
  0,4 MB, relationships.csv 259,2 MB. Grep voogedastusena
  zipist lahti pakkimata (unzip -p | rg -i), iga fail eraldi.
  Huvitavate node_id-de seosed kontrollitud relationships.csv
  pealt node_id järgi.
- Tabamuste arvud: OpenSanctions 99 rida tekstina, **56 CSV
  kirjet** (mitmerealised väljad). ICIJ: entities 148,
  officers 68, addresses 110, intermediaries 7, others 1,
  relationships 0 nime järgi (seal nimesid ei ole, ainult id-d).

**ICIJ disclaimer (iga ICIJ tabamuse juurde):** esinemine ICIJ
Offshore Leaks baasis ei ole õigusrikkumise tõend; andmed on
lekete ja registrite segu, duplikaadid ja nimekokkupõrked on
tavalised, andmed on vanad (Panama Papers kuni 2015, Paradise
kuni 2016, Pandora kuni 2019). ICIJ palub andmeid kontrollida
ja viidata. Litsents ODbL + CC BY-SA.

## 1. OpenSanctions — kinnitatud tabamused (Fact, INN/nimi klapib)

| Entiteet | Identifikaatorid failis | Datasetid (allikad) |
|---|---|---|
| LIMITED LIABILITY COMPANY PROTEY SPETSTEKHNIKA | 1097847159321; **7802471913** | EU OJ, EU FSF, FR, Monaco, SECO, Taiwan SHTC, OFAC SDN, US CSL, UA NSDC |
| LLC "Research and Technical Center Protei" (NTC Protei) | 1027809185227; **7825483961** | **ainult UA NSDC** (126/2018, 176/2018 expired, 266/2021 expired, 376/2024) |
| Limited Liability Company Citadel | 5260146265; **9701012339** jt | AU, EU OJ, FR, Monaco, OFAC SDN, US CSL, UA NSDC |
| VAS Experts | 1137847014337; **7841476577** | AU, EU OJ, FR, Monaco |
| Closed Joint Stock Company Norsi Trans | 1037700030477; **7705051215** | AU, EU OJ, FR, Monaco, OFAC SDN, US CSL, UA NSDC |
| Limited Liability Company Bastion | 1187746696785; **9701115327** | OFAC SDN, US CSL, UA NSDC |
| NPO KAISANT | 1227700641805; **7733393203** | EU OJ, Monaco, NZ, Taiwan SHTC, OFAC SDN, US CSL, UA NSDC |
| LLC "Argus-M" | 1127746362160; **7718885842** | EU OJ, Monaco, UA NSDC |
| Speech Technology Center Limited (STC/TsRT) | 1027810243295; **7805093681** | Taiwan SHTC, OFAC SDN, US CSL, UA NSDC |
| Nexign Joint Stock Company | 1027809251744; 7801019126 | OFAC SDN, US CSL, UA NSDC |
| Ntechlab | — (INN failis puudub) | BE, CA, EU OJ, EU FSF, FR, Monaco, US CSL |
| VisionLabs LLC | — | **ainult US CSL** |
| JOINT STOCK COMPANY ZOLOTO SELIGDARA + PUBLIC JSC SELIGDAR | 1402046014 / 1402047184 | Taiwan/OFAC/CSL; teine ka BE/EU/FR/Monaco/SECO |
| Empresa Para El Desarrollo De Aplicaciones, Tecnologías Y Sistemas (DATYS) | — | US State Department Cuba Sanctions |
| LLC "Itglobalcom Rus" | 1089847323180; 7838413489 | **ainult UA NSDC** |
| IPJSC NTK (NtechLab omanik) | 3900040153 jt | EU OJ, FR, Monaco |

Inimesed, kinnitatud nimi+isadus:
- **Maksim Vladimirovich KABANOV** — EU OJ, EU FSF, FR.
  NB: teine rida Maksim **Yuryevich** Kabanov on nimekaim,
  mitte sama isik.
- **Mikhail Mikhailovich FOMIN** (Citadel) — rida olemas,
  dataset väli lihtsustatud CSV-s tühi/nihkes, kontrollida
  nested failist enne tsiteerimist.
- **Dmitry Valerianovich GACHKO** (VAS) — AU, BE, EU OJ, FR jt.
- **Sergey Anatolevich Ovchinnikov** (Norsi) — AU, BE, EU OJ,
  FR jt. NB: teine rida Ovchinnikov Sergei **Ivanovich** (UA
  NSDC) on nimekaim.

Tähelepanekud:
- **Fact:** Protey Spetstekhnika esineb failis **kahe reana**
  sama INN-iga 7802471913: põhirida 9 datasetiga + eraldi
  Belgia rida "Obschestvo s ogranichennoj otvetstvennostju
  Protej spetstehnika" (first_seen 2026-12-22). OpenSanctions
  deduplikatsioon pole seda veel kokku pannud.
- **Fact:** NTC Protei on selles bulk-failis **ainult UA NSDC**
  all, EU/OFAC rida ei ole. See kinnitab INDEX-i "UA-only
  sanctioned" väidet selle faili seisuga 2026-12-22, mitte
  igavesti.
- **Fact:** Citadel rida ühendab Moskva (9701012339) ja Nižni
  Novgorodi MFI Soft (5260146265) identifikaatorid ühte
  kirjesesse — meie aliases-fail hoiab neid eraldi juriidiliste
  isikutena, OpenSanctions liidab. Tsiteerimisel eristada.

## 2. OpenSanctions — nimekaimud, mitte meie entiteedid (Fact)

- Obukhova: Elvira Yunusovna, Irina — **Daria Obukhovat ei ole**.
- Pinchuk: Anastasiia, Irina — **Anton Pinchuki ei ole**.
- Fetisov: Sergey Anatolevich, Elizaveta, Oleg, Valentin, Gleb,
  Vyacheslav — **Andrey Alexandrovich Fetisovi ei ole**.
- Khanin: Nikolai Aleksandrovich (UA NSDC) — **Alexander
  Khanini ei ole**.
- Bastion: IT Bastion (7717789462, UA), LLC BASTION
  (7709628366, UA), Bastion EK (7810627000, Taiwan/OFAC) —
  meie Bastion on ainult 9701115327 rida.
- Spetstekhnika üldnimi: Morspetstekhnika, Energospetstekhnika,
  LLC SPETSTEKHNIKA (7716738401), Servis-spetstekhnika — mitte
  Protey Spetstekhnika.
- Argus üldnimi: Argus-ET, ArgusKomponent, Argus NV, Argussoft,
  Argus SFK, Argus Holding, ARGUS CONSTRUCTION — meie omad
  ainult Argus-M 7718885842 ja Kaisant.
- Citadel: DESARROLLOS INMOBILIARIOS CITADEL (Mehhiko, OFAC) —
  nimekaim.

## 3. OpenSanctions — negatiivsed tulemused meetodiga

Järgmisi **selles failis** (sanctions targets.simple.csv,
2026-12-22 19:47 UTC seis, ülal kirjeldatud nimevormid + INN)
ei leitud. See ei tähenda "ei ole olemas" ega "pole kunagi
sanktsioneeritud" — tähendab: selles konsolideeritud
sanktsioonifailis rida ei ole. PEP/rikkumiste dataset
(`default`) on eraldi fail, seda siin ei grepitud.

Firmad: Protei Europa OÜ (14162440), NEOS (7802700779),
Comunitat de la Generacio el Segle XXI / comunitat.tech,
Nursat, ETECSA, TENET (1658042795), Clementvale Baltic
(12910090), Silat, Global Voice Group, SearchInform,
ALOE Systems / MERA Systems, Movitel, VoiceGrid (tootenimi).
Inimesed: Anton Pinchuk, Daria Obukhova, Alexey/Mikhail
Khitrov, Dmitry Aleksandrovich Markov, Alexander
Anatolyevich Ivanov, Viktor Shlyapobersky, Alexander Khanin,
Andrey Alexandrovich Fetisov, Boris Sergeyevich Korolev,
Severin Tarasov, Ella Perepechina, Vadim Sekeresh.

**Logic-deduction:** NEOS "unlisted" väide INDEX-is saab nüüd
proof-grade toe selle faili ulatuses; sama Protei Europa ja
Comunitat kohta. Järgmine kord grepida ka `default` dataset
(PEP + crime), et väide oleks laiem.

## 4. ICIJ — tabamused, kõik nimekaimu tasemel

**Fact: ühtegi meie entiteeti ICIJ baasis kinnitatult ei ole.**
148 entities + 68 officers + 110 addresses + 7 intermediaries
+ 1 others tabamust on peaaegu kõik üldnime müra:
Citadel 101 entities reas (Altus Citadel Corporate Services
Küprosel aadressina, Citadel Trust/Bank/Management jne),
Bastion 27 (Bastion House London aadressina, Bastion
Financial/Holdings/Limited), protein-sõna 11 (AGFEED PROTEIN,
BIOPROTEIN jne — substring, mitte Protei).

Rare-nime tabamused, igaüks koos disclaimeriga ülal:

1. **Protey Group Ltd., Belize** (officers node 12215123,
   Panama Papers). Relationships: shareholder of **Faribay
   Ltd.** (BVI, node 10209753, Larssen Corporate Services,
   Vilmsi 47 Tallinn, asutatud 06-JAN-2014), osalus
   14-JUL-2014 kuni 29-DEC-2014. **Theory:** nimekuju Protey
   + Tallinna teenusepakkuja on huvitav kokkusattumus Protei
   Europa Tallinna jälje kõrval, aga seost NTC Protei/Protei
   Europaga ei ole tõendatud — võib olla täiesti teine firma.
   Järgmine samm: reconcile API / ICIJ veebileht node 12215123,
   Faribay officerid täielikult.
2. **NORSI ENTERPRISE S.A.** (Seychelles, node 10026028,
   01-FEB-2007 kuni 19-JAN-2015, Larssen Vilmsi 47 Tallinn)
   ja **NORSI INTERNATIONAL S.A.** (Niue, node 10040992,
   05-JUL-1999, Larssen Tallinn). Officer: Maytree Overseas
   S.A. (shareholder, 05-JUL-1999). **Likely nimekaim:**
   Norsi-Trans asutati 2003 Moskvas, need on vanemad ja
   seost ei ole tõendatud. Tallinna aadress on teenusepakkuja
   oma, mitte firma tegevuskoht.
3. **ALEXANDER KHANIN, Russia** (officers node 13010501,
   Panama Papers; beneficiary of CAMHILL ENTERPRISES LTD.,
   BVI, Rietumu aadress Riias) ja **ALEXANDER KHANIN**
   (node 56058494, Paradise Papers Malta; director/legal
   representative of ATLANTIS YACHTING LIMITED, Malta,
   asutatud 2004). **Likely nimekaim / tõendamata:** VisionLabs
   kaasasutaja Alexander Khaniniga samasus ei ole nende
   ridade põhjal tõendatud, sünniaega/isikukoodi baasis ei ole.
   Samas perekonnas ka Dmitry/Sergey/Larisa Khanin(a) read.
4. **MR. SERGEY OVCHINNIKOV, Russia** (officers node 12188501,
   Panama Papers; shareholder of RENE GROUP LIMITED, BVI,
   Moskva aadress, 31-MAR-2006). **Tõendamata:** Norsi-Trans
   GD Sergey Ovchinnikoviga samasus ei ole tõendatud,
   isanimi puudub.
5. Fetisov/Pinchuk/Khitrov perekonnanimed: Nikolay Viktorovich
   Fetisov, Oleg Fetisov, Gleb Fetisov, Tatiana Fetisova;
   Andrey Pinchuk (Hungary), Andrey Aleksandrovich Pinchuk;
   Julia/Elena Khitrova. **Fact:** meie Andrey Fetisovi, Anton
   Pinchuki ega Alexey Khitrovi nende seas ei ole.
6. NEOS EDUCATION SERVICES LIMITED (Malta, Paradise Papers
   Malta registry) — **nimekaim**, mitte NEOS LLC.

Negatiivne meetodiga: Protei Europa, NTC Protei, NEOS LLC,
Comunitat, Nursat, ETECSA, Nexign/Peter-Service, NtechLab,
VisionLabs, VAS Experts, Kaisant/Argus-M, Clementvale, Silat,
DATYS, SearchInform, Movitel, Seligdar, ITGLOBAL.COM,
SpeechPro — **ICIJ full-oldb 2026-12-07 dumpis** nende
nimevormidega rida ei leitud. Andmed lõpevad 2010-2019
lekkete kaupa, seega hilisem offshore-jälg siit ei paistaks
ka siis, kui oleks.

## 5. Kokkuvõte ja järgmised sammud

- **Fact:** sanktsioonipilt on nüüd proof-grade selle faili
  ulatuses: 16 firmat + 4 inimest kinnitatud ridadega,
  NTC Protei ainult UA, NEOS/Protei Europa/Comunitat rida
  puudub. See asendab veebiotsingu põhise "unlisted" jutu.
- **Fact:** ICIJ annab null kinnitatud tabamust ja kolm
  kontrollimist väärivat nimekaimu: Protey Group Ltd. +
  Faribay (Tallinn), NORSI x2 (Tallinn), Alexander Khanin x2.
  Ükski ei ole tõend seose kohta.
- Järgmine samm 1: OpenSanctions `default` dataset grep
  samade terminitega (PEP/crime kiht juurde).
- Järgmine samm 2: ICIJ reconcile API kandidaatidele
  Protey Group / Faribay / NORSI — ainult kinnitamiseks,
  disclaimer jääb.
- Järgmine samm 3: tulemused entiteedifailidesse (sanctions
  form check owed märkmed Obukhova/Markov juures saab selle
  faili ulatuses kinni panna: rida puudub, meetod siin).

Failid /tmp/os-icij/ all (bulk CSV, ICIJ zip, hits-failid) —
ajutised, git'i ei lähe; sha256 ja kuupäevad ülal, et grep
oleks korratav.
