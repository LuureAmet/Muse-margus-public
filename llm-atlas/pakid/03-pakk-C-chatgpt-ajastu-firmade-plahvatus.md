# Pakk C — ChatGPT ajastu ja firmade plahvatus, 2022 lõpp kuni detsember 2026

**Koostatud:** 2026-12-14, Muse rapid research tööline, Marguse LLM/keelemudelite atlasele.
**Periood:** 30. november 2022 kuni 14. detsember 2026.
**Sildid:** **Fakt** = avalik release, raport või mitme allika kokkulangev kuupäev; **Tõenäoline** = hea allikas, kuid definitsioon või üksikasjad kõiguvad; **Teooria** = tõlgendus, mitte mõõdetud fakt.
**Oluline ebakindlus:** 2026. aasta viimaste kuude mudelite nimed ja kuupäevad tulevad siin peamiselt teisestest koondajatest, mitte iga firma algpostitusest eraldi kontrollituna. Mõned koondajad lähevad üksteisega lahku, eriti GPT-6, Gemini 4 ja Claude 5 alavariantide osas. Seepärast on 2026. aasta lõpu osa tähistatud ettevaatlikumalt kui 2023–2025. aasta põhiajalugu. Tuleviku mudeleid ei ole juurde leiutatud; kirjas on ainult see, mida otsing 14. detsembril 2026 tagastas.

## 1. Lühike vastus Marguse põhiküsimusele

**Fakt:** ChatGPT ajastu ei ole ühe firma lugu. See on nelja plahvatuse järjestus.

Esimene plahvatus oli **toode**: 30. novembril 2022 avas OpenAI ChatGPT tasuta uurimis-eelvaatena. Mudel ise oli GPT-3.5 perekonnast ja InstructGPT retsepti järeltulija, kuid uus asi oli liides, hind null, ja see, et tavainimene sai keelemudeliga rääkida ilma API võtmeta. Teine plahvatus oli **open weights**: 24. veebruaril 2023 tuli Meta LLaMA, 3. märtsil 2023 lekkisid kaalud, ja mõne nädalaga sündisid Alpaca, Vicuna, llama.cpp ja tuhanded fine-tune'id. Kolmas plahvatus oli **firmade ja raha hulk**: 2023. aastal sai rahastuse umbes 1812 uut AI firmat ja generatiivse AI erainvesteering hüppas umbes 25,2 miljardi dollarini; 2024. aastal oli uusi rahastatud AI firmasid juba 2049. Neljas plahvatus oli **reasoning ja agent**: alates OpenAI o1-preview'st 12. septembril 2024 ja DeepSeek-R1-st 20. jaanuaril 2025 ei müüdud enam ainult järgmist sõna, vaid mudeli enda mõtlemisaega, tööriistakasutust ja pikka iseseisvat tööd.

**Tõenäoline:** kõige suurem struktuurne muutus ei olnud parameetrite arv, vaid see, et korraga tekkis kolm turgu. Esiteks suletud frontier API-d: OpenAI, Anthropic, Google DeepMind, xAI. Teiseks avatud kaalude ökosüsteem: Meta, Mistral, Alibaba Qwen, DeepSeek, Moonshot, Zhipu/Z.ai, Google Gemma, Microsoft Phi ja lõpuks ka OpenAI gpt-oss. Kolmandaks tuhanded rakendusfirmad, kes ei treeninud alusmudelit, vaid ehitasid selle peale otsingu, koodi, klienditoe, tegelaskujud, agendid ja vertikaalsed tööriistad. Kui küsida "mitu firmat", peab alati küsima, millist kihti loendatakse.

**Teooria:** 2022. aasta lõpus nägi maailm välja nii, nagu üks suletud labor võidaks kõik. 2026. aasta lõpuks on pilt vastupidine ja keerulisem: frontier on koondunud väheste kätte, kuid mudelite hulk, koopiad, destillaadid, merge'id ja väikesed spetsialistid on plahvatanud miljonitesse. Võim koondus üles, levik plahvatas alla. Mõlemad on korraga tõesed ja just see teeb loendamise raskeks.

## 2. Loendusmeetod: üks arv on vale arv

Plaani reegel kehtib täielikult: iga arv tuleb koos meetodiga. Siin kasutatakse nelja erinevat mõõdikut, mis mõõdavad eri asju.

| Mõõdik | Kes loendab | Mida loendab | Mida see ei näita |
|---|---|---|---|
| Notable models | Epoch AI, Stanford AI Index kasutab Epoch'i andmeid | Mudelid, mis on mõjukad, tipptulemusega, palju tsiteeritud või suure kasutajaskonnaga | Kõiki mudeleid, väikeseid fine-tune'e, suletud sisemisi mudeleid |
| Hugging Face Hubi repositooriumid | Hugging Face loendur ja selle analüüsid | Avalikud mudelirepod: base, fine-tune, LoRA, merge, kvantiseeritud koopia, katse | Unikaalseid alusarhitektuure või firmasid |
| Uued rahastatud AI firmad | Stanford AI Index, Quid/Crunchbase/Capital IQ andmetel | Firmad, mis said esimest korda rahastuse | Kõiki asutatud firmasid, rahastamata projekte, suurte firmade siselaboreid |
| Epoch'i kogu andmebaas | Epoch AI ja selle ümberpakendajad | Dokumenteeritud mudelid koos organisatsiooni ja riigiga, ka mitte-notable | Täielikku tsensust; hiljutised kuud on alati poolikud |

**Fakt:** Stanford AI Index 2025 ütleb, et 2024. aastal tegid USA institutsioonid 40 notable mudelit, Hiina 15 ja Euroopa kokku 3. Samas raportis on ka see, et ligi 90 protsenti 2024. aasta notable mudelitest tuli tööstusest, 2023. aastal oli see umbes 60 protsenti. Allikas: https://hai.stanford.edu/ai-index/2025-ai-index-report

**Fakt:** 2024. aasta AI Indexi järgi tegid 2023. aastal USA institutsioonid 61 notable mudelit, Hiina 15, Prantsusmaa 8 ja Saksamaa 5. Tööstus tegi 51 notable mudelit, akadeemia 15, ning kokku ilmus 2023. aastal 149 foundation mudelit, rohkem kui kaks korda rohkem kui 2022. aastal, neist umbes 66 protsenti open-weight. Allikad: https://verbit.ai/blog/ai-technology/competition-in-the-ai-sector-is-heating-up-heres-how-its-impacting-business-and-academia/ ja https://aiwiki.ai/wiki/ai_index_report

**Tõenäoline:** 2025. aasta kohta annavad eri koondajad erinevaid arve, sest Epoch'i andmebaas täieneb tagantjärele. Üks 2026. aasta novembri analüüs ütleb, et Epochil oli 2025. aasta kohta 111 notable mudelit, neist firmad tegid 102 ehk 92 protsenti, ülikoolid üksi 2. Teine, AI Index 2026 andmeid lugenud koondaja ütleb 2025. aasta kohta umbes USA 50–59, Hiina umbes 30–35 ja Lõuna-Korea umbes 5–8 notable mudelit. Need ei ole vastuolu, vaid eri kuupäeva väljavõtted samast kasvavast andmebaasist. Allikad: https://factsfigs.com/projects/ai-tools/who-builds-notable-ai-models ja https://canvasofknowledge.com/stories/countries-building-the-most-ai-models/

**Fakt:** Hugging Face'i pool on suurusjärgus teine. Avalike mudelirepode arv oli 2022. aasta detsembri lõpus 108 473, 2023. aasta detsembri lõpus 450 208, 25. septembril 2024 ületati 1 miljon, 2025. aasta lõpus oli see 2 264 880 ja 2026. aasta augustis ületati 3 miljonit. Aastate kaupa lisandus umbes 100 000 mudelit 2022. aastal, 341 735 aastal 2023, umbes 630 000 aastal 2024 ja 1 184 880 aastal 2025. Allikas: https://huggingface.co/blog/ivanfioravanti/three-million-models-and-counting

## 3. Ajatelg lainete kaupa

### 3.1 2022 lõpp kuni 2023 kevad: ChatGPT, GPT-4, Claude, LLaMA

**Fakt:** 30. november 2022, ChatGPT. 1. märts 2023, gpt-3.5-turbo API, hinnaga 2 dollarit miljoni tokeni kohta. 14. märts 2023, GPT-4 ChatGPT Plusis ja API ootenimekirjas, hinnaga 30 dollarit sisend ja 60 dollarit väljund miljoni tokeni kohta 8K kontekstiga. Samal päeval, 14. märtsil 2023, tutvustas Anthropic Claude'i ja Claude Instantit piiratud ligipääsuga. See kokkusattumine on hea sümbol: samal päeval, kui OpenAI tõstis latid, astus lavale tema kõige olulisem suletud konkurent, kelle asutajad olid OpenAI-st lahkunud. Allikad: https://www.taskade.com/blog/gpt-release-dates ja https://claude.vi.ki/claude-model-history/history/4

**Fakt:** 24. veebruar 2023, Meta LLaMA 7B kuni 65B, ainult heakskiidetud teadlastele mitteärilise litsentsiga. 3. märts 2023 lekkisid kaalud avalikku torrentisse. 13. märts 2023 ilmus Stanfordi Alpaca: LLaMA-7B fine-tune 52 000 juhisnäitega, mis genereeriti OpenAI text-davinci-003 API-ga umbes 500 dollari eest. 30. märts 2023 ilmus Vicuna, LLaMA fine-tune ShareGPT vestluste peal, koos Chatbot Arena algusega. Allikad: https://www.taskade.com/blog/open-source-llm-history ja https://www.llm-timeline.com/

**Tõenäoline:** Alpaca oli olulisem kui tema kvaliteet. Ta tõestas, et juhiste järgimine ei ole ainult suletud labori saladus, vaid retsept, mida saab odavalt kopeerida, kui base mudel on käes. Sellest hetkest alates ei olnud küsimus enam "kas avatud mudel saab rääkida", vaid "kui kiiresti avatud ökosüsteem suletud eelist vähendab".

Samal ajal algas Hiina "saja mudeli sõda". **Fakt:** Baidu ERNIE Bot tuli märtsis 2023, Zhipu ja Tsinghua ChatGLM-6B märtsis 2023, Alibaba Qwen aprillis 2023 beta kujul ja Qwen-7B/14B kaalud augustis 2023, ByteDance'i Doubao augustis 2023, Moonshoti Kimi oktoobris 2023 pika kontekstiga. DeepSeek asutati juulis 2023 Hangzhous, Moonshot AI märtsis 2023 Pekingis. Allikad: https://www.llms.blog/posts/chinas-ai-labs-explained-who-makes-deepseek-qwen-kimi-glm-minimax-doubao-and-ernie ja https://aiwiki.ai/wiki/china_ai

Euroopas asutati aprillis 2023 Pariisis Mistral AI, mille asutajad tulid DeepMindist ja Metast. **Fakt:** 27. september 2023, Mistral 7B Apache 2.0 litsentsiga, välja antud torrentilingina. Detsembris 2023 tuli Mixtral 8x7B, avatud mixture-of-experts mudel, samuti torrentilingina X-is. See oli teadlik stiil: Euroopa väike firma näitas, et release ise võib olla manifest. Allikas: https://www.taskade.com/blog/open-source-llm-history

### 3.2 2023 suvi kuni 2024: Llama 2, Gemini, Grok, Claude 3, GPT-4o

**Fakt:** 18. juuli 2023, Llama 2 7B kuni 70B, nüüd äriliseks kasutuseks lubatud Meta kogukonnalitsentsiga, koos chat-versioonidega. See oli Meta strateegiline pööre: lekkest sai ametlik platvorm. 4. november 2023, xAI Grok-1. 6. detsember 2023, Google Gemini 1.0 Ultra, Pro ja Nano, natiivselt multimodaalne perekond. 6. november 2023, OpenAI GPT-4 Turbo, hind langes 10/30 dollarile miljoni tokeni kohta ja kontekst kasvas 128K-ni.

**Fakt:** 15. veebruar 2024, Gemini 1.5 Pro miljoni tokeni kontekstiga katsena. 4. märts 2024, Claude 3 Haiku, Sonnet ja Opus, kõik pildisisendiga ja 200K kontekstiga; Haiku tuli API-sse 13. märtsil. 28. märts 2024, Grok-1.5 128K kontekstiga. 18. aprill 2024, Meta Llama 3 8B ja 70B. 13. mai 2024, GPT-4o, tekst, pilt ja hääl ühes mudelis, hind 5/15 dollarit, hiljem augustis 2,50/10 dollarit. 20.–21. juuni 2024, Claude 3.5 Sonnet, keskmine mudel, mis lõi eelmist tippu Claude 3 Opust ja tõi kaasa Artifacts liidese. 18. juuli 2024, GPT-4o mini hinnaga 0,15/0,60 dollarit. 23. juuli 2024, Llama 3.1 405B, esimene avatud kaaludega GPT-4 klassi mudel 128K kontekstiga. 25. september 2024, Llama 3.2 1B, 3B, 11B ja 90B, väikesed seadmemudelid ja nägemismudelid. 22. oktoober 2024, uuendatud Claude 3.5 Sonnet ja computer use beeta: mudel vaatab ekraani, liigutab kursorit, klikib ja trükib. 11. detsember 2024, Gemini 2.0 Flash, Google'i agentideks ehitatud põlvkond.

Allikad: https://frontierdot.com/blog/openai-gpt-model-release-timeline/ , https://frontierdot.com/blog/claude-model-release-timeline/ , https://frontierdot.com/blog/gemini-model-release-timeline/ ja https://www.theorempath.com/topics/llama-and-open-weight-models

### 3.3 2024 sügis kuni 2025: reasoning, DeepSeek šokk, GPT-5, Claude 4, Gemini 3

**Fakt:** 12. september 2024, OpenAI o1-preview ja o1-mini, esimesed o-seeria reasoning mudelid, mis kulutavad vastamisele eelnevat mõtlemisaega. 5. detsember 2024, täis o1. 26. detsember 2024, DeepSeek-V3, 671 miljardit parameetrit kokku, 37 miljardit aktiivset tokeni kohta, 14,8 triljonit treeningtokenit, tehnilise raporti järgi 2,788 miljonit H800 GPU tundi ehk umbes 5,576 miljonit dollarit arvestuslikku treeningkulu viimase runi eest. 20. jaanuar 2025, DeepSeek-R1, reasoning mudel MIT litsentsiga avatud kaaludega, koos kuue destilleeritud väikemudeliga 1,5B kuni 70B. 27. jaanuaril 2025 tõusis DeepSeeki äpp USA App Store'i tasuta äppide tippu ja Nvidia aktsia langes ühe sessiooniga umbes 17 protsenti, kaotades umbes 589–593 miljardit dollarit turuväärtust. Allikad: https://www.arageek.com/en/company/deepseek ja https://dev.to/faraz_farhan_83ed23a154a2/chinas-open-models-just-changed-the-price-of-ai-for-everyone-2c61

**Fakt:** 31. jaanuar 2025, o3-mini. 17.–19. veebruar 2025, xAI Grok 3, treenitud Colossus klastril. 24. veebruar 2025, Claude 3.7 Sonnet, Anthropicu esimene hybrid reasoning mudel koos Claude Code eelvaatega. 25. märts 2025, Gemini 2.5 Pro thinking mudelina. 5. aprill 2025, Llama 4 Scout ja Maverick, Meta esimene MoE perekond. 14. aprill 2025, GPT-4.1 API mudelina miljoni tokeni kontekstiga. 16. aprill 2025, o3 ja o4-mini, reasoning mudelid, mis kutsuvad mõtlemise sees tööriistu. 28. aprill 2025, Alibaba Qwen3 kuni 235B MoE, hybrid thinking kaheksa suurusega. 22. mai 2025, Claude Opus 4 ja Sonnet 4 pikkade iseseisvate ülesannete jaoks. 11. juuli 2025, Moonshot Kimi K2, triljoni parameetri klassi avatud MoE agentide jaoks. 5. august 2025, OpenAI gpt-oss-120b ja gpt-oss-20b Apache 2.0 litsentsiga, OpenAI tagasitulek avatud kaalude juurde esimest korda pärast GPT-2 ajastut. 7. august 2025, GPT-5, GPT ja o-seeria ühendamine üheks süsteemiks, mis marsruudib kiire vastuse ja sügava mõtlemise vahel. 29. september 2025, Claude Sonnet 4.5. 18. november 2025, Gemini 3 Pro. 24. november 2025, Claude Opus 4.5, Opuse hind langes 5/25 dollarile miljoni tokeni kohta.

Allikad: https://aiwiki.ai/wiki/ai_model_release_timeline , https://frontierdot.com/blog/claude-model-release-timeline/ ja https://www.taskade.com/blog/open-source-llm-history

**Teooria:** DeepSeek-R1 ei olnud tehniliselt suurim mudel, kuid ajalooliselt oli ta 2025. aasta olulisim release. Põhjus ei ole ainult kvaliteet. R1 ühendas neli asja korraga: frontier reasoning, avatud kaalud, MIT litsents koos destilleerimisloaga ja avalik kulu number, mis sundis iga investorit küsima, kas suletud laborite compute kulutus on ikka õigustatud. Üks release muutis korraga tehnoloogiat, hinda, geopoliitikat ja börsi. Selliseid release'e on ajaloos vähe: ChatGPT, LLaMA leak ja R1 on selle perioodi kolm.

### 3.4 2026: igakuine kadents ja nimede inflatsioon

**Tõenäoline:** 2026. aastal muutus release'i rütm kvartalilisest peaaegu igakuiseks ja nimed muutusid turunduslikuks kihiks tehnoloogia peal. Koondajate järgi tulid 2026. aastal muu hulgas Claude Opus 4.6 ja Sonnet 4.6 veebruaris miljoni tokeni kontekstiga, Gemini 3.1 Pro 19. veebruaril, GPT-5.4 5. märtsil, Gemma 4 2. aprillil Apache 2.0 litsentsiga, DeepSeek V4 Pro eelvaade 24. aprillil, Claude Opus 4.8 28. mail, Claude Fable 5 ja Mythos 5 9. juunil uue Opusest kõrgema kihina, GPT-5.6 Sol/Terra/Luna 9. juulil, Kimi K3 juulis umbes 2,8 triljoni parameetriga, Qwen3.8 augustis, GPT-6 Astra 3. septembril, Grok 4.7 21. septembril, Claude Opus 5.5 22. septembril, Gemini 4 Argon septembris-oktoobris, Claude Fable 5.2 ja Mythos 5.2 9. novembril, Gemini 4 Neon 18. novembril ning GPT-6.2 või GPT-6.3 Astra novembris-detsembris, mille täpses numbris allikad lähevad lahku.

Allikad: https://www.taskade.com/blog/gpt-release-dates , https://byteexplained.com/articles/claude-models-history/ , https://frontierdot.com/blog/gemini-model-release-timeline/ ja https://sirumors.com/releases/

**Fakt allikate kohta:** need 2026. aasta lõpu nimed ei ole kõigis koondajates ühtemoodi kirjas. Üks ütleb GPT-6.2 Astra 17. novembril 2026, teine GPT-6.3 Astra 11. detsembril 2026, kolmas ütleb, et novembris 2026 ei ole GPT-6.1 Astrat olemas. Seepärast tuleb 2026. aasta detsembri seis atlases märkida kui **Tõenäoline, kontrollimist vajav**, mitte kui lõplik register. See on hea näide plaani reeglist: absence in search is not absence, aga ka presence in search is not proof.

**Teooria:** nimede inflatsioon on ise ajalooline fakt. Kui mudelid uuenevad igakuiselt, ei tähenda versiooninumber enam arhitektuuri põlvkonda, vaid toote kalendrit. GPT-5.1, 5.2, 5.4, 5.5, 5.6 ja Claude 4.6, 4.7, 4.8 ning Gemini 3.1, 3.5, 3.6, 3.7, 3.8 näitavad, et "mudel" on muutunud pidevalt uuenevaks teenuseks, mille kaalud vahetuvad kasutaja selja taga. Atlase jaoks tähendab see, et release kuupäev üksi ei piisa; vaja on ka snapshoti, API nime ja pensionile saatmise kuupäeva. Näiteks GPT-4o võeti ChatGPT-st maha 13. veebruaril 2026 pärast seda, kui ta GPT-5 tulekul eemaldati ja kasutajate survel tagasi toodi. Mudeli surm on nüüd tooteotsus, mitte tehniline piir.

## 4. OpenAI liin: ühest äpist operatsioonisüsteemiks

| Kuupäev | Mudel või süsteem | Mis muutus |
|---|---|---|
| 2022-11-30 | ChatGPT, GPT-3.5 perekond | Tasuta chat liides, massikasutus algab |
| 2023-03-14 | GPT-4 | Pildisisend, suur kvaliteedihüpe, suurus ja andmed salastatud |
| 2023-11-06 | GPT-4 Turbo | 128K kontekst, hind 10/30 dollarit |
| 2024-05-13 | GPT-4o | Tekst, pilt, hääl ühes mudelis, hind 5/15 dollarit |
| 2024-07-18 | GPT-4o mini | 0,15/0,60 dollarit, odav kiht muutub normaalseks |
| 2024-09-12 | o1-preview, o1-mini | Reasoning mõtlemisajaga |
| 2024-12-05 | o1 | Täis reasoning mudel |
| 2025-01-31 | o3-mini | Väike reasoning mudel, ka tasuta kihis |
| 2025-04-14 | GPT-4.1 | API ja kood, 1M kontekst |
| 2025-04-16 | o3, o4-mini | Reasoning koos tööriistadega mõtlemise sees |
| 2025-08-05 | gpt-oss-120b, gpt-oss-20b | Avatud kaalud, Apache 2.0 |
| 2025-08-07 | GPT-5 perekond | GPT ja o-seeria üks süsteem routeriga |
| 2025-11-12 | GPT-5.1 | Kohanduv reasoning |
| 2025-12-11 | GPT-5.2 | Instant, Thinking, Pro kihid |
| 2026 | GPT-5.3 kuni GPT-6 perekond | Igakuine kadents, nimed Sol/Terra/Luna ja Astra, täpsed numbrid allikates lahknevad |

Allikad: https://frontierdot.com/blog/openai-gpt-model-release-timeline/ ja https://chatgpt.vi.ki/gpt-model-history/history/1

**Fakt:** OpenAI kõige olulisem muutus ei olnud GPT-5 ise, vaid see, et kasutaja ei vali enam mudelit, vaid süsteem valib kasutaja eest. Router, reasoning effort, tööriistad, mälu, otsing, koodikeskkond ja äpid moodustavad kihi, mis on suurem kui mudel. See tähendab atlase jaoks, et "GPT-5" ei ole üks kaalude komplekt, vaid perekond pluss marsruutimisreeglid, mis võivad muutuda ilma uue nimeta.

**Tõenäoline:** gpt-oss oli strateegiline vastus DeepSeekile ja Qwenile. OpenAI ei saanud enam jätta avatud kaalude lugu ainult Hiina ja Meta kätte, eriti kui valitsused ja ettevõtted hakkasid küsima kohalikult jooksutatavaid mudeleid. Apache 2.0 valik oli signaal: see mudel on mõeldud levikuks, mitte ainult demo jaoks.

## 5. Open weights laine: LLaMA lapsed ja Hiina tõus

Open weights ei ole sama mis open source. **Fakt:** enamikul avatud mudelitel on kaalud allalaaditavad, kuid treeningandmed, treeningkood ja täpne retsept jäävad suletuks. Litsentsid erinevad tugevalt: MIT ja Apache 2.0 on vabad, Meta Llama kogukonnalitsentsil on kasutajate arvu piir ja nimetamiskohustused, Qweni ja DeepSeeki litsentsid on perekonniti erinevad. Atlases tuleb iga mudeli juurde kirjutada litsents eraldi, mitte sõna "open" üksi.

| Kuupäev | Mudel | Firma ja riik | Miks oluline |
|---|---|---|---|
| 2023-02-24 | LLaMA 7B–65B | Meta, USA | Konkurentsivõimeline base mudel teadlastele, lekkis 2023-03-03 |
| 2023-03-13 | Alpaca 7B | Stanford, USA | 52K sünteetilist juhist, umbes 500 dollarit, fine-tune retsept levib |
| 2023-03-30 | Vicuna 13B | LMSYS, USA | ShareGPT vestlused, Chatbot Arena algus |
| 2023-07-18 | Llama 2 | Meta, USA | Ärkasutus lubatud, chat versioonid |
| 2023-09-27 | Mistral 7B | Mistral AI, Prantsusmaa | Apache 2.0, torrent release, 7B lööb suuremaid |
| 2023-12 | Mixtral 8x7B | Mistral AI, Prantsusmaa | Avatud MoE läheb massidesse |
| 2023-11-30 | Qwen-72B kaalud | Alibaba, Hiina | Hiina avatud perekond kasvab |
| 2024-04-18 | Llama 3 8B, 70B | Meta, USA | Tokenizer ja andmeskaala hüpe |
| 2024-05-07 | DeepSeek-V2 | DeepSeek, Hiina | MoE 236B/21B aktiivset, MLA attention, hind kukub |
| 2024-06-07 | Qwen2 | Alibaba, Hiina | Mitmekeelne ja koodi tugevus |
| 2024-07-23 | Llama 3.1 405B | Meta, USA | Avatud GPT-4 klass |
| 2024-09 | Qwen2.5 perekond | Alibaba, Hiina | 0,5B kuni 72B, tugev matemaatika ja kood |
| 2024-12-26 | DeepSeek-V3 | DeepSeek, Hiina | 671B/37B aktiivset, odav treeningu number |
| 2025-01-20 | DeepSeek-R1 | DeepSeek, Hiina | Avatud frontier reasoning, MIT |
| 2025-04-05 | Llama 4 Scout, Maverick | Meta, USA | MoE ja multimodaalsus, pikk kontekst |
| 2025-04-28 | Qwen3 | Alibaba, Hiina | Hybrid thinking, kaheksa suurust |
| 2025-07-11 | Kimi K2 | Moonshot AI, Hiina | Triljoni klassi avatud agent mudel |
| 2025-08-05 | gpt-oss | OpenAI, USA | Suletud liider tuleb avatud väljakule |

Allikad: https://www.theorempath.com/topics/llama-and-open-weight-models , https://xspy.com/learn/open-weights-revolution-from-llama-to-deepseek.html ja https://www.llm-timeline.com/

**Tõenäoline:** 2023. aastal oli avatud maailma keskpunkt Meta. 2024. aastal jagasid keskpunkti Meta, Mistral ja Alibaba. 2025. aastal liikus avatud frontieri raskuskese Hiinasse: DeepSeek, Qwen, Kimi, GLM ja MiniMax. Epoch'i andmetel põhinev 2025–2026 loendus ütleb, et Hiina andis 2025. aastal 28 avatud kaaludega notable mudelit USA 11 vastu, ja Alibaba üksi andis perioodil jaanuar 2025 kuni september 2026 välja 62 dokumenteeritud mudelit, rohkem kui OpenAI või Google DeepMind kumbki 57. Allikas: https://www.secondtalent.com/resources/countries-that-build-the-most-ai-models/

**Teooria:** avatud kaalud on Hiina jaoks sama, mis suletud API on USA jaoks: ekspordivorm. USA müüb ligipääsu ja compute'i, Hiina jagab kaale ja võidab ökosüsteemi, standardi ja harjumuse. Kumb strateegia võidab, ei ole veel otsustatud. Aga hindadele mõjus avatud levik kohe, sest hostijaid sai valida ja mudelit sai ise jooksutada.

## 6. Claude, Gemini, Grok: kolm erinevat teed tippu

### Claude ja Anthropic

**Fakt:** Anthropic asutati 2021. aastal OpenAI-st lahkunud inimeste poolt ja Claude tuli välja 14. märtsil 2023. Claude 3 perekond 4. märtsil 2024 lõi Haiku/Sonnet/Opus struktuuri. Claude 3.5 Sonnet juunis 2024 näitas, et keskmine mudel võib lüüa eelmist tippu. Oktoobris 2024 tuli computer use. Veebruaris 2025 tuli Claude 3.7 Sonnet hybrid reasoning ja Claude Code. Mais 2025 Claude 4, septembris 2025 Sonnet 4.5, novembris 2025 Opus 4.5. 2026. aastal lisandusid koondajate järgi Opus 4.6, 4.7, 4.8, Fable ja Mythos kiht ning 5.5 perekond. Ühtegi Claude mudelit ei ole avatud kaaludega välja antud.

Anthropicu eripära on kood ja agenttöö. **Tõenäoline:** kui ChatGPT võitis tarbija ja Gemini võitis jaotuse Google'i toodetes, siis Claude võitis arendaja töölaual, sest mudel, tööriistad ja Claude Code liides arenesid koos. See on oluline õppetund: mudeli kvaliteet üksi ei võida, mudel pluss töökeskkond võidab.

### Gemini ja Google DeepMind

**Fakt:** Google ühendas 2023. aastal DeepMindi ja Google Brain'i üheks Google DeepMindiks. Gemini 1.0 tuli 6. detsembril 2023, Gemini 1.5 Pro 15. veebruaril 2024 miljoni tokeni kontekstiga, Gemini 2.0 Flash 11. detsembril 2024 agentide suunaga, Gemini 2.5 Pro 25. märtsil 2025 thinking mudelina, Gemini 3 Pro 18. novembril 2025 ja 2026. aastal järgnesid 3.1, 3.5 ja 4 perekonna variandid koondajate järgi. Google'i tugevus on jaotus: otsing, Android, Workspace, YouTube, pilv ja TPU riistvara ühes firmas.

### Grok ja xAI

**Fakt:** xAI asutati 2023. aastal, Grok-1 tuli 4. novembril 2023, Grok-1.5 28. märtsil 2024, Grok-2 13. augustil 2024, Grok 3 veebruaris 2025, Grok 4 9. juulil 2025 ja 2026. aastal 4.x variandid kuni Grok 4.7-ni septembris 2026 koondajate järgi. xAI eripära on kiirus, X platvormi andmed ja jaotus ning Colossus arvutusklastri ehitamine rekordkiirusega.

## 7. Reasoning mudelid: mõtlemine muutus kaubaks

**Fakt:** Enne septembrit 2024 oli tavamudelite vastus üks läbimine: sisend, väljund. Reasoning mudelid lisasid vahepealse mõtlemise, kus mudel genereerib sisemist teksti, kontrollib ennast, proovib teid ja alles siis vastab. o1-preview tuli 12. septembril 2024, DeepSeek-R1 20. jaanuaril 2025, Claude 3.7 Sonnet hybrid reasoning 24. veebruaril 2025, Gemini 2.5 Pro thinking 25. märtsil 2025, o3 ja o4-mini tööriistadega mõtlemise sees 16. aprillil 2025, Qwen3 hybrid thinking 28. aprillil 2025.

**Tõenäoline:** reasoning ei ole uus arhitektuur, vaid uus treening ja kasutusrežiim: reinforcement learning kontrollitavate ülesannete peal, pikemad mõtlemisahelad, test-time compute. DeepSeek näitas R1-Zero ja GRPO meetodiga, et mõtlemiskäitumine võib tekkida ka ilma suure hulga inimese kirjutatud mõtlemisnäideteta, kui tasu on kontrollitav, näiteks matemaatika õige vastus või koodi testide läbimine.

**Teooria:** reasoning muutis hinna mõistet. Varem maksti tokeni eest, nüüd makstakse ülesande eest ja mudel võib ühe ülesande peale kulutada tuhandeid või sadu tuhandeid sisemisi tokeneid. Odav token ei tähenda enam odavat vastust. Atlases tuleb reasoning mudelite juurde kirjutada mitte ainult hind miljoni tokeni kohta, vaid ka tüüpiline mõtlemispikkus ja hind ülesande kohta. See on üks järjekorra tähtsamaid töid.

## 8. Multimodaalsed, agent ja väikesed mudelid

### Multimodaalsus

**Fakt:** GPT-4 võttis märtsis 2023 vastu pilte. Gemini 1.0 oli detsembris 2023 natiivselt multimodaalne. Claude 3 võttis märtsis 2024 vastu pilte kogu perekonnas. GPT-4o ühendas mais 2024 teksti, pildi ja hääle ühes mudelis. Llama 3.2 lisas septembris 2024 nägemismudelid 11B ja 90B. Gemma 3 lisas märtsis 2025 nägemise avatud väikemudelitele. 2025–2026 liikus multimodaalsus eraldi funktsioonist vaikimisi eelduseks: frontier mudel, mis ei näe pilti ega kuule häält, muutus erandiks.

**Tõenäoline:** multimodaalsuse sügavam mõju on see, et mudel hakkas nägema ekraani. Sellest sündis computer use: Claude oktoobris 2024, OpenAI Operator ja agent tööriistad 2025. aastal, Gemini computer use mudelid 2025. aasta sügisel. Kui mudel näeb liidest, ei vaja ta alati API-t. See on tehniliselt suur, sest kogu tarkvara maailm muutus potentsiaalseks tööriistaks.

### Agent mudelid

**Fakt:** Agent ei ole mudeli liik, vaid süsteem: mudel pluss tööriistad, mälu, planeerimine, õigused ja tsükkel, kus tulemust kontrollitakse ja proovitakse uuesti. Claude Code, OpenAI Codex ja agent tööriistad, Gemini agent režiimid, Kimi K2 agent suund ja Qwen3-Coder tüüpi mudelid näitavad, et 2025. aasta konkurents liikus vestluselt töö tegemisele: koodi kirjutamine, failide muutmine, veebi otsimine, arvutamine, dokumentide koostamine.

### Väikesed mudelid: Phi, Gemma ja teised

| Kuupäev | Mudel | Firma | Suurus | Mõte |
|---|---|---|---|---|
| 2023-06 | Phi-1 | Microsoft | 1,3B | Õpikulaadne andmekvaliteet lööb suurust |
| 2023-09 | Phi-1.5 | Microsoft | 1,3B | Üldine reasoning väikeses mudelis |
| 2023-12 | Phi-2 | Microsoft | 2,7B | Lööb 7B–13B mudeleid mitmel testil |
| 2024-02-21 | Gemma | Google | 2B, 7B | Gemini uurimistöö avatud väikeversioon |
| 2024-04 | Phi-3-mini | Microsoft | 3,8B | Telefonis jooksev mudel, 3,3T tokenit |
| 2024-06-27 | Gemma 2 | Google | 2B, 9B, 27B | Destilleerimine ja tugev väike kiht |
| 2024-09-25 | Llama 3.2 | Meta | 1B, 3B | Seadmemudelid |
| 2024-12 | Phi-4 | Microsoft | 14B | Sünteetilised andmed, tugev STEM |
| 2025-03-12 | Gemma 3 | Google | 1B–27B | Nägemine, 128K kontekst, avatud |
| 2025-04 | Phi-4-reasoning | Microsoft | 14B | Väike reasoning mudel |
| 2026-04-02 | Gemma 4 | Google | E2B kuni 31B koondajate järgi | Apache 2.0, seadme ja MoE variandid |

Allikad: https://aiwiki.ai/wiki/phi ja https://ai-solutions.wiki/comparisons/small-vs-large-language-models/

**Tõenäoline:** väikesed mudelid on agent süsteemide vaikne võitja. Agent teeb palju väikeseid kutseid: klassifitseeri, otsi, kontrolli, vorminda, vali tööriist. Kõike ei pea tegema frontier mudel. NVIDIA ja teised on hakanud rääkima heterogeensest süsteemist, kus väike mudel teeb korduva töö ja suur mudel tuleb ainult raske koha peale. See on ka Eesti jaoks oluline: väike mudel jookseb kohalikult, privaatselt ja odavalt, ka ilma suure pilveta.

## 9. Mis firmad olemas ja kus: riigiti

Alljärgnev tabel ei ole täielik tsensus. See on frontier ja tuntud mudelite tegijate kaart seisuga detsember 2026, koondatud otsingu ja Epoch'i loenduste põhjal. **Tõenäoline** silt kehtib kogu tabeli kohta, sest väikeseid laboreid on sadu ja nende staatus muutub kiiresti.

| Riik | Peamised mudelitegijad | Mudeliperekonnad | Iseloom |
|---|---|---|---|
| USA | OpenAI, Anthropic, Google DeepMind, Meta, xAI, Microsoft, NVIDIA, Amazon, Apple, Cohere USA tegevus, AI21 USA tegevus, Character.AI, Inflection, Adept, Together, Fireworks, Groq | GPT, Claude, Gemini, Llama, Grok, Phi, Nemotron, Nova | Suletud frontier, pilv, GPU, jaotus, raha |
| Hiina | Alibaba, DeepSeek, Moonshot AI, Zhipu/Z.ai, MiniMax, ByteDance, Baidu, Tencent, StepFun, 01.AI, Baichuan, Huawei, Xiaomi, Ant Group | Qwen, DeepSeek, Kimi, GLM, MiniMax, Doubao, ERNIE, Hunyuan | Avatud kaalud, kiire iteratsioon, hinnasõda, suur koduturg |
| Prantsusmaa | Mistral AI, Kyutai, LightOn | Mistral, Mixtral, Ministral, Moshi | Euroopa ainus frontier lähedane iseseisev labor, avatud ja suletud segu |
| Saksamaa | Aleph Alpha | Luminous, Pharia, Kolibri koondajate järgi | Suveräänne ja avalik sektor, 2026. aastal ühinemine Cohere'iga koondajate järgi |
| Kanada | Cohere | Command, Embed, Rerank | Ettevõtte mudelid, embedding ja rerank, mitte tarbija chat |
| Iisrael | AI21 Labs | Jurassic, Jamba | Pikk kontekst, ettevõte, 2026. aastal koondajate järgi raskustes |
| Ühendkuningriik | Google DeepMind Londoni juured, Stability AI, Darktrace tüüpi tegijad | Gemini osaliselt, Stable Diffusion pärand | Talent ja uurimistöö, vähem iseseisvat frontier firmat |
| Lõuna-Korea | LG AI Research, Upstage, Naver | EXAONE, Solar, HyperCLOVA | 2025. aastal notable mudelite kolmas riik Epoch'i loenduses |
| Jaapan | Sakana AI, Preferred Networks, rinna tüüpi tegijad | Namazu, AI Scientist | Uurimistöö ja jaapani keel, väike frontier |
| India | Sarvam AI, Krutrim tüüpi tegijad | Sarvam perekond | Suveräänne mudel, India keeled |
| Araabia Ühendemiraadid | Technology Innovation Institute, G42 | Falcon | Riiklik suveräänne mudel, avatud kaalud varakult |
| Eesti | TartuNLP ja ülikooli uurimisrühmad, väikesed ettevõtted | EstBERT pärand, eesti keele mudelid | Mitte frontier, vaid keele ja andmete kiht; eraldi pakk F ja Eesti nurk |

Allikad: https://www.secondtalent.com/resources/countries-that-build-the-most-ai-models/ , https://getleadwave.io/blog/list-of-ai-labs ja https://blog.prompt20.com/posts/chinese-ai-labs-complete-guide/

**Fakt:** Epoch'i andmetel põhinev loendus perioodi 1. jaanuar 2025 kuni 8. september 2026 kohta ütleb: USA 365 dokumenteeritud mudelit, Hiina 248, Prantsusmaa 32, Lõuna-Korea 23, Kanada 19, Hongkong 12, Ühendkuningriik ja Singapur ja Venemaa ja Saksamaa väiksemate arvudega. Notable mudelite osas samas perioodis USA 102, Hiina 61, Lõuna-Korea 13. Suurimate tegijate seas Alibaba 62, OpenAI 57, Google DeepMind 57, NVIDIA 46, DeepSeek 23, ByteDance 21, Anthropic 18, MiniMax 17, xAI 15. Allikas: https://www.secondtalent.com/resources/countries-that-build-the-most-ai-models/

## 10. Kuidas hulk kasvas aastati

### Notable mudelid ja foundation mudelid

| Aasta | USA notable | Hiina notable | Euroopa notable | Tööstuse osakaal | Märkus |
|---|---:|---:|---:|---:|---|
| 2022 | Ei ole siin eraldi loetud | Ei ole siin eraldi loetud | Ei ole siin eraldi loetud | Kasvav | Foundation mudeleid umbes pool 2023. aasta 149-st |
| 2023 | 61 | 15 | Prantsusmaa 8, Saksamaa 5 | 51 tööstus, 15 akadeemia notable seas | 149 foundation mudelit, umbes 66 protsenti open-weight |
| 2024 | 40 | 15 | Kokku 3 | Umbes 90 protsenti | Notable arv langes, kuid kvaliteet ja kasutus kasvasid |
| 2025 | Umbes 50–64 sõltuvalt väljavõtte kuupäevast | Umbes 30–35 | Väike | 92 protsenti ühes Epoch'i väljavõttes | Hiina arv umbes kahekordistus, Lõuna-Korea kolmas |
| 2026 kuni november | Poolik | Poolik | Poolik | 98 protsenti ühes väljavõttes kuni 10. novembrini | Aasta ei ole lõppenud ja andmebaas täieneb tagantjärele |

Allikad: https://hai.stanford.edu/ai-index/2025-ai-index-report , https://factsfigs.com/projects/ai-tools/who-builds-notable-ai-models ja https://www.secondtalent.com/resources/countries-that-build-the-most-ai-models/

**Teooria:** notable mudelite arvu langus 2024. aastal ei tähenda aeglustumist. See tähendab koondumist: vähem firmasid suutis teha mudelit, mis ületas Epoch'i mõjukuse läve, kuid need mudelid olid suuremad, kallimad ja rohkem kasutatud. Samal ajal plahvatas Hugging Face'i mudelite arv. Tipp koondub, põhi paljuneb. See on selle ajastu põhiline kuju.

### Hugging Face ja paljunemine

| Kuupäev | Avalikud mudelirepod | Lisandus |
|---|---:|---:|
| 2022-12-30 | 108 473 | 2022. aastal umbes 100 000 |
| 2023-12 | 450 208 | 2023. aastal 341 735 |
| 2024-09-25 | 1 000 000 ületatud | 2024. aastal umbes 630 000 |
| 2025-12-31 | 2 264 880 | 2025. aastal 1 184 880 |
| 2026-08 | 3 000 000 ületatud | 2026. aasta esimese umbes 7,7 kuuga umbes 747 497 |

Allikas: https://huggingface.co/blog/ivanfioravanti/three-million-models-and-counting

**Fakt:** 2025. aastal lisandus Hugging Face'i rohkem mudeleid kui kõigil varasematel aastatel kokku. See ei tähenda, et 2025. aastal leiutati rohkem kui varem. See tähendab, et fine-tune'imine, merge'imine, kvantiseerimine ja automaatne üleslaadimine muutusid nii odavaks, et mudeli avaldamine ei olnud enam sündmus, vaid kõrvalsaadus.

### Firmad ja raha

| Aasta | Uued rahastatud AI firmad | Generatiivse AI erainvesteering | Märkus |
|---|---:|---:|---|
| 2022 | Umbes 1289 tuletatuna 2023. aasta kasvust | Umbes 3 miljardit dollarit | ChatGPT tuli aasta lõpus |
| 2023 | 1812, kasv 40,6 protsenti | 25,2 miljardit dollarit | Generatiivne AI umbes üheksa korda rohkem kui 2022 |
| 2024 | 2049, kasv 8,4 protsenti | 33,9 miljardit dollarit, kasv 18,7 protsenti | USA erainvesteering AI-sse 109,1 miljardit, Hiina 9,3 miljardit, Ühendkuningriik 4,5 miljardit |
| 2025 | Täpne võrreldav arv siin kontrollimata | AI idufirmad kogusid Crunchbase'i järgi 202,3 miljardit dollarit | Umbes pool kogu riskikapitalist koondaja järgi |

Allikad: https://systems-analysis.info/eng/The_2024_AI_Index_Report , https://hai.stanford.edu/ai-index/2025-ai-index-report ja https://ciphernutz.com/blog/artificial-intelligence-statistics

## 11. Kes suri, osteti või tühjaks tehti

2024. aasta leiutas uue tehinguvormi: reverse acquihire ehk tagurpidi talentide ost. Suur firma ei osta idufirmat, vaid palkab asutajad ja tuumiku ning maksab tehnoloogia litsentsi eest suure summa. Idufirma jääb juriidiliselt alles, kuid sisuliselt tühjaks. See vältis osa ühinemiskontrollist ja tekitas regulaatorite huvi.

| Kuupäev | Tehing | Summa | Mis juhtus |
|---|---|---:|---|
| 2024-03-19 | Microsoft ja Inflection AI | Umbes 650 miljonit dollarit | Mustafa Suleyman ja peaaegu kogu umbes 70-liikmeline tiim läks Microsofti, mudelite litsents Microsoftile, Inflection jäi alles uue juhtkonnaga ettevõtete suunas |
| 2024-06-28 | Amazon ja Adept | Avalikustamata, koondajates 25 miljonist 500 miljonini | Asutajad ja umbes kaks kolmandikku töötajatest Amazoni, tehnoloogia litsents, Adept jäi kesta |
| 2024-08-02 | Google ja Character.AI | Umbes 2,7 miljardit dollarit | Noam Shazeer, Daniel De Freitas ja osa tiimist tagasi Google'isse, mudelite mitteeksklusiivne litsents, Character.AI jätkas uue juhtkonnaga |
| 2024-08 | Amazon ja Covariant | Avalikustamata | Robotika AI asutajad Amazoni, litsents |
| 2025-06 | Meta ja Scale AI | Umbes 14–15 miljardit dollarit 49 protsendi eest koondajate järgi | Osalus pluss asutaja palkamine, mitte täielik ost |
| 2025-07 | Google ja Windsurf | Umbes 2,4 miljardit dollarit | Juhtkond ja litsents Google'isse, ülejäänud äri müüdi edasi Cognitionile |
| 2026-09 koondajate järgi | Cohere ja Aleph Alpha ühinemine | Umbes 20 miljardi dollari klass koondajates, tingimused lahknevad | Kanada ja Saksamaa suveräänse AI koondumine, vajab eraldi kontrolli |

Allikad: https://www.llms.blog/posts/650m-for-70-people-inside-the-ai-acquihire-economy , https://www.law.kuleuven.be/ccm/blog/posts/talent_wars_architects_of_ai ja https://cmr.berkeley.edu/2026/11/antitrust-pressure-pushed-acquirers-to-unbundle-deals-they-may-prefer-the-result/

**Fakt:** Inflection oli 2023. aastal tõstnud 1,3 miljardit dollarit 4 miljardi dollari väärtuse juures ja teinud Pi vestlusmudeli, kuid ärimudel ei kandnud. Adept oli tõstnud üle 415 miljoni dollari ja olnud miljardi dollari väärtusega. Character.AI oli tõstnud umbes 200 miljonit dollarit ja kasvanud suureks tegelaskujude platvormiks. Kõik kolm olid tehniliselt tugevad. Nende probleem ei olnud mudel, vaid see, et frontier treeningu ja jaotuse majandus soosis hiiglasi.

**Teooria:** mudelite surm ja firmade surm on erinevad asjad. Mudel võib surra pensionile saatmisega, nagu GPT-4o ChatGPT-st 2026. aastal, kuigi firma elab. Firma võib surra kesta jäämisega, nagu Adept, kuigi inimesed ja tehnoloogia elavad edasi suure firma sees. Atlases on vaja mõlemat surmaliiki eraldi märkida: mudeli pension, firma kest, toote sulgemine, kaalude kadumine.

## 12. Hind tokeni kohta: langus arvudes

Hinna lugu on kaks lugu korraga. **Fakt:** frontier tipu hind ei langenud sirgelt. GPT-4 maksis märtsis 2023 30/60 dollarit miljoni tokeni kohta, GPT-4.5 jõudis 2025. aastal 75/150 dollarini, Claude 3 Opus maksis märtsis 2024 15/75 dollarit. Tipp võib kallineda, sest uus tipp on võimsam. Aga fikseeritud kvaliteedi hind kukkus vabalt.

| Kuupäev | Mudel | Sisend dollarit miljoni tokeni kohta | Väljund dollarit miljoni tokeni kohta |
|---|---|---:|---:|
| 2023-03-14 | GPT-4 | 30 | 60 |
| 2023-11-06 | GPT-4 Turbo | 10 | 30 |
| 2024-05-13 | GPT-4o | 5 | 15 |
| 2024-08-06 | GPT-4o uuendatud hind | 2,50 | 10 |
| 2024-07-18 | GPT-4o mini | 0,15 | 0,60 |
| 2025-01-20 | DeepSeek-R1 API | 0,55 | 2,19 |
| 2025-08-07 | GPT-5 | 1,25 | 10 |
| 2025-11-24 | Claude Opus 4.5 | 5 | 25 |
| 2025-12-11 | GPT-5.2 | 1,75 | 14 |

Allikad: https://capitalandcompute.net/blog/cost-per-token-over-time/ , https://sulayman-bowles.dev/research/ai-systems/price-of-intelligence ja https://www.arageek.com/en/company/deepseek

**Fakt:** Andreessen Horowitzi 2024. aasta novembri LLMflation analüüsi järgi langes GPT-3 klassi mudeli käitamise hind umbes 60 dollarilt miljoni tokeni kohta 2021. aasta lõpus umbes 0,06 dollarile 2024. aastal, umbes tuhandekordne langus kolme aastaga, ehk umbes kümnekordne langus aastas sama kvaliteedi juures. Epoch AI 2025. aasta märtsi analüüsi järgi langesid hinnad ülesandest sõltuvalt 9 kuni 900 korda aastas, mediaan umbes 50 korda aastas; pärast 2024. aasta jaanuari oli mediaan veel kiirem. Üks 2026. aasta koondaja hindab, et märtsi 2023 GPT-4 kvaliteeti saab 2026. aastal umbes 0,40 dollari eest miljoni väljundtokeni kohta 60 dollari asemel, umbes 150-kordne langus. Teine koondaja, teise kvaliteedimõõduga, saab GPT-4 taseme hinnaks novembris 2026 0,055 dollarit segahinnana ja 682-kordse languse. Arvud erinevad, sest kvaliteedi mõõdik erineb, kuid suund ja suurusjärk on samad.

Allikad: https://capitalandcompute.net/blog/cost-per-token-over-time/ ja https://sulayman-bowles.dev/research/ai-systems/price-of-intelligence

**Tõenäoline:** hinnalanguse põhjustas neli jõudu korraga. Esiteks väiksemad ja MoE mudelid: aktiivseid parameetreid on vähem kui koguparameetreid. Teiseks kvantiseerimine ja parem inference tarkvara: sama kaal jookseb odavamalt. Kolmandaks konkurents ja avatud kaalud: hostijad võistlevad sama mudeli serveerimises. Neljandaks destilleerimine: suur mudel õpetab väikest ja väike teeb sama töö murdosa hinnaga. Qwen2.5-72B näide 2024. aasta lõpust on kõnekas: hostitud avatud mudel lõi GPT-4 Turbo kvaliteediskooris ja maksis segahinnana umbes 0,20 dollarit 15 dollari asemel, umbes 75 korda odavam.

**Teooria:** tokeni hind ei ole enam peamine hind. Reasoning ja agent töö puhul on peamine hind ülesande hind: mitu tokenit, mitu tööriistakutset, mitu kordust ja mitu inimese kontrollminutit ühe valmis tulemuse kohta. Odav token võib ikka anda kalli ülesande, kui mudel mõtleb pikalt või eksib ja kordab. Järgmine atlas peab mõõtma hinda ülesande, mitte ainult tokeni kohta.

## 13. Mis muutus tehnoloogias ja äris

**Fakt:** Arhitektuuris jäi Transformer keskseks kogu perioodi, kuid selle ümber muutus kõik. MoE läks Mixtralist ja DeepSeekist frontier standardiks. Kontekst kasvas 4K ja 8K pealt 128K, 200K, 1M ja koondajate järgi kohati 10M juurde Llama 4 Scouti puhul. GQA, sliding window attention, MLA ja sparse attention vähendasid mälu ja hinda. Kvantiseerimine 8-bit, 4-bit ja madalamale viis suured mudelid tarbijariistvarale. LoRA ja QLoRA tegid fine-tune'imise odavaks. Sünteetilised andmed muutusid Phi ja Alpaca kaudu normaalseks. Reinforcement learning liikus RLHF inimtagasisidelt kontrollitavate tasude ja reasoning treeningu suunas.

**Tõenäoline:** äris muutus mudel ise kaubaks ja jaotus võiduks. Kui paljud mudelid on piisavalt head, võidab see, kes on juba kasutaja ees: ChatGPT äpp, Google otsing ja Android, Microsoft Office ja GitHub, Meta sotsiaalmeedia, ByteDance'i rakendused, Apple seade. Seepärast ostsid hiiglased talenti ja litsentse, mitte ainult tehnoloogiat. Nad ostsid aega.

## 14. Ebakindlused ja kontrollivajadused

Esiteks 2026. aasta mudelite nimed. GPT-6, Gemini 4 ja Claude 5 alavariandid on koondajates olemas, kuid täpsed numbrid ja kuupäevad lahknevad. Enne lõplikku registrit tuleb igaüks kontrollida firma enda postitusest või API dokumentatsioonist.

Teiseks Epoch'i arvud. Notable mudelite arv sõltub väljavõtte kuupäevast, sest andmebaas täieneb tagantjärele ja kriteeriumid on hinnangulised. AI Index 2025 arv 40 USA, 15 Hiina, 3 Euroopa 2024. aasta kohta on raporti arv, mitte igavene tõde.

Kolmandaks Hugging Face'i arv. See loendab reposid, mitte unikaalseid mudeleid. Üks mudel võib esineda sadades kvantiseeritud ja fine-tune'itud koopiates.

Neljandaks treeningkulud. DeepSeek-V3 5,576 miljoni dollari number on viimase treeningruni arvestuslik GPU kulu, mitte kogu firma kulu, riistvara hind, teadus, ebaõnnestunud katsed ega andmete kogumine. R1 294 000 dollari number Nature lisas on reasoning RL etapi kulu, mitte kogu mudeli kulu. Mõlemad arvud on tõesed oma definitsiooniga ja eksitavad ilma definitsioonita.

Viies hind. Tokeni hind on listihind, mitte tegelik kulu. Vahemälu, batch, läbiräägitud ettevõtte hind, tasuta kiht ja iseseisev hostimine muudavad tegelikku hinda. Reasoning mudelite puhul lisandub mõtlemistokenite hulk, mis ei paista listihinnast.

Kuues firmade staatus. Reverse acquihire järel jääb firma juriidiliselt alles, kuid sisuliselt tühjaks. "Elus" ja "surnud" ei ole piisavad sildid; vaja on kesta, pöörde ja ühinemise silte.

## 15. Viis kuuma leidu

1. **Fakt:** Hugging Face'i lisandus 2025. aastal 1 184 880 avalikku mudelirepot, rohkem kui kõigil varasematel aastatel kokku, ja 2026. aasta augustis ületati 3 miljonit. **Teooria:** mudelite paljunemine on nüüd kiirem kui mudelite leiutamine. **Miks oluline:** atlas ei saa loendada ainult laboreid; järeltulijate mets on ise nähtus. Allikas: https://huggingface.co/blog/ivanfioravanti/three-million-models-and-counting

2. **Fakt:** DeepSeek-R1 tuli 20. jaanuaril 2025 MIT litsentsiga avatud kaaludega ja 27. jaanuaril 2025 langes Nvidia umbes 17 protsenti, kaotades umbes 589–593 miljardit dollarit turuväärtust ühe sessiooniga. **Teooria:** üks avatud release suutis ümber hinnata kogu compute investeeringute loo. **Miks oluline:** avatud kaalud ei ole enam akadeemiline kõrvaltegevus, need on turujõud. Allikas: https://www.arageek.com/en/company/deepseek

3. **Fakt:** Stanford AI Indexi järgi tegid 2024. aastal USA institutsioonid 40 notable mudelit, Hiina 15 ja Euroopa kokku 3, ning umbes 90 protsenti notable mudelitest tuli tööstusest. **Teooria:** frontier koondub tööstuse ja kahe riigi kätte, samal ajal kui mudelite koguhulk plahvatab. **Miks oluline:** koondumine ja plahvatus on korraga tõesed ja neid ei tohi segamini ajada. Allikas: https://hai.stanford.edu/ai-index/2025-ai-index-report

4. **Fakt:** GPT-4 hind oli märtsis 2023 30/60 dollarit miljoni tokeni kohta; GPT-4o mini oli juulis 2024 0,15/0,60 dollarit ja DeepSeek-R1 API jaanuaris 2025 0,55/2,19 dollarit. Koondajate järgi on fikseeritud GPT-4 klassi kvaliteedi hind langenud umbes 150 kuni 682 korda sõltuvalt mõõdikust. **Teooria:** eile frontier on täna peenraha, kuid uus frontier võib ikka kallis olla. **Miks oluline:** hinnalangus ei tähenda, et tipptöö oleks odav; reasoning ülesande hind on uus küsimus. Allikad: https://capitalandcompute.net/blog/cost-per-token-over-time/ ja https://sulayman-bowles.dev/research/ai-systems/price-of-intelligence

5. **Fakt:** Microsoft/Inflection märtsis 2024 umbes 650 miljoni dollari, Amazon/Adept juunis 2024 ja Google/Character.AI augustis 2024 umbes 2,7 miljardi dollari eest ei olnud tavalised ostud, vaid talentide palkamine pluss tehnoloogia litsents, firma kest jäi alles. **Teooria:** frontier konkurentsis ostetakse aega ja inimesi, mitte ainult toodet. **Miks oluline:** firmade surma loendamine ainult pankroti ja ostu järgi jätab selle ajastu peamise surmavormi nägemata. Allikas: https://www.llms.blog/posts/650m-for-70-people-inside-the-ai-acquihire-economy

## 16. Järjekorra soovitused 45 minuti tsüklile

1. Kontrolli 2026. aasta mudelite nimed firma algallikatest: GPT-6 perekond, Gemini 4 perekond, Claude Fable/Mythos, Grok 4.x, DeepSeek V4, Qwen3.8, Kimi K3. Igaühele mudelikaart plaani skeemi järgi koos snapshoti ja pensionikuupäevaga.
2. Tee reasoning hinna tabel ülesande, mitte tokeni kohta: o1, o3, DeepSeek-R1, Claude thinking, Gemini thinking, Qwen3 thinking, tüüpiline mõtlemispikkus ja hind ühe raske ülesande kohta.
3. Kaardista Hiina laborid eraldi: DeepSeek, Qwen, Moonshot, Zhipu/Z.ai, MiniMax, ByteDance, Baidu, Tencent, StepFun, 01.AI, Baichuan. Asutamine, omanik, litsents, avatus, riiklik seos ainult tõendatuna.
4. Kaardista reverse acquihire'id täielikult: Inflection, Adept, Character.AI, Covariant, Windsurf, Scale AI, Groq tüüpi tehingud, regulaatorite otsused ja mis kestfirmast sai.
5. Tee Hugging Face'i paljunemise analüüs: millised base mudelid sünnitavad kõige rohkem järeltulijaid, merge'ide ja LoRA-de osakaal, kvantiseeritud koopiate osakaal, surnud repode osakaal.
6. Võrdle väikeseid mudeleid seadmel: Phi, Gemma, Llama 3.2, Qwen väikesed, SmolLM, MiniCPM. Kiirus, mälu, eesti keele oskus ja kohaliku jooksutamise hind.
7. Uuri agent süsteeme mudelist eraldi: Claude Code, Codex, Gemini agent, computer use mudelid, õigused, kontroll ja eksimuste hind.
8. Tee Euroopa kaart ausalt: Mistral, Aleph Alpha, Kyutai, LightOn, Tilde ja teised, koos sellega, kes tegelikult treenib alusmudelit ja kes ainult pakendab teiste mudeleid.
9. Uuri mudelite pensionile saatmist: GPT-4o, Claude 3.5 Sonnet, Gemini vanad versioonid, API nimede kadumine ja mida see tähendab teaduse korratavusele.
10. Eesti nurk selle paki peale: kuidas eesti keel käitub Qweni, Llama, Gemma, Phi ja frontier mudelites, millised väikesed mudelid sobivad kohalikuks eesti keele tööks.

## Allikad

- Stanford AI Index 2025: https://hai.stanford.edu/ai-index/2025-ai-index-report
- AI Index 2024 kokkuvõte: https://systems-analysis.info/eng/The_2024_AI_Index_Report
- Epoch'i notable mudelite analüüs 2026: https://factsfigs.com/projects/ai-tools/who-builds-notable-ai-models
- Riikide notable mudelid: https://canvasofknowledge.com/stories/countries-building-the-most-ai-models/
- Epoch'i andmetel riikide ja firmade loendus 2025–2026: https://www.secondtalent.com/resources/countries-that-build-the-most-ai-models/
- Hugging Face 3 miljonit mudelit: https://huggingface.co/blog/ivanfioravanti/three-million-models-and-counting
- OpenAI ajatelg: https://frontierdot.com/blog/openai-gpt-model-release-timeline/
- GPT ajalugu: https://chatgpt.vi.ki/gpt-model-history/history/1
- Claude ajatelg: https://frontierdot.com/blog/claude-model-release-timeline/
- Claude ajalugu: https://claude.vi.ki/claude-model-history/history/4
- Gemini ajatelg: https://frontierdot.com/blog/gemini-model-release-timeline/
- Mudelite ajatelg 2022–2026: https://aiwiki.ai/wiki/ai_model_release_timeline
- Avatud kaalude ajalugu: https://www.taskade.com/blog/open-source-llm-history
- LLaMA ja avatud mudelid: https://www.theorempath.com/topics/llama-and-open-weight-models
- Hiina laborid: https://www.llms.blog/posts/chinas-ai-labs-explained-who-makes-deepseek-qwen-kimi-glm-minimax-doubao-and-ernie
- Hiina laborite juhend: https://blog.prompt20.com/posts/chinese-ai-labs-complete-guide/
- DeepSeek ajalugu ja arvud: https://www.arageek.com/en/company/deepseek
- Tokeni hinna langus: https://capitalandcompute.net/blog/cost-per-token-over-time/
- Hinna analüüs ülesande kohta: https://sulayman-bowles.dev/research/ai-systems/price-of-intelligence
- Reverse acquihire majandus: https://www.llms.blog/posts/650m-for-70-people-inside-the-ai-acquihire-economy
- Talentide sõjad ja õigus: https://www.law.kuleuven.be/ccm/blog/posts/talent_wars_architects_of_ai
- Phi perekond: https://aiwiki.ai/wiki/phi
- Väikesed mudelid: https://ai-solutions.wiki/comparisons/small-vs-large-language-models/
- Laborite loend 2026: https://getleadwave.io/blog/list-of-ai-labs

**Lõppseis:** pakk C valmis 2026-12-14. Küsimus ei ole suletud, uurimine on avatud. Eriti 2026. aasta lõpu mudelite nimed ja Cohere/Aleph Alpha ühinemise üksikasjad vajavad algallika kontrolli järgmises tsüklis.
