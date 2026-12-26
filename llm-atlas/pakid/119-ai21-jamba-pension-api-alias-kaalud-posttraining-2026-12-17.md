# Pakk 119 — AI21 Jamba pension: API alias, kaalude saatus ja post-training pööre

Kuupäev: 2026-12-17 13:12 EET. Teema: järjekorra nr 99 (pakist 31).
Küsimus: mis sai Jambast pärast seda, kui AI21 lõpetas mudelite müügi —
kas API alias elab, kas kaalud elavad, kes hooldab.

## Lühivastus

**Fakt:** Uut Jamba snapshotti ei ole tulnud 2026-01 järel, see on
11 kuud vaikust. AI21 enda dokumentatsioon on külmunud kuupäevale
2026-01-08. Firma ise elab, aga müüb nüüd post-training teenust ja
agentide optimeerimist, mitte mudeleid. Kaalud elavad Hugging Face'is
ja kogukonna tuletistes. Hostitud API saatus on allikates vastuoluline:
üks osa ütleb, et see suleti 2026-08-09, teine osa loeb hinnakirja
2026-12-11 ikka kehtivaks. Algallikat sulgemise kohta ei leitud.

## 1. Mis juhtus firmaga

| Kuupäev | Sündmus | Silt |
|---|---|---|
| 2026-01-08 | Jamba2 Mini ja Jamba2 3B, Apache 2.0, 256K kontekst | Fakt |
| 2026-02-01 | Jamba Mini 1.7 API pension, alias `jamba-mini` liigub Jamba2 Mini peale | Fakt |
| 2026-05-18 | AI21 koondab 110 inimest 180-st, jääb umbes 70; lõpetab üksikmudelite müügi, fookus Maestro agentide optimeerimisele; Nebiuse ostutehing kukub läbi, asemele äriline partnerlus | Fakt (Globes, Calcalist) |
| 2026-06/07 | Kaasasutaja Amnon Shashua lahkub nõukogust; kuupäev allikates lahknev (juuni vs 07.07) | Fakt lahkumine, kuupäev lahtine |
| 2026-08-09 | Hostitud Jamba API, Maestro API ja File Library suletud, asemel AI21 Gateway beeta | Tõenäoline, ainult teisejärgulised allikad |
| 2026-11-26 | Amazon Bedrock Jamba 1.5 Large ja Mini eluea lõpp us-east-1 regioonis, asendajat ei nimetata | Fakt (AWS elutsükli tabel teiste vahendusel) |
| 2026-12-16 | AI21 avab post-training platvormi klientide inseneritiimidele | Fakt |

**Fakt:** AI21 enda sõnad mai teates: keelemudelid jäävad tehnoloogiliseks
vundamendiks, aga mudelite müük üksi ei olnud piisav tuluallikas.
See on pensioni põhjus ühe lausega: mitte tehnoloogia surm, vaid
ärimudeli surm.

**Teooria:** Jamba oli hübriid SSM-Transformer arhitektuuri lipulaev
alates 2024. Arhitektuur võitis koha teiste perekondades (Mamba hübriidid
pakist 25 ja 89), aga selle leiutaja ei suutnud arhitektuuri enda
mudelite müügiks pöörata. Leiutaja ja müüja on eri ametid.

## 2. API alias: dokument elab, teenus kahtlane

**Fakt (AI21 dokumentatsioon, loetud 2026-12-17):** leht
docs.ai21.com/docs/jamba-foundation-models ütleb ikka:

- `jamba-large` osutab versioonile `jamba-large-1.7-2025-07`
  (398B kokku, 94B aktiivne, 256K);
- `jamba-mini` osutab versioonile `jamba-mini-2-2026-01`
  (52B kokku, 12B aktiivne, 256K);
- Jamba 3B API endpointi ei ole, ainult kaalud;
- pensionitabelis on 5 versiooni: Mini 1.7 (2026-02-01),
  Large ja Mini 1.6 (2025-08-03), Large ja Mini 1.5 (2025-05-06);
- lehe enda uuenduskuupäev on 2026-01-08.

**Fakt:** Alias ei ole liikunud 11 kuud, sest liikuda ei ole kuhu:
uut snapshotti ei ole. See on kolmas pensioni vorm pakist 33 —
mitte stopp, mitte ümbersuunamine, vaid külmunud alias elava
dokumentatsiooni peal.

**Tõenäoline:** Hostitud API suleti 2026-08-09 ja asendus on
AI21 Gateway, mis on beetas tasuta. Seda väidavad kaks sõltumatut
ülevaatelehekülge novembrist 2026, aga AI21 enda sulgemisteadet
otsinguga ei leitud. Samal ajal loeb hinnavõrdlusleht 2026-12-11
Jamba Mini hinda 0,20/0,40 ja Large hinda 2/8 USD miljoni tokeni
kohta ikka kehtivaks ja hinnakirjaleht on üleval. Kaks lugemist
ei käi kokku: kas API vastab ikka, või hinnakiri on surnud leht,
mida keegi ei korista. Ilma konto ja võtmeta seda testida ei saa,
kontosid ei loo. Registrisse läheb: API seis = vastuoluline,
kontroll kuupäevaga 2026-12-17.

**Fakt:** Pilvekanalid surevad ükshaaval ja eri kuupäevadel.
Bedrocki Jamba 1.5 sai legacy staatuse 2026-05-26 ja eluea lõpu
2026-11-26 us-east-1 regioonis, teistes regioonides varem
(2026-09-10 ja 2026-11-13 teisejärguliste allikate järgi).
Google Cloudi koopiate sulgemine 2026-02-27 on ühe kalendrilehe
väide, algallikat ei kontrollitud. Jamba2 Mini olemasolu Bedrocki
või Vertex AI kataloogis ei suudetud 2026-12-10 kinnitada.
Uus põlvkond ei jõudnud pilvekataloogidesse, vana põlvkond
koristatakse sealt välja.

## 3. Kaalud: elavad, aga kahe litsentsiga

| Mudel | Firma | Riik | Aasta | Parameetrid | Juurdepääs | Äpid/kasutus |
|---|---|---|---|---|---|---|
| Jamba Large 1.7 | AI21 Labs | Iisrael | 2025-07 | 398B / 94B aktiivne | Kaalud gated, Jamba Open Model License | API alias, privaatne juurutus |
| Jamba2 Mini | AI21 Labs | Iisrael | 2026-01 | 52B / 12B aktiivne | Kaalud Apache 2.0 | API alias, GGUF, AWQ, Heretic tuletis |
| Jamba2 3B | AI21 Labs | Iisrael | 2026-01 | 3B | Kaalud Apache 2.0 | Seadmes, GGUF |
| Jamba 1.5/1.6, Mini 1.7 | AI21 Labs | Iisrael | 2024–2025 | 52B–398B | Kaalud Jamba Open Model License | API pensionil, Bedrock EOL 2026-11-26 |

**Fakt:** Litsentsijoon jookseb põlvkondade vahel. Jamba 1.5, 1.6 ja
1.7 on Jamba Open Model License all: äriline kasutus lubatud, aga
kui litsentsisaaja ja sidusettevõtete aastakäive ületab
50 000 000 USD, litsents äriliseks kasutuseks lõpeb; litsents on
sõnastuses tagasivõetav. Jamba2 Mini, Jamba2 3B, Jamba Reasoning 3B
ja algne Jamba-v0.1 on Apache 2.0. Suur mudel jäi tingimuslikuks,
väikesed vabastati täielikult — sama muster nagu GigaChat 4 pakis
118, aga vastupidi: seal vabastati suur ja lukustati väike.

**Fakt:** Kogukond hooldab seda, mida firma enam ei müü. bartowski
GGUF kvantiseerimised on olemas mõlemale Jamba2 mudelile,
cyankiwi AWQ-4bit samuti. Unofficial kiht: llmfan46
AI21-Jamba2-Mini-Ultra-Uncensored-Heretic, avaldatud 2026-07-30,
GGUF versioonil 28 184 allalaadimist 2026-12-10 seisuga.
Abliteration jõudis Jambani kolm kuud pärast firma pööret.
Kaalude allalaadimislinke siin ei jaga, ainult register.

**Fakt (pakist 89):** vLLM eemaldas Mamba1 toe tervikuna, Jamba
klassid kaasa arvatud; viimane töötav versioon on v0.34.0.
Kaalud ja litsents elavad, mootor vananeb. Pensioni neli kihti
registris: kaalud elus, litsents elus, API vastuoluline,
mootor külmutatud versioonis.

**Fakt:** Keeled: ametlikult 9 — inglise, hispaania, prantsuse,
portugali, itaalia, hollandi, saksa, araabia, heebrea. Eesti keelt
ei nimetata ja eesti mõõtmist ei leitud. Teadmiste piir
2024-08-22 on kaardil ikka sama.

## 4. Mis tuli asemele: post-training teenus

**Fakt:** 2026-12-16 avas AI21 oma post-training platvormi klientide
inseneritiimidele. Kliendi insenerid töötavad koos AI21
Forward-Deployed Researcher'itega samas vaates: eval'id, treening-
jooksud, otsused. LLM-kohtunikud peavad läbima kontrolli kliendi
ekspertide märgiste vastu, enne kui nende skoor loeb. Häälestatakse
korraga agent harness'i ja kaale: jätkuv eeltreening, SFT, RL.
Üleandmise pakett: mudel ja kaalud, harness'i konfiguratsioon,
eval komplekt ja tulemused, treeningretsept. Nimetatud kliendid:
Alice, Deel, Gong, NVIDIA. Hinnad ja baasmudelid teates puuduvad,
sissepääs ainult müügi kaudu, iseteenindust ei ole.

**Teooria:** See on mudelilabori neljas elu samas firmas: Wordtune
kirjutamisabi, Jurassic API, Jamba avatud kaalud, nüüd teiste
mudelite häälestamise teenus. Üleandmise pakett on täpselt see,
mida pakk 50 Anthropicu kaalude säilitamislubaduses ei olnud:
kaalud pluss retsept pluss eval. Aga see on lepinguline, mitte
avalik — klient saab arhiivi, maailm ei saa. Register vajab
välja: kas üleandmise pakett on avalik, kliendi oma või puudub.

**Tõenäoline:** Baasmudelid platvormil ei ole ainult Jamba.
Teade ütleb, et kliendid toovad oma mudelid või baas-checkpointid.
Kui AI21 häälestab klientide Qwene ja Llamasid, on Jamba jäänud
sisemiseks katseplatsiks, mitte tooteks. Seda kinnitab või lükkab
ümber esimene avalik kliendilugu baasmudeli nimega.

## 5. Arvud loendusmeetodiga

- **3** praegust mudelit AI21 dokumentatsioonis (Large 1.7,
  Jamba2 Mini, Jamba2 3B), lugemine 2026-12-17, leht uuendatud
  2026-01-08.
- **5** pensionil API versiooni samas tabelis (1.5 paar, 1.6 paar,
  Mini 1.7).
- **2** elavat aliast (`jamba-large`, `jamba-mini`), mõlemad
  külmunud 2025-07 ja 2026-01 snapshoti peale.
- **11 kuud** uue snapshotita (2026-01 kuni 2026-12).
- **110/180** töötajat koondatud 2026-05-18, see on 61 protsenti;
  alles umbes 70.
- **28 184** allalaadimist ühel Heretic GGUF tuletisel
  2026-12-10, HF registri number, mitte kasutajate arv.
- **0** eesti keele nimetust 9 ametliku keele seas.

## 6. Kuumad leiud

1. **Fakt:** Jamba pension ei ole sulgemine, vaid külmumine:
   alias elab dokumentatsioonis, snapshot ei liigu 11 kuud,
   dokumentatsiooni leht ise on 2026-01-08 seisus. Miks oluline:
   registris peab olema eraldi seis "külmunud alias", muidu loeb
   iga kataloog surnud mudelit elavaks.
2. **Fakt:** Litsentsijoon on põlvkonna, mitte suuruse järgi:
   398B Large tingimuslik 50M USD käibepiiriga, 52B ja 3B
   Apache 2.0. Miks oluline: väike mudel on igavesti vaba,
   suur mudel sõltub firma elust ja litsentsi tagasivõetavusest.
3. **Tõenäoline:** Hostitud API suleti 2026-08-09, aga hinnakiri
   ja dokumentatsioon näitavad detsembris ikka elavat API-t.
   Miks oluline: surnud hinnakiri on kataloogide saastumine,
   sama haigus nagu pakis 101 ruuteri valikul.
4. **Fakt:** Kogukond võttis hoolduse üle: GGUF, AWQ ja Heretic
   tuletis 28 184 allalaadimisega, samal ajal kui vLLM eemaldas
   Mamba1 toe. Miks oluline: kaalude eluiga otsustab kogukonna
   kvantiseerija ja mootori hooldaja, mitte autorfirma.
5. **Teooria:** Post-training üleandmise pakett (kaalud, harness,
   eval, retsept) on pensioni aus vorm lepinguliselt: klient saab
   arhiivi, avalikkus ei saa midagi. Miks oluline: sama nõue
   avalikule mudelile oleks räsimanifest pakist 50.

## 7. Uudiste kontroll

Viimase aja uudistest: Hydra 1 Flash, Gemini Titanium ja
raven-1 on juba järjekorras teemadena 334–335, 356, 364–365, 386.
Uus leid sellest runist: AI21 post-training platvorm 2026-12-16,
läheb järjekorda. Uut keelemudeli lipulaeva täna ei ilmunud.

## Allikad

- AI21 dokumentatsioon, Jamba mudelid ja pensionitabel:
  https://docs.ai21.com/docs/jamba-foundation-models
- Globes, koondamine ja mudelimüügi lõpp 2026-05-18:
  https://en.globes.co.il/en/article-shashuas-ai21-labs-laying-off-60-of-employees-1001543241
- Calcalist, sama teade:
  https://www.calcalistech.com/ctechnews/article/rjwumhukfx
- Globes, restruktureerimise järelugu ja Shashua lahkumine:
  https://en.globes.co.il/en/article-ai21-labs-on-track-at-last-1001562980
- AI21 ülevaade, API sulgemise väide 2026-08-09:
  https://ai-industry-reviews.com/reviews/ai21/
- Hinnavõrdlus, hinnakiri loetud 2026-12-11:
  https://aicost.tools/llm-cost/ai21/
- Jamba mudelite register, seis 2026-11-17:
  https://nhimg.org/ai21-jamba-llm-models-guide
- Jamba Open Model License kokkuvõte, 50M USD piir:
  https://wiki.licenseware.io/wiki/ai21-labs-jamba-open-model-license/
- Bedrock pensionikalender, EOL 2026-11-26:
  https://benchlm.ai/deprecations/bedrock
- Jamba2 Mini käivitamise seis, Bedrock/Vertex kinnitamata 2026-12-10:
  https://www.runtm.com/open-source-models/jamba2-mini/how-to-run/
- Heretic tuletise register, 28 184 allalaadimist:
  https://theworldofai.org/ai-ecosystem/technology-and-core-infrastructure/638151aa/
- Post-training platvormi avamine 2026-12-16:
  https://aiincontext.com/articles/ai21-puts-customer-engineers-inside-model-training
- Sama teade teise vahendajana:
  https://ainewscove.com/news/19011/
