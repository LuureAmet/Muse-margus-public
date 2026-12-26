# Pakk 312 — UniMerge 16in1/10in1 merge ilma treeninguta, Seedance 2.6 Flash API ja hinnalangus, Grok 121626 EL-i paberis ilma teadeta

Kuupäev: 2026-12-23 13:12 EET. Järjekorra teema 13 (uued huvitava
omadusega asjad viimase aja uudistest). Rapid pakid A–H ja süntees 1
on valmis (pakid 01–09), seega see run võtab uudiste kihi.
Sildid: Fakt / Tõenäoline / Teooria. Arvud koos loendusmeetodiga.
Grok 4.8 ikka ilmumata: nädal 21.–27.12 käib, ametlik dokumentatsioon
näitab lipulaevana Grok 4.7, 3,6T treening lubatud 24.12.

| Mudel / asi | Kes | Riik | Kuupäev | Tüüp | Parameetrid | Juurdepääs | Eesti keel |
|---|---|---|---|---|---|---|---|
| UniMerge-Qwen3.5 DomainMix-16in1 ja General-10in1 | inclusionAI / Ant Group | Hiina | HF 22.–23.12.2026 | treeninguvaba merge, 6 repot (2B/4B/9B x 2 sarja) | 9B kaart 9,7B, bf16 üks checkpoint | kaalud HF-il, Apache 2.0 (9B/2B), CC-BY-4.0 vanem sees | nimetamata; mitmekeelne spetsialist sees, eesti rida puudub |
| Seedance 2.6 Flash | ByteDance Seed / BytePlus | Hiina | teade 16.12, API avatud 22.12.2026 | videomudel, odav aste | avaldamata | API ModelArk, hind sekundis | nimetamata |
| Grok 121626 ja Grok 1.6T | SpaceX Super Intelligence (endine xAI) | USA, EL esindaja Tallinnas (1.6T paber) | EL turule 17.12 ja 11.12.2026 | multimodaalne üldmudel paberil | avaldamata; nimi 1.6T seletamata | teadet, hinda, API kirjet ei ole | EL keeled üldiselt, eesti eraldi nimetamata |

## 1. UniMerge: 16 spetsialisti ühes checkpointis, meetod suuruse kaupa erinev

**Fakt (release).** inclusionAI avaldas 22.–23.12 kuus repot:
DomainMix-16in1 ja General-10in1, kumbki 2B, 4B ja 9B, kõik
Qwen3.5 sama suuruse baasi pealt. Merge on treeninguvaba: spetsialistid
on sama baasi fine-tune'id ja tulemus on üks bf16 checkpoint, mis on
vaid veidi suurem kui üks baasmudel. 9B DomainMix ühendab 5 üldist
LLM-i, 5 üldist MLLM-i, 3 vertikaalset LLM-i ja 3 vertikaalset MLLM-i;
nimetatud vanemate seas Ornith-1.5-9B, Tesslate/OmniCoder-9B,
microsoft/Sico-GUI-9B, tencent/UI-Mate-9B, inclusionAI/VISTA-9B,
HuatuoGPT-3-9B ja Index-Translate-9B. Meetod ei ole üks: 9B
CalibFlow, 4B CADS-Flow, 2B ModuleFit. Kaasas on avatud tööriist
Uni-merge (Apache 2.0, repo loodud 22.12) ja lubadus v1.1
automaat-merge ökosüsteemist litsentsiauditi CLI-ga.

**Fakt (skoorid, tootja mõõtmine).** 9B DomainMix Common-8 säilimine
101,15 protsenti (keskmine 74,50 pealt 75,14 peale, +0,64 punkti),
spetsialistide neeldumine kokku 99,33 protsenti, neljandikud
98,76–100,19. 16K thinking kolme testi keskmine (GPQA-Diamond,
MATH-500, LiveCodeBench) 46,05 pealt 59,63 peale, arvutusena
+13,58 punkti ehk +29,5 protsenti. General-10in1 9B on samal
mõõdupuul kõrgem: säilimine 101,62, neeldumine 102,71 ja 16K
keskmine 69,73, arvutusena +23,68 punkti baasi vastu ja +10,10
punkti DomainMixi vastu. Hind on kaardil endal kirjas: IFEval ja
MedQA jäid baasist madalamaks. 14/16 spetsialisti hinnati Common-8
peal kohapeal; AfriqueQwen3.5-9B-50Langs ja WeMM-Ecom-9B veel mitte.

**Fakt (litsentsiahel).** 9B ja 2B on Apache 2.0, aga 9B sees on
McGill-NLP AfriqueQwen3.5 CC-BY-4.0 all ja General-10in1 kaart ütleb,
et iga vanema litsents jääb kehtima. See on paki 46 ja 73 mustri
puhtam vorm: merge kaart nimetab vanemad ja nende litsentsid, mitte
ainult oma silti. 4B litsentsi kohta allikad vaikivad.

**Teooria.** Merge ei ole enam kogukonna soup, vaid labori toode
oma tööriista ja litsentsiauditiga: üks checkpoint asendab 10–16
serveeritavat fine-tune'i ja hind on mõõdetav (vertikaal maksab
arvutusena 10,10 punkti reasoningut 9B peal). Register vajab merge
kaardile vanemate arvu, meetodi nime ja seda, mitu vanemat on
hinnatud versus sees (siin 14/16). Eesti keel: mitmekeelne
spetsialist on sees, aga eesti rida ei ole; kas merge säilitab
väikese keele paremini kui baas, on mõõtmata ja järjekorda 1024.

Allikad: https://tpsreport.news/news/unimerge-qwen3-5-9b-4b-2b-domainmix-16in1
https://localmodelwatch.tsuchitsuchi.com/en/2026/12/23/unimerge-qwen3-5-domainmix-16in1/
https://aiunderstanding.org/news/unimerge-qwen3-5-9b-general-10in1-merges-ten-open-source-general-domain-specialist

## 2. Seedance 2.6 Flash: API avanes ja hind langes enne avanemist poole võrra

**Fakt (kuupäevad ja hind).** Seedance 2.6 kaart on pakis 202
(teade 16.12, Flash API ootel). Uus on see: Flash API avanes
BytePlus ModelArk peal 22.12 mudeli ID-ga
dreamina-seedance-2-6-flash-261215 ja hind liikus enne avanemist.
16.12 kirjas oli Flash 720p 0,160 ja 1080p 0,399 USD sekund;
22.–23.12 loetud ametlik hind on 480p 0,050, 720p 0,102 ja
1080p 0,204 USD sekund, arvutusena -36,3 ja -48,9 protsenti.
Lipulaev liikus vastassuunas: 720p 0,244 pealt 0,253 peale
(arvutusena +3,7 protsenti), 1080p 0,622 ja 4K 1,011 USD sekund.
Flash 1080p (0,204) on odavam kui lipulaev 720p (0,253) ja Flash
on 720p peal arvutusena 40,3 protsenti lipulaeva hinnast.
Avamissoodustus -20 protsenti kehtib eraisikutele 14.01.2027 ja
ettevõtetele 31.01.2027 UTC+8; soodushinnad 0,040/0,081/0,163.
Video sisendiga tokenihind langeb (Flash 3,20/2,80/2,50 USD 1M
tokeni kohta), aga sisendi sekundid loevad kaasa. Dreamina äpis
ei olnud 23.12 mudel veel menüüs, kuigi plaanikaardid reklaamisid
seda; kolmandad müüjad (fal, Higgsfield, Replicate) müüvad sama
mudelit kuni umbes 2x ametlikust hinnast.

**Teooria.** Hind on nüüd versioonitud nagu mudel: sama ID, kaks
hinda kuue päeva sees ja suund sõltub astmest. Register vajab iga
hinna kõrvale lugemiskuupäeva, nagu pakis 311 iga skoori kõrvale
allika koha. Odav aste ei ole enam draft-aste kadunud põrandaga
(pakk 202), vaid 480p põrand tuli Flashiga tagasi 0,050 USD
sekundiga. Eesti käsk ja heli on ikka mõõtmata, teema 686 all;
API avanemine teeb katse nüüd võimalikuks, järjekorda 1025.

Allikad: https://developer.nureta.ai/blog/seedance-2-6-flash-api
https://aiscoutdaily.com/news/seedance-2-6-api-price-changed-flash-half-price
https://www.fastlane.ai/blog/seedance-2-6
https://www.seeddance.io/blog/how-much-is-seedance

## 3. Grok 121626 ja Grok 1.6T: mudel EL-i paberis, toodet ei ole

**Fakt (paberid).** SpaceX Super Intelligence avaldas kaks EL-i
AI-aktiga nõutavat treeningandmete kokkuvõtet mudelitele, mida ei
ole teatatud: Grok 1.6T, EL turule 11.12.2026, ja Grok 121626,
EL turule 17.12.2026, mõlemad V1. Mõlemad märgivad ülemise riba
igas kategoorias: üle 10 triljoni teksti tokeni, üle 1 miljardi
pildi, üle 1 miljoni tunni heli ja üle 1 miljoni tunni videot.
Andmed kogutud hiljemalt novembris 2026, crawler "SpaceX.SI Web
Crawler" jaanuar 2024 kuni november 2026. Tekstis on teadus-,
õigus- ja ametlikud dokumendid, X postitused, lähtekood ja
"anonymized Cursor workflow data"; nimetatud avalikud andmestikud
Common Corpus (Pleias), OpenAlex ja Crossref metaandmed.
Sünteetika: Grok 4.6 kirjutas SFT näiteid. Kasutajaandmed: jah
mõlemale küsimusele (mudeli vestlused ja teised tooted, nimetamata).
Autoriõiguse code of practice allkirjastaja ei ole. Domeenide
nimekirja asemel on allikate tüübid. 121626 paber ei ole sisemiselt
puhas: pealkiri ja identifitseerimine ütlevad 121626, pildi, heli,
video ja andmeallikate osad ütlevad korduvalt Grok 121126.
1.6T paberi EL esindaja on Tallinnas. Kumbki nimi ei ole API
mudelinimekirjas, hinda, skoori ega kanalit ei ole; dokumentatsioon
näitab 23.12 lipulaevana Grok 4.7.

**Tõenäoline.** 121626 loeb kuupäevana 12/16/26 ja 1.6T suurusena,
aga kumbki tõlgendus ei ole paberi enda sõna; 1.7T/1.8T/2.5T/3.6T
rida pakist 141 tähendab, et nimi ilma teadeta ei kinnita, milline
checkpoint EL-is tegelikult müügil on. Kaks paberit kuue päeva sees
viitab kahele release'ile või ühele release'ile kahe nimega;
paberid ise seda ei otsusta.

**Teooria.** Regulatsioon on nüüd release-kanal: mudeli olemasolu
selgub treeningandmete vormist enne teadet, hinda ja API-d. Register
vajab välja "esimene avalik jälg" liigiga (teade / kaalud / API /
regulaatori paber) ja paberis oleva nime lahknevuse lippu. Eesti
nurk on konkreetne: EL esindaja Tallinnas ja keelte rida ütleb
"substantial representation across EU official languages", aga
eesti keelt eraldi ei nimetata ega mõõdeta. Järjekorda 1026.

Allikad: https://media.x.ai/v1/website/public-summary-of-training-content-for-grok-121626-c15c42d5.pdf
https://geroundtable.com/grok-121626-eu-training-filing/
https://neuralbrew.ai/en/articles/2026/12/spacex-grok-1-6t-eu-training-summary-cursor-data/
https://mereja.tech/grok-1-6t-eu-training-summary-cursor-workflow-data/

## Loendus

Katmata 3, uusi keelemudeleid 1/3 (UniMerge perekond 6 repot ühe
release'ina), kaalud 1/3, API 1/3, ainult paber 1/3, sõltumatu
skoor 0/3, eesti keel kinnitatud 0/3. Uudiste kontroll: Grok 4.8
ikka ilmumata 23.12, nädal 21.–27.12 käib, 3,6T treening lubatud
24.12; Kimi K3.2 Flash, GPT-6.2 Cyber, Claude põhiseadus v2 ja
CyberWarBench on pakkides 271, 263, 302 ja 274 juba sees.
