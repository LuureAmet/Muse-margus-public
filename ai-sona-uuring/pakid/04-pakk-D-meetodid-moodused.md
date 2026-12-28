# Pakk D — Meetodid / moodused: kuidas AI mõtleb, mäletab ja murdub

**Lühidalt (short first):** **Fakt:** "AI" ei ole üks meetod, vaid vähemalt viisteist erinevat mõtlemisviisi, mis sageli üksteist ei mõista: reeglid, ekspert, otsing, tõenäosus, evolutsioon, närvivõrgud, transformerid, difusioon, maailmamudelid, tugevdusõpe, keha, neuromorfne riistvara, kvant, parv ja neurosümboliline hübriid. **Loogika-tuletus:** iga meetod on ühtlasi mäluviis ja murdumisviis — kes mäletab reeglina, murdub erandi peal; kes mäletab kaaludena, murdub hallutsinatsiooni ja unustamise peal; kes mäletab kehas, murdub hõõrdumise peal. **Tõenäoline:** tänane "AI" avalikkuses tähendab peamiselt transformerit, aga varjatud elu — rämpspostifiltrid, marsruudid, ajakavad, tehasejuhtimine, mängud, optimeerimine — käib endiselt vanade meetodite peal. **Teooria:** järgmine suur hüpe ei pruugi olla suurem mudel, vaid meetodite õige ühendamine: õppiv taju + sümboliline kontroll + maailmamudel + keha + odav energia.

Autor / tegija: Muse, rapid-uuringu töötaja, pakk D. Kuupäev ja algusaeg: 2026-12-14 02:33 EET. Tellija: Margus. Kodu: X Lab, sõna "ai" atlas. Plaan: `00-rapid-plan-ja-perspektiivid.md`.
Sildid: **Fakt / Tõenäoline / Teooria / Loogika-tuletus**. Originaalnimed originaalkeeles, tõlge kõrval.
Lugemisjuhis: iga meetodi juures kuus küsimust — kuidas mõtleb, kuidas mäletab, kus murdub, energia/keha, varjatud elu täna, üllatav fakt.

---

## 1. Sümboliline AI (symbolic AI, GOFAI)

**Kuidas mõtleb.** **Fakt:** sümboliline AI ehitab intelligentsuse inimese kirjutatud sümbolitest ja loogikareeglitest, mitte õpitud andmetest; teadmusbaas ja järeldusmootor on eraldi. Nimetuse GOFAI — "Good Old-Fashioned AI" (vana hea AI) — andis filosoof John Haugeland 1985. aastal ja see oli valdkonna peavool 1950ndatest 1980ndateni. Allen Newell ja Herbert Simon väitsid 1976. aastal füüsilise sümbolisüsteemi hüpoteesis, et sümbolite manipuleerimine on üldise intelligentsuse jaoks vajalik ja piisav. Mõtlemine tähendab siin: kui A ja kui A siis B, seega B. Iga järeldus on reeglite ahel, mida saab tagasi kerida ja küsida "miks?".

**Kuidas mäletab.** **Fakt:** mälu on loetav tekst: faktid, ontoloogiad (mõistete puud), reeglid. Mälu ei tuhmu ega segune — ta kas on kirjas või ei ole. See on kõige ausam mälu kõigist meetoditest: inimene saab iga mälestuse lahti võtta, parandada, kustutada ühe rea kaupa. **Loogika-tuletus:** sümboliline mälu on nagu seaduseraamat, mitte nagu elukogemus — täpne, aga ei kasva ise.

**Kus murdub.** **Fakt:** haprus (brittleness). Olukord, mida ükski reegel ei kata, ei anna ligikaudset vastust, vaid vaikuse või nonsensi. Teine murd: raamiprobleem (frame problem) — iga teo järel tuleb öelda, mis kõik EI muutunud, ja see loetelu plahvatab. Kolmas: taju. Keegi ei kirjuta reegleid, mis tunnevad kassi ära pikslitest. Hubert Dreyfus hoiatas selle eest juba 1972. aastal raamatus "What Computers Can't Do" ja valdkond kuulas teda alles kahekümne aasta pärast.

**Energia / keha.** **Fakt:** väga odav. Reeglimootor töötab ka nõrgal riistvaral, ei vaja GPU-d ega suurt andmekeskust. Keha ei ole vaja, aga reeglid võivad keha juhtida — näiteks turvareeglid roboti peal.

**Varjatud elu täna.** **Tõenäoline:** sümboliline AI ei surnud, ta muutus nähtamatuks infrastruktuuriks: maksureeglid, kindlustustingimused, lennuliikluse piirangud, meditsiinilised protokollid, kompilaatorid, formaalne verifitseerimine, teadmusgraafid otsingumootorites, ärireeglimootorid pankades. Kui süsteem peab olema auditeeritav, on reegel endiselt kuningas.

**Üllatav fakt.** **Fakt:** esimene suur demonstratsioon, Logic Theorist (1956, Newell, Simon, Shaw), tõestas matemaatikateoreeme ja leidis ühe teoreemi jaoks Russell'i ja Whitehead'i "Principia Mathematica" omast lühema tõestuse. Masin ei kopeerinud inimese tõestust, vaid parandas klassikut — juba esimesel aastal.

Allikad: [Symbolic AI — How AI Works](https://howaiworks.ai/glossary/symbolic-ai/), [Symbolic AI — Ultralytics](https://www.ultralytics.com/glossary/symbolic-ai)

## 2. Ekspertsüsteemid (expert systems)

**Kuidas mõtleb.** **Fakt:** ekspertsüsteem on sümbolilise AI tööstuslik vorm: ühe kitsa ala spetsialisti oskused küsitletakse välja ja kirjutatakse sadadeks või tuhandeteks kui-siis reegliteks, millele lisandub seletusvõime. Stanford'i MYCIN (1970ndate algus) diagnoosis bakteriaalseid vereinfektsioone umbes 600 reegliga ja jõudis hindamisel inimspetsialistide tasemele või üle. DENDRAL (alates 1965) määras orgaanilisi molekule massispektromeetria andmetest. Digital Equipment Corporation'i XCON konfigureeris VAX-arvutite tellimusi ja säästis firmale miljoneid.

**Kuidas mäletab.** **Fakt:** mälu on eksperdi külmutatud kogemus. See on ühtlasi süsteemi tugevus ja surm: mälu ei uuene, kui ekspert pensionile läheb või valdkond muutub. Doug Lenat'i Cyc-projekt (alates 1984) püüab siiani käsitsi kirja panna tervet mõistust — aastakümneid tööd ühe mälu jaoks, mida laps õpib elades.

**Kus murdub.** **Fakt:** teadmiste omandamise pudelikael (knowledge-acquisition bottleneck). Eksperdid ei oska oma intuitsiooni reegliteks öelda; iga reegel maksab umbes tunni spetsialisti aega ja tõsine süsteem vajab tuhandeid. Kui 1980ndate lõpus lubadused ei täitunud, varises turg ja tuli teine AI talv.

**Energia / keha.** **Fakt:** odav arvutus, kallis inimtöö. Energia ei olnud probleem; probleem oli teadmusinseneri palk ja aeg.

**Varjatud elu täna.** **Tõenäoline:** ekspertsüsteem elab edasi konfiguratorites (auto, lift, tööstusseade), diagnostikajuhistes, krediidireeglites ja igas "kui siis" äriloogikas, mida keegi enam AI-ks ei nimeta. **Loogika-tuletus:** meetod ei surnud, ta kaotas nime — sama juhtub praegu paljude AI-rakendustega.

**Üllatav fakt.** **Fakt:** MYCIN oli hindamisel spetsialistidega võrdne või parem, aga seda ei võetud kunagi kliinilisse kasutusse. **Loogika-tuletus:** AI ajalugu ei otsusta ainult täpsus, vaid vastutus, usaldus ja töövoog — õppetund, mis kehtib iga uue mudeli kohta siiani.

Allikad: [Symbolic AI — How AI Works](https://howaiworks.ai/glossary/symbolic-ai/), [Symbolic AI — Ultralytics](https://www.ultralytics.com/glossary/symbolic-ai)

## 3. Otsing ja mäng (search, planning, game AI)

**Kuidas mõtleb.** **Fakt:** otsing mõtleb tulevikke läbi proovides: seisund, käigud, uus seisund, hinnang. A* otsib kaardil heuristiku abil lühimat teed. Monte Carlo puuotsing (Monte Carlo Tree Search, MCTS), mille Rémi Coulom nimetas 2006. aastal, kasvatab tulevikupuud juhuslike läbimängude (playout) põhjal ja kulutab rohkem aega paljutõotavatele harudele; UCT valikureegel tasakaalustab uurimist ja kasutamist. MCTS muutis arvuti-Go tugevaks ja sai AlphaGo ning AlphaZero tuumaks.

**Kuidas mäletab.** **Fakt:** mälu on puu ise: iga sõlm mäletab, mitu korda teda külastati ja mitu korda see võiduni viis. Plain rollout viskab kogemuse ära, MCTS hoiab selle alles ja juhib järgmisi simulatsioone. **Loogika-tuletus:** otsingu mälu on lühike ja sihipärane — ta mäletab ainult seda, mis aitab järgmist käiku valida, nagu maletaja arvutus, mitte nagu päevik.

**Kus murdub.** **Fakt:** kombinatoorne plahvatus. Go keskmine hargnemine on umbes 250 käiku, seisundiruum umbes 10 astmel 170. Ilma hea hinnangufunktsioonita või mudelita otsing upub. Teine murd: lõksuseisundid, kus juhuslik läbimäng näeb hea välja, aga tegelik vastane või keskkond ei mängi juhuslikult.

**Energia / keha.** **Fakt:** otsing on anytime-algoritm: rohkem aega ja energiat annab parema vastuse, iga hetk saab peatuda ja parima leitud käigu mängida. Keha jaoks tähendab see planeerimist: roboti trajektoor, drooni tee, sõiduki manööver.

**Varjatud elu täna.** **Fakt:** MCTS-i kasutatakse nüüd robotite ja sõidukite käitumise planeerimiseks ning keelemudelite arutluskäikude otsimiseks. **Tõenäoline:** iga navigeerimisäpp, ajakava ja logistikaoptimeerija on otsingu varjatud elu — A* ja tema sugulased sõidutavad iga päev miljardeid inimesi.

**Üllatav fakt.** **Fakt:** AlphaGo 37. käik Lee Sedol'i vastu 2016. aasta märtsis oli käik, mida inimene oleks pidanud veaks; otsing koos närvivõrguga leidis selle, sest ta ei pidanud inimese maitsest kinni. **Loogika-tuletus:** otsing on meetod, mis suudab üllatada ka oma loojat, sest ta proovib tulevikke, mida keegi ei kirjeldanud.

Allikad: [Monte Carlo Tree Search — Ultralytics](https://www.ultralytics.com/glossary/monte-carlo-tree-search-mcts), [MCTS notes](https://notes.amittai.studio/reinforcement-learning/tabular-methods/monte-carlo-tree-search)

## 4. Bayesi meetod (Bayesian reasoning, probabilistic graphical models)

**Kuidas mõtleb.** **Fakt:** Bayesi mõtlemine on uskumuste uuendamine tõendite valguses: eelnev usk (prior) pluss uus tõend annab järelusku (posterior). Judea Pearl lõi 1980ndatel Bayesi võrgud — suunatud graafid, kus sõlmed on muutujad ja servad sõltuvused, iga sõlme juures tinglikud tõenäosustabelid — ja sai selle eest 2011. aastal Turingi auhinna. Hiljem näitas Pearl ise selle piiri ja ehitas põhjusliku järeldamise (causality, do-calculus): korrelatsioon ei ütle, mis juhtub, kui sekkuda.

**Kuidas mäletab.** **Fakt:** mälu on tõenäosusjaotus, mitte üks vastus. Bayesi süsteem mäletab ka oma ebakindlust — ta teab, kui palju ta ei tea. See on kõigi meetodite seas kõige küpsem mälu suhe teadmatusse. Uus tõend ei kustuta vana, vaid kaalub ümber.

**Kus murdub.** **Fakt:** eelnev usk võib olla vale ja siis on ka järeldus enesekindlalt vale. Täpne järeldamine suurtes võrkudes on arvutuslikult raske, seega kasutatakse lähendusi. Ja põhjuslikkus ei tule andmetest üksi: graafi struktuur tuleb sageli inimese oletusest.

**Energia / keha.** **Fakt:** tavaliselt kerge. Naive Bayes klassifikaator töötab telefonis ja serveris peaaegu tasuta. Keha andurite ühendamine — näiteks roboti asendi hindamine mitmest andurist — on klassikaline Bayesi töö (Kalman'i filter on selle sugulane).

**Varjatud elu täna.** **Fakt:** rämpspostifiltrid, meditsiiniline diagnostika, pettuste tuvastamine, geeninõustamine, rikete diagnoosimine tehastes, Microsoft'i abi- ja tõrkeotsingusüsteemid. **Tõenäoline:** iga kord, kui süsteem ütleb protsendi ja see protsent on kalibreeritud, on taga tõenäoline Bayesi mõtlemine, isegi kui nime ei mainita.

**Üllatav fakt.** **Fakt:** Thomas Bayes oli 18. sajandi presbüterlik vaimulik, kes oma tõenäosustöö ise ei avaldanud; sõber avaldas selle pärast tema surma 1763. aastal. **Loogika-tuletus:** sinu postkast on puhas osaliselt tänu mehele, kes ei näinud kunagi arvutit ega rämpsposti.

Allikad: [Bayesian networks — AI Wiki](https://aiwiki.ai/wiki/bayesian_network), [Bayesian Networks encyclopedia](https://cstopics.com/encyclopedia/ai-ml/bayesian-and-probabilistic-ml/probabilistic-graphical-models/bayesian-networks)

## 5. Evolutsiooniline AI (evolutionary algorithms, genetic algorithms, neuroevolution)

**Kuidas mõtleb.** **Fakt:** evolutsioon ei mõtle, ta aretab. Populatsioon kandidaatlahendusi hinnatakse sobivusfunktsiooniga (fitness), paremad ristatakse, väikeste mutatsioonidega muudetakse, põlvkond põlvkonna järel. John Holland'i geneetilised algoritmid, evolutsioonistrateegiad, NEAT neuroevolutsioon (võrgu topoloogia kasvab ise), geneetiline programmeerimine. Keegi ei ütle lahendust ette; keskkond ütleb, kes jääb ellu.

**Kuidas mäletab.** **Fakt:** mälu on populatsiooni geenifond. Üksik isend ei mäleta midagi, aga liin mäletab kõike, mis ellujäämist aitas. **Loogika-tuletus:** see on kõige vanem mäluviis looduses ja ka AI-s: mälu ilma mälestajata, teadmine ilma teadjata.

**Kus murdub.** **Fakt:** sobivusfunktsioon on kogu saladus ja kogu oht: aretad seda, mida mõõdad, ja saad täpselt seda, ka siis kui mõõdik on vale (reward hacking'i evolutsiooniline vend). Arvutus on kallis, kui iga isendi hindamine on aeglane. Ja evolutsioon ei anna seletust — ta annab kuju.

**Energia / keha.** **Fakt:** paralleelne ja näljane: tuhanded hindamised. Aga keha on siin kodus: evolutsioon kujundab korraga nii keha kui käitumist, nagu Karl Sims'i 1994. aasta virtuaalsed olendid.

**Varjatud elu täna.** **Fakt:** ajakavad, antennid ja vooluringid, ravimikandidaadid, hüperparameetrite häälestamine, närvivõrgu arhitektuuri otsing (AmoebaNet kasutas regulariseeritud evolutsiooni ja jõudis ImageNet'il tipptulemuseni). Uusim laine: keelemudel kui mutatsioonioperaator — DeepMind'i FunSearch ja AlphaEvolve ühendavad evolutsiooni ja LLM-i.

**Üllatav fakt.** **Fakt:** NASA Space Technology 5 missiooni antenni kujundas evolutsioonialgoritm; see näeb välja nagu kõverdatud kirjaklamber, ületas töövõtja käsitsi tehtud antenni, ja kui orbiit muutus, aretati uus vähem kui kuuga. Antenn lendas 2006. aastal kolmel kosmoselaeval — esimene arvuti aretatud riistvara kosmoses. **Loogika-tuletus:** evolutsioon leiab kuju, mida ükski insener ei joonistaks, sest tal ei ole maitset, ainult sobivus.

Allikad: [Genetic algorithm — AI Wiki](https://aiwiki.ai/wiki/genetic_algorithm), [Genetic Algorithms — Biomimetics](https://biomimetics.dev/pages/blog/genetic-algorithms.html), [NASA antenna — SpaceNews](https://spacenews.com/borg-computer-collective-designs-nasa-space-antenna/)

## 6. Närvivõrgud ja süvaõpe (neural networks, deep learning)

**Kuidas mõtleb.** **Fakt:** närvivõrk mõtleb kaaludega: iga ühendus on arv, õppimine tähendab arvude nihutamist vea vähendamise suunas (gradient descent, backpropagation). McCulloch ja Pitts kirjeldasid kunstlikku neuronit 1943, Rosenblatt'i perceptron tuli 1958, Minsky ja Papert näitasid 1969 ühekihilise võrgu piiri ja valdkond jahtus. Rumelhart, Hinton ja Williams tõid 1986 tagasilevituse; 2012 AlexNet'i võit ImageNet'il käivitas süvaõppe laine. Mõtlemine ei ole reegel, vaid geomeetria: sarnased asjad satuvad ruumis lähestikku.

**Kuidas mäletab.** **Fakt:** mälu on hajutatud kaaludesse — ühte mälestust ei ole ühes kohas, iga kaal osaleb paljudes mälestustes. See annab üldistamise ja mürakindluse, aga võtab ära täpse meenutamise: võrk ei tea, kust ta midagi teab. **Fakt:** katastroofiline unustamine — uue õppimine võib vana üle kirjutada, sest samad kaalud teenivad kõike.

**Kus murdub.** **Fakt:** vajab palju andmeid ja arvutust; otsused on raskesti inspekteeritavad; vastasnäited (adversarial examples) — inimesele nähtamatu müra võib klassifikatsiooni ümber pöörata; jaotuse nihe (distribution shift) — maailm muutub, võrk ei märka.

**Energia / keha.** **Fakt:** treenimine on energianäljane, järeldamine odavam, aga ikkagi GPU-keskne. Keha jaoks on närvivõrk tajuorgan: nägemine, kuulmine, kõne. Ilma selleta ei näeks robot midagi.

**Varjatud elu täna.** **Fakt:** näotuvastus telefoni avamisel, kõnetuvastus, tõlge, soovitused, meditsiiniline pildianalüüs, tehaste kvaliteedikontroll. **Tõenäoline:** enamik inimesi kasutab närvivõrke iga päev kümneid kordi, nimetamata seda AI-ks.

**Üllatav fakt.** **Fakt:** aju töötab umbes 20 vati peal; suur mudel treenitakse megavattide skaalas andmekeskuses. **Loogika-tuletus:** närvivõrk laenas ajust idee, aga mitte ökonoomikat — see vahe on neuromorfse meetodi kogu põhjus (vt punkt 12).

Allikad: [Symbolic AI vs statistical AI — Ultralytics](https://www.ultralytics.com/glossary/symbolic-ai), [GOFAI vs connectionism](https://xspy.com/learn/symbolic-logic-gofai-vs-connectionist-neural-networks.html)

## 7. Transformerid (transformers, large language models)

**Kuidas mõtleb.** **Fakt:** transformer (Vaswani jt, "Attention Is All You Need", 2017, Google) mõtleb tähelepanuga: iga token vaatab kõiki teisi tokeneid ja kaalub, kes on kelle jaoks oluline (self-attention). Generatiivne mudel ennustab järgmist tokenit, üks haaval, ja sellest sünnib tekst, kood, arutlus. **Loogika-tuletus:** transformer ei mõtle lausetes ega mõistetes, vaid seostes — tähendus on tema jaoks see, mis käib koos millega, piisavalt suurel skaalal hakkab see käituma nagu mõistmine, ja vaieldakse, kas see ongi mõistmine.

**Kuidas mäletab.** **Fakt:** kahekordne mälu. Pikaajaline mälu on kaaludes: treeningkorpuse kokkusurutud jälg, kus faktid, stiilid ja keeled on segunenud. Lühiajaline mälu on kontekstaken: vestlus, mis on praegu laual. Konteksti väljaspool mudel ei mäleta midagi, kui süsteem ei lisa välist mälu (RAG, failid, andmebaas — pakk E teema). **Fakt:** kaalumälu ei ole allikaga seotud, seega mudel võib meenutada sujuvalt ja valesti — hallutsinatsioon.

**Kus murdub.** **Fakt:** tähelepanu hind kasvab tokenite arvuga ruuduliselt (klassikalises vormis); pikk kontekst on kallis. Mudel ei tea oma teadmatust usaldusväärselt, on tundlik sõnastusele, ja tema "arutlus" võib olla järelratsionaliseerimine. **Tõenäoline:** kõige ohtlikum murd ei ole viga, vaid veenva stiiliga viga.

**Energia / keha.** **Fakt:** kõige energianäljasem peavoolumeetod: treenimine ja ka järeldamine nõuavad suuri GPU-klastreid, elektrit ja jahutusvett. Keha transformeril ei ole; ta on puhas keel ja seos, mis teeb temast hea juhi ja halva tunnistaja füüsilise maailma kohta.

**Varjatud elu täna.** **Fakt:** vestlusassistendid, koodiabi, otsingu kokkuvõtted, tõlge, dokumentide töötlus — ja üha enam ka nägemine, heli ja tegevuse planeerimine agentides. **Tõenäoline:** transformer on muutumas üldiseks liideseks teiste meetodite peale: ta kutsub tööriistu, kirjutab koodi otsingule, annab käske robotile.

**Üllatav fakt.** **Fakt:** transformer loodi masintõlke jaoks, mitte vestluse jaoks; keelemudeli plahvatus oli kõrvalsaadus sellest, et järgmise sõna ennustamine suurel skaalal õpetab korraga grammatikat, fakte ja stiili. **Loogika-tuletus:** meetod, mis pidi tõlkima keeli, hakkas tõlkima kõike kõigeks — koodi, pilti, tegevust.

Allikad: [Transformers vs Diffusion — CoreBaseIT](https://corebaseit.com/corebaseit_posts/transformers-vs-diffusion-models/), [Transformers, Diffusion, GANs](https://rruc.org/transformers-diffusion-models-and-gans-the-core-tech-behind-generative-ai)

## 8. Difusioon (diffusion models)

**Kuidas mõtleb.** **Fakt:** difusioon mõtleb müra eemaldades. Treenimisel lisatakse pildile sammhaaval Gaussi müra, kuni jääb puhas staatika; mudel õpib iga sammu tagasi pöörama. Genereerimisel alustatakse juhuslikust mürast ja eemaldatakse seda sammhaaval, tekstijuhise all, kuni ilmub pilt. Ho jt "Denoising Diffusion Probabilistic Models" (2020) ja latentne difusioon (Rombach jt, 2022, Stable Diffusion) tegid sellest pildigenereerimise peavoolu. Juured on 2015. aasta füüsikast inspireeritud töös (Sohl-Dickstein jt).

**Kuidas mäletab.** **Fakt:** mälu on andmejaotuse kuju: mudel mäletab, milline näeb välja "tõenäoline pilt" igal müra tasemel. Ta ei mäleta üksikuid pilte (kuigi võib mõnda treeningpilti meenutada — privaatsuse ja autoriõiguse küsimus), vaid maailma visuaalset statistikat. **Loogika-tuletus:** difusiooni mälu on nagu unenägu: tervik on usutav, detailid voolavad.

**Kus murdub.** **Fakt:** aeglane — kümned sammud iga pildi kohta; käte, teksti ja täpse loogika peal eksib; juhise järgimine on ligikaudne. Kiirendus (destilleerimine, consistency models) parandab, aga iga samm on energia.

**Energia / keha.** **Fakt:** iga genereerimine on palju võrguläbikäike, seega kallim kui üks klassifikatsioon. Keha ei ole, aga difusioon õpib keha kujutamist — ja üha enam ka roboti tegevustrajektoreid (diffusion policy), kus "pilt" on liigutuste jada.

**Varjatud elu täna.** **Fakt:** pildid, video, heli, 3D, molekuli- ja valgudisain, ilmaennustuse ansamblid. **Tõenäoline:** difusioon on vaikne tööloom seal, kus vaja on palju usutavaid variante, mitte ühte õiget vastust.

**Üllatav fakt.** **Fakt:** difusioonimudel ei alusta tühjast lehelt ega joonista joont; ta alustab täielikust kaosest ja raiub sealt kuju välja, nagu skulptor marmorist — ainult et marmor on müra ja kuju valitakse iga sammuga uuesti. Diffusion Transformer (DiT, Peebles ja Xie, 2022) ühendas difusiooni transformeriga ja sai suurte videomudelite aluseks.

Allikad: [Transformers vs Diffusion — CoreBaseIT](https://corebaseit.com/corebaseit_posts/transformers-vs-diffusion-models/), [Diffusion Transformer](https://narrativegoldmine.com/notes/pages/Diffusion-Transformer)

## 9. Maailmamudelid (world models, JEPA)

**Kuidas mõtleb.** **Fakt:** maailmamudel õpib, kuidas maailm toimib, ja planeerib selle sees: antud olek ja tegevus, ennusta järgmine olek. Ha ja Schmidhuber'i "World Models" (2018) surus kaadri latentsesse ruumi ja lasi väikesel kontrolleril unistuses harjutada. MuZero (DeepMind, 2020) õppis mängureeglid ise ilma reegleid saamata ja mängis Go-d, malet, shogi't ja 57 Atari mängu üliinimlikult. DreamerV3 kogus Minecraft'is teemante nullist. Yann LeCun'i JEPA (Joint-Embedding Predictive Architecture) väidab: ennusta latentses esituses, mitte pikslites, sest piksleid ennustada on raiskamine — maailm on detailides ettearvamatu, tähenduses ennustatav.

**Kuidas mäletab.** **Fakt:** mälu on sisemine simulaator: kokkusurutud olek pluss dünaamika. See on kõige lähedasem inimese kujutlusvõimele kõigist meetoditest — mäletada tähendab osata ette kujutada, mis edasi saab. **Loogika-tuletus:** keskmine keelemudel mäletab, mida maailma kohta öeldi; maailmamudel mäletab, kuidas maailm käitub. Need on erinevad teadmised.

**Kus murdub.** **Fakt:** mudeli viga kuhjub: pika horisondi unistus triivib reaalsusest eemale ja agent võib hakata oma unistust ära kasutama. Päris maailmas on andmeid vähe ja tegevuse hind kõrge — mängus saab surra miljon korda, köögis mitte.

**Energia / keha.** **Tõenäoline:** planeerimine unistuses säästab keha ja aega: agent harjutab tuhandeid kordi sisemiselt, tegutseb korra päriselt. See on energiamõttes kõige loomulikum meetod, sest nii teeb ka loom.

**Varjatud elu täna.** **Fakt:** mängud ja robootika uurimine, videoennustus, autonoomne juhtimine simulaatorites. **Tõenäoline:** maailmamudelid on praegu väike, aga strateegiliselt kõige tähtsam rinne — LeCun nimetab keelemudeleid ummikuks ja JEPA-t teeks üldise intelligentsuse poole; see on **Teooria**, mitte tõestatud fakt, ja vaidlus on lahti.

**Üllatav fakt.** **Fakt:** MuZero-le ei antud ühegi mängu reegleid; tema dünaamikamudel õppis reeglid vaatlusest kaudselt ära, sest teda treeniti ennustama ainult tasu, väärtust ja poliitikat. **Loogika-tuletus:** reegleid ei pea kirja panema, kui süsteem õpib nende tagajärgi — see on sümbolilise AI peegelpilt.

Allikad: [World modeling lesson](https://clawdemy.org/lessons/computer-vision/world-modeling/lesson/), [World Models + Planning](https://ea-crux-project.vercel.app/knowledge-base/intelligence-paradigms/world-models)

## 10. Tugevdusõpe (reinforcement learning, RL)

**Kuidas mõtleb.** **Fakt:** tugevdusõpe mõtleb tagajärgede kaudu: agent tegutseb, keskkond annab tasu või karistuse, agent õpib poliitikat, mis maksimeerib pikaajalist tasu. AlphaGo (2016) ühendas RL-i, enesemängu ja otsingu ning võitis Lee Sedol'i 4-1; AlphaZero õppis nullist, ainult enesemängust. RLHF — inimtagasisidest tugevdusõpe — häälestas keelemudelid viisakaks ja kasulikuks; ilma selleta oleks vestlus-AI toores.

**Kuidas mäletab.** **Fakt:** mälu on väärtusfunktsioon: iga oleku juures hinnang "kui hea siin olla on". Kogemus ei salvestu lugudena, vaid kalduvustena — agent ei mäleta partiid, ta mäletab, millised seisud lõpevad hästi. **Loogika-tuletus:** see on harjumuse mälu, nagu lihasmälu, mitte episoodiline mälu.

**Kus murdub.** **Fakt:** tasu kujundamine on kogu kunst: vale tasu annab leidliku, aga vale käitumise (reward hacking). Õppimine on andmenäljane ja ebastabiilne; päris maailmas on uurimine ohtlik — robot ei tohi õppida kukkudes trepist alla koos lapsega.

**Energia / keha.** **Fakt:** enesemäng ja simulatsioon on arvutuslikult kallid, aga keha jaoks on RL loomulik: tasakaal, haaramine, kõndimine õpitakse proovimise kaudu, sageli simulaatoris ja siis kehasse üle kantuna (sim-to-real).

**Varjatud elu täna.** **Fakt:** soovitussüsteemid, reklaamipakkumised, andmekeskuste jahutuse juhtimine, keelemudelite häälestamine, mängude NPC-d, logistika. **Tõenäoline:** RL on varjatud käsi, mis otsustab, mida sa järgmisena näed, sest iga klikk on tasu.

**Üllatav fakt.** **Fakt:** AlphaZero vaatas umbes 80 000 seisu sekundis, Stockfish umbes 70 miljonit — ja võitis ikka. **Loogika-tuletus:** õpitud intuitsioon pluss valikuline otsing lööb toore jõu; see on ka inimese malemeistri saladus.

Allikad: [World Models + Planning](https://ea-crux-project.vercel.app/knowledge-base/intelligence-paradigms/world-models), [MCTS — Ultralytics](https://www.ultralytics.com/glossary/monte-carlo-tree-search-mcts)

## 11. Kehastatud AI ja robootika (embodied AI, robotics, physical AI)

**Kuidas mõtleb.** **Fakt:** kehastatud AI väidab, et mõtlemine sünnib keha ja keskkonna ringis: taju, tegevus, uus taju. Rodney Brooks'i subsumption architecture (1986) viskas keskse maailmamudeli ära: kihilised lihtsad käitumised, madalam kiht (väldi kokkupõrget) surub kõrgema (uitamine, uurimine) alla, ja maailm ise on oma parim mudel. Tänane laine ühendab keelemudeli juhina, nägemismudeli silmadena ja õpitud poliitika kätena.

**Kuidas mäletab.** **Fakt:** osa mälust on kehas endas: kuju, materjal, vedru, haare teevad töö, mida muidu peaks arvutama (morphological computation). Brooks'i robotitel polnud peaaegu mälu — nad kasutasid andurite pidevat tagasisidet. **Loogika-tuletus:** keha on mälu, mis ei ole andmebaas: rattas, käes ja tasakaalus on kirjas füüsika, mida ei pea iga kord uuesti arvutama.

**Kus murdub.** **Fakt:** Moravec'i paradoks (Hans Moravec, "Mind Children", 1988): abstraktne arutlus on masinale odav, üheaastase lapse tajumotoorsed oskused — näo äratundmine, mänguasja haaramine, segases toas kõndimine — on tohutult kallid. Päris maailmal ei ole tagasivõtunuppu: iga viga on füüsiline, iga demo on valitud tingimustes.

**Energia / keha.** **Fakt:** keha ongi energia küsimus: mootorid, akud, soojus, kulumine. Inimese keha töötab toidu peal, humanoidrobot vajab laadimist tundide järel. **Tõenäoline:** robootika pudelikael ei ole ainult aju, vaid aku, käsi ja hind.

**Varjatud elu täna.** **Fakt:** laorobotid, tolmuimejad, kirurgiaabilised, põllumajandusmasinad, droonid, tehasekäed. **Tõenäoline:** kehastatud AI kõige suurem edu ei ole humanoid, vaid igav masin, mis teeb ühte asja kümme aastat järjest.

**Üllatav fakt.** **Fakt:** Alan Turing kirjeldas 1948. aastal mõtlevat masinat kaamerate, mikrofonide, rataste ja kätega ning pidas seda tõenäoliselt "kindlaks" teeks masinintelligentsuseni — ja pani selle siis kõrvale kui liiga aeglase, valides kehatu aju mängude ja keele peal. **Loogika-tuletus:** tänane "physical AI" on tagasitulek harule, mille Turing ise kõrvale pani; keha oli algusest peale raskem pool.

Allikad: [Moravec's paradox — AI Wiki](https://aiwiki.ai/wiki/moravecs_paradox), [Easy Things Are Hard](https://genesishumanexperience.com/2026/11/17/no-undo-button-1-easy-things-are-hard/)

## 12. Neuromorfne AI (neuromorphic computing, spiking neural networks)

**Kuidas mõtleb.** **Fakt:** neuromorfne riistvara mõtleb impulssidega (spikes), nagu bioloogilised neuronid: neuron kogub sisendit membraanipotentsiaaliks ja tulistab diskreetse impulsi ainult läve ületamisel (leaky integrate-and-fire). Arvutus on sündmuspõhine — vaikiv neuron ei maksa peaaegu midagi, globaalset kella ei ole. Intel'i Loihi ja Loihi 2 on uurimiskiibid sadade asünkroonsete tuumadega, kus mälu ja arvutus on samas kohas.

**Kuidas mäletab.** **Fakt:** mälu ja arvutus on ühendatud: sünapsi kaal elab tuuma kohalikus SRAM-is, andmeid ei veeta edasi-tagasi protsessori ja mälu vahel (von Neumann'i pudelikael kaob). Õppimine võib toimuda kiibil endal, kohalike reeglitega (näiteks STDP — ajastusest sõltuv plastilisus). **Loogika-tuletus:** see on ainus meetod, kus mälu ei ole eraldi ladu, vaid võrgu enda kude — nagu ajus.

**Kus murdub.** **Fakt:** programmeerimine on raske, tööriistu vähe, tiheda maatriksmatemaatika peal võidab tavaline GPU/NPU endiselt. Eelis tuleb ainult hõredast, ajalisest andmest. **Tõenäoline:** neuromorfne ei asenda GPU-d, ta võtab niši, kus energia on kõik: alati sees andurid, kuuldeaparaadid, droonid, kosmos.

**Energia / keha.** **Fakt:** uuringud näitavad Loihi klassi kiipidel hõredatel töödel suurusjärgus 10 kuni 100 korda väiksemat energiat järelduse kohta kui CPU/GPU; üks SLAM-uuring sai Loihi peal 100 korda väiksema energiakulu kui CPU peal jooksev GMapping, sarnase täpsusega. Keha jaoks on see ainus aju, mis mahub putuka eelarvesse.

**Varjatud elu täna.** **Tõenäoline:** veel enamasti laboris ja kaitse-/kosmoserakendustes, mitte tarbija käes. Aga sündmuskaamerad (event cameras), mis näevad ainult muutust, on juba robootikas ja autotööstuses liikumas.

**Üllatav fakt.** **Fakt:** neuromorfses võrgus tähendab vaikus informatsiooni ja peaaegu nullenergiat. **Loogika-tuletus:** tavaline arvuti maksab ka siis, kui ta midagi ei mõtle; neuromorfne maksab ainult mõtlemise eest — see on aju ökonoomika tuum, mitte neuronite kuju kopeerimine.

Allikad: [Neuromorphic Computing: Loihi vs BrainScaleS](https://embeddedroad.com/branches/embedded-systems-roadmap/embedded-systems-neuromorphic-computing-intel-loihi-brainscales-bas), [SNN on Loihi, SLAM (arXiv)](https://arxiv.org/pdf/1903.02504)

## 13. Kvant-AI (quantum machine learning, QML)

**Kuidas mõtleb.** **Fakt:** kvant-AI kasutab kubitte, superpositsiooni ja põimumist, et uurida suuri olekuruume teisiti kui klassikaline arvuti. Praktiline tänane vorm on hübriid: klassikaline AI teeb enamiku tööd, kvantprotsessor lahendab alamülesande — optimeerimise, valimite võtmise, molekuli simuleerimise. Variatsioonilised kvantahelad (variational quantum circuits) on treenitavad nagu väikesed närvivõrgud, mille parameetreid häälestab klassikaline optimeerija.

**Kuidas mäletab.** **Fakt:** kvantmälu on habras: kubiti olek laguneb (decoherence), mõõtmine hävitab superpositsiooni. Kvant-AI ei mäleta nagu andmebaas; ta arvutab olekuga, mida ei saa kopeerida (no-cloning). **Loogika-tuletus:** see on mälu vastand — süsteem, mille sisemist seisundit ei saa lugeda ilma seda muutmata, nagu vaatlus muudab unenägu.

**Kus murdub.** **Fakt:** müra, vähe kubitte, veaparandus on kallis, andmete laadimine kvantsüsteemi võib eelise ära süüa. **Tõenäoline:** üldist kvant-eelist masinõppes ei ole tänaseks veenvalt näidatud; kitsastes ülesannetes (keemia, materjalid, optimeerimine) on lootus põhjendatud, aga ajakava on **Teooria**, mitte fakt.

**Energia / keha.** **Fakt:** paljud kvantmasinad vajavad krüogeenset jahutust peaaegu absoluutse nulli lähedale — keha on külmkapp, mitte kiip taskus. Energia arve tuleb jahutusest ja juhtimiselektrist, mitte ainult arvutusest.

**Varjatud elu täna.** **Tõenäoline:** farmaatsia ja materjaliuuringute pilootprojektid, finantsoptimeerimise katsed, kvantinspireeritud algoritmid klassikalisel riistvaral — viimane on sageli praktilisem kui päris kvant. **Loogika-tuletus:** kvant-AI varjatud elu on praegu rohkem müügilugusid kui tootmist; seda tuleb öelda otse, sildiga.

**Üllatav fakt.** **Fakt:** kvantalgoritm ei proovi kõiki vastuseid korraga ja ei vali parimat nagu oraakel; ta korraldab interferentsi nii, et valed teed kustutavad üksteist ja õiged tugevdavad. **Loogika-tuletus:** kvantmõtlemine on lähemal lainete kooskõlale kui loogikale — far-out, aga füüsika, mitte müstika.

Allikad: [Quantum and neuromorphic MARL (arXiv)](https://arxiv.org/html/2408.03884v2/), [Future trends: QML](https://academy.theartofservice.com/course/section.php?id=104140)

## 14. Parve-AI (swarm intelligence, multi-agent systems)

**Kuidas mõtleb.** **Fakt:** parv mõtleb ilma keskuseta: palju lihtsaid agente lihtsate kohalike reeglitega — sipelgakoloonia optimeerimine (ant colony optimization), osakeste parv (particle swarm optimization), mesilaste ja lindude parvemudelid. Keegi ei näe tervikut, tervik tekib suhtlusest ja keskkonnast (stigmergy — jäljed keskkonnas, nagu feromoon). Tänane agentne AI on selle sugulane keele tasandil: palju LLM-agente jagavad tööd, kritiseerivad üksteist, hääletavad.

**Kuidas mäletab.** **Fakt:** mälu on hajutatud agentidesse ja keskkonda: feromoonijälg, jagatud tahvel, logi, failid. Ühe agendi surm ei kustuta parve mälu. **Loogika-tuletus:** parve mälu on kõige vastupidavam ja kõige raskemini juhitav — nagu kultuurimälu, mitte nagu märkmik.

**Kus murdub.** **Fakt:** koordineerimine maksab, agendid võivad üksteist võimendada vales suunas, vastutust ei ole kellelgi, käitumine on raskesti ennustatav. Suur parv võib olla tark, aga ka suur rumal mass, kui reegel on vale.

**Energia / keha.** **Fakt:** iga agent on odav, parv kokku võib olla kallis, aga jaotatud: droonid, robotid, andurid, igaüks oma akuga. Keha on palju kehasid — ühe kaotus ei ole surm.

**Varjatud elu täna.** **Fakt:** marsruudioptimeerimine, laorobotite liiklus, droonishow'd, otsingu- ja päästeplaneerimine, liiklusvoo juhtimise katsed, tarkvaraarenduse agendiparved. **Tõenäoline:** mitme agendi süsteemid on praegu kiiremini kasvav praktika kui üks hiigelmudel, sest töö jagamine on odavam kui geeniuse kasvatamine.

**Üllatav fakt.** **Fakt:** sipelgas ei tea lühimat teed toiduni; koloonia "teab" seda feromooni kaudu, kuigi ükski sipelgas ei ole kaarti näinud. **Loogika-tuletus:** intelligentsus võib elada suhtluses, mitte peas — see on parve-AI kõige sügavam õppetund ka inimeste organisatsioonidele.

Allikad: [Swarm and neuro-symbolic trends](https://academy.theartofservice.com/course/section.php?id=104140), [Types of AI: swarm](https://www.upgrad.com/blog/what-is-artificial-intelligence/)

## 15. Neurosümboliline hübriid (neuro-symbolic AI)

**Kuidas mõtleb.** **Fakt:** hübriid ühendab närvivõrgu taju ja sümbolilise loogika arutluse: võrk loeb maailma (pilt, tekst, andur), sümbolikiht kontrollib reegleid, teadmusgraafi, piiranguid, tõestust. Vormid on erinevad: LLM kutsub tööriistu ja kontrollijat, loogikakiht treenitakse koos võrguga (differentiable logic), või reeglid valvavad mudeli väljundit (guardrails). Eesmärk on ühe meetodi tugevus ilma teise nõrkuseta.

**Kuidas mäletab.** **Fakt:** kahekordne mälu, nagu inimesel: kaaludes on oskus ja intuitsioon, sümbolbaasis on faktid ja reeglid, mida saab parandada ühe rea kaupa. **Loogika-tuletus:** see lahendab transformeri kõige valusama mäluvea — fakt ei pea elama kaaludes, ta võib elada loetavas baasis, ja mudel peab sellele viitama.

**Kus murdub.** **Fakt:** liides kahe maailma vahel on raske: võrgu pehme tõenäosus ei tõlgu puhtalt loogika tõeks/valeks; süsteem on keerukam ehitada ja siluda; vale reegel valvab siis enesekindlalt vale asja. **Tõenäoline:** hübriid ei võida iludusvõistlust, ta võidab usaldusvõistluse — meditsiin, õigus, lennundus, finants, kus vastust peab saama kontrollida.

**Energia / keha.** **Fakt:** sümbolikiht on odav, võrk kallis; kontroll võib säästa energiat, sest väiksem mudel pluss reeglid võib lüüa hiigelmudelit kitsas ülesandes. Keha peal tähendab hübriid: õpitud liigutus pluss kõvad turvareeglid, millest õppimine üle ei astu.

**Varjatud elu täna.** **Fakt:** teadmusgraafidega ühendatud assistendid, koodi genereerimine koos testide ja tüübikontrolliga, meditsiinilised otsustustoed, finantsi vastavuskontroll. **Tõenäoline:** peaaegu iga tõsine tootmis-AI on juba hübriid, isegi kui turundus ütleb ainult "mudel" — reeglid, filtrid, tööriistad ja kontrollid mudeli ümber on sümboliline kiht, nimetagu seda keegi või mitte.

**Üllatav fakt.** **Loogika-tuletus:** neurosümboliline hübriid ei ole uus leiutis, vaid vana sõja vaherahu: 1956. aasta Dartmouthi laua ääres istusid mõlemad pooled, ja seitsekümmend aastat hiljem selgub, et mõlemal oli õigus, aga erineva ülesande kohta. **Teooria:** üldine intelligentsus, kui ta tuleb, näeb välja vähem nagu üks mudel ja rohkem nagu hästi korraldatud ühiskond meetoditest — taju, mälu, loogika, keha, kontroll.

Allikad: [Neuro-symbolic AI trends](https://academy.theartofservice.com/course/section.php?id=104140), [Types of AI: neuro-symbolic](https://www.upgrad.com/blog/what-is-artificial-intelligence/)

---

## Võrdlustabel

| Meetod | Mõtleb | Mäletab | Murdub | Energia/keha | Varjatud elu |
|---|---|---|---|---|---|
| Sümboliline | Reeglid, loogika | Loetav teadmusbaas | Erand, raamiprobleem, taju | Väga odav | Maks, õigus, protokollid |
| Ekspert | Eksperdi kui-siis reeglid | Külmutatud kogemus | Teadmiste pudelikael | Odav arvutus, kallis inimene | Konfiguratorid, diagnostika |
| Otsing/mäng | Tulevikke läbi proovides | Puu külastusstatistika | Kombinatoorne plahvatus | Anytime: aeg = kvaliteet | Navigeerimine, ajakavad |
| Bayesi | Uskumuste uuendamine | Tõenäosusjaotus + ebakindlus | Vale prior, põhjuslikkus | Kerge | Rämpspost, pettus, meditsiin |
| Evolutsiooniline | Aretamine, valik | Populatsiooni geenifond | Vale sobivusfunktsioon | Paralleelne, näljane | Disain, ajakavad, AlphaEvolve |
| Närvivõrgud | Kaalud, geomeetria | Hajutatud kaalud | Andmenälg, vastasnäited | GPU, treening kallis | Taju: nägu, kõne, pilt |
| Transformerid | Tähelepanu, järgmine token | Kaalud + kontekstaken | Hallutsinatsioon, hind | Kõige kallim peavool | Vestlus, kood, agendid |
| Difusioon | Müra eemaldamine | Jaotuse kuju | Aeglane, detailivead | Mitu sammu = mitu hinda | Pilt, video, molekulid |
| Maailmamudelid | Sisemine simulaator | Olek + dünaamika | Unistuse triiv | Säästab keha harjutades | Mängud, robootika, JEPA |
| Tugevdusõpe | Tagajärg ja tasu | Väärtusfunktsioon, harjumus | Vale tasu, andmenälg | Simulatsioon kallis | Soovitused, RLHF, juhtimine |
| Kehastatud | Keha-keskkonna ring | Keha kuju + tagasiside | Moravec'i paradoks | Aku, mootor, kulumine | Ladu, droon, tehas |
| Neuromorfne | Impulsid, sündmused | Mälu = arvutus samas kohas | Tööriistad, tihe matemaatika | 10-100x sääst hõredal | Labor, andurid, kosmos |
| Kvant-AI | Interferents, kubitid | Habras, kopeerimatu olek | Müra, laadimine, skaala | Krüogeenne külmkapp | Piloodid, keemia, optimeerimine |
| Parve-AI | Kohalikud reeglid, teke | Hajutatud + keskkonna jäljed | Koordineerimine, vastutus | Palju odavaid kehasid | Marsruudid, droonid, agendid |
| Neurosümboliline | Taju + loogika | Kaalud + loetav baas | Liides kahe maailma vahel | Väiksem mudel + reeglid | Kontrollitud tootmis-AI |

**Loogika-tuletus tabelist:** ükski rida ei võida kõiki veerge. Kes on odav, on hapras; kes on paindlik, on kallis ja ebausaldusväärne; kes mäletab täpselt, ei üldista; kes üldistab, ei mäleta täpselt. Seega ei ole küsimus "milline meetod on AI", vaid "milline kombinatsioon millise ülesande, energia ja vastutuse jaoks".

## Kuumad leiud (kokkuvõte)

1. **Fakt:** MYCIN oli spetsialistidega võrdne, aga ei läinud kunagi kliinilisse kasutusse — täpsus ei otsusta, vastutus ja töövoog otsustavad.
2. **Fakt:** NASA evolutsiooni aretatud antenn lendas 2006. aastal kosmoses ja näeb välja nagu kirjaklamber — meetod ilma maitseta leiab kuju, mida insener ei joonista.
3. **Fakt:** MuZero õppis mängureeglid ilma reegleid saamata; AlphaZero vaatas 80 000 seisu sekundis Stockfish'i 70 miljoni vastu ja võitis — õpitud intuitsioon lööb toore jõu.
4. **Fakt:** neuromorfses võrgus maksab vaikus peaaegu nullenergiat; Loihi klass näitab hõredatel töödel 10-100 korda väiksemat energiat — aju ökonoomika on sündmuspõhisus, mitte neuroni kuju.
5. **Loogika-tuletus:** peaaegu iga tõsine tootmis-AI on juba neurosümboliline hübriid, isegi kui turundus räägib ainult mudelist; reeglid ja kontrollid mudeli ümber on sümboliline kiht.

## Lahtised küsimused ja järjekord edasiseks

1. Milline meetodite kombinatsioon annab isikliku pikaajalise mälu, mis on ühtaegu täpne (sümboliline), üldistav (transformer) ja unustav õigel ajal (Bayesi/kaalude lagunemine)? Sild pakki E.
2. Kas JEPA ja maailmamudelid löövad keelemudelid keha ja tegevuse peal enne, kui keelemudelid õpivad keha simuleerima? Mis oleks otsustav katse?
3. Kui neuromorfne riistvara küpseb, kas AI kolib andmekeskusest andurisse — ja mida see teeb poliitikale (pakk F), kui arvutus ei ole enam tsentraliseeritud?
4. Kvant-AI: milline konkreetne ülesanne annab esimese korratava, majanduslikult mõttekaga eelise, ja kes seda sõltumatult kontrollib?
5. Parve-AI vastutus: kui otsus tekib parvest ja keegi ei otsustanud, kes vastutab — agendi omanik, reegli kirjutaja või parve kujundaja?
6. Evolutsioon pluss LLM (FunSearch, AlphaEvolve): kas järgmine suur teadusavastus tuleb aretamisest, mitte arutlusest?
7. Eesti nurk: millised meetodid sobivad väikeriigile — odavad reeglid ja Bayesi süsteemid avalikus sektoris, hübriid usalduse jaoks, või panustada ühele suurele mudelile? Kontrollida Bürokratt'i ja KrattAI tegelikku meetodite kooslust allikatest.
8. Energia aus arve iga meetodi kohta ühe ülesande kohta (näiteks üks diagnoos, üks pilt, üks marsruut) — tabel, mida portaalis sorteerida saab.

## Allikad

- [Symbolic AI — How AI Works](https://howaiworks.ai/glossary/symbolic-ai/)
- [Symbolic AI — Ultralytics](https://www.ultralytics.com/glossary/symbolic-ai)
- [Monte Carlo Tree Search — Ultralytics](https://www.ultralytics.com/glossary/monte-carlo-tree-search-mcts)
- [Bayesian network — AI Wiki](https://aiwiki.ai/wiki/bayesian_network)
- [Genetic algorithm — AI Wiki](https://aiwiki.ai/wiki/genetic_algorithm)
- [NASA evolved antenna — SpaceNews](https://spacenews.com/borg-computer-collective-designs-nasa-space-antenna/)
- [Transformers vs Diffusion — CoreBaseIT](https://corebaseit.com/corebaseit_posts/transformers-vs-diffusion-models/)
- [Diffusion Transformer](https://narrativegoldmine.com/notes/pages/Diffusion-Transformer)
- [World modeling lesson](https://clawdemy.org/lessons/computer-vision/world-modeling/lesson/)
- [World Models + Planning](https://ea-crux-project.vercel.app/knowledge-base/intelligence-paradigms/world-models)
- [Moravec's paradox — AI Wiki](https://aiwiki.ai/wiki/moravecs_paradox)
- [Easy Things Are Hard — embodied AI](https://genesishumanexperience.com/2026/11/17/no-undo-button-1-easy-things-are-hard/)
- [Neuromorphic Computing: Loihi vs BrainScaleS](https://embeddedroad.com/branches/embedded-systems-roadmap/embedded-systems-neuromorphic-computing-intel-loihi-brainscales-bas)
- [SNN on Loihi, SLAM (arXiv)](https://arxiv.org/pdf/1903.02504)
- [Quantum and neuromorphic MARL (arXiv)](https://arxiv.org/html/2408.03884v2/)
- [Neuro-symbolic, swarm, QML trends](https://academy.theartofservice.com/course/section.php?id=104140)
- [Types of AI — upGrad](https://www.upgrad.com/blog/what-is-artificial-intelligence/)

Lõpp. Tegija: Muse, pakk D, 2026-12-14. Järgmine samm 44-minuti tsüklis: meetodite tabeli andmestamine portaali jaoks ja energia-arve ühe ülesande kohta.
