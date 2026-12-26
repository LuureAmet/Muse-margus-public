# Pakk 222 — mudeli ümber olev kiht: token tellimusena, äpp vestlusest, panused ja loobumine, agendi kest

Kuupäev: 2026-12-20 17:42 EET run. Teema: järjekorra punkt 13
(uudiste kontroll). Uudiste kontroll: 19.–20.12 lipulaevad
(Glimmer 1.5, INTELLECT-4, Cascade-3, Helium, Anthropicu
eeltreeningu blokeering) on juba pakkides 140–221. Katmata
jäid neli asja mudeli ümber: Vercel Token Pass, Appy Pie
pluginad, panuste ja loobumise uuring ning Agent Plugins
1.1 koos Sprites 2.0-ga. Ükski ei ole uus mudel. Kõik neli
muudavad, mida mudeliga teha saab ja mis see maksab.

## Kaardid ühes tabelis

| Asi | Firma / riik | Kuupäev | Tüüp | Juurdepääs | Hind | Äpid |
|---|---|---|---|---|---|---|
| Token Pass | Vercel, USA | 18.12.2026 ümberhindamine | tellimus avatud kaalude mudelitele AI Gateway kaudu | Hobby ja Pro tiimid, Enterprise ei saa | 5 USD/kuu kuni 100 USD kasutus; Plus 20 USD kuni 200 | Claude Code, Codex, Cline, OpenCode, Pi, fx |
| Appy Pie pluginad | Appy Pie, India (Noida) | teade 07.12 ja uuesti 18.12.2026 | natiivse mobiiliäpi ehitus vestlusest | ChatGPT ja Claude plugin, oma konto ja krediidid | Free 100 krediiti üks kord; Basic 16, Platinum 60 USD/kuu | ChatGPT, Claude, Appy Pie Preview, Google Play, App Store |
| Beyond Confidence | Bao, Wang, Hare; Zürich | arXiv 16.12.2026 | panuste mõju loobumislävele, 4 mudelit | paper, koodi seis kontrollimata | — | otsustusmudelite ja kalibreerimise register |
| Agent Plugins 1.1 | Vercel algatus, TSC 6 firmat | 16.12.2026 | kaasaskantavad hooks'id skills+MCP kõrvale | avatud spetsifikatsioon, 14 klienti, hooks 5-s | tasuta | Codex, Copilot, Antigravity, Grok Build, Kiro |
| Sprites 2.0 | Fly.io, USA | GA 15.12.2026 | agendi Linuxi kast, checkpoint fork | ainult Virginia (iad), EU tingimusi veel ei ole | sekundihind, magav kast ainult külmhoiustamine | flyctl, SSH, HTTP API |

## 1. Token Pass: 20x on ühe mudeli arv, mitte tellimuse oma

**Fakt:** Vercel hindas Token Passi 18.12 ümber: 5 USD/kuu
tiimi kohta kuni 100 USD listihinnaga kasutust, Plus
20 USD kuni 200. Eelmine plaan maksis 30 USD ja uutele
klientidele enam ei müüda; vanad tellijad jäävad oma
plaani peale. Iga päring on Zero Data Retention, serveerib
kolmanda osapoole pakkuja Wafer. Enterprise tiimid
tellida ei saa.

**Fakt:** lubadus on üks ühine kott, mille suurus sõltub
mudelist. Featured nimekirjas on 8 mudeli ID-d 5 perekonnast:
Kimi K3 ja K3.1 Pro, GLM 5.3, GLM 5.3 Flash, DeepSeek
V4.1 Flash kolm snapshotti ja Amazon Ergo 1.0. Claude,
GPT ja Gemini nimekirjas ei ole. 5 USD eest saab GLM 5.3
kasutust 100 USD ehk 20x, DeepSeek V4.1 Flash 50 ehk 10x,
Kimi, Ergo ja GLM 5.3 Flash 25 ehk 5x. Pealkiri 20x kehtib
ainult ühel mudelil viiest perekonnast.

**Fakt:** Plus on kordaja järgi halvem, mitte parem:
20 USD eest 200/100/50 USD ehk 10x/5x/2,5x. Plus ostab
ainult ühe asja, viie tunni akna puudumise. Odaval astmel
on aken fikseeritud viis tundi esimesest päringust ja ühes
aknas tohib kulutada kuni 20 protsenti kuukotist kõigi
mudelite peale kokku. Arvutusena: kogu kott vajab vähemalt
viit akent, seega vähemalt umbes 20–25 tundi seinaaega
järjest kulutades. Kogu tiim, iga liige ja iga võti jagavad
sama kotti ja sama akent.

**Fakt:** piir jõuab kohale kahe eri veana. Token
Passi võtmega päringud peatuvad: 429 viie tunni piiril,
403 kuupiiril. Tavavõti langeb AI Gateway krediidi peale,
kui marsruutimine lubab. Kiired režiimid ning pildi, video,
heli ja embeddingu mudelid tellimusse ei kuulu. Vercel
võib featured nimekirja ja pakkujaid muuta või Token Passi
lõpetada kuu tasu pro-rata tagastusega: mudel, mille pärast
telliti, ei ole lepingu kestuseks tagatud.

**Teooria:** see on pakkide 100 ja 101 hinnaastmete järgmine
vorm: mitte tokenihind, vaid tempo hind. Odavaim dollar
maksab ootamisega ja aken on sama klass nagu paki 221
vaikimisi väli, leping elab väljas, mida pealkiri ei näita.
Register vajab tellimuse kaardile kordaja mudeli kaupa,
akna protsendi ja pikkuse, vea vormi piiril (stopp versus
edasiminek täishinnaga) ja nimekirja muutmise õiguse välju.
Eesti keel: featured mudelite eesti number on pakkides
59 ja 187 mõõtmata, tellimus seda ei muuda.

## 2. Appy Pie: sama launch kaks korda, krediit loendab äppi

**Fakt:** Appy Pie teatas ChatGPT ja Claude pluginatest
kaks korda: PRNewswire 07.12 ja uuesti 18.12.2026, 11 päeva
vahet, sama launch. See on sama kuupäevaviga nagu Pile-T5
pakis 127 ja Biohub pakis 221, aga siin tegi tootja ise
teise teate. Kataloog, mis loendab 18.12 release'iks,
loendab teate, mitte toodet.

**Fakt:** plugin ehitab vestlusest natiivse iOS ja Android
äpi koos oma serveri ja andmebaasiga, eelvaade brauseris
või Preview äpis, versiooniajalugu ja koodi juurdepääs
teise teate sõnul. Mõlemad pluginad jagavad sama Appy Pie
kontot ja krediidikotti: äpp, mis alustati ChatGPT-s,
jätkub Claude'is. Iga loomine, juhis ja jätkamine võtab
krediiti. Mudeli nime, mille peal ehitaja töötab, teadetes
ei ole.

**Fakt:** hind on krediidis ja äpi kohta, aga allikad
lahknevad. Free 100 krediiti üks kord, Basic 16 USD/kuu
(13 aastaarvel) 500 krediiti ja Google Play, Platinum
60 (50) 2000 krediiti ja mõlemad poed. Tootja enda mõõtmine
21 ehituse peal 28.10–17.11: esimese versiooni mediaan
39 krediiti, valmis äpp 51, 20 ehitust 21-st mahtus 100
tasuta krediidi sisse, suurim 159. Arvutusena: Basicu
500 krediiti on umbes 9,8 valmis äppi kuus mediaani järgi,
aga allalaadimiste piir on Basicul 50 ja Platinumil 200
kuus. Äpp, mis õnnestub, lööb piiri vastu enne krediiti.

**Fakt:** tootja leht ütleb ühe ülevaate sõnul, et üks
plaan katab kõik konto äpid; oktoobri-novembri ülevaated
kirjeldavad hinda äpi kohta. Poetasud on eraldi: Google
Play 25 USD üks kord, Apple 99 USD aastas. Arvutusena
esimene aasta Basic pluss Google 217 USD, Platinum pluss
mõlemad poed 844 USD kuuarvel. Brändingu eemaldamise
lisapakett maksab kaks korda plaani hinda.

**Teooria:** vestlus on siin jaotuskanal, mitte mudel:
Appy Pie toob oma ehitaja kahe rivaali äppi ja krediidikott
liigub kaasa, sama rivaali kanali vorm nagu pakis 203.
Register vajab plugina kaardile krediidi mediaani valmis
töö kohta, allalaadimise piiri, plaani ulatuse (konto
versus äpp) ja teate kuupäeva versus release kuupäeva
välju. Eesti keel: eesti juhise ja eesti äpiteksti katse
puudub, järjekorda 748.

## 3. Beyond Confidence: panused liigutavad läve, mitte teadmist

**Fakt:** Bao, Wang ja Hare (arXiv:2612.26552, 16.12)
tegid kolmeastmelise katse nelja mudeliga: GPT-5.2, Claude
Sonnet 5.5, DeepSeek-V3, Gemma 3 27B. Esmalt sunnitud
valik neutraalse ja panustega promptiga, siis neutraalne
vastus lukku, siis enesekindlus ja esita-või-loobu otsus.
Kõrgemad panused ei muutnud sunnitud valiku täpsust,
enesekindlust liigutasid nõrgalt ja ebaühtlaselt, aga
loobumist tõstsid järjekindlalt ka siis, kui enesekindlus
hoiti konstantsena.

**Fakt:** ettevaatus ei maksnud. Rangem esituslävi ei
parandanud täpsust ega enesekindluse eristust ja harva
aitas lineaarse kasulikkuse mõttes. Oodatud väärtuse
arvutuse prompt ja natiivne reasoning nõrgendasid või
kaotasid kõrge panuse ettevaatuse, eriti kui tagajärjed
olid arvudes, mitte sõnades. Autorite tõlgendus: otsene
reasoninguta ettevaatus on heuristiline vastus panuse
vihjele, mitte stabiilne riskieelistus ega joonduspiirang.

**Teooria:** see lõikab otsustusmudelite registri kaheks
väljaks, mis pakkides 36, 174 ja 188 veel koos olid:
enesekindlus ja loobumislävi on eri arvud ja prompti
panuse sõnastus liigutab teist ilma esimest liigutamata.
Kalibreeritud tõenäosus pluss selge otsustusreegel on
autorite retsept; Jev ja Clef stiilis mudel, mis annab
tõenäosuse ilma läveta, jätab läve prompti hooleks.
Register vajab loobumise määra panuse taseme kaupa ja
reasoningu sees/väljas välju. Eesti keel: katse keeled
paperi kokkuvõttes nimetamata, eesti kordus järjekorda 749.

## 4. Agent Plugins 1.1 ja Sprites 2.0: kest standardiseerub, kast ainult Virginias

**Fakt:** Agent Plugins 1.1 (16.12) lisab kaasaskantavad
hooks'id: üks plugin kannab skills'id, MCP seadistuse ja
nüüd hooks.json käivitajad viie elutsükli sündmuse peal
(SessionStart, UserPromptSubmit, PreToolUse, PostToolUse,
Stop) ja kuue tööriistaprofiiliga (mcp, shell, file.read,
file.modify, web.fetch, web.search), mis normaliseerivad
klientide eri tööriistavormid. Ühilduvaid kliente on
tootja loendusel 14, augusti viielt kasvanud, aga hooks'e
toetavad stardis viis: ChatGPT ja Codex, GitHub Copilot,
Google Antigravity, Grok Build, Kiro. Arvutusena 5/14 ehk
35,7 protsenti. Google DeepMind liitus juhtkomiteega
Amazoni, Microsofti, OpenAI, SpaceXSI ja Verceli kõrvale.
Anthropic ja Claude Code puuduvad mõlemast, komiteest ja
klientide nimekirjast.

**Fakt:** spetsifikatsioon jätab kaks asja lahti: vea
korral fail-open versus fail-closed on kliendi otsus ja
lubatud handlerid jooksevad paralleelselt ilma järjekorra
tagatiseta. Tööriistaprofiilid ei kanna MCP serveri nime
ega faili sisu. Kontroll, mis ühes kliendis blokeerib,
võib teises läbi lasta sama plugina peal.

**Fakt:** Fly.io Sprites 2.0 (GA 15.12) on ümber ehitatud
agendi Linuxi kast: checkpoint fork kuni 10 000 elavat
koopia, sügavus 8 esivanemat, 100 checkpointi kasti kohta,
fork kopeerib ketta, mitte mälu. Vaikimisi 8 CPU, 8 GB
RAM, 100 GB ketas, kuni 16 vCPU ja 32 GB, kestv ketas
kuni 1 TB. Hind sekundis ilma miinimumita: 0,0385 USD
CPU-tund, 0,021875 GB-tund, kuum vahemälu 0,50 ja külm
0,02 USD GiB-kuu. Arvutusena: magav 10 GiB kast maksab
0,20 USD kuus; kerge agent (pool CPU-d, 2 GB, 10 GiB)
umbes 0,07 USD tund ärkvel, viis tundi päevas umbes
10,50 USD kuus ülevaate arvutusel. Üle 16 GB mälu
arveldatakse tellitu, mitte kasutatu järgi ja suspend
ei tööta. Exec käsk peatub vaikimisi 30 sekundi peal,
kuni 10 minutit.

**Fakt:** Sprites 2 jookseb ainult Virginias (iad), EU
regiooni, SOC 2 katvust ja EU andmetöötluse tingimusi
veel ei ole, Fly ise suunab reguleeritud tiimid Sprites 1
peale jääma. API muutus, versiooni päis 2026-12-01 on
kohustuslik, automaatset migratsiooni ei ole, vana sprite
CLI ei tööta. Plaanipiirid: Free 3 kasti kokku, Developer
100 korraga, Team ja Enterprise 2500; vaikimisi 10
loomist minutis ja 10 jooksvat kasti.

**Teooria:** mõlemad on kesta, mitte mudeli uudised ja
mõlemal on sama auk: standard või kast on olemas, aga
üks suur osaline või üks regioon puudub. Hooks ilma
Anthropicuta ja kast ilma EU-ta tähendavad, et Eesti
kasutaja valik on poolik mõlemas suunas. Register vajab
plugina kaardile hooks-toe osakaalu klientidest,
fail-open/fail-closed välja ja handlerite järjekorra
tagatist ning kasti kaardile regiooni, EU tingimuste
seisu, magava hinna ja exec piiri välju. Järjekorda 750.

## Loendus selle paki meetodiga

Neli kaarti, viis asja (plugins ja sprites ühe teema all).
Uusi mudeleid 0, uusi kestasid ja hinnavorme 4. Kaalud
avatud 0/5, parameetrid avaldatud 0/5, hind avaldatud 4/5
(paper ilma hinnata), eesti keel nimetatud 0/5. Kõik
arvud on tootja või autorite omad, sõltumatut kordust
ei ole ühelgi; Token Passi kordajad ja Sprites'i magav
hind on arvutused tootja tabelitest.

## Allikad

- https://vercel.com/changelog/token-pass-now-starts-at-5-for-up-to-100-in-tokens
- https://vercel.com/i/token-pass-use-cases
- https://aicoreupdates.com/article/vercel-token-pass-review-5-for-100-in-tokens-5-hour-catch
- https://digitalbydefault.ai/blog/vercel-ai-gateway-token-pass-review-2026
- https://www.prnewswire.com/news-releases/appy-pie-launches-chatgpt-and-claude-plugins-to-build-native-mobile-apps-through-conversation-302959206.html
- https://www.prnewswire.com/news-releases/appy-pie-launches-on-chatgpt-and-claude-bringing-native-app-building-into-ai-conversations-302971835.html
- https://aiagentstools.app/reviews/appy-pie-review/
- https://bilt.me/blog/appy-pie-pricing
- https://arxiv.org/abs/2612.26552
- http://pith.science/paper/2612.26552
- https://agentscamp.com/news/2026-12-17-agent-plugins-1-1-portable-hooks
- https://thatsneural.com/en/news/agent-plugins-1-1-adds-portable-hooks-across-compatible-clients
- https://agentscamp.com/news/2026-12-16-fly-io-sprites-2-agent-sandboxes
- https://tadadakcode.com/posts/fly-io-sprites-2/
- https://appdevelopermagazine.com/fly.io-sprites-2-reaches-general-availability/
