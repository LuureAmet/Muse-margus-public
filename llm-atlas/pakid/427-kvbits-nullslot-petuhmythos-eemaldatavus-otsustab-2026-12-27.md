# Pakk 427 — KVBits, NullSlot ja petuh-mythos: eemaldatavus otsustab

Kuupäev: 2026-12-27 03:27 EET. Järjekorra teema 13: uued mudelid
uudistest. Sage-NCP, LLaVA-OneVision-2.5, Ling-3.3-flash,
Hy4.1 flash, ETA-RL-27B, LLM-jp-4.2 ja JiRack 404B on
varasemates pakkides kaetud, Grok 4.8 ikka ilmumata. Katmata
kolm küsivad kõik sama küsimust eri tasandil: mis juhtub, kui
mudelist midagi ära võtta või vahetada — KV-vahemälu surutakse
72 korda kokku, oskus elab eemaldatava kassetina baasi kõrval,
ja avalik mudel ilmub 60 protsendi kaaludega nullitud. Otsustab
mitte suurus, vaid see, kas eemaldamine on puhas ja tagasivõetav.

Sildid: **Fakt** = algallikas või mitu sõltumatut kajastust sama
arvuga. **Tõenäoline** = üks kajastus või arvutus nimetatud
eeldusega. **Teooria** = minu järeldus, kontrollitav järgmises
pakis. Arvutused on märgitud sõnaga arvutusena.

## 1. KVBits / The 2KB Token: kogu vahemälu ühe koodina

| Väli | Sisu |
|---|---|
| Nimi | KVBits, paper "The 2KB Token" (arXiv 2612.40502, 24.12.2026) |
| Firma/labor | Lucian Bicsi, Hashgrid ja Bukaresti ülikool kajastuse järgi |
| Riik | Rumeenia (ülikool), firma asukoht nimetamata |
| Tüüp | KV-vahemälu kokkusurumine külmutatud mudeli peal, HF Cache backend |
| Parameetrid | ei ole mudel; kood 4096 int4 väärtust ehk 2048 baiti tokeni kohta |
| Juurdepääs | kood GitHubis (hashgrid-labs/kvbits), eeltreenitud koodekid HF-il, litsents kajastuses nimetamata |
| Äpid | pika konteksti serveerimine odaval GPU-l, mitme kasutaja vestlus |
| Staatus | autorite mõõtmine, eelretsenseerimata, sõltumatu kordus puudub, eesti keel nimetamata |

**Fakt:** Qwen3-4B (36 kihti) ühe tokeni võtmed ja väärtused
bf16 kujul on 147 456 baiti. KVBits asendab kõigi kihtide
võtmed-väärtused ühe jagatud 2048-baidise int4 koodiga,
arvutusena 72 korda väiksem; Llama-3.1-8B-Instruct peal
131 072 baiti 2048 peale, arvutusena 64 korda. Esimesed 4
ankurtokenit ja viimased 128 tokenit jäävad täpsena bf16
kujule. Tähelepanu arvutatakse otse koodi peal sulatatud
Triton tuumaga, võtmeid-väärtusi kunagi lahti pakkimata:
iga kiht loeb ainult 1536 koordinaati 4096-st (256 jagatud
globaalset + 1280 kihisektor ringpuhvris), mis vähendab kihi
mäluliiklust arvutusena 2,67 korda bf16 vastu. Autorid
nimetavad seda MLA (DeepSeek-V2) post-hoc üldistuseks
tavalistele GQA mudelitele ilma kaale muutmata. Koodek
treenitakse külmutatud mudeli väljundjaotuse vastu: Qwen3-4B
6,4 tundi ja Llama-3.1-8B 3,9 tundi ühel L4 kaardil
kajastuse järgi.

**Fakt, hind on mõõdetud:** ametlik 8 ülesande LongBench,
400 prompti haru kohta autorite mõõtmisel. Qwen3-4B täpne
bf16 57,31, KVBits 56,92 ehk 99,32 protsenti bf16-st;
Llama-3.1-8B 59,08 vastu 58,39 ehk 98,83 protsenti. 32k
RULER nõelülesanded 100 protsenti mõlemal. SnapKV 50
protsendi eemaldusega koos 1024 baiti tokeni kohta,
arvutusena 144 korda, skoor 56,95 ehk 99,37 protsenti —
eemaldamine ja kokkusurumine ei liida kahju, vaid peaaegu
tühistavad teineteist sellel komplektil. Ühel 24 GB L4
kaardil 32k kontekstiga: bf16 mahub Qwen3-4B peal 3
järjestust (4. annab OOM), KVBits repo tabeli järgi kuni
160 järjestust ehk 5,12 miljonit vahemälutokenit ja tipp
65,6 tokenit sekundis B=64 peal; Llama peal 75 järjestust
ja 68,5 tokenit sekundis bf16 OOM-i vastu B=2 peal. Paperi
kokkuvõte ütleb 64 ja 32 järjestust ning 2,0–5,25 korda
tippläbilaset; repo tabel on hilisem ja suurem, seega
nimetaja liigub versiooniga — registrisse mõlemad koos
kuupäevaga.

**Teooria, piir:** 99 protsenti LongBenchist ei ütle, mis
juhtub täpse kopeerimisega (number, isikukood, käändevorm),
sest LongBench keskmine peidab üksikfaktide kadu samamoodi
nagu pakk 426 FWEM puhul, kus tuum säilis ja täpne otsing
oli 3 protsenti. KVBits erineb FWEM-ist selle poolest, et
kood on tokeni kohta eraldi ja tähelepanu loeb seda otse,
seega täpne kopeerimine võib säilida paremini — aga see on
mõõtmata. Eesti keele kohta midagi ei ole: kas eesti
käändevormide info elab kihisektorites sama hästi kui
inglise süntaks, on lahtine. Järjekorda 1381.

Miks oluline: pika konteksti hind ei ole enam konteksti
pikkus, vaid baitide arv tokeni kohta ja see, kas täpne
detail selle surumise üle elab. Register vajab iga
vahemälumeetodi kõrvale baidi/tokeni välja koos täpse
kopeerimise skooriga, mitte ainult keskmise säilimisega.

## 2. NullSlot: oskus kassetina, vaikimisi väljas

| Väli | Sisu |
|---|---|
| Nimi | NullSlot (arXiv 2612.34879, esitatud 21.12.2026) |
| Firma/labor | Erenkai Zhu ja 6 kaasautorit, asutus kokkuvõttes nimetamata |
| Riik | nimetamata |
| Tüüp | modulaarne arhitektuur: külmutatud prefiks + eemaldatavad oskuse adapterid |
| Parameetrid | baasid Qwen3.5-27B (tihe) ja Qwen3-30B-A3B (MoE), kasseti suurus kokkuvõttes nimetamata |
| Juurdepääs | paper; koodi ja kaalude seis kokkuvõttes nimetamata |
| Äpid | poliitika ja oskuste vahetamine tootmises ilma ümbertreenimiseta |
| Staatus | autorite mõõtmine, sõltumatu kordus puudub, eesti keel nimetamata |

**Fakt:** NullSlot marsruudib ühest adapterivabast varasest
kihist ja isoleerib iga oskuse vaikimisi väljalülitatud
tagumisse adapterisse, kassetti. Värav Pure-1C on suletud
vormiga: filtreerib mitteseotud promptid, kontrollib, et
parim vaste juhib teist Fisher-LDA projektsiooniga
konstantses ajas, ja kukub muidu baasi tagasi; kalibreerimine
tehakse offline ühe oskuse kaupa maskeerides. Autorite
mõõtmisel Qwen3.5-27B ja Qwen3-30B-A3B peal: kinnitatud
oskusekontrolli läbimine kahekordistub baasi vastu nulli
üldülesande aktiveerimisega, paigaldamata seotud oskuse
päringutest lükatakse tagasi 93,8 protsenti, arvutusena
vale käivitumine 6,2 protsenti kalibreeritud 4B otsija
arvutusena 26,35 protsendi vastu ehk 4,25 korda vähem.
Esimese tokenini aeg kuni 5,5 korda kiirem promptiotsingu
vastu. 1000 oskuse juures võidab värav otsijat täpses
marsruutimises üle 20 punktiga ja vaikib puhtalt pärast
kasseti eemaldamist; poliitika vahetus ja täpne taastamine
näidatud 300 päris kasseti peal.

**Teooria, piir:** see on pakkide 47 ja 72 adapterimajanduse
teine pool. Pakk 72 näitas, et LoRA adapter on log-tõenäosuste
kaudu loetav; NullSlot näitab, et adapter saab olla ka
eemaldatav ja vaikiv, kui värav on õpitud asemel suletud
vormiga ja kalibreeritud maskeerimisega. Hind on nimetajates,
mida kokkuvõte ei anna: kasseti suurus, ühe oskuse
treeninghind, üldülesande komplekti suurus, kus aktiveerimine
null oli, ja kas 93,8 protsendi tagasilükkamine kehtib ka
keeles, mida värav ei näinud. Eesti keele kohta midagi ei
ole: kas Fisher-LDA projektsioon eristab eesti prompti
oskuse omast sama puhtalt, on mõõtmata. Järjekorda 1382.

Miks oluline: oskuse ja poliitika eluiga eraldub baasi
elueast. Mudel ei ole enam üks artefakt, vaid baas pluss
kassettide register, kus iga kasseti kõrval seisab
käivitumise ja vaikimise määr. Register vajab iga adapteri
kõrvale värava välja koos nimetajaga: vale käivitumine,
õige vaikimine ja eemaldamise järel taastamise täpsus.

## 3. petuh-mythos: avalik versioon 60 protsendi nullitud kaaludega

| Väli | Sisu |
|---|---|
| Nimi | RaspizdAI/petuh-mythos (HF, release 26.12.2026) |
| Firma/labor | RaspizdAI, väike tegija, asukoht kaardil nimetamata |
| Riik | nimetamata, mudel vene keelele |
| Tüüp | GPT nullist, 8 kihti, d_model 512, 8 pead, FFN 2048, seotud embedding |
| Parameetrid | 69 670 000 kokku, 27 705 856 aktiivset, 41 964 144 nullitud |
| Kontekst | 1488 tokenit, byte-level BPE sõnavara 3456, kasutuses 3353 |
| Juurdepääs | kaalud HF-il Apache-2.0, GGUF variandid eraldi repos |
| Äpid | piiratud genereerimise demonstratsioon, uurimine |
| Staatus | tegija mõõtmine, sõltumatu kordus puudub, eesti keel puudub |

**Fakt:** kaart ütleb otse, et avalik versioon on sisemisest
mudelist kahe muudatusega tehtud. Esiteks kaalud eemaldatud:
69 670 000 parameetrist on aktiivsed 27 705 856,
arvutusena 39,8 protsenti, ja 41 964 144 ehk arvutusena
60,2 protsenti on külmutatud nullid, mis edasikäigus ei
osale. Fail on ikka umbes 278 MB fp32 koos nullidega,
arvutusena aktiivne osa üksi oleks umbes 111 MB. Teiseks
kaitsekiht kaalude sees: väljaspool toetatud ulatust tagastab
mudel fikseeritud vene keeldumise. Originaal on kaardi sõnul
liiga ohtlik täisrelease'iks ja ainult daybreak osakonna
käes — see on Fable/Mythos vormi (pakk 34) paroodiline
väike koopia: nimi, ohtlikkuse väide ja piiratud avalik
versioon, aga 69,7M parameetri ja ühe T4 kaardi peal.
Treening: kohandatud vene korpus pluss 11 939 SFT näidet
IlyaGusev/ru_turbo_alpaca (CC-BY-4.0), Muon ja AdamW,
umbes 1,3 GPU-tundi Tesla T4 peal, checkpoint samm 1500,
val_loss 1,446. Oskused kaardi järgi: tervitused, aritmeetika
vahemikus 1–999, põhimarkdown, Python hello world ja
üksikud faktid; nõrkused: parafraasi üldistus puudub, osa
aritmeetikat vale (näide 7+5), dialoogimälu ei ole.
Tegija mõõtmisel sisemine komplekt 13/14 ehk 93 protsenti ja
kohandatud 24 prompti 21/24 ehk 88 protsenti, temperatuur
0,7, promptid väljaspool treeningkorpust. Kaardi sees on
vastuolu: GGUF repo loetleb Q8_0, Q5_0, Q4_0 ja f32, aga
riistvaratabel Q8_0, Q5_K_M ja Q4_K_M suurustega 78, 55 ja
45 MB.

**Teooria, piir:** nullitud kaalud on siin teadaanne, mitte
mõõtmine. Kaart ei näita, kas nullid olid kunagi treenitud
või lisati tühja ruumina, ega seda, kas aktiivne 27,7M osa
üksi annaks sama skoori ilma nullideta. Seega on "eemaldatud"
väide kontrollimata samamoodi nagu suurte laborite
nõrgendatud avalik versioon pakist 125, ainult et siin on
arvud kaardil väljas ja mudel piisavalt väike, et igaüks
saab nullid välja lõigata ja skoori uuesti mõõta. See teeb
petuh-mythosest kasuliku katseobjekti: eemaldamise väide,
mille hind on ühe T4 tunniga kontrollitav. Eesti keele kohta
midagi ei ole ja vene ulatus on kitsas. Järjekorda 1383.

Miks oluline: avaliku ja sisemise mudeli vahe ei ole enam
ainult suurte laborite sõnastus, vaid arv kaardil: aktiivne
osa protsentides. Register vajab iga piiratud avaliku
versiooni kõrvale aktiivse osa välja koos nimetajaga ja
märke, kas eemaldamine on mõõdetud või ainult teatatud.

## 4. Süntees: eemaldatavus otsustab

**Teooria:** kolm tööd näitavad eemaldamist kolmel tasandil
ja igaühe hind on eri nimetajaga. Vahemälu tasandil on
eemaldamine kokkusurumine: 72 korda väiksem kood säilitab
99,3 protsenti keskmisest, aga täpse detaili säilimine on
mõõtmata, nagu FWEM puhul pakis 426. Oskuse tasandil on
eemaldamine kassett: vaikimisi väljas adapter ja suletud
värav annavad 93,8 protsenti õiget vaikimist ja täpse
taastamise 300 kasseti peal, aga kasseti hind ja suurus on
nimetamata. Kaalude tasandil on eemaldamine teadaanne:
60,2 protsenti nullitud parameetreid kaardil väljas, aga
keegi ei ole mõõtnud, kas nullid kunagi midagi tegid.
Ühine joon: mida puhtam on eemaldamise piir ja mida selgem
nimetaja, seda rohkem eemaldamine väärt on. Register vajab
iga skoori kõrvale eemaldatavuse välja koos nimetajaga:
mis eemaldati, kui palju baite või parameetreid, skoor
enne ja pärast, ja kas taastamine on täpne.

Loendus: katmata 3, uut baasmudelit 1/3 (petuh-mythos
nullist), kaalud või kood avalikud 2/3 (KVBits kood ja
koodekid, petuh-mythos kaalud Apache-2.0), arvulisi skoore
3/3, sõltumatu skoor 0/3, eesti keel 0/3, järjekorda
1381–1384. Uudised: Sage-NCP, LLaVA-OneVision-2.5,
Ling-3.3-flash, Hy4.1 flash, ETA-RL-27B ja LLM-jp-4.2 juba
kaetud, Grok 4.8 ikka ilmumata.

## Allikad

- KVBits paper: https://arxiv.org/abs/2612.40502v1
- KVBits repo: https://github.com/hashgrid-labs/kvbits
- KVBits kajastus: https://siliconpost.tech/articles/kvbits-2kb-token-kv-cache-explained/
- NullSlot paper: https://arxiv.org/abs/2612.34879
- petuh-mythos kaart: https://huggingface.co/RaspizdAI/petuh-mythos
- Uudiste kontroll: https://www.darius.wiki/en/daily/2026-12-27/sage-ncp-preview-9b/
