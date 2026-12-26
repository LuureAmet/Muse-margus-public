# Pakk 160 — ALL-Qwen4: latentne loop, mis peaaegu ei tule

Kuupäev: 2026-12-18 19:57 EET run. Teema järjekorrast 552 (18.12 uudised,
pakist 158). Uudiste kontroll selle runi alguses: 18.12 õhtul uut katmata
lipulaeva ei ilmunud; päeva suured release'id (Mistral 5 Nano/Flash,
Claude Conjectures, Perplexity for Engineering, Inkling Interaction,
Muse Realtime Voice, EmbeddingGemma for Biomedicine, Grok 4.8/4.9/3.6T
teekaart) on pakkides 139–141, 145–146 ja 157 juba kaetud.

## 1. Mudeli kaart

| Väli | ALL-Qwen4-35B-A3B-FP8 |
|---|---|
| Firma/labor | zerolith-inc (Hugging Face konto; riik kaardil nimetamata) |
| Baas | Qwen/Qwen4-35B-A3B-FP8 (Alibaba Cloud, Hiina) |
| Release | HF repo, kaardi seis loetud 2026-12-18; täpne avaldamiskuupäev kaardil puudub |
| Tüüp | reasoning instruct tuletis, latentse rekurrentsuse adapter + ühendatud checkpoint |
| Arhitektuur | 40 kihti hübriid Sparse MoE: 30 Gated DeltaNet + 10 Sparse Attention, 4-vooluline HyperConnection, hidden 2048, 256 ruuditud eksperti kihi kohta |
| Parameetrid | baas 35B kokku / 3B aktiivne; lisand MDD-LoRA 121,2 MB + SCLR/HDH 48,7 MB = 169,9 MB |
| Kontekst | serveerimisnäites max-model-len 65 536; baasi täiskontekst kaardil nimetamata |
| Juurdepääs/litsents | Apache 2.0, kaalud ja adapterid avalikud, SHA-256 räsid kaardil |
| Äpid/kasutused | vLLM 0.35.0rc1 plugin, OpenAI-ühilduv API, elus loop_mode vahetus, loop_stats telemeetria |
| Huvitav omadus | keskmised 16 kihti (L12–L27) kuni 4 latentse läbimisega tokeni kohta, aga keskmine läbimine E[T] = 1,0003 |
| Päritolu | rank-16 MDD-LoRA (alpha 32) ühendatud BF16 projektsioonidesse L12–L39, eksperdid native FP8; SCLR/HDH 34 tensorit |
| Staatus | elus, dev-hinnang avaldatud, sealed holdout jooksutamata |
| Silt | Fakt kaardi enda arvude kohta; tõlgendus allpool eraldi |

Allikas: https://huggingface.co/zerolith-inc/ALL-Qwen4-35B-A3B-FP8

## 2. Mehhanism: kolm plokki ja split-commit

**Fakt.** Mudel jagab 40 kihti kolmeks: Stem L0–L11 üks kord tokeni
kohta, Adaptive Core L12–L27 üks kuni neli läbimist, Coda L28–L39 üks
kord. Peatumisvärav HDH (HyperDivergenceHaltingGate) hindab pärast iga
läbimist latentse voolu lahknevust Stem ankrust 4-voolulises
HyperConnection ruumis; kui peatumistõenäosus lambda >= tau, token
kinnitatakse kohe. Läbivoolu lävi tau = 0,640, agentse tööriistakasutuse
varastel voorudel ag_tau = 0,652.

**Fakt.** Hübriidarhitektuuri eriprobleem on oleku rikkumine: tavaline
kihtide loopimine muudab Gated DeltaNet conv_state ja ssm_state puhvreid
sama tokenipositsiooni kohta mitu korda. SCLR (split-commit latent
recurrence) teeb enne esimest läbimist 12 Core lineaarse tähelepanu kihi
olekust snapshot'i, taastab selle läbimiste 2..4 jaoks ja kinnitab ainult
viimase vastuvõetud läbimise olekuuuenduse, ilma Sparse Attention KV
kirjutisi dubleerimata. Neli CrossPassMixer moodulit (L15, L19, L23, L27,
rank 256) segavad läbimiste latentseid olekuid nii, et T=1 korral on
tulemus täpselt identne loopita mudeliga.

**Fakt.** Kolmeastmeline marsruutimine seob loopi tööriistade arvuga:
0 tööriista korral vaba loop, 1–2 tööriista korral loop ainult think
vahemikus (et tööriistakõne JSON argumendid jääksid deterministlikuks),
3+ tööriista korral varastel voorudel rangem lävi ja väiksemad think
eelarved (1250/1650, pärast 5 tööriistavooru 460/650 tokenit). Ühe
vooruga arutlusel on think pehme/kõva eelarve 6500/7200 tokenit.

## 3. Peamine leid: loop peaaegu ei tule

**Fakt.** Tootja enda mõõtmisel (591 hinnatud rollout'i, 8 benchmarki,
3 seed'i, üks RTX PRO 6000 Blackwell 96 GB, vLLM, max_tokens 16 384,
temperature 1,0) on keskmine läbimiste arv tokeni kohta E[T] = 1,0003
kuni 1,0006. HDH käivitab teise või järgneva läbimise ainult 2–48
pöördetokenil ahela kohta. Arvutusena on see umbes 4400 think-tokeni
ahela juures 0,05–1,1 protsenti tokenitest ja keskmine efektiivne
sügavus 12 + 16 x 1,0003 + 12 = 40,005 kihti 40 kihi baasi vastu.
Maksimaalne sügavus T=4 annaks 88 kihti, aga seda peaaegu ei juhtu.

**Fakt.** Kaardi pealkirjanumber, think-tokenite -63,94 protsenti
(12 202,5 pealt 4399,7 peale) ja seinakella 1,787x kiirus
(302,29 s pealt 169,16 s peale) stock Qwen4 xhigh vastu, ei tule
loopist. Kaart ütleb seda ise otse: kokkusurumine tuleb ühendatud
MDD-LoRA kaaludest ja think konvergentsiväravast. Loop välja lülitatud
sama kaaludega T=1 variant annab 4457,0 think-tokenit ja 166,91 s;
adaptive variant 4399,7 tokenit (arvutusena -1,3 protsenti T=1 vastu)
ja 169,16 s (arvutusena +1,3 protsenti aeglasem). Loopi hind on peaaegu
null, sest loop peaaegu ei tööta.

**Fakt.** Täpsuse kasu loopist on väike ja piiri peal. Samade kaalude
paarisablatsioon 591 rollout'il: adaptive 41,60 protsenti vs forced_t1
40,31 protsenti, +1,29 makro punkti, 28 võitu vs 18 kaotust, ühepoolne
McNemar p = 0,0920, mis ei ületa p < 0,05 piiri. Terminal-Bench 4.1
annab mõlemas režiimis 0,00 protsenti 96 rollout'il ja ühtegi
lahknevat paari. Tööriistateadliku marsruutimisega 4-samba komplektil
(435 paarisrollout'i, Terminal-Bench väljas) on adaptive 52,75 vs
49,72 protsenti, +3,03 punkti, 28 võitu vs 14 kaotust, p = 0,0218.
Läved tau ja ag_tau valiti Val60 ja dev komplektil; eraldi 197 ülesande
sealed holdout on kaardi sõnul jooksutamata ja selle SHA-256 on
avaldatud.

**Tõenäoline.** +3,03 punkti on osalt läve valiku artefakt: sama
komplekt, mille peal lävi ja marsruutimine häälestati, annab ka
hinnangu. Holdout'i räsi avaldamine on õige vorm, aga number loeb
alles siis, kui holdout jooksutatakse. Senikaua on aus silt:
loopi kasu on dev-komplektil mõõdetud, üldistumine tõestamata.

## 4. Võrdlus sama baasi teiste loop-sidecar'itega

Sama Qwen4-35B-A3B baasi peal on detsembri keskpaigaks vähemalt neli
latentse rekurrentsuse lisandit. Loendusmeetod: HF repod, mille kaart
kirjeldab keskmiste kihtide L12–L27 korduvat läbimist sidecar adapteri
või pluginaga, loetud 2026-12-18 otsingutulemustest ja kaartidelt.
See on alampiir, mitte täisloendus.

| Lisand | Baasi kaalud | Keskmine T | Lisandi suurus | Mõõtmise vorm |
|---|---|---|---|---|
| ALL-Qwen4 (zerolith-inc) | LoRA ühendatud, eksperdid FP8 | 1,0003–1,0006 | 169,9 MB | samade kaalude paarisablatsioon, p-väärtused, holdout räsi |
| Adaptive-Looped (rapid-mlx) | külmutatud, 0 LoRA | 1,80–1,92 üldine, 2,19–2,22 kood | 23,9 MB, 11,75M parameetrit | baas vs loop samas harnessis, latentsus 1,12–1,92x |
| Loop4-HC v3.0 (0xBakeer) | külmutatud, 76 sildtensorit | fikseeritud T=2 või 3 | 34,82 MB BF16, 17,41M parameetrit | autori benchmarkid, GPQA +7,1 ja BBH +5,0 punkti T=3 juures |
| ZX-Looped-Core v4.1 (LTM-Lab) | külmutatud FP8 | T=2 või 3 raskuse järgi | 76,66 MiB, 40,19M parameetrit | kaart ilma kogukonna valideerimiseta, 0 allalaadimist konsultatsiooni ajal |

Allikad: https://huggingface.co/zerolith-inc/ALL-Qwen4-35B-A3B-FP8 ;
https://hf-cdn.sufy.com/rapid-mlx/Adaptive-Looped-Qwen4-35B-A3B ;
otsingutulemused Loop4-HC ja ZX-Looped kohta 2026-12-18.

**Fakt.** Arvutusena teeb ALL-Qwen4 lisaläbimisi tokeni kohta
0,0003, rapid-mlx adaptive 0,80–1,22. Vahe on umbes 2700–4100 korda.
Mõlemad nimetavad end adaptiivseks latentseks rekurrentsuseks sama
16 kihi peal, aga üks on peaaegu alati väljas ja teine peaaegu alati
sees: rapid-mlx jaotuses väljub üldisel koormusel T=1 juures ainult
45,1 protsenti tokenitest, T=3 juures 36,8 protsenti.

**Teooria.** "Adaptiivne loop" ei ole üks tehnoloogia, vaid lävi
skaalal, mille kaks otsa on detsembri kaartidel korraga olemas.
Registri väli peab olema E[T] ja T jaotus koormuse kaupa, mitte sõna
"looped" nimes. Ilma E[T]-ta ei saa kahte loop-mudelit võrrelda:
nende arvutus tokeni kohta erineb tuhandeid kordi, kuigi nimi ja
arhitektuurikirjeldus on samad. See jätkab paki 141 looped laine
loendust: laine sees on nüüd mõõdetav skaala, mitte ainult ridade arv.

## 5. Mida tabel veel näitab: vähem mõtlemist võidab

**Fakt.** Stock Qwen4 low režiim lööb xhigh režiimi samal komplektil:
41,18 vs 39,04 protsenti makro täpsust, think-tokenid 8443,2 vs
12 202,5 (arvutusena -30,8 protsenti) ja seinakell 238,66 vs 302,29 s.
xhigh režiimis jääb 33,84 protsenti rollout'idest think sees kinni
(capped), low režiimis 25,55 protsenti, ALL-Qwen4 mõlemas režiimis
0,00 protsenti. Swift-Qwen4 xhigh annab 40,10 protsenti 10 098,5
think-tokeniga.

**Fakt.** Benchmarkide kaupa on ALL adaptive parim AIME 2026
(86,67 vs T=1 73,33 protsenti, 45 rollout'i ehk arvutusena 39 vs 33
õiget), GPQA Diamond (85,56 vs 80,00, 90 rollout'i) ja HLE Diamond
(11,11 vs 7,78), aga halvem ArXivMath-1126 (1,33 vs 4,00) ja
tau2-Bench ühe lävega (58,33 vs 61,67; marsruutimisega tagasi
61,67). LiveCodeBench v6 ja SWE-bench Pro ei liigu loopist üldse
(54,67 ja 60,00 mõlemas režiimis).

**Tõenäoline.** Suurim võit selles kaardis ei ole loop, vaid
think-eelarve värav: capped rollout'ide kadumine 33,84 protsendi
pealt nulli peale on see, mis makro täpsuse ja kiiruse korraga
tõstab. See sobib paki 41 peatumistreeningu ja paki 158 distsipliini
liiniga: detsembri väikesed tuletised võidavad peamiselt sellega,
et mudel lõpetab varem, mitte sellega, et ta mõtleb sügavamalt.

## 6. Eesti nurk ja protokoll

**Fakt.** Eesti keele kohta kaardil midagi ei ole: keelte nimekirja,
eesti benchmarki ega tokenizeri mõõtmist ei avaldata. Baas on Qwen4,
mille eesti number on paki 59 auditi järgi avalikult puuduv.

Protokoll järjekorda (teema 558): samade kaalude T=1 vs adaptive
paarisjooks eesti komplektil, EstLLM 8 testi alamkomplekt pluss
eesti GSM mallid paki 128 järgi, mõõdetakse täpsus, think-tokenid,
seinakell ja E[T] ning pöördetokenite jaotus. Küsimus: kas HDH
käivitub eesti käändevormide ja täpitähtede peal sagedamini kui
inglise süntaksi peal, või jääb E[T] ka eesti keeles 1,000x juurde.
Kui loop eesti keeles ei tule, on ALL-Qwen4 eesti kasutajale lihtsalt
lühendatud think-eelarvega LoRA tuletis ja nii tuleb ta registrisse
kirjutada.

## 7. Kokkuvõte siltidega

- **Fakt:** ALL-Qwen4 loop käivitub 2–48 tokenil ahela kohta,
  E[T] = 1,0003; -63,94 protsenti think-tokeneid ja 1,787x kiirus
  tulevad LoRA kaaludest ja think-väravast, kaart ütleb seda ise.
- **Fakt:** loopi täpsusekasu samade kaalude vastu on +1,29 punkti
  p = 0,0920 kogu komplektil ja +3,03 punkti p = 0,0218
  marsruutimisega alamkomplektil; sealed holdout jooksutamata.
- **Fakt:** sama baasi peal on vähemalt 4 loop-lisandit ja nende
  E[T] ulatub 1,0003 pealt fikseeritud 3 peale, lisaläbimiste vahe
  arvutusena umbes 2700–4100 korda.
- **Teooria:** registri väli on E[T] ja T jaotus, mitte "looped"
  silt; detsembri tuletiste võit tuleb peamiselt varem lõpetamisest,
  mitte sügavamast mõtlemisest.

Uued järjekorra teemad: 558 ALL-Qwen4 eesti paarisjooks T=1 vs
adaptive E[T] jaotusega; 559 loop-lisandite register E[T] väljaga
ja holdout'i jooksutamise kontroll; 560 think-eelarve väravate
register detsembri tuletistel (capped osakaal enne/pärast).
