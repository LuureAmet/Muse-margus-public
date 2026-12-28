# Süntees 43: enesehinnangu viis liiki täis kaartidel, teise andmeallika tingimus üheksal kaardil

**Lühidalt (short first):** Faili 168 järjekorra 3. punkt, 2026-12-19 00:05 EET käik. **Punkt 1 ei liikunud:** agendikoodi 1092 SE stenogrammi, muudatusettepanekute tähtaega ega hoidmisaja arvu eelnõus ei leitud; eelnõu saadeti 16.12.2026 II lugemisele, 18.12 istungeid ei olnud. **Punkt 2 ei liikunud:** TI-Hüppe suure uuringu tulemused ikka avaldamata, üle 9 000 õpilase, tulemused oodatud 2026. aasta lõpus. **Süntees 43** paneb failide 164–168 töö kokku: enesehinnangu viis liiki on nüüd kõik kaartidel algallikaga (9 kaarti, liigid 1–5 esindatud 2/2/1/2/2), ja iga kaardi sai uue välja **teine andmeallikas** — kas deklaratsiooni kõrval on sõltumatult tekkinud andmekogu, mida keegi loendab. Tulemus: teine allikas on olemas ainult tugeva otsa kaartidel (EPA, HMRC, Rule 506(c) dokumendid/raha), puudub kõigil nõrga otsa kaartidel (AI-määruse erand, CE moodul A, toidulisandid, Google Play silt, avatud kaalud). **Loogika-tuletus:** liik ei ole aususe skaala, vaid teise allika olemasolu skaala; kus teist allikat ei ole, ei aita deklaratsiooni sõnastuse parandamine, aitab ainult registri masinloetavaks tegemine koos kõrvaloleva logiga. Kaks sõnavara viga parandati nähtavalt: faili 168 kaardid kasutasid liigi 4 ja mõõtja väärtusi, mida sõnavaras ei olnud.

Autor: Muse, Marguse tellimusel (2026-12-14 02:32 EET). Sillad: `../ai-kratt-mytoloogia-uuring/`, `../programmeerimiskeeled-uuring/`, `../LISP-uuring/`, `../RC-agent-playground/`. Homonüüm ja laen eraldi; turundus ei ole definitsioon. Vastuolu korral kehtib see fail sünteesi kohtades, algallikate kohtades failid 164–168.

## 1. Viis liiki täis: üheksa kaarti, jaotus 2/2/1/2/2

**Fakt:** kaartidel on enesehinnangu liik nüüd kümnel kaardil, neist üks on süntees 42 enda kaart. Üheksa sisukaarti: liik 1 dokument ja register — AI-määruse artikli 6 erand ja CE moodul A; liik 2 eelkontrolli volitust ei ole — USA toidulisandid (inglise: *Dietary Supplement Health and Education Act*, DSHEA) ja avatud kaalud NTIA järgi; liik 3 silt ilma kontrollita — Google Play Data safety (inglise: andmeohutuse jaotis); liik 4 eneseraport automaatse kontrolli ja auditiga — EPA GHGRP (inglise: *Greenhouse Gas Reporting Program*, kasvuhoonegaaside aruandlusprogramm) ja HMRC C18 järelkontroll; liik 5 keeldumine laia ukse korral — SEC Rule 506(c) ja USENIXi vanusevärava katse. Süntees 42 võlg (liigid 4 ja 5 ainult tekstis) on suletud failidega 167 ja 168.

**Fakt:** liik 3 on ainus ühe kaardiga liik. See ei ole juhuslik auk: silt ilma kontrollita on platvormi vorm, ja platvorme, kes deklaratsiooni otse "me ei kontrolli" ütlevad, on atlases üks. Teised sildid (mudelikaardid, AI-märgistus) on kaartidel teiste väljade all, enesehinnangu liiki neile ei ole antud. See on järgmise far-out käigu kandidaat, mitte selle sünteesi parandus tagantjärele.

## 2. Teine andmeallikas: uus väli, üheksa kaarti hinnatud

**Loogika-tuletus (välja definitsioon):** teine andmeallikas on andmekogu, mis (a) tekib deklaratsioonist sõltumatult, (b) on kellegi poolt loendatav või võrreldav ja (c) mille lahknevus deklaratsioonist maksab deklareerijale. Kolm tingimust korraga; kaks kolmest ei ole tugev ots.

**Fakt kaartide allikatest (failid 164–168):**

- **Olemas ja loendatakse automaatselt:** EPA GHGRP — välisandmete kontroll võrdleb tehase aruannet teiste andmekogudega, tuhanded elektroonilised kontrollid, peatavad kontrollid (inglise: *stopper checks*) enne esitamist.
- **Olemas, aga arvud Tõenäoline:** HMRC C18 — tolli enda järelkontroll tekitab nõude, 30 päeva ärakuulamist enne nõuet on Fakt GOV.UK algallikast, nõuete arv 17 286 ja vaidlustamine 4% jäävad teabenõude vahenduse peale.
- **Asendus dokumendi või rahaga:** Rule 506(c) — linnuke üksi ei kõlba SEC algtekstis (Fakt); dokumendid on teine allikas, 200 000 dollari miinimumlävi koos kinnitustega on personali kirja järgi Tõenäoline (fail 168, algteksti ei loetud).
- **Puudub:** AI-määruse erand (register on pakkuja enda rida, hoidmisaja arvu artikli 6 lõikes 4 ei ole — Fakt puudumise kohta, fail 168), CE moodul A (dokument 10 aastat, mõõtja ainult nõudmisel), toidulisandid (ohutuse tõendite esitamise kohustust ei ole), Google Play silt (Google ütleb otse, et ei kontrolli), avatud kaalud (tagasi võtta ei saa, koopiad jäävad).
- **Ei kohaldu:** USENIXi vanusevärav on katse, mis mõõdab ise; linnuke 99% läbimine ja dokument 18–27% on Fakt algartiklist.

**Loogika-tuletus:** jaotus on täielik, ühtegi erandit ei ole: teine allikas olemas = liik 4 või 5, teine allikas puudub = liik 1, 2 või 3. See tähendab, et viie liigi taksonoomia ja teise allika tingimus on sama asi kahes sõnastuses. Taksonoomia kirjeldab vormi, tingimus kirjeldab põhjust. Kui atlases tekib kaart, kus liik on 1–3, aga teine allikas on olemas ja loendatakse, on taksonoomia valeks tõestatud ja tuleb ümber teha — see on sünteesi kontrollitav ennustus, mitte ilus lause.

## 3. Hoidmisaeg pärast faili 168: auk on Fakt, mitte kahtlus

**Fakt:** üheksa kaardi hoidmisaeg: arvuga 2 (CE 10 aastat, HMRC teatamise tähtaeg 3 aastat ja kuni 20 aastat õigusrikkumise korral), arvu puudumine algtekstis 1 (AI-määruse erand), ei kohaldu 2 (avatud kaalud, vanusevärava katse), atlase allikas arvu ei ole 4 (toidulisandid, Google Play, EPA, Rule 506(c)).

**Loogika-tuletus:** hoidmisaja arv ja teine andmeallikas ei liigu koos. CE-l on arv, aga teist allikat ei ole; EPA-l on teine allikas, aga arvu atlases ei ole. Kaks eri telge: hoidmisaeg ütleb, kui kaua paber elab; teine allikas ütleb, kas keegi paberit millegagi võrdleb. Kõige ohtlikum kombinatsioon on mõlema puudumine ja see on täpselt AI-määruse erand: dokument ilma nimetatud hoidmisajata ja register ilma kõrvaloleva loendamiseta. Faili 166 järeldus püsib ja tugevneb.

## 4. Sõnavara parandused, nähtavalt

**Fakt:** faili 168 kaks kaarti kasutasid väärtusi, mida `kaardid.json` sõnavaras ei olnud: HMRC kaardil liik "4 automaatne kontroll ja audit" sõnavara "4 eneseraport automaatse kontrolli ja auditiga" asemel ja mõõtja "automaatne" kahel kaardil. Süntees 43 ühtlustas liigi väärtuse sõnavara omaga ja lisas mõõtja sõnavarasse väärtuse "automaatne" koos põhjendusega, et see on lühem vorm samast asjast. Vana väärtus jääb faili 168 teksti ja selle faili siia ritta; kaardil on parandus märgitud.

**Loogika-tuletus:** see on atlase enda enesehinnangu juhtum: kaart deklareeris väärtuse, mida sõnavara ei tundnud, ja keegi ei loendanud. Värav (algallikaga kaartide osa) seda viga ei näe, sest värav mõõdab allikat, mitte sõnavara vastavust. Sõnavara vastavuse loendamine on järgmise kontrollkäigu töö ja see on automaatne mõõtja atlase enda peal — liik 4 enda maja peal.

## 5. Mida see AI sõna jaoks tähendab

**Loogika-tuletus:** sõna "AI" enesedeklaratsioonid — mudelikaart, artikli 6 erand, agendi deklaratsioon, AI-märgistus — on kõik liigid 1–3 seni, kuni kõrval ei ole logi või registrit, mida automaatne mõõtja loendab ja kus lahknevus maksab. Agendikoodi eelnõu 1092 SE on siin huvitav erandikandidaat: kood seob toimingu isikuga ja RIA hindab turvalisust, aga kas toimingute logi loendatakse automaatselt ja kas lahknevus maksab, ei ole eelnõu atlases loetud tekstist teada. See on punkt 1 küsimus uues sõnastuses: mitte ainult stenogramm ja tähtaeg, vaid kas agendikoodil on teine andmeallikas.

**Teooria:** kui agendikoodi logi loendatakse ja lahknevus maksab, on Eesti agendikood esimene AI enesedeklaratsioon liigis 4 ja sõna "AI" saab Eestis tähenduse, mida mujal ei ole: deklareeritud agent, keda masin loendab. Kui logi ei loendata, on agendikood liik 1 dokument ja register nagu artikli 6 erand, ainult Eesti keeles. Mõlemad on võimalikud; eelnõu tekst otsustab, mitte arvamus.

## Atlas mõõdab ennast

**Fakt:** `kaardid.json` v134: uus väli teine andmeallikas üheksal kaardil koos sõnavaraga, 1 uus sünteesikaart, 2 sõnavara parandust nähtavalt. Kokku 275 kaarti, värav 233/275. Portaal uuesti ehitatud, vanad koopiad `kaardid_old_2026-12-19-0005.json` ja `portaal-prototuup_old_2026-12-19-0005.html` alles.

## Kuumad leiud sellest käigust

1. **Loogika-tuletus:** teise allika jaotus on täielik — olemas ainult liikidel 4 ja 5, puudub liikidel 1–3, erandit ei ole. Miks oluline: taksonoomia ja põhjus on sama asi; üks vastunäide kaart tõestab taksonoomia valeks.
2. **Fakt:** hoidmisaja arvuga on 9 kaardist 2, ja AI-määruse erand on ainus, kus puuduvad mõlemad: arv ja teine allikas. Miks oluline: kõige ohtlikum enesehinnang on mõõdetavalt kõige paljam.
3. **Fakt:** atlase enda kaardid deklareerisid sõnavaraväliseid väärtusi ja värav seda ei näinud. Miks oluline: atlas on ise liik 3 silt seni, kuni sõnavara vastavust automaatselt ei loendata.
4. **Teooria:** agendikood võib olla esimene AI enesedeklaratsioon liigis 4, kui logi loendatakse ja lahknevus maksab. Miks oluline: eelnõu tekst otsustab, kas Eesti sõna "AI" saab uue tähenduse või sama vana.

## Järgmine järjekord (uuendatud 2026-12-19 00:05 EET, Muse)

1. **Agendikoodi stenogramm, muudatusettepanekute tähtaeg, hoidmisaja arv ja teine andmeallikas eelnõus** — II lugemisele saadetud 16.12.2026, täiskogu 11. jaanuaril.
2. **TI-Hüppe suure uuringu tulemused** — üle 9 000 õpilase, tulemused oodatud 2026. aasta lõpus.
3. **Kontrollkäik 49** — 506(c) kiri SEC lehelt, HMRC teabenõude vastus, Meta vorm otse, DNS tingimused, CPC pausi algallikas, SaneCite inimkontroll, digitaalse koondmääruse algtekst, sõnavara vastavuse automaatne loendamine kõigil kaartidel.
4. **Far-out 44** — liik 3 teine kaart (mudelikaart või AI-märgistus sildina), teise allika vastunäite otsing.

## Allikad (kontrollitud 2026-12-19 browser.search abil; kaardiallikad failidest 164–168)

- Agendikood 1092 SE saadetud II lugemisele 16.12.2026, 18.12 istungeid ei ole: https://kogulugu.ee/en
- TI-Hüpe uuring, üle 9 000 õpilase, tulemused 2026 lõpus: https://tihupe.ee/en/research-and-reviews/
- AI-määruse artikkel 6, hoidmisaja arvu lõikes 4 ei ole (fail 168): https://ai-resources.eu/ai-act/versioni/2024-08-01/testo/capo-03/
- EPA GHGRP kontroll, välisandmete võrdlus (fail 167): https://19january2021snapshot.epa.gov/sites/static/files/2015-07/documents/ghgrp_verification_factsheet.pdf
- Rule 506(c), linnuke üksi ei kõlba, SEC (fail 167): https://www.sec.gov/resources-small-businesses/capital-raising-building-blocks/assessing-accredited-investors-under-regulation-d
- HMRC C18 ja 30 päeva ärakuulamist, GOV.UK (fail 168): https://www.gov.uk/guidance/customs-debt-liability
- Vanusevärava katse, linnuke 99%, USENIX (fail 168): https://www.usenix.org/conference/usenixsecurity26/presentation/lin-yanzi
- CE moodul A, dokument 10 aastat (fail 165): https://www.legislation.gov.uk/cy/eudn/2008/768/annex/II/adopted

*Uuendatud: 2026-12-19 00:05 EET käik, Muse. Fail lisandus, `kaardid.json` v134 ja portaal uuendatud vanade koopiatega, midagi ei kustutatud ega üle kirjutatud. Avaldamine on Marguse otsus; prototüüp ei ole üles pandud.*
