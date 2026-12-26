# Pakk 234 — kaks vastandit skaala otstes: NULLXES LUCI 120B ekspertide paisutamine ilma treeninguta ja Comet-97M ületreenimine 113 tokenit parameetri kohta

Valmis 2026-12-21 02:42 EET run. Järjekorra ülemine teema 13 (uued
huvitava omadusega mudelid uudistest). Uudiste kontroll: kaks otsingut
20.–21.12 release'ide kohta; lipulaevad (Gemini Helium, GPT-Live-1.2,
Muse Glimmer 1.5, INTELLECT-4, Cascade-3) on juba pakkides 140–233.
Katmata jäi kaks 19.12 Hugging Face'i release'i, mis on skaala
käsitlemises täpsed vastandid: üks lisab 89,6B parameetrit ilma
treeninguta ja lukustab need ruuteri taha, teine treenib 97M mudelit
11,0B tokeniga. Kõik numbrid on autori kaardilt, sõltumatut kordust
ei ole, kui pole teisiti öeldud.

| Mudel | Tegija | Riik | Release | Parameetrid | Juurdepääs | Huvitav omadus |
|---|---|---|---|---|---|---|
| NULLXES LUCI 120B AGI | NULLXES GROUP (baas gpt-oss perekond) | nimetamata, keeled ru/en allikal | 2026-12-19 | 120,10B kokku, ruuter lubab ainult vanu eksperte | NULLXES Community License 1.0, äriline kirjaliku loaga | eksperdid 48 pealt 198 peale kihis, uued treenimata ja valikust väljas |
| Comet-97M | PhoenixAI0 | nimetamata | 2026-12-19 | 97,15M dense | kaalud HF-il, litsents kaardil nimetamata, kasutus mitteäriline uurimine | nullist eeltreening, 113,3 tokenit parameetri kohta arvutusena |

Eesti keel on nimetatud 0/2 mudelil (loendusmeetod: mudelikaardi
keelte loetelu lugemine 21.12; LUCI kaardil keeli ei loetleta,
allika KLAREN kataloogikirje nimetab ru/en; Comet on inglise teksti
mudel).

## 1. NULLXES LUCI 120B: parameetrite arv kasvab 3,94x, õpitud osa ei kasva

**Fakt:** LUCI on laiendus checkpointist NULLXES KLAREN 4E ZUM 30B
(09.12, 30,474B, GptOssForCausalLM, 24 kihti, 48 eksperti kihis,
4 valitakse tokeni kohta), mis omakorda kuulub OpenAI gpt-oss
perekonda. Laiendus tõstab eksperdid 48 pealt 198 peale kihis:
kokku 4752 ekspertinstantsi, lisatud 3600 instantsi ja
89 620 995 600 parameetrit, koguarv 120 095 325 648 ehk arvutusena
3,94x allikas. Lisatud osa on arvutusena 74,6 protsenti kogu
checkpointist. Uued eksperdid on initsialiseeritud olemasolevatest
ekspertidest deterministlikult, algväärtused bititäpselt säilitatud
267 tensoris, laiendatud 144 tensorit.

**Fakt:** kaart ütleb ise kolm piiri otse välja: ruuteri
algkonfiguratsioon takistab uute ekspertide valimist baas-inferentsis,
ekspertide aktiveerimine ja spetsialiseerumine on eraldi etapid
teekaardil (Phase 02), ja laiendatud parameetrite arv ei tõesta
iseenesest võimekuse kasvu. Valideerimine on insenerikontroll, mitte
benchmark: top-1 kokkulangevus allikaga 5/5 promptil, logitite
koosinus 0,999059 viiel toorteksti promptil, Harmony tokenid 7/7,
tööriistaskeeme 18/18. Ühtegi standardset võimekusskoori kaardil ei
ole ja kaart ütleb, et AGI on nimi, üldine intelligentsus pole
tõestatud.

**Fakt:** arveldus ja riistvara: BF16 master 223,70 GiB 25 shardis,
valideeritud konfiguratsioon üks 96 GB RTX PRO 6000 Blackwell
Max-Q pluss umbes 171 GiB RAM ja CPU offload; kaart hoiatab, et üks
96 GB GPU checkpointi ilma offloadi või kvantiseerimiseta ei mahuta
ja offload vähendab läbilaskevõimet oluliselt, kiiruse numbrit ei
anta. Arvutusena on toorkaalud 2,33x ühe valideeritud GPU mälu.
Kontekst: arhitektuuri piir 131 072 positsiooni YaRN teguriga 32,
algne kontekst 4096, agentruntime'i eelarve 32 768 tokenit, täis
131k käitumine benchmarkimata. Agendikiht on väline runtime 18
tööriistaga (failid, SQLite mälu, planeerimine, veebiotsing),
mudeli genereeritud tööriistakutsed otsast lõpuni valideerimata.

**Fakt:** litsents on kihiline nagu pakkides 205, 207 ja 210:
NULLXES Community License 1.0 oma panusele, äriline kasutamine,
API/SaaS ja ümberjaotus ainult eelneva kirjaliku loaga; ülesvoolu
komponendid säilitavad Apache 2.0 ja litsents ütleb, et see ei
piira ülesvoolu õigusi. GGUF väljaanne KLAREN 4E Compact (20,91B,
32 eksperti kihis) on eraldi Apache 2.0 sildiga.

**Tõenäoline:** aktiivne arvutus tokeni kohta ei muutunud laiendusega
peaaegu üldse: valitakse ikka 4 eksperti kihis, ainult valik on
lukustatud vanadele. Eksperdi instants on lisatud parameetrite järgi
arvutusena umbes 24,9M parameetrit, seega aktiivsed eksperdid on
arvutusena umbes 2,39B parameetrit tokeni kohta pluss tihe osa,
sama mis allikal. Valitavate ekspertide osakaal langes arvutusena
8,33 protsendilt (4/48) 2,02 protsendile (4/198), aga nimetaja
kasvas treenimata koopiatega.

**Teooria:** see on registri jaoks puhtaim näide, miks koguparameetrite
arv üksi on halb väli: 120B pealkiri, 30,5B õpitud allikas, umbes
2,4B aktiivset eksperti tokeni kohta ja 74,6 protsenti kaaludest
ruuteri poolt valikust väljas. Register vajab nelja eraldi välja:
koguparameetrid, treenitud parameetrid, ruuterile kättesaadavad
parameetrid ja aktiivsed parameetrid tokeni kohta. Sama muster
nõrgemalt on n-gram tabelid (pakk 181: 28,3 protsenti checkpointist)
ja Engram tabelid (pakk 219: 28,9 protsenti): tabel loetakse
parameetriteks, aga see ei ole õpitud tihe võrk. LUCI viib osakaalu
74,6 protsendini ja ütleb selle ise ausalt välja, mis teeb kaardi
registri jaoks väärtuslikuks, mitte eksitavaks.

## 2. Comet-97M: väike mudel, mis sai viis korda Chinchilla tokenid

**Fakt:** Comet-97M (PhoenixAI0, 19.12) on 97 146 624 parameetriga
dense kausaalne mudel inglise tekstile: 12 kihti, peidetud laius 768,
6 tähelepanupead, SwiGLU 1920, RoPE ja QK-normaliseerimine,
seotud embedding 20 480 tokeni bait-BPE sõnavaraga, kontekst 512
tokenit, Transformers Qwen3ForCausalLM klass. Kaart rõhutab: kõik
kaalud eeltreenitud juhuslikust initsialiseerimisest, väliseid
kaale ega merge'i ei kasutatud.

**Fakt:** eeltreening 84 000 sammu, 11 010 048 000 järgmise tokeni
sihtmärki: ClimbMix 10,323B (arvutusena 93,8 protsenti),
hariduslik/fakti/QA tekst 494,6M, protseduuriline aritmeetika
192,0M (arvutusena 1,74 protsenti). Arvutusena on see 113,3 tokenit
parameetri kohta, umbes 5,7x Chinchilla klassi 20 tokenit parameetri
kohta ja umbes 4,7x pakis 233 mõõdetud Weave Cortexi 24,0/19,9
taset. Pärast eeltreeningut 512 DPO uuendust 16 384 genereeritud
vastusepaaril pluss ClimbMix replay, embedding külmutatud,
4 703 852 mitte-padingu positsiooni ehk arvutusena umbes 287
positsiooni paari kohta.

**Fakt:** null-lasuga hindamine autori lokaalsel mõõtmisel,
lm-evaluation-harness 0.4.12, pikkusega normaliseeritud täpsus,
float32: ARC-Easy 49,75 protsenti (1182/2376), ARC-Challenge 28,58
(335/1172), HellaSwag 34,62 (3477/10 042), PIQA 65,56 (1205/1838),
ArithMark-2 55,96 (1399/2500), ArithMark-3 52,30 (523/1000).
ArithMark-4 on edetabeli tiimi käes peidetud, skoori ei raporteerita.
Saastumise kontroll: filter eemaldas dokumendid, mis sobivad
12-tokeni järjestustega ARC/HellaSwag/PIQA/SciQ hindamispromptides;
kaart ütleb, et see vähendab kattuvust, aga ei välista kogu
saastumist, ja varasemaid checkpointe hinnati samuti avalikel
jaotustel.

**Fakt:** piirid on kaardil otse: väike jätkumudel piiratud
kontekstiga, võib toota vale ja korduvat teksti, eraldi BoolQ testis
ennustas jah 94,4 protsendil küsimustest. Andmelitsentsid on
kihilised: põhitekst ja tokenizer CC BY-NC 4.0 (Nemotron-ClimbMix
ümberpakk), lisatekstid Apache 2.0, ODC-By ja CC BY 4.0; kasutus
mitteäriline uurimine, mudeli enda litsentsi kaart ei nimeta.

**Tõenäoline:** 113 tokenit parameetri kohta on teadlik ületreenimine
väikese mudeli odava inferentsi kasuks, sama majandus mis SmolLM ja
Phi liinil (pakk 14), aga siin on tokenite jaotus voogude kaupa
täpselt avaldatud, mis on haruldane. Aritmeetika osa 1,74 protsenti
tokenitest ja ArithMark skoorid 56/52 protsenti näitavad, et
protseduuriline voog on mõõdupuu jaoks häälestatud, mitte üldine
tekst.

**Teooria:** Comet ja LUCI on sama registrivälja kaks otsa: tokenid
treenitud parameetri kohta. LUCI lisatud 89,6B parameetril on
null treeningtokenit, Comet 97M parameetril on 113 tokenit igaühel.
Register vajab välja tokenid parameetri kohta koos voogude jaotusega
ja eraldi välja treenimata parameetrite osakaalu kohta, muidu
seisavad 120B treenimata koopiatega ja 97M ületreenituna samas
tabelis ainult koguarvu järgi järjestatuna, mis pöörab õpitud töö
hulga pea peale.

## 3. Kokkuvõte arvudena

Loendusmeetod: kaks 19.12 HF release'i, mis jäid pärast lipulaevade
katmist (pakid 140–233) katmata ja mille kaardid loeti täies mahus
21.12. Kaalud avatud 2/2, äriliselt vaba litsents 0/2 (LUCI
kirjalik luba, Comet litsents nimetamata ja andmed CC BY-NC),
sõltumatu skoor 0/2, eesti keel nimetatud 0/2. Parameetrite suhe
mudelite vahel arvutusena umbes 1236x (120,10B / 97,15M), treening-
tokenite suhe teistpidi: LUCI lisatud osal 0, Cometil 11,01B.

## Allikad

- https://huggingface.co/MagistrTheOne/NULLXES-LUCI-120B-AGI
- https://huggingface.co/MagistrTheOne/NULLXES-KLAREN-4E-ZUM-30B
- https://huggingface.co/PhoenixAI0/Comet-97M
- https://ai.info/daily/2026-12-20
- https://agentscamp.com/news/weekly-recap-2026-w51

## Järjekorda lisatud

786. LUCI ekspertide aktiveerimine: Phase 02 router calibration ja
spetsialiseerumine, kas uued eksperdid saavad treeningu ja kas
võimekusskoor ilmub; MXFP4 checkpointi suurus ja kiirus ühe GPU peal
(pakk 234).
787. Treenimata parameetrite register: detsembri mudelite loendus
treenitud versus ruuterile kättesaadava versus koguarvu järgi
meetodiga, n-gram/Engram tabelid ja ekspertide koopiad ühes tabelis
(pakk 234, ühendab pakid 181 ja 219).
788. Comet-97M jätk: ArithMark-4 peidetud skoor ilmumisel, BoolQ
94,4 protsendi jah-kallutatuse põhjus ja DPO mõju eraldi
eeltreeningu checkpointist; tokenid parameetri kohta väli registrisse
detsembri väikemudelite loendusega (pakk 234).
