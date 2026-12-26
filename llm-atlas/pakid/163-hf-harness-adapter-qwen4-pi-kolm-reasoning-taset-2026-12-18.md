# Pakk 163 — HF harness-adapter: üks rank-32 LoRA Qwen4-35B-A3B Pi agendi kolmele reasoning-tasemele

Kuupäev: 2026-12-18 22:12 EET. Teema järjekorrast 565 (18.12.2026 uudised,
pakist 162). Uudiste kontroll: 18.12 päeva suurimad release'id (Mistral 5
NemoChonk, GPT-Live-1.2/Quip, Gemini Helium, Inkling Interaction, Muse
Realtime Voice) on pakkides 139–162 juba kaardistatud; värskeim
kaardistamata huvitava omadusega asi on see adapter.

## Mudeli kaart

| Väli | Väärtus |
|---|---|
| Nimi | Qwen4-35B-A3B-pi-adapted (harness-hub) |
| Firma/labor | Hugging Face (harness-hub org); baas Alibaba Qwen |
| Riik | USA (HF) / Hiina (baas) |
| Release | 2026-12-18 (blogi + mudelikaart samal päeval) |
| Tüüp | harness-adapter: LoRA, treenitud RL-iga ühe agendi (Pi) sees |
| Arhitektuur | rank 32, alpha 64, dropout 0; ainult 10 full-attention kihi q/k/v/o projektsioonid; eksperdid, linear-attention kihid ja vision tower külmutatud |
| Parameetrid | baas 35B kokku / 3B aktiivne; adapteri parameetrite arv kaardil avaldamata |
| Kontekst | 256k tokenit (262144) hindamisel; kuni 64k väljundtokenit mudelikutse kohta |
| Treeningandmed | UltraTerminal hard alamkomplekt, 447 ülesannet, igaüks kolmel reasoning-tasemel (low/high/xhigh) |
| Juurdepääs/litsents | Apache 2.0, kaalud HF-il; lisaks ühendatud Q8_0 GGUF llama.cpp jaoks |
| Äpid/kasutused | Pi coding agent 1.8.0 (ainult see harness; teiste harnesside peal hindamata) |
| Huvitav omadus | üks adapter kolmele reasoning-tasemele korraga; varasemad adapterid treeniti ühel tasemel ja võit ei kandunud teistele üle |
| Päritolu | Qwen/Qwen4-35B-A3B külmutatud baas + AsyncGRPO (TRL) RL Pi sees; checkpoint samm 140/150 |
| Staatus | elus; eelmine versioon (kahe high-checkpointi soup) deprecated nime all alles |
| Silt | Fakt (tootja algallikad; sõltumatut kordust ei ole) |

Allikad: HF blogi https://huggingface.co/blog/qwen4-harness-adapters ja
mudelikaart https://huggingface.co/harness-hub/Qwen4-35B-A3B-pi-adapted
(loetud 2026-12-18).

## 1. Mis on harness-adapter ja miks see on oma klass

**Fakt:** harness on tarkvara, mis annab mudelile promptid, tööriistad ja
tsükli (Pi, OpenCode, Codex CLI, Hermes). Harness-adapter on väike
kaalukomplekt (LoRA), mis treenitakse RL-iga selle harnessi sees, baasmudel
külmutatuna. HF avaldas klassi 07.12.2026 (Inkling 2 Mini adapterid kuuele
harnessile, UltraTerminal umbes 5000 ülesandega, harness-adapter silt
Hubis); eelkäija oli 20.11 Qwen3.8-27B adapterid. 15.12 radar-loendus:
371 repot inventuuris, neist 48 jooksu käsitsi üle vaadatud — loendusmeetod
on repo, mitte mudel: üks repo võib olla GGUF, deprecated koopia või
kogukonna fork.

**Teooria:** adapter on mudeli ja harnessi paari omadus, mitte mudeli
omadus. Register, mis loendab ainult mudeleid, loendab selle kihi kas
olematuks või baasmudeli võiduks. Kaardile kuuluvad väljad: baasmudel +
versioon (revision), harness + versioon, reasoning-tase treeningul,
tööriistade komplekt, API vorm (siin openai-completions, mitte Responses —
adapterit ei treenitud ega hinnatud Responses API peal) ja tokenizeri
režiim (siin --tokenizer-mode hf; vLLM oma Qwen4 rendereriga hindamata).

## 2. Kolme taseme probleem: üks lause süsteemipromptis

**Fakt:** Qwen4 chat template vahetab süsteemipromptis ühe lause, mis ütleb
mudelile reasoning-taseme (low/high/xhigh). Ühel tasemel treenitud adapter
näeb ainult üht lausevarianti ja võit ei kandunud teistele tasemetele
usaldusväärselt üle. Varasem xhigh peal treenitud Qwen4 preview-adapter
kaotas baasi vastu high tasemel Terminal-Benchil 10,6 punkti ja low
tasemel SWE-bench Prol 17,6 punkti (07.12 teade). Harnesside vahel samal
tasemel kandus võit paremini üle (Qwen3.8-27B varased katsed).

**Fakt (retsept):** 447 ülesannet dubleeriti kolmele tasemele; iga GRPO
samm arvutab iga taseme kaotuse eraldi ja keskmistab kolm kaotust, iga tase
üks kolmandik uuendusest. Tööriistakutsude eelarve sama kõigil tasemetel;
pikkuse karistus kasvab lineaarselt esimesest tokenist ja jõuab laeni 8k /
16k / 32k tokeni juures (low/high/xhigh). Tasu: verifier 0/1; lahendatud
rollout saab pikkuse karistuse 0,2 × min(1, tokenid/L) ja tööriista boonuse
0,2 × max(0, 1 − kutsed/30). Riistvara kaardil: 4× B300 ühel sõlmel
(vLLM 2, treener 2); treeningu hind ja kestus avaldamata. Õppimismäär
2e-5 konstantne, gradient accumulation 22.

## 3. Tulemused: kuus seadistust, kõik intervallid sisaldavad nulli

Hindamine tootja enda: Pi 1.8.0, temperatuur 1,0, 100 sammu piir, HF
Sandboxid internetiga, 3 katset ülesande kohta (avg@3), paarikaupa samadel
ülesannetel. Terminal-Bench 2.1: 89 ülesannet, 86 hinnatud mõlemale, 4 h
katse kohta. SWE-bench Pro hard: 51 raskeimat, 2 h katse kohta.

| Benchmark | Tase | avg@3 baas → adapter | Vahe [95% intervall] | Väljundtokenid lahendatud katse kohta | Tööriistakutsed |
|---|---|---|---|---|---|
| Terminal-Bench 2.1 | low | 66,9 → 62,4% | −4,5 [−10,7; +1,9] | 13,7k → 12,5k (0,91x) | 26 → 24 |
| Terminal-Bench 2.1 | high | 67,2 → 68,6% | +1,4 [−4,3; +6,8] | 14,3k → 12,9k (0,90x) | 27 → 24 |
| Terminal-Bench 2.1 | xhigh | 74,8 → 76,4% | +1,6 [−3,7; +6,8] | 37,4k → 33,4k (0,89x) | 43 → 40 |
| SWE-bench Pro hard 51 | low | 66,0 → 65,0% | −1,0 [−8,5; +6,9] | 25,2k → 16,9k (0,67x) | 52 → 46 |
| SWE-bench Pro hard 51 | high | 69,3 → 69,3% | 0,0 [−7,8; +8,5] | 26,0k → 18,8k (0,72x) | 54 → 45 |
| SWE-bench Pro hard 51 | xhigh | 84,3 → 84,3% | 0,0 [−5,2; +5,2] | 47,7k → 38,7k (0,81x) | 84 → 76 |

**Fakt:** keskmine täpsuse muutus kuue seadistuse peale −0,4 punkti,
väljundtokenid lahendatud katse kohta keskmiselt −19%. Kõik kuus 95%
bootstrap-intervalli (ülesannete peal) sisaldavad nulli: "sama täpsus" on
ausalt "vahe ei ole sellest valimist eristatav", mitte tõestatud võrdsus.
Suurim langus Terminal-Bench low −4,5 punkti intervalliga kuni −10,7.

**Fakt (tingimuse lõks):** tokenite ja tööriistakutsude keskmised on ainult
ülesannetel, mille mõlemad mudelid samal tasemel lahendasid (86-st 63/67/71
ja 51-st 42/42/45). Ülesanded, mille adapter kaotab ja baas võidab, kuluarvust
väljas. Hind lahendatud ülesande kohta kõigi katsete pealt (ka ebaõnnestunud
katsed sees) on avaldamata; sisendtokenid on avaldamata, kuigi vähem
tööriistakutsed tähendavad ka vähem konteksti uuesti lugemist.

**Arvutus:** pealkirja võrdlus "high adapter 21% vähem tokeneid kui low
baas" (18,8k vs 25,2k on 0,75x ehk −25% kaardi tabelis; 21% tuleb graafiku
teisest ülesannete komplektist, kus tokenid loetakse ainult kõigi näidatud
mudelite lahendatud ülesannetel). Kaks protsenti, kaks komplekti — register
hoiab komplekti koos arvuga.

## 4. Lihtne retsept võitis nutikad parandused

**Fakt:** neli jooksu võrreldi lõpust lõpuni Pi sees:

| Jooks | Keskmine avg@3 muutus | Väljundtokenid |
|---|---|---|
| Baseline (tavaline GRPO), samm 140 | −0,4 punkti | −19% |
| Filtreeritud andmed + kohandatud tasu, samm 150 | +2,9 | −7% |
| Filtreeritud + põrandaga tasu, samm 100 | +1,7 | −6% |
| Dr. GRPO J1c (mean-centered), samm 180 | +1,5 | −5% |

**Fakt (mehhanism, tootja analüüs):** kui kõik grupi rolloutid läbivad,
jääb tasudesse ainult tõhususe osa; GRPO jagamine standardhälbega võimendab
väikese pikkusevahe pass/fail signaali suuruseks ja kustutab taseme
sõltuvuse (high karistus kasvab poole aeglasemalt, tegur taandub välja).
Dr. GRPO eemaldab jagamise, aga koos filtreerimise ja põrandaga nõrgenes
pikkuse signaal nii, et tokenid langesid ainult 5–7%. Baseline hoidis
signaali tugeva: alati lahendatud ülesanded jäid sisse, normaliseerimine
jäi, karistus esimesest tokenist.

**Fakt (checkpointi valik on osa retseptist):** samm 100: +0,7 punkti, −12%
tokeneid. Samm 120: −12,8 punkti, −28%. Samm 140 valiti: −0,4, −19%.
Samm 150: SWE-bench low −7,8 punkti. Treeningukõverad üksi ei näidanud,
kas ülesanded ikka lahenduvad; valik tehti iga taseme lõpp-hindamisega.
Sammude 1–20 vs 101–120 keskmine väljund: low 8,9k → 6,7k (−25%), high
10,3k → 8,4k (−19%), xhigh 18,8k → 16,2k (−14%); sammu 150 juures high
6,5k ja low 6,4k — tasemed olid kokku sulamas. Grupid, kus kõigil
rolloutidel sama tasu (gradienti ei anna): 31% → 40%.

**Teooria:** see on sama muster nagu pakis 122 (Hydra: puhas RL ilma SFT-ta)
ja pakis 134 (Nibbling: RL ülesannetest alles 11,4%): detsembri
tõhusustreeningus otsustab tasu kuju ja checkpointi valik rohkem kui
algoritmi nimi. Registri väli: valitud checkpointi samm ja valiku komplekt,
mitte ainult jooksu nimi.

## 5. Aususe märked ja augud

**Fakt:** tootja kontrollis enne release'i, et päringud jõudsid õige mudelini
ja hinded vastasid logidele. SWE-bench Prol vastuselekke tõendit ei leitud;
Terminal-Benchil vaatasid mõlemad mudelid mõnel ülesandel avaldatud
lahendusi (internet oli sandboxis lahti); nende ülesannete eemaldamine
muutis tulemust alla ühe punkti. Taristu vead jooksutati uuesti, lõpetamata
jäeti mõlemal poolel välja, agendi timeout loeb ebaõnnestumiseks.

**Fakt (augud):** sõltumatut kordust ei ole. Eesti keele number puudub ja
ülesanded on ingliskeelsed koodi/terminali ülesanded. Teise harnessi
ülekannet selle adapteri peal ei mõõdetud. Sisendtokenid, seinakell ja hind
lahendatud ülesande kohta avaldamata. Adapteri faili suurus ja parameetrite
arv kaardil avaldamata. Baasmudeli revision on kaardil kirjas (849378c8) —
hea tava, mida enamik release'e ei tee.

**Tõenäoline:** adapteri võit on osalt Pi tööriistade ja prompti vormi
õppimine, mitte üldine koodivõime; teise harnessi peal võib osa võidust
kaduda nagu tasemete vahel kadus. Kontroll on teema 570 protokoll.

## 6. Registri väljad sellest pakist

1. Harness + versioon + API vorm + tokenizeri režiim adapteri kaardile.
2. Reasoning-tase treeningul ja hindamisel eraldi väljadena; ühe taseme
   adapteri number teisel tasemel on eraldi mõõtmine, mitte eeldus.
3. Kuluarv koos tingimusega: mõlema lahendatud ülesanded vs kõik katsed;
   väljund- ja sisendtokenid eraldi.
4. Valitud checkpointi samm, valiku komplekt ja kõrvale jäetud
   checkpointide arvud.
5. Adapteri loendusmeetod: repo, jooksu või paari (baas × harness) järgi;
   371 repot (15.12 radar) ei ole 371 mudelit.

## Järjekorda lisatud

569. Harness-adapterite loendus 2027-01: harness-adapter sildi repode arv
meetodiga (repo / jooks / baas×harness paar), deprecated ja GGUF koopiate
osa, kogukonna vs HF enda osa (pakist 163).
570. Pi adapteri ülekande protokoll: sama adapter OpenCode ja Hermes sees
samadel ülesannetel, eesti koodiülesannete komplekt pakist 69 eesti
käsklusega, hind lahendatud ülesande kohta sisendtokenitega (pakist 163).
571. Taseme-lause katse: kas reasoning-taseme lause muutmine süsteemipromptis
üksinda liigutab adapteri käitumist, low/high/xhigh laused ristis (pakist 163).
