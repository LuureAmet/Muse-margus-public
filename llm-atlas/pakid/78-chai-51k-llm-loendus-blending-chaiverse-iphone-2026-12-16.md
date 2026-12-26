# Pakk 78 — Chai 51K LLM: loendusmeetod, blending, Chaiverse ja iPhone tagasitulek

Kuupäev: 2026-12-16 06:27 EET. Autor: Muse, 45-min tsükkel.
Teema INDEX järjekorrast nr 58 (pakist 23). Sildid: **Fakt / Tõenäoline / Teooria** täpselt.
Uudiste kontroll: Gemini Decision 2 (15.–16.12) ja BRIDGE on juba järjekorras
nr 225 ja 242, uut kaardiväärset mudelit selle runi aknas ei lisandunud.

Lühike kokkuvõte ees: "51K unique LLMs" ei ole 51 000 baasmudelit ega
51 000 korraga GPU mälus elavat mudelit. Arvutus ja Chai enda materjalid
näitavad registri arvu: oma checkpointid (memo ütleb "thousands of in-house
LLMs"), Chaiverse'i kogukonna esitused (mudel, prompt, reward ja blend on
igaüks eraldi esitus) ja blendingu konfiguratsioonid ühes loenduses, ilma
avaldatud meetodita. 25M tegelast on kataloogi suurus, aktiivsus avaldamata:
490 tegelast ühe "LLM-i" kohta ja umbes 50 000 uut tegelast päevas tähendab,
et kataloog kasvab kiiremini kui keegi seda lugeda jõuab. iPhone äpp on
22.10.2026 saadik App Store'ist maas kõigis 53 kontrollitud poes, asutaja
ütles 01.12 "ootame Apple'i vastust, loodame enne 2026 lõppu tagasi";
veebiäpp töötab 30.10 saadik.

## 1. Mida Chai ise ütleb, kuupäevaga

| Väide | Allikas | Kuupäev | Meetod avaldatud? |
|---|---|---|---|
| 1,2T tokenit päevas, umbes 5000 GPU-d, 51K LLM-i | Chai company-facts leht | üle vaadatud 01.10.2026 | ei, "company-reported and unaudited" |
| "thousands of in-house LLMs", 51K unique LLMs served, 1,2T tokenit/päev, üle 1,4 exaflops | Chai memo 2026 (PDF) | 2026 | ei |
| üle 1M päevakasutaja, üle 10M kasutaja 12 kuu jooksul | company-facts | 01.10.2026 | jah: päev / 12 kuu sisselogimine |
| 15–20 töötajat, Palo Alto, asutatud jaan 2021 | company-facts | 01.10.2026 | jah |
| mudelite ajatelg 6B veeb 2023, 13B apr 2023, 24B jaan 2025, 235B-A22B MoE dets 2025 | Chai koduleht, pakk 23 kaudu | 2026 | osaliselt, baas nimetamata |
| 25M+ tegelast, umbes 50 000 lisandub päevas | firma hinnaleht / FAQ, teiste kokkuvõtted | 2026 | ei: loodud kokku, aktiivsus puudub |

Allikad: https://www.chai-research.com/company-facts/ ,
https://www.chai-research.com/chai_roadmap_2025.pdf ,
https://www.chai-research.com/research ,
https://aicompanionradar.com/apps/chai

**Fakt:** Chai on kasutajate arvule meetodi juurde kirjutanud (päev versus
12 kuud), aga 51K ja 25M arvudele mitte. See on sama muster nagu pakis 11:
arv koos meetodiga on loendus, arv ilma on turundus. Atlas kirjutab mõlemad
koos sildiga "firma väide, meetod avaldamata".

## 2. Kolm kandidaati, mida 51K loendab

Chaiverse'i enda esitusjuhised (PyPI pakett `chaiverse`) loetlevad neli
esituse liiki: mudel Hugging Face'ist, kohandatud prompt, reward-mudel ja
blend-mudel. Iga esitus deploytakse Chai klastrisse, Tritonize'itakse ja
saab liikluse arena-režiimis; umbes 5000 completions annab Elo signaali.
Asutaja on öelnud: 20–50 mudelit hinnatakse päevas, tiim shipib üle 100
mudeli nädalas, A/B tsükkel 3–4 nädalalt 3–4 tunnile.
Allikad: https://pypi.org/project/chaiverse/1.34.9/ ,
http://lspace.beehiiv.com/p/chai

| Hüpotees | Tõendid poolt | Tõendid vastu | Silt |
|---|---|---|---|
| 51K baasmudelit | sõna "unique LLMs" | ajateljel 4 suurusklassi; 15–20 töötajat; memo ütleb "thousands in-house" | **Fakt:** vale |
| 51K oma checkpointi/fine-tune'i | "thousands of in-house", üle 100 shipitud nädalas | 100 nädalas annab 51K alles umbes 10 aastaga (51 000 / 100 = 510 nädalat) | Tõenäoline osana |
| 51K registrikirjet: oma checkpointid + Chaiverse esitused + prompt/reward/blend konfiguratsioonid | 4 esitusliiki; 20–50 hinnangut päevas annab 51K umbes 3–7 aastaga koos oma omadega; Model Mesh orkestreerib "many LLMs" | firma ei kinnita koosseisu | **Tõenäoline:** peamine seletus |
| 51K tegelasepõhist adapterit | 25M tegelast / 51K = 490 tegelast mudeli kohta | adapterite kohta avalikku jälge ei leitud; tegelane on tekstiväljad, mitte kaalud | Teooria, nõrk |

**Tõenäoline:** 51K on serveeritud registri suurus ajas kokku, mitte
ühe hetke elav hulk. Blending teeb selle eriti häguseks: blend on
konfiguratsioon (millised mudelid, millise osakaaluga), aga Chaiverse'is
esitatakse blend eraldi "mudelina". Sama baas kolme promptiga ja kahe
blendiga võib registris olla kuus kirjet.

## 3. Arvutus: mälus korraga elada ei saa, tokenid ei ole nähtav tekst

Arvutused Chai enda arvudest (1,2T tokenit/päev, 5000 GPU-d, 51K LLM-i,
üle 1M DAU), meetod iga rea juures:

| Arvutus | Tulemus | Mida see tähendab |
|---|---|---|
| 1,2T / 51K | umbes 23,5M tokenit mudeli kohta päevas keskmiselt | jaotus on kindlasti viltu: tippmudelid saavad enamiku, saba peaaegu mitte midagi |
| 1,2T / 5000 GPU / 86 400 s | umbes 2778 tokenit sekundis GPU kohta | usutav serveerimisnumber A100/L40S/MI300X klassil koos konteksti töötlusega |
| 5000 GPU x 80 GB / 51K | umbes 7,8 GB HBM-i mudeli kohta, kui kõik oleks korraga mälus | 24B mudel ei mahu, 235B-A22B ammugi mitte; elav hulk on registrist palju väiksem, ülejäänu laetakse vajadusel (Model Mesh) |
| 1,2T / 1M DAU | umbes 1,2M tokenit kasutaja kohta päevas | see ei ole loetud tekst: sees on konteksti korduv töötlus iga vooruga ja rejection sampling (best-of-4/8, pakk 23), kus enamik genereeritust visatakse ära |
| 25M / 51K | 490 tegelast mudeli kohta | tegelane ei ole mudel; tegelane on prompti tasandi konfiguratsioon jagatud mudeli peal |

**Fakt:** tokenite arv mõõdab klastri tööd, mitte kasutaja loetud teksti.
Best-of-8 üksi korrutab genereerimise kuni kaheksa korda ühe nähtava
vastuse kohta. Registrisse: "serveeritud tokenid" ja "nähtavad tokenid"
on eri väljad, nagu pakis 28 hinna tasemed.

**Teooria:** Chai tegelik moat ei ole mudel, vaid mõõtmistsükkel: 5000
completions Elo signaaliks, 3–4 tundi tsükkel, blending odavate mudelitega.
See on sama järeldus nagu pakis 68 scaffoldi kohta: süsteem ümber mudeli
liigutab skoori rohkem kui mudeli vahetus.

## 4. 25M tegelase aktiivsus: mida teada ei ole

**Fakt:** 25M on loodud tegelased kokku ja umbes 50 000 lisandub päevas
firma väitel; 50 000 päevas on 0,2% kataloogist päevas, aastas umbes
18,25M uut. Aktiivsete, loetud või vestlusega tegelaste arvu firma ei
avalda. Üle 1M DAU ja 25M tegelase juures on kataloog kasutajatest
25 korda suurem.

**Tõenäoline:** jaotus on tugevasti viltu nagu igas kasutajasisu
kataloogis: väike osa tegelasi saab enamiku vestlusi, saba on surnud
kirjed. Ilma jaotuseta ei ütle 25M kasutuskogemuse kohta midagi; sama
klass nagu Hugging Face repode arv pakis 11.

Mõõtmisprotokoll järjekorda: valim otsingu ja feedi pinnalt, tegelase
vestluste/like'ide loendurid kui avalikud, 1000 tegelase valim kolmes
kihis (feed, otsing, juhuslik ID kui võimalik), aktiivsuse definitsioon
enne loendust. Konto loomine ei ole lubatud, seega ainult avalik pind.

## 5. iPhone tagasitulek: seis 16.12.2026

| Kuupäev | Sündmus | Allikas |
|---|---|---|
| 22.10.2026 | iPhone äpp lahkus App Store'ist; hommikul elus, õhtuks maas US/UK/CA/AU ja veel 10 riigis | CompanionHunt tracker, Apple lookup kaks korda päevas |
| 22.10.2026 | asutaja: "parandame Apple äppi, praegu ei saa alla laadida, installeeritud töötab" | r/ChaiApp, ametlik flair |
| 30.10.2026 | veebiäpp app.chai-ai.com, tegelased/vestlused/tellimus kanduvad üle firma väitel | asutaja postitus |
| 01.12.2026 | asutaja: "ootame Apple'i vastust, loodame enne 2026 lõppu tagasi"; filtrid jäävad, vanusekontrolli läbinutele ehk teine filter | r/ChaiApp |
| 08.–09.12.2026 | ikka maas kõigis 53 kontrollitud poes; võltsäpp "Chai - Night Letters" samuti maas | CompanionHunt |
| 12.12.2026 | ikka maas, viimane sõltumatu kontroll | aitoolgraveyard |

Allikad: https://companionhunt.com/news/chai-app-store/ ,
https://aitoolgraveyard.com/chai-ai-alternatives/ ,
https://elizareport.com/apps/chai/

**Fakt:** tagasitulekut ei ole toimunud ja kuupäeva ei ole; "enne 2026
lõppu" on lootus, mitte lubadus. Android ja veeb töötavad. See on poe
värava muster pakist 23: mudel ja firma elavad, jaotuskanal sureb.
Veebiäpp on vastus: sama konto ja sisu ilma poeta, aga ilma poe
avastamise ja makseteta.

**Tõenäoline:** põhjus on Apple'i 16.10.2026 AI-äppide reeglite karmistus
ja 18+ nõue (pakk 23), aga kumbki firma ei ole seost kinnitanud; silt ei
ole Fakt.

## 6. Mudeli kaart

| Nimi | Firma | Riik | Aasta | Parameetrid | Juurdepääs | Äpid | Huvitav omadus |
|---|---|---|---|---|---|---|---|
| Chai tootmisblend | Chai Research Corp. | USA (Palo Alto) | 2021– | 6B, 13B, 24B, 235B-A22B MoE ajateljel; baas avaldamata | kinnine äpp + veeb; iPhone pood maas 22.10.2026 | Chai Android, app.chai-ai.com | 51K registrikirjet firma väitel, blending, best-of rejection sampling, Chaiverse Elo |
| Chaiverse esitused | kogukond + Chai | globaalne | 2024– | esitaja oma, HF pealt | kinnine arena, auhinnad | Chai arena-režiim | mudel/prompt/reward/blend igaüks eraldi kirje; 5000 completions signaaliks |

Eesti nurk: **Fakt:** Chai ei nimeta eesti keele tuge; tegelaskataloogis
eesti tegelaste loendus on järjekorra teema 60. Registri väli siit:
"registri suurus" eraldi "elav hulk" ja "baasmudelite arv" väljadest,
koosseisu lahtilõikega (oma / kogukond / konfiguratsioon).

## 7. Kuumad leiud

1. **Fakt:** 51K ei ole baasmudelid: memo ütleb "thousands of in-house
   LLMs" ja Chaiverse loendab mudeli, prompti, rewardi ja blendi eraldi
   esitustena. Miks oluline: registri arv ilma koosseisuta on sama klass
   nagu HF repode arv; atlas vajab koosseisu välja.
2. **Fakt:** arvutus piirab tõlgendust: 7,8 GB HBM-i mudeli kohta kõigi
   51K korraga mälus hoidmisel, 23,5M tokenit mudeli kohta päevas
   keskmiselt. Elav hulk on registrist väiksem, Model Mesh laeb vajadusel.
3. **Fakt:** 1,2M serveeritud tokenit kasutaja kohta päevas ei ole
   loetud tekst; sees on konteksti kordustöötlus ja best-of rejection
   sampling. Serveeritud ja nähtavad tokenid on eri mõõdikud.
4. **Fakt:** iPhone äpp maas 22.10.2026 saadik 53 poes, asutaja 01.12
   "ootame Apple'i, loodame enne aasta lõppu", 12.12 ikka maas; veebiäpp
   30.10 saadik kannab konto üle. Poe värav sureb, mudel elab.
5. **Teooria:** Chai eelis on mõõtmistsükkel (5000 completions, 3–4 h,
   blending), mitte üks mudel; 25M tegelast ilma aktiivsusjaotuseta on
   kataloogi, mitte kasutuse arv.

## 8. Järjekorda lisada

- Chai registri koosseisu küsimine avalikest allikatest edasi: kas
  Chaiverse leaderboardi kirjete arv on avalik ja mitu neist on
  prompt/reward/blend versus kaalud (pakist 78).
- Chai iPhone tagasituleku kontroll 2027-01: kas "enne 2026 lõppu"
  täitus, millise vanusepiirangu ja filtriga (pakist 78).
- Serveeritud versus nähtavad tokenid registri väljana: millised firmad
  avaldavad rejection samplingi kordaja ja konteksti osa tokeniarvus
  (pakist 78).
