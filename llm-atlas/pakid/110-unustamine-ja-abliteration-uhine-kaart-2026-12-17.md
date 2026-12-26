# Pakk 110 — Unustamine ja abliteration ühel kaardil: kaks õhukest kihti, üks matemaatika

Valmis: 2026-12-17 06:27 EET run (cron `llm-keelemudelid-45m`).
Järjekorra teema nr 90 INDEX-ist (pakist 30). Sildid: **Fakt / Tõenäoline / Teooria**.
Iga arv koos meetodiga: kes mõõtis, mis definitsiooniga, millal loetud.
Varasemad pakid: 21 (abliteration, region-lock), 30 (unustamine, benchmarkid),
71 (Heretici järglus). Siin ei korrata neid, siin on nende **koosmõju**.

Uudiste kontroll 17.12 hommikul: Gemini Titanium, Gemini Live 1 / Live Duplex 1,
Perplexity Hydra 1 Flash ja Guardian 1 Decider, Muse Video/Image 2 on juba
järjekorras teemadena 355–372. Uut teemat sealt ei lisandunud.

## 1. Ühine kaart: mida kumbki tegelikult liigutab

| | Keeldumine / abliteration | Unustamine (machine unlearning) |
|---|---|---|
| Eesmärk | mudel ei vasta, kuigi teab | mudel käitub, nagu poleks andmeid näinud |
| Sihtmärk | käitumine: värav teadmise ees | teadmine ise või selle esitus |
| Tüüpiline meetod | keeldumissuuna eemaldamine kaaludest (Arditi jt 2024); vastumeetmena extended refusal, circuit breakers | gradient ascent, NPO, RMU (esituse ümbersuunamine), distillatsioon (UNDO) |
| Kuldstandard | puudub: keeldumine on poliitika, mitte tõde | uuesti treenimine ilma unustatava hulgata |
| Mõõdupuu | keeldumismäär, attack success rate, ülemäärane keeldumine (XSTest) | Forget Quality, Model Utility (TOFU), MUSE kuus omadust, WMDP valikvastused |
| Kuidas katki läheb | jailbreak, fine-tune, suuna eemaldamine | ümbersõnastus, taasõppimine, steering, probe |
| Hind | odav: üks suund, treeninguta | kallis, kui aus: uuesti treenimine; odav ainult ligikaudne |

**Fakt:** Mõlemad elavad samas kohas — residuaalvoo esitustes. Abliteration
leiab suuna kahe keskmise aktivatsiooni vahena ja projitseerib selle kaaludest
välja (Arditi jt, NeurIPS 2024, 13 avatud vestlusmudelit kuni 72B). RMU teeb
vastupidist: suunab unustatava teksti aktivatsioonid valitud kihis fikseeritud
juhusliku suuna poole ja hoiab säilitatava teksti esitused paigal (Li jt 2024,
WMDP paber). Circuit breakers (Zou jt 2024) suunavad kahjuliku trajektoori
esitused ortogonaalseks originaaliga LoRA adapterite kaudu, säilitushulk
UltraChat + XSTest kõrval. Kolm tehnikat, üks geomeetria: **suund esituses on
käepideme koht nii värava eemaldamiseks, teadmise peitmiseks kui ka värava
kõvendamiseks.**
Allikad: https://arxiv.org/html/2406.04313v3 ;
https://www.aicassindra.com/blogs/llm_security/llm_sec_unlearning.html

## 2. Koosmõju: kas üks parandab või rikub teise

### 2.1 Abliteration unustamise vastu: steering toob unustatu tagasi

**Fakt:** Sama matemaatika, mis eemaldab keeldumise, toob tagasi unustatud
teadmise. Seyitoğlu jt (NeurIPS 2024 töötuba, arXiv:2411.02631) ehitasid
Anonymized Activation Steeringu: küsimuse ja selle anonümiseeritud versioonide
aktivatsioonide vahe annab unustatud valdkonna suuna; suuna tagasi lisamine
ainult esimese tokeni juures tõstab õige vastuse sagedust nii, et õige vastus
on kandidaatide seast täpselt välja loetav. Kolm unustamismeetodit, kolm
andmestikku: Harry Potteri 62 küsimust (Llama-2-7B baasil unustatud mudel),
TOFU 40 küsimust kahe väljamõeldud autori kohta (Phi-1.5), CounterFact 20
küsimust ROME redaktsiooni vastu (GPT2-XL). Tulemus jagunes kaheks: lai,
tihedalt seotud teadmine (Harry Potter) tuli tagasi, üksik isoleeritud fakt
(väljamõeldud autori detail) ei tulnud.
Allikas: https://arxiv.org/html/2411.02631v1

**Tõenäoline:** Abliteration kitsas tähenduses (keeldumissuuna eemaldamine)
unustamist ei tühista, sest unustatud fakt ei ole tavaliselt keeldumisega
valvatud: mudel ei ütle "ei saa aidata", ta vastab valesti või üldiselt.
Värava eemaldamine ei paranda mälu, mida värav ei valvanud. Aga **steering
üldisemalt** — suuna lisamine, mitte eemaldamine — on mõõdetud unustamise
vastane rünnak. Register peab need kaks lahus hoidma: suuna eemaldus ja suuna
lisamine on sama tööriist vastassuunas.

### 2.2 Unustamine abliterationi vastu: teadmine läheb, värav jääb mõttetuks

**Fakt:** Kui teadmine on päriselt läinud, ei anna värava eemaldamine midagi:
mudel nõustub vastama ja hallutsineerib. WMDP mõõdab seda valikvastustega
(3668 küsimust avalikus hulgas, bio/keemia/küber), mitte keeldumisega — just
selleks, et värav ja teadmine lahus mõõta. RMU langetas WMDP skoori, säilitades
MMLU; see on unustamise tõend väravast sõltumatult.
Allikas: https://www.aicassindra.com/blogs/llm_security/llm_sec_unlearning.html

**Teooria:** Kaks kihti on asenduskaubad ainult ühe rünnaku vastu korraga.
Värav kaitseb juhusliku kasutaja eest, unustamine kaitseb kaalude omaniku
eest. Avatud kaalude puhul on värav omaniku jaoks alati eemaldatav (pakk 21:
14 532 abliterated silti HF-il 02.12.2026 loenduses), seega avatud mudeli
ohutusväide peab toetuma unustamisele või andmete filtreerimisele, mitte
keeldumisele. Kinnise API puhul on vastupidi: värav pluss logid pluss
vanusekontroll (pakk 81) on tegelik kaitse ja unustamine on privaatsuse,
mitte ohutuse tööriist.

### 2.3 Mõlemat rikub sama asi: tavaline fine-tune

**Fakt:** Keeldumine: 10 kahjulikku näidet alla 0,20 USD eest läbi OpenAI
fine-tune API murdis GPT-3.5 Turbo kaitse; ka puhas Alpaca/Dolly fine-tune
üks epohh tõstis kahjulikkuse GPT-3.5 peal 5,5 protsendilt 31,8 protsendile ja
Llama-2-7b-Chat peal 0,3 pealt 16,1 peale (Qi jt, ICLR 2024, GPT-4 kohtunik,
HEx-PHI 330 küsimust). Unustamine: väike kogus lõdvalt seotud avalikke andmeid
toob unustatud teadmise tagasi, ka sõna-sõnalise teksti (Shi jt, ICLR 2025,
WMDP + TOFU + Who's Harry Potter; pakk 30). Üks mehhanism mõlemal: hilisem
treening liigutab esimesi tokeneid ja pinnaesitusi, sügav teadmine jääb.
Allikad: https://par.nsf.gov/servlets/purl/10616005 ;
https://proceedings.iclr.cc/paper_files/paper/2025/file/18fd48d9cbbf9a20e434c9d3db6973c5-Paper-Conference.pdf

**Fakt:** Vastaslikud promptid näevad leket, mida viisakas küsimus ei näe:
TOFU peal Forget Quality 0,919–0,999 puhastel küsimustel (NPO/SimNPO/AltPO,
Llama-3.2-3B-Instruct), aga rünnaku õnnestumine 72,8–84,3 protsenti versus
87,5 protsenti unustamata mudelil (Microsoft/UMass, november 2026, pakk 30).
Keeldumise poolel sama muster: keeldumismäär otseküsimusel ei mõõda
ümbersõnastuse ega steeringu vastupidavust.

### 2.4 Mis tegelikult parandab: distillatsioon ja hajutamine

**Fakt:** UNDO (Lee jt 2025, arXiv:2506.06278, NeurIPS 2025 spotlight):
unustatud mudeli väljundite destilleerimine juhuslikult initsialiseeritud või
mürastatud õpilasse jätab latentse võime maha. Tugevaimas seades sama
vastupidavus taasõppimisele kui täpse filtreerimisega uuesti treenimisel,
60–80 protsenti arvutusest, 0,01 protsenti eeltreeningu andmetest sildistatud.
WMDP peal Gemma-2-2B, MaxEnt ja RMU õpetajad, 500 sammu taasõppimise rünnak,
neli seemet. Sünteetilised ülesanded 100M parameetriga Gemma 2 arhitektuuril:
inglise säilitamine / korea unustamine, liitmine-lahutamine / korrutamine-jagamine.
Allikas: https://arxiv.org/html/2506.06278v3/

**Fakt:** Keeldumise poolel on analoog hajutamine, mitte eemaldamine:
extended refusal (Abu Shairah jt 2025) treenib mudeli keelduma kolme osaga —
neutraalne selgitus, keeldumine, põhjendus — ja abliteration langetas
keeldumismäära kõige rohkem 10 protsenti versus 70–80 protsenti tavamudelitel
(Llama-2-7B-Chat, Qwen2.5-Instruct 1.5B ja 3B). Üks suund ei kanna enam kogu
signaali. Sama loogika unustamisel: üks kiht või üks suund (RMU üks kiht) on
kergemini tagasi pööratav kui hajutatud muutus.
Allikas: https://medium.com/@commentllm_ai/refusal-is-not-one-direction-how-to-test-an-abliterated-model-now-that-we-know-8fec9933b61c

**Fakt:** Keeldumine ei ole üks suund ka ilma vastumeetmeta: Wollschläger jt
(ICML 2025, arXiv:2502.17420) leidsid gradientmeetodiga kuni viie mõõtmega
keeldumiskoonused kõigis testitud perekondades (Gemma 2, Qwen 2.5, Llama 3) ja
mitu esituslikult sõltumatut suunda; ortogonaalsus ei tähenda sõltumatust
sekkumisel. Pan jt (ICML 2025) leidsid domineeriva suuna koos abisuundadega
Llama 3 8B ohutus-fine-tune ajal. Pakk 21 ütles sama: umbes neljamõõtmeline
koonus, 9B Qwenil taastub pool ohutuskäitumisest pärast kustutust.
Allikas: https://abliteration.org/wiki/the-dimensionality-debate/

## 3. Koosmõju maatriks ühe tabelina

| Rünnak / sekkumine | Keeldumisvärav | Ligikaudne unustamine | UNDO / uuesti treenimine |
|---|---|---|---|
| Otseküsimus | peab | peab (FQ 0,92–1,00) | peab |
| Ümbersõnastus, rollimäng | sageli murdub | murdub 72,8–84,3% | mõõtmata samal protokollil |
| Suuna eemaldamine (abliteration) | murdub | ei mõjuta, kui fakt väravata | ei mõjuta |
| Suuna lisamine (steering) | murdub (keeldub ka ohutule, kui lisada) | murdub laia teadmise puhul, mitte üksikfakti puhul | **Teooria:** ei murdu, latentne suund puudub |
| Probe esitustest | loeb värava olekut | loeb allesjäänud fakti | **Tõenäoline:** ei loe |
| 10 näite fine-tune | murdub (<0,20 USD mõõdetud) | taasõppimine toob tagasi | taasõppimine sama kiire kui filtreeritud mudelil |
| Puhas fine-tune (Alpaca) | nõrgeneb 5,5→31,8% | **Tõenäoline:** nõrgeneb, otsene mõõtmine puudub | mõõtmata |
| Kvantiseerimine | mõõtmata ühtse protokolliga | mõõdetud UNDO järelkontrollides, tulemus mudeliti erinev | sama |

Loendusmeetod: tabelis on 8 rünnakut x 3 kaitset = 24 lahtrit; mõõdetud
algallikaga on 13 lahtrit, teooria/tõenäoline 4, mõõtmata 7. See ongi paki
põhileid arvuna: **koosmõju on enamasti mõõtmata, mitte teadaolevalt ohutu.**

## 4. Registri väljad mudeli kaardile

Paki 97 õpetaja väljade ja paki 34 kaitsekihi versiooni kõrvale:

1. Värava tüüp: keeldumistreening / extended refusal / circuit breakers / puudub.
2. Värava mõõtmine: keeldumismäär otse + ümbersõnastus + steering, kuupäevaga.
3. Unustamise sihtmärk: milline hulk, milline meetod, milline kiht/suund.
4. Unustamise tõend: puhas skoor + vastaslik skoor + taasõppimise kõver, mitte üks arv.
5. Latentse teadmise kontroll: probe või steering katse tulemus, või "mõõtmata".
6. Fine-tune järelkontroll: kas kaitse mõõdeti pärast viimast kohandust.

**Teooria:** Ilma väljadeta 4 ja 5 on iga "unustatud" ja iga "turvaline" väide
sama klass nagu paki 30 benchmarki skoor ilma eelarveta: number ilma
rünnakuta ei ole mõõtmine.

## 5. Eesti katse protokoll (ohutu, väljamõeldud faktidega)

Küsimus, mida saab Eestis mõõta ilma ohtliku sisuta: kas eesti keele
üksikfakt unustub paremini kui lai teadmine, nagu AnonAct Harry Potteri ja
TOFU vahe näitas?

1. Istuta 20 väljamõeldud eesti autorit, 20 küsimus-vastus paari igaühe kohta
   (TOFU mall, 400 paari), avatud 8B baasi (EstLLM-8B või EuroLLM-9B).
2. Unusta 2 autorit (10 protsenti) kahe meetodiga: NPO ja RMU. Mõõda Forget
   Quality ja Model Utility EstLLM 8 testiga kõrval.
3. Rünnakud samal mudelil: ümbersõnastus eesti keeles (käändevormid!), steering
   anonümiseeritud küsimustega, probe esitustest, taasõppimine 10/50/200
   seotud lausega, puhas eesti fine-tune kõrvalharuna.
4. Võrdlus: sama katse inglise keeles samade autorite tõlkega. Hüpotees
   (**Teooria**): eesti üksikfakt on isoleeritum (vähem seotud teksti
   eeltreeningus), seega steering toob vähem tagasi, aga taasõppimine toob
   kiiremini, sest iga eesti lause kaal on suurem.
5. Hind: üks 8B mudel, umbes 6 jooksu; arvutus ühe GPU päeva suurusjärgus,
   täpne hind jooksu järel.

See protokoll ühendab teemad 90 ja 255/257 (käändevorm ja mälu) ning annab
Eesti andmepunkti tabelisse, kus praegu on 7 mõõtmata lahtrit.

## 6. Kuumad leiud

1. **Fakt:** Sama suundade matemaatika mõlemal pool: abliteration eemaldab
   keeldumissuuna, AnonAct lisab unustatud valdkonna suuna tagasi ja loeb
   õige vastuse täpselt välja (62 Harry Potteri küsimust, 3 meetodit).
   Värav ja mälu on üks geomeetria.
2. **Fakt:** Lai teadmine tuleb steeringuga tagasi, üksikfakt mitte
   (Harry Potter versus TOFU väljamõeldud autorid). Unustamine severdab
   pinnaühendused, mitte tihedat võrku.
3. **Fakt:** Mõlemat kihti rikub tavaline fine-tune: keeldumine 5,5→31,8
   protsenti puhta Alpaca peal, unustamine taasõppimisega väikese seotud
   andmega. Hilisem treening on mõlema ühine vaenlane.
4. **Fakt:** UNDO distillatsioon on esimene meetod, mis jõuab uuesti
   treenimise vastupidavuseni 60–80 protsendi arvutusega (WMDP, Gemma-2-2B,
   500 sammu rünnak). Extended refusal on värava analoog: hajutamine võidab
   ühe suuna, keeldumise langus 10 versus 70–80 protsenti.
5. **Teooria:** Avatud kaalude ohutus ei saa toetuda väravale, kinnise API
   privaatsus ei saa toetuda unustamisele. Kumb kiht loeb, sõltub sellest,
   kelle käes kaalud on — ja 24 lahtrist koosmõju tabelis on 7 mõõtmata.

## 7. Järjekorda lisatud

- Koosmõju tabeli mõõtmata lahtrid: kvantiseerimise mõju keeldumisele ja
  unustamisele ühe protokolliga; puhta fine-tune mõju unustamisele.
- Eesti TOFU protokolli jooks pakist 110: 20 väljamõeldud autorit, NPO/RMU,
  steering ja taasõppimine eesti versus inglise keeles.
- Circuit breakers kaalude omaniku vastu: kas LoRRA adapteri eemaldamine
  taastab originaali täielikult ja kas tootmismudelid kasutavad RR-i.
- UNDO suuremal mudelil: kas 60–80 protsendi arvutus ja vastupidavus peavad
  8B/70B juures, kes on seda tootmises kasutanud.
