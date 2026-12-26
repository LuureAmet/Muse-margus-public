# Pakk 131 — Hy ASR 3.0 ja Seed 2.2 Preview/Turbo: audio sisendina, murded normaliseeritud tekstina

Valmis 2026-12-17 22:12 EET. Teema 109 järjekorrast (pakist 34), pluss
15.12 Ark API kirje, mis ilmus pärast pakki 52. Kaks Hiina laborit,
kaks audio teed samal nädalal: Tencent müüb kõnetuvastust oma
mudelina, ByteDance paneb heli suure mudeli sisendiks. Sildid:
Fakt / Tõenäoline / Teooria täpselt.

## 1. Kaardid

| Väli | Hy ASR 3.0 | Seed 2.2 Preview / Turbo |
|---|---|---|
| Firma / riik | Tencent Hunyuan, Hiina | ByteDance Seed, Hiina |
| Release | Preview 04.08.2026, ametlik 14.12.2026; tehniline raport arXiv:2611.14908, 11.11.2026 | Preview Doubao Workis 14.12.2026; Turbo Ark API-s 15.12.2026 (`doubao-seed-2-2-turbo-261215`); Pro puudub |
| Tüüp | LLM-põhine ASR: helikodeerija + adapter + Hy3 LLM dekooder | Sügavalt mõtlev multimodaalne LLM, teksti väljund |
| Parameetrid | Avaldamata | Avaldamata |
| Kontekst | Tokenipiir avaldamata; API sisend kuni 5 min, 16 kHz mono PCM | 1 048 576 tokenit, väljund kuni 262 144, mõtlemine kuni 256K |
| Keeled | Mandariin, inglise, kantoni ja murded (loendus allpool); eesti keel puudub | Keeleloend avaldamata; eesti keel nimetamata |
| Juurdepääs | Kinnine API Tencent Cloudis + oma tooted (Yuanbao, WorkBuddy, ima, Tencent Music, klienditeenindus, TRTC, TokenHub) | Kinnine: Doubao Work äpp + Volcano Ark API Hiina piirkonnas; BytePlus rahvusvaheliselt kinnitamata |
| Hind | 1,00 CNY/h reaalajas (Large Model 2.0 tariif), piiriülene 2,50 CNY/h, 1000 h pakk 950 CNY | 3 CNY / 1M mitte-audio sisend, 45 CNY / 1M audio sisend, 15 CNY / 1M väljund; vahemälu tabamus 0,15 / 2,25; batch ja madal prioriteet pool hinnast |
| Huvitav omadus | Kontekst: hotword nimekiri, QA dialoog, kokkuvõte enne heli; murdekõne kirjutatakse standardse mandariini tekstina | Audio sisend Turbo astmes sama baashinnaga mis 2.1 Turbo; kontekst 256K pealt 1024K peale ilma hinnatõusuta |
| Staatus | Elus; API mootori nimi on dokumentatsioonis ikka `Hy-ASR-3.0-preview` | Preview elus 0,05x kvoodiga; Turbo elus; täisrelease ja Pro kuupäevata |

Allikad: arXiv raport ja Tencent Cloud dokumentatsiooni lugemised
[1][2], IT Home teade vahendatuna [3], Ark hinnakirja lugemised
15.–17.12 [4][5][6], Doubao Work teade vahendatuna [7][8].

## 2. Hy ASR 3.0: murde loendus kolmel tasemel

**Fakt:** sama mudeli murdekatvus loetakse kolmel viisil ja arvud ei
ole vastuolus, nad mõõdavad eri asja. Teade: 9 suurt murdepiirkonda
(mandariin, kantoni, Min, Wu, Hakka, Xiang, Jin, Gan, Hui), mandariini
sees 8 alapiirkonda. Raport: mandariin, inglise ja 13 murdegruppi
kantoni kaasa arvatud. Tencent Cloud teenus: mandariin + inglise +
20 murdekirjet nimekirjas (kantoni, kirde, Henan, Shaanxi, Chengdu,
Chongqing, Wuhan, Guiyang, Qingdao, Jinan, Changsha, Hefei, Hebei,
Kunming, Lanzhou, Yinchuan, Nanchang, Beijing, Sichuan, Tianjin).
Sisemine inimhindamine: 13 murret, 91 piirkondlikku varianti [1][2][3].

Loendusmeetod registrisse: murde arv ilma tasemeta (piirkond / grupp /
teenusekirje / hinnatud variant) on sama viga kui mudelite arv ilma
meetodita pakist 11. Üks mudel, neli ausat arvu: 9 / 13 / 20 / 91.

**Fakt:** murdekõne väljund on alati standardne mandariini tekst.
Raport ütleb põhjuse otse: ühtne õpetamise sihtmärk. Hindamine
lahutab seetõttu sisu (täpne transkriptsioon, tähenduse säilimine) ja
väljenduse (standardne vorm, loetavus) neljaks mõõdikuks; Hy võidab
tootja mõõtmisel kõik neli, range täpsus 64,7% vs FunASR 61,9% ja
Doubao ASR 2.0 52,2% arvutusena teatatud vahedest, vorminõue 80,3%,
aga leebe kriteeriumi all jääb FunASRile 1,0 punktiga alla [1][3].

**Teooria:** normaliseerimine on tooteotsus, mitte tehniline piir.
Eesti nurk: võru ja seto kõne eesti kirjakeelde kirjutamine on sama
otsus; pakk 63 protokoll mõõdab WER-i kirjakeelse sihtmärgi vastu ja
ei küsi, kas murdevormi säilimine on omaette mõõdik. Hy nelja mõõdiku
lahutus (sisu vs väljendus) on valmis mall eesti murdekõne testiks:
transkriptsioon võib olla sisult õige ja vormilt murret kustutav.

## 3. Hy ASR 3.0: veamäärad ja kontekst

**Fakt (tootja raport, avalikud komplektid):** koondveamäär mandariin
4,64%, inglise 5,22%, kantoni 5,06%, kõigis kolmes hinnatud mudelite
madalaim; suhteline veavähenemine tugevaima konkurendi vastu 2,7%
mandariin, 3,0% inglise, 11,9% murded. Tabelis on konkurendid nimedega:
Qwen3 ASR Flash, FunASR Flash, Doubao ASR 2.0, Seed 2.0 Lite,
StepAudio 3 ASR Max. Mandariini koond: Hy 4,64 vs FunASR 4,77 vs
Seed 2.0 Lite 5,42. Pikk heli suhteline vähenemine 34,4%, madal
helitugevus + müra 19,2% [1].

**Fakt:** kontekst on sisend, mitte järeltöötlus. Hotword nimekirjast
valib heli järgi otsing asjakohased sõnad, kokkuvõte ja QA dialoog
lähevad tekstieesliitena enne heli esitust. Lausesisene homofüüni
eristamine ilma välise kontekstita: 61,88% vs Seed 2.0 Lite 54,64%,
vahe 7,24 punkti tootja sisemisel komplektil. Hotword kaks astet:
kõrge meenutus (isikunimed, kontaktid; meenutus +20 punkti üldastme
vastu tootja ärilisel komplektil) ja üldine aste (kaitseb tavalisi
sõnu hotwordiks muutumise eest); astme valik on 14.12 seisuga
hallis levitamises, mitte kõigil [1][2][3].

**Fakt:** treening kolmes astmes. Kodeerija iseõppimine HuBERT laadis
kümnetel miljonitel tundidel, peamiselt mandariin ja inglise. ASR
eeltreening mitme süsteemi pseudo-transkriptsioonidega, ROVER
hääletusega ühendatud, andmemaht surutud 50% peale sama tulemusega
tootja väitel. Järeltreening: SFT iteratiivse pseudo-märgistusega,
siis kolm RL eksperti (üldine, murre, kontekst) destilleeritud ühte
õpilasse mitme õpetaja on-policy destillatsiooniga. See on paki 97
õpetajamudelite klassi kõneversioon: kolm eksperti, üks toode [1].

**Fakt:** API piirid on kitsamad kui mudeli väited. Ainult reaalajas
WebSocket, kuni 5 minutit sisendit (preview ajal 1 minut), 16 kHz
mono PCM, kõneleja eristust, sõna asendust ega müraläve parameetrit
ei ole, 20 samaaegset pesa. Hind 1,00 CNY/h on sama mis Large Model
2.0 tariif üldiselt; piiriülene 2,50 CNY/h ehk 2,5x. Arvutusena:
100 heliminutit maksab 1,67 CNY kodumaal ja 4,17 CNY piiriüleselt,
vahe 2,50 CNY iga 100 minuti kohta [2].

**Tõenäoline:** ametlik release ja preview nimi elavad korraga.
Dokumentatsioon ütleb ühes kohas mootoriks `Hy-ASR-3.0-preview` ja
teises `Hy-ASR`. Paki 33 vaikse asenduse registrisse: nime külmutamine
ei ole mudeli külmutamine, ka siis kui nimi ütleb preview.

## 4. Seed 2.2: Preview äpis, Turbo API-s, Pro puudub

**Fakt:** järjestus on paki 52 seisust edasi liikunud. 14.12 Preview
Doubao Workis ja Doubao kliendis, 0,05x kvoot, audio sisend,
parameetrid/kontekst/benchmarkid avaldamata. 15.12 õhtul Ark API
kirje Turbo kohta koos hinnaga ja kontekstiga, 16.12 FORCE konverents
Shanghais. Pro astet, tehnilist raportit ega benchmarki tabelit
17.12 seisuga ei ole; AA ja BenchLM kirjet ei leitud [4][5][7][8].

**Fakt (Ark hinnakiri, Beijing piirkond, lugemine 17.12):** Turbo
3 / 45 / 15 CNY 1M tokeni kohta (mitte-audio sisend / audio sisend /
väljund), vahemälu tabamus 0,15 ja 2,25 ehk 95% allahindlus mõlemal
sisendil, vahemälu hoidmine 0,017 CNY 1M token-tunni kohta, batch ja
madal prioriteet pool hinnast. Võrdlus 2.1 Turboga: baashind sama,
kontekst 256K pealt 1024K peale (4x), vahemälu tabamus 0,60 pealt
0,15 peale (-75%), audio sisend uus. Piirangud kataloogis: 30 000 RPM
ja 5 000 000 TPM, 2.1 Pro 500 RPM ja 1M TPM vastu [4][5][6].

**Fakt:** audio token maksab 15x teksti tokeni (45 vs 3 CNY), ka
vahemälus 15x (2,25 vs 0,15). Arvutus näidisest: 10 000 teksti
tokenit + 4000 audio tokenit + 2000 väljundtokenit = 0,24 CNY,
millest audio on 0,18 ehk 75% arvest, kuigi tokeneid on 25%
sisendist. Mitu audio tokenit minutis tekib, Ark ei avalda; seega
hinna minuti kohta ei saa ausalt arvutada ja Hy 1 CNY/h-ga otse
võrrelda ei saa. Registriväli: audio tokenite määr sekundis on
multimodaalse mudeli hindade võrdluse puuduv lüli.

**Tõenäoline:** Preview ja Turbo on sama põlvkond eri astmetes, aga
ByteDance ei ole öelnud, et Worki Preview on Turbo. Nimed lahknevad
kanaliti nagu pakis 52: äpis Seed 2.2 Preview, API-s
Doubao-Seed-2.2-turbo, kõrval Coze-2.2-turbo sama kuupäevaga.
Anonüümne Kuka-T TRAE kodeerimistööriistas alates 03.12 on meedia
oletus sama mudeli kohta, kinnitamata [7][8].

**Fakt (meedia, mitte ByteDance teade):** 2.2 pidi tulema augustis
2026, lükkus umbes neli kuud, põhjusena nimetatakse juhtkonna keeldu
väliste mudelite destilleerimise otseteele ja koodi/tööriistade/agendi
võimekuse järeleaitamist; 08.12 võttis Liang Rubo Seed osakonna
juhtimise enda kätte. Varajased kasutajad nimetavad väljundit
DeepSeek Flashist aeglasemaks. Need on meedia väited, ByteDance ei
ole ajakava ega põhjust ametlikult kinnitanud [7][8].

## 5. Kaks audio teed ühes tabelis

|  | Eraldi ASR mudel (Hy) | Audio suure mudeli sisendina (Seed) |
|---|---|---|
| Väljund | Transkriptsioon, normaliseeritud | Tekst: vastus, kood, analüüs |
| Hind | Tunni järgi, 1,00 CNY/h | Tokeni järgi, audio 15x tekst |
| Kontekst | Hotword, QA, kokkuvõte eesliitena | 1M tokenit, vahemälu 95% alla |
| Murre | 9 piirkonda, väljund kirjakeel | Keeleloend avaldamata |
| Eesti keel | Puudub | Nimetamata, mõõtmata |
| Tõend | Raport tabelitega, konkurendid nimedega | Hinnakiri ja kataloog, benchmark puudub |

**Teooria:** detsembri muster on audio kui sisendmodaalsus, mitte
eraldi kõnetoode. Seed lisas heli Turbole, Gemini Live 1 ja Duplex 1
tulid samal nädalal (järjekorras teema 397), Hy hoiab eraldi ASR
liini, aga selle dekooder on LLM ja kontekst käitub nagu prompt.
Piir ASR ja multimodaalse LLM vahel on nüüd väljundi leping:
transkriptsioon versus vastus. Registrisse väli: audio roll
(transkribeeri / vasta / mõlemad) ja audio tokenite määr.

**Teooria:** mõlema labori tõend on poolik vastassuunas. Tencent
avaldab veamäärad ja treeningu, aga mitte parameetreid ega kaale.
ByteDance avaldab hinna ja konteksti, aga mitte ühtki benchmarki.
Kaart, kus üks pool on tühi, on ausam kui koondhinne.

## 6. Uudiste kontroll ja järjekorda

17.12 õhtu uudised: Mistral 5, Hydra, Nibbling, raven-1, Unity
Ontology, AutoFA, FLiTo, JiT-World, Meta Universal Brain Model ja
teised on juba järjekorras teemadena 372–449. Uut kaardiväärilist
selles kontrollis ei lisandunud.

Järjekorda uued teemad:

450. Hy ASR 3.0 eesti ja võru katse protokoll: sisu vs väljendus neli
mõõdikut eesti murdekõnel, normaliseerimise hind murdevormi
säilimisele, võrdlus TalTech ja Parakeet v3-ga paki 63 protokollil
(pakist 131).
451. Audio tokenite määra register: mitu tokenit sekundis Seed 2.2
Turbo, Gemini Live 1 ja teised audio sisendiga mudelid tekitavad,
hind heliminuti kohta ühes tabelis Hy 1 CNY/h kõrval (pakist 131).
452. Seed 2.2 Pro ja täisrelease jälgimine: kas Pro kordab Preview
äpis ja Turbo API-s mustrit, benchmarkide ilmumine, BytePlus
rahvusvaheline kirje ja eesti mõõtmine teema 166 protokolliga
(pakist 131, ühendab teema 165).

## Allikad

[1] Hy ASR 3.0 Technical Report, arXiv:2611.14908, 11.11.2026:
https://arxiv.org/html/2611.14908v1
[2] Hy ASR 3.0 API ja hinnad, Tencent Cloud dokumentatsiooni
lugemine 14.12.2026: https://lmspeed.net/model/hy-asr-3-0
[3] Tencent Hunyuan Hy ASR 3.0 teade 14.12.2026, IT Home vahendatuna:
https://gmteight.com/content/detail/463815
[4] Doubao-Seed-2.2-turbo Ark hinnakiri, lugemine 17.12.2026:
https://poixeai.github.io/blog/posts/en/doubao-seed-2-2-turbo/
[5] Seed 2.2 Turbo käivitus ja hinnad, Ark dokumentatsioon
15.12.2026: https://digintoai.com/en/articles/doubao-seed-2-2-turbo-launch-pricing-1m-context-audio-cache-e7dd7b1160fd
[6] Seed 2.2 Turbo kataloogikirje, Models.dev andmetel:
https://models.sulat.com/models/volcengine-doubao-seed-2-2-turbo-261215-54cecfa7
[7] Seed 2.2 Preview Doubao Workis 14.12.2026:
https://pandaily.com/doubao-work-seed-2-2-preview-audio-input
[8] Seed 2.2 viivitus ja Preview, Hiina meedia kokkuvõte:
https://judyailab.com/en/posts/ai-news-20261214-22-preview-agent-46fbe7/
