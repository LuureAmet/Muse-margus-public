# Pakk 142 — IBM Granite Switch 4.1.2: otsustusadapter, aLoRA vahemälu ja ruuter tootmises

Kuupäev: 2026-12-18. Uudiste kontroll: 17.12 õhtul ilmus IBM Granite
Switch 4.1.2, mida atlases ja järjekorras veel ei olnud. See ei ole uus
lipulaev, vaid otsustusmudelite klassi (pakk 36) tootmisnäide: väike
avatud mudel teeb iga vooru ruutimisotsuse, suur kinnine mudel jääb
vastama. Algallikad: IBM-i blogi Hugging Face'is ja Decision adapteri
kaart; teisejärgulised kokkuvõtted ainult baasi keelte nimekirja jaoks.

## 1. Mudeli kaart

| Väli | Sisu |
|---|---|
| Nimi | Granite Switch 4.1.2 (Decision adapteri uuendus; Switch 4.1.0/4.1.1 oktoobris 2026) |
| Firma / riik | IBM (USA) |
| Release | 2026-12-17 17:52 UTC (blogi avaldamisaeg) |
| Tüüp | otsustusadapter (LoRA ja aLoRA) külmutatud baasi peal, mitte vestlusmudel |
| Baas | Granite 4.1 8B ja 30B, tihe decoder, kontekst 131 072 tokenit |
| Adapter | rank 64, dropout 0,05, seitse moodulit (q/k/v/o + gate/up/down) |
| Väljund | üks token: valiku silt; tõenäosused kõigile valikutele ühest läbimisest |
| Küsimusetüübid | choice (parim N seast), noul (jah/ei tõenäosus) |
| Juurdepääs | Apache 2.0, kaalud Hugging Face'is, baasi ei muudeta ega ühendata |
| Keeled | adapteri kaart: ainult en; baasi 12 keelt teisejärgulise lugemise järgi, eesti keelt nimekirjas ei ole |
| Äpp | AskIBM sisemine agent (üle 250 000 töötaja, umbes 20 000 vestlust päevas) |
| Silt | Fakt (tootja algallikad; sõltumatut kordust ei ole) |

## 2. Mis muutus 4.1.2-s

**Fakt:** adapter treeniti uuesti uue eesmärgiga: kontrastne kadu
(margin hinge) pluss Brieri skoor. Esimene õpetab õiget valikut esimeseks
panema, teine õpetab tõenäosust tegeliku kindlusega kokku viima ehk
kalibreerimist. Jev Decision Indexi avalikul komplektil (tootja mõõtmine,
chance-corrected koondskoor):

| Variant | 4.1.1 | 4.1.2 | Muutus (arvutus) |
|---|---|---|---|
| 30B LoRA | 53,8 | 67,6 | +13,8 punkti |
| 30B aLoRA | 51,3 | 66,2 | +14,9 punkti |
| 8B LoRA | 48,2 | 64,4 | +16,2 punkti |
| 8B aLoRA | 46,7 | 62,1 | +15,4 punkti |
| Jev 1.14 (avalik edetabel) | — | 60,7 | võrdlusrida kaardil |

Kõik neli varianti on nüüd Jev 1.14 reast üleval, ka 8B. Kategooriatest
kasvas kõige rohkem Arts (30B LoRA 29,8 pealt 58,6 peale) ja Knowledge
(36,0 pealt 53,2 peale); Tools oli juba kõrge (70,9 pealt 88,1 peale).

**Fakt:** aLoRA hind on mõõdetav ja väike. Sama baasi peal kaotab aLoRA
LoRA vastu 1,4 punkti (30B) ja 2,3 punkti (8B) arvutusena. Selle eest
saab vahemälu jagamise: aLoRA lülitub sisse alles küsimuse vooru alguses,
eelnev vestlus jookseb külmutatud baasil ja selle KV-vahemälu jagatakse
põhimudeliga. 4.1.2-s ei ole enam vaja erimärki tekstis: käivitaja on
kasutajavooru rollipäis ise, viimane esinemine. Tavalisel LoRA-l peab
adapter olema aktiivne esimesest tokenist, seega iga adapterivahetus
arvutab kogu vestluse uuesti.

**Fakt:** kaks serveerimisteed. vLLM-i uus /v1/systemone lõpp-punkt võtab
oleku ja mitu sildistatud küsimust ühe päringuga ja tagastab kalibreeritud
tõenäosused ilma prompti ehitamiseta. Teine tee on aLoRA elavas vestluses
põhimudeli kõrval, vahemälu jagamisega.

## 3. AskIBM: ruuter tootmises, arvud lahti

**Fakt (tootja):** AskIBM otsustab igal voorul kolme tee vahel: kiire
toiming (näiteks IT-pileti avamine), vastus sisemisest otsingust või
üleandmine spetsialistagendile. Praegu teeb otsuse Claude Sonnet 5,
mediaan 8,5 sekundit, ja IBM nimetab seda iga vestluse suurimaks
püsikuluks. Katses koostati kolm adapterit ühte 8B Switch mudelisse ühe
GPU peal: kiire toimingu tuvastaja, ruuter ja prompti-süstimise kaitse.
Kaks esimest on kohandatud varasest Decision adapterist AskIBM-i enda
andmetega. Adapterid lisasid mudeli jalajäljele umbes 3,5 protsenti.

| Mõõt | Arv | Märkus |
|---|---|---|
| Kogu voor kolme adapteriga, mediaan | 3,65 s | laborikatse |
| Claude ruutimiskutse üksi, mediaan | 8,5 s | tootmine |
| Suhe | 2,33x kiirem, -57% aega | atlase arvutus; ulatused erinevad (kogu voor vs üks kutse) |
| Ruuteri nõustumine Claude'iga | 85% 1000 nägemata voorul | Wilsoni vahemik arvutusena 82,7–87,1% |
| Kiire toiming enne kohandamist | 69% õige | tootja |
| Kiire toiming pärast kohandamist | 87% õige | tootja; sama tase kui tootmise eriklassifikaator |

**Tähelepanu mõõtmisele:** 85 protsenti on nõustumine Claude'iga, mitte
õigsus inimese siltide vastu. Kui Claude eksib, loeb kopeerimine siin
õnnestumiseks. 3,65 ja 8,5 sekundit ei ole sama ulatus: esimene on kogu
voor laboris, teine üks kutse tootmises. Suund on selge, täpne kordaja
mitte. Mahu tähendus arvutusena: 20 000 vestlust päevas korda 4,85
sekundi vahe on umbes 27 tundi järjestikust ooteaega päevas, aga see on
mediaanide korrutis, mitte mõõdetud sääst, ja vestluse kohta võib olla
mitu vooru.

## 4. Switch kui tööriist kinnisele mudelile

**Fakt:** 4.1.2 lisab neli valmis agentadapterit: küsimuse täpsustamine,
vastatavuse kontroll, hallutsinatsiooni tuvastus ja viidete genereerimine.
MCP serverina saab neid kutsuda iga tööriistakutsuva mudel, näites Claude
Opus. MT-RAG-UN benchmarkil (507 mitmevoorulist vestlust, rasked juhud:
mitmetähenduslikud küsimused ja vastuseta küsimused) paranes agent kõigil
kolmel mõõdul; suurim vahe: täpsustava küsimuse esitas 67 korral 78
mitmetähenduslikust vestlusest Switchiga, 31 korral ilma. Arvutusena
85,9% vastu 39,7%, vahe 46,2 protsendipunkti. Teiste mõõtude arve blogi
ei anna, ainult suuna.

See pöörab tavalise suuna ümber: avatud väike mudel ei asenda kinnist
suurt, vaid müüb talle odavaid kõrvalfunktsioone. Sama muster nagu
raven-1 trajektoorimudelil (pakk 135) ja kaitsekihi teenustel (pakk 132),
aga siin on kõrvalfunktsioon adapter, mille kaalud ja litsents on avatud
ja mille saab ise hostida.

## 5. Usaldus ja litsentsi ahel

**Fakt:** 4.1.1 adapteritel on iga variandi kohta allkiri (model.sig,
DigiCerti ahel). 4.1.2 kaustades allkirja veel ei ole; kaart annab
selle asemel nelja adapterifaili SHA-256 räsid käsitsi kontrollimiseks.
See on paki 50 kaalude säilitamise ja räsimanifesti teema väike
positiivne näide: räsid on olemas, allkiri tuleb hiljem, vahe on
kaardile ausalt kirjutatud. Litsentsiahel on puhas: baas Apache 2.0,
adapter Apache 2.0, ühendamist ei toimu, adapter kinnitatakse
järeldamisel külmutatud kontrollpunkti külge.

## 6. Eesti nurk

**Fakt:** adapteri kaart nimetab keeleks ainult inglise keele; baasi
keelte nimekirjas (teisejärguline lugemine) eesti keelt ei ole. Eesti
otsustusmõõtmist ei ole. Aga siin on üks erinevus teistest
otsustusmudelitest: kaalud on avatud ja adapter on väike, seega eesti
katse ei vaja API võtit ega tootja luba. Teema 113 protokoll (täpsus ja
kalibreerimine eraldi, eesti vs inglise) saab selle peal kohalikult
joosta ja lisaks saab kohandada adapterit eesti andmetega, nagu AskIBM
tegi oma andmetega: 69 pealt 87 peale on täpselt selle tee mõõt.
Küsimus, kas eesti ruuter vajab oma adapterit või piisab inglise omast,
on mõõdetav, mitte arvatav.

## 7. Teooria

**Teooria:** otsustuskihi majandus (teema 115) sai esimese avaliku
tootmisarvu: ruutimine on iga vooru püsikulu ja selle viimine väikesele
avatud mudelile lõikab mediaanaja üle poole, isegi kui nõustumine suure
mudeliga on 85 protsenti. Register vajab otsustusmudeli kaardile kolm
välja juurde: nõustumise sihtmärk (kellega nõustutakse, mitte õigsus),
vahemälu jagamine (aLoRA jah/ei ja selle punktihind) ja kohandatavus
(kas adapterit saab oma andmetega edasi treenida). Granite Switch on
esimene, kus kõik kolm on avalikult kirjas. aLoRA punktihind 1,4–2,3
punkti on hind, mida makstakse selle eest, et otsus ei arvuta vestlust
uuesti; pika vestluse korral on see odav, lühikese korral võib tavaline
LoRA või eraldi otsustusmudel võita.

Uudised: 18.12 hommiku kokkuvõtted kordavad 17.12 release'e (Mistral 5,
Inkling Interaction, EmbeddingGemma for Biomedicine, Muse Realtime
Voice), mis on pakkides 139–141 või järjekorras teemadena 479–480.
Granite Switch 4.1.2 oli ainus katmata kaardivääriline. SenseNova
Realita V1.0 (digitaalne inimene, Apache 2.0 repo, HF kaardil litsents
tühi) järjekorda teemana 500.

## Allikad

- IBM Granite blogi, Granite Switch 4.1.2, 2026-12-17:
  https://huggingface.co/blog/ibm-granite/granite-switch-4-1-2
- Decision adapteri kaart (granitelib-core-r1.0):
  https://huggingface.co/ibm-granite/granitelib-core-r1.0/blob/main/decision/README.md
- Baasi keelte nimekiri teisejärgulisest kokkuvõttest:
  https://www.unite.ai/ibm-releases-modular-granite-switch-4-1-models-in-8b-and-30b-sizes/
