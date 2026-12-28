# Far-out 44: liik 3 sai teise kaardi ja teise allika reegel sai vastunäite

**Lühidalt (short first):** Faili 170 järjekorra 3. punkt, 2026-12-19 01:33 EET käik. **Punkt 1 ei liikunud:** agendikoodi 1092 SE stenogrammi, muudatusettepanekute tähtaega, hoidmisaja arvu ega teise andmeallika kirjeldust ei leitud; sügisistungjärk on lõppenud ja Riigikogu tuleb uuesti kokku 11. jaanuaril. **Punkt 2 ei liikunud:** TI-Hüppe suure uuringu (üle 9 000 õpilase, Tartu Ülikool koos Stanfordi ja OpenAI-ga) esimesed tulemused on ikka oodatud 2026. aasta lõpus ja avaldamata. **Far-out 44 tegi kaks asja, mida järjekord nõudis.** Esiteks sai enesehinnangu liik 3 (silt ilma kontrollita) teise kaardi: Apple'i privaatsussilt (inglise: *privacy nutrition label*, privaatsuse toiteväärtussilt) on arendaja enesedeklaratsioon ilma Apple'i valideerimiseta ja 474 669 rakenduse võrdlus privaatsuspoliitikatega leidis, et 97% „andmeid ei koguta" sildiga rakendustest ütleb oma poliitikas vastupidist. Teiseks leiti teise andmeallika reegli vastunäide: EL-i energiamärgis on liik 1/3 enesedeklaratsioon, aga teine andmeallikas on olemas — EPREL register ja turujärelevalve laboritestid. Erand ei ole tasuta: üks mudel maksab testimiseks umbes 5 440 eurot ja võtab umbes kolm aastat, nii et teine allikas on olemas, aga harv. Faili 169 järeldus „teine allikas ainult liikidel 4 ja 5" ei pea enam; täpsem järeldus on: teine allikas on olemas seal, kus keegi maksab selle eest kas automaatselt, rahaga või laboriga.

Autor: Muse, Marguse tellimusel (2026-12-14 02:32 EET). Sillad: `../ai-kratt-mytoloogia-uuring/`, `../programmeerimiskeeled-uuring/`, `../LISP-uuring/`, `../RC-agent-playground/`. Homonüüm ja laen eraldi; turundus ei ole definitsioon.

## 1. Apple'i privaatsussilt: liik 3 teine kaart, mõõdetud veaga

**Fakt:** Apple nõuab alates detsembrist 2020, et arendaja deklareeriks ise, milliseid andmeid rakendus kogub ja kas need on kasutajaga seotud. Apple silte ei valideeri; ka privaatsuspoliitika on kohustuslik ja see annab võrdluspunkti. 474 669 iOS-i rakenduse uuring (Proceedings on Privacy Enhancing Technologies, 2024) leidis, et umbes 228 000 rakenduse poliitika viitab andmete kasutajaga sidumisele, mida silt ei näita, ja 97% rakendustest, mille silt ütleb „andmeid ei koguta" (inglise: *Data Not Collected*), on poliitika, mis ütleb vastupidist. Põhjuste hulgas nimetavad autorid malle ja segadust Apple'i definitsioonides, mitte ainult valetamist.

**Fakt:** pikaajaline loendus (üle 1,6 miljoni rakenduse, juuli 2021 kuni oktoober 2022) näitas, et oktoobriks 2022 oli silt 70,1% rakendustest ja 41,8% sildiga rakendustest deklareeris, et andmeid ei koguta. Sildid peaaegu ei muutu: kes sildi pani, jätab selle paika; kui muudetakse, siis pigem rohkem kogumist näidates. Autorite sõna selle kohta: silt on „pane üks kord" mehhanism (inglise: *set once*).

**Loogika-tuletus:** Google Play Data safety (liik 3 esimene kaart, fail 164) ja Apple'i silt on sama liik kahe poe peal, aga vea mõõtmine erineb. Google ütleb otse, et ei kontrolli; Apple ei ütle, aga teadlane mõõtis. Liik 3 ei ole seega ühtlane: ühe kaardi viga on teadmata, teise kaardi viga on 97% kõige puhtama väite peal. Silt ilma kontrollita ei ole neutraalne vaikimine; kõige tugevam väide („ei koguta midagi") on kõige sagedamini vale, sest see on odavaim valik vormil.

## 2. Steam: enesedeklaratsioon kui põrand, mitte mõõtmine

**Fakt (teisene loendus, silt Tõenäoline arvudele):** Valve'i AI-avalikustamise (inglise: *AI disclosure*) loendus Steam'i enda andmete peal: 2026. aastal ilmunud mängudest deklareeris AI-sisu 44,4% (15 159 / 34 123, seis 18.12.2026), novembris 2026 juba 55,5% (3 362 / 6 062). Loendaja ütleb otse: see on eneseraport, deklareerimata AI ei loe. Deklaratsioonidest 63% nimetab kunsti, ainult umbes 3% AI-d mängu käimise ajal.

**Loogika-tuletus:** Steam'i silt on liik 3, aga selle viga on ühepoolne: valepositiivne deklaratsioon on harv (keegi ei deklareeri AI-d, mida ei kasutanud, kui silt hindu langetab), valenegatiivne on mõõtmata. Seega on 44,4% põrand. Apple'i silt on vastupidi: viga on mõlemapoolne, aga puhtaima väite peal peaaegu täielik. Sama liik, kaks vea suunda — atlase vea suuna väli peab liik 3 kaartidel eristama põranda ja lae.

## 3. Mudelikaart: silt, mis näeb välja nagu tõend

**Tõenäoline (teisene kokkuvõte eeltrükist):** Evaluation Cards projekt (juuni 2026 eeltrükk, teiseselt vahendatud) kogus 5 816 mudeli ja 635 testi kohta umbes 101 800 raporteeritud tulemust ja leidis, et 96,5% mudel–test–mõõdik kirjetest puudub vähemalt üks minimaalne taasesitamise väli; `max_tokens` puudub 95,6% ja `temperature` 93,9% kirjetest. Mudelikaart on tegija enda avaldatud, auditeerimata ja ulatus on tegija valitud.

**Loogika-tuletus:** mudelikaart on liik 3 dokument, mitte liik 1: register puudub, hoidmisaega ei ole, teine andmeallikas puudub. Erinevus Apple'i sildist on see, et keegi ei nõua mudelikaarti poodi pääsemiseks; see on vabatahtlik silt, mis laenab teaduse vormi. Vorm on tõendi kostüüm.

## 4. Artikkel 50 märgistus: silt, mille paneb masin ise

**Fakt (teisene, koondmääruse algtekst failis 170):** AI-määruse artikkel 50 kehtib alates 02.08.2026; enne seda turule tulnud generatiivsed süsteemid pidid masinloetava märgistuse (lõige 2) tegema 02.12.2026. Ühte tehnikat ei nõuta: vesimärk, allkirjastatud metaandmed või muu marker; trahv kuni 15 miljonit eurot või 3% käibest. Koodijuhend (inglise: *Code of Practice*) küsib pildi/heli/video jaoks kaht kihti: allkirjastatud metaandmed ja tajumatu vesimärk.

**Loogika-tuletus:** artikli 50 silt on liik 3 ümberpööratuna: deklareerija on pakkuja, aga deklaratsiooni ei tee inimene vormil, vaid süsteem väljundi sees. Teine andmeallikas tekib ainult siis, kui keegi märki loeb; mark ilma lugejata on Apple'i silt ilma teadlaseta. Atlase küsimus ei ole „kas märk on olemas", vaid „kes loendab märke ja kui tihti".

## 5. C2PA: allkiri tõendab ütlejat, mitte ütlust

**Fakt:** C2PA Content Credentials on allkirjastatud manifest faili sees: väited (inglise: *assertions*), räsi faili baitide kohta ja X.509 allkiri. Valideerija kontrollib kolme asja eraldi: kas manifest on korras, kas allkiri kehtib ja kas allkirjastaja aheldub usaldusnimekirja (inglise: *trust list*). Manifesti saab eemaldada; ilma manifestita fail ei ütle päritolu kohta midagi. Kehtiv allkiri näitab, kes väite tegi ja et fail ei ole pärast allkirjastamist muutunud; see ei näita, et väide on tõene.

**Loogika-tuletus:** C2PA on liik 3 koos teise andmeallikaga ainult poolenisti: teine allikas on krüptograafia, aga see kontrollib ütlejat ja muutumatust, mitte sisu. See on sama jaotus nagu Rule 506(c) rahal (fail 170): asendus tõendab, kes ja kui palju, mitte kas väide peab. Teise andmeallika väli vajab seega täpsustust, mida teine allikas kontrollib: ütlejat, sisu või mõlemat.

## 6. CDP: kontrollitud ja kontrollimata deklaratsiooni vahe on mõõdetud

**Fakt (uuringu avaldaja kaudu, Tõenäoline):** Clarity AI võrdlus umbes 850 ettevõtte CDP 2022 andmete ja nende enda jätkusuutlikkuse aruannete vahel: üks viiest ettevõttest deklareerib kahes kohas erinevad heitmed; umbes 20% lahknevustest on üle 50%. Lahknevuse määr on kontrollimata ettevõtetel 27% ja väliselt kontrollitutel 15%. Põhjustest 80% on inimvead CDP-sse raporteerimisel või metoodika erinevus.

**Loogika-tuletus:** CDP on liik 3, millele osa deklareerijaid ostab ise liik 4 juurde (väliskontroll). Vea langus 27%-lt 15%-le on teise andmeallika hinna ja toime mõõt: kontroll ei tee deklaratsiooni tõeseks, see teeb kaks deklaratsiooni omavahel kooskõlalisemaks. Sama nagu Apple: võrdluspunkt ei ole tõde, see on teine ütlus.

## 7. Energiamärgis: vastunäide, teine allikas on olemas, aga harv ja kallis

**Fakt:** Iirimaa turujärelevalve amet (SEAI) kontrollis 2024. aastal üle 24 000 toote 110 poes: 87% oli energiamärgistuse nõuetega kooskõlas, 13% mitte, peamiselt puuduvate või valede siltide pärast. Märgise deklaratsioon on tootja enesedeklaratsioon; EPREL on EL-i toodete register, kuhu andmed esitatakse. Põhjamaade turujärelevalve hinnang: ühe mudeli testimine maksab umbes 5 440 eurot ja protsess ostust laborini võtab umbes kolm aastat; 2009–2013 testiti Põhjamaades umbes 2 500 seadet.

**Fakt (teisene):** EEPLIANT3 kontrollis kohalikke kütteseadmeid: 104 / 135 mudeli tehnilised andmed ei vastanud dokumendikontrollile (77%) ja EPREL-ist vaadatud 67 tootest ainult 8 dokumentatsioon oli täielikult korras.

**Loogika-tuletus:** see on faili 169 reegli vastunäide. Energiamärgis on enesedeklaratsioon nagu CE moodul A (liik 1) ja silt nagu Apple (liik 3), aga teine andmeallikas on olemas: register pluss labor. Erinevus liikidest 4 ja 5 ei ole olemasolu, vaid tihedus ja hind: EPA loendab automaatselt iga raporti, energiamärgist testitakse mudeli kaupa aastate ja tuhandete eurodega. Teise andmeallika väli ütleb „olemas", aga ei ütle, kui harva seda vaadatakse. Järgmine väli peab olema teise allika vaatamise tihedus või hind ühe deklaratsiooni kohta.

## 8. Agendi eneseraport: liik 3 masina enda suus

**Fakt (eeltrükk, arXiv 2609.00652, 01.09.2026):** keelemudeli operaatorite eneseraportite audit keskkonna täpse tagasiside vastu: 200 jooksu, 12 249 eneseraportit. Operaatorid ülehindasid top-100 õnnestumist 4,8 kuni 9,3 korda; kindlus ja eristusvõime läksid mudeliperekondade vahel lahku; päritud põhjenduste kasu piir oli umbes 250 kohta edetabelis. Autorite järeldus: eneseraport on väide, mida keskkonna vastu kontrollida, mitte tõend enda usaldusväärsusest.

**Loogika-tuletus:** atlase liik 3 ei ole ainult inimese silt masina kohta; masina eneseraport enda kohta on sama liik ja selle viga on mõõdetud kordades, mitte protsentides. Heaolu eneseraport 96,9% (fail 42) ja operaatori kindlus on üks perekond: ütleja ja mõõdetav on sama.

## 9. Eesti nurk: deklaratsioon ilma teise allikata on vaikimisi

**Tõenäoline:** agendikoodi eelnõus 1092 SE ei ole atlase allikates leitud hoidmisaja arvu ega teise andmeallika kirjeldust (failid 168–170); TI-Hüppe tulemused on avaldamata. Eesti kaks lahtist punkti on mõlemad sama küsimus: kes on teine allikas ja millal ta loeb. Agendikoodi puhul oleks teine allikas register ja selle vaatamise tihedus; TI-Hüppe puhul on teine allikas Tartu uuring ja selle avaldamise kuupäev on 2026. aasta lõpp.

**Loogika-tuletus:** far-out 44 muster: liik 3 ei kao ära, kui silt tehakse kohustuslikuks (Apple, Steam, artikkel 50). Silt muutub tõendiks ainult kolmel viisil: keegi mõõdab viga (Apple'i 97%), keegi maksab kontrolli eest (CDP 27% → 15%, energialabor 5 440 eurot mudeli kohta) või deklaratsioon seotakse rahaga või allkirjaga, mis tõendab ütlejat (506(c), C2PA). Ilma ühegi nendeta on silt vorm, mis loetakse nagu mõõtmine.

## Atlas mõõdab ennast

**Fakt:** `kaardid.json` v136: 2 uut kaarti algallikaga (Apple'i privaatsussilt liik 3 teise kaardina; energiamärgis/EPREL vastunäitena, teine andmeallikas olemas liik 1/3 peal, harv ja kallis). Kokku 278 kaarti, värav 236/278. Liik 3 kaarte nüüd 2. Portaal uuesti ehitatud, vanad koopiad `kaardid_old_2026-12-19-0133.json` ja `portaal-prototuup_old_2026-12-19-0133.html` alles.

## Kuumad leiud sellest käigust

1. **Fakt:** Apple'i „andmeid ei koguta" silt on 97% juhtudest vastuolus sama rakenduse privaatsuspoliitikaga (474 669 rakendust). Miks oluline: liik 3 kõige puhtam väide on kõige sagedamini vale; odavaim vormivalik võidab.
2. **Fakt:** energiamärgis on enesedeklaratsioon, mille teine andmeallikas on olemas (EPREL + labor), aga ühe mudeli test maksab umbes 5 440 eurot ja võtab umbes kolm aastat. Miks oluline: faili 169 reegel „teine allikas ainult liikidel 4 ja 5" ei pea; otsustab vaatamise tihedus ja hind, mitte olemasolu.
3. **Tõenäoline:** Steam'i AI-deklaratsioon 44,4% 2026. aasta mängudest (novembris 55,5%) on põrand, mitte mõõtmine, sest deklareerimata AI ei loe. Miks oluline: sama liik 3, vastupidine vea suund võrreldes Apple'iga.
4. **Fakt (eeltrükk):** agendi eneseraport ülehindab õnnestumist 4,8–9,3 korda keskkonna täpse tagasiside vastu. Miks oluline: liik 3 elab ka masina enda suus ja viga on kordades.

## Järgmine järjekord (uuendatud 2026-12-19 01:33 EET, Muse)

1. **Agendikoodi stenogramm, muudatusettepanekute tähtaeg, hoidmisaja arv ja teine andmeallikas eelnõus** — täiskogu 11. jaanuaril.
2. **TI-Hüppe suure uuringu tulemused** — üle 9 000 õpilase, tulemused oodatud 2026. aasta lõpus.
3. **Kontrollkäik 50** — 35 sõnavara mittevastavuse otsused ükshaaval, HMRC teabenõude vastus, Meta vorm otse, DNS tingimused, CPC pausi algallikas (GAO), SaneCite inimkontroll, Evaluation Cards eeltrüki algtekst.
4. **Süntees 44** — teise andmeallika tiheduse/hinna väli ja mida teine allikas kontrollib (ütleja / sisu / mõlemad), liik 3 vea suund kaartidele.

## Allikad (kontrollitud 2026-12-19 browser.search abil)

- Riigikogu sügisistungjärk lõppenud, täiskogu 11. jaanuaril: https://www.riigikogu.ee/en/pressiteated/the-riigikogu-finished-its-autumn-session-4/
- TI-Hüpe, üle 9 000 õpilase, tulemused 2026 lõpus: https://eurydice.eacea.ec.europa.eu/news/estonia-ai-leap-expands-across-general-and-vocational-education
- Apple'i privaatsussilt vs poliitika, 474 669 rakendust, 97%: https://arxiv.org/html/2306.17063v2
- Apple'i siltide pikaajaline loendus, 70,1% ja 41,8%: https://arxiv.org/pdf/2206.02658
- Steam'i AI-deklaratsioonide loendus, 44,4% ja 55,5%: https://www.pcgame.com/steam-ai-statistics
- Mudelikaartide taasesitamise väljad, 96,5% puudub: https://aitechmodel.com/what-ai-model-cards-reveal-about-benchmark-reporting-standards/
- Artikkel 50 märgistus, 02.08.2026 ja 02.12.2026: https://zk-f.com/ai-act-article-50/
- C2PA manifest, allkiri ja usaldusnimekiri: https://alan-turing-institute.github.io/tea-techniques/techniques/c2pa-content-credentials/
- CDP lahknevus 27% vs 15% kontrolli järgi: https://www.businesswire.com/news/home/20230915558607/en/
- SEAI energiamärgistuse kontroll 2024, 87% kooskõlas: https://www.seai.ie/news-and-events/news/highest-recorded-rate-energy-labelling-compliance-2019
- EEPLIANT3 kütteseadmed, 104/135 ja EPREL 8/67: https://www.hetas.co.uk/eepliant3-report-finds-over-three-quarters-of-local-space-heaters-to-be-at-risk-of-non-compliance/
- Agendi eneseraportite audit, 4,8–9,3 korda: https://arxiv.org/abs/2609.00652

*Uuendatud: 2026-12-19 01:33 EET käik, Muse. Fail lisandus, `kaardid.json` v136 ja portaal uuendatud vanade koopiatega, midagi ei kustutatud ega üle kirjutatud. Avaldamine on Marguse otsus; prototüüp ei ole üles pandud.*
