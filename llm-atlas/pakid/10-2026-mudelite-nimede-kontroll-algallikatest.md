# Pakk 10 — 2026 mudelite nimede kontroll algallikatest

Kuupäev: 2026-12-14 03:27 EET, 45-min run 1.
Teema INDEX järjekorrast nr 1: GPT-6, Gemini 4, Claude Fable/Mythos, Grok 4.x,
DeepSeek V4, Qwen3.8, Kimi K3 — kas nimed on päris, millal tulid, mis on
snapshot ja pension.

## Lühike vastus

**Fakt:** Kõik seitse nime on päris. Ükski ei olnud kuulujutt. Aga iga nimi
katab perekonda, mitte üht mudelit, ja perekond kasvas kiiresti edasi:
2026 detsembriks on GPT-6 juba versioonil 6.3, Gemini 4-l on vähemalt kuus
liiget, Claude Fable/Mythos on 5.2, Grok on 4.7, Qwen on juba Qwen4 juures.
Nimi üksi ei ütle enam midagi — vaja on snapshoti kuupäeva ja API ID-d.

**Fakt:** Loendusmeetod siin: üks rida = üks tootja ametlikult nimetatud
release (tootja blogi, docs või model card), kontrollitud 2026-12-14.
Selle meetodiga on all tabelis 7 perekonda ja nende sees kokku üle 25
nimetatud release'i septembrist 2025 kuni detsembrini 2026. See ei ole
kõikide mudelite arv, ainult nende seitsme nime kontroll.

## Kontrolltabel

| Nimi | Firma, riik | Esimene release | Uusim teada 14.12.2026 | Juurdepääs | Silt |
|---|---|---|---|---|---|
| GPT-6 | OpenAI, USA | GPT-6 Astra 2026-09-03 | GPT-6.3 Astra 2026-12-11 | closed API, ChatGPT, Codex | Fakt |
| Gemini 4 | Google DeepMind, USA | Gemini 4 Argon 2026-09-30 | Gemini 4 Live 2026-12-02 | closed API, Search, Gemini app | Fakt |
| Claude Fable / Mythos | Anthropic, USA | Fable 5 / Mythos 5 2026-06-09 | Fable 5.2 / Mythos 5.2 2026-11-09 | closed; Mythos ainult kontrollitud orgidele | Fakt |
| Grok 4.x | xAI (nüüd SpaceXSI nimi docsis), USA | Grok 4 2025-07-09 | Grok 4.7 2026-09-21 | closed API | Fakt |
| DeepSeek V4 | DeepSeek, Hiina | V4 Pro + Flash 2026-04-24 | V4.1-Flash-1017 2026-10-17 | open weights, MIT | Fakt |
| Qwen3.8 | Alibaba Qwen, Hiina | Qwen3.8-Max 2026-08-03 | Qwen4-35B-A3B 2026-12-03 (järgmine põlvkond) | Max closed algul, 2.4T kaalud avatud aug; Qwen4 Apache 2.0 | Fakt |
| Kimi K3 | Moonshot AI, Hiina | 2026-07-16, kaalud 2026-07-27 | K3.1 Pro 2026-10-23, kaalud 2026-11-02 | open weights, oma litsents MaaS klausliga | Fakt |

## Mudelikaardid

### GPT-6 perekond — OpenAI, USA

- **Fakt:** Astra 2026-09-03 (lipp), Sol ja Luna 2026-09-22, 6.1 Sol
  2026-09-29, Terra 2026-10-26, Rosalind Research 2026-10-30 (ainult
  heakskiidetud orgid), 6.3 Astra 2026-12-11.
- **Fakt:** GPT-6.3 Astra API ID `gpt-6.3-astra`, kontekst 1 050 000,
  max väljund 128 000, teadmiste piir 2026-05-18, hind 8 / 40 dollarit
  miljoni tokeni kohta, cache 0,40. Parameetreid OpenAI ei ütle.
- **Fakt:** Uus omadus 6.3-l: heli ja video otsene tajumine (mitte
  transkriptsioon), persistent mode Codexis ja Responses API-s.
  Preparedness: Critical küber, High bio/keemia ja enesearendus.
- **Tõenäoline:** GPT-6.1 Astra jäeti välja andmata (OpenAI inimene ütles
  selle avalikult välja) — perekonna sees on ka surnud harusid.
- Äpid: ChatGPT (Plus/Pro/Business/Edu/Enterprise), Codex, API, Azure, Bedrock.
- Pension: vana snapshoti pensionikuupäeva selles kontrollis algallikast
  ei leitud; ChatGPT-s asendas oktoobri versioon septembri oma sama nime
  all — nimi püsis, mudel vahetus. See on atlase jaoks hoiatus.

### Gemini 4 perekond — Google, USA

- **Fakt:** Argon 2026-09-30 (algul Fairwind küberkaitsjatele), Carbon
  2026-10-28, Hydrogen 2026-11-12 (tasuta Search ja Gemini app), Neon
  2026-11-18, Live ja Live Translate 2026-12-02.
- **Fakt:** Neon: 1M kontekst, 3 / 15 dollarit, cache 0,15. Hydrogen:
  1,50 / 7,50, asendas Gemini 3.8 Flash-i. Argon/Carbon promo 2 / 10
  kuni 30.11, siis 4 / 20.
- **Fakt:** Nimed on elemendid (Argon, Carbon, Hydrogen, Neon), mitte
  suurused. Neon asendas Argoni ja 3.1 Pro kadus valikust — pension
  toimub valiku eemaldamisega, mitte kuupäeva kuulutamisega.
- Äpid: Gemini app, Google Search AI Mode, AI Studio API, Antigravity,
  Workspace, Translate, Meet.

### Claude Fable / Mythos — Anthropic, USA

- **Fakt:** Fable 5 ja Mythos 5 tulid 2026-06-09, 5.1 2026-09-01,
  5.2 2026-11-09. Fable ja Mythos on sama alusmudel kahe kaitsekihi
  seadistusega: Fable kõigile küber/bio kaitsega, Mythos ainult
  kontrollitud organisatsioonidele (Cyber ja Life Sciences programmid).
- **Fakt:** 5.2: 1M kontekst, 128K väljund, 8 / 40 dollarit (5.1 oli
  10 / 50), fast mode 16 / 80, teadmiste piir juuni 2026.
- **Fakt:** Pension: 5.2 ei lähe pensionile enne 2027-11-09 tootja
  teatel. See on ainus selge pensionikuupäev selles kontrollis.
- **Teooria:** Kaks nime ühe mudeli jaoks on uus juurdepääsu vorm:
  mitte "avatud vs suletud", vaid "sama kaal, erinev luba". Atlases
  tuleb Fable/Mythos lugeda üheks mudeliks ja kaheks release'iks.

### Grok 4.x — xAI, USA

- **Fakt:** Grok 4 ja Heavy 2025-07-09, 4 Fast 2025-09, 4.1 2025-11-17,
  4.20 2026-03-10 (ka multi-agent variant), 4.3 kevad 2026 (docsis
  kuupäeva pole — algallikad ei klapi), 4.5 2026-07-16 (koos Cursoriga
  treenitud), 4.6 2026-08-12, 4.7 2026-09-21.
- **Fakt:** 4.7: kontekst 500 000, reasoning low–xhigh, teadmiste piir
  mai 2026. Grok 5 ei ole 14.12.2026 seisuga väljas; jaanuaris 2026
  öeldi, et treenib Colossus 2 peal.
- **Fakt:** Pension: algne Grok 4, 4 Fast, 4.1 Fast, Code Fast 1 ja
  Grok 3 läksid API-st maha 2026-05-15; vana ID kutsed vastab nüüd
  Grok 4.3. Vaikne asendus sama ID all.
- **Tõenäoline:** Docs kasutab nüüd nime SpaceXSI; firma nimi muutus
  pärast SpaceX ostu veebruaris 2026, mudeli nimi jäi.

### DeepSeek V4 — DeepSeek, Hiina

- **Fakt:** V4 Pro ja Flash 2026-04-24 preview, Flash stabiilne
  2026-07-31, Pro üldine 2026-08-13, V4.1-Flash-1017 2026-10-17.
- **Fakt:** V4-Pro 1,6 triljonit parameetrit kokku, 49B aktiivne;
  V4-Flash 284B / 13B aktiivne; MIT litsents, kaalud avalikud.
  V4.1-Flash: 552B selg + 196B Engram mälu, 1M kontekst.
- **Fakt:** Pension: vanad nimed `deepseek-chat` ja `deepseek-reasoner`
  kaotati 2026-07-24; V3 ja R1 API pension samal ajal.
- Huvitav omadus: Sparse Attention pikale kontekstile, Engram mälu
  eraldi parameetritena — mälu loetakse nüüd suuruse sisse, aga eraldi.

### Qwen3.8 ja Qwen4 — Alibaba, Hiina

- **Fakt:** Qwen3.8-Max üldine 2026-08-03, avatud 2,4T / 95B aktiivne
  kaalud augustis, 27B dense 2026-08-14. Qwen4-Max preview 2026-11-11
  (suletud), Qwen4-35B-A3B kaalud 2026-12-03, teade 2026-12-04.
- **Fakt:** Qwen4-35B-A3B: 35B põhi, umbes 3B aktiivne, pluss 20B
  n-gram embedding ja 2B MTP pea, kokku umbes 57B allalaadimist;
  1 048 576 kontekst, Apache 2.0, API 0,06 / 0,36 dollarit.
- **Fakt:** Nimi "35B" loeb ainult mõtlevat osa, mitte allalaadimist.
  Sama hoiatus nagu DeepSeek Engram: suuruse number vajab meetodit.
- Äpid: Qwen Cloud, Hugging Face, ModelScope, kohalik llama.cpp/Ollama.

### Kimi K3 — Moonshot AI, Hiina

- **Fakt:** K3 2026-07-16, kaalud 2026-07-27; 2,8 triljonit kokku,
  104B aktiivne, 16 eksperti 896-st tokeni kohta, 1M kontekst,
  natiivne MXFP4 4-bit kaalud. K3.1 Pro 2026-10-23, kaalud 2026-11-02.
- **Fakt:** Litsents ei ole puhas MIT: oma Kimi K3 litsents MaaS
  klausliga. "Open weights" ei tähenda üht litsentsi.
- Huvitav omadus: suurim avatud release oma ajal; küberandmed võeti
  enne K3.1 kaalude väljaandmist treeningust välja tootja teatel.

## Detsembri 2026 uued leiud (järjekorda lisatud)

**Fakt, loendusmeetod:** ühe release-tracker'i kinnitatud nimekiri
1.–11.12.2026: 18 release'i 8 tootjalt. Teine tracker loeb rohkem,
sest loeb ka väikeseid ja preview'sid. Mõlemad arvud on tõesed oma
meetodiga.

- Amazon Ergo 2026-12-01: Amazoni esimene avatud mudel, 1,1T / 55B
  aktiivne, 1M kontekst, oma litsents, Bedrock 1 / 3 dollarit.
- MiniMax M4 2026-12-03/04: 2,74T / 66B aktiivne, 1M kontekst,
  suletud, kaalud lubatud hiljem — lubadus ei ole release.
- Prelude 9B 2026-12-02 (OpenEuroLLM): kogu treening avalik Apache 2.0.
- Bienenelfe-Mini 2026-12-12 (Aleph Alpha): inglise-saksa reasoning,
  11,9B / 0,65B aktiivne, avatud.
- ZAYA1.5-8B-Diffusion 2026-12-10 (Zyphra): diffusion-tekst avatud.
- Muse Ember 1.1 2026-12-07/08 (Meta): API, tasuta kuni 15.12.

## Kuumad leiud

1. **Fakt:** Kõik seitse kahtlusalust nime on päris ja igaüks on
   perekond. Miks oluline: atlase ühik ei saa olla nimi, peab olema
   snapshot + API ID + kuupäev.
2. **Fakt:** Sama nimi, teine mudel: GPT-6 Sol oktoobris asendas
   septembri oma; Grok vana ID vastab nüüd 4.3. Miks oluline: pension
   võib olla nähtamatu, kui jälgida ainult nime.
3. **Fakt:** Fable/Mythos on üks mudel kahe loaga. **Teooria:** see
   vorm levib — juurdepääsu müüakse kaitsekihi, mitte kaalu kaupa.
4. **Fakt:** Suuruse number petab ilma meetodita: Qwen4 "35B" on 57B
   allalaadimist, DeepSeek loeb mälu eraldi. Miks oluline: iga
   parameetrite arv atlases vajab rida "mida loeti".
5. **Fakt:** Avatud tipp on triljonites: Kimi K3 2,8T, Qwen3.8 2,4T,
   DeepSeek V4-Pro 1,6T, Amazon Ergo 1,1T — kõik 1M kontekstiga.
   Suletud tipp parameetreid ei ütle üldse.

## Allikad

- OpenAI GPT-6.3 Astra: https://openai.com/index/introducing-gpt-6-3-astra/
- OpenAI mudelileht: https://developers.openai.com/api/docs/models/gpt-6.3-astra?utm_source=justtools&utm_medium=tool_detail&utm_campaign=outbound
- Google Gemini 4 Neon: https://blog.google/innovation-and-ai/models-and-research/gemini-models/introducing-gemini-4-neon/?hl=en
- Google novembri kokkuvõte: https://blog.google/innovation-and-ai/technology/ai/google-ai-updates-november-2026/
- Claude Fable/Mythos 5.2 ülevaade: https://siliconpost.tech/articles/anthropic-claude-fable-5-2-mythos-5-2/
- Fable/Mythos/Opus võrdlus algdokumentidest: https://nhimg.org/claude-fable-vs-mythos-vs-opus
- Grok nimekiri xAI docsist: https://themodelpress.com/explainers/grok-models-list
- Hiina laborid alglehtedelt: https://safeguard.sh/resources/blog/chinese-ai-labs-deepseek-qwen-kimi-releases-and-stated-direction
- Avatud kaalud dets 2026: https://wiki.kevinliu.studio/wiki/tools/open-weights-models
- Qwen4-35B-A3B: https://freshsynapse.com/articles/qwen4-35b-a3b-open-weight-release-2026-12-06/
- Detsembri release'id: https://beevr.ai/blog/ai-model-releases-december-2026
- GPT-6 perekond: https://jc-aiwiki.pages.dev/ai-industry-research/gpt-6-astra-sol-luna
