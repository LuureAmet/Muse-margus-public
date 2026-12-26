# Pakk 133 — Fish Audio Realtime1-Mini: kuulmine ja voorukontroll lahti, hääl kinni

Valmis 2026-12-17 23:42 EET. Järjekorra teema 111 (pakist 35, 14.12.2026 uudised).
Uudiste kontroll samas jooksus: uut lipulaeva pärast paki 132 teemasid 453–458 ei
ilmunud; 17.12 release'id (Mistral 5 NemoChonk, Sabi-Noema-1.5, Hydra 1 Flash,
Nibbling) on juba pakkides 122/128 või järjekorras 453. Seega võeti järjekorra
ülemine vana teema, mis oli 20 jooksu oodanud.

## 0. Lühidalt

**Fakt:** Realtime1-Mini ei ole üks mudel. See on kaks avatud kaaludega mudelit
pluss üks suletud osa. Avatud on kuulmine-mõtlemine (Thinker, 35B kokku / 3B
aktiivne) ja voorukontroll (ATD, umbes 4,6B). Suletud on hääl: hostitud API-s
räägib Fish Audio Live 3, mida alla laadida ei saa. Ise hostides tuleb TTS ise
juurde panna (Fish soovitab oma S3 Pro / S2 / Drama 3).

**Fakt:** Litsents ei ole Apache ega MIT. Fish Audio Community License v1.1
(14.12.2026): uurimine ja mitteäriline tasuta, äriline tasuta ainult alla
500 000 USD aastakäibe (koos seotud firmadega), hostitud teenusena pakkumine
vajab alati eraldi kirjalikku litsentsi. Lisaks keeld kasutada mudelit või selle
väljundit teiste kõne-/hääle-/voorumudelite treenimiseks või destilleerimiseks.

**Fakt:** Eesti keelt ei ole kusagil mõõdetud. ATD voorutuvastus on hinnatud
10 keeles (zh, en, fr, de, it, ja, ko, pt, ru, es), eesti sees ei ole. Hostitud
agent on testitud ainult inglise kõnedes, tootja enda FAQ ütleb seda otse.

**Teooria:** See on full-duplex liini uus jaotusvorm. Moshi pani kuulamise,
mõtlemise ja rääkimise ühte mudelisse. Sophon v2 ja Haru-122B (pakk 65) liikusid
samuti ühe mudeli poole. Fish lõikab süsteemi kolmeks ja avab kaks osa kolmest —
need, mis on odavad serveerida — ning hoiab kinni hääle, mis on toote nägu.
Avatus on siin jaotusotsus, mitte põhimõte: avatakse kiht, mis toob arendajaid,
kinni hoitakse kiht, mille eest makstakse 1,20 USD tunnis.

## 1. Mudeli kaart

| Väli | Realtime1-Mini-Thinker | Fish Audio ATD | Live 3 (hostitud) |
|---|---|---|---|
| Firma / riik | Fish Audio (39 AI, INC.), USA | sama | sama |
| Release | 14.12.2026 | 14.12.2026 | enne 14.12, kuupäev avaldamata |
| Tüüp | kõne sisse, tekst/tööriistakutsed välja, reasoning | voorutuvastus, klassifikaator | full-duplex häälekiht |
| Arhitektuur | hübriid-MoE: 40 kihti, 30 Gated DeltaNet + 10 gated full-attention, 256 eksperti top-8 + 1 jagatud, MTP pea 3 tokenit | 0,6B kausaalne audioenkooder + 4B Qwen3.5-4B hübriidne selgroog | avaldamata |
| Parameetrid | 35B kokku / 3B aktiivne tokeni kohta; checkpoint koos enkoodriga umbes 36B | umbes 4,6B (0,6 + 4) | avaldamata |
| Kontekst | 262 144 tokenit; varasemate voorude think-plokid visatakse ära | voog, 320 ms tükk korraga | avaldamata |
| Päritolu | selgroog Qwen3.5-35B-A3B pealt algväärtustatud; audioenkooder Qwen3-Omni-30B-A3B-Captioner kahesuunalisest kausaalseks ümber tehtud | Qwen3.5-4B selgroog | avaldamata |
| Juurdepääs / litsents | kaalud HF-is, Community License v1.1, gated ei ole | sama | ainult Fish API sees |
| Hind | ise hostides GPU hind | sama | API kokku 1,20 USD / vestlustund, sekundipõhine arve |
| Äpid | Fish Realtime API (OpenAI Realtime ühilduv WebSocket), Agent Builder, Telnyx platvorm esimesest päevast | eraldi VAD asendusena igasse torusse | Fish hostitud agent |
| Staatus | elus | elus | elus, suletud |
| Silt | Fakt (tootja blogi + litsents + HF kaardid) | Fakt | Fakt olemasolu kohta, sisemus teadmata |

Allikad: Fish Audio blogi 14.12.2026, tooteleht, litsents GitHubis
(fishaudio/fish-realtime), HF repod fishaudio/realtime1-mini-thinker ja
fishaudio/realtime1-mini-atd. URL-id osa 8 all.

## 2. Kuidas see töötab: kolm otsust

### 2.1 Toores heli, mitte transkript

**Fakt:** Thinker loeb helitokeneid otse kontekstis, ASR transkripti vahel ei
ole. Enkooder: 16 kHz, 128 log-mel riba, kausaalne (ainult minevik, kuni 70 ms
plokisisest ettevaadet), 255 tokeni ehk umbes 20 s libisev aken, 13 tokenit
sekundis ehk umbes 780 tokenit minutis. Iga 1 s plokk kodeeritakse üks kord ja
seda ei parandata kunagi.

Arvutus: 13 tokenit/s tähendab, et 262 144 tokeni kontekst mahutab ainult
helitokenitena 262 144 / 780 = umbes 336 minutit ehk 5,6 tundi kõnet. Praktikas
jagatakse kontekst süsteemijuhiste, tööriistade ja vastustega, aga think-plokkide
äraviskamine hoiab pika kõne kompaktsena. Võrdlus tekstiga: eesti kõne umbes
130 sõna minutis, tokenimaksuga 2,26 umbes 294 tokenit minutis tekstina. Heli
maksab seega umbes 2,7 korda rohkem konteksti kui sama jutu transkript, aga
säilitab prosoodia, kõhkluse ja taustamüra.

**Fakt (tootja väide, meetodiga):** Põhjendus on treeningu, mitte ainult
viivituse oma. Transkript ei lase gradiendil helipoolele tagasi voolata ja
peidab tuvastusvead poliitika eest. Toores heli kontekstis lubas ühel tasul
agentic RL-is korraga parandada mürataluvust, mõtlemiseelarvet ja tööriistade
õnnestumist. 352 peidetud simuleeritud kõnel langes keskmine mõtlemine vooru
kohta 21% (179 pealt 142 tokenile), üle 512 tokeni voorud 7,1% pealt 3,7%
peale. See on tootja enda simulatsioon, sõltumatut kordust ei ole.

Treeningu jada tootja järgi: enkoodri kausaalseks muutmine ja joondamine
külmutatud Thinkeri külge (enkooder jääb pärast külmutatuks), umbes 97K sammu
audio-tekst vahetreeningut, kaheastmeline SFT (think ankurdamine helile,
telefonikäitumine), kolm GRPO etappi ilma KL karistuseta (heli mõistmine,
dialoog rubric'iga, agentic mürarikkadel 8 kHz simuleeritud kõnedel
katkestavate helistajatega). Mõtlemiseelarve: 512 tokenit vastusele või
lugemiskutsele, 1024 kirjutavale tegevusele.

### 2.2 Voorukontroll eraldi mudelina

**Fakt:** ATD klassifitseerib iga 320 ms tükki üheks kaheksast voorutokenist:
viis sündmust (turn taken, backchannel, eager end of turn, resumed, end of
turn) ja kolm taustaolekut (user silent, user speaking, third party). Sisend on
ainult kasutaja kanal pluss üks binaarne token, kas agent parasjagu räägib
(playing/idle). VAD-i ei ole. Üks edasikäik tüki kohta, autoregressiivset
valimist ei ole, varasemaid ennustusi tagasi ei söödeta.

Kõige huvitavam tükk on `eager end of turn`: esimesel vaiksel tükil pärast
semantiliselt tervet lausungit ei lõpetata vooru, vaid Thinker hakkab vastust
mustandina kirjutama kinnitusakna ajal. Kui helistaja jätkab, visatakse mustand
ära (`resumed`). See on spekulatiivne dekodeerimine vestluse tasemel: arvutus
kulutatakse enne, kui on kindel, et seda vaja läheb, ja hind on üks äravisatud
mustand, mitte vale katkestus.

**Fakt (tootja mõõtmised):** 13,7 h sisemisel inglise pärisvestluste komplektil
end of turn F1 92,5%, eager 90,7%, backchannel 92,3%. Kümnes keeles end of turn
F1 85,3–92,8%. Mürakindlus kuni −10 dB SNR konkureeriva kõne, muusika ja
taustamüra all. Full-Duplex-Bench v1.5 kaskaadis (ATD + Thinker + Drama 3 TTS):
katkestusele reageerimine 0,81, jätkamine pärast backchannel'i 0,94, kolmanda
isiku jutu peale 0,95, taustakõne peale 0,86. Võrdluseks Gemini 4 Live samas
tabelis: katkestus 0,90, aga kolmas isik 0,24 ja taust 0,07 — see tähendab, et
lipulaev katkestab peaaegu iga taustahääle peale. Cekura turn-bench: 89,3%
üldiselt, mediaan vastuse algus 1068 ms vaikuses, kuue halvenenud liini tingimuse
keskmine 88,5%.

**Teooria:** Voorukontroll on eraldi mudelina mõõdetav ja vahetatav, ühe mudeli
sees peidetuna ei ole. Fish avaldab ATD eraldi VAD asendusena: sisend ainult
16 kHz heli pluss playing/idle lipp. See on sama muster nagu otsustusmudelid
pakist 36 ja klassifikaatorid pakist 129: väike spetsialist suure mudeli kõrval,
oma benchmarkiga. Erinevus: ATD otsus on ajakriitiline (320 ms tükk, p99
53,3 ms 640 paralleelsel sessioonil ühel H200-l, üks sessioon mediaan 7,5 ms),
seega serveerimismajandus on osa mudelist, mitte lisand.

### 2.3 Hääl kinni, liides lahti

**Fakt:** Hostitud API räägib OpenAI Realtime protokolli samade sündmusenimedega,
heli 8 kHz G.711 või 16-bit PCM, hind 1,20 USD vestlustund sekundiarvega.
Artificial Analysis Speech-to-Speech v2.1 (11.12.2026 edetabel, tootja viide):
S2S Index 84,9, koht 5/23, Big Bench Audio 99,7, tau-Voice 2.0 80,7 (telekom
95,3), Arena ülesande õnnestumine 82,6. Tooteleht ütleb sama 84,9 ja lisab
Cekura 86,6% 82 kõnel, umbes 1,5 s vastus. Kõrgemad mudelid maksavad AA järgi
4,15–4,80 USD tunnis, seega 3,5 korda rohkem.

**Fakt, mis jääb pealkirja taha:** 84,9 on hostitud süsteemi number, kus räägib
Live 3. Allalaaditav Thinker üksi on mõõdetud tekstiväljundiga: Audio
MultiChallenge 63,6% läbimine (6 jooksu, kohtunik GPT-5 Mini, tootja ise
hindas), MMSU 84,3, MMAR 72,0, MMAU test-mini 76,9. Kes laeb kaalud alla ja paneb
juurde oma TTS-i, ei saa 84,9 süsteemi, vaid selle aju ilma hääleta. Sama lõhe
nagu pakis 124 (ZAYA kiiruse kihid) ja pakis 122 (Hydra hostitud vs kaalud):
number kuulub kihile, mitte nimele.

Viivitus: püsivad SGLang sessioonid ühel B200-l, TTFT 250–300 ms pealt 77–85 ms
peale, dekodeerimine MTP-ga 243 pealt 367 tokenile sekundis. Mõõdetud varasemal
checkpointil, tootja ütleb seda ise. Kvantiseeritud tuletised ilmusid 1–2 päevaga:
GGUF BF16 71,1 GB ja NVFP4 24,2 GB, W4A16 INT4 22,89 GB ühe RTX 4090 peale,
EXL3 4.0 bpw 21,30 GB. Loendusmeetod: HF otsing 17.12, vähemalt 4 kogukonna
kvantiseerimise repot 15.12 seisuga (prithivMLmods kaks, mwalol, aktor-lab,
Jmica audio.cpp GGUF). See on alampiir, mitte koguarv.

## 3. Litsentsi kaart: kus piir jookseb

Community License v1.1 loetud algtekstist (GitHub fishaudio/fish-realtime):

| Kasutus | Lubatud tasuta | Tingimus |
|---|---|---|
| Uurimine, mitteäriline | jah | omistamine, "Built with Fish Audio" nähtaval |
| Äriline, käive alla 500k USD/aasta koos seotud firmadega | jah | kliendi käive loeb ka, kui tarnid talle mudeli tema toote sisse |
| Käive jõuab 500k peale | 90 päeva üleminek | teavita 30 päeva jooksul business@fish.audio, siis eraldi litsents |
| Hostitud teenus kolmandatele (API/SDK/veeb, kus nemad annavad heli/teksti) | ei, kunagi selle litsentsiga | eraldi kirjalik litsents, käibest sõltumata |
| Oma toote sees oma kasutajatele hääl (mäng, assistent, tugiliin) | jah, kui käive alla piiri | ei tohi pakkuda üldist mudeli API-t kolmandatele |
| Tasuta uurimisdemo (HF Space) | jah | ei tohi monetiseerida ega tootmisena esitleda |
| Mudeli/väljundi kasutamine teiste kõne-, hääle-, vooru- või multimodaalsete mudelite treenimiseks/destilleerimiseks | ei | erand: sünteetilise heli tuvastamine ja vesimärk |
| Identifitseeritava inimese hääle jäljendamine ilma nõusolekuta | ei | ka vesimärgi eemaldamise keeld |

**Teooria:** 500k piir on väiksem kui MiniMaxi ja teiste community litsentside
tavaline piir ja hostitud teenuse keeld on absoluutne, mitte käibepõhine. See
kaitseb täpselt ühte äri: Fish müüb ise 1,20 USD/tund hostitud agenti. Kaalud
on reklaam ja arendusplatvorm, API on toode. Destilleerimiskeeld kaitseb sama
asja teiselt poolt: Thinkeri väljundiga ei tohi treenida konkurenti, isegi
mitteäriliselt. Registrisse kuulub litsentsi kolm välja eraldi: käibepiir,
hostimiskeeld, destilleerimiskeeld. Üks silt "community" varjab kõiki kolme.

Võrdlus registri teiste piiridega: Ergo 20M USD piir ainult MaaS ärile (pakk
120), Fish 500k kogu ärile pluss hostimine alati kinni. Bienenelfe ja Prelude
Apache 2.0 ilma piirita. Nibbling (teema 453) mitteäriline gated. Fish on
selles reas üks kitsamaid, aga kaalud on ilma väravata alla laetavad, Nibbling
mitte. Avatuse redelil (pakk 32) on see aste: kaalud väljas, kasutus piiratud,
üks kiht (hääl) puudu.

## 4. Eesti nurk

**Fakt:** Eesti keelt ei ole ATD 10 hinnatud keele seas ega hostitud agendi
testitud keelte seas (ainult inglise). Thinkeri selgroog on Qwen3.5-35B-A3B,
mille eesti oskust ei ole selles release'is mõõdetud, ja audioenkooder tuleb
Qwen3-Omni pealt. Kas eesti kõne jõuab Thinkerini arusaadavalt, on teadmata:
enkooder on treenitud joondamisega ja külmutatud, seega keelekate sõltub
Qwen3-Omni enkoodri ja joondamisandmete keeltest, mida tootja ei loetle.

**Teooria:** ATD on eesti jaoks huvitavam kui Thinker. Voorutuvastus on suures
osas prosoodia ja ajastus, mitte sõnavara: 10 keele F1 vahemik 85,3–92,8 on
kitsas, mis viitab keeleülesele signaalile. Eesti keele eripära — pikkusaste,
välted, sõnaalguse rõhk — võib eager end of turn otsust nihutada: eesti lause
lõpp ei lange alati intonatsiooniga samamoodi nagu inglise oma. See on
mõõdetav ilma Thinkerita, ATD üksi, ja litsents lubab uurimist.

Eesti katse protokoll (järjekorda teemana 459):

1. ATD eesti voorutuvastus: 2 tundi eesti pärisvestlusi märgendatuna (end of
   turn, backchannel, resumed, third party), F1 iga tokeni kohta eraldi,
   võrdlus tootja inglise 92,5 ja 10 keele vahemikuga 85,3–92,8. Allikas:
   spontaanse kõne korpus või oma salvestused nõusolekuga.
2. Thinker eesti mõistmine tekstiväljundiga: 100 eesti küsimust helina
   (küsimused pakist 115 segakõne komplektist ja EstLLM ülesannetest loetuna),
   õige vastuse osakaal, võrdlus sama küsimuse tekstisisendiga. Vahe näitab
   enkoodri keelekulu.
3. Segakõne: eesti-vene ja eesti-inglise vahetus keset lauset, kas ATD peab
   vooru ja kas Thinker vastab õiges keeles. Ühendab paki 115 protokolliga.
4. Kogu toru eesti häälega: ATD + Thinker + Neurokõne TTS, viivitus otsast
   otsani ja katkestuskäitumine, võrdlus paki 84 eesti NPC prototüübi
   arvutusega 0,92/1,92/3,1 s. Litsents: uurimine lubatud, hostitud teenusena
   pakkumine mitte.

Hind: ATD ja Thinker kohalikult ühe GPU peal (kvantiseeritud Thinker 22–24 GB
mahub 4090 peale, ATD BF16 umbes 9 GB), API katse 1,20 USD tunnis ainult
inglise võrdluseks, sest eesti API-s testitud ei ole.

## 5. Koht liinis

| Süsteem | Jaotus | Avatud osa | Voorukontroll | Hääl |
|---|---|---|---|---|
| Moshi (2024) | üks mudel | kaalud | mudeli sees | mudeli sees |
| Sophon v2 / Haru-122B (pakk 65) | üks mudel, mõtlemisvoog | osaline | mudeli sees | mudeli sees |
| Gemini Live 1 / Duplex 1 (teema 397) | suletud | ei | suletud | suletud |
| Fish Realtime1-Mini | kolm kihti | Thinker + ATD | eraldi mudel, avatud | Live 3 suletud, TTS vahetatav |
| Eesti toru pakist 84 | kolm kihti | TalTech ASR + EstLLM + Neurokõne | endpointing reegel | Neurokõne avatud |

**Teooria:** Fish ja eesti toru on sama arhitektuur eri täitmisega. Erinevus on
kaks: Fish asendab ASR-i toore heliga (transkripti ei ole) ja endpointingu
reegli õpitud ATD-ga. Eesti toru saab mõlemad ideed eraldi proovida: ATD
endpointingu asemele ilma ülejäänut vahetamata (protokolli punkt 4) ja
helitokenite kontekst alles siis, kui eesti mõistmine on mõõdetud (punkt 2).
Järjekord on oluline: voorukontroll on keelekergem ja odavam, mõistmine on
keeleraskem ja kallim.

## 6. Arvud loendusmeetodiga

- Mudelid release'is: 2 avatud kaaludega (Thinker, ATD) + 1 suletud kiht
  (Live 3). Loendus: tootja blogi ja HF kollektsioon 17.12.2026.
- Parameetrid: Thinker 35B/3B aktiivne, ATD umbes 4,6B. Kokku avatud umbes
  39,6B, aktiivne tokeni kohta 3B pluss ATD iga 320 ms tükil.
- Helitokenid: 13/s, 780/min, 46 800/tund ühe helistaja kanalist.
- Kogukonna tuletised: vähemalt 4 kvantiseerimise repot 2 päevaga (HF otsing,
  alampiir). GGUF, NVFP4, W4A16, EXL3, audio.cpp — viis formaati.
- Hinnad: hostitud 1,20 USD/tund; AA kõrgemad 4,15–4,80 USD/tund; suhe 3,5x.
- Litsentsipiirid: 500 000 USD käive, 30 päeva teavitus, 90 päeva üleminek.

## 7. Järjekorda lisatud

459. Fish ATD ja Thinker eesti katse protokolliga pakist 133: ATD F1 eesti
vestlustel, Thinker eesti mõistmine heli vs tekst, segakõne, kogu toru
Neurokõnega ja viivitus võrdluses pakiga 84 (pakist 133).
460. Live 3 kaardi jälgimine: kas häälekiht avatakse või jääb suletuks, hind ja
keelte nimekiri; hostitud 84,9 versus ise hostitud toru sama benchmarkiga
(pakist 133).
461. Destilleerimiskeelu register: millised community litsentsid keelavad
väljundiga treenimise (Fish, teised), kuidas keeld sõnastatakse ja kas
kvantiseeritud tuletised kannavad litsentsi edasi (pakist 133, ühendab paki 73).
462. Eager end of turn muster teistes süsteemides: spekulatiivne mustand
voorukontrollis, äravisatud mustandi arvutus hind lahendatud kõne kohta
(pakist 133).

## 8. Allikad

- Fish Audio blogi, Realtime1-Mini release 14.12.2026:
  https://fish.audio/blog/fish-audio-realtime1-mini/
- Fish Audio tooteleht ja FAQ, hind ja keeled:
  https://fish.audio/realtime1-mini/
- Community License v1.1 algtekst:
  https://github.com/fishaudio/fish-realtime/blob/main/LICENSE
- HF kollektsioon (tootelehelt lingitud):
  https://huggingface.co/collections/fishaudio/fish-audio-realtime1-mini
- Kogukonna kvantiseerimised (loendus, alampiir):
  https://huggingface.co/prithivMLmods/realtime1-mini-thinker-GGUF
  https://huggingface.co/mwalol/realtime1-mini-thinker-W4A16
  https://huggingface.co/aktor-lab/Fish-Realtime1-Mini-Thinker-EXL3-4.0bpw
  https://huggingface.co/Jmica/Fish-Realtime1-Mini-GGUF-audiocpp
