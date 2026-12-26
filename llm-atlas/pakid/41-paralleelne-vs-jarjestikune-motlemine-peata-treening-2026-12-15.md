# Pakk 41 — Paralleelne proovimine vs järjestikune mõtlemine: kumb ostab täpsust odavamalt

Kuupäev: 2026-12-15 02:42 EET. Järjekorra teema 20 (pakist 13).
Uudiste kontroll samal runil: 1.–15.12.2026 kinnitatud 25 release'i
15 tootjalt ühe trackeri meetodiga, 15.12 uut mudelit ei leitud;
Lyria RealTime sulgemine juba järjekorras (teema 126).
Allikad URL-idega lõpus. Sildid: Fakt / Tõenäoline / Teooria.

## 1. Küsimus lihtsalt

Lisakulu saab kulutada kahel viisil.

- **Paralleelne:** küsi sama ülesannet N korda, vali vastus
  hääletuse või kontrollijaga (self-consistency, best-of-N).
- **Järjestikune:** üks ahel mõtleb pikemalt, parandab ennast,
  või mitu vooru ehitavad eelmise katse peale.

Mõlemad ostavad täpsust. Küsimus on hind õige vastuse kohta
ülesandetüübi kaupa — ja kus kumbki küllastub või laguneb.

## 2. Põhitulemus: raskus otsustab, mitte harjumus

**Fakt:** Snell jt (ICLR 2025, PaLM 2-S*, MATH 500 testiülesannet)
näitasid, et parim strateegia sõltub ülesande raskusest sama mudeli
jaoks (pass@1 järgi viis kvintiili). Raskuse järgi valimine andis
sama täpsuse üle 4x vähema testiaja arvutusega kui naiivne
best-of-N: parandused (revisions) 64 vs 256 proovi, PRM-otsing
16 vs 64 genereerimist.

| Ülesanne mudeli jaoks | Odavaim tee | Miks |
|---|---|---|
| Lihtne, esimene katse peaaegu õige | Järjestikune parandus | Viga on kohalik, parandus leiab selle |
| Keskmine | Otsing kontrollija vastu (beam/PRM) | Õige tee on olemas, vaja valida |
| Raske, vajab uut ideed | Paralleelne proovimine | Parandus jääb sama vale idee sisse |
| Väga raske (kvintiil 5) | Mitte kumbki | Mudelil ei ole õiget teed pakkuda |

**Fakt:** Sama töös: naiivne parandus keeras umbes 38% õigetest
vastustest tagasi valeks. Järjestikune ilma valikuta (hääletus või
kontrollija) võib seega täpsust kaotada, mitte võita.

**Fakt:** FLOPs-võrdluses võitis testiaja arvutus umbes 14x suuremat
mudelit lihtsatel ja keskmistel ülesannetel, mitte kõige raskematel
ega suure teeninduskoormuse korral. See on tingimuslik tulemus,
mitte üldseadus.

## 3. Uuem vastutulemus: järjestikune võidab sagedamini

**Fakt:** Sharma ja Chopra (arXiv 2511.02309, ICLR 2026 ülevaatusel)
võrdlesid võrdse tokenieelarve juures paralleelset self-consistency't
ja järjestikust täiustamist, kus iga ahel näeb eelmisi katseid:
5 avatud mudelit, 3 benchmarki. Järjestikune võitis 95,6%
konfiguratsioonidest, AIME-2025 peal kuni +46,7% (suhteline),
GPQA-Diamond peal +11 kuni +14,6%.

**Tõenäoline:** Vastuolu Snelliga on osaliselt definitsiooni vahe.
Snelli järjestikune oli parandus ilma eelnevate katsete hääletuseta;
uuem järjestikune on sisuliselt paralleelne + mälu: iga uus katse
teab, mida juba prooviti. Puhas paralleelne raiskab proove samade
vigade kordamisele.

**Teooria:** Õige jaotus ei ole paralleelne versus järjestikune,
vaid mälu versus mäluta. Proov, mis ei tea teistest proovidest,
maksab sama vea eest mitu korda. Agentide puhul on see sama õppetund
nagu pakis 29: raamistik loeb rohkem kui mehhanism.

## 4. Küllastus ja lagunemine

**Fakt:** Paralleelne küllastub esimesena: hüpe 1 pealt 4–8 proovile
annab enamiku kasust, 16–32 pealt edasi muutub vastus harva.
Põhjus on struktuurne: hääletus saab valida ainult vastuse, mida
mudel juba piisava tõenäosusega toodab. Katvus (pass@N) kasvab,
valik ei järgne.

**Fakt:** Best-of-N kontrollijaga võib suure N juures laguneda:
kontrollija eelistab enesekindlat, pikka või libedat valevastust,
ja rohkem proove tähendab rohkem võimalusi kontrollijat petta.
See on sama Goodharti mehhanism nagu RL üleoptimeerimine
(Gao jt 2022). Optimaalne N on lõplik ja sõltub kontrollija
kvaliteedist, mitte ainult generaatorist.

**Fakt:** Järjestikune küllastub hiljem, aga tal on sein:
üleliigne mõtlemine (overthinking) — mudel kontrollib õiget vastust
korduvalt ja võib selle valeks ümber mõelda. Pakis 13 mõõdetud:
reasoning mudelid umbes 18x rohkem tokeneid lihtsal matemaatikal,
mõnikord madalam täpsus.

| Risk | Paralleelne | Järjestikune |
|---|---|---|
| Küllastus | Kiire, 4–8 proovi | Hilisem, ülesandest sõltuv |
| Lagunemine | Kontrollija petmine suure N juures | Õige vastuse ümbermõtlemine |
| Viivitus | Madal, proovid korraga | Kõrge, voorud üksteise järel |
| Hind | N x täisproov | Üks pikk ahel, vahemälu aitab |
| Vajab | Valijat (hääletus/kontrollija) | Peatumisoskust |

## 5. Peatumine kui treenitav oskus

Kolm mõõdetud lähenemist RL tasus pikkuse karistusega:

| Meetod | Mudelid | Pikkus | Täpsus | Märkus |
|---|---|---|---|---|
| Kohanduv pikkusekaristus, karistab tokeneid pärast esimest õiget vastust (AWS AI Labs, ACL Findings 2026) | Qwen3 8B / 32B | -28% / -40% | -1,6 / -2,5 punkti | AUCOAA 76,6, +5 baasist; treenitud ainult matemaatikal, hinnatud 7 ülesandel |
| ARLCP: peegelduse + pikkuse karistus raskuse järgi (Zhejiang/MYbank, arXiv 2602.12113) | R1-Distill-Qwen 1,5B / 7B | -53,1% / -35,0% | +5,8% / +2,7% | Väiksem mudel võitis mõlemas: lühem ja täpsem |
| Kohanduv tasu: karistus kasvab kui täpsus kõrge, lõdveneb kui langeb (Cornell, arXiv 2505.18298) | RL reasoning mudelid | Tugev lühenemine | Säilib suures osas | Fikseeritud karistus kas variseb kokku või ei mõju |

**Fakt:** Fikseeritud pikkusekaristus on habras: liiga suur varistab
mudeli liiga lühikeseks, liiga väike ei mõju. Töötavad variandid on
kõik kohanduvad — karistus sõltub raskusest, täpsusest või sellest,
kas õige vastus on juba käes.

**Tõenäoline:** Peatumine on omaette võime, mitte pikkuse vastand.
ARLCP 1,5B tulemus (lühem ja täpsem korraga) näitab, et osa
mõtlemisest oli puhas müra, mille eemaldamine aitas mõlemat.

## 6. Varajane peatumine ilma treeninguta

**Fakt:** Adaptive-Consistency (Aggarwal jt, EMNLP 2023): proovi
ühekaupa ja peatu, kui enamus on piisavalt kindel. 17 andmestikku,
3 mudelit: proovide arv keskmiselt 3,3x väiksem (kuni 7,9x),
täpsuse langus keskmiselt alla 0,1%. Lihtsad ülesanded maksavad
vähe, rasked saavad täiseelarve.

**Fakt:** ESC (early-stopping self-consistency) teatas kuni 84%
kulu kokkuhoiust libiseva akna üksmeele peal peatumisega.
Arv on tootja/paberi meetodiga, mitte sõltumatu kordus.

**Fakt:** Üksmeel ühe ahela sees ei ole sama mis üksmeel proovide
vahel: 3520 peatumisreegli eelregistreeritud sõel (arXiv 2609.09989)
leidis, et ahela vahepealsete vastuste kokkulangemine ei tähenda,
et mõtlemine on lõppenud. Reegel, mis säästis 32% tokeneid, peatas
ühe üheksast korrast vastusel, mille ahel hiljem ise hülgas —
enamasti lõigates ära paranduse, mille mudel oleks teinud.

**Teooria:** Peatumissignaal peab mõõtma lõpetatust, mitte
kordumist. Proovide üksmeel mõõdab jaotust, ahela üksmeel mõõdab
inertsi. Eesti keele puhul lisandub pakist 40: kui ahel mõtleb
inglise keeles, on peatumine odav, sest token on odav; eesti ahela
puhul maksab iga lisavoor 2,26x tokenimaksu.

## 7. Ülesandetüüpide kaart

| Ülesanne | Soovitus | Põhjendus |
|---|---|---|
| Matemaatika, kontrollitav vastus | Järjestikune + hääletus, kohanduv peatumine | Vastuseid saab võrrelda, parandus töötab |
| Kood, testid olemas | Paralleelne + test kui kontrollija | Test on aus kontrollija, petmine raske |
| Kood, teste ei ole | Järjestikune parandus | Kontrollija on nõrk, best-of-N laguneb |
| Faktiküsimus | Paralleelne hääletus väikese N-ga | Teadmine kas on või ei ole, pikk mõtlemine ei loo seda |
| Avatud tekst, stiil | Üks proov, järjestikune toimetus | Hääletus ei tööta, vastuseid ei saa võrrelda |
| Agent, tööriistad | Järjestikune mälu ja otsustuskiht (pakk 36) | Iga samm muudab maailma, paralleelne katse kallis |
| Klassifitseerimine | Otsustusmudel, mitte kumbki | Pakk 36: hind sisendil, decode puudub |

## 8. Mudeli kaardi väljad sellest pakist

Lisada kaardile: `proovimise strateegia` (paralleelne/järjestikune/
segatud), `valija` (hääletus/kontrollija/test/inimene),
`peatumismeetod` (treenitud karistus/kohanduv konsensus/fikseeritud
eelarve), `hind õige vastuse kohta strateegia kaupa`. Ilma nende
väljadeta ei ole kahe mudeli täpsus võrreldav, sest sama mudel
erineva strateegiaga on erinev toode.

## 9. Kuumad leiud

1. **Fakt:** Raskuse järgi strateegia valimine andis sama täpsuse
   üle 4x vähema arvutusega kui naiivne best-of-N (Snell jt,
   MATH, PaLM 2-S*). Lihtne ülesanne tahab parandust, keskmine
   otsingut, väga raske ei saa kummastki abi.
2. **Fakt:** Võrdse eelarve juures võitis mäluga järjestikune
   täiustamine puhast paralleelset hääletust 95,6%
   konfiguratsioonidest (5 mudelit, 3 benchmarki, arXiv
   2511.02309). Miks oluline: proov ilma mäluta maksab sama vea
   eest mitu korda.
3. **Fakt:** Naiivne parandus keeras umbes 38% õigetest vastustest
   valeks (Snell jt). Järjestikune ilma valikuta võib täpsust
   kaotada.
4. **Fakt:** Peatumine on treenitav: ARLCP 1,5B mudelil -53,1%
   pikkust ja +5,8% täpsust korraga; kohanduv karistus Qwen3-32B
   -40% pikkust -2,5 punkti eest. Fikseeritud karistus ei tööta,
   kohanduv töötab.
5. **Fakt:** Proovide üksmeel säästab (3,3x vähem proove, alla
   0,1% täpsuse langust, EMNLP 2023), aga ahela sisene üksmeel
   petab: 32% säästu juures üks peatumine üheksast lõikas ära
   paranduse, mille mudel oleks teinud (arXiv 2609.09989).

## 10. Uued järjekorra teemad

- Eesti keele paralleelne vs järjestikune mõõtmine ühe protokolliga:
  GSM-Symbolic eesti mallid, N=1/4/8/16 hääletus vs üks pikk ahel
  vs mäluga täiustamine, hind õige vastuse kohta (ühendab teema 128).
- Kontrollija petmise mõõtmine eesti keeles: best-of-N kõver
  N=1..64, kus tipp on ja kas eesti kontrollija laguneb varem.
- Peatumistreeningu kordus avatud eesti mudelil: ARLCP retsept
  EstLLM/Qwen baasil, pikkus ja täpsus eesti testidel.

## Allikad

- https://proceedings.iclr.cc/paper_files/paper/2025/file/1b623663fd9b874366f3ce019fdfdd44-Paper-Conference.pdf
- https://arxiv.org/html/2511.02309v1
- https://aclanthology.org/2026.findings-acl.622.pdf
- https://arxiv.org/pdf/2505.18298
- https://arxiv.org/html/2609.09989v1
- https://beevr.ai/blog/ai-model-releases-december-2026
