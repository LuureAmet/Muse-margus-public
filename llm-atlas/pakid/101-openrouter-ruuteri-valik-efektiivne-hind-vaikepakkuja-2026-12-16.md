# Pakk 101 — Kataloogide ruuteri valik: OpenRouter

Kuupäev: 2026-12-16 23:42 EET. Teema 82 järjekorrast (pakist 28).
Küsimus: kuidas OpenRouter valib hosti hinna, kiiruse ja töökindluse
järgi, ja mida see teeb väikestele pakkujatele.

Lühivastus: valem vahetus 2026 sügisel. Vana valem jagas liikluse
peamiselt sisendhinna järgi. Uus valem arvutab iga hosti kohta
"hea vastuse hinna": tegelik hind pärast vahemälu, pluss ooteaeg,
pluss korduskatsete hind. Odav aga aeglane või vigane host ei võida
enam ainult hinnaga. Väike pakkuja saab liikluse ainult siis, kui ta
on konkurentsipiiri sees; piirist väljas jääb talle väike testiosa.

## 1. Kaks valemit, kaks kuupäeva

**Fakt:** Vana vaikimisi valik (dokumenteeritud veel 2026-06 blogis,
muudetud 2026-09-24): kõigepealt lükatakse kõrvale host, kellel oli
viimase 30 sekundi sees suur katkestus. Ülejäänute vahel jagatakse
liiklus hinna ruudu pöördväärtuse järgi. Näide: hostid hinnaga
1, 2 ja 3 USD miljoni tokeni kohta saavad kaalud 1, 0,25 ja 0,111.
Osakaalud arvutusena: 73,5%, 18,4% ja 8,2%. Kolm korda odavam host
saab üheksa korda rohkem liiklust kui kallis, aga mitte kogu.

**Fakt:** Uus valik kuulutati välja 2026-10-28 (OpenRouteri teade,
arhiveeritud koopia loetud 16.12). Umbes 77% päringutest läheb
mudelitele, mida hostib rohkem kui üks pakkuja — ruuteri valik on
seega enamuse, mitte erandi küsimus. Praegune dokumentatsioon
(liikluse suunamise leht, uuendatud 2026-12-16) kirjeldab uut
valemit, vana blogi kirjeldab vana. Mõlemad on OpenRouteri enda
lehed; kuupäev otsustab, kumb kehtib.

**Fakt:** Uue valemi kuus sisendit iga hosti kohta:

| Sisend | Mida mõõdab | Aken |
|---|---|---|
| Efektiivne hind | tegelikult võetud hind, vahemälu tabamus ja sisendi/väljundi segu sees | viimased 30 min |
| Kiirus | väljundtokenid sekundis, otsast otsani, esimese tokeni oote sees | viimased minutid, uuem kaalub rohkem |
| Esimese tokeni aeg (TTFT) | ooteaeg enne voo algust; loeb eraldi, kuigi on juba kiiruse sees | viimased minutid |
| Töökindlus | hosti enda vead: 5xx, timeout, katkenud ühendus, pooleli jäänud vastus | viimased minutid |
| 429 määr | kui tihti host keeldub mahu pärast; ooteaeg pluss karistus | viimased minutid |
| Kvaliteet | kas tööriistakutsed tulevad õige kujuga; benchmarki täpsuse lipp | jooksev |

**Fakt:** Efektiivne hind ei ole listihind. Näide dokumentatsioonist:
40k vahemäluta sisendtokenit hinnaga 2,00 USD/M, 60k vahemälust
0,50 USD/M ja umbes 4k väljundit 8,00 USD/M annavad ühe päringu
efektiivseks hinnaks 0,142 USD. Host, kes peidab kalli väljundi või
kalli vahemälu odava sisendhinna taha, ei võida enam: ruuter hindab
päringu iga hosti tegeliku seguga.

**Fakt:** Aeg teisendatakse rahaks. Kiirem host võib maksta rohkem
ja ikka võita, sest ooteaeg lisatakse hinnale mudelipõhise
teisenduskursiga. Kurssi ennast dokumentatsioon ei avalda — see on
valemi ainus avaldamata arv. Korduskatse hind on ootusväärtus: kui
üks viiest katsest kukub, maksab hea vastus 1,25 katset.

## 2. Kuidas liiklus jaguneb: piir, testiosa, pidur

**Fakt:** Iga host asetub "konkurentsipiiri" sisse või sellest välja.
Piiri sees jagatakse enamik liiklusest ja väike mahajäämus maksab
vähe. Piirist väljas kukub osakaal kiiresti, aga iga host saab ikka
väikese testiosa, et ruuter märkaks paranemist. Iga päring valitakse
juhuslikult osakaalude järgi; korduskatse valitakse samamoodi
ülejäänute seast.

**Fakt:** Kolm pidurit peal: (1) kui vea- või 429-määr on kaaslastest
palju hullem, pannakse hosti liiklus pausile kuni taastumiseni;
(2) 429 puhang või viivituse hüpe vähendab osakaalu ajutiselt;
(3) ruuter õpib, kui palju koormust host kannab enne 429 vastuseid,
ja suunab ülejäägi teistele — mahu lisamine tõstab piiri ise.
Uus host alustab mudeli tüüpiliste arvudega, ajalugu ei ole vaja.
Vestluse järgmised päringud jäävad sama hosti juurde, kuni
vahemälu on soe.

**Fakt:** Mõõdetud mõju (OpenRouteri enda katse, switchback meetod:
päev 3-tunnistes plokkides vaheldumisi vana ja uus valem, 1 tund
sisseelamist iga vahetuse järel, üks nädal, avatud mudelite valim,
üle 24 miljoni päringu ja 103 miljardi sisendtokeni):

| Mõõdik | Vana | Uus | Muutus |
|---|---|---|---|
| TTFT mediaan | 1007 ms | 837 ms | -16,9% |
| TTFT p95 | 4601 ms | 3733 ms | -18,9% |
| Kiirus mediaan | 62,4 tok/s | 72,6 tok/s | +16,3% |
| Hind 1000 päringu kohta | 1,25 USD | 1,32 USD | +6,0% |
| Hind miljoni tokeni kohta | 0,301 USD | 0,324 USD | +7,3% |
| Vähemalt üks 429 | 7,1% päringutest | 3,8% | -67% suhteliselt |
| Korduskatse vaja | 10,4% | 6,9% | -47% suhteliselt |
| Aeg kukkunud katsetes | 349 ms/päring | 242 ms/päring | -106 ms |

**Tõenäoline:** Katse on tootja enda ja valim on avatud mudelid;
suund (kiirem ja kindlam, umbes 6% kallim) on usutav, täpsed
protsendid kehtivad ainult selle valimi ja nädala kohta.

## 3. Sama mudel, mitu hinda: loendusmeetodiga

**Fakt:** Llama-3.3-70B-Instruct, 7 hosti, avalik endpointide API
lugemine 2026-12-02 (teisejärguline kokkuvõte algandmetest) ja
2026-12-11/12 snapshot:

| Host | Sisend USD/M | Väljund USD/M | Kvantiseerimine |
|---|---|---|---|
| DeepInfra (turbo) | 0,10 | 0,32 | fp8 |
| AkashML | 0,20 | 0,52 | fp8 |
| Parasail | 0,22 | 0,50 | fp8 |
| Cloudflare | 0,293 | 2,253 | fp8 |
| Groq | 0,59 | 0,79 | teadmata |
| CoreWeave | 0,71 | 0,71 | fp16 |
| Amazon Bedrock | 0,72 | 0,72 | teadmata |

Arvutus samade hindadega: 4000 sisendit + 1000 väljundit maksab
odavaimal 0,000720 USD ja kalleimal 0,003600 USD, vahe 5,00 korda.
1000 sisendit + 4000 väljundit: 0,001380 kuni 0,009305 USD, vahe
6,74 korda, ja kalleim host vahetub (Cloudflare väljundhinna
pärast). Üks host ei toeta structured outputi üldse (Bedrock selles
lugemises). Mudeli nimi üksi ei määra hinda, kiirust, täpsust ega
funktsioone — host määrab.

**Fakt:** DeepSeek V4.1 Flash 1017 versiooni hostis novembris 2026
50 pakkujat; odavaima ja kalleima efektiivne hind erines peaaegu
17 korda, tokenitega kaalutud keskmine 0,019 USD miljoni kohta
(OpenRouter State of AI 2026, dets 2025–nov 2026: 3,13 kvadriljonit
tokenit, 209 miljardit päringut; pakkujaid 78 pealt 131 peale,
liiklusega mudeleid 489 pealt 832 peale aasta võrdluses).

**Fakt:** Kasutaja saab valiku üle võtta `provider` väljaga (13
välja dokumentatsioonis): `order` (järjekord), `only`/`ignore`
(lubatud/keelatud), `allow_fallbacks`, `sort` (price/throughput/
latency — lülitab vaikimisi jagamise välja ja proovib järjest),
`max_price` (kõva lagi, päring ei jookse kui keegi ei mahu),
`preferred_min_throughput`/`preferred_max_latency` (pehme soov,
protsentiilid 5 minuti aknas), `quantizations`,
`require_parameters`, `data_collection`, `zdr`. Lühendid:
`:floor` = hinna järgi + flex-taseme hostid lubatud; `:nitro` =
kiiruse järgi + priority-taseme hostid lubatud. Mudelite vaheline
varu on eraldi: `models` nimekiri, arve selle mudeli järgi, kes
tegelikult vastas.

## 4. Mida see teeb väikestele pakkujatele

**Fakt:** Vana valem sundis ühte käiku: hinna langetamist.
OpenRouter ise nimetab tagajärjed: odav võitis ka siis, kui oli
halb; kiirus ei saanud tasu; marginaal kadus ja investeering
töökindlusse vähenes; hinnamängud (odav sisend, kallis vahemälu ja
väljund). Uus valem maksab nelja asja eest: tegelik hind, kiirus,
esimese tokeni aeg, veavaba vastus. Väike pakkuja saab nüüd võita
kiiruse või töökindlusega, mitte ainult hinnaga.

**Teooria:** Aga piir on järsk. Konkurentsipiiri sees on jagamine
lahke, piirist väljas jääb testiosa. Väikese hosti saatus on seega
lävi, mitte sujuv kõver: kas sa oled piiri sees iga minuti
mõõtmises või sa ei ela sellest liiklusest. Testiosa ja tüüpiliste
arvudega alustamine kaitsevad uustulnukat külmstarti eest; pidur ja
mahu õppimine kaitsevad teda ülekoormuse eest. Kaitse ei ole
sissetulek: testiosa suurus on avaldamata.

**Tõenäoline:** Sissepääs on kitsam kui valem. Teisejärguline
allikas (dets 2026) väidab üle 70 pakkuja taotluse nädalas ja
vähe heakskiite; pakkujaid on kataloogis 126–131 loendusmeetodist
sõltuvalt (pakk 28: 126 pakkujat 03.12 skriptiga; aastaaruanne:
131). Taotluste arvu algallikast ei kinnitatud. Pakkujad kogunevad
väheste populaarsete mudelite peale; pika saba uus mudel võib jääda
ilma hostita (aastaaruande kokkuvõte). Ruuter jagab liiklust
hostide vahel, aga ei loo hosti mudelile, kellel seda ei ole.

**Teooria:** Kvaliteedilipp on uus värav. Broken tool call või
benchmarki täpsus alla mudeli oodatava taseme jätab hostile ainult
testiosa. See tabab eelkõige agressiivset kvantiseerimist: fp4
host võib olla odavaim ja kiireim, aga kui täpsus kukub, võtab
ruuter liikluse ära ilma inimotsuseta. Kvantiseerimise hind
(pakk 43) muutub nii turu-, mitte ainult mõõtmisküsimuseks.

## 5. Eesti nurk ja registri väljad

**Fakt:** Pakist 28: OpenRouter EU lõpp-punktiga 90 kirjet
736 ID seast (03.12.2026 skriptiga). Regiooni, andmepoliitika ja
kvantiseerimise saab päringuga piirata (`only`, `zdr`,
`data_collection: deny`, `quantizations`), aga vaikimisi ei piira
miski: eesti tekst võib minna suvalise riigi hosti suvalise
kvantiseerimisega.

**Tõenäoline:** Eesti mõõtmise jaoks on ruuter mõõtmisviga, kui
hosti ei kinnitata. Sama mudeli ID, eri host, eri kvantiseerimine
ja eri vahemälu annavad eri skoori ja eri hinna (5–6,7 korda
ülal). EstLLM 8 testi jooks OpenRouteri kaudu peab logima iga
vastuse `provider` välja ja kasutama `order` + `allow_fallbacks:
false` või vähemalt `quantizations` piirangut, muidu mõõdab ta
ruuterit, mitte mudelit.

Registri väljad mudeli kaardile juurde: hosti slug koos variandi ja
regiooniga, kvantiseerimine, ruuteri režiim (vaikimisi/:floor/
:nitro/order), efektiivne hind ja selle 30 minuti aken, lugemise
kuupäev. Ilma hostita hind on sama vigane kui ilma kuupäevata hind
(pakk 100).

## 6. Uudiste kontroll 16.12 õhtu

**Fakt:** Uut lipulaeva ei ilmunud. 16.12 trackeris on üks nimi,
mida järjekorras veel ei olnud: Gemini Live 1 ja Gemini Live
Duplex 1 (Google, multimodaalne, API). Lisatud järjekorda teemana
342. Hydra 1 Flash, Gemini Titanium, Seedance 2.6, Seed 2.2 Turbo
on juba järjekorras (261, 279, 280, 334, 335).

## Allikad

- OpenRouter liikluse suunamine (uuendatud 2026-12-16): https://openrouter.ai/docs/guides/providers/traffic-routing
- OpenRouter Learn, ruuteri töö (uuendatud 2026-11-17): https://learn.openrouter.ai/courses/what-is-openrouter/how-routing-works
- OpenRouteri uue valemi teade 2026-10-28, arhiveeritud koopia: https://www.ailyre.com/source/evidence/?id=openrouter-provider-routing-rebuilt-2026-10-28&lang=en&ref=e70f19a7b672b28974915176
- OpenRouter DeepSeek leht (vana valem, juuli 2026): https://openrouter.ai/blog/insights/why-openrouter-for-deepseek/
- Provider väljad ja hinnad, algallikate snapshot 2026-12-11/12: https://www.su8.codes/blog/openrouter-model-routing
- Llama-3.3-70B endpointid, avalik API 2026-12-02: https://namju.kim/en/posts/openrouter-provider-routing-and-fallback-policies/
- State of AI 2026 kokkuvõte (3,13 kvadriljonit tokenit, 50 hosti, 17x): https://scuti.asia/openrouter-state-of-ai-2026-what-3-1-quadrillion-tokens-tell-a-small-software-team/
- Uudised: https://digestai.news/models ja https://spacesheep.dev/@osomishka/ai-model-releases-tracker

## Järjekorda lisatud

342. Gemini Live 1 ja Gemini Live Duplex 1 kaardid algallikast:
keeled eesti vastu, viivitus ja katkestus, hind minuti kohta,
võrdlus full-duplex pakiga 65 (16.12.2026 uudised, pakist 101).
343. Ruuteri osakaalu mõõtmine väljast: sama mudeli 200 päringut
vaikimisi režiimis, provider välja jaotus versus hind/kiirus
endpointide API-st, kas piir on nähtav (pakist 101).
344. Väikeste pakkujate ellujäämine pärast 28.10.2026 valemit:
pakkujaid 126–131 loendusmeetodiga, kes lahkus, kes lisandus,
testiosa suurus ja heakskiidu värav algallikast (pakist 101).
