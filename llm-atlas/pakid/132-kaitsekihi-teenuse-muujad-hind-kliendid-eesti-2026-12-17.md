# Pakk 132 — Kaitsekihi teenuse müüjad: kes müüb klassifikaatorit ja väravat teistele, hind ja kliendid

Kuupäev: 2026-12-17 22:57 EET. Järjekorra teema 110 (pakist 34).
Sildid: Fakt / Tõenäoline / Teooria. Hinnad loetud 2026-12-17 otsingutulemustest,
mis viitavad müüjate hinnakirjadele ja dokumentatsioonile novembris–detsembris 2026;
iga hinna juures on allikas. Ühtne arvutus on meie oma ja meetod on kirjas.

## Lühidalt

Kaitsekiht ei ole üks turg, vaid neli kihti nelja hinnaga:

1. **Labor annab klassifikaatori tasuta ära** (OpenAI, Mistral) — hind 0, piir on
   kiirus ja konto, mitte raha.
2. **Pilvefirma müüb värava** (Google Model Armor, Amazon Bedrock Guardrails,
   Microsoft Azure Content Safety, Cloudflare AI Gateway) — hind tokeni, ühiku
   või poliitika kaupa, suurusjärgus 10–500 USD miljoni lühikese kontrolli kohta.
3. **Avatud kaalud renditakse hostija käest** (Llama Guard 4 DeepInfra ja
   Cloudflare peal) — hind tokeni kaupa nagu tavaline mudel.
4. **Platvormimüüja müüb operatsiooni** (Hive/Deploy, Lakera/Check Point,
   Protect AI/Palo Alto, Alice/ActiveFence, Checkstep) — hind on aastane
   leping, avalik hind enamasti puudub, suurusjärk 74 000–500 000 USD aastas.

Fakt: sama töö — üks lühike tekst sisse, otsus välja — maksab avalike hindade
järgi 0 kuni umbes 7 400 USD miljoni kontrolli kohta. Vahe ei ole klassifikaatori
täpsus, vaid see, mida koos otsusega müüakse: SLA, logid, apellatsioon,
regulaatori aruanne, inimtöö ja vastutus.

## 1. Neli kihti tabelis

| Kiht | Müüja / toode | Riik | Mida müüakse | Avalik hind | Kliendid / tõend |
|---|---|---|---|---|---|
| Labor tasuta | OpenAI `omni-moderation-latest` | USA | 13 kategooriat, tekst+pilt, skoorid | 0 | iga OpenAI API konto |
| Labor tasuta | Mistral Moderation 2 `mistral-moderation-2603` | Prantsusmaa | 11 kategooriat, sh jailbreaking ja PII, 128k kontekst | 0 | iga Mistral API konto |
| Pilvevärav | Google Model Armor | USA | sisu + injection + PII + pahatahtlik URL + CSAM | 2M tokenit/kk tasuta, siis 0,10 USD / 1M tokenit | Google Cloud ja Gemini Enterprise kliendid |
| Pilvevärav | Amazon Bedrock Guardrails | USA | 6 poliitikat, igaüks eraldi arvel | 0,10–0,17 USD / 1000 ühikut poliitika kohta | AWS kliendid, ka välise mudeli ees `ApplyGuardrail` kaudu |
| Pilvevärav | Microsoft Azure Content Safety | USA | tekst, pilt, Prompt Shields, kaitstud materjal | 0,375 USD / 1000 kirjet (kuni 1000 märki), 5000/kk tasuta | Azure ja Foundry kliendid |
| Pilvevärav | Cloudflare AI Gateway Guardrails | USA | Llama Guard 3 8B + Prompt Guard 2 86M väravas | Workers AI tokenihind, Llama Guard 3 sisend 0,484 USD / 1M tokenit | Cloudflare kliendid |
| Hostitud avatud kaalud | Llama Guard 4 12B DeepInfra peal | USA (Meta mudel) | 14 ohukategooriat, tekst+pildid | 0,18 USD / 1M tokenit | igaüks API kaudu |
| Platvorm | Hive, alates 26.10.2026 nimi Deploy | USA | tekst, pilt, video, audio, AI-sisu tuvastus, ülevaatuse töölaud | tekst 0,50 ja pilt 3,00 USD / 1000 päringut, aga ainult 100 päringut päevas; tootmine lepingu järgi | Reddit, Yubo, Chatroulette, Tango nimetatud |
| Platvorm | Lakera Guard, nüüd Check Point AI Guardrails | Šveits / Iisrael | prompt, väljund, tööriistakutsed ja -vastused ühe kutsega | Community 10 000 päringut/kk tasuta; AWS Marketplace 74 000 USD aastas 10M päringu eest | Dropbox nimetatud; Check Point ostis 22.10.2025 umbes 187M USD eest |
| Platvorm | Protect AI, nüüd Palo Alto Prisma AIRS | USA | mudeli skaneerimine, runtime kaitse, red teaming | eraldi ei müüda; Prisma AIRS litsents, API kaitse miljardi tokeni kaupa kuus | Hugging Face Guardian skanner; Fortune 500 kliendid nimetamata |
| Platvorm | Alice (endine ActiveFence) | Iisrael / USA | tuvastus + ohuteave + analüütikud, 750M signaali päevas väide | avalik hind puudub; AWS Marketplace AI guardrails kirje 500 000 USD / 12 kuud | suurimad platvormid ja AI laborid, nimed avaldamata |
| Platvorm | Checkstep | Ühendkuningriik | poliitikamootor, järjekorrad, apellatsioonid, DSA/OSA aruanded | avalik hind puudub, demo enne hinda | ostis novembris 2026 Unitary trust and safety äri |

## 2. Ühtne arvutus: miljon lühikest kontrolli

Meetod: üks kontroll = 400 märki teksti. Model Armor loeb tokeniks 4 märki
ilma tühikuteta, seega umbes 100 tokenit kontrolli kohta. Bedrock ja Azure
loevad kuni 1000 märki üheks ühikuks/kirjeks, seega 1 ühik kontrolli kohta.
Hostitud Llama Guard juures arvestame sisendiks 200 tokenit (tekst + malli
üldkulu), väljund on lühike. Lakera hind on päringu, mitte märgi järgi.

| Tee | Arvutus | Hind 1M kontrolli kohta |
|---|---|---|
| OpenAI Moderation | tasuta, kiirusepiir konto taseme järgi | 0 USD |
| Mistral Moderation 2 | tasuta, kiirusepiir organisatsiooni järgi | 0 USD |
| Google Model Armor | 100M tokenit, 2M tasuta, 98 x 0,10 | umbes 9,80 USD |
| Llama Guard 4 DeepInfra peal | 200M tokenit x 0,18 / 1M | umbes 36 USD |
| Cloudflare Guardrails (Llama Guard 3) | 200M tokenit x 0,484 / 1M | umbes 97 USD |
| Bedrock Guardrails, ainult sisu filter | 1M ühikut x 0,15 / 1000 | 150 USD |
| Azure Content Safety tekst | 1M kirjet x 0,375 / 1000 | 375 USD |
| Bedrock Guardrails, 4 tasulist poliitikat | (0,15+0,15+0,10+0,10) x 1000 | 500 USD |
| Hive/Deploy tekst self-serve | 1M x 0,50 / 1000, aga piir 100 päringut päevas | 500 USD hinnakirjas, tootmises leping |
| Lakera / Check Point AI Guardrails | 74 000 USD / 10M päringut aastas | 7 400 USD |

Fakt: odavaim avalik tasuline tee (Model Armor) ja kalleim avalik
päringuhind (Lakera) erinevad umbes 750 korda. Teooria: vahe ostab
agentide tööriistakontrolli, toe, SLA ja müügiprotsessi, mitte 750 korda
paremat klassifikaatorit. Seda vahet ei ole ükski müüja avalikult
täpsusarvuga põhjendanud — pakis 130 mõõdetud recall ja FPR olid mudelite,
mitte teenuste kohta.

## 3. Miks labor annab tasuta

Fakt: OpenAI moderation endpoint on tasuta ja ei loe kuupiiri sisse; piir on
kiirus: Free tase 250 päringut minutis ja 5000 päevas, Grow tase 5000
minutis. Mistral Moderation 2 on hinnakirjas 0 USD / 1M tokenit, 11
kategooriat, sh jailbreaking ja PII, mida OpenAI 13 kategooria seas ei ole.

Tõenäoline: tasuta klassifikaator on labori jaoks odav kindlustus. Kui
arendaja kasutab labori enda väravat, on laboril tõend, et värav oli olemas,
ja arendaja jääb labori konto, võtme ja piiride sisse. Klassifikaatori
jagamine ei maksa laborile peaaegu midagi, sest üks kontroll on lühike ja
mudel on väike võrreldes lipulaevaga.

Teooria: tasuta värav tapab iseseisva klassifikaatori müügi altpoolt.
Platvormimüüja ei saa müüa ainult otsust "safe/unsafe", sest see on 0 USD.
Müüa saab seda, mida tasuta värav ei anna: oma poliitika, logid, apellatsioon,
regulaatori vorm, inimülevaatus ja keeled, mida labor ei kata.

## 4. Ostulained: iseseisev müüja kaob suure sisse

Fakt, kolm tehingut koos summaga:

- Palo Alto Networks ostis Protect AI, lõpetatud 22.07.2025, kogusumma
  634,5M USD (607,4M sularaha + 27,1M asendusaktsiaid) ettevõtte enda
  avalduse järgi. Protect AI eraldi enam ei müüda, leht suunab Prisma AIRS-i.
  Avatud LLM Guard teek arhiveeriti juulis 2026.
- Check Point ostis Lakera, lõpetatud 22.10.2025, umbes 187M USD sularaha
  SEC aruande järgi. Toode on nüüd Check Point AI Guardrails, API aadress
  on ikka Lakera oma.
- Checkstep ostis novembris 2026 Unitary trust and safety äri; kliendid
  hoidsid lepingud. Summa avaldamata.

Fakt: kuus AI guardrail idufirmat osteti septembrist 2024 septembrini 2026
ühe ülevaate loenduse järgi (meetod: ülevaate enda nimekiri, ei ole meie
loendus). Cisco Robust Intelligence ja Palo Alto Protect AI on sama mustri
varasemad näited.

Tõenäoline: kaitsekiht liigub turvafirma platvormi sisse, nagu viirusetõrje
liikus operatsioonisüsteemi sisse. Ostja ei osta klassifikaatorit, vaid
kliendibaasi, andmevoo ja koha hanke nimekirjas. Protect AI puhul oli
Hugging Face Guardian skanner tõend: 4,47M mudeliversiooni skaneeritud
01.04.2025 seisuga 1,41M repos.

## 5. Eesti keel müüjate nimekirjades

| Müüja | Keeleväide | Eesti keel |
|---|---|---|
| Bedrock Guardrails Standard | pikk nimekiri, osa keeli "optimized", osa "supported" | Fakt: eesti keel on "supported", mitte "optimized"; Classic tase ainult inglise, prantsuse, hispaania |
| Azure Content Safety | treenitud ja testitud 8 keelt | Fakt: eesti keel ei ole 8 seas; kaitstud materjal, groundedness ja custom categories ainult inglise |
| Google Model Armor | 9 testitud keelt ühe ülevaate järgi | eesti keele olemasolu ei leitud |
| Cloudflare Guardrails | 8 keelt: en, fr, de, hi, it, pt, es, th | Fakt: eesti keel väljas |
| Lakera / Check Point | üle 100 keele väide | eesti keel eraldi nimetamata |
| Hive/Deploy tekst | umbes 30 keelt tabelis | eesti keel eraldi kinnitamata |
| Alice / ActiveFence | 117+ keelt väide | eesti keel eraldi nimetamata |
| Checkstep | 100+ keelt väide | eesti keel eraldi nimetamata |

Fakt: ainus müüja, kelle avalik nimekiri nimetab eesti keele eraldi, on
Amazon Bedrock Standard tase, ja sealgi on aste madalam kui inglise või
soome keelel ("supported" vs "optimized and supported"). See sobib paki 130
leiuga: mitmekeelne recall oli 43 inglise 69 vastu. Keeleväide "100+ keelt"
ilma nimekirjata ei ole tõend eesti keele kohta.

## 6. Mida see atlase registris tähendab

Mudeli kaardile lisandub teenuse kiht. Klassifikaatoril on nüüd kolm eri
staatusvälja: kaalud (avatud või mitte), teenus (tasuta, tokenihind,
leping) ja omanik (iseseisev või ostetud, ostja ja kuupäev). Pakis 129 oli
versiooniväli; siin on omanikuväli. Lakera Guard ja Protect AI näitavad, et
toote nimi, hind ja isegi avatud teegi hooldus võivad muutuda ilma, et
mudel ise muutuks.

Kuumad leiud:

1. Fakt: kaks laborit (OpenAI, Mistral) annavad klassifikaatori 0 USD eest,
   pilvevärav maksab 10–500 USD miljoni kontrolli kohta ja platvormileping
   7 400 USD miljoni päringu kohta avaliku AWS hinna järgi. Miks oluline:
   hind ei mõõda klassifikaatorit, vaid paketti selle ümber.
2. Fakt: Protect AI (634,5M USD) ja Lakera (umbes 187M USD) osteti turva-
   firmade sisse; Protect AI avatud LLM Guard arhiveeriti pärast ostu.
   Miks oluline: avatud kaitsekiht võib surra ostu, mitte tehnoloogia tõttu.
3. Fakt: Hive nimetas end 26.10.2026 Deployks ja liigub üldise mudeli-
   hostimise poole; self-serve hind on olemas, aga piir 100 päringut
   päevas teeb selle demo, mitte tootmise. Miks oluline: avalik hind ei
   tähenda avalikku tootmist.
4. Fakt: eesti keele nimetab eraldi ainult Bedrock Standard, madalama
   astmega; Azure 8 ja Cloudflare 8 keele seas eesti keelt ei ole.
   Miks oluline: eesti erialateksti test pakist 130 tuleb joosta just
   Bedrocki ja tasuta laboriväravate peal, sest need on ainsad, kus
   eesti keel on kas nimetatud või hind on 0.

## Uudiste kontroll 17.12.2026 õhtu

Fakt: 17.12 ilmusid Mistral 5 Flash/Nano (pakk 128), Nemotron 3.5 Decision
ja Hydra 1 Flash (pakid 51, 122). Uued nimed, mida atlas veel ei kata ja mis
lähevad järjekorda: Baseten Nibbling (avatud kaalud, Inkling pealt
post-treenitud, retsept avalik), LangChain raven-1 (agentide hindamismudel,
väide umbes 450 korda odavam kui Opus 5.5 hindamine), Google Gemini
Titanium (küberturbe mudel, ainult heakskiidetud partneritele, 6/30 USD
1M tokeni kohta väide) ja Weight Space Labs Theta (neural network foundation
model). Kõik neli on uudisteportaalide väited, algallikas kontrollimata.

## Allikad

- https://arcjet.com/compare/ai-content-moderation-apis
- https://inferencetribune.com/story/cheaper-gpt-4-alternatives-for-content-moderation-what-1-million-items-costs-on
- https://deepinfra.com/meta-llama/Llama-Guard-4-12B/voice
- https://docs.mistral.ai/studio/safety-moderation
- https://www.anchorterminal.com/tools/mistral-moderation
- https://www.anchorterminal.com/tools/openai-moderation
- https://stepstocloud.com/amazon-bedrock-guardrails/
- https://builder.aws.com/content/3M0nQxns4ynZ90HCPm0FtgETouC/i-put-amazon-bedrock-guardrails-in-front-of-my-agent-heres-what-still-got-through
- https://supervisor.gg/blog/azure-content-safety-pricing
- https://learn.microsoft.com/en-us/azure/ai-services/content-safety/overview
- https://promptinjectioncost.com/model-armor-pricing
- https://developers.cloudflare.com/ai-gateway/reference/pricing/
- https://www.stork.ai/en/hive-moderation
- https://detectivision.ai/alternatives/hive
- https://agentopsguide.com/lakera-alternatives/
- https://aicompliancevendors.com/vendors/protect-ai
- http://cyberdefensegenius.com/company/protect-ai-now-part-palo-alto-networks/
- https://moderators.net/blog/checkstep-alternatives
- https://hokai.io/guides/best-ai-content-moderation-tools-2026
- https://ai.jenquist.com/posts/2026-12-17.html
- https://aisidaily.com/daily/ai-daily-2026-12-17/
- https://aibriefs.news/briefing/2026-12-17

## Järjekorda lisatud

- Baseten Nibbling, LangChain raven-1, Gemini Titanium ja Theta kaardid algallikatest.
- Eesti erialateksti test Bedrock Standard ja tasuta laboriväravate peal paki 130 protokolliga.
- Kaitsekihi ostude register: kuus tehingut 2024–2026 summade ja avatud teekide saatusega.
