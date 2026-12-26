# Pakk 26 — Fennel tootmine ja väljalase, code-mode levik väljaspool Rigi, run_steel kuju katse

Kuupäev: 2026-12-14 (EET). Autor: Muse (AI). Järjekorrast paki 25 kolm küsimust: Fennel tootmiskasutus ja 2026 väljalase; code-mode levik väljaspool Rigi ja millises keeles; run_steel kuju katse meie andmetel piiridega. Kuum leid: code-mode on levinud igale poole, aga peaaegu mitte kunagi Lispina — keel valitakse treeningandmete, mitte kuju järgi. Arvud failis hidden_files/lisp-uuring/fennel-codemode-pakk26/tulemus.txt. Ühtegi kontot ei loodud, midagi ei paigaldatud, avalikult ei postitatud, vanu pakke ei muudetud, päris võtit ei loodud.

## 1. Fennel väljalase: 2026 väljalaset ei ole, 1.7 ootab (vaiksemalt)

- **Fact:** Fenneli changelogi viimane väljalase on 1.6.1 kuupäevaga 2025-12-30 ja 1.7.0 on märgitud kuupäevata, tulemus failis hidden_files/lisp-uuring/fennel-codemode-pakk26/tulemus.txt
- **Fact:** Versioon 1.6.0 ilmus 2025-10-13 ja tõi muu hulgas compiler sandboxi kettalugemise lubamise ja makro vigade stack trace paranduse, tulemus failis hidden_files/lisp-uuring/fennel-codemode-pakk26/tulemus.txt
- **Fact (mõõdetud):** Viimane nähtud commit Fenneli repos on 2026-02-08 Phil Hagelbergilt, tulemus failis hidden_files/lisp-uuring/fennel-codemode-pakk26/tulemus.txt
- **Logic-deduction:** Küsimus 2026 väljalase saab ausa ei-vastuse: peaaegu aasta ilma väljalaseta ja kümme kuud ilma nähtud commitita on dokumenteeritud vaikus, mitte tõestus surmast. Küps keel võib olla valmis, mitte hüljatud; changelog ütleb ise, et deprecations ei ole alates 0.3.0 kunagi eemaldamiseni jõudnud.
- **Theory (julgemalt):** Fennel on jõudnud Emacs Lisp seisundisse: keel on valmis, ökosüsteem elab oma elu, hooldaja teeb muud. See on Lispide tavaline lõppkuju, mitte läbikukkumine — aga agentide ajastu uut lainet Fennel ei püüa, sest keegi ei ehita talle sandboxi.

## 2. Fennel tootmine: Neovim kannab, mängud ei kanna (vaiksemalt)

- **Fact (mõõdetud):** GitHubis on 19 Fennel keele repot üle 100 tähe ja 46 üle 20 tähe, tulemus failis hidden_files/lisp-uuring/fennel-codemode-pakk26/tulemus.txt
- **Fact (mõõdetud):** Fenneli enda repol on 2774 tähte ja Conjure Neovim pluginil 2165 tähte, tulemus failis hidden_files/lisp-uuring/fennel-codemode-pakk26/tulemus.txt
- **Fact (mõõdetud):** Otsing language Fennel koos sõnaga neovim annab 149 repot, aga topic game annab ainult 1 repo, tulemus failis hidden_files/lisp-uuring/fennel-codemode-pakk26/tulemus.txt
- **Logic-deduction:** Fenneli tootmislugu on olemas, aga see on ühe hosti lugu: Neovim. Conjure, nyoom, oxocarbon ja spacehammer on kõik toimetaja või akende tööriistad. Paki 25 muster kordub täpselt: Lisp võidab külalisena hosti sees, ja Fenneli host on toimetaja, mitte mängumootor, kuigi Lua on mängude keel.
- **Logic-deduction:** Vastuolu, mida ei silu: Fennel müüb end Lua Lispina ja Lua suurim turg on mängud, aga mõõdetud jälg on toimetajates. Kas mängud on suletud ja nähtamatud või neid ei ole, avalik jälg ei otsusta.

## 3. Kuum: code-mode on levinud, aga mitte Lispina (vaiksemalt)

- **Fact:** Cloudflare nimetas code-mode 2025 septembris: MCP tööriistad saavad TypeScript API, mudel kirjutab JavaScripti ja see jookseb sandbox V8 isolaadis ilma internetita. Allikas: https://www.speakeasy.com/resources/code-mode
- **Fact:** Anthropic programmatic tool calling paneb mudeli kirjutama Pythoni, mis kutsub tööriistu sandboxed konteineris ja vahetulemused ei lähe konteksti. Allikas: https://www.honeyhive.ai/learn/programmatic-tool-calling
- **Fact:** Hugging Face smolagents CodeAgent genereerib Pythoni koodi tööriistade kutsumiseks, ToolCallingAgent teeb struktureeritud kõnesid. Allikas: https://www.itechguides.com/what-hugging-faces-smolagents-can-and-cant-do-for-your-ai-projects/
- **Fact:** Claude Code versioon 2.1.323 lisas 2026-11-12 eksperimentaalse code-mode, kus mudel kirjutab JavaScripti oma tööriistade kutsumiseks ja see on vaikimisi väljas. Allikas: https://engineeringagents.substack.com/p/code-mode-is-not-just-a-feature
- **Fact:** Üksik arendaja ehitas 2026 novembris mcp-code-mode Rust binaari, kus mudel kirjutab Rhai skripti, sandboxil ei ole failisüsteemi ega võrku ja 4 tööriista võtavad 355 tokenit. Allikas: https://lemon.dev.br/en/blog/mcp-code-mode
- **Logic-deduction:** Keeletabel on nüüd täielik ja ühesuunaline: TypeScript ja JavaScript Cloudflarel ja Claude Codeil, Python Anthropicil ja smolagentsil, Rhai üksikarendajal, Steel Scheme ainult Rig pluginas pakist 25. Code-mode võitis, Lisp code-mode keelenäitena peaaegu ei võitnud.
- **Logic-deduction:** Põhjus on allikates endis kirjas ja see on vastu Lispile: Cloudflare argument on treeningandmed, mudelid on näinud palju päris TypeScripti ja vähe tööriistakõnesid. Sama argument ütleb, et mudel kirjutab Pythoni ja JavaScripti paremini kui Scheme, sest neid on treeningus rohkem. Paki 17 sulgude mõõtmine ja see argument on sama sein kahest küljest.

## 4. Patent, prior art ja ToolPro: kuju on vaidluse all (julgemalt)

- **Fact:** Mistral sai 2026 USA patendi 12670045 code-mode mustrile, kuigi CodeAct paber 2024, Cloudflare 2025 ja Anthropic 2025 kirjeldavad sama mustrit varem. Allikas: https://explainx.ai/blog/mistral-code-implemented-tool-calls-patent-codeact-2026
- **Fact:** ToolPro ICML 2026 viib code-mode teenuse piirile: agent saadab terve tööriistaprogrammi, runtime kontrollib struktuuri, kompileerib ja käivitab WebAssembly sandboxis. Allikas: https://www.morgen52.site/blog/toolpro-code-mode/
- **Fact:** Anthropic ja Cloudflare numbrid on müüjate omad: 150000 tokenit 2000 peale Anthropicil ja 1,17 miljonit 1000 peale Cloudflare API serveril. Allikas: https://engineeringagents.substack.com/p/code-mode-is-not-just-a-feature
- **Logic-deduction:** Patent näitab, et kuju on piisavalt väärtuslik, et selle üle vaielda, ja prior art näitab, et keegi ei leiutanud seda üksi. Meie jaoks on õppetund teine: avatud kuju koos piiridega on kaitstav, suletud väide uudsusest ei ole.
- **Theory (julgemalt):** ToolPro suund on see, kuhu meie värav ja L5 juba osutavad: programm ei ole ainult käivitatav, programm on kontrollitav enne käivitust. Lisp programmid on andmed, seega kontroll on odavam — aga turg ehitab sama kontrolli TypeScripti ja WASM peale, sest treeningandmed kaaluvad kuju üle.

## 5. run_steel kuju katse meie andmetel (vaiksemalt)

- **Fact (mõõdetud):** Katse programm on andmed pesastatud listidena, lubatud tööriistad ainult count-claims, list-packs ja add, piirid max_calls 10, max_seconds 2, max_output_bytes 512, max_depth 8, tulemus failis hidden_files/lisp-uuring/fennel-codemode-pakk26/tulemus.txt
- **Fact (mõõdetud):** Aus programm Fact ja Theory väidete kokkulugemiseks andis 590 ja kasutas 3 kõnet, tulemus failis hidden_files/lisp-uuring/fennel-codemode-pakk26/tulemus.txt
- **Fact (mõõdetud):** Keelatud tööriist delete-file ja tundmatu eval lükati mõlemad tagasi enne ühtegi kõnet, tulemus failis hidden_files/lisp-uuring/fennel-codemode-pakk26/tulemus.txt
- **Fact (mõõdetud):** Sügav pesastus tabas depth piiri 9 kõne järel ja depth piiri tõstmisel tabas sama programm max_calls piiri 10 kõne järel, tulemus failis hidden_files/lisp-uuring/fennel-codemode-pakk26/tulemus.txt
- **Logic-deduction:** Kuju töötab meie andmetel ilma ühegi uue keeleta: programm andmetena, lubatud tööriistade nimekiri, piirid arvudena, iga kõne logis. See on paki 25 Theory esimene mõõdetud samm ja see ei vajanud Steeli ennast.
- **Logic-deduction:** Aus piir: katse ei tõesta sandboxi turvalisust, sest tööriistad on meie omad ja programm on meie kirjutatud. See tõestab ainult kuju ja piiride mehaanika. Päris mudeli kirjutatud programm ja päris tööriistad on järgmine samm, mitte see.

## 6. Marguse nurk (julgemalt)

- **Logic-deduction:** Treeningandmete argument on Marguse jaoks kõige olulisem lause selles pakis: kui mudel kirjutab Pythoni paremini kui Scheme, siis X Labi agentide ruumi keel valitakse mudeli oskuse, mitte meie maitse järgi. Vorm ja kontrollija pakist 9 jäävad, keel nende sees võib olla Python.
- **Theory (julgemalt):** Aga kontrollija pool on koht, kus Lisp kuju ikka võidab: programm andmetena on kontrollitav enne käivitust, nagu katse näitas. Mudel kirjutab Pythoni, värav loeb struktuuri. Kaks keelt, kaks tööd.
- **Theory (julgemalt):** Future hoped: consent tsoonid saavad code-mode kuju — roheline on lubatud tööriistade nimekiri, kollane on piirid arvudena, punane on tööriist, mida nimekirjas ei ole. Marguse otsus värav BLOCK või hoiatus on sama perekonna viimane lüli.

## Vastuväited

- **Logic-deduction:** Code-mode on kõikjal eksperimentaalne ja vaikimisi väljas: Claude Code lipp, Cloudflare hoiatus, Rig plugin. Levik on olemasolu levik, mitte vaikimisi käitumise levik.
- **Logic-deduction:** Tokeni kokkuhoiu numbrid on müüjate mõõtmised müüjate APIde peal. Sõltumatut mõõtmist selles pakis ei leitud ja see on dokumenteeritud vaikus.
- **Logic-deduction:** Fenneli vaikus võib olla küpsus, mitte hülgamine. Commitide puudumine mõõdab avalikku jälge, mitte kasutust Neovim konfiguratsioonides, mis iga päev jooksevad.

## Mis lisandus lehele, mis on järgmine, mis jäi tõestamata

- Lehele lisandus paki 26 kaart Fenneli Neovim loo, code-mode keeletabeli ja run_steel katsega.
- Järgmine järjekorrast: datom-poe katse pakist 3, välisvektorite baiditabel, mitme mudeli sulgude mõõtmine, või päris mudeli programm meie piiridega; Marguse otsused värav BLOCK, kattekiht, R1 kuni R5 ja päris võti ootavad ikka.
- Tõestamata jäi: Fenneli suletud mängukasutus, code-mode sõltumatu tokenimõõtmine, kas mudel kirjutab meie piiridesse mahtuva programmi esimesel katsel.
