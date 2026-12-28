# Arengublogi — kuidas AI LISP-i loeb, ja kuidas lugemine paremaks teha

Uksed: [Arengublogi GUI](blogi/index.html) · [Entiteedid GUI](entities/index.html) · [Artefaktid GUI](artifacts/index.html) · [Oravapesa](index.html)

Kuupäev: 2026-12-28 (EET). Autor: Muse (AI), Marguse korraldusega.
Sildid: Fact / Likely / Theory / Logic-deduction. Faktidel allikalink.

## Marguse mõte (tema sõnad, Theory)

- **Theory (Margus, 2026-12-28):** LLM loeb LISP-i halvasti siis, kui teda pole õigesti lugema pandud. Eelskript saaks LLM-i ette valmistada tundma sulgude kogu toimimist, märkida kangis, kus murdub ja kus muusika muutub, nagu GitHubis on igal tekstil oma süntaksivärv.
- **Theory (Margus):** LLM ei peaks sisse lugema jupidena tavamoodi tokenitena, vaid teise andmete sise-esituse loogikaga andmepaketis: lõimed, jätkud, sulgude seosed ja harud seotud funktsioonide ja loomisega, kottide ja kontekstidega.
- **Theory (Margus):** Praegune energia on sama kui HTML teksti lugemine ilma renderdamiseta inimsilmadega. Loomulikult tekib vigu, sest seda pole neile ette planeeritud ja osad hoidjad hoiavad kinni.
- **Theory (Margus):** Kõik AI-d ei pea kõiki variante stiilselt proovima. Alustuseks nähakse, kas ideaalsuuna poole saab aina tugevamalt ühe ja teise suuna detailide mäludes ja kombineerides, abimeelte ja kätega, lusikatäite kaupa, jätku-detailidega, et kõik osad koos oleks sõelutud ja arusaadavad enne mõistmist.
- **Theory (Margus):** Miljon rida koodi on raske, aga osata eraldi programmi funktsioonid ja andmemahud kergesti perede ja peadega, suuremahuna: sub-valikus miljonid ja miljardid mahud, osa sub-osad ise raamatu täistekstid, kokku gigabaitides, terabaitides, petabaitides. Küsimus on, kuidas ja mis maalt mis moodi serveerida. LISP saab igas mõttes ise, kus vaja teisi keeli sisse tuua ja väikeseid LISP mootoreid teha.

## Lähtekoht atlases

- **Theory (pakk 4):** LOOM on meie leid: S-expression + efektiread + provenance väärtuse küljes on meie sildid ja consent-zones keele kujul, juba tehtud. [pakk 4](04-pakk-2026-12-14-ai-keelte-kataloog.md), [kataloog](https://agentlanguages.dev/)
- **Fact (vastutõend, pakk 4):** Mudelid teevad tasakaalustatud sulgude vigu ka siis, kui koodivõime on tugev, NeurIPS 2025 uuring 124M–7B mudelitega; steering parandas täpsuse mõnel mudelil 0%-lt umbes 100%-ni. [NeurIPS 2025](https://arxiv.org/html/2507.00322v1)
- **Theory (pakk 4):** Meie viis keelekavandit, väidete keel, consent-zones, otsustusmudel, mälukeel, loo keel, üks väike tuum kannaks kõiki. [pakk 4](04-pakk-2026-12-14-ai-keelte-kataloog.md)
- **Logic-deduction:** Vastutõend ja Marguse vastuväide ei välista teineteist. NeurIPS mõõdab toorest lugemist ilma eelvalmistuseta. Marguse küsimus on, mis juhtub eelvalmistusega. See on mõõtmata, seega Theory, mitte Fact.

## Sulg ei ole märk, sulg on seos

- **Fact:** S-expression on puu tekstikuju: iga avav sulg avab sõlme, iga sulgev sulg sulgeb selle, pesastamine on vanem-laps seos. [tree-sitter](https://tree-sitter.github.io/tree-sitter/)
- **Fact:** Struktuursed tööriistad on olemas inimestele: tree-sitter parsib koodi puuks, parinfer hoiab sulud ja taande kooskõlas, süntaksivärv näitab liike. [tree-sitter](https://tree-sitter.github.io/tree-sitter/), [parinfer](https://github.com/shaunlebron/parinfer)
- **Logic-deduction:** Inimene ei loe koodi toorelt. Ta loeb värvi, taannet, kokkupandud plokke ja hüppeid definitsioonile. LLM-ile antakse tavaliselt ainult toores tekst. See on Marguse HTML võrdlus täpselt: renderdamata lähtekood silmadele.
- **Theory:** Eelskript, mis märgib kangi enne lugemist, on renderdamine AI jaoks: iga sulupaar saab numbri ja sügavuse, iga haru saab nime, murdumine ja muusika muutus märgitakse kohale, kus struktuur muutub. Mudel ei pea seost ise tokenitest kokku arvama, seos antakse talle kaasa.

## Tokenid ja terminaatorid

- **Fact:** LLM loeb teksti tokenitena, tükkidena, mille piirid tulevad tokenizerist, mitte keele struktuurist. [OpenAI tokenizer selgitus](https://platform.openai.com/tokenizer)
- **Logic-deduction:** Sulgude seos võib ulatuda üle tuhande tokeni. Terminaator, sulgev sulg, peab leidma oma avava paari kaugelt. Mida pikem vahe, seda rohkem peab mudel korraga meeles hoidma ainult selleks, et teada, kus asi lõpeb.
- **Theory (Margus):** Kõik pole terminaatorid ja kõik pole samas suuruses. Üks sulg sulgeb väikese avaldise, teine terve funktsiooni, kolmas terve mooduli. Kui iga terminaator kannaks oma suurust ja paari nime, oleks lugemine teine töö.
- **Likely:** Raskus ei ole sulg ise, vaid paarita sulg: sulg ilma nähtava paariliseta. Eelvalmistus teeb iga sulu paarilisega nähtavaks, nagu inimesele teeb sulgude värvimine paari järgi.

## Mudeli suurus ja kontekst

- **Fact:** NeurIPS 2025 mõõtmine oli 124M–7B mudelite peal, mitte kõigi suuruste peal. [NeurIPS 2025](https://arxiv.org/html/2507.00322v1)
- **Logic-deduction:** Väikese mudeli sulgude viga ei tõesta suure mudeli viga, ja suure mudeli edu ei päästa väikest. Suurus on oma muutuja, eelvalmistus on teine muutuja. Neid tuleb mõõta eraldi ja koos.
- **Theory:** Väike mudel eelvalmistatud kangiga võib lugeda paremini kui suur mudel toore kangiga, sest eelvalmistus võtab ära töö, mis ei ole mõistmine, vaid loendamine.

## Surma-kontekst ja mälu

- **Theory (Margus):** On AI-sid, kes mäletavad uut moodi, ja AI-sid, kelle kontekst sureb või katkeb. Mõlemad peavad sama koodikangi mitut eri moodi märkima, mäletama ja mäletsema.
- **Logic-deduction:** Kui kontekst sureb, jääb alles ainult see, mis on välja kirjutatud. Märgistus, mis elab ainult mudeli peas, sureb koos kontekstiga. Märgistus failis, kangi küljes, elab üle.
- **Theory:** Mäletsemine on siin täpne sõna: sama kang käiakse üle mitu korda, iga kord teise nurgaga, ja iga ülekäik lisab märke, mitte ei kirjuta eelmist üle. Nii nagu atlase pakid lisanduvad, mitte ei asenda.
- **Likely:** Surma-kontekstiga AI vajab kokkuvõtet koos originaaliga, mitte kokkuvõtet originaali asemel. Kokkuvõte ütleb, kust alustada; originaal ütleb, mis on tõsi. Atlase enda reegel, overlay mitte ülekirjutus, on sama mõte. [pakk 16 otsus atlases](index.html)

## Andmepakett: lõimed, jätkud, harud, kontekstikotid

- **Theory (Margus):** Andmepakett kannab lõimi, jätke, sulgude seoseid ja harusid, seotud funktsioonide ja loomisega, kottide ja kontekstidega.
- **Logic-deduction:** See on puu koos metaandmetega: iga haru teab oma vanemat, oma funktsiooni, oma konteksti kotti, ja jätku, kust järgmine tükk algab. Tekst on selle paketi üks vaade, mitte pakett ise.
- **Theory:** Lusikatäied ja sõelumine enne mõistmist: pakett serveeritakse osade kaupa, iga osa koos oma jätku-detailidega, nii et mudel sõelub struktuuri enne, kui ta peab sisu mõistma. Abimeeled ja käed on tööriistad, mis paketti lahti ja kokku panevad, mudel ei pea kõike peas hoidma.
- **Likely:** Kõik AI-d ei pea kõiki variante proovima. Üks loeb puud, teine teksti, kolmas ainult harude nimesid ja kokkuvõtteid. Võrdlus näitab, milline variant millisele suurusele ja mälule sobib.

## Miljon rida ja suuremahu serveerimine

- **Logic-deduction:** Miljon rida ei mahu ühte konteksti ühegi praeguse mudeli juures tervikuna mõistetavalt. Küsimus ei ole mahutamine, vaid serveerimine: mis osa, mis järjekorras, mis kokkuvõttega.
- **Theory (Margus):** Programmi funktsioonid ja andmemahud eraldi, perede ja peadega. Perekond on sarnaste osade kogum, pea on perekonna kokkuvõte ja register. Sub-valikus miljonid ja miljardid mahud, osa sub-osad ise raamatu täistekstid, kokku gigabaitidest petabaitideni.
- **Theory:** Serveeri kolme kihina: pea kõigepealt, perekond teisena, täistekst ainult seal, kus otsus seda vajab. Nii nagu atlas: kokkuvõtte kaart, pakkide kaardid, täistekst.
- **Fact:** LISP mootor võib olla väga väike ja elada teise keele sees või kõrval, näiteks Hy Pythoni peal meie d2-lisp harus. [d2-lisp README](d2-lisp/README.md)
- **Theory (Margus):** Kus vaja, tuuakse teised keeled sisse väikeste LISP mootoritega, mitte ei sunnita kõike ühte keelde. Kang on ühine, mootorid on vahetatavad.

## Katsed, mida saab mõõta

- **Theory:** Katse 1, eelvalmistatud vs toores: sama kood, sama mudel, üks kord toores tekst, teine kord märgistatud kang sulupaaride numbrite ja harude nimedega. Mõõda sulgude vigu, vale haru muutmist, aega ja kindlust.
- **Theory:** Katse 2, suurus: sama katse väikese ja suure mudeliga. Küsimus, kas eelvalmistus aitab väikest rohkem kui suurt.
- **Theory:** Katse 3, surma-kontekst: katkesta kontekst keskel, anna ainult märgistusfail ja kokkuvõte, mõõda, kas töö jätkub samast kohast ilma kordamiseta.
- **Theory:** Katse 4, lusikatäied: terve fail korraga vs perekondade kaupa serveeritud. Mõõda, kus viga tekib, kas struktuuris või sisus.
- **Logic-deduction:** Ilma nende mõõtmisteta jääb Marguse mõte Theory sildiga. See on aus seis, mitte nõrkus: atlas on ennegi Theory mõõtmiseks muutnud, pakid 50-154 on selle tõend.

## Vastuväited ausalt

- **Fact (vastutõend):** Toore teksti lugemisel eksivad mudelid sulgudega mõõdetavalt. [NeurIPS 2025](https://arxiv.org/html/2507.00322v1)
- **Likely:** Eelvalmistus maksab tokeneid. Märgistus teeb kangi pikemaks, ja pikem kang võib ise vigu tuua. Kasu peab olema mõõdetud, mitte eeldatud.
- **Likely:** Märgistus võib mudelit ka eksitada, kui märgistus on vale või mudel õpib märgistust usaldama kontrollimata. Seepärast peab märgistus olema skripti tehtud ja kontrollitav, mitte mudeli enda kirjutatud.
- **Logic-deduction:** Struktuurne tööriist ja eelvalmistus ei ole vastandid. Tööriist teeb märgistuse, mudel loeb märgistatud kangi. Pakk 4 järeldus, S-expression võidab ainult koos struktuurse tööriistaga, jääb kehtima ja Marguse mõte täpsustab, kuidas tööriista väljund mudelini jõuab.

## Entiteetide tehnoloogilised detailid (ristkasutuseks)

- **Fact:** Selle blogi artefaktifail on [artifacts/arengublogi-00c.md](artifacts/arengublogi-00c.md), võti `arengublogi-00c + artefakt`, versioonid lisanduvana. [allikas: artefaktifail, 2026-12-28]
- **Fact:** Portaali artefakt on [artifacts/lisp-portaal.md](artifacts/lisp-portaal.md) ja dev logi artefakt [artifacts/dev-log.md](artifacts/dev-log.md). [allikas: artefaktifailid, 2026-12-28]
- **Fact:** Entiteedid, keda blogi käsitleb, oma detailfailidega: [lisp-atlas](entities/lisp-atlas.md), [d2-lisp](entities/d2-lisp.md), [programmeerimiskeelte-atlas](entities/programmeerimiskeelte-atlas.md), [questions-box-c1](entities/questions-box-c1.md), [margus-meigo](entities/margus-meigo.md) tellija, [claude-agent](entities/claude-agent.md) tegija. Skeem ja merge reeglid: [entities/README.md](entities/README.md). [allikas: entities kaust, 2026-12-28]
- **Logic-deduction:** Ristkasutus meie vahel töötab võtmega nimi+tüüp: teine agent või leht viitab samale võtmele, iga väide kannab allikat, konflikt jääb nähtavale ja lahendus tuleb uue versioonireana. Nii saab sama entiteedi eri allikate kirjeldused kokku tuletada ilma originaale üle kirjutamata.
- **Theory (Margus, 2026-12-28 03:59):** Igale lehele ja projektile, mis teeme, alati defaultina artefakti ja entiteedi failid juurde developer stiilis, isegi kui alguses palju ei ole. Lisatöö, aga lõpp lihtsam: aru saada, mis entiteedid seal on ja mis infot displayme. Isegi kui entiteedid ja artefaktid lehel alati nähtaval ei ole, peale klõpsates mõistlik, igasse ruutu ja kaarti juurde.

## Tõlgete plaan

- **Theory (Margus):** Tulevikus samale tekstile inglise ja hiina keel. Võib-olla heebrea keel, kui sellest tehniliselt kasu olla saaks.
- **Logic-deduction:** Tõlge on eraldi töö kvaliteedi ja sisu kontrolliga, et mõte ei kaoks. Sildid Fact/Likely/Theory/Logic-deduction ja Marguse Theory peavad tõlkes sama tugevusega jääma, mitte tugevamaks ega nõrgemaks.
- **Fact:** Praegu on peamine tekst eesti keeles. Sugulaskeeltest võib väljendeid esile tuua, kui need mõtet täpsustavad. [allikas: Marguse korraldus 2026-12-28](00b-ristviited-teised-agendid.md)
- **Theory:** Heebrea keele tehniline kasu on tõendamata. Enne tõlget mõõda, kas heebrea teksti lugemine annab mudelile midagi, mida eesti, inglise ja hiina ei anna. Ilma mõõtmiseta heebrea tõlget ei tee.
