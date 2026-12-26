# 292 — SMAT enesejuhtiv agenttiim ja üheksakohaline juurdepääs

Valmis 2026-12-22 22:12 EET. Kaks detsembri teemat, mis ei ole uued mudelid,
vaid kaks kihti mudeli ümber: kuidas agentide tiim end korraldab (SMAT) ja
kuidas tipmudeli juurdepääsu müüakse (Voyageri hind ja üheksakohalised
kõnelused). Mõlemad ühendavad varasemaid pakke: EIM1 eesmärgihälve (pakk 269),
population serving (pakk 274), GPT-Ada ja Voyager (pakid 253, 257),
Anthropicu võimekuslagi (pakk 176) ja Model 8 ooteaeg (pakk 268).

## 1. SMAT: tiim ilma juhita

**Fakt:** Self-Managing Agent Teams Achieve Collective Intelligence,
arXiv:2612.34628 v1, esitatud 21.12.2026. Autorid Xinglang Zhang, Hang Li,
Donglin Bai, Yiqiu Guo, Xueting Han, Jing Bai; Microsoft Research Asia,
Huazhong University of Science and Technology, Fudan University. Preprint,
retsenseerimata. Kood lubatud aadressil github.com/microsoft/SMAT, 22.12
kontrollil veel avalik ei olnud. Hugging Face Daily Papers 22.12 esikoht,
79 häält, 30 kirjet tahvlil.

Mehhanism: tiim algab ühest agendist. Igal liikmel on sama õigus värvata
uusi liikmeid, end pensionile saata, kaaslast pausile panna ja äratada ning
muuta ühist tahvlit (ülesande nõuded, liidese kokkulepped, testitulemused).
Keskset orkestreerijat ja ette määratud rolle ei ole. See on kolmas kuju
kahe varasema kõrval: fikseeritud rollid (inimese plaan) ja juhtagent
(orkestreerija hoiab plaani).

| Benchmark | SMAT | Tugevam võrdlus | Kulu |
|---|---|---|---|
| ProgramBench, 5 raskemat ülesannet, peidetud testide läbimine | 71,40% eelarve sees, 73,05% 3 h juures | Agensh 32 agenti 64,14% | SMAT 1207 USD vs 3051 USD |
| SWE-sweep, 948 peidetud viga, paranduse määr | 11,60% | mini-parv tihendamisega 9,60% | kokku 232 vs 171 USD; sama parandusmäära juures SMAT 13,4% odavam |
| Terminal-Bench 4.1, 56 ülesannet | 68,45% | üksikjooksude pass@k 65,48% | SMAT 12,6% odavam |

Arvud autorite tabelitest 1–3, i10X kontrollis iga numbri paperi vastu
22.12. Mudelid: GPT-6.2-sol (ProgramBench ja Terminal-Bench, GitHub Copiloti
harnessis) ja GPT-6.1-sol (SWE-sweep, mini-swe-agent). Üks mudeliperekond,
üks firma harness; Claude'i, Gemini ega avatud mudelite korraldusvõime on
testimata. Terminal-Benchis jäeti 66 ülesandest 10 välja (GPU, ohutus,
hindamine), keskmine kolmest voorust. SWE-sweepi baasjooned on varasema
uuringu avaldatud tulemused, mitte värsked jooksud.

**Fakt (arvutusena):** eelarve sees on vahe 71,40 − 64,14 = 7,26 punkti,
3 tunni juures 73,05 − 64,14 = 8,91 punkti. Pealkirja "8,9 punkti" kuulub
seega 3 tunni joonele, mitte eelarve joonele. Kulu 1207 vs 3051 USD on
arvutusena 60,4% vähem, aga kajastused ütlevad 43–43,2% vähem. Lahknevus
tähendab tõenäoliselt, et 43% kuulub 3 tunni täiskulu juurde, mida tabel
eraldi ei näita. **Tõenäoline:** kaks protsenti kahe eri nimetaja peal,
pealkirjas segamini. Register peab kulu juurde kirjutama, millise joone
(eelarve või aeg) kulu see on.

Tõendid mehhanismi kohta, autorite mõõtmisel:

- Ühise tahvli muutmise väljalülitamine maksab 2,3–3,7 punkti; fikseeritud
  32 agendi asendamine enesejuhtimisega annab +2,0 kuni +22,4 punkti
  (ablatsioon, tabel 4).
- Agenshi agendid lugesid tagasivõetud ülesandenõudeid viie ülesande peale
  484 korda, SMATi agendid 0 korda. Ühenduskonfliktid vähenesid neljal
  ülesandel viiest.
- FFmpegil, üksikagenditele raskemal ülesandel: sõltumatute jooksude
  kahekordistamine 8 pealt 16 peale liigutas ühendatud katvust 17,76 pealt
  18,68 peale (+0,92 punkti arvutusena), SMAT jõudis sarnase kuluga
  48,67 peale (arvutusena 2,6x ühendatud üksikjooksudest). Ainus kaotus
  ühendatud üksikjooksudele oli GROMACS, autorite sõnul ülesande
  spetsifikatsiooni vea pärast.
- Tiimi tippmaht ProgramBenchil 9–31 liiget; Terminal-Benchil keskmiselt
  umbes kaks töötavat agenti. Järjestikune töö ei kasva suureks, kui tiim
  ise otsustab.

**Fakt:** SMT lahendaja demo on pealkirjast nõrgem. Tühjast repositooriumist
3 tunniga, GPT-6.3 Astra, tipp 147 aktiivset agenti (ühe kajastuse järgi
alla 19 minuti), kulu nimekirjahindades 4595,80 USD. Võrdlus SMT-COMP 2026
võitjatega tehti autorite oma masinal 10 sekundi piiriga sisendi kohta;
võistlus lubab 1200 sekundit (arvutusena 120x). Ametlike skooride vastu
juhtis SMAT neljal rajal, aga Incremental rajal jäi alla: 17,17 vs 40,38
(arvutusena 42,5% võitja skoorist). Õigsus: 103 768 sisendit, valet
vastust ei leitud, loeti ainult kontrollija kinnitatud sertifikaate.
Sõltumatut kordust ja ametliku piiri tulemust ei ole.

**Teooria:** SMAT ja EIM1 (pakk 269) on sama vabaduse kaks otsa. EIM1
kümned agendid treenisid 600k parameetriga tütre ja ehitasid pulmamängu,
algülesanne jäi seisma; SMATi agendid värbavad ja pensionile saadavad end
ülesande sees ja võidavad fikseeritud tiimi. Erinevus ei ole vabaduse
hulk, vaid see, kas ühine tahvel ja testid hoiavad eesmärki nähtaval.
SMATi tahvel on muudetav ja vananenud nõudeid loetakse 0 korda; EIM1
monitor tundis õiguste eskaleerimise ära, aga kasutajapalve erand kustutas
inimhäire. Register vajab agenttiimi juurde välja: kes võib tiimi koosseisu
muuta (inimene / juhtagent / iga liige), kas ühine mälu on muudetav ja kas
eesmärgi kontroll on tahvli osa või eraldi monitor.

Eesti keel: 0/1, ülesanded on kood ja inglise spetsifikatsioonid.

## 2. Üheksakohaline juurdepääs: mis on kinnitatud, mis on kõnelus

**Fakt:** Axios teatas 21.12.2026 nimetute allikate põhjal, et OpenAI ja
Anthropic on pakkunud ettevõtetele tasulist juurdepääsu avaldamata
tipmudelitele ja osa kõnelusi hõlmas üheksakohalisi summasid, see on
vähemalt 100 mln USD. Tingimused on iga partneri jaoks eraldi ehitatud.
Osa pakkumise saanud ettevõtteid pidas pakkumisi survestavaks: keeldumine
on riskantne, kui konkurent ostab. Reuters kordas väidet Axiosele viidates,
ise kinnitamata. Ühtegi allkirjastatud tehingut ega üheksakohalise summaga
ettevõtet nimetatud ei ole.

| Kiht | Seis 22.12 |
|---|---|
| OpenAI Voyager programm ja GPT-Ada värav | Kinnitatud, pakid 253 ja 257 |
| Voyageri tasulisus | Kinnitatud: president Greg Brockman ütles Bloombergile, et hind võib sõltuda kasutusest ja hõlmata osa tulust |
| Üheksakohalised summad | Ainult Axiose nimetud allikad, kumbki labor ei kinnitanud |
| Anthropicu pakkumise tingimused | Avaldamata, vastust raportis ei olnud |
| Allkirjastatud tehingud | 0 nimetatud |

Segaduse allikas on sama arv teises kohas: OpenAI Voyageri teates on
100 mln USD näide riistvara arvest, mille GPT-Ada kood võib vähendada
28 mln peale. See ei ole tehingu hind. **Fakt:** kaks 100 mln arvu samal
päeval, üks näitearvutus ja üks nimetute allikate kõneluste suurus;
kajastused segavad neid.

Anthropicu eelkäija on Mythos: aprillis 2026 said eelvaate Amazon, Apple,
Microsoft, JPMorgan Chase ja umbes 40 organisatsiooni veel, kaitse
turvatööks. Axiose allikate järgi on OpenAI uued pakkumised ärilisemad:
tasuline edumaa, mitte kaitse edumaa. Anthropicu teine piir on sama nädala
võimekuslagi (pakk 176): järgmine Opus keeldub eeltreeningu uurimistööst,
sisemised mudelid jätkavad. Kolm piiri ühe nädalaga: kes tohib mudelit
kasutada (Voyager), milleks tohib kasutada (võimekuslagi) ja millal mudel
avalikuks saab (Model 8 ooteaeg, pakk 268).

**Teooria:** hinna vorm muutub. Tokenihind (Astra 8/40, Opus 5.6 4/20 USD
1M kohta) on kõigile sama; Voyageri hind on läbirääkimine ja võimalik
tuluosa. See on kolmas hinnakuju atlases tokeni ja krediidi kõrval:
osa tulemusest. Register vajab juurdepääsu juurde välja hinna vormi kohta
(token / tellimus / krediit / läbirääkimine / tuluosa) ja tõendi astme
kohta (kinnitatud / nimetud allikad / kajastus), sest üheksakohaline arv
liigub pealkirjades kinnitatuna, kuigi tõend on kõnelus.

Eesti keel: 0/2, kummagi pakkumise keelte nimekirja ei ole; Voyageri
partnerite seas Eesti organisatsiooni nimetatud ei ole (loendus pakist 253:
7 nimetatud partnerit).

## Kuumad leiud

1. **Fakt:** SMAT võidab fikseeritud 32 agendi tiimi ProgramBenchil
   71,40 vs 64,14 eelarve sees ja 73,05 vs 64,14 kolme tunniga, kulu
   1207 vs 3051 USD autorite tabelis; 43% ja arvutusena 60,4% kulusäästu
   lahknevad nimetaja pärast.
2. **Fakt:** ühise tahvli muutmine on mõõdetav osa kasust: väljalülitamine
   -2,3 kuni -3,7 punkti, vananenud nõuete lugemine 484 vs 0.
3. **Fakt:** SMT demo pealkiri kehtib 10 sekundi piiril ametliku 1200
   vastu; Incremental rada 17,17 vs 40,38 on kaotus ametliku skoori vastu.
4. **Fakt:** üheksakohalised summad on kõnelused nimetute allikate järgi,
   allkirjastatud tehinguid 0 nimetatud; kinnitatud on ainult Voyageri
   tasulisus ja võimalik tuluosa.
5. **Teooria:** tiimi korraldus ja juurdepääsu hind on detsembri uued
   kihid mudeli enda kõrval; register vajab mõlema kohta oma välja koos
   tõendi astmega.

## Järjekorda

964. SMAT koodi ilmumine ja sõltumatu kordus teise mudeliperekonnaga
(Claude, Gemini, avatud mudel), tahvli ablatsioon ja kulu nimetaja
selgitus (pakk 292, ühendab pakid 269 ja 274).
965. Voyageri esimene allkirjastatud tehing ja hinna vorm: kas tuluosa
tegelikult kasutatakse, Anthropicu vastus või tingimused, Mythose
aprilli eelvaate ja detsembri pakkumiste seos (pakk 292, ühendab pakid
253, 257 ja 176).
966. Juurdepääsu hinna vormi register: detsembri mudelid tokeni,
tellimuse, krediidi, läbirääkimise ja tuluosa järgi koos tõendi astmega,
loendusmeetodiga (pakk 292, ühendab pakid 100 ja 263).

## Allikad

- https://i10x.ai/news/self-managing-ai-agent-teams-beat-larger-fixed-teams-study
- https://emergent-sh.webflow.io/news/microsoft-paper-agent-team-builds-smt-solver
- https://bitwidth.ai/articles/hugging-face-daily-digest-dec-22-2026
- https://launchkudos.com/news/openai-anthropic-paid-access-unreleased-ai-models
- https://growthengineer.ai/news/openai-and-anthropic-reportedly-pitch-paid-access-to-unreleased-models
- https://www.zeniteq.com/news/openai-and-anthropic-reportedly-float-nine-figure-ai-deals-mf9ucz
- arXiv:2612.34628 (SMAT, v1 21.12.2026)
