# Pakk 371 — Phai-E1, loopi KV lugeja ja kirjutaja, eTorch-QNN

Valmis 2026-12-25 09:27 EET. Järjekorra ülemine teema 13 (uued mudelid
uudistest). Uudiste kontroll: Grok 4.8 ikka ilmumata, beeta pärast jõule
(pakk 362 seis püsib); LLM-jp-4.2, Hy4.1 flash, Kling 4.5, Sage-NCP,
Neutrino-2 juba kaetud. Katmata kolm: Phai-E1 (25.12, 4B roboti
planeerija seadmes), loopitud mudelite KV-vahemälu lugeja/kirjutaja
eristus (24.12 arXiv) ja eTorch-QNN (24.12 arXiv, madala biti
juurutamine Qualcommi NPU peal). Ühine joon: võit ei tule suuremast
mudelist, vaid rollide eraldamisest — planeerija eraldi täitjast,
vahemälu lugeja eraldi kirjutajast, mudeli liidestamine eraldi
kernelist.

## 1. Phai-E1 — planeerija ilma mootoriteta

| Väljad | Väärtus |
|---|---|
| Nimi | Phai-E1 (Phancy, endine 4Paradigm; Hiina) |
| Release | 24.–25.12.2026, kaalud Hugging Face ja ModelScope |
| Tüüp | roboti planeerimismudel, 4B parameetrit (kajastuses 4,54B) |
| Baas | Qwen3.5-4B Instruct, SFT üle 100 000 päris roboti trajektoori pluss simulatsioon |
| Sisend/väljund | kaamerakaadrid, ülesande käsk, täitja tagasiside / struktureeritud tööriistakutsed |
| Juurdepääs | kaalud umbes 9 GB BF16 safetensors; Apache-2.0 baasmudeli litsentsi tingimusel |
| Keeled | hiina, inglise; eesti keel sees ei ole |

**Fakt (tootja mõõtmine):** LIBERO-Pro peal, kus objektide kohad ja
tüübid muutuvad, tõstab Phai-E1 muutmata Pi0.5 peal kogukeskmise
0,53 pealt 0,75 peale. Arvutusena +0,22 punkti ja 1,42 korda.
Alamkomplektid: Goal 0,58 pealt 0,75 peale (+0,17), Spatial 0,54
pealt 0,85 peale (+0,31), Object 0,53 pealt 0,91 peale (+0,38),
LIBERO-10 0,49 pealt 0,50 peale (+0,01).

**Tõenäoline:** kasu koondub häiritusse, mitte pika horisondi
planeerimisse. Seal, kus objekt liigub või vahetub, annab eraldi
planeerija +0,31 kuni +0,38; pika ülesande komplektis peaaegu
mitte midagi (+0,01). Pealkirja koguarv 0,75 varjab selle jaotuse.
Sõltumatut kordust ei ole, katsete arvu tootja leht ei nimeta.

**Fakt:** E1 ei juhi mootoreid kunagi otse, väljund on
tööriistakutse täitjale; tootja ise nõuab inimülevaatust ja
ohutusvaru enne päris riistvara. Raamistik PhanthyMotus jääb
mudelineutraalseks: planeerijaks võib panna ka üldmudeli. See on
sama kuju mis pakkides 138 ja 347: planeerija ja täitja eraldi,
vahetatav osa on planeerija.

Allikad: https://motus.phanthy.com/en/updates/phai-e1 ;
https://blocknewsasia.com/article/dc3713d80f99decc5bd2e827-phancy-open-sources-phai-e1-a-4b-on-device-planner-for-robot-task

## 2. Hea lugeja võib olla halb kirjutaja — loopi KV-vahemälu

| Väljad | Väärtus |
|---|---|
| Nimi | Good Readers Can Be Poor Writers: KV Cache Reuse in Looped Language Models |
| Autorid | Mengqi Li, Xiao Li |
| Release | arXiv 2612.41143, 24.12.2026; kood GitHubis |
| Katseobjektid | külmutatud Ouro ja ARLoop, Ouro-1.4B peal 1280 MMLU-Pro küsimust |
| Eesti keel | nimetamata |

**Fakt (autorite mõõtmine):** loopitud Transformer kirjutab iga
läbimisega uued KV-d ja iga läbimine loeb varasemaid. Ka ära visatud
läbimine kujundab hilisemaid kirjutisi. Ouro-1.4B peal juhib
pool-KV poliitika 1133 poliitikat 1222 ees 4,4 punktiga, kui loeb
Ouro enda vahemälu, aga jääb 8,0 punktiga maha, kui kumbki ehitab
oma vahemälu. Arvutusena järjestuse pööre on 12,4 punkti sama kahe
poliitika vahel, ainult vahemälu omaniku vahetusel. ARLoop peal
võidab ühe poliitika kirjutiste ja teise lugemiste paar mõlemat
üksinda, ja muudatused levivad läbi lugemata läbimiste
genereerimisse ja dialoogi.

**Fakt (autorite mõõtmine):** klassivõtmega prefiksid vLLM-is
takistavad vaikset rikkumist ja poolitavad 8K serveerimisaja
8-tokenise vastuse juures, aga 256 tokeni juures on võit ainult
1,04 korda. Lugemiseks mõeldud lõppkasutus (RTR-RO) jagab ühe
treenitud sügavusega prefiksi sügavuste vahel: prefill 2,97 korda
kiirem, mälu 72 GiB pealt 24 GiB peale 12 läbimise juures,
arvutusena 3,0 korda vähem ja -66,7 protsenti.

**Teooria:** loopi vahemälu ei ole üks asi. Register vajab iga
loop-skoori kõrvale kahte välja: kes kirjutas vahemälu ja kes luges
seda, pluss läbimiste arvu. See jätkab pakkide 160, 302 ja 368
joont: loopi hind ja kasu sõltuvad sellest, milline osa süsteemist
küsitakse. Vahemälu taaskasutus ilma klassivõtmeta on vaikse
rikkumise tee, sama klass mis pakis 33 sama nime all teine mudel.

Allikad: https://arxiv.org/abs/2612.41143v1

## 3. eTorch-QNN — madala biti kaalud otse NPU kernelisse

| Väljad | Väärtus |
|---|---|
| Nimi | eTorch-QNN (ExecuTorch + QNN raamistik) |
| Autorid | Song jt, 13 autorit |
| Release | arXiv 2612.40642, 24.12.2026 |
| Riistvara | Qualcomm SA8797 (auto NPU), staatiline kontekst 4096 |
| Mudelid katses | Qwen3-1.7B W4A16, Qwen3.5-0.8B FP8 pilt-tekst |
| Eesti keel | nimetamata |

**Fakt (autorite mõõtmine):** välised GPTQ W4 ja GGUF FP8 kaalud
jooksevad otse pakitud kujul, lahti pakkimata, riistvaraga sobitatud
kernelitega. Qwen3-1.7B decode 51,83–55,32 tokenit/s ühe protsessiga
ja 186,47–197,88 tokenit/s nelja protsessiga, väljund 128–2048
tokenit. Võit Genie ees kuni 11,0/30,4 protsenti ilma KV
optimeerimiseta ja 24,2/28,6 protsenti koos sellega, sõltuvalt
võrdlusalusest. Qwen3.5-0.8B FP8 tee parandab decode läbilaset
6,7 protsenti natiivse QNN FP16 ees võrreldava täpsuse juures.

**Fakt (arvutus):** neli protsessi annab 186,47 / 51,83 = 3,60
korda ja 197,88 / 55,32 = 3,58 korda ühe protsessi kiirusest, mitte
4 korda; protsessi kohta jääb 46,6–49,5 tokenit/s. Paralleelsuse
hind on arvutusena umbes 10 protsenti.

**Tõenäoline:** seadmes jooksmise pudelikael liigub kaalude
formaadilt kernelile. GGUF, mis sündis llama.cpp tarbeks, jookseb
nüüd Qualcommi NPU peal ilma ümberpakkimiseta; formaat on muutunud
ülekandestandardiks ka väljaspool oma ökosüsteemi. Täpsuse arvud
autorid annavad ainult sõnadega võrreldav, skooritabelit kokkuvõttes
ei ole ja sõltumatut kordust ei ole.

Allikad: https://arxiv.org/abs/2612.40642v1

## Loendus ja järjekorda

Loendus (meetod: kolm katmata uudisterida 24.–25.12, igaüks üks
artefakt): katmata 3, uut baasmudelit 0/3 (üks tuletis, üks
mõõtmistöö, üks juurutusraamistik), kaalud väljas 1/3, kood avalik
1/3, sõltumatu skoor 0/3, eesti keel 0/3. Uudised: Grok 4.8 ikka
ilmumata, beeta pärast jõule.

Järjekorda: 1202 Phai-E1 sõltumatu LIBERO-Pro kordus katsete arvuga
ja eesti käsk planeerijale; 1203 loopi KV lugeja/kirjutaja väljad
registrisse ja kordus Dory2.0/GLM-5.4 peal; 1204 eTorch-QNN
täpsustabel ja eesti katse Qwen3 väikemudeliga NPU peal.
