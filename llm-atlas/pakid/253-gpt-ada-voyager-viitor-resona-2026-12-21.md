# Pakk 253 — GPT-Ada Voyageri väravas ja ViiTor-Resona 30 minuti heli

Kuupäev: 2026-12-21 16:57 EET. Järjekorra teema 13
(uued huvitava omadusega mudelid viimase aja uudistest).
Kaks 21.12.2026 katmata release'i: OpenAI esimene
Voyageri mudel, mida avalikkusele ei anta, ja Hiina
multimodaalne heli loomise ja muutmise mudel.
Sildid: Fakt / Tõenäoline / Teooria.

## Kaardid

| Väli | GPT-Ada | ViiTor-Resona |
|---|---|---|
| Tegija / riik | OpenAI, USA | Yunshang Qulü (ViiTor), Hiina |
| Release | 21.12.2026 Voyager programmis, avalikku release'i ei ole | 21.12.2026, tootja leht ja Hiina meedia teade |
| Tüüp | lipulaeva reasoning/agentmudel, kiibidisain, kernelid, robootika, teadus | multimodaalne heli: video+tekst sisse, dialoog, muusika ja heliefektid välja |
| Parameetrid / kontekst | avaldamata | avaldamata; video kuni 30 minutit |
| Juurdepääs | ainult kutsega partnerid kasutusjuhtumi kaupa, Codex/API/partnerplatvormid; kaale ei ole | tootja loomisleht; API ja hind ametlikul lehel nimetamata, kaale ei ole |
| Hind | avaldamata; teadete järgi tasuline, võimalik tulujagamine | avaldamata; ümberdubleerimise arvutuskulu väidetavalt umbes 1 protsent video suurmudelitest |
| Keeled | nimetamata, eesti keel nimetamata | mitmekeelne dubleerimine nimetatud, keelte nimekirja ei ole, eesti keel nimetamata |
| Huvitav omadus | mudel, mis ei jõua avalikku API-sse, aga jõuab partnerite kiibi- ja kernelitöösse | olemasoleva video heli kohalik muutmine: üks repliik, aktsent või muusika, ülejäänu puutumata |
| Staatus | elus väravas; Preparedness: küber Critical, bio/keemia ja enesearendus High | elus tootena; sõltumatut mõõtmist ei ole |

Allikad: https://finance.biggo.com/news/a715e131-a1ed-4d6a-af8c-a943462f465c
ja https://thecircuitry.to/article/openai-launches-voyager-gated-access-to-gpt-ada
ja https://openloopnews.com/news/openai-voyager-gpt-ada-select-partners/
ja https://openai.com/index/gpt-ada-physics/
ja https://www.viitor.com/models/resona
ja https://aitvhot.top/story/cd3490b1-8bcc-4286-b2cd-f2e000336333?lang=en
(kõik loetud 2026-12-21).

## 1. GPT-Ada: release ilma avalikkuseta

**Fakt:** Voyager ei ole toote turuletoomine, vaid
värav: OpenAI valib ettevõtted ja uurimisorganisatsioonid
kasutusjuhtumi järgi, töötab nendega koos ja võib
partneri jaoks katseid ise jooksutada. GPT-Ada on
programmi esimene mudel, nimetatud Ada Lovelace'i
järgi. Avalik lipulaev jääb GPT-6.3 Astra; Ada
võimeid lubatakse hiljem laiemalt saadaolevatesse
mudelitesse tuua, kuupäeva ei ole.

**Fakt:** nimetatud varajasi partnereid on loendusel
7: AMD, Shopify, Epic Games, Higgsfield, Diode
Computers, Mazda ja Datadog. Tsitaatidega on neist
5 esimesed; Mazda ja Datadog on teadetes nimetatud
ilma tsitaadita. Loendusmeetod: nimed kahe sõltumatu
teate pealt kokku, kordused eemaldatud.

**Fakt:** kiibitestis disainis Ada kirjalikust
spetsifikatsioonist 64-bitise RISC-V tuuma fikseeritud
pindala piires. Maksimaalsel reasoning-tasemel läbis
kõik kolm kriteeriumi ja võitis referentsi igal
peidetud töökoormusel 90 protsenti disainidest;
läbinud disainide hinnatud läbilase oli keskmiselt
5,0x referents, GPT-6.3 Astra 2,1x ja GPT-6.2 Astra
1,6x vastu. Arvutusena on Ada eelis Astra ees
5,0/2,1 = 2,38x. SemiAnalysis GDPx kiibiosa skoor
persistent-režiimis 37,1 vastu Claude Fable 5.2
15,6, arvutusena samuti 2,38x. Kaks eri mõõdupuud,
sama suhe — kokkusattumus, mitte kinnitus, sest
mõlemad numbrid on tootja esitatud.

**Fakt:** kerneli optimeerimises väidab OpenAI
SemiAnalysisi valideeritud benchmarkidele viidates,
et Ada kood võiks sama liikluse juures vähendada
100 miljoni USD riistvaraarve 28 miljoni peale,
arvutusena 72 protsenti vähem, sõltuvalt sihtkiirusest.
Üks insener ehitas umbes 70 samaaegse Ada agendiga
kahe päevaga JavaScripti mootori, mis läbib üle
98 protsendi vastavustestidest. Füüsikud kasutasid
Adat kahe preprinti juures: lihtsaim kiireneva
universumi mudel M-teoorias ja Standardmudeli
simuleerimine ajas. Kõik on tootja või partnerite
väited; sõltumatut avalikku testi ei ole, sest
mudel ei ole avalikult kättesaadav.

**Teooria:** Voyager pöörab staged release'i
loogika ümber. GPT-2 ajal (pakk E) oli küsimus,
kas kaalud üldse välja anda; nüüd on küsimus, kes
saab mudeli enne avalikkust ja millise töö jaoks.
Juurdepääs ei ole enam jah/ei, vaid kasutusjuhtumi
kaupa antud luba koos koostööga. Register vajab
juurdepääsu väljale värava liiki (avalik API /
kutse kasutusjuhtumiga / ainult sisemine) ja
partnerite loendust kuupäevaga, muidu loeb Ada
ja Astra üheks release'iks, kuigi üks on kõigile
ja teine seitsmele nimetatud partnerile.

## 2. ViiTor-Resona: heli muutmine, mitte video uuesti tegemine

**Fakt:** Resona võtab video ja tekstikäskluse ning
loob või muudab dialoogi, taustamuusikat ja
heliefekte nii, et heli sobib pildiga. Kohalik
muutmine on keskne: ühe repliigi ümberkirjutamine,
keele või aktsendi vahetus häält ja emotsiooni
säilitades, muusika asendamine. Sisendvideo pikkus
kuni 30 minutit. Tootja leht ei anna parameetreid,
keelte nimekirja, API-t ega hinda; API ja hinna
kohta viitab leht ametlikule release-infole, mida
lehel endal ei ole.

**Fakt:** ümberdubleerimise arvutuskulu väide on
umbes 1 protsent peavoolu video genereerimise
suurmudelitest, arvutusena 100x odavam. Võrdlusbaas,
video pikkus ja riistvara on nimetamata, seega on
see tootja väide ilma nimetajata — sama muster
nagu kuluväited pakkides 248 ja 243. Sõltumatut
kvaliteedimõõtmist (dubleerimise WER, huulte
sünkroon, kõneleja sarnasus) ei leitud.

**Fakt:** sugupuu on nähtav: sama firma
ViiTorVoice-NAR (2026, Apache 2.0, umbes 1B) tegi
kõne kohalikku muutmist maskitud koodiraamatute
peal, sõna asendamine ülejäänud salvestust
puutumata. Resona viib sama mõtte kõnest terve
video helini ja avatud kaaludest kinnise tooteni.
Avatus liigub põlvkonna sees tagasi: eelkäija
kaalud väljas, järglane ainult loomislehel.

**Teooria:** mõlemad mudelid müüvad piiratud
muudatust täisgenereerimise asemel. Ada puhul on
piir juurdepääsus: üks kasutusjuhtum korraga.
Resona puhul on piir väljundis: üks heliosa
korraga, pilt ja ülejäänud heli puutumata. Register
vajab väljundi ulatuse välja (terve artefakt /
kohalik muudatus) ja muutmata osa säilimise
mõõtmist, muidu seisab 30 minuti video ja
10 sekundi klipp ühe reana. Eesti nurk: eesti
dubleerimine on nimetamata mõlemal; Resona katse
eesti repliigi asendamisega kuulub järjekorda.

Loendus: 2 katmata 21.12 release'i, kaalud väljas
0/2, avalik API 0/2, sõltumatu skoor 0/2, eesti
keel nimetatud 0/2. Uudised: ülejäänud 20.–21.12
lipulaevad pakkides 140–252, Grok 4.8 ikka
ilmumata, InteraFold-2.1 ja SuperSONIC järjekorda.
