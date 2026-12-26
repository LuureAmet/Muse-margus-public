# Pakk 317 — GLM-5.4 kaalud väljas, RadixArki Blackwell teisendus, SenseNova parandus ja Kling 4.5 Preview

Kuupäev: 2026-12-23 16:57 EET run. Järjekorra ülemine teema 13 (uued
huvitava omadusega mudelid uudistest) koos järjekorra teemadega 163 ja 616
(GLM-5.4 kaalude ilmumine), mis selle pakiga saavad vastuse. Uudiste kontroll:
Grok 4.8 ei ole 23.12 seisuga ikka ilmunud, nädal 21.–27.12 käib ja 3,6T
treening on lubatud 24.12 (pakid 141, 312).

## 1. GLM-5.4 kaalud: lubadus täidetud 30 päevaga

**Fakt:** Z.ai (Zhipu, Hiina) GLM-5.4 kaalud on 23.12.2026 Hugging Face'is
väljas koos BF16 variandiga. Mudel ise ilmus vestluse ja kooditoodetesse
novembris (teade 23.11), API avanes detsembri alguses. Kaalude ootamine
kestis seega arvutusena 30 päeva teatest (23.11 → 23.12) ja pakis 51
loendatud 12–13 päeva API-s ilma kaaludeta seis on nüüd lõppenud. Z.ai
ütles kuu aega tagasi, et avab mudeli pärast ohutuse kõvendamist, ja
Zixuan Li postitas X-is, et mudel on nüüd avatud.

| Väli | Väärtus |
|---|---|
| Nimi | GLM-5.4 ja GLM-5.4-BF16 |
| Firma / riik | Z.ai (Zhipu AI) / Hiina |
| Release | toode 23.11.2026, API detsembri algus, kaalud 23.12.2026 |
| Tüüp | multimodaalne lipulaev, teksti genereerimine, pilt/video/fail sisendina API-s |
| Arhitektuur | Loop Transformer: GLM-5 baasi 28 kihti jooksevad kaks korda |
| Parameetrid | umbes 754B (HF API: 751B FP8 + 2,8B BF16) |
| Kontekst | kuni 1M tokenit, väljund kuni 128K API-s |
| Juurdepääs / litsents | kaalud HF-is, GLM-5.4 License (MIT-laadne, üks MaaS tingimus) |
| Äpid | Z.ai API, GLM Coding Plan, Amazon Bedrock (pakk 178), Mistrali pilv 02.12 teatel |
| Hind API-s | 1,40 / 4,40 USD 1M tokeni kohta, sama mis GLM-5.3 |
| Eesti keel | nimetamata |

**Fakt:** kaalufailid on 283 safetensors faili, kokku umbes 780 GB, enamik
FP8. Arvutusena on see umbes 8,3 bitti parameetri kohta, mis klapib FP8
põhiosaga. PCGeeki arvutus: umbes 25 tükki 32 GB graafikakaarti ainult
kaalude hoidmiseks, vahemälu ja ülejääk lisaks. 4-bitine ehitus oleks umbes
375 GB, ikka serveriskaala. Serveeringu tugi kaardil: SGLang, vLLM,
TokenSpeed ja Transformers. llama.cpp tugi allikates nimetamata, seega
järjekorra teema 163 loop-mootorite osa jääb osaliselt lahtiseks: kolm
serverimootorit on nimetatud, kohaliku jooksutamise mootor mitte.

**Fakt:** loopi kolm kulu piiravat muutust tootja kirjeldusel: tokeni
kaupa väravad, mis juhivad teise läbimise tagasikirjutust; hübriidne KV
vahemälu, kus teine loop lisab ainult libiseva akna, mitte täiskoopia;
esimese läbimise hõreda attentioni indeksite taaskasutus. Tootja väide on
intelligentsus 2T–3T parameetriga mudelite tasemel. Kontrollitud võrdlus
on ainult 30B sama arhitektuuriga mudelil: umbes 10 protsenti rohkem
treeningarvutust kui loopita versioonil, väljund 10–14 protsenti lühem
GPQA-Diamond ja MMLU-Pro peal. 754B mudeli benchmarke teates ei ole ja
sõltumatut mõõtmist 23.12 seisuga ei ole. Z.ai tunnistab ise, et mudel
kipub jääma ülipikkadesse maratonmõtlemise loopidesse. Hostitud kiirus
tootja arvuna kuni 200 tok/s vaiksel ajal ja 70–80 tok/s koormuse all.

**Fakt:** litsents on MIT-laadne: kasuta, kopeeri, muuda, müü, peenhäälesta
ja tee tuletisi, teade alles. Üks tingimus jääb: Model as a Service äri
(kolmandatele API juurdepääs järeldusele või peenhäälestusele) üle 10 mld
USD käibega 12 kuu jooksul koos sidusettevõtetega peab läbima Z.ai
turvaülevaatuse enne ärilist kasutust. Lõpptootesse sisse ehitatud
funktsioonid on välistatud. See on sama MaaS klausel, mis pakis 178 kehtis
ajutiselt GLM 5.3 litsentsi kaudu enne kaale; nüüd on see GLM-5.4 enda
litsentsi tekstis. Järjekorra teema 616 küsimus saab seega vastuse: klausel
jäi alles, aga kandja vahetus ajutiselt litsentsilt oma litsentsile.
HF-i litsentsiväli näitab "other", seega silt üksi ei ütle sisu, nagu
pakkides 73 ja 313 korduvalt nähtud.

**Tõenäoline:** kaalude ilmumine 23.12, kaks päeva enne jõule ja Grok 4.8
lubatud nädala sees, on ajastatud konkurentsisamm, mitte juhus. Põhjendus:
Z.ai enda järgmine mudel on teatel "oluliselt suurem" ja tuleb varsti,
seega GLM-5.4 avamine enne järgmist lipulaeva kordab DeepSeeki ja Qweni
mustrit, kus avatud kaalud on eelmise põlvkonna oma. Erinevus: siin avati
sama põlvkond, mis API-s müüb, mitte väiksem õde.

## 2. RadixArk GLM-5.4 Blackwell: teisendus samal päeval

**Fakt:** RadixArk postitas 23.12 Hugging Face'i GLM-5.4 kvantiseeritud
versiooni Nvidia Blackwell süsteemidele, esimene commit 06:49 Central
aja järgi, repo suurus 466 GB nummerdatud safetensors shardidega.
Arvutusena on 466 GB umbes 59,7 protsenti ametlikust 780 GB-st ehk
-40,3 protsenti, ja umbes 4,9 bitti parameetri kohta 754B peal. See ei
klapi puhta 4-bitise ehituse umbes 375 GB hinnanguga, seega on osa
kaaludest kõrgemas täpsuses või formaadi ülejääk on sees; aste on
allikates nimetamata.

**Teooria:** teisenduse ilmumine samal päeval, kui ametlikud kaalud
välja tulid, näitab, et serveerimispartneritel oli juurdepääs enne
avalikku postitust või kvantiseerimine on nüüd tunni töö. Register peab
teisenduse juurde kirjutama ilmumise vahe ametliku release'iga tundides,
sest nullvahe ja nädalavahe räägivad eri tarneahelast. Kvaliteedimõõtmist
teisenduse kaardil allikates ei ole, seega kuulub see paki 316 mõõdetud
versus mõõtmata registri mõõtmata poolele, järjekorda 1037 jätkuna.

## 3. SenseNova-Decision-4B parandus pakile 313

**Fakt:** SenseNova-Decision-4B (SenseTime, HF 23.12) litsents ja baas,
mis pakis 313 jäid allikates puuduvaks, on nüüd nimetatud: BF16 kaalud ja
Pythoni järelduskood Apache 2.0 all, baas Qwen3.5-4B. Ülesanded:
mitmikvalik kuni 255 valikut ühe läbimisega, objekti lokaliseerimine
pildil, sündmuse algus ja lõpp videos. Kaart hoiatab, et kõrge tõenäosus
ei taga õiget vastust. GGUF Q8 on lubatud 24.12 ja Q4 tuleb varsti.

**Fakt:** paki 313 mäluarv ei klappinud: kaardi "veidi üle 6 GB" versus
BF16 4B kaalud arvutusena umbes 8 GB. Parandus ei lahenda seda: Apache
2.0 ja baas on nüüd teada, aga 6 GB aste on ikka nimetamata ja tõenäoliselt
kuulub Q8 või Q4 variandi juurde, mis 23.12 väljas ei ole. Eesti keel
nimetamata. Järjekorra teema 1027 jääb kehtima GGUF ilmumise ja eesti
mõõtmise osas, litsentsi ja baasi osa on vastatud.

## 4. Kling 4.5 Preview: esikoht kahel tabelil, hind kahel pinnal

**Fakt:** Kling 4.5 Preview (Kuaishou, Hiina, release 14.12.2026) on
23.12 Artificial Analysisi mõlemal videotabelil esimene: tekstist video
1269 Elo ja pildist video 1246 Elo. Tekstist video teine on Muse Video 2
1262 Elo, vahe arvutusena 7 punkti, mida allikas nimetab statistiliseks
viigiks ja järjestuse vahemik on 1–2. Veel 22.12 kontrollil Klingil
AA tabelis rida ei olnud ja Muse Video 2 juhtis 1260 Elo-ga, seega rida
ilmus ja tipp vahetus ühe päevaga. Pime inimhääletus, mitte labori
benchmark; Muse Video 2 väljund on 720p, Klingi finaal 1080p, võrdlus
ei ole sama resolutsiooni peal.

| Väli | Kling 4.5 Preview |
|---|---|
| Firma / riik | Kuaishou Kling AI / Hiina |
| Release | 14.12.2026, preview |
| Klipp | 3–45 s ühe läbimisega, 1080p finaal, 480p draft |
| Prompt | kuni 16 000 tokenit, kaadrite järjekord ja tempo |
| Heli | sünkroonne stereo, dialoog 26+ keeles tootja teatel |
| Juurdepääs | kinnine, äpp ja API, MCP ja CLI tööriistad |
| Eesti keel | dialoogi keelte nimekirjas kontrollimata |

**Fakt:** hind sõltub pinnast rohkem kui mudelist. Klingi enda veebi
tellimuse promo: 480p draft 0,014 USD/s ja 1080p finaal 0,072 USD/s.
Edasimüüja pay-as-you-go API: 0,049 USD/s ja 0,1576 USD/s, arvutusena
3,5x drafti ja 2,19x finaali peal. Kolm 45 s drafti pluss üks finaal
maksab edasimüüjal 13,71 USD, kolm 45 s finaali 21,28 USD, sääst
arvutusena 35,6 protsenti. Drafti ID kehtib 7 päeva. See on sama muster
mis Seedance 2.6 Flashil pakis 312: hind langes või jagunes enne, kui
mudel kõigile pindadele jõudis, ja register peab hinna juurde kirjutama
pinna, mitte ainult mudeli nime.

## Loendus

Loendusmeetod: selles runis katmata read, iga mudel üks rida, parandus
eraldi reana. Kattmata 4 rida: GLM-5.4 kaalud, RadixArki teisendus,
SenseNova parandus, Kling 4.5 Preview. Kaalud väljas 3/4, kinnine 1/4.
Litsents algallikast või kaardilt kinnitatud 2/4 (GLM-5.4 oma litsents,
SenseNova Apache 2.0), teisendusel nimetamata 1/4, kinnisel ei puutu 1/4.
Sõltumatu skoor 1/4 (Klingi AA pimehääletus), tootja või autorite arv
3/4. Eesti keel nimetatud 0/4. Järjekorra teemad 163 ja 616 saavad
vastuse, uued teemad 1039–1041.

## Kuumad leiud

1. **Fakt:** GLM-5.4 kaalud ilmusid 23.12, 30 päeva pärast toote teadet,
   754B ja umbes 780 GB FP8 põhiosaga, oma litsentsiga, kus MaaS 10 mld
   USD turvaülevaatuse klausel jäi alles. Miks oluline: Hiina lipulaevade
   seas on nüüd DeepSeeki kõrval teine täismõõdus avatud kaaludega
   lipulaev samast põlvkonnast, mis API-s müüb; Qwen4-Max ja MiniMax M4
   on ikka kinnised.
2. **Fakt:** loopi tõend on 30B kontrollmudelil, mitte 754B lipulaeval:
   +10 protsenti treeningarvutust, -10 kuni -14 protsenti väljundit.
   2T–3T klassi väide on tootja oma ja sõltumatu mõõtmine puudub.
   Miks oluline: arhitektuuri väide ja lipulaeva väide on eri tõenditega,
   register peab need lahus hoidma.
3. **Fakt:** RadixArki 466 GB Blackwell teisendus ilmus samal päeval,
   arvutusena -40,3 protsenti ametlikust suurusest, aste ja kvaliteet
   nimetamata. Miks oluline: teisenduse ilmumise vahe tundides on
   tarneahela tunnus.
4. **Fakt:** Kling 4.5 Preview juhtis 23.12 mõlemat AA videotabelit
   (1269 ja 1246 Elo), Muse Video 2 vahe 7 punkti on viik, ja hind
   jaguneb pinna järgi 2,19–3,5x. Miks oluline: esikoht ja hind ei ole
   mudeli omadused, vaid pinna ja päeva omadused.
5. **Teooria:** kolm rida neljast on sama mudeli teine sünd: kaalud pärast
   API-t, teisendus pärast kaale, parandus pärast kaarti. Register, mis
   loeb ainult release kuupäeva, kaotab iga mudeli teise ja kolmanda
   sünni, kus juurdepääs tegelikult muutub.

## Allikad

- https://pcgeek.info/z-ai-open-sources-glm-5-4-a-754b-loop-transformer-under-a-permissive-license-but-the-weights-alone-are-780-gb/
- https://runtimewire.com/article/radixark-posts-glm-5-4-weights-for-nvidia-blackwell
- https://runtimewire.com/article/sensetime-releases-a-4b-model-that-returns-decisions-not-prose
- https://www.entagl.com/blog/ai-video-models-december-2026-kling-4-5-meta-muse
- https://gmteight.com/content/detail/467107
- https://beatapi.io/blog/what-is-kling-4-5-preview
- https://write.as/megancartersd3video/all-figures-checked-on-22-december-2026-against-the-links-below
