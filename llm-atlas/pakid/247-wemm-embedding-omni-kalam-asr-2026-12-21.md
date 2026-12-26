# Pakk 247 — WeMM-Embedding-Omni otsib heli järgi; Kalam 74M CPU peal

Kuupäev: 2026-12-21 12:27 EET. Järjekorra teema 13 (uued huvitava
omadusega mudelid uudistest). Kaks katmata asja: Tencenti
WeMM-Embedding-Omni pere (10.12, uudistes uuesti 21.12; WeMM-Video
osa järjekorra teemast 544) ja Kapture CX Kalam (21.12). Ühendav
küsimus: heli on omaette otsingu- ja sisendkiht — Tencent paneb
heli vektorruumi, Kapture paneb 55 000 tundi India kõnet 74M
mudelisse. Sildid: Fakt / Tõenäoline / Teooria.

## Kaardid

| Väli | WeMM-Embedding-Omni | Kalam |
|---|---|---|
| Tegija / riik | Tencent WeChat Vision / Hiina | Kapture CX / India (Bengaluru) |
| Release | 08.–10.12.2026, arXiv 2612.15097 | 21.12.2026 |
| Tüüp | embedding, tekst/pilt/dokument/heli/video ühes ruumis | kõnetuvastus (ASR) |
| Parameetrid | 0,9B / 3B / 5B / 9B / 35B-A3B | 74M nimeline, checkpoint 72,6M |
| Päritolu | WeMM-Video (20.11) peal, Whisper + Q-Former helitorn | OpenAI Whisper-base peal |
| Juurdepääs | Apache 2.0 kaalud+kood, BF16/FP8/GGUF, API puudub | CC BY-NC 4.0, ainult mitteäriline, HF tasuta teadustööks |
| Huvitav omadus | video otsitav heliriba järgi, Matryoshka 64 mõõtmeni | umbes 55 000 h India kõnet, jookseb tavalisel CPU-l |
| Keeled | mitmekeelne väide, eesti keel nimetamata | hindi, India inglise, Hinglish; eesti keel puudub |
| Staatus | väljas, sõltumatu skoor puudub | väljas, tulemused ise raporteeritud |

Allikad: https://modelbrief.app/wemm-embedding-omni/ ja
https://neurohive.io/en/news/wemm-embedding-omni-tencent-omnimodal-embeddings/
ja https://explainx.ai/blog/wemm-embedding-omni-tencent-open-omnimodal-embeddings-text-image-audio-video-december-2026
ning https://www.prnewswire.com/in/news-releases/kapture-cx-pioneers-a-new-approach-to-training-ai-models-for-india-302972696.html
ja https://aipost.in/news/kapture-cx-kalam-ai-speech-recognition-model-hindi-hinglish/
(kõik loetud 2026-12-21).

## 1. WeMM-Embedding-Omni: suurim ei ole parim

**Fakt:** viis suurust, täismõõtmed 1024 / 2048 / 2560 / 4096 /
2048. Heli lõigatakse akendeks: 0,2 s väikestel (5 tokenit/s),
0,1 s suurematel (10 tokenit/s), arvutusena minut heli on 300
või 600 tokenit. Matryoshka kärpimine 64 mõõtmeni ilma uue
läbimiseta; päring ja indeks peavad sama mõõdet kasutama.

**Fakt:** tootja mõõtmisel MMEB-v3 (190 ülesannet) 58,1 kuni
65,4 suuruse järgi. Aga 9B võidab 35B-A3B heli peal: MAEB 67,0
vastu 64,6 (arvutusena +2,4 punkti) ja pildi alamskooris 81,1
vastu 80,8; 35B-A3B juhib ainult kogusummas ja video+heli
MVEB-is 71,3 vastu 70,4. Kõik viis võidavad Gemini Embedding 2
heli ja video+heli komplektides (ka 0,9B MVEB 63,2 vastu 50,0,
arvutusena +13,2), aga puhta teksti MTEB tüübikeskmises kaotavad
kõik viis: 51,2–59,8 vastu Gemini 61,2. Sõltumatut kordust ei
ole, Transformers peab olema täpselt 5.11.0.

**Fakt:** alus on WeMM-Video (17.11 repod vaikselt, kaalud
20.11, arXiv 2611.26409): 2B/4B/9B Qwen3.5 peal, 35B-A3B
Qwen3.6-35B-A3B peal, helikooder Qwen2.5-Omni pealt, Apache 2.0,
20 repot neljas suuruses viies vormis. Video-MME heliga 9B 85,1
ja 35B-A3B mõtlemisrežiimis 86,4 tootja tabelis, Gemini-3.0-Flash
88,6 ees. Tencent ehitab Alibaba selgroo peale, mitte oma Hy
peale — sugupuu läheb üle firma piiri.

**Teooria:** embeddingu kaart vajab modaalsuse kaupa eraldi
skoori, mitte üht kogusummat: kogusumma järjestab 35B-A3B
esimeseks ja peidab, et heliülesandel on 9B parem ja odavam
(üks GPU kahe asemel). Eesti nurk: eesti keel nimetamata,
mitmekeelne MTEB number keelte kaupa lahti ei ole — eesti
otsingu protokolli (pakk 86) kandidaat 0,9B GGUF kujul, kui
eesti teksti ja heli peal mõõta.

## 2. Kalam: andmemeetod, mitte skaala

**Fakt:** Kalam on Whisper-base (74M) kohandus, checkpoint
72,6M kaalu, treenitud umbes 55 000 tunni India kõne peal,
arvutusena umbes 757 tundi iga miljoni parameetri kohta. Hindi
FLEURS WER 15,5 protsenti mudelikaardil (pressiteade ütleb
"standardne hindi hindamine" testi nimetamata), Vaani hindi
benchmarkis tootja sõnul parim teiste tiimide avatud mudelite
seas. Tulemused ise raporteeritud, sõltumatut hindamist ei
viidata. Litsents CC BY-NC 4.0: teadustöö tasuta, äriline
kasutus Kapture kaudu — "open source" pressiteates, mitteäriline
kaardil.

**Tõenäoline:** 15,5 protsenti FLEURS hindi peal ei ole sama
klass kui suured ASR-id samal testil; võit on hinna ja koha
peal: CPU, 72,6M, koodivahetus Hinglish ühe mudeliga. Eesti
võrdlus: tinyasr 42 MB ja BuzzASR parv (pakid 63–64) on sama
loogika — väike ükskeelne mudel oma korpusega võidab üldmudeli
oma keeles, kui korpus on suur. Eesti korpus on 62 h valideeritud
(pakk 64), India oma 55 000 h, arvutusena umbes 887 korda
suurem — meetod ei kopeeri ilma andmeteta.

**Teooria:** ASR kaart vajab treeningtundide ja keele korpuse
suuruse välja parameetrite kõrvale: Kalam 74M / 55 000 h ja
eesti mudelid väikese korpusega on eri režiimid sama suurusklassi
sees. Litsentsi silt ja kaardi litsents eraldi väljadena, nagu
pakis 73.

## 3. Ühendus ja järjekord

**Teooria:** mõlemad teevad helist esmaklassi sisendi ilma
suure keelemudelita: Tencent otsib heli vektorist, Kapture
kirjutab heli tekstiks CPU-l. Register hoiab mõlemat oma
klassina (embedding modaalsuste kaupa, ASR tundide kaupa),
mitte vestlusmudelite edetabelis.

Loendus: 2 katmata release'i (5 + 1 checkpointi), kaalud väljas
2/2, äriliselt vaba 1/2 (Apache 2.0 versus CC BY-NC 4.0),
sõltumatu skoor 0/2, eesti keel 0/2. Ülejäänud 20.–21.12
lipulaevad pakkides 140–246, Grok 4.8 ikka ilmumata. Järjekorda
825–827: WeMM-Embedding-Omni 0,9B eesti katse; Kalam andmemeetod
ja Vaani tabel algallikast; heli-embeddingute loendus registris.
