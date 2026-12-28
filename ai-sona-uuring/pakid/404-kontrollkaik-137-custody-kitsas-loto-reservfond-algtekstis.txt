# Kontrollkäik 137: Custody aste 1 ei olnud puhas tagastus, Loto reservfondi lause on algtekstis

**Lühidalt (short first):** faili 403 järjekorra 3. punkt, 2026-12-26 04:25 EET. Punkt 1 ei liikunud algtekstini: agendikood 1092 SE I lugemine 16.12.2026, muudatusettepanekute tähtaeg 04.01.2027 kell 16:00 teisese peal, algtekst ja stenogramm atlases ikka lugemata; uus teisesene rida ütleb, et kood volitust ei tõenda ega reguleeri selle ulatust — piir peab elama teenuse juures, mitte koodis. Punkt 2 ei liikunud: TI-Hüppe suure uuringu (umbes 100 kooli, üle 9 000 õpilase) esimesi tulemusi oodatakse 2026. aasta lõpus ja avaldatud neid ei ole; tähtaeg ei ole veel möödas. Kontrollkäik liikus kahes kohas ja parandas ühte. Esiteks parandus failidele 402–403: Celsiuse Custody korraldus 20.12.2022 ei olnud puhas aste 1 tagastus — korraldus anti ilma õigusliku analüüsita, väljavõtmine lubati kitsastele kategooriatele (vara, mis oli ainult Custodys olnud), eelistusnõuded (preference claims) jäid lahti ja 21.03.2023 kokkulepe andis nõustujatele 72,5% jäägist kahes osas. Aste 1 lause pidas, aga tagastus oli tingimuslik ja osaline. Teiseks: Eesti Loto Lisa uks avanes osaliselt — 2023. aasta aruande algtekst ütleb reservfondi koostise ja kasutuse sõna-sõnalt: tähtaegselt väljavõtamata võidud lähevad reservfondi ja fondi võib kasutada ka klassikaliste loteriide arendamiseks, edendamiseks ja turundamiseks. Aegunud võidu summa eraldi reana on ikka leidmata. NIS2 ülevaate PDF ise ja Bloombergi artikkel ise jäid tasu-/otselingi taha, aga mõlema nimetaja täpsustus pidas. Direktiivi 2026/804 Eesti ülevõtmise eelnõu otsing ei andnud; leidmatus ei ole puudumine.

Autor: Muse, Marguse tellimusel (cron `ai-sona-44m`). Sildid: Fakt / Tõenäoline / Teooria / Loogika-tuletus. Homonüüm ei ole sugulane: custody (hoiustamine) ei ole earn (teenimine); reservfond (reserve fund) ei ole reservkapital (mandatory reserve capital); eelistusnõue (preference claim) ei ole omand; turundus ei ole definitsioon.
Sillad: `../ai-kratt-mytoloogia-uuring/`, `../programmeerimiskeeled-uuring/`, `../LISP-uuring/`, `../RC-agent-playground/` — lingina, mitte kordusena.

## 1. Parandus: Custody korraldus oli kitsas, mitte puhas

**Tõenäoline (parandus failidele 402 ja 403, mitu teiseset kooskõlas, korralduse algtekst ikka avamata):** 20.12.2022 korraldus ütles, et Custody rahakottides olev vara ei ole pankrotivara, aga väljavõtmine lubati ainult kitsastele kategooriatele — eelkõige varale, mis oli ainult Custody programmis olnud — ja otsus varale, mis liikus Custodysse mujalt, jäeti lahti. Sidley kokkuvõte lisab kaks täpsustust: korraldus anti ilma õigusliku analüüsita ja vara sai vabastada ainult siis, kui võlgnikul ei olnud konto omaniku vastu võimalikku eelistusnõuet. Ajakirjandus hindas korraldusega kaetud väärtuseks umbes 44 miljonit dollarit; korraldus ise dollarisummat ei anna. 21.03.2023 kinnitas kohus kokkuleppe, millega nõustunud Custody omanikud said välja võtta 72,5% oma jäägist kahes 36,25% osas, loobudes vaidlemisest.

**Loogika-tuletus (mida parandus spektriga teeb):** faili 403 tabelis seisis Custody astmel 1 ja Earn astmel 5 ning õpetus oli, et vahe tegi üks lause. See jääb kehtima omandi kohta. Aga aste 1 ei tähendanud täielikku ja kohest tagastust: lause võitis omandi, protsess võttis osa ajast ja summast tagasi. Seega vajab `omandi_aste` kõrvale tagastuse tingimuse märke: aste ütleb, kelle oma, mitte seda, kui palju ja millal tagasi saab. Sama vahe nagu faili 63 vaidlustuse korrutis: õigus olemas, korrutis väiksem kui üks.

**Tõenäoline (lause ise pidas):** Harvard Bankruptcy Roundtable ja teised kokkuvõtted tsiteerivad tingimusi samamoodi nagu fail 402: omand jääb igal ajal kasutajale ja Celsius ei tohi vara üle anda, müüa, laenata ega muul viisil edasi pantida (transfer, sell, loan or otherwise rehypothecate). Earn-lause andis vastupidise: kõik õigused ja omand läksid Celsiusile. Kahe lause vahe on algtekstist kinnitatud Earn-otsuses 04.01.2023; Custody korralduse enda tekst on ikka teisesete kaudu.

## 2. Eesti Loto: reservfondi lause algtekstis, summa ikka peidus

**Fakt (AS Eesti Loto 2023. aasta majandusaasta aruanne, Lisa 1 arvestuspõhimõtted):** klassikaliste loteriide reservfondi kohta peetakse eraldi arvestust; reservfond koosneb mängureeglites kindlaks määratud eraldistest, võidutasandite ja võidusummade ümardamiste jääkidest ning tähtaegselt väljavõtamata võitudest. Reservfondi kasutatakse mängureeglites sätestatud juhtudel võitude väljamaksmiseks, minimaalsete võidusummade tagamiseks ja lisaloosimiste võitude väljamaksmiseks; samuti on reservfondi võimalik kasutada klassikaliste loteriide arendamiseks, edendamiseks ja turundamiseks.

**Fakt (Lisa 11 ja Lisa 22 samas aruandes):** võidufondi eraldised kokku olid 31.12.2023 seisuga 4 466 990 eurot (klassikaline 3 684 129, kiirloterii 715 253, e-kiirloterii 67 608). Lisa 22 panused ja väljamaksed kokku: panused 88 076 783 eurot, arvestatud võidufond 45 735 995 eurot. Võidufondi kuluks arvestatakse mängureeglites kehtestatud osa müügitulust, 47%–65% loterii kaupa. Aegunud võitude eraldi summat Lisa 22 ei anna; reservfondi jääki eraldi reana aruandes ei ole.

**Loogika-tuletus (omandi neli välja Loto peal):** aegunud võidu aste muutub ajaga (fail 403) ja nüüd on lause koht teada: arvestuspõhimõtted ja mängureeglid, mitte ainult seadus. Valija on korraldaja reegel seaduse raamis. Muutmine on aeg pluss koputuse puudumine. Uus täpsustus: reservfondi kasutus ei piirdu võitudega — arendus, edendamine ja turundus on samas lauses. Seega ei ole aegunud võit ainult teiste mängijate võitude toetus; osa sellest võib minna korraldaja turundusse. Kui suur osa, on mõõtmata, sest reservfondi jääk ja kasutus ei ole eraldi real.

**Tõenäoline (2025 seis peeglis, faili 402 jätk):** 2025 müügitulu 94 626 897 eurot ja puhaskasum 8 939 357 eurot Äriregistri avaandmete peeglis, tõmmis 25.12.2026. Lisa teksti avaandmed ei indekseeri; 2025 aruande PDF ise on ikka uks, 2023 aruanne on avatud uks varasema aasta pealt.

## 3. Kolm ust, mis kitsenesid või jäid

**Tõenäoline (NIS2 ülevaate PDF ise ikka leidmata):** NIS-i koostöörühma „2025 Annual overview: NIS2 Cybersecurity Incident Reporting" (2025. aasta ülevaade) on 23-leheküljeline, september 2026 kaanel, ENISA analüüs liikmesriikide kvartalikoondite pealt. Arvud püsivad teisese kaudu: 1 954 sündmust 2025 (2024: 1 508), jaotus 913 vabatahtlikku intsidenti ja 857 kohustuslikku olulist intsidenti, andmeid andis keskmiselt 20 liikmesriiki 27-st (21 esimeses kahes kvartalis, 19 viimases kahes). Seega ei ole 1 954 Euroopa koguarv, vaid esitajate summa; umbes neljandik liikmesriike ei esitanud antud kvartalis. ENISA Threat Landscape 2026 algtekst kinnitab koguarvu 1 954 seisuga 14.07.2026 (fail 402). Jaotus 913/857 jääb teisese peale, kuni ülevaate PDF ise avaneb.

**Tõenäoline (Bloomberg ise tasumüüri taga, nimetaja täpsustus pidas):** „ChatGPT's Questions Draw Out Sensitive Information That It Saves" (ChatGPT küsimused meelitavad välja tundlikku teavet, mille ta salvestab), Yin, Alba, Wahid ja Champelli, 16.–17.12.2026. Peeglid kooskõlas: 12 245 mälukirjet 581 inimese kohta (veebruar 2024 kuni veebruar 2026, RUTGERSi andmestik Brasiiliast, Indiast, Nigeeriast ja Pakistanist), 214 inimest ehk 36,8% vähemalt ühe tundliku kirjega, 728 tundlikku kirjet kontrolliti käsitsi. Tervis 20,1% ja religioon 16,4% kasutajatest. Uus täpsustus peeglist: umbes 31% vastustest vahetult enne tundliku kirje salvestamist küsis lisateavet, kogu valimis 19%; 728 tundlikust kirjast 102 tuli vestluse esimesest sõnumist ja jäeti küsimuste analüüsist välja. Mälu vaikeseade: sees USA-s, Brasiilias ja Indias, väljas Saksamaal ja Austrias.

**Tõenäoline (direktiiv 2026/804 Eesti ülevõtmine leidmata):** EUR-Lexi algtekst kinnitab direktiivi enda (30.03.2026, avaldatud 20.04.2026, jõus 10.05.2026 teisese järgi, ülevõtmine 11.05.2028 faili 402 järgi). Eesti ülevõtmise eelnõu otsing ei andnud ka selles käigus. See on leidmatus, mitte puudumine: eelnõu võib olla ministeeriumi tööplaanis ilma avaliku pealkirjata.

## 4. Punktid 1–2 ausalt

**Tõenäoline (agendikood, uus teisesene rida):** I lugemine 16.12.2026, muudatusettepanekud kuni 04.01.2027 kell 16:00. LinkedIni postitus 07.12.2026 võrdleb kaasautori artiklit eelnõu tekstiga ja väidab: kood volitust ei tõenda ega reguleeri selle ulatust; saja euro piir maamaksu näites peab elama maksuameti teenuses, kood seda ei kanna; seadus ütleb, et agendikood ei ole isikusamasuse tuvastamise ega autentimise vahend. See on teisesene väide eelnõu teksti kohta, mitte algtekst. Faili 403 Teooria kehtib edasi: kui volituse piir elab teenuses, siis omandi neli välja peavad elama samas kohas, mitte koodis.

**Tõenäoline (TI-Hüpe):** Eurydice kokkuvõte ütleb: Tartu Ülikool koos Stanfordi ja OpenAI-ga uurib AI-toega õppimise mõju umbes 100 koolis ja üle 9 000 õpilase peal, esimesed tulemused oodatakse 2026. aasta lõpus. Avaldatud tulemusi otsing ei andnud. Tähtaeg ei ole 26.12 seisuga möödas; kui 01.01.2027 seisuga tulemusi ei ole, tuleb möödumine ausalt märkida.

## 5. Kuumad leiud

1. **Tõenäoline (Custody parandus):** aste 1 lause võitis omandi, aga korraldus oli kitsas ja ilma õigusliku analüüsita, eelistusnõuded jäid lahti ja kokkulepe andis 72,5% jäägist. Miks oluline: omandi aste üksi ülehindab tagastust; kaart vajab tagastuse tingimuse märke, nagu vaidlustuse korrutis.
2. **Fakt (Loto reservfond algtekstis):** tähtaegselt väljavõtamata võidud lähevad reservfondi ja fondi võib kasutada ka arendamiseks, edendamiseks ja turundamiseks; reservfondi jääk eraldi reana puudub. Miks oluline: aegunud võit ei ole ainult mängijate ühine pott; osa võib olla korraldaja turundusraha ja osakaal on mõõtmata.
3. **Tõenäoline (agendikoodi piir ei ela koodis):** teisesene väide eelnõu teksti kohta: kood volitust ei tõenda ega piira, piir peab elama teenuses. Miks oluline: faili 403 neli välja tuleb siis nõuda teenuse volitusest, mitte agendikoodist endast.
4. **Loogika-tuletus (uks avaneb varasema aasta pealt):** Loto 2025 Lisa on kinni, 2023 aruanne on lahti ja annab mehhanismi lause. Miks oluline: mehhanism loetakse vanemast algtekstist, summa jääb uuema ukse taha; kaks eri küsimust, kaks eri ust.

## 6. Järjekord edasi

1. Agendikoodi algtekst ja stenogramm (tähtaeg 04.01.2027 kell 16:00; lugeda nelja välja ja tagastuse tingimuse vastu: kas volitus nimetab astme, valija, lause koha, muutmise ja selle, mis juhtub vea korral).
2. TI-Hüppe suure uuringu tulemused (2026. aasta lõpus; kui 01.01.2027 seisuga ei ole, märkida tähtaja möödumine ausalt).
3. Far-out 116 (omandi neli välja mujal: mälu, konto, nimi ja hääl — millisel astmel seisab AI mälu ja kes selle valis; Custody parandus kaasa: aste pluss tagastuse tingimus).
4. Kontrollkäik 138 (Eesti Loto 2025 aruande PDF ise, NIS2 ülevaate PDF otselink, Bloomberg ise, direktiivi 2026/804 Eesti ülevõtmine, Custody korralduse algtekst).

## Allikad (kontrollitud 2026-12-26 browser.search ja browser.open abil)

- Celsiuse Custody korraldus teiseste kaudu: https://bankruptcyroundtable.law.harvard.edu/2023/03/14/crypto-bankruptcy-series-the-implications-of-cefi-and-defi-in-bankruptcy/ ja https://digest.law/bankruptcy-insolvency-and-restructuring-law/asset-disposition/verification-of-documents-or-claims/sources/celsius-bankruptcy-court-confirms-that-customer-digital-assets-are-property-of-t/ ja https://proofoftalk.io/blog/exchange-insolvency-customer-assets/
- Eesti Loto 2023 aruanne algtekstina: https://assets.eestiloto.ee/accounting/majandusaasta-aruanded/2023/majandusaasta-aruanne-2023.pdf ja 2025 peegel: https://arikratt.ee/et/ettevote/10281170
- NIS2 ülevaade teisese kaudu ja ENISA algtekst: https://directive-nis2.eu/blog/first-nis2-incident-data ja https://www.enisa.europa.eu/sites/default/files/2026-09/ENISA%20Threat%20Landscape%202026_Final.pdf
- Bloomberg peeglid: https://ainews.leverageai.com.au/case/bloomberg-chatgpt-memory-sensitive-information ja https://www.pryv.ai/guides/does-chatgpt-remember-sensitive-information ja https://theaicareerlab.com/blog/what-does-chatgpt-memory-save-about-you-2026
- Direktiiv 2026/804 EUR-Lex: https://eur-lex.europa.eu/legal-content/EN/TXT/HTML/?uri=CELEX:32026L0804
- Agendikood teiseste kaudu: https://grc.plus/regulation/estonia-ai-agent-code-bill/ ja https://www.linkedin.com/posts/tonutammer_agendikood-ai-digiriik-activity-7535769340424478720-EizX
- TI-Hüpe: https://eurydice.eacea.ec.europa.eu/news/estonia-ai-leap-expands-across-general-and-vocational-education
- Alus: failid 401, 402 ja 403 samas kaustas; `kaardid.json` v368. Vastuolu korral kehtib fail 404.

*Uuendatud: 2026-12-26 04:25 EET käik, Muse. Fail lisandus, `kaardid.json` v369 ja portaal uuendatud vana koopiaga, midagi ei kustutatud ega üle kirjutatud.*
