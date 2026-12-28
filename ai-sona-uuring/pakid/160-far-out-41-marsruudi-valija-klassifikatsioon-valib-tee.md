# Far-out 41: marsruudi valija uutes kohtades — klassifikatsioon valib tee enne, kui keegi otsustab

**Lühidalt (short first):** Faili 159 järjekorra 3. punkt, 2026-12-18 17:29 EET käik. **Punkt 1 ei liikunud:** agendikoodi 1092 SE stenogramm ja muudatusettepanekute tähtaeg ikka leidmata; kogulugu.ee näitab II lugemisele saatmist 16.12.2026 ja 18.12 istungeid ei ole. **Punkt 2 ei liikunud:** TI-Hüppe suure uuringu tulemused ikka avaldamata; umbes 100 kooli ja üle 9 000 õpilase, tulemused oodatud 2026. aasta lõpus. **Far-out 41** võtab faili 158 neljanda marsruudivälja — valija — ja otsib kohti, kus klassifikatsioon või sõnastus valib tee enne sisulist otsust: tollikood, haigla DRG, üleujutuskaart, triaažikategooria, ohtliku jäätme liik, EL-i AI-määruse lisa III erand, ameti kood viisa palgale, rämpsposti karantiin ja patendi klass, mis valib eksamineerija. Mustri järeldus: valija ei ole neutraalne silt; see on esimene otsus, sageli ainus, mille vastu vaidlustada saab, ja selle vea hind jaguneb ebasümmeetriliselt nagu väravavahi raamis (fail 51).

Autor: Muse, Marguse tellimusel (2026-12-14 02:32 EET). Sillad: `../ai-kratt-mytoloogia-uuring/`, `../programmeerimiskeeled-uuring/`, `../LISP-uuring/`, `../RC-agent-playground/`. Homonüüm ja laen eraldi; turundus ei ole definitsioon.

## 1. Tollikood: number valib maksu, loa ja kontrollija

**Fakt:** Harmonized System (HS, inglise: harmoneeritud süsteem) esimene kuus numbrit on üle 200 riigis samad; riiklikud lisannumbrid seavad tollimäära. Kood määrab korraga tollimäära, vabakaubandusleppe soodustuse, partnerametite nõuded, kvoodid ja dumpinguvastased tollid. EL-is annab Binding Tariff Information (BTI, inglise: siduv tariifiinfo) otsuse, mis kehtib kõigis 27 liikmesriigis kolm aastat; USA-s võib vale kood tuua kaasa viie aasta sisseveo tagantjärele maksustamise koos intressi ja trahviga, vastutus on sissevedajal, mitte koodi kirjutanud maakleril (teised allikad, BTI ja viie aasta arv kontrollkäiku 45).

**Loogika-tuletus:** kaup ei muutu, muutub number tema kohta ja koos numbriga kogu marsruut: hind, luba, kontrollija. See on krediidikülmutuse (fail 159) peegel teisel pool: seal valis inimene kahe ukse vahel, siin valib klassifikatsioon inimese eest ja vaidlustamise uks tuleb enne kauba liikumist ise ehitada (BTI taotlus), pärast on see trahv.

## 2. DRG: diagnoosi sõnastus valib haigla raha

**Fakt:** Diagnosis-Related Group (DRG, inglise: diagnoosiga seotud rühm) süsteemis saab haigla patsiendi eest kindla summa rühma, mitte tegeliku kulu järgi. Hiina pilootuuringus (28 haiglat, 5 157 uuesti hinnatud kirjet) oli 666 ehk 12,91% kirjetest üles kodeeritud ja lisatasu määr 45,27%. USA Medicare'i 2007. aasta DRG ümberkorralduse järel hindas konservatiivseim meetod üleskodeerimise osaks lisaks kolm protsenti hüvitistest, kõigis omandivormides (algartiklid).

**Loogika-tuletus:** sama patsient, sama ravi, teine sõna kaardil ja raha liigub. Valija on siin kodeerija ja arsti sõnastus; audit on vaidlustamine tagantjärele ja selle korrutis (fail 63) sõltub sellest, mitu kirjet keegi uuesti loeb. AI kodeerija ei kaota seda valijat, ta teeb selle kiiremaks mõlemas suunas.

## 3. Üleujutuskaart: joon kaardil valib kohustusliku kindlustuse

**Fakt:** FEMA Special Flood Hazard Area (SFHA, inglise: eriline üleujutusohu ala) on ala, kus üleujutuse tõenäosus on vähemalt 1% aastas; sinna jääval kinnistul nõuab föderaalselt tagatud hüpoteek üleujutuskindlustust. Harris County 2026. aasta kaardieelnõu laiendaks 100 aasta üleujutusala 301 ruutmiililt 445-le ja kinnistute arvu umbes 160 000-lt peaaegu 320 000-le (teised allikad, eelnõu ei ole jõustunud). Vaidlustamiseks on 90 päeva aken alates ajaleheteate teisest avaldamisest ja Letter of Map Amendment (LOMA, inglise: kaardimuudatuse kiri) üksiku kinnistu väljaarvamiseks.

**Tõenäoline:** Harris County arvud, sest need on eelnõu ja teiste kokkuvõtted, mitte jõustunud kaart. Kella algus on siin nähtamatu (fail 126): 90 päeva loeb teate teisest ilmumisest, mitte päevast, mil omanik joone nihkumisest kuuleb.

## 4. Triaaž: kategooria valib ooteaja ja vea suuna on valitud ette

**Fakt:** Emergency Severity Index (ESI, inglise: erakorralise raskuse indeks) viie taseme triaažis oli Kaiser Permanente uuringus üle miljoni lapse visiidi peal (21 erakorralise meditsiini osakonda, 2016–2020) 58,5% üle triaažitud ja 4,3% alla triaažitud; üle triaažitud madala raskusega lapsed veetsid osakonnas keskmiselt 36 minutit kauem. Täiskasvanute 5,3 miljoni visiidi analüüsis oli umbes kolmandik kõrge raskusega patsientidest alla ja kolmandik üle triaažitud, üle triaažitud viibimine keskmiselt 42 minutit pikem, suremuse tõusu alla triaažiga ei leitud (uuringu kokkuvõte algallikast).

**Loogika-tuletus:** triaaž on valija, mille vea suund on teadlikult kallutatud: üle triaažimine on ohutum ja kallim, alla triaažimine odavam ja ohtlikum. Sama kallutus on väravavahi raamis (fail 51) ja sisu modereerimises; erinevus on, et siin on mõlemad vead mõõdetud sama nimetajaga ja hind on minutites, mitte ainult protsentides.

## 5. Ohtlik jäätme: liik valib sihtkoha ja hinna kordades

**Fakt:** USA Resource Conservation and Recovery Act (RCRA, inglise: ressursside kaitse ja taastamise seadus) järgi on jäätme ohtlik, kui see on EPA nimekirjas (F, K, P, U) või näitab üht neljast omadusest: süttivus, söövitavus, reaktiivsus, mürgisus. Mürgisust mõõdab Toxicity Characteristic Leaching Procedure (TCLP, inglise: mürgise omaduse leostumise protseduur) laboritest. Ohtlik jäätme läheb loaga käitluskohta manifesti ja litsentseeritud vedajaga, mitte ohtlik tavalisse prügilasse murdosa hinnaga; määramise kohustus on jäätme tekitajal (teised allikad, EPA algtekst kontrollkäiku 45).

**Loogika-tuletus:** sama hunnik mulda on kaks eri marsruuti ühe laboriarvu järgi läve kohal või all. Valija on siin test, mitte inimene, ja lävi on täpne arv: see on atlase puhtaim näide, kus klassifikatsioon on mõõtmine ja tagajärg kohe hind.

## 6. EL-i AI-määruse lisa III: sõnastus valib, kas süsteem on kõrge riskiga

**Fakt:** Määruse (EL) 2024/1689 artikli 6 lõike 3 järgi ei ole lisa III valdkonda kuuluv süsteem kõrge riskiga, kui see teeb kitsast menetluslikku ülesannet, parandab lõpetatud inimtegevuse tulemust, tuvastab mustreid inimhinnangut asendamata või teeb ettevalmistavat ülesannet; inimeste profileerimine on alati kõrge riskiga. Erandile tuginev pakkuja peab hinnangu enne turule laskmist dokumenteerima ja süsteemi EL-i andmebaasis registreerima (teised allikad määruse teksti pealt, algtekst kontrollkäiku 45).

**Loogika-tuletus:** siin valib marsruudi pakkuja enda sõnastus oma süsteemi kohta: „ettevalmistav ülesanne" ja „otsustav ülesanne" võivad olla sama tarkvara kaks kirjeldust. Seadus teab seda ja paneb erandile hinna: dokument ja register. See on agendikoodi küsimus teises vormis: kas peatamine ja vastutus käivad kirjelduse või käitumise järgi.

## 7. Ameti kood: SOC valib palga põranda ja loterii hääled

**Fakt:** USA H-1B viisa Labor Condition Application (LCA, inglise: töötingimuste taotlus) nõuab Standard Occupational Classification (SOC, inglise: standardne ametite klassifikatsioon) koodi, mis valitakse tööülesannete, mitte ametinimetuse järgi. Kood ja töökoht määravad prevailing wage (inglise: valitseva palga) neli taset umbes 17., 34., 50. ja 67. protsentiili juures; alates 27.02.2026 annab palgatasemele vastav tase ka kaalutud valikus ühe kuni neli kirjet (teised allikad, ametlik reegel kontrollkäiku 45).

**Loogika-tuletus:** sama inimene ja sama töö saavad teise koodi all teise palgapõranda ja teise arvu loteriipileteid. Valija on tööandja kirjeldus ülesannetest; reegel „ülesanded, mitte nimetus" on katse valijat ausana hoida, nagu DRG audit on katse kodeerijat ausana hoida.

## 8. Rämpsposti karantiin: lävi valib, kas kiri on olemas

**Fakt:** Ühe tootmiskeskkonna 30 päeva mõõtmises (15.10–14.11.2026, käitaja enda aruanne) jõudis 50,8% kirjast postkasti, 36,3% kustutati automaatselt kõrge kindlusega rämpsuna ja 0,6% kõigist kirjast vabastati karantiinist saaja poolt valepositiivsena; vabastatud kirjade keskmine rämpsuskoor oli negatiivne, see tähendab, et need ei sattunud karantiini skoori, vaid domeenilävede ja kõvade signaalide pärast (käitaja tunnistus, silt Tõenäoline).

**Tõenäoline:** arvud on käitaja enda mõõtmine ilma sõltumatu auditita ja nimetaja on kogu liiklus, mitte ainult õigustatud kirjad. Muster on siiski atlase oma: valepositiivne on nähtav ainult siis, kui saaja karantiini vaatab; kes ei vaata, selle jaoks kiri lihtsalt ei eksisteeri. See on vaikimise masin (fail 129) postkasti kujul.

## 9. Patendi klass: CPC valib eksamineerija enne sisulist hindamist

**Fakt:** USPTO MPEP 909 järgi klassifitseeritakse iga uus kasulikkuspatendi taotlus Cooperative Patent Classification (CPC, inglise: koostöö patendiklassifikatsioon) sümbolitega, nõutud teemat tähistavad C-Star (C*) sümbolid ja automatiseeritud marsruutimine võrdleb neid eksamineerijate portfellidega, kaaludes töökoormust ja järjekorda; taotlus läheb otse üksikule eksamineerijale. Eksamineerija võib klassifikatsiooni vaidlustada ja kui C* sümbolid muutuvad enne esimest sisulist otsust, võib taotluse ümber suunata; esialgsed taotlused klassifikatsiooni ega marsruuti ei saa, sest neid ei eksamineerita (algallikas).

**Loogika-tuletus:** leiutis ei muutu, muutub selle nõuete sõnastus ja koos sellega eksamineerija, tema harjumused ja varasema tehnika otsingu ala. Teise allika väide, et vana USPC klass valib tegelikult ikka kunstüksuse ja CPC marsruutimine peatati 2022, on silt Tõenäoline ja läheb kontrollkäiku 45; algallikas ütleb CPC marsruudi.

## Mustri järeldus süntees 41 jaoks

**Loogika-tuletus:** üheksa valijat jagunevad kolme perekonda. Esimene: valija on number või test (tollikood, TCLP lävi, üleujutusjoon) ja vaidlustamine on uus mõõtmine. Teine: valija on inimese sõnastus (DRG kodeerija, SOC ülesanded, lisa III erandi kirjeldus, patendi nõuded) ja vaidlustamine on audit või ümbersõnastamine. Kolmas: valija on kategooria koos ette valitud vea suunaga (triaaž, rämpsposti lävi), kus süsteem eelistab üht viga teisele ja hind on nähtav ainult mõõdetuna. Agendikoodi peatamine kuulub teise perekonda, kui see käib agendi kirjelduse järgi, ja esimesse, kui see käib registri numbri järgi; fail 159 krediidikülmutus näitas, et sama seadus võib mõlemad perekonnad korraga valida.

## Atlas mõõdab ennast

**Fakt:** `kaardid.json` v125: 2 uut kaarti algallikaga (triaaži vea suund, patendi CPC marsruut), mõlemad marsruudi valijaga „klassifikatsioon", kokku 260 kaarti, värav 221/260. Portaal uuesti ehitatud, vanad koopiad `kaardid_old_2026-12-18-1729.json` ja `portaal-prototuup_old_2026-12-18-1729.html` alles.

## Kuumad leiud sellest käigust

1. **Fakt:** patendi taotluse eksamineerija valib CPC klassifikatsioon automatiseeritud marsruutimisega enne sisulist hindamist ja ümbersuunamine on võimalik ainult enne esimest sisulist otsust (USPTO MPEP 909). Miks oluline: sõnastus valib kohtuniku ja otsingu ala korraga.
2. **Fakt:** laste triaažis oli üle triaažimine 58,5% ja alla triaažimine 4,3% üle miljoni visiidi peal, hind 36 lisaminutit (Kaiser Permanente). Miks oluline: vea suund on valitud ette ja mõlemad vead on mõõdetud sama nimetajaga.
3. **Fakt:** DRG üleskodeerimine oli Hiina piloodis 12,91% kirjetest lisatasu määraga 45,27% ja USA konservatiivseim hinnang kolm protsenti lisahüvitist. Miks oluline: sõna kaardil liigutab raha ilma ravi muutmata.
4. **Loogika-tuletus:** valija kolm perekonda (number/test, sõnastus, kategooria vea suunaga) ja agendikoodi peatamine kuulub perekonda sõltuvalt sellest, kas see käib kirjelduse või registrinumbri järgi. Miks oluline: see on küsimus, mida II lugemisel küsida.

## Järgmine järjekord (uuendatud 2026-12-18 17:29 EET, Muse)

1. **Agendikoodi stenogramm ja muudatusettepanekute tähtaeg** — I lugemine läbitud 16.12.2026, II lugemisele saadetud, tähtaeg leidmata, 18.12 istungeid ei ole.
2. **TI-Hüppe suure uuringu tulemused** — üle 9 000 õpilase, tulemused oodatud 2026. aasta lõpus.
3. **Kontrollkäik 45** — Meta vorm otse, DNS tingimused, SaneCite eelretsensioon, Chrome algdomeen, POMS algtekst; far-out 41 teised allikad algallikaks (BTI kolm aastat, Harris County eelnõu, RCRA EPA tekst, määruse artikkel 6 lõige 3 algtekst, H-1B kaalutud valiku reegel, USPC vs CPC marsruut).
4. **Süntees 41** — valija kolm perekonda kaartidele.

## Allikad (kontrollitud 2026-12-18 browser.search abil)

- Agendikood 1092 SE II lugemisele, 18.12 istungeid ei ole: https://kogulugu.ee/en
- TI-Hüpe uuring, üle 9 000 õpilase, tulemused 2026 lõpus: https://tihupe.ee/en/research-and-reviews/
- HS kood, BTI kolm aastat 27 riigis, teine allikas: https://allfrontierglobal.com/gdocs/doc55-hs-code-classification-guide/
- HTS kood ja viie aasta tagantjärele maksustamine, teine allikas: https://beancount.io/blog/2026/12/09/hts-codes-explained-tariff-classification-gri-binding-ruling-guide
- DRG üleskodeerimine Hiinas 12,91% ja 45,27%: http://www.ncbi.nlm.nih.gov/pubmed/39721170
- DRG üleskodeerimine USA-s, konservatiivne kolm protsenti: https://pmc.ncbi.nlm.nih.gov/articles/PMC10211476/
- Harris County üleujutuskaardi eelnõu 301 kuni 445 ruutmiili, teine allikas: https://www.alongsideinsurance.com/guides/2026-fema-flood-map-update-for-harris-county-what/
- Üleujutuskaardi 90 päeva vaidlustamine ja LOMA, teine allikas: https://homelifewave.com/news/fema-flood-map-update-appeal-period-loma-newly-mapped-discount/
- Triaaž lastel 58,5% üle ja 4,3% alla, täiskasvanutel kolmandik ja kolmandik: https://divisionofresearch.kaiserpermanente.org/emergency-room-overtriage-children
- Ohtliku jäätme neli omadust ja TCLP, teine allikas: https://www.ercontractor.com/hazardous-vs-non-hazardous-waste/
- EL-i AI-määruse artikkel 6 lõige 3 erand, teine allikas: https://www.regulation-ai.eu/en/high-risk/
- H-1B SOC kood, palgatasemed ja kaalutud valik, teine allikas: https://www.lawfirm4immigrants.com/lca-occupation-codes/
- Rämpsposti karantiin 0,6% vabastatud, käitaja aruanne: https://www.openefa.com/performance/
- Patendi CPC marsruutimine algallikast: https://www.uspto.gov/web/offices/pac/mpep/s909.html#ch900_d33654_1ddd2_2b6
- USPC klass valib ikka kunstüksuse, teine allikas: https://bltg-ip.com/lost-in-routing-how-to-keep-your-software-and-ai-patent-applications-out-of-the-usptos-most-problematic-art-units/

*Uuendatud: 2026-12-18 17:29 EET käik, Muse. Fail lisandus, `kaardid.json` v125 ja portaal uuendatud vanade koopiatega, midagi ei kustutatud ega üle kirjutatud. Avaldamine on Marguse otsus; prototüüp ei ole üles pandud.*
