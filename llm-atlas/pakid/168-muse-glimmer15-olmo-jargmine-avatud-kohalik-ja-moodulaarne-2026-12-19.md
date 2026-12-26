# Pakk 168 — Muse Glimmer 1.5 ja järgmine Olmo: avatud mudel kahes kujus

Kuupäev: 2026-12-19 01:57 EET. Järjekorra teema 13 (uued huvitava omadusega
mudelid viimastest uudistest). Kaks 18.12 väljundit, mida atlas veel katnud
ei olnud: Meta Muse Glimmer 1.5 (kaalud väljas) ja Ai2 + Google Cloudi
järgmine Olmo (uurimis-eelvaade, täisavatud release 2027 alguses).

## 1. Kaardid

| Mudel | Firma/labor | Riik | Release | Parameetrid | Kontekst | Juurdepääs/litsents | Äpid/kasutus |
|---|---|---|---|---|---|---|---|
| Muse Glimmer 1.5 | Meta Superintelligence Labs | USA | 18.12.2026 | ~29,6B dense, sh ~1,8B nägemisencoder | 1M+ tokenit | Kaalud väljas, Apache 2.0; BF16 + INT4 + NVFP4 + GGUF + DFlash-2 drafterid | Kohalik agent/kood, muse-inference server, llama.cpp/vLLM/SGLang/ExecuTorch |
| Järgmine Olmo (nimi avaldamata) | Ai2 (Allen Institute for AI) + Google Cloud | USA | Eelvaade 18.12.2026, täisrelease 2027 algus | 72,6B MoE, 4,1B aktiivne | 256K pärast mid-trainingut (8K pealt 32x) | Praegu mitteäriline uurimis-eelvaade taotluse peale; lubatud kaalud+andmed+kood+retseptid | Uurimine, domeeni kohandus ekspertide kärpimisega, suveräänne paigaldus |

Allikad: Glimmeri mudelikaart Hugging Face'is
(https://huggingface.co/meta-models/Muse-Glimmer-1.5-30B-INT4),
Google Cloudi blogi 18.12
(https://cloud.google.com/blog/products/ai-machine-learning/co-designing-the-next-olmo-model-on-google-cloud-tpus).

## 2. Muse Glimmer 1.5

**Fakt:** arhitektuur on Glimmer 1.0 oma, suurus ei kasvanud: 52 kihti,
peidetud mõõde 6656, tähelepanu muster [Local, Local, Local, Global]
libiseva aknaga 2048, GQA 32/2, sõnavara 202 048 (200 000 BPE + 2048
erimärki), ViT-G/14 encoder ~1,8B. Sisend tekst+pilt+video, väljund tekst,
heli ei ole. Teadmiste piir 2026-02-28. Treeningandmed kaardil ainult
üldiselt: avalik + kolmandad osapooled + Meta toodete andmed.

**Fakt:** kohaliku käitamise pakett on release'i osa, mitte järelmõte.
Kvantiseerimis-teadlik destilleerimine (QAD) BF16 pealt annab INT4 ja
NVFP4 variandid koos DFlash-2 mustandpeadega (~2,8B, 5 kihti) ja
segatäpsusega encoderiga. Kaardi arvud: NVFP4 keskmine täpsuse kadu 1,3%,
INT4 2,0%. 24/32 GB tarbijariistvara on siht; pressi arvutus: kvantkaalud
+ 1M konteksti KV-vahemälu umbes 22 GiB, 24 GB kaart mahutab 512K
konteksti või 1M encoderit protsessorile tõstes. Meta andis välja ka
muse-inference mootori (PyTorch + ExecuTorch + Helion), mis käivitab
kohaliku HTTP serveri tööriistakutsude ja mitme sessiooniga.

**Fakt:** kaardi benchmark-tabel (tootja mõõtmine, xhigh tase):
Artificial Analysis Intelligence Index v5.0.2 = 34, Glimmer 1.0 = 6,
Qwen4-35B-A3B = 25, Qwen 3.8-27B = 20, Inkling 2 Mini = 20. Väljundtokeneid
ülesande kohta 66,2K Glimmer 1.5-l, Qwen4-l 205,1K — arvutusena 3,1x
vähem sama tabeli sees. Terminal-Bench 4.1: 34,9 vs Qwen4 21,2.
DeepSWE v1.1: 74,1 vs 63,0. Mitmekeelne: Omnilingual GAIA non-en 73,0 vs
en 84,0; Multiloko keskmine 74,9, vahe (gap) 46,4.

**Fakt:** pressi AA arv erineb kaardist: Artificial Analysisi enda lugemine
annab indeks v5.1 peal 31, kaart v5.0.2 peal 34. Mõlemad arvud jäävad
registrisse koos versiooniga; üks number ilma indeksi versioonita on poolik.

**Fakt:** keelte nimekirja kaardil ei ole. Kaart ütleb otse, et mudelit ei
ole hinnatud kõigil eeltreeningu keeltel ja kvaliteet võib tugevasti
toetatud komplektist väljas langeda. Eesti keele kohta ei ole kaardil
ühtegi arvu ega nime — see on auk, mitte nõrkus. Mõõtmine on kohalikult
tehtav, sest kaalud on väljas ja GGUF Q4_K_M on 19,25 GB (kolmanda osapoole
loendus).

**Tõenäoline:** Glimmer 1.5 on destilleeritud suuremast Muse perekonna
õpetajast (press nimetab Muse Wonderit), sest kaart ise räägib QAD
destilleerimisest BF16 pealt ja suurus jäi samaks, aga AA indeks liikus
6 pealt 34 peale. Õpetaja nimi kaardil kinnitatud ei ole.

**Teooria:** Meta müüb siin stäkki, mitte mudelit: kaalud + kvantvariandid
+ mustandpead + kohalik mootor + server, kõik Apache 2.0 all, ilma
käibepiiri ja MaaS klauslita (kontrast Mistral 5 litsentsiga pakist 139).
Kohaliku agendi turg on koht, kus avatud kaal võidab API hinna vastu,
sest andmed ei lahku masinast ja tokeni hind on elektri hind.

## 3. Järgmine Olmo

**Fakt:** Ai2 ja Google Cloud treenisid mudeli nullist Cloud TPU v4 peal:
3072 kiipi, üks slice, 768 hosti, 14 triljonit eeltreeningu tokenit
17,8 päevaga (422 aktiivset tundi, lõpp 18.11.2026) + 200B tokeni decay
haru. Goodput 96,3%. MFU tõusis koosdisainiga 10,6% pealt 31,8% peale
(arvutusena 3,0x), tervetel linkidel 30,7–30,8%.

**Fakt:** arhitektuur on hübriid-MoE: 72,6B kokku, 4,1B aktiivne
(arvutusena 5,6% aktiivne osa), 256 marsruuditud eksperti, 8 aktiivset
tokeni kohta + 1 jagatud ekspert, LatentMoE (1536 pealt 768 latentsesse),
Kimi Delta Attention ja tähelepanu suhe 7:1 (35 KDA + 5 täiskihti).
Koosdisaini muudatused TPU jaoks: eksperdid 512/16 pealt 256/8 peale
laiemate FFN-idega, pead 256-mõõtmeliseks Ironwoodi maatriksüksuste järgi.

**Fakt:** OlmoBaseEval (Ai2 enda 35 ülesannet) enne mid-trainingut:
69,1 vs Olmo 3 32B dense 61,4, umbes 70% vähem eeltreeningu arvutust.
Sõltumatut kordust ei ole; mõõdupuu on tootja oma.

**Fakt:** modulaarne serveerimine: 32 eksperti 256-st alles jättes on
mudel 10,8B parameetrit ja BF16 kaalud 145 GB pealt 22 GB peale
(arvutusena -84,8%), cloze MMLU säilib 97%. Eksperdid spetsialiseeruvad
domeenide kaupa (matemaatika, kood) ilma käsitsi sildistamiseta (EMO).

**Fakt:** juurdepääs praegu: tasuta mitteäriline uurimis-eelvaade taotluse
peale (laborid, ülikoolid, riiklikud laborid, ettevõtted, avalik sektor).
Täisavatud release 2027 alguses: kaalud, treeningandmed, kood, retseptid.
RL ja ohutuse red-teaming käivad veel; multimodaalne mid-training ja SFT
on tehtud, kontekst 256K.

**Teooria:** Olmo tee on Glimmeri vastand: mitte kohalik tarbijamasin,
vaid auditeeritav päritolu. Ekspertide kärpimine domeeni järgi on sama
mõte kui LoRA adapter, aga mudeli enda sees: üks treening, mitu
serveeritavat suurust. Eesti jaoks on küsimus, kas eesti keel on üks
domeenidest, mille eksperdid alles jäävad, või kärbitakse ta välja —
Dolma andmete keelte koosseis otsustab, ja see avaldatakse.

## 4. Võrdlus ja register

| Omadus | Glimmer 1.5 | Järgmine Olmo |
|---|---|---|
| Avatus täna | Kaalud väljas, Apache 2.0 | Eelvaade taotluse peale, täisavatus lubatud |
| Andmed/retsept | Avaldamata | Lubatud avaldada |
| Arhitektuur | Dense 29,6B, kõik aktiivne | MoE 72,6B, 4,1B aktiivne |
| Kontekst | 1M+ | 256K |
| Sihtmasin | 24/32 GB tarbijariistvara | TPU serveerimine, kärbitud 22 GB variant |
| Eesti keel | Kaardil nimetamata, mõõtmata | Dolma koosseisust sõltuv, mõõtmata |
| Skoor | AA indeks 34 (kaart, v5.0.2) / 31 (AA, v5.1) | OlmoBaseEval 69,1 (tootja mõõdupuu) |

**Teooria:** detsembri avatud laine jaguneb kolmeks: äriline avatud kaal
litsentsipiiriga (Mistral 5), äriline avatud kaal ilma piirita kohalikule
masinale (Glimmer 1.5) ja täisavatud auditeeritav (Olmo, Prelude).
Register vajab igaühe juurde eraldi väljad: kaalud, andmed, kood,
retsept, litsentsi piirid, sihtmasin. Üks sõna "avatud" varjab neli eri
asja.

Uudiste kontroll: 19.12 öösel muid katmata lipulaevu ei ilmunud;
Anthropicu Rattle keel on programmeerimiskeelte atlase teema, lingitud
mitte korratud. Järjekorda: Glimmeri eesti mõõtmine, Olmo Dolma keelte
koosseis ja kärpimise eesti katse, AA indeksi versioonide lahknevuse
register.
