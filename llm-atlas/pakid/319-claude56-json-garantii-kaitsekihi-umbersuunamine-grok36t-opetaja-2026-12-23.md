# Pakk 319 — Claude 5.6 JSON garantii kadumine, kaitsekihi ümbersuunamise praktika ja Grok 3,6T õpetajaroll

Kuupäev: 2026-12-23 18:27 EET run. Järjekorra ülemine teema 13 (uued
huvitava omadusega mudelid uudistest). Uudiste kontroll: Grok 4.8 ei ole
23.12 seisuga ikka ilmunud, dokumentatsioonis on uusim Grok 4.7 hinnaga
2/6 USD 1M tokeni kohta; 3,6T treening on lubatud homme 24.12 (pakid
141, 312, 317, 318). GLM-5.4 kaalud, SenseNova Decision, ERNIE 5.5
Flash Base, Kimi K3.2 Flash ja CyberWarBench tulemused on pakkides 271,
274, 305, 313 ja 317 juba sees, neid siin ei korrata.

## 1. Claude 5.6 Structured Outputs v2: garantii asemel stop_reason

**Fakt:** Anthropic muutis Structured Outputs dokumentatsiooni: mudelitel
hilisem kui Claude 5.5 ei ole JSON skeemi vastavus enam garanteeritud,
väljund "might never match your schema". Piir käib versiooninumbri, mitte
release kuupäeva järgi, seega Claude 5.5, Fable 5.2 ja Mythos Preview
säilitavad range jõustamise. Skeemipäringud ei liigu uuematele mudelitele
aliaste ega vaikimisi fallback'ide kaudu ilma arendaja sõnaselge
valikuta. Muutus puudutab nii `output_config.format` JSON väljundit kui
tööriistu `strict: true` lipuga ja Anthropic nimetab seda ise breaking
change'iks.

| Väli | Claude 5.5 ja varasem | Claude 5.6 (Opus/Sonnet) |
|---|---|---|
| Skeemi garantii | garanteeritud, parse viga ei tule | garantii puudub |
| Ebaõnnestumise signaal | ei esine | `stop_reason: schema_enforcement_failed`, HTTP 200 |
| Arveldamine ebaõnnestumisel | ei esine | arveldatakse täielikult |
| Batch | ei esine | märgitakse succeeded, arveldatakse |
| Amazon Bedrock | ei esine | 400 viga, mitte 200 |
| SDK automaatne retry | ei vaja | ei tee, arendaja kood peab tegema |
| Strict tööriistade ülempiir | 20 päringu kohta | 256 päringu kohta |
| Hind | Opus 4/20, Sonnet 2/10 USD 1M | sama hind kui 5.5 (pakk 260) |

**Fakt:** arveldamine ulatub nähtamatusse. Tekst, mille mudel genereerib
enne JSON või tööriistakõne algust ja mida API tagasi ei saada,
arveldatakse ikka ja loeb `max_tokens` piiri sisse; Anthropic soovitab
`max_tokens` eelarvet umbes kahekordistada. Ka kehtiv JSON võib sisaldada
väljamõeldud väärtusi puuduvate väljade täitmiseks, vahele jäetud
valikulist välja, mille sisend andis, või nimekirja, mis peatub ühe
elemendi järel. Voogedastus tuleb suuremate tükkidena pausidega kuni 30
sekundit ja structured output koos sisseehitatud veebiotsinguga kaotab
tsitaadid täielikult. Vastukaaluks kadusid mitmed 5.5 keerukuspiirangud
ja fikseeritud preset väärtusi järgitakse täpsemalt.

**Fakt:** mõõtmised on üksikud ja nimetajaga. Avaldatud võimatu skeem
(iga objekt peab sisaldama teist, lõputult) peatus mõlemal mudelil
`schema_enforcement_failed` põhjusega ja arveldas 142 tokenit Opusil ja
269 tokenit Sonnetil, arvutusena 1,89x vahe sama ülesande peal.
Piltide koordinaatide pika nimekirjana väljastamise benchmarkis oli
ebaõnnestumise määr 7 protsenti; Anthropicu platvormitiimi vastus oli, et
ebaõnnestumised peaksid olema väga haruldased ja dokumentatsiooni
täpsustatakse. Väljamõeldud väärtustega vastus tuli tavalise `end_turn`
põhjusega, seega uus stop_reason ei püüa sisulist väljamõtlemist, ainult
skeemi mittevastavust.

**Teooria:** see on API lepingu muutus, mitte mudeli skoor. Garantii oli
platvormi omadus, mis kadus versioonipiiril ilma hinnamuutuseta, ja kulu
liikus arendajale kolmes kohas: retry loogika, `max_tokens` kahekordne
eelarve ja arve ebaõnnestunud ning nähtamatu väljundi eest. Register
vajab iga API mudeli kõrvale lepingu välja: milline garantii kehtib
millisest versioonist, kuidas ebaõnnestumine signaali annab igal pinnal
(otsene API 200, batch succeeded, Bedrock 400) ja kas ebaõnnestumine
arveldatakse. Eesti keele kohta allikates midagi ei ole; skeemi
järgimine eesti väljade ja käändevormidega on mõõtmata.

## 2. Kaitsekihi ümbersuunamine praktikas: neli kategooriat, kolm sihtkohta

**Fakt:** Opus 5.6 ja Sonnet 5.6 kaitsekiht ei keeldu enamasti, vaid
suunab päringu vaikselt varasemale mudelile ja teatab sellest. Neli
kategooriat maanduvad kolmes eri kohas ja languse sügavus erineb.

| Kategooria | Sihtkoht Opus 5.6 pealt | Märkus |
|---|---|---|
| Bioloogia | Opus 5 | 5.6 ilma kaitsekihita täidab tootja sõnul CB-2 läve |
| Krüptograafia ja kõrgem matemaatika | Opus 5.5 | kõige laiem võrk |
| LLM eeltreening (andmed, tokenizerid, arhitektuurid, optimeerijad, skaalimine) | Opus 5.5 | ainult Opusil, pakk 176 |
| Küberturbe exploit'id | Opus 4.8 | kõige sügavam langus, kaks põlvkonda tagasi |

Sonnet 5.6 suunab samad kategooriad Sonnet 5.5 peale. Vestlus jääb
varasemale mudelile, kuni kasutaja valiku tagasi muudab, ja algne küsimus
vestluses võib filtri uuesti käivitada. Kontroll katab kõike, mida mudel
loeb: manustatud fail, otsingutulemus või varasema vestluse mälu võib
käivitada ka kahjutu sõnumi juures. Automaatse vahetuse saab seadetes
välja lülitada.

**Fakt:** tootja käivitumismäärad ja spetsialisti kogemus lahknevad
nimetaja järgi. Anthropicu arvud: bioloogia ja küber alla 0,5 protsendi
istungi kohta, krüptoanalüüs ja eeltreening alla 0,1 protsendi.
Matemaatikute raportid kahe päeva jooksul: MathArena eeljooks keeldus
50 protsendil küsimustest ja esimese 25 probleemi peal käivitus kaitse
10 korral, arvutusena 40 protsenti; MIT teadlane proovis üle 20 vana
vestluse ja ükski tema tööga seotud ei läinud läbi; aritmeetilise
geomeetria küsimus liikus kohe Opus 5.5 peale. Filtri ulatus tootja enda
sõnul: enamik krüptograafia, arvuteooria, keerukusteooria ja
kvantalgoritmide uurimistööd, lisaks osa algebralist geomeetriat ja
kombinatoorikat. Põhjus on 08.12 keeld ja väide, et Anthropicu ja OpenAI
teadlased leidsid avaldamata mudelite testimisel nõrkusi
krüptograafiaalgoritmides; kitsendamise kuupäeva ei ole.

**Fakt:** arveldamine jaguneb käivitumise hetke järgi. Enne vastuse
algust blokeeritud krüptopäringut ei arveldata; poole pealt blokeeritud
arveldatakse loetu ja kirjutatu ulatuses ning asendusmudeli vastus
arveldatakse eraldi selle mudeli hinnaga. Turva- ja
eluteaduste organisatsioonidele on kontrolliprogrammid laiema
juurdepääsu jaoks, matemaatikutele sellist programmi esitatud ei ole.

**Teooria:** keskmine istung ja spetsialisti istung on eri nimetajad
sama filtri peal: alla 0,1 protsendi kõigist istungitest ja 40
protsenti matemaatiku probleemidest saavad mõlemad korraga tõesed olla.
Register vajab kaitsekihi kõrvale kolme välja: sihtkoht kategooria
kaupa (mitte üks fallback), käivitumismäär koos nimetajaga (istung
versus valdkonna ülesanne) ja arveldamise reegel käivitumise hetke
järgi. See ühendab pakid 129 (kaitsekihi versioon), 130 (valepositiivne
ja valenegatiivne eraldi) ja 176 (võimekuslagi): nüüd on näha, et lagi
ei ole ainult eeltreeningul, vaid igal kategoorial oma põrand.

## 3. Grok 3,6T õpetajaroll ja 4.8 nime liikumine

**Fakt:** 21.12 postituses ütles Musk, et 3,6T looped mudel alustab
treeningut nädala lõpus, on liiga suur tõhusaks serveerimiseks ja saab
olema õpetaja ning RL hindaja. See muudab paki 141 pilti: suurim mudel
ei ole toode, vaid sisemine õpetajamudel paki 97 klassis, ja selle mõju
jõuab kasutajani väiksemate mudelite kaudu, mida ta treenib ja hindab.
1,8T looped mudel lõpetab tema sõnul treeningu sel nädalal ja tuleb
Grok 4.9 nime all umbes jaanuaris; 3,6T treeningu algus on 24.12, kaks
korda 1,8T kontekstipikkusega algusest peale.

**Fakt:** Grok 4.8 nimi on liikunud mudelilt mudelile. Septembris oli
4.8 Musk'i sõnul 2,5T mudel; detsembris ütles ta, et 1,7T mudel ületab
2,5T mudelit oluliselt ja ilmub 4.8 nime all. Arvutusena on sama nime
all parameetreid -32 protsenti vähem. 22.12 seisuga oli ametlikus
dokumentatsioonis uusim ikka Grok 4.7 hinnaga 2/6 USD ja AA Intelligence
Index v5.1 skooriga 34 (xhigh), tabeli tipp 62. 4.8 on lubatud nädalal
21.–27.12, seega aken on 23.12 seisuga ikka lahti, aga ühtegi API ID-d,
hinda ega benchmarki avaldatud ei ole.

**Tõenäoline:** õpetaja-ainult lipulaev on registris uus juurdepääsu
vorm kõrvuti API, kaalude ja gated beeta kõrval: mudel, mille
olemasolu teatatakse, aga mida keegi väljaspool ei testi, ja mille
kvaliteeti saab hinnata ainult õpilaste kaudu. Sama muster on pakis 27
vaikivate laborite ja pakis 97 õpetajamudelite juures, aga siin on
õpetajaroll tootja enda sõnul planeeritud, mitte tagantjärele
järeldatud. Register vajab välja: kas mudel serveeritakse, on õpetaja
või mõlemat, ja õpilase kaardile õpetaja nimi ka siis, kui õpetajat
ennast ei müüda.

## Loendus

Loendusmeetod: selles runis katmata read, iga muutus või mudel üks rida.
Kattmata 3 rida: Structured Outputs v2 leping, kaitsekihi ümbersuunamise
praktika, Grok 3,6T õpetajaroll koos 4.8 nime liikumisega. Kaalud väljas
0/3, API leping 2/3, lubadus 1/3. Litsents ei puutu ühtegi rida.
Sõltumatu mõõtmine 1/3 osaliselt (MathArena eeljooks ja võimatu skeemi
katse üksikute nimetajatega), tootja arv 2/3. Eesti keel nimetatud 0/3.
Uued järjekorra teemad 1045–1047.

## Kuumad leiud

1. **Fakt:** Claude 5.6 kaotas garanteeritud JSON skeemi: ebaõnnestumine
   tuleb HTTP 200 ja `schema_enforcement_failed` põhjusega, arveldatakse
   täielikult ka batchis succeeded märgi all, Bedrockis tuleb 400, ja
   nähtamatu eeltekst arveldatakse `max_tokens` sisse nii, et Anthropic
   soovitab eelarvet umbes kahekordistada. Miks oluline: garantii oli
   platvormi omadus ja selle kadumine versioonipiiril on registri
   lepingu väli, mitte mudeli skoor.
2. **Fakt:** võimatu skeemi katse arveldas 142 tokenit Opus 5.6 ja 269
   tokenit Sonnet 5.6 peal, arvutusena 1,89x vahe sama ülesande peal, ja
   väljamõeldud väärtused tulid tavalise `end_turn` põhjusega läbi.
   Miks oluline: uus stop_reason püüab kuju, mitte sisu, ja
   ebaõnnestumise hind sõltub mudelist ka siis, kui vastust ei ole.
3. **Fakt:** Opus 5.6 kaitsekihi neli kategooriat maanduvad kolmes
   kohas: bioloogia Opus 5, krüpto/matemaatika ja eeltreening Opus 5.5,
   küber Opus 4.8 peale. Tootja käivitumismäär on alla 0,1 protsendi
   istungi kohta krüptol, MathArena eeljooksul käivitus kaitse 10/25
   probleemi peal ehk arvutusena 40 protsenti. Miks oluline: keskmine
   istung ja spetsialisti ülesanne on eri nimetajad ja mõlemad arvud
   saavad korraga tõesed olla.
4. **Fakt:** Grok 3,6T ei tule tootja sõnul serveerimisse: liiga suur
   tõhusaks serveerimiseks, saab õpetajaks ja RL hindajaks, treening
   algab 24.12. Grok 4.8 nimi liikus septembri 2,5T mudelilt detsembri
   1,7T mudelile, arvutusena -32 protsenti parameetreid sama nime all,
   ja 23.12 seisuga on dokumentatsioonis uusim ikka 4.7. Miks oluline:
   õpetaja-ainult lipulaev on oma juurdepääsu vorm ja nimi ilma
   mudelita ei ole register.
5. **Teooria:** kolm rida, üks ühine joon: väärtus on tingimuses, mis
   kehtib arvu kõrval — garantii versioonipiir, filtri nimetaja ja
   õpetajaroll parameetrite kõrval. Register, mis kirjutab ainult
   mudeli, hinna ja skoori, loeb kõik kolm valesti.

## Allikad

- https://www.notebookcheck.net/Anthropic-announced-Claude-5-6-kills-guaranteed-JSON-outputs-and-bills-you-when-it-fails.1485918.0.html
- https://news.sulat.com/2026/12/23/claude-structured-outputs/
- https://www.ferres.tech/en/blog/claude-5-6-structured-outputs-sem-garantia-de-schema
- https://vitenews.com/en/posts/claude-5-6-bo-cam-ket-xuat-json-chuan-lap-trinh-vien-van-mat-4c947cad
- https://www.slate.co.il/en/news/2026-12-23-mathematicians-say-claude-opus-5-6-blocks-math
- https://loopandstack.tech/posts/claude-opus-56-keeps-downgrading-itself/
- https://timesofinnovation.com/articles/claude-math-curbs-lock-out-researchers-after-opus-5-6-launch
- https://oossa.com/en/claude-s-newest-model-refused-half-the-questions-in-a-math-test
- https://yuyangllc.com/articles/grok-4-8-version-name-2-5t-to-1-7t/
- https://aifrontierpost.com/articles/musk-grok-4-8-next-week-4-9-3-6t-roadmap-dec17/
