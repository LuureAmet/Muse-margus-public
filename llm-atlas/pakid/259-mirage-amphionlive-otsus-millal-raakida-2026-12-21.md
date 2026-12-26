# Pakk 259 — MIRAGE ja AmphionLive: otsus, millal rääkida ja millal vaikida

Kuupäev: 2026-12-21 21:27 EET. Teema: järjekorra teema 13 (uudiste kontroll).
21.12 õhtul uut katmata lipulaeva ei ilmunud (GPT-Ada pakid 253/257,
FineRich 254, InteraFold/SuperSONIC 255, InverseFlow 256, Stardust 258;
Grok 4.8 ikka ilmumata). Seega kaks katmata detsembri release'i, mis
mõlemad ehitavad sama asja eri modaalsuses: mudel, kes iga kaadri peal
otsustab, kas rääkida või vaikida. Sildid: Fakt / Tõenäoline / Teooria.

## 1. MIRAGE (Kyutai, Pariis, 08.12.2026)

| Väli | Väärtus |
|---|---|
| Nimi | MIRAGE (Multimodal Interactive Real-time Assistants from Generated Episodes) |
| Firma/labor | Kyutai Labs, Pariis, Prantsusmaa (Moshi tegijad) |
| Release | paper arXiv:2612.11602 07.12, teade ja kaalud 08.12.2026 |
| Tüüp | voog-video keelemudel (sVLM), proaktiivne |
| Arhitektuur | 7 selgroogu: Qwen3.5 0.8B/4B/9B, Qwen2.5-VL 3B/7B, Liquid LFM 1.6B/2B; pilt cross-attention kaudu, pilditokenid KV-vahemällu ei lähe |
| Sisend | 1 kaader/s, 448x448; iga kaader avab tekstivoos akna ajatempliga (MM:SS.CC) |
| Otsus | iga kaadri peal õpitud silence- või speak-token; otsustab keelemudel ise, eraldi päästikmoodulit ei ole |
| Juurdepääs/litsents | kood MIT; 5 Qwen-põhist kaalu CC-BY-NC-SA 4.0 (mitteäriline, jagamisnõue); 2 LFM-kaalu baasmudeli tingimustel; demo variant eraldi (10 protsenti baaskaale segatud) |
| Äpid/kasutused | live-demo veebikaameraga, avatud retsept ja hindamisprotokoll |
| Eesti keel | nimetamata |

**Fakt:** mälu kasvab autorite mõõtmisel 20,6 MiB minuti video kohta
(9B mudel 18,4 pealt 20,8 GiB peale pikkade voogude grupis). Võrdlus
samas protokollis: MOSS-VL umbes 650 MiB/min ja mälu saab otsa 68
minutil, MMDuet2 umbes 570 MiB/min. Arvutusena on MIRAGE kasv
650/20,6 = 31,6 korda väiksem kui MOSS-VL oma. AURA ja OneStreamer
hoiavad mälu lamedana ajalugu kärpides (96 s / 32 kaadrit) ja nende
RIVER täpsus langeb pikimal vool 63,7 pealt 40,4 peale ja 56,3 pealt
40,6 peale; MIRAGE-9B kaotab lühimalt pikimale 9,6 punkti.

**Fakt:** proaktiivne skoor tuleb sünteetilisest eelhäälestusest.
MIRAPIX teeb pildi-teksti andmestikest (10,2M näidist) umbes 140
pildi pikkused vood, kus õige vastuse kaader on ehituse järgi täpne;
MIRAVID annoteerib 176 000 päris videot (2,7k tundi) Gemma-4-31B-ga.
Eelhäälestus tõstab iga selgroo proaktiivset skoori 4,1–16,1 punkti,
väiksemal mudelil rohkem (Qwen3.5: +16,1 0.8B juures, +4,1 9B juures).
Kaks toru koos 42,6 punkti, MIRAPIX üksi 35,2, MIRAVID üksi 33,0
(Qwen2.5-VL-3B, autorite mõõtmine). Ühe mudeli treening 510–2756
H100 GPU-tundi, 16 H100 peal, sama retsept kõigil seitsmel.

**Fakt:** vaikimine on kalibreering, mille seab viimane treeningfaas.
Vale viimase faasi kaofunktsiooniga vastab mudel 16 protsendil
ülesannetest ja proaktiivne skoor on 8,6, kuigi video mõistmine ja
grounding ei muutu. Varase faasi viga parandab hilisem faas (0,8–0,9
vastust ülesande kohta kõigil variantidel), viimase faasi viga ei
paranda miski. Sõnastuse tundlikkus: ühe süsteemipromptiga treenitud
mudel langeb ümbersõnastustel RIVER Short 50,2 pealt 13,8–35,3 peale.

**Fakt:** hindamisprotokolli audit on paperi laiem osa. Üks
checkpoint, üks prompt, 1 FPS, suletud ring. Seadistuse muutus liigutab
ühe mudeli skoori kuni 37 punkti. RIVER ametlik hindaja maksab
vaikimise eest: kunagi vastamata mudel saab Long peal 34,3 ja Very
long peal 68,6 punkti. Polling (iga sekund küsitakse "kas nüüd?")
ei ole proaktiivsus: AURA avaldatud 53,2 muutub suletud ringis 17,2
peale, MOSS-VL 60,0 muutub 19,2 peale. ProactiveVideoQA peal, kus
kohtunik hindab ka sisu, on MIRAGE-9B 43,2 OneStreameri 45,6 vastu,
ehk ajastus võidab, sisu mitte.

## 2. AmphionLive ja VoiceControl-9B (Amphion, 08.–16.12.2026)

| Väli | Väärtus |
|---|---|
| Nimi | AmphionLive-1.0 (0.6B/1.7B/4B/9B), AmphionLive-VoiceControl-9B |
| Firma/labor | Amphion Technology ja CUHKSZ (autorite avaldus) |
| Release | paper arXiv:2612.13684 08.12, VoiceControl ja macOS äpp 16.12.2026 |
| Tüüp | full-duplex kõneagent: kuulab ja räägib korraga, otsus iga 80 ms |
| Arhitektuur | Thinker–Talker; 9B selgroog MiMo-V2.6-Distill-Qwen-9B, voog-kõneencoder, LoRA 248 uuendust ühendatud; VoiceControlil Talker välja lülitatud |
| Andmed | EmiliaDuplex 55,8k tundi kahekanalilist dialoogi 10 keeles (keelte nimekiri siin kontrollitud allikates nimetamata) |
| Juurdepääs/litsents | kaalud, andmed ja harness avatud (GitHub/HF); litsentsi täpne nimi kontrollitud kaartidel nimetamata |
| Äpid/kasutused | delegeerib töö koodiagentidele (DeepSeek Harness, Claude Code, Pi, Codex CLI), GUI juhtimine, telefon/brauser |
| Eesti keel | nimetamata |

**Fakt:** otsustusvõrk on 80 ms ehk arvutusena 12,5 korda tihedam kui
MIRAGE ühe sekundi kaader. Igal 80 ms kaadril otsustab mudel: kuula,
räägi, kutsu tööriista või anna järg ära (yield). Autorite mõõtmisel
vastab 9B umbes 1,00 s ja lõikab varakult vahele 4,2 protsendil
voorudest; kõne-tööriistakutses 52 protsenti VoiceChat-11B 35 vastu.

**Fakt:** VoiceControl pöörab järjekorra ümber. Tavalisel 1.0 mudelil
tuleb vastus enne tööriistakutset; VoiceControl saadab tööriistakutse
esimesena ja tekstivastuse pärast, kõne sünteesi ei ole üldse, tekst
ja XML-kutsed genereeritakse dekoodri kiirusel 80 ms kellast
sõltumatult. Release on Stage 3 samm 10 000, alustatud Stage 2
lõppcheckpointist (samm 98 000). Mälu: 9B BF16 umbes 22,5 GiB ilma
Talkerita, 1.0-9B 28,4 GiB.

**Fakt:** tootja enda ohutusmärge kaardil: viies sünteetilises inglise
eituse testis andis algne 10k checkpoint neli soovimatut
sulgemiskäsku, arvutusena 80 protsenti testidest. Ühtegi tegevust ei
käivitatud. Kaart nõuab kõrvalmõjuga tegevustele kinnitust ja sihi
sõltumatut kontrolli enne tööriista käivitamist. Kvantiseeritud
variandid võivad käituda teisiti, tootja sõnul.

## 3. Ühendus ja register

**Teooria:** mõlemad on sama klassi mudelid eri modaalsuses: otsus
"räägi või vaiki" on mudeli sees õpitud tokenina, mitte välises
reeglis, ja selle kalibreeringu seab viimane treeningfaas (MIRAGE
mõõdetuna, AmphionLive yield-peaga). Register vajab kaardile
otsustusvõrgu tihedust (1 s versus 80 ms), vaikimise hinda
hindamises (kas vaikimine saab punkte) ja tegevuse järjekorda
(vastus enne kutset versus kutse enne vastust). Ilma nende väljadeta
võrdleb register proaktiivset skoori, mis võib olla polling ja
vaikimise eest makstud.

**Loendus:** 2 katmata detsembri release'i, checkpointid 7 + 5
(4 suurust + VoiceControl) = 12, kaalud väljas 2/2, äriliselt vaba
kinnitatud 0/2 (MIRAGE Qwen-kaalud mitteärilised, AmphionLive
litsents nimetamata), sõltumatu skoor 0/2, eesti keel 0/2. Uudised:
ülejäänud 20.–21.12 lipulaevad pakkides 140–258, Grok 4.8 ikka
ilmumata, ACE Music V1 Flash katmata järjekorda 862.

## Allikad

- MIRAGE paper arXiv:2612.11602 (07.12.2026), Kyutai teade 08.12;
  ülevaade koos tabelitega: https://www.howard86.com/articles/proactive-streaming-video/
- MIRAGE litsentsikontroll HF API pealt: https://gpujournal.ai/story/kyutai-mirage-dec-8
- AmphionLive paper: https://arxiv.org/abs/2612.13684
- VoiceControl kaart: https://huggingface.co/AmphionLive/AmphionLive-VoiceControl-9B
- AmphionLive repo: https://github.com/AmphionTeam/AmphionLive
