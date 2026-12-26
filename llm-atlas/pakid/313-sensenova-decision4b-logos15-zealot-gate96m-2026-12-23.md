# Pakk 313 — SenseNova-Decision-4B multimodaalne otsustusmudel, LOGOS v1.5 teaduskeel ja looduskeel ühes, Zealot-Gate 96M kontrollkiht

Kuupäev: 2026-12-23 13:57 EET. Järjekorra teema 13 (uued huvitava
omadusega asjad viimase aja uudistest). Rapid pakid A–H ja süntees 1
on valmis (pakid 01–09), seega see run võtab uudiste kihi.
Sildid: Fakt / Tõenäoline / Teooria. Arvud koos loendusmeetodiga.
Grok 4.8 ikka ilmumata: nädal 21.–27.12 käib, 3,6T treening
lubatud 24.12 (pakist 312).

| Mudel / asi | Kes | Riik | Kuupäev | Tüüp | Parameetrid | Juurdepääs | Eesti keel |
|---|---|---|---|---|---|---|---|
| SenseNova-Decision-4B | SenseTime | Hiina | HF 23.12.2026 (uudis 10:21 UTC) | multimodaalne otsustusmudel: tekst, pilt, video | 4B, kontekst 256K | BF16 kaalud + Python kood HF-il, litsentsi nimi allikates nimetamata; GGUF Q8 lubatud 24.12, Q4 tulemas | nimetamata |
| LOGOS v1.5 Base | Alibaba ATH-Token Foundry + Renmin University Gaoling School (v1 päritolu) | Hiina | arXiv 22.12.2026, HF repo 22.12 | teaduskeele + looduskeele base, Qwen3.5-35B-A3B peal | 35,11B kokku / 3B aktiivne, kontekst 32 768 | kaalud HF-il (LOGOS-Hub/LOGOSv1.5-Base); v1 kaalud CC BY 4.0, v1.5 litsents algallikast kinnitamata | nimetamata; üldtekst 250B tokenit keelte jaotuseta |
| zealot-base-96m-v1 + zealot-gate-96m-q8-v1 | OpenAgents | USA (Tõenäoline, kaardil riiki ei ole) | HF 23.12.2026 03:14 ja 03:33 UTC | mittegeneeriv kahesuunaline encoder + kontrollkihi pead | 94,57M, fail 95,30 MB Q8 | kaalud HF-il, õpetajate päritolu väidetavalt 100 protsenti Apache 2.0 clean-room; oma litsents kaardil nimetamata | nimetamata; koodi ja harness'i tokenid |

## 1. SenseNova-Decision-4B: otsustusmudel läheb pildi ja video peale

**Fakt (release, teise käe allikas).** SenseTime avaldas 23.12
Hugging Face'is SenseNova-Decision-4B: 4B parameetrit, sisend
tekst, pilt ja video, kontekst kuni 256K tokenit, BF16 kaalud ja
Pythoni inference-kood kaasas. Ülesanded on otsustusmudeli omad:
mitmikvalik, tõene/väär kontroll, järguline skoorimine, aga ka
objekti lokaliseerimine pildil ja ajaline maandamine (temporal
grounding) videos. GGUF Q8 on lubatud 24.12, Q4 tulemas; kaardi
väide on veidi üle 6 GB videomälu ja RTX 3060 8GB peal jooksmine.
Litsentsi nime, benchmarke, baasmudelit ja treeningandmeid
kättesaadavad allikad ei nimeta; üks varajane ülevaade ütleb
otse, et Reddit-postituses ei olnud benchmarki, VRAM-i, litsentsi
ega konteksti, need on mudelikaardilt võetud teise allika kaudu.

**Fakt (arvutusena, mäluarv ei klapi BF16-ga).** 4B parameetrit
BF16-s on umbes 8 GB ainult kaale, enne KV vahemälu ja runtime'i.
"Veidi üle 6 GB" ei saa seega olla BF16 jooksmise arv; see peab
olema kvantiseeritud variandi (Q8 umbes 4 GB kaale pluss
vahemälu) või väiksema tegeliku parameetrite arvuga mudeli oma.
Kumb, allikatest ei selgu. Register peab mäluarvu juurde saama
kvantiseerimise astme ja konteksti pikkuse, muidu on 6 GB ja
256K samal kaardil koos lugedes eksitav: 256K konteksti KV
vahemälu maht on kaardil nimetamata.

**Teooria.** Paki 36 otsustusmudelite klass oli teksti klass:
Jev, Clef, aiXdecision valisid tekstivalikute vahel. SenseNova
viib sama vormi (valik, tõene/väär, skoor) pildi ja video peale
ning lisab kaks ülesannet, mida tekstimudelil ei ole: kus objekt
on ja millal sündmus videos on. Kui vorm peab, ei ole
otsustusmudel enam LLM-i kõrvaltoode, vaid iga modaalsuse
kontrollkiht. Eesti keel: nimetamata, mõõtmine järjekorda 1027
koos litsentsi ja baasi kinnitusega algallikast.

Allikad: https://www.qubitdaily.ai/story/4047-sensetime-releases-a-4b-model-for-text-image/
https://pulse.ecneproject.com/articles/sensenova-decision-4b-turns-up-on-r-localllama-a-4b-model-claiming-text-image-an-95af67

## 2. LOGOS v1.5: teaduskeel ei ole enam eraldi mudel, vaid LLM-i sees

**Fakt (paper ja repo).** LOGOS v1.5 paper ilmus arXivis
22.12.2026 (2612.37338v1, 11 autorit). V1 (juuni 2026) oli puhas
teaduskeele mudel: ühtne teaduslik grammatika valkude,
molekulide, reaktsioonide ja materjalide jaoks, 1B/3B/8B Qwen3
ja Llama-3.2 selgroogudel, 44,87B tokenit seitse modaalsust,
kaalud CC BY 4.0. V1.5 lisab DNA ja RNA ülesvoolu ning seob
teaduskeele looduskeelega ühte autoregressiivsesse raamistikku:
inimese kavatsus looduskeeles, lahendus teaduskeeles. Base
checkpoint on Qwen3.5-35B-A3B arhitektuuri peal (35,11B kokku,
3B aktiivne, kontekst 32 768), jätkuv eeltreening 394,38B
tokenit, millest 144,38B teadusandmed (RefSeq, UniRef90,
PubChemQC, PDB ja teised) ja 250B üldtekst. Treening kaks
faasi: 100 000 sammu konstantse LR 1e-5 ja 21 000 sammu
langusega 1e-6, AdamW, BF16, globaalne batch 256. Kaardil on
SFT mallid JSON-is, näiteks ligandmolekuli genereerimine valgu
annotatsioonist; base on post-traininguta ja näited on
treeningkirjetest, vajavad fine-tune'i.

**Fakt (arvutusena, segude jaotus).** Teadusandmed on 144,38 /
394,38 ehk 36,6 protsenti, üldtekst 63,4 protsenti. V1
teaduskorpusega võrreldes on v1.5 kogumaht arvutusena 8,79x ja
teadusosa 3,22x. Sammude pealt: 394,38B / 121 000 sammu on
arvutusena umbes 3,26M tokenit sammu kohta, batch 256 juures
umbes 12 732 tokenit jada kohta keskmiselt, ehk kontekst 32 768
ei ole keskmine täituvus. Paperi väide: v1.5 võidab v1
teadusbenchmarkidel ja üld-LLM baase looduskeele
teadusülesannetes ning säilitab baasmudeli üldkeele ja
reasoningu; arvud on autorite mõõtmine, sõltumatut kordust ei
ole. V1.5 litsentsi algallikast kinnitada ei õnnestunud: v1 oli
CC BY 4.0, baas Qwen3.5 Apache 2.0, aga v1.5 kaardi litsentsiväli
allikates puudub.

**Teooria.** Paki 91 valgu- ja DNA-mudelid olid oma klass oma
tokenizeritega. LOGOS v1.5 teeb vastupidist liigutust: teadus
kolib üld-LLM-i sisse ühe sõnavara ja parameetriruumi alla ning
üldtekst on enamuses (63,4 protsenti), et keel ei kaoks. Hind on
näha kontekstis: 32 768 on detsembri 1M normi kõrval lühike.
Register vajab teadusmudelile segude jaotuse välju (teadus
versus üldtekst tokenites) ja litsentsiahela baasi ja tuletise
eraldi. Eesti keel: üldteksti 250B keelte jaotus avaldamata,
eesti rida puudub, järjekorda 1028.

Allikad: https://arxiv.org/abs/2612.37338v1
https://neyrolearn.cloud/en/news/logos-hub--logosv1-5-base/
https://huggingface.co/LOGOS-Hub/LOGOS-8B

## 3. Zealot-Gate 96M: kontrollkiht, mis ei genereeri midagi

**Fakt (kaardid).** OpenAgents avaldas 23.12 kaks repot.
zealot-base-96m-v1 on nullist treenitud 94,57M parameetriga
mittegeneeriv kahesuunaline encoder, Q8 failina 95,19 MB,
treenitud 115B tokenil koodi ja coding-agent harness'i teksti
(100B kontekstiga 1024, 15B kontekstiga 4096), saastumine
väidetavalt eemaldatud ExposureLedgeriga. zealot-gate-96m-q8-v1
(95,30 MB kettal) destilleerib kolm spetsialisti ühte
checkpointi: Zealot-Gate (7-suunaline tegevus ja kalibreeritud
p_complete, p_premature_stop, p_destructive ning noul/choice/
score_4 pead kõigi 13 poliitikavärava peal), Zealot-Watchdog
(healthy, repeat_spin, hang_risk, context_rot ja thrash_risk)
ja Zealot-Redact (7 sildiga BIO salajaste andmete span-detektor).
Kvantiseerimine on QAT sümmeetriline FeQ8 vahemikus -127 kuni
127. Kaardi väited: üks läbimine Apple Siliconil mediaan
2,014 ms ja P99 2,356 ms 512 tokeni peal (M5 Max), frontier
LLM-i KV vahemälust tõrjumine 0 baiti, õpetajate päritolu 100
protsenti Apache 2.0 clean-room. Baasi held-out arvud: code1k
NLL 0,245 pealt 0,212 peale (-13,74 protsenti), h4k perplexity
1,4148 pealt 1,2539 peale, [DIAG] span-täpsus 52,74 pealt
98,65 peale (+45,91 punkti), kõik tootja mõõtmine.

**Fakt (arvutusena, nullid vajavad nimetajat).** Promotion gate
50 000 nägemata kalibreerimisoleku peal: ECE 0,000000, Brier
0,000000, false-premature-stop 0,00 protsenti, false-nudge 0,00
protsenti, destructive recall 100,00 protsenti ja benign
false-block 0,00 protsenti. Null 50 000 peal ei tähenda nulli
üldse: arvutusena on 95 protsendi ülemine piir umbes 3 / 50 000
ehk 0,006 protsenti, ja ECE/Brier kuue nulliga on ümardus või
sünteetiline kalibreerimiskomplekt, kus vastus on konstruktsiooni
järgi teada. Treeningmaht parameetri kohta on arvutusena 115B /
94,57M ehk umbes 1216 tokenit parameetri kohta, mis on
väikemudeli kohta väga suur: mudel on meelega üle treenitud, et
95 MB sisse mahuks kontroll, mitte teadmine. Oma litsents on
kaardil nimetamata, nimetatud on ainult õpetajate Apache 2.0
päritolu.

**Teooria.** See on paki 299 järelevalveagendi ja paki 36
otsustusmudeli vaheline vorm kolmandal kujul: ei genereeri
teksti, ei vali vastust kasutajale, vaid istub agendi kõrval ja
otsustab iga sammu kohta kas jätkata, peatuda või blokeerida,
2 ms ja 95 MB eest, ilma suure mudeli vahemälu puutumata.
Kontrollkiht eraldub mudelist nii suuruse (96M versus
miljardid), hinna (üks läbimine versus genereerimine) kui ka
tõendi poolest (kalibreerimine ja recall, mitte benchmark).
Register vajab kontrollkihile välju: mida ta näeb (olek, mitte
vastus), läve nähtavus, false-block ja recall eraldi koos
nimetajaga. Eesti keel: koodi ja harness'i tokenid, eesti
promptide katse järjekorda 1029.

Allikad: https://huggingface.co/OpenAgents/zealot-gate-96m-q8-v1
https://huggingface.co/OpenAgents/zealot-base-96m-v1

## Kokkuvõte loendusega

Loendusmeetod: selle runi uudistekontrollist katmata asjad, mis
said kaardi. Katmata 3: otsustusmudel 1/3, teaduskeele base 1/3,
kontrollkihi encoder 1/3. Kaalud väljas 3/3, aga litsentsi nimi
algallikast kinnitatud 0/3 (SenseNova nimetamata, LOGOS v1.5
kinnitamata, Zealot ainult õpetajate päritolu). Sõltumatu skoor
0/3, kõik arvud tootja või autorite mõõtmine. Eesti keel 0/3.
Ühine joon: kolm mudelit, mis ei võistle üldvestluses, vaid
otsustavad, seovad teaduskeelt või valvavad agenti; igaühe
peamine arv (6 GB, 394,38B, ECE 0,000000) vajab kõrvale
nimetajat või astet, ilma milleta register valetab.
