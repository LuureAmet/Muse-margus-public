# Registrite kaart — K81 / SORM uurimine

Marguse korraldus 2026-12-23: peale äriregistri on palju muid
registreid, kust infot saab; äriregister pole ainuke koht. See kaart
paneb kõik kohad ühte nimekirja: mis on juba kasutatud ja mida see
andis, ning mis on kasutamata ja millisele konkreetsele küsimusele
Protei/SORM klastri kohta iga register vastata saab.

Sildid: **Fact** = tõendatud meie materjalis või registri enda
kirjelduses; **Likely** = tõenäoline, aga kontrollimata;
**Theory** = oletus, mida register peaks kinnitama või ümber lükkama.
"Ei leitud" ainult koos meetodiga: kust, millal, milliste
nimevormidega otsiti. Registri vaikimine ei ole tõend, et asi puudub —
see on tõend, et registris seda kirjet ei ole.

Prioriteet: **P1** = teha kohe, tasuta ja vastab lahtisele küsimusele;
**P2** = teha järgmisena, vajab kontot/võtit või rohkem tööd;
**P3** = taust, kasulik konteksti jaoks.

---

## 1. Juba kasutatud registrid ja andmebaasid

### 1.1 Eesti äriregister (RIK)
- **Mida saab:** ettevõtte registrikaart, juhatus, osanikud,
  majandusaasta aruanded, tegelikud kasusaajad, registrikood.
- **Tasuta / konto:** põhivaade tasuta ilma kontota; detailne
  väljavõte ja aruanded tasulised või e-äriregistri kontoga.
- **Mida andis (Fact):** PROTEI EUROPA OÜ registrikood 14162440,
  asutatud 2016, 2 töötajat, 2025 käive 0; ühtegi Eesti operaatorit
  nimetatud kliendina ei ole — müük ei ole avalikult näha ega
  välistatud.
- **Piir:** äriregister näitab juriidilist kesta, mitte tegelikku
  tegevust, kliente ega raha liikumist. Üksinda ei tõenda midagi
  SORM-i kohta.

### 1.2 GLEIF (LEI register)
- **Mida saab:** Legal Entity Identifier, ettevõtte staatus,
  emaettevõtte seosed (ownership chain), CC0 litsents, API ilma
  võtmeta.
- **Tasuta / konto:** tasuta, konto pole vaja.
- **Mida andis (Fact, 2026-12-22):** PROTEI EUROPA OÜ LEI
  25490086V0SF48H8GM67, üksus ACTIVE, LEI registreering LAPSED,
  viimati uuendatud 2026-12-14, omandiahelat ei näidata. Rostelecomi
  LEI samuti LAPSED. Ülejäänud klastril LEI puudub selle meetodiga —
  see tähendab "LEI puudub", mitte "ettevõtet ei ole".

### 1.3 Companies House (Ühendkuningriik)
- **Mida saab:** UK ettevõtted, direktorid, PSC (tegelik kontroll),
  aruanded, likvideerimise ajalugu.
- **Tasuta / konto:** veebiotsing tasuta; API vajab tasuta võtit
  (ilma võtmeta 401, kontrollitud 2026-12-22).
- **Mida andis (Fact):** SEARCHINFORM LIMITED 07207261 kustutatud
  24.05.2016 — UK kest kinnitatud. Kandidaadid ALOE SYSTEMS LIMITED
  03733226 ja ITGLOBAL.US LTD 12386873 vajavad API-ga süvendamist.

### 1.4 OpenSanctions
- **Mida saab:** koondatud sanktsiooni-, PEP- ja kuriteonimekirjad,
  bulk-allalaadimine ilma kontota, masinloetav.
- **Tasuta / konto:** bulk tasuta (CC BY-NC); hostitud API tasuline,
  avaliku huvi võti võimalik.
- **Mida andis (Fact, 2026-12-22 bulk, 76 503 rida):** INN-järgi
  leitud Protey Spetstekhnika (9 nimekirja), Citadel, VAS Experts,
  Norsi-Trans, Bastion, Kaisant, Argus-M, STC/TsRT, Nexign, NtechLab,
  VisionLabs (ainult US CSL), Seligdar, DATYS, Itglobalcom Rus
  (ainult UA), IPJSC NTK. **NTC Protei ainult Ukraina NSDC
  nimekirjas, EL/OFAC rida puudub** — "UA-only" on tõendatud selle
  faili ulatuses. NEOS, Protei Europa ja Comunitat selles failis
  puuduvad — nimekirjas mitteolemine on tõendatud faili ulatuses.
- **Lahtine:** `default` andmestik (PEP/kuritegu) on veel grepimata.

### 1.5 ICIJ Offshore Leaks
- **Mida saab:** Panama/Paradise/Pandora paberite ettevõtted,
  ametnikud, vahendajad, aadressid; täis CSV tasuta.
- **Tasuta / konto:** tasuta, konto pole vaja.
- **Mida andis (Fact, 2026-12-22, kõik 6 CSV-d):** kinnitatud tabamusi
  ei ole. **Theory:** Protey Group Ltd. (Belize) osanik Faribay Ltd-s
  (BVI), aadress Larssen, Vilmsi 47 Tallinn, 2014 — seos Protei
  klastriga tõestamata, nimi võib olla kokkusattumus. NORSI Tallinna
  nimekaimud Likely eraldi ettevõtted.

### 1.6 Arquivo.pt
- **Mida saab:** Portugali veebiarhiiv täistekstiotsinguga — erinevalt
  Waybackist otsib lehe sisu, mitte ainult URL-i.
- **Tasuta / konto:** tasuta, konto pole vaja.
- **Mida andis (Fact, 2026-12-22):** "СОРМ"+Protei hinnanguliselt 9
  tabamust; Citadel+СОРМ 17, sh ctdl.ru tööpakkumine 2024;
  "Protei Europa" 5; Silat+Protei 56, enamasti müra.

### 1.7 Common Crawl
- **Mida saab:** kogu veebi crawl, CDX indeks URL-ide järgi,
  masinloetav, tasuta.
- **Tasuta / konto:** tasuta, konto pole vaja.
- **Mida andis (Fact, 2026-12-22 õhtu):** indeks oli suures osas maas,
  palju 504 vigu; 11 domeeni jäid kontrollimata — see ei ole
  negatiivne tulemus, kordamine on võlgu.

### 1.8 Patendid (Rospatent, Google Patents, Espacenet)
- **Mida saab:** leiutised, taotlejad, tehnilised kirjeldused.
- **Tasuta / konto:** põhiotsing tasuta.
- **Mida andis (Fact):** NTC Protei 2 patenti nummerdatud
  (RU651186C1 / RU2766437C1 kontekstis); SORM/LI patenti ei leitud
  RU+EN otsinguga — meetod: nime- ja märksõnaotsing Rospatentis ja
  Google Patentsis. **Logic-deduction:** pealtkuulamistehnoloogia
  patent on selles turus registrist väljas hoitud, vaikimine on
  tavaline ega tõenda, et tehnoloogiat ei ole.

### 1.9 Muud juba puudutatud kohad
- **Wayback Machine / CDX:** saidi ajaloo kuupäevad; CDX andis
  2026-12-22 ka 403, seega osaliselt blokeeritud.
- **RIPE / DNS / cert transparency (crt.sh jt):** üks sügav ring
  2026-12-12; crt.sh timeoutid mõnel domeenil jäid lahti.
- **RU agregaatorid (Checko, Rusprofile, List-Org, SBIS):** poolikult;
  üks live-lugemine tõendatud (Checko INN 7825483961 finantskaart).
  Süsteemset sama INN-i võrdlust mitmes agregaatoris + EGRUL
  algallikaga ei ole.
- **EUR-Lex, OFAC, EU OJ/FSF, UK FCDO, BIS:** sanktsioonitekstide
  algallikad, kasutatud üksikute kannete kontrolliks.
- **Operaatorite läbipaistvusaruanded (Telia, Elisa):** **Fact:**
  Fact: Telia läbipaistvusaruanne ütleb otse, et Eestis on otsese ligipääsu süsteem; kuni 2018 oli operaatoril täielik nähtavus ja logid operaatori juures, 2019 kadus nähtavus ilma seadusemuudatuseta. Likely: mehhanism on määruse nr 56 raamistik; Theory: selle rakendamine Telia puhul. Tarnijaid nimepidi avalikult ei nimetata.

---

## 2. Kasutamata registrid — Eesti

Iga juures: mida saab / tasuta? / konto? / konkreetne küsimus /
prioriteet.

### 2.1 Riigihangete register (riigihanked.riik.ee)
- **Saab:** kõik avaliku sektori hanked, pakkujad, võitjad, lepingud.
- **Tasuta, konto pole vaja** avalikuks otsinguks.
- **Küsimus:** kas PROTEI EUROPA OÜ või tema seotud isikud on kunagi
  pakkunud Eesti riigile telekomi-, IT- või turvatehnikat? Kas mõni
  Eesti asutus on ostnud pealtkuulamis- või DPI-tehnikat, mille
  tarnija nimi viitab klastrile?
- **Prioriteet P1** — otsene vastus "kas Eestis on müüdud" küsimusele
  avaliku sektori osas.

### 2.2 Kohtulahendid (riigiteataja.ee kohtulahendid, e-toimik avalik osa)
- **Saab:** jõustunud lahendid, menetluste avalikud andmed.
- **Tasuta, konto pole vaja** lahendite otsinguks; e-toimiku detail
  vajab sisselogimist.
- **Küsimus:** kas Protei Europa, tema juhatuse liikmed või seotud
  ettevõtted esinevad Eesti kohtuasjades — võlad, lepingud,
  töövaidlused, kriminaalasjad?
- **Prioriteet P1.**

### 2.3 Maksuameti võlglaste nimekiri ja maksukuulekuse andmed
- **Saab:** maksuvõla olemasolu ja suurus, käibe/töötajate koondandmed
  avalikus päringus.
- **Tasuta, konto pole vaja.**
- **Küsimus:** kas Protei Europa OÜ-l on maksuvõlg, kas tema
  deklareeritud käive ja töötajad klapivad aruandega (2025 käive 0)?
  Kas ettevõte on tegelikult uinuv kest?
- **Prioriteet P1.**

### 2.4 Majandustegevuse register (MTR) ja tegevusload
- **Saab:** tegevusalad, load, registreeringud reguleeritud aladel.
- **Tasuta, konto pole vaja.**
- **Küsimus:** kas Protei Europa või seotud ettevõtted omavad Eestis
  lube side-, turva- või strateegilise kauba alal? Luba oleks
  tugev signaal tegelikust tegevusest.
- **Prioriteet P1.**

### 2.5 Kaubamärgiregister ja Patendiamet (Eesti)
- **Saab:** Eestis registreeritud kaubamärgid, patendid,
  kasulikud mudelid, omanikud.
- **Tasuta, konto pole vaja.**
- **Küsimus:** kas "Protei" või klastri tootenimed on Eestis
  kaubamärgina kaitstud ja kelle nimel? Kaubamärgi omanik näitab,
  kes Eesti turul tegutseda kavatses.
- **Prioriteet P2.**

### 2.6 Kinnistusraamat
- **Saab:** kinnisvara omanikud, hüpoteegid, koormatised.
- **Osaliselt tasuline;** päring vajab tasu ja tuvastamist.
- **Küsimus:** kas Protei Europa või seotud isikute nimel on Eestis
  kinnisvara — kontor, ladu, serveriruum? Vilmsi 47 aadress ICIJ
  leiust vajab omaniku kontrolli.
- **Prioriteet P2** — tasuline, Marguse otsus.

### 2.7 Ehitisregister
- **Saab:** hooned, kasutusload, ehitusload, omanikud.
- **Tasuta põhivaade, konto pole vaja.**
- **Küsimus:** kas seotud aadressidel on registreeritud tehnilisi
  rajatisi, mis viitavad andmekeskusele või sideseadmetele?
- **Prioriteet P3.**

### 2.8 Liiklusregister (Transpordiamet)
- **Saab:** sõidukite omanikud päringuga.
- **Tasuline päring, vajab tuvastamist.**
- **Küsimus:** kas ettevõtte nimel on sõidukeid — tegevuse märk
  uinuva kesta vastu.
- **Prioriteet P3** — tasuline, nõrk signaal.

### 2.9 Strateegilise kauba komisjoni ja ekspordilubade andmed
- **Saab:** ekspordilubade statistika; üksikload enamasti mitteavalikud.
- **Avalik osa tasuta.**
- **Küsimus:** kas Eestist on antud lube kaheotstarbelise
  sidetehnika ekspordiks riikidesse, kus Protei tegutseb
  (Iraan, Kasahstan, Kuuba)? **Theory:** Eesti ettevõte võis olla
  ekspordikanal — register annab vähemalt koondpildi.
- **Prioriteet P2.**

### 2.10 Rahapesu andmebüroo ja sanktsioonide rakendamise teated
- **Saab:** sanktsioonide rikkumise teated, külmutatud varade
  koondinfo.
- **Tasuta.**
- **Küsimus:** kas Eestis on külmutatud klastriga seotud varasid või
  algatatud sanktsioonimenetlusi?
- **Prioriteet P2.**

---

## 3. Kasutamata registrid — Euroopa Liit

### 3.1 TED (Tenders Electronic Daily)
- **Saab:** EL-i riigihanked üle 143 000 €, võitjad ja pakkujad.
- **Tasuta, konto pole vaja** otsinguks.
- **Küsimus:** kas klastri ettevõtted on võitnud või pakkunud
  hankel mõnes EL riigis — eriti Andorra/Clementvale ja
  Comunitat Tech kontekstis?
- **Prioriteet P1.**

### 3.2 EUIPO (kaubamärgid ja disainid EL-is)
- **Saab:** EL kaubamärgid, omanikud, esindajad.
- **Tasuta, konto pole vaja.**
- **Küsimus:** kelle nimel on "Protei" kaubamärk EL-is ja millistes
  klassides (side, tarkvara, turva)? Omanik ja esindaja näitavad
  EL-i tegevuse keskpunkti.
- **Prioriteet P1.**

### 3.3 EPO Espacenet / European Patent Register
- **Saab:** Euroopa patendid, taotlejad, õiguslik staatus.
- **Tasuta, konto pole vaja.**
- **Küsimus:** kas klastril on Euroopa patentitaotlusi, mis näitavad
  tehnoloogia suunda ja taotleja juriidilist keha EL-is?
- **Prioriteet P2.**

### 3.4 EU Sanctions Map ja FSF andmebaas
- **Saab:** EL sanktsioonide masinloetav JSON, kannete põhjendused.
- **Tasuta, konto pole vaja.**
- **Küsimus:** täpne EL-i kannete sõnastus klastri kohta — kas
  põhjendus nimetab SORM-i, eksporti või omandisuhet? Põhjendus on
  tõend, mida saab tsiteerida.
- **Prioriteet P1** — JSON on juba teada, süstemaatiline väljavõte
  tegemata.

### 3.5 Tegelikud kasusaajad (BO registrid) EL riikides
- **Saab:** kasusaajad riigiti; ligipääs pärast 2022 kohtuotsust
  piiratud, ajakirjanikel/uurijatel võimalik põhjendatud huvi korral.
- **Segamini tasuta/tasuline, konto sageli vaja.**
- **Küsimus:** kes on Comunitat Tech (Andorra) ja Clementvale
  tegelikud kasusaajad? Kas ahel jõuab samade isikuteni nagu
  Venemaal?
- **Prioriteet P2.**

### 3.6 Äriregistrid EL riikides (BRIS kaudu)
- **Saab:** liikmesriikide registrite ühendotsing.
- **Põhiandmed tasuta.**
- **Küsimus:** kas klastril on tütar- või sõsarettevõtteid teistes
  EL riikides peale Eesti ja Andorra?
- **Prioriteet P2.**

---

## 4. Kasutamata registrid — Venemaa

### 4.1 EGRUL (ühtne juriidiliste isikute register, FNS)
- **Saab:** ettevõtte registrikaart, asutajad, direktor, aadress,
  tegevusalad, likvideerimine.
- **Tasuta väljavõte veebis;** täisvorm piirangutega.
- **Küsimus:** iga klastri INN-i algallika kaart — asutajad ja
  direktorid täpselt, mitte agregaatori ümberjutustus. Meie materjalis
  korduvalt "EGRUL form owed" — see on suurim üksik võlg.
- **Prioriteet P1.**

### 4.2 FNS maksuteenistuse avatud andmed ja võlglased
- **Saab:** maksuvõlad, töötajate arv, tulud koondandmetena.
- **Tasuta.**
- **Küsimus:** millised klastri ettevõtted on tegelikult aktiivsed
  (töötajad, käive) ja millised kestad?
- **Prioriteet P2.**

### 4.3 Arbitraažikohtud (kad.arbitr.ru) ja üldkohtud (sudact, GAS)
- **Saab:** kohtuasjad, pooled, summad, lahendid.
- **Tasuta, konto pole vaja.**
- **Küsimus:** kellega klastri ettevõtted kohtus käivad — operaatorid,
  riigiasutused, tarnijad? Kohtuasja poolte nimekiri on klientide
  ja partnerite kaart, mida mujalt ei saa.
- **Prioriteet P1.**

### 4.4 Riigihanked (zakupki.gov.ru, EIS)
- **Saab:** hanked, võitjad, lepingud, hinnad.
- **Tasuta, konto pole vaja** avalikuks otsinguks.
- **Küsimus:** millised Venemaa operaatorid ja asutused on ostnud
  Protei/Citadel/VAS seadmeid ja mis hinnaga? See on SORM-i
  paigalduste otsene jälg.
- **Prioriteet P1.**

### 4.5 Rospatent süvendatult + FIPS
- **Saab:** patendid, kaubamärgid, tarkvararegistreeringud.
- **Põhiotsing tasuta.**
- **Küsimus:** klastri tarkvararegistreeringud (arvutiprogrammide
  register) — tootenimed ja autorid, mida patendiotsing ei näita.
- **Prioriteet P2.**

### 4.6 Roskomnadzori ja sideameti load
- **Saab:** sideoperaatorite ja seadmete sertifikaadid, Yarovaya
  seaduse rakendusnimekirjad.
- **Osaliselt avalik.**
- **Küsimus:** millised seadmed on sertifitseeritud SORM-i
  nõuetele vastavaks ja kelle toodetena? Sertifikaat seob toote ja
  tootja ametlikult.
- **Prioriteet P2.**

---

## 5. Kasutamata registrid — rahvusvahelised

### 5.1 OpenCorporates
- **Saab:** 200M+ ettevõtet paljudest riikidest ühes otsingus.
- **Veeb tasuta; API tasuline / avaliku huvi võti.** Meie test:
  API 401 ilma võtmeta.
- **Küsimus:** klastri ettevõtted riikides, mida me pole vaadanud —
  Küpros, BVI, Belize, Araabia Ühendemiraadid?
- **Prioriteet P2.**

### 5.2 OCCRP Aleph
- **Saab:** lekete, registrite ja dokumentide koondotsing
  uurimisajakirjanikele.
- **Ligipääs vastuoluline; API 401 ilma võtmeta** (kontrollitud
  2026-11-19). Taotlus võimalik.
- **Küsimus:** kas Alephis on klastri kohta dokumente, mida avalik
  veeb ei näita?
- **Prioriteet P2** — vajab taotlust, Marguse otsus.

### 5.3 Wikidata SPARQL
- **Saab:** struktureeritud seosed isikute ja ettevõtete vahel.
- **Tasuta, konto pole vaja.**
- **Küsimus:** kas klastri isikud/ettevõtted on Wikidatas ja milliste
  seostega? Nõrk allikas, aga hea ristkontroll.
- **Prioriteet P3.**

### 5.4 SEC EDGAR (USA)
- **Saab:** börsiettevõtete aruanded, riskikirjeldused, omandisuhted.
- **Tasuta, konto pole vaja.**
- **Küsimus:** kas mõni USA börsiettevõte nimetab aruandes klastri
  tarnija või kliendina? Eriti Rostelecomi ja MTS-i ADR ajalugu.
- **Prioriteet P3.**

### 5.5 Offshore lekete muud baasid
- **Saab:** ICIJ kõrval ka muud lekkeandmestikud ajakirjanduslikes
  baasides.
- **Segamini.**
- **Küsimus:** Protey Group Ltd. (Belize) ja Faribay Ltd. (BVI)
  ahela jätk — kes on direktorid ja aktsionärid täpselt?
- **Prioriteet P2.**

### 5.6 Sanktsioonide algallikad süvendatult (OFAC, UK FCDO, BIS Entity List)
- **Saab:** kannete täistekst ja põhjendus.
- **Tasuta.**
- **Küsimus:** kas ükski kanne nimetab põhjenduses SORM-i või
  pealtkuulamist otsesõnu? Seni teada: Protei/Nexign ei ole
  sanktsioneeritud SORM-i põhjendusel — see tuleb iga nimekirja
  põhjendusest üle kontrollida, mitte oletada.
- **Prioriteet P1.**

---

## 6. Kasutamata registrid — tehnilised

### 6.1 RIPE / IP registrid ja ASN andmed
- **Saab:** IP plokid, ASN, võrgu omanik, kontaktid.
- **Tasuta.**
- **Küsimus:** millised võrgud kuuluvad klastri ettevõtetele ja
  kas nende infrastruktuur ulatub Eestisse või EL-i?
- **Prioriteet P2.**

### 6.2 Certificate Transparency (crt.sh, Cert Spotter)
- **Saab:** domeenide sertifikaadid, alamdomeenid, ajalugu.
- **Tasuta.**
- **Küsimus:** klastri domeenide täiskaart — alamdomeenid näitavad
  sisemisi süsteeme (VPN, test, kliendiportaalid). 2026-12-12 ringi
  timeoutid lõpetada.
- **Prioriteet P2.**

### 6.3 DNS ajalugu (passiivne DNS)
- **Saab:** domeeni ajaloolised IP-d ja seosed.
- **Osaliselt tasuline.**
- **Küsimus:** kas Protei Europa domeen või seotud domeenid on
  kunagi osutanud Eesti serveritele?
- **Prioriteet P3.**

### 6.4 ETSI TC LI ja 3GPP liikmed
- **Saab:** standardiorganisatsioonide liikmete nimekirjad,
  töörühmade osalejad.
- **Liikmete nimekiri avalik.**
- **Küsimus:** kas klastri inimesed või ettevõtted osalevad
  pealtkuulamisstandardite (ETSI LI) töös? Osalus näitab, kes
  reegleid kirjutab.
- **Prioriteet P2.**

### 6.5 Operaatorite läbipaistvusaruanded süvendatult
- **Saab:** Telia, Elisa, Tele2 ja teiste operaatorite aruanded
  riigipäringute ja otsese ligipääsu kohta.
- **Tasuta, avalikud PDF-id.**
- **Küsimus:** millal täpselt Eesti süsteem muutus (2019) ja kas
  mõni aruanne nimetab tarnijat või tehnoloogia tüüpi? Archeri
  leid: Telia ütleb otsese ligipääsu otse välja — kõigi aastate
  aruanded järjest läbi lugeda.
- **Prioriteet P1.**

### 6.6 Näituste ja konverentside osalejate nimekirjad
- **Saab:** MWC, ISS World, Milipol jm osalejad ja esinejad.
- **Osaliselt avalik.**
- **Küsimus:** kus klastri ettevõtted oma tooteid müüvad ja kellega
  samas ruumis? ISS World on pealtkuulamistehnoloogia peamine
  müügikoht.
- **Prioriteet P3.**

### 6.7 Töökuulutuste arhiivid
- **Saab:** hh.ru, LinkedIn, ettevõtete karjäärilehed arhiivides
  (Arquivo.pt kaudu juba üks leid: ctdl.ru 2024).
- **Tasuta otsing.**
- **Küsimus:** milliseid oskusi ja tooteid klaster värbab — töökuulutus
  nimetab tehnoloogia, mida turundus varjab.
- **Prioriteet P2.**

---

## 7. Kokkuvõte — järjekord

**P1 kohe, tasuta:** Eesti riigihanked, kohtulahendid, Maksuameti
võlglased, MTR/tegevusload; TED, EUIPO, EU Sanctions Map JSON;
EGRUL algkaardid, kad.arbitr kohtuasjad, zakupki hanked;
sanktsioonipõhjenduste täistekstid; operaatorite aruanded kõigi
aastate kaupa.

**P2 järgmisena:** kaubamärgid Eestis, kinnistusraamat (tasuline,
Marguse otsus), ekspordiload, BO registrid, BRIS, FNS andmed,
Rospatent tarkvararegister, sertifikaadid, OpenCorporates,
Aleph taotlus, offshore ahela jätk, RIPE, CT lõpetamine,
ETSI/3GPP liikmed, töökuulutused.

**P3 taust:** ehitisregister, liiklusregister, Wikidata, SEC EDGAR,
passiivne DNS, näituste nimekirjad.

**Logic-deduction:** ükski register üksi ei tõenda SORM-i kasutamist.
Tõend tekib ahelast: register näitab ettevõtte ja omaniku, hankeregister
näitab ostja, kohturegister näitab partnerid, sertifikaat näitab
toote otstarbe, operaatori aruanne näitab süsteemi olemasolu.
Äriregister on selle ahela esimene lüli, mitte ainuke koht.
