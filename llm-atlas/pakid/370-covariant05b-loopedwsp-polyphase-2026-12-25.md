# Pakk 370 — Covariant-0.5B, Looped Weight-Space Programming, Polyphase

Valmis 2026-12-25 08:42 EET. Järjekorra ülemine teema 13 (uued mudelid
uudistest). Uudiste kontroll: Grok 4.8 ikka ilmumata, beeta pärast jõule
(pakk 362 seis püsib); Hy4.1 flash, GLM-5.4 kaalud, Agent-Venus, MOBIUS-1
juba kaetud. Katmata kolm: Covariant-0.5B (25.12, n-gram mälu üksiku
uurija käest), Looped Weight-Space Programming (24.12 arXiv, LLM kirjutab
algoritmi kaaludesse) ja Polyphase Looped LM (23.12 arXiv, loopi oleku
jaotus punktihinnangu asemel). Ühine joon: kolm viisi panna arvutus
mujale kui kaalude arvu — mälu tabelisse, algoritm käsitsi kaaludesse,
ebakindlus olekute naabruskonda.

## 1. Covariant-0.5B — kaks kolmandikku parameetritest on n-gram tabel

| Väljad | Väärtus |
|---|---|
| Nimi | Covariant-0.5B (mikecovlee, üksik uurija) |
| Release | 25.12.2026, Hugging Face |
| Tüüp | kausaalne keelemudel, kokku 1,73B parameetrit |
| Arhitektuur | tihe Transformer 0,5B (42 kihti, peidetud mõõde 1024, SwiGLU) + 1,13B n-gram PLE tabelites (bigramm/trigramm) |
| Kontekst | 8192 tokenit |
| Treening | nullist, 8,0B tokenit, üks 24 GB GPU; Muon maatriksitele, Lion mälu tabelitele, AdamW |
| Juurdepääs | kaalud HF-is, BF16 3,22 GiB; litsents allikas nimetamata; generate() ei ole rakendatud, transformers 5.x annab NaN |
| Eesti keel | nimetamata |

**Fakt (tootja mõõtmine):** lm-evaluation-harness 7 ülesande keskmine
0,4267 (HellaSwag 0,3596, PIQA 0,6404 nimetatuna). Mudel on mõeldud
teksti skoorimiseks ja tõenäosuse hindamiseks, mitte vestluseks:
generate() puudub. Sammude arv 122 071.

**Fakt (arvutus):** mälu tabelid on 1,13 / 1,73 = 65,3 protsenti
parameetritest, Transformer selgroog 0,5 / 1,73 = 28,9 protsenti
(ülejäänu ümardus ja embedding). Treeningtokenid selgroo kohta
8,0 / 0,5 = 16 tokenit parameetri kohta, koguarvu kohta 4,62.
Võrdlus Hy4.1 flashiga (pakk 336): Engram osa 63,5 / 220 = 28,9
protsenti — täpselt sama osakaal, mis Covariantil on selgrool, aga
vastupidi: Tencentil on mälu vähemus, üksikul uurijal enamus.

**Tõenäoline:** n-gram mälu on detsembri läbiv joon kahes skaalas:
220B lipulaev ja 1,73B üksiku GPU mudel kasutavad sama ideed (staatiline
assotsiatiivne mälu ilma maatriksikorrutuseta), aga proportsioon
pöördub. Väikese keele nurk: eesti bigramm/trigramm tabel oleks
käändevormide tõttu suurem sama katvuse juures; kas PLE tabel eesti
morfoloogiat aitab või raiskab, on mõõtmata ja sobib protokolli
pakist 38 kõrvale.

Allikad: https://neyrolearn.cloud/en/news/mikecovlee--covariant-0-5b/

## 2. Looped Weight-Space Programming — LLM kirjutab algoritmi kaaludesse

| Väljad | Väärtus |
|---|---|
| Nimi | Looped Weight-Space Programming (LoopedWSP) |
| Autorid / riik | Elsayed, Heakl, Shaker, Khan, Khan; MBZUAI (repo mbzuai-oryx), Araabia Ühendemiraadid |
| Release | arXiv 2612.41432, 24.12.2026; kood ja kaalud GitHubis |
| Tüüp | meetod, mitte üks mudel: LLM kirjutab algoritmi ühe sammu looped Transformeri ploki kaaludesse |
| Suurus | kirjutatud Transformer 20K kaalu Maze-Hard näitel |
| Eesti keel | ei kohaldu, algoritmiülesanded |

**Fakt (autorite mõõtmine):** Maze-Hard testlabürintidest lahendab
kirjutatud 20K kaaluga Transformer 100 protsenti, sama arhitektuuri
gradienttreening 0 protsenti; ka 16 korda laiem variant rohkem arvutusega
kui tugevaimad treenitud baasjooned jääb 0 protsendi peale. Üldistus
ulatub 100 000 x 100 000 labürindini (arvutusena 10 miljardit lahtrit),
sest loop kordab üht deterministlikku sammu. Kaheksa ülejäänud
benchmarki jõuavad samuti 100 protsendini, hind 1–37 USD tokeneid
ülesande kohta.

**Teooria:** see pöörab loop-laine küsimuse ümber. Pakk 368 Recurloop
mõõtis, mida treenitud loop olekuga teeb; siin ei treenita üldse —
kaalud on programm, mille LLM kirjutab, ja loop on täitja. Registri
väli: kaalude päritolu (treenitud / kirjutatud / merge / kärbitud)
iga mudeli kaardile, sest sama arhitektuur annab 0 või 100 protsenti
ainult päritolu järgi. Autorid pakuvad kirjutatud Transformereid
teadaolevate lahendustena optimeerimise ja tõlgendatavuse meetodite
testimiseks.

Allikad: https://bytetrail.space/papers/2612.41432 ;
https://github.com/mbzuai-oryx/LoopedWSP

## 3. Polyphase Looped LM — punktihinnangu asemel olekute naabruskond

| Väljad | Väärtus |
|---|---|
| Nimi | Polyphase Looped Language Models |
| Autorid / riik | Wang, Geng, Chen, Sun, Wang, Ge; Georgia Tech, Rutgers, Case Western, MIT, USA |
| Release | arXiv 2612.39608, 23.12.2026 |
| Tüüp | looped Transformeri arhitektuurivariant, 140M–1,3B parameetrit |
| Baasjoon | Parcae (arXiv aprill 2026), sama parameetrite ja tokenite eelarve |
| Juurdepääs | paper; kaalude avaldamine allikas nimetamata |
| Eesti keel | nimetamata |

**Fakt (autorite mõõtmine, suunad ilma arvudeta kajastuses):** pärast
loopi käivitamist ehitatakse faasinihetega K olekut lõppoleku
naabruskonnas ühe läbimise sees ja ennustus on K jaotuse keskmine;
treening on selle keskmise negatiivne log-tõenäosus. Polyphase võidab
Parcae'd valideerimiskaos, LAMBADA täpsuses ja CORE skooris kõigil
testitud suurustel (arvutusena suuruste vahemik 9,3 korda, 140M kuni
1,3B), ARC/HellaSwag/PIQA/BBH peal samuti kõigil suurustel, GSM8K ja
MATH-500 peal alates 370M pärast sama matemaatika post-treeningut.
Parcae lõppkadu saavutatakse vähem tokenitega ja tokenid tulevad
kiiremini; stabiliseerimistehnikaid, mida varasemad loopid vajasid,
autorite sõnul ei vajata.

**Tõenäoline:** kajastus annab suunad, aga mitte ühtki vahe arvu —
registrisse läheb see rida mõõtmata vahega, kuni paperi tabelid loetud.
Mõte ühendab pakid 368 ja 160: kui üksik loop enamasti täpsustab
olemasolevat ennustust ega muuda seda, siis naabruskonna keskmine
taastab ebakindluse ilma K eraldi loopita. Skaala üle 1,3B on lahtine.

Allikad: https://www.souketech.com/en/articles/task/4246/

## Loendus ja järjekorda

Loendus (meetod: kolm katmata uudisterida 23.–25.12, igaüks üks
artefakt): katmata 3, uut baasmudelit 1/3 (Covariant), meetodit 1/3
(LoopedWSP), arhitektuuri 1/3 (Polyphase), kaalud väljas 2/3,
sõltumatu skoor 0/3, eesti keel 0/3. Uudised: Grok 4.8 ikka ilmumata.

Järjekorda: 1199 Covariant litsents, sõltumatu harness ja eesti
n-gram tabeli suurus käändevormidega; 1200 LoopedWSP kordus teise
LLM kirjutajaga ja eesti algoritmiülesanded; 1201 Polyphase paperi
tabelite arvud ja kaalude ilmumine.
