# Pakk 143 — SenseNova Realita V1.0: voogedastav digitaalne inimene, litsentsiahel ja reaalaja hind

Kuupäev: 2026-12-18 07:12 EET. Järjekorra teema 500 (pakist 142 uudiste kontroll).
Allikad loetud 2026-12-18: tootja HF kaart, GitHub repo, sõltumatud ülevaated
(Tokenstrom, ModelBrief). Kõik jõudlusarvud on tootja mõõdetud, sõltumatut
kordust ei leitud — silt iga arvu juures.

## 1. Kaart

| Väli | Väärtus |
|---|---|
| Nimi | SenseNova-Realita V1.0 |
| Firma / riik | SenseTime (SenseNova mudeligrupp), Hiina |
| Release | kaalude repo 02.12.2026, inference-kood avalik 10.12.2026, ametlik teade + ettevõtte API 11.12.2026 (Fakt, HF metaandmed ja repo Latest News) |
| Tüüp | reaalajas voogedastav audio-video digitaalne inimene (avatar), mitte teksti-LLM |
| Arhitektuur | MiniMax-H3 baasil fine-tune, tükkhaaval (chunk) generatsioon, 4 denoising-sammu tükki kohta (Fakt, HF kaart) |
| Parameetrid | avaldamata; täis checkpoint umbes 144 GB, FP8 umbes 63,1 GB (Fakt, ülevaated HF metaandmetest) |
| Sisend/väljund | üks referentspilt + globaalne prompt + liikumispromptid; väljund sünkroonne video+audio 24 fps, tükk 17 kaadrit = 0,71 s |
| Juurdepääs | kaalud HF-il ungated, FP8 ja GGUF LightX2V kaudu; ettevõtte reaalaja video-API taotluse peale (Basic/Agent × Lite/Pro) |
| Litsents | kood Apache 2.0; kaalud MiniMax H3 Community License (mitte Apache) |
| Äpid | ettevõtte avatar/API, SenseTime NIA toode (ülevaate väide) |
| Staatus | elus, GA-väide tootja poolt; sõltumatu hindamine puudub |

## 2. Kolm režiimi — kus hääl tuleb

| Režiim | Sisend | Väljund | Kontroll |
|---|---|---|---|
| Ref2VA | pilt + tekst, hääl kirjeldatud promptis | kõne + video | mudel leiutab hääle |
| RefA2V | pilt + valmis helirada | video, huuled heliga sünkroonis | hääl ja ajastus kasutaja omad |
| RefA2VA | pilt + tekst + referentshääl | uus kõne referentsi tämbriga + video | häälekloonimine |

Fakt: kolm režiimi ühe checkpointi sees, vahetus muudab hääle päritolu, mitte
tegelast (HF kaart). Võrdlus pakiga 140 (Inkling Interaction): seal on
full-duplex vestlus fork-mehhanismiga tööriistade jaoks, siin on väljund
video+audio koos ja juhtimine liikumispromptidega iga tüki kohta. Mõlemad on
"reaalajas", aga mõõtühik erineb: Inkling mõõdab vooru ja tööriista, Realita
kaadrit sekundis ja promptivahetuse viivitust.

## 3. Reaalaja hind arvudes (tootja mõõdetud, offline)

LightX2V FP8, RTX 5090 (32 GB kaart), steady-state offline benchmark (Fakt,
HF kaart): 544p nelja kaardiga RefA2V 27,35 fps / RefA2VA 27,77 fps; 768p
kaheksa kaardiga 24,78 / 25,34 fps. Vaikimisi native-konfiguratsioon: neli
NVIDIA Hopper GPU-d ühes sõlmes, SP4, FlashAttention-3.

Ühe kaardi tabel (tootja arvud ülevaadete kaudu): 544×960 üks kaart 6,96 fps,
768×1344 üks kaart 4,27 fps. Arvutus: 24 / 6,96 = 3,4x liiga aeglane 544p
juures; 24 / 4,27 = 5,6x 768p juures. Ühe kaardi preset lisati 11.12, aga
"jookseb ühel kaardil" ei ole "reaalajas": kümnesekundiline klipp võtab
544p juures umbes 35 s (Tokenstromi arvutus tootja arvudest).

Promptivahetuse viivitus: tükk 0,71 s, aga uue juhise nähtav mõju tuleb
ülevaadete arvutuses umbes 1,35 s (4 kaarti, 544p) kuni 7,53 s (1 kaart, 768p)
pärast. Fakt: demo näitab 31 liikumisjuhist 22,2 s jooksul, enamik hakkab
reageerima ühe tüki sees (tootja väide). Tootja enda märkmed nimetavad neli
ebaõnnestumise liiki: jääk (vana poos jääb), segunemine, asendus, hilinemine.
See on ausam artefakt kui demo ise: tabamuse definitsioon on kirjas.

24 tunni väide: üks pidev RefA2V jooks, avalik tõend on neli 6-sekundilist
katkendit tundide 0/8/16/24 juurest (Fakt, HF kaart). Sõltumatult
kontrollimata (Fakt: kordust ei leitud). Loendusmeetod: 4 katkendit × 6 s =
24 s tõendit 86 400 s väite kohta, ehk 0,028% jooksu pikkusest.

## 4. Litsentsiahel — avatuse neli kihti ei liigu koos

Fakt: inference-kood Apache 2.0 (OpenSenseNova repo). Kaalud on MiniMax-H3
tuletis ja käivad MiniMax H3 Community License alla: ülevaadete järgi
territoorium välistab EL-i, Ühendkuningriigi, Lõuna-Korea ja USA ning üle
20M USD aastakäibe on vaja eraldi luba. HF kaardil litsentsiväli tühi
(teema 500 märge), tingimus on kaardi tekstis ja baasi litsentsis — silt ja
tekst lahknevad, sama muster nagu pakis 73 (litsentsi pesemine) ja pakis 139
(Mistral MIT 1 mld piiriga).

Teooria: region-lock ei ole enam ainult API värav, see reisib kaalude
litsentsis tuletiste kaasa. Eesti kasutaja jaoks on Realita kaalud
litsentsi järgi väljaspool lubatud territooriumi, kuigi failid on ungated
alla laetavad. Register vajab välja "territoorium litsentsis" eraldi
"region-lock API-s" väljast (teema 174 mustri jätk).

## 5. Eesti nurk

Fakt: keelte nimekirja tootja ei avalda; eesti keele tugi on mõõtmata ja
nimetamata. RefA2V režiim on keele suhtes kõige neutraalsem: hääl tuleb
valmis helist, mudel ainult animeerib — eesti kõne saab sisse anda
Neurokõne või salvestusega ja mõõta huulesünkrooni, ilma et mudel peaks
eesti keelt oskama. Ref2VA/RefA2VA eesti katse on eraldi küsimus ja
litsentsi territooriumipiirang tuleb enne katset kirja panna.

Protokoll järjekorda: 20 eesti lauset RefA2V-ga (Neurokõne heli), mõõta
huule- ja pealiigutuse sünkrooni ning tegelase püsimist 10 minuti jooksul;
sama tekst RefA2VA-ga referentshäälega, mõõta eesti häälduse arusaadavust.
Vajab GPU masinat ja litsentsi kontrolli enne jooksu.

## 6. Kuumad leiud

1. **Fakt:** Realita release on kolmes astmes (repo 02.12, kood 10.12,
   ametlik + API 11.12) ja "avatud" jaguneb: kood Apache 2.0, kaalud
   MiniMax H3 Community territooriumipiiranguga (EL väljas), HF
   litsentsiväli tühi. Miks oluline: avatuse silt ilma kihita valetab;
   registri neli välja (retsept, andmed, kaalud, litsents) vajavad viiendat:
   territoorium.
2. **Fakt:** reaalaja lävi on 4× RTX 5090 (544p, 27,77 fps) või 8× (768p,
   25,34 fps) tootja offline-mõõtmisel; üks kaart on arvutusena 3,4–5,6x
   liiga aeglane. Miks oluline: "jookseb ühel kaardil" ja "reaalajas" on eri
   väited, vahe on mõõdetav ühe jagamisega.
3. **Fakt:** 24 tunni püsimise tõend on 24 sekundit katkendeid, 0,028%
   väidetud jooksu pikkusest, sõltumatu kordus puudub. Miks oluline: pika
   horisondi väited (võrdle π1 pakis 138) vajavad tõendi osakaalu välja.
4. **Teooria:** avatarimudelite konkurents liigub tükisuuruse ja
   promptivahetuse viivituse peale (0,71 s tükk, mõju umbes 1,35 s nelja
   kaardiga), mitte ainult pildikvaliteedi peale. Test: sama protokoll
   Inkling Interactioni ja Muse Realtime Voice'i kõrval, viivitus ja
   katkestuse käitumine ühes tabelis.

## Allikad

- HF kaart (LightX2V): https://huggingface.co/lightx2v/SenseNova-Realita-V1.0
- GitHub: https://github.com/OpenSenseNova/SenseNova-Realita
- Tokenstrom ülevaade ja arvutused: https://tokenstrom.com/posts/sensenova-realita-a-real-time-talking-avatar-that-needs-four-gpus-and/
- ModelBrief koond: https://modelbrief.app/sensenova-realita/
- Uudiste kontroll 18.12: https://toolsift.ai/llm-news/2026-12-18/ (uus
  katmata lipulaev ei ilmunud; Mistral 5, Conjectures, EmbeddingGemma ja
  Muse Realtime Voice on pakkides 139/137 või järjekorras 479/480)
