# Pakk 227 — Claude Code auto mode serveriklassifikaator ja Gemini Transcribe 1

Kuupäev: 2026-12-20 21:27 EET. Järjekorra teema 150 (pakist 47) ja
18.12 uudis. Uudiste kontroll: 19.–20.12 lipulaevad (INTELLECT-4,
Muse Glimmer 1.5, Cascade-3, Helium, Decision 2, Anthropicu
eeltreeningu blokk) on juba pakkides 140–226; katmata jäi Claude
Code auto mode'i tähtaeg. Sildid: Fakt / Tõenäoline / Teooria.
Arvutused on märgitud sõnaga arvutusena.

## 1. Claude Code auto mode: kaitsekiht kolib serverisse, tagavaratee sureb

**Fakt:** Anthropic teatas 18.12.2026 changelogis, et alates
16.02.2027 kell 18:00 UTC ei tööta Claude Code auto mode enam
kliendi enda klassifikaatoriga. Auto mode on režiim, kus mudel
käivitab shell-käske ja võrgupäringuid ilma iga kord küsimata ja
klassifikaator vaatab riskantsed tegevused enne üle. Alates
versioonist 2.1.283 on see interaktiivse terminali ja VS Code
sessiooni vaikimisi algrežiim kõigil plaanidel, seega puudutab
tähtaeg ka kasutajaid, kes seda ise sisse ei lülitanud. Etteteatamine
on arvutusena 60 päeva teatest, 58 päeva tänasest.

**Fakt:** täna on kaks kontrolliteed. Serverikontroll reisib
sessiooni tavalise mudelipäringu sees: päis `anthropic-beta`
väärtusega `dangerous-tool-use-2026-09-03` ja keha väli
`safeguards` käivad paarina, otsus tuleb tagasi väljas
`safeguard_results` ja seotakse tegevusega `tool_use` ID kaudu.
Kliendikontroll on eraldi klassifikaatoripäring, vaikimisi Claude
Sonnet 5 peale, ja töötab tagavarana, kui serveri otsus ei jõua.
16.02.2027 sureb tagavara: `CLAUDE_CODE_AUTO_MODE_SERVER=0` ei
lülita serverikontrolli enam välja (versioonis 2.1.345+,
pilvesessioonidest väljas) ja klient oma päringuid enam ei saada.

| Asi | Kuni 16.02.2027 | Alates 16.02.2027 18:00 UTC |
|---|---|---|
| Kes riskantset tegevust vaatab | server, kliendi klassifikaator tagavarana | ainult server |
| Minimaalne Claude Code | vanemad versioonid tagavaraga | 2.1.345 |
| Sessioon ilma serverikontrollita | langeb oma klassifikaatorile | küsib luba või keeldub |
| Eraldi klassifikaatoripäringud | arveldatakse tokenitena API/Enterprise kontodel | ei saadeta |
| Mitte-Claude mudel värava taga | saab tagavara kasutada | automaatset kontrolli ei ole |

**Fakt:** minimaalsed versioonid on viis arvu neljas rühmas:
Claude Code 2.1.345, Claude Desktop 19.9903.1, Agent SDK
TypeScript 0.3.345 ja Python 0.2.192, GitHub Action `@v1` või
v1.0.298. Mõni seadistus vajab uuemat: värava või Foundry puhul,
kus mudelinimi sisaldab vanema mudeli ID-d, soovitatakse 2.1.348+
ja 2.1.347 vahele jätta. Uusim changelogis 20.12 seisuga oli
2.1.353 (18.12), seega põrand on juba praeguse versiooni taga —
probleem ei ole uuenduse puudumine, vaid kinnitatud vanad koopiad
CI piltides, runnerites ja skriptides.

**Fakt:** ebaõnnestumise vorm sõltub pinnast. Interaktiivses
terminalis sessioon jätkub, aga iga kontrollitav tegevus küsib luba;
lugemine ja enamik failimuudatusi töökataloogis lähevad ikka läbi.
Järelevalveta jooksud (`-p`, taustasessioonid, Desktop rutiinid,
Agent SDK vaikimisi) keelduvad tegevusest, sest vastajat ei ole.
Anthropic hoiatab, et osa tõrkeid tuleb ilma selge veateateta:
öine töö võib lõppeda tööd tegemata. Alternatiivid on Manual või
Accept edits režiim (ilma klassifikaatorita) ja skriptidele
`dontAsk` selgete lubamisreeglitega.

**Fakt:** värav (LLM gateway/proxy) on peamine põhjus, miks
serverikontroll sessioonini ei jõua: tundmatud päised ja väljad
visatakse ära. Läbi peavad minema neli elementi muutmata: beta
päis, `safeguards` väli, `safeguard_results` vastuses ja
`tool_use` ID-d. Bedrocki Converse API kontrolli ei toeta üldse,
InvokeModel või Mantle toetavad. `safeguards` väli kirjeldab
sessiooni (kaustateed, kasutajanimi, loareeglid, Git harud ja
remote'id) ja päring võib kasvada umbes 1 MB võrra: värav, mis
kehasid logib, logib ka selle. Platvormi/regiooni katvuse
nimekirja Anthropic avaldanud ei ole; ainus kindel kontroll on
`/status` rida "Auto mode server" enne ja pärast esimest käsku.

**Fakt:** raha pool liigub kasutaja kasuks. Kliendi
klassifikaatoripäringud lähevad tokeniarvesse API, pilve ja
Enterprise kontodel (Pro/Max/Ultra/Team teadet ei näe);
serverikontroll eraldi päringut ei tee. Data Studiosi arvutus
oletustega 200 kontrollitavat tegevust päevas, 8000 sisend- ja
100 väljundtokenit kontrolli kohta, Sonnet 5 hinnad 2/10 USD 1M
kohta: 3,40 USD arendaja päev, 71,40 USD kuu; 90 protsendi
vahemälu lugemisega 0,81 USD päev ja 16,97 USD kuu (vahemälu
kirjutamine välja jäetud, päris arve kõrgem). Kontroll: 200 x
(8000 x 2 + 100 x 10) / 1M = arvutusena 3,40 USD, peab paika.

**Teooria:** see on kaitsekihi pension samas vormis nagu mudeli
pension pakis 33, aga objekt on kontrollitee, mitte mudel.
Klassifikaator ise ei kao — kaob koht, kus ta jookseb, ja koos
sellega kasutaja võimalus kontrolli oma masinas hoida või
mitte-Claude mudeli peal kasutada. Register vajab kaitsekihile
välju: kontrolli asukoht (klient/server/värav), tagavaratee
olemasolu ja selle surmakuupäev, versioonipõrand, ebaõnnestumise
vorm pinna kaupa (küsimine versus keeldumine) ja kas kontroll
arveldatakse eraldi. Pakis 129 oli sisemine kaitsekiht ilma
versioonita 0/5 laboril; siin saab kaitsekiht esimest korda
versioonipõranda ja surmakuupäeva nagu mudel.

## 2. Gemini Transcribe 1 ja Live 1 kaart (järjekorra teema 150)

**Fakt:** Google avaldas 10.12.2026 kaks kõnetekstimudelit:
`gemini-transcribe-1` salvestustele ja `gemini-transcribe-live-1`
voogedastusele. Mõlemad asendavad 26.08.2026 GA saanud Gemini 3.5
Transcribe paari, release note'ide järgi drop-in vahetusena
mudelistringi muutes. Mudelikaardi järgi on mõlemad kohandatud
Gemini 3 Pro pealt, teadmiste piir jaanuar 2025, parameetrite arvu
ei avaldata.

| Väli | Transcribe 1 | Transcribe Live 1 |
|---|---|---|
| Firma / riik | Google, USA | Google, USA |
| Release | 10.12.2026 | 10.12.2026 |
| Tüüp | ASR, salvestus (batch) | ASR, voog |
| Keeled | kuni 93 | 88 |
| Maksimaalne heli | 8 tundi päringu kohta | sessioon kuni 10 minutit |
| Sõna ajatemplid | jah | ei |
| Kõnelejad | kuni 8, ainult kuni 15 min salvestusel | ei |
| Kohandatud sõnavara | kuni 1000 terminit | kuni 1000 terminit |
| Tokenipiirid | 1 048 576 sisse / 262 144 välja | 32 768 / 8192 |
| Hind | 1,25 / 7,50 USD 1M audio-/tekstitokeni kohta | 2,50 / 15,00 USD |
| Hind tunni kohta | umbes 0,19 USD | umbes 0,38 USD |
| Juurdepääs | Gemini API, AI Studio, tasuta aste olemas | Gemini Live API (WebSocket), tasuta aste |
| Eesti keel | `et-EE` nimekirjas, staatus Experimental | nimekirjas, staatus Experimental |

**Fakt:** tunnihind on Google'i enda hinnang 25 audiotokeni
sekundis ja 175 tekstitokeni minuti kohta pealt: arvutusena
90 000 x 1,25/1M + 10 500 x 7,50/1M = 0,191 USD tund, peab
paika. Eelkäija vastu: Transcribe 0,30 pealt 0,19 peale on
arvutusena -36,7 protsenti (Google ütleb -37), Live 0,54 pealt
0,38 peale arvutusena -29,6 protsenti. Voog maksab täpselt
kahekordset tokenihinda salvestuse vastu. Batch/Flex/Priority
allahindlust Transcribe 1 ei toeta: pikim fail maksab sama
minutihinda nagu lühike. 8 tunni salvestus on arvutusena umbes
1,54 USD, 1000 tundi umbes 192 USD.

**Fakt:** pealkirja number ja piir elavad eri kohtades nagu
pakis 221. 8 tundi kehtib transkriptsioonile, aga kõnelejate
eristamine ainult 15 minutile — arvutusena 3,1 protsenti
maksimaalsest pikkusest. Kes tahab 2 tunni koosolekul kõnelejaid,
lõikab faili 15 minuti tükkideks ja kaotab konteksti tükkide
vahel. Live sessioon on 10 minutit, ajatempleid ja kõnelejaid
voos ei ole. Keelearv lahkneb pindade vahel: Gemini API lehed
93/88, Google Cloud dokumentatsioon "üle 85" mõlemale.

**Fakt:** skoorid on Google'i avaldatud, sõltumatut kordust
11.12 seisuga ei olnud. Artificial Analysis mittevoo WER 2,2
protsenti eelkäija 2,6 vastu (arvutusena -0,4 punkti, -15,4
protsenti suhteliselt), Live voog WER 2,6 ja koht 3, Voice Arena
voos esikoht WER ja olemitäpsuse järgi. FLEURS 25 suurel keelel
19/25 ehk arvutusena 76 protsenti alla 5 protsendi WER/CER;
millised 6 üle piiri jäid ja kas eesti keel 25 seas oli, ei
öelda. Võrdlus Microsofti MAI Transcribe 2.5-ga (0,10 USD tund
piiratud aja hinnana, 65 keelt, WER 1,95) on eri kuupäevade
hetktõmmised ja Microsofti FLEURS võrdlus käib Google'i vana
mudeli vastu. OpenAI `whisper-1` ja `gpt-4o-transcribe` API
sulgemine 26.02.2027 on samas aknas: Whisperi API sureb, kaalud
jäävad.

**Fakt:** eesti keel on mõlema mudeli nimekirjas koodiga `et-EE`,
aga Google'i dokumentatsioon märgib staatuseks Experimental.
Eesti WER-i ei ole avaldatud; FLEURS eesti rida eraldi ei anta.
See on sama muster nagu pakis 189: nimi nimekirjas, number
puudub, staatus ütleb kvaliteedi kohta rohkem kui keelte arv.
Tasuta astmel kasutatakse sisu toodete parandamiseks, tasulisel
mitte; limiidid tasuta 30 päringut minutis ja 300 päevas
Transcribe 1 peal.

**Teooria:** kaks kaarti näitavad sama liikumist eri suundades.
Claude Code kaitsekiht kolib kliendist serverisse ja kasutaja
kaotab kontrollitee, aga võidab arve pealt. Transcribe kolib
kõnetuvastuse eraldi mudelilt Gemini perekonna sisse (kohandatud
Gemini 3 Pro pealt, tokeniarveldus, sama API) ja hind langeb
kolmandiku võrra, aga pikk fail ja kõnelejad ei kohtu ühes
päringus. Register vajab ASR kaardile välju: maksimaalne pikkus
funktsiooni kaupa (transkriptsioon / kõnelejad / ajatemplid),
keele staatus (toetatud versus experimental) ja arveldusühik
(token versus minut) koos teisendusoletusega.

## 3. Arvud koos loendusmeetodiga

- Claude Code versioonipõrandaid 5, rühmi 4 (loendus: Anthropicu
  18.12 teade Data Studiosi ja i10X kokkuvõttes, algallika
  dokumentatsioon kinnitab kuupäeva, kella ja 2.1.345 põranda).
- Värava läbilaskeelemente 4 (päis, safeguards, safeguard_results,
  tool_use ID; Anthropicu väravajuhend).
- Klassifikaatori hind 3,40 USD päev on Data Studiosi arvutus
  nimetatud oletustega, mitte Anthropicu mõõtmine.
- Transcribe keeli 93/88 Google'i API lehtedelt, Cloud
  dokumentatsioon "üle 85"; eesti keel nimekirjas Experimental
  staatusega, eesti WER avaldamata.
- Hinnad Google'i hinnakirjast 10.–11.12 seisuga teiste
  kokkuvõtete kaudu; tunnihind Google'i teisendusoletusega.

## Allikad

- Anthropic, Claude Code dokumentatsioon, auto mode
  klassifikaatori arveldus ja 16.02.2027 tähtaeg:
  https://code.claude.com/docs/en/auto-mode-classifier-billing
- Anthropic, värava ühilduvusjuhend:
  https://code.claude.com/docs/en/llm-gateway-protocol
- Anthropic, loarežiimid ja serveriklassifikaator:
  https://code.claude.com/docs/en/permission-modes
- Data Studios, Claude Code auto mode 16.02.2027 kokkuvõte:
  https://www.datastudios.org/post/claude-code-auto-mode-february-16-2027-update-server-side-checks
- i10X, tähtaja ja versioonide kokkuvõte:
  https://i10x.ai/news/claude-code-auto-mode-server-safety-checks-feb-16-2027-gateways
- Google DeepMind, Gemini Audio transkriptsioon:
  https://deepmind.google/models/gemini-audio/ai-transcription/
- Google, Gemini Transcribe 1 mudelikaart (PDF):
  https://storage.googleapis.com/deepmind-media/Model-Cards/Gemini-Transcribe-1-Model-Card.pdf
- Trustloud, Transcribe 1 hind ja võrdlus Google'i algallikatest
  11.12 seisuga: https://trustloud.com/gemini-transcribe-1/
- KoolitusAI, eesti keele Experimental staatus:
  http://koolitusai.ee/news/tehisaru-nadal-2026-12-07/
