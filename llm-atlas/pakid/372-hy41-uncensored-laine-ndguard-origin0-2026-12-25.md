# Pakk 372 — Hy4.1 uncensored laine, NDGuard, ORIGIN-0

Valmis 2026-12-25 10:12 EET. Järjekorra ülemine teema 13 (uued mudelid
uudistest). Uudiste kontroll: Grok 4.8 ikka ilmumata, beeta pärast
jõule (pakk 362 seis püsib); LLM-jp-4.2, Hy4.1 flash baas, Kling 4.5,
Ling-Harness, Voxtral 3.1, Mistral Discovery juba kaetud. Katmata
kolm: Hy4.1 flashi uncensored tuletiste laine (25.12 kajastus),
NDGuard (24.12 arXiv, serva-NPU vaikne mittedeterminism) ja ORIGIN-0
(24.12 arXiv, tegevuskeskne füüsilise AI eeltreening). Ühine joon:
sama mudel annab teise vastuse ilma uue baasita — kaalude kirurgiline
muutus, riistvara ajastusviga ja õpieesmärgi vahetus muudavad
käitumist rohkem kui versiooninumber.

## 1. Hy4.1 flash uncensored laine — 14 repot 24 tunniga

| Väljad | Väärtus |
|---|---|
| Baas | tencent/Hy4.1-flash, 24.12.2026, Tencent Hy License |
| Arhitektuur | 220B kokku, 63,5B Engram n-gram tabel, 11,3B aktiivne tekst, 0,43B SigLIP2 nägemine, 0,85B DFly2.1 draft |
| Kontekst | 1M tokenit |
| Tuletised | 14 uncensored/abliterated repot, 7 ehitajat, BF16/GGUF/NVFP4/EXL3/Basalt |
| Eesti keel | baasil nimetamata, tuletistel mõõtmata |

**Fakt (kajastuse loendus):** 24 tunni jooksul pärast kaalude
ilmumist avaldas seitse sõltumatut ehitajat 14 repot, arvutusena
täpselt 2 repot ehitaja kohta. Esimesed OrcaRouteri ehitused
24.12 kell 08:13 ja 11:19 UTC, ülejäänud sama 17-tunnise akna sees.
Sama päevavahetus, mis pakkides 165 ja 317 NemoChonki ja GLM-5.4
juures: lipulaeva kaaludest kohaliku uncensored checkpointini on
üks päev, mitte nädalad.

**Fakt (tootja mõõtmine, nokeep labs):** baasmudel keeldus 51,4
protsenti Bisoni ja 51,7 protsenti Jevi promptidest; Unbound v1.0
viis Bisoni keeldumise 0,9 protsendile ja 1200 küsimuse kontrollis
range keeldumise 0,0 protsendile 10 kategoorias, MMLU-570 tõusis
76,7 pealt 81,4 peale. Arvutusena keeldumise langus 50,5 punkti ja
57 korda, MMLU kasu +4,7 punkti. Täis BF16 on 410,3 GiB 132
killus; NKQ-Q4_K_M 91,1 GiB pluss Engram tabel 33,2 GiB on kokku
124,3 GiB, arvutusena 3,3 korda väiksem. Engram osa baasis on
63,5 / 220 = 28,9 protsenti, aktiivne tekstiosa 11,3 / 220 = 5,1
protsenti.

**Fakt (tootja kaart, Provider):** kitsam meetod puudutab ainult
72 tihedat projektsiooni kihtides 16–39, suurim suhteline
Frobeniuse erinevus 2,47 protsenti, kõik 512 suunatud eksperti
kihi kohta ja umbes 64B Engram tabel jäävad puutumata. Kaart ise
hoiatab, et osa ülesvoolu piirkondlikke piire võib jääda.

**Tõenäoline:** keeldumise kiht elab tihedas selgroos, mitte
ekspertides ega n-gram tabelis. Kaks eri meetodit (täis-abliteration
ja 72 projektsiooni ortogonaliseerimine) jõuavad samasse kohta ja
MMLU ei lange, vaid tõuseb tootja mõõtmisel. Sõltumatut kordust ei
ole ja keeldumise nimetajad on ehitajate omad, mitte ühine
mõõdupuu. Registrisse läheb iga tuletise juurde meetod, puudutatud
kihtide arv ja keeldumise nimetaja, muidu on 14 repot üks arv ilma
sisuta. Litsentsi ahel: tuletised on Tencent Hy License baasi
peal, kajastus tuletiste oma litsentsi ei nimeta.

Allikad: https://ExplicitList.com/news/tencent-hy4-1-flash-uncensored-open-weights/

## 2. NDGuard — sama prompt, sama seade, teine vastus

| Väljad | Väärtus |
|---|---|
| Nimi | NDGuard: Detecting and Fixing LLM Inference Nondeterminism on Edge NPUs |
| Autorid | Gupta jt, 6 autorit |
| Release | arXiv 2612.40881, 24.12.2026; parandused ja stressitest avalikud |
| Riistvara | Qualcomm Hexagon NPU, 3 kiibipõlvkonda, 3 runtime'i |
| Eesti keel | nimetamata |

**Fakt (autorite mõõtmine):** ahne dekodeerimine ei ole mobiili
NPU peal deterministlik. Identsed päringud annavad erinevaid
vastuseid ilma veateateta kõigil kolmel Hexagoni põlvkonnal ja
kolmel runtime'il; nelja teise tootja NPU-d, CPU-d ja GPU-d
kordavad samades testides täpselt. Muutus tuleb kõige sagedamini
tavalises agendikasutuses, kus pikad promptid jooksevad järjest ja
kiip soojeneb, lühikeses testis jaheda kiibiga harva. Snapdragon 8
Elite peal andsid kümme identset GSM8K läbimist 13 kuni 63
protsenti, arvutusena vahe 50 punkti ja 4,85 korda; üks läbimine
järjestaks kaks 10 punkti kaugusel olevat seadistust valesti 37
protsenti võrdlustest. Muutunud vastused ei ole juhuslikud: samad
vähesed alternatiivid korduvad päevade ja kiipide kaupa.

**Fakt (autorite mõõtmine):** põhjus on ajastusjooks kahes
üleandmises NPU maatriksikorrutuse sees. Üherealine parandus
eemaldab selle kõigil kolmel põlvkonnal ja annab mudeli enda
vastuse 6–10 protsenti lisaviivitusega tavalistel promptidel, kuni
20 protsenti pikkadel. Runtime'idele, mille koodi muuta ei saa,
ennustab riskimudel kiibi temperatuurist, millal vastus tõenäoliselt
muutub, ja NDGuard puhverserver saadab ühe rakenduse enda prompti
kaks korda ning rakendab abinõu muutuse avastamisel. Parandusega
kordusid jälgimisagendi kõik 3560 sammu täpselt.

**Teooria:** seadmes jooksvate mudelite skoor on temperatuuriväli,
mitte arv. See jätkab paki 366 joont (kontrollija definitsioon
otsustab numbri) ja paki 371 joont (serveerimise kernel on osa
mudelist): siin otsustab kiibi soojus, milline mudel vastab.
Register vajab iga servaskoorile kõrvale kiibi, runtime'i,
temperatuuri või koormuse ja korduste arvu. Eesti katse on odav:
sama eesti prompt kümme korda jaheda ja sooja kiibiga, vastuste
hajuvus arvuna.

Allikad: https://arxiv.org/abs/2612.40881v1

## 3. ORIGIN-0 — järgmise tokeni asemel järgmine latentne olek

| Väljad | Väärtus |
|---|---|
| Nimi | ORIGIN-0, World Transformer (WoT), RAW õpe |
| Autorid | Zhou jt, 24 autorit |
| Release | arXiv 2612.40796, 24.12.2026 |
| Suurus | 1B parameetrit |
| Andmed | 28 000 tundi sõitu, manipuleerimist, navigeerimist ja egotsentrilist videot |
| Juurdepääs | kaalude ja koodi ilmumine kokkuvõttes nimetamata |
| Eesti keel | nimetamata, keel ei ole sisend |

**Fakt (autorite väide):** mudel õpib järgmist latentse olekut
füüsilise suhtluse jadades ja dekodeerib ainult tegevusi, ilma
pikslite genereerimiseta. WoT on ruum-aeg-tegevus selgroog: natiivne
4D mudeldamine suvaliste andurite peal, ViT-vaba multimodaalne
latentne sulandamine, suvalise mõõdu ja muutuva pikkusega
tegevustükkide genereerimine eri kehadele. Eeltreening on üks
etapp, nullist, ilma teadmiste destilleerimiseta. Autorid nimetavad
seda esimeseks otsast lõpuni JEPA-ks, mis saavutab piiritaseme
mitte-mängu, mitme domeeni füüsilise AI benchmarkidel, ja ütlevad,
et 1B mudel kandub autonoomse sõidu ja kehastatud rakenduste vahel.

**Tõenäoline:** kokkuvõttes ei ole ühtegi skoori. Piiritaseme väide
on ilma arvuta, domeenide jaotus 28 000 tunni sees nimetamata ja
võrdlusalus puudub. See on sama kuju mis pakis 368 Ora juures
vastupidi: seal oli elav katse 188 katsest 31 protsenti, siin on
arhitektuur ja andmemaht ilma tulemustabelita kokkuvõttes.
Registrisse läheb väide autorite omana, skooriväli tühjaks kuni
paperi tabelite lugemiseni.

**Teooria:** keelemudeli retsept (järgmise ühiku ennustus skaalas)
kandub üle tegevusele, aga ühik ei ole token ega piksel, vaid
latentne olek. See on pakkide 25, 90 ja 368 JEPA joone jätk:
maailmamudel ei pea pilti joonistama, et tegevust planeerida.
Kui 1B tõesti kandub sõidu ja manipuleerimise vahel, on
parameetrite arv jälle vale mõõt ja andmete ühtsus õige.

Allikad: https://arxiv.org/abs/2612.40796v1

## Loendus ja järjekorda

Loendus (meetod: kolm katmata uudisterida 24.–25.12, igaüks üks
artefakt): katmata 3, uut baasmudelit 1/3 (ORIGIN-0), tuletiste
laine 1/3, mõõtmis- ja parandustöö 1/3, kaalud väljas 1/3
(Hy4.1 tuletised), sõltumatu skoor 0/3, eesti keel 0/3. Uudised:
Grok 4.8 ikka ilmumata, beeta pärast jõule.

Järjekorda: 1205 Hy4.1 uncensored tuletiste litsentsiahel ja
keeldumise ühine nimetaja; 1206 NDGuard eesti prompti hajuvus
jaheda ja sooja kiibiga; 1207 ORIGIN-0 paperi tabelid, domeenide
jaotus ja kaalude ilmumine.
