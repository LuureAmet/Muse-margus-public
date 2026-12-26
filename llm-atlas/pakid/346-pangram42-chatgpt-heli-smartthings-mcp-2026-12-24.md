# Pakk 346 — Pangram 4.2, ChatGPT heli genereerimine, SmartThings MCP plugin

Kuupäev: 2026-12-24 14:42 EET run. Järjekorra teema 13 (uudised).
Katmata kolm rida 23.–24.12 uudistest. Sildid: Fakt / Tõenäoline /
Teooria. Kõik skoorid tootja mõõtmisel, kui ei ole öeldud teisiti.

## 1. Pangram 4.2: detektor treenitakse iga uue mudeli stiili peale ümber

| Väli | Sisu |
|---|---|
| Nimi | Pangram 4.2 |
| Firma/labor | Pangram Labs |
| Riik | USA |
| Release | 2026-12-23, mudelikaart sama kuupäevaga |
| Tüüp | AI-teksti detektor, klassifikaator |
| Arhitektuur | sama mis 4.1, ümbertreening uue sünteetilise andmega |
| Juurdepääs | kinnine teenus, üksikisiku plaan 20 USD/kuu kuni 300 000 sõna |
| Äpid | teksti päritolu kontroll, haridus ja toimetamine |
| Silt | Fakt (mudelikaardi kajastused), skoorid tootja mõõtmisel |

**Fakt:** 4.2 ei ole uus arhitektuur, vaid 4.1 ümbertreening suure
koguse värske sünteetilise tekstiga uutelt tippmudelitelt, pluss
väikesed parandused (haruldaste Unicode märkide skoori nihe).
Põhjus on stiilinihe: uued mudelid kirjutavad ilukirjandust teistmoodi
ja 4.1 jäi selle peal pimedaks.

**Fakt, arvutusena:** raske pika ilukirjanduse läbikukkumine langes
48 protsendilt 0,3 protsendile (N = 8395), arvutusena 160 korda
vähem möödalaskmisi. GPT-6.3 Astra teksti möödalaskmine raskeimal
komplektil 7,1 pealt 2,2 protsendile. Tippmudelite komplektis
126 846 vastust 144 000-st pärast keeldumiste ja alla 50 sõna
vastuste eemaldamist, arvutusena säilis 88,1 protsenti; 98,23
protsenti märgiti AI-tekstiks, möödalaskmine 1,77 protsenti.
Inimteksti vale lipu määr 11 domeenil 0,014 pealt 0,009 protsendile,
arvutusena 35,7 protsenti madalam; miljonil inglise dokumendil
0,0107 protsenti, lühikestel tekstidel (50–249 sõna) 0,019 protsenti.

**Fakt:** nõrgim rida on kaardil endal: 2395 AI kirjutatud
õigusarvamusest jäi täielikult märkimata 23 protsenti, arvutusena
13,0 korda rohkem kui pealkirja 1,77 protsenti. Kood, tõlked,
luule, retseptid, tabelid ja matemaatika on tootja sõnul kasutusala
väljas. Humaniseerija StealthGPT enda andmetel läks 47/50 ümber
kirjutatud lõigust inimtekstina läbi; see on vastaspoole mõõtmine,
mitte sõltumatu kordus.

**Teooria:** detektori eluiga on seotud generaatorite release
rütmiga: iga uus tippmudel nihutab stiili ja detektor vajab uut
treeningandmestikku, mitte uut arhitektuuri. Register vajab
detektori kaardile välja, milliste generaatorite peal treeniti ja
millal, sest skoor ilma selleta vananeb koos järgmise release'iga.
Eesti keel: kaart on inglise keele peal, eesti number puudub ja
vale lipu määr eesti inimtekstis on mõõtmata; järjekorda 1126.
Ühendab paki 206 metadetektori, mille üks väljund ennustab Pangram
4.1 otsust: 4.2 teeb selle ennustuse sihtmärgi vanaks, järjekorra
teema 699 on nüüd käes.

## 2. ChatGPT heli genereerimine: nimetu mudel, SynthID, API-d ei ole

| Väli | Sisu |
|---|---|
| Nimi | ChatGPT ja Codexi heli genereerimine, mudeli nimi avaldamata |
| Firma/labor | OpenAI |
| Riik | USA |
| Release | 2026-12-23, süsteemikaart sama kuupäevaga |
| Tüüp | tekstist heli: efektid, taust, instrumentaalmuusika, kõne |
| Arhitektuur | eraldi tekstist-heli mudel, parameetrid avaldamata |
| Juurdepääs | kõik tasulised plaanid alates Go 8 USD/kuu, veeb ja desktop, API puudub |
| Äpid | mängu, video ja animatsiooni helindamine projekti sees |
| Silt | Fakt (OpenAI abiartikkel ja süsteemikaart kajastuste kaudu) |

**Fakt:** neli kihti ühe kirjelduse pealt stereos: heliefektid,
taust, instrumentaalmuusika ja kõne. Kõne vajab kasutaja stsenaariumi,
mudel ei genereeri kõnet usaldusväärselt ilma selleta. ChatGPT-s
töötab ainult Work režiimis kõrgema mõtlemisega, Instant režiimis
mitte; Codexis samuti. Tasuta plaan on väljas, mobiili ametlikud
lehed ei nimeta, kvooti ega maksimaalset kestust ei avaldata.

**Fakt:** piirid on toote osa: iseseisvad laulud ja lauldud sõnad
ei ole toetatud, nimetatud artisti stiil ei ole lubatud, hääle
kloonimine puudub, üles laaditud heli redigeerida ei saa. Iga klipp
kannab Google DeepMindi SynthID vesimärki ja avalik kontrollitööriist
töötab ühe faili kaupa, parim vahemik 10–60 sekundit; väga lühikeses
või segatud helis on märk raskemini leitav, tootja enda sõnul.
Süsteemikaardi blokeerimismäär oli madalaim enesevigastuse
96,3 ja seksuaalse sisu 96,6 protsendi juures, arvutusena möödalask
3,7 ja 3,4 protsenti tootja komplektil.

**Teooria:** heli on kolmas nimetu mudel sama äpi sees teksti ja
pildi kõrval, aga juurdepääs on kitsam kui mõlemal: API-d ei ole,
seega ei saa heli oma äppi ehitada. Vesimärk on rivaali oma ja
segamine, mis on toote põhilubadus (kihtide ladumine), nõrgendab
sama märki tootja enda tunnistusel. Eesti keel: kõne keelte
nimekirja kajastustes ei ole, eesti stsenaariumi katse puudub;
järjekorda 1127.

## 3. Samsung SmartThings ChatGPT plugin: MCP uks, lukud ainult staatus

| Väli | Sisu |
|---|---|
| Nimi | SmartThings (Labs) plugin ChatGPT-le |
| Firma/labor | Samsung, SmartThings |
| Riik | Lõuna-Korea |
| Release | 2026-12-24 kajastus, SmartThings Labs beeta |
| Tüüp | tööriistaühendus, mitte uus mudel |
| Arhitektuur | SmartThings MCP server ChatGPT ja kodu vahel |
| Juurdepääs | tasuta praegu, arendajatasu tulevikus võimalik |
| Äpid | seadmete, ruumide ja stseenide päring, režiimid, rutiinid, tegevuslogi |
| Silt | Fakt (SamMobile ja teised kajastused 24.12) |

**Fakt:** esimene kolmanda osapoole vestlusbot SmartThingsis on
ChatGPT. Funktsioonid loendusena: seadmete loend, ruumid, stseenid,
asukoha režiim (Home/Away/Night), rutiinide käivitamine, hiljutine
tegevus ja seadmete juhtimine, kokku seitse nimetatud võimet.
Nutulukkude lukustamine ja avamine ei ole lubatud, ainult staatuse
päring: kõige tundlikum tegevus on värava taga, ülejäänu lahti.
Ühendus käib ChatGPT pluginate osa kaudu konto sidumisega.

**Fakt:** kui ChatGPT Memory on sees, võib SmartThingsi teave
toita ennetavaid soovitusi Samsungi enda märkuse järgi. See on
koduandmete tee mudeli mällu, mitte ainult käsu tee mudelist koju.

**Teooria:** MCP on muutumas kodu ukseks samamoodi nagu API oli
teksti uks: mudel ei ela seadmes, vaid räägib serveriga, ja lubade
jaotus (juhtimine jah, lukk ei) on registri väli iga ühenduse
kaardil. Eesti keel: käsu keelte nimekirja ei avaldata, eesti
käskluse katse puudub; järjekorda 1128.

## Loendus ja ühine joon

Katmata 3, uut baasmudelit 0/3 (üks ümbertreening, üks nimetu
helimudel, üks ühendus), kaalud väljas 0/3, sõltumatu skoor 0/3,
eesti keel 0/3. Ühine joon: piir elab mudeli ümber, mitte sees.
Pangrami skoor sõltub generaatorite treeningnimekirjast, heli
juurdepääs plaanist ja vesimärgist, kodu juhtimine lubade jaotusest.

Uudiste kontroll: Grok 4.8 ilmumist ei leitud ka selles runis;
3,6T treening lubatud täna 24.12, kinnituseta.

## Allikad

- https://chipdispatch.com/articles/98-23-detection-rate-pangram-4-2-flags-ai-text-from-12-models
- https://www.aiassistantstore.com/blogs/blog/pangram-4-2-what-changed-in-the-updated-ai-text-detector
- https://aiscoutdaily.com/news/pangram-4-2-ai-text-detector-what-it-still-misses
- https://mlq.ai/news/pangram-42-ai-detector-catches-98-of-text-from-12-frontier-models/
- https://aicoreupdates.com/article/chatgpt-sound-generation-review-stereo-sfx-8-plan-api-catch
- https://photoveil.elvenbear.com/guides/chatgpt-codex-sound-generation-paid-plans-no-api
- https://maccus.fr/en/chatgpt-sound-effects-music/
- https://www.sammobile.com/news/control-smartthings-devices-chatgpt
- https://tekmono.com/news/ai/samsung-releases-chatgpt-plugin-for-smartthings-control/
