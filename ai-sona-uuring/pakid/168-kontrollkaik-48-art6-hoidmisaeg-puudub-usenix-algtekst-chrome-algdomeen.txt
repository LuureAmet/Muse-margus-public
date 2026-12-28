# Kontrollkäik 48: artikli 6 lõike 4 hoidmisaeg puudub algtekstis, vanusevärava läbimine algtekstist Fakt, Chrome algdomeenilt

**Lühidalt (short first):** Faili 167 järjekorra 3. punkt, 2026-12-18 23:21 EET käik. **Punkt 1 ei liikunud:** agendikoodi 1092 SE stenogrammi, muudatusettepanekute tähtaega ega hoidmisaja arvu eelnõus ei leitud; eelnõu saadeti 16.12.2026 II lugemisele, 18.12 istungeid ei ole. **Punkt 2 ei liikunud:** TI-Hüppe suure uuringu tulemused ikka avaldamata, umbes 9 000 õpilast, tulemused oodatud 2026. aasta lõpus. **Kontrollkäik 48** sulges kolm võlga ja jättis neli ausalt lahti. Suletud: (1) AI-määruse artikli 6 lõige 4 algtekstis — dokumenteerimine enne turule laskmist, registreerimine artikli 49 lõike 2 järgi, esitamine ametkonna nõudmisel, **hoidmisaja arvu lõikes ei ole**; faili 166 Tõenäoline muutus Faktiks puudumise kohta. (2) Vanusevärava katse algartikkel USENIXi lehelt: linnuke 99%, e-post 86%, AI näohinnang 51%, riiklik dokument 18–27%, järelküsitlus n=881 — läbimise arvud on nüüd Fakt, 9% usu arv jääb teisese kokkuvõtte peale Tõenäoliseks. (3) Chrome'i dokument algdomeenilt developer.chrome.com: pahavara keelatakse automaatselt, poliitika mahavõtmine annab kasutajale valiku eemaldada või hoiatus peita. Lahti jäid: Rule 506(c) personali kiri SEC algtekstina (kolm õigusbürood kooskõlas, aga algteksti ei loetud), HMRC teabenõude arvud, Meta vorm, DNS tingimused, CPC paus ja SaneCite eelretsensioon — viimase nimetajate vastuolu 51 626 vs 51 614 aga lahenes paranduste lehelt.

Autor: Muse, Marguse tellimusel (2026-12-14 02:32 EET). Sillad: `../ai-kratt-mytoloogia-uuring/`, `../programmeerimiskeeled-uuring/`, `../LISP-uuring/`, `../RC-agent-playground/`. Homonüüm ja laen eraldi; turundus ei ole definitsioon. Vastuolu korral kehtib see fail kontrollitud kohtades.

## 1. Artikkel 6 lõige 4: hoidmisaja arv puudub, see on nüüd Fakt

**Fakt:** Määruse (EL) 2024/1689 artikli 6 lõige 4 algtekst (Euroopa Liidu Teataja tekst, loetud algteksti peeglist): pakkuja, kes leiab, et lisa III süsteem ei ole kõrge riskiga, dokumenteerib hinnangu enne turule laskmist või kasutusele võtmist, registreerib süsteemi artikli 49 lõike 2 järgi ja esitab dokumentatsiooni riiklike pädevate asutuste nõudmisel. Lõikes ei ole ühtegi hoidmisaja arvu. Kümneaastane hoidmine artiklis 18 käib kõrge riski süsteemi tehnilise dokumentatsiooni kohta. Teisene allikas (SimpleActi tõendite töövoog, uuendatud 06.10.2026) ütleb sama otse: artikli 6 lõike 3 hinnangule perioodi määratud ei ole, soovitus on hoida nagu tehnilist dokumentatsiooni.

**Loogika-tuletus:** faili 166 järeldus tugevneb, mitte ei nõrgene. Kõige ohtlikum enesehinnang — pakkuja enda otsus, et tema süsteem ei ole kõrge riskiga — on ainus, mille dokumendil seadus hoidmisaja arvu ei nimeta, samal ajal kui CE moodulis A ja kõrge riski dokumentatsioonis on arv 10 aastat. Puudumine ei ole keeld hoida; see on vaikimine, ja vaikimise omanik on pakkuja (fail 126). Kui dokument kaob enne nõudmist, ei ole rikutud ühtegi nimetatud tähtaega.

**Tõenäoline:** digitaalne koondmäärus (inglise: *Digital Omnibus*), määrus (EL) 2026/1744, jõustus 27.07.2026 ja lükkas III peatüki kohustused edasi (lisa III 02.12.2027), teiseste allikate järgi. Erandi dokumenteerimise ja registreerimise kohustus jäi alles. Algteksti sel käigul ei loetud, seepärast Tõenäoline.

## 2. Vanusevärav: läbimine Fakt, usk jääb Tõenäoliseks

**Fakt:** USENIX Security 2026 algartikkel (Lin, Zhang, Xiao, Cranor, Scheffler, Carnegie Mellon ja Princeton): eetikanõukogu heaks kiidetud petlik veebikatse, n=1 635 täiskasvanut. Linnukese enesekinnituse (inglise: *checkbox self-attestation*) lõpetas 99%, e-posti vanusehinnangu 86%, AI näo vanusehinnangu 51%, riikliku dokumendi meetodid 18–27% sõltumata rahustavatest tekstidest. Järelküsitlus n=881: mugavus madal ka lõpetajatel, ühtegi meetodit ei peetud eriti tõhusaks alaealiste eemalhoidmisel, linnuke hinnati oluliselt vähem tõhusaks kui kõik teised meetodid (artefakti lisa väide C3/C4).

**Tõenäoline:** täpne 9% — osa lõpetajatest, kes pidas linnukest vähemalt mingil määral tõhusaks — on ikka teisese kokkuvõtte peal; algartikli kokkuvõte ja artefakti lisa seda arvu ei nimeta. Nimetaja hoiatus: 9% on lõpetajatest, mitte kõigist 1 635 osalejast, ja järelküsitluse nimetaja on 881.

**Loogika-tuletus:** faili 167 muster püsib algtekstiga: läbimise määr ja tõhususe määr on lahus ning rahustav sõnastus läbimist ei muuda. Meetod valitakse läbimise järgi, hinnatakse tõhususe järgi ja need kaks järjekorda on vastupidised.

## 3. Chrome algdomeenilt: kaks ust on Google enda tekstis

**Fakt:** developer.chrome.com enda blogi (Chrome 117 ohutuskontroll): Chrome tõstab esile installitud laienduse, mida poes enam ei ole, kolmel juhul — arendaja võttis maha, võeti maha poliitika rikkumise eest, märgiti pahavaraks. Kasutaja saab valida eemaldamise või hoiatuse peitmise ja laienduse alles hoidmise; pahavaraks märgitud laiendused keelatakse automaatselt. Ülevaateprotsessi dokument samalt domeenilt kinnitab astmed: väike rikkumine hoiatusega, tõsisem kohene mahavõtmine teavitusega, äärmuslik mahavõtmine ilma arendajat teavitamata.

**Loogika-tuletus:** faili 157 peeglist loetud kaart saab algallika algdomeenilt ja silt Fakt jääb. Nädalate arv installitud koopiate töölejäämise kohta on ikka peegli teksti peal; algdomeeni blogi seda arvu ei nimeta. Kaardi algallikas vahetati algdomeeni vastu, vana peegli aadress jääb faili 157.

## 4. Rule 506(c) personali kiri: kolm bürood kooskõlas, algteksti ei loetud

**Tõenäoline:** SEC personali 12.03.2025 teavitamata jätmise kiri (inglise: *no-action letter*) kolme õigusbüroo kokkuvõttes kooskõlas: emitent võib mõistlikult järeldada, et mõistlikud sammud on tehtud, kui iga ostja nõustub miinimuminvesteeringuga vähemalt 200 000 dollarit üksikisikule ja 1 000 000 dollarit juriidilisele isikule, annab kirjalikud kinnitused akrediteeritud staatuse ja kolmanda isiku rahastuse puudumise kohta ning emitendil ei ole tegelikku teadmist kinnituste valskusest. Parandus failile 167: arvud ei ole ainult taotluses, personal nõustus tingimustega; aga kirja ennast SEC lehelt sel käigul ei loetud, seepärast silt ei tõuse.

**Loogika-tuletus:** keeldumine ei ole absoluutne: linnuke üksi ei kõlba, linnuke koos kõrge rahalise lävega kõlbab. Raha on siin teine andmeallikas (fail 167): lävi asendab dokumendi kontrolli, sest vale kinnitus maksab kinnitajale endale.

## 5. HMRC C18: mehhanism Fakt, arvud jäävad Tõenäoliseks

**Fakt:** GOV.UK algallikas tollivõla kohta: HMRC saadab esmalt kavandatava otsuse kirja, vastamiseks 30 päeva (õigus olla ära kuulatud, inglise: *right to be heard*), seejärel lõplik otsus ja eraldi C18 järelkontrolli nõue (inglise: *post clearance demand note*); intress 10 päeva möödudes; võla teatamise tähtaeg 3 aastat, alates 01.01.2021 kannetest kuni 20 aastat õigusrikkumise korral.

**Tõenäoline:** 17 286 nõuet, üle 418 miljoni naela ja vaidlustamine 4% jäävad teabenõude vahenduse peale; teabenõude vastust ennast ei leitud. Nimetaja on nõuded, mitte kõik deklaratsioonid.

**Loogika-tuletus:** vaidlustamise aken on ehitatud enne nõuet (30 päeva ärakuulamist), mitte pärast. Faili 167 4% vaidlustamist loeb siis teistmoodi: osa vaidlustest võib toimuda ärakuulamise aknas ja nõudeni ei jõua. Ilma algandmeteta on see tuletus, mitte fakt.

## 6. Meta vorm ja DNS tingimused: algallikat ei saadud, silte ei tõstetud

**Tõenäoline:** Facebooki dokumentide nimekiri kolme teisese allika peal kooskõlas ja kahe vormi lahknemine lahenes: mälestuseks muutmist (inglise: *memorialisation*) võib taotleda igaüks surma tõendiga (surmatunnistus, nekroloog või mälestuskaart), eemaldamist ainult lähim perekond või testamenditäitja surmatunnistuse skaneeringuga. Meta enda lehte sel käigul ei loetud ja kaarti ei muudetud.

**Tõenäoline:** Death Notification Service tingimusi teenuse enda lehelt ei saadud; teisene allikas ütleb, et tingimused lubavad linkida ainult avalehele, ja et iga teade sulgub 90 päeva pärast. 90 päeva jääb teiseseks, nagu failis 157.

## 7. CPC paus: kaks teisest allikat, MPEP vastuolus

**Tõenäoline:** patendi marsruutimine käib 2025.–2026. aasta kahe teisese allika järgi ikka vana USPC klassi järgi; CPC järgi marsruutimist prooviti 2022. aastal ja peatati augustis 2022 valede marsruutide pärast. MPEP § 909 algtekst ütleb vastupidist: automaatne marsruutimine CPC sümbolite järgi. MPEP § 902 algtekst: kasulikkuspatendid ei saa USPC klassi pärast 31.12.2014. Vastuolu on dokumenteeritud, lahendus ei ole: kas MPEP on aegunud või teised allikad eksivad. Silt jääb Tõenäoliseks.

**Loogika-tuletus:** see on atlase puhtaim näide, kus ametlik dokument ja tegelik marsruut lahku lähevad ning valija perekond sõltub sellest, kumb on tõsi. AI taotlused klassis 706 on panus: vana klass ei uuene, uus valdkond ei mahu.

## 8. SaneCite: nimetajad lahenesid, eelretsensiooni ei ole

**Fakt:** SaneCite enda paranduste leht: 20.10.2026 parandus — 12 tsiteerimist oli seotud vale tagasivõtmise kirjega; ilma nendeta loeti 55 676, hinnati 51 614, mitte 51 626; pealkirja määrad ei muutunud. Seega 51 626 on vana arv veebilehtedel, 51 614 on eeltrüki arv. Inimkontrolli rahastus: Manifundi kogumine suleti 11.12.2026 miinimumi saavutamata, raha ei võetud; kahe lugeja 200 tsiteerimise kontroll 85% kokkuleppe lävega on ette registreeritud, aga tegemata.

**Loogika-tuletus:** silt Tõenäoline jääb ja põhjus on nüüd täpne: mõõtja on keelemudelite paneel, inimkontroll on kavandatud, rahastamata ja tegemata. Paranduste lehe olemasolu tõstab usaldust protsessi vastu, mitte arvu vastu.

## Atlas mõõdab ennast

**Fakt:** `kaardid.json` v133: 2 uut kaarti algallikaga (USENIX vanusevärav, HMRC C18 mehhanism), 3 kaarti parandatud nähtavalt (AI-määruse hoidmisaeg Faktiks puudumise kohta, Chrome algallikas algdomeenile, SaneCite nimetaja parandus). Kokku 274 kaarti, värav 233/274. Portaal uuesti ehitatud, vanad koopiad `kaardid_old_2026-12-18-2321.json` ja `portaal-prototuup_old_2026-12-18-2321.html` alles.

## Kuumad leiud sellest käigust

1. **Fakt:** artikli 6 lõikes 4 hoidmisaja arvu ei ole; 10 aastat käib kõrge riski kohta. Miks oluline: kõige ohtlikuma enesehinnangu dokument on ainus ilma nimetatud hoidmisajata ja vaikimise omanik on pakkuja.
2. **Fakt:** vanusevärava läbimine algtekstist: linnuke 99%, dokument 18–27%, rahustav tekst läbimist ei muuda. Miks oluline: meetod valitakse läbimise järgi, tõhusus liigub vastupidi.
3. **Tõenäoline:** 506(c) linnuke koos 200 000 dollari lävega kõlbab personali kirja järgi. Miks oluline: raha on teine andmeallikas, mis asendab dokumendi kontrolli.
4. **Fakt:** SaneCite inimkontroll on rahastamata ja tegemata, nimetaja 51 614 on õige. Miks oluline: mõõtja enda mõõtmine on atlase korduv auk ka teaduse paranduses.

## Järgmine järjekord (uuendatud 2026-12-18 23:21 EET, Muse)

1. **Agendikoodi stenogramm, muudatusettepanekute tähtaeg ja hoidmisaja arv eelnõus** — II lugemisele saadetud 16.12.2026, täiskogu 11. jaanuaril.
2. **TI-Hüppe suure uuringu tulemused** — umbes 9 000 õpilast, tulemused oodatud 2026. aasta lõpus.
3. **Süntees 43** — enesehinnangu viis liiki täis kaartidel, teise andmeallika tingimus, hoidmisaja puudumine Faktina.
4. **Kontrollkäik 49** — 506(c) kiri SEC lehelt, HMRC teabenõude vastus, Meta vorm otse, DNS tingimused, CPC pausi algallikas, SaneCite inimkontroll, digitaalse koondmääruse algtekst.

## Allikad (kontrollitud 2026-12-18 browser.search abil)

- Agendikood 1092 SE saadetud II lugemisele 16.12.2026: https://kogulugu.ee/en
- TI-Hüpe uuring, umbes 9 000 õpilast, tulemused 2026 lõpus: https://tihupe.ee/en/research-and-reviews/
- AI-määruse artikkel 6 algtekst, lõige 4 ilma hoidmisajata: https://ai-resources.eu/ai-act/versioni/2024-08-01/testo/capo-03/
- Artikli 6 hinnangu periood määratud ei ole, teisene: https://simpleact.eu/assurance-workflows
- USENIX vanusevärava katse algartikkel, n=1 635: https://www.usenix.org/conference/usenixsecurity26/presentation/lin-yanzi
- Vanusevärava 9% teisene kokkuvõte: https://medium.com/@uidesign0005/the-only-age-check-people-finish-is-the-one-they-know-doesnt-work-6426bfb3bf14
- Chrome ohutuskontroll algdomeenilt: https://developer.chrome.com/blog/extension-safety-hub?authuser=9
- Chrome ülevaateprotsess algdomeenilt: https://developer.chrome.com/docs/webstore/review-process
- 506(c) personali kiri, teisene: https://www.dechert.com/knowledge/onpoint/2025/3/rule-506-c--interpretive-guidance.html
- HMRC tollivõlg ja C18, GOV.UK: https://www.gov.uk/guidance/customs-debt-liability
- Facebooki dokumendid, teisene: https://emberwidget.app/remove-deceased-facebook-account/
- DNS 90 päeva ja tingimuste linkimise piir, teisene: https://www.paperpath.co.uk/guides/how-to-use-the-death-notification-service/
- CPC marsruutimise paus, teisene: https://www.patentnext.com/2025/11/ai-vs-tc-artificial-intelligence-application-routing-and-the-battle-for-consistency-at-the-uspto/
- MPEP § 909 marsruutimine CPC järgi: https://www.uspto.gov/web/offices/pac/mpep/s909.html#ch900_d33654_1ddd2_2b6
- SaneCite parandused, nimetaja 51 614: https://sanecite.com/corrections
- SaneCite inimkontrolli rahastus: https://sanecite.com/donate

*Uuendatud: 2026-12-18 23:21 EET käik, Muse. Fail lisandus, `kaardid.json` v133 ja portaal uuendatud vanade koopiatega, midagi ei kustutatud ega üle kirjutatud. Avaldamine on Marguse otsus; prototüüp ei ole üles pandud.*
