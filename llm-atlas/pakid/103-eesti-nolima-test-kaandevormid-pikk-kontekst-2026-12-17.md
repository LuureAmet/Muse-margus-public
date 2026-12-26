# Pakk 103 — Eesti NoLiMa test: ilma sõna kattumiseta, käändevormidega

Valmis 2026-12-17 01:12 EET. Järjekorra teema 83 (pakist 29).
Küsimus: kuidas mõõta pika konteksti leidmist eesti keeles nii, et
sõnaotsing ei aita — ja kas käändevorm üksi on juba takistus.

Lühivastus: inglise NoLiMa näitas, et sõna kattumise eemaldamine
kukutab peaaegu kõik mudelid 32K peal alla poole lühikese konteksti
skoorist. Eesti keeles on kolm lisakihti: tokenimaks (sama tekst
2,26 korda rohkem tokeneid), 14 käänet kahe arvuga (sama sõna
küsimuses ja nõelas eri vormis) ja tüvemuutus (link/lingi/linki).
Protokoll allpool eristab need kolm eraldi harudena. Eesti keelt
ei ole ei NoLiMa ega OneRuleri 26 keele sees — mõõtmist ei ole,
on ainult disain. See pakk on disain, mitte tulemus.

## 1. Mida inglise test juba tõestas

**Fakt:** NoLiMa (Modarressi jt, ICML 2025, arXiv 2502.05167)
peidab nõela heinakuhja, aga küsimus ja nõel ei jaga peaaegu ühtegi
sõna: ROUGE-1 täpsus 0,069 tavalise NIAH 0,905 vastu. Seos tuleb
maailmateadmisest: nõel räägib Semper Opera House'ist, küsimus
küsib Dresdeni kohta. 58 küsimuse-nõela paari, 5 heinakuhja
10 avatud litsentsiga raamatust, iga nõel 26 kohas, 7540 testi
kontekstipikkuse kohta, pikkused 250 kuni 32K tokenit.

**Fakt:** 13 mudelit, kõik lubavad vähemalt 128K konteksti.
32K peal kukkus 11/13 alla poole oma lühikese baasi skoorist.
GPT-4o, üks kahest erandist, 99,3% pealt 69,7% peale. Enamiku
efektiivne pikkus 2K või vähem, GPT-4o-l 8K. Kaks seosehüpet
halvem kui üks. Sõna kattuvusega valikvastused tõstsid Llama 3.3
70B kahe hüppe skoori 32K peal 25,9% pealt 87,2% peale — sama
mudel, sama heinakuhi, ainult otsinguvihje tagasi. Häiriv sõna
kattuvus (küsimuse sõna vales lauses) kukutas GPT-4o efektiivse
pikkuse 1K peale. CoT aitab vähe: 25,9 pealt 34,3 peale kahe
hüppe 32K juures. Reasoning mudelid NoLiMa-Hard peal samuti alla
poole baasi 32K juures.

**Fakt:** OneRuler (Kim jt, COLM 2025, arXiv 2503.01996) tegi
RULERi 26 keeles, 7 ülesannet, 8K–128K. Keeled: zh cs da nl en
fi fr de hi hu it ja ko no fa pl pt ru sr st es sw sv ta uk vi.
Eesti keelt ei ole; lähimad on soome ja ungari. Suure ja väikese
ressursi vahe kasvas 11 protsendipunktilt 8K juures 34 punktini
128K juures (S-NIAH, viis suurima ja viis väikseima Vikipeedia
keelt). Inglise keel oli 64K/128K peal 6. kohal 26-st, poola
esimene umbes 88% — iga keele heinakuhi oli eri raamat, nii et
keelte järjestus on osalt raamatu järjestus. Juhise keel muutis
skoori kuni 20%. Puuduva nõela variant (õige vastus: ei ole)
kukutas skoori ka tavalisel ülesandel; o3-mini-high ennustas
puudumist valesti ka suurtes keeltes.

**Teooria:** mõlemad testid mõõdavad sama asja kahest otsast:
reklaamitud aken on maht, mitte leidmine. Eesti keele kohta ei
ole kumbagi arvu, ja soome/ungari number ei asenda eesti oma,
sest tokeniser ja treeningandmete hulk on keelekaupa erinevad.

## 2. Eesti kolm lisakihti

### 2.1 Tokenimaks muudab pikkuse tähendust

**Fakt (pakk 12):** kuue tokeniseri keskmine eesti 2,78 tokenit
sõna kohta, inglise 1,23, suhe 2,26 (SIB-200 paralleeltekst).

Arvutus sellest: 128K tokeni aken mahutab umbes 46 000 eesti
sõna või umbes 104 000 inglise sõna. Sama sõnade arv eesti
keeles vajab umbes 289K tokenit. Seega "128K test" on eesti
keeles sisult 2,26 korda lühem dokument. Protokoll peab jooksma
kahel teljel: sama tokenite arv (mudeli aken, hind) ja sama
sõnade arv (dokumendi suurus, kasutaja kogemus). Üks telg üksi
valetab ühes suunas.

### 2.2 Kääne: sama sõna, eri string

**Fakt:** eesti nimisõnal 14 käänet kahe arvuga, 26 käändkonda
standardgrammatikas, tüvemuutus astmevaheldusega (link, lingi,
linki; kirsi, kirssi). Inglise keeles on küsimuse ja nõela sõna
tavaliselt sama string; eesti keeles on loomulik lause peaaegu
alati eri vormis: nõel "raamatukogu asub Tartus", küsimus "mis
linnas on raamatukogu?" — Tartus/Tartu ei kattu stringina.
See tähendab: eesti loomulik tekst on juba pool NoLiMa, ilma
maailmateadmiseta. Küsimus on, kas mudel seob vormid lemmaks
või otsib stringi.

**Teooria:** kui mudel otsib stringi, on eesti keele langus
pikas kontekstis suurem kui inglise oma samal sõnade arvul,
sest iga käändevorm on omaette harv tokenijada. Kui mudel seob
lemmad, vahe kaob ja jääb ainult tokenimaks. Seda ei tea keegi,
sest mõõtmist ei ole. Haru B allpool mõõdab täpselt seda.

### 2.3 Tüvemuutus ja liitsõnad

Astmevaheldus muudab tüve ennast (palk/palga, tuba/toa), liitsõna
peidab piiri (raamatukogu, keelemudel). Tokeniser lõikab need
kohtadest, mis ei järgi morfeemipiiri (pakk 38: Purasoni jätkuv
BPE tõstis baidi/token 2,64 pealt 4,46 peale). Nõela võtmesõna
valik peab katma: tavaline kääne, astmevaheldusega tüvi,
liitsõna, pärisnimi käändevormis. Pärisnimed on kõige
kasutajam, sest päris dokumendis otsitakse nimesid ja kohti.

## 3. Protokoll: neli haru, üks heinakuhi

60 nõela, igaüks eesti ja inglise paarina (sama fakt, sama
seosetüüp). Nõelad kirjutatakse käsitsi, mitte tõlgitakse
NoLiMa omi — inglise seosed (Dresden, Semper) mõõdaksid
maailmateadmist, mitte eesti keelt. Eesti seosed: koht ja
tunnus (Tartu ja Emajõgi), asutus ja linn, isik ja amet,
sündmus ja aasta. Fiktivsed faktid (väljamõeldud isik, number,
kuupäev), et vastus ei tuleks treeningandmetest.

| Haru | Nõel | Küsimus | Mida mõõdab |
|---|---|---|---|
| A sõna kattub | "Kalevi kommivabrik asub Tallinnas" | "Kus asub Kalevi kommivabrik?" | tavaline NIAH, ülempiir |
| B käändevorm | "…jõuti Tartusse…" | "Mis linna jõuti?" | lemma sidumine ilma maailmateadmiseta |
| C varjatud seos | "Emajõe ääres…" | "Mis linnas…?" ilma Tartut nimetamata | NoLiMa eesti kujul |
| D häirija | C + valed laused küsimuse sõnaga | sama mis C | vale sõnaotsingu hind |
| E puuduv nõel | nõela ei ole | sama | kas mudel ütleb "ei ole" |

Heinakuhi: eesti raamatud ja artiklid avatud litsentsiga
(Vikipeedia et, HPLT eesti osa, vanad raamatud), filtreeritud
nii, et nõela vastus ega seosesõna heinakuhjas ei esine —
NoLiMa filter. Inglise paar sama meetodiga. Iga nõel 5 sügavusel
(10/30/50/70/90%). Pikkused 1K/8K/32K/128K tokenit pluss
sõnade telg: sama sõnade arv kui inglise 8K/32K/128K, eesti
tokenites arvutatuna iga mudeli tokenizeriga eraldi.

Skoorimine: täpne string ja lemma-normaliseeritud eraldi.
Eesti vastus "Tartus" küsimusele "mis linnas" on õige sisu,
vale vorm — kaks skoori näitavad, kas viga on leidmises või
vormistamises. Inglise harul seda vahet ei ole, see ongi
eesti mõõtmise lisaväärtus.

## 4. Valim ja hind, arvutusega

60 nõela x 5 sügavust = 300 testi lahtri kohta (haru x pikkus
x keel). Wilsoni vahemik p=0,5 juures pluss/miinus 5,7
protsendipunkti. Paarisvõrdlus (sama nõel et vs en, või haru
A vs B) McNemari arvutusega: 10 punkti vahe, 20% lahknevaid
paare, võimsus 80% — vaja 157 paari; 300 paari katab selle.
5 punkti vahe vajaks 471 paari, seda protokoll ei luba.

Sisendtokenid mudeli ja keele kohta, 4 pikkust, üks haru:
300 x (1K+8K+32K+128K) = 50,7M tokenit. Neli haru A–D pluss E
väiksemalt: umbes 200M tokenit keele kohta, et+en umbes 400M.
Hind sisendi järgi: 0,10 USD/M juures 40 USD, 0,50 juures
200 USD, 2 USD juures 800 USD, 8 USD juures 3200 USD mudeli
kohta. Odav mudel täisprotokolliga, kallis ainult harud B ja C
32K/128K peal: 300 x 160K x 2 haru x 2 keelt = 192M tokenit,
8 USD/M juures umbes 1536 USD. Vahemälu ei aita, iga heinakuhi
on erinev; batch -50% aitab (pakk 100), kui tähtaeg lubab.

Kandidaadid: EstLLM-8B ja EuroLLM-9B (eesti kohandus, kontekst
kontrollida), Qwen4-35B-A3B, DeepSeek V4.1-Flash-1214, üks
kinnine tipp (GPT-6.3 Astra või Gemini 4), üks reasoning
režiim sees/väljas samal mudelil. Iga mudeli juurde snapshot,
tokenizer, tegelik tokenite arv lahtri kohta — mitte nominaalne
pikkus, sest iga tokenizer lõikab eesti teksti erinevalt.

## 5. Mida tulemus otsustaks

**Teooria 1:** haru B langus A suhtes on eesti keele oma
NoLiMa efekt. Kui B kukub 32K peal nagu inglise C, siis eesti
kasutaja iga loomulik küsimus on juba varjatud seose test ja
pikk kontekst eesti keeles on reklaamitust nõrgem ka sama
sõnade arvu juures.

**Teooria 2:** kui B püsib ja ainult C kukub, seob mudel
lemmad hästi ja eesti probleem on ainult tokenimaks: aken
mahutab vähem dokumenti, leidmine ise on sama hea.

**Teooria 3:** haru D hind on eesti keeles suurem, sest
käändevormide häirijad (sama tüvi vales käändes) näevad
stringina sarnasemad välja kui inglise häirijad. NoLiMa
inglise tulemus: häirija kukutas efektiivse pikkuse 1K peale;
eesti keeles võib sama teha loomulik tekst ilma kunstliku
häirijata, sest heinakuhjas on sama linna nimi kümnes vormis.

Praktiline väljund: mudeli kaardile väli "efektiivne pikkus
eesti keeles, haru B ja C, sõnade teljel". Ilma selleta on
"1M kontekst" eesti kasutajale number ilma tähenduseta —
sama järeldus kui pakis 29, nüüd mõõdetava protokolliga.

## 6. Uudiste kontroll 17.12 öösel

**Fakt:** uut lipulaeva ei ilmunud. Gemini Titanium (Fairwind
Beacon) ja Perplexity Hydra 1 Flash on juba järjekorras
teemadena 334–335, Viettel VAI-1.3 teemana 345. Uus järjekorda:
Context Language Models (Shao jt, UW + Meta Superintelligence
Labs + MIT + Trillium, arXiv 2609.37725, september 2026, detsembri
uudistes uuesti esile): kontekst on fail, mudel redigeerib oma
elavat konteksti Bashiga, iga muudatus sünkroonis järgmise
vooruga. BrowseComp-Plus Qwen3.6-27B peal 59,4%, 11,4%
suhteliselt üle tugevaima baasi (Codex-stiilis kokkuvõte),
21,5% vähem prefix-reuse FLOPs, paberiarvud. See on pika
konteksti teine vastus: mitte suurem aken, vaid mudel ise
otsustab, mis aknas jääb. Replit ostis Cline'i 16.12, all-stock,
umbes 110M USD väärtuse lähedal teadete järgi — koodiagendi
kestfirma muster, järjekorda.

Allikad: arXiv 2502.05167 (NoLiMa), arXiv 2503.01996
(OneRuler), arXiv 2609.37725 (CLM), pakid 12, 29, 38, 100.
