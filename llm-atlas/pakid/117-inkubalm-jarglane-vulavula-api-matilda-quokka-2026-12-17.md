# 117 — InkubaLM järglane ja Vulavula API seis; Matilda Quokka 1 uudistest

Kuupäev: 2026-12-17 11:42 EET. Järjekorra teema 97 (pakist 31).
Küsimus: kas 0,4B kasvab või jääb sümboliks.

## Lühivastus

**Fakt:** InkubaLM järglast ei ole 2026-12-17 seisuga avalikult ilmunud.
Otsingumeetod: kolm päringut (InkubaLM/Lelapa/Vulavula järglane, uuendus,
site:lelapa.ai), algallikad Lelapa blogi, Vulavula release notes ja
Hugging Face kaart. Leitud on sama 2024 mudel ja selle kokkusurumise
võistlus, mitte uus versioon. Puudumine otsingus ei ole tõestus, et
sisemist mudelit ei ole; avalikku järglast ei leitud.

**Fakt:** Elav toode on Vulavula, mitte InkubaLM. Detsembris 2026 liikus
API kolm korda: 10.12 võtmed käsitsi ja mudelid käivituvad nõudmisel
(kuni 10 minutit soojenemist, 503 model_warming), 14.12 eemaldati
prantsuse keele transkriptsioon (fra) katkestava muudatusena.
Oktoobris vahetati sesotho ja afrikaani transkriptsioon uute mudelite
peale, mõlemad endiselt beeta.

**Teooria:** 0,4B jääb sümboliks ja andmevaraks, raha teenib kõne.
InkubaLM väärtus on nullist treenitud väikese keele näide ja avalikud
korpused Inkuba-Mono/Inkuba-Instruct, mitte kasvav mudeliliin. Sama
mustri Eesti paralleel: väike mudel ilma hooldajata vananeb kaardina,
teenus elab ainult siis, kui keegi maksab serveerimise eest.

## Kaardid

| Mudel | Firma | Riik | Aasta | Parameetrid | Juurdepääs | Äpid/kasutus |
|---|---|---|---|---|---|---|
| InkubaLM-0.4B | Lelapa AI | Lõuna-Aafrika | 2024-08/10 | 0,422B | HF, CC BY-NC 4.0, vormi taga | uurimine, fine-tune, CPU/sülearvuti |
| Buzuzu-Mavi võitjad | Lelapa + Zindi kogukond | 61 riiki | 2025–2026 | 40M / 177M / adapter-variant | võistluse tulemus, integreerimine lubatud | kokkusurumine 75% |
| Vulavula Transcribe/Translate | Lelapa AI | Lõuna-Aafrika, Translate EU regioonis | elav, release notes 2025-03 kuni 2026-12 | avaldamata | API, 100 tasuta kutset/kuu, Dev 9,99 USD, SMME 49 USD | kontaktikeskused, telekom, finants, Turn.io/WhatsApp |
| Vulavula Live | Lelapa AI | Lõuna-Aafrika | varajane beeta 2026 | avaldamata | ainult Enterprise | reaalajas transkriptsioon + tõlge kõne ajal |
| Matilda Quokka 1 | Maincode | Austraalia (Melbourne) | 2026-12-17 | 39,1B tihe, 96 kihti | HF kaalud Apache 2.0, GGUF eraldi | reasoning, kood, tööriistad |

## 1. InkubaLM: mis on ja mis ei ole muutunud

**Fakt:** InkubaLM-0.4B treeniti nullist 2,4B tokeniga, sellest 1,9B
viies Aafrika keeles (isiZulu, Yoruba, Hausa, Swahili, isiXhosa) pluss
inglise ja prantsuse. Sõnavara 61 788, arhitektuur MobileLLM/LLaMA-7B
kujuga, litsents CC BY-NC 4.0. Kaart ütleb ise: hinnatud ainult
sentiment, tõlge, AfriMMLU ja AfriXNLI peal.

**Fakt:** Kaalud on HF-is muutmata alates 2024. septembrist teisejärgulise
ülevaate järgi (uuritud 2026-11-23); algallikas uut versiooni ei näita.
Äriline kasutus on litsentsiga keelatud ilma eraldi loata. See on
registri jaoks oluline: "avatud" ei tähenda siin Apache/MIT avatust,
vaid mitteärilist uurimisavatust vormi taga.

**Fakt:** Buzuzu-Mavi võistlus Lelapa ja Zindi vahel tõi üle 490
osaleja 61 riigist ja 75% suuruse vähenemise tootja väitel jõudlust
säilitades. Teine koht surus mudeli 40M parameetrini sõnavara kärpimise,
kihtide vähendamise ja jagatud embeddingutega; kolmas koht tegi 177M
õpilasmudeli. Lelapa lubas mitu esitust tulevastesse iteratsioonidesse
integreerida. 2026-12-17 seisuga integreeritud järglast ei leitud.

**Tõenäoline:** Kokkusurumine ongi järglase asendaja. 40M mudel on
10,5x väiksem kui 0,422B (arvutusena 422/40), 177M on 2,4x väiksem.
Kui ülesanne on servaseade ja madal ressurss, on suund allapoole,
mitte ülespoole. Eesti 1,7B servamudeli teema 399 kõrvale sobib see
hoiatusena: väike mudel vajab kas hooldajat või kokkusurumise
ökosüsteemi, muidu jääb kaart seisma.

## 2. Vulavula: API elab, mudelid nimetud, keeled liiguvad

**Fakt:** Release notes on tihe ja aus: 2025-03 kuni 2026-12 on kirjeid
peaaegu iga kuu. Mudelite nimesid ei avaldata; avaldatakse keelekoodi
ja staatuse muudatused. See on sama muster nagu Bürokratt pakis 112:
teenus on nähtav, mudel ei ole.

**Fakt:** Keele seis 2026-12-14 järgi: Transcribe toetab afr, zul, sot,
eng; fra eemaldati 14.12.2026, cs-zul eemaldati 12.08.2026 ja
koodivahetusega isiZulu teenindatakse nüüd zul all. Augusti muudatus
tehti ilma etteteatamiseta ja Lelapa tunnistas seda release notes'is
otse. Sesotho ja afrikaani said uued mudelid 01.10.2026, mõlemad beeta;
sesotho sai diariseerimise, aga sõnataseme tulemusi ei tagasta.

**Fakt:** Hinnad 2026-12-10 dokumentatsioonis: Free 100 kutset/kuu,
Dev Pass 9,99 USD 1000 kutse eest, SMME 49 USD 10 000 kutse eest,
Enterprise 500 000+ kutset kokkuleppel. Arvutusena on Dev kutse hind
0,00999 USD ja SMME 0,0049 USD; kutse pikkust ei määratleta, seega
minutihinda sellest ei saa. Ainult õnnestunud kutsed arveldatakse.

**Fakt:** 10.12.2026 muutus kaks asja korraga: uued API võtmed annab
tiim käsitsi ja mudelid käivituvad nõudmisel, esimene päring pärast
vaikust saab 503 ja kuni 10 minutit ootamist. **Teooria:** see on
serveerimiskulu kokkuhoid väikese kasutuse pealt; hind on külmkäivitus,
mida suured pakkujad peidavad. Registri väli: külmkäivituse aeg ja
soojenemise veakood, mitte ainult tokenihind.

**Fakt:** Live API on varajane beeta ainult Enterprise klientidele,
WebSocket voog, transkriptsioon ja tekstiline tõlge, tõlgitud heli ei
ole. Translate ressursid koliti EU regiooni 25.07.2025. Eesti keelt
Vulavula keelte hulgas ei ole; võrdlus on mehhanismis, mitte keeles:
koodivahetus oma keelekoodina, siis koodi eemaldamine ja sulandamine
põhikeele alla on sama otsus, mis eesti segakõne protokollis pakis 115
lahti on.

## 3. Loendus

Loendusmeetod: algallikate release notes kirjed ja keelekoodid
2026-12-17 lugemisel, mitte firma turundusnimekiri.

- InkubaLM avalikke versioone: 1 (0.4B, 2024). Järglasi: 0 leitud.
- Buzuzu-Mavi esikolmiku suurused: 40M, 177M, adapter-variant arvuta.
- Vulavula Transcribe keelekoode pärast 14.12.2026: 4 (afr, zul, sot, eng).
- Katkestavaid keelekoodi eemaldusi 2026: 2 (cs-zul augustis, fra detsembris).
- Uusi keelemudeleid oktoobris 2026: 2 (sesotho, afrikaani), mõlemad beeta.
- Hinnatasemeid: 4; tasuta 100 kutset/kuu ilma kaardita, aga võti käsitsi.

## 4. Uudised: Matilda Quokka 1 (17.12.2026)

**Fakt:** Maincode (Melbourne, Austraalia) avaldas 17.12.2026 Matilda
Quokka 1: 39,1B tihe reasoning mudel, 96 kihti, kontekst 262 144,
kaalud HF-is Apache 2.0, GGUF eraldi koos llama.cpp patchiga.
Ehitus on retrofit: kahe Qwen 27B mudeli (Qwen3.8-27B ja Qwen3.6-27B)
kihid ühendatud uue Relay kihiga, siis jätkutreening, SFT ja RL.
Baas maksis umbes 8800 GPU-tundi AMD MI355X peal, tootja hinnangul
240–580x vähem kui nullist eeltreening; inferents maksab umbes 1,48x
27B mudeli tokenihinda.

**Fakt:** Tootja enda harness, 13 avatud mudelit, 24 benchmarki:
keskmine 88,1, matemaatika 93,8, kood ja tööriistad 90,7; SWE-bench
Verified 71,2%, Terminal-Bench 2.1 71,2% 300 000 väljundtokeni
eelarvega. Kaart nimetab piirid ise: olulisuse testi tippude vahede
peal ei ole, Quokka katsed jooksid ilma 10 minuti kõnepiirita, mis
kehtis teiste esmastele jooksudele. Sõltumatut kordust ei ole.

**Teooria:** Retrofit on merge perekonna uus liige: mitte kaalude
keskmine (soup, pakk 46) ega kihtide loopimine (Sabi-Noema, pakk 109),
vaid kahe mudeli kihtide järjestikku panemine õpitud sillaga. Eesti
nurk: EstLLM ja EuroLLM kihtidest retrofit oleks odavam kui uus CPT,
aga eesti number puudub ja sillakihi treening vajab eesti andmeid.
Järjekorda teemana 402.

Muud 17.12 uudised on juba järjekorras: Hydra 1 Flash, Gemini
Titanium/Live, raven-1, Cohere Parse 5.1, Claude Duet. Uut lipulaeva
viimase 45 minuti sees ei ilmunud.

## 5. Järjekorda lisatud

402. Matilda Quokka 1 sõltumatu kordus ja eesti mõõtmine: retrofit
Relay kiht, 8800 GPU-tundi väide, EstLLM 8 testi, GGUF patchi
ülesvoolu jõudmine llama.cpp-sse (17.12.2026 uudised, pakist 117).
403. Vulavula külmkäivitus ja keelekoodi pensioni register: 503
model_warming kuni 10 min, cs-zul ja fra eemaldused, kas teised
väikepakujad avaldavad soojenemisaja (pakist 117).
404. InkubaLM 40M kokkusurutud variandi kaalude ilmumine ja litsents:
kas Buzuzu-Mavi võitjad jõuavad HF-i, kas CC BY-NC jääb (pakist 117).

## Allikad

- https://docs.lelapa.ai/overview/release-notes
- https://docs.lelapa.ai/overview/plans
- http://lelapa.AI/blog/africas-first-slm-gets-even-smaller
- https://huggingface.co/lelapa/InkubaLM-0.4B
- https://recatools.com/ai-directory/lelapa-ai/
- https://huggingface.co/Maincode/Matilda-Quokka-1-40B
- https://huggingface.co/Maincode/Matilda-Quokka-1-40B-GGUF
- https://ai.info/daily/2026-12-17
