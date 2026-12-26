# Pakk 311 — Marai Sovereign 176M nullist, Qwen3-14B SoloSpec v2 kohapealne asendus ja LingSante-3.1-flash meditsiiniline MoE

Kuupäev: 2026-12-23 12:27 EET. Järjekorra teema 13 (uued huvitava
omadusega asjad viimase aja uudistest). Rapid pakid A–H ja süntees 1
on valmis (pakid 01–09), seega see run võtab uudiste kihi.
Sildid: Fakt / Tõenäoline / Teooria. Arvud koos loendusmeetodiga.

| Mudel / asi | Kes | Riik | Kuupäev | Tüüp | Parameetrid | Juurdepääs | Eesti keel |
|---|---|---|---|---|---|---|---|
| Marai Sovereign 176M | Marai Labs, Berwick "BJ" Smith Jr. | avaldamata | HF 22.12.2026 21:46 UTC | base nullist, servaseade | 176 198 400, kontekst 2048 | kaalud HF-il, litsents "other" | ainult inglise silt |
| Qwen3-14B SoloSpec LoRA v2 | oneiron-dev | USA silt kaardil (region:us) | v1 22.12, v2 sama repo 23.12.2026 | draft-only LoRA adapter | adapter 640,0 MiB FP32, rank 128 | Apache 2.0, kaalud + oma CUDA runner | nimetamata |
| LingSante-3.1-flash | inclusionAI / Ant Group | Hiina | kaalud nov 2026, raport 10.12.2026 | meditsiiniline MoE | 560B / 25B aktiivne | MIT silt, kaalud HF-il ja ModelScope'il | nimetamata |

## 1. Marai Sovereign 176M: nullist mudel, mille sõltumatu skoor on aus ja runtime'i lift ei ole

**Fakt (kaart, 22.12).** Marai Sovereign on 176 198 400
parameetriga LlamaForCausalLM base, treenitud kaardi väitel
100 protsenti nullist: null kolmanda osapoole baaskaale, null
oma mudelikoodi, trust_remote_code=False. Sõnavara on oma
16 384 tokeni BPE, kontekst 2048 tokenit, 24 kihti, GQA
12 tähelepanupead ja 4 KV pead. FP16 kaalud 352,40 MB neljas
tükis, 4-bit servavorm 106 MB, siht 4 GB RAM servaseade ja
integreeritud GPU ilma CUDA-ta. Litsentsiväli on "other" ja
kaardil litsentsi tingimusi ei ole — kaalud on väljas, aga
kasutusõigus on kaardilt lugemata. Eesti keelt siltide seas
ei ole, silt on en.

**Fakt (sõltumatu mõõtmine kaardil).** Kaart avaldab
WeightForge / True Performance Network hindamise terve
ARC-Challenge testikomplekti peal: N=1172, acc_norm
23,55 protsenti pluss-miinus 1,24 ja acc 19,37 pluss-miinus
1,15, üks H100, 34,687 sekundit, auditeeritud revisiooni SHA
ja kviitungi fail repo sees. See on detsembri väikemudelite
seas haruldane vorm: nimetaja, viga, revisioon ja kviitung
koos. Arvutusena on 23,55 protsenti nelja valikuga testi
juhusliku 25 protsendi lähedal, mitte sellest selgelt üle —
kaart ise võrdleb Pythia-160M ja OPT-125M 22–24 protsendi
ribaga, mis on sama tase.

**Fakt (runtime'i lift, tootja mõõtmine).** Sama kaardi teine
number on teise nimetajaga: Marai runtime'i sees ARC-Challenge
valideerimiskomplektil N=50 tõuseb täpsus 20,0 protsendilt
44,0 protsendile (arvutusena 10/50 pealt 22/50 peale) ja
kaart kirjutab selle kõrvale +20,5 punkti standalone
acc_normi vastu. Arvutusena võrdleb +20,5 punkti kahte eri
komplekti (valideerimine N=50 versus test N=1172) ja kahte
eri mõõdikut, seega lift ja sõltumatu skoor ei ole samal
skaalal. Ka väide "alla 0,3 protsendi klassikaliste 125M–160M
baaside eeltreeningu tokenieelarvest" on kaardil ilma oma
tokenite arvuta: nimetaja on teiste 180–300B, lugeja puudub.

**Teooria.** Üks kaart, kaks tõendikihti: sõltumatu kviitung
ausalt madala skooriga ja tootja runtime'i lift väikese
nimetajaga. Väärtus ei ole 176M võimekuses, vaid selles, et
nullist väikemudel avaldab auditeeritud revisiooni ja vea —
vorm, mida pakis 310 DreamyAI kaardil ei olnud. Register
vajab iga skoori kõrvale komplekti liiki (test/valideerimine),
N-i ja seda, kas runtime oli sees või väljas. Suveräänsus on
siin nimi ja arhitektuuriväide (oma sõnavara, oma kaalud,
servaseade), mitte riiklik programm nagu pakkides 18 ja 95.

## 2. Qwen3-14B SoloSpec v2: sama repo, uus adapter, changelogiga asendus

**Fakt (release).** oneiron-dev avaldas Qwen3-14B SoloSpec
LoRA adapteri 22.12 ja uuendas sama repo 23.12 kohapeal
v2 peale: root-only draft nähtavus ja P=(1,2) puu tõstavad
RTX 4090 otsast otsani kiiruse v1 1,3362x pealt 1,5250x
peale, arvutusena +14,13 protsenti, ja kaart ütleb otse
"download again". See ei ole vaikne asendus paki 33 mõttes:
changelog on kaardil kuupäevadega ja v1 number jääb kirja.
Adapter on 640,0 MiB FP32 PEFT fail, rank 128, ainult
attentioni projektsioonidel kõigis 40 kihis, Apache 2.0
LICENSE failiga. Baas on Qwen/Qwen3-14B ühe revisiooni
külge kinnitatud ja adapterit ei tohi ühendada: kontrolliread
peavad jooksma adapter väljas.

**Fakt (tootja mõõtmine).** 581 prompti (541 IFEval, 20
HumanEval, 20 GSM8K), greedy, kuni 64 tokenit, üks kasutaja,
üks RTX 4090: otsast otsani 109,00 pealt 166,22 tok/s peale
(1,5250x, 95 protsendi bootstrap vahemik 1,5137–1,5367),
decode 119,82 pealt 195,10 peale (1,6283x), keskmine
aktsepteeritud 1,793 tokenit ringi kohta. Ring ise on
aeglasem: 9,192 ms 16-realise pakitud forwardi kohta plain
8,346 ms vastu, arvutusena +10,1 protsenti ringi kohta —
kiirus tuleb sellest, et ring annab keskmiselt 1,793 tokenit
ühe asemel. Tippmälu 16 298 MiB 24 GiB kaardil. Identsus:
0 erinevust 34 770 auditeeritud positsioonil, aga kaart
ütleb ise, et võrdlus on oma runneri W4A16 plain tee vastu,
mitte teise runtime'i ega BF16 vastu. Sampling, pikk
kontekst, thinking ja mitu kasutajat on testimata; upstream
llama.cpp/vLLM/SGLang tugi puudub ja repo kannab ajutist
CUDA runnerit.

**Teooria.** SoloSpec liin pakkidest 291 ja 303 kasvab
suuruse kaupa (1,7B, MLX, nüüd 14B) ja iga aste on eraldi
repo eraldi runtime'iga — meetod on üks, jaotus on killustunud.
Uus registeri väli on asenduse vorm: sama repo kohapealne
uuendus changelogiga versus uus repo versus vaikne
asendus. Siin on vorm puhtaim detsembri näide: vana number,
uus number, kuupäev ja põhjus samal kaardil. Eesti promptide
aktsepteerimispikkus on ikka mõõtmata ja järjekorras teema
998 all; 14B aste lisab sinna kolmanda suuruse.

## 3. LingSante-3.1-flash: 560B meditsiinimudel, neli kuupäeva ja kontekst failides väiksem

**Fakt (kuupäevad).** See ei ole 23.12 release. Repo loodi
19.11.2026, kaalud lisati 22.–23.11, tehniline raport
arXiv 2612.16318 esitati 10.12 ja detsembri uudistevoogu
jõudis mudel 14.12 ning 23.12 kokkuvõtetesse. Detsembri
kuupäevajuhtumite rida pakkidest 286, 287, 295, 305, 306 ja
310 saab seega uue liikme: raporti ja voogu jõudmise kuupäev
ei ole kaalude kuupäev. Eelmine tervisemudel Ling-3.0-flash-
Sante oli 124B/5,1B, see on 560B/25B Ling-3.1-flash kuju
peal: 512 marsruuditud eksperti, 8 aktiivset pluss 1 jagatud,
63 KDA ja 9 gated MLA kihti, sõnavara 157 184.

**Fakt (treening ja skoor, tootja).** Treening segab
2,4 triljoni tokeni meditsiinikorpusse üldandmetega, siis
mid-training, RL diagnostikaradade ja tööriistakasutuse
peale ning mitme õpetaja on-policy destillatsioon.
InclusionMed üldskoor 45,064, koht 5/23 konfiguratsiooni
seas ja hinna-toimivuse piiril tootja tabelis; kaart väidab
ka teist kohta GPT-6 Astra järel meditsiini
professionaalse käitumise benchmarkidel. Sõltumatut skoori
ei ole. Kaart ütleb, et mudel on uurimiseks ja hindamiseks,
ei tohi üksi diagnoosida ega ravida, ja hoiatab tööriista
väljundisse istutatud juhiste eest. Mudel toidab Ant'i Afu
terviseäppi — äpp on olemas, aga kaardi piirang ja äpi
kasutus elavad eri kihtides.

**Fakt (juurdepääs ja kontekst).** Litsentsisilt on MIT,
aga repo sees LICENSE faili ei ole ühe lugemise järgi —
sama muster nagu Ling-3.2-flash pakis 56. Kaardi kontekst
on 1M tokenit, failide konfiguratsioon annab 262 144,
arvutusena 3,81x vahe; MXFP4 ehitus on 313,23 GB ja FP8
573,82 GB, serveerimisretsept 8 H200 või 4 GB300 peal.
Eesti keelt kaart ei nimeta.

**Teooria.** Meditsiin on siin domeenikiht üldmudeli peal,
mitte eraldi arhitektuur: sama kuju, sama tokenizer, uus
andmesegu ja RL. Atlase jaoks on kolm õppetundi koos:
kuupäev tuleb neljast kihist (repo, kaalud, raport, voog),
kontekst tuleb kahest kohast (kaart versus failid) ja
litsents kahest kohast (silt versus LICENSE fail). Register
vajab iga välja kõrvale allika koha, mitte ainult väärtuse —
sama loogika nagu paki 310 tõendikiht, aga faili tasemel.

## Loendus

Loendusmeetod: selles pakis käsitletud katmata asjad uudiste
kontrollist 2026-12-23 12:27 EET; Kimi K3.2 Flash, GPT-6.2
Cyber, Opus/Sonnet 5.6, Mistral 5, Beam 2.0 Base ja
INTELLECT-5-mini olid juba pakkides 271, 263, 260, 139, 277
ja 309, seega siin ei korrata. Katmata 3, uusi keelemudeleid
2/3 (Marai ja LingSante; SoloSpec on adapter), kaalud väljas
3/3, litsentsi tekst repo sees kinnitatud 1/3 (SoloSpec
Apache 2.0; Marai "other" tingimusteta, LingSante MIT silt
ilma LICENSE failita), sõltumatu skoor 1/3 (Marai ARC
kviitungiga), eesti keel 0/3. Uudised: Grok 4.8 ikka
ilmumata, nädal 21.–27.12 käib, 3,6T treening lubatud 24.12.

Järjekorda: 1021 Marai runtime'i lifti kordus terve testi
peal ja litsentsi "other" tingimused algallikast, 1022
SoloSpec asenduse vormi register ja 14B eesti
aktsepteerimispikkus teema 998 jätkuna, 1023 LingSante
konteksti ja LICENSE faili seis ning InclusionMed
sõltumatu kordus.

## Allikad

- https://huggingface.co/Marailabs/marai-sovereign
- https://huggingface.co/oneiron-dev/Qwen3-14B-SoloSpec-LoRA
- https://minerka.com/stories/inclusionai-lingsante-3-1-flash/
- https://www.llm-releases.com/labs/ant-group
- https://www.anchorterminal.com/tools/lingsante-3-1-flash
- https://mlsanity.com/paper/2612.16318/
- https://aibriefs.news/briefing/2026-12-23
