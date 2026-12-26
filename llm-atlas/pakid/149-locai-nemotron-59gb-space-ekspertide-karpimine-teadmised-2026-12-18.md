# Pakk 149 — Locai-Nemotron-3.5-59GB: ekspertide kärpimine, teadmised ohverdatakse otsingule

Kuupäev: 2026-12-18 11:42 EET run. Teema: järjekorra ülemine punkt 13,
viimase aja uudised. Uus huvitava omadusega mudel 18.12: Locai Labs
(London) avaldas Locai-Nemotron-3.5-59GB, NVIDIA Nemotron 3.5 Super
VL 120B-A12B kärbitud tuletise. Omadus, mis kaarti väärib: kokkusurumine
ei ole ühtlane. Firma ütleb otse, millise võime ta ära võttis —
suletud raamatu faktiteadmise — ja müüb seda omadusena: teadmised
tulevad otsingust või kliendi dokumentidest, mudel hoiab mõtlemise ja
tööriistakasutuse. See on vastupidine tavalisele kvantiseerimise
jutule, kus kadu peidetakse keskmise sisse.

Allikad loetud 2026-12-18: mudelikaart Hugging Face'il (algallikas),
Locai pressiteade EIN Presswire'is 18.12, Locai Agent leht, NVIDIA
NGC baasmudeli kirje keelte kohta. Skoorid on tootja mõõtmised,
sõltumatut kordust ei ole.

## 1. Mudeli kaart

| Väli | Locai-Nemotron-3.5-59GB | Baas: Nemotron 3.5 Super VL |
|---|---|---|
| Firma / riik | Locai Labs, Ühendkuningriik (London) | NVIDIA, USA |
| Release | 18.12.2026 pressiteade, kaalud HF-il | 15.10.2026 (NGC kirje) |
| Tüüp | nägemis-keelemudel, tekst+pilt sisse, tekst välja | sama |
| Arhitektuur | MoE, ekspertidest 25% eemaldatud | MoE (hübriid Mamba-2/MoE ülevaadete järgi) |
| Parameetrid | 93B kokku, 12B aktiivne tokeni kohta | 120B kokku, 12B aktiivne |
| Faili suurus | 58,7 GB NVFP4 | 75,0 GB NVFP4 |
| Kontekst | 1M tokenit | 1M tokenit |
| Juurdepääs / litsents | kaalud HF-il, OpenMDW-1.1, sama mis baasil | OpenMDW-1.1 |
| Äpid / kasutus | Locai 1 AI-arvuti (RTX PRO 6000 96 GB), Locai OS, Locai Agent | NIM, HF, pilve-API-d |
| Huvitav omadus | SPACE kärpimine: teadmiste eksperdid välja, agentne osa alles | — |
| Päritolu | tuletis, mitte ametlik NVIDIA mudel (kaart ütleb otse) | — |
| Staatus | elus, värske | elus |
| Silt | Fakt (kaardi ja teate andmed), skoorid tootja mõõtmised | Fakt |

**Fakt:** parameetrite langus 120B pealt 93B peale on arvutusena
22,5%, fail 75,0 pealt 58,7 GB peale 21,7%, tootja ümardab mõlemad
22% peale. Aktiivne osa ei muutu: 12B tokeni kohta enne ja pärast.
See on oluline lugemine — tokeni arvutus ei vähene, väheneb ainult
mälu jalajälg. Kiirus tokeni kohta ei tule kärpimisest, tuleb sellest,
et vabanenud mälusse mahub rohkem vahemälu ja rohkem samaaegseid
agente.

**Fakt:** 96 GB kaardil jääb kaalude kõrvale arvutusena 37,3 GB
(38,9% kaardist) baasi 21,0 GB vastu. Vabanenud 16,3 GB on kogu
toote mõte: pikk kontekst ja alati sees agendid ühe GPU peal kliendi
enda majas, tokenihinda ei ole.

## 2. Kuidas SPACE töötab, tootja sõnul

**Fakt (tootja väide, meetod avaldamata):** SPACE on Locai enda
algoritm, koodi ega paberit ei ole. Kirjeldus kaardil ja teates:
MoE mudelis läheb iga token väikese ekspertide alamhulga kaudu;
SPACE leiab eksperdid, mis hoiavad peamiselt suletud raamatu
teadmisi (eeltreeningus pähe õpitud entsüklopeedilised faktid), ja
kärbib need, jättes agenditöö ja mõtlemise eksperdid alles.
Kärbitud on 25% ekspertidest.

**Tõenäoline:** ekspertide valik käib aktiveerumise mõõtmise pealt
kahel komplektil — "preserve" ülesanded (agent, kood, juhised) ja
"degrade" ülesanded (faktid ilma tööriistata). Kaart hindab mudelit
täpselt nende kahe komplektiga, mis on ühtlasi tõenäoline valiku
alus. Kui valik ja hindamine kasutavad samu ülesandeid, on 99%
säilimine osaliselt sama mõõdupuu kordus, mitte sõltumatu tõend.
Kaart seda ei kinnita ega lükka ümber.

**Fakt:** litsentsi ahel on puhas näide registri mõttes. Baas on
OpenMDW-1.1, tuletis on OpenMDW-1.1, kaart nimetab päritolu ja ütleb,
et share-alike kohustust ei ole ja väljundi kasutust ei piirata.
Võrdlus pakiga 73 (litsentsi pesemine): siin silt, tekst ja sugupuu
ühtivad.

## 3. Numbrid: säilitatud komplekt ja ohverdatud komplekt

Tootja mõõtmised, samad seadistused mõlemal mudelil (NeMo Gym
v0.7.0, vLLM 0.30, NVFP4 kaalud, temperatuur 1,0, mõtlemine sees).
avg@k on k proovi keskmine.

Säilitatud komplekt (preserve):

| Test | Locai | Baas | Vahe punktides |
|---|---|---|---|
| IFBench | 69,6 | 71,7 | -2,1 |
| APEX Shortlist | 88,2 | 88,4 | -0,2 |
| AA-LCR v1.1 (pikk kontekst) | 67,4 | 69,1 | -1,7 |
| LiveCodeBench v6 | 87,1 | 86,9 | +0,2 |
| SWE-bench Verified | 68,9 | 70,1 | -1,2 |
| Avatud QA otsinguga | 75,4 | 76,7 | -1,3 |
| HLE-Diamond otsinguga | 33,2 | 33,5 | -0,3 |
| AA-Omniscience otsinguga | 61,2 | 60,9 | +0,3 |

**Fakt:** tootja "99% säilib" on nende kaheksa rea skoori suhete
keskmine ja mediaan, mõlemad 99%. Ükski rida ei kuku üle 2,1 punkti.
Aga kaks rida kaheksast on otsinguga teadmiste testid — need mõõdavad
otsingut, mitte mudeli mälu. Puhas agentne ja koodiosa on viis rida
kaheksast.

**Fakt:** väljund pikeneb. Kaart annab sõnarohkuse muutuse mediaani
proovi kohta: keskmine +8%, mediaan +10%, vahemik -1% kuni +12%.
Arvutusena: 99% skoor 108% tokenitega tähendab umbes 1,09x tokeneid
sama skoori kohta. Kohalikul masinal ei maksa token raha, aga maksab
aega ja vahemälu; agentide paralleelsuse juures on see päris hind.
Kaart hoiatab ka kordussilmuste eest: väike osa proove jookseb
kordusesse kuni konteksti täitumiseni, soovitus max_tokens ja
ajapiirang.

Ohverdatud komplekt (degrade, ilma tööriistata):

| Test | Locai | Baas | Säilinud osa arvutusena |
|---|---|---|---|
| SimpleQA-Verified | 4,1 | 21,6 | 19% |
| Avatud QA | 40,6 | 64,5 | 63% |
| AA-Omniscience | 16,3 | 22,4 | 73% |
| HLE-Diamond | 10,7 | 11,4 | 94% |
| MMLU-Pro | 82,6 | 86,3 | 96% |

**Fakt:** kadu ei ole ühtlane isegi teadmiste sees. Puhtalt faktide
meenutamine (SimpleQA) kukub 17,5 punkti ja säilib arvutusena 19%.
MMLU-Pro, kus valikvastus annab vihje ja osa on arutlus, kaotab 3,7
punkti ja säilib 96%. See muster toetab tootja väidet, et kärbiti
meenutamist, mitte arutlust — aga see on tootja enda valitud
komplektidel.

**Teooria:** suletud raamatu teadmine on MoE mudelis tõesti
ekspertidesse koondunud nii, et veerand ekspertidest saab eemaldada
agentse osa peaaegu puutumata. Kui see üldistub, on iga MoE mudeli
sees kaks mudelit: mõtleja ja entsüklopeedia, ja entsüklopeedia
maksab mälu, mida otsing asendab odavamalt. Vastuväide, mida kaart
ei testi: väikese keele teadmine ja grammatika võivad elada samades
harva aktiveeruvates ekspertides kui faktid. Inglise komplekt seda
ei näe.

## 4. Paralleelsus: 50 või 60 agenti, ja kelle teene see on

**Fakt:** pressiteade 18.12 ütleb kuni 50 samaaegset koodiagenti
ühel RTX PRO 6000 peal Locai OS all. Mudelikaart ütleb 60. Sama firma,
sama päev, vahe arvutusena 20%. Kaart on täpsem allikas meetodi
osas: AgentX jäljed, keskmine prompt 70–80k tokenit, 5 min
soojendus, 15 min mõõtmine, kokkuvarisemine on läbilaske langus üle
30% või p90 esimese tokeni aeg üle 60 s.

**Fakt:** tavalise vLLM ja NVIDIA retseptiga variseb baas 20 agendi
juures, kärbitud mudel 30 juures — kärpimise enda teene on
arvutusena 1,5x. Locai OS viib sama mudeli 60 peale, veel 2x, ja
kaart ütleb ausalt kuidas: KV-vahemälu lükatakse CPU mällu, mis
annab paralleelsust läbilaske ja üldkiiruse hinnaga. Kokku 3x baasi
vastu, aga ainult kolmandik sellest on mudeli kärpimine, ülejäänu on
serveerimise tarkvara, mis töötab ainult Locai enda masinas.

**Tõenäoline:** pealkirja number (50 või 60) sõltub sellest, millist
kokkuvarisemise läve ja millist viivitust klient talub. Kaardi
graafikud (dekodeerimiskiirus ja esimese tokeni aeg agentide arvu
vastu) on pildid, arve tekstis ei ole, seega sõltumatult kontrollida
ei saa ilma kaaludeta jooksu tegemata. Register vajab paralleelsuse
väite juurde läve definitsiooni, nagu kaardil on, aga pealkiri
jätab selle maha.

## 5. Eesti nurk

**Fakt:** baasmudeli toetatud keeled NGC kirjes on inglise, prantsuse,
saksa, itaalia, jaapani, hispaania ja hiina; Azure kataloog lisab
hindi, korea ja portugali. Eesti keelt kummaski nimekirjas ei ole.
Locai kaart keeli ei nimeta üldse. Eesti number puudub mõlemal,
baasil ja tuletisel.

**Teooria:** kärpimise risk eesti keelele on suurem kui inglise
keelele kahel põhjusel. Esiteks: kui eesti keele oskus elab harva
aktiveeruvates ekspertides, võib "teadmiste ekspertide" valik need
kaasa võtta, sest inglise preserve-komplekt nende puudumist ei
märka. Teiseks: eesti faktiteadmine ilma otsinguta on juba baasil
nõrk; SimpleQA mustri järgi võib see kukkuda peaaegu nulli, mis
otsinguga on parandatav, aga ilma otsinguta näeb kasutaja mudelit,
kes eesti asju ei tea ja võib neid välja mõelda. Mõlemad on
kontrollitavad ühe jooksuga: EstLLM 8 testi ja eesti faktiküsimused
baas versus kärbitud, otsinguga ja ilma.

**Fakt:** toode ise on Eesti mõttes huvitav suveräänsuse kuju:
Briti firma, Ameerika baasmudel ja kiip, masin kliendi majas,
kaalud avatud OpenMDW-1.1 all. Suveräänsus siin ei ole mudeli
päritolu, vaid see, et andmed ei lahku majast ja tokenihinda ei ole.
Võrdlus pakkidega 18 ja 55: Euroopa suveräänsus jaguneb mudeli,
masina ja teenuse kihtideks ning Locai müüb masina kihti.

## 6. Mis registrisse jääb ja mis järjekorda läheb

Uued väljad mudeli kaardile sellest pakist:

- ohverdatud võime: milline võime kokkusurumisel teadlikult ära
  anti ja millise testiga kadu mõõdeti (siin: suletud raamatu
  faktid, SimpleQA 21,6 pealt 4,1 peale);
- säilimise nimetaja: 99% millise komplekti peal ja kas valiku
  komplekt kattub hindamise komplektiga;
- sõnarohkuse muutus kokkusurumisel (+8% keskmine siin), sest
  tokenid õige vastuse kohta liiguvad ka siis, kui skoor ei liigu;
- paralleelsuse läve definitsioon ja see, milline osa võidust on
  mudel, milline serveerimise tarkvara.

Järjekorda lisatud teemad 522–525.

## Allikad

- Mudelikaart (algallikas): https://huggingface.co/locailabs/Locai-Nemotron-3.5-59GB
- Pressiteade 18.12.2026: https://www.einpresswire.com/article/963472371/locai-labs-compresses-nvidia-nemotron-3-5-super-vl-to-run-up-to-50-concurrent-coding-agents-on-a-single-gpu
- Locai Agent leht: https://locailabs.com/locai-agent
- Baasmudeli NGC kirje (keeled, kuupäev): https://catalog.ngc.nvidia.com/orgs/nim/nvidia/models/nemotron-3.5-super-vl-120b-a12b/-
- Baasmudeli Azure kataloog (kümme keelt): https://ai.azure.com/catalog/models/nvidia--nvidia-nemotron-3.5-super-vl-120b-a12b-bf16
