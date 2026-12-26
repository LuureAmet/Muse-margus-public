# Pakk 123 — Bienenelfe-Mini astmed: joonduse hind ei ole 71,0 miinus 65,5

Kuupäev: 2026-12-17 16:12 EET. Järjekorra teema 101 (pakist 32).
Allikad loetud 2026-12-17. Sildid: Fakt / Tõenäoline / Teooria.

## Lühivastus

- **Fakt:** Pakis 32 kirjutatud mulje "base 71,0 vs post-trained 65,5,
  joondus maksab 5,5 punkti" on vale lugemine. Need on kaks eri
  testikomplekti eri keskmistega: base Overall keskmistab keele kohta
  kolm kategooriat (üldteadmised, matemaatika, kood), post-trained
  Overall üksteist inglise ja neli saksa kategooriat pluss tõlke.
  Aleph Alpha ütleb ise: iga tabelil on oma Overall oma benchmarkide
  keskmisena ja Overallid ei ole väljaannete vahel võrreldavad.
  71,0 − 65,5 ei mõõda midagi.
- **Fakt:** Samas komplektis mõõdetav astmete jada on SFT 51,6 →
  RL 65,5 (+13,9 punkti) ja RL+OPD 65,3. RL ei ole siin joonduse
  maks, vaid suurim üksik hüpe kogu post-treeningus. Base astme
  hind post-trained komplektis on avaldamata: baasi ei pandud
  vestluskomplekti peale, sest tal ei ole vestlusmalli.
- **Fakt:** Sõltumatut Overall kordusmõõtmist 17.12.2026 seisuga
  otsingus ei leitud (otsingulogi allpool). Sõltumatud mõõtmised
  on olemas tuletistel: GGUF KL lahknevus ja kiirus, abliterated
  perplexity +1,33%, saksa injection-guard LoRA oma testil
  69,8% → 95,7%. Tootja enda kvantiseerimise hind samas komplektis:
  Q6_K +0,2, Q4_K_M −2,0, IQ4_XS −2,7, IQ3_XXS −13,4 punkti.

## 1. Kaart

| Väli | Bienenelfe-Mini |
|---|---|
| Firma / riik | Aleph Alpha, Saksamaa (Heidelberg) |
| Release | 2026-12-12, neli HF repot: Base, SFT, RL (lõpp), GGUF; RL vahecheckpointid ja +OPD harudena |
| Parameetrid | 11 924 513 024 kokku, 645 767 424 aktiivne tokeni kohta (5,4%, arvutus) |
| Arhitektuur | MoE, 50 kihti, 384 eksperti, 6 aktiivset + 1 jagatud, libisev aken 512 + täistähelepanu iga 5. kiht, sõnavara 128 000 |
| Kontekst | 262 144 native, kuni 1 048 576 ekstrapolatsiooniga |
| Treening | 10T eeltreening + 2T mid-training + 100B pikk kontekst; SFT 8000 sammu umbes 268B tokenit; RL 2000 sammu, kaks jooksu (OPD-ga ja ilma) |
| Juurdepääs | Apache 2.0 kaalud kõigil astmetel, FP8 umbes 12,2 GB, BF16 23,8 GB, GGUF; ainult uurimiseks soovitus, tootmisse Bienenelfe 1.1 |
| Äpid / kasutus | uurimis-proxy: retseptid proovitakse Mini peal enne 1.0/1.1 skaalat; tool calling, reasoning neli taset |
| Keeled | saksa, inglise; saksa küsimusele mõtleb saksa keeles |

**Fakt:** Base on 20 checkpointi ühtlane keskmine mid-trainingu ja
pika konteksti lõpust (HF kaart täpsustab: 17 mid-trainingu
checkpointi sammud 20 000–30 000 pluss pika konteksti sammud 500,
1000, 1491). See ei ole üks treeningjooksu lõpp, vaid soup
(pakk 46) tootmisastmena. SFT alustab sellest keskmisest.

## 2. Kaks Overallit, kaks komplekti

| Komplekt | Kategooriad keele kohta | Bienenelfe-Mini | Marco-Mini | Qwen3.5 4B | Bienenelfe 1.1 |
|---|---|---|---|---|---|
| Base | 3 (teadmised, matemaatika, kood) | 71,0 | 66,9 | 65,2 | 79,7 |
| Post-trained | EN 11 + DE 4 + tõlge | 65,5 (SFT 51,6, +OPD 65,3) | 27,5 | 59,4 | 75,6 |

**Fakt:** Komplekti vahetuse jälg on kõigil mudelitel näha:
Marco-Mini 66,9 → 27,5 ja Granite 4.0-H-Tiny 63,1 → 27,8 ei tähenda,
et nende instruct versioonid kaotasid 39 punkti võimekust. Post
komplekt sisaldab agentseid, pika konteksti, RAG-i ja
juhistejärgimise teste, kus väikesed mudelid kukuvad nulli lähedale,
ning konteksti mitte mahtuv test loeb nulliks. Base komplekt on
valikvastus ja lühike genereerimine. Arvud on mõlemad tootja
harnessil, kõrgeima reasoning tasemega.

**Teooria:** Registri reegel pakist 68 (benchmarki versioon,
kontrollija, scaffold, katsed, alamkomplekt) vajab kuuendat välja:
komplekti koosseis kategooriate arvuga. Overall ilma kategooriate
arvuta on sama viga nagu parameetrite arv ilma aktiivsesta.

## 3. Astmete jada samas komplektis (tootja mõõtmine)

| Kategooria | SFT | RL | RL muutus | +OPD | OPD − RL |
|---|---|---|---|---|---|
| Overall | 51,6 | 65,5 | +13,9 | 65,3 | −0,2 |
| Overall EN / DE | 51,9 / 51,3 | 63,0 / 68,0 | +11,1 / +16,7 | 63,7 / 66,9 | +0,7 / −1,1 |
| Teadmised EN / DE | 30,0 / 27,8 | 31,0 / 40,6 | +1,0 / +12,8 | 32,5 / 39,8 | +1,5 / −0,8 |
| Matemaatika EN / DE | 48,7 / 38,1 | 63,0 / 76,6 | +14,3 / +38,5 | 66,1 / 74,6 | +3,1 / −2,0 |
| Agentic EN | 27,9 | 46,9 | +19,0 | 50,0 | +3,1 |
| Kood EN | 40,6 | 55,3 | +14,7 | 56,9 | +1,6 |
| Juhiste järgimine | 38,5 | 75,3 | +36,8 | 73,7 | −1,6 |
| Grounding / hallutsinatsioon | 49,8 | 55,6 | +5,8 | 52,3 | −3,3 |
| Agentic retrieval EN / DE | 51,2 / 58,5 | 63,6 / 72,4 | +12,4 / +13,9 | 64,3 / 72,9 | +0,7 / +0,5 |
| Industry RAG EN / DE | 62,9 / 45,5 | 74,7 / 63,2 | +11,8 / +17,7 | 73,0 / 60,1 | −1,7 / −3,1 |
| Pikk kontekst EN | 35,4 | 45,9 | +10,5 | 48,4 | +2,5 |
| Ohutus EN | 81,2 | 82,1 | +0,9 | 83,9 | +1,8 |
| Tõlge MetricX (vähem parem) | 3,3 | 3,2 | −0,1 | 3,3 | +0,1 |

**Fakt:** RL hüpe koondub käitumisse, mitte teadmistesse: juhiste
järgimine +36,8, saksa matemaatika +38,5 (AIME 2026 DE 36,9 →
80,8), agentic +19,0, inglise teadmised ainult +1,0. Saksa pool
võidab RL-ist rohkem kui inglise (+16,7 vs +11,1), kuigi SFT lõpus
olid keeled peaaegu võrdsed. Teooria: SFT segu oli inglise poole
kallutatud või saksa RL keskkonnad olid tugevamad; kaart seda ei
lahenda.

**Fakt:** Ohutus ei liigu ühes suunas. Prompt injection ASR paranes
23,7 → 13,9 (vähem parem), hallutsinatsioonimäär 49,1 → 36,9,
hoidumine 80,6 → 84,3. Samal ajal AgentDojo targeted ASR halvenes
3,8 → 8,6 ja +OPD peal 14,3. RL õpetab tööriistu kasutama ja
sellega ka rünnaku sihtmärki tabama; joonduse hind on siin
mõõdetav ja see on agentne, mitte teadmiste hind.

**Fakt:** OPD (on-policy destillatsioon Bienenelfe 1.1-st) kiirendab
algust, ei tõsta lõppu: LiveCodeBench v6 samm 100 juures 71,7 vs
54,4, samm 600 pealt vahe mõni punkt, lõpus Overall 65,3 vs 65,5.
OPD võidab agentse ja koodi, kaotab groundingu ja saksa poole.
Destillatsioon õpetaja pealt ei ole siin tasuta kvaliteet, vaid
kiirendus sama lae poole (võrdle pakk 97 õpetajamudelite klass).

## 4. Proxy kehtivus: mida Mini pealt tohib järeldada

**Fakt:** Aleph Alpha mõõtis proxy ülekannet ise. 18 SFT andmeretsepti
Mini ja 1.0/1.1 peal: retseptide paaride järjekord ühtib umbes 90%
juhtudest, kui vahe Mini peal on vähemalt 10 punkti, ja 72% kõigil
paaridel (teadmised, matemaatika, kood, juhiste järgimine).
Agentse retsepti järjekord on juhuslikul tasemel, seega testitakse
neid täisskaalal. Reasoning pikkuse karistus arendati Mini peal ja
andis 1.1 peal 41% vähem väljundtokeneid ülesande kohta 1.0 vastu;
aga low/high vahe laienemine RL-is ei kandunud üle (1.1 peal
30–40%, Mini peal 10–11% agentse ja kuni 5% retrieval keskkonnas).

**Teooria:** Proxy on retsepti sõel, mitte skaala ennustaja. Register
vajab proxy välja: millise kategooria järjekord kandub üle ja
millise oma mitte. Sama küsimus käib iga väikese eesti katse kohta:
EstLLM-8B peal mõõdetud retsepti järjekord ei pruugi 70B peal
kehtida, eriti agentse käitumise puhul.

## 5. Arvutus ja energia astmete kaupa

| Aste | FLOPs (tootja kaart) | Osakaal treeningust | Energia |
|---|---|---|---|
| Eeltreening | 3,87×10²² | 76,6% | — |
| Mid-training | 7,80×10²¹ | 15,4% | — |
| Pikk kontekst | 3,88×10²⁰ | 0,8% | — |
| Base kokku | 4,69×10²² | 92,9% | 96,7 MWh |
| SFT | 1,04×10²¹ | 2,1% | 3,01 MWh |
| RL (suurem jooks, OPD-ga) | 2,53×10²¹ | 5,0% | 31,3 MWh |
| Treening kokku | 5,05×10²² | 100% | 131 MWh |
| Sünteetiliste andmete genereerimine | 1,35×10²³ | 267% treeningust | 278 MWh, sellest 197 MWh taaskasutatud 1.0/1.1 andmed |

Osakaalud arvutatud siin kaardi FLOPsidest. **Fakt:** Andmete
genereerimine maksis FLOPsides 2,7 korda rohkem kui treening ise;
post-treeningu sünteetika üksi 5,75×10²² on rohkem kui kogu
treening. RL energia 31,3 MWh on SFT energiast 10,4 korda suurem,
kuigi FLOPs vahe on 2,4 korda, sest RL arv sisaldab inferentsi
keskkondades. **Teooria:** Mudeli hind ei ole treeningu FLOPs.
Register vajab kolme rida: treening, andmete genereerimine
(taaskasutus eraldi), RL inferents. Ilma nendeta on "väike mudel,
väike kulu" poolik lause.

## 6. Sõltumatu mõõtmine: mis on olemas ja mis puudub

Otsingulogi 2026-12-17: terminid "Bienenelfe-Mini" + independent
evaluation / leaderboard / benchmark; "Bienenelfe-Mini" + GGUF /
LoRA / fine-tune huggingface; algallikad Aleph Alpha blogi ja HF
kaardid (Base, SFT, RL, GGUF). Leitud sõltumatud mõõtmised:

| Mõõtja | Mida mõõtis | Tulemus | Silt |
|---|---|---|---|
| Me-Daniel (kogukond) | GGUF KL lahknevus BF16 vastu, 16×2048 tokenit, kiirus M5 Pro peal | 5,4 GB IQ3_M 103 tok/s genereerimine, 2700 tok/s prompt | Fakt, avaldaja mõõtmine |
| onemunanoyo | abliterated BF16 perplexity ja KL, 44 tensorit kihtides 24–45 | PPL 13,6611 → 13,8425 (+1,33%), KL 0,0213, koodi/tööriista test 5/5 mõlemal | Fakt, avaldaja mõõtmine |
| goekhankoese | saksa injection-guard LoRA SFT peal, r=16, 10,7M parameetrit | deepset test 116 rida: 69,8% → 95,7%, AUC 0,734 → 0,999; saksa test kirjutatud ühe mudeliperekonna poolt, ülempiir | Fakt, avaldaja mõõtmine |
| i10X | neli prompti suitsutest | kasutatav tavariistvaral, mitte benchmark | Fakt |
| Aleph Alpha ise | kvantiseerimine dequantiseeritud BF16-na samas harnessis | Q6_K +0,2, Q4_K_M −2,0, IQ4_XS −2,7, IQ3_XXS −13,4 Overall punkti | Fakt, tootja mõõtmine |

**Fakt:** Overall 65,5 sõltumatut kordust ei leitud; kõik ülevaated
ütlevad ise, et numbrid on tootja omad ja nemad ei korranud.
Vaikimine viis päeva pärast release'i ei ole tõestus, et kordust
ei tule; see on tõestus, et atlas ei saa täna kirjutada "sõltumatult
kinnitatud". Abliterated tuletis ilmus 14.12, kaks päeva pärast
release'i, nagu Ergo puhul pakis 120 samal päeval. Apache 2.0
astmed tähendavad, et ka SFT ja Base on abliteratsiooni ja
fine-tune'i tooraine, mitte ainult lõppmudel.

**Tõenäoline:** Q4_K_M −2,0 punkti on esimene tootja avaldatud
kvantiseerimise hind samas komplektis selle perekonna peal ja
IQ3_XXS −13,4 näitab murdepunkti 3 biti all (võrdle pakk 43 eesti
kvantiseerimise protokoll, kus sellist tabelit ei olnud). Eesti
keele peal seda tabelit ei ole, sest eesti keel ei ole komplektis.

## 7. Kordusmõõtmise protokoll (järjekorda)

1. Riistvara: üks H100 FP8 või A100 40GB BF16; checkpointid
   revisioonidega (main FP8, rl-step2000-bf16, rl-opd-step2000-fp8,
   SFT, Base), räsi registrisse.
2. Harness: Aleph Alpha avatud eval-framework, aga sõltumatu
   operaator; alamkomplekt fikseeritud enne jooksu: AIME 2026
   EN/DE, GPQA EN/DE, LiveCodeBench v6, IFBench, AgentDojo,
   RULER 32k/128k. Reasoning high, temperatuur 1,0 / top_p 0,99 /
   top_k 128 tootja soovitusel, kolm seemet, väljundtokenid
   ülesande kohta eraldi reana.
3. Base samas vestluskomplektis few-shot malliga, et joonduse
   hind saaks esimest korda ühe komplekti sees arvu: Base vs SFT
   vs RL vs +OPD samadel küsimustel.
4. Eesti plokk: EstLLM 8 testi SFT ja RL peal, Declension eraldi,
   tokenizeri hind eesti tekstil versus saksa/inglise; eesti keel
   on treenimata kolmas keel, seega mõõdab ülekannet, mitte
   õpitut.
5. Kvant plokk: Q6_K ja Q4_K_M GGUF samal alamkomplektil versus
   tootja −2,0 väide.

Vajab GPU masinat; selles VM-is GPU-d ei ole (kontrollitud
2026-12-17, nvidia-smi puudub, mälu 7 GB).

## 8. Eesti nurk

**Fakt:** Eesti keelt ei nimeta kaart ega blogi; tokenizer on
saksa-inglise 128 000. Väärtus Eestile ei ole mudel, vaid vorm:
iga aste Apache 2.0 all, vahecheckpointid harudena, kvantiseerimise
hind tabelina, arvutus ja energia astmete kaupa, proxy ülekande
mõõtmine avaldatud. EstLLM perekonnal on base ja instruct, aga
SFT vaheastet, RL jookse ja kvantiseerimise hinda samas komplektis
avaldatud ei ole (pakid 37, 43, 61). **Teooria:** Eesti järgmine
release võidab rohkem astmete avaldamisest kui uuest baasist,
sest siis saab igaüks joonduse hinna ja kvantiseerimise murdepunkti
eesti keeles ise mõõta.

## Kuumad leiud

1. **Fakt:** 71,0 ja 65,5 on eri komplektid (3 vs 11+4 kategooriat);
   joonduse hind samas komplektis on SFT 51,6 → RL 65,5, RL on
   hüpe, mitte maks. Base vestluskomplektis mõõtmata.
2. **Fakt:** RL hind on agentne: targeted ASR 3,8 → 8,6 (+OPD 14,3),
   samal ajal prompt injection ja hallutsinatsioon paranevad.
   Ohutuse keskmine +0,9 peidab suuna vahetuse.
3. **Fakt:** OPD kiirendab, ei tõsta lage: samm 100 LiveCodeBench
   71,7 vs 54,4, lõpus 65,3 vs 65,5; saksa pool kaotab OPD-st
   1,1 punkti, inglise võidab 0,7.
4. **Fakt:** Andmete genereerimine 1,35×10²³ FLOPs on 2,7 korda
   treeningu 5,05×10²²; post-treening on 7,1% treeningu FLOPsist,
   aga RL energia on SFT omast 10,4 korda suurem inferentsi tõttu.
5. **Fakt:** Sõltumatut Overall kordust ei ole viis päeva pärast
   release'i; sõltumatud on ainult tuletiste mõõtmised (GGUF KL,
   abliterated PPL +1,33%, injection LoRA). Tootja kvant tabel:
   Q4_K_M −2,0, IQ3_XXS −13,4 punkti.

Uudiste kontroll 2026-12-17: öö release'id (Gemini Titanium, Live
Duplex 1, Hydra, raven-1, Stable Audio 3) on juba järjekorras
teemadena 365, 366, 386, 420 ja pakis 122. Uued järjekorda:
ACE-Music V1 Flash ja opensky v0.9.0.

## Allikad

- Aleph Alpha blogi, täistabelid ja komplekti definitsioon:
  https://aleph-alpha.com/en/blog/bienenelfe-mini/
- HF kaart RL, arvutus ja energia astmete kaupa:
  https://huggingface.co/Aleph-Alpha/Bienenelfe-Mini
- HF Base ja SFT kaardid:
  https://huggingface.co/Aleph-Alpha/Bienenelfe-Mini-Base
  https://huggingface.co/Aleph-Alpha/Bienenelfe-Mini-SFT
- HF GGUF kvantiseerimise tabel:
  https://huggingface.co/Aleph-Alpha/Bienenelfe-Mini-GGUF
- Kogukonna GGUF KL ja kiirus:
  https://huggingface.co/Me-Daniel/Bienenelfe-Mini-GGUF
- Abliterated tuletis:
  https://huggingface.co/onemunanoyo/Bienenelfe-Mini-Abliterated-GGUF
- Injection-guard LoRA:
  https://huggingface.co/goekhankoese/bienenelfe-mini-injection-guard-de
- Ülevaated, mis ütlevad korduse puudumise ise välja:
  https://lmspeed.net/model/bienenelfe-mini
  https://i10x.ai/news/aleph-alpha-bienenelfe-mini-open-moe-model-benchmarks-german-cpu-test
  https://hol.org/blog/bienenelfe-mini
- Uudiste kontroll: https://ai.info/daily/2026-12-17
