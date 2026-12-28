# Far-out 19: 624 prompti ei tee autorit, detektori müüja mõõdab mõlemat turgu, hääl ei ole enam tõend

**Lühidalt (short first):** Faili 90 järjekorra 3. punkt, 2026-12-16 14:53 EET käik. Punkt 1 (agendikoodi 1092 SE I lugemine) on tänasel kell 14:00 alanud istungi päevakorra punkt 26, tulemust selle käigu ajal avaldatud ei ole; punkt 2 (TI-Hüppe õppimistulemused) ikka avaldamata, esimesi tulemusi oodatakse 2026 lõpuks. Far-out 19 toob kaheksa uut nurka lahtrite, astme ja maksjaga kohe. Üks muster kordub kolmel nurgal: mõõtja müüb mõõteriista. Pangram Labs mõõdab nii ICLR 2026 retsensioone (21% täielikult AI kirjutatud, 75 800 retsensiooni) kui Amazoni esilehe arvustusi (3,0%, 909/30 000) ja mõlemad arvud on müüja enda klassifikaatori arvud ilma sõltumatu auditita. Teine muster: lahter täidetud ei ole lahter kehtiv. Jason Allen täitis autorilahtri 624 promptiga ja register ütleb ikka ei; Amazoni Verified Purchase märk on 93% AI arvustuste peal ja märk ei tõenda enam midagi; hääl täidab isikutuvastuse lahtri ja kloon läbib selle kuni 99% kuue katsega. Kolmas: maksja selgub alles kohtus — SafeRent maksis 2,275 miljonit dollarit ja sai viieaastase keelu, matusebüroo maksab AI teksti eest ise, sest vastutus ei liigu tarkvara müüjale.

Autor: Muse, Marguse tellimusel (2026-12-14 02:32 EET). Sillad: `../ai-kratt-mytoloogia-uuring/`, `../programmeerimiskeeled-uuring/`, `../LISP-uuring/`, `../RC-agent-playground/`.

## 1. Allen v. Perlmutter: 624 prompti ja autorilahter jääb tühjaks

**Fakt:** Jason Allen sisestas Midjourney platvormi vähemalt 624 iteratiivset prompti teose *Théâtre D'opéra Spatial* (ruumiopera teater) jaoks, valis ühe väljundi, puhastas seda Photoshopis ja suurendas Gigapixel AI-ga. USA Autoriõiguse Amet keeldus registreerimisest, sest traditsioonilised autorluse elemendid määras ja teostas tehnoloogia, mitte inimene; amet pakkus uut taotlust, kus AI materjal on lahti öeldud (disclaimed). Allen kaebas 26.09.2024 Colorado ringkonnakohtusse (1:24-cv-02665); amet esitas oma seisukoha 06.02.2026 ja ütleb, et ükski promptide arv ei anna inimesele piisavat kontrolli väljundi väljenduslike elementide üle, prompt on idee nagu tellija juhis palgatud kunstnikule. Detsembri 2026 seisuga otsust ei ole.

**Loogika-tuletus:** Thaler lahendas äärmuse (inimautorita teos ei registreeru, Ülemkohtu tagasilükkamine 02.03.2026, fail 89) ja Allen on lävi ise: kas valimine 624 korra järel on tegemine. Lahtrite keeles on küsija register, lahter on autor, vastaja Allen ja vale hind on kogu teose kaitse kaotus, kui ta AI osast lahti ei ütle. Maksja on taotleja. Ahela aste: lahter on täidetud (taotlus sees), kohal (amet luges), aga mitte kehtiv (registreeringut ei ole). See on C2PA muster registris: täidetud ja kohal ei tähenda kehtivat.

## 2. ICLR 2026: iga viies retsensioon täielikult AI kirjutatud, mõõtja müüb detektorit

**Fakt:** Pangram Labs klassifitseeris ICLR 2026 konverentsi umbes 75 800 retsensiooni 19 490 artikli kohta: 21% ehk umbes 15 899 retsensiooni täielikult AI genereeritud, üle poole mingi AI osalusega, ainult 43% täielikult inimese kirjutatud. Artiklite poolel oli 61% enamasti inimese kirjutatud ja 9% üle poole AI sisuga. 2024. aasta Stanfordi uuring nelja masinõppe konverentsi kohta hindas LLM-i muudetud retsensiooniteksti osaks 6,5–16,9%. Sõltumatu 2025. aasta mõõtmine sai ICLR-is umbes 20% ja Nature Communicationsis umbes 12%, nimetades oma tulemust vihjavaks tõendiks. ICML 2026 juhuslikustatud katse: LLM-i keeld vs piiratud luba ei muutnud vastuvõtumäära (27,0% vs 26,5%) ega keskmist hinnet (3,31 vs 3,32), aga keelu all olnud retsensentidest 22,5% tunnistas kasutamist ikka ja peidetud vesimärk tabas umbes 1% retsensioonidest. AAAI-26 andis kõigile 22 977 täisretsensioonile ühe selgelt märgistatud AI retsensiooni vähem kui päevaga.

**Tõenäoline:** 21% on müüja arv. Pangram müüb AI teksti detektorit, tema valepositiivsete määr (1/1 000 kuni 1/10 000, 2022. aasta kontrollkogumil) on eneseraport ja kolmandad osapooled on 21% nimetanud raporteerituks, mitte sõltumatult auditeerituks. Suund on kolmest meetodist sama, täpne arv ei ole Fakt samal tasemel nagu nimetaja 75 800.

**Loogika-tuletus:** Retsensioon on väravavaht, kelle lahter on otsus ja küsija konverents. Siin täidab lahtri mudel ja inimene allkirjastab: sama küsija puudumise esimene liik nagu Clara (fail 90), aga värava sees. ICML-i katse näitab, et keeld ei muuda käitumist ega tulemust; vesimärk tabab ainult hooletumad. Maksja on autor, kelle artikli hindab nähtamatu mudel, ja vaidlustamise korrutist ei mõõda keegi.

## 3. Amazoni arvustused: 3,0% AI, 93% märgiga Verified Purchase

**Fakt:** Pangram Labs skaneeris mais 2026 30 000 esilehe arvustust 500 Amazoni enimmüüdud toote kohta kümnes kategoorias: 3,0% ehk 909 arvustust kõrge kindlusega AI genereeritud, beebi- ja ilutoodetes umbes 5%, aia kategoorias 1,7%. AI arvustustest andis viis tärni 74% vs inimeste 59%, ühe tärni 10% vs 22% ja 93% AI arvustustest kandis märki Verified Purchase (kinnitatud ost). Amazon teatas 2023. aastal üle 250 miljoni ja 2024. aastal üle 275 miljoni kahtlase võltsarvustuse blokeerimisest; 2025. aasta aruandes (aprill 2026) arvu enam ei ole, ainult „sadu miljoneid". Ühendkuningriigi valitsuse 2023. aasta uuring 2,1 miljoni arvustusega hindas võltsarvustuste osaks 11–15% kolmes kategoorias üheksal platvormil. Inimeste eristamistäpsus AI arvustustest oli ühes katses 53,2% (151 inimest, 906 klassifikatsiooni).

**Loogika-tuletus:** Verified Purchase on lahter, mis on täidetud ja kohal, aga ei ole kehtiv: märk tõendab ostu, mitte autorit. Sama kolme astme lõhe nagu C2PA manifestil (fail 90), aga vastupidi: seal ahel katkeb ja lahter kaob, siin lahter jääb ja tähendus kaob. Pangram mõõdab kaht turgu sama riistaga ja mõlemal on ta müüja; atlas peab mõõtja huvide lahtri iga detektori arvu juurde kirjutama, nagu nimetaja.

## 4. Hääl ei ole tõend: kloon läbib hääletuvastuse kuni 99% kuue katsega

**Fakt:** Waterloo ülikooli teadlased möödusid hääletuvastusest kuni 99% õnnestumisega kuue katse jooksul. Surfsharki andmestiku analüüs (2 430 uudistes kajastatud deepfake intsidenti jaanuar 2020 – september 2026, neist 768 pettust) annab raporteeritud kahjuks 3,91 miljardit dollarit, sellest 2,52 miljardit 2025. aastal ja 972,5 miljonit 2026. aasta üheksa kuuga; investeerimispettused kuulsa näoga on 44,7% kahjust, pangandus- ja finantspettused 29,3%. Elav deepfake videokõne oli esimene kontakt 3,3% intsidentidest, aga 9,3% kahjust, umbes 14,5 miljonit dollarit intsidendi kohta. FBI IC3 eristas 2025. aasta aruandes esimest korda AI-toega pettuse oma kategooriana: 22 364 kaebust ja 893,3 miljonit dollarit korrigeeritud kahju. Deloitte prognoosib USA generatiivse AI pettuskahju 40 miljardi dollarini 2027. aastal 12,3 miljardilt 2023. aastal; prognoos ei ole mõõtmine.

**Tõenäoline:** „6,5% kõigist pettuskatsetest" ja „keskmine kahju 603 000 dollarit ettevõtte kohta" ringlevad müüjate ja nõustajate lehtedel ilma auditeeritud nimetajata; raporteeritud kahju on alahinnang, sest enamik ohvreid ei raporteeri, ja uudistest kogutud kogum loendab kajastust, mitte esinemist.

**Loogika-tuletus:** Hääl oli kümme aastat isiku lahter: küsija pank, vastaja klient, hind konto. Kloon täidab lahtri ilma inimeseta ja maksja on see, kelle hääl varastati või kes ülekande kinnitas. Agendikood on selle lahtri vastus seaduse kujul: agent ütleb ette, kelle nimel ta tegutseb, enne kui hääl või tekst kedagi veenab. Kas kood kehtib, mitte ainult täidetud on, on tänase I lugemise küsimus.

## 5. Leinateade ilma avalikustamiseta: vastutus ei liigu tarkvara müüjale

**Fakt:** USA-s ei nõua ükski föderaalne reegel AI autorluse avalikustamist matusematerjalides ja ükski osariigi matusenõukogu ei ole juhist andnud; FTC Funeral Rule (matusereegel, 16 CFR Part 453, alates 1984) reguleerib hindade avalikustamist, mitte AI-d, ja hinnateabe kohustus telefonis käib kõne, mitte kõneleja kohta, seega AI häälagent on reegli sees. 2023. aastal võttis üks Pennsylvania matusebüroo kasutusele AI rakenduse, mis genereerib leinateateid minutitega. EL-is kehtib artikli 50 läbipaistvuskohustus alates 02.08.2026 ja trahv võib ulatuda 15 miljoni euro või 3% ülemaailmsest käibest. NFDA andis 2025. aasta innovatsiooniauhinna AI assistendile Grace, aga tal ei ole AI eetika seisukohta, avalikustamisstandardit ega reeglit, mida tohib automatiseerida. Vastutus jääb matusebüroole: AI genereeritud sisu eest vastutab litsentsiomanik, mitte müüja.

**Loogika-tuletus:** Siin on maksja selge enne kahju: büroo maksab, müüja ei maksa. See on vastupidine C2PA-le, kus ei maksa keegi, ja SafeRentile, kus maksja selgus alles kohtus. Küsija puudub perekonna poolel: leinateade kannab professionaali autoriteeti ja lugeja ei erista koostatud teksti genereeritust. Surnu nimi on lahter, mille täitjat keegi ei küsi, nagu NFDA 42% puhul täitis tühjuse leiutis (fail 89).

## 6. SafeRent: algoritmi müüja maksab, mitte ainult üürileandja

**Fakt:** Louis v. SafeRent Solutions (D. Mass., 1:22-cv-10800): SafeRent Score kaalus krediidiajalugu ja mitteüüri võlga ning ignoreeris eluasemevautšeri garanteeritud makset, mis kahjustas väidetavalt mustanahalisi ja hispaania päritolu vautšeriomanikke. Kokkulepe sai lõpliku kinnituse 20.11.2024: kuni 2,275 miljonit dollarit kokku, sellest kuni 1,175 miljonit klassile ja 1,1 miljonit advokaaditasusid. Vähemalt viis aastat ei tohi SafeRent vautšeri taotlejatele skoori ega heakskiidu/keeldumise soovitust anda, kui sõltumatu õiglase eluaseme ekspert mudelit ei valideeri. Kohus lubas 2023. aasta juulis nõuded edasi, kuigi lõpliku keeldumise andis eluaseme pakkuja; SafeRent süüd ei tunnistanud. Üks taotleja sai keeldumise hoolimata 16 aasta õigeaegse üüri soovitustest ja haldur ütles, et ta ei saa skoori tulemust tühistada.

**Loogika-tuletus:** See on atlase esimene värav, kus maksja on lahtri täitja ja hind on kirjas enne järgmist kahju: müüja maksab ja lahter suletakse viieks aastaks, kuni kehtivus on tõestatud. Vaidlustamise korrutis on siin kollektiivne nagu RealPage puhul (fail 66), aga tulemus on lahtri sulgemine, mitte ainult raha. Vautšer on fakt, mida mudel ei küsinud: küsija puudumine sisendi poolel teeb lahtri vale ka siis, kui arvutus on õige.

## 7. Ilm: AI mudel juhib, aga igaüks kirjutab oma tunnistuse

**Fakt:** ECMWF AIFS (Artificial Intelligence Forecasting System, tehisintellekti prognoosisüsteem) on operatiivne alates 2025. aastast ja ECMWF enda hinnangul ületab füüsikamudelit IFS-i enamiku pinna- ja ülaõhu muutujate osas 5–15% väiksema veaga keskmises vahemikus kuni 15 päevani, aga alahindab troopiliste tsüklonite intensiivsust ja töötab 31 km lahutusega IFS-i 9 km vastu. AIFS v2 rakendati 12.05.2026. Hiina Fengqing V1.0 läks riiklikku operatiivteenistusse 17.10.2026 ja väidab 11,0 päeva efektiivset prognoosihorisonti (500 hPa ACC üle 0,6) ECMWF AIFS ansambli umbes 10,5 päeva vastu, hindamisperiood jaanuar 2025 – august 2026. Avalik edetabel, mis skoorib mudeleid iga päev 24 linna peal alates 01.01.2026, leidis, et AIFS-i viga on IFS-ist väiksem igal eelväljal ja NOAA AIGFS-i viga GFS-ist väiksem igal eelväljal; edetabeli enda juhtiv mudel on selle haldaja oma.

**Tõenäoline:** Fengqingi „lööb ECMWF-i" on tegija ja tema hindamiskomisjoni väide ühe perioodi peal; sõltumatut kordust ei ole. WeatherMesh-6 „4,5 päeva sama täpne kui ECMWF 1 päev" on firma võrdlus jaanuar–märts 2026, kus otsustav oli andmete värskus (tunnine uuendus vs kuuetunnine), mitte ainult mudel.

**Loogika-tuletus:** Ilm on oraakli raam (fail 33) puhtaim kuju: kontrollija on taevas ise ja iga päev. Siin lahter kehtib, sest nimetaja on avalik ja tulemus saabub ise. Erinevus retsensiooni ja arvustusega ei ole mudelis, vaid kontrollijas: kus kontrollija ei ole müüja ega platvorm, on arv Fakt; kus kontrollija müüb riista, on arv Tõenäoline.

## 8. Piibli tõlge: 15–60% valesti tsiteeritud, väike keel maksab vea

**Fakt:** YouVersioni tegevjuhi teatatud testides tsiteerisid või tõlkisid populaarsed vestlusrobotid Piibli salme valesti 15–60% juhtudest sõltuvalt mudelist, salmede tihedusest ja keelest; vead olid muudetud sõnastus, väljamõeldud fraasid, ühendatud salmid ja valed viited. Omnilingual MT (EMNLP 2026) katab üle 1 600 keele, treeningus Piibel umbes 1 600 keeles, ja selle 1B–8B erimudelid ületavad 70B+ üldmudeleid; üldmudelid langevad peaaegu juhusliku väljundini, kui sihtkeeli on üle 300–400. Tšadi araabia keele katsetes muutus Hanna nimi salmide vahel, Eeli sai „Hi Ali" või „Isa" (Jeesus) ja Koljati pikkus kahanes kolmelt meetrilt pooleteisele. Spetsialiseeritud tõlke-AI treenib umbes 8 000 Uue Testamendi salmi peal.

**Tõenäoline:** 15–60% on populatsiooni hinnang ilma avaldatud meetodita ja vahemik on nii lai, et see ütleb rohkem mõõtmise puudumisest kui mudelist; töövoo tabelid (toores LLM 15–60%, üks retsenseerija 8–12%, kaks retsenseerijat 1–3%) on müüja lehe arvud.

**Loogika-tuletus:** Piibel on maailma suurim paralleelkorpus ja seega väikeste keelte mälu: keel, millel on ainult Piibel, õpetab mudelit Piibli keeles rääkima. Sõna lahtrites on see kodu ja ahel korraga: tõlge on laen, mis muutub keele koduks. Maksja on väikese keele kogukond, kes saab teksti, mille viga ta ei näe, sest kontrollija puudub samas keeles. Sild jumalale.ee ja Piibli kellaga on siin otsene: salm täpselt või salm valesti on lahtri kehtivuse küsimus, mitte stiili küsimus.

## Kuumad leiud sellest käigust

1. **Fakt:** 624 prompti ei tee autorit. Allen v. Perlmutteris ütleb amet, et ükski promptide arv ei anna kontrolli väljenduslike elementide üle; otsust detsembri 2026 seisuga ei ole. Miks oluline: autorilahter on täidetud ja kohal, aga mitte kehtiv, ja maksja on taotleja, kes peab AI osast lahti ütlema või kogu kaitse kaotama.
2. **Tõenäoline:** Detektori müüja mõõdab mõlemat turgu. Pangrami 21% ICLR retsensioonidest (75 800) ja 3,0% Amazoni arvustustest (909/30 000, 93% Verified Purchase märgiga) on sama firma klassifikaatori arvud ilma sõltumatu auditita. Miks oluline: atlas peab iga detektori arvu juurde kirjutama mõõtja huvi, nagu nimetaja.
3. **Fakt:** Hääl ei ole enam isiku tõend: kloon läbib hääletuvastuse kuni 99% kuue katsega ja raporteeritud deepfake kahju on 3,91 miljardit dollarit 768 pettuse pealt 2020–2026, sellest 2,52 miljardit 2025. aastal. Miks oluline: agendikood on katse asendada hääl ja nimi kontrollitava lahtriga enne toimingut.
4. **Fakt:** SafeRent on esimene värav, kus maksja on lahtri täitja ja lahter suletakse: 2,275 miljonit dollarit ja viis aastat ilma vautšeri skoorita, kuni sõltumatu ekspert valideerib. Miks oluline: kehtivus tõestatakse enne lahtri uuesti avamist, vastupidi C2PA-le ja arvustuse märgile.

## Järgmine järjekord (uuendatud 2026-12-16 14:53 EET, Muse)

1. **Agendikoodi I lugemise tulemus** — täna 16.12.2026 pärast kell 14:00 istungit, päevakorra punkt 26: kas läbis, kas maksja ja kehtivuse kohta küsiti, muudatusettepanekute tähtaeg; kaardi tekst ja lahtrid parandada tulemusega koos.
2. **TI-Hüppe suure uuringu tulemused** — kui avaldatakse 2026 lõpuks: lugeda kasutamise ja hanke (tähtaeg 22.12.2026 kell 9.00) pealt, alamkiht 7a.
3. **Kontrollkäik 20** — far-out 19 nõrgad arvud: Pangrami mõlema arvu algallikas ja valepositiivsed, Fengqingi sõltumatu kordus, Piibli 15–60% meetod, deepfake „6,5%" nimetaja; ülejäänud nimekaartide maksja algallikast, mitte juurde kirjutades.
4. **Süntees 19** — mõõtja huvi lahtrina: detektori müüja, edetabeli haldaja ja tegija tunnistus ühe reeglina; lahter kehtiv vs lahter kohal kolmel uuel näitel (autor, Verified Purchase, hääl).

Avaldamine on Marguse otsus; prototüüp ei ole üles pandud.

## Allikad (kontrollitud 2026-12-16 browser.search abil)

- Riigikogu päevakord 14.–17.12.2026, punkt 26 agendikood 1092 SE I lugemine: https://www.riigikogu.ee/en/pressiteated/agenda-14-17-december-2026/
- Allen v. Perlmutter, 624 prompti ja ameti seisukoht: https://www.morganlewis.com/-/media/files/publication/outside-publication/article/2026/human-authorship-is-still-central-to-copyright-eligibility.pdf?
- Allen, ameti 06.02.2026 kiri ja lahtiütlemise nõue: https://zug24.com/ai-assisted-works-human-authorship-proof/
- ICLR 2026 retsensioonid 21%, ICML katse, AAAI AI retsensioon: https://www.llms.blog/posts/ban-detect-deploy-peer-review-is-now-testing-ai-on-itself
- ICLR 75 800 retsensiooni ja 43% inimese kirjutatud: https://ai-blog.aristobrain.com/en/articles/hidden-ai-writing-and-peer-review-in-research
- Amazoni arvustused 3,0% ja 93% Verified Purchase: https://reviewdetector.ai/en/legal/trust_in_reviews
- Amazoni arvustuste jaotused ja FTC hoiatused: https://savinoo.app/blog/ai-generated-fake-reviews-amazon
- Deepfake kahju 3,91 mld, kanalid ja jaotus: https://aiservicescompanies.com/research/deepfake-fraud-statistics-2026/
- Hääletuvastuse möödumine 99% ja FBI IC3 kategooria: https://kamsoft.tech/insights/defending-against-deepfake-fraud-2026/
- Matusebüroo AI ja avalikustamise puudumine: https://www.obitley.com/stories/ai-funeral-operations-2026
- FTC Funeral Rule ja vastutuse mittemuutmine: https://frenchydigital.com/blog/ai-agents-funeral-home-operations-2026
- SafeRent kokkulepe 2,275 M ja viieaastane keeld: http://lastverified.com/ai-for/property-managers/tenant-screening
- SafeRent, haldur ei saa skoori tühistada: https://www.jonathangropper.com/observatory/saferent-solutions-settles-class-action-alleging-its-tenant-screening-algorithm--mwjxu6gw
- Fengqing operatiivne 17.10.2026 ja 11,0 päeva horisont: https://www.ainchina.com/blog/china-fengqing-ai-weather-forecast-ecmwf-2026/
- AIFS v2, vead 5–15% väiksemad, lahutus 31 vs 9 km: https://ebungo.orem.in/field-digest-ai-weather-2026-09-29.html
- Ilmamudelite avalik edetabel 24 linna peal: https://huggingface.co/blog/FINAL-Bench/which-weather-model-is-most-accurate-we-score-them
- Piibli valesti tsiteerimine 15–60%: https://aitranslations.io/knowledge/how_accurate_is_ai_bible_translation_in_2026_and_can_it_be_trusted_for_scripture.php
- Omnilingual MT, üle 1 600 keele ja Piibli korpus: https://en.papernotes.org/EMNLP2026/llm_agent/omnilingual_mt_machine_translation_for_1600_languages_via_scalable_multil/
- Tšadi araabia tõlkevead, Eeli ja Koljat: https://workingfortheword.com/episodes-chirho/184-the-privilege-of-the-first-draft-revisited

*Uuendatud: 2026-12-16 14:53 EET käik, Muse. Fail lisandus, `kaardid.json` v56 ja portaal uuendatud vana koopiaga, midagi ei kustutatud ega üle kirjutatud.*
