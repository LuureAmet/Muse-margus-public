# Pakk 164 — IBM Granite Switch 4.2 8B Preview: üks Shadow Residual adapter ja 11 aktivatsiooniproobi ühes checkpointis

Kuupäev: 2026-12-18 22:57 EET. Teema järjekorrast 566 (17.12.2026 uudised,
pakist 162). Uudiste kontroll: viimase 45 minuti sees uut kaardistamata
release'i ei ilmunud; 18.12 päeva release'id (Noetra FRONTia, Higgsfield
Soul 2.0, HF harness-adapter, GPT-Live-1.2, Gemini Helium) on pakkides
161–163 või järjekorras teemana 562. See pakk on paki 142 (Switch 4.1.2
otsustusadapter) otsene jätk: sama Switch perekond, üks päev hiljem teine
checkpoint, aga teiste osadega sees.

## Mudeli kaart

| Väli | Väärtus |
|---|---|
| Nimi | Granite Switch 4.2 8B Preview (`ibm-granite/granite-switch-4.2-preview`) |
| Firma/labor | IBM Research |
| Riik | USA |
| Release | 2026-12-17 (mudelikaardi kuupäev) |
| Tüüp | modulaarne LLM: baasmudel + 1 Shadow Residual (SR) adapter + 11 aktivatsiooniproobi ühes checkpointis; preview, mitte tootmisrelease (kaardi enda sõnastus) |
| Baas | Granite 4.2 8B, tihe decoder (GQA, RoPE, SwiGLU, RMSNorm), kontekst 131 072 tokenit, ChatML, thinking vaikimisi sees |
| Parameetrid | baas 8B; koostatud kaardi järgi umbes 9,6B, aga sama rida ütleb lisaks +8,9% — need kaks arvu ei klapi (vt osa 3) |
| Juurdepääs/litsents | Apache 2.0, kaalud Hugging Face'is; backends Transformers ja vLLM; koostatud granite-switch 0.1.2-ga |
| Keeled | baas 12 keelt (en, de, es, fr, ja, pt, ar, cs, it, ko, nl, zh); eesti keelt nimekirjas ei ole; mitmekeelse ohutusproobi keeled nimetamata |
| Äpid/kasutused | üks hostitud endpoint, mis liigub loomuliku keele vastuse, ohutusotsuse ja ühe tokeni klassifikatsiooni vahel; tootmiskasutajat kaardil nimetatud ei ole |
| Huvitav omadus | proob ei genereeri teksti: lineaarne pea ühe peidetud oleku peal annab täpselt ühe sildisõna; SR adapter jookseb teise voona külmutatud baasvoo kõrval ja võtab võtmed/väärtused baasi KV-vahemälust |
| Päritolu | Granite 4.2 8B külmutatud baas + guardian-core SR adapter + 11 proobi; ühist treeningut ei ole, osad arendatakse ja avaldatakse eraldi |
| Staatus | elus, preview; Switch 4.1 liin (otsustusadapter, kõne) elab kõrval edasi |
| Silt | Fakt (tootja mudelikaart; sõltumatut kordust ei ole) |

Allikas: mudelikaart
https://huggingface-proxy.pages.dev/ibm-granite/granite-switch-4.2-preview
(loetud 2026-12-18; sama kaart HF-is
`ibm-granite/granite-switch-4.2-preview`). Baasi taust: IBM Researchi
Granite 4.2 teade https://research.ibm.com/blog/introducing-granite-4-2
(25.08.2026).

## 1. Mis on sees: 12 pesa, 47 silti

**Fakt:** checkpointis on 12 pesa (slot): üks SR adapter ja 11 proobi.
Loendusmeetod: kaardi tabel rida rea haaval, sildid loetud iga rea
sildiveerust.

| Osa | Liik | Sildid |
|---|---|---|
| guardian-core | SR adapter, genereeriv | yes / no (JSON otsus vaba teksti kriteeriumi vastu) |
| safety_guard_en_probe | proob | unsafe / safe |
| safety_guard_multilingual_probe | proob | unsafe / safe |
| answerability_probe | proob | no / yes (kas dokumentidest saab vastata) |
| hallucination_detection_probe | proob | no / yes |
| tool_hallucination_probe | proob | no / yes |
| context_relevance_probe | proob | none / all |
| context_privacy_probe | proob | no / yes |
| sycophancy_probe | proob | yes / no (kas vastus nõustus kasutaja eksliku vaatega) |
| category_routing_probe | proob | 6 silti: reason / math / code / lang / data / follow |
| math_routing_probe | proob | 7 silti: gcd / matrix / none / solve / stats / std / var |
| subtask_routing_probe | proob | 18 silti (logic, lies, space, comp, amps, imo, codegen, complete, plot, connect, spell, fmt, cta, join, simple, story, summary, para) |

Arvutusena: 8 kahendsilti x 2 + 6 + 7 + 18 = 47 sildikohta 11 proobi
peale. Kolm proobi on ruuterid (kokku 31 silti 47-st ehk kaks kolmandikku
sildikohast on marsruutimine, mitte ohutus), viis on RAG-i ja vastuse
kontroll (answerability, hallucination, tool hallucination, context
relevance, context privacy), kaks ohutus, üks sycophancy. See on paki 106
kontrollijate registri ja paki 36 otsustusmudelite klassi kolmas vorm:
kontrollija ei ole eraldi mudel ega adapter, vaid lineaarne pea baasi
enda peidetud oleku peal.

**Fakt:** proobi mehhanism on kaardil lahti kirjutatud. Kontrolltoken
läheb prompti lõppu, pea loeb üht peidetud kihti selle tokeni kohal ja
logitirida kirjutatakse ümber nii, et võitva sildi token võidab argmaxi.
Logprobsidega on ainult proobi enda siltidel lõplik skoor, ülejäänud
sõnavara istub kustutuspõrandal (näidiskood viskab ära kõik alla -1000).
Kaardi näidiskood normaliseerib skoorid ainult siltide vahel uuesti
tõenäosusteks. Millist kihti iga proob loeb, kaardil ei ole.

**Fakt:** guardian-core on teine mehhanism samas checkpointis. SR
adapter jookseb teise voona samade kihtide läbi külmutatud baasvoo
kõrval, ühendus on madala rankiga cross_stream süstimine, võtmed ja
väärtused tulevad alati baasvoost. Seega näeb adapter vestlust ainult
baasi KV-vahemälu kaudu ja otsuse päring saab jagada hinnatava vestluse
prefix-vahemälu: baasvoor ja guardian-otsus vaheldumisi samal vestlusel
ei arvuta ühist algust uuesti. See on sama vahemälu jagamise idee nagu
aLoRA-l pakis 142, aga teise tehnikaga: aLoRA lülitab adapteri sisse
voorust, SR hoiab teist voogu kogu aeg baasi kõrval.

## 2. Mida sees ei ole: versiooninumber tõuseb, pesad vahetuvad

**Fakt:** 4.2 Preview ei ole 4.1 ülemhulk. Kaart ütleb otse, et sees ei
ole Guardian Library factuality-detection, factuality-correction ega
policy-guardrails adaptereid. Samuti ei ole pesade nimekirjas 4.1.2
otsustusadapterit (pakk 142: Jev Decision Index 8B LoRA 64,4) ega 4.1
kõneenkodeerit. Uus on baas (4.1 pealt 4.2 reasoning-mudelile) ja
proobid; ära on jäänud otsus ja kõne.

| | Switch 4.1.2 (17.12, pakk 142) | Switch 4.2 Preview (17.12, see pakk) |
|---|---|---|
| Baas | Granite 4.1 8B / 30B | Granite 4.2 8B (reasoning, thinking sees) |
| Osad | Decision aLoRA/LoRA + 4 agentadapterit + guardian + kõne | 1 SR guardian-core + 11 proobi |
| Väljund | üks silt tõenäosustega kõigile valikutele; agentadapterid tekst | proob üks sildisõna; guardian JSON yes/no |
| Mõõtmised kaardil | Jev indeks, AskIBM 85% nõustumine, 3,65 s mediaan | ühtegi täpsusarvu ei ole |
| Staatus | release koos tootmiskatsega | preview, mitte tootmine (kaardi sõnastus) |
| Litsents | Apache 2.0 | Apache 2.0 |

**Teooria:** Switch perekonnas ei tähenda suurem versiooninumber rohkem
võimeid, vaid teist pesade komplekti teise baasi peal. Register, mis
loendab ainult mudeli nime ja versiooni, loeb 4.2 edasiminekuks ka seal,
kus otsustusadapter ja kõne kadusid. Kaardile kuulub pesade inventuur
checkpointi kaupa: millised adapterid/proobid sees, millised eelmises
versioonis olid ja nüüd puuduvad. Sama muster nagu paki 163
harness-adapteri paariväljad ja paki 162 vaikimisi mudel plaani kaupa:
ühik ei ole nimi, vaid nimi koos koosseisuga.

## 3. Arvud, mis ei klapi, ja arvud, mida ei ole

**Fakt:** kaardi parameetririda ütleb: baas 8 miljardit, koostatud umbes
9,6 miljardit, +8,9% SR adapteri ja proobipeade eest. Arvutusena:
8 x 1,089 = 8,71 miljardit, mitte 9,6; 9,6 / 8 = 1,20 ehk +20%. Üks
kahest arvust on vale või baas ei ole täpselt 8,0. Vahe on 0,89
miljardit parameetrit ehk umbes 1,8 GB BF16 kaale — kohaliku masina
valikul ei ole see ümardus, vaid otsus. Kumb arv kehtib, selgub
safetensors failide suurusest; kaart ise seda ei lahenda.

**Fakt:** täpsusarve kaardil ei ole: sõna accuracy kaardil ei esine,
benchmarki tabelit ei ole, guardian-core ega ühegi proobi skoor puudub.
Kaart hoiatab ise: proobiskoor on prior otsuse toetuseks, mitte
sertifitseeritud klassifikatsioon, ja lävi tuleb kalibreerida oma
andmetel. Võrdlus pakiga 142 on terav: 4.1.2 tuli Jev indeksi ja AskIBM
tootmisarvudega, 4.2 Preview tuleb ilma ühegi arvuta. Sama firma, sama
päev, kaks eri tõenditaset.

**Fakt:** sõltuvused on kitsalt pinnitud: Transformers >=5.16 ja
<=5.17.0, vLLM >=0.26.0 ja <0.31.0, granite-switch >=0.1.2, Python
>=3.11 ja <3.14. Preview checkpoint elab kitsas versiooniaknas; paki 89
mootori surma muster (kaalud elavad, mootor kaob) on siin algusest peale
sisse kirjutatud riskina, mitte hilisema üllatusena.

**Tõenäoline:** proobide kalibreerimine on nõrgim koht. Näidiskood
normaliseerib skoorid ainult siltide vahel, seega kahe sildi korral
annab proob alati jaotuse, mis summeerub üheks, ka siis, kui sisend on
proobi treeningjaotusest kaugel (näiteks eesti keeles, mida baasi 12
keele seas ei ole). Kaardi prior-hoiatus viitab samale. Ilma avaldatud
kalibreerimiskõverata ei ole 0,8 siin tõendatult 80 protsenti — sama
küsimus nagu otsustusmudelite kalibreerimise teemas 114.

## 4. Eesti nurk

**Fakt:** baasi 12 keele seas eesti keelt ei ole. Mitmekeelse
ohutusproobi keeled on kaardil nimetamata, seega ei saa öelda, et eesti
keel sees oleks; mõõtmata, mitte puuduv. guardian-core kriteerium on
vaba tekst, seega saab kriteeriumi anda eesti keeles, aga kas otsus
eesti vestluse peal peab, on mõõtmata.

**Teooria:** siin on üks eelis kinniste kaitsekihtide ees (pakk 132:
eesti keele nimetab eraldi ainult Amazon Bedrock ja seal madalama
astmega): kaalud on Apache 2.0 ja proob on lineaarne pea, seega eesti
katse jookseb kohalikult ilma API võtme ja tootja loata. Protokoll
järjekorda teemana 572: paarisdisain et/en samadele sisenditele kõigil
11 proobil ja guardian-core'il, sildi ja skoorijaotuse muutus keele
vahetusel, ruuteriproobide käitumine eesti päringul (kas lang silt
tähendab keeleülesannet või eesti keelt ennast), sycophancy proob eesti
eksliku eeldusega. Kui proob eesti keeles laguneb, on parandus odav:
uus lineaarne pea külmutatud baasi peale, mitte uus mudel.

## 5. Teooria: kontrollija kolmas vorm

**Teooria:** detsembri pakid näitavad kontrollija kolme vormi ühe kuu
sees: eraldi kaitsekihi teenus (pakk 132, hind kontrolli kohta),
otsustusadapter baasi peal (pakk 142, hind punktides ja sekundites) ja
nüüd aktivatsiooniproob baasi sees (see pakk, hind peaaegu null
lisaparameetrit ja üks token). Mida sügavamale kontrollija baasi sisse
kolib, seda odavam on ta käitada ja seda raskem on teda eraldi
mõõta, vahetada ja auditeerida: proobi ei saa välja võtta ja teise
baasi peale panna, tema kiht ja treeningandmed on kaardil nimetamata,
skoor on prior. Registri väljad proobi jaoks: baas ja revision, kiht
(kui avaldatud), sildikomplekt, kalibreerimise seis, keeled nimetatult
või nimetamata, pesade inventuur checkpointi kaupa koos puuduvate
osadega. Ilma nendeta loendab atlas 12 pesa üheks mudeliks ja kaotab
just selle info, mille pärast Switch olemas on.

Uudised: uut kaardistamata release'i viimase 45 minuti sees ei olnud.
Järjekorda teemad 572–574: eesti proobikatse protokoll, pesade
inventuuri register Switch perekonnale ja teistele modulaarsetele
checkpointidele, parameetrite lahknevuse (9,6B vs +8,9%) lahendamine
failisuurustest ja proobide kihtide otsimine io.yaml failidest.

## Allikad

- IBM Granite Switch 4.2 8B Preview mudelikaart, 2026-12-17:
  https://huggingface-proxy.pages.dev/ibm-granite/granite-switch-4.2-preview
- IBM Research, Granite 4.2 teade, 2026-08-25:
  https://research.ibm.com/blog/introducing-granite-4-2
- IBM Research, Granite Switch 4.1.2 teade, 2026-12-17 (võrdlus pakist 142):
  https://research.ibm.com/blog/granite-switch-412-augmenting-frontier-models-with-granite-switch
