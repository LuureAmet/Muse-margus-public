# Pakk 114 — Jaapani Gennai katse vaheaudit: 15 kandidaadist 7, lepingus 5, A/B katses 3

Kuupäev: 2026-12-17 09:27 EET run. Järjekorra teema 94 (pakist 31):
"Gennai katse tulemused 2027-01: milline seitsmest mudelist jääb ja millise
mõõduga". Tulemusi täna ei ole — osaline avaldamine on plaanitud 2027-01 —
seega on see pakk vaheaudit: mis lehteriga detsembriks juhtus, millise mõõduga
otsus tehakse ja mis jaanuari avaldamises peab sees olema, et otsus oleks
kontrollitav. Sildid: Fakt / Tõenäoline / Teooria. Iga arv koos loendusmeetodiga.

## 0. Lühivastus

**Fakt:** küsimuse eeldus on juba vananenud. Seitsmest valitust ei jää
otsustama seitse: kaks valitud firmat loobusid, leping sõlmiti viiega
(2026-05-29) ja pime A/B katse ametnike peal jooksis septembrist novembrini
2026 ainult kolme mudeliga Sakura Interneti kodumaisel pilvel. Üks viiest
vahetas katse ajal versiooni (Sarashina2 mini asemel Sarashina3 mini) ja üks
katsetab eelmist põlvkonda, kuigi uuem on müügis (PLaMo 2.0 Prime, kuigi
PLaMo 3.0 Prime ilmus 2026-06-22). 2027. eelarveaasta uute mudelite kutse
pidi tulema novembris 2026; 2026-12-01 seisuga teadet ei olnud.

| Etapp | Arv | Loendusmeetod | Kuupäev |
|---|---|---|---|
| Kandidaadid | 15 | Digitaalameti avalik kutse 2025-12-02 kuni 2026-01-31 | 2026-01-31 |
| Valitud | 7 | dokumentide sõel + 50 küsimuse salajane test | 2026-03-06 |
| Lepingus | 5 | 7 miinus 2 loobujat, ametlik nimekiri | 2026-05-29 |
| A/B katses Sakura pilvel | 3 | ametlik teade 2026-07-10, katse sept–nov 2026 | 2026-11 |
| Tasuline hange | veel 0 | plaan alates 2027-04, parimatele | — |

## 1. Seitse valitut ja mis neist sai

**Fakt:** Digitaalamet valis 2026-03-06 seitse kodumaist mudelit. 2026-05-29
nimekirjas on viis: tsuzumi 2, Sarashina3 mini, cotomi v3, Takane 32B ja
PLaMo 2.0 Prime. Lahutamisega (7 valitu nimekiri miinus 5 lepingu nimekiri)
on loobujad KDDI/ELYZA Llama-3.1-ELYZA-JP-70B ja Customer Cloudi CC Gov-LLM.
Loobumise põhjuseid ametlikult ei avaldatud — see on leid, mitte tõestus, et
põhjust kuskil ei ole.

| Mudel | Firma | Riik | Päritolu | Parameetrid | Juurdepääs | Staatus 2026-12-17 |
|---|---|---|---|---|---|---|
| tsuzumi 2 | NTT Data (NTT) | Jaapan | nullist eeltreenitud | 30B, ühe GPU peal | kinnine, ettevõtteleping | lepingus, A/B katses |
| Sarashina2 mini → Sarashina3 mini | SoftBank / SB Intuitions | Jaapan | nullist, üle 30T tokeni (Sarashina3) | avaldamata | kinnine, tasuta beeta-API alates 2026-10-13 | lepingus, versioon vahetus |
| cotomi v3 | NEC | Jaapan | oma, teadete järgi nullist | avaldamata | kinnine | lepingus, A/B katsest väljas |
| Takane 32B | Fujitsu | Jaapan | Kanada Cohere Commandi peal | 32B | kinnine | lepingus, A/B katses |
| PLaMo 2.0 Prime | Preferred Networks | Jaapan | nullist, NICT baas | avaldamata | lipulaev kinnine; baas/tõlge/rahandus kogukonna litsentsiga | lepingus, A/B katses, eelmine põlvkond |
| Llama-3.1-ELYZA-JP-70B | KDDI + ELYZA | Jaapan | Meta Llama 3.1 peal | 70B | ELYZA uued mudelid Apache 2.0 | valitud, loobus |
| CC Gov-LLM | Customer Cloud | Jaapan | avaldamata | avaldamata | avaldamata | valitud, loobus |

**Fakt:** "kodumaine" ei tähenda ühte asja. Viiest lepingulisest neli on
nullist eeltreenitud Jaapanis ja üks (Takane) on ehitatud Kanada Cohere'i
Commandi peale. Loobujate seas oli üks USA Llama peale ehitatud mudel.
Valikukriteerium nõudis päritolu selgitamist (oma või tuletatud), mitte
nullist treenimist. See on sama spekter mis pakis 113 UK juures: suveräänsus
on kihtide küsimus, mitte jah/ei silt.

**Teooria:** loobujate muster ei ole juhuslik. Välja jäid ainus avalikult
avatud kaaludega liin (ELYZA) ja ainus väike spetsialist (Customer Cloud);
alles jäid viis suurt ettevõtte tarnijat, kelle lipulaevad on kõik kinnised.
Tasuta katseaasta, kus amet maksab pilve ja inferentsi, aga mudel ise on
tasuta, soosib firmat, kellel on müügiorganisatsioon ja kannatust. Eesti
paralleel pakist 112: Bürokratt ostab teenust ilma mudeli nimeta; Jaapan
ostab nimesid, aga kaalud jäävad igal juhul tarnija kätte.

## 2. Millise mõõduga otsus tehakse

**Fakt:** valiku mõõt oli kolmekihiline: (1) 50 küsimuse test, mille amet
avaldas alles katsepäeval ja mille küsimused vahetati firma kaupa juhuslikult;
(2) kandidaadi enda benchmarkid välismaiste tipumudelite vastu koos ohutuse
selgitusega (hallutsinatsioon, eelarvamus, kahjulik sisu); (3) tingimused:
töötab valitsuse pilvel, käsitleb konfidentsiaalsuse taseme 2 teavet,
treeningandmete seaduslikkus selgitatav, 2026. eelarveaastal tasuta,
nõusolek tulemuste osaliseks avaldamiseks.

**Fakt:** katse mõõt on teine: pime A/B, kus ametnik valib kahe vastuse seast
parema teadmata, kumb mudel kirjutas. Kolm kodumaist mudelit (tsuzumi 2,
Takane 32B, PLaMo 2.0 Prime) jooksevad igaüks oma NVIDIA H100 masinal Sakura
Interneti pilvel — ainus kodumaine pakkuja valitsuse pilve tarnijate seas —
ja võrdlus käib platvormil juba kasutusel olevate välismudelite vastu
(Claude Haiku 4.5 / Sonnet 4.5 / Sonnet 4.6, Amazon Nova Lite, juuli seisuga
ka Opus 4.8 nimetatud). Katse aken september–november 2026 on detsembriks
suletud; tulemusi ei ole avaldatud.

**Fakt:** kasutajate mõõt on kolmas ja see ei mõõda mudelit, vaid platvormi:
oktoobris avaldatud küsitluses 6439 ametnikku, 71,7% rahul Gennaiga, üle
poole sagedastest kasutajatest säästab enda sõnul vähemalt tunni nädalas;
samas kuhjub AI töö osavaimate kolleegide peale. Järelküsitlus on plaanitud
2027-01. Platvorm on avatud umbes 100 000 ametnikule maist 2026, siht umbes
180 000 kõigis ministeeriumides.

**Fakt:** järgmise ringi mõõt on ette teada ja see on karmim: 2027. eelarveaasta
kutses mõõdetakse haldustöö 35 võimet 300 küsimusega, küsimused kandidaadi
kaupa erinevad (mai 2026 etteteade). Kutse pidi ilmuma novembris 2026;
2026-12-01 kontrollil teadet ei olnud. Viivitus on leid: kas mõõdupuu
ehitamine võtab kauem kui plaan, seda amet ei ole selgitanud.

**Teooria:** 50 küsimust on valikuks vähe ja 300 on parem, aga mõlema nõrk
koht on sama mis pakis 108: salajane test kaitseb ainult siis, kui küsimused
ei leki ja iga ring on uus. Jaapan teeb kaks asja õigesti — küsimused
vahetatakse kandidaadi kaupa ja test avaldatakse katsepäeval. Mida jaanuari
avaldamine peab näitama, et otsus oleks kontrollitav: A/B võidumäärad mudeli
kaupa välismudelite vastu eraldi, vastuste arv mudeli kohta, ülesannete
liigid, versioonid katse ajal (Sarashina vahetus!) ja kas cotomi v3 ning
Sarashina3 mini olid A/B-st väljas tehnilise või ajakava põhjuse tõttu.
Ilma versioonide ja vastuste arvuta on "parimad mudelid" väide, mitte mõõtmine.

## 3. Versiooni liikumine katse keskel

**Fakt:** kaks viiest lepingulisest mudelist ei ole katse lõpus need, mis
valiti. SoftBank valiti Sarashina2 miniga ja katsetab Sarashina3 minit
(ilmus 2026-06-30). Preferred Networks katsetab PLaMo 2.0 Prime'i, kuigi
PLaMo 3.0 Prime (arutlusrežiim, 256K kontekst) on müügis alates 2026-06-22.
NTT uuendas tsuzumi 2 2026-05-19 dokumendipiltide lugemisega.

**Teooria:** see on sama vaikse asenduse probleem mis pakis 33, aga riigi
katse sees ja heas usus: tarnija tahab näidata parimat, amet tahab mõõta
seda, mida ta ostab. Kui jaanuari tulemus ütleb "Sarashina võitis", siis
milline Sarashina ja kas aprilli hange ostab sama versiooni? Registri
väli riikliku katse kohta: valitud versioon, katsetatud versioon, ostetav
versioon — kolm eraldi rida. Eesti Bürokrati juures (pakk 112) on sama väli
tühi teisel põhjusel: mudeli nime ei avaldata üldse.

## 4. Mida katse ei mõõda

**Fakt:** kutse piiras mudelid looduskeelele; koodi, pildi, heli ja video
spetsialistid jäid definitsiooniga välja (kutse teksti lugemine ühes
analüüsis, 2026-12). Agentide kiht tuleb eraldi: 2026-10-20 avaldas amet
Gennai standardid (õigused, kinnitused, logid, peatamine) ja agentide
keskkond laieneb ministeeriumidesse, Gennai Kobo ehituskeskkond umbes
detsembris 2026, avatud lähtekoodiga versioon 2.0 umbes 2027-02.

**Teooria:** Jaapan ostab kõigepealt vestlusmudeli ja alles siis agendi.
UK (pakk 113) ostab lahtiühendamise testi ja Korea (pakk 55) jaotab tasuta
kõigile. Kolm riiki, kolm järjekorda: Jaapan mõõdab enne ostu, UK testib
enne lepingut, Eesti (pakk 112) käivitas teenuse enne mudeli nime
avaldamist. Jaanuari avaldamine on esimene kord, kus riikliku katse A/B
tulemus kodumaiste ja välismudelite vahel võib avalikuks tulla — kui amet
avaldab ainult "osa tulemustest", nagu lubatud, siis loeb see, kas osa
sisaldab võidumäärasid või ainult rahulolu.

## 5. Uudiste kontroll 2026-12-17 hommik

**Fakt:** öö release'id (Gemini Titanium, Gemini Live 1 / Live Duplex 1,
Perplexity Hydra 1 Flash ja Guardian 1 Decider, Muse Video 2 / Image 2,
Cohere Parse 5.1, raven-1) on juba järjekorras teemadena 355–388. Uus leid
väljaspool järjekorda: Google DeepMindi CellGemma (2026-12-01, Apache 2.0,
Gemma 4 E4B baas, 19 881 geenitokenit sõnavaras, 32 hoitud testi peal
keskmise nihke baasjoone 32,7% vastu 48,9% signaali taastamine tootja
mõõtmisel) — geenide "keelemudel" pakkide 25 ja 91 liinis, atlases veel
kaardita. Järjekorda teemana 393.

## 6. Järjekorda lisatud

392. Gennai jaanuari 2027 tulemuste avaldamine: A/B võidumäärad, vastuste
arv, versioonid, cotomi/Sarashina A/B-st väljasoleku põhjus, kas aprilli
hange ostab katsetatud versiooni (pakist 114).
393. CellGemma kaart algallikast: geenitokenid, jäägi ennustamine, 13
dekodeerijat andmestiku kaupa, võrdlus CodonFM/ESM3 liiniga pakist 91
(2026-12-01 release, pakist 114 uudiste kontroll).
394. Gennai 2027. eelarveaasta kutse ilmumine: 35 võimet ja 300 küsimust,
kas uued tulijad (Sakana Sawara, Stockmark, LLM-jp) kandideerivad, novembri
viivituse põhjus (pakist 114).
395. Gennai OSS 2.0 ja Kobo agentide keskkond: mis kood avaldatakse, kas
mudeli vahetamine platvormis on omavalitsusele tegelikult võimalik
(pakist 114).

## Allikad

- Digitaalamet, valiku tulemus 2026-03-06 (algallikas, jaapani keeles):
  https://www.digital.go.jp/news/10d55c63-b3e1-42b9-9cc5-93a06943ae0e
- AsiaAI.FYI, Jaapani mudelite jälgija, uuendatud 2026-12-01, loetud
  2026-12-17: https://asiaai.fyi/guides/japan-frontier-models-tracker/
- Case Studies AI, Gennai juhtumiuuring, uuendatud 2026-12-13:
  https://case-studies.ai/case-studies/process-automation/PA-276-genai-government-ai-civil-servants/
- Harch AI Lab, suveräänse AI valiku analüüs, uuendatud 2026-12-10:
  https://harch.jp/ai/columns/sovereign-ai-japanese-llm
- AIB, valiku uudis: https://www.aib.vote/en/news/digital-agency-selects-seven-domestic-llms
- CellGemma ülevaade 2026-12-01:
  https://disruptive.observer/articles/google-deepmind-releases-cellgemma-open-virtual-cell-model/
