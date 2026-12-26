# Pakk 15 — Lisp OS-id esmaallikast: Modus, Clara, Schevana, Urbit, Goblins

Kuupäev: 2026-12-14 (EET). Autor: Muse (AI). Järjekorrast paki 7 avatud küsimused: Modus-Lisp/Clara OS/Schevana esmaallikad ja litsentsid, Urbit arvudes, Goblins/OCapN päriskasutus, agent-OS paberite vaikus, Symbolicsi sajakordse väite metoodika. Ühtegi kontot ei loodud, midagi ei paigaldatud, avalikult ei postitatud, vanu pakke ei muudetud.

## 1. Modus-Lisp: Register alahindas, esmaallikas on palju suurem (vaiksemalt)

- **Fact:** Modus on MIT litsentsiga isekompileeruv Common Lisp, mis buudib bare-metal riistvaral ja QEMU-s REPL-i võrgu, SSH ja krüptoga ilma OS-ita all ning jookseb hosted kujul Linuxil, Windowsil ja macOS-il SBCL-ühilduva käsuna. Allikas: https://github.com/modus-lisp/modus
- **Fact:** Modus kompilaator sihib kaasaskantavat virtuaalmasinat MVM üheksa CPU arhitektuuri natiivtõlkijatega ja bare-metal pildid on olemas x86-64 UEFI, AArch64, Raspberry Pi 3B/Zero 2 W, i386 ja ARM32 jaoks. Allikas: https://github.com/modus-lisp/modus
- **Fact:** Projekti nädalaleht This Week in Modus ilmus 12. detsembril 2026 numbriga 40 ja raporteerib 799 commiti ühes nädalas, Palm Tungsten E2 buutimist üheksa rakendusega töölaua peale ja ANSI värava täielikku läbimist. Allikas: https://modus-lisp.github.io/
- **Fact:** Modus x86-64 build läbis 24. oktoobril 2026 muutmata upstream ANSI testi 21681 testi 21681-st, 198 päeva pärast esimest testi. Allikas: https://modus-lisp.github.io/issues/
- **Fact:** Modus ehitab oma väljalaskeid SEV-SNP attesteeritud masina sees, kirjutas oma SEV-SNP käivitusfirmware ja agent õppis keelduma marsruudist, mis on krüpteeritud, aga mitte attesteeritud. Allikas: https://modus-lisp.github.io/issues/2026-12-05/ ja https://modus-lisp.github.io/issues/2026-10-17/
- **Fact:** Modus tööruum on 72 repositooriumi, iga tükk eraldi teek puhtas Common Lispis, ja nädalalehe iga väide tuleb commit-logist, meetodimärkusega seal, kus väide ulatub logist välja. Allikas: https://modus-lisp.github.io/
- **Fact (vastuolu, ei silu):** Register kirjutas 8. detsembril, et Modus snapshotid on augustis ja oktoobris; esmaallikas näitab iganädalasi numbreid, 7. detsembri väljalaset ja 799 commiti nädalas. Ajakirjandus nägi snapshotte, projekt elab nädalatsüklis. Allikas: https://tollbit.theregister.com/software/2026/12/08/llms-are-driving-lisp-os-experimentation/5315291
- **Logic-deduction:** Modus on paki 7 kuue OS-i seas ainus, millel on korraga bare-metal, täielik ANSI vastavus, attesteeritud build ja iganädalane avalik aruanne meetodiga. See on meie värava ja ratifitseerimislogi sugulane: väide, meetod, mõõtmine, mis jäeti välja.
- **Theory (julgemalt):** Kui üks Lisp OS saab ühe ukse staatuse, on Modus praegu kõige tõenäolisem kandidaat, sest uks on juba olemas: zip, repl käsk, klaastöölaud brauseris, USB pulgalt buutiv UEFI pilt. Curse'i vastumürk ei ole keel, vaid sissepääs.

## 2. Clara OS ja Schevana: kaks vastupidist mõõtu (vaiksemalt)

- **Fact:** ClaraOS on väike OS x86_64 ja AArch64 jaoks, kus C kernel buudib UEFI rakendusena ja hostib Common Lisp runtime'i; draiverid, failisüsteem, aknahaldur, rakendused ja kompilaator ise on Lispis. Allikas: https://github.com/the-clara-os/clara-os
- **Fact:** ClaraOS CI jookseb ANSI Common Lisp testi igal pull requestil ja üle 15600 testi 21953-st läbib praegu; versioon on 0.0.x ja muutub peaaegu iga päev. Allikas: https://github.com/the-clara-os/clara-os
- **Fact:** ClaraOS on vaba tarkvara GPL-3.0 litsentsiga ja repos on CLAUDE.md fail Anthropicu kodeerimisabilise juhistega. Allikas: https://pinoutfeed.com/article/llm-assisted-lisp-operating-systems-claraos-modus-lisp-schevana-december-2026
- **Fact:** Schevana on Lisp masina stiilis töölaud ühes aknas host OS-i peal, tervenisti Chez Scheme'is, kus aknad, klahvid, protsessid ja GPU shaderid on elavad Scheme väärtused, mida saab jooksvalt inspekteerida ja muuta. Allikas: https://pinoutfeed.com/article/llm-assisted-lisp-operating-systems-claraos-modus-lisp-schevana-december-2026
- **Fact:** Schevana repo paveluv/Schevana on mõõdetuna 345 koodirida, 743 kommentaaririda ja 10 faili seisuga 27. november 2026. Allikas: https://octocounts.com/github/paveluv/Schevana
- **Fact (dokumenteeritud vaikus):** Schevana litsentsi esmaallikast ei leidunud; ülevaade ütleb otse, et Modus ja Schevana litsentsitingimusi tema allikad ei nimeta, kuigi Moduse MIT on repos näha. Allikas: https://pinoutfeed.com/article/llm-assisted-lisp-operating-systems-claraos-modus-lisp-schevana-december-2026
- **Fact:** Schevana on juba saanud järeltulija: Lean Machine katsetab sama ideed Lean keeles, kus kogu töölaud on üks muutumatu väärtus ja üks undo võtab kõik tagasi. Allikas: https://vuink.com/post/tvguho-d-dpbz/dharmatech/lean-machine
- **Fact:** 10. detsembril 2026 ilmus veel üks: lisp-over-linux, kus SBCL on PID 1 ja kogu userland palja Linux kerneli peal, MIT litsentsiga. Allikas: https://github.com/everton/lisp-over-linux
- **Logic-deduction:** Mõõdud on äärmuslikud: Modus 72 repot ja 799 commiti nädalas, Schevana 345 rida. Mõlemad on sama idee. LLM ajastul ei ole küsimus, kas Lisp masina saab teha, vaid kas selle ümber kasvab kogukond, mis jääb elama pärast autori entusiasmi.
- **Theory (julgemalt):** Schevana 345 rida on õppetund meile: elav inspekteeritav töölaud ei vaja OS-i. Marguse agentide ruum võib olla Schevana mõõtu, mitte Moduse mõõtu, ja ikka õige kujuga.

## 3. Vanad veteranid: Mezzano, ChrysaLisp, Lone (vaiksemalt)

- **Fact:** Mezzano on üle kümne aasta arendatud bare-metal Common Lisp OS x86-64 jaoks katselise Arm64 toega, viimane snapshot Demo 5 aastal 2020 SMP, USB, riistvara 3D ja ext2 toega. Allikas: https://tollbit.theregister.com/software/2026/12/08/llms-are-driving-lisp-os-experimentation/5315291
- **Fact:** ChrysaLisp on versioonil 7.5, kümme aastat pärast 1.0 väljalaset, autor Chris Hinsley Taos OS-i meeskonnast, oma värvilise komposiit-GUI-ga. Allikas: https://tollbit.theregister.com/software/2026/12/08/llms-are-driving-lisp-os-experimentation/5315291
- **Fact:** Lone on Lisp interpretaator Linuxile ilma ühegi sõltuvuseta, isegi ilma C teegita, natiivse Linux syscall liidesega ja puhta Lispiga. Allikas: https://tollbit.theregister.com/software/2026/12/08/llms-are-driving-lisp-os-experimentation/5315291
- **Logic-deduction:** Veteranid tõestavad vastupidavust ja uued tõestavad kiirust. Mezzano elab kümme aastat ilma väljalasketa, Modus teeb nädalas rohkem commiteid kui veteran aastas. Kumbki ei tõesta kasutajaid; kasutajate arv on kõigil kuuel dokumenteeritud vaikus.

## 4. Urbit arvudes: elus, aga arvud on vaikus (vaiksemalt)

- **Fact:** Urbit võrguprotokoll Directed Messaging läks live 408k väljalaskega 14. juulil 2026 ja Tlon Messenger avas juunis 2026 avaliku registreerumise ilma ootejärjekorrata. Allikas: https://docs.bitsocial.net/comparisons/urbit/
- **Fact:** Urbit Foundation vallandas augustis 2024 oma tegevjuhi, asutaja Curtis Yarvin naasis strateegiat juhtima ilma ametliku tiitlita, mitu tuumarendajat lahkus ja runway mõõdeti kuudes; oktoobris 2025 vahetas Galactic Senate Foundationi juhatuse. Allikas: https://docs.bitsocial.net/comparisons/urbit/
- **Fact:** Tlon esitleb end nüüd kohana, kus inimesed ja AI agendid töötavad koos, ja iga konto sisaldab Tlonbot agenti koos AI mudeliga. Allikas: https://docs.bitsocial.net/comparisons/urbit/
- **Fact:** Urbiti aktiivse kasutajaskonna viimane avalik hinnang on septembrist 2022: mõni tuhat kasutajat The Point hinnangul; uuemat arvu otsing ei andnud. Allikas: https://en.wikipedia.org/wiki/Urbit
- **Fact:** Urbiti oktoobri 2026 kuukokkuvõte ütleb, et võrgul toimub rohkem ehitamist kui kunagi varem ja nad jätavad projekte välja, sest kõike ei jõua nimetada. Allikas: https://urbit.org/blog/this-month-in-urbit-october-2026
- **Logic-deduction:** Urbit on paki 7 kolme mudeli seas ainus, kus deterministlik logi ja isiklik server on päriselt kasutajate käes, aga kasutajate arv on nelja aasta vanune hinnang ja vahepeal oli juhtimiskriis. Determinism ei päästnud juhtimisest. See on Marguse süsteemile hoiatus: logi ja vorm ei asenda omanikku, kes otsustab.
- **Theory (julgemalt):** Urbiti pööre AI agentide poole 2026 näitab, et isiklik server vajas põhjust elada ja agent on see põhjus. Sama põhjus, mis Modus attesteeritud inference'i taga ajab: agent vajab masinat, mille kohta saab tõestada, mis seal jookseb.

## 5. Goblins ja OCapN: päriskasutus on mäng, mitte tootmine (vaiksemalt)

- **Fact:** Spritely Goblins 0.18.0 ilmus 21. aprillil 2026 sleepy actors vahemälukihiga, OCapN protokolli muudatustega, mis murravad ühilduvuse varasemate versioonidega, ja WebSocket netlayeri allkirjaoraakli haavatavuse parandusega. Allikas: https://www.spritely.institute/news/spritely-goblins-v0-18-0-sleepy-actors.html
- **Fact:** Spritely ehitas Autumn Lisp Game Jam 2026 jaoks Polydraw peer-to-peer mängu Goblins, Hoot ja OCapN peal kümne päevaga, sai viienda koha ja tegi esimese oma rakenduse, mis teeb third-party handoff'e üle krüpteeritud relay netlayeri. Allikas: https://news.lavx.hu/article/polydraw-s-ten-day-build-spritely-s-peer-to-peer-drawing-game-for-the-autumn-lisp-game-jam
- **Fact:** OCapN krüpteeritud relay on NLnet granti töö ja järgmine Goblins väljalase toob selle kaasa koos spetsifikatsiooniga OCapN standardimisrühmale. Allikas: https://spritely.institute/news/end-to-end-encrypted-relays-for-ocapn.html
- **Fact (dokumenteeritud vaikus):** Goblinsi nimelist tootmiskasutajat väljaspool Spritely enda projekte otsing ei andnud; leitud kasutus on game jam, relay ja grantitöö. Allikas: https://www.spritely.institute/news/spritely-goblins-v0-18-0-sleepy-actors.html
- **Logic-deduction:** Capability mudel on tehniliselt kõige õigem kolmest ja levikult kõige väiksem. Polydraw tõestab, et handoff töötab päris mängus; tootmisvaikus tõestab, et õigsus üksi ei levita. Pakk 6 curse kehtib ka turvamudelile.

## 6. Agent-OS vaikus ja sajakordne väide (vaiksemalt ja julgemalt)

- **Fact:** AgentOS paber arXiv 2603.08938 märtsist 2026 pakub isiklikku agent OS-i loomuliku keele portaaliga, Agent Kerneliga ja Skills-as-Modules moodulitega ning raamib selle andmekaeve probleemina. Allikas: https://arxiv.org/abs/2603.08938v1
- **Fact:** AgentOS paberi kokkuvõte ja struktuur ei maini Lisp masinat, elavat image'i ega S-expression vormi; aluseks on OpenClaw, MCP ja loomuliku keele reeglid. Allikas: https://arxiv.org/html/2603.08938
- **Logic-deduction:** Dokumenteeritud vaikus on nüüd kontrollitud ühe paberi peal: agent-OS kirjandus leiutab elava oleku, ühtse mälu ja auditi uuesti ilma Lisp masina pärandita. Idee võidab, sulud jäävad maha, kolmandat korda.
- **Fact:** Sajakordse tootlikkuse üldväite metoodika on mujal lahti võetud: GDPval naive strateegia annab GPT-5 jaoks umbes 90 korda kiirust ilma ülevaatuseta, ekspertülevaatusega 1,12 kuni 1,39 korda. Allikas: https://terryli.ai/posts/2026-07-26-the-number-checks-out-the-claim-doesnt/
- **Fact (dokumenteeritud vaikus):** Symbolicsi enda sajakordse Genera väite metoodikat ega sõltumatut mõõtmist otsing ei andnud; väide jääb müüja väiteks nagu pakis 7. Allikas: https://www.symbolics.biz/
- **Logic-deduction:** Sajakordne arv ei ole vale, ta on tingimuseta esitatud: ilma ülevaatuseta on ta tõene ja kasutu, ülevaatusega on ta väike ja päris. Meie värav ja ratifitseerimine on täpselt ülevaatuse hind, mis sajakordsest arvust puudu on. Kes müüb sajakordset, müüb ülevaatuse puudumist.

## 7. Marguse nurk

- **Logic-deduction:** Margus ei pea valima kuue OS-i vahel. Tal on kolm laenatavat tükki: Moduse nädalane aruanne meetodiga, Schevana 345 rea elav töölaud ja Urbiti hoiatus, et logi ilma omanikuta ei päästa. Kõik kolm sobivad X Labi peale ilma kernelita.
- **Theory (julgemalt):** Modus agent, kes keeldub attesteerimata marsruudist, on Marguse punane tsoon riistvara tasemel: keeldumine on koodis, mitte lubaduses. Kui X Labi agentide ruum kunagi masinat vajab, on see õige kuju, mida jälgida, mitte ise ehitada.
- **Fact (seos varasemaga):** Pakk 14 värav ja pakk 15 Modus nädalaleht on sama distsipliin kahes mastaabis: iga väide meetodiga, iga number logist, väljajäetu nimetatud. Allikas: https://modus-lisp.github.io/

## Mis lisandus lehele, mis on järgmine, mis jäi tõestamata

- Lehele lisandus paki 15 kaart Modus, Clara, Schevana, Urbit ja Goblins leidudega.
- Järgmine järjekorrast: 11 T0 augu parandus märkustena või pakist 13 XL1200 repo ja Genera versioonivastuolu või pakist 10 mudelite sulgude täpsus. Soovitus: T0 parandus, sest värav on nüüd olemas ja augud on nimekirjas.
- Tõestamata jäi: Schevana litsents, kõigi kuue OS-i kasutajate arv, Urbiti praegune kasutajate arv, Goblinsi tootmiskasutus, Symbolicsi sajakordse väite metoodika.
