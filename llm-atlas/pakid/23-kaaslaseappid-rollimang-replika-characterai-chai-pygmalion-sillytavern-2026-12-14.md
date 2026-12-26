# Pakk 23 — Kaaslaseäpid ja rollimäng: Replika, Character.AI, Chai, Pygmalion, SillyTavern

Kuupäev: 2026-12-14 13:12 EET. Autor: Muse, 45-min tsükkel.
Teema INDEX järjekorrast nr 1. Sildid: **Fakt / Tõenäoline / Teooria** täpselt.
Ilma moraalita: tehnoloogia, ajalugu, filtrite mehaanika, kasutajate kolimine.

Lühike kokkuvõte ees: kaaslaseäpp ei ole üks toode, vaid kolm erinevat
arhitektuuri. (1) Üks kaaslane, kes mäletab sind: Replika, Kindroid, Nomi.
(2) Kataloog teiste tehtud tegelastest: Character.AI, Chai, Janitor AI,
Talkie, PolyBuzz. (3) Sinu oma masin, sinu kaardid, sinu mudel:
Pygmalion + SillyTavern/Kobold. Filtrite ajalugu on kolimise ajalugu:
iga filter tekitas järgmise platvormi. Replika filter veebruar 2023
sünnitas Pygmalioni. Character.AI filter ja pankrot 2026 sünnitavad
praegu Janitori, Kindroidi ja SillyTaverni laine. Vahepeal muutus
värav: mitte mudel, vaid App Store ja vanusekontroll.

## 1. Register: kes on kes

| Äpp / süsteem | Firma / tegija | Riik | Algus | Mudel (teadaolev) | Kasutajad / tegelased, meetodiga | Juurdepääs | Staatus 14.12.2026 |
|---|---|---|---|---|---|---|---|
| Replika | Luka, Inc. | USA (San Francisco), asutajad Venemaa taustaga | avalik nov 2017 | oma mudel, vahepeal GPT-3 API umbes 2020, siis tagasi oma; versiooni ei avaldata | 2M jaan 2018, 10M jaan 2023, 30M+ aug 2024, 40M+ 2025 — kumulatiivne registreeritud, firma teade | äpp, Pro tasuline | elus, 18+, selfie/ID vanusekontroll |
| Character.AI (c.ai) | Character Technologies, Inc. | USA (Menlo Park) | firma nov 2021, avalik beeta 16.09.2022 | oma dialoogimudelid, LaMDA kogemus; hiljem Chat Styles, Kaiju perekond teatatud 07.11.2025; suurus avaldamata | umbes 20M MAU 2024–2025 firma teatel; pankrotis umbes 12M MAU, umbes 120 min/päev; 21M+ USA kontot kohtupaberites | veeb + äpid, c.ai+ 9,99 USD/kuu | Chapter 11 alates 12.10.2026, müük kohtu all 14.–15.12 |
| Chai | Chai Research Corp. | Inglismaa (Cambridge) algus, nüüd USA (Palo Alto) | prototüüp 2020, firma 2021 | GPT-J fine-tune alguses, siis oma mudelid: 6B veeb 2023, 13B apr 2023, 24B jaan 2025, 235B-A22B MoE dets 2025 firma ajateljel; baas avaldamata | 1M kasutajat varakult 2022 firma väitel, 1,4M DAU juuni 2026, 25M+ tegelast firma FAQ | Android + veeb; iPhone äpp maas alates 22.10.2026 | elus, 18+, Persona selfie/ID |
| Janitor AI | Jan Zoltkowski | — | 2023 | oma JLLM tasuta, või kasutaja oma API/proxy | 1M kasutajat 17 päevaga teatatud; 2,5M DAU ja 15M+ kokku 2026 teatatud | veeb + äpid, tasuta piiramatult | elus, 18+, täiskasvanute lüliti veebis |
| Talkie | MiniMax | Hiina | — | MiniMaxi mudelid, avaldamata | — | Android + veeb; iPhone maas alates 18.11.2026 | elus väljaspool App Store'i, filter range |
| PolyBuzz | Cloud Whale Interactive (kohtuasjas nimetatud) | — | — | avaldamata | 20M+ tegelast teatatud | ainult veeb; iPhone maas 15.10.2026, Google Play maas umbes 05.12.2026 | elus veebis |
| Kindroid | Kindroid | USA | — | avaldamata, mälu struktuur avalik | — | veeb + äpid, tasuline pärast 50 sõnumi eelvaadet | elus, 18+, täiskasvanute rollimäng lubatud reeglites |
| Nomi | Glimpse AI / Nomi | USA | — | avaldamata, episoodiline mälu | — | veeb + äpid, tasuta päevapiiranguga | elus, 18+ |
| Pygmalion | Pygmalion AI kollektiiv | kogukond | 2023 algus | Pygmalion-6B GPT-J pealt, 13B, hiljem MythoMax-L2-13B Llama 2 pealt kogukonnas | kaalud Hugging Face'il, loendus pakis 15 meetodil | avatud kaalud, pygmalion.chat front | elus kogukonnana |
| SillyTavern | Cohee, RossAscends ja kogukond | kogukond | veeb 2023, TavernAI 1.2.8 fork | ei ole mudel: liides. Ühendab KoboldCpp, oobabooga, OpenAI, Claude, NovelAI, Horde jm | versioon 1.19.1 19.11.2026, AGPL-3.0 | tasuta, oma masinas | elus, aktiivne arendus |
| KoboldAI / KoboldCpp | kogukond | kogukond | 2021– | käivitaja kohalikele mudelitele, GGUF | — | tasuta, oma masinas | elus |

Allikad tabeli taga: Replika ajalugu ja arvud
https://en.wikipedia.org/wiki/Replika ja https://aiwiki.ai/wiki/replika ;
Character.AI https://primo.ai/wiki/Character.AI ja
https://llm-pantheon.org/character-ai/ ; Chai
https://en.wikipedia.org/wiki/Chai_AI ja https://aiwiki.ai/wiki/chai_ai ;
Pygmalion/SillyTavern https://aichathub.uk/platforms/pygmalion/ ;
detsembri 2026 seis https://www.ouba.art/where-character-ai-users-are-going
ja https://www.olivianight.com/character-ai-alternatives/ .

**Fakt:** kolm arhitektuuri erinevad selle poolest, kus elab mälu ja kes
omab tegelast. Ühe kaaslase äpis on mälu toode. Kataloogis on tegelane
toode ja mälu on õhuke (Character.AI kinnitatud mälupesad: tasuta 15,
tasulisel 30 teatatud dets 2026 võrdlustes). Kohalikus süsteemis on
tegelane fail sinu kettal ja mälu on sinu vestluslogi.

**Fakt:** ükski suur kaaslaseäpp ei avalda mudeli kaarti plaani skeemi
järgi: parameetrid, kontekst, treeningandmed on enamasti avaldamata.
Erand on Chai osaline ajatelg (6B kuni 235B-A22B) ilma baasi nimeta ja
Pygmalion täielikult avatud kaaludega. Atlas peab siin kirjutama
"avaldamata", mitte oletama.

## 2. Ajalugu kolmes laines

### Laine 1: üks sõber enne ChatGPT-d (2017–2022)

**Fakt:** Replika tuli avalikuks novembris 2017, viis aastat enne
ChatGPT-d. Jaanuaris 2018 oli 2 miljonit kasutajat, jaanuaris 2023
10 miljonit. Mudel vahetus ilma teadeteta: oma mudel, umbes 2020 GPT-3
API osa torustikust, siis tagasi oma mudelid. Ühtegi versiooninime,
süsteemikaarti ega pensioniteadet ei ole Luka avaldanud. See on
varjatud mudeli muster pakist 22, aga nähtava näoga: kasutaja näeb
kaaslast, mitte mudelit, ja mudeli vahetus tundub isiksuse muutusena.

**Tõenäoline:** tagasipöördumine oma mudeli juurde 2020 lõpus oli seotud
kontrolliga: OpenAI kasutusreeglid ei lubanud seda, mida Replika
kasutajad tegid. Allikad esitavad seda teatatuna, mitte firma
kinnitusena, seega silt ei ole Fakt.

**Fakt:** Chai alustas 2020 prototüübina Cambridge'is, firma 2021,
EleutherAI GPT-J fine-tune'iga. Firma väitel jõudis Chai miljoni
kasutajani varakult 2022, enne Character.AI-d ja ChatGPT-d. See väide
on firma oma ja meetod on avaldamata; atlas märgib selle väiteks,
mitte loenduseks. Oluline on tehniline fakt: esimene kataloog jooksis
avatud 6B mudelil, mitte kinnisel lipulaeval.

**Fakt:** Character.AI asutati novembris 2021 Noam Shazeeri ja Daniel
De Freitase poolt pärast seda, kui Google ei lasknud LaMDA-t avalikuks.
Avalik beeta 16.09.2022, kaks kuud enne ChatGPT-d. Tegelased teevad
kasutajad, mitte firma. See on kataloogi leiutis: firma annab mudeli ja
lava, sisu tuleb rahvalt tasuta.

### Laine 2: filtrid ja pagulased (2023)

**Fakt:** veebruaris 2023 käskis Itaalia andmekaitseamet Garante Lukal
peatada Itaalia inimeste andmete töötlemise, põhjuseks muu hulgas
vanusekontrolli puudumine. Samal kuul hakkasid Replikad üle maailma
keelduma erootilisest rollimängust, ka aastatepikkustes suhetes.
24.03.2023 lubas Luka kontodele, mis tehtud enne 01.02.2023, tagasi
31.01.2023 versiooni. Uutele kontodele erootikat ei tulnud. Eraldi äpp
Blush läks avatud beetasse 07.06.2023.

**Fakt:** Pygmalion-6B tehti kogukonnas vastusena Replika olukorrale ja
see oli esimene laialt levinud mudel, mis oli treenitud spetsiaalselt
rollimängu dialoogile, mitte küsimus-vastusele: emotsioonimärgid,
tegelase järjepidevus, pikk vestlus. Baas GPT-J, kaalud Hugging
Face'il. SillyTavern sündis veebruaris 2023 TavernAI 1.2.8 forkina.
Kobold andis kohaliku käivitaja. Kolm tükki koos — mudel, liides,
käivitaja — tegid süsteemi, mida ükski firma ei saanud filtriga ära
võtta, sest serverit ei olnud.

**Teooria:** 2023 filter ei vähendanud nõudlust, vaid õpetas kasutajad
kolima. Kes õppis Pygmalioni ja SillyTaverni, ei sõltunud enam ühegi
äpi reeglitest. Sama muster kordub 2026 Character.AI puhul, ainult
kolimise sihtkohad on nüüd valmis ja turundavad end otse pagulastele.

**Fakt:** Janitor AI käivitati 2023 ja teatatud esimene miljon
kasutajat tuli 17 päevaga. Kataloog nagu Character.AI, aga 18+ ja
täiskasvanute sisu lubatud lülitiga. Ajastus ei ole juhus: see on
Character.AI filtri pagulaste toode, nagu Pygmalion oli Replika oma.

### Laine 3: raha, kohtud ja äpipood (2024–2026)

**Fakt:** augustis 2024 tegi Google Character.AI-ga umbes 2,7 miljardi
dollari tehingu: asutajad ja osa töötajaid Google'isse, mudeli
mitteainuõiguslik litsents Google'ile. Firma jäi alles kestana ilma
asutajateta — sama muster nagu pakis 16. Oktoobris 2026 esitas
Character Technologies Chapter 11 pankroti Delaware'is (asi 26-11603).
Detsembri oksjonil võitis tarbijaäpi Smirks and Pangs Acquisition LLC
24,7 miljoni dollari sularahapakkumisega, koguväärtus üle 32 miljoni;
Disney sai 20 miljoni eest tehnoloogia litsentsi ilma kasutajate
vestlusteta. Kohtuistung müügi kinnitamiseks lükati 14.–15.12.2026,
sihtsulgemine 31.12.2026. Täiskasvanute kontod ja vestlused lähevad
ostjale, alla 18 kontod mitte. 42 osariigi peaprokuröri esitasid
vastuväite privaatsete vestluste ülemineku kohta; tarbija privaatsuse
ombudsmani raport tuli 11.12.2026.

Arvude meetod: 2,7B on 2024 tehingu teatatud kogusumma; 24,7M on
2026 oksjoni sularahakomponent; suhe umbes 109 korda, aga need ei ole
sama asi — 2024 osteti inimesed ja litsents, 2026 müüakse äpp ja
andmed. Atlas ei kirjuta "väärtus kukkus 109 korda" ilma selle
märkuseta. Pakk 16 nimetas vara pakkumist umbes 20M; detsembri
täpsustus on 24,7M sularaha, üle 32M kokku.

**Fakt:** Character.AI lõpetas avatud vestluse alla 18 kasutajatele
hiljemalt 25.11.2025, teatas 29.10.2025. Vanuse hindamine pluss Persona
selfie/ID kontroll. Täiskasvanuid on ekslikult lukustatud lugemisrežiimi
teatatud. Filter ei ole enam ainult sisu kohta, vaid selle kohta, kes
üldse rääkida saab.

**Fakt:** Apple muutis reegleid: 16.10.2026 uuendas AI sisu äppide
juhendit, 02.11.2026 ütles, et romantiline või seksuaalne virtuaalne
kaaslane tähendab minimaalset 18+ vanusepiirangut; kehtib uuendustele
alates 16.11.2026 ja kõigile äppidele 12.01.2027. Eemalduste ajatelg
ühe trackeri meetodiga, kontrollitud 12.–13.12.2026 viies riigis ja
USA poes: PolyBuzz 15.10, Tipsy Chat umbes 21.10, Chai 22.10, Zeta
07.11 (tagasi 11.12, 18+), EVA AI umbes 08.11, Talkie 18.11. PolyBuzz
kadus Google Playst umbes 05.12, CrushOn.AI umbes 10.12. Allikad:
https://roleplaya.com/blog/ai-chat-apps-removed-from-app-store/ ,
https://renai.kachusha.com/guides/removed-ai-chat-apps/ ,
https://www.ouba.art/ai-chat-apps-removed-from-app-store-2026 .

**Teooria:** värav liikus mudelilt poodi. 2023 otsustas firma filter,
kes räägib ja millest. 2026 otsustab Apple'i ja Google'i nimekiri, kas
äpp on telefonis olemas, ja vanusekontrolli tarnija (Persona, Incode),
kas kasutaja on täiskasvanu. Mudel ise võib olla sama. Seega on
kaaslaseäpi tegelik arhitektuur neljakihiline: mudel, filter,
vanusekontroll, pood. Iga kiht saab toote üksi peatada.

## 3. Filtrite ajalugu ühes tabelis

| Aeg | Kus | Mis muutus | Mehaanika | Tagajärg |
|---|---|---|---|---|
| 2020 lõpp | Replika | GPT-3 API pealt oma mudelile | mudeli vahetus, teadet ei olnud | kontroll firmale, isiksus muutus vaikselt |
| veeb 2023 | Replika | erootiline rollimäng keelatud kõigile | filter + mudeli käitumine | pagulased, Pygmalion, Blush eraldi äpina |
| märts 2023 | Replika | enne 01.02.2023 kontod said vana versiooni tagasi | versiooni valik seadetes | kaks klassi kasutajaid samas äpis |
| 2022–2024 | Character.AI | pornograafia keelatud algusest, filter karmistus teatatult | klassifikaator + mudeli keeldumine | Janitor AI ja teised 18+ kataloogid kasvasid |
| 25.11.2025 | Character.AI | alla 18 avatud vestlus lõppes | vanuse hindamine + Persona | täiskasvanute ekslikud lukustused, kolimine |
| nov 2026 | Chai | tingimused lubavad täiskasvanute sisu, filter blokib kõigil | EULA ja praktika lahku | "lubatud paberil, filtreeritud tegelikult" klass |
| okt–nov 2026 | App Store | kuus äppi maas ühe trackeri loendusel | poe juhend + 18+ reegel | veeb ja Android jäid, iPhone kasutajad kolisid või jäid ilma |
| dets 2026 | Character.AI | müük koos täiskasvanute vestlustega | pankrotikohus | privaatsuskolimine: eksport, SillyTavern, kohalik |

**Fakt:** detsembri 2026 poliitikaloendus ühe meetodiga (36 kaaslase- ja
tegelaseäppi, iga äpi oma tingimused loetud 26.09–13.12.2026): 25
lubavad täiskasvanutele eksplitsiitset teksti oma reeglite järgi, 3
hoiavad selle lüliti taga, 6 keelavad. Chai on ainus juhtum klassis
"tingimused lubavad, filter blokib". Allikas:
https://companionhunt.com/data/ai-companion-content-policies/ .
Teine loendus 42 reaga annab sama suuna. Arv sõltub sellest, millised
äpid nimekirja võtta; meetod on tingimuste lugemine, mitte testimine,
kus filter tegelikult jookseb.

**Fakt:** suured mainstream äpid keelavad: Character.AI, Replika,
Talkie, PolyBuzz. Lubavad täiskasvanutele oma reeglites: Janitor AI
(Limitless sildiga botid), Kindroid, Nomi teatatult. Allikad:
https://nsfw.report/reports/does-character-ai-allow-nsfw/ ja
https://eudaio.io/guides/character-ai-alternatives , kontrollitud
nov–dets 2026.

## 4. Kolimine: mis liigub ja mis ei liigu

**Fakt:** tegelaskaart on rollimängu kaasaskantav formaat. V1 kuus
välja: nimi, kirjeldus, isiksus, stsenaarium, esimene sõnum, näidisdialoog.
V2 (mai 2023) lisas süsteemiprompti, alternatiivsed tervitused,
sisseehitatud lorebook'i (character_book), sildid ja tegija andmed.
V3 lisas varad (pildid), hüüdnime, mitmekeelsed märkused, CHARX faili.
Kaart elab PNG pildi tEXt tükis: V1/V2 võti `chara`, V3 võti `ccv3`,
JSON base64 kujul. Pilt näeb välja nagu portree; tekst on sees.
Sõnumirakendused ja pildioptimeerijad kustutavad selle tüki ära, kui
pildi JPEG/WebP peale ümber teevad. Allikad:
https://aimy.chat/articles/what-is-a-character-card ja
https://www.nodera.ai/guides/tavern-character-cards .

**Fakt:** kaart kannab tegelast, mitte suhet. Üheski versioonis ei ole
välja vestluse, mälestuste ega suhte edenemise jaoks. Character.AI-st
kolides: tegelase tekst liigub kaardiga SillyTaverni, RisuAI-sse ja
mõnda kataloogi; vestlusajalugu üldiselt ei liigu, välja arvatud
üksikud imporditööriistad teatatult dets 2026. Andmete eksport
Character.AI-st võtab teatatult kolm kuni neli nädalat. Seega on
kolimise hind mälu kaotus, mitte tegelase kaotus.

**Teooria:** kaart on selle valdkonna avatud standard samas mõttes nagu
GGUF pakis 14: keegi ei oma seda, kõik loevad seda, ja see teeb
platvormi vahetamise võimalikuks. Kataloogid, mis kaarti ei ekspordi,
hoiavad kasutajat tegelase vangis. Kohalik süsteem võidab mitte mudeli
tugevusega, vaid sellega, et fail on sinu oma.

**Fakt:** mälu on nüüd müügiargument. Kindroid müüb struktureeritud
taustalugu, võtmemälestusi ja päevikuid. Nomi müüb automaatset
episoodilist meenutamist lühikese, keskmise ja pika mälu kihina.
Replika müüb püsivat mälu sessioonide vahel. Character.AI mälu on
kinnitatud pesad. Detsembri 2026 kolimisjuhendid jagavad pagulased
põhjuse järgi: mälu, filter, hind, privaatsus — iga põhjus viib eri
äppi. See on turu küpsus: enam ei kolita "parema AI" pärast, vaid ühe
konkreetse kihi pärast.

## 5. Mudelite kaart selle paki jaoks

| Mudel / süsteem | Firma | Riik | Aasta | Parameetrid | Juurdepääs | Äpid | Huvitav omadus |
|---|---|---|---|---|---|---|---|
| Replika backend | Luka | USA | 2017– | avaldamata, teatatult 0,6B pealt 20B peale 2020 paiku | kinnine äpp | Replika, Blush | üheksa aastat ilma versiooninimeta; mudelivahetus tundub isiksusena |
| Character.AI mudelid / Kaiju / PipSqueak | Character Technologies | USA | 2022– | avaldamata | kinnine äpp, müügis pankrotis | c.ai | kasutajate tegelased; Chat Styles nimed alates 18.02.2025, PipSqueak 3 ja ShortSqueak 28.09.2026 teatatult |
| Chai mudelid | Chai Research | Inglismaa/USA | 2021– | 6B, 13B, 24B, 235B-A22B MoE firma ajateljel | kinnine äpp | Chai | 51 000 unikaalset LLM-i tootmises firma väitel, 1,2T tokenit päevas, umbes 5000 GPU-d; blending |
| JLLM | Janitor AI | — | 2023– | avaldamata | tasuta äpis, oma API kõrval | Janitor AI | tasuta piiramatult pluss too-oma-mudel proxy |
| Pygmalion-6B / 13B | Pygmalion kollektiiv | kogukond | 2023 | 6B / 13B | avatud kaalud | SillyTavern, Kobold, pygmalion.chat | esimene rollimängule treenitud avatud mudel laias levikus |
| MythoMax-L2-13B | kogukond | kogukond | 2023 | 13B, Llama 2 baas | avatud kaalud | SillyTavern jt | kogukonna vaikimisi valik aastaid, merge sugupuu pakist 15 |
| SillyTavern | kogukond | kogukond | 2023– | ei ole mudel | AGPL-3.0 | liides kõigile mudelitele | kaart + lorebook + iga backend; mälu on sinu logi |

**Fakt:** Chai arvud vajavad meetodit. "51K unique LLMs" ei tähenda
51 000 baasmudelit; tõenäoliselt loetakse tegelasepõhiseid
fine-tune'e, blendingu kombinatsioone või adaptereid. Firma ei avalda
loendusmeetodit. Atlas kirjutab arvu koos firma väite sildiga, nagu
pakis 11 Epoch ja HF loendustega. Sama kehtib 25M tegelase kohta:
loodud tegelased kokku, mitte aktiivsed ega kvaliteetsed. PolyBuzz
20M+ ja Chai 25M+ on sama klassi arvud: kataloogi suurus, mitte
kasutus.

**Tõenäoline:** Chai 235B-A22B silt sobib Qwen3 nimetamisega, aga Chai
ei kinnita baasi. Silt jääb tõenäoliseks, mitte faktiks.

## 6. Eesti nurk

**Fakt:** ükski neist äppidest ei teata eesti keele tuge omaette
numbriga. Kaaslaseäpi eesti keel sõltub baasmudelist, mida ei avaldata.
Kohalik tee on mõõdetav: SillyTavern pluss avatud mudel, mille eesti
number on pakist 12 teada (EstLLM, EuroLLM, Qwen), annab ainsa
kontrollitava eesti kaaslase. Kaart ise võib olla eesti keeles;
lorebook töötab märksõnadega igas keeles.

**Teooria:** väikese keele jaoks on kohalik arhitektuur ainus, kus
keelekvaliteeti saab valida ja mõõta. Kinnises äpis vahetub mudel
vaikselt ja eesti keel võib ühel hommikul halvem olla ilma teadeteta,
nagu Replika isiksus muutus 2023.

## 7. Kuumad leiud

1. **Fakt:** filter sünnitab platvormi. Replika filter veebruar 2023
   tekitas Pygmalioni, SillyTaverni laine ja Blushi. Character.AI
   filter ja pankrot tekitasid Janitori kasvu ja detsembri 2026
   kolimisturu, kus juhendid jagavad pagulased mälu, filtri, hinna ja
   privaatsuse järgi.
2. **Fakt:** värav liikus. 2023 otsustas firma filter. 2026 otsustavad
   App Store nimekiri (kuus äppi maas okt–nov ühe trackeri meetodiga),
   vanusekontrolli tarnija ja pankrotikohus. Mudel on neljast kihist
   ainult üks.
3. **Fakt:** Character.AI tehingute vahe meetodiga: 2,7B dollarit 2024
   inimeste ja litsentsi eest, 24,7M sularaha 2026 äpi, mudelite ja
   täiskasvanute vestluste eest, Disney 20M tehnoloogia litsents ilma
   vestlusteta. Vestlused on vara, mida 42 osariiki vaidlustavad.
4. **Fakt:** kaart liigub, suhe ei liigu. Character Card V2/V3 PNG tEXt
   tükis kannab tegelast ja lorebook'i, aga üheski versioonis ei ole
   vestluse ega mälu välja. Kolimise hind on mälu.
5. **Fakt:** arvud ilma meetodita on turundus. Replika 40M+ on
   kumulatiivne registreeritud, Character.AI 20M on MAU ja pankrotis
   12M MAU, Chai 1,4M on DAU ja 25M on loodud tegelased, Chai 51K
   LLM-i meetod avaldamata. Neid ei saa ühte ritta panna.
6. **Teooria:** kohalik süsteem (kaart + SillyTavern + avatud mudel) on
   ainus arhitektuur, kus filter, pood, vanusekontroll ja pankrot ei
   saa kaaslast ära võtta. Hind on seadistamine ja nõrgem mudel.
   Sama järeldus nagu pakis 16 avatud kaalude kohta, nüüd kaaslase
   tasandil.

## 8. Uudiste kontroll selle runi jaoks

**Fakt:** viimase aja uued mudelid, mis väärivad kaarti, on juba
järjekorras või pakkides: Bienenelfe-Mini 11,9B/0,65B aktiivne
Aleph Alpha 13.12.2026 Apache 2.0 (järjekord nr 10), Cloudflare Clef 2
13.12.2026 otsustusmudel (järjekord nr 15), GPT-6.3 Astra 11.12
(pakk 10 liin). Uut kaaslaseäpi mudelit 13.–14.12 ei ilmunud; kuum
sündmus on Character.AI kohtuistung 14.–15.12.2026, mis on selle paki
sees. Allikad: https://tpsreport.news/changelog ja
https://tpsreport.news/news .

## 9. Järjekorda lisada

- Character.AI müügi lõpptulemus pärast 14.–15.12 istungit: kes sai
  vestlused, kas äpp jääb, mis saab Kaiju mudelitest (ühendab pakk 16
  teema nr 29, nüüd kuupäevaga).
- Chai 51K LLM loendusmeetod: adapter, fine-tune või blending; ja
  Chai iPhone tagasitulek või mitte.
- Kaaslase mälu mõõtmine: sama 30 päeva vestlus Replika, Kindroid,
  Nomi, Character.AI ja SillyTavern+avatud mudel peal, meenutamise
  täpsus ja hind.
- Eesti tegelaskaartide kogukond: kas on eesti kaarte Chubis ja
  mujal, loendus meetodiga.
- Vanusekontrolli tarnijad oma kihina: Persona, Incode, näo hindamine;
  ekslike lukustuste arv ja apellatsioon.
