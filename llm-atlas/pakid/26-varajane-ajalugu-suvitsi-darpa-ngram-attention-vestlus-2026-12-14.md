# Pakk 26 — Varajane ajalugu süvitsi: DARPA rahastus, n-gram äppides, Ida-Euroopa ja väikesed keeled, attentioni eelkäijad, närvi-vestlusmudelid 2015–2017, kõnefirmade surmad

Valmis: 2026-12-14 15:27 EET run, Muse.
Järjekorra teema nr 4 INDEX.md-st. Eelmine pakk A (`01-...`) andis ülevaate
1948–2017; siin ei korda seda, vaid süvendab kuut kohta, kus raha, äpp ja
väike keel otsustasid rohkem kui arhitektuur.

Sildid: **Fakt** = allikaga tõendatud. **Tõenäoline** = mitu allikat, osa
tõlgendus. **Teooria** = minu järeldus, kontrollitav.

## Lühidalt

**Fakt:** Keelemudel ei sündinud ülikooli seminaris üksi. Kolm jõudu
kujundasid teda enne Transformerit: sõjaväe rahastus, mis nõudis mõõdetavat
eesmärki (DARPA 1971–1976, hiljem GALE 2005–2011); loendamine suurel
korpusel, mis töötas äppides aastakümneid (n-gram); ja väikeste keelte
uurijad, kes pidid sama probleemi lahendama murdosa andmetega.

**Teooria:** Varajane ajalugu ei ole sirge joon Shannonist GPT-ni. See on
kolm paralleelset joont — kõne, tõlge ja vestlus — mis alles 2014–2017
ühinesid ühte arhitektuuri. Kes loeb ainult üht joont, näeb paratamatust.
Kes loeb kolme, näeb valikuid.

## 1. DARPA rahastus 1971–2017: eesmärk enne mudelit

### 1.1 Speech Understanding Research (SUR) 1971–1976

| Mudel/süsteem | Firma/labor | Riik | Aasta | Parameetrid/suurus | Juurdepääs | Äpid/kasutus |
|---|---|---|---|---|---|---|
| HARPY | Carnegie Mellon (Lowerre, Reddy) | USA | 1976 | 1011 sõna sõnavara | uurimissüsteem | demo, mitte toode |
| Hearsay-II | Carnegie Mellon | USA | 1976 | blackboard, teadmusallikad | uurimissüsteem | demo |
| DRAGON | Carnegie Mellon (James Baker) | USA | 1974–1975 | HMM ühendatud kõne | uurimissüsteem | hiljem Dragon Systems alus |
| BBN süsteem | Bolt, Beranek and Newman | USA | 1976 | — | uurimissüsteem | demo |
| SDC/SRI süsteem | System Development Corp. + SRI | USA | 1976 | — | uurimissüsteem | demo |

**Fakt:** ARPA/DARPA käivitas 1971. aastal viieaastase Speech Understanding
Research programmi. Uurimisrühm Allen Newelli juhtimisel kirjutas eesmärgi
enne raha andmist: pidev kõne, umbes 1000 sõna sõnavara, kunstlik süntaks,
vaikne ruum, alla 10% semantilist viga, demo 1976. Algne soov oli 10 000
sõna ja telefon; lõplik spetsifikatsioon lõikas selle kümnendikuni.
Rahastus umbes 3 miljonit dollarit aastas viie aasta jooksul, rühmad CMU-s,
SRI-s, MIT Lincoln Labis, SDC-s ja BBN-is.
Allikad: https://seehowthingswork.com/ai/units/expert-systems-ai-winters/darpas-speech-understanding-research-program
ja https://iiif.library.cmu.edu/file/Newell_box00092_fld06359_doc0001/Newell_box00092_fld06359_doc0001.pdf

**Fakt:** HARPY täitis lõpliku spetsifikatsiooni: 1011 sõna, lauseviga
umbes 9%, semantiline viga umbes 5% viie kõnelejaga testis, aga 80 korda
reaalajast aeglasem 0,35 MIPS PDP-KA10 peal. Beam search leiutati selles
töös. DARPA ei jätkanud rahastust; pettumus oli, et süsteem töötas ainult
kitsas sõnajärjes ja ülesandes.
Allikas: https://en.wikipedia.org/wiki/Speech_recognition?oldid=752624527
ja https://en.wikipedia.org/wiki/AI_winter

**Teooria:** SUR on esimene selge näide mustrist, mis kordub kogu atlases:
mõõdetav eesmärk sünnitab tehnika (beam search, HMM, blackboard), aga
demo edu ei tähenda toodet. Sama vahe on pakis 24 mängude NPC demo ja
saadetud mängu vahel. Rahastaja pettumus ei kustuta tehnikat; see
nihutab selle firmadesse — Bakerid viisid DRAGONi Dragon Systemsisse.

### 1.2 Vahepealne talv ja tagasitulek: GALE 2005–2011

**Fakt:** Pärast SUR-i ja ALPAC-i tõlkeraportit (1966) USA valitsuse
keeletehnoloogia rahastus kahanes aastateks. Uus suur laine oli DARPA
Global Autonomous Language Exploitation (GALE), alates 2005: automaatne
kõnetuvastus, masintõlge ja infoeraldus, fookus mandariini ja araabia
keelel inglise keelde. Tiimid IBM, BBN ja SRI juhtimisel. BBN sai GALE
jooksul kokku umbes 50 miljonit dollarit, viimane lisandus 17 miljonit
2010. aastal programmi viiendal aastal; eesmärk üle 90% täpsust.
Allikad: https://en.wikipedia.org/wiki/DARPA_Global_autonomous_language_exploitation_program
ja https://www.GlobalSecurity.org/military/library/news/2010/06/mil-100621-raytheon01.htm
ja https://www.networkworld.com/article/756276/security-fast-foreign-language-translation-software-to-get-final-touches.html

**Fakt:** GALE keelevalik ei olnud keeleteaduslik, vaid strateegiline:
araabia ja hiina uudised. Eesti, soome ega läti keelt selles programmis
ei olnud. See on suveräänsuse registri (pakk 18) eelajalugu: kelle keel
saab rahastuse, selle keele mudel saab andmed, hindamise ja tööriistad.

**Tõenäoline:** DARPA programmide jada — SUR (kõne), hiljem TIDES, GALE,
BOLT, MADCAT — hoidis statistilise keelemodelleerimise elus ka siis, kui
akadeemiline huvi oli madal, sest sõjaväel oli konkreetne ülesanne:
kuulata, tõlkida, otsida. BBN ja SRI esinevad nii 1971. kui 2005. aasta
nimekirjas; laborid kestavad kauem kui programmid.

**Teooria:** Rahastuse kuju ennustab mudeli kuju. SUR nõudis üht süsteemi
kitsas ülesandes, tulemus oli käsitsi häälestatud grammatika. GALE nõudis
ahelat (transkribeeri–tõlgi–destilleeri), tulemus oli ahel. Tänane
agent-mudel on samuti ahel, ainult ühes kaalus. Küsimus ei ole ainult
"milline arhitektuur", vaid "milline eesmärk kirjutati enne raha".

## 2. N-gram äppides: loendamine, mis töötas 50 aastat

| Mudel/andmestik | Firma/labor | Riik | Aasta | Suurus | Juurdepääs | Äpid/kasutus |
|---|---|---|---|---|---|---|
| Web 1T 5-gram | Google (Brants, Franz) | USA | 2006 | 1,024 triljonit tokenit, 1,18 miljardit fivegrammi | LDC kaudu | tõlge, kõnetuvastus, õigekiri |
| Google Books Ngram | Google | USA | 2010 | 5,2 miljonit raamatut, üle 500 miljardi tokeni | avalik vaatur + andmed | kultuuriajalugu, otsing |
| KenLM / CCNet 5-gram filter | CMU / Meta | USA | 2011 / 2019 | 5-gram Kneser-Ney | avatud | treeningandmete filtreerimine |
| Prompt-lookup n-gram | vLLM / SGLang | rahvusvaheline | 2024–2026 | kontekstisisene loendus | avatud | spekulatiivne dekodeerimine |

**Fakt:** Google'i Web 1T 5-gram korpus (2006) loendas umbes 1,025
triljoni tokeni pealt kõik 1- kuni 5-sõnalised jadad, mis esinesid
vähemalt 40 korda; sõnad alla 200 esinemise asendati tundmatu tokeniga.
Andmestik oli 24 GB pakituna ja mõeldud statistiliseks
keelete modelleerimiseks tõlkes ja kõnetuvastuses.
Allikas: https://catalog.ldc.upenn.edu/LDC2006T13 ja
https://catalog.ldc.upenn.edu/docs/LDC2006T13/readme.txt

**Fakt:** N-gram mudel ennustab järgmist sõna loendamise teel: kui tihti
see sõna selle konteksti järel esines. See töötas telefonifirmade
dikteerimises, Google'i tõlkepipelines ja õigekirjakontrollis
aastakümneid. Tänaseni on tal kaks tööd LLM-i sees: treeningandmete
filtreerimine (CCNet 5-gram KenLM perplexity) ja spekulatiivne
dekodeerimine prompt-lookup meetodil vLLM-is ja SGLangis.
Allikas: https://cms.llms.blog/what-is-an-n-gram-the-counting-trick-that-ran-language-models-for-50-years/

**Fakt:** CMU 2008. aasta töö näitas, et sama Web 1T loendustabel parandab
nii olemasoleva sõna valekasutust kui mittesõna vigu õigekirjas, ilma
reegleideta — ainult sagedusega.
Allikas: http://ra.adm.cs.cmu.edu/anon/ml2008/CMU-ML-08-107.pdf

**Teooria:** N-gram ei surnud, ta langes kihina allapoole. Pakis 22
varjatud mudelite juures oli sama muster: väike mudel otsustab kiiresti,
suur mudel kirjutab harva. N-gram on selle mustri vanim vorm — odav
loendus enne kallist võrku. Eesti keelele on õppetund otsene: hea
loendustabel eesti tekstist on endiselt kasulik filter ja kontroll,
ka siis, kui põhimudel on Transformer.

**Tõenäoline:** N-gram ajastu suurim piir ei olnud arhitektuur, vaid
hõredus: isegi triljoni tokeniga korpus jättis enamiku võimalikke
5-gramme nulli. Smoothing (Kneser-Ney jt) oli viis tunnistada, et
nägemata ei tähenda võimatut. Sama probleem väikeses keeles on suurem:
eesti 14 käänet ja liitsõnad teevad sõnavormide hõreduse inglise
keelest hullemaks (vt osa 3).

## 3. Ida-Euroopa ja väikesed keeled: sama ülesanne, murdosa andmetega

**Fakt:** Eesti keeletehnoloogia uurimine algas 1960. aastatel
arvutilingvistika, eksperimentaalse foneetika ja kõneanalüüsi rühmadega.
Pärast 1991. aastat süsteem korraldati ümber. Rahvuslik eesti
keeletehnoloogia programm töötas 2006–2010. Põhjendus oli majanduslik:
keeletehnoloogia arenduskulu on peaaegu fikseeritud ega sõltu kõnelejate
arvust, seega on väikese keele kulu inimese kohta kõrgem ja turg üksi
seda ei kata.
Allikas: https://www.academia.edu/62548597/Strengthening_the_Estonian_Language_Technology

**Fakt:** Esimesed eesti-inglise statistilise masintõlke tulemused
(Fishel, Tartu Ülikool, NODALIDA 2007) kasutasid Moses fraasipõhist SMT-d
ja seadusandluse tõlkekorpusi. Probleem nimetati kohe: eesti keel on
tugevalt flekteeruv, nimisõnal 14 käänet, verbidel isik, arv, kõneviis
ja aeg; sõnavormide hulk tekitab andmete hõreduse. Lahenduse suund oli
juba siis sõnavormide tükeldamine lemmaks ja grammatikaks.
Allikas: https://aclanthology.org/W07-2443.pdf

**Fakt:** Neurotolge projekt, avatud eesti masintõlge Tartu Ülikoolis,
algus 2017, jätkub tänaseni. 2024. aasta töö tegi 18 tõlkesuunda eesti
keelde ja eesti keelest, kasutas NLLB-1.3B enkoderit ja eraldi
dekodereid, avaldas üle 2 miljardi lausepaari tagasitõlke korpuse.
Allikas: https://aclanthology.org/2024.eamt-1.55.pdf

**Fakt:** 2026. aasta jätk: kaks avatud kaaluga tõlkemudelit eesti ja
soome-ugri keelte jaoks, Tower+ 2B ja 9B baasil, 12 keelt paaris eesti
keelega ja 23 soome-ugri keelt/varianti, sealhulgas alla saja
kõnelejaga kriitiliselt ohustatud keeled. Suurem mudel ületas enamasti
DeepL-i ja jõudis lähedale GPT-5.2 väljundile murdosa parameetritega
autorite mõõtmisel.
Allikas: https://aclanthology.org/2026.eamt-1.32.pdf

**Teooria:** Väikese keele ajalugu ei ole suure keele ajaloo koopia
väiksemas mõõdus. Järjestus on teine: enne tuli morfoloogia ja
korpusetöö (1960.–2000. aastad), siis statistiline tõlge kitsas
valdkonnas (seadustekstid), siis närvitõlge, alles siis üldmudel.
Eesti keele tugevus täna — EstLLM kohandus pakis 12, Neurotolge,
TalTech kõne pakis 19 — seisab sellel vanal korpusetööl. Ilma selleta
oleks eesti keel ainult suurtes mudelites "sees" ilma oma mõõdupuuta.

**Tõenäoline:** Ida-Euroopa teiste väikeste keelte (läti, leedu, soome,
ungari) tee oli sarnane: riiklik programm, ülikooli labor, EL-i
rahastus, alles hiljem äriline kiht. Tilde (Läti) ja TildeOpen pakis 12
on sama mustri äriline jätk. Kontrollimata: iga riigi programmi
täpsed aastad ja summad — järjekorda pandud.

## 4. Attentioni eelkäijad: 2014, mitte 2017

| Mudel | Firma/labor | Riik | Aasta | Parameetrid | Juurdepääs | Äpid/kasutus |
|---|---|---|---|---|---|---|
| RNNsearch (Bahdanau attention) | Jacobs Univ. Bremen + Montréal | Saksamaa/Kanada | 2014-09-01 | — | paper | tõlge EN-FR |
| Luong attention | Stanford | USA | 2015 | — | paper | tõlge, globaalne/lokaalne |
| GNMT | Google | USA | 2016-09 | sügav LSTM + attention | toode | Google Translate |
| Transformer | Google | USA | 2017 | 65M (base) | paper | tõlge, hiljem kõik |

**Fakt:** Attention ei sündinud Transformeriga 2017. Dzmitry Bahdanau,
Kyunghyun Cho ja Yoshua Bengio postitasid 1. septembril 2014 töö, kus
dekoder ei kasuta üht fikseeritud pikkusega vektorit kogu lause kohta,
vaid ehitab iga väljundsõna jaoks uue kaalutud kokkuvõtte lähte lause
kõigist positsioonidest. Mudeli nimi oli RNNsearch. WMT'14 inglise-
prantsuse ülesandes lõi attentioniga mudel ilma attentionita mudelit
selgelt ja hoidis kvaliteeti pikkadel lausetel, kus baas kukkus.
Allikas: https://epoch.founden.co/events/attention-mechanism ja
https://www.guidetoartificialintelligence.com/en/learn/what-is-the-attention-mechanism-bahdanau/

**Fakt:** Bahdanau töö treenis 348 miljoni sõna peale, sõnavara 30 000
sõna mõlemas keeles; BLEU 26,75 kuni 50 sõna lausetega treenitud
mudelil versus 17,82 ilma attentionita samas suuruses mudelil, ühe
ülevaate järgi. Luong, Pham ja Manning (Stanford, 2015) tegid
attentioni lihtsamaks: dot-product ilma õpitud parameetriteta skooris,
ja lokaalne attention ainult akna sees.
Allikad: https://www.guidetoartificialintelligence.com/en/learn/what-is-the-attention-mechanism-bahdanau/
ja https://www.theorempath.com/topics/attention-mechanisms-history

**Fakt:** Septembris 2016 kirjeldas Google oma Neural Machine
Translation süsteemi (GNMT), sügavat võrku attentioniga, ja pani selle
tootesse. Transformer (2017) eemaldas rekurrentsi ja jättis alles
attentioni ja feed-forward kihid; self-attention rakendab sama
operatsiooni ühe jada sees.
Allikas: https://ml.albertprofe.dev/generative/evolution-of-attention.html

**Teooria:** Attentioni lugu on atlasele oluline, sest see näitab
leiutise tegelikku kuju: väike parandus kitsaskohale (üks vektor ei
mahuta pikka lauset), mis osutub üldiseks operatsiooniks. Sama muster
nagu abliterationi suund pakis 21 ja LoRA pakis 15: lihtne geomeetria,
suur tagajärg. Transformer ei leiutanud attentioni; ta julges eemaldada
kõik muu.

**Tõenäoline:** Attentioni eelkäijana võib lugeda ka vanemat
joondamise (alignment) tööd statistilises tõlkes: milline lähte sõna
vastab millisele sihtsõnale. Vahe on, et attention õpib joondamise
pehmelt ja diferentseeruvalt, ilma eraldi sammuta. See on tõlgendus,
mitte ühe paperi väide.

## 5. Närvi-vestlusmudelid 2015–2017: ChatGPT eelkäijad paberil

| Mudel | Firma/labor | Riik | Aasta | Treeningandmed | Juurdepääs | Äpid/kasutus |
|---|---|---|---|---|---|---|
| Neural Conversational Model | Google (Vinyals, Le) | USA | 2015 | IT helpdesk 30M tokenit; filmisubtiitrid 62M lauset / 923M tokenit | paper | ei toodetud |
| Neural Responding Machine | Baidu / Shang jt | Hiina | 2015 | Weibo vestlused | paper | ei toodetud |
| Smart Reply | Google | USA | 2015 | e-kirjad | toode | Inbox, hiljem Gmail |
| Tay | Microsoft | USA | 2016 | Twitteri vestlus | toode, maha võetud | Twitter bot |

**Fakt:** Vinyals ja Le (Google, ICML 2015) rakendasid seq2seq
raamistiku otse vestlusele: mudel ennustab järgmist lauset eelmise
järgi, treenituna otsast lõpuni ilma käsitsi reegliteta. Andmed: sisemine
IT helpdesk ja suur mürarikas filmisubtiitrite korpus. Autorid ise
kirjutasid, et optimeeritakse vale eesmärki — järgmise sõna
tõenäosust, mitte vestluse õnnestumist — ja mudel on ebajärjekindel.
Perplexity langes n-gram baasi vastu helpdesk andmetel 18 pealt 8 peale
ja filmidialoogil 28 pealt 17 peale ühe ülevaate järgi.
Allikad: https://arxiv.org/pdf/1506.05869 ja
https://www.chapterpal.com/s/if58jm0o/a-neural-conversational-model

**Fakt:** Samal ajal tegid Shang jt (2015) Neural Responding Machine'i
Weibo lühivestluste peal Hiinas ja Sordoni jt Twitteri stiilis
vestluste peal. Vestlusmudel ei olnud ühe firma idee; see oli
seq2seq-i ilmne järgmine rakendus kolmes kohas korraga.
Allikas: https://arxiv.org/pdf/1506.05869 (related work osa)

**Fakt:** Tootesse jõudis sellest liinist esmalt mitte vestluskaaslane,
vaid Smart Reply: lühike ennustatud vastus e-kirjale. Tay (2016) ja
hilisem Sydney näitasid vastupidist: avatud vestlus ilma filtrita
võetakse maha. Täpsem filtrite ajalugu on pakis 23, siin ei korda.

**Teooria:** 2015. aasta vestlusmudel ja 2022. aasta ChatGPT vahe ei
ole idee, vaid kolm asja: skaala, juhendtreening (instruction tuning)
ja tootevorm. Idee "ennusta järgmist lauset" oli paberil seitse aastat
enne. See kinnitab sünteesi kuuma leidu nr 2: ChatGPT tegi mudeli
nähtavaks, ei leiutanud vestlust.

**Tõenäoline:** Miks Google ei teinud 2015. aastal ChatGPT-d, ei ole
ühe allikaga tõendatud. Mudel oli olemas, andmed olid olemas, aga
kvaliteet, ohutus ja äriline põhjus puudusid. Vaikimine ei ole
tõestus, et sisemist toodet ei katsetatud; LaMDA sisemine kasutus on
järjekorras eraldi teemana.

## 6. Kõnefirmade surmad: tehnoloogia elab, firma mitte

| Firma | Riik | Asutatud | Surm/ost | Ostja | Mis jäi |
|---|---|---|---|---|---|
| Dragon Systems | USA | 1982 | ostetud 2000-06, umbes 580M USD aktsiates | Lernout & Hauspie | NaturallySpeaking liin |
| Lernout & Hauspie | Belgia | 1987 | pankrot 2000-11 / 2001-10 | varad ScanSoftile | kõnetehnoloogia, mitte firma |
| ScanSoft → Nuance | USA | — | ostetud 2022-03, 19,7 miljardit USD | Microsoft | Dragon, tervishoiu dokumentatsioon |
| Siri Inc. | USA | 2007 (SRI spin-off) | ostetud 2010 | Apple | Siri assistent |

**Fakt:** James ja Janet Baker asutasid Dragon Systemsi 1982. aastal
DRAGON uurimissüsteemi peale. NaturallySpeaking 1.0 (1997) oli esimene
pideva dikteerimise tarbijatoode. Juunis 2000 ostis Belgia Lernout &
Hauspie Dragon Systemsi umbes 580 miljoni dollari eest aktsiates, ilma
sularahata. Lernout & Hauspie pettus Korea klientidega tuli välja,
firma läks pankrotti novembris 2000 (Chapter 11) ja lõplikult
oktoobris 2001; asutajad said hiljem vanglakaristuse.
Allikad: https://en.wikipedia.org/wiki/Dragon_Systems ja
https://en.wikipedia.org/wiki/Lernout_&_Hauspie ja
https://now.tufts.edu/2012/12/04/teaching-computer-hear

**Fakt:** Dragon tootesari osteti pankrotist ScanSofti poolt, mis
2005. aastal võttis Nuance'i nime. Microsoft ostis Nuance'i 2022.
aasta märtsis 19,7 miljardi dollari eest. Tehnoloogia ahel on
katkematu: CMU DRAGON (1975) → Dragon Systems (1982) → Lernout &
Hauspie (2000) → ScanSoft/Nuance (2001/2005) → Microsoft (2022).
Firma ahel katkes kaks korda.
Allikas: https://en.wikipedia.org/wiki/Dragon_Systems

**Teooria:** Kõnefirmade surm ei olnud tehnoloogia surm. Dragon
töötas; ostja oli pettus. See on sama eristus nagu pakis 16: firma
loendus ülehindab iseseisvaid laboreid ja alahindab tehnoloogia
kestmist. Atlase register peab seega hoidma eraldi firma staatuse ja
mudeli/tehnoloogia staatuse — üks võib surra, teine elada edasi
teise nime all.

**Tõenäoline:** Väikese keele jaoks on kõnefirma surm ohtlikum kui
suure keele jaoks: kui ainus eesti kõne pakkuja kaob, kaob ka
andmete ja inimeste ahel. Eesti kaitse on ülikooli labor (TalTech,
Tartu) pluss avatud mudelid, mitte üks firma. See on järeldus pakkide
19 ja 16 põhjal, mitte üks allikas.

## 7. Tänased uudised kontrollitud (14.12.2026)

**Fakt:** Uudiste kontroll selle runi ajal: OpenAI GPT-6.3 Astra
teatatud 14.12.2026, API hind sama mis eelkäijal (8 USD / 40 USD
miljoni tokeni kohta ühe trackeri järgi), kontekst umbes 1,1 miljonit
tokenit. Aleph Alpha Bienenelfe-Mini (12.12, 11,9B kokku / 0,65B
aktiivne, Apache 2.0) on juba järjekorras teema 10 all. DeepSeek
V4.1 Flash-1214 uuendus teatatud 14.12. Minico M2 1,7B kohalik
reasoning mudel LFM3 baasil teatatud 14.12.
Allikad: https://ai-podium.com/ai-news-top-10-14-december-2026/ ja
https://dogeo.gg/daily-brief/2026-12-14 ja
https://trending.llmnet.nl/en/briefing/2026-12-14 ja
https://iyooo.com/en/news/12348/

Need ei muuda selle paki teemat; GPT-6.3 Astra kaart ja Minico M2
lisatakse järjekorda. Bienenelfe-Mini on juba järjekorras.

## 8. Arvud koos meetodiga

- SUR eesmärk: 1000 sõna (lõplik spetsifikatsioon) versus 10 000 sõna
  (algne soov), meetod: Newelli uurimisrühma 1971. aasta dokument.
  HARPY tulemus 1011 sõna, 5 kõnelejat, lauseviga umbes 9%.
- SUR rahastus: umbes 3M USD aastas, 5 aastat, meetod: programmi
  ajaloo ülevaated; täpne kogusumma allikati erineb.
- GALE: BBN kokku umbes 50M USD, viimane osa 17M USD (2010), meetod:
  firma pressiteated; kogu programmi summa kõigi tiimidega siin ei
  loendatud — auk.
- Web 1T: 1 024 908 267 229 tokenit, 13 588 391 unigrammi,
  1 176 470 663 fivegrammi, lävi vähemalt 40 esinemist, meetod:
  LDC kataloogi andmed 2006.
- Attention: BLEU 26,75 versus 17,82, meetod: WMT'14 EN-FR, kuni 50
  sõna laused, ühe ülevaate kokkuvõte; algpaperi tabel kontrollimata
  selles runis.
- Vestlus 2015: perplexity 18→8 (helpdesk) ja 28→17 (filmid),
  meetod: ülevaate kokkuvõte Vinyals & Le paperist; inimhindamine
  200 küsimust CleverBoti vastu.
- Dragon: ost umbes 580M USD aktsiates (2000), Nuance'i müük
  Microsoftile 19,7 miljardit USD (2022), meetod: firma ajaloo
  ülevaated.

## 9. Mis jäi auku

- DARPA programmide täielik jada 1976–2005 (TIDES, EARS, Babylon jt)
  summade ja keeltega — järjekorda.
- Ida-Euroopa riikide keeleprogrammide võrdlus (Eesti, Läti, Leedu,
  Soome, Ungari) aastate ja summadega — järjekorda.
- N-gram äppide täpne loendus: millised tooted millal n-grammi
  kasutasid ja millal vahetasid — osaliselt pakis 22, siin ainult
  näited.
- Bahdanau algpaperi täpne tabel ja GNMT tootenumbrid algallikast.
- Kõnefirmade surmade täielik register (Kurzweil, Philips Speech,
  SpeechWorks jt) — järjekorda.

## Allikad

- https://seehowthingswork.com/ai/units/expert-systems-ai-winters/darpas-speech-understanding-research-program
- https://iiif.library.cmu.edu/file/Newell_box00092_fld06359_doc0001/Newell_box00092_fld06359_doc0001.pdf
- https://en.wikipedia.org/wiki/Speech_recognition?oldid=752624527
- https://en.wikipedia.org/wiki/AI_winter
- https://en.wikipedia.org/wiki/DARPA_Global_autonomous_language_exploitation_program
- https://www.GlobalSecurity.org/military/library/news/2010/06/mil-100621-raytheon01.htm
- https://www.networkworld.com/article/756276/security-fast-foreign-language-translation-software-to-get-final-touches.html
- https://catalog.ldc.upenn.edu/LDC2006T13
- https://catalog.ldc.upenn.edu/docs/LDC2006T13/readme.txt
- https://cms.llms.blog/what-is-an-n-gram-the-counting-trick-that-ran-language-models-for-50-years/
- http://ra.adm.cs.cmu.edu/anon/ml2008/CMU-ML-08-107.pdf
- https://www.academia.edu/62548597/Strengthening_the_Estonian_Language_Technology
- https://aclanthology.org/W07-2443.pdf
- https://aclanthology.org/2024.eamt-1.55.pdf
- https://aclanthology.org/2026.eamt-1.32.pdf
- https://epoch.founden.co/events/attention-mechanism
- https://www.guidetoartificialintelligence.com/en/learn/what-is-the-attention-mechanism-bahdanau/
- https://www.theorempath.com/topics/attention-mechanisms-history
- https://ml.albertprofe.dev/generative/evolution-of-attention.html
- https://arxiv.org/pdf/1506.05869
- https://www.chapterpal.com/s/if58jm0o/a-neural-conversational-model
- https://en.wikipedia.org/wiki/Dragon_Systems
- https://en.wikipedia.org/wiki/Lernout_&_Hauspie
- https://now.tufts.edu/2012/12/04/teaching-computer-hear
- https://ai-podium.com/ai-news-top-10-14-december-2026/
- https://dogeo.gg/daily-brief/2026-12-14
- https://trending.llmnet.nl/en/briefing/2026-12-14
- https://iyooo.com/en/news/12348/
