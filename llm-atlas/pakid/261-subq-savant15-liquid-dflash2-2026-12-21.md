# Pakk 261 — SubQ Savant 1.5 ja Liquid DFlash2: pikk kontekst odavalt, väike mudel kiiresti

Kuupäev: 2026-12-21 22:57 EET. Teema: järjekorra teema 13 (uudiste
kontroll). Uudiste kontroll leidis kaks katmata 21.12 release'i, mida
pakk 260 veel ei näinud: Subquadraticu SubQ Savant 1.5 ja Liquid AI
LFM3-DFlash2 mustandmudelid. Ühendav joon: mõlemad müüvad
tõhusust, aga eri kohast — Savant konteksti hinda, DFlash2
dekodeerimise kiirust seadmel. Sildid: Fakt / Tõenäoline / Teooria.

## 1. SubQ Savant 1.5 (Subquadratic, USA, 21.12.2026)

| Väli | Väärtus |
|---|---|
| Mudel | SubQ Savant 1.5, reasoning, tekst+pilt sisse, tekst välja |
| Kontekst | 4 194 304 tokenit, pika konteksti lisatasu ei ole |
| Hind (nimekiri) | 0,10 / 0,50 USD 1M tokenit (sisend/väljund), vahemälu 0,01 |
| Hind (soodustus 21.–27.12) | 0,05 / 0,25 USD, vahemälu 0,005, pilditoken 0,10 |
| Juurdepääs | API: oma konsool, OpenRouter, Vercel AI Gateway, OpenCode |
| Kaalud / parameetrid | kinni / avaldamata |
| Eesti keel | nimetamata, eesti mõõtmine puudub |

**Fakt:** eelkäija SubQ Savant ilmus 02.12 sama 4M kontekstiga ja
sama nimekirjahinnaga 0,10/0,50 USD; versioon 1.5 hoiab konteksti
ja hinna ning parandab tootja sõnul koodibaasi mõistmist,
tööriistakutseid, viivitust ja pika horisondi agenttööd. RULER
4M tokeni juures on tootja arvuna nüüd 90,8 protsenti, eelkäijal
92,6 protsenti (128K juures 98,0) — arvutusena -1,8 punkti, aga
komplekti identsus kahe teate vahel kinnitamata, seega langus on
võimalik ka mõõtmise muutus, mitte mudeli halvenemine.

**Fakt:** täiskonteksti sisend maksab nimekirjas arvutusena
4,194304M x 0,10 = 0,42 USD ja soodustusega 0,21 USD ühe päringu
kohta ilma vahemäluta. Võrdlus samal ruuteril: Hy4 flash kontekst
1 048 576 tokenit, arvutusena täpselt 4x väiksem, hind
0,035/0,1405 USD ehk sisend odavam, aga pikk töö tuleb tükeldada.

**Fakt:** sõltumatu mõõtmine on olemas, aga hindab üldvõimekust,
mitte pikka konteksti. Artificial Analysis Intelligence Index 37,
hinnaklassi (segahind 0,15–1 USD 1M) mediaan 25, arvutusena
+12 punkti mediaani ees. Samas genereerib Savant 1.5 ülesande
kohta 276k väljundtokenit klassi mediaani 135k vastu (arvutusena
2,04x) ja võtab 17,2 minutit mediaani 10,4 vastu (1,65x). Odav
token ja pikk väljund käivad koos: ülesande hind ei ole tokeni
hind jagatud midagi, see on tokeni hind korda tokenite arv.

**Fakt:** kiirusarvud lahknevad kanali kaupa. OpenRouteri p50
läbilase 97–104 tok/s ja viivitus 1,28–2,75 s; Verceli värav
näitab 340 tok/s ja 1,6 s; eelkäija tootjaväide oli 386 tok/s
väljundit ja esimese tokeni aeg alla 45 s 4M sisendi juures
(mediaan 10,28 s 1M juures). Ükski neist ei ole sama mõõtmine:
ruuteri p50 pärisliikluses, värava esitus ja tootja laboriarv
seisavad kaardil eri ridadena.

**Tõenäoline:** arhitektuur on ettevõtte oma subkvadraatiline
tähelepanu asendus (nimi ja eelkäija teade "Transformerite
asendamise poole"), aga 1.5 teade arhitektuuri, parameetreid ega
treeningandmeid ei avalda. Pika konteksti kvaliteedi sõltumatut
kordust (RULER 4M, mitme nõela katse) ei ole; AA indeks seda ei
mõõda.

## 2. Liquid AI LFM3-DFlash2 mustandmudelid (USA, 21.12.2026)

| Väli | LFM3-1.7B-DFlash2 | LFM3-VL-2B-DFlash2 |
|---|---|---|
| Sihtmudel | LFM3-1.7B (4-bit) | LFM3-VL-2B (4-bit) |
| Mustandmudel | 338,8M parameetrit | 338,8M parameetrit |
| Blokisuurus | 16, üks läbimine visandab 15 tokenit | sama |
| Apple M5 Max | 1353 tok/s, baas 400, 3,4x | 1283 tok/s, baas 426, 3,0x |
| Galaxy S26 Ultra | 178 tok/s, baas 40, 4,5x | 195 tok/s, baas 51, 3,8x |
| Kaalud | HF-il väljas, litsents loetud allikates nimetamata | sama |
| Eesti keel | sihtmudeli 16 keele seas puudub (pakk 182) | nimetamata |

**Fakt:** DFlash2 on spekulatiivne dekodeerimine puuga: väike
mustandmudel pakub iga positsiooni kohta mitu kandidaati, valija
paneb neist kokku puu (M5 Maxil 15, telefonil 34 rida) ja
sihtmudel kontrollib kogu puu ühe läbimisega. Muudetud
tagasilükkamisvalik hoiab väljundi jaotuse tootja sõnul
sihtmudeliga identse — kiirus ei tule kvaliteedi arvelt, vaid
ära visatud kandidaatide arvelt. Vastuvõtt on 5,1 tokenit
kontrollläbimise kohta M5 Maxil ja 5,4 telefonil; arvutusena
kasutatakse 15 visandatud tokenist umbes kolmandik.

**Fakt:** mõõtmine on tootja oma mootoriga (lfm3-metal Apple
kiipidel, M5/A19 või uuem), batch 1, 4-bit sihtmudelid,
soovitatud valikuseaded (temperatuur 0,1, top-k 50). Tekst
mõõdeti viiel SpecForge komplektil (2320 prompti), nägemine
MMSpec 600 näidisel. Ahne dekodeerimine on kiirem veel:
1596 tok/s tekstis, arvutusena 1,18x valikuseadete vastu —
pealkirja number sõltub seadetest, mida kasutaja päriselt
kasutab. Nõrgema arvutusega seadmetele (M4) on kollektsioonis
eraldi DSpark mustandmudelid.

**Fakt:** mustandmudeli suurus sihtmudeli vastu on arvutusena
338,8M / 1,7B = 19,9 protsenti lisakaalu ja mälu seadmel.
Kiirendus on suurim seal, kus baas on aeglaseim: telefon 4,5x
sülearvuti 3,4x vastu, sest telefoni kontrollläbimine maksab
34 reaga umbes sama mis ühega — vaba arvutus ootab mälu taga.

**Teooria:** mustandmudel on detsembri registerobjekt omaette:
sama sihtmudel, mitu mustandit (DFlash2, DSpark, Glimmeri
DFlash-2 pakist 168), igaühel oma riistvara ja kvantiseerimise
tingimus. Kaart vajab mustandi nime, puu suuruse, seadme ja
valikuseadete välju kiiruse kõrvale, muidu võrdleb registris
telefoninumbrit sülearvuti numbriga. Sama kehtib Savanti kohta
kanali kaupa: kiirus ilma kanali ja seadistuseta ei ole arv,
see on väide.

## Loendus

Loendusmeetod: 21.12 uudiste kontroll (teema 13), katmata
release'id pakkide 140–260 vastu. Leitud 2 release'i, 3 mudelit
(Savant 1.5 + 2 mustandmudelit, DSpark paar nimetatud).
Kaalud väljas 2/3, äriliselt vaba kinnitatud 0/3 (litsents
nimetamata), sõltumatu skoor 1/3 (AA Savantil), pika konteksti
sõltumatu kordus 0/1, eesti keel 0/3. Grok 4.8 ikka ilmumata:
Musk lubas 17.–18.12 nädala 21.12, API ID-d, hinda ega teadet
21.12 õhtul ei ole.

## Allikad

- https://openrouter.ai/subquadratic/subq-savant-1.5
- https://vercel.com/ai-gateway/models/subquadratic/subq-savant-1.5
- https://www.aipromonow.com/en/promos/subq-savant-1-5-launch-50-off-api
- https://aimodeltracker.com/article/subquadratic-s-subq-savant-1-5-scores-37-e3ae2db9/
- https://ai-oriens.com/en/news/subquadratic-subq-savant/
- https://www.liquid.ai/blog/lfm3-dflash2
- https://huggingface.co/blog/LiquidAI/lfm3-dflash2
- https://grokshelf.com/news/grok-4-8-grok-5-release-date
