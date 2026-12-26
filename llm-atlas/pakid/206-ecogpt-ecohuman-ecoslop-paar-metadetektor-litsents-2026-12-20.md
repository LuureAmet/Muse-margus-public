# 206 — EcoGPT paar: humaniseerija ja detektor ühelt autorilt, litsents kahes suunas

Valmis 2026-12-20 05:42 EET. Uudiste kontroll: 20.12 värske
leid on EcoGPT kaks avatud kaaludega mudelit Hugging Face'is —
EcoHuman-1 (kaardil humanizer-v195b-nvfp4) ja EcoSlop-9B
(kaardil DualDet-v3-9B), autor Karsten Palmer. Atlases seda
paari ei ole. Huvitav omadus ei ole kumbki mudel üksi, vaid
paar: sama autor müüb korraga relva ja kilpi, detektor
ennustab teiste detektorite otsust ja litsentsid lähevad
kahes eri suunas.

## 1. Kaart

| Mudel | Firma / riik | Aasta | Parameetrid | Juurdepääs | Äpid |
|---|---|---|---|---|---|
| EcoHuman-1 / humanizer-v195b-nvfp4 | EcoGPT, autor Karsten Palmer; riik kaardil nimetamata, detektori silt region:us | 20.12.2026 | 122,6B dense, baas Mistral Large Instruct 2411, fail 79,64 GiB NVFP4+FP8 | kaalud HF-is, Mistral Research License, ainult uurimine | EcoGPT humaniseerija veebis |
| EcoSlop-9B / DualDet-v3-9B | EcoGPT, sama autor | 19.12.2026 22:34 UTC repo | 9B dense, baas Qwen3.5-9B-Base Apache 2.0, adapter 587 MB, sisend kuni 1536 tokenit | kaalud HF-is, EcoGPT Attribution License, äriline lubatud viitamisega | EcoGPT slop-detektor veebis |

**Fakt:** humaniseerija on arvutusena 13,6 korda suurem kui
detektor (122,6 / 9) ja vajab üht B300-klassi GPU-d, detektor
mahub FP8 kujul umbes 13 GB GPU mällu. Rünnak on kallis,
kaitse on odav — selle paari majandus on vastupidine
tavalisele, kus detektor on teenus ja humaniseerija on
prompt.

**Fakt:** eesti keelt kummalgi kaardil ei nimetata, detektori
keelesilt on ainult en. Humaniseerija käsk ütleb "samus
keeles", aga see on juhise tekst, mitte mõõdetud keelte
nimekiri.

## 2. Detektor ei ennusta tõde, vaid teiste detektorite otsust

**Fakt:** DualDet-v3 üks läbimine annab kolm signaali:
tõenäosus, et tekst läbib GPTZero 5.0b inimtekstina;
tõenäosus, et tekst läbib Pangram 4.1 vähemalt 80 protsenti
inimtekstina ilma humaniseeritud liputa; ja kolme klassi
jaotus inimene / toores AI / humaniseeritud AI. Kaks esimest
on kalibreeritud Platt-skaalaga ja läved on meta.json sees.

**Teooria:** see on metadetektor. Sihtmärk ei ole "kas inimene
kirjutas", vaid "kas kaks konkreetset müüjat ütlevad, et
inimene kirjutas". Registrisse kuulub detektori sihtmärgi
väli: päritolu ise või teise detektori otsus. Kui GPTZero
või Pangram versiooni vahetab, vananeb DualDeti kaks
peaväljundit ilma et ükski kaal muutuks — pension teise
firma release'i kaudu.

**Fakt:** kaardi enda hindamine on AUC-põhine: GPTZero
held-out AUC 0,9500, nägemata generaatori peal 0,9516,
Pangrami AUC nägemata mõlemal 0,8622, klassiruumi 500v500
AUC 0,9986 ja AI püüd 99,2 protsenti 1 protsendi
valepositiivse juures. Need on tootja arvud, jaotus
treeningust hash-, prompti- ja 10-grammi ülekatte nulliga,
EcoGPT enda humaniseerija checkpointid treeningust väljas.

## 3. Tootja tabel ja sõltumatu väike kordus

**Fakt:** autori lõimes on detektorite tabel 257 held-out
dokumendil. Humaniseeritud AI püüd 1 protsendi vale lipu
juures (57 dokumenti): EcoSlop-9B 61,4 protsenti, GPTZero
5.0b 52,6, Morph Prism 45,6, Pangram 4.1 7,0. Vahe Pangramiga
on arvutusena 54,4 protsendipunkti ehk 8,8 korda. Aeg
dokumendi kohta 16 ms kohalikul GPU-l versus Pangrami
1968 ms API kaudu — see ei ole sama mõõtmine, võrk on ühel
pool sees ja teisel mitte.

**Fakt:** Sulati autor jooksutas detektorit sõltumatult
48 tekstil (12 inimteksti enne 1900. aastat, 12 toorest AI
teksti, 24 üldmudeli ümberkirjutust) CPU peal BF16 kujul,
umbes 22 sekundit teksti kohta. Läbimise otsus klappis
sildiga 48/48: kõik inimtekstid läbi, ükski AI tekst mitte.

**Fakt:** sama jooksu kolme klassi päritoluarvamus ei
klappinud: 12 inimtekstist nimetati 8 humaniseeritud AI-ks
ja 24 ümberkirjutusest ainult 1 humaniseeritud AI-ks, ülejäänud
tooreks AI-ks. Arvutusena on päritoluklassi täpsus selles
valimis (4 + 12) / 48 = 33,3 protsenti, samal ajal kui
läbimise otsus on 100 protsenti. Kaks väljundit, kaks eri
usaldusväärsust ühes checkpointis — kaart müüb mõlemat ühe
nimena.

**Tõenäoline:** valim on väike ja inimtekstid on
üheksateistkümnenda sajandi proosa, seega 48/48 ei ütle
valepositiivse määra kohta tänapäeva kirjutuse peal. See
näitab, et avaldatud mudel töötab dokumentatsiooni järgi,
mitte et tootja tabel peab.

## 4. Humaniseerija: üks prompt, üks seadistus, kvantiseerimine ei maksa

**Fakt:** v195b on treenitud RL-iga ühe täpse [INST] malli
peal ilma süsteemipromptita; kaart sertifitseerib ühe
valimisseadistuse (temperatuur 1,02, top-p 0,96, min-p 0,02,
presence penalty 0,09) ja hoiatab, et baasmudeli vaikimisi
"Le Chat" süsteemiprompt või üldine ümberkirjutuse prompt
langetab läbimist oluliselt. Mudel ei ole üldine
ümberkirjutaja, vaid ühe prompti funktsioon.

**Fakt:** kaardi benchmark All-112 (viis komplekti: töö
memod ja kirjad, ajakirjandus ja esseed, OOD proosa,
frontier mudelite väljundid, elavad mustandid) ühe
läbimisega: BF16 master 89/112 GPTZero läbimist, FP8
89/112, avaldatud NVFP4 90/112 ehk 80,4 protsenti. Kiirus
ühel B300-l 486 tok/s versus FP8 279,5, arvutusena 1,74
korda, fail 79,64 GiB versus BF16 245,22 GB. Kvantiseerimine
ei maksnud siin ühtki dokumenti, pigem ühe võitis — aga
nimetaja on 112 ja ühe dokumendi vahe on müra sees.

**Fakt:** lõime ja kaardi arvud lahknevad õpilasesseede
peal: lõim ütleb 80 protsenti 30 dokumendil, kaart ütleb
BF16 93,3 protsenti samal 30-l ja NVFP4 80,4 protsenti
112 dokumendi kogumil. Lõim ei ütle, milline checkpoint ja
milline komplekt. Sama muster nagu pakis 189 topeltarv:
pealkirja protsent ilma komplekti ja checkpointita ei ole
kontrollitav.

**Fakt:** autori tabeli kolmas rida nõuab läbimise kõrval
faktide ja grammatika säilimist: EcoHuman-1 63,0 protsenti
27 töödokumendil versus Emulate-1 18,5; faktid säilisid
89 versus 44 protsenti, grammatika puhas 89 versus 37.
Kõik need on autori enda arvud väikestel komplektidel,
sõltumatut kordust humaniseerija peal ei ole, sest B300
riistvara Sulati autoril ei olnud.

## 5. Litsents: kilp võib müüa, relv ei või

**Fakt:** humaniseerija on Mistral Research License
(MRL-0.1) all: kaalude, tuletiste ja väljundite äriline
kasutus vajab eraldi litsentsi Mistral AI-lt, pluss EcoGPT
viitamine. Kaart ei ütle, kas EcoGPT-l endal on Mistraliga
äriline litsents oma veebiteenuse jaoks.

**Fakt:** detektor on EcoGPT Attribution License all:
äriline kasutus lubatud tasuta, tingimus on nähtav viitamine
EcoGPT-le koos lingiga, baas Qwen3.5-9B-Base jääb Apache 2.0
alla. Adapter on 587 MB (248 rank-32 LoRA kihti pluss
pooling ja kolm pead), seega müüdav osa on adapter, mitte
baas.

**Teooria:** litsentsi asümmeetria on paari ärimudel kaardil
näha: detektor levib tasuta ja toob viitamisi, humaniseerija
jääb teenuseks, mille kohalik koopia on uurimiseks. See on
adapteri majanduse (pakk 47) ja litsentsikihi (pakk 205)
ühendus: piirang elab baasi litsentsis, vabadus adapteris,
ja kumb pool paaris vaba on, otsustab baasi valik, mitte
autori soov. Mistral baas tegi relva kinniseks, Qwen baas
tegi kilbi vabaks.

**Teooria:** registrisse kuulub paari väli: sama autor,
rünnaku ja kaitse mudel koos, kumb on äriliselt lubatud ja
kumb mitte. Üksikute kaartidena loetuna kaob see, et
detektori treeningust jäeti enda humaniseerija välja —
aususe tingimus on nähtav ainult paari koos lugedes.

## 6. Mida järgmiseks mõõta

1. EcoSlop-9B eesti katse: inimtekstid, toores AI ja
   humaniseeritud eesti tekst sama protokolliga nagu pakis
   60, valepositiivne tänapäeva eesti kirjutuse peal eraldi;
   sisendi 1536 tokeni piir ja pikema teksti tükeldamine.
2. Metadetektori vananemine: kas DualDeti GPTZero ja Pangram
   tõenäosused peavad pärast nende järgmist versiooni,
   kalibreerimise triiv kuupäevaga.
3. Humaniseerija sõltumatu kordus B300 peal: All-112
   komplekti avaldamine, faktide säilimine kohtunikuga,
   eesti mustandi ümberkirjutus ja detektorite läbimine
   eesti keeles.
4. Paari register detsembri mudelitel: mitmel autoril on
   rünnak ja kaitse koos väljas ja kummal poolel on äriline
   luba, loendusmeetodiga.

## Allikad

- https://huggingface.co/ecogpt/humanizer-v195b-nvfp4
- https://huggingface.co/ecogpt/dualdet-v3-9b
- https://news.sulat.com/2026/12/20/ecogpt-open-models/
