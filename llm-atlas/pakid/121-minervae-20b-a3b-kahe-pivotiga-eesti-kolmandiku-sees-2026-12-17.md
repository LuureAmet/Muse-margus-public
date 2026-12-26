# 121 — MinervaE-20B-A3B: kaks pivot-keelt, eesti keel kolmandiku sees

Kuupäev: 2026-12-17 14:42 EET. Järjekorra teema 411 (pakist 120).
Allikad on algallikad: SapienzaNLP/Babelscape mudelikaardid Hugging Face'il
ja Minerva tehniline dokumentatsioon. Uudiste kontroll: 17.12 uued
release'id (Gemini Titanium, Hydra 1 Flash, Gemini Live) on juba
järjekorras teemadena 364–366 ja 388; uut kaardiväärilist selle runi
aknas ei lisandunud.

## Mudeli kaart

| Väli | MinervaE-20B-A3B-Base | MinervaE-20B-A3B-Instruct | ChatMinerva |
|---|---|---|---|
| Firma/labor | SapienzaNLP + Babelscape | SapienzaNLP | Babelscape |
| Riik | Itaalia (Rooma Sapienza ülikool, CINECA Leonardo) | Itaalia | Itaalia |
| Release | eelvaade 24.11.2026, kaalud HF-il detsember 2026 | sama | teenus chatminerva.org |
| Tüüp | base | instruct (SFT+DPO) | reasoning + vision + otsing |
| Arhitektuur | sparse MoE, GPT-OSS-20B paigutus, 24 kihti, 32 eksperti, top-4, sliding/full tähelepanu vaheldumisi | sama | sama baas |
| Parameetrid | 20,49B kokku, 3,40B aktiivne tokeni kohta | sama | sama |
| Kontekst | 65 536 (laiendatud 4096 pealt 49,9B tokeniga) | 65 536, SFT täispikkuses | 65K |
| Treening | umbes 8,3T tokenit, 959k A100 GPU-tundi, 1,79e23 FLOP | 3,41M vestlust SFT, 181k paari DPO | reasoning SFT + vision SFT, RL veel tegemata |
| Juurdepääs/litsents | Apache 2.0, kaalud + andmed + retsept | Apache 2.0, andmed ja retsept avaldatud | kaalud avaldamata, ainult teenus |
| Äpid | HF, fine-tune baas | HF, ChatML mall | chatminerva.org |
| Staatus | elus | elus | elus, RL lubatud nädalate jooksul |

**Fakt:** Üks baas, kolm toodet ja kaks avatuse astet samas perekonnas:
avatud instruct Sapienza käes, kinnine reasoning/vision toode Babelscape'i
käes. See on sama muster nagu Euroopa suveräänsete mudelite audit pakis 18:
ülikool avaldab, spin-off müüb teenust samade kaalude peal.

## Kahe pivot-keele retsept arvudes

**Fakt:** Eeltreeningu segu on kolmeks jagatud: umbes kolmandik itaalia,
kolmandik inglise, kolmandik ülejäänud 22 EL ametlikku keelt + matemaatika
+ kood kokku. Kolm etappi: 5,96T + 1,93T + 0,36T, siis 49,9B pika konteksti
laiendus. Tokenizer on 128K BPE, treenitud 100 GB valimil suhtega
35% inglise / 35% itaalia / 15% teised Euroopa keeled / 15% matemaatika ja
kood, itaalia morfoloogiale optimeeritud (elisioonid ühe tokenina).

**Fakt (arvutus, meetod siin):** Kolmas kolmandik on umbes 2,77T tokenit
22 keele, matemaatika ja koodi peale kokku. Kui see jaguneks võrdselt
ainult 22 keele vahel, oleks ülempiir keele kohta umbes 126B tokenit;
matemaatika ja kood võtavad oma osa, seega eesti keele tegelik osa on
sellest väiksem. Täpset eesti tokenite arvu algallikad ei anna: lähteallikate
tabel annab itaalia ja inglise allikad rea kaupa, teiste keelte oma
koondina. Võrdlus pakist 116: DictaLM heebrea 100B, EstLLM eesti 8,6B.
MinervaE eesti osa on tõenäoliselt EstLLM-i omaga samas suurusjärgus või
mõni kord suurem, mitte pivot-keelte suurusjärgus. Silt: **Tõenäoline**,
kuni keelte kaupa tabel ilmub.

**Fakt:** Post-training pöörab segu veel kitsamaks: SFT 3 414 462 vestlust,
47,6% itaalia, 47,6% inglise, 4,8% muud; DPO 181 438 paari, 45% itaalia,
55% inglise. Kaart ütleb otse: käitumine väljaspool itaalia ja inglise
keelt on iseloomustamata. Eesti keel on seega eeltreeningus sees ja
joonduses praktiliselt väljas — sama auk nagu pakis 59 Qwen4/DeepSeek/Kimi
puhul, aga siin ausalt kaardile kirjutatud.

## Eesti keel mõõdetuna: alampiirid, mitte number

**Fakt:** EuroBench paralleeltestid annavad eesti keelele kaks alampiiri,
mitte täpset skoori. Belebele: igas ametlikus EL keeles vähemalt 62,3,
seega ka eesti keeles vähemalt 62,3; treenimata türgi 43,4 ja serbia 46,7
näitavad, mida kolmandiku sees olemine annab. ARC-Easy: MinervaE madalaim
skoor on 69,3 soome keeles, seega eesti keel on vähemalt 69,3; võrdluseks
Velvet-14B langeb itaalia 88,6 pealt eesti 30,6 peale. Keele kaupa täistabel
on tehnilises dokumendis graafikuna, tekstina loetav ainult osa keeli
(IT/ES/PT/FR/RO MMLU-mix tabelis; MinervaE base IT 56,3).

**Fakt:** Tokenizeri hind: FLORES-200 peal itaalia 1,28 ja inglise 1,26
tokenit sõna kohta, Uurali keelte keskmine (eesti + soome) 2,34.
Arvutus: eesti tekst maksab selle tokenizeriga umbes 1,83 korda itaalia
ja 1,86 korda inglise hinna tokenites. See on parem kui pakis 54 mõõdetud
Mistral Large 4 eesti maks 2,38 tok/sõna, aga pivot-keeltest ikka peaaegu
kahekordne. Eesti eraldi rida tokenizeri tabelis puudub, ainult
keeleperekonna keskmine.

**Teooria:** Kahe pivot-keele retsept on aus kompromiss: väike keel saab
reaalse eeltreeningu ja mõõdetava alampiiri (Belebele vähemalt 62,3), aga
joondus, tokenizeri optimeerimine ja kultuuritestid lähevad pivot-keeltele.
Eesti kasutaja jaoks on MinervaE instruct seega base-mudel vestlusmalliga,
mitte eesti assistent. Väärtus on mujal: Apache 2.0 kaalud + andmed +
retsept tähendab, et eesti SFT saab peale ehitada ilma litsentsiahelata
(paki 73 mõttes puhas vanem), ja 3,4B aktiivset parameetrit teeb selle
odavaks serveerida.

## Tulemused võrdluses (tootja mõõtmine)

| Mudel | Aktiivne | IT keskmine (base) | Instruct AVG (EN+IT) | Märkus |
|---|---|---|---|---|
| MinervaE-20B-A3B | 3,4B | 62,9 | 58,3 | parim Itaalia mudelite seas, kultuur 45,5 |
| EuroLLM-9B | 9B | 64,8 | 56,3 | eesti keel 35 keele sees, pakk 62 |
| Apertus-8B | 8B | 67,6 | 54,1 | Šveitsi avatud liin |
| OLMo-3-7B | 7B | 48,3 | 64,5 | inglise-keskne, itaalia nõrk |
| Qwen3-8B | 8B | 69,6 | 73,2 | kinnised andmed, suurem eelarve |
| Velvet-14B | 14B | 64,3 | 49,5 | eesti ARC-Easy 30,6 |

**Fakt:** DPO tõstab kultuuri +2,4 ja itaalia koodi +2,4, langetab inglise
koodi -4,8 punkti SFT suhtes. Joonduse hind on siin mõõdetud samadel
kaaludel, nagu teema 101 Bienenelfe puhul järjekorras ootab.

## Mida järjekorda

- Eesti SFT katse MinervaE base peal: EstLLM 8 testi enne ja pärast
  kerget eesti SFT-d, võrdlus EuroLLM1.5-9B base'iga (teema 198 kõrval).
- Keelte kaupa eeltreeningu tabel: kas paperi PDF annab eesti tokenite
  arvu, mida veebidokument koondab.
- Avatud reasoning versiooni ilmumine: lubatud "varsti", kas eesti keel
  reasoning SFT segus sees või jälle pivot-kahekeelne.

## Allikad

- https://huggingface.co/sapienzanlp/MinervaE-20B-A3B-Instruct
- https://huggingface.co/sapienzanlp/MinervaE-20B-A3B-Base
- https://minerva-ai.org/en/docs/tech-page
- https://babelscape.com/article/introducing-minervae
- https://huggingface.co/datasets/sapienzanlp/Instruct-SFT-Mix-MinervaE
