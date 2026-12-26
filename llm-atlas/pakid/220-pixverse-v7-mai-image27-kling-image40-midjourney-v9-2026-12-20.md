# Pakk 220 — neli pildi- ja videomudelit: aeg, läbipaistvus, piksel ja mõtlemine väljundi sees

Kuupäev: 2026-12-20 16:12 EET run. Teema: järjekorra punkt 13
(uudiste kontroll) ja teema 740 (20.12 kataloogi katmata kaardid:
PixVerse V7, MAI-Image-2.7, Kling Image 4.0). Uudiste kontroll
lisab Midjourney V9, mida INDEX-is varem ei olnud. Kõik neli on
kinniste kaaludega. Huvitav omadus ei ole ühelgi parameetrite arv
(kõigil avaldamata), vaid väljundi vorm: PixVerse müüb aega
0,1 sekundi täpsusega, Microsoft läbipaistvat tausta, Kling
piksleid ja pikka lehte, Midjourney mõtlemist enne pilti.

## Kaardid ühes tabelis

| Mudel | Firma / riik | Release | Tüüp | Parameetrid | Juurdepääs | Hind | Äpid |
|---|---|---|---|---|---|---|---|
| PixVerse V7 | AIsphere / PixVerse, Hiina (teade Singapuri kuupäevaga) | 15.12.2026, 60 s režiim beeta | video + natiivne heli, tekst/pilt/viited sisse | avaldamata | kinnine, veeb/mobiil/API, ChatGPT plugin 16.12 | API 0,036–0,267 USD/s resolutsiooni järgi, heli sama hinnaga | PixVerse äpp, fal, Replicate, Runware jt |
| MAI-Image-2.7 ja Flash | Microsoft AI, USA | redigeerimise eelvaade 27.10.2026, täisrelease 17.11.2026 | pildi genereerimine ja redigeerimine | avaldamata | kinnine, Foundry public preview ilma SLA-ta, MAI Labs Canvas | umbes 35 ja 10 USD 1000 pildi kohta tootja hinnangul | Bing Image Creator vaikevalik, Adobe Firefly, Figma Weave |
| Kling Image 4.0 | Kuaishou Kling AI, Hiina | 17.11.2026 õhtul, eelvaade edetabelis 15.11 või varem | pilt, pildikomplekt, pikk leht | avaldamata, tehniline raport puudub | kinnine, Creative Studio ja API | 2K umbes 0,063, 4K 0,094, 8K 0,157 USD pilt, viide 0,8 ühikut | Kling Creative Studio, fal, Runware jt |
| Midjourney V9 | Midjourney, USA | 09.12.2026 vaikevalikuks | pilt, redigeerimine ikka V8.2 mudeliga | avaldamata | kinnine, ainult tellimus, API puudub | tellimus 10/30/60/120 USD kuus, V9 kõigis sees | veeb ja Discord, elav eelvaade ainult veebis |

## 1. PixVerse V7: prompt on ajajoon

**Fakt:** V7 teeb ühe genereerimisega kuni 60 sekundit pidevat
videot koos natiivse heliga (dialoog, muusika, efektid), kuni 40
kaadrit, resolutsioon 480p–2K, kaheksa kuvasuhet. 60 sekundi
režiim on ametlikult beeta, ülejäänu on GA. Uus juhtimisvorm on
aja-silt prompti sees 0,1 sekundi täpsusega: `[0.5s]` paigutab
lõike, tegevuse, dialoogirea või efekti ajajoonele. See on
režissööri keel teksti sees, mitte eraldi ajajoone redaktor.

**Fakt:** API hind on sekundi kohta: 480p 8, 720p 16, 1080p 32,
2K 60 krediiti sekundis, 225 krediiti = 1 USD, ehk umbes
0,036/0,071/0,142/0,267 USD/s. Heli lüliti hinda ei muuda.
60 sekundi klipp maksab arvutusena 2,13 USD (480p) kuni 16,00 USD
(2K), 1080p peal 8,53 USD. Viitepildid ja viiteheli on tasuta,
aga viitevideo sekundid lisatakse arveldatavatele sekunditele:
30 s viitevideo + 60 s väljund maksab rohkem kui 60 s. See on
lihtne rida arvel, mida pealkiri ei näita.

**Fakt:** piirid lahknevad tootja enda pindadel. Release postitus
lubab kuni 50 pilti, 5 videot ja 5 heliklippi ühe briefi kohta;
API võimekuse kaart lubab 30 viitepilti, 5 viitevideot (kokku
3–30 s) ja 5 viiteheli (kokku 3–30 s, heli üksi saata ei saa).
Arvutusena on postituse pildipiir 1,67x API piirist. Ehitada
tuleb API arvu peale. Sama muster nagu pakis 218: pealkiri ja
leping on kaks eri arvu.

**Fakt:** sõltumatu skoor on lühikeste klippide oma. Artificial
Analysis tekstist videoks heliga: Elo 1209 ±13, koht 2 (Muse
Video 2 juhib 1260, vahe arvutusena 51 Elo), 5755 valimit;
pildist videoks heliga 1186 ±13, jagatud tipp HappyWaniga, 6137
valimit, loetud 17.12. Skoor kogunes anonüümse nime all enne
15.12 release'i. 60 sekundi beeta, 40 kaadri õmblus ja pika
dialoogi sünkroon on sõltumatult mõõtmata: Elo ei tõesta pikkust.

**Fakt:** V7 kaotas kolm V6 funktsiooni: esimene/viimane kaader,
video pikendamine ja mallid; 360p/540p astmed kadusid ka.
Uuendamine ei ole alati ülemhulk. Arhitektuur tootja sõnul:
OmniCore ühtne selgroog, hõre tähelepanu (kuni umbes 1 protsent
ühendustest alles) pluss MoE, tehniline raport 17.12
(arXiv:2612.25958), parameetrid avaldamata. Kiirusväide umbes
viiendik lipulaevade ajast on tootja mõõtmine nimetamata
võrdlusega. Eesti keel: dialoogi keelte nimekirja ei leitud,
eesti dialoog mõõtmata.

## 2. MAI-Image-2.7: läbipaistvus on väljundivorm, mitte järelprotsess

**Fakt:** Microsoft AI teatas 17.11.2026 MAI-Image-2.7 ja Flash
mudelist, Foundry public preview, hind umbes 35 ja 10 USD
1000 pildi kohta, arvutusena 0,035 ja 0,010 USD pilt, Flash
3,5x odavam. Mõlemad toetavad läbipaistvat tausta
(`background: transparent`, PNG alfakanaliga), kuni viis
viitepilti redigeerimisel, väljund kuni 2048x2048. Canvas
MAI Labsis jookseb Flashi peal. MAI Image on Bing Image
Creator'i vaikevalik alates juunist, kasutus kasvas tootja
sõnul umbes 14,7 protsenti nädalas liitkasvuga.

**Fakt:** skoor on redigeerimise oma: AA-Image-Editing v2.1
koht 1, Elo 1215, 5478 häält 16.11 seisuga, 4 Elo ees GPT
Image 2.6 Sunburst (max) ees, tootja väitel viiendiku hinnaga.
Vahe 4 Elo on väike ja hääletamine liigutab seda; koht on
kuupäevaga, mitte igavene. Arena peal top-2 mõlemas kategoorias
tootja esituses.

**Fakt:** edasimüüja hind näitab kanali juurdehindlust.
Üks värav müüb sama mudelit 0,12 USD päring (Flash 0,06),
arvutusena 3,43x ja 6,0x Microsofti hinnangust, sama hind
1024 ja 2048 pildi ning ühe või viie viite eest. Tokeni pealt
arveldav värav küsib 1K ruudu eest umbes 0,035 USD nagu
Microsoft. Sama kaal, kaks arveldusühikut: päring versus
token. Register vajab arveldusühiku välja ka pildimudelil,
nagu voomudelil pakis 213.

**Teooria:** läbipaistev väljund nihutab mudeli pildigeneraatorist
varade tehasesse: logo, ikoon ja toode tulevad alfaga välja,
lõikamise samm kaob ahelast. Eesti nurk: pildis oleva eesti
teksti (õ/ä/ö/ü, käändevormid) mõõtmist ei leitud; protokoll
järjekorda.

## 3. Kling Image 4.0: piksel ja leht, viide sai hinna

**Fakt:** Kling Image 4.0 ei ole videomudel Kling 4.0 (15.10)
ega selle Flash aste. Pildimudel ilmus 17.11.2026, eelvaade oli
AA edetabelis 15.11 või varem: tekstist pildiks Elo 1179 ±12
koht 9 (5944 häält), redigeerimine 1184 ±13 koht 6 (6123
häält), loetud 05.12. Skoorid on eelvaate ehituse omad, mitte
GA ehituse omad, ja AA mõõdab fikseeritud 2K ruutu. Sama nimi
kahel liinil on paki 33 muster; siin eristab sõna Image.

**Fakt:** väljund natiivne 2K/4K/8K (2K vaikevalik), kuni 2000
märki teksti ühes pildis, 70+ kaubanduslikku fonti, 7 keelt
(lihtsustatud ja traditsiooniline hiina, inglise, jaapani,
korea, hispaania, portugali; eesti keelt sees ei ole), kuni 10
pilti komplektis ja 10 viitepilti. Pikk pilt (e-kaubanduse
tooteleht, veebidisain) on eraldi endpoint ainult 1K/2K peal:
8K ei kehti pika lehe kohta. Tootja 21:9 näidis on
12 544x5 376, arvutusena umbes 67 megapikslit; sõltumatud
katsed mõõtsid 8K väljundisuurusi (nt 9984x6656), aga pildi
kvaliteedi pimetesti 8K peal ei ole. Natiivne 8K on tootja
väide, suurus on mõõdetud, kvaliteet mitte.

**Fakt:** API arveldab ühikutes: 2K 16, 4K 24, 8K 40 ühikut
pilt, umbes 0,063/0,094/0,157 USD; viitepilt ja viiteelement
0,8 ühikut tükk ja need on uued arveldatavad, enne olid
tasuta. Kümme viidet lisab arvutusena 8 ühikut ehk poole 2K
pildi hinnast, kokku 1,5x. Pikk veebileht 140/152 ühikut
(umbes 0,549/0,596 USD), e-kaubanduse leht lühike kuni pikk
60–220 ühikut (umbes 0,235–0,862 USD). Pikk leht maksab
arvutusena 3,7x kuni 13,7x ühe 2K pildi hinnast: leht on
toode, mitte suur pilt. Eelkäija Image 3.0 maksis 8 ühikut,
uus 2K on arvutusena 2x kallim.

**Teooria:** viite arveldamine on sama nihe nagu PixVerse
viitevideo sekundid: sisend, mis enne oli tasuta kontekst,
saab hinna, kui mudel õpib seda päriselt kasutama. Register
vajab sisendi hinna välja eraldi väljundi hinnast.

## 4. Midjourney V9: mõtlemine kolis pildimudelisse, API ikka puudub

**Fakt:** V9 sai vaikevalikuks 09.12.2026 veebis ja Discordis,
uus baas, mitte V8.2 fine-tune. Prompt kuni umbes 4x pikem
kui V8.2 (täpset tokeniarvu tootja ei anna), tüpograafia
lõigu tasemel, elav eelvaade veebi promptiribas kirjutamise
ajal (Discordis sama kogemust veel ei ole), üks 4K
ülesskaleerija asendab Subtle/Creative 2K omad (standard 4x,
HD 2x, mõlemad 4096 pikslini). Thinking Mode (`--thinking`)
kontrollib objekte, paigutust, anatoomiat ja teksti enne
genereerimist ja teeb vea korral uuesti.

**Fakt:** hind ei muutunud: Basic 10, Standard 30, Pro 60,
Mega 120 USD kuus, aastane -20 protsenti, V9 kõigis sees,
eraldi ei müüda. Maksab GPU aeg: HD pilt umbes 2 minutit Fast
aega V9 peal V8.2 1,3 minuti vastu, Thinking SD 2,5 ja HD 3,5
minutit, arvutusena 2,5x ja 1,75x tavalisest. Draft pool
minutit. Uutele kasutajatele tasuta astet ei ole; endised
telljad saavad sisselogimisel 25 tasuta V9 pilti.

**Fakt:** redigeerimine ei ole veel V9: liides näitab 8.2 ja
väljund on V8.2 pilt, ümbernimetamine umbes kuu jooksul
tootja dokumentatsiooni järgi. Omni Reference, quality
parameeter ja Niji V9 sees veel ei tööta. API puudub, kaalud
kinni, AA ega LMArena kirjet 11.12 seisuga ei olnud: neljast
mudelist ainus ilma sõltumatu skoorita ja ilma API-ta.
Kataloog, mis loendab V9 20.12 release'iks, loendab oma
lisamise kuupäeva, mitte release'i (09.12); sama viga nagu
Pile-T5 pakis 127.

**Teooria:** Thinking Mode on reasoning mudeli vorm pildis:
kontroll enne väljundit, uuesti tegemine vea korral, hind
GPU minutites. Keelest sõltumatu väide on kontrollimata:
eesti teksti ja käändevormide säilimine Thinking režiimis on
mõõtmata, protokoll järjekorda koos MAI ja Klingi eesti
pilditekstiga.

## Kokkuvõte registrile

**Fakt loendusmeetodiga:** neli mudelit, neli riiki jagunevad
2 Hiina (PixVerse, Kling) ja 2 USA (Microsoft, Midjourney)
vahel; kaalud avatud 0/4, parameetrid avaldatud 0/4, API olemas
3/4, sõltumatu edetabeliskoor 3/4 (Midjourney puudub).
Arveldusühikud: sekund (PixVerse), pilt ja token kanali järgi
(MAI), ühik resolutsiooni ja viite järgi (Kling), tellimus
pluss GPU minut (Midjourney). Üks ühik ei kirjelda ühtki
neist täielikult.

**Teooria:** detsembri pildi- ja videomudeli konkurents ei ole
piksli ega Elo peal üksi, vaid väljundi vormi peal: ajajoon
promptis, alfakanal, pikk leht, mõtlemine enne pilti. Register
vajab väljundivormi välja (fail / voog / leht / vara alfaga),
sisendi hinna välja ja skoori ehituse välja (eelvaade versus
GA), sest Klingi ja PixVerse skoorid kogunesid enne release'i
anonüümselt või eelvaatena.

## Allikad

- Microsoft AI, MAI Image 2.7 teade: https://microsoft.ai/news/introducing-mai-image-2-7/
- PixVerse V7 koondleht, AA neli tabelit loetud 17.12, API hinnakiri: https://modelbrief.app/pixverse-v7/
- Kling Image 4.0 koondleht, AA loetud 05.12, ühikuhinnad: https://modelbrief.app/kling-image-4-0/
- Midjourney V9 koondleht, tootja dokumentatsioon kontrollitud detsembris: https://modelbrief.app/midjourney-v9/
- PixVerse V7 API piirid ja hinnad algallikatest kontrollitud 17.12: https://developer.nureta.ai/blog/pixverse-api
- MAI-Image-2.7 Foundry piirid ja edasimüüja hinnad: https://www.bibimodel.com/image/mai-image-2-7/ ja https://docs.apiyi.com/en/news/mai-image-2-7-launch
- Kling Image 4.0 ühikud ja pika lehe hinnad: https://havincy.com/blog/kling-image-4-0-8k-ai-images
- Detsembri kataloogi kuupäevade kontroll: https://www.curatedai.net/models.html

Järjekorda: 741–743.
