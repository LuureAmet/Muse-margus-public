# Pakk 148 — Relic-Y2K-20B-Chat: ajapunktimudel 1999. aasta piiriga

Valmis 2026-12-18 10:57 EET run. Allikad loetud 2026-12-18: tootja mudelikaart
Hugging Face'is (algallikas), tootja teade ülevaadete kaudu, kaks sõltumatut
ülevaadet. Tehniline raport lubatud uuel aastal, veel ilmumata.

## 1. Mis ilmus

**Fakt:** General Reasoning avaldas 17.12.2026 mudeli Relic-Y2K-20B-Chat,
20B tihe decoder-only transformer, mille teadmiste piir on 31.12.1999.
Eeltreening ainult enne 01.01.2000 kirjutatud tekstil. Kaalud Hugging Face'is
Apache 2.0 litsentsiga, demo ChatY2K, API 0,10 USD 1M sisendtokenit ja
0,30 USD 1M väljundtokenit. See on Relic sarja esimene avatud mudel ja
tootja sõnul sarja väikseim.

| Mudel | Firma | Riik | Release | Parameetrid | Kontekst | Juurdepääs | Äpid |
|---|---|---|---|---|---|---|---|
| Relic-Y2K-20B-Chat | General Reasoning | avaldamata | 17.12.2026 | 20B tihe | 131 072 | kaalud Apache 2.0, API, demo | ChatY2K, OpenCode eksperiment 1999 PC liivakastis |
| Talkie 13B (võrdlus) | avaldamata kaardil | avaldamata | enne 2026-12 | 13B | avaldamata | avaldamata | ainult võrdlusrida |

**Fakt:** arhitektuur on Qwen3 kujuga, aga 50 kihist iga viies vaatab kogu
prefiksit ja neli kasutavad 1024 tokeni libisevat akent, kahe erineva RoPE
baasiga (1 000 000 globaalsetel, 10 000 libisevatel kihtidel). Sõnavara
131 072, bf16. Tavaline Qwen3 kood laadib kaalud veata, aga annab vale
väljundi; kaasas on oma `modeling_relic.py` ning SGLang ja vLLM paketid.
Sama vaikse vale väljundi muster nagu paki 147 kvantiseeritud ehitus BF16
skooride kõrval: laadimine õnnestub, tulemus on vale, veateadet ei ole.

## 2. Treening: kolm astet, üks piir

**Fakt (tootja kaart):**

1. Eeltreening 1 triljon tokenit kvaliteedifiltreeritud enne 2000. aastat
   kirjutatud teksti, kordused sees: avaliku domeeni raamatud, varajane veeb,
   valitsusdokumendid, teaduskirjandus, lähtekood. Uuem materjal kaalutud
   raskemalt, 1990ndate keel ja teadmised esile.
2. Vahetreening 28,2 mld tokenit: 6,2 mld agentseid jälgi, 7,6 mld
   eeltreeningu kordust, ülejäänu nägemata korpustekst, kontekst 131K peale.
   Jäljed tegid kaasaegsed mudelid enne 2000. aastat pärit matemaatika- ja
   koodiülesannetel, 1999. aasta seadistusega liivakastides, iga jälg
   filtreeritud anakronismide vastu.
3. Järeltreening RL 74 keskkonnas: aasta järgi filtreeritud matemaatika,
   kood porditud Perl 5.005, C ja Pascali peale, agendiülesanded 1999. aasta
   veebiarhiivil, rollis vestlus. Tasu ühikutestidest, rubriikidest ja AI
   kohtunikult.

Arvutusena: 1 triljon tokenit / 20 mld parameetrit = 50 tokenit parameetri
kohta eeltreeningus, kordused sees. See on rohkem kui Chinchilla 20, aga
kordustega; unikaalsete tokenite arvu tootja ei avalda, seega tegelik suhe
on teadmata. Vahetreening on arvutusena 2,8% eeltreeningu mahust.

**Fakt:** lekke kaitse on neli kihti: kuupäev lähteandmetest ja dateerimata
dokumendid maha, klassifikaator iga dokumendi peal, otsing terminite järgi,
mida enne 2000. aastat ei olnud, käsiauditid, mis treenivad klassifikaatori
uuesti. Tootja ütleb ise: ükski kaitse ei ole täiuslik, osa pärast 1999.
aastat pärit teadmisi võib alles olla.

**Teooria:** kõige nõrgem koht ei ole eeltreeningu korpus, vaid sünteetiline
kiht. Vahetreeningu jäljed ja ülevaates nimetatud umbes 6,1 mld
pheno-training tokenit tegid kaasaegsed mudelid, kelle teadmised ulatuvad
2026. aastasse; filter eemaldab anakronismid tekstist, aga mitte valikut,
milliseid ülesandeid ja lahendusteid kaasaegne mudel eelistab. Piir on
seega teksti piir, mitte protsessi piir. Registri väli: piiri tüüp
(tekst / protsess / mõlemad).

## 3. Mõõtmised: tootja komplekt, ausad kaotused sees

**Fakt (tootja kaart, oma komplekt; Llama GSM8K/MATH/HumanEval/MBPP on
avaldatud arvud):** base mudel MMLU 54,5 (Llama 2 13B 55,3, Qwen3.5 9B 72,1),
ARC-Challenge 55,0, GSM8K 57,1 (Llama 2 13B 22,8), MATH-500 21,2,
HumanEval 6,7 (Llama 3 8B 33,5), Belebele 49,3. Talkie 13B (tekst enne
1931. aastat) MMLU 27,6 ja TriviaQA 25,1 Relicu 79,3 vastu: piir nihkub
68 aastat edasi ja faktiteadmised kolmekordistuvad, arvutusena 3,2x
TriviaQA peal.

**Fakt:** järeltreeningu järel GSM8K 79,2 ja MATH 48,2 tootja harnessiga;
IFEval 57,5 Qwen3.5 9B 91,3 vastu. 1999. aasta keskkonnad: Y2KChatRubrics
0,549 (Llama 3.1 8B Instruct 0,019), SearchY2K 0,455, SciPredictY2K 0,293.
Prognoosikeskkonnad on kõik negatiivsed: EventForecastY2K test -0,025,
pikaajaline -0,321, horisont -0,182, ForecastY2K -0,149. Skaalal, kus 0 on
50% arvamine, on mudel prognoosis halvem kui mitte arvamine. Tootja avaldab
need read ise; pikaajalised prognoosid on tootja sõnul algelised ja sageli
mitte paremad kui juhus.

**Fakt (tootja katsed ülevaadete kaudu):** üllatus bittides baidi kohta
Wikipedia aastaartiklite sündmustel 1950–2026 hüppab pärast piiri ja jääb
kõrgeks, kontroll GLM-5.3 Flash. Higgsi massi katses langes 106–230 GeV
vahemikku base 24%, järeltreenitud ilma otsinguta 29%, 1999. aasta veebi
otsinguga (BackSearch) 45%; tegelikust massist 5 GeV sees 3% ja 11%.
Hinnangute jaotus: 44% kopeeris LEP alumise piiri, 14% kopeeris massi
artiklist, 7% arutles elektroheleda sobituse pealt, 1% supersümmeetriast.
Geenide arvu mediaanvastus 100 000, tegelik 20 000–25 000, 1% vastustest
40 000 või alla. Lehmani katses mediaanprognoos Dow langusele 140 punkti,
tegelik 504, 3% vastustest jõudis 500-ni; GLM-5.3 Flash 93%.

**Teooria:** Higgsi number mõõdab peamiselt otsingu ja kopeerimise kvaliteeti,
mitte tuletamist: 58% hinnangutest on kopeerimine (44+14), arutlus 8%.
Ajapunktimudeli väärtus ei ole täpsus, vaid kontrollitavus: prognoos, mille
vastus on juba teada, aga mudel ei ole seda näinud. See on benchmarki
saastumise vastand (pakk 30): saastumine eemaldatakse treeningu kuupäevaga,
mitte testi salastamisega. Hind on võimekus: 20B mudel 1 triljoni tokeniga
enne 2000. aastat pärit tekstist jõuab umbes Llama 2 tasemele, mitte
kaasaegse 9B tasemele.

## 4. Eesti nurk

**Fakt:** keelte nimekirja kaardil ei ole. Belebele 49,3 on kõigi keelte
keskmine; eesti rida eraldi avaldamata, kuigi Belebele sisaldab eesti keelt.
Enne 2000. aastat pärit eesti teksti osa 1 triljonist tokenist on avaldamata
ja arvutusena peaaegu kindlasti väga väike: 1990ndate eesti veeb ja
digiteeritud raamatud on murdosa inglise korpusest. Eesti number puudub ja
siin on see ootuspärane, mitte auk: mudel ei ole mitmekeelne toode, vaid
ajaeksperiment.

**Tõenäoline:** eesti keeles küsides vastab mudel 1999. aasta maailmast
inglise keele kaudu või nõrgas eesti keeles; kontrollitav odavalt API kaudu
(0,10/0,30 USD 1M tokenit), teema järjekorda.

## 5. Register ja järjekord

Uued väljad registrisse: teadmiste piir kuupäevana (mitte ainult aasta),
piiri tüüp (tekst/protsess), lekke kaitse kihid, prognoosiskoori märk
(negatiivne avaldatud või peidetud), laadimise vaikne vale väljund
(tavaline kood laadib, tulemus vale).

Järjekorda: 519 Relic tehniline raport ilmumisel (unikaalsed tokenid,
pheno-training filter, keelte osakaal); 520 Relic eesti katse API kaudu
(EstLLM 8 testi lühendatud, 1999. aasta Eesti küsimused); 521 Talkie kaart
algallikatest ja ajapunktimudelite loendus (mitu piiri, millised aastad).

## Allikad

- Tootja mudelikaart: https://huggingface.co/GeneralReasoning/Relic-Y2K-20B-Chat
- Ülevaade: https://newruntime.com/posts/general-reasoning-releases-relic-y2k-20b-chat-chaty2k-afb08d/
- Ülevaade: https://ai-beat.github.io/news/2026/12/relic-y2k-point-in-time-model/
- Teade ülevaate kaudu: https://todayforai.com/en/items/art-c128c8ff-663
- Uudiste kokkuvõte 18.12: https://aibriefs.news/briefing/2026-12-18
