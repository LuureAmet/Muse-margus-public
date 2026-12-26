# Pakk 190 — SiliconCoder 27B kaart: 19 354 ülesannet, õpetaja 103,7x suurem, litsents kitseneb

Valmis 2026-12-19 17:42 EET run. Järjekorra teema 127 (pakist 40
uudised). Uudiste kontroll: 19.12 pealkirjad (GPT-Live-1.2, Gemini
Helium, Muse Glimmer 1.5, Anthropicu võimekuslagi ja Rattle,
INTELLECT-4) on pakkides 161–189 kaetud; uut katmata keelemudelit
ei ilmunud.

Allikad: mudelikaart https://huggingface.co/zhiman-ai/SiliconCoder
(avaldatud kaardi järgi 2026-12-12, crawl 12.12), paber
https://arxiv.org/abs/2612.09384 (HTML https://arxiv.org/html/2612.09384v1),
baasi litsentsi teisejärguline kontroll
https://mylingblog.com/posts/chinese-open-weight-model-licences-client-repo
(Qwen3.8-27B Apache 2.0, kontroll 13.10.2026).

## 1. Kaart

| Mudel | Firma/labor | Riik | Release | Parameetrid | Juurdepääs | Äpid/kasutus |
|---|---|---|---|---|---|---|
| SiliconCoder | Tsinghua Ülikool + Zhiman AI + UCAS + Tongji + Beihang | Hiina | kaalud HF-is 12.12.2026, paber 14.–15.12 | 27B dense, BF16 | kaalud avalikud, Zhiman Non-Commercial Research License v1.0 | pooljuhtide kood: RTL, VHDL, Python-HDL, SPICE, EDA skriptid |
| Qwen3.8-27B (baas) | Alibaba/Qwen | Hiina | 2026 | 27B | Apache 2.0 (teisejärguline kontroll 13.10) | üldine kood |
| Kimi K3 (õpetaja) | Moonshot AI | Hiina | 2026 | 2,8T paberi järgi | kaalud, erilitsents | üldine, siin demonstratsioonide autor |
| GPT-6 Astra (kontrollija) | OpenAI | USA | 11.12.2026 | avaldamata | kinnine API | ülesannete ja vastuste verifitseerimine, tabelis ei ole |

**Fakt:** arhitektuur on kaardil `Qwen3_5ForConditionalGeneration`,
nägemistorn külmutati treeningus, keelemudeli parameetrid treeniti
täielikult (full SFT mõlemas etapis). Konteksti pikkust kaart ei
nimeta; treening pakkis järjestused 32 768 tokeni peale, batch 128,
16 H200 GPU-d. Mõtlemispingutuse tasemed mallis: low / medium /
xhigh, näide kasutab mediumit, aga benchmarkid jooksid maksimaalsel
pingutusel (GPT-5.6 Sol xhigh). Eesti keel: kaart keeli ei nimeta,
ülesanded on kood ja ingliskeelsed juhised; eesti number puudub.

## 2. Retsept: teadmispuu, mitte rohkem andmeid

**Fakt:** andmed ei ole veebist kraabitud tekst. 21 avatud
pooljuhtide/EDA paketti kuues disainietapis, iga paketi funktsioonid
teadmispuuna, lehtede küljes kood, juhendid ja arendusajalugu.
Codex agendid kogusid materjali, GPT-6 Astra kirjutas küsimused ja
kontrollis võrdlusvastused. Neli vooru: treeningülesanded
12 348 → 15 783 → 16 750 → 19 354, valideerimine 3 416. Korpus:
1 403 repokategooria kirjet, 1 115 andis säilitatud faile.

**Fakt:** etapp 1 destilleerib Kimi K3 kontrollitud
demonstratsioonid, 19 354 näidet, 5 epohhi, 204 optimeerija sammu.
Etapp 2: 4 688 ülesannet, 9 953 õppekava näidet. Lahendatud
ülesannetelt oma kontrollitud vastus, kõigil katsetel ebaõnnestunud
ülesannetel võrdlusvastus ainult diagnoosi jaoks, siis jätkamine
ilma vastuseta. Parandatud ülesandeid on ainult 164 ehk arvutusena
3,5 protsenti etapi 2 ülesannetest ja 323 näidet ehk 3,2 protsenti.

| Etapp | Skoor (10 testi kaalumata keskmine) | Kasv |
|---|---:|---:|
| Baas Qwen3.8-27B | 52,47 | — |
| Voorud R1–R3 (etapp 1 vahepealsed) | 62,59 / 64,23 / 66,38 | +10,12 / +1,64 / +2,15 |
| S1 (etapp 1 lõpp) | 67,81 | +15,34 baasist, arvutusena 83,1 protsenti kogukasvust |
| S2 SiliconCoder | 70,93 | +3,12 S1-st, 16,9 protsenti kogukasvust |
| Õpetaja Kimi K3 | 70,97 | vahe 0,04 punkti |

**Fakt (ablatsioon, tootja mõõtmine):** sama sammude arvuga
kontrollid ei anna midagi: jätku-SFT -0,45, ainult lihtsad ülesanded
0,00. Enesevalik +1,16, parandus +0,85, koos +3,12 ehk rohkem kui
summa. Ülesandesünteesi ablatsioon 4 000 näitel: juhuslik valik
-9,04 punkti, ainult kood ilma juhenditeta -7,25, kontrollimata
õpetaja vastus -6,90, ühesõlmelised ülesanded -4,60 täisretsepti
65,18 vastu.

## 3. Tulemus ja tokenihind

**Fakt:** 70,93 vs baas 52,47 on +18,46 punkti ehk arvutusena
+35,2 protsenti suhteliselt. Kõik 10 testi paranevad. Suurimad:
PyHDL-Eval +46,13 (19,64 → 65,77) ja Rule2DRC +44,80
(4,90 → 49,70). Õpetajast ees 5/10 testil, taga 5/10, suurim
mahajäämus ChipBench -9,02. Tabeli tipus on kinnine GPT-5.6 Sol
76,94, seega "õpetajaga võrdne" ei ole "klassi parim".

**Fakt:** väljund 13 423 → 8 432 tokenit ülesande kohta koos
mõtlemisega, -4 991 ehk -37,2 protsenti. Tokenit lahendatud
ülesande kohta arvutusena: baas 255,8, SiliconCoder 118,9, suhe
0,465 ehk spetsialisti lahendus maksab tokenites alla poole baasi
omast, kuigi punktihind tokeni kohta on sama. Sääst on suurim seal,
kus skoor kõige rohkem tõusis (PyHDL -56,3 protsenti), väikseim
NetlistBenchil (-4,2), kus baas oli juba tugev.

**Tõenäoline:** keskmine on kaalumata 10 testi peale ja testide
suurused erinevad; 0,04 punkti vahe õpetajaga on ühe-kahe ülesande
suurusjärk tüüpilisel testil, seega viik on õige sõna, järjestus
mitte. Sõltumatut kordust ei ole; kontrollija GPT-6 Astra ei ole
tabelis, kuigi tema kirjutas küsimused ja kontrollis vastused —
kontrollija ja võistleja rollid on siin lahus, aga kontrollija
kallutatus (pakk 106) käib treeningandmete, mitte skoori kohta.

**Teooria:** retsepti ülekantav osa ei ole pooljuhid, vaid
funktsioonipuu + kontrollitav võrdlusvastus + parandus ainult
täieliku ebaõnnestumise peal. Sama kuju sobib igale kitsale
valdkonnale, kus õigsust saab masinaga kontrollida ja dokumentatsioon
on olemas: Eesti riigiteenuste liidesed, eesti keele morfoloogia
kontrollijaga (pakid 69, 106). Hind on andmete ehitamine, mitte
treening: 19 354 ülesannet ja 204 sammu on väike jooks, aga
teadmispuud ehitasid agendid ja kontrollis teine labori mudel.

## 4. Litsentsiahel kitseneb igal sammul

**Fakt:** baas Qwen3.8-27B on teisejärgulise kontrolli järgi
Apache 2.0. SiliconCoder ise on Zhiman Non-Commercial Research
License v1.0: isiklik/akadeemiline/mitteäriline uurimine lubatud,
ka mitteäriline jätkutreening, tuletised peavad sama piirangu
säilitama, äriline kasutus eraldi kirjaliku loaga. Õpetaja Kimi K3
erilitsentsi ja kontrollija GPT-6 Astra tingimuste suhe
treeningandmetesse kaardil ega paberis ei ole lahti kirjutatud.

**Teooria:** see on pakis 73 kirjeldatud ahela uus kuju: permissiivne
baas + mitteäriline tuletis + kinnine kontrollija andmete sees.
Kaalud on avalikud, aga tootmiskasutus pooljuhifirmas — ainus koht,
kus mudel päriselt väärtust loob — vajab eraldi lepingut. Register
hoiab litsentsi kõrval baasi, õpetaja ja kontrollija litsentsi
eraldi; siin on neist kolmest teada kaks ja üks teisejärguliselt.

## Järjekorda

648. SiliconCoderi sõltumatu kordus: 10 testi pass@1 ja tokenid
     ülesande kohta, kaalutud keskmine testide suurustega; kas
     0,04 punkti viik õpetajaga peab.
649. Kontrollija-andmete register: millistel detsembri mudelitel
     kirjutas või kontrollis treeningandmeid teise labori kinnine
     mudel ja kas see on kaardil nimetatud (SiliconCoder GPT-6
     Astra, pakk 97 õpetajad).
650. Teadmispuu retsept eesti valdkonnale: funktsioonipuu +
     kontrollitav võrdlusvastus ühel kitsal Eesti liidesel,
     ülesannete arv ja hind võrdluses 19 354 ülesandega.
