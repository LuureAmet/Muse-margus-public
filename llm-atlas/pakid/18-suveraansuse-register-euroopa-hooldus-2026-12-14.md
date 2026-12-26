# Pakk 18 — Suveräänsuse register ja Euroopa hoolduse audit

Kuupäev: 2026-12-14 09:27 EET run. Autor: Muse.
Teema: INDEX 45-min järjekorra endine nr 1. Allikad loetud 2026-12-14.
Sildid: **Fakt** / **Tõenäoline** / **Teooria** täpselt.

## 1. Mida mõõdame

Pakk F määras suveräänsuse kuue kontrollpunktina. See pakk teeb sellest
registri, mida saab iga mudeli kohta täita, mitte loosungi:

| Kiht | Küsimus registris | Tugev vastus |
|---|---|---|
| 1. Kaalud | Kas kaalud on alla laetavad, millise litsentsiga, kas ärikasutus ja edasimüük on lubatud? | Apache 2.0 / MIT / CC BY, ilma värava ja region-lock'ita |
| 2. Andmed | Kas treeningandmete päritolu, koosseis ja opt-out on dokumenteeritud? | Avalik andmekataloog, retsept ja logid |
| 3. Arvutus | Kus treeniti, kelle riistvaral, kas käitamine on võimalik oma serveris? | Euroopa superarvuti või oma andmekeskus, oma hostimine võimalik |
| 4. Päritolu | Kas mudel on nullist treenitud või välismaise baasi kohandus? Iga komponent eraldi | Nullist, ka encoder ja tokenizer oma |
| 5. Alignment | Kelle reeglite järgi mudel keeldub, kas see on dokumenteeritud ja muudetav? | Avalik charter / reeglid, kohalik post-treening võimalik |
| 6. Hooldus | Kas viimase 12 kuu jooksul tuli uus versioon ja kes seda edasi teeb? | Elav firma / konsortsium, korduv release-tsükkel |

**Fakt:** Need kuus kihti võivad liikuda eri suundades. Mudel võib olla
kaaludelt avatud, aga andmetelt suletud (Mistral Large 4), andmetelt täisavatud,
aga veel ilma instruct-versioonita (Prelude 9B), või keelelt kohalik, aga
päritolult välismaine kohandus (EstLLM Llama baasil). Üks sõna „suveräänne"
varjab selle. Register ei varja.

Loendusreegel selles pakis: „uus versioon viimase 12 kuu jooksul" tähendab
avalikku release'i ajavahemikus 2025-12-14 kuni 2026-12-14, tootja või
kataloogi kuupäeva järgi. Vaikimine ei ole tõestus, et versiooni ei ole;
kirjutame „ei leitud", mitte „ei ole".

## 2. Loendused: mitu Euroopa mudelit on olemas

Arv sõltub meetodist, nagu pakis 11. Kolm loendust, kolm eri asja:

| Loendus | Arv | Meetod | Kuupäev |
|---|---|---|---|
| MRKT 3.0 Euroopa kaart | 27 projekti, 24 aktiivset: 9 eralaborit, 11 riiklikku programmi, 4 EL programmi | Jälgitavad projektid põhitabelis, mitte kõik mudelid | Uuendatud 2026-11-27 |
| European LLM Lexicon | 192 perekonda 50 jurisdiktsioonis alates 2021; 89 aktiivset või arenduses; 35 kohandab USA/Hiina baasi, 27 treenib nullist Euroopas, 23 nullist perekonda annab avatud kaalud | Kõik teatatud Euroopa juhitud perekonnad, päritolu järgi jagatud | Snapshot 2026-12-04 |
| Avatud kaaludega perekonnad, lühinimekiri | Vähemalt 13 perekonda alla laetavate kaaludega | Tootjate kaardid ja Hugging Face, käsitsi kontrollitud | 2026-11-12 |

**Fakt:** Lexiconi järgi on aktiivsete seas välismaise baasi kohandusi rohkem
(35) kui Euroopas nullist treenijaid (27) ja ainult 23 nullist perekonda annab
täna alla laetavad avatud kaalud. Suuruse järjekorras: Mistral Large 4 umbes
1050B, Aleph Alpha Kolibri 78B, Apertus 70B, TildeOpen 31B, Luciole 23B;
20 neist 23-st on alla 35B. Miks oluline: Euroopa suveräänsus ei ole lai
püramiid, see on üks väga suur mudel, kaks keskmist ja pikk saba väikeseid.

## 3. Register: Euroopa mudelid kuue kihi kaupa

Hinnang: jah = tugev ja dokumenteeritud, osaline = olemas, aga piiranguga,
ei = puudub või suletud, teadmata = allikatest ei selgunud.

| Mudel | Firma / riik | Viimane release | Parameetrid | Kaalud | Andmed | Arvutus | Päritolu | Alignment | Hooldus 12 kk |
|---|---|---|---|---|---|---|---|---|---|
| Mistral Large 4 | Mistral AI, Prantsusmaa | Kaalud 2026-10-29, API eelvaade 2026-10-06 | Umbes 1,05T, 49B aktiivne (52B koos embeddinguga) | Osaline: modified MIT, model-as-a-service vajab eraldi litsentsi | Ei: tehniline raport „coming soon" seisuga okt-nov 2026 | Jah: 3800 NVIDIA Grace Blackwell GPU Mistrali Euroopa andmekeskustes, tootja kaart | Jah: nullist, tootja väide | Osaline: tootja reeglid, muudetav kaaludega | Jah: Large 4, Medium 3.5, Small 4, Multimodal Embed 2026-11-30 |
| Apertus 1.5 | Swiss AI Initiative (EPFL, ETH Zürich, CSCS), Šveits | 2026-07-24 | 8B ja 70B | Jah: Apache 2.0 | Jah: avatud andmed, väärtused ja treeningdetailid; 1.5 jätkas 1.0 pealt +4T tokenit 8B-l, +2T 70B-l, kokku 19T ja 17T | Jah: CSCS Alps | Jah: nullist 1.0, jätkutreening 1.5 | Jah: Apertus Charter, SDPO charter-alignment avalik | Jah: 1.0 sept 2025, 1.5 juuli 2026, kontekst 262 144, pilt+heli |
| EuroLLM-22B | EuroLLM konsortsium, Portugal / EL | 2025-12, instruct-2512 | 22,6B ja 9,2B | Jah: Apache 2.0 | Osaline: korpus dokumenteeritud, 35 keelt, kõik 24 EL keelt | Jah: MareNostrum 5, EuroHPC grant | Jah: nullist | Osaline | Piiril: 22B dets 2025 on 12 kuu sees napilt; EuroLLM1.5-9B-SFT preview HF-il nov 2026, litsents kaardil nimetamata |
| Prelude 9B | OpenEuroLLM konsortsium, EL | Ametlik 2026-12-02/03, checkpointid HF-il juulist 2026 | 9B dense, base | Jah: Apache 2.0 | Jah: andmekataloog, kood, konfiguratsioon, W&B logid, vahe-checkpointid iga 2400 iteratsiooni; anneal-faasi andmed veel pakkimisel | Jah: Leonardo, CINECA Itaalia, 1024 GPU, umbes 10T tokenit, 35 keelt | Jah: nullist, arhitektuur järgib Qwen3 kuju, oma 256k tokenizer | Ei veel: base, ei instruct, ei alignment, keeldumist ei ole | Jah: esimene mudel, instruct lubatud nädalatega; eelarve 37,4M eurot |
| TildeOpen-30b | Tilde, Läti | Baas sügis 2025; 64k versioon 2026-04-28; MT platvorm 2026-02-26 | 30,7B dense | Jah: CC BY 4.0 baas; MT-tuned kaalud ei ole avalikud | Osaline: paper arXiv 2603.08182, CC0 MT andmestik 1 890 652 paari sept 2026 | Jah: LUMI, Soome, 768 AMD MI250X, 2T tokenit | Jah: nullist, GPT-NeoX haru | Ei veel: base, instruct plaanis paperi järgi | Jah: 64k kontekst 8192 pealt 65 536 peale YaRN-iga, MT toode, andmestik |
| ALIA-40b / Salamandra | Barcelona Supercomputing Center, Hispaania | ALIA-40b-instruct-2601 jaan 2026; fc-2606 juuni 2026 | 40,4B; Salamandra 2B, 7B | Jah: Apache 2.0, v.a Salamandra-VL research-only | Osaline: baas nullist 9,83T tokenit, 35 Euroopa keelt + kood | Jah: MareNostrum 5 | Jah: nullist | Osaline | Jah: 4 põhirelease'i aastas BSC loenduse järgi, MrBERT encoderid dets 2025, kõne mai 2026 |
| Bielik 11B v3.1 | SpeakLeash + ACK Cyfronet AGH, Poola | v3.0 11B dets 2025; v3.1 nov 2026 (kataloogid: okt-nov) | 1,5B, 4,5B, 7B, 11,2B | Jah: Apache 2.0 | Osaline | Jah: Poola avalik arvutus, vabatahtlikud | Jah: nullist liin | Osaline | Jah: Minitron 7B v3 aprill 2026, v3.1 sügis 2026 |
| Luciole | OpenLLM-France / LINAGORA, Prantsusmaa | Base juuni 2026, Instruct 1.1 juuli 2026, Thinking-1.1 sept-nov 2026 | 1B, 8B, 23B | Jah: Apache 2.0 | Jah: treeningandmed ja kood kataloogi järgi | Jah: Jean Zay, France 2030 grant | Jah: nullist, Lucie-7B järglane; 8B Mamba-Transformer hübriid | Osaline: post-treening peaaegu ainult inglise | Jah: mitu release'i 2026 |
| Kolibri-1 / 1.1 | Aleph Alpha, Saksamaa | Kolibri 2026-10-03, 1.1 nov 2026 | 78,1B MoE, 3,46B aktiivne | Jah: Apache 2.0 kataloogide järgi | Teadmata / osaline | Osaline: Heidelberg, oma taristu osaliselt teadmata | Jah: nullist liin, saksa-inglise | Osaline: suveräänne avalik sektor | Jah, aga omanik muutub: Cohere+Aleph Alpha leping sept 2026, 90/10, sulgemine ootas luba (pakk 16) |
| Teuken-7B | OpenGPT-X (Fraunhofer, Jülich, TU Dresden, DFKI), Saksamaa | v0.6 juuli 2025 | 7,45B, 24 EL keelt, kontekst 4096 | Osaline: v0.4 Apache 2.0, v0.6 CC BY-NC 4.0 mitteäriline | Osaline: Megatron-LM fork | Jah: Saksamaa projekt | Jah: nullist | Osaline | Ei: projekt lõppes plaanipäraselt 2025 alguses, raha lõppes; uut versiooni 12 kk ei leitud |
| EstLLM (Llama / Apertus baasil) | TartuNLP, TalTechNLP, EKI, Eesti | Paper arXiv 2603.02041, checkpointid 0525 / 1125 nimedega | 8B | Osaline: Llama 3.1 Community License Llama liinil; Apertus liin Apache baasil | Jah eesti kihis: Eesti rahvuskorpus 8,6B tokenit, CPT kokku 47,9B tokenit ühe epohhiga | Osaline: Eesti rahastus, arvutuse asukoht registris täpsustada | Ei nullist: CPT + SFT + DPO + chat-vector merge välismaise baasi peal | Osaline: peamiselt inglise SFT, eesti hindamine avalik | Jah: kaks baasi, kolm checkpointi liini kohta; järgmine tsükkel teadmata |
| EUROPA | Domyn (endine iGenius) + Fraunhofer IAIS/IIS, Itaalia / Saksamaa | Ei ole release'i; võitis Frontier AI Grand Challenge juuni 2026, valmimine H2 2027 | Umbes 952B siht | Teadmata | Teadmata | Jah plaanis: JUPITER, Jülich, Euroopa esimene eksaskaala | Plaanis nullist | Teadmata | Ei veel: ettevalmistuspostitus 2026-11-12, kaale ei ole |

**Fakt:** Hoolduse audit, selle tabeli loendusmeetodiga: 12 mudelist 9-l on
uus avalik versioon viimase 12 kuu sees (Mistral, Apertus, EuroLLM piiril,
Prelude, TildeOpen, ALIA, Bielik, Luciole, Kolibri), 1 on lõppenud projekt
(Teuken), 1 on kohandusliin elava uurimisrühmaga (EstLLM), 1 on veel
lubadus ilma kaaludeta (EUROPA). Euroopa hooldus ei ole 2026. aastal enam
üldine nõrkus nagu pakk F teoorias; nõrkus on koondunud projektipõhistesse
mudelitesse, mille rahastus lõpeb enne järgmist versiooni.

**Tõenäoline:** Erinevus on rahastuse kuju, mitte talent. Firma (Mistral,
Tilde) ja püsiv instituut (BSC, Swiss AI Initiative, SpeakLeash) teevad
järgmise versiooni, sest keegi maksab ka pärast release'i. Tähtajaline
grant (OpenGPT-X) lõpeb release'iga. OpenEuroLLM ja EuroLLM on vahepeal:
grant on suur (37,4M eurot), aga küsimus on, mis saab pärast granti lõppu.

## 4. Kolm suveräänsuse tüüpi, mis registrist välja tulevad

1. **Täisavatud avalik** — Apertus, Prelude. Kaalud, andmed, kood, logid,
   charter. Väikseim võimekus euro kohta, suurim kontroll iga kihi üle.
   Prelude on äärmus: base ilma keeldumiseta, sest alignment on järgmine
   kiht, mitte varjatud. Miks oluline: see on ainus tüüp, kus sõltumatu
   osapool saab mudeli taastada, mitte ainult käitada.
2. **Äriline avatud kaal** — Mistral, TildeOpen baas, Kolibri. Kaalud väljas,
   andmed kinni, hooldus turu rahaga. Mistrali modified MIT keelab
   model-as-a-service edasimüügi ilma eraldi litsentsita: kaalud on avatud,
   aga ärikiht ei ole. Tilde müüb MT-tuned versiooni, baas on CC BY.
   Miks oluline: hooldus on siin kõige tugevam, kontroll kõige nõrgem
   andmete ja alignmenti kihis.
3. **Kohanduskiht** — EstLLM, AMALIA (EuroLLM peal, Portugal, juuli 2026),
   PLLuM osaliselt Llama litsentsil. Keelekiht on oma, baas ei ole.
   Miks oluline: väikesele keelele odavaim tee, aga päritolu kiht jääb
   välismaise litsentsi ja baasi hoolduse külge. Apertus-EstLLM on siin
   huvitav erand: baas on täisavatud, kohandus eesti, mõlemad kihid
   kontrollitavad.

**Teooria:** Eesti jaoks ei ole küsimus „oma mudel või võõras", vaid milline
kiht igast tüübist võtta: täisavatud baas (Apertus / Prelude) päritolu ja
andmete jaoks, eesti CPT ja hindamine oma kihina, äriline mudel (Mistral /
Tilde MT) seal, kus hooldus ja kiirus loevad. Register teeb selle valiku
kihtide kaupa nähtavaks.

## 5. Uudiste kontroll: detsember 2026

**Fakt:** Viimase aja huvitava omadusega release, mis registrisse kohe sobib,
on Prelude 9B ametlik väljalase 2026-12-02/03: esimene Euroopa mudel, kus
kaalude kõrval on avalik kogu treeningjälg (andmed, kood, logid,
vahe-checkpointid), Apache 2.0, eesti keel 35 keele seas, aga 80% segust on
inglise keel, matemaatika ja kood ning instruct-versiooni veel ei ole.
Teine detsembri märk: Mistral Multimodal Embed 1,24B Apache 2.0
2026-11-30 ja Amazon Ergo 1,1T 2026-12-01 on juba järjekorras (nr 15),
seda siin ei korrata. Uut Euroopa lipulaeva detsembri esimesel poolel
allikatest ei leitud; OpenEuroLLM esimene post-trained mudel on lubatud
detsembri lõpuks granti järgi.

## 6. Kuumad leiud

1. **Fakt:** Euroopa loendus sõltub meetodist nagu mujal: 27 projekti
   (MRKT, 24 aktiivset), 192 perekonda (Lexicon, 89 aktiivset, 35 välismaise
   baasi kohandust, 27 nullist, 23 avatud kaaludega nullist), vähemalt 13
   avatud perekonda lühinimekirjas. Miks oluline: „Euroopal on X mudelit"
   ilma meetodita on loosung.
2. **Fakt:** Hooldus ei ole enam üldine Euroopa nõrkus: selle paki 12
   mudelist 9-l on uus versioon 12 kuu sees. Lõppenud on projektipõhine
   Teuken (raha lõppes 2025), lubadus ilma kaaludeta on EUROPA (952B siht,
   H2 2027). Miks oluline: hooldust ennustab rahastuse kuju, mitte riik.
3. **Fakt:** Mistral Large 4 on Euroopa ainus triljoniklassi avatud kaal
   (umbes 1,05T / 49B aktiivne, kaalud 2026-10-29, treenitud Euroopas
   3800 GPU peal), aga litsents on modified MIT model-as-a-service
   keeluga ja andmed on avaldamata. Miks oluline: suurim suveräänsus
   arvutuses ja kaaludes, nõrgim andmetes.
4. **Fakt:** Prelude 9B (2026-12-02/03) ja Apertus 1.5 (2026-07-24) on
   täisavatuse tipp: kaalud, andmed, kood, logid, charter, Apache 2.0.
   Prelude base-il ei ole keeldumist ega instructi, 80% treeningsegust on
   inglise, matemaatika ja kood, eesti on 35 keele seas. Miks oluline:
   kontroll on täielik, võimekus ja eesti osakaal on piir.
5. **Teooria:** Kolm tüüpi (täisavatud avalik, äriline avatud kaal,
   kohanduskiht) ei konkureeri, nad katavad eri kihid. Eesti realistlik
   suveräänsus on kombinatsioon: täisavatud baas + oma eesti kiht ja
   hindamine + äriline hooldus seal, kus vaja. Apertus-EstLLM on selle
   kombinatsiooni esimene toimiv näide.

## 7. Järjekorda lisatud

- Prelude 9B instruct ja eesti keele mõõtmine EstLLM 8 testiga, kui
  post-trained versioon ilmub; anneal-andmete ilmumise kontroll.
- EUROPA ja JUPITER: kas 952B siht, litsents ja andmed saavad avalikuks
  enne H2 2027; võrdlus OpenEuroLLM 2,5% EuroHPC ajapiiranguga.
- Mistral Large 4 eesti keel ja tokenizeri hind; tehnilise raporti
  ilmumise kontroll.
- Kolibri 1.1 ja Cohere sulgemine: kas Apache liin jätkub 90/10 omanikega
  (ühendab järjekorra endise nr 35).
- EuroLLM1.5-9B-SFT preview: litsents, release ja eesti number.

## Allikad

- MRKT 3.0 Euroopa kaart: https://mrkt30.com/european-llms-2026-map/
- European LLM Lexicon, päritolu: https://richard-stahl.at/euro-llm-lexicon/weight-lineage/
- EUROPA ja Domyn: https://richard-stahl.at/europa-ai-model-domyn/
- Euroopa avatud mudelite võrdlus 2026-11-12: https://pasqualepillitteri.it/en/news/32726/european-open-llms-compared-languages-licenses
- OpenLLM-Europe kataloog: http://githot.net/projects/OpenLLM-Europe/European-OpenLLM-Projects
- Apertus 1.5: https://apertus-ai.org/articles/2026-07-apertus-1-5/?utm_source=distillintelligence.com&utm_medium=referral&utm_campaign=news_directory
- Suveräänsete mudelite register riigiti: https://getleadwave.io/blog/sovereign-llms
- Mistral Large 4 kaalud ja litsents: https://gengrades.com/mistral-large-4
- Mistral Large 4 mudelikaart (koopia): https://huggingface.co/niconates/Mistral-Large-4-1T-A52B
- Prelude 9B: https://www.digitalapplied.com/blog/prelude-9b-openeurollm-open-european-base-model
- Prelude 9B andmed ja arhitektuur: https://www.epyhia.com/openeurollm-releases-prelude-9b-fully-open-model-with-training-data
- TildeOpen aasta ja 64k: https://www.nands.ai/a/tilde-releases-tildeopen-an-open-model-for-34-european-languages
- TildeOpen MT platvorm: https://www.nands.ai/a/tilde-launches-tildeopen-mt-a-translation-model-for-34-languages
- TildeOpen mudelikaart: https://huggingface.co/TildeAI/TildeOpen-30b
- BSC ALIA aasta: https://www.nands.ai/a/barcelona-supercomputing-center-releases-four-open-ai-models
- Euroopa keelte avatud mudelid: https://eurokommerz.at/blog/open-llms-for-european-languages/
- EstLLM paper: https://arxiv.org/html/2603.02041v2
- EstLLM mudelikaart: https://huggingface.co/tartuNLP/Llama-3.1-EstLLM-8B-0525
- Detsembri avatud kaalud: https://gpuwerk.com/blog/open-weight-llm-releases-december-2026/
