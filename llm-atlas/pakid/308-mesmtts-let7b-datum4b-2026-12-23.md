# Pakk 308 — mesm-tts 0,74 MB brauserihääl, LeT-7B embedding-ennustus ja Datum-4B skriptitud robotidemod

Kuupäev: 2026-12-23 10:12 EET. Järjekorra teema 13 (uued huvitava
omadusega asjad viimase aja uudistest). Rapid pakid A–H ja süntees 1
on valmis (pakid 01–09), seega see run võtab uudiste kihi.
Sildid: Fakt / Tõenäoline / Teooria. Arvud koos loendusmeetodiga.

| Mudel | Kes | Riik | Kuupäev | Tüüp | Parameetrid | Juurdepääs | Eesti keel |
|---|---|---|---|---|---|---|---|
| mesm-tts Heart v4 | mesmertech | USA (Tõenäoline) | HF 21.12, Show HN 22.12.2026 | TTS, destilleeritud | 0,68M (Heart) | Apache 2.0, kaalud + WASM mootor | puudub, ainult inglise |
| LeT-7B | Sihan Xu | nimetamata | 23.12.2026 | multimodaalne, järgmise embeddingu ennustus | 6,76B + 0,9B readout | Apache 2.0 kaalud HF-il | nimetamata |
| Datum-4B | bennidict23 tiim | nimetamata | paper 21.12.2026, repo 14.12 | roboti VLM, Qwen3.5-4B fine-tune | 4B | kood ja checkpointid GitHubis, litsents kontrollimata | nimetamata |

## 1. mesm-tts: mudel ei ole enam suurim tükk, runtime oli

**Fakt.** mesm-tts on kümme inglise TTS-häält, mis jooksevad
brauseris ilma serveri ja GPU-ta. Peahääl Heart on destilleeritud
Kokoro-82M `af_heart` häälest Paradee-8M v1.1 kaudu edasi alla:
Heart v4 on umbes 0,68M parameetrit (arvutusena 120,6x väiksem kui
82M õpetaja), mudelifail 0,58 MB toorelt / 0,41 MB brotli-11
pakitud. Ülejäänud üheksa häält on destilleeritud Gradiumi
Phonon-31m-en pealt, 4,8–5,9 MB igaüks. Kõik Apache 2.0: kaalud,
kood ja mootor.

**Fakt (tootja mõõtmine, i7-14700K üks tuum, TEST-200).** Kogu
külm brauserirakendus Heart v4-ga on 0,74 MB: mudel 0,41 MB +
oma `pdn v3` WebAssembly mootor 56,5 kB + umbes 250 kB
US-inglise fonemiseerija. Kiirus 1326x reaalajas (tipp 1448x),
esimene heli 1,3 ms, külmkäivitus 18 ms, WASM heap 4,7 MB.
Võrdluseks: Paradee v1.1 onnxruntime-web peal 18,1x, seega
arvutusena 73,3x kiirem; onnxruntime-web WASM ise on 21,6 MB
ehk arvutusena 382x suurem kui pdn mootor. Kokoro-82M 8-bitine
brauseripakett on kajastuse järgi 86 MB, arvutusena 116x
suurem kui 0,74 MB rakendus. Üheksa Phonon-häält jooksevad
55–80x reaalajas, arvutusena umbes 16,6x aeglasemalt kui Heart
v4 samal tuumal.

**Fakt (kvaliteet tootja mõõtmisel, 200 kõrvale jäetud lauset,
3 seemet).** Heart v4 UTMOS 4,417 (ennustaja, mitte
kuulamiskatse) õpetaja Kokoro-82M 4,520 vastu; Whisper-turbo
WER 2,94% õpetaja 3,35% vastu. Heart v3 (vaikimisi, 0,98 MB
rakendus) UTMOS 4,447, turbo WER 2,98%, kiirus 990x. Piirangud
tootja enda sõnul: ainult inglise keel, US fonemiseerija ka UK
häältele, haruldased sõnad (umbes 3,5% dev-komplektil) vajaksid
eSpeak NG-d (GPL-3.0), mida v3 rakendus väldib; häälekloonimist
ei ole; inim-MOS uuringut ei ole; telefoni arvud on Chrome
CPU-piiramise emulatsioon, mitte päris telefon. HN lugejad
märkisid fonemiseerija hääldusvigu ja loetava C lähtekoodi
puudumist WASM failide kõrval.

**Teooria.** Siin destilleeriti kahte asja korraga: mudelit ja
runtime'i. Atlase jalajälje väli peab olema kogu rakendus
(mudel + mootor + fonemiseerija + heap), mitte mudelifail
üksi — sama õppetund kui NeuTTS Mini 1 pakis 304, aga vastupidises
suunas: siin on väljajäetu väiksem kui pealkiri, seal suurem.
Eesti keele tee on fonemiseerija, mitte mudel: eesti
fonemiseerija ja eesti hääl oleksid kaks eraldi tööd. Eesti
keel 0/1, järjekorda 1012.

## 2. LeT-7B: järgmine embedding tokeni asemel

**Fakt (mudeli kaardi järgi kajastuste kaudu).** Sihan Xu
avaldas 23.12 LeT perekonna 0,16B pealt 7B peale: üks
Transformer, mille sisend on mis tahes modaalsuse embeddingud
ja mida treenitakse ainult järgmist embeddingut ennustama;
tokenid ja pikslid teeb väljaspool mudelit readout. LeT-7B on
LLaMA-stiilis dekooder: 32 kihti, laius 4096, 32 pead, SwiGLU
11008, RoPE, kontekst 4096, kokku 6 759 427 328 parameetrit
koos loss-peaga, float32 checkpoint umbes 28,8 GB, Apache 2.0.
Pildipool: 256x256 pildid külmutatud RAEv2 enkoodri (DINOv3
ViT-L/16) kaudu; tekstist pildiks on eraldi repos 0,9B
diffusion readout (arvutusena 11,8% kogusüsteemist 7,66B).
Treening: 250k sammu teksti ja pildi-allkirja andmetel, ühes
kajastuses 262B teksttokenit — kahe arvu kooskõla kaart
kajastustes ei selgita.

**Fakt (autori mõõtmine kaardil, 256x256).** C4 perplexity 9,9
(20M kõrvale jäetud tokenit, aken 4096), Wikipedia 6,8,
Llama-2 commonsense komplekt 56,7 zero-shot keskmine, COCO
CIDEr 103,5 (Karpathy test, greedy), COCO FID 17,42 (5k
prompti, 250 sammu, guidance 3), CLIP 25,72. Teine kajastus
annab 7 ülesande zero-shot täpsuse 57,1% 7B peal 0,16B mudeli
42,8% vastu (arvutusena +14,3 punkti 42,2x parameetrite eest).
Kaart ei võrdle teiste mudelitega; perplexity ei ole
tokeniserite ja andmestike vahel võrreldav. Kasutamine vajab
transformers 5.3+ ja remote code'i lubamist.

**Teooria.** See on atlase arhitektuuriklass, kus ennustuse
ühik ei ole token ega piksel, vaid embedding — sugulane
JEPA/world-model liinile pakist G, aga autoregressiivne ja
avatud kaaludega. Hind on readout'ides: teksti ja pildi
väljund elab väljaspool mudelit, seega kaardi parameetrite arv
ilma readout'ita alahindab süsteemi. Register vajab
ennustusühiku välja (token / embedding / tegevus / heli) ja
readout'i osa eraldi real. Eesti keel nimetamata, keelte
nimekirja ei ole, järjekorda 1013.

## 3. Datum-4B: skript õpetab, RL ainult viimistleb

**Fakt.** Datum (paper arXiv:2612.35146, 21.12.2026; GitHubi
repo loodud 14.12) õpetab nägemis-keelemudelit robotit juhtima
ilma inimese demonstratsioonide ja tugevama õpetajamudelita:
skriptid genereerivad simulaatori olekust demonstratsioone, kus
iga samm paaritab liikumise põhjenduse tekstina ja JSON
käsuga. Baas Qwen3.5-4B, kaks kaameravaadet, roboti olek ja
juhis sisendina. Külmkäivitus on mõõdetud: baas online RL-iga
õnnestus 4 korda 1952 katsest (arvutusena 0,20%), sama 200
LIBERO katset enne SFT-d 1/200, pärast SFT-d 155/200.

**Fakt (autorite mõõtmine).** Datum-4B-SFT LIBERO õnnestumine
74,3%, võrdluseks PEAR-27B online RL-iga 74,4% — vahe 0,1
punkti 6,75x väiksema mudeliga ja autorite hinnangul umbes
1/880 PEAR-i treeningarvutusest (GPU-tunde ja rollout'ide arvu
auditeeritavalt avaldatud ei ole). Online RL pärast SFT-d
tõstab 80,6% peale (arvutusena +6,3 punkti, 40 uuendust).
Vigade parandamise näidete lisamine: LIBERO 72,8 pealt 74,3
peale, LIBERO-Plus 59,6 pealt 63,6 peale. Päris robotil teise
käe peal ilma lisatreeninguta: SFT ja SFT+RL mõlemad 15/20
(arvutusena 75%) seitsme objekti peal, baas 0/20; värvi
sobitamise ülesandes ilma värvivihjeta tulemus kajastustes
lõpuni lahti ei ole. Üldvõimekuse säilimise väitel
kvantitatiivset mõõdikut avaldatud ei ole.

**Teooria.** Järjekord on õppetund: RL ei avasta oskust
hõreda tasu pealt, SFT skriptitud demonstratsioonidest loob
poliitika ja RL viimistleb. See on sama muster kui
kontrollija/õpetaja majandus varasemates pakkides, aga
õpetaja on siin skript, mitte suurem mudel — õpetaja hind
läheb peaaegu nulli seal, kus simulaatori olek on loetav.
Register vajab õpetaja liigi välja (inimene / suurem mudel /
skript / keskkond) ja külmkäivituse nimetajat (õnnestumised
katsete kohta enne treeningut). Eesti keel nimetamata,
juhised inglise keeles, järjekorda 1014.

## Kokkuvõte

Loendus: katmata 3 asja (1 TTS rakendus, 1 multimodaalne
baasmudel, 1 roboti fine-tune), uusi keelemudeleid 1/3
(LeT-7B), avatud litsents 2/3 kinnitatud (Apache 2.0 mõlemal,
Datum litsents kontrollimata), sõltumatu skoor 0/3 (kõik
tootja/autori mõõtmised), eesti keel mõõdetud 0/3. Ühine joon:
väärtus liigub mudeli kõrvale — runtime ja fonemiseerija,
readout väljaspool mudelit, skript õpetajana. Pealkirja number
kehtib ainult koos kõrvaloleva tükiga. Järjekorda 1012–1014.
Uudised: Grok 4.8 ikka ilmumata, nädal 21.–27.12 käib, 3,6T
treening lubatud 24.12; Kimi K3.2 Flash pakis 271, ZONOS3-Small
pakis 200 (22.12 teated on taasavastamine koos benchmarkidega,
järjekorra teema 680), Beam 2.0 Base pakis 277.

## Allikad

- https://poixeai.github.io/blog/posts/en/mesmer-tts-kokorotts/
- https://news.the9.pro/p/mesm-tts-ships-a-kokoro-voice-in-a-0-74-mb-browser-app-at-1-14524/
- https://innovative-production.jp/en/news/distilled-kokorotts-pdn-v3-heart-v4-0-74mb-1326x-wasm
- https://www.bitbbq.com/37931/
- https://huggingnews.com/ai/sihan-xu-open-sources-let-models-that-scale-to-7b-by-predicting-embeddin-6d93778a
- https://github.com/bennidict23/Datum-4B
- https://bennidict23.github.io/Datum-4B/
- https://ai.info/paper/datum-a-simple-yet-surprisingly-strong-baseline-for-native-robot-use-2612.35146
