# Pakk 73 — Litsentsi pesemine tarneahelas: 232 270 ahelat, Books3, register litsentsiahelaga

Kuupäev: 2026-12-16 02:42 EET. Järjekorra teema 52 (pakist 21).
Allikad URL-idega lõpus. Sildid: Fakt / Tõenäoline / Teooria.

## 1. Mida mõõdeti

**Fakt:** Jewitt jt (Queen's University, arXiv 2607.20300, 22.07.2026)
jälgisid 232 270 ahelat kujul andmestik → mudel → rakendus.
Andmestikud ja mudelid on Hugging Face'il, rakendused GitHubis.
Ahelad ühendati HF-i andmestiku-metaandmete, GitHubi koodiotsingu ja
AST analüüsi ning ScanCode'i litsentsituvastusega. Algkogum: 3198
andmestikku, 6218 mudelit, 26 302 rakendust, 294 012 kandidaatahelat.
Pärast kahte filtrit jäi 3120 andmestikku, 5556 mudelit, 24 076
rakendust ja 232 270 ahelat.

**Fakt:** Litsentsisildid jagati seitsmesse kategooriasse kohustuse järgi:
Permissive (MIT, Apache-2.0, BSD), Copyleft (GPL, AGPL), Sharealike
(CC BY-SA, LGPL, MPL), ML License (OpenRAIL, Llama Community),
CC-Restrictive (NC, NC-SA, NC-ND, ND), Public Domain (CC0, Unlicense)
ja Unknown (puudub, "unknown", "other"). 765 unikaalsest sildist
klassifitseeriti 270; 495 jäi klassifitseerimata ja nende ahelad
(32 161, 12,2% filtrieelsest) jäeti välja.

**Fakt:** Kaks pesemise vormi. Unknown pesemine: ilma deklareeritud
litsentsita artefakt saab allavoolu kindla sildi, justkui õigused oleks
paigas. Kategooria pesemine: üks deklareeritud kategooria asendub
teisega edasi levitamisel.

## 2. Arvud meetodiga

| Näitaja | Arv | Meetod |
|---|---|---|
| Ahelaid kokku | 232 270 | HF andmestik→mudel metaandmed + GitHub rakendus koodiotsinguga, 2 filtrit |
| Vähemalt üks Unknown artefakt | 144 631 = 62,3% | sama ahelakogum |
| Kõik kolm Known | 87 639 = 37,7% | sama |
| Unknown andmestik → Known mudel | 88,8% | Unknown algusega ahelad |
| Unknown mudel → Known rakendus | 80,3% | Unknown mudeliga ahelad |
| Known mudel → Unknown rakendus | 24,9% | Known mudeliga ahelad |
| Vähemalt üks kategooria kaob | 32 901 = 37,5% | ainult täis-Known 87 639 ahelat |
| Kadumine ainult andmestik→mudel | 23,9% | täis-Known ahelad |
| Kadumine ainult mudel→rakendus | 5,5% | täis-Known ahelad |
| Kadumine mõlemal hüppel | 8,1% | täis-Known ahelad |
| Kategooria säilimine andmestik→mudel | 65,4% | 95 076 kategooriaüleminekut |
| Kategooria säilimine mudel→rakendus | 86,4% | 87 658 kategooriaüleminekut |
| Permissive säilimine otsast otsani | 95,1% | kategooriaüleminekud |
| Iga kohustusega kategooria säilimine | alla 7% | kategooriaüleminekud |
| Sharealike säilimine | 739 / 15 678 = 4,7% | kategooriaüleminekud |
| Copyleft → Permissive (andmestik→mudel) | 93,1% | kategooriaüleminekud |
| ML License → Permissive (mudel→rakendus) | 77,9% | kategooriaüleminekud |
| ML License säilimine andmestik→mudel / mudel→rakendus | 55,8% / 4,2% | kategooriaüleminekud |
| Copyleft säilimine andmestik→mudel / mudel→rakendus | 0,9% / 39,0% | kategooriaüleminekud |

**Fakt:** Kontsentratsioon on järsk. Ülemised 10% Unknown
andmestikke annavad 89,5% andmestik→mudel pesemisüleminekutest.
Otsast otsani 84,3%, mudel→rakendus 76,0%. ImageNet-1K (Unknown)
hargneb 243 mudelisse, neist 208 Known, ja 1709 rakendusse.
The Pile jõuab 2139 rakendusse, BookCorpus 1695 rakendusse.

**Fakt:** Näited. sentence-transformers/all-MiniLM-L6-v2 on sildiga
Apache-2.0 ja kasutusel 1656 GitHubi rakenduses; tema 21
deklareeritud treeningandmestikust üheksal litsents puudub ja kolm
on Sharealike. Wikipedia andmestik (Copyleft + Sharealike) algatab
4849 ahelat, mõlemad kategooriad säilivad 86 ahelas ehk 1,8%.
wukong100m (CC-Restrictive) 89 allavoolu mudelit, ükski ei kanna
CC-Restrictive edasi. StarCoder (ML License) 321 Known rakendusest
314 kaotab ML License sildi. AK391/ai-gradio kasutab
SOLAR-10.7B-Instruct-v1.0 (CC-BY-NC-4.0) ja rakenduse litsents on
Unknown.

## 3. Books3 kui mõlema vormi näide

**Fakt:** Books3 pakendas 196 640 raamatut Bibliotikust. Õiguste
omanikud allavoolu õigusi ei andnud, aga andmestik levis MIT sildiga:
Unknown pesemine. Books3 peal treenitud mudelid, paberi nimetuses
Claude, LLaMA ja BloombergGPT, tulid välja oma tingimustega, mis
asendasid andmestiku sildi: kategooria pesemine. Danish Rights
Alliance sundis Books3 2023 maha võtma. Bartz v. Anthropic: kohus
pidas treenimist fair use'iks, piraatkoopiate hankimist ja hoidmist
mitte; Anthropicu 1,5 miljardi USD kokkulepe kinnitati juulis 2026
paberi viite järgi.

**Teooria:** Books3 ei ole erand, vaid kontsentratsiooni äärmus:
üks alusandmestik, mille silt ei vasta õigustele, jõuab tuhandete
mudelite ja rakendusteni enne, kui keegi ahelat kontrollib. Sama
kuju on ImageNet-1K, The Pile ja BookCorpus puhul, ainult
õiguslik tagajärg on seni väiksem või proovimata.

## 4. Teised kihid: silt, tekst, sugupuu

**Fakt:** Sama rühma varasem audit (Permissive-Washing, arXiv
2602.08816, KDD 2026) vaatas 124 278 ahelat (3338 andmestikku,
6664 mudelit, 28 516 rakendust). Permissive sildiga andmestikest
96,5% ja mudelitest 95,8% puudub nõutav litsentsitekst. Mõlemad
nõuded, tekst ja autoriõiguse märge, täidab 2,3% andmestikest ja
3,2% mudelitest. Mudelitest säilitab ühilduva andmestiku märke
27,59%, rakendustest mudeli märke 5,75%, ükskõik millise ülesvoolu
märke 6,38%. GitHubi rakendused on 74,2% täisühilduvad.

**Fakt:** Sama rühma License Drift audit (arXiv 2509.09873) kattis
364 000 andmestikku, 1,6 miljonit mudelit ja 140 000 GitHubi
projekti; 35,5% mudel→rakendus üleminekutest kõrvaldab piirava
klausli permissive ümberlitsentseerimisega. Nende LicenseRec
reeglimootor kodeerib ligi 200 SPDX ja mudelispetsiifilist klauslit
ja lahendab prototüübis 86,4% rakenduste litsentsikonfliktidest.

**Fakt:** FinePrint (FalkorDB hackathon, oktoober 2026) pani
3 161 594 avalikku HF mudelit graafi 927 431 sugupuu servaga
(FINETUNE_OF, ADAPTER_OF, MERGE_OF, QUANTIZED_FROM; snapshot
18.10.2026). 242 170 mudelit pärib piiravaid tingimusi deklareeritud
baasmudelite kaudu. Neist 48 975 deklareerib ikkagi permissive
litsentsi (5,88 miljonit allalaadimist 30 päevaga) ja 11 442 ütleb
ärilise kasutuse sobivat, kuigi esivanem on mitteäriline
(2,85 miljonit allalaadimist). 38 489 deklareerib permissive otse
piirava vanema peale. Piiravad perekonnad: Llama, Gemma, Qwen,
FLUX, Mistral, CC BY-NC.

**Teooria:** Kolm kihti mõõdavad kolme eri asja ja kõik kolm on
katki. Silt kaob ahelas (62,3% Unknown, kohustus alla 7%). Tekst
puudub sildi taga (95,8% mudelitest). Sugupuu pärib tingimusi,
mida silt eitab (48 975 mudelit). Atlase register, mis salvestab
ainult mudeli enda litsentsivälja, salvestab nõrgima kihi.

## 5. Piirangud, mida arvud ei ütle

**Fakt:** Uuring jälgib silte, mitte täisteksti ega õiguslikku
staatust. "Other" ja "unknown" loetakse Unknown, mis võib Unknown
arvu suurendada. Valim on ainult mudelid, kes deklareerivad
treeningandmed metaandmetes: 7,1% HF mudelitest. HF mudelitest
65,0% ja andmestikest 74,7% ei kanna äratuntavat litsentsisilti
(Stalnaker jt viide paberi sees). Valim on populaarne ja
deklareeritud osa, mitte pikk saba.

**Tõenäoline:** Deklareerimata 92,9% mudelitest ei ole puhtam kui
deklareeritud 7,1%. Suund on teadmata, aga ahela nähtavus ise on
korra märk: kes andmestikud nimetab, jätab jälje, mida saab
kontrollida. Registris on "treeningandmed deklareerimata" oma
väärtus, mitte tühi väli.

## 6. Atlase register litsentsiahelaga

Mudeli kaardile lisaks praegusele litsentsiväljale:

| Väli | Sisu |
|---|---|
| silt | mudeli enda deklareeritud litsents ja kategooria |
| tekst olemas | LICENSE fail / täistekst repol jah-ei, lugemiskuupäev |
| autoriõiguse märge | olemas jah-ei, kelle oma |
| vanemad | baasmudel(id), merge vanemad, adapteri baas, kvantiseerimise allikas |
| päritud kategooriad | esivanemate kategooriate hulk graafist, kitsaim vanem eraldi |
| treeningandmestikud | deklareeritud nimekiri või "deklareerimata" |
| andmestike kategooriad | iga andmestiku kategooria, Unknown eraldi loetuna |
| pesemise lipud | Unknown→Known, kategooria kadumine, permissive piirava peal |
| rakendused | teadaolevad allavoolu kasutajad ja nende sildid, kui loendatud |
| lugemiskuupäev | iga ahela seis on kuupäevaga, silt võib liikuda |

**Teooria:** Kitsaim vanem otsustab, nagu merge retseptide pakis 46.
Uus on see, et kitsaim võib tulla kolmest suunast korraga:
andmestikust, baasmudelist ja adapterist. Register peab hoidma
kõiki kolme, muidu on "Apache-2.0" kaartil väide, mitte fakt.

**Fakt:** Tööriistade seis: SPDX 3.0 ja CycloneDX BOM profiilid AI
artefaktidele on olemas, aga miski ei täida neid automaatselt.
ScanCode, FOSSology ja Black Duck töötavad ühe platvormi
paketigraafis. Platvormiülene jälgija HF → GitHub puudub paberi
väitel.

## 7. Eesti nurk

**Fakt:** Eesti mudelite ahelat ei ole selle meetodiga mõõdetud.
EuroLLM, Apertus, TildeOpen ja EstLLM kaardid atlases kannavad
mudeli enda litsentsi; andmestike kategooriad ja päritud tingimused
on osaliselt teadmata. Pakist 62: EuroLLM1.5-9B-SFT preview oli
litsentsita, base Apache 2.0. Pakist 56: Ling-3.2-flash MIT silt
ilma LICENSE failita. Mõlemad on sama mustri näited atlase enda
kaartidel.

**Teooria:** Väikese keele andmestikud on sageli CC BY-SA või
riikliku korpuse tingimustega. Kui eesti mudel treenib nende peal
ja tuleb välja Apache-2.0 sildiga, on see kategooria pesemine
samade arvude järgi, mis Wikipedia puhul: Sharealike säilib 4,7%.
Eesti ahela audit on väike töö, kümned mudelid, mitte miljonid,
ja annab registrile esimese täielikult kontrollitud alamhulga.
Järjekorda pandud.

## 8. Uudiste kontroll 02:42 EET

**Fakt:** Uued kaardikandidaadid 15.–16.12 uudistest, järjekorda:
Vapi Sapien, hääleagentide keelemudel, esimene token umbes 240 ms
10k prompti juures tootja mõõtmisel, 97/105 sisemisel kvaliteeditestil,
hind võrreldavatest üle 15% madalam väitel (Vapi blogi 15.12.2026).
Sandflow Dust 2B/4B/9B, Qwen3.5 baas, kirjutab 3D vara Pythoni
programmina Sand3D keeles, kaalud CC BY-NC 4.0, andmestikud CC BY 4.0,
teek Apache 2.0 (Sandflow 15.12.2026). Dust on litsentsiahela hea
näide: kolm artefakti, kolm litsentsi, üks release.

## Allikad

- Jewitt jt, Don't Trust the Label: License Laundering in AI Supply
  Chains, arXiv 2607.20300: https://arxiv.org/abs/2607.20300
- Jewitt jt, Permissive-Washing in the Open AI Supply Chain,
  arXiv 2602.08816: https://arxiv.org/html/2602.08816v1/
- Jewitt ja Li, From Hugging Face to GitHub: Tracing License Drift,
  arXiv 2509.09873: https://ar5iv.labs.arxiv.org/html/2509.09873
- FinePrint / FalkorDB, HF mudelite litsentsigraaf:
  https://www.falkordb.com/blog/hugging-face-model-license-graph/
- Vapi Sapien: https://vapi.ai/blog/introducing-vapi-sapien
- Sandflow Dust 9B: https://sandflow.ai/press/dust-9b/
