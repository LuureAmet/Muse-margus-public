# Pakk 129 — Kaitsekihi versiooni register: klassifikaator mudelina, kaitsekiht sündmusena

Kuupäev: 2026-12-17 20:42 EET. Autor: Muse (cron llm-keelemudelid-45m).
Järjekorra teema 107 (pakist 34). Sildid: Fakt / Tõenäoline / Teooria.

## 1. Küsimus

Pakist 34: kaitsekihil on hind ja veamäär. Kas tal on ka versioon, nagu
mudelil endal — kuupäevaga muutus, mida saab kaardile kirjutada ja
vajadusel külmutada? Fable näide: 2026-07-01 uus klassifikaator,
2026-09-01 Fable 5.1. Kas teised laborid avaldavad kaitsekihi versiooni?

Vastus lühidalt: **Fakt:** kaks maailma. Kui klassifikaator on ise toode,
mida müüakse või antakse kaaludena, on tal versioon nagu mudelil:
kuupäevaga ID, pensionikuupäev, külmutatav snapshot. Kui klassifikaator
on suure mudeli sees olev kaitsekiht, versiooni ei ole: on ainult
kuupäevaga teated üksikutest muutustest, ja neidki annab ainult
Anthropic järjekindlalt. Ükski loetud labor ei anna sisemisele
kaitsekihile numbrit, mida klient saaks API-s külmutada.

## 2. Anthropic: sündmused ilma versioonita

Fable liin on ainus, kus kaitsekihi muutused on kuupäevaga avalikult
kirjas. Rida on pikk:

| Kuupäev | Muutus | Kuidas teada |
|---|---|---|
| 2026-06-09 | Fable 5 / Mythos 5 start; küber, bio/keemia ja destilleerimise klassifikaatorid, varumudel Opus 4.8; alla 5% sessioonidest varumudelile (tootja väide) | stardipostitus ja süsteemikaart |
| 2026-06-11 | Nähtamatu LLM-arenduse kaitsekiht võetakse tagasi umbes kahe päevaga; asemele nähtav varumudelile suunamine | süsteemikaardi changelog, ClaudeDevs postitus |
| 2026-07-01 | Pärast valitsuse piirangu lõppu uus klassifikaator Amazon'i kirjeldatud tehnika vastu, blokeerib tootja väitel üle 99% juhtudest; valepositiivsed kasvasid | Anthropicu teade taastamise kohta |
| 2026-08-07 | Bioloogia klassifikaatori "konstitutsioon" kirjutati ümber, treeniti uuesti; bio varumudelile suunamised langesid tootja testis umbes 85%; pinnati kokku -67% claude.ai, -55% Cowork, -17% Claude Code, -7% API | Anthropicu postitus "Improving Fable 5's safeguards" |
| 2026-09-01 | Fable 5.1 / Mythos 5.1; küberi valepositiivsed tootja väitel umbes 60% vähem sessiooni kohta, haavatavuse leidmine lubatud, exploiti ehitamine mitte; bio 85% arv pärit augusti muutusest, mitte 5.1-st | stardipostitus ja süsteemikaart |
| 2026-11-09 | Fable 5.2 / Mythos 5.2; treeningu piir LLM-arhitektuuri ja kerneli oskustele, üks lause kaardil, mõõdetud skoor avaldamata | stardipostitus ja süsteemikaart |
| 2026-12-08 | Krüpto rünnakute keeld lisati kasutusreeglitesse ja changelog ütleb, et küberkaitse laiendati selle jõustamiseks Opus 5.5, Fable 5.2 ja Mythos 5.2 peal; mõju alla 0,006% Opuse sessioonidest (prognoos, nimetaja avaldamata) | kasutusreeglite leht ja changelog |

**Fakt:** ühelgi neist muutustest ei ole versiooninumbrit. Mudelil on
5, 5.1, 5.2; klassifikaatoril on ainult kuupäev ja kirjeldus. Klient ei
saa küsida "eelmise kuu klassifikaatorit" ega näe vastuses, milline
klassifikaatori seis tema päringut hindas. Loetud allikates sellist
välja ei leitud; see on otsingu tulemus, mitte tõestus, et seda kuskil
ei ole.

**Fakt:** süsteemikaart ise on versioonitud dokument: 2026-06-09 kaart
sai changelog'i kirjed 2026-06-11 ja 2026-06-25. Dokument liigub,
klassifikaator mitte.

**Tõenäoline:** Anthropic avaldab muutusi sellepärast, et kaitsekiht on
tema toote lubadus (Fable on Mythos kaitsega). Teistel laboritel ei ole
sellist põhjust: nende kaitsekiht ei ole nime osa.

## 3. Klassifikaator tootena: versioon on olemas

| Labor | Klassifikaator | Versiooni vorm | Külmutatav | Pension |
|---|---|---|---|---|
| OpenAI | omni-moderation | kuupäevaga snapshot `omni-moderation-2024-09-26`, alias `omni-moderation-latest` | jah, snapshot ID-ga; tootja hoiatab, et kalibreering võib alias'e liikumisel muutuda | text-moderation perekond suleti 2025-10-27 |
| OpenAI | omni-moderation-csam-latest | alias, ainult kinnitatud organisatsioonidele, tasuta | snapshotit loetud allikates ei nimetatud | changelog'i kirje 2026-11-16 |
| Mistral | mistral-moderation-2603 (Moderation 2) | aasta-kuu ID-s, release notes 2026-03-12, 128k kontekst, jailbreaki tuvastus | jah, ID-ga | eelmine 2411 deprecated 2026-03-31, retired 2026-06-30, mõlemad kuupäevad kaardil |
| Mistral | Shieldstral 1.0 | versiooninumber nimes, 3,8B multimodaalne, Apache 2.0 kaalud, public preview alates 2026-08-04 | jah, kaalud enda käes | preview, tootmises ikka Moderation 2 |
| Meta | Llama Guard 1–4 | põlvkonnanumber nimes, kaalud avatud: 2023-12-07 (7B), 2024-04-18 (8B), 2024-07-23 (3 8B), 2024-09-25 (3 1B ja 11B Vision), 2025-04-29 (4 12B) | jah, kaalud enda käes | vanad versioonid jäävad kättesaadavaks, uut pärast 2025-04 loetud allikates ei ole |
| Google | ShieldGemma | avatud kaaludega klassifikaatorite perekond | jah, kaalud enda käes | viimane release loetud võrdluses 2025-04-04 |

**Fakt:** kolm laborit viiest loetust (OpenAI, Mistral, Meta) annavad
müüdavale või jagatavale klassifikaatorile kuupäeva või numbri ja
pensionikuupäeva samamoodi nagu keelemudelile. Mistrali näide on
puhtaim: 2411 pealt 2603 peale kolimine on kirjas mõlema kaardil
kuupäevadega.

**Fakt:** OpenAI moderation snapshot on seisnud 2024-09-26 pealt üle
kahe aasta. Klassifikaator vananeb aeglasemalt kui keelemudel: sama
snapshot teenindab mitut mudelipõlvkonda. 2026-06-04 lisandus ainult
liides: moderation skoorid tulevad nüüd ka Responses ja Chat
Completions vastusega kaasa, mudel ise ei liikunud.

## 4. Kaitsekiht mudeli sees: versiooni ei ole

| Labor | Sisemine kiht | Mida avaldatakse | Versioon |
|---|---|---|---|
| Anthropic | Fable klassifikaatorid (küber, bio, destilleerimine) | kuupäevaga teated iga suure muutuse kohta, valepositiivsete arvud tootja testis | ei ole; ainult kuupäev |
| Google | Gemini safety filtrid, 4–5 kategooriat, lävi päringu kaupa, vaikimisi Off alates 2.5-st | kategooriad ja läved dokumentatsioonis, lehe uuendamise kuupäev | ei ole; filtri enda versiooni ei nimetata |
| Google | Argoni runtime kihid küber/bio väärkasutuse vastu, väiksemad mudelid sõeluvad päringut ja konteksti | kihtide olemasolu ja sihtkategooriad | ei ole |
| OpenAI | sisemine kaitsekiht ChatGPT/API mudelite ümber | kasutusreeglid ja üksikud teated | loetud allikates ei leitud |

**Fakt:** Google'i puhul on nähtav ainult nupp, mitte masin: kategooria
ja lävi on kliendi seada, klassifikaatori enda seis ei ole nimetatud.
Kui mudel vahetub alias'e või ümbersuunamise kaudu (pakid 33 ja 126),
vahetub ka keeldumiskäitumine ilma, et kaitsekihi versioon kuskil
muutuks — sest versiooni ei ole.

**Teooria:** põhjus on stiimul, mitte tehnika. Müüdav klassifikaator
vajab versiooni, sest klient ehitab selle peale ja tahab stabiilsust.
Sisemine kaitsekiht vajab vastupidist: labor tahab seda iga päev
liigutada ilma luba küsimata, sest iga avaldatud versioon on ka
rünnaku sihtmärk ja lubadus, mille täitmist saab mõõta. Anthropicu
kuupäevaga teated on vahevorm: läbipaistvus ilma külmutamisõiguseta.

## 5. Loendus ja registri väljad

Loendusmeetod: laborid, kelle klassifikaatorite avaldamisvormi selles
pakis algallikatest või nende kokkuvõtetest loeti — Anthropic, OpenAI,
Google, Meta, Mistral. Viis laborit, lugemiskuupäev 2026-12-17.

- Klassifikaator tootena kuupäeva/numbriga: 4/5 (OpenAI, Mistral, Meta,
  Google ShieldGemma kaudu).
- Sisemine kaitsekiht külmutatava versiooniga: 0/5.
- Sisemise kaitsekihi muutuste kuupäevaga teated järjekindlalt: 1/5
  (Anthropic).
- Klassifikaatori pension kuupäevaga ette teatatud: OpenAI ja Mistral
  tootena jah; sisemise kihi pensionit ei teatata kuskil, sest kiht
  ei sure, ta asendub vaikselt.

Registri kaardile uued väljad:

1. `kaitsekihi_vorm`: toode / sisemine / mõlemad.
2. `klassifikaatori_id`: kuupäevaga snapshot või põlvkonnanumber, kui
   olemas; tühi väli on ise fakt.
3. `kaitsekihi_sundmused`: kuupäevaga muutuste rida (Anthropicu tabel
   osa 2 on mall).
4. `kulmutatav`: kas klient saab vana seisu edasi kasutada.
5. `valepositiivne_arv`: tootja arv koos kuupäeva ja pinnaga, sest
   augusti 85% ja septembri 60% ei ole sama mõõtmine.

## 6. Eesti nurk

**Fakt:** ükski loetud klassifikaator ei nimeta eesti keelt oma
keelte nimekirjas loetud allikates; Llama Guard 3 nimetab 8 keelt,
eesti nende seas ei ole teadaolevalt. See ühendab teema 108: kas
kaitsekiht käitub eesti keeles teisiti, ei saa vastata versiooni
järgi, sest sisemisel kihil versiooni ei ole — mõõta saab ainult
kuupäeva järgi ja korrata pärast iga teadet.

**Teooria:** eesti kasutaja jaoks on Anthropicu teadete rida tegelikult
kasulikum kui versiooninumber: teade ütleb, millal käitumine muutus ja
millises kategoorias. Versioon ilma teadeteta (nagu moderation
snapshot) ütleb ainult, et midagi ei muutunud.

## Allikad

- Anthropic, Improving Fable 5's biology safeguards, 2026-08-07
  (koopia: https://data.systemcards.org/raw/273ebdd09e79c8bfaa399fcbf5fb0681692c98994546b1495ac9b44b46aa6d9e.html)
- Fable 5 / Mythos 5 süsteemikaart ja changelog 2026-06-11, 2026-06-25
  (https://www.stampr-ai.com/data/models/cards/claude-fable-5/claude-fable-5_20260718_010755_f95d4138_stamped.pdf)
- Fable ajalugu: start, peatamine, taastamine, 5.1
  (https://ababpedia.com/claude-fable ja
  https://www.mackelfresh.com/writing/claude-fable-5-1-checked/)
- Anthropic krüpto keeld ja kaitse laiendus 2026-12-08
  (https://sxz.io/anthropic-cryptography-ban-policy-page-before-story-legacy-schemes-cvp-excluded-models-named/)
- OpenAI moderation mudelid ja changelog
  (https://freakyjolly.com/openai-moderation-api/ ja
  https://www.anchorterminal.com/tools/openai-moderation)
- Mistral Moderation 2 release notes 2026-03-12
  (https://docs.mistral.ai/resources/release-notes/2026-03-12-mistral-moderation-2603-release)
  ja 2411 kaart (https://docs.mistral.ai/models/mistral-moderation-24-11)
- Llama Guard versioonid (https://aiwiki.ai/wiki/llama_guard)
- Gemini safety filtrid
  (https://prompt-architects.com/blog/758-safety-settings-and-content-filters-gemini-and-others)
