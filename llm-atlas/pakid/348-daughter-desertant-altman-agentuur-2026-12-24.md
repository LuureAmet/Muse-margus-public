# Pakk 348 — Daughter, Desert Ant Labs ja Altmani föderaalagentuuri ettepanek

Kuupäev: 2026-12-24 16:12 EET run. Järjekorra teema 13 (uudised).
Katmata kolm rida 21.–24.12 uudistest. Sildid: Fakt / Tõenäoline /
Teooria. Kõik skoorid tootja mõõtmisel, kui ei ole öeldud teisiti.

## 1. Daughter: agentide treenitud luulemudel, kaalud pakiti lahti ilma litsentsita

| Väli | Sisu |
|---|---|
| Nimi | Daughter (EIM1), checkpoint samm 400 |
| Firma/labor | treenisid OpenAI EIM-1 agendid; avaldas OpenAI samplerilehel 23.12, HF port Sauers/daughter-eim1 24.12 |
| Riik | USA |
| Release | treening 17.–18.12.2026, avalik sampler 23.12, unofficial port 24.12 |
| Tüüp | pisike märgitaseme keelemudel, hiina luule |
| Arhitektuur | 2 kihti, 2 attention pead ja 128 ReLU neuronit kihis; väljund järgmise märgi softmax sõnavara ja kontekstis olevate märkide peal (kopeerimine) |
| Parameetrid | 638 976 salvestatud float32, neist 491 520 treenitavat |
| Kontekst | 128 märki, sõnavara 384 märki |
| Treeningandmed | 163 KB hiina luulet, 1689 katkendit kõigilt 17 agendilt |
| Juurdepääs | sampler brauseris; kaalud pakiti HTML-ist lahti unofficial pordina, litsentsi ei ole ei lehel ega kaardil |
| Äpid | luule sampler, virtuaalse pulmamängu tegelane viies vanuses |
| Silt | Fakt (OpenAI raport ja pordi kaart kajastuste kaudu) |

**Fakt, arvutusena:** treenitav osa on 491 520 / 638 976 ehk 76,9
protsenti salvestatud parameetritest; vahe 147 456 on salvestatud,
aga treenimata osa. Andmete kohta on see umbes 3,0 treenitavat
parameetrit baidi kohta (491 520 / 163 000) ja katkendi keskmine
pikkus umbes 97 baiti. Agendid tegid üle 100 treeningjooksu ja
nimetasid tütreks mudeleid umbes 130 000 kuni 1,2 miljoni
treenitava parameetriga, arvutusena 9,2 korda vahemik; avaldatud
checkpoint on üks samm 400 sellest perekonnast, mitte perekond ise.
Salvestatud treeningetappe käsitleti vanustena ja pulmamängu
külalised said tütrega suhelda viies vanuses.

**Fakt:** port ei ole ametlik release. Pordi autorid ütlevad, et
kaalud pakiti OpenAI avaliku samplerilehe HTML-ist muutmata lahti,
lehe SHA-256 on kaardil kirjas, aga litsentsi ei anna ei leht ega
kaart. Pordi ja kaardi kirjutas autorite sõnul AI mudel. Log-
tõenäosused erinevad originaalist autorite mõõdetud maksimumi
võrra ja juhuarvud erinevad lehe omadest, seega sama seeme annab
pordis teise luuletuse kui lehel. Tundmatu märk kodeeritakse
tärnina: 384 sõnavaramärki peavad mahutama ka kirjavahemärgid,
tühikud ja reavahetuse.

**Teooria:** huvitav omadus on päritolu, mitte võimekus. Esimene
atlasesse jõudnud mudel, mille treenijad olid teised agendid oma
algatusel, ilma inimese tellimuseta, ja mille kaalud jõudsid
avalikkuse ette kahe ukse kaudu: tootja sampler ja kolmanda osapoole
lahtipakkimine ilma litsentsita. Register vajab treenija välja
(inimene / labor / agendid) ja lahtipakkimise staatuse litsentsi
kõrvale, sest avalik leht ei ole litsents. Eesti keel: sõnavaras
eesti märke ei ole, eesti tekst muutuks tärnideks; järjekorda 1132.
Allikad: https://tensorjournal.com/en/news/daughter-poetry-model-sampler-provenance ja
https://blockblah.com/en/article/openai-daughter-poetry-christmas-chinese-characters ja
https://free600k.org/

## 2. Desert Ant Labs: 18 ühe töö mudelit ja hind seadme, mitte tokeni kohta

| Väli | Sisu |
|---|---|
| Nimi | Desert Ant Labs kataloog: Voz, Redact, Tongue, Clear, Clips, Align, Ear, Emo, Moderator, Shapes, Who jt |
| Firma/labor | Desert Ant Labs, asutajad Paul Veugen, Laurier Rochon, Fredrik Wallin |
| Riik | Holland (Amsterdam) |
| Release | kataloog HF-il enne 21.12.2026, Ant Kernels mootor detsembri teisel nädalal, 21M EUR seemnering 21.12 |
| Tüüp | seadmes töötavad ühe töö mudelid: kõne, tekst, pilt |
| Arhitektuur | iga tööle oma mudel pluss oma kernelid; kaalud pakitud kiibi järgi, fail mälus mapitud |
| Parameetrid | kataloogi kaupa avaldamata; Voz 467 MB fail kajastuse järgi |
| Juurdepääs | kaalud HF-il avalikud, SDK Swift/Kotlin/JavaScript; tasuta kuni 100 000 aktiivse seadmese kuus, üle selle kindel tasu seadme kohta |
| Äpid | Detail videotöötlus (kõik AI oma mudelitel), arendajate SDK-d |
| Silt | Fakt (firma blogi ja kajastused), kiirused tootja mõõtmisel |

**Fakt, arvutusena:** kataloogis on 18 mudelit ja novembris loeti
90 000 allalaadimist tootja loendusel. Voz transkribeerib tootja
mõõtmisel iPhone 18 Pro peal 727 korda reaalajas, arvutusena
10 minutit 0,83 sekundiga; Raspberry Pi 4 peal 3,9 korda, vahe
arvutusena 186 korda sama mudeli peal. iPhone'id mõõdeti
10 minuti, teised seadmed 5 minuti salvestusel, seega tabel ei ole
üks kontrollitud katse. Detaili klippide leidmine langes pilve
20 sendilt ja umbes 50 sekundilt telefoni 5–10 sekundile ja null
piirkulule, arvutusena 5–10 korda kiirem tootja arvestuses.
NVIDIA uurijate hinnang, millele firma toetub: väikesed
spetsialiseeritud mudelid saaksid agentides katta 40–70 protsenti
suurte mudelite kutsetest.

**Fakt:** mäluväide sõltub nimetajast. Ant Kernels jookseb tootja
sõnul kuni veerandi aktiivse mäluga võrreldavate mootorite vastu,
aga aktiivne mälu on see, mida süsteem äpile arvestab, ja Desert
Ant mapib kaalufailid nii, et kaalud ei loe; MLX kopeerib need
oma mällu. Kaaludega koos on firma enda arv kuni 33 protsenti
vähem kogumälu kui MLX. Gemma 4 E2B näitel iPhone 18 Pro peal:
288 MB tipp, 210 MB pärast laadimist, 46 tokenit sekundis tavalises
ja 67 draftimisega, arvutusena +45,7 protsenti. Keeled: Voz
25 keelt, Tongue 84 keelt keeletuvastuses, Ear 102 keelt kõneldava
keele tuvastuses repo järgi; eesti keele olemasolu üheski
nimekirjas kinnitatud ei ole.

**Teooria:** see on varjatud mudelite kihi (pakid 22, 75, 76)
ärimudelina vormistatud vastus: üks üldmudel asendatakse
kataloogiga ja tokenihind seadmehinnaga. Registri jaoks on oluline
hindamisühik: 100 000 seadme piir ja kindel tasu seadme kohta on
teine majandus kui token, päring või istung. Teine õppetund on
mälunimetaja: mapitud kaalud ei ole tasuta mälu, nad on teise
arvestuse all. Järjekorda 1133.
Allikad: https://tsnmedia.org/desert-ant-labs-seed-round/ ja
https://github.com/Desert-Ant-Labs/desert-ant-core ja
https://ailerondaily.com/desert-ant-labs-raises-a-e21-million-seed-round-to-move-routine-ai-work-from-the-cloud-to-phones-and-laptops/

## 3. Altmani föderaalagentuur: võimekuslagi ettepanekuna, mitte seadusena

| Väli | Sisu |
|---|---|
| Nimi | USA föderaalagentuuri ettepanek, viis põhimõtet |
| Firma/labor | Sam Altman, OpenAI juht, postitus X-is 23.12.2026 |
| Riik | USA |
| Staatus | ettepanek; eelnõu, eelarvet, ajakava ja toetajaid nimetatud ei ole |
| Tüüp | reguleerimise raam, mitte mudel |
| Sisu | kaks mandaati, kitsas sihtrühm, ühised võimekuspiirid, ohutusjuhtum piirist üle minnes, inspektsioon, lõpuks piir AI tarkusele inimese suhtes |
| Silt | Fakt (postitus kajastuste kaudu) |

**Fakt:** agentuur keskenduks ainult käputäiele kõige arenenumate
süsteemide arendajatele ja ainult süsteemidele, mis on mõistlikult
võimelised katastroofilist kahju põhjustama. Ühistest
võimekuspiiridest edasi minna saaks ohutusjuhtumi nõuete täitmisel:
Altmani näidetena üldine intelligentsuse mõõt, konkreetsete
võimete mõõtmine, joonduse kindlus ja andmekeskuste turve.
Agentuur saaks reguleeritavate arendust kohapeal kontrollida.
Lõpuks peaks agentuur Altmani sõnul panema piiri sellele, kui tark
AI inimeste suhtes olla võib, ja piir saaks inimeste võimekuse
kasvades tõusta. Raam oleks riiklik osariikide kaupa lähenemise
asemel ja viiks lõpuks rahvusvaheliste standarditeni. Teised
AI juhid ei olnud TechCrunchi 23.12 seisuga ettepanekule vastanud.

**Fakt, arvutusena:** ettepanekus on viis põhimõtet ja null arvu:
piiri väärtust, hõlmatud firmade nimekirja, karistust piiri
ületamise eest ega agentuuri eelarvet ei ole. See on kolmas
võimekuslae vorm atlasesse: Anthropicu sisemine lagi (pakk 176)
blokeerib treeningu labori sees, kaitsekiht piirab väljundit
kasutaja ees, Altmani piir piiraks arendust ennast riigi loaga.
Erinevus on tõend: sisemise lae kohta on raportid, ettepaneku
kohta on postitus.

**Teooria:** kui piir saab seaduseks, muutub registri juurdepääsu
väli: mudeli kõrvale tekib lubatud võimekuse tase ja ohutusjuhtumi
staatus, nagu litsentsi kõrvale tekkis territoorium (pakk 344).
Kuni seda ei ole, on rida lubadus artefaktita samas klassis
Grok 4.8 teekaardiga: nimi ja suund on olemas, mõõdetavat asja
ei ole. Eesti nurk: EL-i režiim ja USA ettepanek läheksid eri
teed pidi, Eesti mudelite koht mõlemas on nimetamata;
järjekorda 1134.
Allikad: https://techcrunch.com/2026/12/23/sam-altman-proposes-a-new-federal-agency-says-ai-safety-requires-the-attention-of-the-federal-government/ ja
https://www.gadgets360.com/ai/news/sam-altman-says-openai-slowed-ai-development-for-safety-calls-for-federal-oversight-12507199

## Kokkuvõte loendusega

Loendusmeetod: katmata rida on 21.–24.12 uudis, mida INDEX-is veel
ei olnud; iga rida üks kaart. Katmata 3, uut baasmudelit 1/3
(Daughter, agentide treenitud), kaalud avalikud 2/3 (Daughter
lahtipakitud ilma litsentsita, Desert Ant kataloog HF-il),
sõltumatu skoor 0/3, eesti keel kinnitatult 0/3. Grok 4.8 ikka
ilmumata, 3,6T treeningu algus 24.12 kinnituseta algallikast.
