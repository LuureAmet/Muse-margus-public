# Pakk 47 — Adapterite privaatne majandus: multi-LoRA teenused, hind adapteri ja rentniku kohta

Valmis 2026-12-15 07:12 EET. Järjekorra teema 28 (pakist 15).
Uudiste kontroll sama runi sees: 15.12.2026 uut kinnitatud keelemudelit
tracker'i meetodiga ei leitud; detsembri loendus 1.–15.12 on 25
release'i 15 tootjalt. Lyria RealTime sulgemine 15.12 ja Skydive on
juba järjekorras (teemad 126 ja 145). Uus järjekorda: Gemini
Transcribe 1 / Live 1 kaart.

## 1. Küsimus ja meetod

**Fakt:** LoRA adapter on väike kaalude komplekt ühe külmutatud
baasmudeli peal. Kui ühel baasil on palju adaptereid — iga kliendi,
keele või ülesande oma — tekib majandusküsimus: kas iga adapter
vajab oma GPU-d või jagavad nad ühte?

Meetod: iga teenuse hind võetud tootja dokumentatsioonist või
hinnalehelt, lugemiskuupäev 2026-12-15. Kus tootja hinda enam ei
avada (Predibase), on see öeldud ja kasutatud viimast avaldatud
hinnakirja koos kuupäevaga. Arvutused on märgitud arvutuseks,
eeldused juures. Loendus: neli teenusevormi, kuus pakkujat
(Fireworks, Together, Predibase/Rubrik, AWS SageMaker, Vertex AI,
Azure AI Foundry) pluss ise majutamine vLLM/SGLang peal.

## 2. Tehnika, mis majanduse võimalikuks teeb

**Fakt:** Kaks 2023. aasta süsteemipaberit lahendasid jagamise.
Punica SGMV kernel arvutab eri adapterite parandused ühes batchis
ühe käivitusega; S-LoRA hoiab adapterid CPU mälus ja leheküljestab
aktiivsed GPU-sse koos KV-vahemäluga ühes mälupoolis. SGMV on täna
vLLM-i, SGLangi ja LoRAX-i all.

**Fakt:** S-LoRA mõõtmine Llama-7B peal ühel A100 80GB GPU-l:
läbilaskvus 8,05 päringut sekundis 5 adapteriga, 7,61 päringut
2000 adapteriga (rank 8), langus umbes 5 protsenti. Segatud
rankidega 8–64 langus umbes 10 protsenti. Adapterite arv peaaegu
ei maksa; maksab nende liiklus.

**Fakt:** Mälu arvutus Qwen3-8B konfiguratsioonist: kümme
adapterit umbes 0,87 GB, kümme kokku segatud koopiat 164 GB
kaale enne KV-vahemälu. Adapteri mälu tuleb KV-vahemälu arvelt:
rohkem adaptereid GPU-s tähendab lühemat konteksti või väiksemat
batchi.

Allikad: https://feedsmonitor.com/article/how-do-you-serve-many-lora-adapters-on-one-gpu-a9d11ef0c8
ja https://pofe.ai/learn/inference/multi-lora-serving/

## 3. Neli hinnavormi

| Vorm | Pakkuja | Ühik | Hind | Adapterite piir | Baasi valik |
|---|---|---|---|---|---|
| Serverless tokenihind | Fireworks Specialized Model Inference | 1M tokenit, baasi hind | GLM 5.3 Flash 0,15 / 0,50 USD sisse/välja | 3 adapterit baasi kohta konto kohta, rank kuni 64 | 3 baasi: GLM 5.3 Flash, Kimi K3, Muse Glimmer 30B |
| Pühendatud GPU rent | Together multi-LoRA | replica-minut, GPU kaupa | H100 5,49 USD/tund; multi-LoRA profiilid 4x H100 | profiili piir, näide 12 adapterit 8x B200 profiilil | ainult Togetheris treenitud adapterid, baasid Qwen3.5-9B ja Qwen3.8-27B |
| Pühendatud GPU rent | Fireworks dedicated | GPU-sekund | H100 8,00 USD/tund | sadu adaptereid ühe baasi peal tootja väitel | üles laetud adapterid lubatud |
| Pilve inference component | AWS SageMaker | instance-tund | näide ml.g5.2xlarge 1,52 USD/tund us-east-1 | sadu adaptereid tootja väitel | oma adapter S3-st |
| Ise majutamine | vLLM / SGLang / LoRAX (arhiveeritud) | oma GPU arve | näide L40S 0,793 USD/tund ühe pakkuja hinnalehel | vLLM --max-loras, SGLang vaikimisi 8 batchis, LoRAX vaikimisi 102 aktiivset | vaba |

Allikad: https://docs.fireworks.ai/serverless/specialized-model-inference/overview
https://fireworks.ai/blog/multi-lora-serving
https://docs.together.ai/docs/post-training/multi-lora-deployment
https://docs.aws.amazon.com/sagemaker/latest/dg/realtime-endpoints-adapt.html
https://aws.amazon.com/blogs/machine-learning/easily-deploy-and-manage-hundreds-of-lora-adapters-with-sagemaker-efficient-multi-adapter-inference/

## 4. Fireworks serverless: adapteri hind on null, piir on baas

**Fakt:** Fireworks Specialized Model Inference on üldiselt
saadaval kolmel baasil. Adapteri laadimine, laadituna hoidmine ja
jõudeaeg maksavad null; makstakse tokenite eest baasi serverless
hinnaga. GLM 5.3 Flash 0,15 USD sisse ja 0,50 USD välja miljoni
tokeni kohta, Kimi K3 3,00 / 15,00, Muse Glimmer 30B 0,35 / 1,50.
Priority tase 1,25–1,5 korda kallim. Piirangud: kuni 3 adapterit
baasi kohta konto kohta korraga, rank kuni 64, adapteri liiklusel
oma rate limit baasi kvoodi sees, laadimine alla viie minuti.

**Arvutus:** Rentnik, kes kasutab kuus 1M sisend- ja 0,2M
väljundtokenit GLM 5.3 Flash adapteril, maksab 0,15 + 0,10 =
0,25 USD kuus. Sada sellist rentnikku maksavad kokku 25 USD kuus.
Sama töö pühendatud H100 peal Fireworksis maksab 8,00 x 730 =
5840 USD kuus ka siis, kui liiklust ei ole. Vahe ei ole adapteris,
vahe on jõudeajas.

**Fakt:** Üks klient teatas, et katsed, mis varem maksid üle
100 USD, maksavad nüüd umbes 15 USD (Praetorian, Fireworksi
teade). See on tootja valitud näide, mitte sõltumatu mõõtmine.

## 5. Together: multi-LoRA on võrdlusriist, mitte tootmisvorm

**Fakt:** Togetheri dokumentatsioon ütleb otse: multi-LoRA
deployment on kandidaatide võrdlemiseks enne võitja tootmisse
viimist. Adapteri kinnitamine ei lisa deploymenti hinnale midagi,
kinnitamine võtab alla minuti, uue deploymenti provisioneerimine
20 minutit või rohkem. Aga deployment arveldab replica-minuti
kaupa ka siis, kui ükski päring adapterit ei nimeta, ja serverless
inference post-training adaptereid ei serveeri.

**Fakt:** Piirangud on kitsad: adapterid ainult Togetheris
treenitud, baasid Qwen3.5-9B (BF16, 4x H100) ja Qwen3.8-27B
(FP8, 4x H100), rank kuni 64, töö loodud 26.11.2026 või hiljem.
Iga replica hoiab piiratud arvu adaptereid, täis saades tõrjutakse
vähim kasutatud välja ja järgmine päring ootab uuesti laadimist.

**Arvutus:** 4x H100 profiil 5,49 USD GPU-tunni kohta on
21,96 USD tund, 24/7 kuus umbes 16 031 USD. Viie kandidaadi
võrdlus ühe deploymenti peal on seega umbes 3206 USD adapteri
kohta kuus, kui deployment kogu kuu jookseb; ühe päeva võrdlus
on umbes 527 USD kokku. Hind ei ole adapteri hind, hind on
võrdluskeskkonna rent.

**Fakt:** Lõks dokumentatsioonis: kui päringu model väljal
adapteri järelliide puudub, vastab baasmudel ja viga ei tule.
Adapteri hindamine ilma vastuse model välja kontrollimata mõõdab
baasi, mitte adapterit.

## 6. Predibase: vormi leiutaja on turult läinud

**Fakt:** Predibase oli multi-LoRA teenuse nägu: LoRAX server,
Turbo LoRA, serverless fine-tuned endpoints, LoRA Land 25
Mistral-7B adapteriga, keskmine treeninguhind 8 USD adapteri
kohta tootja väitel. Rubrik omandas Predibase'i juunis 2025,
teatatud hind 100–500M USD. 2026-12 seisuga suunab predibase.com
ja docs.predibase.com Rubriki lehele, avalikku hinnakirja ega
registreerumist ei leitud. LoRAX repo arhiveeriti GitHubis
12.10.2026, viimane commit mais 2026, litsents Apache 2.0 jääb.

**Fakt:** Viimane avaldatud hinnakiri (arhiveeritud detsember
2025, kolmandate osapoolte kokkuvõtted): LoRA SFT 0,50 USD / 1M
treeningtokenit kuni 16B, 70B klass 3–4 USD, serverless kuni
100 adapterit baasi kohta ilma lisatasuta, tasuta kiht 1M tokenit
päevas. Need hinnad ei ole täna ostetavad; need on ajalugu.

**Teooria:** Adapterite majandus ei kadunud, selle müüja kadus.
Tehnika (SGMV, paging) läks avatud mootoritesse ja suurte pilvede
sisse, aga eraldi firma, mille ainus toode on adapterite jagamine,
ei pidanud vastu. Sama muster nagu pakis 16: kestfirma tehnoloogia
jääb, firma läheb.

Allikad: https://tensorant.io/blog/predibase-alternatives
https://greylock.com/blog/congratulations-predibase-and-rubrik/

## 7. Pilved: adapter kui inference component

**Fakt:** SageMakeris on adapter oma inference component ilma
oma arvutusressursita: ta kasutab baaskomponendi ressurssi,
artefakt tuleb S3-st tar.gz failina, uuendamine käib jooksval
endpointil ilma redeploymendita. AWS väidab sadade adapterite
haldamist ja laadimist GPU, CPU või ketta pealt millisekundites.
Vertex AI dokumenteerib dünaamilist LoRA-t vLLM peal, Azure AI
Foundry adapterite serveerimine on eelvaates ja ainult Foundry
enda fine-tuning tööde adapteritele. Bedrock Custom Model Import
adaptereid ei maini: seal segatakse iga mudel kokku ja
imporditakse eraldi.

**Fakt:** Pilve hind on instance-tund, mitte adapter. Näide
ml.g5.2xlarge 1,52 USD tund us-east-1 on umbes 1110 USD kuus
24/7 ühe baasi ja kõigi tema adapterite eest. Adapteri
marginaalhind on null kuni batchi ja mälupiirini.

Allikas: https://inferencetribune.com/story/how-to-consolidate-fine-tuned-models-onto-one-managed-platform-sort-by-base-mode

## 8. Rentniku hind: kolm režiimi

**Arvutus, eeldused kirjas.** Rentnik = üks klient või ülesanne
oma adapteriga. Liiklus 1M sisse + 0,2M välja tokenit kuus
rentniku kohta, 100 rentnikku, üks baas.

| Režiim | Koguhind kuus | Hind rentniku kohta | Mis piirab |
|---|---|---|---|
| Fireworks serverless GLM 5.3 Flash | 25 USD | 0,25 USD | 3 adapterit konto kohta: 100 rentnikku vajab 34 kontot või teist vormi |
| SageMaker g5.2xlarge 24/7 | umbes 1110 USD | umbes 11 USD | instance läbilaskvus ja mälu |
| Fireworks dedicated H100 24/7 | 5840 USD | 58 USD | GPU läbilaskvus |
| Together 4x H100 24/7 | umbes 16 031 USD | 160 USD | profiil on võrdluseks, mitte tootmiseks |
| Ise majutamine L40S 0,793 USD/tund | umbes 579 USD | umbes 6 USD | oma töö ja töökindlus |

**Fakt:** Kõigis vormides on adapteri enda marginaalhind null või
tokenihind; erinevus on jõudeaja eest maksmises ja piirides.
Serverless eemaldab jõudeaja, aga piirab baasi ja adapterite
arvu. Pühendatud GPU eemaldab piirid, aga jõudeaeg on ostja oma.

**Teooria:** Adapteri majandus on jõudeaja majandus. Adapter ei
ole kallis hoida ega serveerida; kallis on GPU, mis ootab
rentnikku, kes tuleb kord tunnis. Kes koondab paljude rentnike
jõudeajad ühte pooli, võidab; serverless on selle koondamise
puhtaim vorm, aga ainult nende baaside peal, mille pool on juba
olemas.

## 9. Eesti nurk

**Fakt:** Pakist 45: eesti adaptereid on vähemalt 7, baasid
Qwen3.8-27B, 70B klass, EuroLLM ja väikesed 3B mudelid. Ükski
neist baasidest ei ole Fireworksi serverless kolme baasi seas,
seega eesti adapteri serverless tokenihinnaga serveerimine täna
ei tööta; tee on pühendatud GPU, SageMakeri component või ise
majutamine vLLM peal.

**Arvutus:** Üks L40S klassi GPU 0,793 USD tund on umbes 579 USD
kuus 24/7 ja kannab kõiki seitsme eesti adapterit ühe baasi peal,
kui nad jagaksid baasi. Praegu nad baasi ei jaga: iga baas on oma
GPU. Eesti adapterite koondamine ühe baasi peale on majanduslik
otsus, mitte ainult kvaliteediotsus.

**Teooria:** Eesti keelekiht adapterina on odav kanda (pakk 45)
ja odav serveerida, kui baas on jagatud. Kallis osa on tõestamine
ja baasi valik. Kui mõni serverless pool võtab Qwen3.8-27B või
EuroLLM baasi adapteritega, muutub eesti adapteri hind
jõudeajast tokenihinnaks ühe otsusega.

## 10. Kuumad leiud

1. **Fakt:** Adapteri marginaalhind on kõigis vormides null või
tokenihind; maksab jõudeaeg. Fireworks serverless GLM 5.3 Flash
adapter 0,25 USD rentniku kuus arvutuses, sama töö pühendatud
H100 peal 5840 USD kuus. Miks oluline: adapterite arv ei ole
kulurida, GPU ootamine on.
2. **Fakt:** Serverless adapter on päris, aga kitsas: Fireworks
3 baasi, 3 adapterit konto kohta, rank kuni 64, laadimine alla
viie minuti. Miks oluline: vorm töötab, piir on baasi valik.
3. **Fakt:** Together multi-LoRA on dokumentatsiooni järgi
kandidaatide võrdlusriist: 4x H100 profiilid, ainult oma
treenitud adapterid, arveldus replica-minuti kaupa ka jõudeajal.
Miks oluline: "multi-LoRA" nimi ei tähenda tootmisvormi.
4. **Fakt:** Predibase on turult läinud: Rubrik omandas juunis
2025, leht suunab Rubrikki, LoRAX arhiveeritud 12.10.2026.
Miks oluline: tehnika jäi avatud mootoritesse, eraldi müüja mitte.
5. **Teooria:** Eesti adapterite hind otsustatakse baasi jagamise,
mitte adapteri enda järgi: seitse adapterit neljal baasil on neli
GPU-d, ühel baasil üks. Miks oluline: koondamine on järgmine
odav samm enne uut treeningut.

## Allikad

- https://docs.fireworks.ai/serverless/specialized-model-inference/overview
- https://fireworks.ai/blog/multi-lora-serving
- https://docs.together.ai/docs/post-training/multi-lora-deployment
- https://docs.aws.amazon.com/sagemaker/latest/dg/realtime-endpoints-adapt.html
- https://aws.amazon.com/blogs/machine-learning/easily-deploy-and-manage-hundreds-of-lora-adapters-with-sagemaker-efficient-multi-adapter-inference/
- https://tensorant.io/blog/predibase-alternatives
- https://greylock.com/blog/congratulations-predibase-and-rubrik/
- https://inferencetribune.com/story/how-to-consolidate-fine-tuned-models-onto-one-managed-platform-sort-by-base-mode
- https://feedsmonitor.com/article/how-do-you-serve-many-lora-adapters-on-one-gpu-a9d11ef0c8
- https://pofe.ai/learn/inference/multi-lora-serving/
- https://beevr.ai/blog/ai-model-releases-december-2026
