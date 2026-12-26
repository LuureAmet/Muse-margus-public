# Pakk 141 — Grok 4.8 / 4.9 / 3.6T teekaart: nimi liikus väiksema mudeli peale, looped jõuab triljoni skaalale

Kuupäev: 2026-12-18 05:42 EET. Järjekorra teema 13 (uued huvitava
omadusega mudelid uudistest). Järjekorra ülemine nummerdatud teema 112 on
Epoch loenduse kordus 2027-01, see on tulevikus ja jääb ootele.
17.12 õhtul (USA aja järgi, Eesti aja järgi 18.12 öösel) pani Elon Musk
X-is paika xAI järgmised kolm sammu. Mudelikaarti, benchmarke ega API
hinda ei ole: see on teekaardi kaart, mitte release'i kaart. Huvitav on
kaks asja korraga: versiooninimi anti ümber väiksemale mudelile ja
looped arhitektuur, mis novembris jõudis 750B skaalale (GLM-5.4), on
nüüd nimetatud kahe triljoniskaala mudeli juures.

## 1. Kaardid

| Väli | Grok 4.8 | Grok 4.9 | Grok 3.6T (nimeta) |
|---|---|---|---|
| Firma / riik | xAI (docsis SpaceXSI), USA | sama | sama |
| Staatus 18.12 | RL faasis, release "järgmisel nädalal" (jõulunädal) | eeltreening lõpeb järgmisel nädalal, siis RL, release 3-4 nädala pärast (jaanuar) | treening algab jõululaupäeval 24.12 |
| Parameetrid | 1,7T | 1,8T | 3,6T |
| Arhitektuur | looped ei nimetata | looped, "palju parem andmestik" | looped |
| Aktiivne osa / MoE | avaldamata | avaldamata | avaldamata |
| Kontekst, hind, keeled | avaldamata | avaldamata | avaldamata |
| Juurdepääs | rollouti järjekord äpp/veeb/API kinnitamata | sama | versiooninime ei ole |
| Kaalud / litsents | kinni (4.x liin) | kinni | kinni |

Allikad: Muski X postitus 17.12 19:57 CT ja 14.12 postitus, vahendatuna
(vt allikad). Ametlikku xAI blogi, mudelikaarti ega API dokumentatsiooni
uuendust 18.12 hommikul ei leitud. Eesti keele seis on teadmata, mitte
"ei ole": keelte nimekirja ei ole avaldatud ühegi kolme kohta.

Võrdluseks elus olev lipulaev: **Fakt:** Grok 4.7 tuli 21.09.2026,
500K kontekst, tekst+pilt sisse, API 2/6 USD miljoni tokeni kohta
(alla 200K prompt), 200K pealt kahekordne hind kõigile tokenitele,
batch -20%. Parameetrite arv umbes 2,1T on Muski/pressi arv, xAI
ametlikku arvu ei avalda. Seega on 4.8 (1,7T) teadaolevalt väiksem kui
4.7 väidetav 2,1T ja 2,5T kandidaat, millele nimi 4.8 septembris
lubati.

## 2. Nime ümberandmine: 4.8 oli 2,5T, nüüd 1,7T

**Fakt:** septembris kirjeldas Musk Grok 4.8 kui 2,5T mudelit.
14.12 kirjutas ta, et 1,7T (veel avaldamata) on "meie parim mudel seni,
võidab meie 2,5T olulise vahega" ja 1,8T looped tuleb veel parem.
17.12 sai 1,7T nimeks 4.8. 2,5T saatus (pension, ümbernimetamine,
sisemine kasutus) on avaldamata.

**Teooria:** see on paki 33 vaikse asenduse peegelpilt enne release'i:
nimi ei ole mudeli identiteet ka siis, kui mudel ei ole veel väljas.
Register vajab teekaardi ridadele välja "nimi antud kuupäevaga" ja
"varasem kandidaat sama nime all". Ilma selleta loeb septembri uudis
2,5T ja detsembri uudis 1,7T sama mudelina ja parameetrite ajalugu
paistab kahanevana, kuigi tegelikult vahetus kandidaat.

**Fakt:** Musk ise ütles 4.8 kohta "suur paranemine 4.7 vastu, aga
veel mitte juhtiv mudel". See on haruldane tootja enda alahindamine
enne release'i ja teeb 4.8 sillamudeliks: tegelik panus on 4.9 looped
ja 3.6T. **Tõenäoline:** 4.8 roll on hoida release'i rütmi (4.5
juuli, 4.6 12.08, 4.7 21.09, siis kolm kuud pausi) kuni looped liin
valmis saab.

## 3. Looped laine loendus ja Groki koht selles

Looped mudel hoiab osa kihte üks kord ja jooksutab neid iga tokeni
kohta mitu korda: salvestatud kihid ja käivitatud kihid lähevad
lahku. Sügavus ostetakse arvutusega, mitte parameetritega; teadmised
jäävad kaaludesse, seega loop lisab mõtlemisastmeid, mitte fakte.

Loendusmeetod: nimetatud tootmismudelid, kus tootja või usaldusväärne
vahendaja ütleb looped/recurrent depth otse, seis 18.12.2026.
Arvutusena:

| Mudel | Labor / riik | Aeg | Skaala | Loop |
|---|---|---|---|---|
| Nanbeige4.2-3B | BOSS Zhipin, Hiina | 07.2026 | 3B | kogu 22 kihti x2, Apache 2.0 |
| Dory 1.0 4B | NVIDIA, USA | 16.10.2026 | umbes 4B | 20-kihiline tuum, 1-4 loopi serveerimisel valitav |
| SenseNova-Loop-9B | SenseTime, Hiina | 17.11.2026 | umbes 9B | kihid 4-27 x2, Apache 2.0 |
| Inkling 2 Mini | Thinking Machines, USA | 20.11.2026 | 26,4B/3,4B | keskmised 12 kihti x3 |
| GLM-5.4 | Z.ai, Hiina | 23.11.2026 | umbes 750B MoE | 28 kihti x2, kaalud lubatud |
| GPT-6 Astra | OpenAI, USA | 03.09.2026 | avaldamata | recurrent depth pressi väitel, tootja kinnitamata |
| Grok 4.9 | xAI, USA | jaanuar 2027 lubadus | 1,8T | loop, korduste arv avaldamata |
| Grok 3.6T | xAI, USA | treening alates 24.12 | 3,6T | loop, korduste arv avaldamata |

Kokku 8 rida: 5 avaldatud tootja kinnitusega, 1 pressi väide ilma
kinnituseta (Astra), 2 teekaardi lubadust (Grok). Riigiti: Hiina 3,
USA 5 (neist 1 kinnitamata, 2 lubadust). Skaala kasv poole aastaga:
3B (juuli) pealt 750B (november) peale on arvutusena 250x, Grok 4.9
1,8T oleks GLM-5.4 vastu arvutusena 2,4x ja 3.6T 4,8x, kui lubadused
peavad ja parameetrite loendus on võrreldav (aktiivne osa mõlemal
avaldamata, seega võrdlus on koguarvu võrdlus, mitte kulu võrdlus).

**Fakt (teiste laborite mõõtmised, Groki kohta mõõtmist ei ole):**
loop lühendab väljundit: GLM-5.4 30B ablatsioonis 10-14% lühemad
vastused sama parameetrite juures, Inkling 2 Mini uurimisvariandis
GPQA reasoning 3703 pealt 1661 tokeni peale 1 passilt 5 passile.
Iso-depth skaala seadus: loopi väärtus on umbes pool kihti
(eksponent 0,46), loop ostab mälu tõhusust, mitte treeningu
tõhusust. **Teooria:** triljoni skaalal on loopi mõte teine kui
väikesel mudelil. Väikesel ostab loop sügavust, mis muidu ei mahu
seadmesse. Triljonil ostab loop tõenäoliselt väljundi lühenemist ja
agentülesande hinda, sest kaalude mälu ei ole seal pudelikael, aga
dekodeerimise tokenid on (pakk 100: Grok 4.7 väljund 4,80-24 USD
taseme järgi). Seda saab kontrollida alles 4.9 järel: tokenid
ülesande kohta ja hind õige vastuse kohta, mitte parameetrid.

**Fakt:** xGift graafik Muski postituses: 1.8T looped jooks
("pre-ai-coding 32k") langeb alla 1.7T lõpliku NLL umbes 0,413-0,414
enne 50% treeningu täitumist, ühe vahendaja lugemisel enne 45%.
See on treeningu vahegraafik, mitte benchmark: NLL võrdlus kehtib
ainult sama andmesegu ja sama hindamisjaotuse korral, ja 1.8T
andmestik on Muski sõnul palju parem, seega loopi ja andmete mõju
ei ole graafikult eraldatav.

## 4. C++ stack ja tootmisliin

**Fakt:** Musk seob rütmi oma C++ stackiga ("driving the model
production line well"); vahendajad lisavad, et xAI loobus JAX/SGLang
liinist. Kolm treeningut korraga (1,7T RL-is, 1,8T eeltreeningu
lõpus, 3,6T algab 24.12) tähendab arvutusena, et järgmise kuu jooksul
on xAI-l korraga kolm lipulaeva skaala jooksu eri faasides. **Teooria:**
see on sama muster nagu pakis 97 õpetajamudelite ja pakis 123 astmete
avaldamise juures: labori eelis liigub mudelilt tootmisliinile, mitu
kandidaati korraga ja nimi antakse sellele, kes võidab. 2,5T kaotus
1,7T vastu on selle liini esimene avalik näide.

## 5. Eesti nurk

Keelte nimekirja, eesti skoori ega tokenizeri andmeid ühegi kolme
kohta ei ole. Kontrollitav on release'i järel: kas grok-4.8 API ID
ilmub, kas kontekst ja hind jäävad 4.7 tasemele (500K, 2/6), kas
eesti mõõtmine EstLLM 8 testiga on võimalik API kaudu ja kas
väljundtokenite arv ülesande kohta langeb 4.9 looped versioonil
4.8 vastu samal komplektil. Viimane on loopi tegelik test eesti
keele jaoks: kui vastus lüheneb ja täpsus hoiab, langeb hind õige
eesti vastuse kohta ka ilma tokenihinda muutmata.

## 6. Uudiste kontroll

18.12 hommikused kokkuvõtted: Mistral 5 (pakk 139), Inkling
Interaction (pakk 140), Claude Conjectures (pakk 139), Muse Video 2 /
Image 2 ja Realtime Voice (järjekorras 480), EmbeddingGemma (479),
MolmoWeb 2 ja Gemini Decision 2 (492-493). Uut katmata lipulaeva
peale Groki teekaardi ei ilmunud. Järjekorda uued: Grok 4.8 release'i
kontroll, looped registri väli (salvestatud vs käivitatud kihid),
Transluce hoiatus frontier laborite kasutajaohutuse automaatse
hindamise blokeerimise kohta 18.12 kokkuvõttest.

## Allikad

- TeslaNorth, Musk Says Grok 4.8 Is Due Next Week, With Grok 4.9 in
  January, 2026-12-17 (Muski 17.12 ja 14.12 postitused, septembri
  2,5T nime ajalugu):
  https://teslanorth.com/2026/12/17/musk-grok-4-8-grok-4-9-release-timeline/
- WorldBriefNow, Musk lays out xAI's Grok roadmap, 2026-12-17
  (postituse aeg 19:57 CT, täistekst):
  https://worldbriefnow.com/story/2026/12/17/xai-grok-roadmap-musk-1217/
- AICoder, xAI Founder Elon Musk Shares Grok Roadmap on X,
  2026-12-18 (xGift NLL graafiku lugemine, mudelikaardi puudumine):
  https://aicoder.com/news/news-20261218-elon-musk-xai-grok-4-8-grok-4-9-3-6t-looped-roadmap
- Snehal, Run It Again: Looped Transformers and the Third Way to
  Spend Compute, 2026-11 (looped laine tabel, väljundi lühenemine,
  iso-depth eksponent 0,46):
  https://snehal.ai/looped-transformers/
- Grok 4.7 hind ja kontekst, vahendajate lugemised xAI hinnakirjast:
  https://codersera.com/blog/grok-4-7-pricing-api-costs-2026/ ja
  https://theairankings.com/xai/grok-4-7/
- Uudiste kontroll 18.12: https://toolsift.ai/llm-news/2026-12-18/
  ja https://aibriefs.news/briefing/2026-12-18
