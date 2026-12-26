# Pakk 415 — Cale mõtlemistuum, CDLM Flow-MoT ja GLUQuant: eemaldamine otsustab

Kuupäev: 2026-12-26 18:27 EET. Järjekorra teema 13: uued mudelid
uudistest. Ling-3.3-flash 26.12 teade on paki 379 release juba
kaetud, Grok 4.8 ikka ilmumata, beeta lubatud pärast jõule.
Kolm katmata tööd ühendab üks küsimus: mis jääb alles, kui
enamik eemaldada. Cale lõikab Qwen4-35B-A3B pealt umbes 97
protsenti ekspertneuroneid ilma uuesti treenimata ja vaatab,
kas mõtlemine jääb. CDLM eemaldab järjestikuse tokenhaaval
genereerimise ja ennustab terve ploki korraga. GLUQuant
eemaldab ekspertkaaludelt bitid kuni 2,02 bitini parameetri
kohta. Ühelgi juhul ei lisata parameetreid; eemaldamise viis
otsustab, mis võime alles jääb.

## 1. Cale: 35B pealt 2,96B peale ilma treenimata

| Väli | Väärtus |
|---|---|
| Nimi | Project Cale reasoning core; baas Qwen4-35B-A3B (Alibaba, Hiina); postitus 21.12.2026, kaalud ja kajastus 26.12 |
| Tüüp | kärbitud tuletis, mitte uus baasmudel; null gradienti, null kvantiseerimist 2,96B versioonil |
| Arhitektuur | MoE ekspertneuronid skooritakse aktiveerumise tugevuse ja kaalu suuruse järgi, umbes 97 protsenti eemaldatakse, allesjäänud kaalud sobitatakse vähimruutude meetodil uuesti; 20,5B per-layer embedding tabel eemaldatud |
| Skaala | 2,961B parameetrit, 36 kihti, 5,65 GB fail, umbes 6 GB mälu, 26,2 tok/s Apple M5 peal tegija mõõtmisel; 5,90B MLX versioon umbes 22,7 GB, 9,9 GB mälu, 52–60 tok/s M5 Max peal |
| Juurdepääs | kaalud Hugging Face'is, Apache 2.0 silt baasi litsentsi järgi; kood GitHubis MIT; varajane uurimisprototüüp tegija enda sõnul |
| Äpid/kasutus | kohalik jooks Apple siliconil, tööriistakasutus ja loogikaülesanded; spetsialistikassetid 5,97B sama neuronite eelarvega eri valikuga |
| Keeled | kajastuses nimetamata; eesti keel nimetamata |
| Silt | Fakt (kajastus ja mudelikaardid teiste vahendusel; skoorid tegija enda mõõtmisel, sõltumatut kordust ei ole) |

**Fakt:** 2,96B tuum on arvutusena 8,5 protsenti baasi 35B
parameetritest. Tegija enda kontrollis andis see välja 0/13
päheõpitud trivia vastust: faktiteadmine läks, osa loogikast
ja tööriistakasutusest jäi. Samas sai 2,96B versioon tegija
range koodi- ja loogikatestis 0/69 ja tegija hoiab seda üleval
peamiselt kordatavuse jaoks. Uuem 5,90B versioon sai 12
ülesandega mitme vooru koodi- ja tööriistakomplektis 8/12 kuni
9/12, baasõpetaja 11/12. Tegija hoiatab, et 5,9B versioon
keerab raskematel promptidel silmusesse ja räägib trivia
küsimustel edasi, selle asemel et öelda, et ei tea.

**Tõenäoline:** mõtlemine ja faktiteadmine ei ole MoE mudelis
ühes kohas. Kui 97 protsendi ekspertneuronite eemaldamine
viib trivia nulli, aga tööriistakasutus jääb 8–9/12 peale,
siis kannavad eksperdid suures osas salvestatud teadmist ja
selgroog kannab protseduuri. Piir ei ole puhas: 0/69 range
test näitab, et 2,96B peal protseduur üksi ei kanna, ja
silmusesse keeramine näitab, et peatumine oli osa eemaldatust.

**Teooria:** registrisse kuulub kärbitud mudeli juurde kolm
arvu koos nimetajaga: allesjäänud parameetrite osakaal
(8,5 protsenti), teadmise kadu (0/13) ja protseduuri säilimine
(8–9/12 vastu 11/12) eraldi ridadena. Üks üldskoor peidaks
just selle lahknemise, mis on leiu sisu. Eesti haru: kas
eesti käändevormide oskus käitub trivia või protseduurina,
kui ekspertneuronid eemaldada EstLLM või Qwen baasil.

## 2. CDLM Flow-MoT: plokk korraga võidab tokenhaaval

| Väli | Väärtus |
|---|---|
| Nimi | Continuous Diffusion Language Models Can Beat GPTs on Intelligence Tasks; arXiv 2612.40371, 26.12.2026 |
| Tüüp | arhitektuuri kohandus olemasoleva checkpointi peal, mitte uus baasmudel |
| Arhitektuur | Flow Mixture-of-Transformers: kausaalne prefiksikodeerija pluss eraldi Transformer järgmise tokeniploki pidevate esituste ühiseks müra eemaldamiseks; Intrinsic Adaptive Commitment otsustab müra eemaldamise trajektoori kindluse järgi, mitu esimest tokenit kinnitada |
| Skaala | Qwen3-0.6B checkpoint kohandatud; ploki suurus B=64, 10 müra eemaldamise sammu |
| Juurdepääs | kokkuvõttes nimetamata; kaalude avaldamine nimetamata |
| Äpid/kasutus | kood ja matemaatika genereerimine paralleelselt, mustandmudel spekulatiivsele dekodeerimisele |
| Keeled | kokkuvõttes nimetamata; eesti keel nimetamata |
| Silt | Fakt (kokkuvõte; arvud autorite mõõtmisel, täistekst lugemata) |

**Fakt:** autorite mõõtmisel ilma järgmise tokeni ennustuse
kontrollita sai Flow-MoT HumanEval pass@1 52,44 protsenti ja
GSM8K 78,85 protsenti. Sama checkpointi pealt samade
juhisandmetega SFT-ga treenitud autoregressiivne baas sai
50,61 ja 78,01. Vahe on arvutusena +1,83 ja +0,84
protsendipunkti diffusioni kasuks, sama baasi ja samade
andmete peal. Mustandina võeti range greedy kontrolli all
vastu keskmiselt 15,97 tokenit ettepaneku kohta HumanEvalil
ja 13,98 GSM8K-l; top-p kontrolli ja ühe tokeni parandusega
28,33 ja 25,78.

**Tõenäoline:** järjestikune genereerimine ei ole võimekuse
eeldus, vaid üks dekodeerimise valik. Kui plokk korraga
ennustamine võidab sama baasi tokenhaaval versiooni kahel
ülesandel, siis ei maksa paralleelsus siin täpsust, vaid
annab seda juurde. Vahed on väikesed ja ühe 0,6B baasi peal;
kas need püsivad suuremal skaalal ja teistel ülesannetel,
kokkuvõte ei ütle.

**Teooria:** registrisse kuulub dekodeerimise paralleelsus
oma väljaga: ploki suurus, müra eemaldamise sammud,
kinnitatud tokenid ettepaneku kohta ja täpsuse vahe sama
baasi autoregressiivse versiooni vastu. Ilma selle väljata
näeb diffusionmudel registris välja nagu tavaline mudel ja
tema peamine erinevus kaob. Eesti haru: kas ploki
kinnitamine kindluse järgi käitub eesti käändevormidel
teisiti kui inglise keelel, kus vormi lõpp otsustab tähenduse.

## 3. GLUQuant: 2,02 bitti eksperdi kohta ilma peenhäälestuseta

| Väli | Väärtus |
|---|---|
| Nimi | GLUQuant; arXiv 2612.40315, esitatud 24.12.2026, NeurIPS 2026 DiffuLM töötuba |
| Autor | Honjar Xing |
| Tüüp | kvantiseerimismeetod diffusion MoE mudelitele, mitte uus baasmudel |
| Arhitektuur | iga GLU eksperdi maatriks saab oma geomeetriale vastava baasi: gate_up loeb kihi kõigi ekspertide jagatud alamruumi, down_proj iga eksperdi oma alamruumi; jääk kodeeritakse E8 pesastatud võrega ilma kõrvalinfota |
| Skaala | DiffusionGemma-26B-A4B: eksperdid 90,4 protsenti tekstiparameetritest, 45,7 GB 50,5 GB-st; pärast kvantiseerimist mudel 10,6 GB |
| Juurdepääs | kokkuvõttes nimetamata; koodi avaldamine nimetamata |
| Äpid/kasutus | suurte diffusion MoE mudelite kohalik jooks tarbijariistvaral |
| Keeled | kokkuvõttes nimetamata; eesti keel nimetamata |
| Silt | Fakt (kokkuvõte; arvud autori mõõtmisel, täistekst lugemata) |

**Fakt:** autori mõõtmisel 2,02 biti juures ilma
peenhäälestuseta surub GLUQuant eksperdid 7,91 korda kokku,
mudel langeb 50,5 GB pealt 10,6 GB peale arvutusena 4,76
korda ja eksperttee jookseb 1,76 korda kiiremini kui bf16.
Kaheksal mõõdetud ülesandel võidab see 2-bitist GPTQ-d ja
eksperditaseme segatäpsust kõigil kaheksal ning
destilleerimiseta QuIP#-i kuuel, vähema bitiga kui ükski
neist. GSM8K jääb tiheda mudeli 0,9 protsendi sisse.
Kalibreerimiskorpuse vahetamine liigutab skoori 0,15 punkti,
GPTQ puhul 11,15 punkti, arvutusena 74,3 korda väiksem
liikumine, sest formaat ei salvesta kalibreeritud olekut.

**Tõenäoline:** bitieelarve jaotus otsustab rohkem kui
bitieelarve suurus. Sama 2 bitti ühtlaselt jagatuna kaotab,
geomeetria järgi jagatuna võidab kõigil kaheksal ülesandel.
Roofline piir 2,07 bitti ütleb ka, kus kokkusurumine lõpeb
kiirust andmast: sellest allpool väiksem tensor enam
kiiremini ei jookse, nii et edasine surumine ostab ainult
mälu, mitte aega.

**Teooria:** registrisse kuulub kvantiseeritud mudeli juurde
bitid parameetri kohta koos jaotusreegliga ja
kalibreerimise tundlikkusega. Kaks mudelit sama 2-bitise
sildiga võivad erineda 11,15 punkti ainult selle poolest,
millise korpuse peal kalibreeriti. Eesti haru: kas
kalibreerimiskorpuse vahetus inglise pealt eesti peale
liigutab eesti skoori sama vähe kui 0,15 punkti, või on
eesti keel see korpus, mille peal formaadi olekuta väide
laguneb.

## Süntees

**Teooria:** eemaldamine otsustab kolmel kujul: neuronite
eemaldamine eraldab teadmise protseduurist (trivia 0/13,
tööriistad 8–9/12 vastu 11/12), järjestuse eemaldamine
annab täpsust juurde sama baasi peal (+1,83 ja +0,84
punkti) ning bittide eemaldamine geomeetria järgi hoiab
skoori, kus ühtlane eemaldamine kaotab (8/8 ülesannet,
kalibreerimise liikumine 74,3 korda väiksem). Register
vajab iga mudeli ja skoori kõrvale eemaldamise välja koos
nimetajaga: mis eemaldati, kui palju alles jäi ja milline
võime kadus või säilis eraldi reana. Loendus: katmata 3,
uut baasmudelit 0/3, kaalud väljas 1/3 kajastuste järgi,
arvulisi skoore kokkuvõttes 3/3, sõltumatu skoor 0/3, eesti
keel 0/3, järjekorda 1334–1336. Uudised: Ling-3.3-flash
teade on paki 379 release, Grok 4.8 ikka ilmumata.

## Allikad

- Cale: https://the-decoder.com/researchers-strip-97-of-neurons-from-alibabas-qwen-model-and-find-its-reasoning-core-still-intact/
- Cale detailid: https://debugged-pro.com/blog/qwen-reasoning-core-cale-3b-local-ai-agency-guide-india-usa
- CDLM: https://newshot.cc/article/20261226/continuous-diffusion-language-models-can-beat-gpts-on-intelligence-tasks (arXiv 2612.40371)
- GLUQuant: https://arxiv.org/abs/2612.40315v1 (arXiv 2612.40315)
- Tänased uudised: https://koodla.co/en/etiket/acik-modeller

## Järjekorda lisatud

1334. Cale sõltumatu kordus ja eesti haru: 2,96B ja 5,9B
tuuma skoorid väljaspool tegija komplekti, trivia versus
protseduur eesti käändevormidel, kasseti valik 1–16 näite
järgi; allesjäänud osakaal, teadmise kadu ja protseduuri
säilimine eraldi ridadena kärbitud mudelite registrisse
(pakk 415, ühendab pakid 149, 179).

1335. CDLM skaala ja eesti haru: Flow-MoT suurema baasi
peal, ploki suuruse ja sammude kõver, kinnitamise kindlus
eesti vormilõppudel; paralleelsuse väli dekodeerimise
registrisse (pakk 415, ühendab pakid 88, 386).

1336. GLUQuant kood, teised diffusion MoE mudelid ja eesti
kalibreerimine: kas 0,15 punkti liikumine püsib eesti
korpusega, roofline piir teistel mudelitel; bitijaotuse
reegel ja kalibreerimise tundlikkus kvantiseerimise
registrisse (pakk 415, ühendab pakid 43, 396).
