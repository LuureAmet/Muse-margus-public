# Pakk 288 — Dust kirjutab 3D programmi, slm-125m mõõdab joonduse hinda

Kuupäev: 2026-12-22 19:12 EET. Uudiste kontroll: 22.12 HF päevakiri ja
päeva release-nimekirjad. Kaks katmata asja: Sandflow Dust pere
(15.12, atlases varem ainult litsentsi kontekstis pakis 73) ja
Huggyb slm-125m post-trainingu algus (22.12). Grok 4.8 ikka
ilmumata, nädal 21.–27.12 käib.

## 1. Dust 2B / 4B / 9B (Sandflow, Lyon, Prantsusmaa)

| Väli | Väärtus |
|---|---|
| Nimi | dust-research-v1-2b / 4b / 9b |
| Labor / riik | Sandflow (varem Chat3D), Lyon, Prantsusmaa |
| Release | 2026-12-15 teade ja kaalud HF-il |
| Tüüp | pilt/tekst → 3D programmi kood (mitte mesh) |
| Baas | Qwen3.5-2B / 4B / 9B, stock arhitektuur, remote code'i ei vaja |
| Sisend | 1–4 pilti, vaateleht või lause |
| Väljund | Sand3D Python: nimetatud osad, millimeetrimõõdud, mis mille peal seisab |
| Juurdepääs | kaalud CC BY-NC 4.0, Sand3D teek Apache 2.0, 6 andmestikku CC BY 4.0 |
| Äpid | vLLM / Transformers, kogukonna GGUF ja ComfyUI sõlmed |
| Silt | Fakt teate ja kaardi kohta, skoorid tootja mõõtmisel |

**Fakt:** retsept on kolm osa. Esiteks keel: Sand3D programm on
mediaanis 2,8 korda lühem kui sama CAD osa Blender Pythoni programm,
sest osa pannakse teise osa nimetatud tahule, mitte koordinaatidega
õhku. Teiseks andmed: 116 151 programmi kuues andmestikus, igaüks
agendi kirjutatud, käivitatud, vaadatud ja parandatud, sisse ainult
korduskäivituse ja kvaliteediläve järel. Kolmandaks tasu: RL hindab
välimust ja geomeetriat koos kolme kasutuskatsega — programm jookseb
hoiatusteta, osad on kinnitatud, suurus on tellitu. SFT on 2,7 mln
näidet (kirjuta pildist/tekstist, paranda mustandit, tõlgi teistest
keeltest Sand3D-sse), siis RL.

**Fakt:** tootja mõõtmisel, üks katse, greedy: Dust 9B ehitab
3DCodeBenchil 99,5 protsenti varadest, rigid F1 0,475; GPT-5.5
0,468, Claude Opus 5.5 0,485, GPT-6.2 Sol 0,537, suurim avatud
võrdlus Kimi K3.1 Pro (kuni 2,8T MoE) 0,438. CADBench 0,712,
Sand3D-Bench 0,666 (600 vara, treeningust väljas, aga tootja ise
ütleb: jaotusele lähedal). Suuruste jada 2B → 4B → 9B:
3DCodeBench 0,452 / 0,467 / 0,475 — arvutusena 2B pealt 9B peale
+5,1 protsenti suhteliselt, CADBench 0,686 / 0,694 / 0,712.
SFT viib baasid peaaegu nullist umbes kahe kolmandiku varadeni,
RL toob peaaegu kõik ehitama. Mõõdukatse: piirkasti korral jääb
enamik varasid kümnendiku sisse tellitud suurusest kõigil telgedel.
Kontroll 2B peal: Sand3D-s treenitu ehitab liigendvarasid peaaegu
kaks korda sagedamini kui algse SDK keeles treenitu, peamiselt
sest programmid ei jõua tokenipiirini.

**Fakt:** piirid kaardil sõnaselgelt: kõvad esemed, taimed, kivid,
maastik ja CAD osad; olendeid, loomi ja inimesi ei ehita. Väljund
on kood, mis käivitatakse kasutaja masinas — ComfyUI sõlmed
kontrollivad koodi, keelavad faili- ja võrgupääsu ja jooksevad
eraldi protsessis, Linuxil bubblewrap isolatsiooniga, Windowsil ja
macOS-il nõrgemalt. Litsentsikihid lahknevad: kaalud mitteärilised,
teek ja andmed äriliselt vabad. HF snapshot 22.12: 9B 478 like'i,
3882 allalaadimist, viimati muudetud 15.12.

**Teooria:** huvitav omadus ei ole 3D, vaid väljundi vorm.
Programm on muudetav, mesh ei ole: muuda ühte arvu ja vara järgneb.
See on sama nihe nagu tekstis vastuse asemel diff või tabeli asemel
valem. Teine kiht: väike mudel võidab mitte skaalaga, vaid keele
kujundamisega — sõnavara omanik parandas argumentide nimesid
agentide vigade järgi ja muutis vaiksed vead teadeteks. Keele
disain on siin treeningu osa, mitte liides. Eesti keel: nimetamata,
käskude keele katse puudub, järjekorda 952.

## 2. slm-125m DPO (Huggyb, üks autor)

| Väli | Väärtus |
|---|---|
| Nimi | Huggyb/slm-125m-dpo, pere slm-125m-sft / experiments / grid |
| Labor / riik | üks autor, riik kaardil nimetamata |
| Release | HF 2026-12-22 00:37 UTC |
| Tüüp | 125M GPT nullist, SFT järel DPO |
| Andmed | eeltreening FineWeb-Edu, SFT smol-smoltalk, DPO UltraFeedback binarized |
| Juurdepääs | kaalud Apache 2.0, 571 MB .pt, oma kood, mitte transformers |
| Silt | Fakt kaardi kohta, skoorid autori mõõtmisel |

**Fakt:** DPO üks epohh, 47 082 eelistuspaari (viigid ja üle
1025 tokeni paarid välja), 735 sammu x 64 paari, beta 0,1,
lr 1e-6. Valideerimine 320 paari: loss 0,693 → 0,585, eelistuse
täpsus 0,48 → 0,69 (arvutusena +21 punkti, juhuslik on 0,50).
Joonduse hind mõõdetud samal kaardil: SFT valideerimisloss
1,3951 → 1,4016, +0,5 protsenti. Ka kõrvalmõju kirjas: DPO õppis
UltraFeedbacki pikkuse kallutuse, vastused umbes 30 protsenti
pikemad ja lõpetavad ise harvemini.

**Fakt:** piirid kaardil ausalt: sorav inglise keel, väljamõeldud
faktid, juhiseid järgib lõdvalt, ohutustreeningut peale DPO epohhi
ei ole, aritmeetika ja täheloendus kehtivad ainult treenitud
promptivormidel. Checkpoint on pickle, kaart hoiatab
weights_only=False eest. Tokenizer on oma 32k BPE FineWebi peal,
ChatML kolme eritokeniga.

**Teooria:** väärtus ei ole mudel, vaid mõõtmise täielikkus väikesel
skaalal. Suured laborid avaldavad DPO/RLHF järel pealkirja skoori,
siin on samal kaardil eelistuse kasv, joonduse hind ja pikkuse
kallutus — kolm arvu, millest tavaliselt näidatakse ühte. Pere
nimi experiments/grid lubab sama baasi peal post-trainingu
võrdlusi; kas grid ilmub ja kas meetodid saavad sama protokolli,
on järjekorra 953 küsimus. Eesti keel nimetamata.

## 3. Loendus

Meetod: 2026-12-22 uudiste kontroll (HF päevakiri, päeva
release-nimekirjad), katmata nimetused otsinguga atlase kaustast
(dust-research 0 faili, slm-125m 0 faili), algallikad tootja
teade ja mudelikaart. Tulemus: katmata asju 2 (Dust pere 3 mudelit
ühe perena, slm-125m DPO), päris uusi 22.12 release'e 1/2, kaalud
väljas 2/2, äriliselt vabad kaalud 1/2 (slm Apache 2.0; Dust
CC BY-NC), sõltumatu skoor 0/2, eesti number 0/2, eesti keel
nimetatud 0/2. Grok 4.8 ikka ilmumata.

Järjekorda: 952 Dust eesti käskude katse ja programmi muudetavuse
mõõtmine (üks arvu muutus, kas vara järgneb); 953 slm-125m grid
ilmumine ja post-trainingu meetodite võrdlus sama baasi ja
protokolliga; 954 väljundi vormi register: programm versus mesh,
diff versus vastus, valem versus tabel, muudetavus mõõdikuna.

## Allikad

- Sandflow teade: https://sandflow.ai/press/dust-9b/
- HF päevakiri 22.12: https://news.flowsynt.com/hugging-face-roundup-2026-12-22/
- slm-125m-dpo kaart: https://huggingface.co/Huggyb/slm-125m-dpo
- Dust GGUF kajastus: https://huggingface.co/prithivMLmods/dust-research-v1-9b-GGUF
