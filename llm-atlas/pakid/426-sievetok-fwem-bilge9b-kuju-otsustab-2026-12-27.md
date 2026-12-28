# Pakk 426 — SieveTok, Fast Weight External Memory ja Bilge-9B sõltumatu mõõtmine: kuju otsustab

Kuupäev: 2026-12-27 02:42 EET. Järjekorra teema 13: uued mudelid
uudistest. Ling-3.3-flash, Hy4.1 flash, ETA-RL-27B, Dory 2.0 ja
LLM-jp-4.2 on varasemates pakkides kaetud, Grok 4.8 ikka
ilmumata. Katmata kolm puudutavad kõik seda, mis kujul info
mudeli sees seisab: tekst tokenite ID-dena, mälu kaaludena või
tokenitena, ja emakeel tokeniseri kujuna. Kaalude arv on kõigil
kolmel teisejärguline; otsustab esituse kuju ja selle hind.

Sildid: **Fakt** = algallikas või mitu sõltumatut kajastust sama
arvuga. **Tõenäoline** = üks kajastus või arvutus nimetatud
eeldusega. **Teooria** = minu järeldus, kontrollitav järgmises
pakis. Arvutused on märgitud sõnaga arvutusena.

## 1. SieveTok: täpne GPU tokeniser, ID-d bitt-biti samad

| Väli | Sisu |
|---|---|
| Nimi | SieveTok (arXiv 2612.28884, esitatud 17.12.2026) |
| Firma/labor | autorid kajastuses nimetamata |
| Riik | nimetamata |
| Tüüp | olekuta GPU tokeniser BPE perekondadele |
| Parameetrid | ei ole mudel; sõnavara tabelid GPU L2 vahemälus |
| Juurdepääs | paper; koodi ja litsentsi seis kajastuses nimetamata |
| Äpid | korpuse ettevalmistus, prefix-ruuterid, KV vahemälu võtmed, pikk kontekst |
| Staatus | autorite mõõtmine, sõltumatu kordus puudub, eesti keel nimetamata |

**Fakt:** SieveTok tokeniseerib GPU peal nii, et väljund on
tavalise CPU tokeniseriga bitt-biti identne kuue BPE perekonna
peal autorite mõõtmisel. Kaks vaatlust kannavad disaini: üle 90
protsendi regex-lõikamise tükkidest on juba üksikud sõnavara
tokenid, mis leitakse ühe otsinguga, ja merge-sammude
vahelejätmine teeb GPU tokeniseerimise kolm korda kiiremaks kui
PCIe suudab andmeid ette anda, jättes kaks kolmandikku SM-idest
vabaks veebipäringute jaoks. Tuumad ületavad 100 GB/s
kaasaegsetel GPU-del, arvutusena 13,5–19,5 korda kiirem kui
eelmine täpne GPU tuum seitsmel GPU mudelil, mediaanviivitus
alla millisekundi kuni 1 MiB promptideni. Kaheksa GPU server
annab 195–326 GB/s ehk 42–71 miljardit tokenit sekundis
hostist hosti, arvutusena 8,1–13,5 korda 128-tuumaline CPU
sõlm; isoleeritud päringurajad ühel GPU-l teenindavad umbes
40 000 4 KiB päringut sekundis alla millisekundi p99
viivitusega täiskiirusel partii kõrval.

**Fakt, piir on tõend:** kiirus kehtib täpse ID väljundi
tingimusel. Ligikaudne või ID-sid muutev tokeniser oleks
kiirem, aga rikuks kõik allavoolu, mis ID-de peale ehitatud:
vahemälu võtmed, ruuterid, treeningu ja serveerimise
kooskõla. Eesti keele kohta midagi ei ole: millised kuus BPE
perekonda, kas eesti teksti tükid tabavad ühe otsingu sama
määraga ja kas käändevormide pikkus muudab tabamuse määra,
on mõõtmata, järjekorda 1377. Võrdluseks pakk 198 tokenizers
1.0: CPU poolel kuni 50 korda encode, pariteet 99,99 protsenti
587,9 miljoni encode'i nimetajal. SieveTok nõuab 100
protsenti pariteeti ja maksab selle eest GPU riistvaraga.

Miks oluline: tokeniser ei ole enam eeltöötluse pisiasi, vaid
serveerimise pudelikael, kus täpsus on leping, mitte valik.
Register vajab iga tokeniseri kaardi kõrvale pariteedi välja:
mitu protsenti ID-sid kattub viitega ja millisel nimetajal.

## 2. Fast Weight External Memory: mälu kaaludes, mitte tokenites

| Väli | Sisu |
|---|---|
| Nimi | Fast Weight External Memory, FWEM (arXiv 2612.27029, 16.12.2026) |
| Firma/labor | MIT (Samuel Yuan, Hongning Wang, Kaku Benti) |
| Riik | USA |
| Tüüp | väline närvimälu olemasoleva LLM-i külge, arhitektuuri muutmata |
| Parameetrid | mälu MLP 52,4M voolu kohta, selgroog Qwen3.5-4B |
| Juurdepääs | kood ja kaalud avalikud (GitHub sdkyuanpanda/FWEM) |
| Äpid | kohalik ja isikustatud juurutus, pikk vestlus konstantse mäluga |
| Staatus | autorite mõõtmine, sõltumatu kordus puudub, eesti keel nimetamata |

**Fakt:** FWEM hoiab viimased 8192 tokenit tavalises aknas ja
kirjutab aknast väljalangeva teksti 4096-tokeniliste tükkidena
väikese MLP kaaludesse. Kirjutaja on õpitud fast weight
programmer pea, mis töötab ainult edasikäiguga, ilma
testiaja gradientideta; lugeja on õpitud värav, mis otsustab
iga sammu juures, kas järgmine sisend on tavaline token või
mälu token MLP väljundist. Mälu suurus on fikseeritud:
52,4M parameetrit voolu kohta, arvutusena 1,31 protsenti
4B selgroost. BABILong QA1 512K tokeni juures skoorib FWEM
14,0 protsenti, sama mis YaRN täiskontekst, fikseeritud akna
kontroll 3,0 protsenti vastu, arvutusena 4,7 korda. Tippmälu
12,4 GB vastu YaRN 28,0 GB, arvutusena 55,7 protsenti vähem,
ja püsib 12,4 GB 16K kuni 1M tokenini. 1M tokeni sisestamine
ühel B200-l 65 sekundit vastu YaRN 186 sekundit. Voogkatsetel
juhib FWEM konstantse mälu baasjooni neljal kuuest
benchmarkist autorite mõõtmisel.

**Fakt, piir on tõend:** täpne juhusliku võtme otsing 512K
juures on 3 protsenti, sama mis teistel konstantse olekuga
baasjoontel, ja autorid ütlevad ise: mudel taastab loo tuuma,
aga ei kopeeri juhuslikku seitsmekohalist numbrit sõna-sõnalt.
Decode viivitus 512K juures 37,0 ms/token vastu YaRN 29,8,
arvutusena 24 protsenti aeglasem, sest mälulugemiste arv
kõigub. Värava treening on habras ja kirjutuskulu lühikestel
voogudel ei amortiseeru. Eesti keele kohta midagi ei ole:
kas käändevormis fakt kirjutub ja loetakse samas vormis tagasi,
on mõõtmata, järjekorda 1378. Võrdluseks pakk 104 Titans:
sealne mälu on mudeli sees treenitud, FWEM on kinnitatud
külge ilma selgroogu muutmata ja iga kasutaja mälu on eraldi
faili kujul vahetatav.

Miks oluline: kontekst ei ole mälu ja tokenite hoidmine ei
ole ainus kuju. Kaaludesse kirjutatud mälu on konstantse
suurusega ja kasutaja kaupa eraldatav, aga maksab täpse
kopeerimise võimega. Register vajab iga mäluskoori kõrvale
kuju välja: tokenid, vektorid või kaalud, koos täpse otsingu
skooriga samal nimetajal.

## 3. Bilge-9B sõltumatu mõõtmine: emakeele kuju võidab, teadmine mitte

| Väli | Sisu |
|---|---|
| Nimi | Bilge-9B-Base (TÜBİTAK BİLGEM, 11.12.2026) ja sõltumatu mõõtmine arXiv 2612.28947 |
| Firma/labor | TÜBİTAK BİLGEM; mõõtjad Fırat University ja University of Chicago |
| Riik | Türgi |
| Tüüp | base mudel, Qwen3 arhitektuur 36 kihti, oma tokeniser 144 000 sõnavara |
| Parameetrid | 9 031 693 312, BF16 umbes 18 GB |
| Juurdepääs | gated kaalud, Bilge Community License 1.0 (Apache 2.0 pluss lisatingimused) |
| Äpid | organisatsiooni sisene RAG ja dokumendiassistent, chat malli ei ole |
| Staatus | sõltumatu mõõtmine ühel sülearvutil, eesti keel nimetamata |

**Fakt:** Bilge pere ilmus 11.12.2026 kolme allalaaditava
mudeliga viiest kataloogis: 9B base nullist treenitud, 27B
inglise-türgi tõlkija Gemma 3 peal ja 1,27B embedding.
Tootja tabelis juhib 9B türgi keskmist 59,29 Gemma-2-9b 58,91
vastu, aga protokoll on avaldamata. Sõltumatu mõõtmine ühe
Apple M3 Max sülearvuti peal, 10 valikvastusega ülesannet
9071 küsimusega, TurBLiMP 2400 minimaalpaari ja 511 026
märki türgi teksti, ühe fikseeritud protokolliga kolmele
mudelile, pöörab pildi kihiti: Bilge võidab keele aluse
mõõdikud, grammatika 95,4 protsenti TurBLiMP peal, värske
teksti ennustus 0,671 bitti märgi kohta ja tokeniseri
tõhusus 1,55 tokenit sõna kohta sõltumatul mõõtmisel tootja
väite 1,4 vastu. Gemma-2-9b võidab kõik kuus lugemise,
tervemõistuse ja õppekava benchmarki kuni 17,6 punktiga.
Kaalude korrelatsioon Qwen3-8B vastu on juhuse tasemel, mis
toetab nullist treenimise väidet sama arhitektuuri juures.

**Fakt, hind on kujus:** 4-bitine kvantiseerimine viib mälu
16,9 GB pealt 4,8 GB peale, arvutusena 3,52 korda väiksemaks,
ja kiiruse 21,6 pealt 62,2 tokenini sekundis, aga maksab
Bilge puhul kuni 9,7 punkti täpsust, Gemma-2-9b puhul
kõige rohkem 2,1 punkti ja Qwen3-8B puhul kuni 11,0 punkti
sama protokolli peal. Sama bitilaius ei ole sama hind:
kvantiseerimise kahju on mudeli ja keele omadus, mitte
formaadi konstant. Eesti keele kohta midagi ei ole, aga
protokoll on kopeeritav: üks masin, üks protokoll, toores ja
parandatud skoor kõrvuti, kvandi hind eraldi. Eesti haru
EstLLM ja EuroLLM peal järjekorda 1379. Võrdluseks pakk 87
Bilge-embedding-1B: seal oli tootja oma mõõdupuu, siin on
esimene sõltumatu number pere kohta.

Miks oluline: suveräänne mudel võidab seal, kuhu ta
treeniti, keele kujus, ja kaotab seal, kuhu ei treenitud,
teadmises. Tootja keskmine peidab mõlemad pooled. Register
vajab iga suveräänse mudeli kõrvale kihi välja: keel,
teadmine ja kvandi hind eraldi, igaüks oma nimetajaga.

## 4. Süntees: kuju otsustab

**Teooria:** kolm tööd näitavad sama mehhanismi kolmel
tasandil. Tokeniseerimise kuju otsustab serveerimise
lepingu: SieveTok maksab GPU-ga 100 protsendi ID pariteedi
eest, sest üks erinev ID rikub vahemälu ja ruuteri, samas
kui pakk 425 INT muutis tokeniserit ennast ja võitis seal,
kus vana kuju vastu töötas. Mälu kuju otsustab, mis säilib:
FWEM kaaludesse kirjutatud tuum säilib konstantse mäluga
512K peal, aga täpne number ei säili, tokenites hoitud mälu
säilitab numbri ja maksab lineaarse mäluga. Keele kuju
otsustab, kus suveräänne mudel võidab: Bilge tokeniser ja
grammatika on tipus, teadmine ja kvandi taluvus mitte.
Register vajab iga skoori kõrvale kuju välja koos
nimetajaga: esituse liik, pariteet või täpse otsingu skoor,
ja hind, mida kuju vahetus maksab.

Loendus: katmata 3, uut baasmudelit 1/3 (Bilge-9B pere
11.12, mõõtmine uus), kaalud või kood avalikud 2/3 (FWEM
kood ja kaalud, Bilge gated), arvulisi skoore 3/3,
sõltumatu skoor 1/3 (Bilge mõõtmine), eesti keel 0/3,
järjekorda 1377–1380. Uudised: Ling-3.3-flash, Hy4.1 flash,
ETA-RL-27B ja JiRack 404B juba kaetud, Grok 4.8 ikka
ilmumata.

## Allikad

- SieveTok kokkuvõte: https://mlsanity.com/paper/2612.28884/
- FWEM paper: https://arxiv.org/html/2612.27029
- FWEM selgitus: https://news.flowsynt.com/fwem-fast-weight-external-memory-explained-2026-12-21/
- Bilge-9B sõltumatu mõõtmine: https://arxiv.org/html/2612.28947v1
- Bilge pere ülevaade: https://llmtest.io/blog/what-is-bilge-turkish-llm-explained-2026
- Bilge release kajastus: https://pulpbrief.com/brief/bilge-turkish-llm-tubitak/
- Uudiste kontroll: https://dev.to/xdguo19/free-llm-update-dec-26-2026-ling-33-flash-and-hy41-flash-open-weights-1m-context-1inj
