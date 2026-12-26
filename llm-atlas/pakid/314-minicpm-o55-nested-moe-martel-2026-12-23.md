# Pakk 314 — MiniCPM-o 5.5 full-duplex agent, Nested-MoE mälueelarvete perekond ja Martel 3D maailm voxelitena

Kuupäev: 2026-12-23 14:42 EET. Järjekorra teema 13 (uued huvitava
omadusega asjad viimase aja uudistest). Rapid pakid A–H ja süntees 1
on valmis (pakid 01–09), seega see run võtab uudiste kihi.
Sildid: Fakt / Tõenäoline / Teooria. Arvud koos loendusmeetodiga.
Grok 4.8 ikka ilmumata: nädal 21.–27.12 käib, 3,6T treening
lubatud 24.12 (pakist 312).

| Mudel / asi | Kes | Riik | Kuupäev | Tüüp | Parameetrid | Juurdepääs | Eesti keel |
|---|---|---|---|---|---|---|---|
| MiniCPM-o 5.5 | ModelBest / OpenBMB | Hiina | 23.12.2026 TechDay, API samal päeval | native full-duplex omnimodaalne agent: kuulab, vaatab, räägib, mõtleb, kutsub tööriistu | 35B kokku / umbes 3B aktiivne MoE | API ja playground väljas; kaalud ja litsents lubatud, 23.12 seisuga väljas ei ole | nimetamata |
| Nested-MoE | Fudan University, StepFun, CUHK Shanghai Innovation Institute | Hiina | arXiv 2612.37744, 22.12.2026 | meetod: üks eeltreenitud MoE pesastatud alamudelite perekonnaks mälueelarvete kaupa | 7 selgroogu (Qwen, GLM, DeepSeek), 9 benchmarki | kood ja mudelid avalikud (GitHub, HF collection); litsents algallikast kinnitamata | nimetamata |
| Martel | World Labs | USA | paper ja blogi 21.12.2026, uudised 23.12 | persistentne 3D maailma generaator ühest pildist, voxel-geomeetria | kolm diffusion Transformerit, igaüks umbes 14B, Atlase kaaludelt | uurimisdemo veebis; avalikku API-t ja kaale ei ole | ei puutu keelde; käskude keel nimetamata |

## 1. MiniCPM-o 5.5: full-duplex saab mõtlemise ja tööriistad juurde

**Fakt (algallikas ja uudised).** ModelBest esitles 23.12.2026
TechDay'l MiniCPM-o 5.5 ja avas samal päeval API ning playgroundi.
OpenBMB repo nimetab seda native full-duplex omnimodaalseks
agentmudeliks: 35B-A3B MoE, kuulab, vaatab ja räägib samal ajal
ning mõtleb ja tegutseb vestluse kõrval. Tehniline muutus on
Omni-Flow laiendus OmniAgent-Flow'ks: ajajaotusega multipleksimine
(time-division multiplexing) hoiab muutuva pikkusega mõtlemise ja
tööriistakutsed vestlust katkestamata. Aktiivne osa on arvutusena
3/35 ehk 8,6 protsenti koguarvust.

**Fakt (tootja mõõtmine, sõltumatu kordus puudub).** Omni-StreamingEval
75,1 Doubao-Seed-Realtime-1.0 61,5 ja Gemini 4 Live 48,5 vastu
(vahed arvutusena +13,6 ja +26,6 punkti), FDB v1.5 88,3,
OmniLiveAct tööriistakasutus 37 Gemini 4 Live 6,3 vastu
(arvutusena 5,87x), tau-Voice 87,7 GPT-Live-1 81,7 vastu
(+6,0 punkti). Kaks mõõdupuud (Omni-StreamingEval, OmniLiveAct)
on tootja enda tehtud või valitud ja konkurentide arvud tulevad
samast esitlusest. Kaalud ja litsents on lubatud hiljem; 23.12
seisuga neid väljas ei ole, seega "open-source SOTA" väide repo
README-s käib perekonna, mitte selle checkpoint'i kohta.

**Teooria.** Pakkides 65, 140, 153 ja 162 oli full-duplex
vestluse omadus: mudel räägib ja kuulab korraga. MiniCPM-o 5.5
lisab kolmanda samaaegse tegevuse, tööriistakutsed, ja see muudab
klassi: tegemist ei ole enam hääleliidesega, vaid agendiga, mille
sisend on voog. Register vajab full-duplex kaardile välja
"samaaegsed tegevused" (kuulamine / rääkimine / mõtlemine /
tööriistad), sest üks sõna full-duplex katab nüüd vähemalt kahte
eri võimekust. Eesti keel nimetamata, mõõtmine järjekorda 1030
koos kaalude ja litsentsi ilmumise jälgimisega.

Allikad: https://github.com/OpenBMB/MiniCPM-V
https://www.digitalmarketingobserver.com/2026/12/minicpm-o-5-5-runs-real-time-multimodal-ai-on-3b-active/
https://aigc.news/events/modelbest-releases-minicpm-o-5-5-a-35b-parameter-native-full-duplex-multimodal-agent-with-open-source-planned-2026-12-23-6baa9050/

## 2. Nested-MoE: üks checkpoint, mitu mälueelarvet, eksperdid tervena

**Fakt (paper).** Nested-MoE (arXiv 2612.37744v1, 22.12.2026,
7 autorit) kohandab ühe eeltreenitud MoE rangelt pesastatud
alamudelite perekonnaks: väiksem mudel on suurema alamhulk
(E1 sees E2 sees ...), eksperdid jäävad terve laiusega alles,
kärbitakse tervete ekspertide kaupa, mitte mõõtmete kaupa.
Kaks etappi: (1) ümberkalibreeritud tagurpidi eksperdijärjestus
eemaldab eksperte mälupiiride kaupa, arvestades ekspertide
märkeinteraktsioone ja uuendatud kihi sisendeid; (2) kontrollija
kaitstud ühine destilleerimine treenib alamudelipaare samade
offline õpetaja vastuste peal ja blokeerib suurema mudeli
gradiendid kattuvatel ekspertidel, kui väiksem läbib kontrolli.

**Fakt (autorite mõõtmine).** Seitse multimodaalset selgroogu
(Qwen, GLM, DeepSeek perekonnad), üheksa benchmarki. Poole
mahutavuse juures (pool marsruuditud ekspertidest) säilitavad
alamudelid 93,0–98,4 protsenti õpetaja keskmisest skoorist.
Qwen3.5-35B-A3B: 97,1 protsenti säilivust, BF16 kaalumälu
-45,9 protsenti. DeepSeek-V4.1-Flash: 98,4 protsenti,
-134,5 GiB ehk -28,8 protsenti; algne kaalumälu on sellest
arvutusena umbes 467 GiB. Pärast üht taastamisepohhi ületab
meetod laiuslõigatud supernette 10–36 punktiga kõigil seitsmel
selgrool ja Sandwich KD-d kuuel mudelil seitsmest. Kood ja
mudelid on avalikud; litsentsi ja jooksuaegse kiiruse arve
kättesaadavad allikad ei nimeta.

**Tõenäoline.** Pool ekspertidest ära, aga mälu ainult -28,8
protsenti DeepSeekil versus -45,9 protsenti Qwenil: vahe tuleb
fikseeritud osast (attention, embedding, jagatud eksperdid),
mida kärpimine ei puutu. Seega ei ütle "pool mahutavust" üksi
mäluarvu; register vajab iga kärbitud mudeli juurde fikseeritud
osa ja ekspertide osa eraldi, nagu pakk 297 Volkopat MMBU ja
pakk 179 eksperdivahemälu juures juba nõudsid.

**Teooria.** Kvantiseerimine (pakk 43, 304) annab ühe faili ühe
mälueelarve kohta; Nested-MoE annab ühe treeningu mitme eelarve
kohta ja alamudelid jagavad eksperte, seega saab serveerija
hoida üht kaalukomplekti ja valida astme päringu kaupa. Kui
meetod peab, liigub "mudeli suurus" registris ühest arvust
astmete loendiks. Eesti säilivus kärpimisel on mõõtmata ja
väikese keele eksperdid võivad olla just need, mis järjestuses
ära langevad; katse järjekorda 1031.

Allikad: https://papers.webcrawl.app/paper/2612.37744
https://aiweekly.co/alerts/fudan-stepfun-nested-moe-fits-one-moe-to-memory-budgets

## 3. Martel: 3D maailm genereeritakse 3D-s, mitte koodina ega vaadetena

**Fakt (paper ja uudised).** World Labs avaldas 21.12.2026
Marteli: ühest pildist persistentne, muudetav 3D maailm.
Kolm diffusion Transformerit, igaüks umbes 14B parameetrit
(arvutusena kokku umbes 42B, kui kõik kolm loendada), treenitud
Atlase kaaludelt: üks geomeetriale, üks PBR materjalidele, üks
3D Gaussianitele. Ruum jagatakse voxeliteks, geomeetria
genereeritakse enne välimust. Üks 10 meetri kuup valmib umbes
minutiga; õues ehitatakse enne 80 meetri paigutusplokk ja
täidetakse 10 meetri alamplokkidega (külje suhe arvutusena 8x),
siseruumis lähevad plokid 2,5 meetrini. Väljund on Gaussian
splat või kolmnurkvõrk PBR materjalidega, avatav tavalistes
3D tööriistades; objekte saab lohistada ja auk täidetakse,
valgust saab muuta. Avalikku API-t ega kaale ei ole, veebidemo
näitab valmis maailmu.

**Fakt (klasside võrdlus).** Atlas genereeris poseeritud pilte
(vaated), GPT-Ada ehitab maailma koodi kirjutades (pakk 253,
257), Martel genereerib geomeetria otse 3D-s. World Labs nimetab
seda kolmandaks teeks: "3D as 3D". Muutmine arvutab ümber ainult
puudutatud ploki, mitte terve maailma.

**Teooria.** Keelemudelite atlasesse kuulub Martel sarnaste
tehnoloogiate kihina (pakk 07, 25, 249, 282): ennustusühik ei
ole token ega pilt, vaid voxel-plokk, ja "kontekst" on meetrites,
mitte tokenites. Register vajab maailmamudeli kaardile ühikud
eraldi: ploki suurus meetrites, genereerimisaeg ploki kohta,
muutmise ulatus (üks plokk versus terve maailm) ja väljundvorm
(splat versus võrk). Ilma nendeta ei ole "minutiga maailm"
võrreldav ühegi teise arvuga atlas. Järjekorda 1032: API ja
kaalude ilmumine, sõltumatu mõõtmine ja eesti käskude katse,
kui sisend teksti võtab.

Allikad: http://ai.info/news/world-labs-martel-editable-3d-worlds
https://www.xerj.org/science/world-labs-martel
https://www.spke.com/en/ai/article/15388

## Loendus ja järjekord

Loendusmeetod: katmata asjad selles runis, igaüks üks rida,
olenemata sellest, kas tegu on mudeli, meetodi või maailmamudeliga.
Katmata 3: kaalud väljas 1/3 (Nested-MoE mudelid; MiniCPM-o 5.5
lubatud, Martel demo), API 1/3 (MiniCPM-o 5.5), litsents
algallikast kinnitatud 0/3, sõltumatu skoor 0/3, eesti keel 0/3.
Uudiste kontroll: ZONOS3-Small on pakis 200 kaetud, Kimi K3.2
Flash pakis 271, Grok 4.8 ikka ilmumata, 3,6T treening lubatud
24.12.

Järjekorda lisatud: 1030 MiniCPM-o 5.5 kaalud, litsents ja eesti
full-duplex katse; 1031 Nested-MoE eesti säilivus kärpimisel ja
litsents; 1032 Martel API, kaalud ja sõltumatu mõõtmine.
