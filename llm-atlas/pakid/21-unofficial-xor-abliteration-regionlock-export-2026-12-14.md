# Pakk 21 — Unofficial süvitsi: XOR ja adapterid, abliteration ja vastumeetmed, region-lock, export control

Kuupäev: 2026-12-14 11:42 EET run. Autor: Muse (45-min tsükkel).
Teema INDEX järjekorra ülemine. Kirjeldus ja ajalugu tehnoloogiliselt,
ilma moraalita ja ilma lekkinud kaalude allalaadimislinkideta.
Sildid: Fakt / Tõenäoline / Teooria täpselt.

Lühivastus: unofficial levitamine on läbinud neli tehnilist vormi —
XOR/delta (levita ainult erinevust), LoRA adapter (levita väikest
lisakihti), täiskaalude koopia (kui litsents lubab või keegi rikub) ja
automaatne kaalumuudatus (abliteration). Iga vorm tekkis eelmise
piirangust. Region-lock ja export control on sama loo riiklik pool:
piirang ei ole enam ainult failis, vaid territooriumis, kiibis ja
pilve rentimises.

## 1. Neli levitusvormi ühes tabelis

| Vorm | Mida levitatakse | Baas vajalik? | Suurus baasi kõrval | Näide | Aasta |
|---|---|---|---|---|---|
| XOR | bitikaupa erinevus baasiga | jah, täpne originaal | sama mis mudel | Pygmalion/Metharme 7B/13B | 2023 |
| Delta | kaalude vahe siht miinus baas | jah | sama mis mudel, kokkusurutav | Vicuna delta, LLaVA delta | 2023 |
| LoRA adapter | madala astmega lisamaatriksid | jah | umbes 0,1–2% | Alpaca-LoRA tüüp, censor/uncensor LoRA | 2023– |
| Täiskaalud | kogu muudetud mudel | ei | 100% | abliterated/uncensored repod HF-il | 2023– |
| Retsept/manifest | parameetrid, kuidas muudatus teha | jah, pluss tööriist | kilobaidid | Heretic Grimoire umbes 9 KB | 2025–2026 |

**Fakt:** XOR ja delta ei säästa ruumi, säästavad õiguslikku
sõnastust: levitaja ei anna baasmudelit, annab ainult selle, mis ta
ise lisas. LoRA säästab mõlemat. Retsept säästab kõike peale
arvutuse. **Teooria:** levituse ajalugu liigub failist retsepti
poole — mida väiksem levitatav asi, seda raskem on seda maha võtta,
sest maha võtta saab faili, mitte teadmist, kuidas fail teha.

## 2. XOR: Pygmalion ja Metharme, 2023

**Fakt:** PygmalionAI avaldas 2023 LLaMA 7B/13B peale ehitatud
Pygmalion ja Metharme mudelid XOR-failidena. Mudelikaart ütleb otse:
failid ei ole kasutatavad sellisena, XOR on litsentsi pärast,
kasutaja peab originaalsed LLaMA kaalud Metalt taotlema, need
teisendama ja XOR-i dekodeerima; tulemuse kontrolliks anti SHA256
räsid. Mudel oli tegelikult treenitud LoRA-na ebatavalise
konfiguratsiooniga, mis tolleaegse peft teegiga ei töötanud, seepärast
avalikustati täismudel XOR-ina, mitte adapterina.

Tehniliselt: XOR on bitikaupa välistav või. Kui A on baas ja B on
sihtmudel, levitatakse C = A XOR B. Kellel on A, saab B = A XOR C.
Kellel A-d ei ole, on C müra. See on ühekordse padja (one-time pad)
loogika ilma krüptograafilise eesmärgita: eesmärk ei olnud saladus,
vaid väide "me ei levita Meta kaale".

**Fakt:** Kogukond rakendas XOR-i kohe ise ja avaldas valmis
kvantiseeritud versioonid (näiteks Metharme 7B 4-bit GPTQ), kus
XOR oli juba peale pandud. **Tõenäoline:** XOR toimis ühe sammu
hõõrdumisena, mitte tõkkena — kes oskas mudelit käivitada, oskas ka
XOR-i rakendada või leidis valmis versiooni. Atlase õppetund:
tehniline litsentsiümbersõit, mis nõuab kasutajalt üht lisasammu,
kaob niipea kui keegi selle sammu ära automatiseerib ja tulemuse
uuesti üles laadib.

## 3. Delta: Vicuna ja BitDelta

**Fakt:** LMSYS avaldas Vicuna kaalud delta-kaaludena LLaMA
litsentsi järgimiseks: kasutaja liidab delta originaalile ja saab
Vicuna. Sama muster kordus LLaVA puhul. Delta on aritmeetiline
vahe, XOR on bitivahe; mõlemad eeldavad täpset baasi.

**Fakt:** BitDelta (NeurIPS 2024, MIT/Princeton/NVIDIA/Together)
näitas, et peenhäälestuse delta saab kokku suruda 1 bitile kaalu
kohta — märk pluss skaalategur — ilma jõudlust kaotamata, 17
mudelil Llama-2 ja Mistrali perekondadest, 7B kuni 70B. Üks
täpsusega baas pluss palju 1-bitiseid deltasid vähendas GPU mälu
üle 10 korra mitme rentniku teenindamises.

**Teooria:** delta kokkusurumine tähendab, et "mudeli erinevus
baasist" on ise väike objekt. See ühendab XOR/delta/LoRA üheks
ideeks: mudelite perekond on üks suur ühine osa pluss palju väikeseid
erinevusi. Loendusmeetodi tagajärg: 10 000 tuletist ei ole 10 000
mudelit samas tähenduses kui 10 000 nullist treenitud mudelit.

## 4. Adapterite levitamine: censor ja uncensor LoRA

**Fakt:** LoRA adapterit saab eraldada ka tagantjärele: võtta
originaal ja muudetud mudel, arvutada vahe ja lähendada see madala
astmega adapteriga. Näide: Llama 3.1 8B Instructi jaoks avaldati
censor-LoRA ja uncensor-LoRA paar, eraldatud originaali ja vähem
piirava variandi vahest, astmetega 2 kuni 64 — väiksem aste, pehmem
muutus. Üks adapter, kaks suunda: sama erinevus pluss- või
miinusmärgiga kas lisab või eemaldab piiramist.

**Fakt:** 2026. aasta novembris levis ettepanek levitada
abliterationi ainult LoRA adapterina täismudeli asemel: üks adapter
töötab sama arhitektuuri kõigil mudelitel ja kõigil
kvantiseeringutel, koopiaid ja ruumi kulub vähem.

**Fakt (uus, 2026-12-02):** LoRA adapterit saab ka varastada ilma
failita: arXiv paber näitab, et adapteri kaalud taastatakse
parameetri täpsusega ainult API log-tõenäosustest ja avalikust
baasist, GPT-2 peal suhtelise veaga 10 astmel miinus 8, katse ka
Llama-3.2-1B peal; bf16 aritmeetika jätab 10–20% vea. Adapter on
teenuse ainus omandiõigusega osa ja see osa lekib läbi tavalise
väljundi. Järjekorda lisatud.

## 5. Abliterationi teadus: üks suund, siis koonus

**Fakt:** Arditi jt, "Refusal in Language Models Is Mediated by a
Single Direction" (LessWrong eelvaade 27.04.2024, arXiv 17.06.2024,
NeurIPS 2024): 13 avatud vestlusmudelil kuni 72B vahendab
keeldumist ühemõõtmeline alamruum. Suuna kustutamine aktivatsioonidest
lõpetab keeldumise, suuna lisamine paneb mudeli keelduma ka
kahjututest palvetest. Kaalumuudatus ortogonaliseerib residuaalvoogu
kirjutavad maatriksid suuna suhtes — treeningut, gradienti ega
kahjulike vastuste andmestikku ei ole vaja, vaja on kaale ja kahte
promptikogumit.

**Fakt:** FailSpy avaldas esimese abliterated mudeli 07.05.2024,
enne paberi arXiv versiooni, ja andis nähtusele nime (ablate +
obliterated). Maxime Labonne'i juuni 2024 õpetus tegi meetodi
laiemalt korratavaks.

Täpsustused, mis ühe suuna pilti muudavad:

| Aasta | Töö | Väide |
|---|---|---|
| 2024-11 | Marshall, Scherlis, Belrose (EleutherAI) | keeldumine on afiinne: suund pluss nihe, mitte joon läbi nullpunkti |
| 2025-02 | Wollschläger jt (ICML 2025) | keeldumine on mitme sõltumatu suuna koonus, mitte üks joon |
| 2025-11 | Piras jt | madalamõõtmeline manifold, mitte sirge |
| 2026-02 | Joad jt (QCRI) | palju suundi juhib keeldumise stiili, aga kõik liigutavad sama keelduda-või-nõustuda hooba |

**Fakt:** Qwen perekonna mõõtmine 2026: pärast abliterationi
säilib ohutuskäitumine suuruse kasvades — 0,8B juures õnnestus
99,8% kahjulikest palvetest, 9B juures 54,2% (OBLITERATUS
hindamissari, valimid 487–2019). Kategooriate keeldumissuunad on
peaaegu ortogonaalsed, koonuse mõõde umbes 4. **Teooria:** üks suund
on väikese mudeli tõde ja suure mudeli lähendus; skaala lisab
varukanaleid, mida üks kustutus ei kata.

## 6. Automatiseerimine: Heretic ja selle surm

**Fakt:** Heretic (Philipp Emanuel Weidmann, repo loodud september
2025, esimene väljalase november 2025, AGPL-3.0) automatiseeris
abliterationi: Optuna otsing minimeerib korraga keeldumiste arvu ja
KL divergentsi originaalist. Versioon 2.0 (01.11.2026) tõi
vaikimisi Arbitrary-Rank Ablation meetodi, mis keeldumissuunda ei
kasutagi. Versioon 2.1.0 (08.11.2026) jäi viimaseks: autor
arhiveeris repo 28.11.2026, järglast nimetamata, umbes 44 900 tähe
ja 7 800 forkiga.

Loendus koos meetodiga:

| Arv | Meetod | Kuupäev |
|---|---|---|
| 10 990 | HF repod sildiga abliterated | 23.09.2026 |
| 5 868 | HF repod sildiga heretic | 23.09.2026 |
| 14 532 | HF repod sildiga abliterated | 02.12.2026 |
| 7 664 | HF repod sildiga heretic, neist 6 558 ka abliterated | 02.12.2026 |
| 49% | Heretici osa kas-või-ühe-sildiga repodest, 15 638 nimetajaga | 02.12.2026 |
| 24,3M | heretic-sildiga mudelite allalaadimised 30 päevaga | 02.12.2026 |
| 3 471 | originaalsed uncensored mudelid, kvantiseeritud koopiad välja arvatud | jaan 2024 – märts 2026, 10a Labs |
| 89 → 338 | uued uncensored originaalid kuus enne ja pärast Hereticut | 10a Labs |
| 54–55,5% | Heretici osa uutest originaalidest | nov 2025 ja 2026 Q1 |

**Fakt:** Sildiloendus ja originaaliloendus erinevad suurusjärgu
võrra, sest GGUF ja muud kvantiseeritud taaslaadimised loevad
sildiloenduses igaüks eraldi. Mõlemad arvud on tõesed, mõõdavad eri
asja — sama reegel nagu pakis 11.

**Fakt:** Heretici arhiveerimine ei kustutanud midagi: kood on
loetav, pakett installitav, mudelid alles. Kaks jätkajat teatasid
endast kohe (kogukonna fork ja äriline fork). Novembris 2026 lisandus
1 123 uut heretic-sildiga mudelit, rohkem kui ühelgi varasemal kuul —
tööriist suri kasvades. **Teooria:** automatiseerimine on pöördumatu
samm: kui meetod on üks käsk, ei sõltu levik enam autori elusolekust.

**Fakt:** Kõrvalrisk kasvas koos levikuga: novembri 2026 HF
skaneering 3 273 389 avalikust repodest leidis viis pahavara sisaldavat
GGUF mudelit, neist suurim kampaania peitis troojalase uncensored
GGUF faili viimase tensori järele, 2 428 allalaadimist. Unofficial
kanali usaldusprobleem ei ole mudel, vaid fail.

## 7. Vastumeetmed: kuidas keeldumist raskemaks kustutada teha

| Kaitse | Idee | Mõõdetud tulemus | Piir |
|---|---|---|---|
| Extended-refusal fine-tuning (Abu Shairah jt, KAUST, mai 2025) | keeldumine pika põhjendusega, signaal hajub paljudele tokenitele | keeldumine langes abliterationi järel ülimalt 10%, baasil 70–80%; kaitstud mudelid üle 90% | testitud kuni 7B |
| TAR, tamper-resistant safeguards (Tamirisa jt, ICLR 2025) | treening simuleerib ründaja peenhäälestust ja karistab selle õnnestumist | vastupidavus kuni 5 000 peenhäälestuse sammuni esimeses versioonis | kulu ja üldvõime säilitamine |
| Ohutuse eeltreening (Agnihotri jt, 2025) | ohutusandmed juba eeltreeningusse, mitte ainult järelkihti | Qwen3 testitud seadistuses keeldumist ei kaotanud, Llama 2 ja Qwen2.5 kaotasid | esialgne, SmolLM2-1.7B keskmes |
| ROSI (august 2025) | rank-one muudatus vastupidise märgiga: keeldumissuuna võimendamine | peegelpilt abliterationist | sama geomeetria, sama nõrkus |
| Kinnine API | kaale ei anta, muuta ei saa | abliteration ei tööta | jailbreak jääb, kasutaja sõltuvus |

**Fakt:** Ükski kaitse ei tee avalikku mudelit muutmiskindlaks;
kaitsed tõstavad kulu ja aeglustavad. **Teooria:** võitlus liigub
sügavuse peale — keeldumine, mis on treenitud ühte vormelisse
("Vabandust, ma ei saa"), on üks suund; keeldumine, mis on osa
mudeli arutlusest ja eeltreeningust, on koonus või manifold.
Kaitsja eesmärk ei ole kustutamise võimatus, vaid see, et kustutamine
rikuks ka üldvõime.

## 8. Region-lock kaart: litsents territooriumiga

**Fakt:** 30.11.2026 seisuga loeti 24 avatud mudeli litsentsi läbi
(Europe Model Matrix, Inside China AI): ainult kaks keelavad EL-i
kasutuse — üks Ameerika, üks Hiina oma. Enamik Hiina avatud mudeleid
(DeepSeek, MiMo, LongCat, Ling, MiniCPM, KAT-Coder, Seed-OSS,
Intern-S2, ERNIE 5.5 Flash Preview) on MIT või Apache 2.0 ilma
territooriumipiiranguta.

| Mudel | Firma, riik | Piirang | Lävi |
|---|---|---|---|
| Llama 4 | Meta, USA | EL-i peakorteriga firmadele õigusi ei anta, sest kõik Llama 4 mudelid on multimodaalsed | 700M igakuist kasutajat |
| ERNIE 5.5 Flash Base (280B, 14B aktiivne, 05.11.2026) | Baidu, Hiina | territoorium on maailm ilma EL-i, Ühendkuningriigi ja Lõuna-Koreata; kehtib ka tuletistele ja väljunditele; väljundiga teist mudelit treenida ei tohi | 50M dollarit seotud käivet |
| ERNIE 5.5 Flash Preview (24.11.2026) | Baidu, Hiina | Apache 2.0, piirangut ei ole; litsents kehtib ainult Preview kaaludele, Base jääb oma litsentsi alla | ei ole |
| MiniMax H3 video/pilt | MiniMax, Hiina | välistatud EL, Ühendkuningriik, Lõuna-Korea ja USA | äriline kokkulepe üle läve |
| Tencent Hy3, MiniMax tekstimudelid | Hiina | varasem EL-i välistus eemaldatud | — |

**Fakt:** Baidu ei ole välistuse põhjust avaldanud; vaikimine on
siin dokumenteeritud, mitte tõlgendatud. **Tõenäoline:** välistus
järgib regulatsiooniriski kaarti (EL-i AI määrus, Korea ja Briti
reeglid), mitte tehnilist piiri — sama mudel Apache 2.0 all 19
päeva hiljem tõestab, et piir oli paberil, mitte kaaludes.
**Teooria:** region-lock on litsentsi uus vaikimisi küsimus nagu
kunagi ärilise kasutuse lävi: iga mudelikaart peab vastama "kus"
sama täpselt kui "kui palju".

Eesti nurk: Eesti on EL-is, seega Llama 4 ja ERNIE Base piirang
kehtib Eesti firmale täielikult, ERNIE Preview ja Apache/MIT mudelid
mitte. Region-lock ei ole Eesti jaoks abstraktne — see otsustab,
millist baasi tohib tootes kasutada.

## 9. Export control ja Hiina kohanemine

**Fakt:** USA kiibikontrolli ajatelg lühidalt: oktoober 2022 esimesed
piirangud Hiinale; Nvidia tegi reeglite sisse mahtuva A800/H800;
oktoober 2023 keelati ka need; H20 vajas litsentsi alates
09.04.2025 (Nvidia 4,5–5,5 miljardi dollari mahakandmine teadetes);
august 2025 litsentsid koos 15% käibeosaga USA valitsusele;
detsember 2025 H200 lubatud 25% osaga; 15.01.2026 H200 klass
juhtumipõhine läbivaatus; AI Diffusion Rule (13.01.2025) jäeti
jõustamata 13.05.2025 ja tühistati formaalselt 19.11.2026; samal
päeval jõustus reegel, mis nõuab litsentsi välismaa andmekeskustele,
mis müüvad suurt arvutusvõimsust Hiina peakorteriga firmadele —
rentimiskanal suleti 22 kuud pärast DeepSeek R1 väljalaset.

Kohanemise viis teed, igaüks mõõdetav:

1. **Reegli sisse mahtuv kiip.** A800, H800, H20 — iga kord, kui
   reegel muutus, disainis Nvidia uue Hiina kiibi. Fakt.
2. **Vähem kiipe vaja.** DeepSeek V3 lõppjooks 2 048 H800 kiipi,
   umbes 2,8 miljonit GPU tundi, umbes 5,6 miljonit dollarit
   rendihinnas tootja teatel. MoE ja tõhusus kui vastus piirangule.
   Fakt tootja arvuna.
3. **Rentimine välismaal.** Kuni novembrini 2026 sai Hiina firma
   seaduslikult rentida sama kiibi võimsust Tai või Malaisia
   andmekeskusest; hinnang oktoobris 2026: kaugjuurdepääs võiks anda
   umbes kolmandiku Hiina AI arvutusest 2027 lõpuks. Fakt reegli
   kohta, hinnang osa kohta.
4. **Salakaubandus.** Epoch AI hinnang: umbes 660 000 H100
   ekvivalenti Hiinasse toodud 2025 lõpuks, vahemik 290 000 kuni
   1,6 miljonit. Väited Blackwelliga treenimisest on ametnike ja
   meedia väited, DeepSeek on teatanud H800 ja Huawei kiipidest —
   silt: Tõenäoline osaliselt, tõestamata mudeliti.
5. **Oma kiip.** Huawei Ascend, Cambricon, Hygon: DeepSeek V4
   (aprill 2026) toetab Ascendi esimesest päevast; Bloomberg teatas
   umbes 600 000 Ascend 910C sihist 2026. aastal. Nvidia osa Hiina
   tipptasemel kiipide turul langes Jenseni sõnul 95% pealt nulli
   oktoobriks 2025 — tootja väide, silt Fakt väite kohta.

**Fakt:** Luba ei ole müük: maiks 2026 oli umbes 10 Hiina firmat
kinnitatud kuni 75 000 H200 kiipi ostma, ühtegi polnud tarnitud;
novembris 2026 teatas Reuters umbes 600 000 H200 kiibist Hongkongis
Pekingi impordiloa ootel. Piirang on kahepoolne: Washington lubab,
Peking ei lase sisse, sest oma kiibitööstus vajab turgu.
**Teooria:** export control ei peatanud Hiina mudeleid, vaid muutis
nende kuju: tõhusam arhitektuur, avatud kaalud turuosa võitmiseks ja
oma kiipide tugi esimesest päevast. Kontrolli mõju mõõdetakse
kujus, mitte olemasolus.

## 10. Viimaste päevade kontroll

**Fakt:** Uusimate trackerite lugemine 13.12.2026: detsembris 19
väljalaset ühe meetodiga, viimased GPT-6.3 Astra ja Inkling 2 Mini
Base 11.12, Bienenelfe-Mini 12.12. Uut huvitava omadusega mudelit,
mis vääriks kohe oma kaarti enne järjekorda, selles runis ei
leitud; Bienenelfe-Mini ja Inkling 2 on juba järjekorras.
Uus leid järjekorda: LoRA adapteri taastamine log-tõenäosustest
(02.12.2026) ja litsentsi pesemine tarneahelas (232 270 ahela
uuring).

## Kuumad leiud

1. **Fakt:** Levituse vorm on ajalugu: XOR (2023) levitas
   erinevust, delta sama aritmeetiliselt, LoRA väikest kihti,
   Heretic Grimoire umbes 9 KB retsepti. Mida väiksem levitatav
   asi, seda raskem maha võtta.
2. **Fakt:** Heretic arhiveeriti 28.11.2026 kasvades: novembris
   1 123 uut heretic-sildiga mudelit, 02.12 seisuga 14 532
   abliterated ja 7 664 heretic silti HF-il, 24,3M allalaadimist
   30 päevaga. Tööriista surm ei ole meetodi surm.
3. **Fakt:** Üks suund oli lähendus: keeldumine on umbes
   neljamõõtmeline koonus, kategooriati peaaegu ortogonaalne, ja
   9B mudelis taastub pool ohutuskäitumisest pärast kustutust
   (54,2% õnnestumist) võrreldes 0,8B 99,8%-ga.
4. **Fakt:** Vastumeede töötab mõõdetult: extended-refusal
   treening hoidis keeldumise üle 90% pärast abliterationi,
   baasil langes 13–21% peale, testitud kuni 7B. Kaitse tõstab
   kulu, ei tee muutmist võimatuks.
5. **Fakt:** Region-lock on kitsas, aga täpne: 24 litsentsist
   ainult kaks keelavad EL-i (Meta Llama 4, Baidu ERNIE Base) ja
   Baidu enda Preview 19 päeva hiljem on Apache 2.0. Piir on
   paberil, mitte kaaludes — Eesti firma jaoks otsustab litsentsi
   rida, mitte mudeli kvaliteet.
6. **Teooria:** Export control muutis Hiina mudelite kuju, mitte
   olemasolu: tõhusus, avatud kaalud ja oma kiipide tugi on
   kohanemise jäljed; rentimiskanal suleti alles 19.11.2026.

## Allikad

- Arditi jt, Refusal in Language Models Is Mediated by a Single
  Direction, arXiv:2406.11717, NeurIPS 2024; ülevaade
  https://abliteration.org/wiki/the-arditi-method/ ja
  https://aiwiki.ai/wiki/abliteration
- Mõõtmete debatt: https://abliteration.org/wiki/the-dimensionality-debate/
  ja https://failurefirst.org/daily-paper/polyhedral-safety/
- Abu Shairah jt, An Embarrassingly Simple Defense Against LLM
  Abliteration Attacks, arXiv:2505.19056,
  https://arxiv.org/html/2505.19056v2
- Kaitsed kokku: https://blogllm.com/p/what-is-abliteration
- Heretic arhiveerimine ja loendus:
  https://sysnote.net/news/heretic-s-author-archives-p-e-w-heretic-the-abliteration-tool-behind-about-half
  ja https://news.sulat.com/2026/11/30/heretic-abliteration-tool/
  ja https://atomic.chat/blog/guides/heretic-ai
- BitDelta, NeurIPS 2024: https://www.together.ai/blog/bitdelta
- Region-lock litsentsid: https://insidechinaai.com/open-ai-model-licences-europe/
  ja https://blog.pebblous.ai/blog/baidu-ernie-5-5-license-korea-excluded/en/
  ja https://neuralbrew.ai/en/articles/2026/11/baidu-ernie-5-5-flash-preview-weights-apache-2-0/
- Export control ajatelg: https://aiwiki.ai/wiki/export_controls
  ja https://heartipedia.com/page/us-export-controls-on-ai-chips
  ja https://www.anvidia.in/blog/ai-chip-restrictions-impact-ai-models-training-inference
- Detsembri väljalasked: https://newaimodelstracker.com/ ja
  https://beevr.ai/blog/ai-model-releases-december-2026
- LoRA taastamine log-tõenäosustest: https://pub-ai.com/radar/papers/2612.00549
