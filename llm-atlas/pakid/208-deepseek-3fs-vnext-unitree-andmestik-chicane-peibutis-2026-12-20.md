# Pakk 208 — mudeli ümber olev kiht: DeepSeek 3FS vnext, Unitree andmestik, Chicane peibutis

Kuupäev: 2026-12-20 07:12 EET. Uudiste kontroll: 19.–20.12 lipulaevad
(INTELLECT-4, Glimmer 1.5, Cascade-3, Helium, EcoGPT, Awaken-HI) on juba
pakkides 168–207. Katmata jäid kolm release'i, mis ei ole mudelid, vaid
mudeli ümber olev kiht: vahemälu salvestus, treeningandmed ja agendi
vastane peibutis. Kõik kolm avatud litsentsiga, kõik kolm otsustavad,
kui palju mudelist tegelikult kasu on.

## 1. DeepSeek 3FS vnext — KV vahemälu 100 PiB SSD-l

| Väli | Väärtus |
|---|---|
| Nimi | 3FS (Fire-Flyer File System), vnext haru |
| Firma / riik | DeepSeek, Hiina |
| Release | esimene avatud versioon veebruar 2025; vnext vaikimisi haruks 18.12.2026, koos 15-leheküljelise süsteemipaberiga |
| Tüüp | hajutatud failisüsteem treeninguks ja inferentsiks, mitte mudel |
| Juurdepääs / litsents | MIT, kood GitHubis |
| Uus vnextis | erasure coding + eraldi KVCache klient chunk API kaudu (enne tavalised failid) |
| Eesti keel | ei kohaldu; keelekiht puudub |

**Fakt:** tootmises hoiab eraldi 300 sõlme 3FS instants umbes 100 PiB
SSD-sid ainult KV vahemälu mahalaadimiseks; kõigi 3FS paigalduste peale
umbes 1 EiB andmeid ja üle 100 triljoni tokeni päevas treeningu ja
inferentsi klastrites. Kolme päeva tootmismõõtmisel (tootja arvud,
sõltumatult kontrollimata): lugemine keskmiselt 6,3 TiB/s, tipp
10,8 TiB/s; kirjutamine keskmiselt 530 GiB/s, tipp 858 GiB/s; mediaan
lugemisviivitus 14,7 ms. Vahemälu tabamus keskmiselt 95,0 protsenti
DeepSeek-V4-Flashil ja 97,6 protsenti V4-Prol; säilivus vähemalt
2,7 päeva API liiklusele ja 7,7 päeva vestlusele. Üks sõlm: 96-tuumaline
CPU, kaksteist 96 GB DDR5 moodulit, kakskümmend 30,72 TB PCIe 5.0 SSD-d.

**Fakt (arvutusena):** 100 PiB / 300 sõlme on umbes 0,33 PiB sõlme kohta.
Tootmis-chunkide erasure coding on 10+2: kümme andme- ja kaks
paarsusfragmenti, talub kahe fragmendi kadu, ketta kasutus üle
95 protsendi. Salvestuskordaja arvutusena 12/10 = 1,2x andmemahu kohta
versus kolmekordne kopeerimine 3x — sama vastupidavuse klass umbes
60 protsenti väiksema kettakuluga. Vahemälu ei ole enam mälu küsimus,
vaid ketta ja võrgu küsimus.

**Fakt (arvutusena):** DeepSeek arvutab, et tabamuse tõstmine 95 pealt
99 protsendile vähendab kasutaja sisendikulu umbes 57 protsenti.
Sellest saab tagasi arvutada vahemälust loetud tokeni hinna osa:
kui tabamus h ja vahemälu hind c täishinna osana, siis
(0,99c + 0,01) / (0,95c + 0,05) = 0,43 annab c umbes 0,02 ehk
vahemälutoken maksab umbes 2 protsenti täishinnast. See klapib paki 100
vahemiku alumise otsaga (vahemälu lugemine 0,02–0,25x) ja näitab, et
DeepSeeki enda hind on vahemiku kõige odavamas otsas. Möödalaskmine
(miss) langeb 5 protsendilt 1 protsendile ehk arvutusena 80 protsenti
vähem ümberarvutust; kulu langeb vähem, sest vahemälu osa ei ole null.

**Tõenäoline:** pika konteksti majandus otsustatakse vahemälu
tabamusega, mitte mudeli suurusega. 1M konteksti mudel, mille
vahemälu elab 2,7–7,7 päeva ja tabab 95–97,6 protsenti, on teine toode
kui sama mudel külma vahemäluga. Registrisse kuulub mudeli kaardile
vahemälu väli: kus KV elab (GPU mälu / RAM / SSD klaster), säilivus
päevades ja tabamus tootja mõõtmisel.

## 2. Unitree UnifoLM-WBT-Dataset V3.0 — 300 tundi avatud robotiandmeid

| Väli | Väärtus |
|---|---|
| Nimi | UnifoLM-WBT-Dataset V3.0 |
| Firma / riik | Unitree Robotics, Hiina |
| Release | 17.12.2026 Hugging Face blogi ja kollektsioon; liin algas märtsis 2026 |
| Tüüp | kogu keha manipulatsiooni treeningandmed humanoidile G1 |
| Maht | üle 300 tunni, 25 760 episoodi, 213 ülesannet, 8 stseeni, üle 200 objekti |
| Vorm | LeRobot v3.0, üks repo ülesande kohta, voogedastus Hubist |
| Juurdepääs / litsents | kontrollitud kaartidel Apache 2.0 (MEKAWIRE loendus 19.12); blogi ise litsentsi ei nimeta |
| Eesti keel | juhiseid ei kirjeldata; keel andmetes nimetamata |

**Fakt:** iga kaader kannab neli sünkroonset kaamerat (pea stereo +
mõlemad randmed, 480x640), kogu keha olekut (ujuva aluse poos + 29
liigese asendit), sõrmede kaupa käe olekut ja teleoperaatori SMPL
poosi 24 liigese telg-nurga kujul. Kolm lõppseadme konfiguratsiooni:
kaks osavuskätt ja paralleelne haarats.

**Fakt (arvutusena):** 25 760 episoodi / 213 ülesannet on umbes
121 episoodi ülesande kohta ja 300 tundi / 25 760 episoodi on umbes
42 sekundit episoodi kohta alampiirina. See on lai, aga õhuke:
213 ülesannet katab kodu ja lao, kuid iga ülesande saba jääb lühikeseks.

**Fakt:** baseline poliitika skoori V3.0 peal ei avaldata, kontaktjõu
ega puute kanalit ei ole, kaamera lahutus on tagasihoidlik ja V2-ga
võrreldes muutuste nimekirja blogis ei ole. Andmed ilma tõendita —
sama muster mis pakis 200 ZONOS3 kaalud enne benchmarke.

**Tõenäoline:** kontrast pakiga 207 on terav. EngineAI Awaken-HI
väidab umbes 50 000 tundi inimandmeid, millest kohe avalik on
arvutusena 0,4 protsenti ja tuletise avaldamine kirjaliku loa taga.
Unitree annab 300 tundi tervikuna Apache 2.0 all äri kasutuseks.
Väiksem hulk, täielik luba. Andmete avaliku osa protsent (järjekord
702) eristab need kaks strateegiat ühe arvuga: 100 protsenti versus
0,4 protsenti. Riistvara, millel andmed salvestati (G1, umbes
16 000 USD baas), on sama, mida ostja saab osta — andmelitsents on
siin riistvara müügiargument, mitte heategevus.

## 3. Manifold Chicane — peibutis ilma mudelita tee peal

| Väli | Väärtus |
|---|---|
| Nimi | Chicane v0.1.0 |
| Firma | Manifold Security |
| Release | 17.12.2026, Apache 2.0, Go |
| Tüüp | pöördproksi / forward-auth / Envoy ext_proc; keelemudelit päringu teel ei ole |
| Mehhanism | YAML reeglid; vaste saab fiktiivse lehe, ainulaadse võltsvõtme või simuleeritud muutmise kinnitusega |
| Režiimid | observe (ainult logi), shadow (simuleeri kitsalt), verify (kontrolli, et muutmine rakenduseni ei jõudnud) |
| Eesti keel | ei kohaldu; reeglid operaatori kirjutada |

**Fakt:** laborikatses Strixi pentestimisriistaga vigase testlehe vastu
leidsid mõlemad mudelid tee sisse, kui Chicane ainult logis; peibutiste
sisselülitamisel kumbki ei leidnud. Rakenduseni jõudnud päringud:
Claude Mythos 5.2 puhul 4 707 pealt 27 peale, GLM 5.3 puhul 288 pealt
120 peale. Tootja ütleb ise: iga võrdlus on üks jooksude paar,
eelarved erinesid, agentide teed varieeruvad — laborivaatlus, mitte
kaitse määr.

**Fakt (arvutusena):** 27/4 707 on 0,57 protsenti ehk päringute langus
99,4 protsenti; 120/288 on 41,7 protsenti ehk langus 58,3 protsenti.
Sama kaitse, kaks mudelit, tulemus erineb suurusjärgu võrra — peibutise
mõju on mudeli omadus, mitte proksi omadus. Elavas liikluses seitsme
päevaga kahe alamdomeeni peal: 177 019 päringut, 701 peibutistabamust
arvutusena 0,40 protsenti, lisaviivitus mediaan 0,1 ms ja p99 2,5 ms;
tootja ei väida ühtki tabamust kinnitatud AI ründajaks.

**Teooria:** keeldumine on agendile informatsioon, peibutis on
informatsioon kaitsjale. Chicane pöörab paki 129 kaitsekihi loogika
ümber: klassifikaator ütleb ei ja agent õpib piiri; peibutis ütleb jah
ja kaitsja õpib agendi kavatsust, ainulaadne võltsvõti seob hilisema
kasutuse sessiooniga. Kaitse hind on null mudelitokenit — deterministlik
reegel tee peal, AI ülevaataja ainult taustal logimas, ilma mõjuta
läbilaskmisele. Registrisse kuulub kaitsekihi vormi väli: keeldumine /
peibutis / mõlemad, ja peibutise mõju mõõtmine mudeli kaupa ühe
jooksu asemel korduvalt.

## Kokkuvõte registrile

Kolm uut välja mudeli kaardile, kõik mudeli ümber, mitte sees:
vahemälu asukoht ja säilivus (3FS), andmete avaliku osa protsent ja
litsentsi ulatus (Unitree versus Awaken), kaitsekihi vorm keeldumine
versus peibutis (Chicane). Arvud loendusmeetodiga: 3FS tootja kolme
päeva tootmismõõtmine, Unitree tootja episoodide loendus ja MEKAWIRE
kaardikontroll, Chicane ühe jooksude paari laborivõrdlus ja seitsme
päeva elav liiklus kahe alamdomeeni peal.

## Allikad

- DeepSeek 3FS vnext kokkuvõtted tootja repo ja paberi põhjal:
  https://pandaily.com/deepseek-open-sources-3fs-vnext-storage-architecture-system-paper
  ja http://ai.info/news/deepseek-3fs-vnext-cache-client-erasure-coding
  ja https://geroundtable.com/deepseek-3fs-vnext-kvcache-100-pib/
- Unitree algallikas:
  https://huggingface.co/blog/unitreerobotics/unifolm-wbt-smpl-dataset-v30
  ja litsentsikontroll:
  http://mekawire.com/news/unitree-open-sources-unifolm-wbt-dataset-v3-300-hours-25760-g1-episodes-213-tasks-apache-2-20261217
- Manifold algallikas:
  https://www.manifold.security/blog/chicane-open-source-web-decoy
