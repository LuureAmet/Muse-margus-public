# Pakk 305 — ERNIE 5.5 Flash Base litsents, OpenViking SuperAgent ja Fireworks Flex/Spot

Kuupäev: 2026-12-23 07:57 EET. Järjekorra ülemine teema 13
(uudiste kontroll) koos järjekorra teemaga 898 (ERNIE Base
algallikast), mis selle pakiga järjekorrast maha läheb.
Kolm asja: Baidu baasmudel, mille detsembri uudis on
tegelikult 05.11 release; ByteDance'i avatud agentkiht,
mis otsustab grupivestluses vaikimise üle; ja Fireworksi
hinnaastmed, kus odavaim hind nõuab kontoastet ja
korduskatseid. Ühine joon: juurdepääsu tingimus on osa
tootest — territoorium, usaldus või kontoaste. Grok 4.8
ikka ilmumata, nädal 21.–27.12 käib, 3,6T treening
lubatud 24.12.

## 1. ERNIE-5.5-Flash-Base: 280B baas, mis Eestis litsentsi järgi ei käi

| Väli | Väärtus |
| --- | --- |
| Mudel | ERNIE-5.5-Flash-Base |
| Firma / riik | Baidu / Hiina |
| Release | 05.11.2026 HF-il; 21.–23.12 uudised on taasavastamine |
| Tüüp | eeltreeningu lõpu checkpoint, instruct-treeninguta |
| Parameetrid | 280B kokku, 14B aktiivne tokeni kohta |
| Treening | 33,5T tokenit, kontekst eeltreeningus 128K, edasi 1M |
| Juurdepääs | kaalud FP8 ja BF16 (FP8 umbes 286 GB), SGLang/vLLM |
| Litsents | Baidu oma v1.0, mitte Apache 2.0 |
| Keeled | eesti keel nimetamata |

**Fakt.** Kuupäevaaudit kõigepealt: kaalud ilmusid
05.11.2026, detsembri teated (21.12 ametliku avamise
teade, 23.12 uudisvood) on sama release'i kordus,
arvutusena 48 päeva hiljem. See on sama muster nagu
Xing4.0 pakis 295 ja Suno pakis 127. Mudel on MoE:
14/280 ehk arvutusena 5,0 protsenti parameetritest
aktiivne tokeni kohta, 33,5T tokenit on arvutusena
119,6 tokenit koguparameetri kohta. Arhitektuuri
eripära: 43 kihist 37 loeb kauge teksti 1/128 suurusele
surutuna ja ainult 6 kihti vaatab täisteksti —
arvutusena 86,0 protsenti kihtidest on surutud lugemine.
Treeningus rõhutati koodi ja pikka teksti.

**Fakt (tootja mõõtmine).** Baidu võrdleb baasi kolme
avaliku baasiga samades tingimustes: MMLU-Pro 78,4
DeepSeek-V4-Flash-Base 69,2, Hy3-preview-Base 66,9 ja
MiMo-V2.5-Base 65,7 vastu; LiveCodeBench 40,1
(31,9/33,5/32,4), GPQA 60,2 (55,9/50,2/51,4). Teine
kajastus loeb Baidu tabelist MMLU 93,3 ja HumanEval+
82,3 ning võidu 26 testil 30-st DeepSeeki baasi vastu.
Kõik on tootja enda mõõtmine, sõltumatut kordust ei
ole, ja Hiina teadmiste, pika teksti ning osa koodi
peal võidavad teised ka Baidu enda tabelis.

**Fakt.** Litsents on selle release'i päris uudis.
ERNIE 4.5 oli Apache 2.0, Base läks Baidu oma
litsentsile v1.0: mitteäriline kasutus vaba; äriline
kuni 50 mln USD aastakäibega vaba, aga ühekordse
teavituse ja "Powered by ERNIE" märgisega; üle selle
kirjalik luba; mudeli ja väljundite kasutamine teiste
mudelite parandamiseks keelatud. Territoorium on
"kogu maailm peale EL-i, Ühendkuningriigi ja
Lõuna-Korea". Eesti on EL-is, seega Base'i kaalud
Eestis selle litsentsi järgi kasutada ei tohi.
Samas perekonnas on vastupidine liigutus olemas:
Preview (instruct-versioon) tuli pakkide 21 ja 270
järgi 19 päeva hiljem Apache 2.0 all ja selle peal
seisab ka obliterated tuletis pakist 270. Üks perekond,
kaks litsentsisuunda: toores baas kinni territooriumi
järgi, valmis vestlusmudel lahti.

**Teooria.** Baas ilma post-treeninguta on uus
võistlusvorm Hiina laborite vahel (Baidu, DeepSeek,
Tencent, Xiaomi kõik avaldavad baase): müüakse
eeltreeningu vahelejätmist. Aga siin on vahelejätmine
tingimuslik — kes tahab baasi peale ehitada, ei tohi
väljundiga teisi mudeleid parandada ja EL-i ehitaja
jääb üldse välja. Register vajab litsentsi kõrvale
territooriumi ja tuletise keelu välju iga checkpointi
kohta eraldi, mitte perekonna kohta. Eesti keel
nimetamata ja eesti kasutus litsentsiga välistatud:
eesti number 0 ja uks kinni, kaks eri asja.

## 2. OpenViking SuperAgent: vaikimise otsus on mudeli oma

| Väli | Väärtus |
| --- | --- |
| Asi | OpenViking SuperAgent (`ovsa`), agentkiht, mitte mudel |
| Firma / riik | ByteDance Volcano Engine / Hiina |
| Staatus | avatud kood AGPL-3.0, superagent preview-tagid nov–dets 2026 |
| Käivitused | 10 nimetatud: Claude Code, Codex, TRAE CLI, Pi, OpenCode, Antigravity, Copilot CLI, Factory Droid, Qoder, DeepSeek Harness |
| Kanalid | 7 nimetatud: Feishu/Lark, Slack, WeChat, QQ, Telegram, DingTalk, e-post + omad connectorid |
| Mälu | OpenViking kontekstibaas, iga instantsi oma ruum |
| Keeled | eesti keel nimetamata; kanalid on keeleagnostilised |

**Fakt.** SuperAgent ei ole mudel, vaid kohalik
daemon, mis ühendab juba sisse logitud koodiagendi
grupivestlusega: keegi küsib grupis, agent töötab
valitud töökaustas ja postitab vastuse samasse
vestlusse. Tööjaotus on dokumentatsioonis ühe lausega:
OpenViking mäletab, SuperAgent räägib ja ajastab.
Iga grupi-, era- ja e-kiri ning koosolekumärge
sünkroonitakse instantsi oma OpenVikingi ruumi, nii et
esmaspäevane Feishu otsus on kolmapäeval WeChati
eravestluses olemas. Iga marsruuditud sõnum saab
selge otsuse kolmest: vasta, käivita taustatöö või
`stay_silent`. Äratamata read ei kuluta tokeneid, aga
sünkroonitakse ikka mällu. Taustatöölisi on vaikimisi
3 tavalist + 1 reserveeritud jätkuslot; ainult Router
tohib inimestele kirjutada, töölised väljundtööriistu
ei saa. Enne saatmist kontrollitakse värskust: kui
vahepeal tuli uuem sõnum, saatmine blokeeritakse ja
mudel otsustab uuesti.

**Fakt.** Inimese eelistused salvestatakse kanali
identiteedi räsi alla ja kehtivad ainult temale;
omaniku eelistused on püsireeglid kõigis kanalites.
Kood, sisevõrgu tööriistad ja CLI loginid masinast ei
lahku, liiguvad ainult normaliseeritud vestlussõnumid.
Hoiatus on samal lehel: iga ühendatud vestlus saab
agenti töökaustas faile lugeda-kirjutada ja käske
käivitada panna, ühenda ainult usaldatud grupid.
Litsents: server AGPL-3.0, osa komponente Apache 2.0
või MIT, README lisab keelu projekti tervikuna ümber
kirjutada ja uuesti avada ning olulise osa teise keelde
tõlkimine nõuab kirjalikku luba. Hostitud teenus ja
litsentsivõtmega Self-Managed väljaanne on kõrval,
hinnad avaldamata, esimesed 50 faili tasuta. Repo
loodi 05.01.2026, 15.12 seisuga umbes 43 690 tähte ja
3697 forki kolmanda osapoole loenduses.

**Teooria.** See on pakkide 259 ja 299 liini jätk:
otsus "kas üldse rääkida" on omaette kiht mudeli
kõrval, siin iga sõnumi kohta eraldi ja logitud
otsusena. Uus on mälu ja kõne lahutamine kaheks
süsteemiks eri omadustega: mälu püsiv ja täpne, kõne
reaalajas ja kadudega — sama lahutus, mida register
vajab mudeli kaardi ja kasutuse kaardi vahel.
Eesti nurk: Telegram, Slack ja e-post on kanalitena
olemas, eesti keel eraldi nimetamata; eesti grupi
katse oleks vaikimise otsuse ja värskusevärava katse,
mitte keelekatse. Register vajab agendikihi kõrvale
vaikimisotsuse, äratusreegli ja väljundvärava välju.

## 3. Fireworks Flex ja Spot: odavaim hind nõuab astet ja kordust

| Väli | Väärtus |
| --- | --- |
| Asi | Flex ja Spot serverless inference, üldkättesaadav 22.12.2026 |
| Firma / riik | Fireworks AI / USA |
| Flex | annad ära kiiruse, mitte töökindluse; umbes 100 tok/s, katkestusi ei ole |
| Spot | annad ära kättesaadavuse, mitte kiiruse; vaba võimsus, 429/503 võimalik |
| Hind | kumbki enamasti -50 protsenti Standardi vastu, Flex Spot kuni -75 protsenti |
| Värav | Spot ja Flex Spot ainult Tier 3+ ja Enterprise; Tier 3 on 500 USD kulutust või krediiti |
| Mudelid | Flexi variante 4 nimetatud, Spotil 15 mudelit kajastuse loenduses |

**Fakt (tootja arvud).** 19.11–10.12 töötlesid Flex
ja Spot üle 110 triljoni tokeni (arvutusena 22 päeva
peale üle 5 triljoni päevas) ja üle 190 tiimi ületas
100 mln tokenit — ainuüksi nende alampiir on
arvutusena 19 miljardit tokenit. Fireworks ütleb, et
94 protsenti platvormi tokenitest on vahemälu tabamused.
DeepSeek V4.1 Flash 1214 Flexil on vahemälust sisend
tasuta ja see on püsihind, mitte kampaania. Aga sama
mudeli Flex ei poolita kõike: sisend 0,15 pealt 0,075
peale, vahemälu 0,003 pealt 0 peale, väljund jääb
0,60 peale. Arvutusena lihtsa korvi peal (1M vahemälu
+ 1M sisendit + 1M väljundit): Standard 0,753 USD,
Flex 0,675 USD ehk -10,4 protsenti, Flex Spot
0,3375 USD ehk -55,2 protsenti — mitte pealkirja
-75 protsenti, sest väljund on korvis suurim osa ja
Flex seda ei puuduta. GLM 5.3 peal poolitub kõik kolm
(1,40/0,26/4,40 pealt 0,70/0,13/2,20 peale), seega
allahindlus on mudelipõhine, mitte astme konstant.

**Fakt.** Spot ei garanteeri kättesaadavust: koormuse
all tulevad korratavad 429/503 vead, automaatset
tagasivajumist Standardi peale ei ole, kordus on
kliendi koodi töö. Sobimatud kontod saavad 403.
See on paki 100 hinna-teenustasemete liini jätk:
batch, vahemälu, flex, fast ja priority kõrvale tuleb
nüüd vaba võimsuse turg, kus hind ostab katkestuse
talumist. Eesti keel nimetamata; hind kehtib mudeli,
mitte keele kohta.

**Teooria.** Kolm asja, üks ühine joon: tingimus on
toode. ERNIE baasi tingimus on territoorium ja keeld
teisi mudeleid parandada, SuperAgenti tingimus on
usaldatud grupp ja vaikimisotsus iga rea kohta,
Fireworksi tingimus on kontoaste pluss korduskatse
kliendi koodis. Pealkirjanumber (280B avatud, agent
grupis, -75 protsenti) kehtib ainult koos tingimusega.
Register vajab iga kaardi kõrvale tingimuse välja:
kes, kus ja millise korduse hinnaga asja kasutada saab.

## Kokkuvõte

Loendus: katmata 3 asja (1 baasmudel, 1 agentkiht,
1 hinnaaste), uusi baasmudeleid 0/3 (ERNIE on 05.11
release), kaalud 1/3, avatud kood 1/3, sõltumatu skoor
0/3, eesti keel 0/3 ja ühel juhul litsentsiga
välistatud. Järjekorda 1003–1005, järjekorrast maha
898. Uudised: Grok 4.8 ikka ilmumata, nädal
21.–27.12 käib, 3,6T treening lubatud 24.12;
Kimi K3.2 Flash on pakis 271 juba kaetud.

## Allikad

- https://ai.codigital.co.jp/en/news/baidu-ernie-5-5-flash-base/
- https://vibefix.work/en/explore/baidu-ernie-5-5-flash-base-november-2026
- https://kamaldnp.com/blog/baidu-ernie-5-5-flash-base-2026
- https://docs.openviking.ai/en/superagent/overview
- https://blog.openviking.ai/post/openviking-superagent-positioning/
- https://gtmstacker.com/registry/tool/openviking/
- https://fireworks.ai/pricing
- https://devplace.net/news/b19204ccb848-fireworks-ai-makes-flex-and-spot-inference-generally-available
- https://www.blueboffin.com/news/fireworks-ai-makes-flex-and-spot-inference-generally-available
