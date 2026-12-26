# 205 — InVRAM .g8d: Qwen4-27B nimi ilma Qwen4-ta, formaat ilma GGUF-ita, litsents ilma konversioonita

Valmis 2026-12-20 04:57 EET. Uudiste kontroll: 19.–20.12 lipulaevad
on pakkides 161–204 kaetud. Katmata leid on InVRAM Labsi
20.12 öösel avaldatud `Qwen4-27B-Dense-12GB-1M` (HF avaldamine
2026-12-20T00:44 UTC) ja selle taga olev .g8d formaadi perekond,
mida atlases ei ole. See ei ole uus baasmudel, vaid uus
pakkimis- ja jaotuskiht — ja just sellepärast huvitav: kolm
registrivälja (nimi, formaat, litsents) liiguvad korraga.

## 1. Kaart

| Mudel | Firma / riik | Aasta | Parameetrid | Juurdepääs | Äpid |
|---|---|---|---|---|---|
| Qwen4-27B-Dense-12GB-1M | InVRAM Labs, riik kaardil nimetamata | 20.12.2026 | 27B dense (baas Qwen3.8-27B), fail 13,912 GiB .g8d | kaalud HF-is, käivitus ainult invram-run binaariga | OpenAI/Anthropic-ühilduv kohalik endpoint, koodiagendid |
| Qwen4-35B-A3B-Gauss8D-12GB-1M v1.1.5 | InVRAM Labs | detsember 2026 | 35B-A3B MoE, eksperdid umbes 2,13 bitti | sama, kaks väljaannet (Full/Zero-Engram) | sama |
| Muse-Glimmer-1.5-30B-12GB-1M | InVRAM Labs | detsember 2026 | 30B dense, FP4 KV, DFlash-2 | sama | sama |
| DeepSeek-V4.1-Flash-1214-MaxCrush-96GB | InVRAM Labs | detsember 2026 | 748B, 91,5–94,0 GiB ühel 96 GB kaardil | sama | sama |

**Fakt:** perekonnas on tootja README loendusel vähemalt neli
pakki (loendusmeetod: invram-run repo toetatud release'ide tabel,
lugemiskuupäev 2026-12-20), pluss 8 GB variant Qwen4-35B-A3B-st.
Eesti keelt ühelgi kaardil nimetata; baasmudelite keeled ei ole
selle pakkimise mõõtmine.

## 2. Nimi: Qwen4-27B, mida Qwen ei ole välja andnud

**Fakt:** uue paki kaart ütleb ise, et kaalud on tuletatud
`Qwen/Qwen3.8-27B`-st (Apache 2.0). Nimi "Qwen4-27B-Dense" on
InVRAMi oma nimetus, mitte Alibaba release.

**Fakt:** ametlikku Qwen4 dense 27B-t ei olnud 15.12 seisuga
olemas: nimi liikus oktoobris mootorite pull requestides
(Inteli kernelid, transformersi klass, llama.cpp klassinimi),
kaalud avalikku kohta ei jõudnud. PR-is olev nimi on
toetusplaan, mitte release (sama muster pakis 33 sama nime
teine mudel).

**Teooria:** tuletise nimi laenab tulevase ametliku mudeli nime
ette. Kui Alibaba Qwen4-27B kunagi välja annab, on registris
kaks eri kaalukomplekti ühe nime all ja otsing leiab esimesena
pakitud tuletise. Registri väli: nime omanik (baasi autor
versus pakkija) ja baasi täpne ID nime kõrvale, mitte ainult
kaardi sisse.

## 3. Arvud: 12 GB ja 1M kontekst, aga millisel kaardil ja mis hinnaga

**Fakt:** kaart väidab 27B dense + 1 048 576 tokeni konteksti
ühel 12 GB GPU-l, eraldus 11,28 GiB täiskonteksti juures, null
kihti CPU/SSD peale. GPU kaalud külmkäivituses 10,75 GiB,
MTP 0,79 GiB, embeddingud 2,37 GiB CPU mmap-is. Fail on
13,912 GiB üksik .g8d.

Arvutusena: fail on 4,43 bitti parameetri kohta (13,912 GiB /
27B), GPU-residentne osa 3,42 bitti parameetri kohta.
Embeddingud on arvutusena 17,0 protsenti failist ja need ei
ela GPU-l — "0 kihti maha laetud" ja "embeddingud RAM-is"
kehtivad korraga, sest embedding ei ole transformer kiht.

**Fakt:** arvud ei klapi omavahel: 10,75 + 0,79 = 11,54 GiB
ületab väidetud 11,28 GiB täiskonteksti eraldust juba enne
KV vahemälu. Arvutusena jääks KV-le 11,28 − 10,75 = 0,53 GiB
ehk umbes 543 baiti tokeni kohta, kui MTP GPU-l ei ela.
Kaart ei selgita, kas MTP on 10,75 sees, lehekülgedega sisse
laetav või eraldus mõõdetud teises seadistuses. See on
registri küsimus, mitte süüdistus: kolm arvu (kaalud, MTP,
KV) peavad ühes tabelis kokku jooksma.

**Fakt:** kiirus 105,7 tok/s decode (89,96 otsast otsani,
arvutusena 85,1 protsenti decode arvust) on mõõdetud
RTX PRO 6000 Blackwellil, mitte pealkirja 12 GB kaardil
(RTX 3060/4070/5070). MoE pakil on tootja enda 3060 arvud
olemas (41,6–93,3 tok/s), dense pakil veel ei ole.
Pealkiri müüb väikest kaarti, tõend tuleb suurelt.

**Fakt:** kvaliteedinumbreid uuel kaardil ei ole — ei PPL-i,
ei benchmarki, ei KLD-d. MoE pakk on ausam: Full-Engram
WT2-8K PPL 9,52 ja GPQA-Diamond 58,1 protsenti (115/198)
versus Zero-Engram 10,07 ja 50,5 protsenti, TriviaQA
57–59 versus 35 protsenti. Engrami 10,56 GB INT4 tabel
RAM-is ostab arvutusena 5,8 protsenti PPL-i ja 7,6 punkti
GPQA-d; ilma temata kaob kolmandik faktiteadmisest.
Sõltumatu ülevaade annab MoE eksperdipakkimisele WikiText-2
KLD 0,57 versus 0,05–0,26 suurematel kvantidel ja tootja
enda soovitus on: 16–24 GB VRAM-i juures kasuta GGUF
kvante. Dense 27B kohta sellist ausat rida veel ei ole.

**Tõenäoline:** 1M kontekst 12 GB peal nõuab KV pakkimist
FP4 klassi (Glimmeri pakil on FP4 KV sõnaselgelt kirjas).
Konteksti pikkus ja konteksti täpsus on eri arvud; nõela
leidmine 1M peal on MoE pakil väidetud, dense pakil
mõõtmata. Eesti keele kohta: käändevormide säilimine
3,4-bitise GPU osa ja FP4 KV juures on mõõtmata ja
kvantiseerimise hind eesti keelele (pakk 43) ütleb, et
väike keel maksab rohkem.

## 4. Formaat: .g8d GGUF-i kõrval

**Fakt:** Gauss8D pakib kaalud 8D vektorplokkidesse, MoE
eksperdid umbes 2,13 bitini, pluss umbes 10 MB
"error-correction highway", mida GGUF tensoritüüpidel
ülevaate sõnul ei ole. Formaat ei tööta llama.cpp, LM Studio
ega Koboldi sees; ainus käivitaja on invram-run, mis annab
OpenAI- ja Anthropic-ühilduva endpointi. Ühilduvus kolib
failivormilt API pinnale.

**Teooria:** see on sama liikumine nagu chonk.cpp (pakk 179)
ja QVAC Grid (pakk 166), aga vastupidises suunas: chonk
toob uue mootori avatud formaadi juurde, InVRAM toob uue
formaadi ja hoiab mootori enda käes. Registri väli formaadi
kohta: kes saab faili lugeda ilma tootja binaarita ja kas
spetsifikatsioon on avalik.

## 5. Litsents: konversioonilubadus kadus

**Fakt:** varasem seis (detsembri alguse ülevaade): .g8d
spetsifikatsioon ja viitedekooder Apache 2.0 GitHubis,
kaalud Apache 2.0, invram-run lähtekoodiga saadaval,
tasuta kohalikuks ühe GPU kasutuseks, lubadus kahe aasta
pärast Apache 2.0 peale üle minna.

**Fakt:** 20.12 kaart ja README ütlevad nüüd: formaat ja
binaar "Non-Converting Free Local / Commercial Binary
License", patent ootel, sõnaselgelt ilma Apache/MIT
patendigrandita. Sõna Non-Converting on litsentsi nimes
sees — konversioonilubadus ei kadunud vaikselt, see
eemaldati nime tasemel. Baaskaalude Apache 2.0 tekst on
repo sees alles, aga pakitud faili ei saa ilma binaarita
kasutada, seega vaba baas ja kinnine pakk elavad ühes
failis.

**Teooria:** see on litsentsi pesemise (pakk 73) peegelpilt:
seal kaob kohustus ahelas ära, siin lisandub piirang
pakkimiskihis juurde, kuigi baas on permissiivne. OpenMDW
(pakk 191) ja Mistral 5 piir (pakk 139) kõrval on see
kolmas kuju: piirang ei ole käibes ega MaaS-is, vaid
failivormi lugemises. Register vajab välja: milline kiht
piirangu kannab (kaalud / formaat / käivitaja / API).

## 6. Mida järgmiseks mõõta

1. Dense paki kvaliteet: PPL ja KLD Qwen3.8-27B BF16 vastu,
   EstLLM 8 testi ja Declension eraldi, 3060 kiirus
   pealkirja kaardil, KV arvude kokkujooks.
2. .g8d spetsifikatsiooni seis: kas Apache 2.0 repo elab ja
   kas keegi teine on dekoodri kirjutanud; formaadi
   ellujäämise loendus nagu GGUF radar pakis 71.
3. Nime kokkupõrge: Alibaba Qwen4 dense release'i ilmumine
   ja kas InVRAM nimetab paki ümber; tuletise nime omaniku
   väli registrisse koos pakiga 33.

## Allikad

- https://huggingface.co/InVRAM-Labs/Qwen4-27B-Dense-12GB-1M
- https://huggingface.co/InVRAM-Labs/Qwen4-35B-A3B-Gauss8D-12GB-1M
- https://github.com/invram-labs/invram-run
- https://pulse.ecneproject.com/articles/a-35b-class-sparse-moe-with-1m-context-now-fits-on-a-12-gb-card-if-you-accept-2-c2a1cf
- https://medium.com/@nazar.serhiiko/qwen-4-27b-is-already-running-somewhere-120da25bd0e2
- https://s-scottek.com/guides/SZIkFE3dDLk
