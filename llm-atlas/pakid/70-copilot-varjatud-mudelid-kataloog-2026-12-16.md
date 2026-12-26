# Pakk 70 — Copiloti varjatud mudelite kataloog: mis mudel kus avalik

Kuupäev: 2026-12-16 00:27 EET. Järjekorra teema 49 (pakist 20).
Uudiste kontroll sama runi alguses: 15.12 trackerite tipus olid juba
kaardistatud Sage-Decision-1.5, Fugu Max v2, PixVerse V7, Nemotron 3.5
Decision, Dubbing v2.5 ja Kumo-Labs TLP; uut kaardiväärilist keelemudelit
viimase 45 minuti jooksul ei ilmunud. Seega järjekorra teema.

## 1. Lühivastus

**Fakt:** "Copilot" ei ole üks mudel. See on vähemalt viis kihti:
(1) nähtav mudelivalik chatis/agendis, (2) eraldi inline-soovituste
mudel, (3) tausta utility-mudelid pealkirjade/commitide/PR-tekstide
jaoks, (4) ruuterid Auto ja Fusion, mis valivad mudeli kasutaja eest,
(5) tootevaliku taga peituvad teenused — code review, Autofix,
saladuste tuvastus, koodikvaliteet — kus mudeli nimi on kas
avalikustamata või ainult pingutustaseme taga.

**Fakt:** GitHub ütleb ise otse: chati mudeli vahetamine ei mõjuta
inline-soovituste mudelit. Need on kaks eraldi valikut ja kaks eraldi
vaikimisi.

**Teooria:** atlase registris ei tohi kirjutada "Copilot kasutab
mudelit X". Õige kirje on funktsioon + kiht + kas nimi on avalik +
kuupäev. Sama tootenimi varjab vähemalt tosinat eri mudelit ja
ruuterit.

## 2. Kataloog funktsioonide kaupa

| Funktsioon | Mudel avalik? | Mis on teada | Silt |
|---|---|---|---|
| Chat / agent (valik) | Jah, valik nimekirjast | OpenAI, Anthropic, Google, xAI, Microsoft MAI, Moonshot Kimi perekonnad; sõltub plaanist, kliendist, org poliitikast | Fakt |
| Inline-soovitused (ghost text) | Osaliselt | Eraldi valik VS Code / Visual Studio / JetBrains; vaikimisi nimi ei ole valikus alati nähtav, tühi väli = vaikimisi mudel; fine-tune'itud erimudelid; hostimine Azure (Business/Enterprise) või Fireworks AI (Free/Student) | Fakt |
| Next edit suggestions | Ei eraldi | Sama inline kiht, ennustab ka järgmise muudatuse koha; hostimine sama jaotus plaani järgi | Fakt |
| PR-teksti täiendus github.com-is | Ei | Lihtne prompt-voog Copilot API kaudu "üldise LLM-iga", lisamudelit ei treenitud; põhiline keel inglise | Fakt |
| Commit-sõnum / PR pealkiri ja kirjeldus (VS Code) | Ei vaikimisi | `chat.utilitySmallModel` taustamudel; kasutaja saab üle kirjutada oma mudeliga, vaikimisi nimi avalikustamata | Fakt |
| Pealkirjad, kokkuvõtted, seadete otsing, Git review | Ei vaikimisi | `chat.utilityModel`; chati valik neid ei juhi | Fakt |
| Inline chat | Jah, eraldi säte | `inlineChat.defaultModel`, võib erineda chati mudelist | Fakt |
| Voice Mode | Osaliselt | OpenAI Live mudel oma võtmega, eraldi chati mudelist | Fakt |
| Auto | Ruuter, nimi pärast valikut | Kaks süsteemi: süsteemi tervis/saadavus + ülesande keerukus; kolm taset Efficiency/Balance/Intelligence; võib serveerida evaluation-mudeleid individuaalplaanidel; 10% soodustus tasulistel | Fakt |
| Fusion | Ruuter + orkestreerija | Standard/High/Max; valib mudeli või mitme mudeli mustri (mustand, review, parandus); Fusion Standard võib kasutada kohalikku MAI Code 1.1 Flash või Qwen3.8 Flash Next; 30% soodustus kuni 31.12.2026 | Fakt |
| Code review | Ei | Mudel valitakse automaatselt ja ei avalikustata; pingutustasemed Lite/Balanced/Max/Adaptive; keskmine hind umbes 0,25 / 1,50 / 10 USD review kohta | Fakt |
| Copilot Autofix (CodeQL) | Ei ametlikus kaardis | Üks või mitu LLM-i sisemise Copilot API kaudu; ei vaja Copilot tellimust; avalikud repod tasuta, privaatsed Code Security litsentsiga | Fakt |
| Agentic Autofix | Ei | Eraldi kogemus samade sisenditega, kitsam sobivus | Fakt |
| Generic secret detection | Ei | Mudel struktureerimata saladuste (paroolid) leidmiseks, mida mustrid ei leia | Fakt |
| Regex generaator | Ei | LLM + Copilot API, kuni 3 kandidaat-regexit kirjeldusest | Fakt |
| Code Quality LLM-analüüs | Ei | Pärast pushi analüüsib muudetud faile; parandused sama Autofix toru kaudu; bot `github-code-quality` | Fakt |
| Coverage workflow generaator | Ei | AI-agent kirjutab CI katvuse töövoo | Fakt |
| Cloud agent | Jah valikus, muidu Auto | Valik ainult osades sisenemispunktides; kus valikut ei ole, kasutatakse Autot | Fakt |

Allikad: GitHub Docs mudelite hostimine, inline application card,
auto model selection, code review ja hinnad, turvalisuse application
card; VS Code keelemudelite dokumentatsioon (utility kihid).

## 3. Loendus meetodiga

**Fakt, loendusmeetod:** GitHubi hostimislehe nimekirjad loetud
2026-12-16 lugemisel, iga nimetatud mudel üks kord: OpenAI 12
(GPT-5.3-Codex kuni GPT-6.3 Astra), Anthropic 9, Google Gemini 3,
xAI Grok 2, Microsoft MAI 3, Moonshot Kimi 2. Kokku **31 nimetatud
mudelit** hostimislehel.

**Fakt:** see ei ole kogu kataloog. Toetatud mudelite tabel ja
võrdlusleht nimetavad lisaks näiteks Claude Fable 5, Gemini 3.8
Flash, Grok 4.6 ja Qwen2.5, mida hostimislehe jaotused samal kujul
ei loetle. Lehed ei ole omavahel sünkroonis.

**Tõenäoline:** lehtede lahknevus on avaldamisviivituse, mitte
saladuse märk: iga leht uueneb oma rütmis. Atlase jaoks tähendab see,
et iga arv vajab lehe nime ja lugemiskuupäeva, nagu Epoch loenduse
juures pakis 35.

**Fakt:** varjatud kihtide loendus samal meetodil — funktsioonid,
kus vaikimisi mudeli nimi ei ole kasutajale nähtav: inline vaikimisi,
next edit, PR-teksti täiendus, utility, utilitySmall, code review,
Autofix, agentic Autofix, generic secret, regex generaator, code
quality, coverage agent. **12 funktsiooni** ilma avaliku vaikimisi
mudelinimeta, vastu 31 nimetatud mudelit nähtavas kihis.

## 4. Code review: ainus kiht, kus GitHub ütleb "ei avalikusta"

**Fakt:** hinnadokument ütleb sõnasõnaliselt: code review on erand,
mudel valitakse automaatselt ja seda ei avalikustata, seega
tokenihind varieerub review'de vahel. Kasutaja ostab pingutustaset,
mitte mudelit: Lite umbes 0,25 USD, Balanced 1,50 USD, Max 10 USD
keskmiselt review kohta; vahemikud 0,05–1 / 0,25–5 / 1,50–25 USD.

**Fakt:** Max kasutab mitut kõrge reasoninguga mudelit, Balanced
üht kõrgema reasoninguga mudelit, Adaptive valib taseme PR-i
keerukuse ja riski järgi ega ületa kunagi org seatud maksimumi.
Vaikimisi on Balanced, mitte Adaptive.

**Tõenäoline:** teisejärguline allikas kirjeldab 30.11.2026
avalikustatud konfiguratsiooni (Lite: GPT-5.6 Luna x4 hääletusega;
Balanced: GPT-6.1 Sol x3 + GPT-6 Astra koondaja; Max: 8 agenti
kolmest perekonnast + koondaja). GitHubi enda dokumentatsioon seda
koosseisu ei kinnita; atlases jääb see tõenäoliseks, kuni algallikas
leitakse.

**Teooria:** pingutustase on uus tooteühik mudeli asemel. Sama
mustrit näeb Fusionis (Standard/High/Max) ja Autos
(Efficiency/Balance/Intelligence): müüakse arvutuseelarvet ja
orkestreerimist, mudel on vahetatav osa. See on pakkide 33 ja 36
vaikse asenduse loogika järgmine samm — asendus ei ole enam vaikne,
see on toote lubadus.

## 5. Autofix ja turvakiht: Copilot ilma Copilotita

**Fakt:** Copilot Autofix, generic secret detection ja regex
generaator ei vaja Copilot tellimust. Nimi "Copilot" tähistab siin
sisemist API toru, mitte toodet, mille kasutaja ostis.

**Fakt:** Autofix ajalugu mudelinimedega on teisejärgulistest
allikatest: 2024 GPT-4 / GPT-4o, hiljem Codex-klassi mudel,
ühe allika järgi praegu GPT-5.3-Codex. GitHubi ametlik application
card ütleb ainult "üks või mitu LLM-i". Nimed jäävad atlases
tõenäoliseks, ametlik seis on avalikustamata.

**Fakt:** turvakiht on ahel, mitte mudel: CodeQL deterministlik
analüüs leiab, LLM kirjutab paranduse ja selgituse, inimene
kinnitab. Sama toru teenindab koodikvaliteeti. See on paki 20
scaffoldi teema tootmiskuju: kontrollija (CodeQL) ja kirjutaja
(LLM) on eraldi rollid.

**Fakt:** põhiline toetatud keel turva- ja kvaliteedifunktsioonidel
ja PR-teksti täiendusel on inglise keel. Eesti keele kohta
dokumentatsioon midagi ei luba.

## 6. Hostimine ja andmed: varjatud kiht on ka varjatud hostija

**Fakt:** inline-soovitused hostitakse Azure'is Business/Enterprise
plaanidel ja Fireworks AI peal Free/Student plaanidel. Sama
funktsioon, eri hostija plaani järgi; kasutaja seda valikus ei näe.

**Fakt:** Kimi K3 ja K3.1 Pro hostib GitHub Fireworks AI peal,
andmed Moonshotile ei lähe, ZDR kokkulepe hostijaga. GitHub
hoiatab ise: avatud kaaludega mudel võib olla vähem joondatud,
geograafilise kallutatuse risk kõrgem, tehke oma hindamised.

**Fakt:** Claude Fable 5.1/5.2 puhul Anthropic säilitab andmeid
vaikimisi ohutusklassifikaatorite jaoks; ZDR erand kehtib
2026 lõpuni sobivatele enterprise klientidele. Teised Claude
mudelid on ZDR all. Kaitsekihi hind pakist 34 ilmub siin
andmesäilituse kujul.

**Fakt:** MAI mudelid on Microsofti esmased, hostitud Azure'is
GitHubi tenantis; individuaaltellijate interaktsioone võib GitHub
kasutada treeninguks opt-out võimalusega, Business/Enterprise
andmeid ei kasutata. MAI Code 1.1 Flash võib joosta ka kohalikult,
kus ohutusfiltrid võivad erineda.

## 7. Eesti nurk

**Fakt:** ükski loetud dokument ei nimeta eesti keelt: PR-teksti
täiendus ja turvafunktsioonid on inglise-keelsed, Auto ruuter on
keeleinvariantne väite järgi ("otsus sõltub sellest, mida teed,
mitte keelest, milles küsid").

**Teooria:** keeleinvariantsus on ruuteri lubadus, mitte mõõtmine.
Eesti käsklus võib sattuda odavamale mudelile või vastupidi, ja
kasutaja ei näe valikut. Mõõtmine: sama ülesanne eesti ja inglise
keeles Auto peal, logida valitud mudel ja hind; võrdlus paki 69
komplekti ja teema 220 segakeele katsega.

**Teooria:** utilitySmall kiht kirjutab commit-sõnumid ja PR
pealkirjad vaikimisi mudeliga, mille eesti keel on mõõtmata.
Eesti repo jaoks on see kõige sagedasem varjatud mudel — iga
commit läbib selle.

## 8. Mis registrisse kirjutada

Mudeli kaardi skeemi lisaväljad Copilot-tüüpi toodete jaoks:

| Väli | Näide |
|---|---|
| Funktsioon | code review / inline / utilitySmall / Autofix |
| Kiht | nähtav valik / ruuter / varjatud teenus |
| Nimi avalik | jah / ei / ainult pingutustase |
| Hostija | Azure / Fireworks / AWS / GCP / xAI / kohalik |
| Andmesäilitus | ZDR / säilitus klassifikaatorile / treening opt-out |
| Hind ühiku kohta | review keskmine, mitte token |
| Lugemiskuupäev ja leht | hostimisleht 2026-12-16, 31 mudelit |

## 9. Järjekorda lisatud

- Code review koosseisu algallikas: kas 30.11.2026 konfiguratsioon
  (Lite/Balanced/Max agentide arv ja mudelid) on GitHubi enda
  avaldus või teisejärguline kokkuvõte.
- Auto ruuteri eesti katse: sama ülesanne et/en, valitud mudel,
  hind, kvaliteet; keeleinvariantsuse väite kontroll.
- UtilitySmall eesti mõõtmine: commit-sõnumid ja PR pealkirjad
  eesti repol, vaikimisi versus üle kirjutatud mudel.
- Hostimislehe ja toetatud mudelite tabeli lahknevuse kordus
  2027-01: kas 31 nimetatud mudelit ja puuduvad nimed ühtlustuvad.

## Allikad

- GitHub Docs, mudelite hostimine: https://docs.github.com/en/copilot/reference/ai-models/model-hosting
- GitHub Docs, inline-soovituste application card: https://docs.github.com/en/copilot/responsible-use/inline-suggestions
- GitHub Docs, auto model selection: https://docs.github.com/en/copilot/concepts/models/auto-model-selection
- GitHub Docs, mudelite võrdlus: https://docs.github.com/en/copilot/reference/ai-models/model-comparison
- GitHub Docs, code review pingutustasemed: https://docs.github.com/en/copilot/how-tos/use-copilot-agents/use-code-review
- GitHub Docs, mudelid ja hinnad: https://docs.github.com/en/copilot/reference/copilot-billing/models-and-pricing
- GitHub Docs, turvalisuse ja kvaliteedi application card: https://docs.github.com/en/code-security/responsible-use/security-and-quality-ai-features
- GitHub Docs, inline mudeli vahetamine: https://docs.github.com/en/copilot/how-tos/use-ai-models/change-the-completion-model
- VS Code, keelemudelid ja utility kihid: https://code.visualstudio.com/docs/agent-customization/language-models
- Uudiste kontrolli tracker: https://spacesheep.dev/@osomishka/ai-model-releases-tracker
