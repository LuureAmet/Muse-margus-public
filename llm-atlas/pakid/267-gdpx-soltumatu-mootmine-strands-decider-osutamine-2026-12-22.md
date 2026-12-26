# Pakk 267 — GDPx sõltumatu mõõtmine ja Strands Decider v2 osutamine

Valmis 2026-12-22 03:27 EET run. Uudiste kontroll: 21.–22.12 lipulaevad
(Claude 5.6, GPT-Ada, GPT-6.2 Cyber, Voxtral 3.1) on pakkides 253–266.
Katmata jäid kaks asja, mis ei ole uued mudelid, vaid uued tõendid
olemasolevate kohta: SemiAnalysis GDPx sõltumatu mõõdupuu tulemused
21.12 (33 konfiguratsiooni) ja AWS Strands Decider v2 nullõppe
eraldusretseptid 21.12 — otsustusmudel osutab, ei kirjuta. Grok 4.8
ikka ilmumata: dokumentatsioonis Grok 4.7, mudeli ID ja hind puuduvad.

## 1. GDPx: sõltumatu mõõdupuu kaart

| Väli | Väärtus |
|---|---|
| Nimi | GDPx v1.0, SemiAnalysis agentne mõõdupuu |
| Firma/labor | SemiAnalysis (USA uurimisfirma), mitte mudeli tootja |
| Release | tulemused 21.12.2026, edetabel loetav gdpx.semianalysis.com |
| Tüüp | hindamisvahend, mitte mudel |
| Meetod | 206 pikka ülesannet 11 valdkonnas (kiibidisain, küber, bioloogia, AI-uuring jm), iga mudel oma koodiharnessis, 3 katset, valdkonnad võrdse kaaluga, skoor = läbitud ülesannete osakaal protsentides |
| Loendus | 33 mudelikonfiguratsiooni avaldatud tulemusega 22.12 seisuga (BenchLeader loendus SemiAnalysisi edetabelist, tunnikaupa uuesti loetud) |
| Juurdepääs | edetabel avalik; ülesannete tekst avaldamata |
| Eesti keel | valdkondade seas nimetamata; eesti ülesannet ei ole teada |
| Silt | Fakt (SemiAnalysisi mõõtmine, teisejärguline loendus BenchLeaderist) |

**Fakt:** tipp on kahe labori vahel ja vahe on mõõtmisvea sees.
Claude Opus 5.6 (max) 33,7 protsenti, GPT-Ada (persistent) 33,6,
arvutusena vahe 0,1 punkti. Järgmised: GPT-6.3 Astra 29,3, Claude
Sonnet 5.6 22,1, GPT-6.2 Astra 19,3, Claude Fable 5.2 16,4, Claude
Opus 5.5 11,9. SemiAnalysisi enda sõnul ei ole ükski labor peale
OpenAI ja Anthropicu Opus 5.5 taset ületanud.

**Fakt:** kasv kahe kuuga on suur ja mõõdetud samal mõõdupuul.
Novembri alguses juhtis Opus 5.5 skooriga 11,9. Opus 5.6 33,7 on
arvutusena +21,8 punkti ja 2,83x. Fable 5.2 16,4 vastu arvutusena
2,05x. Sonnet 5.6 22,1 ületab eelmise lipulaeva Opus 5.5 arvutusena
+10,2 punktiga — keskmine aste on nüüd eilsest tipust ees.

**Fakt:** hind ülesande kohta liigub skoorist vastassuunas. Opus 5.6
48,36 USD ülesanne, Fable 5.2 88,15, Opus 5.5 51,87, Sonnet 5.6
28,27, GPT-6.3 Astra 117,89 (SemiAnalysisi arvud kajastuse kaudu).
Arvutusena on Opus 5.6 Fable'ist 45,1 protsenti odavam ülesande
kohta ja Astra'st 59,0 protsenti odavam, skoor samal ajal kõrgem.
GPT-Ada hinda ei ole, sest avalikku API-t ei ole (pakk 253).

**Fakt:** koondskoor peidab vastassuunalised tugevused. Opus 5.6
juhib tarkvaratehnikas 60,0 ja kiibidisainis 61,0; GPT-Ada samades
28,9 ja 37,1. Ada on tugev kvantkaubanduses 76,1, riistvaradisainis
56,1 ja materjaliteaduses. Sonnet 5.6 tarkvaratehnika 66,7 on
kõrgeim nimetatud rida, kuigi koondskoor on neljas.

**Fakt:** keeldumine on skoori osa ja mõõtja ütleb selle välja.
SemiAnalysis hindab, et GPT-Ada kiibidisaini 37,1 on alla surutud
liiga rangete küberkaitseliste keeldumistega ja ilma keeldumisteta
oleks üle 50. See on mõõtja hinnang, mitte mõõtmine. Sama nähtus
pakis 263: RemoteExploitBench 100 vs 0 oli poliitika, mitte oskus.

**Fakt:** avatud ja väiksemad mudelid on tabeli alumises osas.
Qwen4 Max 7,4, DeepSeek V4.1 Flash 1214 6,5, Kimi K3.1 Pro 6,3,
MiniMax M4 5,3, Ergo 1.0 5,1, Grok 4.7 3,9, GLM 5.3 2,8, Inkling 2,3,
Muse Spark Open 1,7 (koht 33/33). Arvutusena on tipu ja parima
mitte-OpenAI/Anthropicu rea vahe 33,7 - 10,9 (Gemini 4 Carbon)
= 22,8 punkti.

**Tõenäoline:** GDPx väärtus atlasesse on meetod, mitte järjestus.
Iga mudel jookseb oma harnessis, seega mõõdetakse mudel + harness +
keeldumispoliitika koos. Register vajab iga skoori kõrvale harnessi,
pingutustaseme (max/persistent/high), katsete arvu ja hinna
ülesande kohta; ilma nendeta ei ole 33,7 ja 33,6 vahe tähenduslik.

## 2. Strands Decider v2: osutamine kirjutamise asemel

Mudel ise on pakis 187 (viis Apache 2.0 Gemma 4 checkpointi).
Uus on 21.12 retsept: samad kaalud, ilma lisatreeninguta, eraldavad
täpse tekstiosa, lehekülje kasti ja foto objekti ainult `choice` ja
`noul` küsimustega. Mudel ei kirjuta ühtegi vastust.

| Väli | Väärtus |
|---|---|
| Nimi | Strands Decider v2 eraldusretseptid (tekstiosad, OCR lehekülje kastid, foto kastid) |
| Firma/labor | AWS Strands Agents (Strands Labs), USA |
| Release | blogi ja retseptid repos 21.12.2026, HF playground samal päeval |
| Tüüp | kasutusretsept olemasolevale otsustusmudelile, mitte uus mudel |
| Arhitektuur | valikud ehitatakse sisendist: dokumendi read ja osad, OCR read kastidega, foto puhul 51 positsiooni serva kohta skaalal 0–1000 |
| Parameetrid | 26B kokku, 4B aktiivne (26B-A4B) põhireal; viis suurust E2B–31B |
| Juurdepääs/litsents | kaalud Apache 2.0 (pakk 187), retseptid repos, playground HF-il; 26B-A4B vajab üht 80 GB GPU-d |
| Äpid/kasutused | lepingute väljade esiletõstmine, vormide kastid skaneeringul, fotode sõelumine; järgmine samm ekraaniklõpsud |
| Huvitav omadus | vastus on alati sisendi täpne alamstring või OCR-i leitud kast; ümbersõnastamine ja väljamõtlemine on konstruktsiooniga välistatud |
| Staatus | elus, nullõppe tulemused tootja mõõtmisel |
| Eesti keel | nimetamata; retsept küsib välja tavalistes sõnades, eesti katse puudub |
| Silt | Fakt (tootja blogi algallikana), skoorid tootja mõõtmisel |

**Fakt:** tekstieraldus kolmes päringus: kas väli on olemas (`noul`),
millisel real (`choice` ridade seas), millised sõnad real (`choice`
rea osade seas). Vastus tuleb koos nihetega, tekst on täpselt
`document[start:end]`. Choice piir on 255 valikut, pikk dokument
jookseb voorudes. Kõik väljad jagavad üht kodeeritud olekut.

**Fakt:** skoorid tootja mõõtmisel, valikute disain valitud samadel
küsimustel, seega autorid ise hoiatavad optimismi eest. Tekst:
1100 küsimust kuuest avalikust komplektist, neist 334 küsivad välja,
mida dokumendis ei ole (arvutusena 30,4 protsenti). Keskmine token
F1: E2B 66,8, E4B 69,5, 12B 77,8, 26B-A4B 81,9, 31B 79,8. Äriline
eraldusspetsialist Drex Max Locate avaldab samadel komplektidel
81,5 oma valimil; arvutusena vahe +0,4 punkti, aga valimid erinevad,
seega suund, mitte kontrollitud järjestus. Aeg 0,29–1,55 s küsimus.

**Fakt:** lehekülje kastid on nõrgem koht. ExtractBench 200 välja
(150 täidetud, 50 tühja): 26B-A4B 75,5, 31B 79,0, Drex Max Box 84,1,
VGSE-32B 64,1 protsenti õigeid IoU 0,5 juures. IoU 0,75 juures langeb
31B täidetud väljade skoor 42,0 peale. Teine päring (väärtus sildi
kõrvalt eraldi) annab +3,3 punkti. Kast on ainult nii hea kui OCR.

**Fakt:** foto kastid nelja servaküsimusega: 480 RefCOCO fraasi,
IoU 0,5. Üks päring: 26B-A4B 75,4, 31B 78,8. Teine valikupäring
(`--pick`, kuni 17 kandidaatkasti) tõstab 80,2 ja 80,4 peale;
E2B juures maksab valik -2,3 punkti. Kohaloleku küsimus eraldi:
tasakaalustatud täpsus 94,6 protsenti 180 fraasil. Serva samm on
20 ühikut 1000 peal, seega serv võib olla 1 protsent pildist mööda.

**Fakt:** piirid on blogis ausalt kirjas. Skoor ei ole kalibreeritud:
see on ühe valiku osakaal pakutute seas ja võib olla kõrge ka siis,
kui õiget valikut ei pakutud. Üks fraas annab ühe kasti, mitte
kõiki objekte. Mitmerealine väli (aadress, tabel) vajab retsepti
kohandamist. Väikesed mudelid piltidel alla poole tabamustest.

**Tõenäoline:** osutamine on eralduse õige vorm ja kirjutamine on
vale vorm, kui tõend peab olema allikas ise. Sama vahetus nagu
pakis 259 (otsus millal rääkida) ja pakis 187 (otsustusmudel):
mudel valib pakutute seast, seega viga on vale valik, mitte
väljamõeldud tekst. Eesti nurk: eesti leping ja arve on hea katse,
sest käändevorm ei lase mudelil vastust ümber sõnastada — kas
osutamine kaotab eesti keele tokenimaksu mõju eralduses, on
mõõtmata ja läheb järjekorda.

## 3. Koos: tõend enne väidet

**Teooria:** mõlemad asjad liigutavad detsembri kaarti samas suunas:
väide ilma tõendita kaotab väärtust. GDPx mõõdab mudelit võõra
mõõdupuuga oma harnessis ja ütleb keeldumise hinna välja; Decider
retsept teeb vastuse allika osaks, nii et kontroll on vaatamine,
mitte uskumine. Register vajab kahte välja juurde: skoori kõrvale
harness + pingutustase + hind ülesande kohta, ja eralduse kõrvale
vastuse vorm (kirjutatud / osutatud / OCR-i kast) koos nihetega.

Loendus meetodiga: 2 katmata asja (1 mõõdupuu, 1 retsept), uusi
mudeleid 0, GDPx konfiguratsioone 33, Decider suurusi 5, kaalud
avatud 1/2 (Decider jah, GDPx ülesanded ei), sõltumatu skoor 1/2
(GDPx SemiAnalysis, Decider tootja), eesti keel 0/2 mõõdetud.

Uudised: uut katmata lipulaeva 22.12 hommikul ei ilmunud. Grok Bot
Slacki meeskonnakaaslase režiim ja NVIDIA + SpaceXSI liitumine
Frontier Model Forumiga on äpi ja organisatsiooni uudised ilma
uue mudelita, järjekorda ei lähe. Grok 4.8 ikka ilmumata.

## Allikad

- Strands Agents blogi 21.12.2026: https://strandsagents.com/blog/strands-decider-point-dont-write/
- GDPx edetabel: https://gdpx.semianalysis.com
- BenchLeader GDPx loendus 22.12.2026: https://www.benchleader.com/benchmarks/gdpx
- GDPx tulemuste kajastus: https://aimodeldb.com/news/a17ed07a-45d8-447e-84af-be5723e30b2c
- GDPx Ada kajastus: https://ai-tracker.rootstudio.io/news/2026-12-21-semianalysis-gdpx-gpt-ada
- Uudiste kontroll: https://frontierframes.akhq.dev/day/2026-12-22
- Grok 4.8 seis: https://grokmag.com/news/grok-4-8-next-week/
