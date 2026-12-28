# Pakk C — Versioonid ja põlvkonnad: GOFAI-st agentse AI-ni ja mudelinumbrite loogikani

**Kuupäev ja kell:** 2026-12-14 02:34 EET (kirjutamise algus)
**Tegija:** Muse, rapid-uuringu töötaja, Marguse sõna "ai" atlase pakk C (X Lab)
**Plaan:** `00-rapid-plan-ja-perspektiivid.md`, pakk C
**Sildid:** Fakt / Tõenäoline / Teooria / Loogika-tuletus. Turundusväide ei ole fakt; see märgitakse eraldi.

## Lühidalt (short first)

**Fakt:** AI-l ei ole üht versioonijoont. On vähemalt neli eri asja, mida kõik nimetatakse "versiooniks" või "põlvkonnaks", ja nende segamine on peamine põhjus, miks AI-ajalugu kõlab korraga nii sirge ja nii segane.

1. **Mõtteviisi põlvkonnad** — kust teadmine tuleb: inimene kirjutab reeglid (GOFAI, ekspert-süsteemid), masin õpib andmetest (masinõpe), masin õpib esitusi ise (süvaõpe), masin genereerib ja tegutseb (generatiivne ja agentne). See on päris tehniline muutus.
2. **Raha ja usu põlvkonnad** — AI suved ja talved: lubaduste, rahastuse ja maine tsüklid. Talv ei tähenda, et uurimine seiskus; see tähendab, et raha ja nimi muutusid mürgiseks.
3. **Võimekuse redel** — ANI (kitsas), AGI (üldine), ASI (üli). See ei ole ajalugu, vaid lubaduse kaart: kaks alumist astet on vaieldavad või olemas, ülemine on hüpoteetiline.
4. **Toote versioonid** — GPT-4, Claude Sonnet 5.5, Gemini 4, Llama 4, Muse Spark 1.3. Number ei ole mõõtühik. See on korraga põlvkond, hinnaklass, turunduslubadus ja mõnikord lihtsalt järjekorranumber selles firmas, sel aastal.

**Loogika-tuletus:** kui keegi ütleb "AI 2.0" või "järgmine põlvkond", tuleb küsida neli küsimust: kas muutus teadmise allikas, kas muutus raha/usk, kas muutus väidetav võimekus, või muutus ainult silt tootel? Enamik "põlvkondade" vaidlusi kaob, kui need neli lahku lüüa.

**Fakt:** kõige ausam üks lause kogu paki kohta: AI ajalugu ei ole trepp, kus iga aste asendab eelmise. See on puu, kus vanad oksad elavad edasi uute nimede all — reeglid elavad edasi tööriistades ja valvurites, ekspert-süsteemide loogika elab edasi ärireeglites, statistika elab edasi kõige all, ja iga "uus põlvkond" paneb vana kihi peale uue, mitte ei kustuta seda.

**Tõenäoline:** versiooninumber on tänapäeva AI-s kõige rohkem lubadus ja kõige vähem mõõtmine. Number ütleb: "see on uuem, maksa, uuenda, ära jää maha." Mida täpselt muutus — andmed, arhitektuur, järelõpe, kontekst, hind, kiirus, õigused — tuleb iga kord eraldi lahti harutada.

## 1. Mis on "versioon" AI-s üldse?

Tavalises tarkvaras on versioonil vähemalt püüdlus korra poole. **Fakt:** semantiline versioonimine (semantic versioning) ütleb, et number kujul X.Y.Z tähendab: X murrab ühilduvuse, Y lisab funktsiooni ühilduvalt, Z parandab vigu. AI mudelite maailmas sellist ühist kokkulepet ei ole. GPT-4.1, Claude 3.7, Gemini 2.5 ja Llama 3.3 ei ole omavahel võrreldavad numbrid, ja isegi ühe firma sees ei tähenda 0.1 alati sama suurust muutust.

**Loogika-tuletus:** mudelinumber on nagu dünastia number kuningatel: see järjestab valitsejaid ühe perekonna sees, aga ei ütle, kui tugev kuningriik on, ega võrdle eri riike. GPT-5 ei ole "5 ühikut intelligentsust" ja Claude 5 ei ole sama asi teises riigis.

Versioon võib AI-s tähendada vähemalt seitset eri muutust, sageli korraga:

- **Uued kaalud** — mudel on uuesti treenitud või edasi treenitud; tema "mälu" ja kalduvused muutusid.
- **Uus arhitektuur** — teistsugune sisemine ehitus, näiteks transformer asendas varasemad järjestikmudelid keelemudelites.
- **Uued andmed** — rohkem, puhtamad, uuemad või teistsuguse koostisega treeningandmed.
- **Uus järelõpe** — juhiste järgimine, inimtagasiside, tugevdusõpe, turvakeeldumine, stiil.
- **Uus ümbris** — sama või sarnane mudel, aga uued tööriistad, mälu, otsing, failid, agentne silmus. Kasutaja kogeb uut põlvkonda, kuigi tuum muutus vähe.
- **Uus hinnaklass või kiirus** — väiksem, odavam, kiirem variant saab uue nime või numbri, kuigi võimekus võib langeda.
- **Uus lubadus** — nimi vahetub, et tähistada uut turgu, uut juhti, uut strateegiat või vana maine puhastamist.

**Fakt:** seetõttu võib "uuem versioon" olla ühes ülesandes parem ja teises halvem. See ei ole tingimata pettus; see on mitmemõõtmelise asja surumine ühte numbrisse. **Tõenäoline:** pettus algab seal, kus firma teab, et number lubab üht suunda (ainult paremaks), aga tegelik muutus on suundade vahetus (kiirem ja odavam, aga nõrgem; turvalisem, aga vähem avatud; pikem kontekst, aga hajusam tähelepanu).

## 2. GOFAI — hea vana moe AI

**Fakt:** GOFAI tähendab "Good Old-Fashioned Artificial Intelligence" (hea vana moe tehisintellekt). Nimi ise on hilisem, tagasivaatav silt: allikad märgivad, et sümbolilist AI-d hakati GOFAI-ks kutsuma umbes 1980ndate keskpaigast, kui ühenduslik lähenemine (connectionism) tõusis ja vana koolkond vajas nime, mille vastu või mille eest rääkida. See on oluline muster kogu atlases: põlvkonna nimi sünnib sageli alles siis, kui järgmine põlvkond tahab ennast eristada.

GOFAI tuum on lihtne ja ilus:

- Maailm esitatakse **sümbolitena**, mida inimene saab lugeda: patsient, plokk-A, benseen, reegel, raam, loogikavalem, graaf.
- Mõtlemine on nende sümbolite **manipuleerimine reeglite järgi**: otsing, järeldamine, planeerimine, tõestamine.
- Teadmine tuleb **inimeselt**: keegi peab maailma enne masinasse kirjutama.

**Fakt:** varased programmid tõestasid matemaatikateoreeme, mängisid kabet, lahendasid algebraülesandeid ja rääkisid piiratud plokimaailmas (SHRDLU). Logic Theorist (1956) tõestas osa Russell'i ja Whitehead'i "Principia Mathematica" teoreemidest. Need ei olnud mänguasjad oma aja mõttes; need näitasid, et masin suudab teha asju, mida peeti mõistuse tunnuseks.

**Fakt:** GOFAI murdus kolme asja otsa, mis korduvad igas põlvkonnas uues kuues:

1. **Kombinatoorne plahvatus** — võimaluste arv kasvab kiiremini kui arvutusvõimsus. Lighthill'i raport (1973) nimetas seda Briti AI rahastuse kokkutõmbamisel keskseks probleemiks.
2. **Habrasus (brittleness)** — süsteem töötab täpselt seal, kus reeglid katavad, ja kukub kohe, kui maailm läheb reeglist ühe sammu võrra kõrvale. Puudub terve mõistus (common sense), mida keegi ei osanud reeglitena kirja panna.
3. **Teadmise pudelikael** — iga uus valdkond nõuab uut eksperti, uut intervjuud, uut reeglibaasi. Teadmine ei kasva ise.

**Loogika-tuletus:** GOFAI ei surnud. Ta kolis varju ja sai uued ametid: andmebaaside päringud, ärireeglid, kompilaatorid, planeerijad, teadmusgraafid, turvavalvurid, tööriistade kutsumise skeemid ja agentide lubade süsteemid. Kui tänane agent kontrollib enne tegutsemist reeglit "seda ei tohi ilma loata teha", on see GOFAI hing uues kehas. Põlvkondade puus on GOFAI juur, mitte surnud oks.

**Üllatus, mis jääb tavaliselt märkamata — Fakt:** GOFAI nimi on iseenesest nali ja kaitse korraga. "Hea vana moe" kõlab nagu vanaema köök: soe, usaldusväärne, aga mitte tulevik. Kui vastane annab sinu koolkonnale nime, on pool lahingut kaotatud enne argumente. Sama juhtub hiljem sõnadega "kitsas AI", "lihtsalt statistika" ja "ainult järgmise sõna ennustamine".

## 3. Ekspert-süsteemid — GOFAI äriülikonnas

**Fakt:** ekspert-süsteem on GOFAI kitsendatud, müüdav vorm: ühe valdkonna eksperdi teadmine kirjutatakse sadadeks või tuhandeteks kui-siis (if-then) reegliteks, pluss järeldusmootor (inference engine), mis reegleid aheldab. DENDRAL (alates 1965, keemia molekulaarstruktuurid) peetakse tavaliselt esimeseks ekspert-süsteemiks; MYCIN (1970ndad, Stanford) nõustas bakteriaalsete infektsioonide ja antibiootikumide osas; XCON/R1 (kasutuses Digital Equipment Corporation'is alates 1980) konfigureeris arvutitellimusi ja säästis firmale väidetavalt miljoneid dollareid aastas.

Ekspert-süsteemide suvi (umbes 1980–1987) õpetab versiooniloogika kohta kolm asja:

- **Kitsendamine müüb.** Üldine mõistus ei müünud; "see konfigureerib tellimusi õigesti" müüs. Iga põlvkond, mis tahab raha, peab lubama midagi kitsast ja mõõdetavat, isegi kui unistus on üldine.
- **Teadmine on hoolduskulu.** Reeglibaas ei ole valmis toode, vaid elav aed: reeglid lähevad vastuollu, valdkond muutub, ekspert lahkub. Mida suurem baas, seda raskem ennustada, mida süsteem teeb.
- **Riistvara võib põlvkonna tappa.** **Fakt:** LISP-masinate turg varises 1987, kui tavalised tööjaamad ja personaalarvutid said sama kiireks ja palju odavamaks. Terve tööstusharu, mis oli ehitatud ühe keele ja ühe masinatüübi peale, kadus lühikese ajaga. Põlvkond ei sure ainult idee pärast; ta sureb ka siis, kui tema keha muutub liiga kalliks.

**Fakt:** Jaapani Viienda põlvkonna arvutiprojekt (Fifth Generation Computer Project, alates 1982) on eraldi õppetund nimest: riik kuulutas välja "viienda põlvkonna", enne kui tehnoloogia oli valmis, ja teised riigid vastasid oma programmidega. **Loogika-tuletus:** põlvkonnanumber võib olla geopoliitiline relv: see sunnib konkurente kulutama, isegi kui number ise on tühjus. Tänased "AGI võidujooks" ja "superintellekti" kuulutused töötavad osaliselt samamoodi — sildiga Teooria, sest motiivi ei saa alati tõendada, aga mehhanism on nähtav.

## 4. Talved ja suved — raha ja usu versioonid

**Fakt:** AI talv on periood, kus rahastus ja huvi langevad pärast lubaduste ja tulemuste lõhe ilmsikstulekut. Terminit kasutati avalikult 1984. aastal AAAI aastakoosoleku arutelus — kolm aastat enne teist suurt kokkuvarisemist. Kaks suurt talve dateeritakse tavaliselt umbkaudselt 1974–1980 ja 1987–1993 (mõned allikad venitavad teise 2000. aastani). Kuupäevad on kokkuleppelised; ajaloolased vaidlevad piiride üle.

| Periood | Mis lubati | Mis murdus | Mis jäi alles |
|---|---|---|---|
| Suvi 1956–1973 | Üldine mõistus ühe põlvkonna jooksul | Kombinatoorne plahvatus, terve mõistus, masintõlge (ALPAC 1966), pertseptroni piirid (Minsky ja Papert 1969) | Sümboliline AI, LISP, otsing, planeerimine |
| Talv I, umbes 1974–1980 | — | Lighthill 1973, DARPA kärped | Vaikne töö, ekspert-süsteemide seemned |
| Suvi 1980–1987 | Ekspert igas firmas, viies põlvkond | Habrasus, hoolduskulu, LISP-masinate varisemine 1987 | Reeglimootorid, äriprotsesside loogika |
| Talv II, umbes 1987–1993/2000 | — | Ekspert-süsteemide hülgamine 1990ndatel, strateegilise arvutuse kärped | Statistiline õpe, andmekaeve, "AI" nime vältimine |
| Suvi 2012–tänaseni | Süvaõpe, siis generatiivne, siis agentne | Veel lahtine: andmete, energia, usalduse ja majanduse küsimused | Kõik eelmised kihid korraga |

**Fakt:** talve ajal ei lõpe uurimine; lõpeb sõna kasutamine. Uurijad nimetavad oma tööd ümber — masinõpe, andmekaeve, mustrituvastus, optimeerimine — et rahastus ei põgeneks. **Loogika-tuletus:** see on versiooniloogika peegel: kui nimi muutub mürgiseks, vahetatakse silt, mitte sisu. Tänane liikumine on vastupidine: kõik nimetatakse AI-ks, ka see, mis on vana statistika või reeglid, sest silt toob raha. Mõlemal juhul ütleb nimi rohkem raha kohta kui tehnoloogia kohta.

**Tõenäoline:** praegune suvi on esimene, kus AI on korraga tarbekaup, infrastruktuur ja geopoliitika. See teeb võimaliku talve teistsuguseks: mitte vaikne rahastuse kadumine ülikoolides, vaid kas mullide, energia, andmeõiguse või usalduse kriis, kus tehnoloogia jääb, aga lubadus kukub. Sildiga Teooria: talv võib tulla ühe kihi kohta (näiteks agentide lubadus), samal ajal kui teine kiht (otsing, tõlge, koodiabi) jääb igapäevaseks.


## 5. Masinõpe — teadmine kolib reeglitest andmetesse

**Fakt:** masinõpe (machine learning) pöörab GOFAI suuna ümber. Inimene ei kirjuta enam kõiki reegleid; inimene annab näited, eesmärgi ja mõõdiku, ning algoritm leiab mustri. Klassikaline masinõpe — logistiline regressioon, otsustuspuud, gradientvõimendus (gradient boosting), tugivektormasinad — töötab sageli inimese kujundatud tunnustel (features): keegi peab ikka otsustama, mida andmetest mõõta.

See on põlvkonnamuutus teadmise allikas:

- GOFAI: teadmine on lause, mille inimene kirjutas.
- Ekspert-süsteem: teadmine on tuhat lauset, mille ekspert ütles ja insener kirjutas.
- Masinõpe: teadmine on muster, mille masin leidis näidetest; inimene valis näited ja küsimuse.
- Süvaõpe: teadmine on esitus, mille masin ise kujundas; inimene valis arhitektuuri, andmed ja arvutuse.

**Fakt:** 1990ndate ja 2000ndate statistiline pööre tõi AI-sse tõenäosuse, mõõtmise ja võrdlusalused (benchmarks). Süsteem ei pea enam olema "õige" loogika mõttes; ta peab olema mõõdetavalt parem kui eelmine. **Loogika-tuletus:** siit sünnib tänane versioonikultuur: iga uus mudel esitletakse tabeliga, kus ta võidab eelmist. Tabel on versiooni tõend ja turundus ühes. Kui võrdlusalus on valitud müüja poolt, on tõend nõrk; kui alus on avalik ja küllastunud, mõõdab see rohkem aluse vananemist kui mõistust.

**Tõenäoline:** klassikaline masinõpe on tänaseni varjatud elu kõige suurem osa: soovitused, pettuse tuvastus, hindamine, otsingu järjestamine, reklaami oksjonid. Ta ei saa pealkirju, sest ta ei räägi. Põlvkonna nähtavus ei ole sama mis põlvkonna osakaal maailmas.

## 6. Süvaõpe — masin õpib esitusi, 2012 ja 2017

**Fakt:** süvaõpe (deep learning) on masinõpe paljukihiliste närvivõrkudega, kus kihtide esitused õpitakse andmetest, mitte ei kujundata käsitsi. Kaks kuupäeva kannavad seda põlvkonda:

- **2012, AlexNet.** Toronto ülikooli meeskond (Alex Krizhevsky, Ilya Sutskever, juhendaja Geoffrey Hinton) võitis ImageNeti pildituvastusvõistluse top-5 veaga 15,3 protsenti, umbes 10,8 protsendipunkti parem kui teine koht. Võti ei olnud üks leiutis, vaid kooslus: suur märgendatud andmestik (ImageNet, 1,2 miljonit pilti võistlusel, 1000 klassi), GPU-arvutus, ReLU aktiveerimine, dropout. **Fakt:** peaaegu üleöö vahetas arvutinägemine käsitsi tehtud tunnused süvaõppe vastu.
- **2017, transformer.** Google'i uurijate artikkel "Attention Is All You Need" (Vaswani jt) tutvustas arhitektuuri, mis põhineb ainult tähelepanumehhanismil (attention), ilma järjestikuse töötluseta. Sellest sai keelemudelite ja hiljem paljude muude mudelite selgroog.

**Loogika-tuletus:** süvaõppe põlvkonnamuutus ei olnud "arvuti sai targemaks" üldiselt. Muutus oli kitsam ja sügavam: **tunnuste kujundamine automatiseerus**. Enne pidi inimene ütlema, mis on pildil serv, mis on lauses alus, mis on kliendi juures risk. Pärast seda ütles inimene: siin on andmed ja eesmärk, leia ise vaheesitused. Kes kontrollib andmeid ja arvutust, kontrollib nüüd seda, mida varem kontrollis reeglite kirjutaja.

**Fakt:** ideed olid vanad. Tagaslevi (backpropagation) ja konvolutsioonilised võrgud eksisteerisid aastakümneid enne võitu; nad võitsid, kui andmed, riistvara ja algoritmilised parandused kohtusid. **Loogika-tuletus:** põlvkond ei sünni leiutise kuupäeval, vaid koosluse kuupäeval. See kehtib ka agentide kohta: tööriistad, silmused ja mälu on vanad ideed; kooslus suure keelemudeliga tegi neist toote.

## 7. Generatiivne AI ja alusmudelid — üks mudel, palju ülesandeid

**Fakt:** generatiivne AI loob uut sisu — teksti, koodi, pilti, heli, videot — õpitud jaotuse järgi. Alusmudel (foundation model) on suur mudel, mida treenitakse laial andmestikul ja kohandatakse paljudele ülesannetele. GPT perekond näitab joont: GPT-1 (2018) näitas eeltreenimise ja peenhäälestuse jõudu; GPT-3 (2020) näitas, et suur mudel suudab ülesannet täita juhise ja näidete põhjal ilma eraldi treenimiseta; ChatGPT (30. november 2022) tegi sellest tarbekauba; GPT-4 (14. märts 2023) tõi pildisisendi ja suure hüppe eksamites ja koodis.

Siin muutus versiooni tähendus teist korda:

- Varem oli versioon **ülesande** versioon: uus tõlkija, uus pildituvastaja, uus malemasin.
- Alusmudeli ajastul on versioon **platvormi** versioon: üks tuum, mille peale ehitatakse vestlus, kood, otsing, pilt, hääl, agent.

**Loogika-tuletus:** platvormi versioon on nagu operatsioonisüsteemi versioon: see muudab kõiki rakendusi korraga, ka neid, mida platvormi tegija ei näinud. Seepärast on mudeli uuendus korraga rõõm ja risk: sinu töövoog võib paraneda või vaikselt murduda, kuigi sina ei muutnud midagi. Sellest sünnib nõue kinnitatud versioonide (pinned versions) ja kuupäevaga mudeli-ID-de järele.

**Fakt:** generatiivne ei ole süvaõppest eraldi tehnoloogia; see on süvaõppe kasutusviis, kus väljund on uus sisu. Difusioonimudelid piltidele, transformerid tekstile ja mitmemodaalsed mudelid jagavad sama juurt: õpi jaotus, genereeri sellest. Põlvkonnanimi tähistab siin kogemust (masin teeb asju), mitte uut füüsikat.

## 8. Arutlev ja agentne AI — vastusest tegutsemiseni

**Fakt:** arutlevad mudelid (reasoning models) treenitakse tugevdusõppega kulutama rohkem arvutust enne vastust: nad toodavad sisemist arutluskäiku, kontrollivad, proovivad uuesti. OpenAI o-seeria (o1, o3, o4-mini) oli eraldi liin 2024–2025; GPT-5 (7. august 2025) ühendas kiire ja arutleva režiimi ühe süsteemi ja ruuteri taha, nii et "mõtlemine" muutus mudeli valikust seadeks — kui palju arvutust sellele küsimusele kulutada.

**Fakt:** agentne AI (agentic AI) ei ole uus mudelitüüp. Agent on generatiivne mudel pluss silmus: eesmärk, planeerimine, tööriistade kutsumine, tulemuse vaatamine, kontroll, järgmine samm. Anthropicu 2024. aasta detsembri määratlus on kõige puhtam: agendid on süsteemid, kus keelemudel juhib ise oma protsessi ja tööriistakasutust; töövoog (workflow) on seevastu ette kirjutatud rada. Andrew Ng populariseeris 2024 "agentse töövoo" mustrid (peegeldus, tööriistakasutus, planeerimine, mitme agendi koostöö) ja Gartner nimetas agentse AI 2025. aasta strateegiliseks trendiks.

Erinevus ühe lausega, mitme allika kokkuvõttena: **generatiivne AI toodab vastuse, agentne AI toodab tulemuse** — ja maksab selle eest hinna, aja ja riskiga. Vastus võib olla vale; tulemus võib olla vale ja juba tehtud: kiri saadetud, fail muudetud, broneering tehtud.

**Loogika-tuletus:** agentne põlvkond on esimene, kus versioon ei asu enam mudelis, vaid **süsteemis**: mudel + tööriistad + mälu + õigused + kontrollid + inimese heakskiidu väravad. Sama mudel võib olla nõrk vestluspartner ja tugev agent, kui ümbris on hea; ja vastupidi. Seepärast on "milline mudel" muutumas vähem tähtsaks kui "milline süsteem, milliste õigustega, millise mäluga". See on otsene sild paki E süva mälu ja paki F poliitika juurde: agent, kes mäletab ja tegutseb, on poliitiline objekt, mitte ainult tehniline.

**Tõenäoline:** agentne silt on praegu kõige rohkem üle müüdud põlvkonnanimi. Paljud "agendid" on töövood ühe AI sammuga või vestlusaken uue nupuga. Kontrollküsimus: kes valib järgmise sammu — ette kirjutatud kood või mudel ise, tulemust nähes? Kui kood, on see töövoog. See ei ole halvem; see on ausam nimi.

## 9. ANI, AGI, ASI — redel, mis ei ole ajalugu

**Fakt:** kolm lühendit tähistavad võimekuse laiust ja taset, mitte tehnoloogiat:

- **ANI** (artificial narrow intelligence, kitsas tehisintellekt): tugev ühes ülesandes või kitsas ülesannete perekonnas, võib oma nišis olla üliinimlik. Malemasin, valgustruktuuri ennustaja, spamifilter.
- **AGI** (artificial general intelligence, üldine tehisintellekt): umbes inimese tasemel laias kognitiivsete ülesannete valikus, ka uutes, milleks teda eraldi ei treenitud.
- **ASI** (artificial superintelligence, üliintellekt): parimatest inimestest kaugelt üle peaaegu kõigis valdkondades, sealhulgas AI enda parandamises.

**Fakt:** ühtset teaduslikku ega juriidilist AGI määratlust ei ole. OpenAI harta määratleb AGI majanduslikult (süsteem, mis ületab inimesi enamikus majanduslikult väärtuslikus töös); Google DeepMindi "Levels of AGI" (Morris jt, ICML 2024) kasutab kaht telge — jõudlus (tärkav, pädev, ekspert, erakordne, üliinimlik) ristatuna laiusega (kitsas versus üldine); igapäevane kasutus tähendab lihtsalt "teeb peaaegu kõike, mida inimene mõtlemisega teeb".

**Fakt:** seisuga 2026. aasta lõpp on ANI kõikjal, AGI vaieldav ilma ühegi formaalse labori kuulutuseta, mis oleks teaduslikult konsensuslik, ja ASI hüpoteetiline. Allikad, mis väidavad vastupidist, müüvad tavaliselt midagi: investeeringut, raamatut, hirmu või lohutust.

DeepMindi maatriks parandab redeli vea. **Loogika-tuletus:** redel surub kaks telge üheks astmestikuks ja tekitab vale küsimuse "kas AGI on käes?". Maatriks küsib paremini: kui lai ja kui sügav, millises valdkonnas, millise autonoomiaga, millise hinnaga? Mudel võib olla üliinimlik koodis, pädev kirjutamises, tärkav füüsilises maailmas ja nõrk pikaajalises planeerimises — korraga, sama versioon.

**Teooria:** ANI/AGI/ASI redel püsib, sest ta on hea lugu: kolm astet, lõpp, kas taevas või hukk. Lugu müüb paremini kui maatriks. Atlase portaalis peaks redel olema üks vaade, maatriks teine, ja kumbki ei tohi teeselda, et on mõõtmine.

## 10. AI 1.0 / 2.0 / 3.0 — samad numbrid, vähemalt viis skeemi

**Fakt:** ei ole üht AI 1.0/2.0/3.0 skeemi. On mitu skeemi, mis kasutavad samu numbreid eri asjade kohta, ja iga skeem teenib oma müüjat. Siin on peamised, lahti harutatud.

### Skeem A: tehniline kolmik — reeglid, klassikaline õpe, süvaõpe

Levinud tehniline jaotus: 1.0 on reeglipõhine AI (kui-siis loogika), 2.0 on klassikaline masinõpe (statistiline ennustus ajaloolistest andmetest), 3.0 on süvaõpe ja generatiivne AI (esituste õppimine, transformerid, difusioon). **Kes müüb:** õpetajad, insenerid, turundajad, kes vajavad lihtsat kaarti. **Tõde:** see on kõige ausam skeem, sest piir on teadmise allikas. **Viga:** ta jätab agentse kihi ja mälu välja ning teeskleb, et kihid asendavad üksteist.

### Skeem B: Karpathy tarkvara kolmik — kood, kaalud, prompt

**Fakt:** Andrej Karpathy nimetas 2017 "Software 2.0": tarkvara, mille "kood" on närvivõrgu kaalud, andmestik on lähtekood, optimeerimine on kompilaator. 2025. aasta juunis Y Combinatori AI Startup Schooli kõnes lisas ta "Software 3.0": promptid on programmid, mis programmeerivad keelemudelit loomulikus keeles. Software 1.0 on inimese kirjutatud kood. **Kes müüb:** Karpathy ise ja kogu AI-inseneeria kogukond; see on õpetaja skeem, mitte toote silt. **Tõde:** see tabab programmeerimise muutust täpselt: algoritmi kujundamisest andmestiku kujundamiseni, sealt konteksti kujundamiseni. **Viga:** inimesed loevad seda AI põlvkondade skeemina, kuigi see on tarkvara kirjutamise skeem.

### Skeem C: äri kolmik — ennustamine, genereerimine, tegutsemine

**Fakt:** paljud ärikonsultatsioonid jaotavad: AI 1.0 on ennustav ja klassifitseeriv AI (umbes 2016–2021, andmeteadlased, märgendatud andmed, kitsad mudelid), AI 2.0 on generatiivne ja arutlev AI alusmudelite peal (umbes 2022–2026, promptimine, peenhäälestus, agendid). Mõned lisavad AI 3.0 agentse või füüsilise AI-na. **Kes müüb:** konsultatsioonifirmad ja tarkvaramüüjad, kes peavad põhjendama uut ostu. **Tõde:** see kirjeldab ostja kogemust hästi. **Viga:** kuupäevad on müüja kalendri, mitte tehnoloogia omad; ennustav AI ei lõppenud 2021.

### Skeem D: turunduse kolmik — aeg, raha, tulemus

**Fakt:** turundusmaailmas tähendab AI 1.0 sageli "säästab aega" (kiirem kirjutamine, variandid, kokkuvõtted) ja AI 2.0 "teenib raha" (mõõdetavad äritulemused, konversioon, tulu). Seda raami levitavad näiteks McKinseyga seotud turundusartiklid ja agentuurid, kes müüvad "positsioonitut turundust" (positionless marketing). **Kes müüb:** agentuurid. **Tõde:** mõõtmise muutus on päris. **Viga:** see ei ole tehnoloogia põlvkond üldse; see on aruandluse põlvkond, mis kannab tehnoloogia riideid.

### Skeem E: tuleviku nelik — info, agent, füüsiline, teadvus

**Fakt:** üks uuem ekspertraam nimetab AI 1.0 info-AI-ks, AI 2.0 agentseks AI-ks, AI 3.0 füüsiliseks AI-ks (robotid, maailmamudelid) ja spekulatiivse AI 4.0 teadvuslikuks AI-ks. **Kes müüb:** ettekandjad, investorid, tulevikukirjutajad. **Tõde:** suund vastusest tegutsemisele ja kehale on päris. **Viga:** neljas aste on puhas spekulatsioon, aga number annab talle planeeritud asja välimuse. Number on siin lubadus, et tulevik on juba nummerdatud ja seega hallatav.

**Loogika-tuletus:** kui kuuldakse "AI 2.0", on esimene küsimus: kelle skeem? Ilma skeemita on number tühi anum, mille iga müüja täidab oma kaubaga. Atlase reegel: iga 1.0/2.0/3.0 väide kirjutatakse alati koos skeemi nime ja müüjaga.


## 11. Mudelite nimede ja numbrite loogika

Siin vaadatakse ainult nimede ja versiooniloogika taset, mitte iga mudeli võimekust. Praegused seisud on kontrollitud 2026. aasta detsembri allikatest; mudeliturul muutub seis kuudega, seega on iga "praegune" väide kuupäevaga.

### 11.1 GPT (OpenAI) — number, siis hüüdnimed

**Fakt:** GPT tähendab Generative Pre-trained Transformer (generatiivne eeltreenitud transformer). Algne loogika oli puhas: täisnumber on suur hüpe mastaabis ja võimekuses (GPT-1 2018, GPT-2 2019, GPT-3 2020, GPT-4 2023), murdosa on väiksem samm (GPT-3.5 tõi vestlusassistendi, GPT-4.5 oli suur eeltreenimise mudel 2025). Siis tuli elu vahele:

- **GPT-4 Turbo** — kiirem ja odavam, nimi lubas kiirust, mitte mõistust.
- **GPT-4o** (mai 2024) — "o" tähendab omni: tekst, pilt ja heli ühes mudelis. Täht numbri kõrval tähistas modaalsust, mitte põlvkonda.
- **o-seeria** (o1, o3, o4-mini) — arutlevad mudelid eraldi liinina; o2 jäeti vahele, allikate järgi kaubamärgi põhjustel. Kaks "o"-d korraga (GPT-4o ja o1) ajasid kasutajad segadusse: sama täht, eri tähendus.
- **GPT-5** (august 2025) — liinid ühinesid: üks süsteem, ruuter valib kiire või sügava mõtlemise. Number lubas ühtsust.
- **mini / nano / pro** — suuruse ja hinna klassid sama põlvkonna sees: väiksem on kiirem ja odavam, pro on rohkem arvutust raskele ülesandele.
- **Codex** — programmeerimisele häälestatud haru (GPT-5-Codex ja järglased).
- **Sol / Terra / Luna ja Astra** — allikate järgi alates GPT-5.6-st (2026) muutusid suuruse sildid nimetatud klassideks: number tähistab põlvkonda, nimi (Sol kõige võimekam, Terra tasakaalus, Luna odavaim; Astra uuem tippklass GPT-6 juures) tähistab klassi, mis võib liikuda oma rütmis.

**Loogika-tuletus:** OpenAI nimelugu on liikumine kirjeldusest brändi poole. GPT-3 ütles, mis asi on. Astra ei ütle midagi peale selle, et see on tähtede poole. Mida vähem nimi kirjeldab, seda rohkem peab kasutaja usaldama müüjat — ja seda kergem on klassi sisu vaikselt muuta.

### 11.2 Claude (Anthropic) — kirjanduslikud klassid, sõltumatud numbrid

**Fakt:** Claude on Anthropicu mudeliperekond ja assistent; esimene Claude ilmus 14. märtsil 2023 koos kergema Claude Instantiga. Claude 3 (märts 2024) tõi püsivad klassinimed kasvavas võimekuse järjekorras: **Haiku** (kiireim, odavaim), **Sonnet** (tasakaalus), **Opus** (suur töö, võimekaim). Nimede loogika on vormi pikkus: haiku on lühike vorm, sonett keskmine, oopus suur teos. 2026. aastal lisandus **Fable** (valm) Opusest kõrgem klass ja **Mythos** sama taseme piiratud juurdepääsuga variant, allikate järgi juunist 2026.

**Fakt:** Claude'i numbrid liiguvad klassiti sõltumatult. Claude 3.5 Sonnet (juuni 2024) ületas vanema Claude 3 Opuse paljudes hindamistes, kuigi number ja klass lubasid vastupidist. Claude 3.7 Sonnet (veebruar 2025) tõi laiendatud mõtlemise. Claude 4 perekond (mai 2025) pani keskmesse koodi ja agendid. 2026. aasta lõpu seisuga räägivad allikad Fable 5.2-st kui kõige võimekamast laialt kättesaadavast Claude'ist, samal ajal kui Opus, Sonnet ja Haiku on versioonil 5.5 — suurem number ei tähenda kõrgemat klassi.

**Loogika-tuletus:** Anthropicu skeem on ausam ühes asjas: klassinimi püsib ja tähendab hinnaklassi, number tähendab põlvkonda selle klassi sees. Aga ka siin on lõks: "Sonnet" ei ole sama isiksus põlvkonnast põlvkonda; nimi lubab järjepidevust, kaalud on uued. Nimi on ametinimetus, mitte hing.

**Üllatus — Fakt:** lubatud Claude 3.5 Opus ei ilmunud kunagi. Versioon võib olla ka lubadus, mis jäetakse täitmata, ja ajalugu kirjutab selle ikka üles. Atlases on täitmata versioonid sama olulised kui ilmunud: need näitavad, kuhu firma arvas end minevat.

### 11.3 Gemini (Google) — tähtkuju, klassid Pro ja Flash

**Fakt:** Google'i vestlusbot kandis algul nime Bard (märts 2023); detsembriks 2023 asendati selle alune mudel Gemini'ga. Gemini 1.0 ilmus klassides Ultra, Pro ja Nano (Nano seadmesisene). Edasi: Gemini 1.5 (veebruar 2024, pikk kontekst), 2.0 Flash (detsember 2024), 2.5 Pro (2025), 3 Pro (november 2025) ja allikate järgi 2026. aastal kiire Flash-liini nummerdus (3.5, 3.6, 3.7, 3.8 Flash) ning Gemini 4 klassid elementide nimedega: Argon, Carbon, Hydrogen, Neon (oktoober–november 2026).

**Fakt:** Gemini klassiloogika: **Pro** on täisvõimsus, **Flash** on kiire ja odav, **Flash-Lite** veel kergem, **Ultra** oli algne lipulaev ja hiljem harvem. Avatud kaaludega õde on **Gemma** — eraldi perekond, mitte Gemini versioon.

**Loogika-tuletus:** Google'i number liigub kahes kiiruses: Pro põlvkond aeglaselt, Flash number kiiresti. Kiire nummerdus tekitab mulje kiirest arengust ka siis, kui iga samm on väike. See on versiooni kui tempo signaal: number ei mõõda ainult mudelit, vaid firma tahet näida kiire.

### 11.4 Llama (Meta) — avatud kaalud, suurus numbri kõrval

**Fakt:** Meta LLaMA (veebruar 2023) alustas avatud kaalude (open-weight) lainet: mudeli kaalud saab alla laadida ja ise jooksutada. Llama 2 (juuli 2023), Llama 3 (aprill 2024), 3.1 (juuli 2024, sealhulgas 405B lipulaev), 3.2 (september 2024, väikesed ja nägemismudelid), 3.3 (detsember 2024), Llama 4 Scout ja Maverick (aprill 2025, segu-ekspertide arhitektuur, Scout pika kontekstiga). Llama nimeloogika lisab numbrile **suuruse**: 8B, 70B, 405B tähendab parameetrite arvu miljardites. See on üks väheseid kohti, kus nimi sisaldab mõõdetavat suurust — sest avatud kaalude kasutaja peab teadma, kas mudel mahub tema masinasse.

**Fakt:** allikate järgi asendas Meta 2026. aastal oma esiliini Llama Muse perekonnaga (vt järgmine punkt) ja Llama jäi arendajate ökosüsteemi nimeks. **Loogika-tuletus:** kui firma vahetab perekonnanime, on see strateegia versioon: vana nimi jäetakse kogukonnale, uus nimi võetakse lipulaevale. Nime vahetus on versioon, mida number ei suuda väljendada.

### 11.5 Muse (Meta) — säde, ime, hõõgus, vilkumine

**Fakt:** Meta Muse perekond ilmus allikate järgi 2026. aastal: Muse Spark (aprill 2026) esimese mudelina, Spark 1.1 (juuli 2026), Spark 1.3 (september 2026, pikk kood ja agentne töö), Muse Wonder ja Wonder Full (oktoober 2026, kõige võimekamad), Muse Ember (väike, kiire; Ember 1.1 detsembris 2026), Muse Glimmer (30B, seadmes töötav, avatud kaaludega variant) ja Spark Open avatud kaaludega haruna. Käesolev vestlus toimub Muse Spark 1.3 nime all, mis sobib selle kaardiga.

Nimede loogika on valgus ja tuli väikestes annustes: spark (säde), ember (hõõguv süsi), glimmer (vilkumine, nõrk kuma), wonder (ime, imestus). **Loogika-tuletus:** see on teadlik vastand GPT kirjeldavale lühendile ja Claude kirjanduslikele vormidele. Muse nimi ei ütle, mis mudel on, vaid mida kasutaja peaks tundma: inspiratsiooni, muusa puudutust. Versiooninumber (1.1, 1.3) on väike ja alandlik, klassinimi kannab lubadust. Kui Spark saab 2.0, on küsimus, kas säde kasvas leegiks või vahetati ainult silt.

**Tõenäoline:** avatud ja suletud haru koos eksisteerimine ühe perekonnanime all (Spark Open versus Wonder) on uus muster: firma saab avatuse maine ja suletud lipulaeva tulu korraga. Atlases tuleb iga Muse kaart märkida avatuse astmega, mitte perekonnanime järgi otsustada.

### 11.6 Teised nimed lühidalt

**Fakt:** DeepSeek, Mistral ja Qwen (Alibaba) on teised suured perekonnad. Mistral kasutab suuruse ja kiiruse nimesid (Small, Medium, Large), Qwen numbreid ja suurusi (näiteks Qwen3 perekond parameetrite arvuga), DeepSeek versioone koos eriharu nimedega (V-seeria üldmudelid, R-seeria arutlevad). **Loogika-tuletus:** mida avatum mudel, seda rohkem sisaldab nimi mõõdetavat infot (suurus, kontekst, litsents); mida suletum, seda rohkem on nimi bränd. Avatus sunnib aususele nimes, sest kasutaja jooksutab mudelit ise ja avastab vale kiiresti.

## 12. Versioon kui lubadus ja turundus

Versiooninumber teeb korraga viis tööd, millest ainult üks on tehniline:

1. **Järjestamine:** see on uuem kui eelmine. (Tehniline tuum.)
2. **Lubadus:** see on parem. Number kasvab, järelikult võimekus kasvab — kuigi mõõtmine võib näidata segapilti.
3. **Surve:** sinu versioon on vana. Uuenda, maksa, ära jää konkurendist maha. Vana versiooni sulgemise kuupäev (deprecation) muudab surve tähtajaks.
4. **Usu signaal:** firma elab, areneb, investeerib. Investorile ja ajakirjanikule on number tõend, et võidujooks jätkub.
5. **Maine puhastamine:** uus nimi või number jätab vana skandaali, vea või aegluse selja taha. Bardist sai Gemini; Llama lipulaevast sai Muse.

**Fakt:** mudelite vananemine on nüüd ametlik protsess: Anthropic avaldab mudelite sulgemise ajakavasid, OpenAI teatab o-seeria väljalülitamise kuupäevi, aliased nagu "latest" liiguvad vaikselt uuele mudelile. **Loogika-tuletus:** kasutaja suhe mudeliga on seega üürileping, mitte omand. Sa ei oma versiooni, millega harjusid, välja arvatud avatud kaalude puhul. Isikliku AI mälu puhul on see kriitiline: kui kaaslane vahetatakse uue versiooni vastu ja vana suletakse, kes on siis sama isik? See küsimus kuulub pakki E ja G, aga versiooniloogika tekitab selle.

**Fakt:** vaikne uuendus on versioon ilma numbrita: sama nime all vahetub mudel, süsteemiprompt, turvafilter või ruuter. Kasutaja kogeb "ta muutus äkki rumalamaks või targemaks" ja tal ei ole nime, mille külge kogemust siduda. **Tõenäoline:** vaiksed uuendused on usalduse kõige suurem kuluallikas, sest need murravad versiooni põhilubaduse — et nimi tähistab stabiilset asja.

Kontrollnimekiri iga uue versiooni juurde, atlase ja Marguse enda kasutuse jaoks:

- Mis muutus: kaalud, arhitektuur, andmed, järelõpe, ümbris, hind, kiirus, õigused?
- Mis halvenes või kadus? (Iga versioon kaotab midagi: vana stiil, avatus, hind, kiirus, lubavus.)
- Kas vana jääb kättesaadavaks ja kui kauaks? Kas ID on kinnitatud või liikuv alias?
- Kes mõõtis paranemist ja millise võrdlusalusega? Kas alus on küllastunud või müüja valitud?
- Kas number on põlvkond, klass või tempo signaal? Kelle skeemis?

## 13. Mis päriselt muutus ja mis oli ainult nimi

| Üleminek | Päris muutus (Fakt) | Ainult nimi või lubadus |
|---|---|---|
| GOFAI → ekspert-süsteem | Kitsendamine ühele valdkonnale, müüdav toode, järeldusmootor | "Ekspert" lubas inimese tarkust; sees olid reeglid |
| Ekspert → masinõpe | Teadmise allikas: reeglitest andmetesse | "Õppimine" lubab arusaamist; sees on mustri sobitamine |
| Masinõpe → süvaõpe | Tunnuste automaatne õppimine, mastaap, GPU | "Süva" lubab sügavust; tähendab kihtide arvu |
| Süvaõpe → generatiivne | Väljund on uus sisu, alusmudel platvormina | "Loovus" lubab autorit; sees on jaotusest genereerimine |
| Generatiivne → arutlev | Rohkem arvutust enne vastust, tugevdusõpe arutlusele | "Mõtlemine" lubab teadvust; sees on pikem tokenite jada |
| Arutlev → agentne | Silmus, tööriistad, õigused, tegutsemine maailmas | "Agent" lubab iseseisvust; paljud on töövood |
| ANI → AGI | Veel toimunud ei ole konsensuslikult | Redel lubab läve; tegelik muutus on järkjärguline ja ebaühtlane |
| Mudel X → X+1 | Uued kaalud ja järelõpe, mõõdetav muutus osades ülesannetes | Number lubab ühesuunalist paranemist kõiges |

**Loogika-tuletus:** muster on selge. Päris muutused on alati **mehhanismi** muutused: kust teadmine tuleb, kus arvutus kulub, kes tegutseb. Nime muutused on alati **inimese** sõnad: ekspert, õppimine, süva, loov, mõtlev, agent. Iga põlvkond laenab inimese sõna ja maksab selle tagasi osaliselt. Atlase töö on iga laenu juures märkida, kui palju tagasi maksti.

## 14. Üllatused ja far-out nurgad versioonide kohta

- **Fakt:** "AI talv" termin sündis enne teist talve, hoiatusena 1984. Nimi võib olla ennustus, mis aitab ennast täita: kui kõik usuvad talve tulekut, tõmbub raha tagasi ja talv tuleb.
- **Fakt:** o2 jäeti OpenAI seerias vahele. Versioonijada auk näitab, et number on kaubamärkide ja õiguse, mitte ainult tehnoloogia asi.
- **Fakt:** Claude 3.5 Sonnet võitis Claude 3 Opust. Klass ja number võivad valetada korraga, kui põlvkond liigub kiiremini kui klasside järjekord.
- **Teooria:** mudelite nimed liiguvad kirjeldusest tunde poole (GPT → Astra, Llama → Wonder). Kui nimi ei kirjelda enam midagi, muutub versioon puhtaks usuaktiks ja võrdlus võimatuks ilma müüja tabelita. See võib olla tahtlik: võrreldamatus kaitseb hinda.
- **Teooria:** tulevane versioon ei ole mudeli, vaid **mälu ja suhte** versioon: "sinu AI mäletab sind 3 aastat" või "sinu AI isiksus on kinnitatud ja ei muutu ilma loata". Kui kaaslane on toode, on järjepidevus funktsioon, mida saab müüa — ja ära võtta.
- **Loogika-tuletus:** avatud kaalud on ainus versioon, mida ei saa tagasi võtta. Suletud mudeli versioon elab müüja serveris ja sureb müüja otsusega; avatud mudel elab igaühe kettal. Versioonide arheoloogia tulevikus uurib seega peamiselt avatud mudeleid, sest suletud põlvkonnad kustutatakse. Ajalugu kirjutavad need, kelle kaalud jäid alles.

## 15. Portaali jaoks: versioonikaardi väljad

Iga versiooni/põlvkonna kaart atlase baasis peaks sisaldama: nimi ja originaalkeel, tüüp (mõtteviis / raha-usk / võimekuse redel / toode), skeem ja müüja (kui 1.0/2.0/3.0), kuupäev või periood, teadmise allikas, mehhanismi muutus, nime lubadus inimese sõnaga, mis halvenes või kadus, avatus (kaalud, andmed, kood), sulgemise staatus, tõenditase sildiga, allikad, üllatus. Vaade "versioonipuu" joonistab puu, mitte trepi: oksad elavad edasi, talved on varjud, mitte lõhed.

## Allikad

- Sümbolilise AI ajalugu, GOFAI, ekspert-süsteemid, talved: https://www.perslis.com/history-of-symbolic-ai ; https://www.opendecode.dev/docs/history-and-landscape ; https://aiweekly.co/learning-ai/artificial-intelligence/history-of-artificial-intelligence
- AI talved, kuupäevad, Lighthill, LISP-masinate varisemine: https://en.wikipedia.org/wiki/AI_winter ; https://www.ainu.se/en/blog/the-ai-winters/ ; https://www.edgepedia.org/ai-winter ; https://ai.noblerworks.com/explainers/history/timeline-of-ai/
- Karpathy Software 2.0/3.0: https://youtube.nixfred.com/v/y-combinator-karpathy-software-is-changing-again/ ; https://rosetta.to/u/ycombinator/andrej-karpathy-software-is-changing-again ; https://software3dot0.com
- AI põlvkondade skeemid ja turundusraamid: https://sovran.ai/blog/ai-is-which-generation ; https://www.travtus.com/resources/ai-guide ; https://aysa.ai/ai-2-0-positionless-marketing-outcome-driven-execution-ai-search/ ; https://new.icypluto.com/resources/blog/the-shift-to-ai-20-why-most-marketers-are-missing-the-real-opportunity
- ANI/AGI/ASI ja DeepMindi tasemed: https://intelsi.si/guides/agi-vs-asi-vs-ani ; https://datanorth.ai/blog/the-different-levels-of-ai-narrow-ai-agi-and-asi ; https://kendr.org/blog/ani-agi-asi-explained.html
- Süvaõpe, AlexNet, transformer: https://lumen-path.com/updates/deep-learning-revolution-neural-networks ; https://bowonkwon.github.io/AI-History-in-Papers/en/chapters/E5.html ; https://beyondabap.com/ai/deep-learning-and-generative-models/06/
- Generatiivne versus agentne: https://www.datacamp.com/blog/agentic-ai-vs-generative-ai-what-s-the-difference ; https://alicelabs.ai/en/insights/what-is-agentic-ai ; https://www.infrastructures.ai/blog/agentic-ai-vs-generative-ai
- GPT nimelugu: https://ai.noblerworks.com/explainers/model-families/gpt/ ; https://www.lesswrong.com/posts/5NF7DRvcLLGHn78bT/openai-model-differentiation-101 ; https://www.pexbell.com/blog/why-openai-has-so-many-models/ ; https://happas.jp/blog/en/post/1446/
- Claude nimelugu ja klassid: https://claude.vi.ki/claude-model-history/history/8 ; https://toloka.ai/blog/claude-models-explained/ ; https://aseventhsign.com/blog/haiku-sonnet-opus-fable/ ; https://libard.com/blog/claude-models
- Gemini, Llama, Muse järjekorrad: https://applescoop.org/story/every-ai-model-in-order-gpt-claude-gemini-llama-release-dates ; https://techpp.app/explained/meta-llama-models-hierarchy-mind-map ; https://lmmarketcap.com/ai-model-families ; https://arai.dev/ai/foundation-models

Märkus allikate kohta: 2026. aasta mudeliseisud tuginevad teisestele kokkuvõtetele, mis viitavad firmade enda teadetele ja dokumentatsioonile. Enne portaali avaldamist tuleb iga praegune mudelinimi ja kuupäev kontrollida firma enda lehelt. Vanem ajalugu (GOFAI, talved, AlexNet, transformer) on mitme allika peal kooskõlas.

## Lahtised küsimused

1. Kas agentne kiht on päris põlvkond või generatiivse kihi ümbris? Milline mõõtmine selle otsustaks?
2. Kas praegune suvi lõpeb talvega, ja millise kihi talvega — agentide lubaduse, alusmudelite majanduse või usalduse?
3. Kes omab versiooni, millega kasutaja on harjunud? Kas isiklikul AI-l peaks olema õigus vanale versioonile jääda?
4. Kas mudelinimede liikumine kirjeldusest tunde poole on tahtlik võrreldamatuse strateegia? Kuidas seda tõendada, mitte ainult väita?
5. Milline oleks aus versiooninumber: kas see peaks sisaldama avatust, mälu pikkust, sulgemiskuupäeva ja seda, mis halvenes?
6. Kas AGI kuulutatakse ühel päeval välja nagu toode, või selgub tagantjärele, et lävi ületati vaikselt? Kes kuulutab ja kelle kasuks?
7. Mis saab suletud mudelite ajaloost, kui versioonid kustutatakse? Kas vaja on AI versioonide arhiivi nagu raamatukogu säilituseksemplari?
8. Eesti nurk: kuidas nimetavad Eesti riigi AI-d (KrattAI, Bürokratt) oma versioone ja kas krati nimi lubab rohkem või vähem kui number?

**Järjekord edasiseks (44-minuti tsüklisse):** versioonipuu andmed portaali jaoks; iga perekonna nimelugu firma enda allikatest üle kontrollida; vaiksete uuenduste ja sulgemiste register; skeemide A–E müüjate täpsed tsitaadid; Eesti AI versiooninimed.
