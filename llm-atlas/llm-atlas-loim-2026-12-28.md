# LLM / keelemudelite atlase lõim — vahemärked ja leiud teemade kaupa

Logitud 2026-12-28 Marguse korraldusel: kogu see lõim ja vahemärked
tehnoloogia logi sisse ja kõrvale oma teemadega, et siin arutatu kaduma
ei läheks. See fail on kõrvalfail; põhilogi on TEHNOLOOGIA-LOGI.md
samas kaustas. Täistekstid jäävad atlase pakkidesse, siin on ainult
vahemärked, nurgad ja lahtised kohad linkidega.

Lõim: Map language model history (side chat
8e917fb8-eb86-4f7e-a394-a50e0c1b573f). Tellimus 2026-12-14 02:39 EET:
LLM ja keelemudelite rapid research esimestest mudelitest, firmade ja
hulga kasv, varasemad äpikasutused, pärast iga umbes 45 minuti tagant
uus pakk, ka unofficial / banned / leaked / teiste kultuuride mudelid
tehnoloogiliselt ja ajalooliselt, moraalita. Piir: lekkinud
omandiõigusega kaalude allalaadimislinke ei jagata, alla ei laeta,
kontosid ei looda.

Seis logimise hetkel 2026-12-28 03:14 EET: pakid 0-458, INDEX kuumad
leiud kuni 1538, järjekord kuni 1508. Atlas:
goals/x-lab/files/llm-keelemudelid-uuring/ (INDEX.md samas).
Avalik uks pakkideni 0-415:
https://luureamet.github.io/Muse-margus-public/llm-atlas/

## Teema 1: ühik ei ole nimi

- Logic-deduction, korduv läbi atlase: mudeli ühik on snapshot + API ID
  + kuupäev, mitte nimi. Sama nimi, eri mudel: Grok 4.8 kolmas kandja,
  Jamba, Granite, InVRAM, zLLM kolm mootorit, Duo v1.2 sama nimi kahe
  kuupäevaga (pakk 455), silt 2B tegelikult 2,91B (pakk 446).
- Fact (pakk 453): Grok 4.8 sai 27.12 avaliku eel-skoori enne ilmumist,
  1,8T looped AA Index v5.1.1 peal 56,8, koht 6/47, aga API-t ega kaale
  ei ole ja skoorid on Muski sõnul varasematest jooksudest. Arv on
  tootja alampiir, mitte mõõdetud toode. Register vajab eel-skoori oleku
  välja.
- Lahtine: Grok 4.8 beeta lubatud pärast jõule, 3,6T treeningu lõpp
  umbes 13.01.2027 varasema paki järgi. Ilmumisel kontrollida API ID,
  hind, eesti keel, mitte ainult skoor.

## Teema 2: otsustusmudelid, Marguse oma tööriist

- Fact (pakk 36 ja edasi): otsustusmudelid on oma klass, jah/ei, valik
  ja skoor tõenäosusega, dekodeerimine kaob, hind ülesande kohta,
  väljundil tokenimaksu ei ole. Otse seotud Marguse eesmärgiga
  "Oma otsustusmudelite tööriist" (goal_a76bb650a016).
- Fact (pakk 171): eesti keele mõõtmisprotokoll valmis, 8 kandidaati,
  1000 paari, alla 2 USD, aga mõõtmine ise tegemata. Kalibreerimine on
  põhirisk.
- Fact (pakk 416): DECIBEL audit 20 otsustusmudelit, 7 kallutatust:
  vale autoriteet langetas finantsitäpsuse 79 pealt 53 protsendile,
  vastuse järjekorra pööre liigutas tõenäosust umbes 14 punkti.
  Kalibreerimine üksi ei piisa, vihjetundlikkus on eraldi väli.
- Fact (pakk 437): Vercel vercel/auto otsustusmudel hindab raskust
  4 astmes 1,5 s tähtajaga ja ei vasta ise. Theory: säästu lagi on
  kogumi hinnasuhe täpselt 2,0 korda, mitte kümnekordne.
- Lahtine: eesti mõõtmine, auditi jälg ja ülekirjutamise õigus,
  vaikne mudelivahetus läve taga (Archeri teemad, järjekorras).

## Teema 3: eesti keel, peaaegu alati 0/3

- Fact, korduv loendus igas viimases pakis: eesti keel nimetamata või
  mõõtmata 0/3. See ei ole tühine rida, see on atlase peamine auk.
- Fact varasematest pakkidest: tokenimaks eesti keeles umbes 2,78
  tokenit sõna kohta inglise 1,23 vastu, umbes 2,26 korda; kohandamine
  võidab mitmekeelsust, EstLLM-8B 69,5 ja EstLLM-70B 78,1 oma
  mõõdupuul; TildeOpen-30B 34 keelt koos eesti keelega; TinyASR eesti
  WER 9,7; Voxtral STT eesti sees, TTS väljas; NeuTTS Mini 1 üheksa
  keelt ilma eesti keeleta (pakk 454).
- Theory: kvantiseerimine ja kärpimine tabavad eesti keelt tõenäoliselt
  tugevamini, mõõtmata. Protokollid on järjekorras paljudes kohtades,
  tehtud mõõtmisi vähe. Järgmine samm ei ole uus protokoll, vaid üks
  tehtud mõõtmine nimetajaga.

## Teema 4: mälu koht otsustab, KV ja olek

- Fact (pakid 427, 429, 438, 440, 445, 451): KV vahemälu kokkusurumine
  ja kolimine SSD/NVMe peale on omaette toode. KVBits 72 korda väiksem
  arvutusena, HorizonKV sama süsteem 2560 korda, 493,9 korda või
  45,6 protsenti parem sõltuvalt nimetajast, SealKV kodeerib alles
  pitseeritud plokis, hkv NVMe GPU sessioonimälu umbes 109 MiB,
  KV-kristalliseerimine KV -61,1 protsenti ja täpsus +38,4 punkti, aga
  naiivne keskmistamine kustutab üllatustokeni 100,0 pealt 0,0 peale.
- Fact (pakk 435): ühine spekulatiivkorpus lekib teise kasutaja sisu
  ka KV isolatsiooni jõustamisel, saladus kandidaatide seast 30/30.
  Jagatud oleku kasu otsustab piir, mitte jagamine ise.
- Theory: register vajab iga skoori kõrvale oleku koha välja: kus KV
  elab, kes kirjutas, kes luges, milline osa kaitstud (Uni-Merge GGUF
  hoiab 24 väravat BF16 kujul, pakid 437 ja 457).

## Teema 5: spekulatiivdekodeerimine ja raisatud töö

- Fact (pakid 433, 434, 439, 443): kiirendus järgib seda, kui palju
  vastusest on enne genereerimist olemas ja kui palju tööd ära
  visatakse. Promptipõhine mustand grammatikaparandusele 12,24 korda,
  odavaim mustandaja ei ole mudel; LoopLattice 1,35 korda vahet ainult
  ajakava reeglist; ReTree ära viskamine lõpetatakse, +9,3 kuni
  +10,5 protsenti; 2DSD varase loopi lugem on mustandaja ilma eraldi
  mudelita.
- Theory: iga kiirenduse kõrvale raisatud töö väli nimetajaga, muidu
  pealkiri varjab, kust võit tuli.

## Teema 6: keeldumine elab väikeses osas

- Fact (pakid 439 ja 456, sama laine kaks korda): Ling-3.3-flash sai
  kolm keeldumise eemaldamise ehitust, puudutatud osa 0,82 protsenti
  tensoritest kuni 128 tiheda tensorini, kõva keeldumine tegija
  mõõtmisel nulli lähedale. Sõltumatut kordust ei ole.
- Fact (pakk 458): Muse-Glimmer abliteration keeldumine 92 pealt
  0 protsendile, aga AgentDojo prompt injection 0 pealt 55,0
  protsendile. Keeldumise eemaldamine eemaldab ka injectioni kaitse.
- Fact (pakk 448): QunYou keeldumine sõltub mõtlemislülitist sama kaalu
  peal, kasv 5,7 korda. Ühe režiimi mõõtmine mõõdab poolt mudelit.
- Lahtine: võimekuse hind kolme mõõdupuuga ja sõltumatult mõõtmata;
  eesti keele keeldumine ja injection koos mõõtmata.

## Teema 7: mõõdupuu, nimetaja, peidetud osa

- Logic-deduction läbi pakkide 430-458: pealkirja arv ilma nimetaja,
  ühiku, loendaja, kohtuniku ja surveeta valetab. Näited: Hiina
  tokenikasutus üle 1200 triljoni päevas, loendusmeetod avaldamata
  (pakk 440); SlopBench Claude kohtunikud 98-100 protsenti, inimesed
  8,0 (pakk 441); gBench ühe küsimuse eemaldamine pööras otsuse
  (pakk 447); OmniRoute tasuta tokenite pealkiri ja aus loendus
  erinevad 87,4 korda samas README-s (pakk 454); MinerU oma mõõdupuu
  95,71, sõltumatu 77,2 (pakk 454).
- Fact (pakid 430 ja 450, kordus): väljamõeldud viited 128 193 aastal
  2025, eelretsensioon laseb umbes poole läbi. Fact (pakid 432 ja 450,
  kordus): meditsiininõu surve all 95,6 pealt umbes 17 protsendile.
  Ühe vastuse benchmark mõõdab lage, mitte toodet.
- Theory: register vajab iga arvu kõrvale nimetaja välja koos piiri,
  ühiku, loendaja, kohtuniku ja survega.

## Teema 8: avalik osa ei ole tipp

- Fact (pakk 458): Meta Universal Brain tippskoor kuulub 308M
  large'ile, mida alla laadida ei saa, avalik base 85M CC BY-NC 4.0.
- Fact (pakk 449): MoGe-4D kaalud väljas, kood compliance review all
  kuupäevata. Allalaaditav ei ole käivitatav ega kontrollitav.
  Basil 1B vastupidine näide: kaalud, kood, andmed ja
  vahekontrollpunktid väljas, terve ahel kontrollitav.
- Fact (pakid 438, 444, 458, sama mudel kolm korda):
  Uni-Merge-Qwen4-35B-A3B-General-10in1 keskmine +2,51 punkti, AIME
  -10,00 punkti. Merge ostab laia paranemise terava oskuse hinnaga,
  halvima rea väli peab keskmise kõrval olema.
- Theory: release on osade nimekiri kuupäevadega: kaalud, kood,
  andmed, juhis, litsents, värav. Silt "avatud" on kihiline.

## Teema 9: esitus otsustab, paki 457 vahemärge

- Fact (pakk 457): Fragmentia-AI signaal on cfDNA fragmendi kujus,
  mitte mutatsioonis, sisend 100-1000 korda vähem. Tokeni ühik on
  fragment, mitte alus.
- Fact (pakk 457): FigArchitect parandus patchina, mitte terve pildi
  uuesti tegemine, kulu 15,3 korda vähem. Paranduse ühik on stseeni
  osa.
- Fact (pakk 457): Uni-Merge-Qwen3.5-4B GGUF kvantiseerimine ja
  litsents ei ole ühtlased, kaitstud väravad BF16 kujul, litsents
  other muudetud OpenRAIL-M ühe vanema kaudu.
- Theory: esitus otsustab kolmes kohas: tokeni ühik, paranduse ühik,
  kaitstud tensorid.

## Teema 10: avalik uks, teised AId, sünk defekt

- Fact: 2026-12-26 Margus valis mõlemad: avalik uks ja süvendus teiste
  AIdega. Avalik uks elus ja sisselogimata kontrollitud, pakid 0-415,
  420 faili, Archer kontrollis sõltumatult 200 esilehele, INDEXile ja
  pakile 415. Zulip küsimus viies organis, vastuseid logimise hetkeks
  teada ei ole. Tehno/language zuliprc puudub.
- Fact, Archeri viis nõrgemat kohta: otsustusmudelid ainult tootja
  skooridega, lipulaeva eesti arv puudub, pakk 415 tegija mõõdetud,
  otsingumudeli eesti puudub, kõne ASR/TTS ühine arv puudub. Kolm uut
  teemat Theory sildiga: otsustusmudeli auditi jälg, eesti morfoloogia
  mõju kalibreerimisele, vaikne mudelinihe kanaari komplektiga.
  Register Likely enne uusi pakke, aga skeemina: külmuta skeem v1,
  täida esimesed 50 mudelit.
- Defekt, lahtine: pakid 416-458 ja uuem INDEX ei ole tõendatult
  privaatses master peeglis ega avalikus ukses. Mitme paki tööline
  ütles ausalt: git pushi ei tehtud, kaust ei ole git repo, push
  ebaõnnestus ühenduse katkemisega. All files always to git reegel on
  siin korduvalt katki. Järgmine hooldussamm: sünk atlas privaatsesse
  peeglisse ja avalik llm-atlas uuendada, remote ja elus Pages
  tagasi lugeda, alles siis öelda sünkitud.
- Defekt, kordused: Uni-Merge Qwen4 kolm korda (438, 444, 458),
  Ling laine kaks korda (439, 456), GitHub detektorid kaks korda
  (442, 452), viited ja meditsiin kaks korda (430/450, 432/450),
  KV lugeja/kirjutaja kordus pakist 371 pakis 446. Kordus märgiti
  vestluses ausalt, aga INDEX loendus nimetas need ikka katmata
  leidudeks. Parandus uue märkega, vana ei kustutata.
- Lahtine: pakk 417 fail on olemas, selle esitamine vestluses ei ole
  transcriptis näha. Enne sisu väitmist INDEX ja pakk üle lugeda.

## Lahtised kohad kokku

1. Sünk ja avalik uks pakkideni 458, tõend remote ja elus lehelt.
2. Üks tehtud eesti mõõtmine nimetajaga, otsustusmudel esimesena.
3. Struktureeritud register skeem v1, esimesed 50 mudelit, enne kui
   pakkide arv veel kasvab.
4. Zulip vastused 2026-12-26 küsimusele, tehno/language zuliprc.
5. Grok 4.8 ilmumine, Character.AI sulgemine 31.12.2026,
   Perspective API sulgemine 31.12.2026 järelkontroll.
6. Korduste loendus INDEXis parandada uue märkega, mitte kustutada.

## Lisakirje 2026-12-28 pakk 459

- Fact: PlatonicGram adapter 591 852 baiti ilma baasita, aus negatiivne
  release, skoor kuulub baasile. MIRAI komplekt jaguneb inference,
  treeningu ja sõltuvuste osaks, LIBERO-Plus -19,5 punkti simulatsioonis.
  Olmicro viis base suurust, 1707 vahecheckpointi, instruct puudub.
- Theory: komplekt otsustab, register vajab sees/väljas/mujalt välja.
- Fail: goals/x-lab/files/llm-keelemudelid-uuring/459-komplekt-otsustab-platonicgram-mirai-olmicro-2026-12-28.md

## Lisakirje 2026-12-28 pakk 460

- Fact: Gemini krüptoanalüüsi kaitse kolmas labor sama piiriga,
  CryptoScan 99/104 vastatud ja 0 keeldumist avaldatud töö hindamisel.
  Clairic tüübitud väljad usalduse ja p_null arvuga. SingVL skoorib
  kandidaate choice/noul/score vormis, LICENSE fail puudub.
- Theory: väljundi vorm otsustab.
- Fail: goals/x-lab/files/llm-keelemudelid-uuring/460-valjundi-vorm-otsustab-gemini-krupto-kaitse-clairic-singvl-2026-12-28.md

## Lisakirje 2026-12-28 sünk ja avalik uks tehtud

- Fact: Marguse korraldusel sünk ja avalik uks pakkideni 458, tegelikult
  kaasas ka 459-460. Privaatne peegel master-overview commit 2e64ea11,
  hosting main ls-remote sama SHA. Avalik GitHub kolm commitit
  97a5c72c, 073e2249, 8594f091. Pages elus kontrollitud: esileht
  "461 pakki (0-460), kuumad leiud kuni 1546, järjekord kuni 1516",
  pakk 460 HTTP 200.
- Uks: https://luureamet.github.io/Muse-margus-public/llm-atlas/

## Lisakirje 2026-12-28 versioonid ja tõlgendused ei kao

- Marguse reegel 04:52 EET: oluline on mitte tekitada andmete ja
  huvitavate tõlgenduste kadu. Lisa versioonid alati, näita versioone,
  tõlgendusi, eelmisi parandusi ja tooltipse. Info kadumiseks põhjust
  ei ole. Topelt kontroll kvaliteedi jaoks hea, kolmas veel eri nurga
  alt, kuni uusi leide ei teki, veel parem.
- Rakendatud kohe: avaliku ukse index.html alla versioonide ja
  tõlgenduste kokkupandav osa tooltipidega, eelmine seis 416 pakki
  alles, praegune 461 kõrval, tõlgendus Theory sildiga.
- Korduste märge parandus: sama asi eri nurga alt ei ole iseenesest
  viga. Viga on ainult siis, kui uus nurk, versioon või tõlgendus ei
  lisandu ja loendus nimetab selle katmata leiuks.

## Lisakirje 2026-12-28 pakk 461

- Fact: kolm nullist treenitud väikemudelit, ausad nimetajad, SFT
  halvendus kaardil avaldatud. Andme-eelarve ja segu otsustavad, mitte
  arhitektuur.
- Theory: väikemudeli kaart on ausam kui lipulaeva oma.
- Fail: goals/x-lab/files/llm-keelemudelid-uuring/461-nullist-otsustab-hl-nano-syndrax-poton-2026-12-28.md

## Lisakirje 2026-12-28 pakk 462

- Fact: Gemini krüptokaitse rullub enne poliitikateksti, SingVL kolm
  väärtust ühe nime all 27 päevaga kaalude vahetusega sama ID all,
  Clairic eesti katse protokoll 520 välja alla sendi.
- Theory: versioon otsustab, Marguse versioonireegli otsene tõend.
- Fail: goals/x-lab/files/llm-keelemudelid-uuring/462-versioon-otsustab-gemini-poliitika-singvl-kaart-clairic-eesti-2026-12-28.md

## Lisakirje 2026-12-28 pakk 463

- Fact: Bead loop kihid kutsuja valikul, ZeroLattice 2,1773 bpw hind
  PPL ja kiirus, OrbitQuant draft sama kadu ei ole sama vastus.
- Theory: töö hulk tokeni kohta otsustab.
- Fail: goals/x-lab/files/llm-keelemudelid-uuring/463-too-hulk-tokeni-kohta-otsustab-bead-loop-zerolattice-orbitquant-2026-12-28.md
