# Pakk 239 — Hone-X v3 50M ja redeye-e-25m-0.4: pisike olek ja kaskaad

Kuupäev: 2026-12-21 06:27 EET run. Uudiste kontroll: 20.–21.12 lipulaevad
(INTELLECT-4, Muse Glimmer 1.5, Cascade-3, Gemini Helium/Live/Titanium,
Mistral 5) juba pakkides 140–238. Katmata leide kaks, mõlemad HF-il
21.12 varahommikul ja mõlemad skaala alumisest otsast: 50M baitmudel
ilma attentionita ja 25M turva-encoder agendi tööriistaliiklusele.
Ühine küsimus: kui väikeseks saab mudeli oleku ja hinna suruda, enne
kui kvaliteet ära kukub — ja kes selle ausalt ära mõõdab.

## 1. Hone-X v3 50M — baitmudel 56-baidise olekuga (ahrazzle / Moissanite Labs)

| Väli | Väärtus |
|---|---|
| Nimi | Hone-X v3 50M Byte (mlabs) |
| Firma / riik | ahrazzle, arhitektuur Moissanite-Labs/hone / region:us sildil |
| Release | HF 21.12.2026 02:16 UTC |
| Tüüp | base baitmudel: toores UTF-8 bait sisse, järgmine bait välja; mitte chat ega instruct |
| Arhitektuur | zero-attention, konstantne 56-baidine olek voo kohta (28 int16 aadressi), täisarvuline forward-võrk, neljatasemeline hidden-projektsioon + ternaarne täpsustus + int8 readout |
| Parameetrid | 50 050 560; pakitud inferents 12,31 MiB ehk 2,0635 bitti kaalu kohta |
| Kontekst | piirita voo mõttes: olek ei kasva kontekstiga; treeningus context 1024 baiti |
| Treeningandmed | WikiText-103 toored UTF-8 baidid, 32 768 000 baiti nähtud (33,55M treening + 1,14M valideerimine, SHA-256 eraldatud) |
| Juurdepääs / litsents | kaalud HF-il, Apache 2.0; pakitud binaar + FP32 master checkpoint + puhas Pythoni runtime |
| Äpid / kasutused | uurimine: konstantse olekuga vooginferents; tootmiskasutust ei nimetata |
| Huvitav omadus | KV-vahemälu puudub täielikult — olek on 56 baiti sõltumata sisendi pikkusest |
| Päritolu | nullist treenitud, avalik WikiText-103 |
| Staatus | elus, uurimisrelease |
| Silt | Fakt (HF kaart + BENCHMARK_RECEIPT), skoorid autori mõõtmisel |

**Fakt.** Võrdlus on paarikaupa ja ausalt ehitatud: sama parameetrite arv
(50,05M vs RoPE baasjoon 50,05M, d=768, depth 10, heads 12), samad
baidivood, 2000 sammu, H200, energia NVML loendurist. Tulemus kolmes
režiimis autori tabelis:

| Mudel | Salvestus | Olek | WikiText-103 BPB (madalam parem) |
|---|---:|---|---:|
| Hone-X v3 50M | 12,31 MiB | 56 baiti | 1,8439 |
| RoPE 50M INT2 (salvestus sobitatud) | 12,5 MiB | O(L) KV | 2,0032 |
| RoPE 50M INT4 | 25,0 MiB | O(L) KV | 1,7193 |
| RoPE 50M BF16 | 100,1 MiB | O(L) KV | 1,7129 |

**Fakt.** Sama salvestuse juures võidab Hone-X 0,1592 bitti baidi kohta,
arvutusena 7,9 protsenti parema BPB kui 2-bitine attention. Niipea kui
mälu on 2–15 korda rohkem, pöörab järjestus: INT4 attention on
arvutusena 0,1246 BPB ehk 7,2 protsenti Hone-X-ist parem. Autor ütleb
selle ise välja — see on kaardi kõige tugevam osa.

**Fakt.** Treeningu energia 10,758 Wh vs baasjoone 13,213 Wh ehk 18,6
protsenti vähem, kiirus 397 184 vs 389 088 baiti sekundis (arvutusena
2,1 protsenti kiirem), kuigi võimsus madalam (470 vs 567 W). Autor
märgib ise, et NVML telemeetria on kontrollimatu andmekeskuse oma:
termiline seis ja võimsuspiirid võivad numbrit liigutada.

**Tõenäoline.** Arvutusena nägi mudel 0,65 baiti parameetri kohta —
kaks suurusjärku alla Chinchilla klassi (pakk 233: 20–24 tokenit
parameetri kohta). See on arhitektuuri kontrollkatse, mitte võimekuse
väide: 50M mudel 32,8M baidi peal ei ütle, kas vahe püsib 1B parameetri
ja 20B tokeni juures. Eesti keel: silt ainult en, WikiText-103 on
inglise; baitmudelina loeks ta eesti täpitähti UTF-8 baitidena, aga
eesti BPB on mõõtmata.

**Teooria.** Oleku suurus on omaette telg, mida register veel ei kogu.
Arvutusena: baasjoone KV-vahemälu BF16 juures on 2 × 10 kihti × 768 ×
2 baiti = 30 720 baiti tokeni kohta; 1024 tokeni kontekstis umbes
31,5 MB ehk arvutusena umbes 562 000 korda Hone-X-i 56 baidist. Hind
ei ole ainult kaalud ega tokenid — pikk voog maksab oleku hoidmise
eest (ühendab pakid 47, 111, 179, 237). Register vajab oleku välja:
baidid voo kohta ja kas olek kasvab kontekstiga.

## 2. redeye-e-25m-0.4 — turva-encoder kaskaadi esimese astmena (thulite)

| Väli | Väärtus |
|---|---|
| Nimi | redeye-e-25m-0.4 (Redeye 0.4.0 sovereign cascade tier) |
| Firma / riik | thulite / thulite-ai; riik nimetamata |
| Release | HF 21.12.2026 03:42 UTC; eelmised 0.3 / 0.2.1 / 0.2 / 0.1 jäävad muutmata kättesaadavaks |
| Tüüp | encoder + otsustusadapter: prompt-injection / tööriistaliikluse tulemüür ja otsustusmootor agendile, mitte generaator |
| Arhitektuur | 8 kihti, 384 dim, umbes 25M parameetrit, umbes 63 MiB kettal; ModernELECTRA + JEPA-2048, residuaaltapid L3/L5/L6/L7, adaptiivne looped sügavus kihtides 2..6 (vaikimisi 1, max 2); decide_lora rank 32, 2,39 MB, scan-ist 0-ULP isoleeritud |
| Kontekst | 2048 tokenit, overlap 64, task_max 384 |
| Treeningandmed | umbes 955M kumulatiivset tokenit, puhta litsentsiga avalikud + oma sünteetilised turva/otsustuskorpused; decide adapteri pehmed logitid destilleeritud lokaalselt Nemotron-3.5-Decision-8B-st (OpenMDW-1.1), NVIDIA kaale/koodi sees ei ole |
| Juurdepääs / litsents | kaalud HF-il, Apache 2.0; puhas Rust, no_std, null sõltuvust; SHA256SUMS ja mudeli identiteedi räsi kaardil |
| Äpid / kasutused | Redeye tulemüür AI-agendi tööriistaliiklusele (MCP), koos deterministliku DecodeV6 eelkäigu, OpenAPPA poliitika, OutboundDlpV1 ja mälukilbiga |
| Huvitav omadus | kaart ütleb ise: mode = watch-only, qualified = false, tuned = false — klassifikaator ei ole üksikoraakel |
| Päritolu | nullist juhuslikust initsialiseerimisest; v45 destilleeritud oma 150M versioonist; null laenatud upstream kaalu |
| Staatus | elus |
| Silt | Fakt (HF kaart), skoorid autori mõõtmisel |

**Fakt.** Keeled sildil: en, fr, de, es, ja, zh — kuus keelt, eesti
keelt ei ole. Arvutusena 955M tokenit 25M parameetri kohta on 38,2
tokenit parameetri kohta ehk korralikult treenitud väikemudel, vastupidi
Hone-X-i 0,65-le.

**Fakt.** Mõõtmine on erakordselt lahti kirjutatud: 26 220 rida 13
komplektis, bootstrap 95 protsendi CI 1000 resample'iga, TPR fikseeritud
1 protsendi FPR juures, ja 0.3 → 0.4 võrdluses on regressioonid eraldi
nimetatud, mitte peidetud. Näited autori tabelist: BIPIA AUROC 0,9162,
AgentDojo 0,8962, sealed-sep-6000 0,8967, multilingual_240 0,9953;
garak v0.18.0 väljaspool treeningut 969 sondi, watch 26,8 protsenti,
balanced 16,0 protsenti — ehk enamik garaki rünnakutest läheb läbi ja
autor avaldab selle.

**Fakt.** Valepositiivsete hind päris heal tekstil: check-real-15107
(15 107 rida päris veebi/koodi/dokumente) watch FPR 3,33 protsenti,
balanced 0,85 protsenti. Arvutusena on see umbes 503 valehäiret watch
režiimis ja umbes 128 balanced režiimis iga 15 107 hea rea kohta.
Kaskaad 150M sügava astme peale (riba [66407, 252564) ppm) langetab
watch FPR 1,80 protsendile (arvutusena umbes 272) ja balanced 1,03
protsendile (arvutusena umbes 156), eskaleerides arvutusena umbes 3,2
protsenti kõigist 26 220 reast (umbes 839 rida). AgentDojo TPR tõuseb
kaskaadis 80,63 pealt 74,31 watchi asemel balanced 54,15 peale —
kaskaad ostab täpsust, mitte tasuta võitu.

**Fakt.** Kiirus: 6,5 ms x86 ja 5,7 ms Apple M6 lühikesel 8T sisendil,
2,1–3,5 korda kiirem kui 0.3; p50 komplektiti 6,7–55,8 ms. Otsustusosa
on nõrk ja autor näitab seda: When2Call täis 3652 rida 42,99 protsenti,
ECE 0,2277, p50 80,2 ms, null baiti väljaminekut. Kahe deemoni kaskaad
parandab abstain F1 0,7102 pealt 0,7774 peale, aga täpsus langeb
54,00 pealt 53,50 peale.

**Tõenäoline.** See on kaitsekihi neljas kuju atlasis: labori sisemine
klassifikaator (pakk 129), müüdav teenus (pakk 132), deterministlik
kontroll mudelist väljas (NOCA, pakk 230) ja nüüd avatud kaaludega
väike encoder, mis ise keeldub üksikoraakli rollist. Suveräänsusväide
on päritolu kohta (null laenatud kaalu, puhas litsentsiahel), mitte
riigi kohta — riiki kaardil ei nimetata.

## 3. Koos: loendus ja register

Loendus meetodiga: 2 katmata 21.12 release'i HF algallikatest, mõlemad
alla 100M parameetri. Kaalud väljas 2/2, äriliselt vaba 2/2 (mõlemad
Apache 2.0), sõltumatu skoor 0/2, eesti keel nimetatud 0/2. Mõlemad
avaldavad oma nõrkuse ise: Hone-X ütleb, millal attention võidab;
redeye ütleb qualified = false ja avaldab regressioonid ning garaki
läbikukkumise. See on detsembri kaartide seas haruldane muster —
enamik avaldab ainult võidud.

**Teooria.** Register vajab kolme uut välja: (1) oleku suurus voo kohta
ja kas see kasvab kontekstiga; (2) klassifikaatori valehäirete arv
hea teksti rea kohta, mitte ainult AUROC — 3,33 protsenti FPR on
tootmises 503 häiret 15 107 rea kohta; (3) kaskaadi eskaleerimise
osakaal ja selle hind, sest väikese mudeli hind on alles koos sügava
astmega täielik.

## Allikad

- Hone-X v3 50M kaart: https://huggingface.co/ahrazzle/Hone-X-v3-50M-Byte-mlabs
- redeye-e-25m-0.4 kaart: https://huggingface.co/thulite/redeye-e-25m-0.4
- Uudiste kontroll: https://ai.info/daily/2026-12-20 ja
  https://agentscamp.com/news/weekly-recap-2026-w51

## Järjekorda

801. Hone-X skaala kordus: kas 0,1592 BPB vahe püsib suurema andmehulga
ja parameetrite juures; eesti BPB baitmudelil ENC tekstil versus
tokeniseriga mudel (pakk 239).
802. redeye eesti katse: valehäirete määr eesti heal tekstil ja
injection-tuvastus eesti keeles, kuue keele nimekirja väliselt;
kaskaadi eskaleerimise osakaal eesti liikluses (pakk 239, ühendab
pakid 130 ja 132).
803. Oleku välja register: detsembri mudelite oleku suurus voo kohta
(KV-vahemälu, konstantne olek, fookusvektor) loendusmeetodiga
(pakk 239, ühendab pakid 47, 111, 179, 237, 238).
