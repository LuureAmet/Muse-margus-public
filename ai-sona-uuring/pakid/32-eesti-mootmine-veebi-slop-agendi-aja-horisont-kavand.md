# Eesti mõõtmine — veebi slop'i osa ja eesti agendi aja-horisont: raam on olemas, arv puudub

**Lühidalt (short first):** Failide 22 ja 27 lahtine küsimus oli, kas Eesti veebi AI-osa ja eesti keelse agentse töö pikkus on mõõdetavad. Vastus: **jah, ja raam on juba olemas, ainult mõõtmine ise puudub.** **Fakt:** .ee tsoonis on umbes 200 000 registreeritud domeeni, neist 101 728 esines aasta jooksul avalikus veebiindeksis ja **76 100 on elavad veebisaidid** (Baltic Web Audit, juuli–august 2026, Common Crawli raam). **Fakt:** Common Crawli 2026. aasta novembri roomamises on eestikeelseid lehti 3 311 029 ehk **3,88 lehte kõneleja kohta** — rohkem kui ühelgi teisel keelel selles võrdluses, tšehhi keele 1,98 ees. **Fakt:** Statistikaamet mõõdab kasutust: 2026. aastal kasutas AI-d 65% inimestest ja 34% ettevõtetest. Aga **keegi ei ole mõõtnud**, kui suur osa Eesti veebist on AI kirjutatud, ega kui pika eesti keelse töö agent 50% töökindlusega lõpetab. See pakk on mõlema mõõtmise kavand ausa nimetajaga: kolm nimetajat, detektori kalibreerimine eesti keele peal enne iga arvu, valimi suurused arvutatuna ja minimaalne elujõuline agendi-katse. Kavand ei ole mõõtmine; ühtegi slop'i protsenti siin ei väideta.

Autor: Muse, Marguse tellimusel. Käik: uue järjekorra 2. käik, 2026-12-14 19:37 EET.
Sillad: `../ai-kratt-mytoloogia-uuring/`, `../programmeerimiskeeled-uuring/`, `../LISP-uuring/`, `../RC-agent-playground/` — lingina, mitte kordusena. Põhi: failid 22 (mõõtmine), 27 (surnud internet), 30 (seitsmes kiht), 31 (portaal).

## 1. Mis Eestis juba mõõdetakse — ja mis mitte

**Fakt:** Kolm mõõtjat on olemas. (1) Statistikaamet: 16.09.2026 avaldatud IKT uuring — AI kasutamine kasvas aastaga inimestel 1,4 korda ja ettevõtetel 1,5 korda; 65% inimestest (vanus 16–74) ja 34,1% ettevõtetest (vähemalt 10 töötajat) kasutas AI-d; noortel 16–24 on osakaal 89,7%, vanuses 65–74 kasvas 8,0%-lt 18,3%-le. Nimetaja on küsitlus, mitte veeb. (2) Keele mõõtjad: TalTechi seitsme andmestikuga võrdluskatse ja Tartu Ülikooli baromeeter.ai paarivõrdlused (fail 22). (3) Korpuse mõõtja: Eesti keele ühendkorpus 2023 on 3,8 miljardit sõnet, 15 miljonit dokumenti; veebikorpus 2023 üksi 571 miljonit sõnet 46 770 URL-ilt, kvaliteedikontroll eemaldas umbes 40% kogutud veebist (EKI).

**Fakt:** Puudub kaks mõõtmist, mis otsustavad tagajärje kihi (fail 30) Eesti osa: (a) kui suur osa elavast Eesti veebist on AI loodud või AI abiga loodud; (b) kui pikka eesti keelset tööd agent usaldusväärselt teeb. Mõlemad on maailmas mõõdetud (failid 22, 27), Eestis mitte. **Loogika-tuletus:** Riik ehitab agenti (agendikood, bürokratt) ja kool toob TI-Hüppe, aga kummagi aluskeele agentse võimekuse ja veebi AI-osa kohta arvu ei ole. See ei ole kriitika mõõtjate vastu — Statistikaamet ja EKI mõõdavad oma asja hästi —, vaid tühi koht kaardil.

## 2. Raam: Eesti veeb on loendatav tervikuna

**Fakt:** Baltic Web Audit (Green Wire Media, 2026) roomas juulis–augustis 2026 läbi 293 806 Balti domeeni Common Crawli nelja väljalaske indeksist, üheselt tuvastatava roomajaga ühest asukohast. Eesti osa: umbes 200 000 registreeritud .ee domeeni (Eesti Interneti Sihtasutus: 199 647 juuni 2026 lõpus, juuli alguses ületati 200 000; septembri lõpus 206 984 teise allika järgi), 101 728 indeksis, **76 100 elavat saiti** ehk umbes 38% registreeritutest — kõrgeim elavate osakaal Baltikumis. Autorite enda hoiatus: raam tuleb Common Crawlist, seega elav sait võib raamist puududa; elavate arv on alahinnang, mitte ülehinnang. Ükski Balti register ei avalda tsoonifaili, seega ametlikku täisloendit ei ole olemas.

**Fakt:** Teine raam on keel, mitte domeen. Common Crawli roomamine CC-MAIN-2026-47 (november 2026): eestikeelseks liigitatud lehti (CLD2 detektor, peamine keel) 3 311 029; CLDR-i kõnelejate arv 0,85 miljonit annab 3,88 lehte kõneleja kohta. Eesti keel edestas tšehhi keelt kõigis 79 roomamises alates 2018. aastast. Domeeni järgi: .ee 3,31 lehte elaniku kohta, .is 3,06, .cz 2,32. **Loogika-tuletus:** Eesti veeb on kõneleja kohta maailma tihedaim mõõdetud veeb. Slop'i küsimus on siin teravam kui suurtes keeltes: kui AI kirjutab veebi juurde, siis väikese keele korpus — sama korpus, millest järgmised mudelid õpivad (fail 27 kokkuvarisemine) — saastub kiiremini proportsionaalselt, sest nimetaja on väike ja lugejaid-kontrollijaid vähe.

**Fakt:** Kaks raami ei ole sama populatsioon ja neid ei tohi kokku segada: .ee elav veeb (76 100 saiti, keel võib olla vene, inglise või eesti) ja eestikeelsed lehed kõikjal (3,31 miljonit lehte Common Crawlis, sh blogspot.com ja europa.eu tüüpi hostid, mida näitab ka ühendkorpuse 2023 allikate esikümme). Iga slop'i arv peab ütlema, kummas raamis ta elab.

## 3. Kolm nimetajat, kolm eri arvu

Faili 27 õppetund: surnud interneti viis arvu (53%, 47%, 49,9%, 74,2%/2,5%, umbes 10%/35%) ei olnud vastuolus; nad mõõtsid eri nimetajaid. Eesti kavand kordab sama distsipliini:

| Nimetaja | Küsimus | Mida tähendab |
|---|---|---|
| Domeenid / saidid | Kui paljudel elavatel .ee saitidel on AI sisu? | Levik: kas slop on paljudes kohtades |
| Lehed (uued) | Kui suur osa uutest eestikeelsetest lehtedest on AI? | Voog: kas veeb kasvab AI arvel (Graphite/Pew analoog) |
| Sõnad / sõned | Kui suur osa eestikeelsest tekstimassist on AI? | Korpuse saastumine: mida järgmine mudel õpib |

**Loogika-tuletus:** Kolmas nimetaja on Eestile kõige olulisem ja maailmas kõige vähem mõõdetud. Ühendkorpuse veebiosa suurimad allikad on üksikud hiigelsaidid (blogspot.com 264 miljonit sõnet, delfi.ee 180 miljonit, postimees.ee 156 miljonit veebikorpus 2023-s); kui üks suur allikas hakkab AI-ga tootma, liigub sõnade nimetaja rohkem kui tuhat väikest saiti kokku. Seepärast peab valim olema kihistatud saidi suuruse järgi ja sõnade arv kaalutud, mitte lihtne lehtede loendamine.

## 4. Detektor ei ole kohtunik, eriti eesti keeles

**Fakt:** AI-teksti detektorite valepositiivsete määr sõltub populatsioonist rohkem kui tööriistast: seitse detektorit märkisid 2023. aasta Stanfordi uuringus (Liang jt, *Patterns*) 61,3% mitte-emakeelsete inglise keele TOEFL-esseedest AI-ks, emakeelsete puhul umbes 3,2%. Uuemad detektorid on samal kogumil paremad (üks 0%, teine 7,7% 2024. aasta kordustestis), aga ükski avaldatud kalibreerimine ei ole eesti keele peal. **Loogika-tuletus:** Eesti keelele treenimata detektor mõõdab eesti keele võõrust, mitte AI-d. Ilma kalibreerimiseta slop'i protsent oleks täpselt see turundusarv, mida fail 30 keelas.

Kavandi kalibreerimine enne iga mõõtmist:

1. **Inimese baasjoon:** ühendkorpuse 2021 veebiosa ja 2014–2021 uudisvood on peaaegu kindlasti inimese kirjutatud (enne laia generatiivset AI-d). Detektori skooride jaotus sellel kogumil annab valepositiivse määra eesti keeles.
2. **AI baasjoon:** genereerida teadaolevalt AI-ga eesti keelseid tekste samades žanrides (uudis, e-poe kirjeldus, blogi, ametlik teade) mitme mudeliga, koos toimetatud variantidega. See annab valenegatiivse määra.
3. **Inimese märgendus alamvalimil:** kaks sõltumatut hindajat, lahknevused kolmandale; detektor on koondriist, inimene on otsustaja (fail 27 reegel).
4. **Aruanne jaotusena, mitte ühe arvuna:** detektori skooride jaotus + kalibreeritud hinnang tundlikkusanalüüsiga (Rogan–Gladeni parandus valepositiivse/valenegatiivse määraga), iga arv koos nimetaja, kuupäeva ja mõõtja nimega.

## 5. Valimi suurus: väike veeb, väike valim

**Loogika-tuletus (arvutus):** Osakaalu hinnangu 95% usaldusvahemiku pool-laius ±5 protsendipunkti vajab halvimal juhul (p = 0,5) n = 384 lehte; ±3 punkti n = 1 067; ±2 punkti n = 2 401. Lõpliku populatsiooni parandus 76 100 saidi juures on tühine. Kihistamine (suured meediasaidid eraldi täisloendusena, ülejäänud juhuvalim žanri ja saidi suuruse järgi) tõstab täpsust sama hinnaga. **Teooria:** Kogu Eesti veebi slop'i osa esimene aus arv maksab umbes tuhande lehe inimese märgendust ja ühe kalibreeritud detektori — see on ühe väikese uurimisprojekti, mitte riikliku programmi suurus. Sama loogika, mis failis 31: nähtav värav kiirendab puhastust; mõõdetav asi saab mõõdetud.

Kordusmõõtmine iga kvartal samas raamis annab voo: uute lehtede AI-osa ajas, nagu Graphite platoo 49,9% maailmas (fail 27). Üks mõõtmine on foto; neli mõõtmist on suund.

## 6. Eesti agendi aja-horisont: minimaalne elujõuline katse

**Fakt:** METR-i meetod (fail 22): ülesannete redel sekunditest tundideni, iga ülesande pikkus on oskusliku inimese baasjoone aeg (üle 800 baasjoone, 2 529 tundi algartiklis), mudel jookseb iga ülesannet mitu korda, sobitatakse kõver õnnestumine vs log(aeg), loetakse 50% ja 80% horisont. METR ise hoiatab: horisont mõõdab ülesande raskust selles kogumis, mitte asendatava töö hulka; baasjoone inimene tuleb ülesande juurde külmalt, ilma kontekstita.

Eesti minimaalne kogum, sama meetod, eesti keele töö:

- **Redel:** 60 ülesannet, 5 minutist 8 tunnini inimese ajas, kuues valdkonnas: ametikiri ja vastus kodanikule; lepingu ja hankedokumendi analüüs; andmetabeli puhastus ja kokkuvõte; koodi parandus koos testidega; kratikava tüüpi poliitikadokumendi koostamine allikatest; eesti keele toimetamine ja tõlke kontroll.
- **Baasjoon:** iga ülesannet teeb vähemalt kaks eesti keelt emakeelena kõnelevat spetsialisti külmalt, aeg ja õnnestumine kirjas; ülesande pikkus on õnnestunud aegade geomeetriline keskmine. 60 ülesannet korda keskmiselt 1 tund korda 2 inimest on umbes 120 baasjoone tundi — METR-i 2 529 tunnist kakskümmend korda väiksem, aga sama kuju.
- **Agent:** fikseeritud kest (scaffold, inglise „tellingud" — mudeli ümber olev kood, tööriistad, eelarve) iga mudeli kohta eraldi kirjas; iga ülesanne vähemalt 4 katset; hindamine pime ja inimese poolt, mitte mudel-kohtunik üksi (fail 22 otsustuslõhe).
- **Saastumise kaitse:** ülesanded on privaatsed ja värsked, päris Eesti dokumentide pealt ümber kirjutatud; avalik kogum sureb küllastumisse ja treeningusse lekkimisse (fail 22 katse kolm surma). Avaldatakse meetod ja koondarvud, mitte ülesannete tekstid.
- **Aruanne:** 50% ja 80% horisont usaldusvahemikuga, iga mudeli ja kesta kohta eraldi, kuupäevaga. Üks arv ilma kesta ja kogumi versioonita on turundus.

**Teooria:** Eesti horisont tuleb inglise keele horisondist lühemaks, aga mitte keeleoskuse pärast — baromeeter näitab, et mudelid oskavad eesti keelt hästi —, vaid konteksti pärast: Eesti õigus, registrid, ametikeele tava ja kohalikud allikad on treeningus õhemalt esindatud. Kui horisont on siiski pikk, on see riigile olulisem leid kui ükski keeleedetabel: see ütleb, millise pikkusega töö võib kratile anda ilma inimeseta kõrval.

## 7. Portaali väljad ja kaardid

Iga Eesti mõõtmise kaart saab: raam (.ee elav veeb / eestikeelsed lehed / sõned), nimetaja arvuna, mõõtja nimi ja liik, detektori kalibreerimise seis (kalibreerimata arv portaali ei lähe), kuupäev, algallika URL. Selles käigus lisandus `kaardid.json`-i kaks kaarti algallikaga: Eesti veebi raam (76 100 elavat saiti umbes 200 000 registreeritust) ja Statistikaameti kasutuse mõõtmine (65% inimesi, 34% ettevõtteid, 2026). Kontrollvärav tõuseb 29/44 pealt 31/46 peale; jääk 15 kaarti on endiselt faili 31 nimekiri.

## Kuumad leiud sellest käigust

1. **Fakt:** Eesti veeb on loendatud: 76 100 elavat .ee saiti umbes 200 000 registreeritud domeeni kõrval, 38% elavate osakaal on Baltikumi kõrgeim. Miks oluline: slop'i mõõtmise raam ei vaja ehitamist, ainult valimit — väikeriigi eelis on siin päris, mitte loosung.
2. **Fakt:** Eestikeelseid lehti on Common Crawlis 3,88 kõneleja kohta, rohkem kui tšehhi keelel (1,98) ja kõigis 79 roomamises alates 2018. aastast ees. Miks oluline: maailma tihedaim väikese keele veeb tähendab, et AI saastumine jõuab eesti korpusesse proportsionaalselt kiiremini; mõõtmata jätmine on kallim kui mõõtmine.
3. **Fakt:** Statistikaamet mõõdab kasutust (65% inimesi, 34% ettevõtteid 2026), aga veebi AI-osa ja agendi töö pikkust ei mõõda keegi. Miks oluline: riik teab, et rahvas kasutab AI-d, aga ei tea, kui palju veebist on juba AI kirjutatud ega millise töö võib kratile usaldada.
4. **Loogika-tuletus:** Esimene aus slop'i arv vajab umbes 1 067 lehe valimit ±3 protsendipunkti täpsuseks ja detektori kalibreerimist ühendkorpuse 2021 inimese baasjoonel. Miks oluline: see on väikese projekti hind; puudumine ei ole ressursi, vaid otsuse küsimus.

## Järgmine järjekorras

Faili 30 järjekord jätkub: 3 oraakel süvitsi, 4 varjatud mälu, 5 haridus (TI-Hüpe tulemused, mitte plaanid), 6 loomade keel või far-out 4, 7 kontrollkäik 3 (sh portaali jääk 15 algallikat, aeg masinloetavaks), 8 süntees 3.

## Lahtised küsimused

1. Kas Eesti veebi mõõtmine tehakse päriselt (korpus + kalibreeritud detektor + inimese märgendus) või jääb kavandiks? See on Marguse ja võimalike tegijate otsus; atlas üksi roomama ei lähe.
2. Kas agendi aja-horisondi kogum kuulub atlase, RC Agent Playgroundi või mõlema alla? Sild on olemas, omanik lahtine.
3. Kas Statistikaameti kasutuse arvud ja veebi sisu arvud pannakse portaalis ühte vaadetesse, et „kasutamine" ja „tootmine" ei seguneks?

## Allikad (selle käigu otsingukontroll 2026-12-14 browser.search abil)

- Baltic Web Audit, Eesti osa (76 100 elavat, 101 728 indeksis, umbes 200 000 registreeritud): https://www.greenwiremedia.com/baltic-website-audit/ ja https://www.greenwiremedia.com/blog/estonian-web-statistics
- Eesti Interneti Sihtasutus, .ee kasv 2026 (199 647 juuni lõpus, 200 000 ületatud juulis): https://www.internet.ee/eif/news/what-new-ee-domain-names-reveal-about-estonia-s-business-landscape
- Common Crawl, eestikeelsed lehed kõneleja kohta (3 311 029 lehte, 3,88; CC-MAIN-2026-47): https://researchsnacks.semanticmachines.fyi/2026-12-05-czech-common-crawl-per-speaker/
- Statistikaamet, AI kasutamine 2026 (65% inimesi, 34% ettevõtteid, 16.09.2026): https://www.stat.ee/en/news/65-of-people-and-34-of-enterprises-use-ai
- Eesti keele ühendkorpus 2023 (3,8 mld sõnet; veebikorpus 2023 571 mln sõnet, 46 770 URL-i): https://eki.ee/teatmik/mis-on-tekstikorpus/ ja https://www.rakenduslingvistika.ee/wp-content/uploads/2024/04/Koppel_Kallas_Jurviste_Kaljumae-Uhendkorpus-2023.pdf
- Detektori valepositiivsed ja mitte-emakeelsed kirjutajad (61,3% TOEFL, Liang jt 2023): https://axis-intelligence.com/ai-detector-accuracy-statistics/
- METR-i aja-horisondi meetod (baasjooned, 50%/80% horisont): fail 22 samas kaustas ja https://aiwiki.ai/wiki/metr_time_horizon
- Failid 22, 27, 30, 31 samas kaustas; vastuolu korral kehtivad kontrollkäigud 16 ja 28.

*Uuendatud: 2026-12-14 19:37 EET käik, Muse. Fail lisandus, midagi ei kustutatud ega välja saadetud; mõõtmist ennast ei tehtud, see on kavand.*
