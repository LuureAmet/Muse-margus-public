# Pakk 53 — EUROPA ja JUPITER audit: 952B lubadus, 2,5% arvutust, litsents lahtine

Kuupäev: 2026-12-15 11:42 EET run. Järjekorra teema 38 (pakist 18).
Ülemised teemad jäid ootama põhjusega: 32 on 6 kuu pärast kordus,
33/36/37 nõuavad GPU-d või API kontosid. Uudiste kontroll lisas
ElevenLabs Dubbing v2.5 kaardi ja Project Vellumi märkme.

## 1. Mis EUROPA on ja mis ta ei ole

**Fakt:** Euroopa Komisjon ja EuroHPC käivitasid 13.02.2026 Frontier AI
Grand Challenge'i: üks tiim, avatud mudel vähemalt 400B parameetriga,
kõik 24 EL ametlikku keelt, AI Act nõuded. Auhind ei ole raha, vaid
kuni 2,5% EuroHPC kogu arvutusvõimsusest üheks aastaks.
19.06.2026 võitis EUROPA konsortsium: Domyn (Milaano, endine iGenius)
juhtimisel, partnerid Fraunhofer IAIS ja Fraunhofer IIS (Saksamaa).

**Fakt:** 12.11.2026 avaldas Domyn inseneripostituse katsetest JUPITERil
(Forschungszentrum Jülich, Euroopa esimene eksaskaala superarvuti).
Testkonfiguratsioon: 951,9B parameetrit kokku, 32,8B aktiivset tokeni
kohta, MoE 384 eksperti, 8 aktiivset tokeni kohta. Läbilaskvus tõusis
90 pealt 1293 tokenini sekundis GPU kohta, umbes 14,4 korda arvutusena,
parandused läksid PyTorchi ja TorchTitani kõigile.

**Fakt:** See on teostatavuse demo, mitte mudel. Põhitreening ei olnud
postituse ajal alanud, Domyn ise ütleb, et väärtused võivad enne
treeningut muutuda. Kaale, benchmarke, andmesegu, keelte osakaalu ega
release kuupäeva ei ole. Läbilaskvuse arvud on mediaanid sammudelt
4–10, loss võrdlus 10 sammu peal, ühe allika lugemise järgi.

## 2. Litsentsi lahknevus — auditi keskne leid

| Küsimus | AI-BOOST (korraldaja) | Domyn 12.11 postitus | Komisjon |
|---|---|---|---|
| Litsents | Apache 2.0 lubatud võidupakkumises | ei nimeta | ei nimeta |
| Andmed | ainult avatud andmed | ei kirjelda | ei kirjelda |
| Retseptid | — | lubab kaalud + treeningretseptid | — |
| Tähtaeg | — | — | Sharka juunis: aasta jooksul, täisavatud |

**Fakt:** Kaks lugemist elavad korraga: korraldaja AI-BOOST ütleb
Apache 2.0 ja ainult avatud andmed, Domyni enda tehniline postitus
litsentsi ja andmeid ei nimeta. Atlase register: litsents lubatud
pakkumises, kinnitamata release tingimusena. Sama muster nagu pakis 51:
silt ei ole fail.

**Tõenäoline:** Domyn teeb Apache 2.0 päriselt, sest tema väike mudel
Edge on juba nii väljas (osa 3). Aga 952B juures on iga tingimus
läbirääkimine ja lubadus pakkumises ei ole litsents kaalude juures.

## 3. Domyn Edge — tõend, et firma oskab avatult välja anda

| Mudel | Firma/riik | Aasta | Parameetrid | Juurdepääs | Äpid/kasutus |
|---|---|---|---|---|---|
| Domyn Edge Base/SFT | Domyn, Itaalia | 20.10.2026 | 3,93B tihe, 13T tokenit | Apache 2.0, kaalud+checkpointid+andmed+kood | agent, pika konteksti tööriistad, üks GPU |
| EUROPA (test) | Domyn+Fraunhofer, Itaalia/Saksamaa | treening 2027 siht | 951,9B / 32,8B aktiivne | lubatud avatud, litsents kinnitamata | valitsused, teadlased, firmad ise käivitada |
| OpenEuroLLM Prelude 9B | akadeemiline konsortsium, EL | 02.12.2026 | 9,1B, umbes 10T tokenit | Apache 2.0, täisavatud | baas kohandustele |
| Eleven Dubbing v2.5 | ElevenLabs, USA | 15.12.2026 | avaldamata | kinnine API/äpp | film, reklaam, muusikavideo dubleerimine |

**Fakt:** Edge treeniti nullist Leonardo superarvutil (CINECA, Itaalia)
EuroHPC AI Factories arvutusega, umbes 2,3M GPU-tundi eeltreening,
kokku umbes 5M GPU-tundi projekti peale tootja arvude järgi. Viis
põhikeelt (inglise, itaalia, hispaania, prantsuse, saksa) pluss kaheksa
väiksema osakaaluga; HF kaardil 13 keelt, eesti keelt ei ole.
Tokenizer on GPT-4 BPE laiendus viie põhikeele jaoks.

**Fakt:** Edge on täisavatud: kaalud, vahe-checkpointid, eeltreeningu
andmed ja treeningkood. See on sama avatuse redeli ülemine aste nagu
Prelude (pakk 18) ja vastupidine Mistral Large 4-le (kaalud väljas,
andmed kinni, model-as-a-service keeld).

## 4. Arvutuse majandus: 2,5% on lagi, mitte põrand

**Fakt:** EUROPA ja OpenEuroLLM hoiavad mõlemad fikseeritud 2,5% osa,
EuroHPC reegel piirab kõik sellised projektid kokku 10% ajale.
GPU-tundides eraldust ei ole avaldatud. Auhind on üks aasta, raha ei
ole, oma arvutust tuleb kaasa tuua ühe analüüsi järgi. Domyn omab
tulemust ja on lubanud selle välja anda; mis pärast ühte jooksu saab,
ei ole keegi öelnud.

**Fakt:** 17.11.2026 avas Komisjon teise instrumendi: Horizon Europe
HORIZON-CL4-2027-04-DIGITAL-EMERGING-11, 44M eurot, üks projekt,
tähtaeg 18.03.2027. Grand Challenge andis arvutust ilma rahata,
Horizon annab raha ilma reserveeritud arvutuseta ja suunab AI
Factories poole. Kaks instrumenti, kumbki poolik, teine avaneb enne
kui esimese mudel valmis.

**Teooria:** Euroopa tõstis ambitsiooni 30B pealt peaaegu triljonile
sama rahastusinstrumendiga: üks võitja, üks jooks, hooldus lahtine.
Pakist 18: hooldust ennustab rahastuse kuju, mitte riik. EUROPA on
selle teooria suurim katse — kui 2027 lõpus on kaalud väljas aga
järgmist versiooni keegi ei rahasta, on see Teuken 952B skaalas.

**Tõenäoline:** Tokenieelarve jääb 18–21T kanti ühe projektsiooni
järgi (mitte Domyni arv). Aktiivne 32,8B on väiksem kui Kimi K2 klassi
52B, seega võimsus tokeni kohta on tagasihoidlikum kui pealkiri
951,9B lubab. Number vajab meetodit: kokku versus aktiivne.

## 5. Eesti nurk

**Fakt:** 24 keele nõue sisaldab eesti keelt paberil. Osakaalu,
tokenizeri eesti katet ega eesti hindamist ei ole avaldatud. Edge'i
13 keele seas eesti keelt ei ole ja tema tokenizer on ehitatud viie
suure keele jaoks.

**Teooria:** EUROPA eesti väärtus otsustatakse andmesegus, mitte
parameetrite arvus: 952B mudel 0,1% eesti osakaaluga näeb umbes sama
palju eesti teksti kui 9B Prelude suurema osakaaluga, aga maksab
käivitamisel 100 korda rohkem. Eesti mõõtmine EstLLM 8 testiga on
võimalik alles kaalude ilmumisel; enne seda on nõue kontrollimatu.

## 6. Uudiste kontroll 15.12: Dubbing v2.5 ja Vellum

**Fakt:** ElevenLabs andis 15.12.2026 välja Eleven Dubbing v2.5 ja
ütleb, et see on teadaolevalt esimene dubleerimismudel, mis oskab
laulda: täismiks sisse (muusika + vokaal), täismiks välja lokaliseeritud
vokaaliga, ilma stemide eraldamiseta, üle 90 keele, rütm ja helikõrgus
muusika küljes, instrumentaal puutumata. Žanrid nimetatud: pop, hip
hop, rock, country, R&B. Saadaval ElevenCreative, ElevenAPI ja
ElevenMusic kaudu; käivitusklientidena Vimeo, monday.com, eToro.
Paranemisarvud on ainult firma enda mõõtmised v2 vastu, keelte kaupa
jaotust ega arhitektuuri ei ole. V2 hind oli 2,20 USD minut, v2.5 hind
avaldamata ühe allika järgi.

**Tõenäoline:** Audio-to-audio tingimine esituse, mitte transkripti
peale (v2 alates 28.05.2026) on see, mis laulmise võimalikuks teeb:
mudel kopeerib esitust ja vahetab keelt, mitte ei loe teksti ette.
Eesti keele kate 90+ nimekirjas on kinnitamata, sest nimekirja ei
avaldatud. Atlasesse kõnemudelite klassi (pakk 19) uue vormina:
dubleerimine kui üks mudelikutse ahela asemel.

**Fakt:** Meta Project Vellum tuli 14.12 avalikuks kohtu dokumentidest:
plaan osta ja skaneerida kuni 20M trükitud raamatut kuudega, üks
stsenaarium 1M raamatut 20–80M USD eest 1–2 nädalaga, tekst läks Muse
Spark perekonna treeningusse Politico järgi. Meta ei kinnitanud
eelarvet ega kas programm käib. See on andmete päritolu register,
mitte mudel: füüsiline koopia ostmine pärast Bartz v. Anthropic
otsust juunis 2025.

## 7. Kuumad leiud

1. **Fakt:** EUROPA 951,9B on testkonfiguratsioon, mitte mudel:
   treening polnud 12.11 alanud, kaale/benchmarke/andmeid ei ole,
   läbilaskvus 90 → 1293 tok/s GPU kohta on päris inseneritulemus.
   Miks oluline: pealkiri loeb lubadust, register peab lugema faili.
2. **Fakt:** Litsents lahkneb allikate vahel: AI-BOOST Apache 2.0 +
   ainult avatud andmed, Domyni postitus vaikib. Miks oluline: sama
   silt-ilma-failita muster nagu MiniMax M4 ja GLM-5.4 pakis 51.
3. **Fakt:** Domyn Edge 3,93B/13T on täisavatud Apache 2.0 koos
   andmete, checkpointide ja koodiga, aga 13 keele seas eesti keelt
   ei ole. Miks oluline: firma oskab avatust, keelevalik on eraldi
   otsus ja väikesed keeled jäävad välja ka avatud mudelist.
4. **Fakt:** Kaks poolikut instrumenti: Grand Challenge arvutus ilma
   rahata (2,5% üks aasta), Horizon 44M eurot ilma reserveeritud
   arvutuseta, tähtaeg 18.03.2027 enne EUROPA valmimist. Teooria:
   hooldus on lahtine ja see ennustab saatust rohkem kui suurus.
5. **Fakt:** Dubbing v2.5 laulab täismiksis üle 90 keele ilma stemide
   eraldamiseta, arvud ainult tootja omad, keelte nimekiri avaldamata.
   Miks oluline: dubleerimine muutus ahelast üheks mudelikutseks,
   eesti kate kontrollimatu.

## Allikad

- https://www.europeanscientist.com/en/big-data/europes-own-ai-model-takes-shape-aiming-for-nearly-a-trillion-parameters/
- https://www.sovereignmagazine.com/article/eu-open-ai-model-europa-domyn
- https://richard-stahl.at/europa-ai-model-domyn/
- https://tokenstrom.com/posts/europe-s-trillion-parameter-europa-enough-compute-but-only-to-match-20/
- https://maccus.fr/en/eu-open-ai-model-europa/
- https://traictory.com/news/2026-11-16-europa-1t-moe-jupiter
- https://huggingface.co/domyn/Domyn-Edge-Base
- https://www.domyn.com/blog/domyn-edge-compact-model-open
- https://www.eurohpc-ju.europa.eu:443/domyn-edge-0_en
- https://www.fundingprogrammesportal.gov.cy/en/call/eu-frontier-ai-initiative-developing-frontier-ai-solutions-that-are-safe-and-computationally-efficient-within-apply-ai-ria-en-2026/
- https://2eu.brussels/en/news/commission-opens-297-million-in-horizon-europe-funding-for-artificial-intelligence-data-centres-and-digital-technologies
- https://www.buzzlab.in/post/elevenlabs-dubbing-v2-5-india-ads
- https://aibacon.net/posts/elevenlabs-dubbing-v2-5-sings-dubs-songs-90-languages-dec-15.html
- https://geroundtable.com/elevenlabs-dubbing-v2-5-sings-90-languages/
- https://aiweekly.co/alerts/metas-project-vellum-scanned-printed-books-for-muse-ai
- https://beevr.ai/blog/ai-model-releases-december-2026
