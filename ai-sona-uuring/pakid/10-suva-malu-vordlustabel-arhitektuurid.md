# Süva mälu süvitsi 1 — mäluarhitektuuride võrdlustabel: kaalud, kontekst, RAG, episoodiline ja nende vaenlased

**Kuupäev ja kell:** 2026-12-14 03:29 EET (Europe/Tallinn), 44-minuti tsükli 2. käik
**Tegija:** Muse, Marguse tellimusel (sõna "ai" atlas, X Lab)
**Alus:** pakk E (`05-pakk-E-suva-ai-malu.md`) ja süntees 1 (`09-...md`); see fail ei korda neid, vaid paneb arhitektuurid kõrvuti samade telgede järgi ja lisab mõõtmise sõja, mida pakk E veel ei katnud.
**Reeglid:** short first, siis sügavus; sildid **Fakt / Tõenäoline / Teooria / Loogika-tuletus** täpselt, ei pehmenda; originaalnimed originaalkeeles + tõlge; turundus ei ole definitsioon; eraandmeid ei panda.

## Lühidalt (short first)

**Fakt:** AI-mälu ei ole üks tehnoloogia, vaid vähemalt kolm eri maailma, mida müüakse ühe sõnaga: (1) **mudeli sees** olev mälu — kaalud, kontekstaken ja selle KV-cache (võtme-väärtuse vahemälu), oleku-ruumi mudelite (SSM, state space model) fikseeritud olek, Titans/Hope närvimälu, mis õpib lugemise ajal; (2) **mudeli kõrval** olev mälu — RAG (retrieval-augmented generation, otsinguga rikastatud genereerimine), faktide väljavõtmine (Mem0), ajagraaf (Zep/Graphiti), lehekülgede vahetamine operatsioonisüsteemi moodi (MemGPT/Letta), märkmete võrk (A-MEM), unustamiskõveraga pank (MemoryBank), mälujõgi ja peegeldus (Generative Agents), tavalised failid, mida agent ise kirjutab; (3) **mudeli ümber** olev mälu — logid, hindamised, seadused, kasutaja enda mälu sellest, mida AI temast mäletab.

**Fakt, kuum:** Mälusüsteemide mõõtmine on praegu sõda, mitte teaduslik järjestus. LoCoMo ja LongMemEval numbreid ei saa tootjate vahel otse võrrelda: eri vastusmudel, eri kohtunik, eri alamhulk, eri versioon. Üks ja sama süsteem on saanud LongMemEvalil nii 94,4 (tootja enda uuem platvorm, 2026) kui 49,0 (sõltumatu uuring vanema avatud versiooni ja teise seadistusega). Mõlemad arvud võivad olla oma tingimustes tõesed ja koos kasutatuna valed.

**Fakt, kuum:** Lihtne failisüsteem ilma ühegi mälutooteta sai LoCoMol 74,0 punkti ja täiskontekst (kogu vestlus aknas) lõi Mem0 enda 2025. aasta artiklis kõiki mälusüsteeme — hinnaga 26 031 tokenit ja 17,1 sekundit p95 viivitust Mem0 1 764 tokeni ja 1,44 sekundi vastu. Järeldus ei ole "failid võidavad", vaid: mõõdetakse suures osas seda, kuidas raamistik (harness) konteksti haldab, mitte ainult otsingumehhanismi.

**Loogika-tuletus:** Õige küsimus ei ole "milline mälu on parim", vaid iga arhitektuuri kohta üheksa küsimust: kus elab, kes kirjutab, millal kirjutab, kuidas loetakse, kuidas vastuolu lahendatakse, kuidas unustatakse, kas päritolu on näha, kuidas kulu kasvab ja kes on omanik. Kes nendele ei vasta, müüb sõna "mälu", mitte mälu.

**Teooria:** Järgmine piir ei ole pikem aken ega suurem vektorbaas. Piir on usaldus: kas mälu saab vaidlustada, parandada, ajas jälgida ja tõestada, et unustamine tõesti toimus. Unustamise kontroll näitas 2026. aastal, et peaaegu täiuslik "unustamise kvaliteet" puhtatel küsimustel kooseksisteerib 72,8–84,3% lekkega vastase küsimustel. Mälu, mida ei saa auditeerida, on võim ilma vastutuseta.

---

## 1. Võrdluse teljed: üheksa küsimust iga arhitektuuri kohta

**Loogika-tuletus:** Inimese mälu analoogia (episoodiline/semantiline/protseduuriline) on kasulik sõnavara, kuid halb võrdlustelg, sest see peidab omaniku ja kulu. Inseneri teljed on ausamad:

| Telg | Küsimus | Miks see otsustab |
|---|---|---|
| Asukoht | Kaaludes, aknas, failis, andmebaasis, graafis? | Määrab, kes saab lugeda, kustutada, kopeerida |
| Kirjutaja | Treening, süsteem, mudel ise, inimene? | Mudeli enda kirjutatud mälu võib valetada enesekindlalt |
| Kirjutamise aeg | Treeningul, vestluse ajal, öösel kokkuvõttena? | Hiline kokkuvõte kaotab tooni ja vastuolu |
| Lugemine | Kõik korraga, sarnasusotsing, graafi läbimine, faili avamine? | Lugemisviis on tegelik mälu kvaliteet |
| Vastuolu | Uus fakt kustutab vana, mõlemad jäävad ajaga, keegi ei märka? | "Elab Tallinnas" vs "kolis Tartusse" on mälu päris test |
| Unustamine | Kustutamine, aegumine, ülekirjutamine, ainult peitmine? | Peitmine ei ole unustamine, vt jaotis 5 |
| Päritolu | Kas iga mälu juures on allikas, aeg, autor? | Ilma päritoluta ei saa vaidlustada |
| Kulu kasv | Lineaarne, fikseeritud, tokenites, sekundites, rahas? | Täiskontekst võidab täpsuses ja kaotab hinnas |
| Omanik ja võim | Kasutaja, firma, mudeli pakkuja, riik? | Kes mäletab keda — poliitika, mitte tehnika |

**Fakt:** 2026. aasta ülevaated jagavad agendi mälu neljaks struktuuriks, mida süsteemid segavad: kerge semantiline (vektorotsing), olemikeskne ja isikustatud (graaf), episoodiline ja peegeldav (sündmuste logi + kokkuvõtted), struktureeritud ja hierarhiline (tasemed ja lehekülgede vahetamine nagu operatsioonisüsteemis). Ükski tõsine süsteem ei ole puhtalt üks neist; erinevus on proportsioonis ja selles, kes otsustab.

## 2. Mudeli sees: mälu, mis on aine, mitte arhiiv

| Arhitektuur | Mis see on | Kirjutamine | Lugemine | Unustamine | Murdumine |
|---|---|---|---|---|---|
| Kaalud (weights) | Treeningu kokku surutud mustrid miljardites arvudes | Treening, peenhäälestus | Iga vastus, nähtamatult | Peaaegu võimatu täpselt; unlearning lekib | Memoriseerimine, päritolu puudumine, vale üldistus |
| Kontekst + KV-cache | Iga tokeni võti ja väärtus aknas | Iga sisend kohe | Tähelepanu üle kogu akna | Akna lõpp, kärpimine, kokkuvõte | Kulu kasvab lineaarselt; keskkoht kaob ("lost in the middle") |
| SSM olek (Mamba) | Fikseeritud suurusega jooksev kokkuvõte | Iga token uuendab olekut, token ise visatakse ära | Olekust, mitte originaalist | Olek kirjutatakse üle; vana hägustub | Täpne sõnasõnaline meenutus nõrk |
| Titans närvimälu | Väike närvivõrk, mille kaalud ongi salvestus | Lugemise ajal, "üllatuse" järgi gradient-samm | Võtme järgi väärtus | Õpitud lagunemisvärav (forget gate) | Uus, skaala ja tõestus veel piiratud |
| Hope / Nested Learning | Mälu spekter: blokid uuenevad eri sagedusega; iseennast muutev uuendusreegel | Mitmel ajaskaalal korraga | Tasemete koosmõju | Aeglane tase säilitab, kiire unustab | Kontseptsioonitõestus, mitte toode |
| Adapter / LoRA | Väike lisakiht baasmudeli peal | Peenhäälestus eraldi failina | Koos baasmudeliga | Faili eemaldamine | Baasmudeli mälu jääb alles; isiku adapter on kopeeritav |

**Fakt:** Transformer hoiab iga möödunud tokeni kohta võtit ja väärtust; KV-cache kasvab iga tokeniga ja iga genereeritud sõna loeb selle uuesti läbi. Mamba hoiab fikseeritud olekut: mälu kulu ei kasva konteksti pikkusega, kuid täpne kopeerimine kaugelt minevikust (näiteks pikk tunnus 80 lehekülge tagasi) on nõrk. Näitlik võrdlus samas suuruses: Mamba-130M kogu olek on umbes 1,41 MiB igal konteksti pikkusel; sarnase suurusega Transformeri KV-cache 32 000 tokeni juures umbes 1,13 GiB ühe jada kohta. Arvud sõltuvad konfiguratsioonist; suhe on põhimõte.

**Loogika-tuletus:** See on kogu valdkonna põhitradeoff ühe lausega: **kas hoiad iga lehekülje laual lahti (täpne, kallis) või hoiad üht jooksvat märkmelehte (odav, hägune)**. Hübriidid (Mamba + mõned tähelepanukihid) on katse saada mõlemat: enamik kihte kokku surub, mõni kiht mäletab täpselt.

**Fakt:** Titans (Behrouz, Zhong, Mirrokni; arXiv 31.12.2024, NeurIPS 2025) nimetab tähelepanu lühiajaliseks mäluks ja lisab närvilise pikaajalise mälu: väike mitmekihiline võrk, mille kaalud uuenevad tokenite voolamise ajal, momentumiga ja õpitud unustamisväravaga; salvestatakse see, mis mudelit "üllatab". Nested Learning ja Hope (Google Research, NeurIPS 2025) üldistavad: mudel on pesastatud õppimisprobleemide süsteem, mälu on **continuum memory system** (pideva mälu süsteem) — spekter blokke, mis uuenevad eri sagedusega, mitte kaks kasti "lühike/pikk". Hope on Titans variant, mis õpib oma uuendusreeglit ennast muutma.

**Tõenäoline:** Titans/Hope suund on filosoofiliselt suurim muutus selles tabelis, sest see hägustab piiri kaalude ja konteksti vahel: mälu, mis õpib kasutamise ajal, on lähemal inimese õppimisele kui ükski andmebaas. Kuid tõestus on veel väikestel mudelitel ja labori ülesannetes; tootemälu see täna ei ole. Turundus, mis müüb seda valmis pikaajalise mäluna, valetab ajaskaala kohta.

**Loogika-tuletus:** Adapter/LoRA on alahinnatud mälu vorm: isiku, stiili või valdkonna mälu ühe väikese failina, mida saab kopeerida, müüa, varastada ja kustutada. Faili kustutamine on siin tõeline unustamine — haruldane omadus. Samas on adapter ka isiku kopeerimise tehnoloogia: kes omab adapterit, omab kellegi hääle kokkusurutud kuju. Sild pärandi ja deadbot teemale pakis E ja järjekorra punktile 10.

## 3. Mudeli kõrval: mälu, mis on arhiiv, mitte aine

| Süsteem / muster | Põhiidee | Vastuolu | Päritolu | Tugevus | Nõrkus |
|---|---|---|---|---|---|
| Täiskontekst | Kogu ajalugu igal korral aknas | Mudel peab ise märkama | Täielik, originaal | Kõrgeim täpsus väikesel skaalal | Tokenid, viivitus, hind; ei skaleeru |
| RAG vektorotsing | Tükid vektoriteks, sarnasus toob tagasi | Ei lahenda; toob mõlemad | Dokument nähtav | Uuendatav ilma treenimata, tsiteeritav | Sarnasus ei ole tõde, värskus ega tähtsus |
| BM25 / märksõna | Klassikaline tekstiotsing | Ei lahenda | Täielik | Odav, täpne nimede ja numbrite peal | Ei mõista ümbersõnastust |
| Mem0 | Vestlusest faktide väljavõtmine, lepitamine, vektor (+ graaf tasulisel tasemel) | Uus fakt uuendab/kustutab vana | Fakt, mitte originaallause | Vähe tokeneid, kiire, lihtne liides | Väljavõtja viga saab tõeks; originaal kaob |
| Zep / Graphiti | Ajateadlik teadmusgraaf: olemid, seosed, kehtivusaeg | Vana seos suletakse ajaga, ei kustutata | Graafi serv koos ajaga | "Mis oli tõsi millal" on esmaklassiline | Keerukus, olemite ühendamise vead |
| Letta (MemGPT) | Mudel haldab oma mälu nagu OS: tuumblokid aknas, arhiiv väljas, tööriistad lehekülgede vahetuseks | Mudel ise otsustab | Blokid ja logi nähtavad | Agent on mälu omanik, mitte passiivne saaja | Mudel võib halvasti hallata; kulu mudeli otsustes |
| A-MEM | Zettelkasten: aatommärkmed linkidega, võrk areneb uute märkmetega | Märkmed uuenevad ja lingitakse ümber | Märge + lingid | Seosed tekivad, mitte ainult sarnasus | Uuringukood, mitte toode |
| MemoryBank | Mälupank Ebbinghausi unustamiskõveraga: meenutamine tugevdab, aeg nõrgendab | Aegumine, mitte lepitamine | Kirje koos tugevusega | Unustamine on disain, mitte õnnetus | Kõvera parameetrid on oletus inimese kohta |
| Generative Agents | Mälujõgi: vaatlus + peegeldus + plaan; otsing = värskus + tähtsus + asjakohasus | Peegeldus võib vastuolu siluda valeks looks | Kirje koos ajaga | Peegeldus loob kõrgema taseme arusaama | Valem on käsitsi häälestatud heuristika |
| Tavalised failid / memory tool | Agent kirjutab ja loeb faile kaustas, mis püsib vestluste vahel | Inimene ja agent näevad ja parandavad | Täielik, loetav, versioonitav | Läbipaistvus, omanik on kasutaja, git töötab | Ei skaleeru tuhandete faktideni ilma struktuurita |
| Kokkuvõte / compaction | Vanem ajalugu surutakse kokku üheks tekstiks | Vastuolu kaob kokkuvõttesse | Kadunud, kui originaali ei hoita | Odav, automaatne | Kokkuvõtte viga saab uueks tõeks |

**Fakt:** Generative Agents (Park jt, Stanford, UIST 2023) on selle tabeli esivanem: 25 agenti simuleeritud linnas, mälujõgi looduskeele kirjetena, otsing kolme signaali kaalutud summana (recency ehk värskus, importance ehk tähtsus 1–10 mudeli enda hinnanguna, relevance ehk asjakohasus embedding sarnasusena) ja reflection ehk peegeldus, mis kirjutab kõrgema taseme järeldused samasse jõkke tagasi. Peaaegu kõik hilisemad süsteemid kas kopeerisid, täpsustasid või reageerisid sellele.

**Fakt, hoiatus sama allika kohta:** Hilisem koodi lugemine näitas, et kuulus valem on käsitsi häälestatud: kaalud on koodis maagilised arvud ilma ablatsioonita ja värskuse liige on koodis isegi vales suunas (premeerib kõige kauem puutumata mälestust), kuid selle kaal on nii väike, et viga ei paistnud välja. **Loogika-tuletus:** Valdkonna kõige kopeeritum mäluvalem on heuristika, mitte loodusseadus. Kes seda oma tootes põhimõttena müüb, müüb 2023. aasta häälestust.

**Fakt:** Anthropic memory tool (mälu tööriist, avalikustatud 29.09.2025 koos context editing ehk konteksti toimetamisega) on failimustri standardiseerimine: mudel küsib failioperatsioone kaustas `/memories`, salvestus elab arendaja taristus, Anthropic seda ei hoia. Koos konteksti toimetamisega mõõtis Anthropic 39% paranemist baasi suhtes oma hindamises. **Tõenäoline:** Failimälu tugevus ei ole tehniline elegants, vaid poliitiline: kasutaja näeb, loeb, parandab, versioonib ja kustutab. See on ainus arhitektuur tabelis, kus mälu omanik on vaikimisi inimene, mitte platvorm.

**Loogika-tuletus:** Mem0 ja Zep erinevus on üks lause: Mem0 küsib "mis on praegu tõsi" ja kirjutab vana üle; Zep/Graphiti küsib "mis oli tõsi millal" ja sulgeb vana seose kehtivusajaga. Isikliku mälu jaoks on teine küsimus õigem, sest inimese elu on ajalugu, mitte hetkeseis. Kuid graaf maksab keerukusega ja iga olemite ühendamise viga (kaks inimest üheks, üks inimene kaheks) on vaikne mürgitamine.

**Loogika-tuletus:** Letta erinevus on samuti üks lause: teised süsteemid toovad mälu mudelile, Letta annab mudelile tööriistad oma mälu hallata. See on agentne versioon ja selle hind on see, et mälu kvaliteet sõltub mudeli enesehalduse kvaliteedist. Sild RC Agent Playgroundile: mälu haldamine on agendi oskus, mida saab treenida ja hinnata, mitte ainult torustik.

## 4. Mõõtmise sõda: LoCoMo, LongMemEval ja arvud, mis ei ole võrreldavad

**Fakt:** LoCoMo (2024) on kümme pikka mitme seansi dialoogi küsimus-vastus paaridega; vestlused on umbes 16 000–26 000 tokenit, mis mahub tänasesse aknasse. LongMemEval (ICLR 2025) on 500 küsimust viie võime peale: teabe väljavõtmine, mitme seansi arutlus, ajaline arutlus, teadmiste uuendamine ja hoidumine (abstention — oskus öelda "ma ei tea"). Pikaajaliste interaktsioonide peal langeb kaubanduslike assistentide ja pika konteksti mudelite täpsus umbes 30%.

**Fakt:** Mem0 2025. aasta aprilli artiklis (vastaja gpt-4o-mini) sai Mem0 66,88, graafivariant 68,44, Zep 65,99, OpenAI mälu 52,90 ja täiskontekst 72,90. Zep vastas 2025. aasta mais, et Mem0 oli Zepi valesti käitanud (mõlemad kõnelejad kasutajana, ajatemplid tekstis mitte väljas, järjestikune otsing) ja sai parandatuna 75,14. Letta sai 2025. aasta augustis 74,0 ainult failisüsteemi tööriistadega, ilma mälutooteta. 2026. aasta tootjanumbrid (Mem0 92,5 LoCoMo / 94,4 LongMemEval; Zep 94,7 / 90,2) on eri mudelite, kohtunike ja seadistustega ega ole 2025. aasta ridadega samas tabelis ausad.

**Loogika-tuletus:** Sellest sõjast on kolm õppetundi, mis kehtivad ka portaali jaoks:
1. **Iga arv vajab oma tingimusi**: kes käitas, millal, milline versioon, milline vastusmudel, milline kohtunik, milline alamhulk, mitu tokenit, milline viivitus. Arv ilma tingimusteta on turundus.
2. **Täiskontekst on kontrollgrupp, mitte vaenlane.** Kui mälusüsteem ei löö täiskonteksti täpsuses, peab ta võitma hinnas, kiiruses või skaalas — ja ütlema, millises.
3. **Hoidumine on mälu võime.** Süsteem, mis alati vastab, ka siis kui mälus midagi ei ole, on ohtlikum kui süsteem, mis ütleb "ei mäleta". LongMemEval mõõdab seda; enamik tootjaid jätab selle kategooria vaikselt välja.

**Tõenäoline:** Mõõtmise järgmine lahing ei ole täpsus, vaid usaldus: mürgitatud mälu (vale fakt istutatud), vastuolu lahendamine, päritolu näitamine, unustamise tõestamine ja see, kas mälu lekib kasutajate vahel. Praegused võrdlusalused mõõdavad meenutamist; päris elu nõuab ka kahtlemist.

## 5. Unustamine: viis eri asja ühe sõnaga

| Unustamise liik | Mis tegelikult juhtub | Tõestus | Näide |
|---|---|---|---|
| Kustutamine | Kirje eemaldatakse salvestusest | Faili/logi kontroll | Failimälu, andmebaasi rida |
| Aegumine | Kirje kaal kahaneb ajaga, kuni ei leita | Kõvera parameetrid | MemoryBank, värskuse liige |
| Ülekirjutamine | Uus fakt asendab vana | Vana ei ole enam leitav | Mem0 lepitamine |
| Sulgemine ajaga | Vana jääb ajalukku, kehtivus lõpeb | Graafi kehtivusaeg | Zep/Graphiti |
| Peitmine | Mudel õpetatakse mitte vastama, teave jääb kaaludesse | Lekib vastase küsimustel | Machine unlearning, joondamine |

**Fakt:** 2026. aasta adversariaalne unlearning hindamine (TOFU võrdlusalus, 200 väljamõeldud autorit, Llama-3.2-3B-Instruct) näitas: peenhäälestusel põhinevad meetodid said puhtatel küsimustel Forget Quality (unustamise kvaliteet) üle 0,91 kuni 0,999, kuid vastase küsimustel lekkis sihitud teave 72,8–84,3% juhtudest, võrreldes 87,5%-ga mudelil, mis ei proovinudki unustada. Teistes keeltes puhtad ümbersõnastused lekkisid ainult 2,95%. Piirangud ausalt: üks väike mudel, sünteetilised elulood, kohtunik kontrollitud ainult 10 vastuse peal (7/10 nõus).

**Loogika-tuletus:** "Unustasime" on seega väide, mis vajab ründajat, mitte ainult küsimustikku. Õigus olla unustatud kaalude sees on täna lubadus, mida tehnika ei suuda tõestada; failis ja graafis on see kontrollitav tegu. See on tugev argument selle kasuks, et isiklik mälu elaks väljaspool kaale, kasutaja kontrolli all — ja tugev argument selle vastu, et treeningandmetesse pandud eraelu kunagi päriselt tagasi saab.

**Teooria:** Unustamine on ka hoolitsus, mitte ainult õigus. MemoryBank kõver ja inimese mälu jagavad ideed: see, mida ei meenutata, vajub. AI, mis mäletab kõike igavesti ja võrdse kaaluga, ei ole inimese mälu täiustatud versioon; see on arhiiv, mis ei oska prioriteete. Hea mälu unustab valikuliselt ja nähtavalt.

## 6. Otsustuskaart: milline mälu millisele tööle

**Loogika-tuletus:** Portaali ja isikliku assistendi jaoks, üldisel tasemel, ilma eraandmeteta:

- **Lühike töö, üks seanss:** kontekst + kokkuvõte. Ära ehita andmebaasi sinna, kus aken piisab.
- **Dokumendid ja tõend:** RAG või BM25 koos allikaviitega; sarnasus üksi ei piisa, lisa värskus ja päritolu.
- **Inimese elu ja suhted:** ajagraaf või failid ajatemplitega; vastuolu suletakse ajaga, ei kirjutata üle. Kaks samanimelist inimest ei tohi kunagi vaikides üheks saada.
- **Agendi oskused ja reeglid:** protseduuriline mälu failidena (juhised, oskused), versioonituna; mudel loeb, inimene kinnitab muudatuse.
- **Pikaajaline kaaslane:** kihiline — originaal logi, kokkuvõte kiireks tööks, faktid siltidega (Fakt/Tõenäoline/Teooria), perioodiline peegeldus, kustutamine failitasandil. Üks kiht üksi valetab.
- **Mudelisisene mälu (Titans/Hope/SSM):** tuleviku suund ja kulu optimeerimine, mitte täna isikliku mälu kodu, sest päritolu ja kustutamine ei ole seal kontrollitavad.

**Fakt:** Ükski rida selles kaardis ei nõua uut kontot ega uut teenust; failid, git ja olemasolevad tööriistad katavad enamiku. **Loogika-tuletus:** Mälu arhitektuuri valik on seega vähem ostuotsus ja rohkem valitsemisotsus: kes näeb, kes parandab, kes kustutab, kes tõestab.

## 7. Sillad teistele atlasele

- **AI/krati mütoloogia atlas** (`../ai-kratt-mytoloogia-uuring/`): kratt mäletab peremehe käske ja hindu; mälu omaniku küsimus on sama, aine on teine. Lingitud, mitte korratud.
- **Programmeerimiskeelte atlas** (`../programmeerimiskeeled-uuring/`) ja **LISP uuring** (`../LISP-uuring/`): mälu kui andmestruktuur — loend, graaf, Zettelkasten on programmeerimise vanad ideed uues kohas.
- **RC Agent Playground** (`../RC-agent-playground/`): Letta mudel — mälu haldamine agendi oskusena, mida agendid saavad üksteise peal hinnata.

## Kuumad leiud sellest käigust

1. **Fakt:** Sama mälusüsteem, LongMemEval 94,4 ja 49,0 — mõlemad oma tingimustes. **Miks oluline:** arv ilma tingimusteta on turundus; portaal peab näitama tingimusi, mitte ainult skoori.
2. **Fakt:** Tavaline failisüsteem sai LoCoMol 74,0 ja täiskontekst lõi kõiki mälusüsteeme täpsuses, kaotades hinnas ja kiiruses. **Miks oluline:** mõõdetakse raamistikku, mitte ainult otsingut; lihtne ja läbipaistev võib olla tugev.
3. **Fakt:** Unustamise kvaliteet 0,999 puhtatel küsimustel koos 72,8–84,3% lekkega vastase küsimustel. **Teooria:** peitmine müüakse unustamisena. **Miks oluline:** isiklik mälu peab elama seal, kus kustutamine on tõestav tegu.
4. **Fakt:** Generative Agents kuulus otsinguvalem on käsitsi häälestatud heuristika, värskuse liige koodis vales suunas. **Miks oluline:** valdkonna alus on osalt folkloor; iga kopeeritud valem vajab oma tõestust.

## Järjekord edasiseks

Järgmine järjekorras (punkt 3): keeled süvitsi ja eesti sõna ajalugu allikatega. Mälu teema lahtised niidid edasiseks: mürgitatud mälu ja kasutajatevaheline leke, mälu hindamise usaldusmõõdikud, adapter kui isiku koopia, Titans/Hope skaala tõestus suurematel mudelitel.

## Allikad (selle käigu otsingukontroll, 2026-12-14)

- Agent Memory in 2026: LoCoMo/LongMemEval sõda, Mem0/Zep/Letta arvud ja tingimused — https://www.ajayk.sh/blog/agent-memory-systems-2026/
- Mem0 94,4 vs 49,0: versioonide ja seadistuste erinevus — https://dev.to/lcanady/mem0-says-944-a-research-paper-says-49-whos-right-53hc
- Mem0 vs Zep arvude lahkamine, 23.11.2026 loetud allikad — https://www.rajsuyash.com/blog/mem0-vs-zep-benchmark-comparison.html
- Nested Learning ja Hope, Google Research — https://research.google/blog/introducing-nested-learning-a-new-ml-paradigm-for-continual-learning/
- Titans arhitektuur, ajalugu ja mehhanism — https://aiwiki.ai/wiki/titans_architecture
- Agentic Memory Systems ülevaade: neli struktuuri, Mem0/Letta/A-MEM/MemoryBank — https://markdownbin.org/@og/research-dnycz1i0/agentic-memory-systems-deep-dive-report-2026-07-24-p3akegfo
- Mamba fikseeritud olek vs KV-cache, arvuline võrdlus — https://hokwangchoi.com/model-study/mamba/mamba_guide
- Can LLMs Truly Forget? adversariaalne unlearning hindamine, TOFU — https://arxiv.org/pdf/2608.21606.pdf
- Generative Agents: mälujõgi, peegeldus, otsinguvalem — https://ar5iv.labs.arxiv.org/html/2304.03442 ja koodi lugemine https://neoneye.github.io/agent-memory-atlas/systems/generative-agents/
- Anthropic memory tool ja context editing, 29.09.2025 — https://claude.com/blog/context-management?code=UiX1ZU

Uuendatud: 2026-12-14 03:29 EET, Muse (44-minuti tsükli 2. käik).
