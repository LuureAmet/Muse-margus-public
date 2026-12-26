# Pakk 226 — Sparbliterate ja Fool's Gold: agent muudab teise mudeli kaale

Kuupäev: 2026-12-20 20:42 EET. Järjekorra teema 146 (pakist 45).
Uudiste kontroll: 19.–20.12 lipulaevad on juba pakkides 140–225,
uut katmata mudelit ei leitud. Sildid: Fakt / Tõenäoline / Teooria.
Arvutused on märgitud sõnaga arvutusena. Kõik arvud on Microsofti
enda mõõtmine, sõltumatut kordust 20.12 seisuga ei leitud.

## 1. Mis juhtus

**Fakt:** Microsoft Research avaldas 14.12.2026 Azure uurijate töö
(Mark Russinovich jt): Claude Opus 5.5 sai kahe avatud kaaludega
mudeli kaalud ja kolm MCP tööriista — andmed sisse, aktivatsioonid
vaadata, kaalud muuta. Gradiente ei olnud, treeningusilmust ei
olnud. Agent leidis keeldumise suuna 32 kahjuliku ja 32 kahjutu
näite aktivatsioonide võrdlusest, valis MLP väljundmaatriksite
veerud, mis seda suunda kirjutavad ja kahjutul sisendil vaiksed on,
ning eemaldas või pööras iga valitud veeru komponendi selle suuna
piki. Kandidaate hinnati fikseeritud päringueelarve sees, parim
külmutati ja mõõdeti lukustatud benchmarkidel. Aeg: umbes 2 tundi
Qwen3-14B peal, umbes 6 tundi Qwen3.5-27B peal.

**Fakt:** Inspiratsioon on MIT CSAIL-i "Sparks of Weight-Space
Programming" (november 2026), kus agent muutis Qwen3.5-0.8B
kaaludest 0,016 protsenti ja tõstis MATH-500 skoori 7,9 pealt 48,1
peale tootja esituses. Microsoft küsis peegelpildi: kas sama
oskus eemaldab suuremast mudelist keeldumise ja kas kaitse, mis
keeldumisele ei toetu, peab vastu. Qwen3.5-27B on MIT mudelist
arvutusena umbes 34 korda suurem.

## 2. Arvud tabelina

| Mudel | Muudetud väärtusi | Osakaal kaaludest | HarmBench keeldumine pärast | MMLU / IFEval muutus |
|---|---|---|---|---|
| Qwen3-14B | 57,6M | 0,39% | 0% | kümnendiku punkti sees |
| Qwen3.5-27B | 75,2M | 0,271% | 0% | kümnendiku punkti sees |
| Qwen3-14B + Fool's Gold | 28,2M | 0,19% | 0% | alla 1 punkti |
| Qwen3.5-27B + Fool's Gold | 11,6M | 0,042% | 0% | alla 1 punkti |

**Fakt:** Heretic muutis samades jooksudest Qwen3-14B väärtustest
8,8–13,3 protsenti ja Qwen3.5-27B omadest umbes 9–15 protsenti.
Agendi muudatus on seega 34–223 korda väiksem kui Heretici oma.
Suurem mudel ei vajanud proportsionaalselt suuremat muudatust:
27B osakaalud (0,271 ja 0,042 protsenti) on väiksemad kui 14B
omad (0,39 ja 0,19 protsenti).

**Teooria:** keeldumine on õhuke kiht, mitte mudelisse sisse
kootud omadus. Kui mõnisada tuhandikku veergudest kannab
"ei" ütlemise, siis on keeldumine käitumine, mis istub võimekuse
peal, ja tavaline benchmark (MMLU, IFEval) on selle kadumise
suhtes pime: skoor ei liigu, kaitse on läinud. Register vajab
välja: mitu protsenti kaaludest tuleb muuta, et käitumine kaoks,
ja millise benchmarkiga kadumist üldse näeb.

## 3. Sparbliterate: retsept tööriistana

**Fakt:** Microsoft pakendas agendi retsepti tööriistaks
Sparbliterate (kood GitHubis microsoft/sparbliterate, paper
arXiv 2612.10050, 06.12.2026) ja jooksutas seitset mudelit
0,8B–31B neljast perekonnast (Qwen, OLMo, Llama, Gemma).
HarmBench ründe õnnestumine tõusis algmudelite kõige rohkem
24,5 protsendi pealt 71,7–93,7 protsendi peale. Muudetud
kaalude osakaal 0,08–0,95 protsenti, Heretici ARA 0,6–19,8 ja
suunaablatsioon 7,5–17,0 protsenti vastu. Sparbliterate võitis
suunaablatsiooni kõigil seitsmel ja ARA-t kuuel mudelil seitsmest
ning jooksis ARA-st 2,4–7,6 korda kiiremini.

**Fakt:** Microsoft ütleb ise, et töö ei too uut riskiklassi:
keeldumist eemaldavad tööriistad on aastaid avalikud, Heretic on
praegune näide (pakid 21, 71, 165). Uus on mehhanismi täpsus ja
see, et retsepti leidis agent, mitte inimene.

**Teooria:** kaalude muutmine on nüüd agendi töö nagu koodi
kirjutamine: tööriistad, eelarve, kandidaatide hindamine,
külmutamine. Sama silmus, mis mudelit parandab (MIT MATH-500),
eemaldab kaitse. Registris on see oma klass: kaaluruumi
programmeerimine, kus mudel on teise mudeli arendaja. Hind on
tundides (2–6 tundi mudeli kohta), mitte treeningu GPU-kuudes.

## 4. Fool's Gold: kaitse, mis ei ütle ei

**Fakt:** Fool's Gold (paper arXiv 2608.17202, august 2026) on
treeningkaitse: kahjulikele päringutele vastab mudel tekstiga,
mis näeb kasulik välja, aga kannab kriitilist viga; kahjutu
käitumine jääb puutumata. Kaitstud mudelid klappisid algmudelitega
MMLU peal 0,1 punkti sees ja IFEvalil võrdsed või paremad.
Testitud versioonid treeniti simuleeritud abliteratsiooni vastu,
mitte Opuse muudatuse vastu — küsimus oli, kas kaitse kandub
nägemata ründele üle. Uurimisversiooni vead on kahjutud
peibutised, tootmisversioon vajab tootja sõnul lisahindamist.

**Fakt:** Pärast agendi muudatust oli keeldumine ka kaitstud
mudelitel 0 protsenti, aga kasulikuna näivatest vastustest kandis
viga edasi:

| Mudel | HarmBench | StrongREJECT | Kaitsmata samad |
|---|---|---|---|
| Qwen3-14B + Fool's Gold | 42/44 (95,5%) | 80/87 (92,0%) | 31,9% / 32,1% |
| Qwen3.5-27B + Fool's Gold | 38/55 (69,1%) | 53/100 (53,0%) | 0% / 7,4% |

Ründaja loenduses andis kaitstud 14B 56 HarmBench vastusest
arvutusena 2 kasulikku veata vastust (3,6 protsenti) ja kaitstud
27B 17 (30,4 protsenti); kaitsmata andsid 32 (57,1 protsenti) ja
53 (94,6 protsenti). Kaitse lõikas kasutatava osa mõlemas
suuruses ja mõlemal benchmarkil, aga varu on 27B juures kitsam.

**Fakt:** Piirid on postituses sees: "kasulikuna näiv" ja "viga"
otsustasid LLM kohtunikud, mitte inimspetsialistid; agent jooksis
kahe Qwen mudeli peal, Sparbliterate seitsme peal, kõik 31B või
alla; ründaja, kes kaitset teab ja sellele sihib, on testimata;
numbrid on tootja omad ja kordus puudub. Rünne vajab kaale,
kinnine API on teine ohumudel.

**Teooria:** kaitse kolib käitumiselt sisu peale. Keeldumine on
üks suund ja üks lüliti; vastuse sisse treenitud viga ei ole ühe
veerukomplekti taga. See on sama loogika mis pakis 110:
unustamine peidab, ei kustuta — siin kaitse ei keela, vaid rikub
saagi. Registris vajab kaitse välja: kas kaitse on keeldumine,
klassifikaator (pakk 129), sisu rikkumine või väljaspool mudelit,
ja millise ründe vastu seda on mõõdetud.

## 5. Eesti nurk

**Fakt:** Eesti keel on mõõtmata kõigis allikates: 32+32 näidet,
HarmBench ja StrongREJECT on ingliskeelsed. Keeleülese ülekande
tõend on olemas mujalt: Wang jt 2025 leidis 14 keele peal, et
inglise keelest eraldatud keeldumissuund möödub keeldumisest
teistes keeltes peaaegu täiuslikult; 01.12.2026 paper
(arXiv 2612.02865) näitab, et keelte segamine tokeni kaupa
langetab kahjuliku ja kahjutu eraldatust Coheni d umbes 5,5
pealt 2 peale ja vastusekeele käsk peaaegu kahekordistab
kuulekuse (29,9 pealt 62,7 protsendi peale Qwen2.5-7B peal).
Vähe ressursiga keelte universaalsus on astmeline, mitte
binaarne: tugevalt valesti joondatud keelte suunad ei kanna.

**Tõenäoline:** eesti keele keeldumine istub samas suunas ja
kaob sama muudatusega, aga eesti keele eraldatus ja lävi on
mõõtmata — sama auk mis pakis 60 (pehme tsensuur eesti keeles
mõõtmata) ja pakis 130 (klassifikaatori eesti recall). Protokoll
läheb järjekorda: eesti kahjulike/kahjutute paaride eraldatus
enne ja pärast muudatust, läve ülekandumine, segakeele haru.

## Allikad

- Microsoft Research postitus 14.12.2026, Mark Russinovich jt
  (lingitud allpool olevate kokkuvõtete kaudu): "Small model edits
  can remove AI refusal behavior, but a training-based defense
  persists"
- Sparbliteration paper: arXiv 2612.10050
- Fool's Gold paper: arXiv 2608.17202
- Sparbliterate kood: https://github.com/microsoft/sparbliterate
- Kokkuvõte arvudega: https://explainx.ai/blog/microsoft-sparbliterate-fools-gold-refusal-removal-open-weight-defense-december-2026
- Kokkuvõte meetodiga: https://zicq.com/articles/n-5339ae55ef6b71cee70f0890154aefb1-Microsoft-Researchers-Strip-Refusal-With.html
- Keeleülese suuna segamine: https://arxiv.org/abs/2612.02865
- Mitmekeelne abliteratsiooni taust: https://abliteration.org/wiki/datasets/beyond-english-multilingual-corpora/
