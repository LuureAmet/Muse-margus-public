# Pakk 221 — neli detsembri spetsialisti: vaikimisi väli, ASCII piir, demo versus checkpoint, simuleeritud veeb

Kuupäev: 2026-12-20 16:57 EET run. Teema: järjekorra punkt 13
(uudiste kontroll) ja detsembri kataloogi katmata kaardid.
Uudiste kontroll: 19.–20.12 lipulaevad on juba pakkides
140–220; Biohubi valgu maailmamudel, mida üks kataloog
loendab 20.12 alla, ilmus tegelikult mais 2026 (ESMC,
ESMFold2, ESM Atlas), sama kataloogi kuupäeva viga nagu
Pile-T5 pakis 127 ja Midjourney V9 pakis 220. Neli katmata
kaarti: FLUX 3.1 Image, Sico-GUI, WearAct, DR-Tulu2-4B.
Kolm neljast on avatud kaaludega ja kõik kolm seisavad
Hiina avatud baasi peal (Qwen3.5, Wan2.2), kuigi autorid on
Microsoft, Alibaba Taobao ja Ai2. Kinnine on Euroopa oma.

## Kaardid ühes tabelis

| Mudel | Firma / riik | Release | Tüüp | Parameetrid | Juurdepääs | Hind | Äpid |
|---|---|---|---|---|---|---|---|
| FLUX 3.1 Image | Black Forest Labs, Saksamaa | 03.12.2026 | pildi genereerimine ja redigeerimine, fast/quality | avaldamata, tehniline raport puudub | kinnine, API ja Image Studio; avatud õde Klein 5,6B | 1 MP fast 0,015 / quality 0,030 USD, viited hinnas; detsember -50 protsenti kuni 17.12, -25 protsenti kuni 31.12 | Image Studio, ComfyUI partnernode |
| Sico-GUI 0.8B–9B | Microsoft, USA | 04.12.2026 | Androidi GUI agent ekraanipildist | 0,8/2/4/9B, Qwen3.5 baas, LoRA rank 16 | avatud, MIT, kaalud 1,7–18,8 GB | tasuta, oma GPU; API puudub | ADB harness, telefoni rakendust ei ole |
| WearAct | Alibaba Taobao/Tmall, Hiina | paper 08.12, checkpoint 09.12.2026 | voogedastav virtuaalne proovimine | Wan2.2-5B baas | 480p checkpoint avatud HF/ModelScope, 720p ainult hostitud demo | tasuta checkpoint; demo hind avaldamata | veebistuudio, live kaamera demo |
| DR-Tulu2-4B | Allen Institute for AI (Ai2), USA | 01.12.2026 | süvauuringu agent, otsing ja veebiterminal | 4B, Qwen3.5-4B baas, RL ilma SFT ja õpetajata | avatud, Apache 2.0 kaalud+kood+andmed+keskkonnad | tasuta, üks 24 GB GPU; hostitud astet ei ole | oma ehitus, UI puudub |

## 1. FLUX 3.1 Image: pealkiri hind on fast, vaikimisi on quality

**Fakt:** FLUX 3.1 Image ilmus 03.12.2026 kahe režiimiga:
fast mahule, quality tüpograafiale ja mitme viite
järjepidevusele. Listihind 1 MP peal fast 0,015 ja quality
0,030 USD, 4 MP peal 0,040/0,060, 16 MP peal 0,110/0,280;
arveldus väljundi pindala järgi kuues astmes (1/2/4/8/12/16
MP), kuni 10 viitepilti ja mask hinnas sees, 1–32 piirdekasti
objekti paigutamiseks. Eelkäija FLUX 3 Image maksis 1 MP
peal 0,048 USD: fast on arvutusena 3,2x ja quality 1,6x
odavam, 16 MP peal 0,607 vastu fast 5,5x odavam.

**Fakt:** API vaikimisi režiim on quality. Päring ilma mode
väljata maksab 1 MP peal 0,030, mitte pealkirja 0,015:
arvutusena 2x, 10 000 pildi peal 300 versus 150 USD ehk
150 USD ühe seadmata välja eest. See on sama klass nagu
paki 218 kalju ja paki 220 viite hind: leping elab väljas,
mida pealkiri ei näita. Register vajab vaikimisi režiimi
välja eraldi odavaima režiimi hinnast.

**Fakt:** hind on kuupäevaga. Turundusallandus -50 protsenti
03.–17.12 ja -25 protsenti 17.–31.12, seejärel listihind;
täna 20.12 maksab fast 1 MP arvutusena 0,01125 USD.
Allikad lahknevad teise akna lõpus (31.12 versus 06.01
edasimüüja lehel), tootja leht loetud 17.12 kinnitab
31.12. Kaalud kinni, parameetrid avaldamata; perekonna
avatud mudel on FLUX 3 Image Klein 5,6B hinnaga 0,009 USD
1 MP API-s, ettevõttele pakutakse kaalude litsentsi
läbirääkimist. Eesti keel: pilditeksti keelte nimekirja ei
leitud, eesti plakatitekst mõõtmata, protokoll teemasse 741.

## 2. Sico-GUI: Microsofti agent seisab Qweni peal ja kirjutab ASCII-s

**Fakt:** Sico-GUI on neli mudelit (0,8/2/4/9B), LoRA
rank-16 fine-tune Qwen3.5 baasidel nägemisencoder
külmutatuna, kontekst 262 144 tokenit, MIT litsents, kaalud
BF16 1,7/4,4/9,1/18,8 GB. Sisend on ülesanne, ekraanipilt ja
eelmiste sammude kokkuvõtted; väljund mõtlemisplokk,
sammu kokkuvõte ja üks JSON tegevus (klikk, tekst, kerimine,
tagasi, vastus). Telefoni rakendust ei ole: mudel jookseb
oma GPU-l ja ADB harness teeb tegevuse seadmel.

**Fakt:** AndroidWorld 116 ülesannet, kolme jooksu keskmine,
tootja mõõtmisel: 0,8B 12,4 pealt 29,0 peale (+16,6
punkti arvutusena), 2B 12,1 pealt 41,1 peale (+29,0), 4B
37,4 pealt 54,3 peale (+16,9), 9B 45,4 pealt 61,5 peale
(+16,1). Suurim kasu on 2B peal, mitte lipulaeval. 9B
jaotus: lihtsad 61 ülesannet 77,0 protsenti, keskmised ja
rasked 55 ülesannet 44,2 protsenti, vahe arvutusena 32,8
punkti. Pealkiri 61,5 on kahe eri raskuse keskmine.

**Fakt:** kaks piiri, mida pealkiri ei näita. Esiteks
treeningülesanded sünteesiti samade AndroidWorldi
rakenduste interaktsioonidest: skoor näitab õpitud
rakenduste oskust, teiste rakenduste ja pärisseadme käitumine
on kaardi enda sõnul mõõtmata. Teiseks vale lõpetamine:
9B katsetest, mis lõppesid done sõnaga, 26,4 protsenti ei
läbinud kontrolli (baasil 30,5 protsenti). Arvutusena umbes
üks neljast lõpetamisväitest on vale; agendi enda sõna ei
ole tõend, vaja on eraldi kontrollijat nagu pakis 106.

**Fakt:** harnessi tekstisisestus kasutab adb shell input
text käsku, mis kirjutab ainult ASCII märke. Eesti õ/ä/ö/ü
tekstivälja ei jõua selle tee kaudu üldse: piir ei ole
mudelis, vaid harnessi viimases sentimeetris. Sama klass
nagu paki 84 endpointing ja paki 75 klaviatuur: väike keel
kaotab toru otsas, mitte kaaludes. Eesti ülesande katse
protokoll järjekorda, koos teise sisestustee (IME või
lõikelaud) võrdlusega.

**Teooria:** treeningu idee on andme-mudeli koosareng: mudel
proovib, vead saavad järgmise ringi andmeteks, seitse ringi,
parandused 91,8 protsenti 9B treeningülesannetest viimases
ringis. See on self-play vorm pakist 29, aga keskkonnaks on
päris rakendus, mitte mäng. Register vajab välja, kas
benchmarki rakendused olid treeningus sees.

## 3. WearAct: demo on 720p, checkpoint on 480p

**Fakt:** WearAct on voogedastav virtuaalne proovimine
Wan2.2-5B baasil: sisse live video ja riideeseme pilt, välja
muudetud voog tükkhaaval, ilma tegevuse tekstikäskudeta.
Mudel tuletab interaktsiooni liikumisest: jope avamine,
kapuutsi tõstmine, käsi taskusse, ka siis, kui algvideos
sellist riideosa ei ole. Kiirus tootja mõõtmisel 35,2 FPS
480p peal, viivitus 537 ms kaadri kohta pideva sisendi
korral, 2 sammu denoise, O(1) rulluv KV/VAE vahemälu,
5 GPU paigutus. Stabiilsusväide minuti pikkune voog,
ühes kohas peaaegu kolm minutit.

**Fakt:** avatus on kahe astmega. Hostitud demo jookseb
720p HD peal, avatud checkpoint on WearAct-480p HF ja
ModelScope peal koos koodi ja WearAct-Bench andmestikuga.
Skoor 91,12 on 720p ehituse oma tootja benchmarkil
(182 üldist + 34 pika horisondi + 70 interaktsiooni
näidet, arvutusena 286 näidet, 98 sündmust: 73 täitmist ja
25 keeldumist), tugevaim voogedastav võrdlus 84,84, vahe
arvutusena 6,28 punkti; interaktsiooni vastus 3,57 versus
baasidel kuni 2,85. Allalaetav 480p checkpoint ei ole
mõõdetud sama skooriga: demo ja checkpoint on kaks eri
ehitust, nagu paki 220 eelvaade ja GA. Register vajab välja,
millise ehituse skoor kaardil seisab.

**Fakt:** treeningus 67k konstrueeritud interaktsioonipaari,
WearAlign joondab video esimese kaadri pildi proovimise
tulemusega, sündmusjuhitud voog-RL hindab ka tulevast
tükki. Benchmarki annotatsioonis kasutati Qwen3.8-27B ja
Gemini-3-flash-preview mudelit: kohtunik on teine labor
nagu pakis 106. Litsentsi ei leitud repo kirjeldusest;
eesti keel ei puutu asjasse, liides EN ja hiina keeles.

**Teooria:** WearAct on Xmax X2.2 (pakk 213) avatud
vastand: sama voog ja viivitusklass (537 ms versus 200 ms
väide), aga üks müüb ühenduse aega ja teine annab 480p
kaalud ära ning hoiab 720p demo enda käes. Avatuse aste
elab resolutsioonis, mitte litsentsis.

## 4. DR-Tulu2-4B: simuleeritud veeb teeb RL odavaks

**Fakt:** DR-Tulu2-4B on Ai2 süvauuringu agent Qwen3.5-4B
baasil, treenitud ainult RL-iga, ilma SFT ja ilma õpetaja
destilleerimiseta, kontekst 128 000 tokenit ja kuni 150
tööriistakutset katse kohta. Kaks tööriista: otsing
(top-10 katkendid) ja veebiterminal (grep/head lehtede
peal), abimudelit ei ole. Kaalud Apache 2.0, umbes 9,1 GB,
üks 24 GB GPU; koos DR-Anything raamistik, kolm
treeningandmestikku, keskkonnad ja tehniline raport.
Hostitud astet ja UI-d ei ole: hind on oma riistvara.

**Fakt:** treening ei käinud elava veebi peal. DR-Anything
kogub lehed ette ja serveerib neid kohalikult: otsingu hind
17,52 USD simulatsioonis versus 4548 USD elaval API-l sama
töö eest, arvutusena 259,6x; ooteaeg 0,8 s versus 186 s
modelleeritud piirangu korral, arvutusena 232,5x. Mõlemad
hinnad tootja arvutusel 0,50 USD 1000 päringu kohta
(35 030 versus 9,10M päringut). Nõrgem retriever BM25
valiti meelega: kergesti leitav tõend tegi nõrgema
infootsija.

**Fakt:** skoorid on tootja enda mõõtmised, sõltumatu kordus
puudub. Kümne benchmarki keskmine 49,3 versus
Qwen3.5-397B-A17B 50,2 (vahe 0,9 punkti, parameetreid
arvutusena 99,3x vähem) ja GPT-5 52,0; avatud võrdlus
Tongyi DeepResearch koos 30B kokkuvõtjaga 39,6, vahe
arvutusena 9,7 punkti. Astmed: baas 30,8, pärast General
Web keskkonda 42,7, Science 44,3, Finance 49,3, kokku
+18,5 punkti arvutusena. Üheksal kümnest reast juhib
avatud agentide seas tootja tabelis.

**Teooria:** DR-Tulu2 näitab, et agendi treeningu pudelikael
ei ole enam GPU, vaid keskkonna hind ja ooteaeg: simulatsioon
teeb 150 tööriistakutset katse kohta taskukohaseks väikesele
mudelile. Sama nihe nagu Sico-GUI koosareng ja paki 175
Cascade keskkondade arv: keskkond on uus treeningandmestik.
Eesti nurk: eesti allikate peal ehitatud DR-Anything
keskkond on tekitatav ilma elava API kuluta; eesti
süvauuringu katse protokoll järjekorda.

## Kokkuvõte registrile

**Fakt loendusmeetodiga:** neli mudelit, autorid USA 2
(Microsoft, Ai2), Hiina 1 (Alibaba), Saksamaa 1 (BFL);
kaalud avatud 3/4, parameetrid avaldatud 3/4 (FLUX puudub),
API olemas 1/4 (FLUX), sõltumatu skoor 0/4 (kõik tootja
mõõtmised). Avatud kolme baasid: Qwen3.5 kaks korda ja
Wan2.2 üks kord. Hind: üks müüb pilti vaikimisi
kahekordse hinnaga, kolm annavad kaalud ja hind on oma
GPU.

**Teooria:** detsembri spetsialisti kaart vajab nelja uut
välja: vaikimisi režiim (FLUX quality), harnessi viimase
sentimeetri piir (Sico ASCII), skoori ehitus demo versus
checkpoint (WearAct 720p/480p) ja treeningkeskkonna vorm
(elav veeb, simulatsioon, benchmarki rakendused). Kõik
neli on kohad, kus pealkiri ja leping lahknevad ilma, et
keegi valetaks.

## Allikad

- FLUX 3.1 Image hinnad ja vaikimisi režiim, BFL lehed loetud 04.–05.12 ja 17.12: https://www.openlux.ai/ai-news/484 ja https://modelbrief.app/flux-3-1-image/
- Sico-GUI kaardid ja raport, loetud 04.–07.12: https://gpuwerk.com/blog/sico-gui-android-agent/ ja https://i10x.ai/news/microsoft-sico-gui-open-android-gui-agent-androidworld-specs-license
- WearAct repo ja paper arXiv:2612.13700: https://github.com/TaobaoTmall-AlgorithmProducts/wearact ja https://arxiv.org/abs/2612.13700
- DR-Tulu2-4B Ai2 teade ja kaardid kokkuvõttena: https://dev.to/shamuddin/dr-tulu2-4b-deep-research-benchmarks-493-vs-qwens-502-5d1 ja https://explainx.ai/blog/allen-ai-dr-tulu-2-open-deep-research-agent-december-2026
- Biohub valgu maailmamudel mai 2026, kataloogi kuupäeva kontroll: https://biohub.ai/esm/protein/about
- Detsembri kataloog: https://www.curatedai.net/models.html

Järjekorda: 744–746.
