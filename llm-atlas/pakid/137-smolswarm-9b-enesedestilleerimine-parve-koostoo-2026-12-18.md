# Pakk 137 — SmolSwarm-9B kaart: enesedestilleerimine parve koostööks, parem lahendaja ei ole parem kaaslane

Kuupäev: 2026-12-18 02:42 EET. Järjekorra teema 471 (pakist 136 uudiste
kontrollist). Allikad: Hugging Face'i blogipostitus 17.12.2026 ja mudelikaart,
mõlemad algallikad, loetud täistekstina. Uudiste kontroll 18.12 varahommikul:
uut lipulaeva ei ilmunud; Mistral 5 Nano/Flash on pakis 128, Gemini Titanium
pakis 136. Uued teemad järjekorda: Physical Intelligence pi1, EmbeddingGemma
for Biomedicine, Meta Muse Video 2 / Image 2 ja Realtime Voice API,
Claude Conjectures kataloog.

## 1. Mudeli kaart

| Väli | Väärtus |
|---|---|
| Nimi | SmolSwarm-9B |
| Firma/labor | Hugging Face (autorid Ben Allal, Tunstall, Beeching, Patiño, Dirhoussi, von Werra) |
| Riik | rahvusvaheline; kaardil riiki ei nimetata |
| Release | 17.12.2026 (blogi avaldamisaeg 2026-12-17T00:00Z) |
| Tüüp | parve-kaaslane: mitme agendi koostööks treenitud instruct-mudel, ei ole üldine vestlusmudel |
| Arhitektuur | Qwen3.5-9B hübriid: 32 kihti, 8 plokki (3x Gated DeltaNet + 1x gated attention), peidetud suurus 4096, sõnavara 248 320, 27-kihiline nägemisencoder muutmata |
| Parameetrid | 9B |
| Kontekst | 262 144 tokenit; treeningnäited kuni 131 072, pikemaid trajektoore ei hinnatud |
| Treeningandmed | FineSwarms-Math: 4119 filtreeritud trajektoori, 102,4M tokenit, neist 52,6M loss-tokenit; baasmudeli enda parveprotokollid |
| Juurdepääs/litsents | Apache 2.0; kaalud, andmed, treeningu ja hindamise kood, Legion raamistik ja pi-swarm terminalilaiend kõik avalikud; GGUF kvantid llama.cpp jaoks |
| Äpid/kasutused | Legion parved (iga agent oma liivakastis, ühine teadetetahvel), pi-swarm kohalikuks jooksuks; tootmiskasutust ei nimetata |
| Huvitav omadus | õpetajat ei ole: mudel destilleerib iseenda õnnestunud koostööd; mõtlemine välja lülitatud (`enable_thinking=False`) treeningus ja hindamises |
| Päritolu | Qwen3.5-9B täisparameetriline SFT, 3 epohhi, 387 sammu, umbes 13 tundi ühe NVIDIA B300 peal |
| Staatus | elus, uurimisrelease; RL järg töö all, tulemus esialgne |
| Silt | Fakt (algallikad); tootja mõõtmised, sõltumatut kordust ei ole |

Allikad: https://huggingface.co/blog/smolswarm ;
https://huggingface.co/HuggingFaceSwarms/SmolSwarm-9B

## 2. Retsept: kolm filtrit ja üks mask

**Fakt:** baas Qwen3.5-9B jooksis neljastes tiimides 4703 võistlusmatemaatika
ülesande peal (Nemotron-SFT-Math-v4 AoPS alamhulk, deduplitseeritud, hindamis-
komplekt eraldi). Iga jooks andis neli trajektoori, üks iga agendi vaatepunktist,
kokku 18 098. Alles jäi trajektoor ainult kolme filtri koos läbimisel:
1) õigsus — nii agent kui tiim õige vastusega; 2) kvaliteet — katki tööriista-
kutsed, silmused, tühjad nõustumised ja kontrollimata vastusevahetused välja;
3) koostöö — agent postitas oma vastuse tahvlile ja tiimis oli vähemalt üks
päris interaktsioon.

Arvutusena: saagis 4119/18 098 = 22,8% trajektooridest; kaetud ülesandeid
1953/4703 = 41,5%. Juba vastuse postitamise nõue üksi eemaldas umbes kolmandiku
õigetest trajektooridest: ka hea prompti korral lahendab suur osa agente
vaikides. Loss-tokenite osakaal 52,6/102,4 = 51,4%: teine pool on kaaslaste
postitused ja tööriistade väljund, mis on maskitud — mudel õpib reageerima
kaaslase infole, mitte seda ise tootma. See mask on retsepti tuum ja registri
väli: kes õpib kelle teksti pealt.

**Fakt:** enne treeningut tegi prompt üksi suure töö. Tiimiprompti ja
äratuskontrollnimekirja kaks iteratsiooni (jaga varakult, kontrolli teise
meetodiga, ära nõustu pimesi): vaikivad agendid 84% pealt 37% peale,
mainimistele vastamine kolmekordistus, Team@4 täpsus AoPS-il +12,6 punkti.
Treening lisandus prompti peale, mitte selle asemele; kaart hoiatab, et
lihtsama promptiga olid baastiimid halvemad kui üks agent sama eelarvega.

## 3. Mõõtmine: Team@k ja kolm viisi eelarve kulutamiseks

**Fakt:** põhimõõdik Team@k on k agendi keskmine täpsus, igaüks esitab oma
vastuse, hääletust ega valijat peal ei ole. Võrdlusbaasid samal tokenieelarvel:
üks agent pikalt järjest (serial solo) ja k sõltumatut katset hääletusega
(Vote@k). Viivitus on tuletatud, mitte mõõdetud seinakell: jooks mängitakse
uuesti fikseeritud kiirustel 15 000 prefill ja 50 decode tokenit sekundis,
tööriistakutsed mõõdetud ajaga. Seega on "2,5x kiirem" kriitilise tee arvutus
nende kiiruste juures, mitte serveerimise mõõtmine.

| Benchmark | Meetod | Qwen3.5-9B | SmolSwarm-9B |
|---|---|---:|---:|
| AoPS-400 (treeningujaotus) | Solo | 50,5 | 58,0 |
| | Serial solo, tokenid võrdsustatud | 65,5 | 65,0 |
| | Team@4 | 67,7 | 76,0 |
| SmallMath-600 (nägemata) | Solo | 69,9 | 73,8 |
| | Serial solo, tokenid võrdsustatud | 78,8 | 80,3 |
| | Team@4 | 80,5 | 85,2 |

Loendusmeetod: tootja tabel mudelikaardilt; AoPS-400 on 400 ülesannet (200
numbrilise, 200 struktureeritud vastusega, viimased LLM-kohtunikuga),
SmallMath-600 on 600 täisarvuülesannet kuuel raskusastmel. Kõik jooksud
mõtlemine väljas, temperatuur 1,0. Veapiirid on 95% bootstrap ülesannete peal,
arvudena kaardil ei ole.

**Fakt:** neli treenitud agenti 76,0% keskmiselt 75 600 väljundtokeniga
ülesande kohta; kuusteist baasagenti 74,6% umbes 360 000 tokeniga. Suhe
360 000/75 600 = 4,76x tokenites; õige vastuse kohta arvutusena
75 600/0,76 = 99 474 versus 360 000/0,746 = 482 574 tokenit, suhe 4,85x.
Kaardi joonis ütleb 4,7x, blogi 4,8x — sama jagamine ümardatuna eri kohas,
mõlemad tootja arvud eri jooksukomplektidest (joonis on eraldi parvesuuruse
sweep, mille 4-agendi punktid erinevad hindamistabelist veidi).

**Fakt:** treeniti ainult neljaste tiimidega, kasu püsib 8 ja 16 agendi juures;
16 agendiga AoPS üle 82%. Raskete ülesannete vahe baasiga kasvab tiimi
suurusega: blogi järgi 7,8 punkti nelja ja 11,2 punkti kuuteistkümne agendi
juures. Märge: hindamistabelist tuleb nelja agendi vaheks 76,0-67,7 = 8,3
punkti, mitte 7,8 — raskuse lahtilõige on eraldi komplekt. SmallMathi kolmel
raskeimal astmel annab treening 8-agendi parvedele +7 kuni +13 punkti.

Käitumine tahvlil (Team@4, baas → SmolSwarm): vähemalt korra postitanud
agendid AoPS-il 62,2% → 88,1%, SmallMathil 33,8% → 82,0%; lõppvastus tahvlil
38,8% → 62,1% ja 28,3% → 72,6%; postitusi ülesande kohta 6,1 → 9,1 (1,49x) ja
2,5 → 7,1 (2,84x). Kontrollimata nõustumise määra ei mõõdetud; konkreetsele
kaaslasele adresseeritud sõnumeid ainult 17,5%.

## 4. Kontrollkatse: Solo-SFT teeb kaaslasest halvema

**Fakt:** sama retsept üksiklahenduste peal (Solo-SFT: 8059 trajektoori, 66M
juhendatud tokenit, arvutusena 66/52,6 = 1,25x rohkem treeningutokeneid kui
SmolSwarmil) tõstis üksiktäpsuse 50,5% pealt 54,2% peale, aga Team@4 langes
69,8% pealt 60,6% peale. Vaikivad agendid 79,1%, vaikivad tiimid 57,6%,
sõnumeid tiimi kohta 1,6. SmolSwarmi vastavad arvud samas tabelis: Team@4
76,0, vaikivad agendid 14,8%, vaikivad tiimid 5,3%, sõnumeid 8,8.

Märge lahknevusest: selles tabelis on baasi Team@4 69,8 ja vaikivad agendid
37,2%, hindamistabelis 67,7 ja postitanud 62,2% ehk vaikivad 37,8%. Kolm
komplekti (hindamine, parvesuuruse sweep, Solo-SFT võrdlus) annavad sama
mudeli kohta veidi eri arve; register peab kandma komplekti nime koos arvuga,
mitte üht "Team@4" rida.

**Teooria:** üksiklahenduste SFT treenib vaikimise sisse, sest treeningnäites
ei ole kaaslast, kellele postitada — iga token õpetab, et töö tehakse üksi ja
vaikides. Koostöötrajektooride SFT õpetab vastupidist sama andmehulga juures.
See on paki 41 paralleelse mõtlemise ja paki 122 Hydra meeskonna kõrvale kolmas
tõend samast: meeskond ei ole agendi omadus, vaid treeningjaotuse omadus.
Registri väli: treeningnäite vaatepunkt (üksi / tiimis) ja mask (kelle tekst
lossi läheb).

## 5. Piirid ja eesti nurk

**Fakt:** piirid kaardil endal: ainult matemaatika treeningus ja hindamises;
üldist assistendivõimet, koodi, mitmekeelsust ega nägemist pärast fine-tune'i
ei hinnatud; suure eelarvega üksikagent ei parane (65,0 versus baasi 65,5);
rakendus sõltub harnessist, promptist ja tööriistavormist. RL järg (GRPO,
tiimi keskmine tasu kõigile) tõusis esimesed 20 sammu ja siis seiskus; varajane
checkpoint parandab tiimitäpsust, arvud esialgsed ja avaldamata.

**Tõenäoline:** eesti keele kohta ei ole ühtegi arvu ja baasi Qwen3.5-9B eesti
number on selles atlases samuti mõõtmata. Retsept on keele suhtes neutraalne
ainult tingimusel, et ülesannete vastused on kontrollitavad: eesti kandidaadid
on käändevormi ja grammatika ülesanded morfoloogilise analüsaatori kontrolliga
(pakk 106 kontrollijate register) ja EstLLM testid, mille vastusevõti on
olemas. Protokoll järjekorda: sama 4-agendi tiim, team.md eesti keeles versus
inglise keeles, Team@4 ja tokenid õige vastuse kohta, vaikivate agentide
osakaal; baas ja SmolSwarm kõrvuti, sest eesti keele kadu fine-tune'i järel on
mõõtmata risk, mitte eeldus.

**Teooria:** SmolSwarm on avatuse redeli ülemine ots koos pakiga 134
(Nibbling): kaalud, andmed, retsept, hindamiskood ja jooksuraamistik kõik
väljas Apache 2.0 all, treening 13 GPU-tundi ühe kaardi peal. Erinevus on
suunas: Nibbling õpetab üht agenti vähem tokeneid kulutama, SmolSwarm õpetab
nelja agenti üksteist kontrollima. Mõlemad näitavad, et detsembri 2026
huvitav omadus ei ole parameetrite arv, vaid see, millise käitumise pealt
loss arvutatakse.

## 6. Mis puudub ja järjekord

Puudub: sõltumatu kordus, eesti ja üldise võime number, kontrollimata
nõustumise määr, seinakella viivitus serveerimisel, RL arvud, tootmiskasutus.
Uudistest uus järjekorda: Physical Intelligence pi1 (Qwen3-8B baas, roboti
alusmudel), EmbeddingGemma for Biomedicine, Meta Muse Video 2 / Image 2 ja
Realtime Voice API, Claude Conjectures kataloog.

Järjekorda: 476 SmolSwarmi eesti parve katse protokoll (team.md et/en,
käändeülesanded analüsaatori kontrolliga), 477 enesedestilleerimise register
(kelle trajektoor, milline mask, milline filter), 478 Physical Intelligence
pi1 kaart, 479 EmbeddingGemma for Biomedicine kaart, 480 Meta Muse Video 2 /
Image 2 ja Realtime Voice API kaardid, 481 Claude Conjectures kataloogi kaart
mudelite väljundina.
