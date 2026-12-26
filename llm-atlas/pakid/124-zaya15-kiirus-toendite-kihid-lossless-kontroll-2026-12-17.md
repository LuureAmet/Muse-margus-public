# Pakk 124 — ZAYA1.5 kiirus tõendite kihtidena: 2,1x tootjal, 3,1x ülesandel, 0,90x sõltumatul Sparkil

Kuupäev: 2026-12-17 16:57 EET. Järjekorra teema 102 (pakist 32):
ZAYA1.5 sõltumatu kiirusprotokoll koormuse all, 2,1x üksikpäring
versus 1,4x 128 päringut, lossless väite kontroll. Pakk 88 tegi
Spark korduse ja protokolli disaini; see pakk ei korda seda, vaid
paneb seitse päeva pärast release'i (10.12.2026) kõik kiirus- ja
lossless tõendid ühte tabelisse tõendaja järgi ja ütleb, milline
osa väitest on ikka kontrollimata.

Uudiste kontroll 2026-12-17: öö release'id (Gemini Titanium,
Live/Duplex 1, Hydra 1 Flash, raven-1, Nibbling, Theta) on juba
järjekorras teemadena 365, 366, 386, 420, 372, 380. Uut lipulaeva
ei ilmunud; Databricks Unity Ontology lisatakse järjekorda
teemana 427, sest agentide ühine konteksti kiht on mudeli kõrval
oma klass.

## 0. Lühivastus

**Fakt:** ZAYA1.5-8B-Diffusion kiirusel on kolm tõendikihti ja
need ei ütle sama asja. Tootja Zyphra B200 peal: 1215 tok/s ühe
päringuga (2,1x sama kaalude autoregressiivse vastu), 25 468 tok/s
128 päringuga (1,4x), 4–64 päringuga 1,7–1,8x. Partner vLLM
(Inferact + Zyphra ehitatud day-0 tugi) GB300 peal: 2,2x ühe ja
1,7x 128 päringuga; GB200 peal 2,1x ja 1,6x; AMD MI355X peal kuni
1,8x kaheksa päringuga ja 1,25x 128 päringuga. Sõltumatu GPUwerk
DGX Sparkil (mõõdetud 13.12, pakk 88): 0,90x ühe, 0,84x nelja ja
1,34x kuueteistkümne kasutajaga. Seega on "2,1x" andmekeskuse
kiibi ja ühe päringu number, mitte mudeli omadus.

**Fakt:** Ülesande tasemel on partneri number suurem kui tokeni
tasemel: EnterpriseOps-Gym 649 mitmesammulist ülesannet lõppes
vLLM mõõtmisel GB200 peal 3,1x kiiremini sama skooriga. See on
suurem kui ükski tokeni läbilaskvuse suhe samal kiibil (2,1x ühe,
1,6x 128 päringuga). Miks, ei ole avaldatud: ülesande seinakell,
paralleesus, korduva teksti osakaal ja tokenite koguarv mõlemas
režiimis on raportis nimetamata.

**Fakt:** Lossless väide on mehhanismi väide, mitte mõõdetud
identsus. Block verification samade kaalude LM pea vastu hoiab
väljundi jaotuse teoreetiliselt samana igal temperatuuril ja
draft_temperature_scale muudab ainult vastuvõttu. Empiirilist
kontrolli avaldatud ei ole: temperatuur 0 väljundi token-token
identsust AR režiimiga, jaotuse kaugust temperatuuril 0,6/1,0 ega
kvaliteedi skooride vahet samadel promptidel ei ole keegi
sõltumatult avaldanud. vLLM ütleb, et kolme režiimi eval'id
"agree on every GPU we measured", arvudeta. Tehniline raport on
17.12 seisuga ikka "to follow", Artificial Analysisi kirjet ei
leitud.

## 1. Kaart

| Väli | ZAYA1.5-8B-Diffusion |
|---|---|
| Firma / riik | Zyphra, USA |
| Release | 2026-12-10, kaalud Hugging Face'il |
| Tüüp | instruct / agent, thinking hybrid, vaikimisi võib mõtlemise vahele jätta; eval'id thinking forced on |
| Arhitektuur | 40 kihti, compressed convolutional attention + top-1 MoE (16 eksperti + skip), hidden 2048, sõnavara 262 272 |
| Parameetrid | 8,8B kokku / 1,3B aktiivne (embedding sees, ilma 0,75B); draft-pead +0,67B, checkpointis 9,5B |
| Kontekst | 131 072 tokenit, KV cache 40 KiB/token BF16 |
| Juurdepääs / litsents | Apache 2.0; diffusion kiirus ainult vLLM `zaya` image'ites, Transformers laeb AR režiimis ilma kiiruseta |
| Äpid / kasutused | agentne kood ja tööriistakutsed, OpenAI-ühilduv API vLLM kaudu |
| Huvitav omadus | samad kaalud draftivad 7 tokenit masked diffusioniga ja verifitseerivad AR viisil ühes forward passis (8 verify + 16 mask rida = 24 rida päringu kohta) |
| Päritolu | ZAYA1-8B arhitektuur ja eeltreenitud checkpoint; edasi continued pretraining TiDAR stiilis, agentic midtraining, RL AR režiimis, ekspertide merge + destillatsioon tagasi ühte mudelisse |
| Staatus | elus, tehniline raport lubatud ja ilmumata |
| Silt | Fakt kaardi väljade kohta; kiirus ja kvaliteet tootja/partneri mõõtmised, üks sõltumatu kiirusmõõtmine |

Eesti keel: kaart keeli ei nimeta, sõnavara 262 272 on suur, aga
eesti mõõtmist ei ole. **Teooria:** vastuvõtt sõltub teksti
ennustatavusest (uus tekst umbes 2,6, korduv umbes 5, pikk kordus
umbes 7 tokenit passi kohta, maksimum 8), seega eesti
käändevormidega tekstis on commit passi kohta tõenäoliselt uue
teksti otsas või all, ja kiirus kasu väiksem kui inglise agentse
teksti peal. Mõõtmine on järjekorras teemana 290.

## 2. Kiirus tõendaja järgi

Loendusmeetod: üks rida ühe mõõtja, kiibi ja paralleelsuse kohta;
suhe on alati sama kaalude AR dekodeerimise vastu samal kiibil,
mitte teise mudeli vastu. Decode ainult, prefill väljas, kus
nimetatud.

| Mõõtja | Kiip | 1 päring | Vahepealne | 128 päringut | Meetod |
|---|---|---|---|---|---|
| Zyphra (tootja) | B200, FP8 | 1215 tok/s, 2,1x | 4–64: 1,7–1,8x | 25 468 tok/s kokku, 1,4x | 478 prompti pakett, kuni 32k prompt, kuni 4096 väljundit, temperatuur 1, top-p 1, prefix cache väljas; üksikpäring esimesed 48 prompti |
| vLLM (partner) | GB300 | 2,2x | — | 1,7x | valitud agent/reasoning promptid, kuni 4096 väljundit, temperatuur 1 |
| vLLM (partner) | GB200 | 2,1x | — | 1,6x | sama |
| vLLM (partner) | MI355X | — | kuni 1,8x 8 päringuga | 1,25x | sama |
| GPUwerk (sõltumatu) | DGX Spark GB10 | 63,9 vs 70,8 tok/s, 0,90x | 4 kasutajat 0,84x; 16 kasutajat 522,7 vs 389,4, 1,34x | mõõtmata, kaart soovitab Sparkil alla 32 | 12 prompti, temperatuur 0, 512 väljundit, kontekst 32 768, kolm jooksu (pakk 88) |

**Fakt arvutusena:** tootja arvudest tuletatud AR põhi on ühe
päringuga umbes 579 tok/s (1215 / 2,1) ja 128 päringuga umbes
18 191 tok/s kokku (25 468 / 1,4), ehk umbes 199 tok/s päringu
kohta draftiga ja 142 tok/s ilma. Drafti kasu kahaneb koormusega
tootja ja partneri kiipidel, aga kasvab Sparkil: järjestus pöördub
riistvara piiriga. Andmekeskuse kiibil on ühe päringu decode
mälulugemise piiriga ja vaba arvutust draftile jätkub; Sparkil
maksab 24 rida päringu kohta rohkem kui üksikpäringu kasu tagasi
teenib, ja alles batch amortiseerib selle.

**Fakt:** Double-forward režiim (15 drafti, 5,4 tokenit sammu
kohta versus single-forward 3,2) on passi kohta 2,7 tokenit,
sest maksab kaks passi; single-forward võidab madalal
paralleelsusel NVIDIA peal 1,06–1,10x ja MI355X peal igal
paralleelsusel 1,04–1,24x, GB200/GB300 peal alates kaheksast
päringust umbes viigine (vLLM). Pealkirja number on seega ka
režiimi valiku number.

## 3. Ülesande kiirus versus tokeni kiirus

**Fakt (vLLM, partner):** EnterpriseOps-Gym, 649 ülesannet
e-posti, kalendri, HR ja IT teenuse tööriistakutsetega, lõppes
single-forward režiimis 3,1x kiiremini kui AR samadel GB200
kiipidel, sama skooriga. Mudelikaardi tabelis on ZAYA
EnterpriseOpsGym skoor 26,6% strict pass (tootja harness).

**Teooria:** 3,1x ei saa tulla ainult decode läbilaskvusest, sest
sama kiibi tokenisuhe on 1,6–2,1x. Vahe peab tulema ühest või
mitmest: ülesande tekst on korduvam (identifikaatorid, argumendid,
tööriista väljund) ja commit passi kohta kõrgem kui 3,2 keskmine;
paralleelsus ülesande jooksul on madal ja iga kasutaja kiirus
loeb, mitte koguläbilaskvus; või AR võrdlusjooksu seadistus
erines. Kumbki pool ei ole avaldanud ülesande tokenite arvu,
paralleelsust ega seinakella jaotust mudeli ja tööriistade vahel,
seega 3,1x on registris partneri väide ilma meetodita, mitte
mõõdetud omadus. See on sama viga, mis pakis 122 Hydra juures:
ülesande hind ja kiirus vajavad mudeli ja tööriistade ridu eraldi.

## 4. Lossless: mis on tõestatud ja mis mitte

**Fakt (mehhanism):** Iga samm verifitseerib 7 drafti causal
ridadega ja draftib järgmised 16 mask rea canvas'ist, mis ei näe
verifitseeritavaid drafte. Vastuvõtt on block verification mudeli
enda LM pea jaotuse vastu, drafti jaotus säilitatakse, parandus-
või boonustoken valitakse verify reast. Selline speculative
dekodeerimine säilitab sihtjaotuse teoreetiliselt täpselt, ka
temperatuuriga. Markov draft-pea (rank 256) taastab tokenite
vahelise sõltuvuse ja hoiab vastuvõttu temperatuuril.

**Fakt (puuduv kontroll):** Seitse päeva pärast release'i ei ole
avaldatud: (1) temperatuur 0 identsuse testi AR versus
single-forward samadel promptidel; (2) jaotuse kaugust
temperatuuril 0,6 (soovitatud) või 1,0 (kiiruse mõõtmise
temperatuur); (3) kvaliteedi skoore mõlemas režiimis samal
komplektil arvudena; (4) tehnilist raportit treeningu ja
inferentsi detailidega. GPUwerk mõõtis ainult kiirust ja
temperatuuril 0, kvaliteeti ei mõõtnud. Kvaliteedi tabel
(SWE-bench Verified 61,1, 16 eval'i keskmine 49,5) on tootja oma
harness'iga, thinking forced on, sõltumatut kordust ei leitud.

**Tõenäoline:** Mehhanism on standardne speculative verification
ja jaotuse säilimine on usutav; risk ei ole teooria, vaid
implementatsioon: FP8 eksperdid, FP8 draft-pead, CUDA graafid ja
24 rea batchimine võivad anda väikese numbrilise erinevuse, mis
temperatuuril 0 muudab üksikuid tokeneid ja temperatuuril 0,6
jaotust natuke. Seda näeks ainult identsuse ja jaotuse test.
Registri väli: lossless väite liik (mehhanism / identsuse test /
jaotuse test / ülesande skoor), mitte jah/ei.

## 5. Hind õige vastuse kohta

**Fakt arvutusena pakist 88:** Sparkil 0,79 USD/tund hinnaga on
512-tokenise vastuse decode hind üksi draftiga umbes 11% kallim
(0,00176 vs 0,00159 USD) ja 16 kasutajaga umbes 26% odavam
(0,00022 vs 0,00029 USD amortiseeritud). Õige vastuse hinda ei
saa, sest kvaliteeti samadel promptidel ei mõõdetud ja lossless
on kontrollimata: kui jaotus on sama, on hind vastuse kohta
võrdne hinnaga õige vastuse kohta; kui ei ole, tuleb kvaliteedi
vahe juurde arvutada.

**Teooria:** ZAYA majandus on bulk-agentide majandus: palju
paralleelseid kontrollitavaid ülesandeid korduva tekstiga
andmekeskuse kiibil või batch'ina Sparkil. Üksik vestlus Sparkil
või sülearvutil (GGUF AR režiimis, draft-pead ära visatud) ei saa
kiirust üldse. Seega on ostuotsuse küsimus mitte "kas mudel on
2,1x kiirem", vaid "millisel kiibil, millise paralleelsuse ja
millise teksti korduvusega".

## 6. Registri väljad sellest pakist

1. Kiiruse rida: mõõtja liik (tootja / partner / sõltumatu), kiip,
   paralleelsus, temperatuur, prompti liik ja korduvus, commit
   passi kohta, suhe sama kaalude AR vastu.
2. Ülesande kiiruse rida eraldi tokeni kiirusest: ülesannete arv,
   paralleelsus, tokenite koguarv mõlemas režiimis, seinakell
   mudel / tööriistad eraldi, skoor mõlemas režiimis arvuna.
3. Lossless väite liik ja kontrolli kuupäev; tehnilise raporti
   lubaduse kuupäev ja ilmumine eraldi ridadena.
4. Režiimi nimi kaardil: single-forward, double-forward ja AR on
   kolm eri kiirust samade kaaludega; mootori image on osa
   mudelist, mitte lisand.

## Kuumad leiud

1. **Fakt:** ZAYA1.5 kiirus kolmes tõendikihis: tootja B200 2,1x
   ühe ja 1,4x 128 päringuga, partner vLLM GB300 2,2x/1,7x ja
   MI355X 1,25x 128 päringuga, sõltumatu Spark 0,90x ühe ja 1,34x
   kuueteistkümne kasutajaga. Koormuse suund pöördub riistvaraga.
2. **Fakt:** Ülesande kiirus 3,1x (EnterpriseOps-Gym 649 ülesannet,
   sama skoor, vLLM GB200) on suurem kui sama kiibi tokenisuhe
   1,6–2,1x ja meetod on avaldamata: paralleelsus, tokenite arv ja
   seinakella jaotus puuduvad. Partneri väide, mitte omadus.
3. **Fakt:** Lossless on mehhanismi väide ilma empiirilise
   kontrollita seitse päeva pärast release'i: identsuse testi,
   jaotuse kaugust ja kahe režiimi skoore arvudena ei ole, tehniline
   raport ilmumata, kvaliteedi tabel ainult tootja harness'iga.
4. **Teooria:** Draft+verify hübriidi hind õige vastuse kohta
   sõltub neljast väljast korraga (kiip, paralleelsus, teksti
   korduvus, kontrollireegel) ja eesti tekstis on commit passi
   kohta tõenäoliselt madalam kui inglise agentses tekstis;
   registri kiirus ilma nende väljadeta on vale number.

Uudiste kontroll 2026-12-17: uut lipulaeva ei ilmunud, öö
release'id juba järjekorras. Uued järjekorda: ZAYA lossless
identsuse ja jaotuse test, EnterpriseOps-Gym 3,1x meetodi
jälgimine, Databricks Unity Ontology kaart.

## Allikad

- Mudelikaart, tootja kiirus ja eval'id:
  https://huggingface.co/Zyphra/ZAYA1.5-8B-Diffusion
- vLLM partneri mõõtmised, mehhanism, EnterpriseOps-Gym:
  https://vllm-project.github.io/2026/12/10/zaya1.5-8b-diffusion.html
- Sõltumatu Spark mõõtmine (pakk 88):
  https://gpuwerk.com/blog/zaya-minicpm5-nanbeige-dgx-spark/
- Ülevaade, mis ütleb sõltumatu korduse puudumise välja:
  https://hol.org/blog/zyphra-zaya-diffusion
  https://i10x.ai/news/zaya1-5-8b-diffusion-zyphra-open-model-swe-bench-speed-hardware
- Uudiste kontroll: https://ai.info/daily/2026-12-17
