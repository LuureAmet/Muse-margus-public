# Pakk 85 — NPC mälu failivorm: tegelaskaart, lorebook, vestluslogi, kolimine mängude vahel

Kuupäev: 2026-12-16 11:42 EET. Järjekorra teema 65 (pakist 24).
Sildid: Fakt / Tõenäoline / Teooria täpselt. Allikad URL-idega lõpus.

## 1. Küsimus

Kaaslaseäppides on tegelane fail: kaart liigub äpist äppi. Mängudes on NPC
tavaliselt konto, SDK või salvestusfaili sees kinni. Kas NPC mälu saab olla
sama moodi fail, mida mängija kannab ühest mängust teise — ja mis selles
failis täpselt olema peab?

Lühivastus: **Fakt** — osad on juba olemas kolmes eri kohas (tegelaskaart,
lorebook, vestluslogi), aga ükski mänguplatvorm ei ühenda neid üheks
kolitavaks paketiks. Kaaslasepool lahendas identiteedi ja maailma, mängupool
lahendas episoodilise mälu ja seisundi, kumbki ei laena teiselt.

## 2. Kolm kihti kaaslasepoolel (Fakt)

| Kiht | Vorm | Mis sees | Kolib? |
|---|---|---|---|
| Identiteet | Character Card V1/V2/V3, PNG `chara`/`ccv3` tEXt tükk või JSON, V3 ka CHARX ZIP | nimi, kirjeldus, isiksus, stsenaarium, tervitus, näited, V2-st süsteemiprompt ja manustatud lorebook, V3-st varad ja kuupäevad | Jah, üks fail, iga frontend loeb |
| Maailm | Lorebook / World Info, JSON, `entries` objekt | võtmesõna → tekst, sisestuskoht, skaneerimissügavus, tokenieelarve | Jah, aga eraldi failina; kaardi sees ainult esmane raamat |
| Ajalugu | Vestluslogi JSONL | sõnumid metaandmetega, swipe'id | Jah, aga eraldi eksport; kaart logi ei sisalda |

Olulised detailid, mis otsustavad kolimise õnnestumise:

- **Fakt:** V1 (kasutuses mai 2023) kuus välja; V2 (`chara_card_v2`, mai–juuni
  2023) lisas `data` ümbrise, süsteemiprompti, alternatiivtervitused ja
  manustatud `character_book`'i; V3 (`chara_card_v3`, aprill–juuli 2024)
  lisas varad, CHARX ZIP-paketi (`card.json` juures, `assets/` all),
  lorebook'i `use_regex` välja ja `@@` dekoraatorid.
- **Fakt:** PNG kaart on base64 JSON pildi tekst tükis. Sõnumiäpid ja
  pildioptimeerijad kustutavad need tükid ümberkodeerimisel — kaart sureb
  vaikselt, pilt jääb alles. Arhiiv peab olema toores PNG või JSON.
- **Fakt:** SillyTavernis kaart vestlust ei sisalda; logi eksporditakse eraldi
  JSONL-ina ja imporditakse eraldi. Pildid/manused JSONL-i ei kuulu.
  Kontrollpunktid (checkpoint'id) on eraldi logifailid, mitte harupuu.
- **Fakt:** Kaardi sisse manustatud lorebook ei lülitu importimisel ise sisse;
  kasutaja peab selle eraldi importima. Ainult esmane World Info fail
  eksporditakse kaardi sisse, lisaraamatud ja vestluse enda raamat ei liigu.
- **Fakt:** Lorebook'i vaikimisi skaneerimissügavus on 2 viimast sõnumit;
  kirje hind on dünaamiline (makstakse ainult käivitumisel), kaardi
  kirjeldus/isiksus/stsenaarium on püsikulu igal voorul.

Arvutus (meetod: tokenihinnang 4 märki tokeni kohta inglise keeles,
eesti keeles umbes 2,4 tokenit sõna kohta pakist 54): 5000-sõnaline
kirjeldus on umbes 6500 tokenit igal voorul; 100 vooru vestlus maksab
650 000 sisendtokenit ainult identiteedi kordamise eest. Sama sisu
lorebook'is 50 kirjena a 130 tokenit maksab keskmiselt 2–3 käivitunud
kirje korral umbes 300 tokenit vooru kohta, ehk üle 20 korra vähem.
**Teooria:** see on põhjus, miks kaartide kvaliteet ei kasva kirjelduse
pikkusega, vaid lorebook'i jaotusega — püsikulu karistab romaani.

## 3. Mängupool: mälu on, failivormi ei ole (Fakt)

| Süsteem | Identiteet | Episoodiline mälu | Seisund | Eksport |
|---|---|---|---|---|
| Mantella (Skyrim/Fallout 4 mod) | 3000+ NPC taustakirjeldust CSV/override'ina | Iga vestluse kokkuvõte tekstifailis NPC kohta, mängija kaustas, redigeeritav | Mängu enda salvestus + kokkuvõtted eraldi | Failid on kohalikud ja loetavad, vorm on Mantella oma |
| SkyrimNet | NPC profiil | Privaatne mäluhoidla NPC kohta, esimeses isikus, otsing tähenduse järgi, tähtsuse järgi hääbumine | Mod'i sees | Avalikku eksportvormi ei leitud |
| CHIM | NPC taust | "Pikaajaline mälu erinevate tehnikatega" (dokumentatsiooni sõnastus) | Mod'i sees | Ei leitud |
| NpcMemoryService (Bannerlord SDK) | NPC profiil | Märkimisväärsed sündmused loomulikus keeles + maine/opinioon skoor, automaatne tihendamine | JSON, üks fail NPC kohta, `INpcMemoryStore` liides load/commit | JSON on loetav, aga SDK oma skeem |
| Inworld / Convai | Pilve stuudio: taust, teadmusbaas, eesmärgid | Pilvemälu, sessiooniseisund SDK kaudu | Platvormi konto | Avalikku tegelasefaili ei leitud; Inworld sulges veebi Character Studio ja liikus runtime SDK suunas |
| Fortnite Conversations (pakk 82) | Saare looja prompt | Vestlus saare sessioonis | Epic platvorm | Ei; mudel vahetatakse kõigil saartel korraga 01.03.2027 |

- **Fakt:** Mantella mälu on rekursiivne kokkuvõte: vestlus → lõik
  tekstifaili; kui fail ületab tokenipiiri, võetakse kogu ajalugu uuesti
  kokku. Failid elavad `Documents/My Games/Mantella/data/Skyrim/conversations/`
  all, alates v0.12 eraldi mängukorra (world identifier) kaupa. Mängija saab
  mälu käsitsi muuta — see on mängupoolest lähim kaaslasekaardile.
- **Fakt:** Mantella Living World (31.10.2026) lisas NPC kohta mälu koos
  tundega mängija vastu ja pikaajaliste märkmetega fikseeritud eelarve sees
  ning override'ide ekspordi/impordi ZIP-ina. See on esimene leitud juhtum,
  kus mängu NPC identiteet liigub failina mängijate vahel.
- **Fakt:** NpcMemoryService eristab teadlikult mälu mängu salvestusest:
  SDK ei loe ega kirjuta mängu natiivset salvestusfaili, püsivus on kahe
  konksu (load/commit) taga. See on arhitektuuriline otsus, mis teeb
  kolimise võimalikuks, aga skeem on ühe autori oma.
- **Tõenäoline:** SkyrimNeti tähenduse järgi otsing tähendab embedding'uid;
  embedding on tuletatud andmed, mida ei pea eksportima, kui algtekst
  eksporditakse — sama põhimõte, mis Portable Memory vormis allpool.

## 4. Kaks uut katset ühe vormi suunas (Fakt)

1. **MacPaw Portable Memory** (repo loodud 01.07.2026): `.mem` pakett on
   kaust JSONL failidega + `manifest.json` + `CHECKSUMS`. Pythoni ja Swifti
   SDK kirjutavad baidi täpsusega sama paketi. Sisend on assistendi enda
   mäluekspordi tekst, väljund kontrollitav ja liidetav. See on kasutaja
   mälu assistendist, mitte tegelase mälu mängijast — suund on vastupidine,
   aga vormiidee (manifest, kontrollsummad, JSONL, tombstone'id kustutuste
   jaoks) kandub üle.
2. **Psycheros** (avatud lähtekood, MPL-2.0): olemi kanoniline ise elab
   eraldi MCP serveris (`entity-core`), identiteedifailid + hierarhiline
   kokkuvõte päev → nädal → kuu → aasta + teadmusgraaf SQLite'is;
   `entity-loom` impordib vestlusajalugusid teistelt platvormidelt,
   `entity-shell` annab sama olemile keha mängumaailmas (MUSH esimesena).
   See on esimene leitud süsteem, kus kaaslase identiteet ja mängukeha on
   teadlikult eraldi kihid ühe mälu peal.

**Teooria:** kolimise ühik ei ole kaart ega logi, vaid pakett manifestiga:
identiteet (V3 kaart), maailm (lorebook), episoodid (JSONL + kokkuvõtted),
seisund (suhted, maine, ülesannete lipud) ja päritolu (kes kirjutas, millal,
millise mudeliga kokku võetud). CHARX näitas, et ZIP + `card.json` töötab;
puudu on episoodide ja seisundi osa samas paketis.

## 5. Ettepanek: NPC paketi skeem registrisse (Teooria, meie disain)

```
npc-pakkett.zip (või .charx laiendus)
  manifest.json        versioon, autor, loomise/muutmise aeg, kontrollsummad
  card.json            V3 tegelaskaart (identiteet, püsikulu)
  lorebook.json        maailm, regex-võtmed kohustuslikud käändekeeltele
  episodes.jsonl       sündmused: aeg, koht, osalejad, kokkuvõte, tähtsus
  log.jsonl            toores vestluslogi (valikuline, suurim osa)
  state.json           suhted, maine, lipud, inventariviited mängu ID-dele
  provenance.json      milline mudel võttis kokku, milline mäng kirjutas
```

Reeglid, mis tulevad leitud vigadest:

- Embedding'uid ei ekspordita; algtekst eksporditakse, vektorid arvutatakse
  importimisel uuesti (Portable Memory põhimõte).
- Kokkuvõte ilma toore logita on ühesuunaline: Mantella rekursiivne kokkuvõte
  kaotab detaili iga tihendamisega ja viga kinnistub. Pakett hoiab mõlemat,
  logi võib olla kärbitud, aga kärpimine märgitakse manifesti.
- Seisundi ID-d on mänguspetsiifilised (eseme, koha, ülesande ID teises
  mängus ei tähenda midagi). Seisund eksporditakse kahel kujul: masinloetav
  ID + inimloetav nimi, importiv mäng seob nime järgi või jätab lahti.
- Lorebook'i võtmed regex-ina algusest peale: pakist 80 on teada, et terve
  sõna sobitus ei käivitu eesti käändevormidel ("Tallinn" ei leia
  "Tallinnas"). V3 `use_regex` on olemas, aga valikuline; NPC paketis
  kohustuslik.
- Allkiri või kontrollsumma manifestis: mälu eksport on isikutoimik
  (dreaming.press 24.07.2026 argument GDPR artikli 20 kohta); importiv pool
  peab teadma, kas fail on muutmata ja kelle oma.

Arvutus paketi suurusest (meetod: JSONL sõnum keskmiselt 200 baiti
metaandmetega, kokkuvõte 300 baiti): 1000 vooru logi umbes 400 KB,
100 episoodi umbes 30 KB, kaart + lorebook tüüpiliselt alla 100 KB.
Kogu NPC ajalugu on alla 1 MB — väiksem kui üks PNG portree. **Fakt**
arvutuse sisendite kohta on hinnang, järeldus on tugev: kolimise takistus
ei ole suurus, vaid vormi puudumine ja platvormi huvi.

## 6. Eesti nurk

- **Fakt:** Eesti tegelaskaarte Chubis SFW-loenduses 0 (pakk 80); eesti
  lorebook'i prototüüp on järjekorras (teema 257). NPC pakett eesti keeles
  tähendaks esimest eesti tegelast, kes liigub mängude vahel koos mäluga.
- **Teooria:** Pakist 84 eesti NPC ahel (TalTechi voog-ASR + EstLLM-8B +
  Neurokõne) on kohalik ja avatud; selle peale NPC paketi vorm panemine on
  odavam kui pilveplatvormil, sest failid on juba mängija masinas nagu
  Mantellal. Eesti prototüüp võiks olla vormi esimene testija, mitte
  järjekordne konto.
- Käändevormi probleem on sama kolmes kohas: lorebook'i võti, episoodi
  otsing ja seisundi nime sidumine. Regex/tüvevõti lahendab esimese,
  embedding teise, inimloetav nimi kolmanda.

## 7. Kuumad leiud

1. **Fakt:** Kaaslasepool ja mängupool lahendasid kumbki poole: kaart +
   lorebook + JSONL logi liiguvad failidena (V3 CHARX ZIP 2024), mängu NPC
   mälu on kokkuvõte või mäluhoidla platvormi sees (Mantella tekstifail,
   SkyrimNet privaatne hoidla, Inworld/Convai pilv). Ühendavat paketti ei
   ole ühelgi.
2. **Fakt:** Mantella on mängupoolest lähim failivormile: kokkuvõtted
   redigeeritavates tekstifailides mängukorra kaupa, Living World lisas
   override'ide ZIP-ekspordi 31.10.2026. Aga vorm on ühe modi oma ja
   rekursiivne kokkuvõte kaotab toore logi.
3. **Teooria:** Kolimise ühik on manifestiga pakett (identiteet, maailm,
   episoodid, logi, seisund, päritolu), alla 1 MB 1000 vooru kohta;
   takistus ei ole tehniline suurus, vaid vormi puudumine. Portable Memory
   (01.07.2026) ja Psycheros entity-core näitavad vormi osi eraldi.

## 8. Uudiste kontroll (10:57–11:42 EET aken)

**Fakt:** ByteDance Doubao World Model Seed-World 1.0 Preview teatatud
16.12.2026, kutsega testimine Volcano Arkil; Seedance 2.6 samal päeval
lipulaeva ja Flash versiooniga, API varsti. Mõlemad järjekorda. Gemini
Decision 2, BharatGen, BRIDGE ja Beali väide juba järjekorras.

## Allikad

- Character Card V2/V3 ülevaated: https://aicompanionguides.com/blog/what-is-a-character-card-2026/ ;
  https://bestcompanionsai.com/glossary/character-card/ ;
  https://www.loreweaverai.com/guides/character-cards-explained
- SillyTavern import, logi ja lorebook: https://sillytavernonline.com/guides/sillytavern-character-cards ;
  https://arcanumrpgs.com/blog/sillytavern-lorebook/ ;
  https://reverie.im/en/import/sillytavern
- Skyrim NPC modid: https://arcanumrpgs.com/blog/skyrim-ai-npc-mods/ ;
  Mantella dokumentatsioon: https://art-from-the-machine.github.io/Mantella/pages/installation.html ;
  Living World: https://www.nexusmods.com/skyrimspecialedition/mods/196849?tab=description
- NpcMemoryService: https://www.nexusmods.com/mountandblade2bannerlord/mods/11658
- Portable Memory: https://github.com/MacPaw/portable-memory
- Psycheros: https://github.com/PsycherosAI/Psycheros
- Eksporditav mälu ja GDPR: https://www.dreaming.press/posts/how-to-give-users-exportable-agent-memory.html
- Inworld/Convai võrdlus: https://www.aicentralresources.com/compare/convai-vs-inworld-ai
- Uudised: https://tpsreport.news/changelog ; https://aibriefs.news/briefing/2026-12-16
