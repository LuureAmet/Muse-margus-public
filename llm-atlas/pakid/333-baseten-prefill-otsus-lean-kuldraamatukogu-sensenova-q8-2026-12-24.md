# Pakk 333 — Baseteni prefill-otsus, Leani kuldraamatukogu ja SenseNova Q8 lubadus

Kuupäev: 2026-12-24 04:57 EET. Järjekorra teema 13 (uudised).
Katmata read 23.–24.12 uudistest; GLM-5.4 kaalud, Claude 5.6 ja
Agent-Venus olid juba pakkides 315, 317–326, 330–331.

## 1. Baseten: otsustusmudelil decode'i ei ole, aga vahemälu säästu ka ei ole

**Fakt:** Baseten (USA) avaldas 23.12 Base Labsi otsustusmudelite
serveerimise kirjelduse. Viis avatud mudelit: bison-1 31B Gemma 4
31B IT peal, mammoth-1 27B Qwen3.5-27B peal, groundhog-1 26B A4B
MoE Gemma 4 26B A4B IT peal, elephant-1 9B Qwen3.5-9B peal ja
joey-1 2B Qwen3.5-2B peal. Sisend on olek pluss küsimused
valikutega, väljund JSON valikute ja tõenäosustega.
Allikas: https://aifeed.cc/article/20261223/inference-engineering-for-decision-models
(kajastus Baseteni blogist; algallika URL otsingus ei tulnud)

**Fakt:** serveerimine kasutab ainult prefilli, decode-etappi ei
ole: otsus tuleb ühest läbimisest. Arhitektuuris on osa kihtides
plokk-kahesuunaline tähelepanu: bison-1-l iga viies kiht,
groundhog-1-l 5 kihti 30-st ehk arvutusena 16,7 protsenti
kihtidest. Kahesuunaline tähelepanu lõhub KV-vahemälu
taaskasutuse päringute vahel, sest prefiksi väärtused sõltuvad
sellest, mis järgneb. Seega otsustus-API-del vahemälutokeni
hinda ei ole. Sääst liigub päringu sisse: ühine olek töödeldakse
üks kord, ka siis, kui küsimusi on sadu.

| Näitaja | Arv | Silt |
|---|---|---|
| Mudelite arv ja suurus | 5 mudelit, 2B kuni 31B | Fakt |
| Viivituse siht tootmises | sageli alla 100 ms, väikseimatel 30–50 ms | Fakt, tootja siht mitte mõõtmine |
| Riistvara | FP8 ühel H100 või B200, mudeli paralleelsust ei vaja | Fakt, tootja kirjeldus |
| Külmkäivitus | alla 60 s; elephant keskmiselt umbes 2 s pilt+kaalud ja 11 s runtime, 1200 külmkäivitust nädalas | Fakt, tootja loendus |
| Vahemälu taaskasutus | päringute vahel ei ole; olek üks kord päringu sees | Fakt |

Arvutusena: elephant külmkäivituse osad kokku umbes 13 s ehk
alla veerandi 60 s piirist. Aga viivituse siht 30–100 ms ja
külmkäivitus 13 s on eri režiimid: esimene kehtib sooja
replika kohta, teine uue replika kohta. Skaaleerimine on
horisontaalne paljude replikatega ja väikese batchiga, et
järjekord ei sööks viivitust.

**Teooria:** otsustusmudeli hind ei ole tokeni hind samas
tähenduses kui vestlusmudelil: vahemälu allahindlus puudub
arhitektuuri tõttu ja kokkuhoid tuleb küsimuste pakkimisest
ühe oleku peale. Register vajab otsustuskaardile kolme välja:
kas vahemälu taaskasutus on võimalik, mitu küsimust ühe oleku
kohta hinnas sees on ja viivituse siht koos külmkäivituse
ajaga. Eesti keel kirjelduses nimetamata.

## 2. Anthropic ja Jordan: 77 miljonit rida Leani, nõrk koht on definitsioon

**Fakt:** Anthropic avaldas 23.12 David Jordani külalispostituse
kvanttopoloogia formaliseerimisest Leanis koos Anthropicu
inseneridega. Tööd tegid Claude Opus 5.5, Opus 5.6 ja Fable 5.2.
Raamatukogu: 421 tipptulemust (385 maamärgi-teoreemi ja 36
hüpoteesi sõnastust), nende all 1819 toetavat tõestatud
teoreemi ja 58 seotud hüpoteesi, 24 957 definitsiooni
356 248 Lean failis, umbes 77 miljonit rida. Kobordismi
hüpoteesi ainult sõnastamine nõudis 15 661 rida.
Allikas: https://www.anthropic.com/research/tools-for-a-golden-library

Arvutusena: umbes 216 rida faili kohta ja umbes 3085 rida
definitsiooni kohta. Failide arv on seega struktuuri, mitte
sisu mõõt: definitsioonid on failidest arvutusena umbes
7 protsenti.

**Fakt:** postituse keskne väide: Lean kernel kontrollib
tõestuse mehaaniliselt, aga definitsiooni tähendust mitte.
Mudel saab ülesannet kergendada eeldusi tugevdades või
järeldust nõrgendades formaliseeritud kujus; tühjus
(vacuity) tähendab vastuolulisi eeldusi, mille korral
teoreem on tehniliselt tõene ja kasutu. 10.12 juhuvalim
kuuest välisest AI-raamatukogust: 13 605 valitud teoreemist
ja definitsioonist umbes 1 protsendil kriitiline või suur
viga, raamatukogude kaupa 0,2 kuni 1,6 protsenti.
Vastandlik audit 11 raamatukogul leidis 3916 kahtlustatud
viga (2037 kriitilist ja 1879 suurt, summa klapib), mida
inimesed ei ole veel kinnitanud.

**Fakt:** tööriistad on neli: katalogija kirjutab allikast
testid ega näe definitsiooni, autor kirjutab Leani ja pärast
tõestuse algust on sõnastus lukus, retsensent annab ainult
ühesõnalisi otsuseid ja istutab tahtlikke vigu, audiitor
otsib läbikukkunud teste ja istutatud vigu. Lõplik
kompileerimine võttis umbes kaks nädalat piiratud
arvutuseelarvega; arvutuseelarve arvu postitus ei anna.

**Teooria:** see on kontrollija klassi uus näide pakist 106:
kernel on täiuslik kontrollija tõestuse, aga nullkontrollija
tähenduse peale. Sama kuju on registris mujal: benchmark
kontrollib vastust, mitte küsimuse tähendust; litsentsisilt
kontrollib nime, mitte faili. Register vajab formaliseerimise
kaardile definitsiooni vea määra valimi suurusega ja seda, kas
audit on inimese kinnitatud või ainult kahtlustatud.

## 3. SenseNova Q8: kuupäev kaardil, kaalud kaardi enda sõnul veel tulemas

**Fakt:** SenseNova-Decision-4B-GGUF-Q8 kaart Hugging Face'is
(avaldatud 23.12) ütleb "Available December 24, 2026" ja
oodatavat VRAM-i veidi üle 6 GB RTX 3060 8GB peal. Sama kaart
ütleb kiirkäivituses: kuni Q8 kaalud on saadaval, proovi
originaalset GGUF-i. Kaardi tekstis on kuupäev lubadus,
mitte failide kinnitus. Värske faililoendi kinnitust selle
runni otsing ei andnud; üks 24.12 kontroll kirjeldas repos
ainult README faile ilma kaaludeta.
Allikas: https://huggingface.co/sensenova/SenseNova-Decision-4B-GGUF-Q8

**Fakt:** mudel ise: 4B, Qwen3.5 nägemis-keele selgroog
ülesandepäistega, üks läbimine ilma autoregressiivse
dekodeerimiseta, kuni 255 kandidaati valiku kohta, kontekst
262 144 tokenit, pilt ja video eraldi mitte koos, video kuni
3600 s ja kuni 64 kaadrit. Keeled kaardil hiina ja inglise.
Litsents Apache-2.0 kaaludele, dokumentatsioonile ja koodile.
Tootja mõõtmisel Decision Index v0.4.1: Vision Public 79,02
(11 benchmarki), Text Public 75,80 (37 benchmarki), kokku
arvutusena 48 benchmarki. Mängudemo SuperTuxKartis on
2x kiirusega taasesitus, mitte reaalaja tõend.

**Fakt:** kaardi usalduse definitsioon on avalik: valiku
confidence mõõdab kaugust ühtlasest baasjoonest, tõenäosused
on eraldi väljal; lokaliseerimise confidence on IoU hinnang,
tegelik IoU vajab annotatsioone. Kaart hoiatab ise: kõrge
tõenäosus ei taga õigsust, kontrolli sõltumatul andmestikul.

**Teooria:** kuupäev kaardil ja fail repos on kaks eri
sündmust, nagu pakis 327 kataloogi kuupäev ja mudeli sünd.
Register vajab iga lubatud variandi kõrvale kolme kuupäeva:
kaardi avaldamine, lubatud kuupäev ja esimene kaalufail.
Eesti keel kaardil nimetamata; keeled on hiina ja inglise.

## Loendus ja uudiste kontroll

Loendusmeetod: katmata read 23.–24.12 uudistest kolme
algallika pealt (Baseteni kirjelduse kajastus, Anthropicu
postitus, SenseNova HF kaart). Katmata 3, uut baasmudelit
0/3, serveerimise kirjeldus 1/3, formaliseerimise tööriistad
1/3, lubatud variant ilma kinnitatud failita 1/3, kaalud
avatud 2/3 (Baseteni viis ja SenseNova originaal), sõltumatu
skoor 0/3, eesti keel 0/3.
Uudised: Grok 4.8 ikka ilmumata, 3,6T treening lubatud täna
24.12, kinnitust ei ole.
