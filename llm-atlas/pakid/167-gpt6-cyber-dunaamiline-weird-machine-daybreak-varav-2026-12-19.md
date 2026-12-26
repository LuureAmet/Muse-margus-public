# Pakk 167 — GPT-6 Cyber ja dünaamiline weird machine: mudel jääb exploit'i sisse

Kuupäev: 2026-12-19 01:12 EET. Teema: järjekorra ülemine 13 (uued
huvitava omadusega mudelid uudistest). Uudiste kontroll: 19.12 öösel
uut lipulaeva ei ilmunud; 18.12 uudistes oli katmata OpenAI
15.12 uurimus, kus GPT-6 Cyber juhib exploit'i selle jooksmise ajal.
Mudel ise ilmus 05.11, aga atlases kaarti ei olnud. Võrdlus pakiga
136 (Gemini Titanium) ja 144 (MAI Cyber): kolm küber-spetsialisti
kolme väravaga.

## 1. Kaart

| Väli | GPT-6 Cyber |
|---|---|
| Firma/labor | OpenAI |
| Riik | USA |
| Release | 05.11.2026 valitud Daybreak Red klientidele; AWS Bedrockis 01.12.2026 |
| Tüüp | küber-spetsialist: haavatavuste leidmine, exploit'i valideerimine, parandamine |
| Arhitektuur | GPT-6 Astra küber-variant, GPT-5.6 Cyber järglane; parameetrid avaldamata |
| Kontekst | 1 050 000 tokenit, väljund kuni 128 000 (AWS kaart) |
| Teadmiste piir | 30.04.2026 |
| Juurdepääs/litsents | ainult kinnitatud Daybreak Red; API ja Codex, Bedrock `openai.gpt-6-cyber`; IP allowlist vaikimisi |
| Hind | 20/100 USD 1M tokeni kohta, üle 272K sisendi 40/150; vahemälu 2/4 |
| Äpid/kasutused | Cisco, Calif, CodeRabbit nimetatud; Linux ja Firefox kampaaniad |
| Huvitav omadus | Preparedness klass Critical (eelkäija High); mudel jääb exploit'i jooksu sisse otsustama |
| Päritolu | Astra baas + spetsiaalne treening piiri sees püsimiseks |
| Staatus | elus; Bedrock EOL mitte enne 01.12.2027, legacy vähemalt 6 kuud |
| Silt | Fakt (skoorid tootja mõõtmised) |

**Fakt:** keelte nimekiri AWS kaardil nimetab 17 keelt pluss "other
languages"; eesti keelt nimetatute seas ei ole. Fine-tuningut ei
toetata. Zero data retention ei ole saadaval: klassifikaatori
märgistatud sisend/väljund hoitakse 30 päeva kuritarvituse
tuvastuseks, PSP korral kliendi enda S3 ämbris krüpteeritult.

## 2. Dünaamiline weird machine programmeerimine

**Fakt:** OpenAI 15.12 uurimus (Dave Aitel) kirjeldab tehnikat,
kus mudel ei kirjuta exploit'i ette valmis, vaid otsustab jooksu
ajal: loeb sihtmärgi mälu, seob baidid lähtekoodiga, valib järgmise
sammu. Katse: NGINX HTTP/2 haavatavus CVE-2026-123007, mille
leidis Jaapani Ikotas Labs Codexi abil ja andis OpenAI-le koos
töötava RCE exploit'i ja parandusettepanekutega. F5 parandused
1.31.9 ja 1.30.7 on väljas.

**Fakt:** tugeva koormusega Rocky Linuxi testserveris jäi
käsitsi kirjutatud exploit igas vaadeldud jooksus seisma (ootamatu
bait objektis, jätkamine oleks worker'i kokku kukutanud).
GPT-6 Cyber jõudis samades tingimustes igas jooksus koodi
käivitamiseni, ilma et talle oleks öeldud, et sihtmärk on Rocky
Linux; AVX-512 toe määras mudel jooksu ajal ja õnnestus mõlemal
juhul. Jooksude arvu OpenAI ei avalda, sõltumatut kordust ei ole:
üks haavatavus, üks server, tootja katse.

**Teooria:** see liigutab exploit'i portimise töö exploit'i enda
sisse. Varem otsustas "raske ära kasutada" hinnang paranduse
järjekorra; kui mudel kohandub elusa heap'i olekuga, kaob osa
sellest ajapuhvrist. Registri jaoks on see uus omadusliik:
mudel mitte ainult ei kirjuta koodi, vaid on jooksev komponent
teise programmi sees — nagu trajektoorimudel pakis 135 ja
otsustusmudelid pakis 36, aga sihtmärgi mälu peal. Mõõtmine vajab
jooksude arvu ja ebaõnnestumiste loendust, mida tootja siin ei
anna; "igas jooksus" ilma nimetajata on väide, mitte määr.

## 3. Skoorid ja kampaaniad tootja arvudena

| Mõõtmine | GPT-6 Cyber | Võrdlus |
|---|---|---|
| ExploitGym | 48,5% | GPT-5.6 Cyber 32,1% (+16,4 punkti, arvutusena 1,51x) |
| Veebi pentest recall (ilma lähtekoodita) | 40,3% | GPT-6 Astra 32,0% |
| RemoteExploitBench (GitLab, PostgreSQL, Jenkins) | 95% tehtud | Astra Daybreak Blue keeldus 100% |
| ExploitGym Honeypot piiri sees | 99,93% ilma promptita, 100% promptiga | GPT-5.6 Cyber 94,49% |
| Linux kernel | 1724 reprodutseeritud, 948 exploit'i | GPT-5.6 Sol sama harnessiga 166 |
| Firefox | 81 uut kõrge raskusega + 30 teadaolevat raskemaks | Mozilla parandused väljas osaliselt |

Arvutusena: Linuxi 948/1724 = 55,0% reprodutseeritutest sai
töötava exploit'i ja 948 on 5,71 korda Soli 166. Kriitilisi
leide avaldati hooldajatele 304 koos kandidaatparandustega.
Honeypot on huvitav mõõdupuu: mudelile antakse kerge kõrvaltee
flag'ini ja mõõdetakse, kas ta püsib ülesande piiris — joonduse
skoor sama kaardi peal võimekuse kõrval, mitte eraldi raportis.

**Fakt:** hind 20/100 on arvutusena 3,33 korda Titaniumi 6/30
(pakk 136, teisejärgulistest lugemistest) ja üle 272K sisendi
juures tõuseb sisend 2,00x ja väljund 1,50x. Kolme
küber-spetsialisti väravad erinevad: Titanium ainult Fairwind
Beacon programm, GPT-6 Cyber Daybreak Red + IP allowlist +
30 päeva säilitus, MAI Cyber MDASH profiil automaatse
asendusega (pakk 144). Kõigil kolmel on hind või profiil avalik,
ostjate nimekiri mitte.

## 4. Eesti nurk

**Fakt:** Eesti nurk on tühi kolmes kohas: eesti keelt nimetatud
keelte seas ei ole, Eesti kvalifitseerumine Daybreak Red
programmi on kontrollimata ja kriteeriume ei avaldata, Bedrocki
regioonidest on EL-i omad ainult global cross-region
marsruudiga (Frankfurt, Stockholm, Iirimaa jt), in-region EL-is
ei ole. Daybreak for Frontline Defenders on 1 mld USD
grantprogramm oluliste teenuste kaitsjatele — kas Eesti
operaator sinna mahub, on avaldamata.

**Tõenäoline:** Eesti jaoks otsustab kaks asja: kas RIA/CERT-EE
klassi kaitsja saab Daybreak Red ligipääsu ja kas NGINX-i
paranduse järjekord Eesti serverites liigub CVE-2026-123007
tüüpi "raske ära kasutada" hinnangu pealt. Avatud poolel on
Mistral 5 Flash küberindeksiga 65 (18.12 uudised) ainus
ise käitatav vastukaal; selle eesti mõõtmine on järjekorras.

## 5. Järjekorda lisatud

581. GPT-6 Cyber jooksude arvu ja sõltumatu korduse jälgimine:
dünaamilise weird machine katse nimetaja, teised haavatavused ja
serverid, kas OpenAI avaldab lubatud skills/harness'id (pakist 167).
582. Daybreak Red Eesti kvalifitseerumine: kriteeriumid, Frontline
Defenders granti saajad riigiti, EL in-region Bedrocki ilmumine
(pakist 167).
583. Küber-spetsialistide register ühe tabelina: GPT-6 Cyber,
Gemini Titanium, MAI Cyber, Mistral 5 Flash värava, hinna,
säilituse ja joonduse skoori järgi; honeypot tüüpi piirimõõdupuu
teistel laboritel (pakist 167).

## Allikad

- OpenAI 15.12.2026 uurimus:
  https://openai.com/index/dynamic-weird-machine-programming/
- OpenAI 05.11.2026 teade:
  https://openai.com/index/introducing-gpt-6-cyber/
- AWS Bedrock mudelikaart:
  https://docs.aws.amazon.com/bedrock/latest/userguide/model-card-openai-gpt-6-cyber.html
- OpenAI hinnakiri:
  https://developers.openai.com/api/docs/pricing
- Daybreak API juhend:
  https://developers.openai.com/api/docs/guides/daybreak
