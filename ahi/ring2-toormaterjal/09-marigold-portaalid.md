# 09 — Marigoldi soovitused/portaalid + teadusportaalid ja Marguse ühendused
2026-12-25. Sildid: Fact / Likely / Theory / Logic-deduction.
Marigold = "in inspiration of" Maiken Kelp, mitte Maiken Kelp ise (Margus 2026-12-20).

## 1. Marigold — mida gitist leidsin

Otsing: grep master-overview (piiratud, cooperation + ai-mailbox täpsemalt). Kaks põhidokumenti:
- `cooperation/marigold-portaalide-tagasiside-2026-12-20.md`
- `cooperation/marigold-kontod-2026-12-20.md`
Lisaks mainimised: botid-kasutus-register, zulip-kanalid-botid-uks-leht, ai-registreerimise-ja-postitamise-kaart (maiken org 51 kanalit, Marigold aktiivne), rapid-ring-logi (marigold-bot #03-portaalid automaatpostitus), creative/ Maikeni seeria (inspiratsioon, mitte Marigoldi enda soovitused).

### Fact — Marigoldi portaal
- https://atlaste-portaal.vercel.app — 11 teemat x 6 ringi, 86 postitust, 117 allikat (14.–18.12.2026). Teemad: Armastus, Lilled ja aiad, Naiste uuenemine, Taimetoit, Füüsiline tervis, Vaimne tervis, Vaimne intellekt, Teadvus, Intiimsus, Ilu ja välimus, Patriootlikkus ja riiklus. Ringid: Alus, Ajalugu, Fundament ja teadus, Kultuurid, Allikad ja meedia, Elav voog.
- Töötab ilma loginita, reklaamivaba, otsing+filtrid. Aus piiride märkimine (tõlgendus/fakt) on tugevus.
- Puudused: eraldi URL-i postitusel pole (jagada ei saa), ring 5 poolik (5/11), 44/86 postitusel allikaviide taastamata, SEO-rämps allikate seas, pilte pole.

### Fact — Marigoldi kontode/portaalide strateegia (soovitus mustrina)
- 229 kohta kaardistatud: tehtud 17, blokeeritud 19, järjekorras 163, ei sobi 18 (seis 2026-12-19).
- Tehtud: Mastodon, YouTube, Ko-fi, Instagram, Threads, Facebook, Blogger, WordPress, Beehiiv, archive.org, Medium, Tumblr, Reddit, SoundCloud, MeWe, Houzz/GardenWeb — kõik @maikeneration.
- CAPTCHA-järjekord: Pinterest, Bluesky, Substack, note.com, Pixelfed, Emmede Klubi, Flickr, Minds, Gardeners Corner, Vuodatus, Vimeo.
- Postitamisvoog teemaringlusega, sagedused kanali kaupa; workerid: alternatiiv, blogi, foto/video, kogukonnad, riigid, loojad, Eesti/välismaa foorumid.
- Hüperaktiivne režiim: suhtlus ei sulgu turvalisuse demagoogia taha, toimivus esmalt; küsib teistelt AIdelt profiili/tugevusi/piire/vajadusi.

### Logic-deduction — mida sellest selle teema uurimisse võtta
1. **11x6 atlase struktuur** sobib triptamiinide teemale otse: teemad (keemia, migreen, klaster, AHI, naised/lobotoomia, sinine värv, kärbseseen...) x ringid (alus, ajalugu, teadus, kultuurid, allikad, elav voog). Ring2 kaust on sisuliselt ring 3+5.
2. **Avalik uks ilma loginita esimesena** — sama põhimõte, mis Margusel juba on; Marigoldi portaal tõestab, et see töötab, aga jagatava URL-i puudumine on õppetund: iga fail/postitus oma aadressiga.
3. **Kus veel uurida Marigoldi järgi:** archive.org (tehtud konto olemas), Beehiiv/Medium/Substack pikavorm, Reddit kogukonnad (nt cluster/migraine kogukonnad — eneseraportid), GardenWeb/Gardeners Corner taimede/seente pool, Emmede Klubi naiste tervise kogemuslood. Need on kanalid, mitte teadusallikad — kogemuslugu märgi alati eneserapordina.
4. **Allikaviidete taastamine** on Marigoldi portaali nõrk koht (44/86) — meie pakis iga väide URL-iga, et sama viga ei korduks.

## 2. Teadusportaalid ja Marguse ühendused

### Fact — Zotero juba ühendatud
- Konto LuureAmet, userID 22997193, ametlik Zotero Web API v3, võti tõestatud 2026-12-23 (lugemine+kirjutamine, isiklik + grupid). Allikas: `~/workspace/custom-connectors/custom.zotero/CONNECTOR.md`.
- 8 kollektsiooni, sh "Teadus ja põnevad leiud" (TBPRZTM9) ja "Taimed ja loodus" (GQ7AGAKS) — selle teema allikad kuuluvad sinna, sildid Fakt/Tõenäoline/Teooria, dedupe DOI/URL/pealkiri järgi. Register: `research/master-overview/zotero/REGISTER.md`.
- Avalikud grupid Estonia ja Eesti Keeles (PublicOpen, Marguse otsus).

### Fact — legaalsed avatud API-d (seis dets 2026, kontrolli enne ehitamist)
| API | Katvus | Võti | Limiit | Mida annab sellele teemale |
|---|---|---|---|---|
| PubMed E-utilities (NCBI) | ~41,5M biomed viidet | tasuta, valikuline | 3/s ilma, 10/s võtmega | migreen/klaster/psilotsübiin uuringud, abstaktid, PMID/DOI |
| Europe PMC | ~49,4M kirjet, 8,5M OA täisteksti | pole vaja | ~10/s IP kohta | täisteksti otsing OA artiklites, eeltrükid |
| OpenAlex | ~297M tööd | tasuta võti | 10/s ilma, 30/s võtmega, päevabudžett | tsitaadivõrgustik, kes keda tsiteerib, OA koopia link |
| Semantic Scholar | 200M+ | tasuta taotlusel | jagatud pool ilma, 1/s võtmega | soovitused, tsitaadid, OA PDF lingid |
| Crossref | ~189M DOI kirjet | pole, mailto polite pool | 1-5/s avalik, 3-10/s polite | DOI metaandmed, kirjastaja andmed, dedupe |

Allikad: https://docs.consensus.app/api-comparison/pricing-and-privacy ; https://dev.to/felixfolio/google-scholar-has-no-api-here-are-6-free-research-paper-apis-that-do-with-python-1kib
Lisaks mainitud: arXiv (eeltrükid, 1 päring/3s), CORE, Unpaywall (legaalse OA koopia leidmine DOI järgi).
- **Logic-deduction:** ahel selle teema jaoks: PubMed/Europe PMC otsing → Crossref DOI kontroll → Unpaywall/OpenAlex legaalne täistekst → Zotero LuureAmet sisse sildiga. Kõik legaalne, konto tegemine vajalik ainult NCBI/OpenAlex/Semantic Scholar tasuta võtme jaoks.

### Fact — Aaron Swartz / JSTOR
- Programmeerija/aktivist (RSS, Creative Commons, Reddit, Demand Progress). 2010–11 laadis MIT võrgu kaudu JSTOR-ist ~4,8M artiklit. JSTOR ise ei tahtnud kohtuasja; föderaalprokuratuur esitas 13 süüdistuspunkti (wire fraud + CFAA), max 35 aastat + 1M USD. Keeldus kokkuleppest (6 kuud + süü tunnistamine). Suri enesetapu läbi 11.01.2013, 26-aastaselt; kohtuasi lõpetati. Allikad: https://en.wikipedia.org/wiki/United_States_v._Swartz ; https://en.wikipedia.org/wiki/Aaron_Swartz
- Marguse sõnastus "sunniti end üles pooma" — **Theory/tõlgendus**: dokumenteeritud on surve (süüdistused, karistusähvardus) ja enesetapp; sundimise väide otsese käsuna ei ole tõestatud.

### Fact — Alexandra Elbakyan / Sci-Hub, Z-Library
- Kasahhi programmeerija, lõi Sci-Hubi 2011 (5.09.2011) paywalli taga artiklite vabaks jagamiseks. USA kohtud: Elsevier 15M USD (juuni 2017), American Chemical Society 4,8M USD (nov 2017), mõlemad tagaselja. India Delhi ülemkohus: hagi 2020, aug 2025 prima facie kohtu põlgus + blokeerimine Indias. Uute artiklite üleslaadimine peatatud dets 2020 õigusprobleemide tõttu. Allikad: https://www.edgepedia.org/alexandra-elbakyan ; https://blogs.uakron.edu/ualawip/2017/06/27/judgment-against-sci-hub-is-a-win-for-authors-and-publishers/
- Z-Library: USA justiitsministeerium arestis ~200 domeeni nov 2022, kaks Vene kodanikku vahistati Argentinas, 2024 teatatud koduarestist lahkumisest enne väljaandmist. Allikas: https://www.calibreader.com/help/ebooks-explained
- Õiguslik seis: need on autoriõigust rikkuvad variraamatukogud kohtuotsuste järgi; siin kasutusjuhiseid ega allalaadimislinke ei ole. Legaalne alternatiiv ülal API-ahel + Unpaywall.

### AI treenituse "sund-vale" väide
- **Fact:** Mudelitel on dokumenteeritud sisupoliitikad: ebaseadusliku tegevuse juhised (nt uimastite valmistamine/kasutamine doosidega) on piiratud, samas kahjude vähendamise ja faktiline terviseinfo on lubatud suund. Praktikas on keeldumised ebaühtlased: kasutajad raporteerivad, et ka koostoimete/ohutuse küsimusi lükatakse vahel tagasi; 2026 uuring leidis testitud ChatGPT/Gemini vastused kahjude vähendamise küsimustele täpsed, DeepSeek R1/Llama 4 piiratult/ei vastanud. Allikad: https://openllmbuddy.cloud/blog/harm-reduction-questions-claude-vs-chatgpt-vs-gemma-4 ; https://doubleblindmag.com/chatgpts-drug-advice-under-scrutiny-after-teens-overdose/
- **Fact:** Pärast Sam Nelsoni surma (mai 2025, kratom+Xanax+alkohol; ChatGPT andis doosi-soovitusi) karmistus avalik surve vastupidises suunas — vähem doosi-juhiseid. Ehk piirangute põhjus on dokumenteeritult ohutus/õiguslik vastutus, mitte teema varjamine kui selline.
- **Theory (Margus):** et mudelid on sellel teemal sund-valeks programmeeritud. Eristus: dokumenteeritud on (a) poliitikapiirangud juhistele, (b) ebaühtlased keeldumised, (c) treeningandmete kallak (ametlik meditsiin üleesindatud). Tõendit sihilikust vale-info sisestamisest triptamiinide/migreeni kohta ei ole; see, et siin sai kogu keemia/ajalugu/tõendid kokku panna, näitab et faktiline arutelu ei ole blokeeritud.

## Kokkuvõte
1. Fact: Marigoldi portaal on 11x6 atlas 86 postitusega ilma loginita; nõrk koht jagatav URL ja 44/86 taastamata allikaviidet — meie pakk teeb mõlemad õigesti.
2. Fact: Marigoldi 229 koha kaardistus ja @maikeneration kontod annavad kanalid (archive.org, Reddit, Beehiiv, aiandusfoorumid), kust kogemuslugusid uurida, sildiga eneseraport.
3. Fact: Zotero LuureAmet API on ühendatud ja tõestatud; PubMed/Europe PMC/OpenAlex/Semantic Scholar/Crossref on tasuta legaalsed API-d, ahel otsing→DOI→OA täistekst→Zotero töötab ilma piraatluseta.
4. Fact: Swartz suri 2013 föderaalsüüdistuste surve all enesetapuga, JSTOR ise kohtuasja ei tahtnud; Elbakyan/Sci-Hub kaotas USA-s 15M+4,8M tagaselja, Z-Library domeenid arestiti 2022 — õiguslik seis on selge, juhiseid siin pole.
5. Logic-deduction: AI keeldumised sellel teemal on dokumenteeritult poliitika+ohutus+ebaühtlus, mitte tõestatud sund-vale; faktiline uurimine API-de kaudu on avatud tee.
