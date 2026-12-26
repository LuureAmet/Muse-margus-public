# Pakk 257 — GPT-Ada Copiloti privaatbeetas: üks mudel, kaks ust

Kuupäev: 2026-12-21 19:57 EET. Järjekorra teema 855
(GPT-Ada GitHub Copiloti privaatbeeta 21.12), uudiste
kontroll tehtud. Mudel ise on kaardistatud pakis 253;
siin on jaotuskanal ja väravate võrdlus.
Sildid: Fakt / Tõenäoline / Teooria.

## Kaart

| Väli | GPT-Ada GitHub Copilotis |
|---|---|
| Mudel / tegija | GPT-Ada, OpenAI, USA (pakk 253) |
| Kanal / tegija | GitHub Copilot, GitHub (Microsoft), USA |
| Release | 21.12.2026 privaatbeeta, changelog 14:43 UTC ehk 16:43 EET |
| Tüüp | koodiagentmudel mudelivalikus, pikk keeruline kooditöö |
| Parameetrid / kontekst | avaldamata, changelogis ei ole |
| Juurdepääs | ainult valitud Copilot Business ja Enterprise organisatsioonid, kasutusjuhtumi ülevaatusega |
| Hind | avaldamata; krediidimäära ega kordajat ei ole |
| Pinnad | 10 kirjet loendusel: 5 IDE-d, CLI, pilveagent, äpp, github.com, mobiil (iOS ja Android eraldi platvormina 11) |
| Keeled | nimetamata, eesti keel nimetamata |
| Huvitav omadus | sama väravamudel jõuab samal päeval nii Voyageri partneriteni kui ka tavalisse koodiäppi, aga ainult nimekirja alusel |
| Staatus | elus privaatbeetas; üldist kättesaadavust ega kuupäeva ei lubata |

Allikad: https://blog.github.com/changelog/2026-12-21-gpt-ada-is-now-in-private-preview-for-github-copilot/
(algallikas, loetud 2026-12-21) ja
https://smarterthanus.ai/github-copilot-models-costs/
(Copiloti hindade teisene kokkuvõte, kontrollitud
21.12.2026, Ada tabelis puudub) ja
https://www.purist.online/pages/news/openais-gpt-ada-enters-github-copilot
ja https://diffvibe.com/articles/gpt-ada-enters-github-copilot-private-preview
(kõik loetud 2026-12-21).

## 1. Kaks ust samal päeval

**Fakt:** 21.12 avanes GPT-Adale kaks eri ust.
Voyager (pakk 253) annab valitud ettevõtetele ja
uurimisorganisatsioonidele juurdepääsu kasutusjuhtumi
kaupa, töö kiibi, kerneli, robootika ja teaduse
juures, osaliselt nii, et OpenAI jookseb katseid
partneri eest ise. Copiloti uks annab sama nimega
mudeli kooditööks mudelivalikusse. GitHub kirjeldab
tööd nii: kui tuttav lähenemine takerdub, vaidlustab
mudel eeldusi, proovib alternatiive ja koordineerib
mitut agenti, et jälitada peeneid vigu suurtes
koodibaasides ja võrrelda parandusi.

**Fakt:** kas need on sama checkpoint ja sama
tingimustega, ei ole avaldatud. Changelog ei nimeta
versiooni, konteksti, reasoning-taset ega hinda.
Voyageri pool ei nimeta Copilotit. Seega on registris
üks mudelinimi kahe juurdepääsukanaliga, mitte
tõestatud üks identne teenus.

**Teooria:** Copilot on Voyageri mudeli esimene
jaemüügilaadne pind: mudel ei jõua avalikku API-sse,
aga jõuab äppi, kus miljonid arendajad mudelit
valivad. Värav ei kao, see kolib äpi sisse
nimekirjaks. Nii saab labor päris kasutusandmeid
ja koormustesti ilma avaliku release'ita.

## 2. Neli väravat järjest

**Fakt:** juurdepääs nõuab nelja järjestikust
tingimust loendusel algallika järgi:

| Värav | Kes otsustab | Tingimus |
|---|---|---|
| 1. Plaan | organisatsioon | Copilot Business või Enterprise, 2 plaani |
| 2. Vastuvõtt | GitHub | valitud grupp, taotlus konto tiimi kaudu, ülevaatus kasutusjuhtumi järgi |
| 3. Maht ja kaitsed | GitHub | laiendamine ainult mahu ja kaitsete lubamisel, kuupäeva ei ole |
| 4. Kasutaja | organisatsiooni admin | mudelipoliitika Copiloti seadetes määrab, kes kasutajatest mudeli näeb |

**Fakt:** ükski värav ei ole iseteeninduslik:
nuppu, millega organisatsioon end ise sisse lülitab,
ei ole. Plaan üksi ei anna midagi; ka Business või
Enterprise klient peab ootama vastuvõttu. Individuaal-
plaanid (Free, Pro, Pro+, Max) on teates nimetamata
ja seega väljas.

**Teooria:** see on staged release'i uus vorm:
mitte kuupäevade jada kõigile, vaid nimekiri, mille
kasvukiirust kontrollib müüja mahu ja kaitsete
sõnastusega. Register vajab värava liigi kõrvale
värava otsustaja välja: labor, kanal, admin või
kasutaja ise.

## 3. Pinnad: lai jaotus, kitsas nimekiri

**Fakt:** vastuvõetud kasutaja näeb Adat
mudelivalikus 10 kirje peal loendusel: Visual Studio
Code, Visual Studio, JetBrains IDE-d, Xcode, Eclipse,
Copilot CLI, Copilot cloud agent, GitHub Copiloti
äpp, github.com ja GitHub Mobile. Mobiil iOS ja
Android eraldi platvormina annab 11 platvormi.
Jaotus on seega kohe täislaius, mitte ühe kliendi
katse.

**Fakt:** hind puudub täielikult: ei tokenihinda,
ei krediidikordajat, ei näidisvooru hinda. Võrdluseks
on Copiloti avalikus hinnakirjas teisese kokkuvõtte
järgi GPT-6.3 Astra 8/40 USD 1M tokeni kohta ja
näidisvoor 22 krediiti; Ada rida selles tabelis
puudub. Arvutusena ei saa Ada ülesande hinda
Astra vastu panna, sest nimetaja puudub.

**Fakt:** benchmarki, konteksti, piirmäära,
regiooni ega kliendi miinimumversiooni changelog
ei anna. Kvaliteediväide toetub OpenAI Voyageri
positsioonile pakist 253 (kiibitest 5,0x referents,
GDPx 37,1), mitte Copiloti mõõtmisele. Sõltumatu
skoor 0.

## 4. Eesti nurk

**Fakt:** Eesti organisatsioon saab ukse taha
ainult Business või Enterprise plaani ja GitHubi
vastuvõtuga; regiooni piirangut ei ole nimetatud,
aga ka selle puudumist ei ole kinnitatud. Eesti
keel on nimetamata nii mudeli kui ka kanali
teates. Koodiülesannete eesti käskluse katse
(pakk 69 protokoll) ootab seega esimest vastuvõetud
organisatsiooni või üldist kättesaadavust.

**Teooria:** väravamudeli eesti mõõtmine ei sõltu
enam ainult rahast ja API võtmest, vaid nimekirja
sattumisest. See on uus mõõtmise pudelikael:
mudel võib olla äpis olemas ja ikka mõõtmatu.

## Loendus

Loendusmeetod: üks katmata jaotuskanal 21.12
uudistest, algallikas GitHub Changelog, pinnad ja
väravad loendatud teate tekstist. Kanaleid 2
(Voyager ja Copilot), plaane 2, väravaid 4 järjest,
pindu 10 kirjet ehk 11 platvormi, avaldatud hind 0,
benchmark 0, sõltumatu skoor 0, eesti keel 0/1.
Uudiste kontroll: uut katmata lipulaeva 21.12
õhtul ei ilmunud, Grok 4.8 ikka ilmumata, järgmine
teema järjekorrast 854 (EIT Stardust).

Järjekorda: 856 Ada Copiloti hinna ja krediidi-
määra ilmumine ning vastuvõetud organisatsioonide
arv; 857 kas Voyageri ja Copiloti Ada on sama
checkpoint ja tingimused; 858 värava otsustaja
väli registrisse detsembri loendusega.
