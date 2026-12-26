# Pakk 414 — CliGen, Experience-Guided ja LevUCB: valik otsustab

Kuupäev: 2026-12-26 17:42 EET. Järjekorra teema 13: uued mudelid
uudistest. Ling-3.3-flash 26.12 teade on paki 379 release,
Kimi K3.2 Flash, Hy4.1 flash, Neutrino-2, BgGPT 4, Agensh 1.5
ja Laser Blue on juba pakkides 385, 336, 334, 284, 349 ja 321.
Grok 4.8 ikka ilmumata, beeta lubatud pärast jõule. Kolm
katmata tööd ühendab üks küsimus: kes valib ja mille järgi.
CliGen valib grammatika lubatud harude vahel kihi
erimeelsuse järgi. Experience-Guided valib varasema kogemuse
selle järgi, kas see tegelikult aitas, mitte sarnasuse järgi.
LevUCB valib eeltreeningu näited kvaliteedi ja mitmekesisuse
koos, mitte ainult kvaliteedi järgi. Ühelgi juhul ei muutu
baasmudel suuremaks; muutub valiku reegel ja skoor liigub.

## 1. CliGen: lubatud haru ei ole õige haru

| Väli | Väärtus |
|---|---|
| Nimi | CliGen (Layer-Contrastive Intervention for Grammar-Constrained Generation); arXiv 2612.20920, esitatud 13.12.2026, v2 15.12 |
| Autorid | Wenjie Yang, Shaobin Shi, Zhifeng Hao, Boyan Xu |
| Tüüp | treeninguta dekodeerimismeetod grammatikaga piiratud genereerimisele, mitte uus baasmudel |
| Arhitektuur | kihtide kaupa lubatud tokenite ennustused koondatakse grammatika tegevusruumi; valitakse vahekiht, mis viimase kihiga kõige rohkem erimeelt on; läve ületamisel kaalutakse lubatud tegevused ümber ja projitseeritakse tagasi minimaalse KL-projektsiooniga |
| Skaala | katsed Text-to-SQL, privaatsust säilitav genereerimine ja keelest visualiseerimine; 7 mudelit 3 perekonnast, nimed kokkuvõttes puuduvad |
| Juurdepääs | kokkuvõttes nimetamata; parameetreid ei uuendata, lisaläbimist, tagasivõtmist ega uuesti genereerimist ei ole |
| Äpid/kasutus | struktureeritud väljund: SQL, JSON ja muu formaalse piiranguga tekst |
| Keeled | kokkuvõttes nimetamata; eesti keel nimetamata |
| Silt | Fakt (kokkuvõte; arvud autorite mõõtmisel, täistekst lugemata) |

**Fakt:** autorite järgi kõrvaldab tavaline grammatikaga
piiratud dekodeerimine ainult keelatud tokenid. Lubatud
harude vahel mudeli eelistust ei parandata, nii et väljund
võib olla grammatiliselt õige, aga ülesande mõttes vale.
CliGen kasutab signaalina mudeli enda kihtide erimeelsust:
vahekiht, mis viimase kihiga kõige rohkem lahku läheb,
saab lubatud tegevuste kaale muuta ainult siis, kui
erimeelsus läve ületab. Autorite mõõtmisel parandab see
Text-to-SQL täitmistäpsust valideerija tagasivõtmisega
võrreldes kuni 33,7 protsendipunkti ja vähendab
viivitust kuni 71,9 protsenti, arvutusena jääb alles
28,1 protsenti viivitusest. Mõlemad on kuni-arvud, mitte
keskmised; keskmine ja mudelite kaupa jaotus kokkuvõttes
puuduvad.

**Tõenäoline:** see on struktureeritud väljundi ja
kontrollijate liini (pakid 106, 413) teine nurk. Seal
kontrolliti väljundit pärast; siin parandatakse valikut
genereerimise sees, ilma teist mudelit või tagasivõtmist
kasutamata. Register vajab iga piiratud genereerimise
kõrvale valiku välja koos nimetajaga: milline piirang
kehtis, milline signaal haru valis, lävi ja selle
ületamise sagedus ning õige haru määr lubatud harude
seas. Eesti haru oleks eesti küsimus SQL-i või JSON-i
peale: kas kihi erimeelsus aitab ka siis, kui küsimuse
keel on eesti ja skeem inglise, ja kas lävi tuleb keele
kaupa uuesti seada.

## 2. Experience-Guided: kogemus, mis aitas, mitte sarnane kogemus

| Väli | Väärtus |
|---|---|
| Nimi | Experience-Guided Behavior Adaptation; arXiv 2612.37377, 22.12.2026 |
| Autorid | Iknoor Singh, Harjot Singh, Abhishek Tripathi, Niresh Agarwal, Murat Sensoy |
| Tüüp | kontekstis õppimise raamistik, mitte uus baasmudel; parameetreid ei uuendata |
| Arhitektuur | varasematest ebaõnnestumistest destilleeritakse kompaktne juhis; iga juhise tõhususe kohta Beta posterior; valik kontekstuaalse bandiidina Thompson samplinguga |
| Skaala | benchmarkide nimed ja ülesannete arv kokkuvõttes puuduvad; sihtmudel Haiku 4.5, juhise allikas Qwen3 4B |
| Juurdepääs | kokkuvõttes nimetamata; kogemus liigub kontekstis, kaale ei jagata |
| Äpid/kasutus | agendi ja assistendi käitumise kohandamine istungite vahel ilma peenhäälestuseta |
| Keeled | kokkuvõttes nimetamata; eesti keel nimetamata |
| Silt | Fakt (kokkuvõte; arvud autorite mõõtmisel, täistekst lugemata) |

**Fakt:** autorite järgi valivad RAG ja mälu tavaliselt
varasema kogemuse tähendusliku sarnasuse järgi ega küsi,
kas kogemus tulemust tegelikult parandas. Siin saab iga
juhis oma tõhususe jaotuse ja kasutu juhise kaal langeb
aja jooksul. Autorite mõõtmisel parandab meetod kuni
69,5 protsenti varasematest vigadest ja tõstab Haiku 4.5
täpsust kuni 26 protsenti; kas 26 on protsendipunkt või
suhteline kasv, kokkuvõte ei ütle. Juhis, mille destilleeris
nõrgem avatud kaaludega Qwen3 4B, kandus autorite sõnul
tugevamale kinnisele Haiku 4.5-le: kogemus liikus
kontekstis mudelite vahel, ilma kaale puudutamata.
Nimetajad, benchmarkide nimed ja juhiste arv kokkuvõttes
puuduvad.

**Tõenäoline:** see on kaaslase mälu ja oskuste liini
(pakid 79, 351, 411) otsene jätk. Seal mõõdeti, kas fakt
püsib; siin mõõdetakse, kas mälu valik ise õpib.
Sarnasus on odav signaal, aga vale: sarnane kogemus võib
olla kasutu ja erinev kogemus otsustav. Register vajab
iga mälu ja juhise kõrvale valiku välja koos nimetajaga:
valiku signaal (sarnasus või mõõdetud kasu), juhise
tõhususe jaotus ja uuendamise reegel ning parandatud
versus rikutud vastuste arv. Eesti haru oleks eesti
vigadest destilleeritud juhis teise mudeli peal: kas
käändevormi või sõnajärje juhis kandub mudelite vahel
nagu inglise oma ja kas kasutu eesti juhis kaalutakse
maha sama kiiresti.

## 3. LevUCB: kvaliteet ja mitmekesisus ühe valikuga

| Väli | Väärtus |
|---|---|
| Nimi | LevUCB; arXiv 2612.38774, 23.12.2026 |
| Autorid | Zailin Ma, Quzhe Huang, Yujun Li, Yaodong Yang |
| Tüüp | eeltreeningu andmevaliku meetod, mitte uus baasmudel; õppimiseta valik |
| Arhitektuur | kvaliteediskoor pluss statistiline leverage-skoor UCB kujul; näited valitakse iteratiivselt üksiknäite tasemel, ilma klastriteta ja ilma abimudelit treenimata |
| Skaala | 100B tokeni eelarve, 1,1B parameetriga mudel, arvutusena 90,9 tokenit parameetri kohta; kolm hindamisdomeeni |
| Juurdepääs | kokkuvõttes nimetamata; kaalude ja andmete avaldamist ei nimetata |
| Äpid/kasutus | eeltreeningu andmestiku koostamine, kus ainult kvaliteedi järgi valimine teeb valimi ühekülgseks |
| Keeled | kokkuvõttes nimetamata; eesti keel nimetamata |
| Silt | Fakt (kokkuvõte; arvud autorite mõõtmisel, täistekst lugemata) |

**Fakt:** autorite järgi on varasem ühine valik kas
klastritega jäme või üksiknäite tasemel kallis, sest
abialgoritm arvutab kogu andmestiku kaalud ümber. LevUCB
paneb DCLM-fastText kvaliteediskoori ja leverage-skoori
ühe UCB valiku sisse. Autorite mõõtmisel võidab see
100B tokeni ja 1,1B mudeli juures nii ühise valiku kui
ainult kvaliteedi baasjooni kõigis kolmes domeenis:
üldkeele ülesannetes +0,62 protsenti DCLM-fastTexti vastu
ja biti baidi kohta langus koodis 0,30 ning matemaatikas
0,11 ühikut korda 10 astmel -2. Kas +0,62 on protsent või
protsendipunkt, kokkuvõte ei erista. Mitmekesisuse
ainuvaliku variant FastLev on autorite mõõtmisel 10,28
korda kiirem kui varasem Lev ja mitmekesistab tugevamalt.
Suurema mudeli ja teiste keelte peal kordus kokkuvõttes
puudub.

**Tõenäoline:** see on sünteetilise õpiku ja andmesegu
liini (pakid 107, 195) eeltreeningu pool. Seal valiti,
mida mudelile õpetada; siin valitakse, millised näited
üldse sisse pääsevad, ja valik ise on meetod oma
hinnaga. Väikese keele jaoks on see terav küsimus:
kvaliteediskoor, mis on treenitud inglise peal, võib
eesti näited kas välja visata või ühesuguseks teha.
Register vajab iga eeltreeningu kõrvale valiku välja
koos nimetajaga: kvaliteediskoori päritolu ja keel,
mitmekesisuse mõõt, valitud osa keelti ja valiku
arvutuskulu tokeni kohta. Eesti haru oleks LevUCB
eesti sega peal: kas mitmekesisus kaitseb haruldasi
käändevorme ja murdeid või peseb need kvaliteedi
nimel välja.

## Süntees: valik otsustab

**Teooria:** kolm tööd näitavad sama mustrit kolmel
tasandil. Haru valik grammatika sees liigutab täpsust
kuni 33,7 protsendipunkti ilma lisaläbimiseta. Juhise
valik mälu sees parandab kuni 69,5 protsenti varasematest
vigadest ja kandub nõrgemalt mudelilt tugevamale.
Näite valik andmestiku sees võidab ainult kvaliteedi
valikut kõigis kolmes domeenis sama tokenieelarvega.
Ühelgi juhul ei kasvanud parameetrite arv; kasvas valiku
signaali täpsus: erimeelsus, mõõdetud kasu, leverage.
Register vajab iga mudeli ja skoori kõrvale valiku välja
koos nimetajaga: mida valiti, millise signaali järgi,
millise läve või eelarvega ja mitu valikut läks valesti.

Loendus: katmata 3, uut baasmudelit 0/3 (kõik kolm on
meetodid olemasolevate mudelite peal), kaalud väljas
0/3 kokkuvõtete järgi, arvulisi skoore kokkuvõttes 3/3,
sõltumatu skoor 0/3, eesti keel 0/3. Uudiste kontroll:
Ling-3.3-flash 26.12 teade on paki 379 release; Kimi K3.2
Flash, Hy4.1 flash, Neutrino-2, BgGPT 4, Agensh 1.5 ja
Laser Blue juba kaetud; Grok 4.8 ikka ilmumata, beeta
pärast jõule.

## Allikad

- CliGen: https://arxiv.org/abs/2612.20920 (arXiv 2612.20920)
- Experience-Guided: https://arxiv.org/abs/2612.37377 (arXiv 2612.37377)
- LevUCB: https://arxiv.org/abs/2612.38774v1 (arXiv 2612.38774)
- Tänased release'id: https://digestai.news/models/released/2026-12
- Tänased uudised: https://aitopmix.com/news/

## Järjekorda lisatud

1331. CliGen mudelite nimed ja eesti haru: seitse mudelit
ja keskmine kasu täistekstist, läve ületamise sagedus,
eesti küsimus SQL-i peale inglise skeemiga ja lävi keele
kaupa; valiku signaal ja lävi piiratud genereerimise
registrisse (pakk 414, ühendab pakid 106, 413).
1332. Experience-Guided nimetajad ja eesti haru:
benchmarkide nimed, juhiste arv ja 26 protsendi liik
täistekstist, parandatud versus rikutud vastused, eesti
vigadest juhis teise mudeli peal; valiku signaal ja
tõhususe jaotus mäluregistrisse (pakk 414, ühendab pakid
79, 351, 411).
1333. LevUCB keele haru ja skaala: valik suuremal mudelil
ja teistel keeltel, kvaliteediskoori keel ja valitud osa
keelti, eesti sega katse haruldaste vormidega; valiku
signaal, mitmekesisuse mõõt ja arvutuskulu eeltreeningu
registrisse (pakk 414, ühendab pakid 107, 195).
