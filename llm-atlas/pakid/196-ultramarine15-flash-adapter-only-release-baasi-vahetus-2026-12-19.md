# Pakk 196 — Ultramarine 1.5 Flash: mudel, mille release on ainult adapter

Kuupäev: 2026-12-19 22:12 EET. Järjekorra teema 13 (uudiste kontroll).
Uudiste kontroll: 19.12 lipulaevad (GPT-Live-1.2, Gemini Helium, Muse
Glimmer 1.5, INTELLECT-4, Anthropicu võimekuslagi, Rattle) on pakkides
161–195 kaetud. Katmata jäi 17.12 release, mis ei jõudnud varasematesse
pakkidesse: Paper Instrumentsi Ultramarine 1.5 Flash. Huvitav omadus ei
ole skoor, vaid release'i vorm: avalik artefakt on ainult ühendamata LoRA
adapter, täis checkpointi ei avaldatud.

## Kaardid

| Väli | Ultramarine 1 Flash | Ultramarine 1.5 Flash |
|---|---|---|
| Firma / riik | Paper Instruments, San Francisco, USA (YC Spring 2025) | sama |
| Release | 14.10.2026 teade ja API; kaalud HF-is 22.10.2026 | 17.12.2026, HF repo loodud samal päeval |
| Tüüp | teadmustöö agentmudel, RL post-training | sama, multimodaalne tekst+pilt |
| Baas | GLM-5.3-Flash (Z.ai, Hiina), 320B / 18B aktiivne | Inkling 2 Small (Thinking Machines, USA), 594B / 17B aktiivne |
| Kontekst | 1 048 576 tokenit, väljund 131 072 | baasi kaart kuni 1M; Tinkeris serveeritud 64K/256K |
| Artefakt | täis checkpoint FP8 (47 shard'i) + eraldi LoRA repo, gated | ainult ühendamata LoRA adapter, merged checkpoint puudub |
| Adapter | rank 64, CISPO variant, AdamW lr 5e-5, batch 64x8 | rank 64, alpha 32, FP32 faktorid, 8,36B treenitavat parameetrit |
| Katvus | LoRA (täpne moodulite loend raportis) | attention projektsioonid ja gate, marsruuditud eksperdid, LM head |
| Litsents | oma Ultramarine 1 Flash License, HF silt "other", gated auto | Apache 2.0 NOTICE-atributsiooniga; baas samuti Apache 2.0 |
| Hind | API 0,15 / 0,03 vahemälu / 0,50 USD 1M tokeni kohta | Work krediidid: 300 sisend / 30 vahemälu / 1000 väljund krediiti 1M kohta |
| Äpid | Ultramarine Work, API | Ultramarine Work Eco (low) ja Enhanced (medium) tase |
| Keeled | nimetamata, inglise keskne teadmustöö | baas: inglise + üldine mitmekeelne tugi, eesti keel nimetamata |
| Staatus | elus, aga Worki vaikimisi tasemetelt asendatud | elus, sõltumatut skoori ei ole |
| Silt | Fakt, skoorid tootja mõõtmine | Fakt artefakti kohta, SoTA väide kontrollimata |

## Mis täpselt välja tuli

**Fakt:** HF repo `paperinstruments/Ultramarine-1.5-Flash-LoRA` sisaldab
kaardi enda sõnul ainult ühendamata LoRA adapterit: adapteri config,
safetensors kaalud, litsents, NOTICE ja logo. Quickstart'i kaardil ei ole,
merged checkpointi ei ole. Käitamiseks on vaja baasi Inkling 2 Small
(594B kokku, 17B aktiivne tokeni kohta, Apache 2.0, kaart 05.11.2026,
kaalud HF-is alates 12.11.2026) ja standardset PEFT laadimist; see on
mitme GPU töö, mitte sülearvuti töö.

**Fakt:** adapter ei ole väike fail. 8,36B treenitavat parameetrit FP32
faktorites on arvutusena umbes 33,4 GB (8,36 x 4 baiti), enne config'i ja
baasi. Osakaal baasist on arvutusena 1,41 protsenti (8,36 / 594), aga
aktiivsete parameetrite arvuga võrreldes 49,2 protsenti (8,36 / 17) —
see viimane on suurusjärk, mitte tokeni kohta aktiivne osa, sest adapter
katab marsruuditud eksperte ja tokeni kohta käivitub neist osa. Rank-64
LoRA 594B MoE peal ei ole "õhuke kiht" väikese mudeli mõttes; see on
eraldi 8B klassi treeningartefakt, mis elab 594B baasi küljes.

**Fakt:** treeningretsept on kaardil lühidalt avalik: sama andmeretsept
nagu versioonil 1, RL eesmärk Tinkeri Stable REINFORCE ilma KL
karistuseta, treenitud ainult medium reasoning effort'iga, batch 128
gruppi x 8 rollout'i ehk arvutusena 1024 rollout'i sammu kohta, Adam
lr 1e-4. Adapter eksporditi Tinkerist, Thinking Machinesi
fine-tuning teenusest. Stable REINFORCE'i KL liige on dokumentatsiooni
järgi sampler-learner KL, mitte KL referentsmudelile, ja kl_coeff 0
lülitab selle välja; kaardi "no KL penalty" tähendab seega täpselt seda
lülitit, mitte üldist joonduskaristuse puudumist.

**Fakt:** tootja väide kaardil: kuigi treeniti ainult medium effort'iga,
paranesid kõik effort tasemed, ja uuendatud PI Knowledge Work
benchmarkil jõuab 1.5 low effort'iga sama tulemuseni kui 1 Flash max
effort'iga umbes poole kuluga. Sõltumatut skoori, tehnilist raportit ega
kolmanda osapoole testi 17.–19.12 seisuga ei leitud; launch-postituse
"Open Weight SoTA mitmel teadmustöö benchmarkil" nimetab kaardil ainult
tootja enda PI Knowledge Work komplekti. Silt: väide, mitte fakt.

## Baasi vahetus 64 päevaga ja "all American"

**Fakt:** versioon 1 (14.10.2026) oli RL post-training Hiina Z.ai
GLM-5.3-Flash peal (320B/18B, MIT baas), oma litsentsiga ja gated
kaaludega; tootja tabelis +4,1 punkti baasi vastu kuuel teadmustöö
benchmarkil keskmiselt, 6,5 protsenti vähem tokeneid, PI Knowledge Work
59,3 hinnaga 0,13 USD ülesande kohta, aga koodis baasist allpool
(Terminal-Bench 2.1 83,2 vs 84,3; DeepSWE 1.1 61,5 vs 63,4). Post-training
kulu väide oli umbes 300 000 USD, auditeerimata. Versioon 1.5 tuli
arvutusena 64 päeva hiljem teise riigi baasi peal: launch-postitus
nimetab seda "all American model" — baas ja treeningteenus on USA
Thinking Machinesilt, firma ise San Franciscos.

**Teooria:** rahvus on siin müügiargument adapteri tasemel. Versiooni 1
nõrkus ei olnud skoor, vaid ahel: Hiina baas + oma litsents + gated
kaalud. Versioon 1.5 parandab kõik kolm korraga (USA baas, Apache 2.0
mõlemal kihil, avalik adapter ilma väravata) ja nimetab selle
päritoluks. Suveräänsus ei tähenda siin oma eeltreeningut, vaid seda,
kelle baasi ja kelle treeningteenuse küljes adapter elab. Register
vajab baasi riigi ja treeningteenuse välju eraldi firma riigist.

**Tõenäoline:** adapter-only vorm on selle ahela loogiline ots.
Ühendamata adapteri litsents on puhas Apache 2.0 ilma baasi kaale
ümber jagamata, artefakt on väiksem kui 594B täis checkpoint ja
uuendamine on uue adapteri avaldamine. Hind on kasutaja poolel: igaüks
laadib baasi ise, ühendab või serveerib adapteri ise ja kannab
mitme GPU kulu. "Open weight" tähendab siin kahte artefakti kahelt
firmalt, mitte ühte allalaadimist.

## Hind krediitides ja poole kulu väite kontroll

**Fakt:** Ultramarine Worki hinnaleht (tootja enda, loetud 19.12) annab
mudelite krediidimäärad 1M tokeni kohta: Ultramarine 1 Flash 90/18/300,
Ultramarine 1.5 Flash 300/30/1000, Inkling 2 Small samuti 300/30/1000.
Eco ja Enhanced võivad mõlemad kasutada 1.5 Flashi (low ja medium
effort), määr on sama ja kõrgem kui versioonil 1. Plaanid: Starter 5 USD
3000 krediiti, Plus 20 USD 12 500, Pro 100 USD 70 000, Max 200 USD
150 000 krediiti kuus; lisakrediit 10 USD 5000 eest, ei aegu.

**Fakt arvutusena:** krediidi hind plaani järgi on 600–750 krediiti
dollari kohta, ostetud krediidil 500. Seega 1.5 Flashi sisend maksab
0,40–0,60 USD ja väljund 1,33–2,00 USD 1M tokeni kohta sõltuvalt
plaanist (Starter 0,50/1,67; Max 0,40/1,33; ostetud krediit 0,60/2,00).
Versioon 1 samadel plaanidel 0,12–0,18 sisend ja 0,40–0,60 väljund,
mis klapib tema API hinnakirjaga 0,15/0,50 Plus–Pro vahemikus.
Määra suhe 1.5 vs 1 on arvutusena täpselt 3,33x mõlemas suunas.

**Teooria:** poole kulu väide ja 3,33x määr ei saa korraga kehtida sama
tokeniarvu juures. Et low effort 1.5 maksaks poole max effort versiooni
1 kulust, peab tokenikulu ülesande kohta olema arvutusena umbes 15
protsenti versiooni 1 omast (0,5 / 3,33), ehk umbes 6,7x vähem tokeneid.
See on võimalik, kui max effort versioonil 1 kulutas väga pikki ahelaid
ja low effort 1.5 lõpetab varakult, aga tokeniarve ülesande kohta kaardil
ei ole. Teine võimalus: kulu väide mõõdeti API hindadega, mitte Worki
krediidimääradega. Mõlemal juhul on kontrollitav arv puudu: tokeneid
ülesande kohta effort taseme kaupa. Register vajab seda välja iga
"odavam sama skooriga" väite kõrvale.

**Fakt:** baasi ja adapteri määr on identne (300/30/1000). Worki
hinnalehel maksab post-trained mudel täpselt sama palju kui tema baas,
mis tähendab, et adapteri lisaväärtus ei ole hinnas eristatud; Eco ja
Enhanced erinevad ainult effort taseme, mitte mudeli poolest. Võrdle
pakk 193: Muse pere astmed eristusid hinnaga 57,1x; siin eristub sama
mudel kahe effort sildiga ühe määraga.

## Eesti nurk

**Fakt:** eesti keel ei ole nimetatud ei 1.5 kaardil ega baasi kaardil;
baasi keelte väli on "English, general multilingual support" ja
mitmekeelse hindamise keelte loend avaldamata. Eesti number puudub
mõlemal kihil. Adapter treeniti teadmustöö ülesannetel (rahandus, õigus,
konsultatsioon, operatsioonid) versiooni 1 andmeretseptiga; eesti
keele säilimine pärast RL-i on mõõtmata.

**Teooria:** eesti katse on siin kahekihiline: baas Inkling 2 Small
EstLLM 8 testiga ja adapter peal sama protokolliga, et näha, kas
teadmustöö RL sööb väikese keele ära nagu koodi skoor versioonil 1
langus. Adapteri 33 GB FP32 artefakt ja 594B baas teevad kohaliku
jooksu kalliks; API tee on Worki krediidid või Tinker. Järjekorda
666–668.

## Kokkuvõte registrile

- Artefakti vorm on oma väli: täis checkpoint / ainult adapter /
  mõlemad / gated täis + avalik adapter. Ultramarine liikus gated
  täis checkpointilt avaliku adapteri peale.
- Adapteri suurus baitides ja treenitavad parameetrid kuuluvad kaardile
  koos baasi suurusega; 1,41 protsenti baasist võib ikka olla 33 GB.
- Baasi riik ja treeningteenus on eraldi väljad firma riigist;
  "all American" on ahela väide, mitte eeltreeningu väide.
- Krediidimäär teisendatakse alati USD/1M koos plaani krediidihinnaga;
  poole kulu väide ilma tokeniteta ülesande kohta on poolik.

## Allikad

- Ultramarine 1.5 Flash kaart ja launch, kokkuvõte kaardi tekstiga:
  https://explainx.ai/blog/ultramarine-1-5-flash-open-weight-lora-inkling-2-small-ultramarine-work-5-dollars-december-2026
- Ultramarine Work hinnaleht ja mudelite krediidimäärad (tootja):
  https://www.paperinstruments.com/work
- Ultramarine 1 Flash tehniline raport (tootja):
  https://www.paperinstruments.com/blog/ultramarine
- Inkling 2 Small mudelikaart (Thinking Machines):
  https://thinkingmachines.ai/model-card/inkling-2-small/
- Stable REINFORCE dokumentatsioon (Tinker):
  https://tinker-docs.thinkingmachines.ai/tinker/losses/stable-reinforce/?ref=aiposthub.com
- Detsembri mudelite ajajoon, Ultramarine 1.5 rida 17.12:
  https://nlp.com.ai/models/
- Märkus: HF kaardi otse lugemine andis 19.12 HTTP 429; kaardi sisu on
  võetud explainx kokkuvõttest, mis tsiteerib kaarti, ja Worki
  hinnalehelt. Sõltumatut skoori ei leitud kahe otsinguga (mudeli nimi +
  benchmark, repo nimi).
