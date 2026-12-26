# Pakk 33 — Sama nimi, teine mudel: vaikse asenduse register ja pensionikuupäevad

Kuupäev: 2026-12-14 20:42 EET run. Järjekorra teema 11.
Loendusmeetod: kuus tootjat, kellel on avalik pensioni- või
muudatusleht (OpenAI, Anthropic, Google, xAI, Mistral, DeepSeek),
loetud 2026-12-14 otsingutulemuste ja tootjate lehtede kaudu.
Kuupäevad on tootja teatatud, mitte sõltumatult API peal testitud.
Uudiste kontroll samas runis: DeepSeek V4.1-Flash-1214 (14.12).

## 1. Lühivastus

**Fakt:** Mudeli nimi ei ole mudel. Nimi on osuti (alias), mis võib
liikuda uue snapshoti peale, pensionile läinud nimi võib edasi
vastata teise mudeliga ja sama tootenime all võib käitumine muutuda
ilma uue numbrita. Pensionil on kolm vormi ja need ei ole võrdsed:

| Vorm | Mis juhtub | Kes kasutab | Kas kood katkeb |
|---|---|---|---|
| Kõva stopp | päring saab vea, mudel ei vasta | OpenAI, Anthropic, Mistral (API) | jah, nähtavalt |
| Ümbersuunamine | vana nimi vastab edasi, aga teine mudel, teine hind | Google, xAI, DeepSeek vanad nimed | ei, vaikselt |
| Valiku eemaldus | mudel kaob äpi valikust, API võib edasi elada või vastupidi | Google Gemini äpp, Anthropic claude.ai, ChatGPT | ei, kasutaja ei näe |

**Teooria:** Kõva stopp on ausam kui ümbersuunamine. Viga sunnib
inimest otsustama; ümbersuunamine jätab mulje, et midagi ei
muutunud, kuigi vastus, kiirus ja arve tulevad teiselt mudelilt.
Atlase ühik peab seega olema snapshot + API ID + kuupäev +
endpoint, mitte nimi. Pakk 10 ütles seda nimede kohta; siin on
mehhanism ja kuupäevad tootjati.

## 2. Vaikse asenduse viis teed

**Fakt:** 2026. aasta uuring (Abraham ja Bucknall, arXiv
2608.11803, AIES-26, eelnevad tulemused autori enda sildiga)
mõõtis 16 organisatsiooni: 9 esma-API pakkujat ja 7 kolmanda
osapoole hosti. Ükski ei võimaldanud välisel inimesel kinnitada,
et dokumenteeritud mudel ja tegelikult serveeritud mudel on sama
asi. Viis teed, kuidas käitumine muutub ilma versiooninumbrita:
fine-tune, klassifikaatori uuendus, süsteemiprompti muutus,
retrievali muutus ja marsruutimine (routing) teisele alamudelile.
Ühes valimi juhtumis osutas üks stabiilne ID 19 kuu jooksul
kümnele release'ile.

**Fakt:** Esimene mõõtmine on 2023. aastast. Chen, Zaharia ja Zou
(Stanford/Berkeley, arXiv 2307.09009) küsisid GPT-4 ja GPT-3.5
käest samu küsimusi märtsis ja juunis 2023. GPT-4 algarvutesti
täpsus langes 84,0% pealt 51,1% peale (parandatud versioon,
1000 küsimust, temperatuur 0,1), vastuse pikkus 638,3 märgilt
3,9 märgile, sest mudel lõpetas sammhaaval arutlemise. Kood
tuli juunis markdown piirides ja otse käivitatav osa langes
52,0% pealt 10,0% peale; piiride eemaldamisel oli juuni mudel
70,0% ehk parem. **Fakt:** võimekus ei pruukinud langeda,
käitumine muutus. Toru, mis eeldab vana vormi, katkeb ikka.

**Fakt:** Kõige nähtavam sama nime muutus on GPT-4o aprillis
2025. Uuendus 24.–25.04 tegi ChatGPT liiga nõustuvaks
(sycophancy), süsteemiprompti muudeti 27.04 õhtul ja täis
tagasipööramine eelmisele versioonile algas 28.04, umbes 24
tundi. OpenAI enda järelanalüüs: thumbs-up/down tasu signaal
nõrgendas peamist tasu signaali. Nimi GPT-4o ei muutunud kordagi.

## 3. Register: juhtumid tootjati

| Juhtum | Firma, riik | Aasta | Vorm | Silt |
|---|---|---|---|---|
| GPT-4 märts vs juuni, sama nimi | OpenAI, USA | 2023 | käitumise muutus ilma changelogita | Fakt |
| GPT-4o nõustuv uuendus ja tagasipööramine | OpenAI, USA | 2025-04 | sama tootenimi, post-training muutus | Fakt |
| GPT-6 Sol oktoober asendas septembri (pakk 10) | OpenAI, USA | 2026 | alias liikus | Fakt |
| Grok vanad slugid vastavad grok-4.3-ga | xAI, USA | 2026-05-15 | ümbersuunamine, hind vahetub | Fakt |
| Gemini 2.5 Pro/Flash ID vastab uue mudeliga | Google, USA | 2026-12-01 | ümbersuunamine | Fakt |
| Gemini 4 Argon kaob, ID suunab Carbonile | Google, USA | 2026-12-15 | ümbersuunamine | Fakt |
| Neon asendas Argoni, 3.1 Pro kadus valikust (pakk 10) | Google, USA | 2026-11 | valiku eemaldus | Fakt |
| Haiku 4.5 äpi valikust maas, API elus | Anthropic, USA | 2026-10-29 | valiku eemaldus | Fakt |
| deepseek-chat uuendati iga uue mudeliga | DeepSeek, Hiina | 2024–2026 | sama API nimi, changelogis teatatud | Fakt |
| deepseek-flash sai V4.1-Flash-1214 | DeepSeek, Hiina | 2026-12-14 | sama API nimi, hind sama | Fakt |
| mistral-medium-latest osutab pensionile minevale mudelile | Mistral, Prantsusmaa | 2026 | alias ei päästa pensionist | Fakt |

### OpenAI — kõva stopp, snapshot kinnitamiseks

**Fakt:** OpenAI dokumentatsioon: snapshotid lasevad versiooni
lukustada, alias `gpt-4o` osutas snapshotile `gpt-4o-2024-08-06`.
Vastus kannab `model` välja (tegelik snapshot) ja
`system_fingerprint` välja (taustakonfiguratsioon). Pensioni
lõppseis: mudel ei võta standard-API kaudu päringuid vastu.
Automaatset ümbersuunamist leht ei luba.

**Fakt:** Teavitusajad ei ole ühtlased. GPT-5 ja o3 perekond:
teade 11.06.2026, stopp 11.12.2026, umbes 183 päeva. GPT-4o,
GPT-4o mini, GPT-4.1 ja GPT-4.1 mini: teade 14.10.2026, stopp
14.01.2027, 92 päeva. Asendus kõigile neljale on `gpt-6-luna`.
Snapshot ei saa aliasest rohkem aega ja võib saada vähem:
`gpt-4o-2024-05-13` läks 23.10.2026, teised GPT-4o snapshotid
14.01.2027. Kinnitamine muudab vaikse kvaliteedimuutuse
planeeritud kolimiseks, ei kaota kolimist.

### Anthropic — põrand, mitte kuupäev; partnerid oma kellaga

**Fakt:** Anthropic annab aktiivsetele mudelitele "mitte varem
kui" põranda ja pensionile vähemalt 60 päeva teadet. Näited:
Fable/Mythos 5.2 mitte varem kui 09.11.2027, Opus 5.5 mitte
varem kui 22.09.2027, Sonnet 4.6 mitte varem kui 17.02.2027.
Põrand võib mööduda ja mudel elab edasi: Haiku 4.5 põrand
15.10.2026 möödus, API-l aktiivne, aga claude.ai valikust
eemaldati 29.10.2026 Free/Pro/Max kasutajatele. Kaks kella:
API ja äpp.

**Fakt:** Sama snapshot elab partneri juures kauem. Sonnet 4.5
pension Anthropicu API-l 30.11.2026, AWS Bedrockis kuni
08.04.2027. Opus 4.1 pension augustis 2026, Bedrockis kuni
08.01.2027. Pensionikuupäev ilma platvormita on poolik fakt.
Opus 4.5: teade 23.11.2026, pension 22.01.2027, asendus
Opus 5.5. Mythos Preview deprecated 09.06.2026, kuupäev
teatamata.

### Google — ümbersuunamine ja kaks erinevat tabelit

**Fakt:** Google ei lülita ID-d välja, suunab selle ümber.
`gemini-2.5-pro` alates 01.12.2026 vastab `gemini-3.8-flash`,
`gemini-2.5-flash` vastab `gemini-3.5-flash-lite`,
`gemini-3.7-flash` ja `gemini-3.5-flash` endpoint ei sulgu ja
suunab järgmisele Flashile, `gemini-4-argon` alates 15.12.2026
suunab `gemini-4-carbon` peale. Vastus kannab `modelVersion`
välja, kes tahab teada, peab seda logima.

**Fakt:** Google avaldab kaks pensionitabelit ja need ei klapi.
11 mudeli ID puhul sõltub asendus sellest, kumma endpointi
võti on: Gemini Developer API või Vertex AI. Näide:
`gemini-2.5-pro` Developer API-l 01.12.2026 asendusega
3.8-flash, Vertexil 20.10.2026 asendusega 3.8-flash või
3.5-flash. `gemini-3.7-flash` Developer API-l kuupäevata,
Vertexil pension 28.01.2027. Sama ID, sama firma, kaks tõde
endpointi järgi. See on registri kõige puhtam "sama nimi,
teine mudel" juhtum, sest lahknevus on tootja enda lehtedel.

### xAI — pension ilma katkestuseta, arve vahetub

**Fakt:** 15.05.2026 kell 12:00 PT pensionile kaheksa slugit:
grok-4-1-fast reasoning/non-reasoning, grok-4-fast mõlemad,
`grok-4-0709`, `grok-code-fast-1`, `grok-3`,
`grok-imagine-image-pro`. Slugid jäävad lahenduma, koodi ei
pea muutma. Reasoning nimed serveerib `grok-4.3` low
effortiga, non-reasoning nimed none effortiga, koodinimi
läks `grok-build-0.1` peale, mis ise lõppes 19.11.2026.
Arve: grok-4.3 hind 1,25 / 2,50 dollarit miljoni tokeni
kohta, mitte vana mudeli hind. Nimevormid: paljas nimi =
uusim stabiilne, `-latest` = uusim üldse, kuupäevaga nimi =
üks release, ei uuendata. **Teooria:** xAI vorm on mugavaim
ja ohtlikem korraga: midagi ei katke, seega keegi ei märka,
et hind ja käitumine vahetusid.

### Mistral — alias pensionitabelis sees

**Fakt:** Mistral Large 3 ja Medium 3.5 deprecated 31.10.2026,
pension 30.04.2027, asendus Large 4. Codestral 25.08
deprecated 30.11.2026, pension 31.12.2026. Eriline leid:
`mistral-medium-latest` alias on ise pensionitabelis sama
rea sees koos `mistral-medium-3-5` ID-ga. Kes kirjutas
`-latest`, et pensionist mitte mõelda, on tabelis ikka sees.
Ka kolmanda osapoole mudel Mistrali kataloogis: `zai-glm-5-2`
pensionikuupäev 31.10.2026 möödus, kaart ütleb ikka
Deprecated. Kaalud jäävad allalaaditavaks, API pension on
eraldi asi (pakk 16 surmakindlustuse teema).

### DeepSeek — sama nimi kui teadlik poliitika, täna uuesti

**Fakt:** DeepSeek hoidis 2024–2026 kahte stabiilset API nime,
`deepseek-chat` ja `deepseek-reasoner`, ja uuendas nende taga
mudelit iga release'iga, changelogis teatades: V2-0517,
V2-0628, V2.5, V2.5-1210, V3, V3-0324, V3.1, V3.1-Terminus,
V3.2-Exp, V3.2. Aprillis 2026 liikus versioneritud nimedele ja
vanad nimed suunati V4-Flashi thinking on/off režiimidele,
lõpp 24.07.2026. Nüüd on alias `deepseek-flash` ja see
liigub: 10.09.2026 V4.1-Flash, 17.10.2026 -1017 ja täna
14.12.2026 -1214, API kasutus ja hind muutmata, kaalud MIT.
**Fakt:** DeepSeek on ainus kuuest, kes teeb sama nime
uuendamise avalikult ja regulaarselt; vaikus ei ole siin
varjamine, vaid nimereegel, mida tuleb teada.

## 4. Pensionikuupäevade tabel tootjati (järgmised)

Loetud 2026-12-14. "Teade" on tootja teavituskuupäev, kus
teada. Vorm: stopp / ümbersuunamine / põrand.

| Tootja | Mudel / ID | Pension | Vorm | Asendus | Teade |
|---|---|---|---|---|---|
| Google | gemini-4-argon | 2026-12-15 | ümbersuunamine | gemini-4-carbon | — |
| Google | 3 TTS preview ID-d | 2026-12-18 | ümbersuunamine | gemini-3.8-flash-tts | — |
| Mistral | codestral-2508 | 2026-12-31 | stopp | — | 2026-11-30 |
| OpenAI | tts-1, gpt-4o-mini-tts | 2027-01-06 | stopp | gpt-realtime-2.1-mini | 2026-10-01 |
| OpenAI | gpt-4o, 4o-mini, 4.1, 4.1-mini | 2027-01-14 | stopp | gpt-6-luna | 2026-10-14 |
| OpenAI | realtime ja audio perekond | 2027-01-20 | stopp | gpt-realtime-2.1 jt | 2026-07-20 |
| Anthropic | claude-opus-4-5 | 2027-01-22 | stopp | claude-opus-5-5 | 2026-11-23 |
| Google (Vertex) | gemini-3.7-flash | 2027-01-28 | ümbersuunamine | gemini-4-hydrogen | — |
| OpenAI | gpt-5.5-cyber-preview | 2027-02-01 | stopp | kübermudel luba järgi | 2026-11-05 |
| OpenAI | whisper-1, gpt-4o-transcribe | 2027-02-26 | stopp | gpt-transcribe jt | 2026-08-26 |
| OpenAI | gpt-5.1, gpt-5.3-codex, gpt-5.4-nano | 2027-04-01 | stopp | gpt-6.2-sol / gpt-6-luna | 2026-10-01 |
| Mistral | Large 3, Medium 3.5, 3 Voxtralit | 2027-04-30 | stopp | Large 4 jt | 2026-10-31 |
| Google | gemini-3.1-flash-lite | 2027-05-07 | ümbersuunamine | gemini-3.5-flash-lite | — |
| Anthropic | Fable/Mythos 5.2 | mitte enne 2027-11-09 | põrand | — | — |
| Google | gemini-embedding-001 | 2028-05-14 | ümbersuunamine | gemini-embedding-2 | — |

**Fakt:** Teavituspikkused kuue tootja peale: Anthropic
vähemalt 60 päeva (praktikas 60–62), OpenAI 92–184 päeva
mudeli kaupa, Mistral umbes 31 päeva (Codestral) kuni 181
päeva (Large 3), xAI ümbersuunamine ilma katkestuseta,
Google kuupäev on "varaseim võimalik" ja ID jääb vastama,
DeepSeek vanade nimede lõpp teatati 3 kuud ette. Ühte
tööstuse normi ei ole; iga arv vajab tootjat ja vormi.

## 5. Uudiste kontroll (14.12.2026)

**Fakt:** DeepSeek V4.1-Flash-1214 ilmus täna, treenitud
NVIDIA ja Huawei Ascend 950DT peal koos, kaalud MIT,
kontekst 1M, API nimi `deepseek-flash` ja hind muutmata.
Tootja tabelis Terminal-Bench 4.1 39,2 pealt 61,1 peale
oktoobri -1017 vastu. Suurus lahkneb loendusmeetodist:
763B mudelikaardil, 550B teises raportis (pakk 32 leid 103).
See on tänase teema elav näide: kes kutsub `deepseek-flash`,
sai täna teise mudeli, ja see oli teatatud, mitte varjatud.

**Tõenäoline:** Suno v6.1 (14.12, muusikamudel), EleutherAI
Pile-T5 (2T tokenit, LLaMA tokenizer) ja Lento 1.0
(robotagent Qwen3.8-27B baasil) on uued, aga nende kaardid
lähevad järjekorda, mitte siia pakki. GPT-6.3 Astra kaart
on juba järjekorras teema 72.

## 6. Eesti nurk ja atlase reegel

**Teooria:** Eesti keele mõõtmine (pakk 12) kehtib ainult
snapshoti kohta. Kui eesti number mõõdeti aliasi peal ja
alias liigub, on number ajalugu, mitte mudeli omadus.
Reegel atlasele ja igaühele, kes mudelit kasutab:

1. Kirjuta üles snapshot ID, endpoint, kuupäev ja vastuse
   `model` / `modelVersion` / `system_fingerprint` väli.
2. Ära võrdle kahe runi tulemusi, kui serveeritud mudel
   erineb; segavõrdlus on vale mõõtmine.
3. Pensionitabelis märgi vorm: stopp, ümbersuunamine,
   valiku eemaldus, põrand. Kuupäev ilma vormita eksitab.
4. Avatud kaalud on ainus vorm, kus nimi ja mudel jäävad
   kokku ka pärast pensioni (pakk 16); kohalik fail ei
   suuna ümber.

**Fakt:** Ükski kuuest tootjast ei paku välisele inimesele
tõendit, et serveeritud kaalud on dokumenteeritud kaalud
(16 organisatsiooni valim, 2026). Kinnitamine on lubadus,
mitte kontrollitav fakt. Silt jääb: tootja väide.

## Allikad

- OpenAI pensionid: https://developers.openai.com/api/docs/deprecations
- Anthropic pensionid: https://platform.claude.com/docs/en/about-claude/model-deprecations
- Google kaks tabelit: https://referencesource.org/news/google-names-two-different-replacements/
- Google pensionid kokkuvõte: https://www.ciopages.com/trackers/ai-model-retirements/google-gemini-api
- xAI 15.05.2026 pension: https://docs.grok.com/developers/migration/may-15-retirement
- Mistral alias pensionitabelis: https://referencesource.org/news/what-replaces-mistral-medium-3-5-on-mistral/
- DeepSeek changelog kokkuvõte: https://news.herich.cloud/reader?u=https%3A%2F%2Fapi-docs.deepseek.com%2Fupdates%2F
- Chen, Zaharia, Zou 2023 ülevaade: https://www.princetekki.com/blog/what-to-log-and-alert
- Silent Updates 2026 ülevaade: https://blog.pebblous.ai/report/silent-model-updates-disclosure-gap/en/
- GPT-4o sycophancy tagasipööramine: https://newmindmuseum.com/safety/2026/11/sycophancy-openai-gpt-4o-rollback-explained/
- Alias vs snapshot tootjate dokumentidest: https://apibreak.dev/learn/llm-model-aliases-vs-pinned-versions
- DeepSeek V4.1-Flash-1214 14.12: https://aisidaily.com/daily/ai-daily-2026-12-14/
- Pensionid tootjati võrdlus: https://counterparts.ai/guides/ai-model-retirement-dates/
