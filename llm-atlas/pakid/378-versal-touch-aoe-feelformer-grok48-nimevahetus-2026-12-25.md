# Pakk 378 — Versal, Touch-AoE/FeelFormer, Grok 4.8 nimevahetus

Valmis 2026-12-25 14:42 EET. Järjekorra ülemine teema 13 (uued
mudelid uudistest). Uudiste kontroll: LLM-jp-4.2 (pakk 369),
Hy4.1 Flash (pakid 336, 372), BrainToken (pakk 377) ja
Ling-Harness (pakk 373) on atlases kaetud. Katmata kolm:
LatentVerse Versal (24.12, kehamudel Qwen selgrool), Ant
Phecda Labi Touch-AoE ja FeelFormer (arXiv 2612.37032,
22.12, kajastus 25.12, puute ennustamine videost) ja Grok 4.8
nimevahetus 24.12 õhtul (1,7T loopita asemel 1,8T looped,
beeta pärast jõule). Ühine joon: keha ja nimi liiguvad
mudelist eraldi — Versal eemaldab liigese-kanalid, FeelFormer
ennustab puudutust ilma andurita ja Grok 4.8 nimi kandus
kolmandale mudelile enne ühtegi release'i. Eesti keel 0/3
nimetamata.

## 1. Versal — üks checkpoint, roboti liigesed väljas

| Väljad | Väärtus |
|---|---|
| Mudel | Versal-4B / Versal-9B / Versal-16B (tegelikud umbes 4,9B / 9,5B / 18,7B) |
| Tegija | LatentVerse, Peking, Hiina; asutatud mai 2026, Tsinghua doktorid |
| Release | 23.–24.12.2026, kaalud Hugging Face'is, kood GitHubis, tasuta API |
| Arhitektuur | Qwen3.5-4B/9B multimodaalne selgroog + flow-matching tegevusekspert; 16B kolme eksperdi MoT + FLUX-VAE maailmamudel |
| Treening | 21 446 tundi puhastatud avalikke robotidemonstratsioone, tegija sõnul null omandiõigusega andmeid |
| Juurdepääs | CC BY-NC 4.0 kaaludele ja koodile; API üle 40 kehastuse, Pro ja Flash variandid |
| Äpid/kasutus | robotimanipulatsioon keelekäskudega, VQA; äriline tee API kaudu |
| Eesti keel | nimetamata; kuus keelt kaardil loetlemata |

**Fakt (algallikas, HF kaardid):** tegevusliides on
38-mõõtmeline kahe kaamera fikseeritud raamis TCP pluss
20-mõõtmeline propriotseptsioon, 50 sammu tükk, ja
robotispetsiifilisi liigese-kanaleid on null. Kaamera
geomeetria antakse tingimusena kaasa ja keeleannotatsioonid
on hierarhilised aatomkäskude kaupa. Versal-9B üks
checkpoint ilma järeltreeninguta: YAM 92,7 protsenti,
nägemata Tianji 50,9 ja LimX 54,1, keskmine 52,5
protsenti 22 päris ülesandel, tegija mõõtmisel. Arvutusena
on nägemata roboti edu 56,6 protsenti nähtud roboti edust
ja vahe 40,2 punkti — üldistus on olemas, aga pool
tulemusest jääb kehastuse taha. VersalScope simulatsioonis
(360 alamülesannet, 1800 rollout'i) on range edu
kajastuse järgi 8,2 protsenti kolme kehastuse keskmisena:
simulatsiooni ja pärisroboti arvud ei ole sama mõõdupuu.

**Fakt (kiirus ja kohandus):** Versal-9B 68,9 ms tükk
(14,5 Hz) ilma CFG-ta ja 89,2 ms (11,2 Hz) CFG 4,0-ga RTX
PRO 6000 peal, miinimum umbes 20 GB VRAM BF16; 4B 58,1 ms
ja umbes 12 GB, 16B 229,6 ms ja umbes 40 GB. Arvutusena
maksab CFG 9B juures 29,5 protsenti viivitust juurde.
Versal-4B few-shot: 10 SFT demonstratsiooni + 40 DAgger
parandust, umbes 14,8 minutit aktiivset andmeid ülesande
kohta, tõstab nelja kontaktirikka YAM ülesande keskmise
0 pealt 38,8 ja 91,3 protsendile, pi0.5 võrdlus 53,8
protsenti tegija mõõtmisel. Sildi ja tegeliku suuruse vahe:
16B sildiga mudel on 18,7B, arvutusena 16,9 protsenti
sildist suurem; 4B on 4,9B ja 9B on 9,5B.

**Tõenäoline:** litsents on toote osa, mitte juriidiline
lisa: CC BY-NC kaalud avavad uurimise ja suunavad ärilise
kasutuse API-sse, kus kehastusi on üle 40 — rohkem kui
kaaludega testitud kolm. Null omandiõigusega andmeid on
väide puhastatud avalike andmete kohta, mitte tõend, et
avalikud andmed katavad iga kehastuse; 52,5 protsenti
nägemata robotil on selle väite esimene arv. Piir:
sõltumatut kordust ei ole, kuue keele nimekiri puudub ja
eesti käsk on mõõtmata.

## 2. Touch-AoE / FeelFormer — puudutus ennustatakse videost

| Väljad | Väärtus |
|---|---|
| Mudel | FeelFormer-Base, V-JEPA 2.1 ViT-B/16 selgroog |
| Tegija | Ant Digital Technologies Phecda Lab (Ant Group), CASIA ja partnerid, Hiina |
| Release | arXiv 2612.37032 22.12.2026; kaalud, GT ja pseudo-sildid avalikud HF-is |
| Sisend/väljund | 4 järjestikust RGB kaadrit 512x288 + kaamera sisemised parameetrid; käe poos, pinnainteraktsiooniväli, kontakt ja suhteline puutevastus mõlemale käele |
| Treening | 3 epohki, 308 256 optimeerija sammu kaardi järgi |
| Andmed | Touch-AoE GT 645 salvestust, 24 h; pseudo-sildid 1 h / 100 h / 2000 h |
| Juurdepääs | kaalud ja andmed avalikud; litsents kaardil nimetamata otsingulõigus |
| Eesti keel | nimetamata (keel ei ole sisend) |

**Fakt (algallikas, HF kaart ja arXiv):** Touch-AoE GT
kaks testkomplekti: geomeetria 239 salvestust,
1 275 765 paaris kaadrit, 11,81 h; puude 406 salvestust,
1 316 288 kaadrit, 12,19 h. Arvutusena kokku 645
salvestust, 2 592 053 kaadrit ja täpselt 24,00 h.
Stereo video on seotud kindamõõtmisega 252 kohas käe
kohta, iga koht MANO käepinna tipul; arvutusena 504
mõõtekohta kahe käe peale. Ego Hand Interface paneb poosi,
pinnavälja, kontakti ja suhtelise puutevastuse ühele
jagatud käevõrgule. Hindamine 14 avalikul andmestikul;
kahesuunaline välimuse sidumine ja piirkondlik
kontrastiivõpe vähendavad joondatud liigeseviga 2,0 mm
päris kindavideos ja tõstavad vastuse cIoU-d 9,0 punkti
muudetud palja käe videos autorite mõõtmisel. FeelFormer
ületab puutespetsialiste vastuse vIoU-s, arv kokkuvõttes
puudub.

**Fakt (pseudo-sildid):** FeelFormer sildistab neli
egotsentrilist videokogumit (EgoDex, Open-AoE, HumanCOIN
L1, NVIDIA Human-1M) kolmes väljaandes: 1 h, 100 h ja
2000 h, iga väljaanne jagab aja nelja allika vahel
võrdselt. Arvutusena on 2000 h pseudo-silti 83,3 korda
24 h mõõdetud tõde ja iga allikas annab 2000 h väljaandes
umbes 500 h. Autorid valideerivad ülekande päris
oskuslikule käele puute prognoosimisel ja kasu kasvab
metsikvideo hulga kasvades; arvud kokkuvõttes puuduvad.

**Teooria:** see on tokenizeri liigutus puutele: kallis
mõõdetud tõde (24 h, 504 kohta) õpetab mudeli, mis
muudab odava video (2000 h) treeningandmeks ilma
anduriteta. Sama muster nagu BrainToken pakis 377, aga
vastupidine suund: seal sai signaal tokeniteks, siin saab
video puudutuseks. Register vajab pseudo-siltide juurde
õpetaja nime, mõõdetud tõe tunde ja pseudo-tunde suhte.
Piir: litsents, parameetrite arv ja sõltumatu kordus
puuduvad; suhteline vastus ei ole jõud newtonites.

## 3. Grok 4.8 — nimi kandus kolmandale mudelile

| Väljad | Väärtus |
|---|---|
| Mudel | Grok 4.8, nüüd 1,8T looped; enne 1,7T loopita, septembris 2,5T |
| Tegija | xAI, USA |
| Aeg | vahetus teatatud 24.12.2026 22:08 UTC Muski X postitusega |
| Staatus | RL-is ja tõuseb; vähemalt beeta varsti pärast jõule; kuupäeva, hinda, kaarti ega benchmarki ei ole |
| Järgmine | 3,6T looped treening alanud, rohkem unikaalseid andmeid, umbes 20 päeva |
| Eesti keel | nimetamata |

**Fakt (kajastus, Muski postitus mitme väljaande
tsiteerituna):** "We decided to go with the 1.8T looped
model for Grok 4.8, as it far outperformed the 1.7T
unlooped." 1,8T oli varem Grok 4.9 plaan kolme kuni nelja
nädala peale; 1,7T pidi tulema 21.12 nädalal Grok 4.8
nime all. Arvutusena on 1,8T ainult 5,9 protsenti 1,7T-st
suurem, seega väidetav suur vahe ei tule parameetrite
arvust, vaid loopist ja andmetest — aga ühtegi arvu vahe
kohta ei avaldatud. 3,6T on arvutusena täpselt kaks korda
1,8T ja 20 päeva 24.12 pealt annab umbes 13.01.2027
treeningu lõpu, mitte release'i. xAI uudistelehel 4.8
teadet 25.12 kontrolli järgi ei olnud; viimane kirje oli
22.10 Partner Network.

**Tõenäoline:** Grok 4.8 nimi on tähistanud kolme mudelit
enne ühtegi release'i: 2,5T septembris, 1,7T detsembri
keskel, 1,8T looped 24.12. See on sama nime teise mudeli
register pakist 33, aga enne ilmumist: nimi liigub
plaanis, mitte tootmises. Loop liigub samal ajal kolmandale
astmele nagu pakis 375: arhitektuur, lipulaeva nimi,
riistvara eeldus. Piir: beeta saajad, kanal, kontekst ja
hind on kõik avaldamata; "far outperformed" on tegija
väide ilma mõõdupuuta.

## Kokkuvõte loendusega

Loendusmeetod: kolm katmata uudist 25.12 kontrollist,
igaüks ühe kaardina; arvud tegija või autorite mõõtmisel,
kui sõltumatut ei ole nimetatud.

| Mõõt | Arv |
|---|---|
| Katmata teemasid | 3 |
| Uut baasmudelit | 0/3 (Versal Qwen selgrool, FeelFormer V-JEPA peal, Grok ilmumata) |
| Kaalud väljas | 2/3 (Versal CC BY-NC, FeelFormer avalik) |
| Sõltumatu skoor | 0/3 |
| Eesti keel nimetatud | 0/3 |
| Järjekorda lisatud | 1223–1225 |

**Teooria:** keha muutub liideseks ja nimi muutub
plaaniks: Versal kustutab liigese-kanalid, et checkpoint
liiguks robotite vahel; FeelFormer kustutab anduri, et
video muutuks puutetreeninguks; Grok 4.8 nimi liigub
mudelite vahel enne, kui ükski neist väljas on. Register
vajab iga kaardi kõrvale liidese kuju (liiges, TCP,
käevõrk, nimi) ja selle, mis liidese taga vahetus.

## Allikad

- Versal HF kaardid: https://huggingface.co/LatentVerseTech/versal9b ja https://huggingface.co/LatentVerseTech/versal4b
- Versal ülevaade: https://www.xerj.org/science/versal-9b-robot-model
- Versal kajastus: https://supercrzy.com/news/versal-ran-two-unseen-robots-at-52-5-weights-are-noncommercial
- LatentVerse rahastus: https://portal.dailyaibrief.com/news/latentverse-angel-round-versal-robot-foundation-model-gitmbarf
- Touch-AoE HF: https://huggingface.co/datasets/inclusionAI/Touch-AoE
- Touch-AoE arXiv: https://arxiv.org/abs/2612.37032v1
- Grok 4.8 vahetus: https://forklog.com/en/musk-revises-grok-4-8-plans-announces-beta-version/
- Grok 4.8 kontroll: https://alternativekits.com/news/grok-4-8-beta-after-christmas-looped-model/
- Uudiste ajatelg: https://whatshot.top/en/ai-timeline?scope=all
