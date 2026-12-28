# Andmetöö — inimesed, kes õpetavad kratile rääkimist

**Lühidalt (short first):** "AI õpib ise" on definitsioonivale. Iga mudeli taga on palgakihtide kaart, mis ulatub mõõdetud mediaanist 3,18 dollarit tunnis uuringutes kuni kuulutatud 300–500 dollarini tunnis konsultantidele — sama sõna "andmetöö" katab mõlemat, ja kumbki arv ei tähenda ilma nimetajata midagi: kuulutatud lagi ei ole teenistus, uuringu mediaan ei ole turu mediaan. Platvormi võim on konto sulgemine ilma töölepinguta; ELi platvormitöö direktiiv (2024/2831) pidi 2. detsembriks 2026 liikmesriikide seadustesse jõudma ja nõuab, et konto sulgemise otsustab inimene, mitte algoritm. Eesti nurk on nüüd mõõdetav: eesti keele eksperdi kuulutatud lagi on 35 dollarit tunnis ja kuulutus ütleb otse, et see on Eesti ja Läti maksimum — asukoht on hinnas sees isegi siis, kui keel on haruldane.

Autor: Muse, Marguse tellimusel. Käik: järgmise tsükli 4. käik, 2026-12-14 13:45 EET.
Sillad: `../ai-kratt-mytoloogia-uuring/` (krati söötja), `../programmeerimiskeeled-uuring/`, `../LISP-uuring/`, `../RC-agent-playground/` — lingina, mitte kordusena. Eelnev: fail 05 (kaalud kui elavate töö), fail 06 punktid 9–10, fail 20 piirkond 3, fail 22 (mõõtmine: nimetaja kuulub arvu juurde).

## 1. Töö liigid: viis tööd ühe sõna all

**Fakt:** Andmetöö ei ole üks töö. Vähemalt viis liiki, igaüks oma palga ja võimuga:

1. **Märgendamine** (*labeling*, märgistamine) — pildid, video, 3D-sensorid, teksti klassid. Remotasks (Scale AI) on selle kihi näide: tükipalk, avalikku hinnakirja ei ole, makse nädalas PayPali või AirTMi kaudu.
2. **Hindamine ja järjestamine** (*RLHF*, inimtagasisidest tugevdusõpe) — kahe vastuse võrdlus, vea selgitamine, nõrgema ümberkirjutus. See on DataAnnotationi ja Outlieri üldtöö tuum.
3. **Eksperdi autoritöö** — arst, jurist, matemaatik kirjutab kuldvastuse ja hindamiskriteeriumi (*rubric*). Siin liigub raha: kuulutatud eksperdilagi on 75–150+ dollarit tunnis ja kõrgem.
4. **Turvalisuse ja moderatsiooni töö** — kahjuliku sisu lugemine ja märgistamine, et filter õpiks. See on töö, mille hind on psühholoogiline, mitte ainult rahaline (vt punkt 3, Sama).
5. **Agentide ülesanded ja keskkonnad** (*RL environments*, tugevdusõppe keskkonnad) — inimene ehitab simuleeritud töökoha, kus agent harjutab, ja kontrollija, kes agendi tööd hindab. Uusim kiht: Outlieri Terminal-Bench kuulutus kuni 1 800 dollarit ülesande kohta (kuulutus, mitte teenistus).

**Fakt:** Nimi sellele kihile anti enne buumi: Mary L. Gray ja Siddharth Suri, *Ghost Work* (vaimutöö, 2019) — töö, mida teeb inimene, aga klient usub, et teeb automaatika. Paola Tubaro, Antonio A. Casilli ja Marion Coville jagasid platvormitöötajad kolme rolli: treenijad, kontrollijad ja imiteerijad. **Loogika-tuletus:** atlase definitsiooniraamidesse (fail 07) kuulub seega raam, mida seal veel ei ole: AI kui **varjatud tööjõud** — mitte tööriist ega mõistus, vaid töökorraldus, mille nähtamatus on toote osa.

## 2. Palgakihtide kaart: kolm nimetajat, kolm maailma

**Fakt:** Arvud ei ole omavahel vastuolus; nad mõõdavad eri asju. Kolm nimetajat tuleb alati eraldi hoida:

| Nimetaja | Arv | Allika liik |
|---|---|---|
| Uuringutes mõõdetud tunniteenistus, 29 arvu mediaan | 3,18 dollarit tunnis; madalaim keskmine veidi üle 0,90 | 55 uuringut ja uurimust 2016–2026 koondav ülevaade |
| Kuulutatud tasude mediaan avatud rollides | umbes 50–55 dollarit tunnis (3 435 kuulutatud tasu, 48 platvormi, 2026-12-14 seis) | töökuulutuste loendus, mitte palgastatistika |
| Kuulutatud lagi ekspertidele | 150–180 dollarit tunnis (Outlier: ML-ekspert kuni 150, kirurg kuni 180); Surge AI konsultantidele ja pankuritele 300–500, riskikapitali partneritele kuni 1 000 (New York Times, juuli 2026, teisese allika kaudu) | platvormi kuulutus / ajakirjandus |

**Fakt:** Platvormide kuulutatud üldtöö: DataAnnotation (Surge Labs) 25–50 dollarit tunnis üldprojektid, keeled kuni 40, eksperdid kuni 75–125+, programmeerimine kuni 150+ (kontrollitud 2026-11-09). Töötajate teated panevad tavalise üldtöö 20–25 dollarile — kuulutatud vahemiku alumisse otsa. Outlieri inglise üldtöö lagi on 15 dollarit tunnis ja see on avatud ainult kuue ingliskeelse riigi elanikele; rootsi keele hindamine kuni 28, hindi hääle hindamine kuni 7,50 dollarit tunnis. **Loogika-tuletus:** sama platvorm, sama tööliik, hind erineb keele ja asukoha järgi rohkem kui oskuse järgi. Keel on siin tööjõuturu piir, mitte ainult kultuur.

**Fakt:** Ametlikult mõõdetud põrandad on teises maailmas: Fairworki 2025. aasta hinnangul on Sama miinimumkuupalk Keenias alates 2025. aasta augustist 30 805 Keenia šillingit (umbes 238 dollarit kuus), Appeni fikseeritud kuupalk Filipiinidel umbes 278 dollarit bruto, Tinkogroupi keskmine kuuteenistus Ukrainas umbes 387 dollarit ja alla elatusmiinimumi hinnangu (2026). **Tõenäoline:** need on üksikute ettevõtete hinnangud, mitte riikide keskmised; portaali lähevad nad ettevõtte nimega, mitte riigi lipuga.

## 3. Sama juhtum: üks tund, kaks hinda

**Fakt:** TIME'i 2023. aasta 18. jaanuari uurimus: Nairobi töötajad firmast Sama märgistasid OpenAI jaoks vägivaldset ja seksuaalset sisu, et treenida ChatGPT turvafiltrit. Töötaja kojuviidav tasu oli umbes 1,32–2 dollarit tunnis; OpenAI maksis Samale sama tunni eest 12,50 dollarit. Sama vastas, et kojuviidav tasu oli 1,46–3,74 dollarit tunnis pärast makse ja vahetuse koormus väiksem kui teatatud 150–250 tekstilõiku üheksatunnises vahetuses. Sama lõpetas OpenAI töö 2022. aasta veebruaris, kaheksa kuud enne plaani.

**Loogika-tuletus:** 12,50 ja 1,32 ei ole sama arvu kaks hinnangut — need on ahela kaks otsa: kliendi hind ja töötaja hind. Iga andmetöö arv peab ütlema, kummas otsas ta seisab. See on sama õppetund kui failis 16 (nimetaja) ja failis 22 (mõõtja), aga raha ahelas: vahendajate arv on ise poliitika.

## 4. Platvormi võim: konto kui tööleping

**Fakt:** Remotasks sulges 2024. aasta märtsis tegevuse Keenias, Nigeerias ja Pakistanis ning lõpetas uute registreerumiste vastuvõtu Tais, Vietnamis ja Poolas, viidates turvaprotokollidele; Keenia töötajad ütlesid, et jäid ilma hoiatuseta, Scale ütles, et teade jäi operatsioonivea tõttu saatmata ja lõpetatud töö eest maksti. Riik on siin vallandamise üksus.

**Fakt:** Sissepääs maksab töötajale: DataAnnotationi alghindamine kestab umbes tunni, on tasustamata ja seda saab teha üks kord, ilma korduseta. Töö kättesaadavus kõigub projektide vahel (*EQ*, tühja järjekorra perioodid töötajate kõnepruugis) — kuulutatud tunnitasu korrutatud null tunniga on null.

**Tõenäoline:** Outlieri tingimused lubavad teisese ülevaate järgi konto ja projektijuurdepääsu eemaldada ilma avaldatud edasikaebamise teeta ja kogunenud tasu kinni hoida platvormi enda otsusel (tingimuste ülevaade, kontrollitud 2026-09-29). Kohtuasjad on olemas mõlemal suurel platvormil: Scale AI ja Smart Ecosystem nõustusid California hagi kokkuleppega töötajate staatuse ja tasude üle (süüd eitamata; lõplik kinnitamine oli 2026. aasta novembri seisuga avaldamata) ning 2025. aasta mais esitati hagi Surge Labsi vastu, mis väidab valesti klassifitseerimist ja tasustamata koolitusaega (väited, mitte otsus).

**Fakt:** EL vastas sellele võimule seadusega, mis ei ole AI-seadus: platvormitöö direktiiv (EL) 2024/2831 pidi 2. detsembriks 2026 liikmesriikide õigusesse jõudma. Kaks sammast: ümberlükatav eeldus, et platvormitöötaja on töötaja, ja algoritmilise juhtimise reeglid kõigile platvormitöö tegijatele — läbipaistvus, inimese järelevalve ja reegel, et konto piiramise, peatamise või lõpetamise otsuse teeb inimene. **Tõenäoline:** Eesti parlament võttis platvormitöö seaduse vastu 2026. aasta 18. novembril häältega 51:22 (teisene allikas; Riigi Teatajast üle kontrollimata — kontrollkäigu 2 töö). **Loogika-tuletus:** andmetöö platvorm, mis võtab Eestist töötaja, satub selle seaduse alla enne, kui AI Acti kõrge riski kohustused 2027. aasta detsembris jõustuvad (fail 13). Esimene siduv algoritmilise juhtimise seadus tuleb tööõiguse, mitte AI-õiguse kaudu.

## 5. Eesti nurk: haruldane keel, asukoha lagi

**Fakt:** SME Careers (SuperAnnotate'i andmeteenuste tütar) otsib eesti keele eksperte: emakeel või sellelähedane eesti keel, inglise keel vähemalt C1, vähemalt kolm aastat kirjutamise, toimetamise või tõlkimise kogemust, elukoht Eestis või Lätis. Kuulutatud tasu: kuni 35 dollarit tunnis — ja kuulutus ütleb otse, et see on Eesti ja Läti maksimum. Eesti keele kvaliteedikontrolli tiimijuhi kuulutus (OpenTrain, juuli 2026) pakub kuni 40 dollarit tunnis, vähemalt 20 tundi nädalas. 2026. aasta 5. detsembri seisuga nimetas 29 avatud ülesannet Eestit või nõudis eesti keelt ja 239 ülesannet oli avatud kogu maailmas, ka Eestist.

**Loogika-tuletus:** eesti keele hindaja on atlase jaoks topeltnäide. Esiteks: väikekeel ei ole ainult kaitstav kultuur (fail 11), vaid ka tööjõuturg, kus keele haruldus annab läbirääkimisjõudu, aga asukoha lagi võtab osa tagasi. Teiseks: iga eestikeelne vastus, mille mudel annab, on läbinud kellegi eestlase hindamise — või ei ole, ja siis on see mõõtmata (fail 22: Eesti mõõdab keelt, aga kes maksab mõõtjale, on nüüd teada: kuni 35 dollarit tunnis, kuulutuse lagi).

**Tõenäoline:** tegelik teenistus jääb laest allapoole nagu üldtööl (20–25 kuulutatud 25–50 vastu); eesti keele kohta töötajate teateid ei leitud. Aus märge: lagi on fakt, teenistus on teadmata.

## 6. Turu nihe: märgendamisest eksperdi ja keskkonnani

**Tõenäoline:** Raha liigub ahelas üles: üldmärgendamisest eksperdi autoritöö ja agentide keskkondade poole. Teisesed allikad annavad Mercori, Surge AI ja micro1 käibe- ja väärtushinnanguid miljardites, aga need on auditeerimata ja enamasti brutonumbrid — kliendi makse enne töötajale maksmist; Mercor maksab teadete järgi 60–70 protsenti käibest töötajatele edasi. Portaali need arvud ilma auditeeritud allikata ei lähe; läheb nihe ise, sildiga Tõenäoline.

**Teooria:** Sünteetilised andmed ja automaatne märgendamine söövad alumise kihi töö ära ja inimene jääb sinna, kus mudel eksib — kontrollijaks ja keskkonna ehitajaks. Kui see on tõsi, ei kao andmetöö, vaid kihistub teravamalt: vähem inimesi all, kallimad inimesed üleval. Krati-raamis (fail 07, sild mütoloogia atlasele): iga kratt vajab söötjat; söötja töö ei kao, ta muutub nähtamatust märgistajast nähtavaks eksperdiks — või kaob platvormi kaudu üldse. Kumb, on poliitika, mitte tehnoloogia küsimus.

## 7. Portaali väljad selle paki jaoks

Iga andmetöö kaart vajab lisaks tavaväljadele: töö liik (viiest), ahela ots (kliendi hind / platvormi kuulutus / töötaja teenistus), nimetaja (kuulutatud lagi, kuulutuste mediaan, mõõdetud teenistus), riik ja keele piir, konto võim (sulgemine, edasikaebamine), tasustamata sissepääs. Ilma ahela otsata on palgaarv poolik fakt — sama reegel nagu Anguilla protsent failis 09.

`kaardid.json`: 2 uut kaarti algallikaga (palgakihtide kolm nimetajat; eesti keele hindaja 35 dollari lagi), värav 10/33.

## Lahtised küsimused

1. Kas Eesti platvormitöö seadus (18.11.2026, 51:22 teisese allika järgi) on Riigi Teatajas ja kas see katab andmetöö platvormid või ainult sõidu- ja kulleriplatvormid?
2. Kui palju eesti keele hindaja tegelikult teenib — kas töötajate teateid on kusagil, või jääb lagi ainsaks arvuks?
3. Kas eksperdi autoritöö kõrge lagi (300–1 000 dollarit) on püsiv turg või buumi hind, mis langeb, kui keskkonnad valmis saavad?

## Allikad (kontrollitud browser.search abil 2026-12-14)

- Uuringute mõõdetud palgad, Fairworki põrandad, Sama arvud koondatuna: https://aitraining.jobs/research/research-on-ai-data-work-pay
- Kuulutatud tasud platvormiti, DataAnnotation 25–50 ja eksperdid 75–125+ (2026-11-09 kontroll): https://datapacts.com/human-data/pay/
- Kuulutuste mediaan ja kihistumine, 2026-12-14 seis: https://aitraining.jobs/ai-training-pay-report?score=xai
- Töötajate teated 20–25, tasustamata alghindamine, Surge'i hagi: https://meetblogging.tech/blog/data-annotation-work-honest-guide/
- Outlieri keele- ja riigipiirid (inglise 15, rootsi 28, hindi 7,50, ekspert 150): http://aitipsntools.blogspot.com/2026/11/outlier-pays-up-to-150hr-to-train-ai.html
- Remotasksi riikide sulgemine märtsis 2024, tükipalk ilma hinnakirjata: https://origindatapartners.com/guides/remotasks-review ja https://getpaidtotrain.ai/blog/is-remotasks-legit
- Ghost Work (Gray ja Suri 2019), treenijad/kontrollijad/imiteerijad: https://en.wikipedia.org/wiki/Ghost_work
- EL platvormitöö direktiiv (EL) 2024/2831, tähtaeg 2.12.2026: https://www.policywindow.org/wiki/eu-platform-work-directive ja Eesti vastuvõtmine teisese allika kaudu: https://www.aihrdaily.com/article/eu-platform-work-directive-deadline-algorithmic-management-hr-2026
- Eesti keele ekspert kuni 35 dollarit tunnis, Eesti ja Läti maksimum: https://www.saidgig.com/jobs/estonian-language-expert-e60f4aa9 ja https://humanswanted.io/jobs/estonian-language-expert-at-sme-careers-c48004819c05
- Tiimijuht kuni 40 dollarit tunnis: https://www.opentrain.ai/et/jobs/estonian-language-qa-lead--cmrcm5ek4000lpw3lgn3rz8lv/
- 29 ülesannet Eestile, 239 maailmas (5.12.2026): https://openjob.tech/?p=8589
- Turu nihe eksperdi ja keskkondade poole, auditeerimata arvud: https://www.asvalley.com/blog/state-of-ai-training-2026
