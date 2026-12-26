# Pakk 126 — Pensionivormide audit: ümbersuunamine jõustus, -latest ei liikunud, põrand ei ole kuupäev

Kuupäev: 2026-12-17 18:27 EET. Järjekorra teema 104 (pakist 33)
koos uudiste kontrolliga (teema 13). Teema sõnastus oli "3 kuu
pärast"; audit tehakse varakult, sest üks pakis 33 ennustatud
kuupäev — Google Argon ümbersuunamine 15.12 — on vahepeal
kätte jõudnud ja teine, OpenAI fine-tuningi sulgemine 15.12,
juhtus samal päeval. Kolme kuu kordus jääb järjekorda uue
teemana, sest jaanuari pensionid (GPT-4o 14.01, Opus 4.5
22.01) ei ole veel toimunud.

## Loendusmeetod

Kuus tootjat pakist 33 (OpenAI, Anthropic, Google, xAI, Mistral,
DeepSeek), seis loetud 2026-12-17 tootjate pensionilehtede ja
nende 02.–15.12 lugemiste kaudu. Vormid loendatakse eraldi:
kõva stopp, ümbersuunamine, valiku eemaldus, põrand
("mitte varem kui"). API peal otse testitud ei ole; iga väide
on tootja teade või selle lugemine kuupäevaga. Päevade arv on
kalendripäevade vahe.

## Vastus lühidalt

| Küsimus teemast 104 | Seis 17.12.2026 | Silt |
|---|---|---|
| Kas Google ümbersuunamine ikka vastab | Jah: `gemini-4-argon` vastab alates 15.12 Carboniga, sama hind 4/20 USD, AI Studio valikust maas, uued projektid Argoni kutsuda ei saa | Fakt |
| Kas xAI slugid ikka vastavad | Jah: 8 slugit 15.05.2026 pensionilt suunavad grok-4.3 peale (reasoning low, non-reasoning none), hind 1,25/2,50; kaks erandit on ise edasi pensionile läinud (grok-build-0.1 lõppes 19.11, imagine-quality 02.11) | Fakt |
| Kas Mistral -latest liikus Large 4 peale | Osaliselt: `mistral-large-latest` liikus Large 4 peale 05.11.2026; `mistral-medium-latest` ja `codestral-latest` on ikka pensionitabelis, pension 30.04.2027 ja 31.12.2026 | Fakt |
| Anthropic põrandate möödumine | Haiku 4.5 põrand 15.10.2026 möödus 63 päeva tagasi, mudel on API-l aktiivne, pensioniteadet ei ole; Opus 4.5 sai teate 23.11, pension 22.01.2027 (60 päeva), asendus Opus 5.5 | Fakt |

**Teooria:** Kolm päeva pärast pakki 33 on pilt sama, aga kaks
vormi on nüüd toimunud sündmusena kirjas, mitte ainult tabelis:
ümbersuunamine (Google, 15.12) ja kõva stopp koos teenuse
sulgemisega (OpenAI GPT-5/o3 11.12, fine-tuning 15.12).
Pension ei ole kuupäev, vaid vorm + platvorm + see, kas nimi
jääb vastama.

## Google: ümbersuunamine toimus, hind sama, tokenid teised

**Fakt:** Google teatas 01.12.2026, et `gemini-4-argon`
deprecated; 15.12.2026 alates ei saa seda AI Studios valida ja
API päringud suunatakse automaatselt `gemini-4-carbon` peale
Carboni hindadega. Hinnad on samad: Standard 4 USD sisend /
20 USD väljund / 0,20 USD vahemälu miljoni tokeni kohta.
GitHub kinnitas 15.12, et Copilot võttis Argoni päev varem
valikust maha — valiku eemaldus ja ümbersuunamine samal
mudelil, kahel pinnal, ühe päeva vahega.

**Fakt:** Sama hind ei tähenda sama arvet. Google migratsiooni
juhis ütleb: tõsta `max_output_tokens` vähemalt 32 768 peale ja
pikenda timeoute, sest Carbon kulutab vooru kohta rohkem
mõtlemistokeneid; `temperature`, `top_p`, `top_k` jäetakse
Gemini 4 peal arvestamata. Contributor Tier õigus
ümbersuunamise kaudu kaasa ei tule. Uued projektid
`gemini-4-argon` kutsuda ei saa — ümbersuunamine kehtib ainult
olemasolevatele projektidele.

**Teooria:** Ümbersuunamise hind on tokeniarvus, mitte
tokenihinnas. Register vajab välja "asendusmudeli
tokenikulu suhe", muidu näeb sama hind välja nagu muutuseta
üleminek.

## OpenAI: kõva stopp toimus, fine-tuning suleti enne aega

**Fakt:** 11.12.2026 läksid API-st maha kuus perekonda:
`gpt-5`, `gpt-5-mini`, `gpt-5-nano`, `gpt-5-pro`, `o3`,
`o3-pro`, koos dateeritud snapshotidega; teade 11.06.2026,
183 päeva. Asendused: gpt-6.2-sol, gpt-6.1-terra, gpt-6-luna,
Pro mudelitel gpt-6.2-sol reasoning.mode pro. Fine-tuned
versioonid järgivad baasmudeli kuupäeva — oma treenitud mudel
ei ela baasist kauem.

**Fakt:** 15.12.2026 lõpetas OpenAI uute self-serve
fine-tuning tööde vastuvõtmise kõigile organisatsioonidele;
tähtaeg toodi 06.01.2027 pealt 15.12.2026 peale ette.
Fine-tuning tab, endpointid ja tööde ajalugu läksid maha;
olemasolevad fine-tuned mudelid vastavad edasi, kuni baas
pensionile läheb. See on neljas vorm pakkide 33 kolme kõrvale:
teenuse sulgemine, kus mudel elab, aga uut teha ei saa ja
ajalugu kaob.

**Tõenäoline:** Fine-tuningi sulgemine tõukab kohandamise
LoRA ja avatud kaalude poole (pakid 15, 45, 47), sest suletud
API fine-tune sureb koos baasiga, adapter failina elab edasi.

## Mistral: üks -latest liikus, kaks jäid pensionile

**Fakt:** `mistral-large-latest` liikus Large 4 peale
05.11.2026 (Large 4 kaalud 29.10.2026, umbes 1T parameetrit,
49B aktiivne, 1M kontekst, 0,70/2,10 USD). Aga
`mistral-medium-latest` osutab ikka Medium 3.5 peale
(`mistral-medium-3-5-26-04`, 128B, 256K), deprecated
31.10.2026, pension 30.04.2027, asendus Large 4.
`codestral-latest` on Codestral 25.08, deprecated 30.11.2026,
pension 31.12.2026, asendust nimetatud ei ole. Mistrali
elutsükli reegel teisejärgulise lugemise järgi: pensionil
mudeli päring kas saab 400 vea või läheb asendusele ja
arveldatakse asenduse hinnaga.

**Teooria:** -latest tähendab "perekonna uusim", mitte
"elus mudel". Kui perekond ise lõpetatakse, jääb alias
pensionile koos perekonnaga. Registri väli: aliase perekonna
staatus, mitte ainult aliase siht.

## Anthropic: põrand möödus, teadet ei tulnud; partneri kell erineb

**Fakt:** Anthropicu tabel 17.12 lugemisel: Fable 5.2 mitte
varem kui 09.11.2027, Opus 5.5 mitte varem kui 22.09.2027,
Opus 4.6 mitte varem kui 05.02.2027, Haiku 4.5 mitte varem
kui 15.10.2026 ja seis Active. Haiku 4.5 põrand möödus
63 päeva tagasi ilma pensioniteateta; claude.ai valikust
eemaldati ta 29.10.2026 (pakk 33), API elab. Opus 4.5:
teade 23.11.2026, pension 22.01.2027, 60 päeva, asendus
Opus 5.5, kehtib ka dateerimata nimele `claude-opus-4-5`.

**Fakt:** Partneri kell ei klapi tootja omaga. Microsoft
Foundry ajakava (uuendatud 18.11.2026) annab Haiku 4.5 ja
Opus 4.5 pensioniks 22.02.2027 — kuu hiljem kui Anthropicu
22.01 Opus 4.5 jaoks ja Haiku jaoks üldse ilma Anthropicu
teateta. Google Cloudis on Opus 4.5 pension samuti
22.01.2027, ainult olemasolevatele klientidele. Sama mudel,
kolm platvormi, kolm seisundit.

## xAI ja DeepSeek: slugid vastavad, ahel pikeneb

**Fakt:** xAI 15.05.2026 kaheksa slugit vastavad ikka:
kuus tekstinime grok-4.3 peale (hind 1,25/2,50, kontekst 1M),
`grok-code-fast-1` grok-build-0.1 peale, mis ise lõppes
19.11.2026 ilma nimetatud asenduseta, ja
`grok-imagine-image-pro` imagine-quality peale, mis
02.11.2026 asendus imagine-2.0-ga. Ümbersuunamise siht võib
ise pensionile minna; ahel vajab registris oma rida iga
lüli kohta, muidu osutab vana nimi tühjusse või kolmandale
mudelile.

**Fakt:** DeepSeek `deepseek-flash` liikus 14.12.2026
V4.1-Flash-1214 peale sama nime ja hinnaga (pakk 33); 17.12
seisuga uut liikumist ei leitud. Uudiste kontroll: 17.12
release'id (Gemini Titanium, Live 1/Duplex 1, Hydra 1 Flash,
raven-1, Nibbling, Unity Ontology, AutoFA, FLiTo) on juba
järjekorras teemadena 364–366, 388, 420, 427–429; uut
kaardiväärilist selle runi aknas ei lisandunud.

## Atlase reegel täiendus

1. Pensioni vormid on nüüd neli: kõva stopp, ümbersuunamine,
   valiku eemaldus, teenuse sulgemine; põrand on eraldi
   seisund, mitte vorm.
2. Iga ümbersuunamise juurde: siht, hind, tokenikulu suhe,
   kas kehtib uutele projektidele, sihi enda pension.
3. -latest aliase juurde perekonna staatus.
4. Platvorm iga kuupäeva juurde: tootja API, partner
   (Bedrock, Foundry, Vertex), äpp.
5. Fine-tune ja adapter: baasi pensionikuupäev on ka
   tuletise surmakuupäev suletud API-s; failina adapter
   elab edasi.

## Allikad

- Google Argon ümbersuunamine 15.12: https://releasebot.io/updates/google/gemini-api
- Argon/Carbon seis ja hind: https://www.aiblogly.com/models/gemini-4-argon
- Argon asendus algallika lugemisena: https://referencesource.org/news/what-replaces-gemini-4-argon-on-the-gemini-api/
- Mistral mudelite tabel: https://docs.mistral.ai/models
- Mistral aliaste seis 13.12: https://innfactory.ai/en/ai-models/mistral/
- xAI pensionijuhis: https://docs.grok.com/developers/migration/may-15-retirement
- xAI slugide seis 02.12: https://llmcutover.com/guides/grok-3-grok-4-fast-retired/
- Anthropic pensionid: https://platform.claude.com/docs/en/about-claude/model-deprecations
- Anthropic partnerite kellad: https://yardwork.dev/en/blog/ai-model-retirements
- OpenAI GPT-5/o3 stopp ja fine-tuning 15.12: https://growthengineer.ai/news/openai-shuts-gpt-5-and-o3-api-today-fine-tuning-ends-dec-15
- OpenAI kuupäevad 15.12 lugemisel: https://chatgpt.vi.ki/openai-api-shutdown-dates/history/6
- 17.12 uudised: https://ai.info/daily/2026-12-17
