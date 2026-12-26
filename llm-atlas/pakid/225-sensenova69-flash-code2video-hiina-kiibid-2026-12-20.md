# Pakk 225 — SenseNova 6.9 Flash: Code2Video ja Hiina kiibid

Kuupäev: 2026-12-20 19:57 EET. Järjekorra teema 159 (pakist 49).
Uudiste kontroll: 19.–20.12 lipulaevad on juba pakkides 140–224,
uut katmata ei leitud; Seedance 2.6 on pakis 202. Sildid: Fakt /
Tõenäoline / Teooria. Arvutused on märgitud sõnaga arvutusena.

## 1. Mudeli kaart

| Väli | SenseNova 6.9 Flash |
|---|---|
| Firma / riik | SenseTime, Hiina (Shanghai) |
| Release | 14.12.2026 |
| Tüüp | multimodaalne, tekst+pilt sisse, tekst ja kood välja; 3D ja Code2Video |
| Arhitektuur | ühtne mõistmise ja genereerimise arhitektuur, ruumiline intelligentsus; detailid avaldamata |
| Parameetrid | avaldamata; tootja võrdleb kuni 1T ja umbes 3T mudelitega |
| Kontekst | ametlikult avaldamata; kataloogid annavad 1 048 576 sisendit ja 393 216 väljundit |
| Hind | 1 RMB / 1M sisend, 4 RMB / 1M väljund, 0,10 RMB vahemälu; umbes 0,15 / 0,60 / 0,015 USD |
| Juurdepääs | kinnine API, Token Plan, mudeli ID `sensenova-6.9-flash`; kaale ei ole |
| Äpid | Seko, City Ark, Raccoon, Raccoon for Education, Blenderi töövoog, SenseNova Studio |
| Eesti keel | nimetamata |
| Staatus | elus, API ja äpid tootja sõnul saadaval |

**Fakt:** SenseTime teatas mudelist 14.12.2026. Ametlik leht ei anna
parameetrite arvu ega konteksti pikkust. Kataloogikirjed (models.dev
andmetel, uuendatud 20.12) annavad konteksti 1 048 576 tokenit ja
maksimaalse väljundi 393 216 tokenit. Need on kaks eri tõendikihti:
register võtab konteksti kataloogi arvuna, mitte tootja spetsifikatsioonina,
kuni tootja dokumentatsioon selle kinnitab.

**Fakt:** Hind on tootja lehel jüaanides: 1 / 4 / 0,10 RMB miljoni
tokeni kohta sisend / väljund / vahemälu. Ingliskeelne teade annab
samad arvud dollarites 0,15 / 0,60 / 0,015 USD. Arvutusena on
vahemälu lugemine 10 protsenti sisendi hinnast ehk 90 protsenti odavam.
Token Plani tasuta kvoot on teisejärguline allikas: 1500 päringut
mudeli kohta iga viie tunni tagant, arvutusena kuni 7200 päringut
ööpäevas ühe mudeli kohta, kui kvoot täielikult ära kasutada.
Registreerumist ei tehtud, kvoot on kontrollimata.

## 2. Code2Video: video koodina, mitte pikslitena

**Fakt:** Code2Video tähendab tootja kirjelduses seda, et mudel
genereerib video koodi kaudu: objektide liikumine, kaamera liikumine
ja stseenivahetused koordineeritakse 3D-stseeni peal. Blenderi
töövoos ehitab mudel kirjeldusest, põhiplaanist või osalisest
fotost redigeeritava 3D-stseeni; näited on Louvre, interjöörid ja
robotite virtuaalne treeningkeskkond. Seko 3D-režissööri töölaud
(beta) teeb stsenaariumist Three.js peal tekstuurita halli
animatsiooni, kus blokeeringut, ajastust ja kaamera tempot saab
muuta enne lõpliku fotorealistliku video genereerimist.

**Teooria:** See on sama majandus mis pakis 224 jäägi ennustamisel ja
pakis 212 tokenizeri ümbertegemisel, ainult väljundivorm on teine:
mudel ei maksa iga piksli eest, vaid kirjutab struktuuri, mille
renderdab odav mootor. Hind liigub tokenitelt renderdusele ja
redigeerimisvoorudele. Võrdlus Seedance 2.6-ga (pakk 202) on
terav: seal maksab 30 s 4K võte arvutusena 30,33 USD ja iga uus
katse on uus võte; siin maksab stseeni kirjeldus tokeneid ja
kaamera muutmine on koodi muutmine. Kumb tee võidab, sõltub sellest,
kas kasutaja vajab fotorealismi või kontrolli. Register vajab
väljundivormi välja: piksel / kood / stseenifail, ja redigeerimise
hinna välja: uus genereerimine versus parandus.

**Fakt:** Piirid on avaldamata: stseeni suurus, renderdusaeg,
Code2Video klipi pikkus ja koodi formaat (Blenderi Python, Three.js
või oma vorm) tootja lehel ei ole. Demo on tootja valitud.

## 3. Benchmarkid: kuus rida, kaks esikohta

**Fakt:** Tootja graafik kuue testiga, skoorid pildilt loetud ja
kolmandate poolte kaudu edastatud: WorkBuddyBench 80,69, DeepSWE 1.1
79,65, NL2Repo-Bench 71,48, AutomationBench v1.0.6 56,78,
Omniscience Non-Hallucination 56,91, CritPt v2 55,71. Eelkäija
6.8 Flash samadel testidel osaliselt teada: DeepSWE 62,83,
NL2Repo 56,05, CritPt 41,43. Arvutusena on hüpped +16,82, +15,43
ja +14,28 punkti. Tootja ütleb: eelkäijast parem kõigil kuuel,
parem kui testitud kuni 1T mudelid, mõnel testil parem kui umbes
3T mudelid. Kolmanda poole lugemine: kuuest graafikust juhib
6.9 Flash kahte (DeepSWE ja NL2Repo), neljal ei juhi.

**Fakt:** Kontoriülesannete katse tootja enda seadistuses: sama
keskmine skoor 9,8/10 kui DeepSeek V4.1 Flash 1017, aga 591 vooru
732 vastu ja 20,38M tokenit 27,66M vastu. Arvutusena -19,3 protsenti
voore ja -26,3 protsenti tokeneid, tootja protsendid klapivad.
Ülesannete arv, hindaja ja tokenite sisend/väljund jaotus on
avaldamata, seega hinda ülesande kohta arvutada ei saa: 20,38M
tokenit maksaks sisendina arvutusena 3,06 USD ja väljundina
12,23 USD, tegelik arv on nende vahel teadmata kohas.

**Fakt:** Sõltumatut skoori ei ole: Artificial Analysis mudelit
16.12 seisuga ei loetle, kordust ei ole. Skoorid on tootja mõõtmine.

## 4. Hiina kiibid: kolm nime ja 80 protsendi eesmärk

**Fakt:** Tootja nimetab kolm kohandatud Hiina kiipi: Moore Threads
MTT S5000, Cambricon MLU590 ja MetaX C500; Huawei Ascend on
järgmine plaanis. SenseCore peal jookseb Hiina kiipidel veebi-
inferents suurusjärgus triljon tokenit ööpäevas. Eesmärk: 2027
esimeses pooles vähemalt 80 protsenti inferentsiteenustest Hiina
kiipidel. Praegune osakaal on avaldamata, seega eesmärgi kaugus
tänasest on teadmata.

**Fakt:** Kaks infrastruktuuri väidet tootja mõõtmisel: rekursiivne
enesetäiustamine (RSI) treeningtorus andis 10x lõpp-lõpuni
treeningukiiruse agentmudelitel (neli vooru +15 protsenti, 72 tundi
optimeerimist 10x baasist, pildi altkirja järgi) ja prefill-decode
lahutamine koos dünaamilise ajastamisega 5x koondläbilaske klastris.
Treening jookseb osaliselt vaba inferentsivõimsuse peal, umbes
30 protsenti mudeli treeninguajast. Baasjooned on nimetamata.

**Teooria:** Kiibi kohandus on siin mudeli kaardi osa, mitte
taristu uudis: export control (pakk 21) teeb serveerimise kiibi
juurdepääsu väljaks nagu litsents. Register vajab välju: millistel
kiipidel inferents jookseb, osakaal protsentides kuupäevaga, ja kas
eesmärk on lubadus või mõõdetud seis. Kolm nime ilma osakaaluta on
sama kujuga kui litsentsi silt ilma LICENSE failita pakis 56.

## 5. Äpid ja üks vastuolu

**Fakt:** Neli kasutust tootja lehel: Seko (filmi 3D-eelvaade),
City Ark (droonide kontrolli planeerimine ja ohtude raportid),
Raccoon for Education (videotunnid) ja Raccoon (animeeritud
plakatid koos Seko videotööriistadega). City Ark jookseb tootja
sõnul isehostitud paigaldusena. See on vastuolus kinnise API
kujuga: kaalud on olemas ja paigaldatavad tootja enda toote sees,
väljaspool ainult API. Sama muster mis pakis 195 TildeOpeni
majasisene instruct: võimekus on olemas, jaotus on äriline otsus.

**Teooria:** Register vajab paigaldusvormi välja eraldi juurdepääsust:
API / isehostitud tootja tootes / kaalud väljas. SenseNova 6.9 Flash
on keskmine aste, mida avalik kaart ei näita.

Eesti keel on nimetamata kõigis allikates; eesti käsk 3D-stseeni ja
Code2Video peal on mõõtmata ja läheb järjekorda koos konteksti
kinnituse ja kiipide osakaalu jälgimisega.

## Allikad

- SenseTime ametlik teade 14.12.2026: https://www.sensetime.com/en/news/sensenova-6-9-flash-20261216-1725
- SenseNova 6.9 Flash tootjaleht: https://www.sensenova.cn/en/flash-6-9
- ModelBrief kaart, kontrollitud 20.12.2026: https://modelbrief.app/sensenova-6-9-flash/
- Kataloogikirje konteksti ja hinna kohta: https://www.jahanzaib.ai/models/sensenova/sensenova-6.9-flash
- Launchi kokkuvõte benchmarkide lugemisega: https://techorcoffee.com/blog/sensenova-6-9-flash-builds-3d-scenes-and-video-from-code
