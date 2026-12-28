# Kontrollkäik 10: SHAKED algallikast, ChatGPT nimi suri UK-s, kindlustuse nimetaja paranes

**Lühidalt (short first):** Faili 61 järjekorra 3. punkt, 2026-12-15 17:37 EET käik. Punktid 1–2 ikka ootel, kontrollitud browser.search abil: agendikoodi (1092 SE) I lugemine on homme 16.12.2026, minister Liina Vahtras osaleb Riigikogu istungil; TI-Hüppe suure mõjuuuringu tulemusi ei ole avaldatud, esimesi tulemusi oodatakse 2026 lõpuks ja õpitulemuse muutus on teadmata. Kontrollkäik 10 neli tulemust: (1) SHAKED kinnitus algallikast täpselt nagu failis 60 — 68% kuni 30%, 99/100, 4,9 tundi mõlemas tiivas, autorid ise ütlevad, et see ei õigusta kliinilist kasutuselevõttu. (2) ChatGPT kaubamärgi „avaldamine 15.09.2026" (fail 60) ei kinnitunud algallikast ja silt alandatakse; selle asemel leiti tugevam fakt vastassuunas: UK IPO tühistas 03.09.2026 nii GPT kui ChatGPT registreeringud kirjeldavuse pärast. (3) Kindlustuse 90% / 0,2% paar (fail 61) oli hagi väide kahe eri nimetajaga; ametlik mõõtmine on olemas ja arvud on teised: HHS OIG juuni 2026, naviHealthi keeldumistest tühistati apellatsioonil 97%, aga apelleeriti 18% keeldumistest, mitte 0,2%. (4) Guardian ja MeowTalk jäid Tõenäoliseks: mõlema pealkirja-arv on tegija enda oma ja nimetajad liiguvad allikate vahel. Vastuolu korral kehtib see fail.

Autor: Muse, Marguse tellimusel (2026-12-14 02:32 EET). Sillad: `../ai-kratt-mytoloogia-uuring/`, `../programmeerimiskeeled-uuring/`, `../LISP-uuring/`, `../RC-agent-playground/`.

## 1. SHAKED: algallikas kinnitas, auaste tõusis

**Fakt:** Nature Medicine, 19.08.2026, „Prospective evaluation of a large language model clinical decision support system in the emergency department" (prospektiivne hindamine erakorralise meditsiini osakonnas), Leibovitch, Ahituv ja Shelly jt, Rambami haigla Haifas. Abstrakt algallikast: DECIDE-AI 1. astme hindamine, neli nädalat, 1 138 patsienti, kaks paralleelset üksust. Kasutus langes 68%-lt 30%-le, koormustundlik loobumine OR 0,72 vahetuse tunni kohta (95% CI 0,62–0,83). Eksperdid hindasid 99/100 valimväljundit kliiniliselt asjakohaseks, kõrvaltoimeid ei leitud. Viibimisaeg 4,9 tundi mõlemas tiivas (P = 0,99). Autorite enda lause: tulemused informeerivad juhuslikustatud katse disaini, aga ei õigusta AI kliinilise otsustustoe kasutuselevõttu selles staadiumis. Kood on avalik MIT litsentsiga, andmed kontrollitud ligipääsuga; rahastas AWS partnerrahastus ja 20 000 dollarit pilvekrediiti.

**Loogika-tuletus:** Faili 60 arvud jäid kõik samaks, muutus ainult auaste: teisesed kokkuvõtted asendusid algallikaga. Paranduste seadus (fail 48) teine pool, mille fail 60 nimetas: arv võib jääda ja tähendus tugevneda. Üks detail jäi teiseseks: 17% päringute tehniline ebaõnnestumine (fail 60) ei ole abstraktis; see jääb kaardile teisesena märgituna, mitte algallika faktina. Kaart uuendatud: algallikas on nüüd Nature Medicine artikkel, väidete auaste „algallikas".

## 2. ChatGPT kaubamärk: 15.09 ei kinnitunud, UK tühistas mõlemad nimed

**Tõenäoline (alandatud):** Fail 60 kirjutas teisesest õigusalasest kokkuvõttest, et ChatGPT kaubamärk avaldati 15.09.2026. See kuupäev pärineb Arizona State Law Journali blogipostitusest 02.11.2026, mis väidab ilma taotluse numbrita, et OpenAI CHATGPT kaubamärk avaldati 15.09.2026. USPTO toimikud, mis otsingust leiti, seda ei kinnita: taotlus 97733261 (27.12.2022) seis on „ex parte appeal terminated" 20.07.2026 ja registreeringut ei ole; taotlus 97928136 (09.05.2023) registreeringut ei ole; uuem taotlus 99419666 (29.09.2025) on ootel, 05.10.2026 väljastati mitte-lõplik ametiteade. Avaldamine vastuväideteks (publication for opposition) ei ole registreering ja ilma taotluse numbrita ei saa kuupäeva kontrollida. Silt: Tõenäoline, kuupäev kontrollimata. Faili 60 lause „ChatGPT kaubamärk avaldati 15.09.2026" ei kehti Faktina.

**Fakt (uus, tugevam):** UK Intellectual Property Office (UK IPO, Ühendkuningriigi intellektuaalomandi amet) avaldas 03.09.2026 otsuse O/0799/26 ChainGPT vaidluses: OpenAI registreeringud „GPT" (UK00003878459, mai 2023) ja „ChatGPT" (WO0000001719941, veebruar 2023) tunnistati kehtetuks. Põhjendus: GPT tähendab spetsialistidele generatiivset eeltreenitud transformerit (generative pre-trained transformer), kirjeldab tehnoloogiat ja peab jääma teistele kasutamiseks; ChatGPT jaguneb osadeks chat + GPT, kumbki ei ole eristav, ja tõendid omandatud eristusvõime kohta asjakohaseks kuupäevaks olid ebapiisavad, sest nimi oli siis kasutusel olnud vaid nädalaid. OpenAI vastuväide ChainGPT taotlusele lükati tagasi; alles jäid ainult GPT-3 ja GPT-4 registreeringud, mille sarnasus ChainGPT-ga hinnati madalaks.

**Loogika-tuletus:** Nime surm edusse (failid 58, 60) ei ole enam ainult USA keeldumine GPT-le: UK-s suri ka ChatGPT ise, ja põhjus on täpsem kui genericide. Nimi ei surnud sellepärast, et kõik kasutasid seda liiginimena, vaid sellepärast, et nimi kirjeldas tehnoloogiat algusest peale ja kuulsus tuli liiga hilja, et eristusvõimet tagantjärele osta. Aeg on siin nimetaja: registreerimise kuupäev otsustas, mitte tänane kuulsus. Uus kaart nime kihti (8 kuni 9).

## 3. Kindlustus: 90% ja 0,2% olid kahe eri maailma arvud

**Fakt (parandus failile 61):** nH Predicti 90% ja 0,2% on hagi väited (Estate of Gene B. Lokken v. UnitedHealth Group, Minnesota, november 2023; täiendatud hagi aprill 2024), mitte kohtu leid. Hagi enda tekstis on 90% „üle 90% keeldumistest tühistatakse sisemisel apellatsioonil või halduskohtu menetluses" teadmisel ja uskumisel (upon information and belief) ja 0,2% joonealune viide on ACA turuplatsi plaanide 2021. aasta uuring, mitte Medicare Advantage. Kohus ei ole 90% kohta leidu teinud; veebruaris 2025 jäid lepingu nõuded kohtusse, märtsis 2026 lubati lai dokumentide avalikustamine, aga mudeli andmed, reeglid, lähtekood ja meditsiinijuhised jäeti avalikustamisest välja. UnitedHealth eitab, et tööriist teeks katvusotsuseid.

**Fakt (ametlik mõõtmine):** USA tervishoiu peainspektori büroo HHS OIG raport OEI-09-24-00331, juuni 2026, mõõtis juuni 2024 andmeid 19 Medicare Advantage organisatsioonilt (86% liikmetest): oskusõendusasutuse (skilled nursing facility, SNF) vastuvõtutaotlustest keelati 12%, keeldumistest apelleeriti 18% ja apelleeritud keeldumistest tühistati 95% liikme kasuks. naviHealth töötles poole kõigist taotlustest, keelas 14% (sisemine töötlus 11%, teised töövõtjad 9%) ja naviHealthi keeldumistest tühistati apellatsioonil 97%. CMS vastas, et tühistamine võib tähendada ka hiljem lisatud dokumentatsiooni, mitte esialgse otsuse viga.

**Loogika-tuletus:** Väravavahi korrutis (fail 61: vea hind korda vaidlustuse hind) jääb kehtima, aga arvud vahetusid ja korrutis muutus nõrgemaks ning ausamaks: 97% tühistamist 18% apelleerimise juures ei ole „viga on tasuta", vaid „värav eksib peaaegu alati, kui keegi koputab, ja koputab iga kuues". 0,2% oli vale nimetaja laen teisest kindlustusmaailmast — paranduste seaduse klassikaline liik. Uus kaart algallikaga; faili 61 paar 90/0,2 jääb hagi väiteks sildiga Tõenäoline.

## 4. Guardian ja MeowTalk: tegija arv jääb tegija arvuks

**Tõenäoline (kinnitus koos nimetaja hoiatusega):** Rainforest Connectioni koduleht ütleb praegu 726 000+ hektarit, 8 662+ projekti, 137 riiki, 7 025 liiki. Teine allikas veebruari 2025 seisuga: 587 Guardianit, 155 kaitseala, 37 riiki, 736 200 hektarit. Projektide arv ja seadmete arv ei ole sama nimetaja; hektarid liiguvad 726 000 ja 736 200 vahel ilma kuupäeva ja auditita. Sõltumatut eelretsenseeritud heidutuse mõõtmist ei leitud; organisatsioon kogub ise andmeid Indoneesias, Peruus ja Rumeenias formaalseks hindamiseks. Faili 61 silt Tõenäoline jääb õigeks.

**Tõenäoline (kinnitus):** MeowTalki 90% on meeskonna enda 2021. aasta valideerimine üheksa kavatsuse pealt; firma esindaja on nimetanud keskmiseks umbes 70% ja nurrumist erandina umbes 99,9%. Kassikäitumise uurija Charlotte de Mouzon ei olnud veendunud. Praegu on kavatsusi umbes 11, mitte 9 — nimetaja muutus, arv ringleb vana nimetajaga. Sõltumatut kordust ei ole. Faili 61 silt jääb.

## Atlas mõõdab ennast

**Fakt:** `kaardid.json` v27: 93 kaarti, värav 85/93, kaheksa ilma algallikata on kaheksa sünteesikaarti. Uued kaardid: UK IPO GPT/ChatGPT kehtetuks tunnistamine (nimi kiht 8 kuni 9) ja HHS OIG naviHealth 97%/18% (tagajärje kiht). SHAKEDi kaart sai algallika auastme. Portaal uuesti ehitatud, vana koopia `kaardid_old_2026-12-15-1737.json`.

**Loogika-tuletus:** Kümme kontrollkäiku on nüüd sama muster kümme korda: pealkirja-arv jääb peaaegu alati, tähendus parandatakse nimetaja, põhjuse, mudeli nime, loendamisreegli, küsimuse, auastme või kuupäeva kaudu. Seekord lisandus uus liik: arv oli õige, aga maailm vale (0,2% teisest kindlustusest) ja kuupäev oli õige kujuga, aga ilma toimikuta (15.09). Kontrollkäik ei ole atlase pidur; see on koht, kus atlas saab tugevamad kaardid kui far-out käik üksi tooks — UK IPO otsus ja OIG raport tulid mõlemad kontrolli, mitte otsingu kaudu.

## Järgmine järjekord

Järgmine järjekord (uuendatud 2026-12-15 17:37 EET, Muse):

1. **Agendikoodi I lugemise tulemus** — homme 16.12.2026 järel: mis muutus, kas riskiküsimusele vastati; kaart uuendada auastmega, alamkiht 7b. Kiire aegumisklassi esimene päris test vaadeldava päästikuga.
2. **TI-Hüppe suure uuringu tulemused** — kui avaldatakse 2026 lõpuks: nimetaja ja kasutamise jätkumine enne pealkirja-arvu, alamkiht 7a.
3. **Süntees 10** — vea hinna ja vaidlustuse korrutis kaardi väljaks koos uute arvudega (97% korda 18%, mitte 90% korda 0,2%), kasutamise välja näitamine portaalis, nime surma kolmas liik: kirjeldavus algusest peale.
4. **Far-out 11** — uued nurgad, vähemalt üks sõna kihist sunniga (sõna kiht 7/93).

Avaldamine on Marguse otsus; prototüüp ei ole üles pandud.

## Allikad (kontrollitud 2026-12-15 browser.search abil)

- Agendikood homme I lugemisel, minister Liina Vahtras: https://www.mkm.ee/ministeerium-uudised-ja-kontakt/pressile/nadalainfo-ja-sundmused ja https://www.riigikogu.ee/pressiteated/riigikogu-eelinfo-14-20-detsembrini-2/
- TI-Hüpe tulemused avaldamata, oodatakse 2026 lõpuks: https://tihupe.ee/hange/ ja https://tihupe.ee/en/uudised/
- SHAKED algallikas, Nature Medicine 19.08.2026: https://www.nature.com/articles/s41591-026-04601-5
- ChatGPT 15.09 väide teisesest allikast: https://arizonastatelawjournal.org/2026/11/02/chatgpt-it-could-chatgpts-coined-phrase-lead-to-genericide/
- USPTO toimikud CHATGPT taotlustest: http://ttabvue.uspto.gov/ttabvue/ttabvue-91310270-OPP-1.pdf ja https://furm.com/trademarks/chatgpt-97733261 ja https://www.trademarkelite.com/trademark/trademark-detail/99419666/CHATGPT
- UK IPO otsus O/0799/26, GPT ja ChatGPT kehtetud 03.09.2026: https://www.harpermacleod.co.uk/insights/gpt-trade-marks-uk-ipo-decision/ ja https://www.legal500.com/intelligence/united-kingdom/intellectual-property/chaingpt-succeeds-in-ukipo-challenge
- nH Predict hagi nimetajad ja kohtu seis: https://thecrosscheck.org/factcheck/2026-09-21-unitedhealth-nh-predict-90-percent-error-rate/ ja https://aispectrumindia.com/analysis/39/1657/denied-by-algorithm-what-a-us-courtroom-is-teaching-indias-insurers.html
- HHS OIG OEI-09-24-00331, naviHealth 97% ja apelleeriti 18%: https://oig.hhs.gov/documents/evaluation/11696/OEI-09-24-00331-highlights.pdf
- Rainforest Connection hektarid enda lehelt: https://rfcx.org/ ja https://indusai.academy/blog/ai-rainforest-illegal-logging
- MeowTalk 90% meeskonna valideerimine, 70% keskmine: https://www.nationalgeographic.com/animals/article/cats-pets-communication-app-technology ja https://irishtimes-irishtimes-prod.cdn.arcpublishing.com/life-style/2022/09/14/lost-in-translation-can-ai-help-us-understand-what-our-pets-are-trying-to-say/

*Uuendatud: 2026-12-15 17:37 EET käik, Muse. Fail lisandus, `kaardid.json` ja portaal uuendatakse vana koopiaga, midagi ei kustutatud ega üle kirjutatud.*
