# Pakk 276 — Muyuan seakasvatusmudel 1.0 ja A2Mamba: vertikaalmudel tootmises, hübriid nägemises

Kuupäev: 2026-12-22 10:12 EET. Järjekorra ülemine teema 13 (uued huvitava
omadusega asjad viimase aja uudistest). Kaks katmata asja: Muyuan
seakasvatuse suur mudel 1.0 (teade 20.12 Pekingis, uudis 22.12) ja
A2Mamba nägemisselgroog (uudis 21.12, aga paper ja kaalud varasemad).
Grok 4.8 ikka ilmumata: Muski 21.–27.12 nädal käib, mudeli ID-d ja
hinda ei ole.

## 1. Muyuan seakasvatusmudel 1.0 (牧原养猪大模型1.0, 20.12.2026)

Allikad: Securities Timesi teade Capital Futuresi vahendusel 22.12,
Muyuan–Alibaba Cloud koostööteade 01.06.2026 ja selle vahendused,
EuroTier 2026 esitlus novembris. Arvud on tootja enda, sõltumatut
mõõtmist ei ole.

### Kaart

| Väli | Sisu |
|---|---|
| Nimi | Muyuan seakasvatusmudel 1.0 (牧原养猪大模型1.0) |
| Tegija / riik | Muyuan Group (牧原集团), Hiina; digiintelligentsi direktor Hu Yiyong (胡义勇) teatas 20.12 Pekingis "Jinyi Yun" põllumajanduse innovatsiooni ökosüsteemi konverentsil |
| Baas | Alibaba Qweni (千问) suur mudel + Alibaba Cloud arvutus ja MaaS platvorm, koostööleping 01.06.2026; Qweni versioon ja parameetrid avaldamata |
| Kasutus | üle 1000 seakasvatusfarmi, 130 000 töötajat; rakendus "Xiaomu abiline" (小牧助手) juba juunist |
| Tokenid | sisemine päevane tarbimine üle 500 miljardi tokeni (5000亿), tootja arv |
| Andmed | 3,3 miljonit nutiseadet, umbes 2 miljardit andmepunkti päevas, üle 4800 näitaja (sööt, kaaluiive, aktiivsus, köha, temperatuur, niiskus, ammoniaak) |
| Juurdepääs | kinnine sisemine süsteem; kaale, API-t ega litsentsi ei ole; plaan avada tehnoloogia kogu tööstusele, tingimused avaldamata |
| Eesti keel | ei kohaldu; liides hiina keeles |
| Silt | Fakt (tootja teade ja koostööleping), mõju arvud tootja mõõtmine |

### Ajalugu ühes reas

**Fakt:** koostöö Alibaba Cloudiga algas 2018 IoT platvormiga
(700 000 seadet). 01.06.2026 sõlmiti strateegiline leping seakasvatuse
suure mudeli ühiseks ehitamiseks Qweni baasil: sööda toitumine,
aretus, kasvatusjuhtimine, veterinaaria. Samal päeval astus asutaja
Qin Yinglin esimehe kohalt tagasi, juhtimine läks teisele põlvkonnale.
"Xiaomu abiline" oli siis juba farmides: hääle- ja pildisisend,
sigala foto pealt haiguse diagnoos äpis. 20.12 sai süsteem versiooni
nime 1.0. Nimi tuli pärast tootmist, mitte enne.

### Arvud ja loendusmeetod

**Fakt:** tootja arvud: üle 1000 farmi (juuni teates 1173 farmi),
130 000 töötajat, üle 500 miljardi tokeni päevas sisemiselt.

Arvutusena:

- tokenit töötaja kohta päevas: 500 mld / 130 000 = umbes 3,85 miljonit.
  See ei ole inimese vestlusmaht; suurem osa on tõenäoliselt masinate
  ja agentide liiklus (andmepunktide tõlgendamine, aruanded, diagnoosid).
- tokenit farmi kohta päevas: 500 mld / 1000 = 500 miljonit.
- tokenit andmepunkti kohta: 500 mld / 2 mld = 250, kui mõlemad arvud
  käivad sama päeva ja sama süsteemi kohta. See on suhe, mitte mõõtmine.
- seadmeid farmi kohta: 3,3 mln / 1173 = umbes 2813.
- andmepunkte seadme kohta päevas: 2 mld / 3,3 mln = umbes 606.

**Fakt:** võrdlus Hiina kogumahuga: CAICT hinnangul ületas Hiina
päevane tokenitarbimine septembris 970 triljonit, Doubao mudelite
päevane kutsete maht detsembris 400 triljonit (Volcano Engine 16.12).
Arvutusena on Muyuan 0,5 triljonit sellest 0,05 protsenti riigi
kogumahust ja 0,125 protsenti Doubao mahust. Üks firma, üks vertikaal,
sisemine kasutus — ja maht on mõõdetav riigi koguarvu tuhandikes.
Loendusmeetod erineb: CAICT on ettevõtete küsitluse hinnang, Muyuan
on tootja sisemine loendus, Doubao on pilve kutsete loendus. Arvud ei
ole üks skaala, aga suurusjärk on võrreldav.

**Fakt:** tootja mõjuarvud: umbes 600 sea partii tervisekontroll
20 minutilt sekunditeni, üle 100x (juuni teade, kahe kuu kasutus);
loomaarst haldab 100 000 sea asemel 300 000, arvutusena 3x (EuroTier
november, teiste vahendusel); suremus ja antibiootikumide kasutus
langenud, arvud avaldamata. Kõik tootja mõõtmine, kontrollrühma ei ole:
farmid olid juba automatiseeritud enne mudelit, seega mudeli enda osa
ei eraldu.

**Teooria:** see on vertikaalmudeli täisvorm: baas renditud (Qwen),
andmed ja stsenaariumid oma (30 aastat aretust, 4800 näitajat),
jaotus oma (1000+ farmi, 130 000 töötajat), versiooninimi antakse
tootmise peale tagantjärele. Register vajab vertikaalmudelile välju:
baasi omanik, andmete omanik, jaotuskanal ja kas versiooninimi tuli
enne või pärast tootmist. Muyuanil on kolm neljast oma, baas mitte.

## 2. A2Mamba (Hongkongi Ülikool, paper 2025–2026, uudis 21.12)

Allikad: arXiv 2507.16624 (IEEE TPAMI versioon, avaldatud
25.11.2026), kood GitHubis LMMMEng/A2Mamba, kaalud Hugging Face'il
LMMM2025/A2Mamba (787 MB). 21.12 uudis esitas selle uue release'ina;
tegelikult on see novembri ajakirjaversiooni ja varasema koodi
taasavastamine, sama muster nagu Pile-T5 pakis 127.

### Kaart

| Väli | Sisu |
|---|---|
| Nimi | A2Mamba (Attention-augmented State Space Models) |
| Tegija / riik | Meng Lou, Yunxiang Fu, Yizhou Yu; Hongkongi Ülikool, Hiina (Hongkong SAR) |
| Aeg | eelversioon SegMAN Encoder CVPR 2025; A2Mamba arXiv juuli 2025, TPAMI 25.11.2026; uudis 21.12.2026 |
| Tüüp | nägemisselgroog (vision backbone), mitte keelemudel; sarnane tehnoloogia |
| Arhitektuur | Transformer–Mamba hübriid: MASS tokenisegaja, kus mitmemõõtmelised tähelepanukaardid (libisev kohalik + dilateeritud tähelepanu) agregeerivad SSM-i peidetud olekuid risttähelepanu variandiga |
| Variandid | N 4M / T 15M / S 31M / B 51M / L 95M parameetrit |
| Skoorid | ImageNet-1K top-1: N 78,7, T 83,0, S 84,7, B 85,7, L 86,1 protsenti (autorite mõõtmine) |
| Juurdepääs | kood ja eeltreenitud kaalud avalikud; litsents kaardil kinnitamata |
| Eesti keel | ei kohaldu |
| Silt | Fakt (paper ja artefaktid), "uus release" detsembri uudises on vale kuupäev |

### Miks huvitav

**Fakt:** tavaline hübriid virnastab tähelepanu ja SSM kihid üksteise
peale ilma suhtluseta. A2Mamba paneb tähelepanukaardid SSM-i sisse:
peidetud olekud agregeeritakse ruumiliselt tähelepanukaartide järgi.
Põhjus: SSM-i järjestikune skaneerimine sobib keelele, kus sõnajärjekord
loeb, aga pildil on kahemõõtmeline struktuur ja kausaalsus lõhub seda.

**Fakt:** autorite tabelis S 31M parameetriga 84,7 top-1, MambaVision-B
ees 0,5 punkti umbes kolmandiku arvutusega; Cascade Mask R-CNN
detekteerimises S ületab MambaVision-B 1,2/0,9 punkti AP-s 40 protsenti
vähemate parameetritega; B segmentatsioonis CAFormer-S36 ees 2,5 mIoU.
Kõik autorite mõõtmine, sõltumatut kordust ei ole.

Arvutusena: T pealt L peale 15M pealt 95M peale (6,3x parameetreid)
annab +3,1 punkti top-1 (83,0 pealt 86,1 peale). Skaala tasu nägemises
on sellel vahemikul väike võrreldes keelemudelitega.

**Teooria:** sama küsimus mis keele hübriididel pakkides 25 ja 88:
kas kaks mehhanismi on virnastatud või segatud. A2Mamba vastus on
segamine tokenisegaja sees, ja see on mõõdetav väide, mitte silt.
Register vajab hübriidile välja: virnastatud / segatud / marsruuditud,
koos selle kohaga, kus mehhanismid kohtuvad.

## 3. Kokkuvõte ja register

**Teooria:** mõlemad on "uued" ainult uudise kuupäeva järgi vastassuunas:
Muyuan sai versiooninime 1.0 pärast pool aastat tootmist, A2Mamba sai
detsembri uudise pool aastat pärast artefakti. Release'i kuupäev ilma
vormita (teade / paper / kaalud / tootmine / nimi) petab mõlemat pidi.
Loendus: 2 katmata asja, kaalud avalikud 1/2, API 0/2, sõltumatu skoor
0/2, eesti keel 0/2 (ühel ei kohaldu, teisel liides hiina keeles).

Uudised: uut katmata lipulaeva 22.12 hommikul ei ilmunud; Claude 5.6
pakis 260, Kimi K3.2 Flash pakis 271, GPT-6.2 Cyber pakis 263.
Grok 4.8 ikka ilmumata.

Järjekorda: 916 Muyuan 1.0 baasi versioon ja tööstusele avamise
tingimused; 917 vertikaalmudelite register (baas/andmed/jaotus/nime
aeg); 918 A2Mamba litsents ja sõltumatu kordus, hübriidi segamise väli.

## Allikad

- Muyuan 1.0 teade: https://www.capitalfutures.com.tw/zh-tw/financial/breakingnewsarticle?contentid=c26122200335
- Muyuan–Alibaba Cloud 01.06: https://news.mydrivers.com/blog/20260601.htm
- Muyuan farmid ja seadmed: https://finance.biggo.com/news/mhxxh54BoicNoOgCWIJ8
- Hiina tokenimaht CAICT: http://en.ce.cn/main/latest/202612/t20261222_3338168.shtml
- A2Mamba paper: https://arxiv.org/pdf/2507.16624
- A2Mamba kaalud: https://huggingface.co/LMMM2025/A2Mamba/tree/main
- A2Mamba IEEE: https://ieeexplore.ieee.org/document/11814297
