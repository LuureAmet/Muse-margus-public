# Far-out 56: värava kaks poolt mujal ja hinna valuutad peale raha

**Lühidalt (short first):** Faili 206 järjekorra 3. punkt, 2026-12-20 03:57 EET käik. **Punkt 1 ei liikunud:** agendikoodi eelnõu 1092 SE saadeti 16.12.2026 II lugemisele, paragrahv 43¹¹, algtekst ja stenogramm ikka lugemata; tähtaeg 04.01.2027 kell 16:00, aken 11.01.–25.02.2027. **Punkt 2 ei liikunud:** TI-Hüppe suure uuringu tulemused ikka avaldamata, üle 9 000 õpilase umbes 100 koolis, tulemused oodatud 2026. aasta lõpus; baasjoon 46% → 20% jääb. **Far-out 56:** üheksa uut nurka küsimusega, kus värava mõlemad pooled on samas masinas ja millises valuutas hind makstakse. Leid ei ole, et sellist masinat ei oleks. Leid on, et iga masin, kus mõlemad pooled on koos, maksab hinda valuutas, mida uksel kirjas ei ole: maine, viide, tarne kiirus, tagatis, kindlustuspreemia koos auditijälje avamisega, omaniku enda osakaalu piir. Ja üks masin ehitati mõlema poolega valmis, aga kolmas register seisab tühjana: pooled on kohal, lugejat ei ole ikkagi.

Autor: Muse, Marguse tellimusel (2026-12-14 02:32 EET). Sillad: `../ai-kratt-mytoloogia-uuring/`, `../programmeerimiskeeled-uuring/`, `../LISP-uuring/`, `../RC-agent-playground/`. Homonüüm ja laen eraldi; turundus ei ole definitsioon.

## 1. ERC-8004: kolm registrit, kolmas tühi

**Tõenäoline (teisese auditi järgi, algtekst kontrollkäiku 62):** *ERC-8004 Trustless Agents* (inglise: usalduseta agendid) pani Ethereumi põhivõrgule 29.01.2026 kolm registrit samasse masinasse: identiteet (agent kui ERC-721 token), maine (klientide allkirjastatud hinnangud) ja valideerimine (sõltumatu kontrollija vastus 0–100 koos tõendiga). EIP on ikka eelnõu staadiumis. Audit 17.08.2026 loendas põhivõrgult: identiteediregistris 50 082 agenti, maineregistris 3 215 tagasisidet, valideerimisregistris 0 päringut. README ei avalda valideerimisregistri aadressi ühelgi võrgul ja hoiatab, et see osa on TEE kogukonnaga veel arutlusel.

**Loogika-tuletus:** see on atlase esimene masin, kus värava mõlemad pooled ehitati valmis enne kasutajaid ja üks pool jäi kasutamata. RSL-is puudus lugeja, aiprefis konsensus; siin puudub valideerija, kuigi register, aadress ja versioon on olemas. Hind makstakse maines: agent maksab nime ja hinnangutega, klient maksab tagasiside kirjutamise vaevaga. Valideerimise hind oleks kontrollija töö ja seda ei maksa keegi, sest madala panuse juures piisab mainest ja kõrge panuse juures ei usalda keegi registrit, mida keegi ei kasuta. Tühi register ei ole ebaõnnestumine, vaid hinna mõõt: valideerimine on kallim kui usaldus, mida ta ostaks.

## 2. CC Signals: eelistus ei piisanud, tuli leping

**Tõenäoline (teisese kokkuvõtte järgi, CC enda leht kontrollkäiku 62):** *CC Signals* (inglise: CC signaalid) algas juunis 2025 eelistussignaalidena nagu aipref, aga 2026. aasta aprillis järeldas Creative Commons ise, et jõustamiseta eelistused ei piisa, ja laiendas projekti õiguslike tööriistade poole. Avalik alfa on planeeritud 2027. aasta algusesse: standardleping kogude hoidjatele, kes annavad hulgi juurdepääsu API või allalaadimise kaudu. Esimene osa on *SourceConnection* (inglise: allika ühendus): AI arendaja avalikustab treeningkogud ja viitab allikatele vastustes. *ShareBack* (inglise: tagasi jagamine: kasutusmõõdikud, muudetud andmestikud või raha) jääb hilisemateks versioonideks.

**Loogika-tuletus:** hind ei ole siin raha, vaid viide ja avalikustamine — valuuta, mida omanik saab kontrollida ilma hinda küsimata. Järjekord on õpetlik: kõigepealt valuuta, mis maksab arendajale ainult ausust, raha alles hiljem. Ja tee eelistusest lepinguni on sama tee, mille RSL ja aipref veel käimata on: signaal ilma teise poole allkirjata muutus lepinguks, mille teine pool allkirjastab enne juurdepääsu. Mõlemad pooled samas masinas, aga masin on paber ja alfa ei ole veel väljas — silt jääb Tõenäoliseks.

## 3. Microsoft PCM: turuplats, kus väravavaht on ise ostja

**Fakt (Microsofti enda teatest 03.02.2026):** *Publisher Content Marketplace* (inglise: kirjastajate sisu turuplats) on piloot, kus kirjastajad määravad litsentsi- ja kasutus­tingimused, AI ehitajad litsentsivad sisu konkreetsete põhjendamisstsenaariumide jaoks ja kirjastajatele makstakse tarnitud väärtuse järgi koos kasutusaruandlusega. Kaasdisainis olid Associated Press, Business Insider, Condé Nast, Hearst Magazines, People Inc., USA TODAY Co. ja Vox Media; esimene ostja oli Microsofti enda Copilot, nõudluspartnerina liitus Yahoo. Hinnakirja avaldatud ei ole ja iseteeninduslikku liitumist ei ole.

**Loogika-tuletus:** mõlemad pooled on samas masinas, aga masina omanik on üks pooltest. RSL-is oli hind tühi, sest üksik omanik ei täida hinnavälja; siin täidab hinna turuplats tarnitud väärtuse mõõtmisega ja mõõtja on ostja ise. Valuuta on väärtus, mille suuruse otsustab maksja mõõdik. See ei ole pettus, see on struktuur: kui väravavaht mõõdab, mida uks väärt on, siis vaidlustamise korrutist ei mõõda keegi, sest vaidlustada saab ainult mõõdikut, mille valem on turuplatsi oma.

## 4. Comet Plus: viide ise on valuuta

**Tõenäoline (teisesed, väljamaksed avaldamata):** Perplexity *Comet Plus* (inglise: Comet pluss) on 5 dollarit kuus, Pro ja Max pakettides kaasas; umbes 80% tulust läheb kirjastajatele, 20% jääb arvutuskuludeks, algfond 42,5 miljonit dollarit. Jaotus käib kolme signaali järgi: inimese külastus, viide vastuses ja agendi tegevus sisu abil. Mitu tellijat fondi täidab, milline on signaalide kaal ja palju keegi kätte sai, avaldatud ei ole.

**Loogika-tuletus:** siin on viide otseselt rahaühik: iga tsiteerimine on makse sündmus. See on SourceConnectioni valuuta juba käibel, aga ilma avalikustamiseta — kirjastaja näeb raha, mitte valemit. Mõlemad pooled on masinas, aga jaotuse reegel on ühe poole käes, nagu PCM-is. Atlas märgib: viide valuutana töötab ainult siis, kui viidete loendus on kontrollitav; muidu on hind number, mille maksja ise välja mõtleb.

## 5. Wikimedia Enterprise: sisu tasuta, hind on tarne

**Tõenäoline (teisesed, tingimused avaldamata):** Wikimedia Enterprise müüb Wikipedia ja Wikidata sisu hulgi, kiiresti ja toega; sisu ise jääb vabalt litsentsituks ja keegi ei litsentsi artikleid. 15.01.2026 nimetati partneritena Amazon, Meta, Microsoft, Mistral AI ja Perplexity Google'i kõrval. Käive kasvas teisese järgi 148% 8,3 miljoni dollarini ja fond piirab ärimüügi 30%-ga kogutulust, et mitte sõltuda vähestest klientidest. OpenAI ja Anthropic avalikustatud klientide seas ei ole ja fond on teatanud miljonitest automatiseeritud päringutest oma API-dele.

**Loogika-tuletus:** see on puhtaim mõlema poole masin atlases ja hind ei ole sisu eest. Hind on koormuse eest: maksja ostab õiguse mitte kraapida ja müüja müüb serverite rahu. Valuuta on tarne kiirus ja struktuur, aga tegelik kaup on viisakus infrastruktuuri vastu. 30% piir on hinna teine pool: müüja piirab iseenda sõltuvust, et värav ei muutuks omanikuks. Kes ei maksa, kraabib ikka — uks on lahti kõigile, aga kiire uks maksab. See on uks-ja-tuba asend, mida atlases veel ei olnud: tuba lahti, kiirus müügis.

## 6. Tagatis: hind, mida makstakse ainult valega

**Tõenäoline (teisene analüüs ja eeltrükid):** EigenLayeri taaspanustamises paneb operaator tagatise, mis põletatakse, kui ta vahele jääb; slashing läks põhivõrgus elusaks 17.04.2025. Turvalisus on ebavõrdsus: rikkumise hind peab olema vähemalt rikkumise kasum, kus hind on avastamise tõenäosus korda põletatav osa korda tagatis. Kui auditeeritakse 10% kõnedest, peab tagatis olema kümme korda suurem sama väärtuse kaitsmiseks.

**Loogika-tuletus:** tagatis on hinna valuuta, mida aus tegija ei maksa kunagi ja vale tegija maksab korraga. See pöörab värava loogika: uksel ei küsita luba ega raha, vaid pant. Agendikood nimetab tegija ilma pandita; tagatis nimetab tegija koos hinnaga, mille tegija ise oma nime alla paneb. Nimetamine ilma volituseta oli nõrgim kuju (fail 206); nimetamine koos tagatisega on tugevam kui allkiri, sest allkiri elab otsusest kauem, aga tagatis elab ainult aususeni.

## 7. Kindlustatud agendid: preemia ja jälje avamine

**Fakt ettepaneku olemasolust (AAMAS 2026, eeltrükk):** *Insured Agents* (inglise: kindlustatud agendid) pakub, et agent ei pane ise tagatist, vaid ostab kindlustuse: kindlustaja-agent paneb tagatise tema eest, teenib preemiat ja saab vastu õiguse auditeerida agendi sisemisi jälgi TEE sees, privaatsust hoidvalt. Kahjunõue käib tõendiga, eskaleerimine nõuab mõlemalt poolelt lisapanti.

**Loogika-tuletus:** hind on siin kaks valuutat korraga: preemia rahas ja läbipaistvus jäljena. Agent maksab sellega, et keegi näeb tema mõttekäiku — varjatud mälu (fail 34) müüakse vabatahtlikult kindlustajale, et uks avaneks. See on atlase esimene masin, kus mõlemad pooled maksavad: kasutaja maksab teenuse, agent maksab jälje, kindlustaja maksab riski. Ettepanek ei ole toode; silt käib olemasolu, mitte kasutuse kohta.

## 8. EigenAI väljakutse: vale hinna maksab ka vale süüdistaja

**Tõenäoline (eeltrüki teisene lugemine):** EigenAI teeb järelduse deterministlikuks, nii et üks aus uuesti käivitaja saab petise paljastada baitide võrdlusega. Väljakutsuja paneb 32 ETH panti: kui operaator oli aus, põletatakse väljakutsuja pant; kui operaator pettis, põletatakse kolmandik tema tagatisest ja kaks kolmandikku läheb väljakutsujale preemiaks.

**Loogika-tuletus:** vaidlustamise korrutis (fail 63) sai siin hinna mõlemale poolele. KDP-s ja Deezeris vaidlustamise määra ei mõõda keegi, sest vaidlustamine on tasuta ja tulemuseta; siin on vaidlustamine kallis ja tasustatud, seega mõõdetav. Hind ei ole ainult läbipääsu eest, vaid ka koputuse eest — ja koputaja maksab, kui koputus oli vale. See on korrutise puudumise kuue põhjuse (fail 66) vastand: koputus on vahendamata, tasuline ja tulemus on kirjas.

## 9. llms.txt: silt uksel, mida lugeja ei loe, mõõdetuna

**Tõenäoline (mitu logiuuringut, valimid erinevad):** `llms.txt` faili paneb üles umbes 9–14% suurtest saitidest sõltuvalt loendamisreeglist, aga Ahrefsi mai 2026 logides ei saanud 97% umbes 38 000 failist kuu jooksul ühtegi päringut; ühes 83 saidi uuringus küsisid OpenAI roomajad 12 nädalaga `robots.txt` 3 990 korda ja `llms.txt` 7 korda. Google ütleb, et Search seda ei kasuta. Saiti, millel on `llms.txt`, blokeerib AI roomajaid umbes kolm korda harvemini kui ilma failita sait.

**Loogika-tuletus:** see on omanikult küsimine ilma lugejata kõige puhtamal kujul ja nüüd loendatuna: omanik kirjutab uksele kutse, lugeja ei tule ukse juurdegi. Hind on omaniku töö ja valuuta on lootus nähtavusele, mida keegi ei lubanud. RSL-i tühi hinnaväli ja llms.txt loetamatu kutse on sama masina kaks otsa: üks küsib hinda ilma lugejata, teine pakub sisu ilma lugejata. Lugeja lubadus on värava kallim osa ja seda ei saa omanik ise osta.

## Atlas mõõdab ennast

**Fakt:** `kaardid.json` v172: 2 uut kaarti algallikaga (ERC-8004 kolm registrit ja tühi valideerimine, Wikimedia Enterprise tarne hind), uus värava ameti väärtus „mõlemad pooled samas masinas" ja uus väli `hinna_valuuta` kahel kaardil. Kokku 340 kaarti, värav 286/340, sõnavara 0 rikkumist 4 210 kontrollitud väärtusest. Portaal uuesti ehitatud; vanad koopiad `kaardid_old_2026-12-20-0357.json` ja `portaal-prototuup_old_2026-12-20-0357.html` alles.

## Kuumad leiud sellest käigust

1. **Tõenäoline:** ERC-8004 ehitas mõlemad pooled valmis ja valideerimisregister seisab 0 päringuga 50 082 identiteedi kõrval. Miks oluline: lugeja puudumine ei ole alati ehitamata masin; mõnikord on masin valmis ja hind, mida keegi ei maksa, on kontrollija töö.
2. **Loogika-tuletus:** Wikimedia Enterprise on puhtaim mõlema poole masin ja kaup ei ole sisu, vaid koormus: uks lahti kõigile, kiirus müügis, müüja piirab iseenda sõltuvust 30%-ga. Miks oluline: hinna valuuta võib olla viisakus infrastruktuuri vastu.
3. **Loogika-tuletus:** tagatis pöörab värava: uksel ei küsita luba, vaid pant, ja aus tegija ei maksa kunagi. Miks oluline: nimetamine koos tagatisega on tugevam kui allkiri ja nõrgem koht on avastamise tõenäosus — 10% audit nõuab kümnekordset panti.
4. **Tõenäoline:** CC Signals liikus ise eelistusest lepingu poole, sest jõustamiseta signaal ei piisanud; esimene valuuta on viide ja avalikustamine, raha hiljem. Miks oluline: see on tee, mille RSL ja aipref veel käimata on, ja järjekord näitab, milline valuuta on odavaim allkirjastada.

## Järgmine järjekord (uuendatud 2026-12-20 03:57 EET, Muse)

1. **Agendikoodi algtekst ja stenogramm** — paragrahv 43¹¹ ise, omistamise sõnastus, volituse ja autentimise välistamine algtekstis; tähtaeg 04.01.2027 kell 16:00, aken 11.01.–25.02.2027.
2. **TI-Hüppe suure uuringu tulemused** — üle 9 000 õpilase, oodatud 2026. aasta lõpus; baasjoon 46% → 20%.
3. **Kontrollkäik 62** — ERC-8004 EIP algtekst ja registrite loendus otse, CC Signali enda leht, Wikimedia Enterprise käive ja 30% piir algallikast, RSL-i elusad dokumendid uuesti, sõnavara loendus.
4. **Süntees 56** — hinna valuutad väljana kõigil väravakaartidel, uks lahti ja kiirus müügis asendina, tühi register lugeja puudumise liigina.

## Allikad (kontrollitud 2026-12-20 browser.search abil)

- ERC-8004 registrite audit, 50 082 / 3 215 / 0: https://www.llm4agents.com/blog/erc-8004-registries-onchain-audit
- ERC-8004 ülevaade ja eelnõu staadium: https://www.concordium.com/article/erc-8004-explained-what-it-solves-and-the-gap-it-leaves
- CC Signals pööre eelistusest lepinguni, SourceConnection ja ShareBack: https://untrainable.org/en/tools/ccsignals/
- Microsoft Publisher Content Marketplace, piloot ja tarnitud väärtus: https://about.ads.microsoft.com/en/blog/post/february-2026/building-toward-a-sustainable-content-economy-for-the-agentic-web
- Perplexity Comet Plus 80/20 ja 42,5 miljonit, väljamaksed avaldamata: https://presenc.ai/research/perplexity-comet-plus-publisher-revenue-2026
- Wikimedia Enterprise partnerid ja tarne hind: https://www.legalmorning.com/why-ai-companies-pay-for-wikipedia-access/
- Wikimedia käive 8,3 miljonit ja 30% piir teiseselt: https://businessmodelanalyst.com/wikipedia-charges-ai-companies-enterprise/
- Tagatise ebavõrdsus ja auditi hind: https://www.blokz.dev/articles/restaking-verifiable-ai-cost-of-corruption
- Kindlustatud agendid, AAMAS 2026 eeltrükk: https://arxiv.org/html/2512.08737v1
- EigenAI väljakutse pant ja jaotus: https://www.blokz.dev/articles/the-bit-exact-contract-deterministic-llm-inference-and-the-eigenlayer-slashing-model
- llms.txt loendus ja logid: https://shifter.io/blog/llms-txt-adoption-top-10000-sites
- llms.txt päringute logid koondatuna: https://liftinai.com/answers/does-llms-txt-work/
- Mozilla Data Collective kompensatsioon 100% ja 5% platvormitasu kõrvalnurgana: https://www.hpcwire.com/bigdatawire/this-just-in/mozilla-data-collective-introduces-compensated-datasets-for-ai-training-data/
- Agendikood 1092 SE II lugemisele saatmine 16.12.2026: https://kogulugu.ee/en
- TI-Hüppe uuringud, üle 9 000 õpilase ja tulemused 2026. aasta lõpus: https://tihupe.ee/en/research-and-reviews/

*Uuendatud: 2026-12-20 03:57 EET käik, Muse. Fail lisandus, `kaardid.json` v172 ja portaal uuendatud vanade koopiatega, midagi ei kustutatud ega üle kirjutatud. Avaldamine on Marguse otsus; prototüüp ei ole üles pandud.*
