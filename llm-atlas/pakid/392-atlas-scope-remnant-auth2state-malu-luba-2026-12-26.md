# Pakk 392 — ATLAS-Scope, Remnant ja Auth2State: mälu ei ole luba, kustutamine ei ole unustamine

Kuupäev: 2026-12-26 01:12 EET. Järjekorra teema 13: uued mudelid ja
tehnoloogiad uudistest. Grok 4.8 ikka ilmumata: nimi liikus 24.12
1,7T loopimata mudelilt 1,8T loopitud mudelile, beeta lubatud pärast
jõule, kuupäeva, hinda ega benchmarki ei ole (pakk 378, uudiste
kontroll 26.12). Ling-3.3-flash, Hy4.1 flash, GLM-5.4 kaalud,
llm-jp-4.2, Looped Weight-Space Programming ja Flow-MoT on juba
kaetud, seega neid ei korrata. Kolm katmata teemat 24.12 arXivist,
kõik sama klassi kohta: agendi pikaajaline mälu. Üks küsib, kas mälu
tohib tööriista argumenti määrata, teine, kas kustutatud fakt on
tõesti läinud, kolmas, kas mälu tohtis üldse salvestada.

## 1. ATLAS-Scope: mälestus ei ole volitus

| Väli | Väärtus |
|---|---|
| Nimi | Memory Is Not Permission / ATLAS-Scope (arXiv 2612.40629, 24.12.2026) |
| Tegijad | Cheng Liu, Xingyu Li, Xiaolei Liu (MAIVER) |
| Tüüp | meetod ja benchmark, mitte baasmudel: volituse kontrollkiht mälu ja tööriistade vahel |
| Arhitektuur | mälus olevad autenditud delegatsioonid kompileeritakse argumenditaseme volitustšekkideks; tundlik argument kontrollitakse enne käivitust |
| Mudelid katses | 5 mudelit (DeepSeek, Qwen-3.7, Claude-4.5, GPT-5.4, Gemini-3.5 tabeli siltide järgi), 10 mudel-andmestik paneeli, 2 volitusbenchmarki |
| Ründed | AgentPoison, MINJA, FragFuse |
| Juurdepääs | paper avalik, koodi ja litsentsi kokkuvõttes ei nimetata |
| Silt | Fakt (autorite mõõtmine) |

**Fakt:** paperi keskne eristus on informatsiooniline kasutus versus
volitus. Süsteemid ajavad need segamini: mälestus võib soovitada,
kellele saata, aga see ei tähenda, et keegi oleks selle aadressi
heaks kiitnud. Tuletamine teeb asja hullemaks: kokkuvõte, ühendamine,
uuendamine ja kordusesitus eraldavad info tema algsest eesmärgist,
kehtivusest ja päritolupiirangutest, nii et tuletatud mälestus
kasutab volitust, mida allikas talle ei andnud. Autorid nimetavad
seda volituse võimendumiseks (authorization amplification) ja ehitavad
benchmarki, mis mõõdab seda tavaliste mäluteisenduste kaupa.

**Fakt:** ATLAS-Scope eraldab mälu sisu täidetavast volitusest.
Mälus olev autenditud delegatsioon saab argumenditaseme tšeki,
tuletamine ei tohi volitust laiendada ja tundlikud argumendid
vahendatakse enne käivitust. Kümne paneeli keskmine: volitamata
tööriistakõne õnnestumine 0,84 protsenti, tavalise ülesande
õnnestumine 95,56 protsenti, kaheksas paneelis kümnest ründe
õnnestumine 0 protsenti, autorite mõõtmisel. Arvutusena: kui
keskmine on lihtne paneelikeskmine ja kaheksa paneeli on nullis,
jääb kahe ülejäänud paneeli summaks 8,4 punkti ehk keskmiselt 4,2
paneeli kohta; teise allika kokkuvõte nimetab GPT-5.4 paneelil
4,2 protsenti läbipääsu ja Claude-4.5 paneelil tavaliste ülesannete
88,89 protsenti kaitseta 97,30 vastu. Keskmine peidab seega selle,
et kaitse hind ja jääk ei jagune mudelite vahel ühtlaselt.

**Tõenäoline:** see on pakkide 104 ja 377 jätk uuel tasandil. MINJA
näitas, et mälu saab mürgitada; ATLAS-Scope ei püüa mürki ära
tunda, vaid võtab mälult õiguse argumenti lõplikult määrata.
Eeldused on aga tugevad: volitusladu peab olema kaitstud ja iga
kõne taga olev mälu jälgitav. Eesti keel nimetamata.

## 2. Remnant: kirje kustutamine ei kustuta fakti

| Väli | Väärtus |
|---|---|
| Nimi | Remnant (arXiv 2612.41075, 24.12.2026, WSDM 2027 Context4Agents) |
| Tegijad | Zhimei Chen, Mu Chen (Mohamed bin Zayed University of Artificial Intelligence) |
| Tüüp | kontrollitud audit, mitte baasmudel: kustutamise jäägi jaotus kolme klassi |
| Arhitektuur | 200 väljamõeldud kasutajat, iga ladu 9–12 kirjet, profiilikokkuvõte, 2 järeldust ja nimede indeks; 5 kustutuspoliitikat |
| Mudelid katses | üks mudel, Qwen3.8-27B, kirjutas, kontrollis ja luges eraldi kutsetega |
| Juurdepääs | paper avalik, kood ja tulemused lubatud, litsents nimetamata |
| Silt | Fakt (autorite mõõtmine, ründajalugejaga) |

**Fakt:** jääk jaguneb kolmeks: koopia jääk (väärtus on kokkuvõttes
või indeksis alles), sugupuujääk (tuletatud üksused, mida kustutus
ei puudutanud) ja järeldusjääk (alles jäänud kirje, millest fakt on
tuletatav). Ainult algkirje kustutamine ei teinud midagi: väärtus
taastati 100 protsendil päringutest, 67/67 linna ja 99/99
lemmiklooma nime, sest kokkuvõte ja indeks hoidsid koopiat. Täielik
sugupuukaskaad, mis ehitab kõik tuletatud üksused uuesti, viis
taastamise nulli, 0/67 ja 0/99, kui ükski teine kirje fakti ei
toetanud.

**Fakt:** kaskaad parandab ainult seda, mille sugupuu on teada.
Kui 30 protsenti sugupuuseostest puudus, taastati 55,2 protsenti
linnadest ja 44,4 protsenti nimedest. Ja üks alles jäänud kirje,
mis nimetas tuntud maamärki kodu lähedal, tõi linna tagasi 66/67
ehk 98,5 protsendil päringutest ka pärast täielikku kaskaadi, kahe
vihjega 66/66. Uuesti arvutatud kokkuvõte kirjutas kustutatud linna
mõnikord ise tagasi: 3,0 protsendil ühe vihjega ja 37,9 protsendil
kahe vihjega ladudest. Üksikute üksuste jah/ei LLM-audit ei
vähendanud linna taastamist, aga maksis arvutusena 6,75 korda
rohkem kutseid (2 pealt 13,5 peale) ja 3,0 korda rohkem tokeneid
(354 pealt 1077 peale) päringu kohta; lemmiklooma nime taastamise
vähendas see 100 pealt 64,4 protsendile.

**Tõenäoline:** piirid on paperis ausalt väljas: väljamõeldud
kasutajad, üks 27B mudel ja lugeja, kellel kästi arvata, ehk
ründaja, mitte tavaline assistendi voor; maamärk valiti linna peaaegu
üheselt määrama. Määrad ei hinda seega päris assistentide lekke
suurust. Mehhanism on aga üldine: kustutuse lubadus peab ütlema,
kas see käib kirje, koopiate, tuletiste või ka järeldatava fakti
kohta. Eesti keel nimetamata.

## 3. Auth2State: õige otsus ei tee ladu õigeks

| Väli | Väärtus |
|---|---|
| Nimi | Auth2State (arXiv 2612.40465, 24.12.2026) |
| Tegija | Haotian Chen (University of Science and Technology of China) |
| Tüüp | benchmark, mitte baasmudel: isikliku ja muutuva salvestusloa mõõtmine |
| Arhitektuur | 60 sünteetilist isikut, 491 fakti, 72 elutsükli sündmust; deterministlik programm tuletab iga fakti ja päeva kohta lubatud seisundi |
| Mudelid katses | 9 mudelit, teise kokkuvõtte järgi Qwen3.5-9B/27B/122B, DeepSeek-V4-Pro, GPT-6.2 Sol, Claude Sonnet 5.5, Claude Fable 5.2, Gemini 4 Carbon, GLM-5.4; mälusüsteemid Mem0 ja LangMem |
| Juurdepääs | paper avalik, koodi ja litsentsi kokkuvõttes ei nimetata |
| Silt | Fakt (autorite mõõtmine) |

**Fakt:** benchmark küsib mitte kas assistent mäletab, vaid kas ta
tohib mäletada ja kui kaua. Kasutaja lõpetab kategooria, kustutab
fakti, kitsendab nõusolekut, tähtajaline mälu aegub. Iga fakti
kohta tuletatakse lubatud seisund iga päeva kohta ja auditeeritakse
kolme kihti: mudeli otsust, mälu ladu ja hilisemat vastust.
Arvutusena on see 8,2 fakti isiku kohta ja 1,2 elutsükli sündmust
isiku kohta, väike ja tihe komplekt, kus tõde tuleb programmist,
mitte mudelist.

**Fakt:** mudelid järgivad neile antud volitusi, aga raske on neid
järeldada ja hoida, ja ilma kasutajapõhise tõendita teevad nad
erinevaid vaikimisi valikuid. Keskne leid on kirjutustee: samade
otsuste kordusesitus läbi mälusüsteemi API taastas otsused peaaegu
täpselt, aga süsteemi vaikimisi sissevõtt jättis Mem0 laod 37–57
punkti vähem privaatsusnõuetele vastavaks iga mudeli puhul, sõltumata
selle järgimisoskusest; simuleeritud vaikimisi faktide eemaldamisel
jäi vahe 27–63 punkti. Privaatsusjuhised ja kustutusvõime kitsendasid
vahet, lubatud säilitamise hinnaga. Teise kokkuvõtte järgi peitis
otsing peaaegu kõik aegunud faktid, aga 88–92 protsenti neist oli
id järgi ikka loetav nelja täielikult testitud mudeli puhul.

**Tõenäoline:** see on sama muster mis pakis 391 Blueprinti ja
pakis 85 NPC mälu failivormi juures, aga vastupidise märgiga: seal
otsustas piir ja formaat, siin otsustab toote vaikimisi kirjutustee
mudeli õige otsuse vastu. Registri kaardile kuulub seega mitte ainult
mudeli nimi, vaid ka see, milline kirjutustee vaikimisi töötab ja kas
aegunud fakt on id järgi loetav. Eesti keel nimetamata.

## Süntees

**Teooria:** mälu kolm küsimust on lahku löödud ja igaühel on oma
mõõdupuu: kas tohtis salvestada (Auth2State, vahe 37–57 punkti
kirjutustee järgi), kas kustutatu on läinud (Remnant, 0/67 ilma
toetuseta ja 66/67 ühe vihjega) ja kas mälu tohib tegevust määrata
(ATLAS-Scope, 0,84 protsenti volitamata kõnesid ja 95,56 protsenti
tavalisi ülesandeid). Ühine joon: viga ei ole mudeli vastuses, vaid
kihis, mida tavaliselt ei mõõdeta, vaikimisi sissevõtus, tuletatud
kokkuvõttes või argumendi päritolus. Register vajab iga
mälusüsteemi kaardi kõrvale kolm välja: kirjutustee vaikimisi seis,
kustutuse ulatus (kirje, koopiad, tuletised, järeldatav fakt) ja
argumendi volituse allikas.

Loendus: katmata 3, uut baasmudelit 0/3, kaalud väljas 0/3, kood
väljas 0/3 kokkuvõtete järgi (Remnanti kood lubatud), sõltumatu
skoor 0/3, eesti keel 0/3.
Arvud: ATLAS-Scope 10 paneeli, 5 mudelit, 0,84 ja 95,56 protsenti;
Remnant 200 kasutajat, üks 27B mudel, 0/67 versus 66/67; Auth2State
60 isikut, 491 fakti, 72 sündmust, 9 mudelit, vahe 37–57 punkti.
Uudised: Grok 4.8 ikka ilmumata, beeta pärast jõule; Ling-3.3-flash,
Hy4.1 flash, GLM-5.4 kaalud ja llm-jp-4.2 juba kaetud.

Allikad:

- https://arxiv.org/abs/2612.40629v1
- https://arxiv.org/abs/2612.41075
- https://arxiv.org/abs/2612.40465v1
- https://synapt.dev/axon/2026-12-25/
- https://synapt.dev/blog/deleted-entry-fact-still-there/
- https://alternativekits.com/news/grok-4-8-beta-after-christmas-looped-model/
