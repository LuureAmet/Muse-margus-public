# Pakk 278 — OpenRouter :tee krüpteeritud järeldus ja Hana-0.2 Korea väikemudel

Kuupäev: 2026-12-22 11:42 EET. Uudiste kontroll: 21.–22.12 teated.
Katmata asjad: OpenRouter `:tee` marsruut (teade 21.12) ja
Hana-0.2-500M (kaalud 21.12). Claude Opus/Sonnet 5.6, GPT-Ada,
GPT-6.2 Cyber, Kimi K3.2 Flash on pakkides 260, 253/257, 263, 271
juba kaetud. Grok 4.8 ikka ilmumata.

## 1. OpenRouter :tee — privaatsus marsruudi, mitte lubaduse kaudu

**Fakt:** 21.12.2026 teatas OpenRouter marsruudist `:tee`: mudeli
nimele lisatakse `:tee` või seatakse `provider.tee: true` ja päring
läheb ainult pakkujale, kes jooksutab mudelit Trusted Execution
Environment'is (TEE) — riistvaraga isoleeritud CPU/GPU mälus, mida
pakkuja enda operaatorid lugeda ei saa. Esimene otspunkt läks tööle
juba 02.12; teate ajaks oli teenindatud üle 1,1 miljoni päringu ja
umbes 76 miljardit tokenit tuhandetele arendajatele, enne teadet.
Arvutusena on see umbes 69 000 tokenit päringu kohta — agendi- ja
dokumenditöö suurus, mitte vestluse oma.

**Fakt:** ahel on nelja sammuga. (1) Pakkuja avaldab riistvara
attestatsiooni: kiibi allkirjastatud väite, milline tarkvara
konfidentsiaalses režiimis jookseb, koos avaliku võtmega, mis
eksisteerib ainult enklaavi sees. (2) OpenRouter kontrollib
attestatsioone taustal ajakava järgi; läbi kukkunud otspunkt
`:tee` liiklust ei saa. Teine teade täpsustab: iga enklaavi
kontrollitakse iga mõne minuti tagant ja võtit, mida tunni jooksul
uuesti kinnitatud ei ole, ei kasutata. (3) Päring krüpteeritakse
attesteeritud enklaavi võtmele enne OpenRouterist lahkumist;
pakkuja masinad, võrk ja personal näevad ainult šifrit, vastus
tuleb samamoodi suletuna tagasi. (4) Tagavarateed ei ole: kui
attesteeritud otspunkti ei ole, päring kukub veaga (404), mitte ei
libise tavalisele otspunktile.

**Fakt:** piir on välja öeldud. OpenRouter näeb päringut enne
sulgemist selgetekstina, nagu iga päringut täna; see on krüpteerimine
OpenRouterist pakkuja enklaavi, mitte otsast otsani seadmest.
OpenRouter ütleb, et `:tee` päringute sisu ei salvestata.
Attestatsioon tõendab, mis jookseb, mitte et see on õige; seepärast
nõutakse TEE pakkujalt avatud, ülevaadatavat serveerimiskihti ja
OpenRouteri enda ülevaadatud disaini. Kõik TEE-d ei ole võrdsed:
kujundus, kus riistvarast väljas olev tarkvara jagab võtmeid,
nõrgestab garantiid ja võtmehaldus vaadatakse enne lubamist üle.

### Kataloog teate päeval

**Fakt:** 16 mudelit nelja pakkuja juures (NEAR AI, Chutes, Cohere,
Tinfoil), Confidential AI tulemas. Loendusmeetod: teate tabeli read
lahti loetuna (2 DeepSeek V4.1 Flash + 3 GLM + 2 Kimi + 4 Qwen +
2 Gemma 4 + Ergo + Inkling 2 Mini + Inkling 2 Small = 16), lisaks
5 `~...-latest:tee` aliast. Kõik 16 on avatud kaaludega mudelid;
teade ütleb otse, et enamik kinniseid lipulaevu TEE-des veel ei
jookse ja nende kontroll jääb ZDR.

| Mudel | Pakkuja(d) |
|---|---|
| DeepSeek V4.1 Flash 1017 | NEAR AI |
| DeepSeek V4.1 Flash 1214 | Chutes, Tinfoil |
| GLM 5.3 Flash / GLM 5.3 / GLM 5.1 | NEAR AI / Tinfoil / Chutes |
| Kimi K3.1 Pro / Kimi K3 | Tinfoil / Chutes |
| Qwen4 35B A3B, Qwen3.8 27B | Chutes, Cohere |
| Qwen3.6 27B, Qwen3.5 27B | Chutes |
| Gemma 4 31B | Chutes, Cohere, Tinfoil |
| Gemma 4 26B A4B | Chutes, Cohere |
| Amazon Ergo 1.0, Inkling 2 Mini | Chutes |
| Inkling 2 Small | Tinfoil |

**Fakt:** hinda määrab pakkuja nagu iga otspunkti puhul, OpenRouter
lisatasu ei võta; esimese tokeni viivitus on suurem, arv avaldamata.
Sõltumatu jälgija (confidentialinference.net, 21.12 ülevaade) annab
sama mudeli hinnad eri marsruutidel: DeepSeek V4.1 Flash 1214 oma
API-s 0,15/0,60 USD miljoni tokeni kohta väljaspool tippu, Chutes
TEE 0,35/1,40 (arvutusena 2,33x), Maple 0,15/0,80. Amazon Ergo 1.0
on samas API-s TEE kaudu odavam kui tavaliselt: 0,85/2,65 tavalise
1,00/3,00 vastu (arvutusena -15 protsenti sisendil). NVIDIA enda
mõõtmisel on konfidentsiaalse arvutuse ülekoormus 1–8 protsenti ja
jõudlus kuni 98 protsenti tavalisest. **Teooria:** TEE lisahind ei
ole riistvara hind, vaid pakkuja hinnakujundus väikese mahu peal;
sama mudel maksab enklaavis 0,85x kuni 2,33x sõltuvalt pakkujast.

### ZDR, kanaarid ja neli astet

**Fakt:** samal päeval tuli teine teade tarneahela kontrollist.
Zero Data Retention (ZDR) on lepinguline lubadus mitte säilitada;
Verified ZDR nõuab lisaks kvartaalset sõltumatut auditit või Stripe
vendor security assessment'i läbimist (Google Vertex, Amazon
Bedrock ja OpenAI kvalifitseeruvad viimasega; Modal on esimene
auditeeritud). Iga otspunkti testitakse kanaariproovidega: 1436
otspunkti 88 pakkuja juures, neist 1162 avalikul ZDR nimekirjal;
iga proov on kinnitatud ühele otspunktile ja kannab ühekordseid
lõkse (nullõigusega mandaadid, unikaalsed lingid), mis jäävad
aktiivseks ka pärast päringu lõppu. Lisaks sõrmejäljestamine:
mudeli/checkpointi truudus, avaldamata edasimüük ja segatud
taustad, vahemälu isolatsioon. Neli pakkuja astet (Provisional,
Safety Retention, Standard ZDR, Verified ZDR) jõustuvad 24.12.

**Teooria:** privaatsus liigub mudeli kaardilt marsruudi kaardile.
Sama checkpoint on kolm toodet: tavaline otspunkt, ZDR otspunkt ja
TEE otspunkt, eri hinna, viivituse ja tõendiga. Registrisse kuulub
marsruudi väli: kes näeb selgeteksti (klient, ruuter, pakkuja,
enklaav), attestatsiooni kontrollija ja sagedus, tagavaratee
olemasolu või selle puudumine veakoodiga, kanaari/auditi seis.
Eesti keele kohta teated midagi ei ütle; TEE mudelite eesti number
on nende baasmudelite oma, marsruut keelt ei muuda.

## 2. Hana-0.2-500M — Korea-keelne väikemudel oma tokenizeriga

**Fakt:** HanaLabs (autor Hyeonwoo Jo, dokdo2013) avaldas 21.12
Hana-0.2-500M-Base kaalud Apache 2.0 all, koos Instructi ja GGUF
variantidega ning tehnilise raportiga. 499,19M parameetrit
(448,86M ilma embeddinguta, tied embedding 50,33M ehk 10,1
protsenti), 32 kihti, Qwen3 arhitektuur ilma remote code'ita,
kontekst 4096. Jätkuv eeltreening Hana-0.1 pre-cooldown harust:
8,5B pealt 16,0B tokenini kahes astmes (+5,0B stabiilne 2048
kontekstiga, +2,5B cooldown 4096-ga, 0 normi hüpet). Arvutusena
32 tokenit parameetri kohta. Segu: 40–42 protsenti korea, 20–28
inglise, 15 koodi, 15 matemaatikat. Tokenizer on oma: 49 152
sõnavara korea-esisega byte-level BPE, 3,993 UTF-8 baiti tokeni
kohta Korea Wiki peal tootja mõõtmisel. Release-poliitika on
nimetatud OpenWeight: kaalud Apache 2.0, treeningkorpuse
toortekstid ja allikaloendid jäävad privaatseks; tulevased täisavatud
andmetega mudelid tulevad Hana-Open nime all.

**Fakt:** mõõtmine on tootja oma, aga vorm on eeskujulik: fikseeritud
5414 ülesannet ja 360 lukustatud dokumenti, kõik base-mudelid sama
zero-shot log-tõenäosuse protokolliga. KO5 46,49 Qwen2.5-0.5B 43,89
vastu, vahe +2,61 punkti bootstrapi 95 protsendi vahemikuga
[+0,30, +4,90], p=0,0296; Hana-0.1 vastu +2,27 punkti, p=0,0010.
Koodi BPB -0,0282 Qweni vastu, p=0,0004. Ausad augud on kaardil:
SentiNeg annab umbes 69 protsenti korea makrokasust ja KoBEST-BoolQ
kukub kõigil mudelitel konstantseks "ei" vastuseks 49,70 protsendi
peale baitpikkuse normaliseerimise tõttu. Inglise EN2 40,55 jääb
Qweni 43,25 alla. CompleteP 1/32 jääkskaleerimine on projeksioonidesse
sisse volditud: laadida ainult bf16/fp32, fp16 rikub väljundi.

**Teooria:** Hana on eesti väikemudeli peegel teises keeles: oma
tokenizer väikese sõnavaraga, jätkuv eeltreening, kaalud avatud ja
andmed kinni nimetatud poliitikana, mõõtmine lukustatud komplektil
usaldusvahemikega. Erinevus EstLLM-ist on skaala ja aususvorm:
500M mudel avaldab, milline alamtest kasvu kannab ja milline
kukub. Eesti keel puudub, keeled ko/en.

## Loendus

Loendusmeetod: 2 katmata asja 21.12 teadetest/kaaludest. Uusi
keelemudeleid 1 (Hana-0.2), marsruuditooteid 1 (:tee koos ZDR
astmetega). Kaalud avatud 1/2, API kasutatav 1/2 (:tee kohe, 16
mudelit), sõltumatu skoor 0/2 (hinnavõrdlus sõltumatult jälgijalt,
skoori mitte), eesti keel 0/2. Järjekorda 922–924.

## Allikad

- OpenRouter, Encrypted inference with :tee, 21.12.2026:
  https://api.ifq.ai/blog/announcements/tee-encrypted-inference/
- OpenRouter, Securing the inference supply chain, 21.12.2026:
  https://openrouter.ai/blog/announcements/securing-the-inference-supply-chain/
- confidentialinference.net, Attested #9 (hinnad, NVIDIA ülekoormus):
  https://confidentialinference.net/weekly/9
- Hana-0.2-500M-Base mudelikaart, 21.12.2026:
  https://huggingface.co/dokdo2013/Hana-0.2-500M-Base
