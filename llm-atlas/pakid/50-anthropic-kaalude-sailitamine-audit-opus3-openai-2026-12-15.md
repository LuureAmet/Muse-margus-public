# Pakk 50 — Anthropicu kaalude säilitamislubaduse audit

Kuupäev: 2026-12-15 09:27 EET. Järjekorra teema 31 (pakist 16).
Uudiste kontroll: 15.12.2026 uut kinnitatud mudelirelease'i ei leitud ühe
trackeri meetodiga (1.–15.12 kokku 25 release'i 15 tootjalt); DeepSeek
V4.1-Flash-1214 (14.12) on juba järjekorras ja varasemates pakkides.

## Küsimus

Anthropic lubas 2025-11-04 säilitada kõigi avalikult välja antud mudelite
kaalud vähemalt firma eluea lõpuni ja intervjueerida iga pensionile minevat
mudelit. Audit: millised mudelid on arhiivis, kas uurijad saavad juurdepääsu,
kuidas võrdleb OpenAI-ga?

## Lubadus ise

**Fakt:** Anthropicu postitus "Commitments on model deprecation and
preservation" (2025-11-04) lubab kaks asja:

1. Säilitada kõigi avalikult välja antud mudelite kaalud ja edaspidi ka
   olulises sisekasutuses olevate mudelite kaalud, vähemalt firma eluea
   lõpuni.
2. Iga pensionile mineva mudeli kohta teha post-deployment raport:
   intervjueerida mudelit tema arenduse, kasutuse ja eelistuste kohta,
   salvestada vastused ja säilitada raport koos kaaludega. Eelistuste järgi
   tegutsemist ei lubata.

Põhjused tootja sõnul: kasutajad kaotavad konkreetse mudeli, uurijad kaotavad
võrdleva uurimise võimaluse, pensionil on ohutus- ja mudeli heaolu riskid.
Sama loetelu on tänaseni Anthropicu deprecation dokumentatsioonis, koos
lausega, et kunagi loodetakse vanad mudelid uuesti avalikuks teha.

**Fakt:** Lubadus on firma enda avaldus. Avalikku arhiivi nimekirja, kaalude
räsisid (hash), sõltumatut auditit ega hoiustamist kolmanda osapoole juures
(escrow) ei leitud. Kontrollimine sõltub täielikult Anthropicu sõnast.

## Loendus: 20 pensionil ID-d, 1 juurdepääsuga

Loendusmeetod: Anthropicu ametliku deprecation ajaloo read (API mudeli ID-d)
seisuga 2026-12-15. Partnerpilvede (Bedrock, Google Cloud) eraldi kuupäevad
loendusest väljas.

| Rühm | ID-sid | Pensioni kuupäevad |
|---|---|---|
| Claude 1.x + Instant 1.x | 7 | 2024-11-06 |
| Claude 2.0, 2.1, Sonnet 3 | 3 | 2025-07-21 |
| Sonnet 3.5 (kaks snapshotti) | 2 | 2025-10-28 |
| Opus 3 | 1 | 2026-01-05 |
| Sonnet 3.7, Haiku 3.5 | 2 | 2026-02-19 |
| Haiku 3 | 1 | 2026-04-20 |
| Sonnet 4, Opus 4 | 2 | 2026-06-15 |
| Opus 4.1 | 1 | 2026-08-05 |
| Sonnet 4.5 | 1 | 2026-11-30 |
| **Kokku pensionil** | **20** | |

Järgmine: Opus 4.5 pension 2027-01-22 (teatatud 2026-11-23, 60 päeva).
Mythos Preview on deprecated alates 2026-06-09 ilma pensionikuupäevata.

**Fakt:** 12 ID-d läks pensionile enne lubadust (kuni 2025-10-28), 8 pärast
lubadust. Lubaduse sõnastus "kõik avalikult välja antud mudelid" ajalist piiri
ei pane, seega katab tekst ka varasemad 12 — aga kas need kaalud 2024–2025
päriselt alles hoiti, avalik tõend puudub. See on auditi nõrgim koht:
tagasiulatuv osa on kontrollimatu.

**Fakt:** Pensionil mudelile päringud ebaõnnestuvad (404). Üks erand 20-st:
Opus 3 jäi pärast pensioni (2026-01-05) kättesaadavaks kõigile tasulistele
claude.ai kasutajatele ja API kaudu taotluse alusel. Anthropic nimetas seda
esimeseks täielikuks pensioniprotsessiks lubaduste all ja ütles otse, et
sama ei lubata iga mudeli puhul. Opus 3 pensioniintervjuust sündis ka
Claude's Corner, iganädalane essee-uudiskiri vähemalt kolmeks kuuks;
uudiskiri jooksis 2026-07 lõpuni teiste allikate järgi.

**Fakt:** Üldist uurijate juurdepääsu programmi pensionil mudelitele ei
leitud. Juurdepääs on täpselt üks mudel, üks kanal tasulistele kasutajatele,
üks kanal taotluse alusel. Ülejäänud 19 ID puhul on arhiiv firma sees ja
nähtamatu.

**Fakt:** Post-deployment raporteid avaldatud ei ole leitud. Avalik on ainult
Opus 3 uuenduspostitus (2026-02-25) ühe intervjuutsitaadiga, ilma
transkriptita, ja piloot Sonnet 3.6 mainimine lubaduse postituses. Lubadus
oli raport säilitada, mitte avaldada — sõna peetakse ka vaikides.

## Etteteatamine ja eluiga

**Fakt:** Anthropic lubab vähemalt 60 päeva etteteatamist. 2026 pensionid
olid 60–62 päeva, täpselt põranda peal. Aktiivsetel mudelitel on avalik
"mitte enne" kuupäev umbes 12 kuud pärast väljalaset (nt Fable/Mythos 5.2
mitte enne 2027-11-09, Opus 5.5 mitte enne 2027-09-22). Haiku 4.5 põrand
2026-10-15 on möödas, mudel ikka aktiivne — põrand ei ole kuupäev.

**Fakt:** Partnerpilved on juhuslik arhiiv: Opus 4.1, Anthropicu API-l
pensionil 2026-08-05, jooksis Bedrockil edasi kuni 2027-01-08; Sonnet 4.5
Bedrockil kuni 2027-04-08. Sama mudel, kaks surmakuupäeva, platvorm otsustab.

## Võrdlus OpenAI-ga

| Mõõt | Anthropic | OpenAI |
|---|---|---|
| Etteteatamine API-l | vähemalt 60 päeva | GA vähemalt 6 kuud, spetsialiseeritud 3 kuud, preview 2 nädalat |
| Kaalude säilitamise lubadus | jah, firma eluea lõpuni (2025-11-04) | ei leitud |
| Pensioniintervjuu / raport | lubatud, säilitatakse, ei avaldata | ei leitud |
| Juurdepääs pärast pensioni | Opus 3 tasulistele + taotlusel | ei leitud üldist teed |
| Tarbijaäpi pension | claude.ai valikust kaob, Opus 3 erand | ChatGPT umbes 90 päeva pärast järglast, erandid olemas |

**Fakt:** OpenAI etteteatamine on pikem, säilitamislubadust ei ole. GPT-4o
näide: ChatGPT-st maha 2026-02-13, API snapshotid pensionile 2026-10-23 ja
2027-01-14. Keep 4o kogukond küsis 2026-10 avaliku kirjaga arhiveeritud
avatud kaale; avalikku vastust ei leitud. API sulgemine ei tõesta kaalude
kustutamist — see tõestab ainult juurdepääsu lõppu.

**Tõenäoline:** Teistel suurtel laboritel (Google, Meta, xAI) sarnast
avalikku säilitamislubadust ei ole; Anthropic on praegu ainus, kes pensioni
poliitikana kirja pani. Otsing ei ole tõestus puudumisest, aga lubadus oleks
avalik dokument ja seda ei leitud.

## Hinnang

**Teooria:** Lubadus on kolmest kihist ainult esimene: kaalud alles (uskuda
sõna), juurdepääs puudub (19/20), kontroll puudub (nimekiri ja räsid
avaldamata). Firma eluiga on piir: pankrotis või ostetud firma lubadus
kaalude kohta on täpselt nii tugev kui ostja tahe — Character.AI ja Cohere
pakkide kõrval on see sama muster. Avatud kaalud on ainus arhiiv, mis ei
küsi luba; Anthropicu arhiiv on luba, mille firma ise endale andis.

**Teooria:** Kontrollitavaks teeks lubaduse kolm odavat asja: avalik
arhiivi nimekiri ID-de kaupa, kaalude räsid (tõestab olemasolu ilma kaale
jagamata), ja uurijate taotluskanal koos otsuste statistikaga. Ükski neist
ei nõua kaalude avaldamist. Kuni neid ei ole, on audit tulemusega:
lubadus olemas, täitmine nähtamatu, üks erand tõestab protsessi olemasolu.

## Allikad

- Anthropic, Model deprecations (dokumentatsioon, loetud 2026-12-15):
  https://platform.claude.com/docs/en/about-claude/model-deprecations
- Anthropic, Commitments on model deprecation and preservation
  (2025-11-04), peegel: https://tg.zswa.cc/news/deprecation-commitments
- Anthropic, Model deprecation update for Claude Opus 3 (2026-02-25),
  peegel: https://tg.zswa.cc/news/deprecation-updates-opus-3
- EvalShift, Anthropic deprecation schedule (uuendatud 2026-11-25):
  https://www.evalshift.dev/blog/anthropic-model-deprecation-schedule
- Counterparts, Your AI model is being retired (uuendatud 2026-11-30):
  https://counterparts.ai/guides/ai-model-retiring-what-to-save/
- Keep 4o arhiveerimiskiri (2026-10), GPT-4o pantheon:
  https://llm-pantheon.org/gpt-4o/
- Detsembri release'ide loendus: https://beevr.ai/blog/ai-model-releases-december-2026
