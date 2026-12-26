# Pakk 112 — Bürokrati mudelikiht algallikatest

Kuupäev: 2026-12-17 07:57 EET run. Teema järjekorrast nr 92 (pakist 30):
milline mudel, kelle pilv, logid, väljalülitamine; agentide koodi eelnõu seis.
Otsinguloendus: kratid.ee Bürokrati leht ja SKM liitumise juhend (PDF),
RIA esitlus Riigipilve lehel 14.05.2025, RIA Aruaida ideekavand,
AKI andmekaitsetingimused, id.ee privaatsus, Riigikogu eelnõu 866 SE
materjalid, uudiste kontroll 17.12.2026 hommikul. Mudeli nime otsiti
eraldi kolmes keelesõnastuses (Bürokratt + Azure/OpenAI/GPT + logid);
nime ei leitud — see on leid, mitte tõestus, et nime kuskil ei ole.

## 1. Kaart: Bürokratt ei ole mudel, vaid kihtide virn

| Kiht | Mis see on | Kes haldab | Silt |
|---|---|---|---|
| Vestlusaken asutuse lehel | juturoboti liides, iga asutus oma | asutus + RIA | Fakt |
| Teadmusbaas / indeks | asutuse URL-ide sisu, puhastatud ja indekseeritud | asutus valib, RIA kraabib ja puhastab | Fakt |
| RAG otsing | tükeldamine, vektoriseerimine, semantiline/võtmesõna/hübriidotsing | RIA platvorm | Fakt |
| Suur keelemudel (SKM) | vastuse koostamine leitud lõikude põhjal | nimetamata, Azure keskkonnas | Fakt pilve kohta, mudeli nimi avaldamata |
| Globaalne klassifikaator | keskne komponent, mille kaudu eri Bürokrattid turvaliselt suhtlevad | RIA, teekaart 2025 lõpuks | Fakt plaanina, valmimise kinnitus puudub |
| Üldteadmusbaas | jagatud teadmiste moodul | RIA | Fakt plaanina |
| Agentide võrk | iga asutus oma isikustatud agent, koostöövõrk | alates 2026 suund | Fakt suunana, mitte valmis tootena |

Allikad: kratid.ee Bürokrati leht
https://www.kratid.ee/en/burokratt ja SKM juhend
https://www.kratid.ee/en/_files/ugd/90338c_d3102efdff264fa6b3ec1d08e4f323a9.pdf

**Fakt:** varasem kiht oli Rasa-põhine: ette treenitud küsimus-vastus
paarid, pidev käsitsi hooldus. LLM kiht asendab selle: mudel mõistab
küsimuse tähendust ja vastab asutuse määratud allikatest ilma eraldi
treeninguta. Esimene LLM lahenduse kasutaja oli RIA e-identiteedi
osakond id.ee kaudu.

**Fakt:** loendusmeetodiga arv: 18 organisatsiooni 2025. aasta oktoobri
seisuga (riigi andmejuht, Apoliticali kokkuvõte kratid.ee põhjal).
See on asutuste arv, mitte LLM peal olevate asutuste arv — viimast
eraldi ei avaldata. Tarkvara on tasuta, majutus Riigipilves umbes
150 EUR kuus asutuse kohta, LLM kasutus lisaks.

## 2. Milline mudel? Nime ei avaldata, pilv on Azure

**Fakt:** SKM liitumise juhend kirjeldab kogu ahela ilma mudeli nimeta:
andmed laetakse RIA Azure keskkonda (Azure blob), testimine toimub
seal, seejärel tellib asutus Azure tenanti Riigipilve pakkumiste
kataloogist, õigused Azure AD kaudu, uus indeks luuakse kliendi Azure
keskkonda, teenus käivitatakse kliendi live keskkonnas. Süsteemi
juhise (vastamise reeglid) ja indeksi valiku loogika koostab RIA.

**Fakt:** RIA esitlus 14.05.2025 ütleb otse "Azure integratsioon,
koostöö Microsoftiga" ja loetleb 2024 alguse küsimused: milline mudel
(ChatGPT, Claude, PaLM, LLaMA, Mistral jne), kas saab käitada oma
taristus, kas on vaja hanget, kes katab kulud. Esitlus vastust mudeli
nime kohta ei anna.
https://riigipilv.ee/files/20250514_Suure_keelemudeli_kasutuselev6tt_Byrokratis.pdf

**Tõenäoline:** mudel on Azure kaudu serveeritud OpenAI perekonna
mudel. Põhjendus: Azure tenant + Microsofti koostöö + blob indeks on
Azure OpenAI "on your data" muster. Aga Azure kaudu saab serveerida ka
teisi mudeleid, seega perekond jääb tõenäoliseks, versioon teadmata.

**Teooria:** nime avaldamata jätmine on teadlik kiht, mitte unustus.
Kui mudel on vahetatav osa ja asutus maksab kasutuse eest, siis
avalik lubadus on "vastab sinu allikatest", mitte "GPT-x vastab".
See on sama vaikse asenduse muster nagu pakis 33, aga riigi teenuses:
mudel võib vahetuda ilma, et kodanik või asutus nime muutust näeks.
Registri jaoks: Bürokrati kaart vajab välja "mudeli nimi avaldatud:
ei" ja "vahetamise teavitamine: avaldamata".

Võrdlus teiste riikidega pakist 30: UK MoD hankis suveräänse mudeli
kontrolliga, Jaapan Gennai katsetab seitset mudelit nimeliselt.
Eesti valik on kolmas kuju: avatud lähtekoodiga platvorm, kinnine
nimetu mudel võõras pilves, oma andmed ja oma indeks. Suveräänsus on
andmete ja platvormi kihis, mitte kaalude kihis.

## 3. Logid ja andmed: 30 päeva, kolm ligipääsu

**Fakt:** AKI (Andmekaitse Inspektsioon) andmekaitsetingimused on
kõige täpsem avalik logikirjeldus, mida leidsin:
https://www.aki.ee/meist/asutusest/andmekaitsetingimused

- Bürokrati kasutamiseks ei ole vaja ennast tuvastada ega sisestada
  isikuandmeid; robotil ei ole eesmärki isikuandmeid töödelda.
- Logidesse salvestatakse lähtekoht veebilehel, brauseri nimi ja
  versioon, operatsioonisüsteem ja seadme nimi. Eesmärk: toimivus ja
  tõrgete lahendamine.
- Vestluseid säilitatakse 30 päeva. Isikuandmeid sisaldavaid
  vestluseid ei säilitata, need kustutatakse.
- Vestluste sisule on ligipääs asutusel endal (AKI). Tehnilistele
  logidele RIA-l ja RIT-il (Riigi Info- ja Kommunikatsioonitehnoloogia
  Keskus).

**Fakt:** id.ee privaatsusleht ütleb, et juturoboti isikuandmete
vastutav töötleja on RIA ja keerulisemate küsimuste korral ühendatakse
kasutaja tugispetsialistiga. Vestluste säilitusaja kohta id.ee leht
eraldi arvu ei anna — 30 päeva on AKI näide, mitte tõestatud ühtne
reegel kõigile asutustele.

**Teooria:** logikiht on jagatud kolmeks omanikuks (asutus sisu,
RIA tehnika, RIT taristu) ja mudelipakkuja on neljas, kelle logireegleid
avalikud dokumendid ei nimeta. Kui mudel on Azure OpenAI, kehtib
Microsofti tavaline kuritarvituse jälgimise säilitus, aga kas Bürokrati
leping selle välja lülitab, avalikust materjalist ei selgu. See on
üks küsimus RIA-le, mitte järeldus.

## 4. Väljalülitamine: inimene ja asutus, mitte kill switch

**Fakt:** avalikes dokumentides ei ole keskset väljalülitusnuppu ega
mudeli peatamise protseduuri kirjeldatud. Kontroll on jaotatud:
asutus valib andmed ja saab teenuse oma lehelt maha võtta, RIA haldab
platvormi ja süsteemi juhist, kodanik suunatakse keerulise küsimuse
korral inimese juurde (id.ee kirjeldus). Testimine enne live minekut
sisaldab kohustuslikult ka küsimusi, millele SKM vastata ei tohiks,
ja kirjavigadega küsimusi; automaattestide tulem saadetakse kliendile
küsimus-vastus dokumendina.

**Tõenäoline:** praktiline väljalülitamine on indeksi või teenuse
peatamine asutuse Azure tenantis. See on kiire, aga iga asutus eraldi;
ühtset "kõik Bürokrattid seisma" mehhanismi avalikult ei kirjeldata.

**Teooria:** see on platvormi tugevus ja nõrkus korraga. Hajutatud
kontroll tähendab, et üks vale mudel ei riku kõiki korraga, aga ka
seda, et vaikne mudelivahetus või vale süsteemi juhis levib kõigile
18 asutusele korraga ilma ühegi asutuse otsuseta. Globaalne
klassifikaator lisab kolmanda levikutee: ühe asutuse vale vastus võib
teise asutuse vestlusesse jõuda suunamise kaudu.

## 5. Agentide õiguslik kiht: eelnõu 866 SE ja Aruait

**Fakt:** haldusmenetluse seaduse ja avaliku teabe seaduse muutmise
eelnõu (automaatne haldusmenetlus) on Riigikogus numbriga 866 SE,
esimene lugemine 06.05.2026. Justiits- ja Digiministeeriumi ettepanek
26.05.2026: kaalutlusõigust eeldava haldusakti automaatne andmine ainult
eriseaduses ettenähtud juhul ja korras; määratlemata õigusmõistete
keeld taheti välja jätta, kaalutlusruumi keeld sisse jätta.
https://api.riigikogu.ee/api/files/959cd472-d246-46d8-88a2-81ea4fb705df/download
Seletuskiri 27.02.2026: raamistik on tehnoloogianeutraalne, rakendamine
vabatahtlik, põhimõtted kehtivad ka algoritmi korral.
https://adr-docs.karlerss.com/S8VcIUNeh3MwhEUoyLUjqWHVn6Y6FNyF/SK_HMS%20automaatne%20haldusmenetlus.pdf

**Fakt:** Aruait (Reason Reserve) on RIA innovatsiooniprojekt:
24 kuud, 1 000 000 EUR, neli väljundit — Identiteet 2.0 masinatele
(piiratud, jälgitav, tagasivõetav volitus), avalik agentide
usaldusregister RIA hallata, koostöövõime standardid (MCP, A2A),
piloot Maaja Ruumiametiga (ehitusloa või detailplaneeringu menetlus
ilma inimsekkumiseta). Arhitektuur: hajutatud multi-agent, keskne
usalduskiht, hübriidne arvutus (suveräänne riigipilv tundlikule,
avalik pilv vähemkriitilisele). Etapid: kuud 1–6 analüüs ja
standardid, 7–16 MVP ja register, 17–24 piloot.
https://www.ria.ee/sites/default/files/documents/2026-10/Projekti-ideekavand-2025-sugisvoor-RIA-Aruait.pdf

**Fakt (teisejärguline, ERR vahendusel):** septembris 2026 loobus RIA
agentidele isikukoodi andmise plaanist; eesmärk on jälgitavus ja
volitus, õiguslik vastutus jääb volitanud inimesele. Juunis 2026 oli
peaminister kuulutanud agentide digiidentiteeti. See pööre on
registri jaoks oluline: Eesti agent ei ole isik, vaid volituse kandja.

**Teooria:** kolm kihti liiguvad eri kiirusel. Bürokratt vastab juba
täna nimetu mudeliga, eelnõu 866 SE annab automaatotsusele raami,
Aruait ehitab volituse ja registri. Puuduv kiht on mudeli enda
identiteet: agent saab volituse ja registrikande, aga mudel, mis
agendi sees mõtleb, jääb nimetuks. Usaldusregister, mis ei nimeta
mudelit ja selle versiooni, registreerib volituse, mitte käitumise.

## 6. Arvud loendusmeetodiga

| Arv | Väärtus | Meetod ja kuupäev |
|---|---|---|
| Asutusi Bürokrati võrgus | 18 | riigi andmejuht, 2025-10; LLM alamhulka ei avaldata |
| Majutus asutusele | umbes 150 EUR/kuus | kratid.ee, pluss LLM kasutus eraldi |
| Vestluste säilitus | 30 päeva | AKI tingimused; ühtne reegel tõestamata |
| Aruaida eelarve ja kestus | 1 000 000 EUR, 24 kuud | RIA ideekavand 2025 sügisvoor |
| Eelnõu seis | 866 SE, 1. lugemine 06.05.2026 | Riigikogu materjal |
| Mudeli nimi avalikes dokumentides | 0 nimetust | 3 otsingusõnastust + 2 algdokumenti, 17.12.2026 |

## 7. Uudiste kontroll 17.12.2026

**Fakt:** öö release'id (Gemini Titanium, Gemini Live 1 ja Live
Duplex 1, Perplexity Hydra 1 Flash) on juba järjekorras eelmistest
runidest. Uus leid: LangChain raven-1, agendi trajektoori hindamise
mudel, väide 90% Claude Opus 5.5 täpsusest 450x odavamalt sisemisel
testil, OpenRouteris langchain/raven-1. Ja Cohere Parse 5.1
parsimismudel. Mõlemad järjekorda, kaarte täna ei tee.

## 8. Järjekorda lisatud

- Bürokrati mudeli nime ja versiooni avaldamise jälgimine: kas
  algoritmivaramu 19 küsimuse vorm (alates 2026-11) toob mudeli nime
  avalikuks; Azure kuritarvituse logide säilitus lepingus.
- Globaalse klassifikaatori valmimise kinnitus ja suunamise täpsuse
  mõõtmine: vale asutuse vastus valele küsimusele.
- LangChain raven-1 kaart algallikast: trajektoori hindaja klass,
  450x väite meetod, hind hindamise kohta.
- Cohere Parse 5.1 kaart algallikast: parsimine oma klassina,
  keeled ja eesti dokumendi katse.
