# Pakk 98 — BERT keelti uuesti 2026: EstBERT, kaks EstRoBERTat, HPLT parv, mmBERT ja InDIM retsept

Kuupäev: 2026-12-16 21:27 EET run. Teema järjekorrast nr 79 (pakist 27):
keelespetsiifiliste encoderite loendus meetodiga, EstBERT/EstRoBERTa
hooldus ja kasutus täna. Uudiste kontroll 15.–16.12.2026 sees.

## Lühidalt

**Fakt:** Encoder ei surnud. Ta muutus kolmeks asjaks korraga:
(1) vana keelespetsiifiline baas, mille peal elavad uued ülesandemudelid
(Eesti: Est-RoBERTa peal 2026. aasta ajalooliste protokollide NER ja
tsitaadiväljavõte); (2) üks hiiglaslik mitmekeelne encoder, mis neelab
1833 keelt ühte mudelisse (mmBERT, 2025); (3) sellest hiiglasest
lõigatud väike keele- või piirkonnamudel (InDIM-small, 15.12.2026,
32M, mmBERT-small pealt alustatud). Kolmas vorm on uus ja see on
eesti keele jaoks kõige olulisem leid selles pakis.

**Fakt:** Nimega "EstRoBERTa" on kaks eri mudelit. EMBEDDIA
est-roberta (2021, nullist treenitud, umbes 110M, 40 000 sõnavara,
2,51 miljardit tokenit) ja tartuNLP/EstRoBERTa (2025, kaardi järgi
XLM-RoBERTa base pealt fine-tune'itud, kaart peaaegu tühi). Sama nimi,
teine mudel — sama muster nagu pakis 33, aga siin mõlemad avalikud ja
kõrvuti. Registris peab nimi olema koos omanikuga, muidu loendus ja
päritolu lähevad sassi.

**Teooria:** Eesti encoderi küsimus 2026 ei ole enam "kas treenida
oma BERT". Küsimus on, milline kolmest teest annab eesti ülesannetel
parima tulemuse CPU hinna kohta: vana oma baas (EstBERT/Est-RoBERTa),
HPLT parvemudel (üks 50+ keele seast, sama retsept) või mmBERT-small
pealt lõigatud ja eesti tokenizeriga jätkutreenitud väikemudel
InDIM retsepti järgi. Seda võrdlust ühe protokolliga ei ole keegi
avalikult teinud. Protokoll on paki lõpus.

## 1. Loendus meetodiga: mitu keelespetsiifilist BERTi on?

Üks arv ei ole olemas. On kihid ja iga kiht loendab eri asja.

| Kiht | Arv | Meetod | Kuupäev/allikas |
|---|---|---|---|
| Kirjanduse ülevaade | 30 mudelit, 18 keelt | Nozza jt kogusid avaldatud keelespetsiifilised BERTid ja võrdlesid mBERTiga 29 ülesandel | 2020 |
| Automaatne parv WikiBERT | 42 uut mudelit | TurkuNLP toru: Wikipedia tekstist üks mudel keele kohta, avatud litsentsid | 2020 |
| HPLT v1.2 parv | 75 keelt | Üks monolinguaalne LTG-BERT iga HPLT 1.2 keele kohta, sama retsept | 2024 |
| HPLT v2.0 parv | üle 50 keele 191-st | Sama, teine release; eesti mudel sees | 2025 |
| EuroBERT | 15 keelt ühes perekonnas | 210M/610M/2,1B, 5T tokenit, Apache 2.0; eesti keelt nimekirjas ei ole | 2025-03 |
| mmBERT | 1833 keelt ühes mudelis | 3T tokenit, keeled lisatakse faasiti 60 → 110 → 1833 | 2025-09 |
| ModernBERT | 1 keel (inglise + kood) | 149M/395M, 2T tokenit, kontekst 8192, Apache 2.0 | 2024-12 |

**Fakt:** Loenduse suund on selge. 2020 loendati mudeleid keele
kaupa (30 mudelit / 18 keelt). 2024–2025 loendatakse keeli mudeli
kaupa (75 keelt parves, 1833 keelt ühes mudelis). Mudelite arv
kasvab parvedena, mitte üksikute kangelastena. HPLT üksinda tegi
75 keelemudelit ühe retseptiga; see on rohkem kui kogu 2020.
kirjanduse ülevaade kokku.

**Fakt:** EuroBERT on Euroopa nimi ilma eesti keeleta. 15 keelt on
inglise, prantsuse, saksa, hispaania, hiina, itaalia, vene, poola,
portugali, jaapani, vietnami, hollandi, araabia, türgi ja hindi.
Kaheksa Euroopa keelt, seitse maailmakeelt, ühtegi Balti keelt.
Nimi lubab rohkem, kui nimekiri annab — sama register nagu pakis 59
keelte nimekirja ja mõõdetud numbri vahe.

**Tõenäoline:** mmBERT 1833 keele seas on ka eesti keel, sest
loendisse võeti üle 1700 väikese ressursiga keele decay-faasist ja
eesti keel on sellistes kogudes tavaliselt sees. Aga selles runis ei
õnnestunud keelte nimekirjast eesti rida algallikast kinnitada.
Pakist 74 on sama kontroll juba järjekorras. Kuni rida on nähtud,
on eesti keel mmBERTis Tõenäoline, mitte Fakt.

Allikad:
https://ar5iv.labs.arxiv.org/abs/2006.01538
https://arxiv.org/html/2509.06888
https://ar5iv.labs.arxiv.org/html/2503.05500
https://hplt-project.org/HPLT_D4_1___First_language_models_trained.pdf?_rsc=Blg_VViWC6BKlZMm

## 2. Eesti encoderid täna: vähemalt viis baasi, üks nimi topelt

| Mudel | Omanik, riik | Aasta | Parameetrid | Sõnavara | Juurdepääs | Staatus 2026-12 |
|---|---|---|---|---|---|---|
| EstBERT | Tartu Ülikool / tartuNLP, Eesti | 2020–2021 | umbes 124M (pakk 27) | 50k | CC BY 4.0, kaalud avalikud | Baas vana, tuletised elavad |
| Est-RoBERTa (EMBEDDIA) | EMBEDDIA / Ljubljana, Sloveenia-Eesti | 2021 | umbes 110M, 12 kihti | 40k SentencePiece | CC BY 4.0 | Aktiivne baas 2026 ülesannetele |
| EstRoBERTa (tartuNLP) | tartuNLP, Eesti | 2025 | kaardil puudub; baas XLM-R base | kaardil puudub | CC BY 4.0 | Kaart peaaegu tühi, andmed puuduvad |
| HPLT BERT 2.0 est | HPLT projekt, EL | 2025 | BERT-base suurus, 12 kihti, hidden 768 | 32 768, oma tokenizer | kaalud avalikud, custom code | Parve liige, 10 vahe-checkpointi |
| HPLT GPT-BERT 3.0 ekk | HPLT projekt, EL | 2025–2026 | 24 kihti, hidden 640, parameetrid kaardil puuduvad | 32 768 | kaalud avalikud, custom code | Kahesuunaline + genereerimine |

**Fakt:** EstBERT treeniti Eesti Rahvuskorpuse 2017 peal: pärast
puhastust 3,3 miljonit dokumenti, 75,7 miljonit lauset, 1154
miljonit sõna. Arhitektuur on BERT-base, järjestuse pikkus 128 ja
512. Mitmekeelsete vastu võitis EstBERT seitmest ülesandest viis:
UPOS 97,89, XPOS 98,40, morfoloogia 96,93 (512 pikkusel). NER F1
89,39 (128) ja 89,04 (512).
Allikad: https://aclanthology.org/2021.nodalida-main.2.pdf ja
https://huggingface.co/tartuNLP/EstBERT/blob/main/README.md

**Fakt:** EMBEDDIA Est-RoBERTa treeniti suuremal korpusel: 2,51
miljardit tokenit, enamasti Ekspress Meedia uudised, umbes 40
epohhi. See on 2,51 / 1,154 = 2,17 korda rohkem eesti teksti kui
EstBERTil, kuigi ühikud erinevad (tokenid versus sõnad), nii et
täpne kordaja on ligikaudne. Sõnavara on väiksem: 40k versus 50k.
Baltikumi võrdluses sai Est-RoBERTa eesti NER macro F1 0,928 ja
POS 0,977, parim eesti tulemus selles tabelis. XLM-R eesti NER oli
samal mõõtmisel 0,907. Erinevus on 0,021 ehk 2,1 punkti oma keele
kasuks.
Allikad: https://arxiv.org/pdf/2112.10553 ja
http://embeddia.eu/wp-content/uploads/EMBEDDIA-D110-FinalEmbeddingsEvaluation-T15-submitted.pdf

**Fakt:** tartuNLP/EstRoBERTa kaart (2025, autor Kairit Sirts,
DOI 10.57967/hf/7046) ütleb ainult kolm asja: keel eesti, litsents
CC BY 4.0, fine-tune'itud XLM-RoBERTa base pealt. Kõik muu väljad
on "More Information Needed": treeningandmed, tulemused, kasutus,
piirangud. Kaalud on olemas, kaart ei ütle, millega need tehti.
See on atlase registris poolik kaart, nagu nimetu õpetajaga mudel
pakis 97.
Allikas: https://huggingface.co/tartuNLP/EstRoBERTa

**Tõenäoline:** tartuNLP EstRoBERTa on XLM-R jätkutreening eesti
tekstidel, mitte nullist treening. Põhjendus: kaardi väli
"Finetuned from model: XLM-RoBERTa base" ja aasta 2025, kui
nullist BERTi treenimine ei ole enam TartuNLP peatee (EstLLM on
CPT tee). Aga andmesegu ja sammud on avaldamata, nii et see jääb
Tõenäoliseks.

**Fakt:** HPLT tegi eesti keelele kaks uut baasi ilma eesti
tiimita. BERT 2.0 est on LTG-BERT, oma tokenizeriga, 32 768
sõnavaraga, 10 vahe-checkpointiga iga 3125 sammu järel. GPT-BERT
3.0 ekk on hübriid: 24 kihti, hidden 640, töötab kahesuunaliselt
encoderina ja ühesuunaliselt generaatorina. Mõlemad vajavad
custom code'i (trust_remote_code), mis on registris oma väli:
kaalud avalikud, aga käivitamine nõuab võõra koodi usaldamist.
Allikad: https://huggingface.co/HPLT/hplt_bert_base_2_0_est-Latn
ja https://huggingface.co/HPLT/hplt_gpt_bert_base_3_0_ekk_Latn

## 3. Hooldus ja kasutus täna: baas vana, tuletised uued

**Fakt:** Kõige värskem eesti encoderi tegevus ei ole uus baas,
vaid vana baasi uued ülesanded. tartuNLP avaldas 2026 Tartu
linnavolikogu protokollide (1918–1940) mudelid Est-RoBERTa peal:
NER kuue tüübiga (ORG, PER, LOC, MONEY, POSITION, LAW) ja
kõneleja/tsitaadi väljavõte (B-SPEAKER, B-DIRECT, B-INDIRECT).
Tsitaadimudeli changelog: loodud 2026-06-18, tokenizer parandatud
2026-09-08 transformers 5.x jaoks, README inglise keelde ja
üleslaadimine 2026-09-09. Projekt on EKKD-TA10, rahastaja
"Eesti keel ja kultuur digiajastul".
Allikad:
https://huggingface.co/tartuNLP/est-roberta-hist-quote-extract-for-tccp
ja https://huggingface.co/tartuNLP/est-roberta-hist-ner-for-tccp

**Fakt:** Sama muster morfoloogias: est-roberta-vm-morph-tagging
v2 ja homonym-tagging on safetensors vormis, tokenizeri konfig
parandatud transformers V5 jaoks. EstBERT tuletised (NER v2 F1
0,7678, Rubric täpsus 0,8329, sentiment, UPOS/XPOS) on vanemad,
osa ikka pickle vormis, osa safetensors boti lisatud.
Hooldus tähendab 2026 praktikas kolme asja: safetensors,
tokenizeri konfigi parandus uue transformersi jaoks ja README.
Kaalud ei muutu.
Allikad:
https://huggingface.co/tartuNLP/est-roberta-vm-morph-tagging/tree/main
ja https://huggingface.co/tartuNLP/EstBERT_NER_v2

**Fakt:** Encoderi kasutus ei ole globaalselt kokku kuivanud.
Teisejärgulise kataloogi loendus 2026-12-01 seisuga (513
klassifitseerimismudelit, top 150 allalaadimiste järgi):
bert-base-uncased 33,22M allalaadimist 30 päevaga, xlm-roberta-base
7,88M, ModernBERT-base 2,74M, bert-large-portuguese-cased 873,7k,
bert-base-spanish 418,4k. Keelespetsiifilised vanad baasid
(portugali, hispaania) on ikka topis. See on kataloogi loendus,
mitte HF ametlik statistika, ja allalaadimine ei ole kasutus
tootmises. Aga suurusjärk näitab: encoder on taristu, mitte
mälestus.
Allikas:
https://hackernoon.com/bert-base-still-pulls-33m-downloads-a-month-top-150-text-classification-models-ranked

## 4. Uudis 15.–16.12: InDIM-small, lõikamise retsept

**Fakt:** 15.12.2026 ilmus arXivis InDIM-small: 32M encoder 12
India keelele ja inglise keelele, autorid Sudalai Rajkumar ja
Sairaam Varadarajan, firma CobuildX AI. Retsept: alusta
mmBERT-small (140M) pealt, pane oma 128k Unigram tokenizer
(põliskiri, romaniseeritud ja koodisegatud tekst), faktoriseeritud
128-mõõtmeline embedding hoiab suure sõnavara odavana,
jätkutreena India tekstidel. Tulemus tootja mõõtmisel: 15
benchmarkil mitte kunagi selgelt halvem kui 140M vanem, selgelt
parem intent, slot filling ja üks PII test; CPU peal 2,7 korda
kiirem; int8 kvantiseerimine ei riku täpsust, erinevalt 278M
IndicBERT v2-st. Avaldatud Apache 2.0: mudel, tokenizer, ONNX,
neli ülesandemudelit.
Allikas: https://arxiv.org/abs/2612.23664v1

**Fakt:** Arvutus: 32M / 140M = 22,9% vanema suurusest. Kiirus
2,7 korda CPU peal. Intent testil (MASSIVE, 7 keelt) 85,2 versus
vanema 84,2, üks punkt väiksema mudeliga. Kaardi ja paberi arvud
erinevad veidi (11/14 versus 12/15 võitu), sest testide komplekt
on erinev; mõlemad on tootja mõõtmised, sõltumatut kordust ei ole.

**Fakt:** InDIM paber leiab ka lõikamise vea: vanemalt päritud
aktivatsiooni outlier kasvab jätkutreeningul, kuni fp16 voolab üle
ja int8 inferents saab kahjustada. Parandus: weight decay,
residual cap ja MLP sisendi karistus decay-faasist, kadu ei kasva.
See on täpselt selline viga, mis eesti lõikamisel samuti ette
tuleks ja mida ilma mõõtmiseta ei näe.

**Teooria:** InDIM retsept on eesti encoderi odavaim uus tee.
mmBERT-small on juba treenitud 3T tokenil ja 1833 keelel;
eesti variant vajaks oma tokenizerit (käändevormid, liitsõnad),
faktoriseeritud embeddingut ja jätkutreeningut eesti korpusel,
mitte nullist treeningut. Hind on üks jätkutreening, mitte
eeltreening. Risk on sama outlier ja see, kas eesti keel oli
mmBERT decay-faasis päriselt sees (vt osa 1, kinnitamata).

**Fakt:** Muu 16.12 uudis: uut lipulaeva ei ilmunud; encoderi
uudis on InDIM ja Param 2 Embedding (pakis 79 järjekorras juba
olemas, teema 252). Alibaba Megatron-BERT 1,3B test-upload
Modelers.cn peal on tühi kaart ja litsents "other" — see on
peegli/testi muster, mitte release. Registrisse kaart alles siis,
kui kaart täitub.

## 5. Mida see tähendab registrile ja eesti mõõtmisele

**Teooria:** Encoderi kaardile on vaja neli uut välja, mida
praeguses skeemis ei ole: (1) baasi omanik koos nimega
(EstRoBERTa topelt); (2) parve liige või üksikmudel (HPLT 75
versus EstBERT üksik); (3) lõikamise päritolu (millest
initialiseeritud, kas tokenizer vahetatud, outlier kontrollitud);
(4) hoolduse vorm (safetensors/pickle, transformers versioon,
viimane tokenizeri parandus). Ilma nende väljadeta näeb 2021 baas
ja 2026 tuletis registris ühesugused välja, kuigi üks on surnud
ja teine elab.

**Fakt:** Eesti baaside võrdlus ühe protokolliga puudub.
Olemasolevad arvud on eri aastatest, eri testidest ja eri
ühikutest: EstBERT NER F1 89,39 (oma test), Est-RoBERTa NER macro
F1 0,928 (Baltikumi test), tartuNLP EstRoBERTa arv puudub, HPLT
eesti arv on parve raportis, mmBERT eesti arv puudub. Neid ei saa
üheks tabeliks panna ilma uuesti mõõtmata.

### Protokoll: eesti encoder üks mõõtmine

Kandidaadid (7 + 1 kontroll): EstBERT, EMBEDDIA est-roberta,
tartuNLP EstRoBERTa, HPLT BERT 2.0 est, HPLT GPT-BERT 3.0 ekk
(encoder režiim), mmBERT-small, mmBERT-base, kontrolliks
EuroBERT-210m (eesti keelt treeningus ei ole).

Ülesanded samadel jaotustel: UPOS/XPOS/morfoloogia, NER,
rubriik, sentiment, lemmatiseerimine. Iga mudel fine-tune'itakse
sama eelarvega (sama epohhide arv, sama seemnete arv 3).
Mõõdetakse: F1/täpsus ülesande kaupa, tokenizeri hind
(tokenit sõna kohta samal tekstil), CPU kiirus (lauset sekundis,
üks tuum), mudeli faili suurus, kontekstipiir (512 versus 8192)
pika dokumendi plokis. Hind: üks GPU-päev fine-tune'idele,
CPU mõõtmine eraldi. Tulemus ühes tabelis, Declension-stiilis
morfoloogia eraldi real, mitte keskmise sees.

## Kuumad leiud

1. **Fakt:** Kaks EstRoBERTat: EMBEDDIA 2021 nullist (110M, 2,51B
tokenit, NER 0,928) ja tartuNLP 2025 XLM-R pealt (kaart tühi).
Nimi ilma omanikuta on registris viga.
2. **Fakt:** Eesti encoder elab tuletistes: 2026 ajalooliste
protokollide NER/tsitaadimudelid ja morph v2, hooldus on
safetensors + tokenizeri parandus transformers 5 jaoks.
3. **Fakt:** Loendus pöördus: 2020 oli 30 mudelit 18 keelele,
2025 on 1833 keelt ühes mudelis (mmBERT) ja 75 keelt ühes
parves (HPLT). EuroBERT 15 keele seas eesti keelt ei ole.
4. **Fakt:** InDIM-small 15.12.2026: 32M lõigatud mmBERT-small
pealt, 22,9% suurusest, 2,7 korda kiirem CPU peal, Apache 2.0,
outlier viga leitud ja parandatud.
5. **Teooria:** Eesti odavaim uus encoder on mmBERT lõikamine
oma tokenizeriga, mitte nullist BERT. Enne seda tuleb kinnitada
eesti keel mmBERT 1833 nimekirjas ja mõõta seitse baasi ühe
protokolliga.

## Allikad

- https://aclanthology.org/2021.nodalida-main.2.pdf
- https://huggingface.co/tartuNLP/EstBERT/blob/main/README.md
- https://arxiv.org/pdf/2112.10553
- http://embeddia.eu/wp-content/uploads/EMBEDDIA-D110-FinalEmbeddingsEvaluation-T15-submitted.pdf
- https://huggingface.co/EMBEDDIA/est-roberta/tree/main
- https://huggingface.co/tartuNLP/EstRoBERTa
- https://huggingface.co/tartuNLP/est-roberta-hist-quote-extract-for-tccp
- https://huggingface.co/tartuNLP/est-roberta-hist-ner-for-tccp
- https://huggingface.co/tartuNLP/est-roberta-vm-morph-tagging/tree/main
- https://huggingface.co/HPLT/hplt_bert_base_2_0_est-Latn
- https://huggingface.co/HPLT/hplt_gpt_bert_base_3_0_ekk_Latn
- https://hplt-project.org/HPLT_D4_1___First_language_models_trained.pdf?_rsc=Blg_VViWC6BKlZMm
- https://arxiv.org/html/2509.06888
- https://ar5iv.labs.arxiv.org/html/2503.05500
- https://arxiv.org/abs/2612.23664v1
- https://ar5iv.labs.arxiv.org/abs/2006.01538
- https://hackernoon.com/bert-base-still-pulls-33m-downloads-a-month-top-150-text-classification-models-ranked
