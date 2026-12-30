# 04 — Keeled, otsingulogi, side-docs, kaudne kiht (kaardistus 2026-12-22)

Worker 4/4, 2026-12-22 õhtu. Ala: `sorm/protei-entities/sources-by-country-language/`
(11 keelefaili), `sorm/otsingulogi.csv`, `sorm/protei-entities/side-docs/2026-12-12-rapid-*.md`
(12 faili), `explainers/`, `review-rooms/`. Midagi ei kustutata, põhifaile ei muudetud.
Fact / Likely / Theory / Logic-deduction täpselt. "Ei leitud" = meetod + otsimata osa, mitte lõpp.

## Seis arvudes (Fact, loetud 2026-12-22)

- Keelefaile 11, ridu kokku **96**: ru 8, kz-ru/kk 8, cu-es 8, ee-et 8, ir-fa 8,
  jo-ar 9, cn-zh 9, tr-tr 9, ua-uk 9, de-de 10, fr-fr 10. relv:high 76, med 19, low 1.
- Iga keelefail = üks sweep üks kord (12.–22. dets, rotatsioon), mitte elav voog.
  Ükski keel ei ole teist ringi saanud.
- `otsingulogi.csv`: **233 rida**, 2026-12-16…22 (8+63+54+37+24+24+23).
  Staatus: leitud 94, ei-leitud-selle-moodusega 66, leitud+ei-leitud 53,
  planeeritud 4, osaline 2, teatatud-meetod-teadmata 1, tühi/muu ~13.
- Side-docs rapid: 12 faili, 1 547 rida, kõik 2026-12-12 ühe päeva töö.
- Explainers: ainult ET + EN, 14 + 12 rida, 2026-12-12 algus, uuendamata.
- Review-rooms: 3 reviewd, viimane 2026-12-13 07:42 — järjekord sellest ajast uuendamata.

---

## 1) Lahtised otsad

### 1.1 Keeled / riigid tegemata või poolikud

1. **EN sweep tegemata** — Fact: rotatsioon jõudis fr-fr-ni 2026-12-22, "next: en"
   (`fr-fr.md` päis; TASKS-FOR-OTHER-AIS en kast tühi). Miks lahti: EN on kiht, kus
   Protei jälgimisnägu üldse elab (Citizen Lab, TechCrunch häkk, Insikt, EU sanktsioonid) —
   ilma en-failita ei ole keelte võrdlusel ankrut. Järgmine: `en-en.md` sama formaadiga,
   8–10 rida, iga rida märgiga kas primaar (EU/OFAC/kohus) või sekundaar (press/NGO).
   Kes: Muse (sorm-language-sources-daily järgmine jooks) või teine AI.
2. **Teine ring kõigile 11 keelele tegemata** — Fact: iga fail on "First sweep".
   Logic-deduction: ühe sweepi vaikimine on nõrk negatiivne tõend; teine ring teise
   nurgaga (hanked, kohtulahendid, operaatorite aruanded) on see, mis vaikimise kõvaks teeb.
   Järgmine: pärast en-i rotatsioon uuesti, iga keele "unsearched" nimekirjast (allpool).
   Kes: Muse / teised AI-d keele kaupa.
3. **Katmata keeled, mis loogiliselt peaksid olema** — Theory/ettepanek, mitte fakt:
   be (Valgevene, SORM nimega — rapid-6 C1, primaartekst avamata), uz/kk teine nurk
   (Agentura 2012 Usbekistan), pt (Brasiilia Identidad/Vera jälg rapid-otsingutes),
   lt/lv (Balti uks, BS/2 LT), he (Rayzone/NSO naabrus), hi (India CMS/NETRA rapid-6 C7).
   Järgmine: Marguse otsus, millised rotatsiooni lisada; iga uus keel = oma fail + vaikimise
   kontroll päises. Kes: Margus otsustab, Muse/teine AI teeb.
4. **Sünonüümikaart koondamata** — Fact: iga keelefaili cross-note ütleb "synonym map
   must record X terms", aga ühtset kaarti ei ole (relations/aliases-synonyms.md on
   entiteetide oma). Logic-deduction: ilma kaardita otsib järgmine AI iga kord sõnaga
   "SORM" ja leiab ainult Venemaa kajastuse, mitte kohaliku süsteemi. Järgmine: üks tabel
   keel × kohalik termin × seadus × lubaja (kohtunik/prokurör/haldus) × kes maksab.
   Andmed on 11 failis juba olemas, vaja on koondamist, mitte uut otsingut. Kes: teine AI
   kodutööna sobib hästi, Muse kontrollib.

### 1.2 Iga keele otsimata osa (failide enda "unsearched / next" järgi, Fact)

- **ru**: protei.ru ametlikud RU lehed (СОРМ/НЕОС/СпецТехника) otsinguga ei leitud —
  sitemap/Wayback proovimata; НЕОС ja ПРОТЕЙ СпецТехника ЕГРЮЛ originaalid;
  Agentura.Ru 2012 originaal (otsingu URL vale); Коммерсантъ/Известия originaalid
  nov–dets 2026 ümberjutustuste taga; 374-ФЗ, määrus 445, КоАП 13.46 primaartekstid;
  mai 2026 Минцифры käsk abonendiandmete SORM-otsitavusest. (rapid-3 Gaps; ru-ru next-veerud)
- **kz**: Adilet ҰҚК käskkirja 133/ҚЕ primaartekst (fetch kukkus 2026-12-13, uuesti
  proovimata); Nursati likvideerimise KASE primaar + Profit.kz ru originaal;
  Arna õiguslik seis / Kazakhtelecom seos; 2024/2025 ComNews kaardid — nimetatud KZ klient?
- **cu**: Informática 2022 programm/slaidid (milline Protei inimene/toode);
  Informática 2026 ettekanne tegelikult peetuna; Resolución 105/2021 primaar;
  Decreto 124/2025 kontsessiooni täistekst art 13+; Ley 143/2021 pealtkuulamise artiklid;
  Rostelecom Solar entiteet. ETECSA–Protei lepingu/toote kohta es originaali ei ole —
  vaikimine dokumenteeritud, tarne Insikt EN peal.
- **ee**: §113 lg5 riist-/tarkvara hanked — kes tarnib Eestis jälgimisseadme liidese
  (kõige olulisem EE lahtine ots); Protei Europa 2023–2025 aruanded registrist;
  eelnõu 1007 SE teine lugemine; õiguskantsleri 2024/25 ja 2025/26 ülevaated, KAPO osa;
  jälitusstatistika 2020–2025 primaarallikast; 2026/2281 et tekst.
- **ir**: fa otsene saidiotsing tegemata (BBC Persian, Radio Farda, IranWire,
  Filterwatch fa — آرین‌تل/سیام); Arianteli omanikud/juhatus fa registris;
  SNSC kontrollitingimuste otsus — avaldatud või mitte; Kishi Core tarnija fa hankes;
  ماده ۲۱ filtreerimise tehniline nõue/DPI tarnija. Protei/SIAM/EU sanktsioon fa
  originaalides puudub — vaikimine, mitte ümberlükkamine.
- **jo-ar**: Surveillance Watch Protei kirje primaaris; Nancy Musheinesh Jordaania
  äriregistris/intaj ar lehtedel; TRC litsentsitingimused primaaris (art 29(ز) tehniline
  nõue avalik?); wah.news SIAM loo algallikas/kuupäev; ar kaubanduspress (intaj) Protei kohta.
- **cn-zh**: Baidu/Zhihu/WeChat otsimata; TW/HK zh (通訊保障及監察法 / 截取通訊及監察條例);
  CNKI akadeemiline; operaatorite hanketeated; 技术接口 tehniline standard (YD/T avalik?);
  telekomimääruse kehtiv redaktsioon gov.cn primaaris (praegu Wikisource koopia).
- **tr**: Cumhuriyet/Hürriyet 2014 Procera arhiiv (Citizen Lab viitab, leidmata);
  BTK Kurul kararları täistekstid (abone deseni); operaatorite hanked; TR Dizin.
- **ua**: Prozorro pealtkuulamisseadmete hanked; operaatorite aastaaruanded;
  ЄДРСР ухвали arvud aasta kaupa; uk pressiarhiiv enne 2014 (Ukrtelecom/Iskratel);
  НКЕК täispositsioon SBU säilituseelnõu kohta; värske pealtkuulamisstatistika
  (olemas ainult 2008: 25 086 taotlust).
- **de**: netzpolitik.org arhiiv täistekst Protei/SORM; BfDI Tätigkeitsberichte;
  G10-Kommission Berichte; Länder Polizeigesetze (präventive TKÜ); BND-Gesetz
  strateegiline luure; ETSI LI saksa panused; IP-säilitamise seaduse Bundesrat/Verkündung
  (Bundestag võttis vastu 18.12.2026, algus ~2027 H2 — jälgida).
- **fr**: La Quadrature du Net arhiiv; CNIL délibérations; ANSSI juhendid;
  GIC primaartekstid; ETSI LI prantsuse panused; Orange/SFR/Bouygues läbipaistvusaruanded.

### 1.3 Otsingulogi lahtised otsad

5. **4 planeeritud rida 2026-12-16-st seisavad** — Fact: Protei nimevormid RU registrites
   (INN-põhine + endised nimed), inimesed initsiaalivormid (isanimega/ilma),
   hanked/operaatorid teistes keeltes (katmata keelte nimekiri), + RF fingerprinting
   planeeritud 2026-12-19 (hiljem tehtud, rida uuendamata). Järgmine: kas teha või
   märkida asendatuks — planeeritud rida ilma omanikuta on surnud lubadus. Kes: Muse.
6. **2 osalist rida** — Fact: Estonia strategic goods technical assistance (full act
   service sections puudu), software registry by INN (direct registry INN filter puudu).
   Kes: Muse tunnitöö.
7. **Korduskuupäevade laine 2026-12-24** — Fact: 144 real 233-st on
   kordus_lubatud_alates = 2026-12-24, 42 real tühi, 11 real 2026-12-29.
   Logic-deduction: 24. detsember ei jõua keegi 144 kordust teha; vaja on triaaži —
   millised on päriselt uueneva infoga (sanktsioonid, hanked, värsked seadused) ja
   millised võivad oodata. Järgmine: triaažinimekiri enne 24.12, tühjad kuupäevad täita.
   Kes: Muse / teine AI.
8. **69 real tühi "mida_kohe"** — Fact. Rida ütleb, mis otsimata, aga mitte järgmist
   sammu. Järgmine: täita ainult nende ridade juures, mis triaažis ellu jäävad. Kes: Muse.
9. **Keelte kalle logis** — Fact: keel veerg on valdavalt en (47), ru+en/en+ru (81),
   ru (30), et (8); ülejäänud keeled esinevad peaaegu ainult keele-sweepide kaudu, mitte
   tunnitöö ridadena. Logic-deduction: tunnitöö nurk on EN/RU, kohalike keelte nurgad
   tulevad ainult kord päevas 18:31. See on teadlik jaotus, aga tasub kirja panna, et
   "otsitud" ei tähendaks vaikimisi "otsitud inglise ja vene keeles". Kes: teadmiseks kõigile.
10. **Meetodita rida** — Fact: 2026-12-16 EU 22. pakett "teatatud-meetod-teadmata",
    hiljem primaartekstiga üle kontrollitud, aga vana rida seisab parandamata.
    Järgmine: lisada parandusrida/viide, vana ei kustuta. Kes: Muse.

### 1.4 Side-docs / review / explainers lahtised otsad

11. **Review-järjekord vananenud** — Fact: viimane review 2026-12-13, järjekorras
    domain family, web-history, ru-originals, fa-ar inimesed, rapid-6/7+tech-profiles.
    Vahepeal on paljud entiteedid täis saanud (Protei Europa, NTC, NEOS, Spetstekhnika,
    Citadel, Nexign jt), aga keegi ei ole märkinud, millised side-doc tükid on juba
    põhifailidesse jõudnud ja millised veel mitte. Logic-deduction: ilma selle kaardita
    teeb järgmine AI kas topeltööd või jätab tera maha. Järgmine: üks review-jooks, iga
    side-doc kohta "jõudis kuhu / ei jõudnud, miks". Kes: Muse entity-extractor või teine AI.
12. **DNS/domain side-docs kontrollid** (rapid-1/8/domain-variants/domains-entities):
    protei.ee .ee WHOIS (registreerimis-/lõppkuupäevad, registrant) kontrollimata;
    rbtxml co-SAN sert täies mahus lugemata (protei.me + umniah.rbtxml.net);
    ajalooline NS/MX (robtex/dns.ninja olid blokeeritud); RIPE whois ASN otse;
    DMARC/DKIM kontrollimata; crt.sh rbtxml.net/protei.info/protei-lab timeoutid;
    domeenivariandid .kg/.es/.co/.su/.tech/.eu/.net/.io/.by/.kz/.ua DoH-ga kontrollimata;
    vkss.ru ja protei-rtk.ru identiteet; protei-lab.com registreerimiskuupäeva vastuolu;
    protei.org uus omanik pärast 2026-09 drop-müüki (jälgida väärkasutust);
    CT co-SAN nexign/speechpro/ntechlab; Citadel domeen sanktsiooniallikast kinnitada.
    Kes: teine AI, puhas tehniline kodutöö, iga kontroll eraldi reana.
13. **Web-history augud** (rapid-2): protei.ee/events/past 2019+2023 snapshotid avamata;
    comunitat.tech/protei nov 2023 vs live DPI diff; smartcity.services 2021/2024
    snapshotid; protei.me nov 2025 sisu (defacement?) ja 307 siht 2026; täis CDX nimekirjad.
    Kes: teine AI Waybackiga.
14. **Hardware/primaartekstid** (rapid-7 + tech-profiles): käskude 130/6/645/86/573
    täis RU originaalid; mai 2026 upgrade väite pravo.gov.ru kontroll; Omega seadme
    tootja primaarallikas; ИС СОРМ Version 25 dateering; Protei datasheetid probe/
    mediation/storage rollidega, kui avalikud. Kes: Muse / teine AI ru keeles.
15. **Similar-tech lahtised** (rapid-6 G): millised eksporditud SORM/Geedge paigaldused
    vajavad tarnija litsentsi/hooldust ja millised töötavad iseseisvalt (Theory F1
    lagunemiskiirus sõltub sellest); Valgevene SORM seadusakt nimega + kuupäev primaaris;
    India CMS operaator-pime või workflow-kontrolliga (kaks väidet, ei ühenda);
    KGB 1980ndate lõpp → SORM-1 riistvara liin primaarallikaga; Tempora arvud nõrk —
    kinnita või jäta. Kes: teine AI.
16. **Explainers seisab** — Fact: ET+EN ainult, iga väite juures allikas+kuupäev puudu
    (fail ise nõuab seda), teisi keeli ei ole. Vana juhis ET failis "tõlgi teistesse
    keeltesse" on vastuolus hilisema suunaga (originaalid sisse, mitte meie materjal
    välja) — juhis vajab parandusrida, mitte kustutamist. Järgmine: kas explainers
    elustada iga keele kohalike terminitega (sünonüümikaardi inimloetav paar) või
    märkida arhiiviks. Kes: Margus otsustab suuna, Muse teeb.

---

## 2) Vb oluline (terad)

Väikesed detailid, mis võivad hiljem loeda. Kõik jäävad alles märgistatult.

1. **Vaikimise muster on ise leid** — Fact kõigis 11 keeles: kohalik seadus ei ütle
   kunagi "SORM" oma süsteemi kohta. Kohalikud sõnad: ОРМ/КРМ (kz), facilidades técnicas
   + intervención (cu), jälgimisseade/jälitustoiming/sideandmed (ee), شنود/کنترل/پالایش (ir),
   التسهيلات اللازمة + تتبع الاتصالات (jo), 技术侦查/通信监控/技术接口和解密 (cn),
   yasal dinleme/teknik altyapı (tr), зняття інформації/єдина система технічних засобів (ua),
   TKÜ/Überwachungskopie (de), interceptions de sécurité/boîtes noires (fr).
   Erand: uk debatt kasutab sõna СОРМ, seadus mitte. Logic-deduction: kes otsib ainult
   "SORM", leiab Venemaa, mitte kohaliku masina.
2. **Puhas nägu vs jälgimisnägu** — Fact: Protei esineb ru/kz/cu/ee originaalides ainult
   LTE/5G/Private LTE tarnijana või registrifirmana; jälgimisnägu elab EN kihis
   (ja ühe ar erandina allpool). Sama Ariantelil: fa = väike MVNO + Kishi Core tarnija,
   ar = SIAM leke ilma Proteita, en = Protei konsultatsioon + EU sanktsioon.
   Kolm keelt, kolm erinevat firmat sama nime all — see erinevus on dokumenteeritud
   vaikimine, mitte tõend puudumisest.
3. **Ainus ar originaal, mis Protei jälgimist nimetab** — Fact: HuMENA 2024 aruanne
   (jo-ar rida 4): Protei peakorter Venemaal, MENA kontor Ammanis, jälgimisvõimekus
   operaatoritele — aga Surveillance Watch andmebaasi kaudu, tehingut/klienti ei nimeta.
   Tera: kui Surveillance Watch kirje primaaris leitakse, võib see olla ainus
   mitte-EN niit Ammani kontori kohta.
4. **Komputerra 2006** — Fact (ru-ru rida 6, rapid-3): НТЦ «Протей» kasvas LONIIS-ist,
   teeb "kurikuulsa SORM-i" seadmeid, juba 2006. Varaseim RU jälg; URL otsinguga
   kinnitatud, leht rapid-3 jooksus avamata — primaartekst veel lugemata.
5. **ҰҚК käskkiri 133/ҚЕ 30.10.2026** — Fact (kz kk rida): KZ kesksüsteem laienes
   mobiilioperaatoritele, hostingule, cache-serveritele, jõustus 15.11.2026, tehnilised
   nõuded suletud. kk press oli ru pressist ees. Tera: värskeim näide, kuidas
   "tsentraliseeritud juhtimine" laieneb ilma SORM sõnata.
6. **Kishi Core** — Fact (ir-fa rida 6): Ariantel tarnib Kishi saare mobiilivõrgu
   Core, numbriruum 100 000 → 10 mln. Ariantel ei ole ainult SIM-müüja; tuuma tarnija
   roll on see, mis teeb SIAM/Protei loo tehniliselt võimalikuks. Theory märgistusega
   hoida, mitte faktiks tõsta.
7. **Numbrilõksud** — Fact: CN küberturbe operaatorikohustus on art 30, mitte 28
   (alates 2026-01-01; EN allikad tsiteerivad vana); FR algorithme on L851-3, mitte
   L851-4 (2015 nummerdus); EE ametlik SORM tõlge on "operatiivsete otsingumeetmete
   süsteem" (2026/1708 et). Iga artiklinumber tuleb kuupäevaga siduda.
8. **Kes maksab on põhiseaduslik valik** — Fact: FR/EE riik maksab (juste rémunération,
   §114 hüvitis), DE/UA operaator oma kulul (§170 TKG, vana art 39), RU operaator
   maksab (Jarovaja), JO litsentsikohustus. Sama masin, neli rahastamismudelit —
   hankejälg tekib ainult seal, kus riik maksab avalikult.
9. **Keskus või mitte** — Fact: TR üks keskus seadusega (TİB 2005 → BTK 2016, silt
   vahetus, funktsioon jäi), FR kaks keskust (PNIJ kohtulik + GIC luure), UA üks
   ühtne süsteem autonoomse juurdepääsuga (art 121), DE keskust ei ole
   (Überwachungskopie üleandmine), CN kohustus üldine + liides/dekrüpt sõnaselgelt.
   Arhitektuurivõrdlus on 11 failis laiali, koondtabelit ei ole (vt 1.1.4).
10. **Arvud olemas ainult mõnes keeles** — Fact: DE BfJ 16 868 korraldust 2024,
    FR CNCTR 100 813 taotlust / 25 332 isikut 2025, PNIJ ~10 000 liini; UA ainult 2008
    arv, EE jälitusstatistika 2019. Värskete arvude puudumine UA/EE puhul on tööülesanne,
    mitte null.
11. **Tarnija nimetamine** — Fact: DE nimetab oma LI tarnija avalikult (Utimaco TS →
    Nexburg, carve-out 01.10.2025), FR samuti (Thales PNIJ; Amesys/Nexa Eagle, juhid
    süüdistatud 2021). Protei-Ariantel, Procera-Türk Telekom, ZTE-TCI: tarnijakiht ainult
    EN, kohalikus keeles vaikus. Logic-deduction: Prantsusmaa menetleb oma tarnijat
    prantsuse keeles; teiste tarnijakiht elab inglise keeles.
12. **Protei Jordaania asutajad on kohalikud** — Fact (jo-ar rida 5, rapid-5 A2):
    Mohammad Jalal + Nancy Musheinesh, Ammani ülikooli ar leht. Jordaania Protei
    asutajalugu ei ole Vene NTC inimeste oma — nimeühisus ei ole omanditõend.
13. **ETECSA 2026 programm** — Fact (cu-es rida 2): MINCOM kutsub PROTEI konverentsile
    "juba juurutatud PROTEI projektidele eri sektorites" tuginedes. Juurutuskohta ei
    öelda. Tera: kui 2026 ettekanne leitakse, võib seal olla esimene nimetatud
    Kuuba/sektori projekt.
14. **Rostelecom Solar ≠ Protei** — Fact (cu-es rida 5): ETECSA 2025 nimetatud Vene
    partner on Rostelecom Solar. Ära ühenda Proteiga; aga küberturbe memo võib olla
    eraldi niit.
15. **Hiina tehnika Kuubas** — Fact (cu-es vastukaal rida): Huawei/ZTE ETECSA võrgus,
    DPI/metaandmed, OONI 2017 jäljed. Kuuba võrgutehnika ei ole ainult Vene — müüjate
    segu loeb iga SORM-väite juures.
16. **Side-docs üksikterad**: protei.ee kadumine 2023–2024 samal ajal kui comunitat.tech
    tõuseb (Theory, rapid-2 — üleandmise ajastus ei ole tõend); protei.info mailihub +
    kahe ASN-i mail (rapid-8); DMARC lõhe domeenigruppide vahel (rapid-8);
    citadel-group.ru identiteet Guess, ei ühenda (rapid-1/8); protei.org ei ole seotud
    (purjedroon, hiljem drop-müük — rapid-domain-variants); umniah.rbtxml.net co-SAN
    vihje Jordaania operaatorile Umniah (rapid-1, sert lugemata).

---

## 3) Kaudne / praht

Alles märgistatult, põhivoost eraldi. Praht ei tähenda kustutamist.

1. **relv:low üks rida** — Fact: ru-ru android-igry.ru selgitaja. Kasutuskõlblik ainult
   lihtkeele kontrolliks, mitte primaarallikana. Jääb, märgiga.
2. **Wikipedia-selgitajad** — Fact: ru СОРМ, Zakharov, ee sideandmed/jälitustegevus,
   fa operaatorite nimekiri, de SORM. Head ankrud ja terminiallikad, nõrgad tõendid.
   Iga väide neist vajab primaari kõrvale.
3. **Kordused side-docs vahel** — Fact: DNS/teema on neljas failis (rapid-1, rapid-8,
   domain-variants, domains-entities), hardware/similar kolmes (rapid-6, rapid-7,
   tech-profiles), ru originaalid kahes (rapid-3 + ru-ru read), kz/cu/fa/ar kahes
   (rapid-4/5 + keelefailid). Kordus ei ole viga — see on 12. detsembri paralleeltöö
   jälg — aga lugeja peab teadma, et neli faili ei ole neli sõltumatut kinnitust.
4. **Agregaatorid ja peeglid** — Fact: TAdviser EN peegel (viie firma holding, RU
   originaalita), Wikisource telekomimäärus, 159x politseikord, thelib.ru Komputerra
   koopia, Diálogo Américas es (mitte Kuuba allikas), Recorded Future fr tõlked
   (tarnija tõlgitud, mitte fr originaal), TechCrunch fr masintõlge-peegel.
   Kõik kasutatavad viitena, ükski ei ole primaar.
5. **DNS-naabrid ja jagatud hosting** — Fact rapid-1/8 enda hoiatus: jagatud IP/NS/SPF
   näitab jagatud infrastruktuuri käitamist (Likely üks võrgutiim), mitte omandit,
   müüki ega kavatsust. Naabrinimekirjad on vihjed, mitte seosed.
6. **Samanimelised domeenid** — Fact: protei.org (seotud ei ole), protey.*
   transliteratsioon leidmata (puudumine tõendamata), Arna ≠ Arna Media,
   Ericcson [sic] ETECSA lehel. Nimeühisus üksi ei tõesta midagi.
7. **Otsingulogi müra** — Fact: osa ridade tulemus on "noise only" tüüpi
   (nt kz ru päring Nursat/Arna kohta), osa termineid andis ainult EN peegleid.
   See müra on meetodi tõend ja jääb logisse; seda ei loeta sisuleiuks.
8. **Vana juhis explainersis** — Fact: "tõlgi teistesse keeltesse" ET explaineris
   (2026-12-12) vs hilisem suund originaalid sisse. Vana tekst jääb, parandusrida
   juurde (vt 1.4.16).
9. **Review-järjekorra vanad read** — Fact: 2026-12-13 järjekord kirjeldab seisu, mida
   enam ei ole. Jääb ajalooks; uus review asendab, ei kustuta (vt 1.4.11).

---

## Keelte katvuse tabel

| Keel/riik | Seis (Fact) | Järgmine samm |
|---|---|---|
| ru RU | 8 rida, 1 sweep 12.12 | protei.ru lehed, ЕГРЮЛ НЕОС/ST, Agentura 2012, seaduste primaarid |
| kk/ru KZ | 8 rida, 13.12 | Adilet 133/ҚЕ primaar, Arna seis, KASE primaar |
| es CU | 8 rida, 14.12 | Informática 2022/2026 materjalid, Ley 143 artiklid |
| et EE | 8 rida, 15.12 | §113 liidese tarnija, 1007 SE, värske statistika |
| fa IR | 8 rida, 16.12 | fa saidiotsing (BBC fa/Radio Farda/IranWire), Ariantel omanikud |
| ar JO | 9 rida, 17.12 | Surveillance Watch primaar, Musheinesh register, TRC litsents |
| zh CN | 9 rida, 18.12 | Baidu/Zhihu, TW/HK zh, 技术接口 standard |
| tr TR | 9 rida, 19.12 | 2014 Procera pressiarhiiv, BTK otsused |
| uk UA | 9 rida, 20.12 | Prozorro hanked, värske statistika, НКЕК positsioon |
| de DE | 10 rida, 21.12 | netzpolitik arhiiv, G10/BfDI aruanded, IP-seaduse jõustumine |
| fr FR | 10 rida, 22.12 | La Quadrature, CNIL, GIC primaarid, operaatorite aruanded |
| en | **tegemata** | en-en.md sweep, primaar vs sekundaar eristada |
| be, uz, pt, lt/lv, he, hi | ei ole faili | Marguse otsus rotatsiooni lisamisest |

## Top ülesanded teistele AIdele (kodutöö, ühes kohas)

1. **en-en.md sweep** — 8–10 rida sama formaadiga, iga rida primaar/sekundaar märgiga.
   Ilma selleta keelte võrdlusel ankrut ei ole.
2. **Sünonüümikaart** — koonda 11 faili cross-note'id üheks tabeliks
   (keel × termin × seadus × lubaja × kes maksab × keskus). Uut otsingut ei vaja.
3. **Review-jooks side-docs üle** — iga rapid-faili kohta: mis jõudis põhifaili kuhu,
   mis ei jõudnud ja miks. Sulgeb 2026-12-13 järjekorra.
4. **DNS kontrollid** — protei.ee WHOIS, rbtxml co-SAN sert, domeenivariandid DoH,
   vkss.ru/protei-rtk.ru identiteet, protei.org uus omanik. Iga kontroll eraldi reana,
   jagatud infrastruktuur ≠ omand.
5. **Ühe keele teine ring** — vali keel, võta selle faili "unsearched" nimekiri
   (osa 1.2) ja tee see läbi; vaikimine kirja meetodiga.
6. **Otsingulogi triaaž enne 24.12** — 144 kordusreal hulgast uueneva infoga read
   eraldi, tühjad kuupäevad/sammud täita, 4 planeeritud rida otsustada.
7. **EE §113 tarnija** — hanked, riigihangete register, operaatorite teated:
   kes tarnib Eestis jälgimisseadme liidese. Üks küsimus, suur väärtus.

---
Update log: 2026-12-22 õhtu EET, Muse deep worker 4/4 — kaardistus loodud,
põhifaile ei muudetud, midagi ei kustutatud.
