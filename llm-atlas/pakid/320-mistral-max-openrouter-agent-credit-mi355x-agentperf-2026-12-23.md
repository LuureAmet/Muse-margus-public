# Pakk 320 — Mistral Max tellimus, OpenRouteri agent ostab ise krediiti ja MI355X läbilase megavati kohta

Kuupäev: 2026-12-23 19:12 EET run. Järjekorra ülemine teema 13 (uued
huvitava omadusega mudelid ja kasutused uudistest). Uudiste kontroll:
Kimi K3.2 Flash, GLM-5.4 kaalud, Claude 5.6 ja Grok 3,6T on pakkides
271, 317 ja 319 juba sees, neid siin ei korrata. Kolm katmata rida on
kõik mudeli kasutamise majanduse kohta: tellimuse lagi, agendi oma
rahakott ja energia nimetaja läbilaske arvu kõrval.

## 1. Mistral Max: viis korda hind, viis korda kasutus, lagi avaldamata

**Fakt:** Mistral lisas Vibe tellimustele Max astme: 74,99 USD kuus
(71,99 EUR, mõlemad ilma maksuta) Pro 14,99 USD vastu. Max annab
viis korda Pro kasutuse nii Vibe'is (CLI, IDE, veeb) kui ka API
kvoodis, kiiremad vastused ja prioriteedi tipptunnil. Mudelid on
samad mis Prol: Mistral 5 Flash ja Nano, mõlemad ka tasuta astmel
nimetatud. Kuupäev lahkneb kajastustes: hinnalehel märgati Max
22.12, X-i teadet dateeritakse nii 22.12 kui ka 23.12 varahommikule
USA idaranniku aja järgi; register peab kandma mõlemat kuupäeva
eraldi, mitte ühte release kuupäeva.

| Väli | Pro | Max |
|---|---|---|
| Hind kuus ilma maksuta | 14,99 USD | 74,99 USD / 71,99 EUR |
| Vibe kasutus | 1x | 5x |
| API kvoot | 1x | 5x |
| Mudelid | Mistral 5 Flash ja Nano | samad |
| Sõnumid / veebiotsingud tasuta vastu | 6x / 5x | samad 6x / 5x |
| Projektikaustad / üleslaadimised | 100 / 15 GB | samad 100 / 15 GB |
| Nädala lagi kuu kvoodi sees | on, arv avaldamata | on, arv avaldamata |
| Tipptunni prioriteet | ei | jah |

**Fakt:** Mistrali tootejuht ütles X-is, et Max sisaldab praegu umbes
1500 USD API-ekvivalendis Vibe kasutust pluss 75 USD kuus eraldi API
krediiti. 1500 ei ole lepinguline kvoot ega krediidijääk, vaid firma
hinnang tänase helduse kohta; 75 USD krediiti hinnalehel ei näidatud.
Pro hind ja piirid jäid muutmata, aastamaksu soodustust 22.12 seisuga
ei olnud.

**Arvutus:** hinna suhe 74,99 / 14,99 = 5,00x ja kasutuse suhe 5x,
seega ühiku hind ei lange üldse: Max ostab lae ja prioriteedi, mitte
soodustust. 1500 / 74,99 = 20,0x kuutasu API-ekvivalendis. Mida see
tokenites tähendab, sõltub segust täielikult: Mistral 5 Flash API
hindadel (sisend 0,21, väljund 0,60, vahemälu sisend 0,025 USD 1M
kohta, kontekst 1M) on 1500 USD väljundina 2,5 mld tokenit,
sisendina 7,14 mld ja vahemälu sisendina 60 mld tokenit. Üks
ekvivalentarv ilma segu nimetajata katab seega 24x vahemiku.
Eraldi 75 USD API krediit on peaaegu täpselt kuutasu ise (74,99):
kes krediidi ära kasutab, saab Vibe osa nimeliselt tasuta, kes ei
kasuta, maksab kogu summa lae eest.

**Teooria:** tellimus on siin mudeli juurdepääsu vorm, kus tegelik
piir (nädala lagi, tokenite või tundide arv) on avaldamata ja
ekvivalentarv on turunduse ühik. Register vajab tellimusmudeli
kõrvale väljad: kvoodi ühik ja arv või avaldamata märge, nädala
lagi olemasolu, ekvivalendi segu ja krediidi kasutamata jätmise
hind. Eesti keel: Mistral 5 Flash ja Nano eesti number on pakis 139
ikka lahtine, Max seda ei muuda.

## 2. OpenRouter Agent Credit Purchases: agent maksab oma järgmise jooksu eest

**Fakt:** OpenRouter avas 22.12 agendi krediidiostu: agent, kellel on
konto omaniku antud haldusvõti billing:write õigusega ja rahastatud
Tempo rahakott, ostab ise inference krediiti keset ülesannet, ilma
et inimene arvelduslehe avaks. Protokoll on Machine Payments
Protocol (MPP), Stripe'i ja Tempo avatud HTTP makse standard, ehitatud
HTTP 402 Payment Required vastuse peale. Tööruumi võti osta ei saa,
tavaline API võti ka mitte; isiku- ja organisatsioonikontod saavad
funktsiooni sisse lülitada.

| Samm | Mis toimub | Piir |
|---|---|---|
| 1. Päring | agent saadab summa ja idempotentsusvõtme | miinimum 5 USD krediiti |
| 2. 402 vastus | OpenRouter annab maksevalikud ja kogusumma koos tasuga | pakkumine kehtib 10 minutit, raha ei liigu |
| 3. Makse | Tempo CLI, eelnevalt seatud kululagi; OUSD vaikimisi, USDC.e kui pakkumises | Tempo makse lagi 10 000 USD koos tasuga |
| 4. Kinnitus | HTTP 202 ja ostu ID, agent küsib staatust umbes iga 10 s | credited staatuseni |
| Tasu | Tempo stablecoin 5 protsenti, Link kaart 5,5 protsenti miinimumiga 0,80 USD | kaart US/CA, võib peatuda inimese kinnitusel |

**Arvutus:** 5 USD krediit maksab Tempo kaudu 5,25 OUSD ja kaardiga
5,80 USD, vahe arvutusena 10,5 protsenti väikseima ostu peal.
Kaardi miinimumtasu 0,80 USD lakkab sidumast 0,80 / 0,055 =
14,55 USD juures; sellest üles on vahe ainult 0,5 protsendipunkti.
Tempo lagi 10 000 USD koos 5 protsendi tasuga tähendab maksimaalselt
9523,81 USD krediiti ühe ostuga. Tasu ei ole krüptoraja odavus,
vaid tavaline OpenRouteri täiendustasu: makstakse autonoomia eest,
mitte odavama töötlemise eest.

**Fakt:** idempotentsusvõti ei kaitse topeltülekande eest ahelas.
Kui Tempo makse aegub ja staatus jääb awaiting_payment peale umbes
10 minutiks, soovitab OpenRouter mitte uuesti maksta, vaid toega
ühendust võtta ostu ID ja tehingu räsiga; processing staatuse puhul
oodata kuni 30 minutit. Agendi loogika peab seega olema: küsi
staatust, ära korda makset. See on sama viga, mille eest hoiatab
iga maksesüsteem, aga nüüd on kordaja agent, kes võib kordust teha
sekunditega ja öösel.

**Teooria:** mudeli juurdepääs sai uue kihi: mitte ainult kes tohib
mudelit kutsuda, vaid kes tohib mudeli kutsumise eest maksta ja
millise laega. Kululagi CLI-s, billing:write võtme ulatus ja
rahakoti eelfinantseerimine on kolm eraldi piiri, millest ükski ei
ole mudeli omadus. Register vajab agentmudeli kõrvale makseõiguse
välja samamoodi nagu tööriistaõiguse välja. Konkurents x402
standardiga on kajastuse tõlgendus, mitte mõõdetud turuosa.

## 3. AMD MI355X AA-AgentPerf: 2,6x kahe kuuga ilma uue kiibita

**Fakt:** Artificial Analysis mõõtis AA-AgentPerf peal (agendi
kooditöö trajektoorid andmekeskuse süsteemidel) AMD Instinct
MI355X läbilaset DeepSeek V4.1 Flash mudelil: 100 tokenit sekundis
agendi kohta juures umbes 78M tokenit sekundis megavati kohta
oktoobri alguses, umbes 128M oktoobri keskel ja umbes 198M detsembri
alguses. Sama läbilaske juures tõusis ühe agendi kiirus 100 pealt
umbes 330 tokeni peale sekundis. Kiip ei muutunud; AA omistab kasvu
ROCm tarkvarale ja vLLM/SGLang mootorite uutele ehitustele ning
häälestatud serveerimisele.

**Arvutus:** 198 / 78 = 2,54x, mitte täpselt 2,6x; pealkirja arv
tuleb ümardatud sisenditest. Oktoobri keskelt detsembri alguseni on
198 / 128 = 1,55x. Energia ühe loetud tokeni kohta detsembri arvul
on 1 MW / 198M tok/s = 5,05 mJ. Aga 198M ei saa olla väljund:
100 väljundtokenit sekundis agendi kohta ja 198M väljundit sekundis
megavati kohta tähendaks 1,98M agenti ühe megavati peal ehk
0,505 W agendi kohta, mis on võimatu. AA loendab koguläbilaset,
sisend pluss väljund, kus pikk agendi kontekst tuleb suuresti
vahemälust. Väljundtokeni energia ja agentide arv megavati kohta
jäävad sellest arvust tuletamata.

| Mõõtmine | Seadistus | Arv | Loendus |
|---|---|---|---|
| AA-AgentPerf MI355X detsember | DeepSeek V4.1 Flash, 100 tok/s agent | umbes 198M tok/s MW kohta | sisend + väljund |
| AA-AgentPerf MI355X oktoobri algus | sama | umbes 78M tok/s MW kohta | sisend + väljund |
| InferenceX MI355X | DeepSeek V4.1 Flash 552B, 469 tok/s kasutaja | 17,47M tok/s MW kohta, 0,011 USD 1M | teine tööpunkt, teine loendus |
| AA-AgentPerf MI355X Kimi K3.1 Pro | 8 GPU sõlm, p25 24,0 tok/s | tipp 40,1M tok/s MW kohta | sisend + väljund, teine mudel |

**Fakt:** sama kiip annab kolme mõõtja juures 17,47M, 40,1M ja 198M
tokenit sekundis megavati kohta, arvutusena 11,3x vahemik, ilma et
ükski arv oleks vale: erinevad mudel, kiirus agendi kohta ja
loenduse nimetaja. InferenceX punkt 469 tok/s kasutaja kohta on
4,69x kiirem agendi kohta kui AA 100 tok/s punkt ja kiirem agent
tähendab alati madalamat koguläbilaset megavati kohta.

**Teooria:** riistvara võrdlus vananeb tarkvara kiirusega: kahe
kuuga 2,54x sama kiibi peal tähendab, et iga läbilaske arv ilma
kuupäeva, mootori versiooni ja loenduse nimetajata (sisend, väljund,
vahemälu) on registris kasutamatu. See on sama õppetund mis paki
111 energia õige vastuse kohta, ainult üks kiht allpool: energia
tokeni kohta ei ole energia vastuse kohta ja kumbki ei ole energia
lahendatud ülesande kohta.

## Kokkuvõte ja loendus

**Teooria:** kolm rida, üks ühine joon: väärtus on tingimuses arvu
kõrval. Tellimuse 5x kõrval on avaldamata nädala lagi, agendi
krediidi 5 protsendi tasu kõrval on idempotentsuse auk ahelas ja
198M läbilaske kõrval on sisendi loendamine väljundi asemel.
Loendus: katmata 3 rida, uut keelemudelit 0/3, juurdepääsu või
makse vormi 2/3, sõltumatut mõõtmist 1/3 (AA), eesti keel 0/3,
järjekorda 1048-1050. Uudised: Grok 4.8 ikka ilmumata, 3,6T
treening lubatud 24.12.

## Allikad

- Mistral Max kajastused hinnalehe ja tellimusdokumentatsiooni
  põhjal, kontrollitud 23.12: https://dev.to/paullovelace/mistral-vibe-max-is-live-7499-dollars-a-month-for-5x-pro-usage-and-the-weekly-cap-nobody-publishes-3n
  ja https://limitdigest.com/guides/mistral-max-plan/ ja
  https://www.sumtok.com/en/news/mistral-vibe-max-74-99-month-five-times-pro-usage
- OpenRouter agendi krediidiost, Tempo teade 22.12 ja dokumentatsioon:
  https://cryptomode.com/news/openrouter-stablecoin-payments-tempo/
  ja https://forklog.com/hub/en/crypto/openrouter-lets-ai-agents-buy-credits-with-stablecoins/
  ja https://aicrier.com/post/7t6hmcoocc26z43z5uvu
- AA-AgentPerf MI355X, Artificial Analysis 22.12:
  https://cryptobriefing.com/amd-mi355x-throughput-per-megawatt-agentperf/
  ja https://ai-tracker.rootstudio.io/news/2026-12-22-aa-mi355x-agentperf
- InferenceX võrdluspunkt: https://inferencex.semianalysis.com/compare/deepseek-v41-flash-mi355x-vs-vr200
- Kimi K3.1 Pro AA-AgentPerf lahtilõige: http://cms.orcarouter.ai/posts/kimi-k3-1-pro-agentperf-gb300-mi355x-sn50
