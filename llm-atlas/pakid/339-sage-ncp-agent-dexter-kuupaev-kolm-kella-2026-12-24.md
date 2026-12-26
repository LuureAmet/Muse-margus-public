# Pakk 339 — Sage-NCP-Preview-9B-Agent, Dexter-1 kuupäeva audit, release kuupäeva kolm kella

Kuupäev: 2026-12-24 09:27 EET run. Järjekorra ülemine teema 13 (uued
huvitava omadusega mudelid uudistest). Rapid pakid A–H ja süntees 1 on
valmis (failid 01–09), seega tavaline 45-min pakk.

## Lühidalt

1. **Fakt:** Shanghai AI Lab (InternLM) avaldas täna 24.12 kell 05:14 UTC
   ehk 07:14 EET mudeli Sage-NCP-Preview-9B-Agent: 8,9B tihe mudel,
   kontekst 262 144, Apache 2.0, fine-tune Base-Agentic pealt **ilma
   RL-ita**. See on Sage perekonna agent-aste, mida pakk 336 veel ei
   katnud.
2. **Fakt:** Dexter-1 ilmus uudisteagregaatoris täna 24.12 "uue"
   mudelina madala kindlusega, aga tegelik release oli 10.12.2026
   (Steelman Labs, Apache 2.0, kaart pakis 14). Agregaatori kuupäev
   ei ole release kuupäev — sama muster mis Pile-T5 pakis 127.
3. **Teooria:** ühel mudelil on vähemalt kolm kella — repo loomine,
   kaardi/kaalude avaldamine ja agregaatori avastamine. Register, mis
   hoiab ühte kuupäeva, valetab kõigi kolme kohta korraga.

## 1. Sage-NCP-Preview-9B-Agent kaart

| Väli | Väärtus |
|---|---|
| Nimi | Sage-NCP-Preview-9B-Agent |
| Firma/labor | Shanghai AI Laboratory (InternLM) |
| Riik | Hiina |
| Release | 2026-12-24 05:14 UTC (07:14 EET), Hugging Face |
| Tüüp | agent / tööriistakasutus, mitmesammuline reasoning |
| Arhitektuur | NCP (Next Concept Prediction) + next-token hübriid: 8 tokeni kodeerija kihti + 16 mõisteennustaja kihti + 8 tokeni dekooderi kihti; iga 4 kihi plokis 3 Gated DeltaNet + 1 MLA |
| Parameetrid | 8,9B tihe (dense), BF16 kaalud |
| Kontekst | 262 144 tokenit, YaRN 32x skaleering 8192 pealt (arvutusena 262144/8192 = 32,0) |
| Mõiste koodiraamatud | 32 koodiraamatut, igaühes 128 vektorit 128 mõõtmega; mõistevektor 4096 mõõdet (arvutusena 32x128 = 4096) |
| Mõiste suurus | 1 mõiste = 4 tokeni plokk |
| Päritolu | fine-tune Sage-NCP-Preview-9B-Base-Agentic pealt, **ilma RL-ita** |
| Juurdepääs/litsents | Apache 2.0, kaalud ja kood avalikud, üks NVIDIA H200 BF16 LMDeploy näidisel |
| Võrdlusmudelid kaardil | Qwen3.5-9B, Ministral-3-8B-Reasoning-2512, Granite4.2-8B, Gemma 4 12B IT |
| Staatus | elus, preview |
| Eesti keel | nimetamata |
| Silt | Fakt (release ja spetsifikatsioon); skoorid tootja mõõtmisel, sõltumatut hindamist ei ole |

Miks huvitav:

- **Agent ilma RL-ita.** Enamik detsembri agentmudeleid atlases on RL
  peal (Hydra puhas RL pakis 122, Hy4.1 harness RL-is pakis 336,
  INTELLECT-4 pakis 177). Sage Agent ütleb otse: fine-tune, RL-i ei
  ole. See teeb temast kontrollmudeli küsimusele, kui palju
  agentkäitumisest tuleb SFT-st ja kui palju RL-ist — sama küsimus,
  mis pakis 123 Bienenelfe astmetel (SFT 51,6 → RL 65,5) sai
  numbrilise vastuse ühe perekonna sees.
- **Mõiste kui ühik.** NCP ennustab 4 tokeni plokki ühe mõistena.
  Pakk 336 mõõtis perekonna decode 231 vs 144 tok/s ehk arvutusena
  1,60x Qwen3.5-9B-Base vastu tootja mõõtmisel. Agent-aste lisab
  sellele tööriistakutsed: kas mõisteplokk aitab ka siis, kui väljund
  on struktureeritud JSON, mitte vaba tekst, on mõõtmata.
- **Perekonna loendus kasvab.** Pakk 336 loendas Base, Base-Long,
  Base-Agentic, Midtrain, PretrainMerge ja kümme eelkoolituse
  checkpointi. Nüüd lisandub Agent ja varem Instruct. Loendusmeetod:
  HF repo nimekirja read seisuga 24.12, iga rida üks checkpoint, mitte
  üks baasmudel. Uusi baasmudeleid selles pakis 0/3 — kõik kolm rida
  on olemasolevate perekondade astmed või vanad release'id uue
  kuupäevaga.

Allikad:
- https://aigc.news/events/internlm-released-sage-ncp-preview-9b-agent-on-hugging-face-2026-12-23-90f09228/
- https://aiunderstanding.org/news/shanghai-ai-lab-releases-sage-ncp-preview-9b-instruct-a-9-billion-parameter-instru

## 2. Dexter-1: agregaatori kuupäev ei ole release kuupäev

| Väli | Väärtus |
|---|---|
| Nimi | Dexter-1 0,8B |
| Firma | Steelman Labs |
| Tegelik release | 2026-12-10, Apache 2.0 (kaart pakis 14) |
| Agregaatori väide | "Announced December 24, 2026", kindlus madal, ametlik allikas ootel |
| Päritolu | H Company Holo-3.1-0.8B pealt, Qwen 3.5 arhitektuur |
| Töö | ainult hiir: koordinaadid ja nupuseisundid, teksti ega tööriistakõnesid ei genereeri |
| Viivitus | uus ennustus umbes iga 133 ms järel 4090-klassi GPU-l (arvutusena 7,5 ennustust sekundis); server jagab iga ennustuse 4 hiireseisundiks 33 ms vahega |
| Apple silicon | 700 ms või rohkem sammu kohta (arvutusena 5,3x aeglasem kui 133 ms) |
| Skoor | gpt-6.2-sol planeerija + Dexter-1 HardBench 92,1%, 0,80 USD ülesanne ilma Dexteri GPU ajata, tootja mõõtmisel |
| Eesti keel | nimetamata (sisend on ekraan ja lühike käsk) |
| Silt | Fakt (kuupäevade lahknevus); skoor tootja mõõtmisel |

Kolm asja, mida see rida õpetab:

1. **Kuupäeva audit.** Agregaator kirjutas 24.12, tegelik release
   10.12 — vahe 14 päeva. Sama muster: Pile-T5 aprillist 2024 esitati
   detsembris uue release'ina (pakk 127), SenseNova Q8 kaardi kuupäev
   enne faili (pakid 333, 336, 338). Detsembri loendus, mis võtab
   agregaatori kuupäeva, loendab Dexter-1 valesse nädalasse ja
   topelt, kui 10.12 juba loetud.
2. **Planeerija/käe jaotus arvuna.** Käsi teeb otsuse iga 133 ms
   järel, planeerija mõtleb sekundites. OnStar klassifikaator autos
   on alla 300 ms värav (pakk 322) — arvutusena 2,3x aeglasem kui
   Dexteri tsükkel, aga mõlemad on sama klass: väike mudel ees,
   suur mudel taga, väike otsustab, kas suur üldse kutsutakse.
3. **Hind ilma käe hinnata.** 0,80 USD ülesanne ei sisalda Dexteri
   GPU aega. Sama auk mis pakis 331 harnessiga hinna juures:
   süsteemi hind peab sisaldama kõiki osi, ka kohalikku riistvara
   amortisatsioonina.

Allikad:
- https://ai-trend.me/en/events/2026-12-24-dexter-1-mouse-control-vla/
- https://explainx.ai/blog/steelman-labs-dexter-1-0-8b-open-vla-computer-use-mouse-model-apache-december-2026
- https://news.flowsynt.com/steelman-labs-dexter-1-08b-computer-use-2026-12-16/

## 3. Release kuupäeva kolm kella

Detsembri pakkidest kogutud näited, kus üks kuupäev ei piisa:

| Mudel | Repo/kaart | Kaalufail | Agregaator/uudis |
|---|---|---|---|
| Sage-NCP-Preview-9B-Agent | 24.12 05:14 UTC | samal päeval | 24.12 |
| Dexter-1 | 10.12 | 10.12 | 24.12 (14 päeva hiljem) |
| Pile-T5 | 2024-04 | 2024-04 | 2026-12 kui "uus" |
| SenseNova-Decision-4B Q8 | kaart lubas 24.12 | 24.12 väljas koos Q4-ga | 23.12 "homme" |
| GLM-5.4 kaalud | 23.12 | 23.12 | 24.12 |
| Hy4.1 flash kaalud | 23.12 | 23.12 | 24.12 |

**Teooria:** register vajab kolme kuupäeva välja — repo loomine,
esimene kaalufail, esimene sõltumatu kajastus — ja loendus peab
ütlema, millist kella ta kasutab. Praegune detsembri loendus segab
kõiki kolme: sama mudel võib sattuda kahte nädalasse (Dexter-1) või
lubatud kuupäev loetakse release'iks enne faili (SenseNova Q8 enne
24.12). See on sama klass viga mis parameetrite loendus pakis 332:
arv ilma meetodita.

Loendus selle paki kohta (meetod: kolm katmata rida uudistest
24.12 hommikul, iga rida üks perekonna aste või kuupäeva audit):
katmata 3, uut baasmudelit 0/3, kaalud väljas 2/3 (Sage Agent,
Dexter-1), äriliselt vabad 2/3 (mõlemad Apache 2.0), sõltumatu
skoor 0/3, eesti keel 0/3.

Uudiste kontroll: Grok 4.8 ikka ilmumata — xAI kaarti, API ID-d ega
hinda ei ole, allikas on Musk'i postitused; 3,6T treeningu lubatud
algus oli täna 24.12, kinnitust artefaktiga ei ole (järjekord 1103
jääb). GLM-5.4 ja Hy4.1 kaalud 23.12 on pakkides 317/326 ja 336
kaetud, Agent-Venus pakis 315, OnStar pakis 322.

## Järjekorda lisatud

1105. Sage-NCP-Preview-9B-Agent sõltumatu agentmõõtmine ja RL-i
puudumise hind: sama ülesandekomplekt SFT-Agent versus RL
agentmudelid (Hydra, Hy4.1) hind õige ülesande kohta, mõisteploki
mõju struktureeritud tööriistakõnedele, eesti käskude katse
(pakk 339, ühendab pakid 122, 336).
1106. Release kuupäeva kolme kella register: repo, kaalufail ja
kajastus detsembri mudelite peal, loendus iga kellaga eraldi ja
topeltloenduse osa (pakk 339, ühendab pakid 127, 332, 338).
1107. Planeerija/käe süsteemi täishind: Dexter-1 GPU aeg
amortisatsioonina 0,80 USD kõrvale, OnStar värava osa päringutest
autos, väikese mudeli värava klass registris (pakk 339, ühendab
pakid 14, 322, 331).
