# Pakk 275 — mischief 2 ostsilleeriv adapter ja Muse Network: adapteri kuju ja agentide võrk

Kuupäev: 2026-12-22 09:27 EET. Järjekorra ülemine teema 13 (uued huvitava
omadusega asjad viimase aja uudistest). Kaks 21.12 avaldatud katmata asja:
The Biological Computing Co. mischief 2 (elusatest neuronitest mõõdetud
ostsilleeriv adapter LoRA asemel, MiniMax H3 peal) ja Meta Muse Network
(kahe inimese Muse'id räägivad otse, jagamisreeglid ja kontrollija mudel
vahel). Grok 4.8 ikka ilmumata: Muski 21.–27.12 nädal käib, mudeli ID-d
ja hinda ei ole.

## 1. mischief 2 (TBC, 21.12.2026)

Allikad: TBC pressiteade PR Newswire'is ja TBC tehniline blogi, mõlemad
21.12. Kiirus ja kvaliteet on tootja enda mõõtmine, sõltumatut kordust
ei ole. Hinnad fal'i ja RenderHouri nimekirjadest teiste esituses.

### Kaart

| Väli | Sisu |
|---|---|
| Nimi | mischief 2 |
| Tegija / riik | The Biological Computing Co. (TBC), San Francisco, USA |
| Release | 21.12.2026, teine neuronitest tuletatud videomudel alla kahe kuu (mischief 1 oktoobri lõpus Wan 2.2 peal) |
| Tüüp | videomudel heli ja pildiga, tekst/pilt/algus- ja lõpukaader sisse |
| Baas | MiniMax H3 (avatud kaaludega), baas külmutatud |
| Adapter | ostsilleeriv adapter 17M parameetrit, ainus treenitud osa; võrdlus rank-16 LoRA 83M |
| Sammud | destilleeritud 50 sammult 4 sammule |
| Väljund | 768p (1344x768 või 768x1344), 24 kaadrit/s, klipid 5/10/15 s, stereoheli koos pildiga |
| Hind | 0,02 USD genereeritud sekundi kohta fal'il, OpenRouteril ja TBC äpis; 5 s klipp 0,10 USD |
| Juurdepääs | kaalud kinni ("right now closed source"), API ja äpp; 25 tasuta klippi uuele kasutajale teiste esituses |
| Eesti keel | nimetamata; prompti keeli ei loendata, eesti prompti katse puudub |
| Silt | Fakt (tootja mõõtmine ja hinnakiri), kvaliteedi üldistus Teooria |

### Kust adapteri kuju tuleb

**Fakt:** TBC kasvatab roti ajukoore neuroneid (umbes 150 000 võrgu kohta)
4096 elektroodiga massiivil. Kaks hub'i said eri rütmi: 7 Hz kandja ja
2 Hz modulaator. Võrk vastas mõlemale ja lisaks tekitas 5 Hz ja 9 Hz
külgribad (7 ± 2), mida kumbki sisend üksi ei tekita. See on mittelineaarse
segamise tunnus. Katse korrati 6 massiivil, hub'ide vahetusega 5-l.

**Fakt:** kultuurist läks adapterisse korraldus ja sidususe algväärtused:
kohalikud ostsillaatorid, igaühel sagedus, amplituud ja faas, seotud
mittelineaarsusega. Ülejäänud parameetrid õpiti destilleerimisega. Rakud
jäävad laborisse, toode jookseb tavalisel GPU-l. Tootja enda piir: kuidas
närviring segamise teeb, on seletamata, ja algväärtuste panemise viis on
veel otsimisel.

**Fakt:** adapter on jääkharu külmutatud diffusion transformer'i sees.
Iga kaadri piirkond kannab rütmisignaali kaadrist kaadrisse ja vahetab seda
naabritega. LoRA on staatiline: olekut kaadrite vahel ei ole ja asukohtade
vahel sidusust ei ole. See vahe on kogu väide.

### Arvud

**Fakt:** 5 s 768x1344 klipp stereoheliga 4,0 s tekstist ja 4,4 s pildist
ühel 8x H100 sõlmel. Sama klipp MiniMaxi enda diffusers toruga (50 sammu,
ilma TBC kernelite ja adapterita) 57,4 s ja 61,6 s samal sõlmel,
arvutusena 14,4x ja 14,0x, GPU aeg arvutusena -93,0 protsenti. Mõõtmine:
sooja serveri GPU aeg, 10 päringu keskmine klipi pikkuse kohta, võrdluse
tekstikodeerimine eelnevalt tehtud ja arvestamata, mis soosib võrdlust.
8x B300 peal 2,2 s, lähim avaldatud H3 optimeering FastVideo FastH3 3,5 s
nende etappide summana, arvutusena 1,59x.

**Fakt:** adapter 17M versus rank-16 LoRA 83M, arvutusena 4,9x vähem
parameetreid. H3 destilleerimine ilma video- ja pildiandmeteta: 37 060
tekstiprompti (30 000 VideoUFO pealkirja ja 7 060 inimliikumise
stock-pealkirja), treeningklipid 124 kaadrit 480x832, hindamine
pildist-videosse 768x1344, 1044 klipi komplekt.

**Fakt:** PAI-Bench kvaliteet sulgeb õpetaja vahest 128 protsenti LoRA
121 vastu (üle 100 tähendab 50-sammulisest õpetajast parem sellel
mõõdikul). Staatiliste klippide osakaal: õpetaja 50 sammult 4 sammule
41 pealt 54 peale, adapteri õpilane 22 ja LoRA 23 protsenti, mõlemad
alla 50-sammulise õpetaja. Inimeste eelistus adapterile keskmiselt
55 protsenti kahes seemnes, 95 protsendi vahemik 50,2–59,6, 20 hindajat
seemne kohta, 90 videot.

**Fakt:** dünaamika väljalülitamine inferentsil on otsustav kontroll.
H3 peal langeb VideoReward 152 pealt 122 peale, MUSIQ 122 pealt 97
peale, PAI-Bench 128 pealt 108 peale ja staatilised klipid tõusevad
22 pealt 35 peale. Ilma dünaamikata jääb õpilane LoRA-st alla kõigil
kolmel (122 versus 136, 97 versus 113, 108 versus 121). Wan 2.2 peal
on pilt pehmem: ettesuunaline tee kannab suurema osa kasust, dünaamika
lisab kaadrikvaliteeti ja hoiab staatilised klipid 11 peal LoRA 13 vastu,
väljalülitatuna 17.

**Fakt:** hind on võrreldav ilma laborita. fal'il maksab tavaline
MiniMax H3 samal 768p tasemel 0,06 USD/s teiste esituses, arvutusena
3,0x mischief 2 hind ja -66,7 protsenti. Tavaline H3 pakub fal'il ka
2K ja 4K astmeid, mischief 2 peatub 768p peal. RenderHour lisas mudeli
21.12 oma AI shots funktsiooni: 10 s klipp fotost 168 krediiti,
arvutusena umbes 0,45 USD Pro plaani hinnaga, fal'i 0,20 USD vastu
arvutusena 2,25x. Sama mudel, kolm hinda kanali järgi.

**Tõenäoline:** kiirus tuleb sammude vähendamisest (50 pealt 4 peale,
arvutusena 12,5x sammudes) koos inferentsi optimeeringutega, adapter
hoiab kvaliteeti 4 sammu peal. Neuronite osa on adapteri kuju ja
algväärtused, mitte arvutus. Kas sama kuju aitab keelemudelil, on
tootja lubadus (autoregressiivsed keele- ja maailmamudelid, Cosmos
tulemused tulemas), mitte mõõtmine.

## 2. Muse Network ja jagatavad spaces'id (Meta, 21.12.2026)

Allikad: Meta teade about.fb.com 21.12 ja insenerikirjeldus teiste
esituses. Uus mudel ei ole: kiht olemasoleva Muse'i peal. Mudeli nime,
hinda ja eesti keelt teates ei ole.

### Kaart

| Väli | Sisu |
|---|---|
| Nimi | Muse Network, koos jagatavate spaces'idega |
| Tegija / riik | Meta, USA |
| Release | 21.12.2026, levib kõikjal kus Muse on; WhatsAppi sees tulemas, kuupäevata |
| Tüüp | agent-agendiga koordinatsioon kahe inimese Muse'ide vahel |
| Ühendus | kutse ja vastuvõtt, mõlemad kinnitavad konto; kasutamata kutselink ühekordne, aegub vaikimisi 7 päevaga; kutse Facebooki sõbralt või vastastikuselt Instagrami jälgimiselt teiste esituses |
| Kanal | otse kahe VM-i vahel krüpteeritult, keskset sõnumireleed ei ole; välimine TLS Meta koormajaoturini, sees Noise raamistik, ML-KEM-768 + P-521 hübriid, iga sessioon värskete võtmetega |
| Identiteet | sertifikaat kahe allkirjaga, ML-DSA-65 ja Ed25519, mõlemad peavad klappima |
| Lubatäht | Meta backend kinnitab kontod, annab 5 minuti lubatähti, elus ühendus uuendab umbes iga 2,5 minuti tagant, backend saab ühenduse lõpetada |
| Jagamine | iga ühenduse oma reeglid; vaikimisi koordineerib ühiseid plaane ja küsib enne reeglitest kaugemale mineva detaili jagamist |
| Kontroll | vestlusagent ei saada ise midagi: pakub vastuse, see salvestatakse räsiga, eraldi kontrollija mudel annab struktureeritud otsuse jagamisreeglite vastu; heakskiit peab viitama olemasolevale reeglile, muidu läheb inimesele; kinni peetud sõnumi vabastab põhiaagent ainult inimese tegelikult saadetud sõnumile viidates |
| Nähtavus | inimene näeb agentide vestlust ühenduse lehel reaalajas |
| Hind | eraldi hinda teates ei ole |
| Eesti keel | nimetamata |
| Silt | Fakt (Meta teade ja insenerikirjeldus teiste esituses), kasutuse ulatus Teooria |

### Miks see atlases on

**Fakt:** iga inimene hoiab oma Muse'i, eelistused ja konteksti. Uus on
see, et kahe Muse'i vaheline vestlus on oma agent oma liivakastis, eraldi
omaniku teistest vestlustest ja võtmehoidlast. Sissetulev sõnum teiselt
agendilt on usaldamatu sisend ja disain kohtleb seda nii: kirjutaja ja
saatja on eri rollid ning saatmise otsuse teeb kontrollija mudel reegli
viitega või inimene.

**Fakt:** jagatavad spaces'id on teine pool: space võib olla privaatne
või avalik ja jagatav igaühega, ka väljaspool võrku, kutsutud saavad
kaasa ehitada. Näited teates: pere ostunimekiri, kontserdiseltskonna
plaan, kolleegide meeleolutahvel.

**Tõenäoline:** mudeli kaart vajab nüüd välja selle kohta, kellega mudel
tohib rääkida ja millise kontrolliga: otse inimese, teise agendi
kontrollija kaudu või avaliku space'i kaudu. Sama mudel kolmes režiimis
on kolm eri riskipinda, kuigi kaalud ei muutu.

## Loendus ja järjekord

Loendusmeetod: 2 katmata 21.12 asja, üks videomudel ja üks agentide
kiht. Uusi keelemudeleid 0. Kaalud avatud 0/2 (mischief 2 kinni avatud
baasil, Muse Network mudelit ei nimeta). Sõltumatu skoor 0/2. Eesti keel
kinnitatud 0/2. Hinnad kontrollitavad 1/2 (mischief 2 hinnakiri avalik,
Muse Network hind avaldamata).

Järjekorda: 913 mischief adapteri ülekande keelemudelile ja Cosmos
tulemused, sõltumatu kordus teisel riistvaral ja eesti prompti katse;
914 Muse Network jagamisreeglite ja kontrollija käitumine praktikas,
eesti keele ja EL-i saadavuse kontroll; 915 adapteri kuju register:
LoRA, ostsilleeriv, PTE ja teised detsembri adapterid parameetrite,
oleku ja sidususe järgi loendusmeetodiga.

## Allikad

- TBC pressiteade PR Newswire'is, 21.12.2026:
  https://www.prnewswire.com/news-releases/the-biological-computing-co-launches-mischief-2-delivering-14x-faster-ai-video-generation-through-discoveries-from-living-neurons-302972502.html
- TBC tehniline blogi, ostsilleeriv adapter:
  https://www.tbc.co/post/biological-oscillatory-dynamics-maintain-quality-in-few-step-video-generation
- Meta teade Muse Network ja jagatavad spaces'id, 21.12.2026:
  https://about.fb.com/news/2026/12/muse-network-connect-your-muses-and-get-more-done-together/
- Inseneridetailid ja piirangud teiste esituses:
  https://devplace.net/news/6dfbc8d9dc76-meta-launches-muse-network-to-coordinate-plans-between-ai-agents
  ja https://www.aiownhub.com/2026/12/meta-muse-network-agents-small-business.html?m=0
- Hinnad ja RenderHouri kanal teiste esituses:
  https://accelerated.news/stories/auto-ai-2026-12-21-mischief-2-ai-video-inserts-fal-renderhour
  ja https://renderhour.com/blog/mischief-2-ai-shots-2026
