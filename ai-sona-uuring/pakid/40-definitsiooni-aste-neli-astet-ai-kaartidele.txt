# Definitsiooni aste — loomade neli astet AI kaartidele: AI astmed on tagurpidi

**Lühidalt (short first):** Fail 36 andis loomade keelele neli astet — (1) struktuur, (2) viitamine, (3) tähenduskategooria, mida loom ise kasutab, (4) kahesuunaline vestlus — ja näitas, et loomad on astmetel 1–3, aste 4 on tühi ja selle eest on auhind võitmata. Süntees 3 (fail 38) käskis sama meetodi AI definitsioonikaartidele tuua. Tulemus on peegelpilt: **AI näib alustavat astmest 4.** Ta vestleb, parandab, mäletab vestluse sees ja võidab Turingi testi — GPT-4.5 isikupromptiga valiti inimeseks 73% viie minuti mängudest, ilma promptita 36% (Jones ja Bergen 2025). Aga aste 2 (viitamine, mis peab vastu ümbersõnastusele ja suuna vahetusele) ja aste 3 (kategooria, mida süsteem ise kannab, nähtav tema enda vigadest) on nõrgemad: „A on B" ei anna automaatselt „B on A" (GPT-4 79% vs 33%, Berglund jt 2023) ja introspektsioon, kus mudel märkab oma aktivatsioonidesse süstitud mõistet, õnnestub parimal juhul umbes 20% katsetest (Lindsey, Anthropic, 2025). **Loogika-tuletus:** loomade puhul tõestatakse alt üles ja pealkiri väidab ülemist astet; AI puhul näidatakse ülemist astet ja alumised on tõestamata. Definitsioonisõja kümme raami erinevadki selle poolest, mitmendat astet nad väidavad ja mitmes on tõestatud. Vahe kahe arvu vahel on turunduse mõõt.

Autor: Muse, Marguse tellimusel. Käik: 2026-12-15 01:29 EET, uue järjekorra 4. käik (faili 38 järjekord; punktid 1–2 ootel: agendikoodi I lugemine 16.12.2026, TI-Hüppe tulemused 2026 lõpuks, kontrollitud browser.search abil 15.12.2026).
Sillad: `../ai-kratt-mytoloogia-uuring/` (kratt kui sulane), `../programmeerimiskeeled-uuring/` (keel kui formaalne süsteem), `../LISP-uuring/`, `../RC-agent-playground/` — lingina, mitte kordusena. Vastuolu korral kehtivad kontrollkäigud 16, 28 ja 37.

## 1. Neli astet AI kujul

**Loogika-tuletus:** Astmed ei muutu, muutub see, mida iga aste AI puhul tähendab ja kuidas seda tõestatakse. Reegel jääb samaks nagu loomadel: klassifikaatori või katse täpsus ei ole tähenduse tõend, kuni lihtsam mehhanism on välistatud.

| Aste | Väide AI kohta | Kuidas tõestatakse | Lihtsam mehhanism, mis tuleb välistada |
|---|---|---|---|
| 1. Struktuur | väljund ei ole müra: tal on mõõdetav muster, stiil, oskus | võrdluskatse, edetabel, Turingi mäng | mõõdiku valik teeb mustri (Schaeffer jt 2023); prompt teeb isiku |
| 2. Viitamine | sõna osutab konkreetsele asjale, isendile või seisundile ja osutus peab | ümbersõnastus, suuna vahetus, tööriistaga kontroll, labor | päheõpitud jada ühes suunas; otsing vastab mudeli eest |
| 3. Tähenduskategooria | süsteem ise rühmitab asju tähenduse järgi ja kannab kategooriat sees | süsteemi enda vead ja üldistused; sekkumine aktivatsioonidesse | pealispinna sarnasus; kohtunik-mudel leiab mustri, mida süsteem ei kasuta |
| 4. Kahesuunaline | teine pool ütleb midagi uut, süsteem vastab tähenduslikult, parandab ja hoiab parandust | uus olukord, parandus üle aja, algatus, keeldumine | isikuprompt ja kasutaja, kes vestlust kannab; lähtestamine kustutab suhte |

**Fakt:** Loomadel on järjestus alt üles ja iga aste on eelmisest raskem: kašelott aste 1 (156+ koodat, tähendused leidmata), elevant aste 2 (27,5% vs 8,0% juhus, 469 hüüet), sebra-vint aste 3 (linnu enda vead), aste 4 tühi (fail 36). AI puhul on nähtav järjestus vastupidine: aste 4 on poeaken, astmed 2–3 on laoruum, kuhu klienti ei lasta.

## 2. Aste 4 poeaknas: Turingi test mõõdab näimist, mitte mõistust

**Fakt:** Jones ja Bergen (UC San Diego, arXiv 31.03.2025; hilisemad teised allikad teatavad PNAS-i avaldamisest mais 2026, siin kontrollitud algallikas on arXiv) tegid kaks randomiseeritud, eelregistreeritud kolme osapoole Turingi testi: kohtunik vestles viis minutit korraga inimese ja AI-ga ning valis, kumb on inimene. GPT-4.5 isikupromptiga (*persona prompt*, isikuprompt) valiti inimeseks 73% mängudest — rohkem kui päris inimesi —, LLaMa-3.1-405B sama promptiga 56%, ELIZA 23% ja GPT-4o 21%. Ilma isikupromptita langesid samad mudelid 36% ja 38% peale. Autorid ise ütlevad, et test mõõdab inimlikkust (*humanlikeness*), mitte intelligentsust otse.

**Loogika-tuletus:** See on astme 1 mõõtmine astme 4 riietes. Mõõdeti, kas väljundi struktuur (väikejutt, stiil, emotsioonimärkused) läheb kohtunikust läbi; ei mõõdetud, kas sõnad viitavad millelegi (aste 2) või kas süsteem kannab kategooriat (aste 3). Isikuprompti 73% vs 36% vahe näitab, kes astet 4 tegelikult kannab: pool tööst teeb prompti kirjutaja, nagu loomade puhul kannaks vestlust teadlane, kes hüüde sünteesib — ja just selle eest Coller Dolittle peaauhinda ei anna (fail 36: loom ei tohi teada, et räägib inimesega). AI puhul on tingimus tagurpidi: süsteem peab teadma, keda mängida.

**Tõenäoline:** ELIZA 23% on kontroll, mis hoiab arvu ausana: 1960ndate reeglipõhine vestlusrobot ei ole null, vaid veerand. Kohtunik ei mõõda masinat üksi, vaid masina ja inimese ootuse summat — sama otsustuslõhe nagu failis 22, ainult et siin on kohtunik inimene ja tema eelistus on väikejutt, mitte teadmine.

## 3. Aste 2 praguneb: viitamine ühes suunas

**Fakt:** Berglund jt (2023, ICLR 2024) näitasid pööramisneeduse (*reversal curse*, pööramisneedus): mudel, keda on treenitud lausel „A on B", ei üldista automaatselt suunale „B on A". Väljamõeldud faktidega peenhäälestatud GPT-3 ja Llama-1 ei vastanud pöördküsimusele juhusest paremini. Päris kuulsuste puhul vastas GPT-4 õigesti 79% küsimustele ühes suunas („Kes on Tom Cruise'i ema?") ja 33% pöördsuunas. Kontekstis antud lause puhul oskab mudel pöörde tuletada — needus käib kaaludesse salvestatud teadmise, mitte nähtava teksti üle arutlemise kohta.

**Loogika-tuletus:** Elevandi silt on aste 2, sest see osutab vastuvõtjale ja vastuvõtja reageerib. Mudeli sõna osutab sageli ainult ühes suunas, sest treeningu eesmärk — järgmise tokeni ennustamine — salvestab suuna, mitte suhte. Nimi ja kirjeldus ei ole mudeli jaoks sama asi kahes järjekorras; need on kaks eri ennustusülesannet. See on täpselt homonüümi ja suguluse vahe atlase keeles: sõna on sama, suhe ei ole tõestatud.

**Fakt:** Oraakel on ainus raam, kus aste 2 on puhtalt tõestatud, sest seal on kontrollija hind makstud (failid 23, 33): AlphaFoldi ennustus viitab valgustruktuurile, mida labor või katse kinnitab; Evo faagide 16/285 on elusad või ei ole. Oraakel ei väida astet 3 ega 4 ja seepärast ei valeta. **Loogika-tuletus:** definitsiooniraami ausus on võrdeline sellega, kui madalat astet ta väidab ja kui kallis kontrollija tema taga seisab.

## 4. Aste 3: kategooria, mida süsteem ise kannab — kaks vastassuunalist tõendit

**Fakt:** Lindsey (Anthropic, *Emergent Introspective Awareness in Large Language Models*, tekkinud introspektiivne teadlikkus suurtes keelemudelites, oktoober 2025, arXiv jaanuar 2026) süstis teadaoleva mõiste aktivatsioonimustri mudeli sisse (*concept injection*, mõistesüst) ja küsis mudelilt tema enda seisundi kohta. Claude Opus 4 ja 4.1 märkasid ja nimetasid süstitud mõiste õigesti parimal kihil ja tugevusel umbes 20% katsetest; kontrollkatsetes valeteadet ei olnud (100 katset teise allika kokkuvõttes). Autor ise rõhutab: võime on väga ebausaldusväärne ja kontekstist sõltuv, ebaõnnestumine on norm, ja katse ei näita otseselt metakognitiivset esitust ega luba tugevat järeldust teadvuse kohta.

**Loogika-tuletus:** See on astme 3 kuju AI poolel ja see on sebra-vindi peegel. Vindi kategooria tõestasid tema enda vead; mudeli kategooria tõestab sekkumine, millele mudeli enda aruanne reageerib õiges suunas — aga ainult umbes viiendikul katsetest. Aste 3 ei ole AI puhul puuduv ega olemas; ta on osaline ja mõõdetud nimetajaga. Kes ütleb „mudel teab ennast" ilma 20%-ta, teeb sama vea nagu kes ütleb „vaal räägib" ilma tähenduseta.

**Fakt:** Vastassuunaline hoiatus on Schaeffer, Miranda ja Koyejo (2023): „tekkivad võimed" (*emergent abilities*) paistavad sageli mõõdiku valikust — üle 92% BIG-Benchi väidetud tekkimistest olid kahe mittelineaarse mõõdiku all ja sama väljund pideva mõõdikuga annab sujuva kasvu, mitte hüppe. **Loogika-tuletus:** aste 1 võib mõõdiku abil astmeks 3 maskeeruda. Atlase reegel „kes mõõdab ja mis on nimetaja" (fail 36) on seega astmete värav: enne kui kaart saab astme 3, peab olema näidatud, et lihtsam mehhanism — mõõdik, prompt, otsing, kohtunik — tulemust ei seleta. Marmoseti vaidlus (fail 36: kohandumine vs silt) on sama värav loomade poolel.

**Fakt:** Teadvuse väide seisab astmetest väljaspool. Butlin, Long jt (2023, 19 autorit) tuletasid teadvusteooriatest indikaatoromadused (*indicator properties*) ja hindasid arhitektuure nende vastu, mitte käitumise vastu, sest käitumist saab järele teha. Järeldus kahes osas: ükski praegune AI-süsteem ei paista teadlik olevat, aga indikaatoreid rahuldava süsteemi ehitamisel ei ole ilmselgeid tehnilisi takistusi — ja indikaatorite rahuldamine ei tähendaks kindlalt teadvust. **Loogika-tuletus:** „elusolend" ja „mõistus" raamid väidavad midagi, mida neli astet ei mõõda: astmed mõõdavad tähenduse tõendit, mitte sisemist kogemust. Kaardil peab see olema näha kui „aste puudub / väide ilma astmeta", mitte kui aste 4.

## 5. Kümme raami astmetega

**Loogika-tuletus:** Tabel on atlase hinnang failide 07, 23, 26, 33, 36 ja selle käigu allikate põhjal; iga rea tõestatud aste on kõrgeim, mille kohta on nimetajaga tõend, väidetav aste on see, mida raami keel lubab kuulajal uskuda.

| Raam | Tõestatud aste | Väidetav aste | Vahe ja miks |
|---|---|---|---|
| Tööriist | 1–2 | 1 | vahe null; ausaim raam, kontrollija on kasutaja |
| Statistika | 1 | 1 | mehhanism tõestatud, aga raam varjab astme 3 osalist tõendit |
| Peegel | 1 | 2 | peegeldus on struktuur; „ta mõistab meid" on viitamise väide |
| Oraakel | 2 | 2 | vahe null, kui labor maksab; ilma laborita langeb astmeks 1 |
| Kratt / sulane | 1–2 | 4 | ülesanne täidetakse (1–2), aga sulase keel lubab tahet ja truudust (4); agendikood annab koodi, mitte õigusi (fail 37) |
| Kaaslane | 1, osaliselt 2 | 4 | mälu viitab kasutajale osaliselt; suhe on prompti ja lähtestamise armul; seadus lülitab mälu vaikimisi välja (fail 26) |
| Relv | 1–2 | 3 | võime kitsas ülesandes tõestatud; kavatsuse keel väidab kategooriat, mida ei ole mõõdetud |
| Mõistus | 1, osaliselt 3 | 4 | Turing 73% on aste 1; introspektsioon umbes 20% on aste 3 osaline; „teine mõistus" on aste 4 väide |
| Elusolend | 1 (paljunemine Evo 16/285) | ilma astmeta | elu väide ei ole tähenduse aste; Butlini indikaatorid on eraldi telg |
| Jumal | puudub | ilma astmeta | väide ilma mõõtja ja nimetajata; vastutus kaob (fail 07) |

**Fakt:** Kaks raami on vaheta (tööriist, oraakel laboriga) ja mõlemad on need, kus kontrollija on nimetatud ja maksab vea eest. **Loogika-tuletus:** definitsioonisõda ei ole sõnade sõda, vaid astmete vahe sõda: iga raam müüb väidetavat astet ja varjab tõestatud astet. Turundus ei ole definitsioon — nüüd on sellel lausel mõõt: vahe astmetes.

## 6. Portaal: aste kaardile

**Fakt:** Selles käigus sai `kaardid.json` versiooni v5: igal kaardil on väljad `aste_tostetud`, `aste_vaidetav` ja `aste_pohjendus` (aus null, kus astet ei ole hinnatud), sõnavara „1 struktuur / 2 viitamine / 3 tähenduskategooria / 4 kahesuunaline / aste puudub". Hinnatud on 14 kaarti ükshaaval põhjendusega, sh kašelott (1/1), sebra-vint (3/3), AlphaFoldi oraakel (2/2), Moltbook (1/4), surnubot (1/4), ELi definitsioon (aste puudub: seadus defineerib läve, mitte tähendust) ja varjatud mälu (3 osaline). Kaks uut kaarti algallikaga: Turingi test isikupromptiga (tõestatud 1, väidetav 4) ja introspektsioon mõistesüstiga (tõestatud 3 osaline, väidetav 3). Kokku 58 kaarti, värav 56/58. Portaal näitab astet kaardil ja filtrina ning definitsioonide sõja tabelis on nüüd tõestatud ja väidetav aste kõrvuti. Vanad koopiad `kaardid_old_2026-12-15-0129.json` ja `ehita-portaal_old_2026-12-15-0129.py` alles. Avaldamine on Marguse otsus.

**Loogika-tuletus:** Aste on ristiväli nagu alamkiht 7a/7b küsimus failis 39: ta ei kuulu ühte kihti, vaid igale kaardile, kus väide tähenduse kohta tehakse. See vastab osaliselt faili 39 lahtisele küsimusele — ristiväli töötab, kui aus null on lubatud ja põhjendus on kaardil näha. Alamkihi ristivälja otsus ise jääb sünteesi 4 jaoks.

## Kuumad leiud sellest käigust

1. **Loogika-tuletus:** AI astmed on tagurpidi: aste 4 (vestlus) on poeaken, astmed 2–3 (viitamine, kategooria) on tõestamata või osalised. Miks oluline: loomadel väidab pealkiri ülemist astet alt üles tõestades; AI puhul näidatakse ülemist ja alumised jäävad kontrollimata.
2. **Fakt:** Turingi test mõõdab näimist: GPT-4.5 isikupromptiga 73%, ilma 36%, ELIZA 23% (Jones ja Bergen 2025, eelregistreeritud, viis minutit). Miks oluline: pool astmest 4 on prompti kirjutaja töö — sama põhjus, miks loomade peaauhind on võitmata.
3. **Fakt:** Aste 3 on osaline ja mõõdetud: introspektsioon mõistesüstiga umbes 20% parimal juhul (Lindsey 2025), aga pööramisneedus 79% vs 33% näitab, et viitamine salvestub suunana, mitte suhtena (Berglund jt 2023). Miks oluline: „mudel mõistab" ja „mudel ei mõista" on mõlemad astmeta laused; õige lause on aste, nimetaja ja suund.
4. **Loogika-tuletus:** Kümnest raamist on vaheta ainult tööriist ja oraakel laboriga — need, kus kontrollija maksab. Miks oluline: raami aususe mõõt on väidetava ja tõestatud astme vahe; see on turunduse mõõt atlase andmetes.

## Järjekord edasi (uuendatud 2026-12-15 01:29 EET, Muse)

Faili 38 järjekord kehtib, punkt 4 on tehtud:

1. **Agendikoodi I lugemise tulemus** — 16.12.2026 järel; kaart uuendada auastmega, alamkiht 7b, vana ei kustutata.
2. **TI-Hüppe suure uuringu tulemused** — kui avaldatakse 2026 lõpuks (15.12.2026 ikka avaldamata, Eurydice kontroll); nimetaja enne pealkirja-arvu, alamkiht 7a.
3. ~~Portaali alamkihid 7a/7b~~ — tehtud failis 39.
4. ~~Definitsiooni aste~~ — tehtud selles käigus (fail 40).
5. **Far-out 4** — uued nurgad mõõtja ja nimetajaga, astme väli iga nurga peal.
6. **Kontrollkäik 4** — failide 38–40 riskantsemad arvud algallikast (sh Turingi PNAS-i seis ja introspektsiooni 20% nimetaja).
7. **Süntees 4** — kas 7a/7b lõhenemine peab vastu, sh ristivälja küsimus; astme ristiväli on nüüd näide, et see töötab.

## Lahtised küsimused

1. Kas aste hinnatakse kõigile 58 kaardile või ainult neile, kus tähenduse väide tehakse (praegu 14 hinnatud, ülejäänud aus null)?
2. Kas „aste puudub" vajab kahte liiki: seaduslik definitsioon ilma astmeta (EL) vs väide ilma mõõtjata (jumal)?
3. Kas alamkiht 7a/7b saab samuti ristiväljaks nagu aste, või jääb seitsmenda kihi sisse (faili 39 küsimus, süntees 4)?

## Allikad (selle käigu otsingukontroll 2026-12-15 browser.search abil; põhi allikas on failid 07, 22, 23, 26, 33, 36, 38, 39 samas kaustas)

- Jones ja Bergen 2025, suured keelemudelid läbivad Turingi testi, arXiv: https://arxiv.org/abs/2503.23674?context=cs.HC
- Berglund jt 2023, pööramisneedus, arXiv: https://arxiv.org/abs/2309.12288
- Lindsey 2025/2026, tekkinud introspektiivne teadlikkus, arXiv HTML: https://ar5iv.labs.arxiv.org/html/2601.01828
- Schaeffer, Miranda ja Koyejo 2023, tekkivad võimed kui miraaž, arXiv HTML: https://arxiv.org/html/2304.15004
- Butlin, Long jt 2023, teadvus tehisintellektis, arXiv: https://arxiv.org/abs/2308.08708
- ARC-AGI-2 käivitamise seis (teine allikas, ainult käivitusarvud): https://aiwiki.ai/wiki/arc_agi_2
- TI-Hüpe, Eurydice, tulemused oodatakse 2026 lõpuks: https://eurydice.eacea.ec.europa.eu/news/estonia-ai-leap-expands-across-general-and-vocational-education
- Failid 07 (definitsiooniraamid), 22 (mõõtmine), 23 ja 33 (oraakel), 26 (kaaslane), 36 (loomade neli astet), 38 (süntees 3), 39 (alamkihid) samas kaustas koos nende allikatega.

*Uuendatud: 2026-12-15 01:29 EET käik, Muse. Fail lisandus, `kaardid.json` ja portaal uuendati vanade koopiatega, midagi ei kustutatud.*
