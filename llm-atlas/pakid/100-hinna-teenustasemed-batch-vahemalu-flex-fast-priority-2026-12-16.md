# Pakk 100 — Hinna teenustasemed registris: batch, vahemälu, flex, fast/priority

Kuupäev: 2026-12-16 22:57 EET. Teema 81 järjekorrast (pakist 28).
Meetod: kuus tootjat (OpenAI, Anthropic, Google, xAI, DeepSeek, Mistral),
igaühe lipulaev või keskne mudel, hinnad USD 1M tokeni kohta, loetud
2026-12-01 kuni 2026-12-15 seisuga tootjate hinnakirju vahendavatest
allikatest (URL-id all). Loendus: 6 tootjat, 5 taseme liiki (batch,
flex/background, standard, fast/priority, vahemälu eraldi teljena),
pluss 2 lisatelge (regioon, pikk kontekst). Üks arv "mudeli hind" ei
ole enam olemas: sama mudeli väljundtokeni hind kõigub tootja sees
3,5–12 korda ainult taseme valikuga.

## 1. Tabel: tase tootjati (kordaja standardhinna suhtes)

| Tootja (riik) | Batch | Flex / background | Standard | Fast / Priority | Vahemälu lugemine | Vahemälu kirjutamine | Regioon |
|---|---|---|---|---|---|---|---|
| OpenAI (USA) | 0,5x, 24 h | Flex 0,5x sureb; Background 2 h 0,7x, 8 h 0,6x (beeta 17.11.2026) | 1x | Fast 2x (endine Priority, ümber nimetatud 30.07.2026); Ultrafast 3x kuni 28.02.2027, siis 6x | 0,05x uutel (GPT-6.2 Sol 0,10/2), vanematel 0,1x | 30 min 1,25x, 12 h 2,5x | +10% |
| Anthropic (USA) | 0,5x, enamik <1 h, piir 24 h | Flexi ei ole | 1x | Fast 2x; Priority ainult vana mahukohustus, uut ei müüda, hinnakirjas ei ole | 0,025x Fable/Mythos 5.2, 0,05x Opus/Sonnet 5.5, 0,1x ülejäänud | 5 min 1,25x, 1 h 2x | USA-only +10% |
| Google (USA) | 0,5x, 24 h | Flex 0,5x, siht 1–15 min, võib katkestada | 1x | Priority 1,8x (vahemik 1,75–2x) | 0,05x (Carbon 0,20/4), kaudne, alates 4096 tokenist | praegu 0; alates 12.01.2027 1,25x Gemini 4 peal | — |
| xAI (USA) | 0,8x (ainult -20%) | ei ole | 1x | Priority 2x, arvel ainult kui vastus kinnitab taseme | 0,25x Grok 4.7 (0,50/2), 0,16x Grok 4.3 | kirjutustasu hinnakirjas ei ole | USA endpoint 1,1x |
| DeepSeek (Hiina) | batchi ei ole | tipuväline aeg 0,5x (kell, mitte järjekord) | tipuaeg 1x | ei ole | 0,02x Flash (0,006/0,30), 0,033x Pro | 0, automaatne | — |
| Mistral (Prantsusmaa) | 0,5x, kuni 1M päringut, 24 h | ei ole | 1x | Priority 1,75x, müügi kaudu seadistatav | 0,1x, plokk 64 tokenit | eraldi tasu ei nimetata | EU/US 1,1x |

**Fakt:** Batch -50% on neljal kuuest (OpenAI, Anthropic, Google,
Mistral). Erandid on mõlemad suunad: xAI annab batchis ainult -20%,
DeepSeekil batchi ei ole ja selle asemel on kell: tipuaeg E–R
01:00–04:00 ja 06:00–10:00 UTC (Pekingi tööaeg), muu aeg pool hind,
nädalavahetus ja Hiina pühad täielikult pool hind. Tipuväline osa on
umbes 80% nädalatundidest (35 tiputundi 168-st), nii et ühtlaselt
jaotatud töö keskmine hind on umbes 60% tipu hinnakirjast.

**Fakt:** Flex sureb OpenAI juures ja elab Google juures. OpenAI Flex
(sünkroonne, batchi hind, võib anda 429) ei ole GPT-6.2/6.3 peal, uutele
mudelitele ei tule, pensionikuupäeva veel ei ole; asemele tuli
17.11.2026 Background aken: 2 h siht -30%, 8 h siht -40%, ainult neli
mudelit beetas. Google Flex on sama nime all elus: -50%, 1–15 min siht,
katkestatav. Sama sõna, kaks saatust — registris peab taseme juures
olema tootja ja kuupäev, mitte ainult nimi.

## 2. Sama mudel, mitu hinda (väljund USD/1M, arvutus hinnakirjast)

| Mudel | Odavaim tase | Standard | Kalleim tase | Vahe |
|---|---|---|---|---|
| GPT-6.2 Sol | Batch 5 | 10 | Ultrafast 30 (60 alates 01.03.2027) | 6x (12x) |
| GPT-6.2 Astra | Batch 20 | 40 | Ultrafast 120 (240) | 6x (12x) |
| Claude Opus 5.5 | Batch 10 | 20 | Fast 40 | 4x |
| Gemini 4 Carbon | Batch/Flex 10 | 20 | Priority 36 | 3,6x |
| Grok 4.7 | Batch 4,80 | 6 | Priority pikk kontekst 24 | 5x |
| Mistral Large 4 | Batch 1,05 | 2,10 | Priority 3,675 | 3,5x |
| DeepSeek V4.1 Flash | tipuväline 0,60 | tipp 1,20 | tipp 1,20 | 2x väljundis, aga sisend vahemäluga 0,003 vs 0,30 = 100x |

**Fakt:** Sisendi vahe on suurem kui väljundi oma, sest vahemälu
lugemine on oma telg: DeepSeek 0,02x, Anthropic Fable 0,025x,
Google ja uued OpenAI 0,05x, Mistral 0,1x, xAI 0,25x. xAI vahemälu
on kõige kallim ja batch kõige nõrgem: Grok 4.7 agentülesanne
80% vahemäluga maksab allika arvutusel 0,66 USD standardis ja
0,53 batchis, samas kui DeepSeeki sama kuju läheb peaaegu ainult
väljundi hinnaks.

**Fakt:** Vahemälu kirjutamine muutus tasuliseks kolmel: Anthropic
1,25x/2x (5 min/1 h), OpenAI 1,25x/2,5x (30 min/12 h), Google
alates 12.01.2027 1,25x (teade 11.12.2026, batchi ei puuduta).
DeepSeek, xAI ja Mistral kirjutustasu ei nimeta. Tasuvuspiir:
Anthropicu 5 min kirjutamine tasub ühe lugemisega, 1 h kahega.
Pakist 28 hoiatus kehtib edasi: batch + halb vahemälutabamus võib
olla kallim kui standard hea tabamusega.

**Fakt:** Tasemed korrutuvad teiste telgedega. Pikk kontekst:
OpenAI üle 272K sisendi 2x sisend/vahemälu ja 1,5x väljund;
xAI alates 200K kõik 2x kogu päringule; Anthropic Haiku 5.5 üle
100K kogu päring 5x. Regioon +10% OpenAI, Anthropic, xAI, Mistral.
Nii on Grok 4.3 väljund 2 USD batchis ja 10 USD priority + pikk
kontekst. Registri hind ilma taseme, konteksti pikkuse ja regioonita
on vale arv.

## 3. Eesti nurk

**Fakt (arvutus):** DeepSeeki tipuaeg UTC 01–04 ja 06–10 on EET
03–06 ja 08–12. Eesti tööpäeva pärastlõuna ja õhtu on tipuväline:
eesti kasutaja maksab vaikimisi pool hinda, kui töö ei ole hommikune.
See on ainus tase kuue tootja peal, kus Eesti ajavöönd ise on
soodustus.

**Fakt:** EU regiooni +10% on Mistralil ainus Euroopa-sisene valik
kuue seast (api.eu.mistral.ai, EU/EFTA andmekeskused), aga EU
endpointil ei ole Batch, Agents ega Files API-t: odavaim tase ja
regioonitase välistavad teineteist. OpenAI ja Anthropicu +10% on
andmete asukoha tasu, mitte EU töötluse lubadus samas tähenduses —
registris eraldi väljad: töötluse regioon, andmete asukoht, tasu.

**Tõenäoline:** Eesti väikese mahu juures on suurim võit vahemälu,
mitte batch: eesti süsteemiprompt ja sõnastik korduvad igas päringus,
batch nõuab 24 h ootamist. Mõõtmata: vahemälutabamus eesti tekstil
versus inglise, sest prefiksi sobitus on baitide, mitte tähenduse
järgi — käändevormi muutus prefiksi alguses lõhub tabamuse.

## 4. Registri väljad (ettepanek mudeli kaardile)

Hind ei ole üks arv, vaid rida: tootja, mudel, kuupäev, tase
(batch/flex/background/standard/fast/priority/tipuväline),
sisend, vahemälu lugemine, vahemälu kirjutamine + kestus, väljund,
konteksti lävi ja kordaja, regiooni tasu, ooteaja siht ja garantii
(siht ei ole garantii: batch 24 h piir, flex katkestatav, xAI
priority arvel ainult kinnituse korral), kas tase on müügis või
ainult vanadele klientidele (Anthropic Priority, OpenAI Flex).
Ilma kuupäevata hind on aegunud: Ultrafast 3x muutub 6x 01.03.2027,
Google vahemälu kirjutamine algab 12.01.2027, Gemini 3.8 Flash
kahekordistub 01.01.2027.

**Teooria:** Tase on uus mudeliversioon ilma uue nimeta: sama kaalud,
teine järjekord, teine hind, teine viivitus. Atlas loendas mudeleid
nime järgi (pakk 11); teenustasemed tähendab, et üks nimi on
3–6 toodet. Loenduses tuleb eristada mudel, toode (mudel + tase)
ja hind (toode + kontekst + regioon + kuupäev).

## 5. Uudiste kontroll 16.12 õhtu

**Fakt:** Uut lipulaeva ei ilmunud. 16.12 release'id (Perplexity
Hydra 1 Flash, Gemini Titanium, Seedance 2.6, Seed 2.2 Turbo,
Seed-World 1.0, Loyal 6GB, Ora 9B) on juba järjekorras teemadena
261, 279, 280, 287–289, 334, 335. Uut teemat ei lisa, kordust ei tee.

## Allikad

- OpenAI tasemed: https://leanopstech.com/blog/openai-service-tiers/
- OpenAI hinnad: https://bearly.ai/guides/openai-api-pricing
- Anthropic: https://www.developersdigest.tech/models/cost-levers/anthropic
- Anthropic hinnad: https://agentsfordevs.com/guides/claude-api-pricing
- Google: https://aiengineeringreview.com/articles/gemini-api-pricing
- Google hinnad: https://bearly.ai/guides/gemini-api-pricing
- xAI: https://leanopstech.com/blog/grok-api-pricing/
- xAI hinnad: https://aihub.group/blog/grok-api-pricing/
- DeepSeek: https://aicost.tools/llm-cost/deepseek/
- DeepSeek hinnad: https://baudwell.com/blog/deepseek-api-pricing
- Mistral: https://aihub.group/blog/mistral-api-pricing/
- Mistral tasemed: https://appstackinsider.com/insights/mistral-api-pricing-explained/
- Uudised: https://spacesheep.dev/@osomishka/ai-model-releases-tracker

## Järjekorda lisatud

339. Vahemälutabamus eesti tekstil: sama süsteemiprompt käändevormi
muutusega prefiksi alguses/keskel, tabamus ja hind versus inglise
keel, DeepSeek/Anthropic/Google (pakist 100).
340. Background akna tegelik viivitus: kas 2 h/8 h siht peab, jaotus
ja 429 osakaal versus Flexi pension; Google Flex katkestuste arv
(pakist 100).
341. Tasemete loendus registris: mudel vs toode (mudel + tase) vs
hind (kontekst + regioon + kuupäev), kuue tootja toodete arv ühe
nime all (pakist 100).
