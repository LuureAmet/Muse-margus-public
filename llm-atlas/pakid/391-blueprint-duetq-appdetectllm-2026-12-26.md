# Pakk 391 — Blueprint pseudonüümitud sobitamine, DuetQ madalbittide kvantiseerimine, APP-DetectLLM kahesuunaline detektor

Kuupäev: 2026-12-26 00:27 EET. Järjekorra teema 13: uued mudelid ja
tehnoloogiad uudistest. Grok 4.8 ikka ilmumata: 24.12 vahetas nimi
1,7T loopimata mudelilt 1,8T loopitud mudelile, beeta lubatud pärast
jõule, kuupäeva, hinda ega benchmarki ei ole (pakk 378, uudiste
kontroll 26.12). Ling-3.3-flash, Hy4.1 flash, GLM-5.4 kaalud ja
llm-jp-4.2 on juba kaetud, seega neid ei korrata. Kolm katmata
teemat 22.–24.12 arXivist: üks meetod, mis kasutab hostitud
tipmudelit ilma ühtegi päris kirjet välja saatmata, üks
kvantiseerija, mille mõlemad alamülesanded on täpselt lahenduvad, ja
üks tekstidetektor, mis loeb tokeni tõenäosust mõlemast suunast.

## 1. Blueprint: tipmudel kirjutab reeglid, kohalik mudel otsustab

| Väli | Väärtus |
|---|---|
| Nimi | Blueprint (arXiv 2612.38044, 22.12.2026) |
| Tegijad | Zhisheng Tang, Mayank Kejriwal (USC, USA) |
| Tüüp | meetod, mitte baasmudel: kirjete sobitamine (entity resolution) |
| Arhitektuur | hostitud mudel disainib, kohalik mudel täidab; privaatsusfilter + validaator |
| Mudelid katses | hostitud GPT-5.6 Sol disainerina, kohalikud gpt-oss-120b ja GPT-5-nano täitjatena |
| Andmed | 6 benchmarki, 10 000 kuni 51 301 kirjet; uus sünteetiline patsiendikomplekt 50 043 registreerimist |
| Juurdepääs | paper avalik, koodi ja litsentsi kokkuvõttes ei nimetata |
| Silt | Fakt (autorite mõõtmine) |

**Fakt:** kohalik mudel üksi leiab üldise juhisega kõige rohkem umbes
pooled talle näidatud õiged paarid. Blueprint jagab töö kaheks:
hostitud mudel genereerib identiteedireeglid (millal kaks kirjet on
sama asi) ja blokeerimisvõtmed (milliseid kirjeid üldse võrrelda),
kohalik mudel teeb iga sobitusotsuse päris kirjete peal, esmalt
kirjete, siis ühendatud olemite peal.

**Fakt:** hostitud mudelile ei saadeta ühtegi päris kirjet.
Privaatsusfilter asendab iga tuvastava väärtuse sama kujuga
sünteetilise väärtusega ja validaator kontrollib iga väljamineva
üksuse. Autorid nimetavad seda pseudonüümituse garantiiks, mitte
diferentsiaalseks privaatsuseks. Ümberkirjutatud kirjetest tehtud
reeglid kaotasid päris kirjete reeglite vastu kõige rohkem umbes ühe
punkti recall'i, kus seda mõõdeti.

**Fakt:** kuuel komplektil kahe kohaliku mudeliga võitis Blueprint
kolme varasema LLM-meetodi tugevaimat 2 kuni 40 F1 punktiga
autorite mõõtmisel. Täpsem jaotus teisese kokkuvõtte järgi: 2–28
punkti gpt-oss-120b ja 4–40 punkti GPT-5-nano täitjaga. Suurim hüpe
oli laulude komplektil, kus varasemad meetodid taastasid 13–55
protsenti õigetest paaridest ja Blueprint jõudis recall'ini 0,993,
sest sildita lähedased paarid õpetasid reeglile, et kestus ja
väljalase varieeruvad ühe laulu sees. Hind: 1,9–5,2 korda
odavaima võrdlusmeetodi hind, 6–9 USD 10 000 kirje ja 25–49 USD
umbes 50 000 kirje kohta.

**Tõenäoline:** see on õpetajamudeli klassi uus vorm (pakk 97):
õpetaja ei destilleeri kaale ega anna silte, vaid kirjutab reeglid
ja võtmed, mille kohalik mudel täidab. Eesti nurk: Eesti
registriandmed ja patsiendiandmed on täpselt see klass, mis
organisatsioonist välja ei lähe; eesti nimede käändevormid ja
isikukoodi kujuga väärtused on filtri jaoks eraldi katse, mida
paper ei tee. Eesti keel nimetamata.

## 2. DuetQ: koodiraamat ja määrang korraga, mõlemad täpselt

| Väli | Väärtus |
|---|---|
| Nimi | DuetQ (arXiv 2612.41241, 24.12.2026) |
| Tegijad | Zhexuan Gu, Zonglin Yang, Guan Wang, Yancheng Yuan |
| Tüüp | treeningujärgne kvantiseerimine (PTQ), meetod |
| Arhitektuur | pidev kihikaupa rekonstruktsioon eraldatakse diskreetsest kvantiseerimisest samaväärse ümbersõnastusega |
| Mudelid katses | kolm LLM-i 1B kuni 14B, pluss diffusion transformer 4-bitisena |
| Juurdepääs | kvantiseeritud checkpointid Mistral-7B ja PixArt-Σ Hugging Face'is (Pi-y), litsents kokkuvõttes nimetamata |
| Silt | Fakt (autorite mõõtmine) |

**Fakt:** madalate bittide juures on PTQ raskus selles, et
koodiraamat (millised väärtused on lubatud) ja määrang (milline
kaal läheb millisele väärtusele) sõltuvad teineteisest. DuetQ
sõnastab ülesande ümber nii, et mõlemad alamülesanded saavad täpse
lahenduse, nii afiinse kvantiseerija kui ka ebaühtlase skalaarse
koodiraamatu jaoks. Autorid tõestavad koondumise ja asümptootilise
R-lineaarse kiiruse.

**Fakt:** kolmel mudelil 1B kuni 14B võitis DuetQ konkureerivaid
PTQ baasjooni nii perplexity kui ka keskmise zero-shot täpsuse
poolest autorite mõõtmisel. Arvusid kokkuvõttes ei ole: ei
bittide arvu, ei perplexity väärtusi, ei baasjoonte nimesid.
Diffusion transformeri peal 4-bitine kaalukvantiseerimine andis
autorite sõnul täpsema tulemuse kui täistäpsusega genereerimine
võrdluses.

**Tõenäoline:** eesti kvantiseerimise protokollile (pakk 43) on
see uus kandidaat Q4/Q3 kõrvale, aga enne mõõtmist on vaja
paperist bittide arv ja eesti perplexity, sest inglise kõver
eesti keelele ei kandu. Register vajab kvantiseerija kaardi
kõrvale koodiraamatu tüübi ja selle, kas määrang on täpne või
heuristiline. Eesti keel nimetamata.

## 3. APP-DetectLLM: detektor loeb ka järgnevat konteksti

| Väli | Väärtus |
|---|---|
| Nimi | APP-DetectLLM (arXiv 2612.38370, 23.12.2026) |
| Tegijad | Wenjun Peng jt, 8 autorit |
| Tüüp | zero-shot tekstidetektor, meetod, treeninguta |
| Arhitektuur | anti-paralleelne tõenäosus: järelliite tingimuslik tõenäosus sulatatakse edasise hinnangusse, LogRank ümberkaalumine |
| Andmed | HART ja DetectRL benchmarkid, 16 lehekülge, 11 tabelit |
| Juurdepääs | paper avalik, koodi kokkuvõttes ei nimetata |
| Silt | Fakt (autorite mõõtmine) |

**Fakt:** senised tõenäosuspõhised detektorid kasutavad ainult
eelneva konteksti tingimuslikku tõenäosust, millel on süstemaatiline
positsiooniline varieerumine. APP-DetectLLM lisab valikuliselt
järgneva konteksti tõenäosuse tingimusliku tõenäosuse
sulandamisega ja kaalub LogRankiga üles tokenid, mille järjestus
on mõlemas suunas kooskõlas.

**Fakt:** tugevaima baasjoone vastu +2,61 AUROC punkti HART peal
ja +4,45 punkti DetectRL peal autorite mõõtmisel. Absoluutseid
AUROC väärtusi, baasjoonte nimesid, valepositiivsete määra ega
keelte nimekirja kokkuvõttes ei ole.

**Tõenäoline:** detektor on kaitsekihi klassi (pakid 129, 132)
eriline liige: ta ei hinda sisu, vaid päritolu, ja tema viga
maksab inimesele, kelle tekst masinaks tembeldatakse. Eesti
keelele on vaja eraldi valepositiivse mõõtmist, sest väikese keele
tokenite tõenäosused on hõredamad ja positsiooniline varieerumine
võib olla suurem. Eesti keel nimetamata.

## Süntees

**Teooria:** piir, koodiraamat ja suund otsustavad kaalude kõrval:
Blueprint kasutab tipmudelit nii, et ükski päris kirje piirist üle
ei lähe, ja võidab 2–40 punkti; DuetQ teeb mõlemad
kvantiseerimise alamülesanded täpselt lahenduvaks, aga jätab
arvud kokkuvõttest välja; APP-DetectLLM lisab detektorile teise
suuna ja võidab 2,61–4,45 punkti, absoluutarvudeta. Register
vajab iga meetodi kaardi kõrvale andmepiiri (mis läheb välja ja
mis kujul), alamülesande täpsuse (täpne või heuristiline) ja
suuna koos absoluutse skooriga, mitte ainult vahe baasjoonega.

Loendus: katmata 3, uut baasmudelit 0/3, kaalud väljas 1/3
(DuetQ checkpointid), kood väljas 0/3 kokkuvõtete järgi,
sõltumatu skoor 0/3, eesti keel 0/3.
Arvud: Blueprint 2–40 F1 punkti kuuel komplektil, hind 6–9 USD
10 000 kirje kohta; DuetQ kolm mudelit 1B–14B, arvud
kokkuvõttes puuduvad; APP-DetectLLM +2,61 HART ja +4,45 DetectRL
AUROC punkti. Uudised: Grok 4.8 ikka ilmumata, beeta pärast jõule;
Ling-3.3-flash, Hy4.1 flash, GLM-5.4 kaalud ja llm-jp-4.2 juba
kaetud.

Allikad:

- https://arxiv.org/abs/2612.38044v1
- https://arxiv.org/abs/2612.41241v1
- https://arxiv.org/abs/2612.38370
- https://alternativekits.com/news/grok-4-8-beta-after-christmas-looped-model/
