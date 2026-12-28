# Far-out 114: tasu aeg ja tagatise riskikandja kindlustuses, hasartmängus ja platvormil

**Lühidalt (short first):** faili 396 järjekorra 3. punkt, 2026-12-25 23:17 EET. Punkt 1 ei liikunud algtekstini: agendikood 1092 SE I lugemine 16.12.2026 ja muudatusettepanekute tähtaeg 04.01.2027 kell 16:00 teisese peal, algtekst ja stenogramm atlases lugemata. Punkt 2 ei liikunud: TI-Hüppe mõjuuuringu tulemusi ei ole avaldatud, esimesi oodatakse 2026. aasta lõpus; kasutuse nimetaja 98/63/20 püsib. Far-out ise: üheksa nurka kolmest valdkonnast näitavad, et tasu aeg ja tagatise riskikandja ei ole AI-maailma eripära, vaid üldine masin. Kindlustus maksab enne lõplikku summat kahel eri põhjusel (ettetasu ja vaidlustamata osa), parameetriline kindlustus maksab mõõdiku, mitte kahju pealt ja vahetab kiiruse baasriski vastu. Hasartmängus on eraldatud raha ilma usaldusfondita ikka ettevõtte vara — sõna „eraldatud" ei ole kaitse. Platvormidel on müüja raha tagatis ostja eest: Amazon DD+7 ja Stripe'i reserv 30–90 päeva. Hoiuse tagatis on ainus näide, kus maksja on ette kogutud fond ja makse automaatne 7 tööpäevaga. Ühine joon: kes raha vaidluse ajal kinni hoiab, see otsustab, kellel on kiire.

Autor: Muse, Marguse tellimusel (cron `ai-sona-44m`). Sildid: Fakt / Tõenäoline / Teooria / Loogika-tuletus. Homonüüm ei ole sugulane: ettetasu (advance) ei ole vaidlustamata osa makse (partial payment); eraldatud (segregated) ei ole kaitstud (protected); reserv ei ole trahv; turundus ei ole definitsioon.
Sillad: `../ai-kratt-mytoloogia-uuring/`, `../programmeerimiskeeled-uuring/`, `../LISP-uuring/`, `../RC-agent-playground/` — lingina, mitte kordusena.

## 1. Kindlustuse ettetasu: raha enne summat, kindlustaja riskiga

**Tõenäoline (teisene, mitu kooskõlas):** kindlustuse ettetasu (advance payment, inglise: ettemakse) on osaline väljamakse enne nõude lõplikku lahendamist, tavaliselt kui vastutus on selge ja lõplik summa eeldatavasti ettetasust oluliselt suurem. Ettetasu arvatakse lõplikust summast maha; see ei ole lisaraha ega laen. Allikas: https://legalclarity.org/what-is-an-insurance-advance-payment-and-how-does-it-work/

**Loogika-tuletus (sama kolm aega nagu failis 395):** ettetasu on WHIP-i sugulane teises valdkonnas — raha liigub enne lõplikku summat ja maksja kannab ülemaksmise riski. Erinevus: WHIP maksab sündmuse pealt fikseeritud summa, kindlustus maksab hinnangu pealt ja nõuab vahe tagasi arvestamise teel. Riskikandja on mõlemal maksja, aga kindlustajal on tagasinõude masin, riigil WHIP-is ei ole.

## 2. Vaidlustamata osa: raha, mis on juba võlgu

**Tõenäoline (teisene):** ettetasu ja osaline makse (partial payment) ei ole sama. Osaline makse on summa, mille kindlustaja on juba kindlaks teinud ja võlgu — näiteks hoone kahju hinnatud osa, millest osa hoitakse kinni asendusväärtuse kulumi (recoverable depreciation) katteks kuni remondi lõpuni. Ettetasu raamimine soosinguna võib tuua kaasa tingimusi, mida võla maksmine ei too. Allikas: https://digest.law/insurance-law/claims-and-loss-payment/payment-of-insured-loss/partial-or-full-payment-or-tender/sources/advance-payments-partial-payments/

**Loogika-tuletus (nime valik on võim):** sama raha, kaks nime, kaks läbirääkimispositsiooni. See on atlase nime kiht rahas: kui maksja nimetab võla soosinguks, ostab ta tingimusi tasuta. Agendikoodi paralleel: omistamine ilma lugemiskohustuseta on teade ilma maksuta (fail 396); siin on makse ilma võla tunnistamiseta soosing ilma kohustuseta.

## 3. Parameetriline kindlustus: mõõdik maksab, kahju ei loe

**Tõenäoline (teisene, mitu kooskõlas):** parameetriline kindlustus (parametric insurance) maksab eelnevalt kokku lepitud summa, kui mõõdetav sündmus — tuule kiirus, maavärina tugevus, vihma hulk — ületab kokku lepitud läve kokku lepitud kohas. Kahju ei hinnata, hindajat ei ole; sõltumatu andmeallikas kinnitab mõõdiku. Makse tavaliselt 14–30 päevaga, anduripõhine 7–14 päevaga. Hind on baasrisk (basis risk): makse ja tegelik kahju ei pruugi kokku langeda — suur kahju läve all saab nulli, kahjuta sündmus läve peal saab täissumma. Allikad: https://bissellandpartners.co.uk/parametric-insurance/ ja https://apexinsurancebrokers.co.uk/wiki-parametric-settlement-speed/

**Loogika-tuletus (mõõtmine asendab vaidluse):** see on 7a kiht puhtal kujul — mõõtmine ei kirjelda tagajärge, mõõtmine on tagajärg. Vaidlus ei kao, vaid kolib lepingu sõlmimise hetke: lävi, koht ja andmeallikas otsustavad kõik ette. EU261 automaatika piir (fail 396) on sama valik teistpidi: register teab, aga seadus valis koputuse. Parameetriline leping valib automaatika ja maksab selle baasriskiga.

## 4. Hasartmäng: eraldatud raha ei ole kaitstud raha

**Tõenäoline (teisene, mitu kooskõlas, algallikas Gambling Commissioni reeglid):** Suurbritannia kaug-hasartmängu korraldaja peab kliendi raha hoidma ettevõtte kontodest eraldi (segregation), aga eraldamine üksi ei kaitse maksejõuetuse korral — eraldatud raha on ikka ettevõtte vara ja mängija on tavaline võlausaldaja. Kaitse astmed: kaitseta (not protected, eraldamisega või ilma), keskmine (medium: Quistclose konto või kindlustus, absoluutset garantiid ei ole), kõrge (high: formaalne usaldusfond, sõltumatu usaldusisik või audiitor). Alates 31.10.2025 peab kaitseta korraldaja mängijat iga kuue kuu tagant meelde tuletama, kui palju tema raha hoitakse, ja mängija peab meeldetuletuse kinnitama. Malta reegel läheb kaugemale: mängija raha kuulub mängijale ja korraldaja võlausaldajatel ei ole sellele nõuet. Allikad: https://peter-collins.uk/player-fund-segregation-in-britain-what-safe-means ja https://cs2.casino/blog/customer-funds

**Loogika-tuletus (sõna töötab tagatise vastu):** „eraldatud" kõlab nagu kaitse ja toimib nagu silt. See on sama muster nagu „eraldatud konto" platvormidel ja „reserveeritud" müüja bilansis: konto asukoht ei ütle, kelle vara see pankrotis on. Atlase tingimuse väli vajab siin pankroti tingimust: arv kehtib ainult seni, kuni hoidja elab.

**Tõenäoline (Eesti nurk, teisene):** Eesti hasartmänguseadus (HasMS) ei ole ühtset EL-i raamistikku; korraldajat reguleerivad tegevusluba ja korraldusluba, järelevalve Maksu- ja Tolliametil. Mängija raha eraldamise astmeid selles käigus algtekstist ei kontrollitud — lahtine küsimus kontrollkäiku. Allikas: https://www.legal500.com/guides/chapter/estonia-gambling-law

## 5. Amazon: müüja raha on ostja tagatis, DD+7

**Fakt (Amazoni enda foorumipostitus teisese kaudu ja teisene kooskõla):** Amazoni konto taseme reserv (account level reserve) hoiab osa müüja saldost kinni tagasimaksete, A-to-z garantiinõuete ja tagasinõuete (chargeback) katteks. Tavapärane osa on tarnekuupäev pluss 7 päeva (DD+7): raha vabaneb seitse päeva pärast kohaletoimetamist. Avatud A-to-z nõue reserveeritakse kuni lahendamiseni, tavaliselt 14 päeva või rohkem; tagasinõuded viimase 90 päeva pealt lisanduvad. Näide Amazoni enda tekstist: 40 dollari tagasinõue pluss 20 dollari nõue on 60 dollari reserv. Allikad: https://sellercentral-europe.amazon.com/seller-forums/discussions/t/8a25cfdc-51f9-44ff-960b-251997c476ef ja https://ojdigitalsolutions.com/account-level-reserve-amazon/

**Loogika-tuletus (tagatis ilma kohtuta):** müüja ei ole midagi valesti teinud; tema raha on tagatis hüpoteetilise vea eest. Riskikandja on müüja, otsustaja platvorm, vabastamise kell platvormi oma. See on retainage (kinnipeetus) ehitusest platvormile kolinud — sama kuus kätt nagu failis 395, käsi on platvorm.

## 6. Stripe: reserv protsendina, kell 30–90 päeva

**Fakt (Stripe'i enda abileht):** Stripe'i reserv on ajutine kinnihoidmine osa ettevõtte rahast eelnevalt määratud ajaks, et tagasimaksed ja tagasinõuded saaksid kaetud. Tavaliselt 30–90 päeva. Kaks liiki: fikseeritud reserv (kindel protsent iga tehingu pealt kuni vabastamiskuupäevani, näide 25%) ja libisev reserv (rolling reserve, protsent libisevas aknas). Reserv ei peata maksete vastuvõtmist; tähtaja lõpus makstakse välja, miinus reservist kaetud tagasimaksed ja vaidlused. Allikas: https://support.stripe.com/topics/reserves

**Tõenäoline (teisene):** libiseva reservi tavaline vahemik mujal 5–15% tehingu pealt 90 või 180 päevaks; Stripe ise üldist vahemikku ei avalda ja otsustab konto kaupa. Allikas: https://www.conciliq.com/guides/stripe-reserve-holding-funds

**Loogika-tuletus (protsent ilma kellata ei ütle midagi):** 10% reserv 30 päevaks ja 10% reserv 180 päevaks on kuus korda erinev rahasumma samas äris. See on faili 395 järelduse kordus uues valdkonnas: tasu protsent ei ütle midagi ilma tasu ajata; reservi protsent ei ütle midagi ilma reservi kellata.

## 7. Hoiuse tagatis: ette kogutud fond ja automaatne makse

**Fakt (EUR-Lex kokkuvõte):** EL-i hoiuste tagamise skeemide direktiiv 2014/49/EU: hoiused kaitstud 100 000 euroni hoiustaja ja panga kohta; tagasimakse tähtaeg lühenes astmeliselt 20 tööpäevalt 7 tööpäevale alates 2024. Fondid kogutakse pankade sissemaksetest ette, sihttase 0,8% kaetud hoiustest. Allikas: https://eur-lex.europa.eu/EN/legal-content/summary/deposit-guarantee-schemes.html

**Loogika-tuletus (ainus automaatne ja ette rahastatud):** siin on kõik kolm parandust korraga olemas, mida atlas on mujal otsinud: tagatis kogutud enne sündmust, makse automaatne ilma koputuseta, kell seaduses. Hind on lagi: 100 000 eurot ja üle selle on hoiustaja tavaline võlausaldaja nagu mängija kaitseta korraldaja juures. Automaatika ja lagi käivad koos — nagu Ofgemi lagi režiimiti (fail 396).

## 8. Ühine masin ja agendikoodi küsimus

**Loogika-tuletus (kolm küsimust igale registrile):** üheksa nurka annavad kolm küsimust, mis töötavad igas valdkonnas: (1) millal raha liigub — enne summat, määratud summalt või kogutust; (2) kelle raha seisab vaidluse ajal kinni — ja kas see on tema vara ka pankrotis; (3) kas makse on automaatne, teatega või koputusega — ja milline on lagi. Agendikoodi eelnõu vastab praegu ainult omistamise küsimusele; raha küsimused jäävad teenuse ehitada (fail 396: 100 euro piir peab teenus ise ehitama). Teooriana: agendikood ilma reservi ja lae reegliteta kolib riski sellele, kes esimesena maksab.

## 9. Kuumaid leide

1. **Tõenäoline (eraldatud ei ole kaitstud):** hasartmängu eraldatud kliendiraha on maksejõuetuses ettevõtte vara; kaitse algab usaldusfondist, mitte eraldi kontost. Miks oluline: sama sõna petab igas registris, kus konto asukoht asendab omandi küsimust.
2. **Tõenäoline (parameetriline makse 14–30 päeva):** mõõdik maksab ilma kahju hindamata, hind on baasrisk. Miks oluline: automaatika on võimalik ka seal, kus kahju on vaieldav — valik on poliitika, mitte tehnika.
3. **Fakt (Stripe reserv 30–90 päeva, Amazon DD+7):** platvorm hoiab müüja raha ostja vea tagatisena ilma kohtu ja ilma veata. Miks oluline: tagatise riskikandja võib olla süütu pool, kui register on platvormi oma.
4. **Fakt (hoiuse tagatis 100 000 eurot, 7 tööpäeva):** ette kogutud fond maksab automaatselt, aga laega. Miks oluline: automaatika hind on lagi; ilma laeta automaatikat atlases ei ole.

## 10. Järjekord edasi

1. Agendikoodi algtekst ja stenogramm (tähtaeg 04.01.2027 kell 16:00; lugeda ka lugejate pool, RIA kriteeriumide staatus ja raha küsimused: reserv, lagi, tagasinõue).
2. TI-Hüppe suure uuringu tulemused (2026. aasta lõpus, lugeda koos kasutuse nimetajaga 98/63/20).
3. Kontrollkäik 134 (NIS2 ülevaate PDF ise, Eesti Loto Lisa PDF Äriregistrist, Bloomberg ise, EUR-Lex ise, Gambling Commissioni algtekst, HasMS mängija raha paragrahv).
4. Süntees 116 (kolm küsimust kaardiväljadeks: tasu aeg, kinni seisja pankrotitingimus, automaatika aste laega).

## Allikad (kontrollitud 2026-12-25 browser.search abil)

- Agendikoodi seis: https://grc.plus/regulation/estonia-ai-agent-code-bill/
- TI-Hüppe seis: https://eurydice.eacea.ec.europa.eu/news/estonia-ai-leap-expands-across-general-and-vocational-education ja https://tihupe.ee/en/tulemuslikkuse-mootmine/
- Kindlustuse ettetasu: https://legalclarity.org/what-is-an-insurance-advance-payment-and-how-does-it-work/
- Ettetasu vs osaline makse: https://digest.law/insurance-law/claims-and-loss-payment/payment-of-insured-loss/partial-or-full-payment-or-tender/sources/advance-payments-partial-payments/
- Parameetriline kindlustus: https://bissellandpartners.co.uk/parametric-insurance/ ja https://apexinsurancebrokers.co.uk/wiki-parametric-settlement-speed/
- Hasartmängu kliendiraha: https://peter-collins.uk/player-fund-segregation-in-britain-what-safe-means ja https://cs2.casino/blog/customer-funds
- Eesti hasartmänguõigus: https://www.legal500.com/guides/chapter/estonia-gambling-law
- Amazoni reserv: https://sellercentral-europe.amazon.com/seller-forums/discussions/t/8a25cfdc-51f9-44ff-960b-251997c476ef ja https://ojdigitalsolutions.com/account-level-reserve-amazon/
- Stripe'i reserv: https://support.stripe.com/topics/reserves ja https://www.conciliq.com/guides/stripe-reserve-holding-funds
- Hoiuste tagamine: https://eur-lex.europa.eu/EN/legal-content/summary/deposit-guarantee-schemes.html

*Uuendatud: 2026-12-25 23:17 EET käik, Muse. Fail lisandus, `kaardid.json` v362 ja portaal uuendatud vana koopiaga, midagi ei kustutatud ega üle kirjutatud.*
