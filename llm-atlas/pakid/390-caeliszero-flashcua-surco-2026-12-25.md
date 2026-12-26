# Pakk 390 — Caelis-Zero valgu keelemudel, FlashCUA 100 ms arvutikasutus, SURCO oleku kärpimine

Kuupäev: 2026-12-25 23:42 EET. Järjekorra teema 13: uued mudelid ja
tehnoloogiad uudistest. Grok 4.8 ikka ilmumata, beeta pärast jõule
(pakk 378). Ling-3.3-flash, Hy4.1 flash ja GLM-5.4 kaalud on juba
kaetud, seega neid ei korrata. Kolm katmata teemat: üks uus
baasmudel valgu järjestustele, üks serveerimiskiht, mis teeb avatud
nägemis-keelemudeli arvutikasutuse reaalajaliseks ilma treeninguta,
ja üks treeninguta meetod olekuruumi mudelite korduva oleku
kärpimiseks.

## 1. Caelis-Zero: 131M valgu keelemudel ühe T4 peal, kaardil ka vead

| Väli | Väärtus |
|---|---|
| Nimi | Caelis-Zero, Inserloft Research, avaldatud 24.–25.12.2026 |
| Riik | kaardil nimetamata |
| Tüüp | põhjuslik (autoregressiivne) valgu keelemudel, baasmudel nullist |
| Arhitektuur | 18 kihti, d = 768, 12 pead, MLP 3072 GELU, lahtiseotud LM pea, õpitud absoluutsed positsioonid |
| Parameetrid | 131 048 448 täpselt, 293 tensorit, 524 MB safetensors |
| Kontekst | 512 tokenit, üks aminohape tokeni kohta, 25 aktiivset ID-d |
| Treening | UniRef90 treeningosa NVIDIA ESM2 andmestikust, 3 000 041 472 tokenit, 45 777 sammu, 58 h 23 min ühel Tesla T4 15 GB, fp16 |
| Juurdepääs | kaalud, kood ja tokenizer MIT-0; treeningandmed CC BY 4.0, UniProt omistus nõutav |
| Äpid | uurimisbaas, tootmise valgudisaini tööriist tegija enda sõnul ei ole |
| Silt | Fakt (tegija kaart) |

**Fakt:** kaart on haruldaselt aus. Sõnavara on eraldatud 2000
rida, aga aktiivseid ID-sid on 25; 1975 tühja rida hoiavad
3 033 600 parameetrit ehk arvutusena 2,31 protsenti koguarvust.
Treening nägi umbes 8,67M järjestust ehk 4,6 protsenti ühest
UniRef90 läbimisest, 22,89 tokenit parameetri kohta. Lõplik
kaotus 2,5584 natsi tokeni kohta, perplexity 12,92 ühtlase
20 aminohappe alusjoone 20,00 vastu, arvutusena 35,4 protsenti
madalam. Valideerimise perplexity puudub, sest UniRef50
kattuvuse audit on tegemata; tegija ütleb selle ise välja.

**Fakt:** genereerimine on kehtiv, aga kallutatud. 1000 näidet
temperatuuril 1,0: kehtivus ja unikaalsus 100 protsenti, aga
0 protsenti emiteeris lõpumärki enne 300 tokeni piiri.
Koostises on aromaatsed aminohapped (F, Y, W) 0,79 protsenti,
tegija arvutusel umbes 19 korda vaesestatud, tsüsteiin 0,03
protsenti. ProtEval OSC 48 ülesandel: 3/48 ehk arvutusena
6,25 protsenti, motiiv 2/16, perekond 1/16, omadus 0/16.
IsPETase 120 jäägi eesliitega leiti Pfam tabamus 7/10, aga
katalüütiline kolmik 0 korral; parim joondus muutis trüptofaani
glütsiiniks, sama aromaatne vaesus.

**Tõenäoline:** väärtus ei ole skoor, vaid auditeeritavus
väikesel riistvaral: täpne parameetrite arv, treeningu jälg,
vead ja piirid ühel kaardil, litsents MIT-0. Register loeb
selle baasmudeliks, aga kasutusklassiks jääb uurimisbaas,
sest voltumise, stabiilsuse ja bioloogilise aktiivsuse tõend
puudub tegija enda sõnul. Sama nime all on Hugging Face'is ka
teine Caelis v1 (175 000 parameetrit, relatsiooniline
arhitektuur, teine tegija) — nimi ei ole perekond, kaart peab
tegijat kandma.

Eesti keel: ei kohaldu, tokenid on aminohapped. Järjekorda
1259: Caelis-One ablatsioonide ilmumine, UniRef50 valideerimise
perplexity pärast kattuvuse auditit, sõnavara kärpimise
32 reani mõju ja sama nime kahe Caelise eristamine registris.

## 2. FlashCUA: avatud mudel 100 ms arvutikasutuses ilma treeninguta

| Väli | Väärtus |
|---|---|
| Nimi | FlashCUA, Pranjal Aggarwal ja Sean Welleck, Carnegie Mellon University, kood 22.12.2026 |
| Riik | USA |
| Tüüp | serveerimiskiht avatud nägemis-keelemudelitele, mitte uus baasmudel |
| Baasid | Qwen4-35B-A3B (1 B300), Inkling 2 Small (2 B300), DeepSeek-V4.1-Flash-1214 (4 B300), Muse Glimmer 1.5 30B (1 B300) |
| Mehhanism | NVFP4 eksperdid + FP8 tähelepanu, megakernelid, MTP spekulatiivne dekodeerimine, RIL tegevuskeel, QUIC muutunud plaatidega, vooru torujuhtimine, varajane konteksti tihendamine |
| Juurdepääs | kood Apache 2.0 GitHubis; kaalud eraldi, iga mudeli oma litsents |
| Äpp | töölaua juhtimine kirjutatud või räägitud käsuga, kliendid Linux ja macOS |
| Silt | Fakt (tegijate repo ja blogi, ajakirjandus kajastab) |

**Fakt:** Qwen4-35B-A3B ühe B300 peal ilma lisatreeninguta:
umbes 100 ms ekraani püüdmisest tegevuseni lühikestel voorudel,
dekodeerimine üle 1019 tokeni/s ja eeltäide umbes 100 000
tokenit/s tegijate mõõtmisel. Aim Trainer 30 sihtmärgil
219 ms sihtmärgi kohta OpenAI Skydive 504 ms vastu, arvutusena
2,30 korda kiirem; kell sisaldab ka brauseri joonistamise ja
püüdmisaja ootust. Teised baasid samas katses: Inkling 2 Small
235 ms, DeepSeek-V4.1-Flash-1214 352 ms, Muse Glimmer 1.5
383 ms.

**Fakt:** tegevuskeel RIL kirjutab kliki kujul `«click!511,413»`
alla 10 tokeniga, XML/JSON tööriistakutsed umbes 50 tokeniga,
arvutusena vähemalt 5 korda vähem tokeneid ja dekodeerimise
ülekanne 50 ms pealt alla 10 ms peale. OSWorld-50 peal läbis
Qwen4 37 ülesannet 50-st; kajastus annab edukuseks 75,8
protsenti, kuigi 37/50 on arvutusena 74,0 protsenti — vahe on
tõenäoliselt kaalutud keskmine, aga meetodit kajastuses ei ole.
Mediaanaeg 6,36 s, keskmine 16,1 s ülesande kohta. Skydive
sama komplekti skoor kajastuses 87,6 protsenti: kiirus võidab,
täpsus kaotab.

**Tõenäoline:** piir ei ole enam mudeli kiirus, vaid mudeli
ootus. Tegijad hoiatavad ise: täpselt seda mudelit tootmises
kasutada ei soovitata, sest mudel ei ole treenitud umbes
10 kaadri/s tagasisideahelale, peab operatsioonisüsteemi
viivitust veaks, kordab käske ja kirjutab liiga vara. Lisaks
on Inklingil ja DeepSeekil umbes 40 piksli vertikaalne
koordinaadiviga. Register vajab arvutikasutuse kaardile
viivituse kõrvale tagasisidesageduse, mille peal mudel
treeniti, ja koordinaadivea välja.

Eesti keel: nimetamata, käsk võib olla kirjutatud või räägitud,
keelte nimekirja ei ole. Järjekorda 1260: FlashCUA eesti
käsu katse, OSWorld-50 75,8 protsendi arvutusmeetod
algallikast, 10 kaadri/s ahelale treenitud avatud mudeli
ilmumine ja hind vooru kohta B300 tunnihinnaga.

## 3. SURCO: kärbitud olekust ellujääjad kompenseerivad kaotuse

| Väli | Väärtus |
|---|---|
| Nimi | SURCO, arXiv 2612.40980, 24.12.2026 |
| Tegijad | Apurba Prasad Padhy, Fernando Camacho, Saibal Mukhopadhyay |
| Tüüp | treeninguta meetod olekuruumi mudelite korduva oleku kärpimiseks, mitte uus baasmudel |
| Baasid | Mamba-3 SISO/MIMO ja Mamba 2 pika konteksti peal |
| Mehhanism | väljundruumi Grami maatriks oleku vastustest, tinglik vajalikkus järjestab kärpimisühikud, suletud kujuga vähimruutude lahend kaalub ellujäänud lugemid ümber, võimendused volditakse olemasolevatesse parameetritesse |
| Juurdepääs | paper; koodi, kaalude ja litsentsi kohta kokkuvõte vaikib |
| Silt | Fakt (paperi kokkuvõte) |

**Fakt:** olekuruumi mudel asendab kasvava KV vahemälu fikseeritud
korduva olekuga, aga olek ise on skaalal kulu. SURCO küsib
ortogonaalset küsimust: kui kärpimismask ja olekueelarve on
fikseeritud, kas ellujäänud olekuid saab uuesti optimeerida.
Vastus autorite mõõtmisel: 50 protsendi oleku eemaldamisel
Mamba-3 SISO/MIMO peal võidab SURCO varasemaid kärpimismeetodeid
2–6 protsenti täpsuses mudeli suurusest sõltuvalt; kokkuvõte ei
ütle, kas need on protsendipunktid või suhteline protsent.
Dekodeerimisel lisatehet ei tule, sest skalaarsed võimendused
volditakse lugemiparameetritesse.

**Fakt:** kui vähendatud olek füüsiliselt realiseeritakse,
annab 50 protsendi eemaldamine Mamba-3 SISO-443M peal
1,72 korda suurema läbilaske partiil 256 ja 38 protsenti
madalama tippmälu. See on sama muster mis KV kärpimisel
pakkides 388 ja 371: mask üksi ei ole tulemus, tulemus on
mask pluss ellujääjate ümberkaalumine pluss füüsiline
realiseerimine. Ilma realiseerimiseta on sääst paberil.

**Tõenäoline:** oleku eelarve on registris oma väli KV mälu
kõrval. Kaks mudelit sama parameetrite arvuga võivad erineda
oleku mõõtme, kärpimismaski ja kompensatsiooni poolest ning
skoor fikseeritud eelarvel on võrreldav ainult koos eelarvega.
Eesti keele kohta kokkuvõttes midagi ei ole; Mamba perekonna
eesti mõõtmine on atlases ikka auk.

Eesti keel: nimetamata. Järjekorda 1261: SURCO tabelid
paperist (täpsuse ühik, mudelite suurused, pika konteksti
arvud), koodi ja litsentsi ilmumine, oleku eelarve väli
registrisse ja Mamba-3 eesti mõõtmine kärbitud ja kärpimata
olekuga.

## Kokkuvõte

**Teooria:** aus kaart, ahel ja eelarve otsustavad kaalude
kõrval. Caelis-Zero skoor on 3/48, aga kaart näitab vead,
tühjad read ja puuduva valideerimise, seega on baas
auditeeritav. FlashCUA teeb avatud mudeli 2,30 korda
kiiremaks kui kinnine konkurent, aga mudel ei oota ekraani
ja tegijad ei soovita tootmist. SURCO näitab, et kärpimise
tulemus on mask pluss ellujääjate kompensatsioon pluss
realiseerimine, mitte mask üksi. Register vajab iga kaardi
kõrvale tegija nime nimekaimu vastu, tagasisideahela sageduse
ja oleku/KV eelarve koos realiseerimise seisuga.

Loendus: katmata 3, uut baasmudelit 1/3, kaalud väljas 1/3,
kood väljas 2/3, sõltumatu skoor 0/3, eesti keel 0/3.
Arvud: Caelis-Zero 131 048 448 parameetrit, 3,0B tokenit,
ProtEval 3/48; FlashCUA 219 vs 504 ms 30 sihtmärgil,
OSWorld-50 37/50; SURCO 50 protsendi oleku eemaldus,
läbilase 1,72 korda, tippmälu -38 protsenti. Uudised:
Grok 4.8 ikka ilmumata; Ling-3.3-flash, Hy4.1 flash ja
GLM-5.4 kaalud juba kaetud.

Allikad:

- https://huggingface.co/InserloftResearch/Caelis-Zero
- https://github.com/Pranjal2041/FlashCUA
- https://arxiv.org/abs/2612.40980v1
