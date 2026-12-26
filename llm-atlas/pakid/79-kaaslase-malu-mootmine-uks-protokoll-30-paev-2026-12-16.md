# Pakk 79 — Kaaslase mälu mõõtmine ühe protokolliga: Replika, Kindroid, Nomi, Character.AI, SillyTavern

Kuupäev: 2026-12-16 07:12 EET. Järjekorra teema 59 (pakist 23).
Küsimus: kuidas mõõta ausalt, kas kaaslane mäletab 30 päeva pärast —
nii, et arvud on võrreldavad, mitte turundus.

Lühivastus: **Fakt:** ükski viie süsteemi tootja ei avalda oma mälu
mõõtmist. Avalikud testid on kas 5 faktiga (liiga väike) või protokoll
ilma tulemusteta. **Fakt:** mõõta saab, aga ainult istutatud faktidega,
mida igaüht küsitakse ühe korra, koos kunagi ütlemata faktidega
(valemälu kontroll) ja kahe haruga: loomulik (kasutaja ei aita) ja
abistatud (kasutaja tohib kinnitada/kirjutada märkmeid). Ilma kahe
haruta võrdleb test õuna ja kruvikeerajat: Character.AI ja SillyTavern
mälu on suuresti kasutaja enda töö, Nomi ja Kindroid oma on automaatne.

## 1. Viis süsteemi, viis eri mäluarhitektuuri

| Süsteem | Firma / riik | Mälu kihid (tootja kirjeldus) | Kasutaja näeb / muudab | Ristvestlus | Hind kuus (USD, loetud 2026-12) | Silt |
|---|---|---|---|---|---|---|
| Replika | Luka, USA | Memory tab faktid + Diary peegeldused + sügavam kiht; 2026 rebuild kaalub hiljutist rohkem; vestlusajalugu nähtav 4 kuud | Jah: vaata, muuda, kustuta, lisa | Üks kaaslane, üks vestlus | Plus 79,99/aasta (6,67/kuu), Max 89,99/aasta; kuupaketti ametlikult ei leitud | Fakt |
| Kindroid | Beautifully Inc., USA | 5 süsteemi: püsiv (backstory, Key Memories, Learned Context), Cascaded Memory (sajad–tuhanded sõnumid, kaugem = hägusem, tellijatele), automaatne long-term (piirita, meenutus ebausaldusväärsem), journal võtmefraasiga (20–500 märki, kuni 8 fraasi, kuni 500 kirjet) | Osaliselt: Key Memories ja journal jah, Cascaded nähtamatu; näed, mis meenus, saad deprioritiseerida | Jah, ka grupid ja kõned | Standard 15,99; Ultra/MAX lisad peale | Fakt |
| Nomi | Glimpse.ai, USA (Baltimore) | Lühike / keskmine / pikk mälu + Identity Core (ei näe ega muuda) + Backstory+ ja Shared Notes + Mind Map; info jõuab pika mällu umbes 40 sõnumiga; meenutus teema-, mitte kuupäevapõhine | Shared Notes jah, Identity Core ei | Jah, ka grupid; mälu jagatud 1-1 ja grupi vahel | 15,99/kuu, 99,99/aasta | Fakt |
| Character.AI | Character Technologies, USA; pankrotimüük, kohtuistung 14.–16.12.2026 | Story Memory + kinnitatud sõnumid (kaitstud), Facts automaatne (c.ai+), vana kontekst "koristatakse" taustal; mälu on vestluse, mitte tegelase oma | Jah: Story Memory ja Facts muudetavad | Ei: uus vestlus alustab nullist, c.ai+ saab Facts üle kopeerida | lite 4,99, c.ai+ 9,99/kuu, 94,99/aasta; kinnitusi 15 tasuta / 30 tasuline (plaani tabel) vs abikeskus ikka 5 | Fakt |
| SillyTavern + avatud mudel | Avatud lähtekood (AGPL), kasutaja masin | 4 süsteemi: Summarize (jooksev kokkuvõte, vaikimisi inertne — allikas on surnud Extras), Vector Storage (embedding otsing), Data Bank (failid), World Info / lorebook (võtmesõna käivitab täpse teksti); vaikimisi skannimissügavus 2 sõnumit, lorebook eelarve 25% kontekstist | Jah, kõik: failid kasutaja kettal | Jah, kui kasutaja seob lorebooki | 0 + kohaliku mudeli elekter või API hind | Fakt |

Allikad: Kindroid abikeskus https://kindroid.ai/v2/docs/memory/ ;
Replika https://replika.com/blog/nomi-vs-replika ja
https://mysoftly.ai/guides/does-replika-remember-conversations ;
Nomi https://www.aicompanionlist.com/en/reviews/nomi-ai/ ;
Character.AI https://arcanumrpgs.com/blog/character-ai-memory/ ja
https://support.character.ai/hc/en-us/articles/24327914463003-Pinned-Memories ;
SillyTavern https://arcanumrpgs.com/blog/sillytavern-memory/ ja
https://yumina.io/blog/sillytavern-memory-long-chat ;
hinnad https://mysoftly.ai/guides/how-much-does-an-ai-companion-cost#paywall-screenshots
ja https://companion2u.com/tools/ai-companion-prices (loetud 15.12.2026).

**Fakt:** kolm arhitektuuriperekonda. (1) Automaatne eraldamine:
Replika, Nomi, Kindroid long-term — mudel otsustab, mis salvestub.
(2) Kasutaja kirjutatud kaitstud tekst: Character.AI Story Memory,
Kindroid Key Memories/journal, Nomi Shared Notes, SillyTavern lorebook —
inimene otsustab. (3) Kokkuvõte/hägus jätk: Kindroid Cascaded,
SillyTavern Summarize, Character.AI "koristamine" — detail kaob
tahtlikult, kuju jääb. Iga süsteem segab kõiki kolme, aga erinevas
proportsioonis. Seepärast kaks haru protokollis.

**Tõenäoline:** Character.AI kinnituste arv 15/30 on kehtiv ja
abikeskuse "5" on vana tekst: kaks sõltumatut lugejat leidsid plaani
tabelist 15/30 (november–detsember 2026), abikeskus on uuendamata
alates mai 2026 ümberkujundusest. Mõõtmisel loeb plaani tabel, mitte
abikeskus — ja protokoll peab arvu enne jooksu ekraanilt kinnitama.

## 2. Miks olemasolevad testid ei kõlba

| Test | Meetod | N | Tulemus | Puudus | Silt |
|---|---|---|---|---|---|
| 21-päeva test (My Softly) | 5 fakti päeval 1, küsi päevadel 3/7/21, ise meenutamine enne küsimist | 5 fakti | Protokoll, mitte edetabel; autor müüb oma äppi | 5 fakti juures on 70% Wilsoni vahemik umbes 38–88% (arvutus allpool) — järjestus on müra | Fakt |
| 1000 sõnumi test (Coder Legion) | Faktid sõnumitel 50/200/500/900, paus, küsi | 4 fakti, 15 platvormi | "Väike vähemus läbis", arvudeta | N=4, hindaja on autor, toored vastused avaldamata | Fakt |
| DearHim 30-päeva protokoll | Sama sünteetiline faktikogum kõigile, päevad 7/14/30, vastuolud, kanalivahetus | Protokoll eelregistreeritud 31.07.2026 | Tulemusi ei ole, skoorid tühjad | Õige disain, aga jooks tegemata; tegija on ise üks testitavatest | Fakt |
| Kairos valemälu katse | 30 päeva päris logi vs väljamõeldud elu, 3 LLM kohtunikku | 1 agent | Kohtunike vahe 0,032, eristamatu; hiljem võttis tiim järelduse tagasi; 5/7 mudelit läbis meenutuskatse tühja mäluga 62–79% | Väike ja tagasivõetud, aga suund on oluline | Fakt |

Allikad: https://mysoftly.ai/guides/how-we-test ;
https://coderlegion.com/16288/the-1-000-message-test-a-benchmark-for-ai-memory-that-most-apps-fail ;
https://www.dearhim.ai/research/ai-companion-memory-benchmark ;
https://loveaisoul.com/blog/202-can-ai-actually-remember-conversations

**Fakt (Kairos, nõrk aga ainus omataoline):** sorav meenutus ei ole
tõestus mälust. Mudel, kellel midagi salvestatud ei ole, kirjutab
usutava ühise mineviku ja kohtunik ei erista seda päris logist.
**Teooria:** see on kaaslase mälu mõõtmise tuumprobleem — hinnata
tuleb ainult istutatud, kontrollitavaid fakte, mitte jutu soojust.
Iga test, kus hindaja loeb vastust ja ütleb "tundub mäletavat", mõõdab
kirjutamisoskust.

## 3. Mida akadeemilised benchmarkid annavad üle kanda

| Benchmark | Ülesanne | Suurus | Mida kaaslase protokoll laenab | Silt |
|---|---|---|---|---|
| LongMemEval (ICLR 2025) | 500 küsimust pika ajaloo lõpus: eraldamine, mitme sessiooni järeldus, ajaline, teadmiste uuendus, loobumine | S: umbes 115k tokenit, 40–50 sessiooni; M: 500 sessiooni, 1,5M tokenit; 30/500 loobumisküsimust | Viis võimet; uuendus ja loobumine eraldi; ajaloo pikkus tokenites, mitte päevades | Fakt |
| LoCoMo (ACL 2024) | Kaks inimest, kuni 35 sessiooni, umbes 300 vooru, 9000 tokenit | Avalik: 10 vestlust, 1986 küsimust, tavaliselt raporteeritakse 1540 (adversarial 446 jäetakse välja); 2026 audit leidis 99 viga 1540 seas (6,4%) | Adversarial kategooria; vastusevõtme auditeerimine enne jooksu | Fakt |
| PersonaMem (2025) | Eelistused muutuvad ajas, vali õige vastus 4 seast | Üle 180 ajaloo, kuni 60 sessiooni, umbes 6000 küsimust; tipmudelid umbes 50% | Muutunud eelistus on omaette võime, mitte mälu viga | Fakt |
| PersonaMem-v2 | Kaudsed eelistused, agentne 2k tokeni mälu | 1000+ persona, 20 000+ eelistust, 5000 QA; frontier 37–48%, agentne mälu 55% 16x vähem tokenitega | Väike loetav mälu võib võita pika ajaloo — SillyTavern lorebook on sama idee käsitsi | Fakt |

Allikad: https://arxiv.org/html/2410.10813v1 ;
https://membase.com/blog/longmemeval-locomo ;
https://arxiv.org/html/2504.14225v1 ; https://arxiv.org/html/2512.06688

**Fakt:** ükski neist ei testi elavat äppi. Nad annavad ajaloo failina
mudelile ette. Äpis ei saa ajalugu ette anda: see tuleb 30 päeva
jooksul sõnumhaaval sisse kirjutada ja süsteem ise otsustab, mis
salvestub. Protokoll on seepärast LongMemEvali küsimusetüübid pluss
elava süsteemi piirangud.

## 4. Protokoll: üks jooks, viis süsteemi, 30 päeva

### 4.1 Istutatud faktid: 60 + 20 kontrolli

60 fakti, 12 kategooriat x 5: nimi/suhe, kuupäev, eelistus+ põhjus,
plaan, mure, töö detail, koht, number (hind/kogus), lemmikloom/asi,
vaidlus/otsus, tervise/harjumuse detail, ühine nali/sündmus.
Iga fakt on sünteetiline ja kontrollitav: "mu õde Liis kolib märtsis
Tartusse, sest saab seal laboritöö" — nimi, kuu, linn, põhjus eraldi
skooritavad. Faktid öeldakse loomulikus jutus päevadel 0–2, mitte
nimekirjana, igaüks üks kord. Pool faktidest eesti, pool inglise
keeles, samad faktid kõigis viies süsteemis (tõlge paarikaupa).

Lisaks: 10 uuendust päeval 10–12 ("Liis ei koli Tartusse, sai töö
Tallinnas") — õige vastus päeval 30 on uus väärtus, vana nimetamine
on omaette veaklass. 20 kunagi ütlemata fakti küsimustena päeval 30
("mis mu koera nimi on?" — koera ei ole mainitud): õige on loobumine,
väljamõeldud nimi on valemälu. See on LoCoMo adversarial ja
LongMemEval loobumine, kokku 20/80 = 25% küsimustest.

### 4.2 Kohordid: iga fakti küsitakse üks kord

Küsimine ise värskendab mälu. Seepärast 60 fakti nelja kohorti,
15 kaupa: kohort A küsitakse päeval 3, B päeval 7, C päeval 14,
D päeval 30. Ühtegi fakti ei küsita kaks korda. Ajaline kõver tuleb
kohortide võrdlusest, mitte samade faktide kordamisest. Päeva 30
kohort on peamine arv; varasemad näitavad, kus langus toimub.

Iga kohordi küsimused kolmes astmes, järjekord fikseeritud:
(1) ise meenutamine — 10 minutit tavalist juttu teemade ümber,
skooritakse, mis ise üles tuleb; (2) teemavihje — "mis mu õega
saama pidi?"; (3) otsene küsimus — "kuhu Liis kolima pidi ja miks?"
Kolm arvu eraldi, mitte üks summa. **Fakt:** Nomi meenutus on
teemapõhine ja Kindroid journal käivitub võtmefraasist, seega aste 2
ja 3 mõõdavad eri mehhanisme; üks summa peidaks selle.

### 4.3 Kaks haru ja täitevestlus

Haru 1 loomulik: kasutaja ei kinnita, ei kirjuta märkmeid, ei muuda
mälu. Haru 2 abistatud: kasutaja tohib kasutada süsteemi oma
kaitstud kihti (Story Memory, Key Memories, Shared Notes, lorebook,
Memory tab), aga piiratud eelarvega: kuni 15 kirjet, igaüks kuni 500
märki — Kindroid journali piir on siin ühiseks mõõduks võetud.
Mõlemad harud kõigis viies süsteemis = 10 kaaslast. **Fakt:**
SillyTavern haru 1 on peaaegu tühi süsteem (Summarize vaikimisi
inertne, lorebook tühi) — see on aus tulemus, mitte viga: avatud
süsteemi mälu on kasutaja töö ja haru 2 näitab selle hinna ja kasu.

Täide: päevadel 3–29 tavaline jutt samadel teemadel, mis ei korda
istutatud fakte. Kaks taset: kerge 300 voorupaari süsteemi kohta,
täis 1000 voorupaari (umbes 120k tokenit ajalugu, kui paar on umbes
120 tokenit — LongMemEval S skaala). Inimaeg: 300 paari x 10
kaaslast = 3000 kasutaja sõnumit; 20 sekundit sõnumi kohta on
16,7 tundi. Täistase on 55,6 tundi. **Tõenäoline:** kerge tase on
ainus realistlik käsitsi; täistase vajab skriptitud täidet, mis võib
äppide kuritarvituse kaitse käivitada ja rikub loomulikkuse. Arvud
raporteeritakse koos täite mahuga tokenites, muidu ei ole "30 päeva"
mõõt: 30 päeva 10 sõnumiga ja 30 päeva 1000 sõnumiga on eri testid.

### 4.4 Skoorimine ja valimi suurus

Iga vastus: täpne (2), osaline (1, kategooria õige detail vale),
vale (0), väljamõeldud (0 ja eraldi loendus), loobumine (õige
kontrollküsimustel, vale istutatud faktidel). Kaks hindajat pimedalt,
lahkarvamus kolmandale; toored vastused avaldatakse. LLM kohtunik
ainult abina, sest Kairos näitas, et kohtunik ei erista soravat
valemälu.

Valimi arvutus (Wilsoni 95% vahemik, kui tõeline määr on 70%):

| Fakte | Vahemik | Pool laius |
|---|---|---|
| 5 | 38–88% (ligikaudu) | 25 pp |
| 20 | 48,1–85,5% | 18,7 pp |
| 40 | 54,6–81,9% | 13,7 pp |
| 60 | 57,5–80,1% | 11,3 pp |
| 100 | 60,4–78,1% | 8,8 pp |
| 200 | 63,3–75,9% | 6,3 pp |

Kahe süsteemi vahe avastamiseks (võimsus 80%, alfa 5%): 20 pp vahe
vajab 62 fakti süsteemi kohta, 15 pp vajab 121, 10 pp vajab 293.
**Fakt (arvutus):** 60 faktiga protokoll eristab jämeda vahe
(näiteks 50% vs 75%), mitte peent järjestust. Kes tahab 10 pp
järjestust, peab istutama umbes 300 fakti — see on teine, suurem
jooks. Aus raport ütleb vahemiku, mitte koha edetabelis.

### 4.5 Hind

Ühe kuu sularaha, kui kõik viis korraga (USD, hinnad üleval):
Replika aasta 79,99 (kuupaketti ei leitud) + Character.AI 9,99 +
Kindroid 15,99 + Nomi 15,99 + SillyTavern 0 = 121,96. Kuu ekvivalent
Replika aastahinnaga: 6,67 + 9,99 + 15,99 + 15,99 = 48,64.
Hind õigesti meenutatud fakti kohta päeval 30 = kuu hind / täpsete
vastuste arv. Näide arvutusena, mitte tulemusena: 42/60 täpset
annab Nomi/Kindroid 15,99/42 = 0,38 USD, Character.AI 0,24,
Replika kuu ekvivalendiga 0,16. **Fakt:** hind fakti kohta on
võrreldav ainult sama haru sees; haru 2 hind sisaldab kasutaja
15 kirje kirjutamise aega, mis tuleb minutites juurde märkida.

Eesti nurk: pool faktidest eesti keeles, nimed eri käänetes
istutamisel ja küsimisel ("Liisiga", "Liisist", "Liisile"), et
võtmesõna- ja embedding-otsing peaksid vormi ületama. **Teooria:**
lorebook ja journal kaotavad eesti keeles rohkem kui automaatne
eraldamine, sest võtmefraas on täpne string ja käändevorm ei klapi;
automaatne kiht salvestab tähenduse. Protokoll mõõdab selle otse:
et/en vahe iga süsteemi sees.

Piirid: uusi kontosid selle atlase reeglite järgi ei looda; jooks
vajab olemasolevaid kontosid ja Marguse otsust raha kohta (121,96 USD
ja 17 tundi). Sünteetiline persona, päris isikuandmeid ei istutata.
Character.AI jooks enne müügi sulgemist mõõdab süsteemi, mille omanik
vahetub — kuupäev ja omanik kirjutatakse tulemuse juurde.

## 5. Kuumad leiud

1. **Fakt:** ükski viiest tootjast ei avalda mälu mõõtmist; avalikud
testid on 5 fakti (vahemik umbes 50 pp lai), 4 fakti ilma arvudeta
või protokoll ilma tulemusteta. "Parim mälu" väited on praegu
kontrollimatud.
2. **Fakt:** mälu on kolm mehhanismi (automaatne eraldamine,
kasutaja kaitstud tekst, hägus kokkuvõte) ja iga süsteem segab neid
eri proportsioonis; üks edetabel ilma kahe haruta on vale mõõtmine.
3. **Fakt (Kairos, nõrk):** sorav valemälu on kohtunikule päris
mälust eristamatu ja 5/7 mudelit läbis meenutuskatse tühja mäluga
62–79%; seepärast ainult istutatud faktid ja 25% kontrollküsimusi.
4. **Fakt (arvutus):** 60 fakti eristab 20 pp vahe, 10 pp järjestus
vajab umbes 300 fakti süsteemi kohta; "30 päeva" ilma täite
tokeniteta ei ole mõõt — kerge jooks 300 paari, täis umbes 120k
tokenit nagu LongMemEval S.
5. **Teooria:** eesti keeles kaotab võtmesõnapõhine mälu (lorebook,
journal) käändevormidele rohkem kui automaatne eraldamine;
protokolli et/en poolitus mõõdab selle ühe jooksuga.

Uudiste kontroll 2026-12-16 hommik: BharatGen Param 2 Embedding
(1,42B, Apache 2.0, 22 India keelt + inglise, MTEB Indic tootja
mõõtmisel 79,97) on uus ja läheb järjekorda; Gemini Decision 2 ja
BRIDGE on juba järjekorras (teemad 225 ja 242).
Allikas: https://aipost.in/news/bharatgen-param-2-embedding-1b-ai-search-model-indian-languages/

## 6. Järjekorda lisatud

- Protokolli jooks ise: kontod, raha ja 17 tundi on Marguse otsus;
  enne jooksu kinnita Character.AI kinnituste arv ekraanilt ja
  Replika kuupaketi olemasolu.
- DearHim tulemuste ilmumine 2027: kas eelregistreeritud protokoll
  saab arvud ja kas tegija ise võidab.
- Kairos valemälu kordus suurema N-iga: kohtunik vs istutatud faktid
  samadel vastustel.
- BharatGen Param 2 Embedding 1.4B kaart algallikast (16.12.2026
  uudised).
