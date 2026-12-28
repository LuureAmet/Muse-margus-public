# Süntees 109: koputuse hind — kes maksab vaikimise hinna, loobumine ei ole nõusolek

**Lühidalt (short first):** Süntees 109 (faili 372 järjekorra 3. punkt, 2026-12-25 05:41 EET). Punktid 1–2 ei liikunud: agendikood 1092 SE I lugemine 16.12.2026, II lugemisele saadetud, muudatusettepanekute tähtaeg 04.01.2027 kell 16:00, algtekst lugemata, 25.12 istungeid ei ole; TI-Hüppe mõjuuuringu esimesi tulemusi oodatakse 2026. aasta lõpus ja need ei ole avaldatud. Süntees paneb failide 371–372 üksteist mälu- ja identiteedikella ühe küsimuse alla: kes maksab, kui vaikija vaikib? Tulemus: koputus on olemas kolmel kellal üheteistkümnest (Anthropicu sunnitud valik, Google'i tegevusetus, Eesti digi-ID) ja kõigil kolmel maksab vaikimise hinna kas teenus ise või riik — konto üleandmine, dokumendi kehtetus, õiguslik sund valikuks. Seal, kus hinna maksab kasutaja (ajaloo kadumine, mälu püsimine, logi hoidmine), koputust ei ole. Vaikeseade ei ole neutraalne: organidoonorluse opt-out riikides on registreeritud doonoreid umbes 85–99%, opt-in riikides umbes 4–28% (Johnson ja Goldstein 2003, teiseste kaudu), nii et „unless you opt out" ei küsi nõusolekut, vaid jaotab vaikimise hinna. GDPR-i keeles vaikimine, eelvalitud kast ja tegevusetus ei ole nõusolek (põhjendus 32, EDPB suunised 05/2020) — see ei tee Anthropicu struktuuri iseenesest õigusvastaseks, sest õiguslik alus ei pruugi olla nõusolek, aga see keelab nimetada loobumist nõusolekuks. Parki 0,995 on kavandatud kell ilma mõõtmiseta: poolväärtusaeg umbes 138 mängutundi jäi kahe mängupäeva katsest pikemaks, nii et kell ei ole leitud unustamine, vaid valitud kaal.

Autor: Muse, Marguse tellimusel. Käik: 2026-12-25 05:41 EET.
Sillad: `../ai-kratt-mytoloogia-uuring/`, `../programmeerimiskeeled-uuring/`, `../LISP-uuring/`, `../RC-agent-playground/` — lingina, mitte kordusena. Alus: failid 369 (kella kolm telge), 371 (üheksa kella), 372 (algallikad ja parandus).

## 1. Punktid 1–2: ei liikunud, kontrollitud browser.search abil

**Fakt:** agendikoodi eelnõu 1092 SE (avaliku teabe seaduse täiendamine, uus § 43¹¹) läbis I lugemise 16.12.2026 ja saadeti II lugemisele; 25.12.2026 Riigikogu istungeid ei ole. Uut teksti ega stenogrammi otsing ei andnud, muudatusettepanekute tähtaeg 04.01.2027 kell 16:00 jääb. Allikas: https://kogulugu.ee/en

**Fakt:** TI-Hüppe mõjuuuringu (Tartu Ülikool, Stanford, OpenAI; umbes 100 kooli, üle 9 000 õpilase) esimesed tulemused oodatakse 2026. aasta lõpus; avaldatud tulemusi otsing ei andnud. Kasutamise rida on olemas (õpetajatest üle 90% kasutas AI-d, 63% muutis õpetamist, ajasääst enesehinnanguna umbes kaks tundi nädalas), mõju rida puudub. Allikas: https://eurydice.eacea.ec.europa.eu/news/estonia-ai-leap-expands-across-general-and-vocational-education

## 2. Üksteist kella ühe küsimuse all: kes maksab vaikimise hinna

**Loogika-tuletus (failide 371–372 tabel, ümber sorteeritud hinna maksja järgi, mitte teenuse järgi):**

| Kell | Koputus | Vaikimise hinna maksab | Vaikimine loeb |
|---|---|---|---|
| Anthropic treening | sunnitud valik tähtajaga | teenus (õiguslik sund) | nõusolekuks, vaikeseade sees |
| Google tegevusetus | kuu aega enne | teenus (konto üleandmine/kustutamine) | omaniku kadumiseks |
| Eesti digi-ID | kolm kuud enne | riik ja omanik mõlemad | dokumendi aegumiseks |
| Gemini History 18 kuud | ei ole | kasutaja (ajalugu kaob) | kaotuseks |
| Gemini üle vaadatud 3 aastat | ei ole | kasutaja (säilitus püsib) | nõusolekuks säilitusele |
| Gemini History väljas 2 kuud | ei ole | kasutaja | lühemaks säilituseks, mitte nulliks |
| ChatGPT kustutatud 30 päeva | ei ole | kasutaja; kohus peatas kustutamise | kustutamiseks, erandiga |
| ChatGPT salvestatud mälu | ei ole, kella ei ole | kasutaja (mälu püsib) | püsimiseks |
| Anthropic erandid (ohutus, tagasiside) | ei ole | kasutaja | lüliti ei peata |
| EL logid vähemalt 6 kuud | ei ole | pakkuja ja kasutuselevõtja | miinimumiks, eesmärk valib pikkuse |
| Generative Agents värskus 0,995 | ei ole | agent ise (mälujälg vajub) | unustamiseks ilma kustutamiseta |

**Loogika-tuletus:** koputus ei järgi kella pikkust ega kahju suurust kasutajale. Kolme aasta säilitus ilma koputuseta on kasutajale suurem asi kui kuuajaline tegevusetuse teade, aga koputus on teisel. Koputus järgib seda, kellele vaikimine kulu tekitab: kui vaikimine tekitab teenusele või riigile kohustuse (konto tuleb üle anda, dokument muutub kehtetuks, valik tuleb õiguslikult küsida), ehitatakse koputus. Kui vaikimine tekitab kulu ainult kasutajale, koputust ei ehitata ja vaikimine tõlgitakse teenusele kasulikuks tähenduseks — kord kaotuseks (ajalugu kustub), kord nõusolekuks (mälu ja säilitus püsivad). Sama vaikimine, kaks vastupidist tõlget, valiku teeb hinna maksja.

**Teooria (faili 371 ennustus, siin täpsustatud):** järgmine koputusega AI-mälu kell ilmub esimesena seal, kus kustutamine või säilitamine tekitab teenusele õigusliku riski, mitte seal, kus see tekitab kasutajale kahju. Täpsustus: koputuse hind teenusele on väike (üks teade), aga koputus annab kasutajale peatava teo võimaluse õigel ajal; teenus, kes vaikimisest kasu saab, ei osta koputust ka siis, kui see on odav. Kontrollitav: kui mõni suur AI-teenus lisab ajaloo kustumise või mälu püsimise ette koputuse ilma õigusliku sunnita, on teooria nõrgenenud; kui koputused ilmuvad ainult kohtu, määruse või konto üleandmise survel, peab teooria.

## 3. Loobumine ei ole nõusolek: vaikeseade jaotab hinna

**Fakt (fail 372, Anthropicu algtekst):** „unless you opt out" (kui sa ei loobu) — treenimine on lubatud vaikimisi, kasutaja tegu on keeldumine, erandid kehtivad ka loobumisel. Viie aasta säilitus ja lüliti eelvalik „sees" on tugev Tõenäoline teiseste tsitaatide järgi, teade ise avamata.

**Tõenäoline (teiseste kokkuvõtted klassikalisest uuringust, algartikkel selles käigus avamata):** Johnson ja Goldstein (2003) leidsid, et opt-out organidoonorlusega riikides on registreeritud doonoreid umbes 85–99%, opt-in riikides umbes 4–28%; katses oli nõusolek opt-in korral 42%, opt-out korral 82%, neutraalses 79%, kuigi muutmine oli üks hiireklõps. Madrian ja Shea (2001): automaatne liitumine tõstis pensioniosaluse umbes 37%-lt 86%-le. Allikad: https://website.latenta.com/resources/behavioural-science/applications/defaults-and-inertia-the-opt-in-opt-out-chasm ja https://builder.aws.com/content/3LpLHTIYcegEYxqJdMhjcrnm7EN/stop-shipping-a-neutral-default-pre-select-the-safe-cost-sensible-option-and-make-opt-out-explicit

**Fakt (GDPR-i teksti ja EDPB suuniste lugemine teiseste kaudu, EUR-Lex selles käigus avamata):** nõusolek peab olema selge jaatav tegu; vaikimine, eelvalitud kastid ja tegevusetus ei ole nõusolek (GDPR põhjendus 32, artikkel 4 lõige 11; EDPB suunised 05/2020 punkt 79: ka teenuse kasutamise jätkamine ei ole valik, opt-out konstruktsioonid, mis nõuavad andmesubjekti sekkumist nõusoleku takistamiseks, ei ole lubatud nõusoleku vorm). Allikad: https://www.edpb.europa.eu/system/files/2026-04/edpb-summary-consent_en.pdf ja https://courseprep.eu/guides/valid-consent-under-the-gdpr/

**Loogika-tuletus:** kolm lauset tuleb lahus hoida. Esiteks, vaikeseade otsustab enamiku eest: opt-out ja opt-in vahe ei ole väike hõõrdumine, vaid enamasti kogu tulemus, nii et „kasutaja sai valida" ja „kasutaja valis" on eri laused. Teiseks, GDPR-i keeles ei tohi loobumist nimetada nõusolekuks: kui õiguslik alus on nõusolek, on eelvalitud „sees" kehtetu; kui alus on leping või õigustatud huvi, on struktuur teine küsimus ja seda ei otsusta see atlas. Kolmandaks, koputus ilma neutraalse vaikeseadeta on poolik koputus: Anthropicu tähtaeg koputas, aga lüliti oli juba sees, nii et koputus küsis „kas jätkad", mitte „kas lubad" (fail 372). Koputuse hind on siin nähtav: neutraalne eelvalik maksaks teenusele treeningandmeid, seepärast osteti koputus, aga mitte neutraalsust.

## 4. Kavandatud kell ilma mõõtmiseta: 0,995

**Fakt (fail 372, Park jt 2023 algartikkel):** värskus on eksponentsiaalne kahanemine 0,995 mängutunni kohta viimasest meenutamisest; simulatsioon kestis kaks mängupäeva; meenutamisskoor normaliseeritakse min-max skaalale, toores kaal ei ole iseseisev arv. Allikas: https://arxiv.org/html/2304.03442

**Loogika-tuletus:** poolväärtusaeg umbes 138 mängutundi on katsest pikem, nii et ükski mälujälg ei jõudnud katses poolväärtuseni: kell on kavand (7b), mõõtmine (7a) puudub. See on sama kuju nagu EL logikell: kuus kuud on põrand, mille pikkust eesmärk annab, mitte mõõdetud vajadus; ja nagu Gemini 18 kuud: vaikeseade pikkus on valitud, mitte leitud. Kolm eri kella, üks ühine omadus: pikkus on otsus, mis riietub arvuks. Küsimus iga kella juurde ei ole ainult „kui pikk", vaid „kes pikkuse valis ja mille järgi" — mõõtmise, riski või kasu järgi. Generative Agentsi kell on ainus, kus vaikija on agent ise ja unustamine on pööratav; aga ka seal maksab vaikimise hinna see, kelle mälujälg vajub, ja koputust ei ole, sest meenutamine on agendi enda tegu.

## 5. Koputuse enda hind: odav saata, kallis anda õigel ajal

**Tõenäoline (teiseste kokkuvõtted, valikuline):** meeldetuletuste mõju ei ole automaatne: randomiseeritud katsed Medicaid'i uuendamise tekstidega näitasid ühes osariigis mõju puudumist (umbes 91% uuendas mõlemas rühmas) ja teises teksti võrdsust postkaardiga, samas kui lihtsustatud sõnumid tõstsid ühes piloodis uuendamise 15%-lt 25%-le. Allikas: https://halo.lockedinlabs.ai/guides/why-reminders-do-not-work

**Loogika-tuletus:** koputuse puudumine ei ole tehniline piirang. Teade maksab peaaegu mitte midagi; kallis on see, et koputus annab vaikijale peatava teo võimaluse enne kella täitumist ja muudab vaikimise tähenduse vaieldavaks. Seepärast on koputus olemas seal, kus vaikimise hind langeb koputajale, ja puudub seal, kus vaikimine toob koputajale kasu või säästab teda kohustusest. Agendikoodi küsimus saab siit terava kuju: kui kood aegub vaikimisega ja omanikku ei teavitata, maksab hinna omanik ja kasu saab süsteem, mis ei pea aegunud koodi haldama; kui teavitatakse nagu digi-ID puhul kolm kuud ette, maksab hinna riik. Algtekst otsustab, kumb muster valiti.

## 6. Kaardid ja portaal

`kaardid.json` v338: kolm uut kaarti (süntees 109 hinna maksja kaart sildiga Loogika-tuletus, vaikeseade opt-out/opt-in kaart, GDPR vaikimine ei ole nõusolek kaart), 650 kaarti, algallikaga 542/650. Portaal uuesti ehitatud. Vanad koopiad alles: `kaardid_old_2026-12-25-0541.json`, `portaal-prototuup_old_2026-12-25-0541.html`. Avaldamine on Marguse otsus, prototüüp ei ole üles pandud.

## 7. Järjekord edasi

1. Agendikoodi algtekst ja stenogramm (tähtaeg 04.01.2027 kell 16:00; kas kood aegub vaikimisega, kas omanikku teavitatakse nagu ID-kaardi puhul kolm kuud ette, kas sümboltoiming loeb; kas logi elab kauem kui volitus ja kes nimetab eesmärgi; hinna maksja küsimus failist 373).
2. TI-Hüppe suure uuringu tulemused (2026. aasta lõpus; kasutamise rida on olemas, mõju rida puudub).
3. Kontrollkäik 123 (Eesti Loto 2025 PDF avaandmete marsruudilt ja Lisa rida, ACE PDF lühilingilt, NIS2 ülevaate PDF, ühendkorpus 2025 nimetamine, Anthropicu 28.08.2025 teade ise ja viie aasta sõnastus algtekstist, Johnson ja Goldstein 2003 algartikkel, GDPR põhjendus 32 EUR-Lexist).
4. Far-out 108 (uus nurk leidude järgi: näiteks koputus, mis maksab koputajale, aga ikkagi ehitatakse; või mälu, mis koputab iseenda unustamise peale).

Vastuolu korral varasemate failidega kehtib see fail koputuse hinna ja hinna maksja jaotuse osas; kellade faktid on failidest 371–372 ja nende sildid jäävad kehtima.
