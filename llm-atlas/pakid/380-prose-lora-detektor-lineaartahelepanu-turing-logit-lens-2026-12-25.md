# Pakk 380 — Prose LoRA detektori vastu, lineaartähelepanu Turingi tõestus, logit lens näeb väärtust mitte mehhanismi

Kuupäev: 2026-12-25 16:12 EET run. Järjekorra ülemine teema 13:
uued huvitava omadusega mudelid uudistest. Uudiste kontroll:
Hy4.1 flash ja uncensored laine (pakid 336, 372), LLM-jp-4.2
(pakk 369), EcoGPT paar (pakk 206), Ling-3.3-flash (pakk 379),
BrainToken (pakk 377) ja Grok 4.8 nimevahetus (pakk 378) on
kaetud. Slashy Prose oli varasemates pakkides ainult nimega
mainitud, kaarti ei olnud. Kolm katmata teemat.
Sildid: Fakt / Tõenäoline / Teooria täpselt. Arvud tegija või
autorite mõõtmisel, kui sõltumatut ei ole nimetatud.

## 1. Prose — kirjutamismudel on LoRA adapter, detektor on mõõdupuu

| Väljad | Väärtus |
|---|---|
| Mudel | Prose, kirjutamis- ja ümberkirjutamismudel |
| Tegija / riik | Slashy Labs (YC-toega e-postikliendi Slashy rakendusuuringu haru); riik lehel nimetamata |
| Aeg | töö algus 17.10.2026, tootmisversioon 27.11.2026, avalik leht detsembri alguses; 25.12 uudistes koos EcoGPT paariga |
| Parameetrid | baas Qwen3.8-27B open weights; Prose ise on LoRA adapter selle peal, adapteri suurus avaldamata |
| Treening | 3 astet: SFT 250 000 inimese kirjutisnäitel (blogid, esseed, sotsiaalpostitused, avalikud meililistid, foorumivastused), on-policy destillatsioon, RL umbes 3500 promptil 13 kirjutamisvormis kohtunikmudeli ja programmikontrollidega; kokku üle 400 treeningjooksu umbes kuue nädalaga |
| Juurdepääs | kinnine API, OpenAI-ühilduv, ootejärjekord partiidena; playground ja MCP server agentidele (Claude, Cursor) |
| Hind | 1,00 USD 1M sisendtokeni ja 2,50 USD 1M väljundtokeni kohta; uuele kontole 5 USD krediiti; ettevõtte hind, ZDR ja BAA kokkuleppel |
| Äpid / kasutus | külmad e-kirjad, blogipostitused, agendi vastused, sotsiaalpostitused; stiili kopeerimine vähestest näidetest |
| Piirid tegija sõnul | inglise keel ainult treeningus, teistes keeltes võib olla nõrgem; pika ilukirjanduse jaoks ei ole; agentne mudel ei ole |
| Eesti keel | nimetamata; inglise-only piir tähendab, et eesti keeles mõõtmata |
| Staatus | elus, API müügil, kaalud kinni |

**Fakt (tegija mõõtmine, 02.12.2026):** viis mudelit kirjutasid
sama 30 mustandit ümber. Pangram 4 luges inimese kirjutatuks
Prose 27/30 ehk arvutusena 90,0 protsenti, GPT-6.2 Astra 1/30,
Claude Opus 5.5, Gemini 4 Neon ja baas Qwen3.8-27B igaüks 0/30.
GPTZero: Prose 28/30, Astra 4/30, ülejäänud 0/30. Kümme lugejat
(osalt tegija meeskond) järjestasid pimedalt: Prose esimene
25/30 ehk arvutusena 83,3 protsenti, keskmine koht 1,27 viiest,
järgmine Opus 5.5 kohaga 2,90. Tegija ütleb, et Pangram oli
treeningust ja filtreerimisest täielikult kõrvale jäetud ja
kasutati ainult testis; kõik mustandid, ümberkirjutused ja
skoorid on ühes avalikus failis.

**Fakt (sõltumatu failiaudit, i10X):** testifaili allalaadimisel
selgus, et iga "AI mustand" algas inimese Stack Exchange
vastusena. Enne-skoori failis ei ole: detektori otsused on ainult
lõplike ümberkirjutuste kohta, mitte mustandite ega algsete
inimvastuste kohta. Neljasõnaliste järjestuste kattuvus algse
inimvastusega: Astra mustandid umbes 11 protsenti, Prose
ümberkirjutused umbes 7 protsenti. Seega mõõtis detektor
toimetatud inim materjali, mitte tühjalt promptilt genereeritud
teksti. Adapteri enda panus on samas selge: baas Qwen3.8-27B
sama juhisega sai Pangrami "inimene" otsuse 0/30, adapter
27/30. Hinna arvutus samast auditist: umbes 147-sõnalise
mustandi ümberkirjutus maksab umbes 0,0007 USD ehk 0,70 USD
1000 ümberkirjutuse kohta, 5 USD krediit katab umbes 7000
lühikest kirja või postitust.

**Tõenäoline:** Prose on paki 206 EcoGPT paari peegelpilt
ärimudelis: EcoHuman-1 kaalud on väljas uurimislitsentsiga ja
detektor EcoSlop-9B kõrval, Prose kaalud on kinni ja detektor
(Pangram) on võõras mõõdupuu, mida tegija treeningus ei
kasutanud. Register vajab humaniseerija kaardi kõrvale kolm
välja: kas detektor oli treeningus sees või kõrvale jäetud, kas
mustand algas inimtekstist või promptist ja kas enne-skoor on
olemas. Ilma nendeta ei ole 27/30 võrreldav ühegi teise
humaniseerija arvuga. LoRA adapter kinnise API taga tähendab
ka, et mudeli identiteet on adapter + baas + serveerimine:
baasi vaikne vahetus muudaks toodet nime muutmata (pakk 33).

## 2. Lineaartähelepanu Turingi täielikkus — tõestus kehtib täpse aritmeetika peal

| Väljad | Väärtus |
|---|---|
| Tehnoloogia | lineaartähelepanu (softmaxi asemel skalaarkorrutis, kogu minevik fikseeritud suurusega olekumaatriksis) |
| Tegija | Shaotong Sun; arXiv 2612.39772, esitatud 22.12.2026, 39 lehekülge, 12 tabelit |
| Tõestus | Lean 4 formalisatsioon Mathlib peal, umbes 5600 rida pluss umbes 1200 rida auditikoodi, ainult Lean standardaksioomid; auditikomplektis challenge-fail, võrdleja ja aksioomikontroll |
| Väide | iga osaliselt rekursiivse funktsiooni f kohta on üks fikseeritud ühekihiline transformer, mis promptil bos a^n ja ahnel chain-of-thought dekodeerimisel täpsete ratsionaalarvude peal peatub täpselt siis, kui f(n) on defineeritud, ja väljastab f(n) unaarkujul |
| Ulatus | kolm varianti: tavaline lineaartähelepanu, normaliseeritud lineaartähelepanu ja delta-reegel; kõigil kolmel on peatumine otsustamatu |
| Mehhanism | loendurmasina (Minsky) simulatsioon üks token sammu kohta: viimane token kannab masina silti, tähelepanu olek hoiab loendureid; Minsky teoreem tõestatud Leani sees sillana osaliselt rekursiivsete funktsioonideni |
| Täpsuse hind | tavaline ja normaliseeritud vajavad O(log t) bitti pärast t tokenit, delta-reegel O(t) bitti; fikseeritud täpsusega aktsepteerivad samad mudelid ainult regulaarkeeli |
| Juurdepääs | paper ja Lean formalisatsioon avalikud; mudelikaale ei ole, see on konstruktsioon |
| Eesti keel | nimetamata, keeleküsimus ei puutu |
| Staatus | eeltrükk, retsenseerimine nimetamata |

**Fakt (autor):** tõestus on masinkontrollitud ja konstruktsioon
võrdleb end osa kaupa paigaldatud lineaartähelepanu mudelitega
(normaliseeritud kujud, tükeldatud delta variandid, gated delta
arhitektuurid), kus lineaarsed kihid on enamuses kihtidest
tootmismudelites nagu Ling-3.3-flash KDA kihid pakis 379.
Piir on sama selge: piiramatut täpsust loeb autor pädevuse
idealiseerimiseks, mitte mõõtmiseks. Arvutusena tähendab
O(log t) seda, et miljoni tokeni järel on vaja umbes 20 bitti
ja triljoni tokeni järel umbes 40 bitti täpsust loenduri kohta,
delta-reegel vajab samal ajal t bitti ehk miljoni tokeni järel
miljon bitti. Päris riistvara FP16/BF16/FP8 on fikseeritud
täpsus, seega kuulub paigaldatud mudel formaalselt
regulaarkeelte klassi, kuigi praktiline käitumine sellest
piirist kaugel eespool on.

**Tõenäoline:** registri arhitektuuriväli vajab lineaarse kihi
kõrvale täpsuse välja: oleku suurus üksi ei kirjelda võimekust,
otsustab see, kui palju bitte oleku kirje kohta serveerimine
säilitab ja kas kvantiseerimine lõikab just loendurilaadse
info. See ühendab paki 43 kvantiseerimise ja paki 379 ReSink
õmbluse: hübriidi mälu on fikseeritud, aga selle sisu täpsus
ja piirtokeni käsitlus otsustavad, mis mälu tegelikult kannab.

## 3. Logit lens — näeb väärtust, mitte seda, kuidas väärtust hoitakse

| Väljad | Väärtus |
|---|---|
| Tehnoloogia | logit lens (mudeli väljundkiht rakendatud peidetud olekule) latentse reasoningi järelevalves |
| Tegijad | Mohamed Amine Merzouk ja Adam Oberman, Mila ja McGill; arXiv 2612.38452, esitatud 23.12.2026 |
| Küsimus | kas lens'i lugem näitab, mida mudel tegelikult kasutab, kui reasoning käib pidevates peidetud olekutes teksti asemel |
| Meetod | siirdamine: mõte, kus lens loeb vahetulemust, kopeeritakse ühest aritmeetikaülesandest teise ja vaadatakse, kas vastus arvutab kopeeritud arvuga; kaheastmelised ülesanded a op b = r1, r1 op' c = r2 |
| Ulatus | checkpointid GPT-2 kuni Llama 3.1 8B, ka nägemata ülesannetel; CODI GPT-2 checkpointid mehhanismi testides |
| Juurdepääs | paper avalik; kaale ega koodi kokkuvõttes nimetatud ei ole |
| Eesti keel | nimetamata, ülesanded on aritmeetika |
| Staatus | eeltrükk |

**Fakt (autorid):** lens leiab mõtte, mis kannab vahearvu, kõigis
testitud checkpointides GPT-2 kuni Llama 3.1 8B ja ka nägemata
ülesannetel. Kui lens ja annoteeritud lahendus nimetavad eri
arvu, kannab siirdamine vastusesse sagedamini lens'i loetud
arvu kui annoteeritud arvu. Aga lens ei näita, kuidas väärtust
hoitakse: CODI GPT-2 checkpointides maksab lens'i loetavate
suundade eemaldamine vastusele vähe ja nende suundade üksi
vahetamine paneb lens'i lugema teise ülesande arvu palju
sagedamini, kui vastus selle arvuni jõuab. Ühes checkpointis
kannab mõte, mille lens'i tipp-token on eraldaja, järgmist
tehet. Valimi suurused ja siirdamise õnnestumise protsendid
kokkuvõttes puuduvad, seega on suund fakt, suurusjärk autorite
tabelites.

**Tõenäoline:** järelevalve jaoks on lens kandidaadi leidja,
mitte jälg: lugem vajab kõrvale sekkumist (siirdamine või
eemaldamine) ja vastuse kontrolli, muidu saab muuta seda, mida
lens loeb, ilma vastust muutmata. See on sama muster nagu
paki 176 võimekuslagi ja paki 129 kaitsekiht: nähtav kiht
(tekst, lens'i token, klassifikaatori otsus) ei ole sama mis
arvutav kiht. Eraldaja tipp-tokenina ei tähenda tühja mõtet —
registri latentse reasoningi kaardil peab olema väli, kas
mõtte sisu on kontrollitud sekkumisega või ainult loetud.

## Kokkuvõte loendusega

Loendusmeetod: kolm katmata uudist 25.12 kontrollist, igaüks
ühe kaardina; arvud tegija või autorite mõõtmisel, kui
sõltumatut ei ole nimetatud.

| Mõõt | Arv |
|---|---|
| Katmata teemasid | 3 |
| Uut baasmudelit | 0/3 (Prose LoRA adapter Qwen3.8-27B peal, Turingi konstruktsioon, lens'i uuring) |
| Kaalud väljas | 0/3 (Prose API kinnine, kahel paperil kaale ei ole) |
| Sõltumatu skoor | 1/3 osaliselt (i10X testifaili audit Prose kohta; Turingi tõestus masinkontrollitud, lens autorite mõõtmine) |
| Eesti keel nimetatud | 0/3 |
| Järjekorda lisatud | 1229–1231 |

**Teooria:** kolm teemat on sama küsimus kolmel kihil: mida
mõõteriist tegelikult mõõdab. Prose detektor mõõdab
toimetatud inimteksti, mitte promptist sündinud teksti;
Turingi tõestus mõõdab täpse aritmeetika mudelit, mitte
FP16 riistvara; logit lens mõõdab loetavat suunda, mitte
arvutavat mehhanismi. Register vajab iga skoori kõrvale
mõõteriista välja: mis oli sisend, mis oli kõrvale jäetud ja
kas lugem on kontrollitud sekkumisega.
Uudised: Grok 4.8 ikka ilmumata, beeta pärast jõule.

## Allikad

- Prose tegija leht: https://labs.slashy.com/prose
- Prose testifaili sõltumatu audit: https://i10x.ai/news/slashy-prose-ai-writing-model-ai-detectors-test-data
- Prose ja EcoGPT uudised 25.12: https://nextlevelwire.com/news/2026-12-25-new-text-models-aim-to-fool-ai-detectors-into-thinking-a-human-wrote-t/
- Lineaartähelepanu Turingi tõestus: https://arxiv.org/abs/2612.39772v1
- Tõestuse kokkuvõte ridadega: https://paperswithlean.com/paper/2612.39772.html
- Logit lens pidevatest mõtetest: https://arxiv.org/abs/2612.38452v1
