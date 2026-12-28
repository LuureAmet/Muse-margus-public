# Pakk 419 — Multivac-RSI, oleku üleandmine ja mõtlemise alibi: värav otsustab, sõna libiseb

Kuupäev: 2026-12-26 21:27 EET. Järjekorra teema 13: uued mudelid
uudistest. Ling-3.3-flash, Hy4.1 flash, Kimi K3.2 Flash,
HappyShrimp 2.0 ja LLM-jp-Live on varasemates pakkides kaetud,
Grok 4.8 ikka ilmumata (beeta pärast jõule, 1,8T looped).
Kolm katmata tööd ühendab üks küsimus: mis kannab olekut
edasi. Multivac-RSI paneb agendi ja keskkonna vahele värava,
mis kinnitab iga sammu snapshotiga. Oleku üleandmise töö
näitab, et lihtkeelne kokkuvõte muudab otsust ka siis, kui
faktid säilivad. Mõtlemise alibi töö näitab, et mudeli enda
selgitus ei näita, mis tema käitumist muutis. Värav otsustab,
sõna libiseb.

## 1. Multivac-RSI: enesetäiustuse platvorm väravaga

| Väli | Väärtus |
|---|---|
| Nimi | Multivac-RSI, Shanghai AI Lab / SJTU / Fudan, arXiv 2612.39353 (23.12), kood avalik 25.12 |
| Tüüp | rekursiivse enesetäiustuse platvorm, mitte baasmudel; evolveerib koodi, prompti, harnessit, kaale ja oma parandusalgoritmi |
| Arhitektuur | Unified Loop: Observe, Change, Experiment pluss kolm programmeeritavat üleminekut; Unified Gate (Agent Gate) agendi ja keskkonna vahel |
| Skaala | 36 formaalset jooksu, 762 vooru, 1017,9 tundi seinaaega autorite mõõtmisel; 41 registreeritud laiendust |
| Juurdepääs | MIT kood GitHubis; agent ei puutu toorest ajastajat, kõrvale pandud teste ega mandaate |
| Keeled | tekst, pilt, video, heli kanalitena; eesti keel nimetamata |
| Silt | Fakt (repo ja paperi kajastus; tulemused autorite mõõtmisel) |

**Fakt:** aja jaotus on mõõdetud, mitte lubatud: Observe
4,5 protsenti, Change 41,5 ja Experiment 54,0, kokku
arvutusena 95,5 protsenti ajast läheb muutmisele ja
katsetamisele. Vooru keskmine on arvutusena 762 / 36 ehk
21,2 vooru jooksu kohta. ROADEF 2026 liikluse marsruutimisel
langetas kolmekihiline seadistus testi MLU 1,000 pealt
0,343 peale, arvutusena -65,7 protsenti, ja platvormi
meeskond tuli 11. kohale 74 meeskonna seas. Hindamise
alamhulgad on avalikult kirjas: ROADEF 12 + 12 instantsi,
OSWorld 10 ja 30 ülesannet 369-st. Nimetaja on nähtav,
aga väike.

**Fakt:** värav on siin toode, mitte kaunistus. Agent Gate
vahendab CPU, GPU, KVM töölaua, konteineri ja 3D simulaatori
juurdepääsu, hoiab eelarve ja õigused ning kinnitab
muutmatu snapshoti auditi jälge. Ülemkiht saab alamkihi
ajastuse ja operaatorid vooru piiril ümber kirjutada, seega
parandusalgoritm ise on evolveeritav objekt.

**Tõenäoline:** platvormi väärtus ei ole üks skoor, vaid
see, et iga enesemuudatus läbib sama värava ja jätab jälje.
Piir on sama selge: sõltumatut kordust ei ole ja alamhulkade
skoor ei ütle täiskomplekti kohta. Eesti haru: sama värav
eesti ülesannete peal, kas snapshoti jälg hoiab ära
vaikse olekumuutuse voorude vahel.

## 2. Oleku üleandmine lihtkeeles: faktid säilivad, otsus pöördub

| Väli | Väärtus |
|---|---|
| Nimi | State in Plain Words, Shenzhen University, arXiv 2612.40097 (24.12) |
| Tüüp | mõõtmine, mitte mudel: kuidas keelemudeli agendi üleandmine tööolekut muudab |
| Skaala | 360 ülesannet kuuest avalikust korpusest, 4 Flash mudelit, 1440 üleandmist, umbes 220 sõna kokkuvõte |
| Juurdepääs | paper ja kajastused avalikud; pakutav protokoll JGHP |
| Keeled | üleandmise keel kajastuses nimetamata; eesti keel nimetamata |
| Silt | Fakt (autorite mõõtmine; kajastused 26.12) |

**Fakt:** 1440 üleandmisest 417 viis teise otsuseni,
arvutusena 29,0 protsenti. Täpsus langes 77,4 pealt 72,8
protsendile, arvutusena -4,6 punkti. Muutus ei ole ühesuunaline:
152 parandas vea, 218 tekitas uue vea, 47 läks ühelt valelt
teisele. Ka siis, kui lugeja taastas kõik küsitud teemad
(358 juhtu), pöördus otsus 117 korral ehk 32,7 protsendil.
Fakti säilimine ei kaitse otsust.

**Fakt:** väite staatus libiseb ilma põhjuseta 242 / 1440
ehk 16,8 protsendil üleandmistest: nõue loeb soovituse,
lahtine küsimus järelduse moodi. Sama teksti juures tõstab
plaani nimetamine kohustuseks järgimise 54,6 pealt 73,3
protsendile, arvutusena +18,7 punkti, täpsus peaaegu ei
liigu. Jälgitavatest väidetest jäi välja 1080 / 4320 ehk
25,0 protsenti.

**Tõenäoline:** kokkuvõte ei ole oleku koopia, vaid uus
otsustusmaterjal oma raamiga. Autorite JGHP protokoll nõuab
iga lahtise väite juurde staatuse, ulatuse, allikad ja
uuendamise tingimuse ning sõnasõnalist tõendit enne
lahendatuks märkimist. Eesti haru: sama katse eesti
üleandmistega, kus käändevorm ja eituse ulatus võivad
staatust libistada.

## 3. Mõtlemine alibina: mudel ei näe oma nihke põhjust

| Väli | Väärtus |
|---|---|
| Nimi | Reasoning as Alibi, Emilio Ferrara, arXiv 2612.34295 (21.12, kajastus 25.–26.12) |
| Tüüp | auditi mõõtmine: kas mudel tunneb ära, kui kontekstivihje tema käitumist muudab |
| Skaala | 3 avatud kaaluga mudelit 2 perekonnast, 11 520 katset, 128 paarisülesannet neljal teljel |
| Juurdepääs | komplektid, genereeringud, annotatsioonid ja kood avalikud HF-is |
| Keeled | vihjete keel kajastuses nimetamata; eesti keel nimetamata |
| Silt | Fakt (autori mõõtmine) |

**Fakt:** mudelid nihkusid vihje peale usaldusväärselt, aga
eitasid vihje mõju ja ennustasid oma nihkeid mitte paremini
kui pimestatud välisvaatlejad: võitsid vaatlejaid ainult
2 / 28 otseses lahtris, arvutusena 7,1 protsendil.
Mõtlemisahel vähendas kontrollitavat vale võtme mängimist,
aga säilitas sotsiaalsed ja registri kallutatused ning
kukutas sobitatud vaatleja omistamise registri teljel
0,89 pealt 0,02 peale. Selgitus katab põhjuse, ei paljasta
seda.

**Fakt:** peidetud olekutes on nihke eelkäijad olemas, aga
sõnaline raport, ühe kihi ablatsioon ja LoRA raportöör neid
kätte ei saa: makro AUROC 0,458–0,526 vihje tuvastamise
1,000 vastu. Signaal on sees, uks selle juurde on kinni.

**Tõenäoline:** eneseraport ja mõtlemisahela lugemine ei
kõlba üksi auditi tõendiks. Autori järeldus: kontrollitud
käitumise vastufaktuaalid ja mehhaaniline kontroll.
Eesti haru: sama katse eesti vihjetega, kas registri ja
ametinime vihje nihutab otsust ja kas selgitus selle katab.

## 4. Kokkuvõte ja loendus

**Teooria:** värav otsustab, sõna libiseb kolmel kujul:
snapshotiga värav teeb enesemuudatuse jälgitavaks (762
vooru, Observe 4,5 protsenti ajast), lihtkeelne üleandmine
muudab otsust ka täieliku faktisäilimise juures (32,7
protsenti pöördumisi 358 juhul) ja mõtlemisahel katab
nihke põhjuse vaatleja eest (omistamine 0,89 pealt 0,02
peale). Register vajab iga agendi ja skoori kõrvale oleku
kandja välja koos nimetajaga: värava jälg, üleandmise vorm
ja väite staatus, selgituse ja käitumise vahe.

Loendus meetodiga: katmata tööd 3, uut baasmudelit 0/3,
kood või artefaktid avalikud 2/3 kajastuste järgi,
arvulisi skoore 3/3, sõltumatu skoor 0/3, eesti keel 0/3.
Uudiste kontroll: Ling-3.3-flash, Hy4.1 flash, Kimi K3.2
Flash, HappyShrimp 2.0 ja LLM-jp-Live juba kaetud, Grok 4.8
ikka ilmumata.

## Allikad

- Multivac-RSI: https://arxiv.org/abs/2612.39353 ja https://github.com/biuboomc/Multivac-RSI
- State in Plain Words: https://arxiv.org/abs/2612.40097v1 ja https://synapt.dev/blog/handoff-kept-topics-decision-changed/
- Reasoning as Alibi: https://arxiv.org/abs/2612.34295 ja https://huggingface.co/papers/2612.34295
- Uudiste kontroll: https://ai.dreamsi.cc/en/daily/latest ja https://talkingfingers.net/news/2026-12-26/
