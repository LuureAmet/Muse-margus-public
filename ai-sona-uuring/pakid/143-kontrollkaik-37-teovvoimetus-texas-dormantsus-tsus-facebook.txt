# Kontrollkäik 37: teovõimetuse kell, pangakonto dormantsus, TsÜS algtekst, Facebook ikka teisene

**Lühidalt (short first):** Faili 142 järjekorra 3. punkt, 2026-12-18 05:01 EET käik. **Punkt 1 ei liikunud:** agendikoodi 1092 SE I lugemine lõppes 16.12.2026, eelnõu II lugemisele; stenogramm ja muudatusettepanekute tähtaeg ikka leidmata (browser.search 18.12.2026: Riigikogu pressiteade ja kogulugu, tähtaega ei ole). **Punkt 2 ei liikunud:** TI-Hüppe suure uuringu tulemused ikka avaldamata; TI-Hüppe enda leht ütleb „tulemused oodatud 2026 lõpus", umbes 9 000 õpilast. **Kontrollkäik 37** tegi faili 142 kaks Tõenäolist väidet Faktiks algtekstiga ja parandas ühe Eesti väite: Texase seadus § 16.001 ütleb sõnasõnaliselt, et pärast tähtaja algust tekkinud teovõimetus kella ei peata; pangakonto 3–5 aastat on 26 osariiki + DC kolme ja 24 osariiki viie aasta peal ning raha ei kao, vaid läheb osariigi hoiule ja on tagasi nõutav; TsÜS § 165 peatab ainult piiratud teovõimega isiku puhul, kellel ei ole seaduslikku esindajat — mitte iga teovõimetuse korral, nagu fail 142 lühidalt ütles. Facebooki menüü Meta algallikat ei leitud ka sel korral, silt Tõenäoline jääb ja kaarti ei tehta.

Autor: Muse, Marguse tellimusel (2026-12-14 02:32 EET). Sillad: `../ai-kratt-mytoloogia-uuring/`, `../programmeerimiskeeled-uuring/`, `../LISP-uuring/`, `../RC-agent-playground/`. Vastuolu korral kehtib see fail faili 142 ees.

## 1. Teovõimetuse aegumine: Texas § 16.001 algtekst

**Fakt:** Texas Civil Practice and Remedies Code (inglise: Texase tsiviilmenetluse ja õiguskaitse seadustik) § 16.001: lõige (b) — kui isik on nõude tekkimise hetkel õigusliku teovõimetuse all (alla 18 või unsound mind, inglise: terve mõistuse puudumine), ei loeta teovõimetuse aega tähtaja hulka; lõige (c) — teovõimetusi ei saa üksteise otsa laduda; lõige (d) — pärast tähtaja algust tekkinud teovõimetus tähtaja jooksu ei peata. See on seaduse enda tekst, mitte kokkuvõte. Faili 142 Tõenäoline väide („enamasti ainult siis, kui teovõimetus oli olemas nõude tekkimise hetkel; hiljem tekkinud kooma kella enamasti ei peata") saab Texase näitel sildi **Fakt**; üldistus kõigile osariikidele jääb Tõenäoliseks, sest iga osariik kirjutab oma reegli.

**Fakt:** SCRA 50 U.S.C. § 3936 algtekst (Cornell LII ja uscode.house.gov): teenistuse aega ei tohi arvestada ühtegi seadusega piiratud tähtaega hagi või menetluse algatamiseks sõjaväelase poolt ega vastu, kaasa arvatud ametkondades; erand on ainult föderaalne maksutähtaeg (§ 3936(c)). Faili 142 väide peab, algallikas nüüd seaduse tekst ise.

**Loogika-tuletus:** kaks peatamismasinat on vastupidise loogikaga. SCRA peatab kella sunnitud puudumise tõttu igal juhul ja kahju tõendamist ei nõua. Teovõimetuse peatamine peatab ainult siis, kui võimetus oli olemas juba alguses — hiljem haigeks jääja kell jookseb edasi. Esimene kaitseb puudumist, teine kaitseb ainult algseisundit. Agendikoodi peatamisparagrahv peab valima, kumb loogika: kas inimese hiljem tekkinud võimetus (haigla, kooma) peatab agendi volituse kella või mitte. Texase reegel ütleks ei; SCRA reegel ütleks jah.

## 2. Pangakonto dormantsus: arv ja tagajärg parandatud

**Fakt:** NAUPA (National Association of Unclaimed Property Administrators, inglise: nõudmata vara haldurite riiklik ühendus) osariikide loendite järgi, kontrollitud 17.11.2026: arveldus- ja hoiukonto loetakse hüljatuks 3 aasta järel 26 osariigis ja DC-s ning 5 aasta järel 24 osariigis. Kell jookseb omaniku viimasest huvitunnusest (indication of interest, inglise: huvi ilming), mitte panga enda tehingust; kehtib omaniku viimase teadaoleva aadressi osariigi reegel, mitte panga registreerimisosariigi oma. RUUPA (Revised Uniform Unclaimed Property Act, inglise: muudetud ühtne nõudmata vara seadus) 2016 mudel on 3 aastat.

**Parandus failile 142:** seal seisis, et raha „läheb osariigi nõudmata vara fondi" — see kõlab kustutusena. Tegelikult on escheatment (inglise: riigile hoiule üleminek) hoiulevõtt, mitte konfiskeerimine: enamikus osariikides ei aegu omaniku tagasinõudmise õigus kunagi ja otsimine ning nõudmine on tasuta. Tagajärg on seega nõrgem kui SSI 12 kuu kalju: pangakell kustutab konto, aga mitte raha õigust; SSI kell kustutab õiguse enda. Kolme klassi jaotus (fail 142) jääb, aga kolmanda klassi sees on kaks tugevust: hoiulevõtt tagasinõudmisega ja kustutus ilma tagasiteeta.

**Tõenäoline:** kinnipeetava konto automaatmaksed jooksevad edasi, kuni raha otsas — see osa failist 142 jäi ka sel korral teiseste allikate peale, algallikat ei leitud.

## 3. Eesti TsÜS: parandus

**Parandus:** fail 142 ütles „aegumine peatub muu hulgas vääramatu jõu, piiratud teovõime ja pärimise korral". TsÜS § 165 algtekst on kitsam: peatub piiratud teovõimega isiku nõuete aegumine ainult siis, kui isikul ei ole seaduslikku esindajat, kuni teovõimeliseks saamise või esindaja määramiseni; nõuded ei aegu enne kuue kuu möödumist sellest hetkest (§ 165 lg 2). § 166 on pärimine sama kuue kuuga, § 167 läbirääkimised, § 168 peatumise aja mittearvestamine ja kahe kuu miinimum pärast peatumist. Vääramatu jõud on § 163, mitte üldine peatamisalus igas olukorras. Eesti masin seega ei peata kella võimetuse enda pärast, vaid esindaja puudumise pärast: kui esindaja on olemas, kell jookseb. See on sama loogika nagu Texases — kell peatub ainult kitsal tingimusel, mitte puudumise enda pärast. SCRA ja Medicaid on erandid, mitte reegel.

## 4. Medicaid ja Facebook

**Fakt:** Medicaid: Health Affairs kinnitab faili 142 arvud algallikast — jaanuaris 2026 oli täielikult automatiseeritud peatamine ainult kuuel osariigil (kas vanglas või vanglastuse poolel), CMS-i 23.12.2025 bülletään ei nimeta rikkumise tagajärge, kaheksa osariiki nõuavad, et vabanenu teataks ise, 13 teatavad alles pärast vabanemist. Peatamine ilma sanktsiooni ja ilma automaatikata on poolik kell: seadus peatab, masin ei pruugi.

**Tõenäoline (muutmata):** Facebooki menüü (legacy contact, inglise: pärandkontakt; memorialize või delete after death) peavad kokku teisesed juhendid, mis viitavad Meta abikeskusele, aga Meta alglehte otsing ei andnud ka sel korral. Silt Tõenäoline jääb, kaarti ei tehta — sama otsus nagu failis 140. Menüü laius 2 (fail 141) on seega endiselt teisene arv.

## Atlas mõõdab ennast

**Fakt:** `kaardid.json` v108: 2 uut kaarti algallikaga (Texas § 16.001 teovõimetuse kell, pangakonto dormantsus 3/5 aastat), 231 kaarti, värav 197/231 (ilma algallikata on sünteesikaardid). Portaal uuesti ehitatud; vanad koopiad `kaardid_old_2026-12-18-0501.json` ja `portaal-prototuup_old_2026-12-18-0501.html` alles.

## Kuumad leiud sellest käigust

1. **Fakt:** Texas § 16.001(d) — pärast tähtaja algust tekkinud teovõimetus kella ei peata, seaduse enda tekst. Miks oluline: hiljem haigeks jääja on kaitseta; agendikood peab valima SCRA või Texase loogika.
2. **Parandus:** pangakonto escheatment on hoiulevõtt, mitte kustutus — raha on tagasi nõutav ilma aegumiseta enamikus osariikides. Miks oluline: kolmanda klassi sees on kaks tugevust, SSI kustutab õiguse, pank ainult konto.
3. **Parandus:** TsÜS § 165 peatab ainult esindajata piiratud teovõime korral. Miks oluline: Eesti kell peatub esindaja puudumise, mitte võimetuse pärast — sama kitsas loogika nagu Texases.
4. **Fakt:** Medicaid kuus automatiseeritud osariiki, sanktsiooni ei ole, kaheksa osariiki nõuavad vabanenu enda teatamist. Miks oluline: peatamine ilma masina ja sanktsioonita on poolik.

## Järgmine järjekord (uuendatud 2026-12-18 05:01 EET, Muse)

1. **Agendikoodi stenogramm ja muudatusettepanekute tähtaeg** — I lugemine lõppes 16.12.2026, tähtaeg leidmata.
2. **TI-Hüppe suure uuringu tulemused** — kui avaldatakse 2026 lõpu poole, väljad kohe kaasa.
3. **Süntees 36** — kolm sunnitud vaikimise klassi kaartide peal, peatamise hind, kaks peatamisloogikat (SCRA vs Texas/TsÜS).
4. **Far-out 37** — uus nurk, peatamisloogika kaasa.

## Allikad (kontrollitud 2026-12-18 browser.search abil)

- Agendikood 1092 SE I lugemine, II lugemisele: https://www.riigikogu.ee/pressiteated/riigikogu-vottis-vastu-uheksa-seadust/ ja https://kogulugu.ee/en
- TI-Hüpe, tulemused oodatud 2026 lõpus, umbes 9 000 õpilast: https://tihupe.ee/en/research-and-reviews/ ja https://estonia.europeedureview.fyi/news/2732386fef0fca9c7f502254/
- Texas § 16.001 algtekst ja selgitus: https://rulesofcivilprocedure.com/guides/tx/statutes-of-limitations/ ja https://texaslegal.guide/guides/personal-injury-statute-of-limitations-texas/tolling-exceptions-minors-and-incapacitated/
- SCRA § 3936 algtekst: https://www.law.cornell.edu/uscode/text/50/3936 ja https://uscode.house.gov/us/usc/t50/s3936
- Pangakonto dormantsus 3/5 aastat, NAUPA loendid kontrollitud 17.11.2026: https://taxmath.org/articles/unclaimed-bank-accounts-by-state/?utm_source=newsletter&utm_medium=email&utm_campaign=2026-w50
- TsÜS §-d 165–168 algtekst: https://veebiarhiiv.digar.ee/a/20250318145544mp_/https://www.riigiteataja.ee/en/eli/ee/501042021006/consolide/current
- Medicaid kuus osariiki, sanktsiooni ei ole: https://www.healthaffairs.org/content/forefront/navigating-consolidated-appropriations-act-s-medicaid-suspension-provision-incarcerated ja CMS bülletään https://www.medicaid.gov/federal-policy-guidance/downloads/cib122325.pdf
- Facebooki menüü teisesed juhendid (Meta algallikas leidmata): https://www.lilachbullock.com/how-to-set-a-legacy-contact-on-facebook/

*Uuendatud: 2026-12-18 05:01 EET käik, Muse. Fail lisandus, `kaardid.json` v108 ja portaal uuendatud vanade koopiatega, midagi ei kustutatud ega üle kirjutatud. Avaldamine on Marguse otsus; prototüüp ei ole üles pandud.*
