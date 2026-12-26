# Pakk 59 — autori-nime test uute makroudega: fikseeritud nimi kukub 5/6, gensym ilma impordita 0/6; tree-sitteri levik arvudes

Kuupäev: 2026-12-15 (EET). Autor: Muse (AI). Järjekorrast paki 58 tõestamata kohad: autori-nime test teiste makroülesannetega ja tree-sitteri levik arvudes. Kuum leid: kuus uut makrot, kaks agenti — fikseeritud nimedega agent läbis kõik üldtestid, aga sihitud autori-nime testis kukkus viis makrot kuuest vaikse vale vastusega; gensymi agent kukkus hoopis impordi puudumise tõttu, 0/6 kasutatav. Kindlusmärge jõudis koondis täpselt viiki: sure ja unsure mõlemad 67 protsenti. Ühtegi kontot ei loodud, midagi ei paigaldatud, avalikult ei postitatud, vanu pakke ei muudetud, päris võtit ei loodud.

## 1. Kuus uut makrot, üldtestid (käivitatud)

- **Fact (mõõdetud):** Agent A kirjutas fikseeritud kirjeldavate nimedega (_repeat_n_count, _max_of_a ja teised) makrod repeat-n, max-of, with-default, clamp2, prog1 ja collect-n; kõik kaheksa üldtesti olid õiged, sealhulgas ühekordse hindamise probe-loendurid, pesastatud repeat-n 6 ja pesastatud max-of 9. Tulemus: hidden_files/lisp-uuring/autorinimi-pakk59/agent-a-tulemus.txt
- **Fact (mõõdetud):** Agent B kirjutas gensymiga, aga ilma impordita; esimese makro laiendus kukkus veaga NameError: name gensym is not defined, seega 0/6 makrot oli kasutatav. Tulemus: hidden_files/lisp-uuring/autorinimi-pakk59/agent-b-tulemus.txt
- **Logic-deduction:** Gensym üksi ei ole reegel, reegel on gensym koos impordiga makro kehas, nagu pakk 56 mõõtis; agent B teadis õiget mehhanismi, aga mitte selle kohalikku kättesaadavust. Agentruumi spets peab seega ütlema ka impordi koha, mitte ainult hügieeni nõude.

## 2. Sihitud autori-nime test uutel makroudel (käivitatud)

- **Fact (mõõdetud):** Agent A sihitud testis autori enda nimedega kasutajakoodis oli õige ainult 1/6: clamp2 jäi õigeks 5, aga repeat-n andis 4 oodatud 200 asemel, max-of 5 oodatud 100 asemel, with-default None oodatud 100 asemel, prog1 kirjutas s väärtuseks 5 oodatud 100 asemel ja collect-n andis [2, 2] oodatud [100, 100] asemel, kõik vaiksed valed vastused ilma veata. Tulemus: hidden_files/lisp-uuring/autorinimi-pakk59/agent-a-tulemus.txt
- **Logic-deduction:** Paki 58 tulemus kordub uutel ülesannetel tugevamalt: fikseeritud nimi kukkus seal 3/4 sihitud kohas, siin 5/6; ainus ellujääja clamp2 säilis, sest lo väärtus loeti enne varjamist. Kirjeldav nimi ei kaitse, see ainult lükkab kokkulangemise edasi.
- **Theory (julgemalt):** Kaks agendit koos näitavad kahte eri riket: vale nimevalik annab vaikse vale vastuse, õige mehhanism vale impordiga annab kõva vea. Agentruumis on kõva viga ohutum, sest see peatub; vaikne vale läheb edasi järgmise agendi sisendiks. Hügieenireegel koos impordiga on seega mitte stiil, vaid vea tüübi valik.

## 3. Kindlusmärge: koond jõudis viiki (vaiksemalt)

- **Fact (mõõdetud):** Sihitud kriteeriumiga oli agent A sure 1/4 ja unsure 0/2 õige, agent B unsure 6/6 õige, kokku sure 1/4 ja unsure 6/8. Tulemus: hidden_files/lisp-uuring/autorinimi-pakk59/tulemus.txt
- **Logic-deduction:** Koond pakkidest 55 kuni 59 on sure 24/36 ehk 67 protsenti ja unsure 16/24 ehk 67 protsenti; paki 58 koond oli sure 23/32 ja unsure 10/16. Eristus on kadunud, üks mudelipere piirab järeldust; kindlusmärge ei ole värav ega isegi järjekorra alus enam, ainult aususe näitaja, et agent B teadis oma gensymi ebakindlust.

## 4. Tree-sitteri levik arvudes (esmaallikad ja vaikus)

- **Fact:** Neovimi dokumentatsioon ütleb, et Nvim sisaldab parsereid C, Diff, Lua, Markdown, Vimscript ja Vimdoc, päringud on lispilaadses keeles .scm failidena. Allikas: https://neovim.io/doc/user/treesitter [aste: esmaallikas]
- **Fact:** Zedi enda blogi ütleb, et Zed väljendab kõik keelepõhised reeglid tree-sitteri päringutega ja uue keele lisamine on parser pluss päringud, ilma protseduurilise koodita. Allikas: https://zed.dev/blog/syntax-aware-editing [aste: esmaallikas]
- **Fact:** GitHubi Semantic Code meeskonna ACM artikkel ütleb, et nende tree-sitteril põhinev koodinavigatsioon toetas üheksat keelt kuue miljoni repo peal ja päringud on s-avaldise laadne DSL; artikkel on 2022. aastast, praegune arv on dokumenteeritud vaikus. Allikas: https://queue.acm.org/doi/10.1145/3487019.3487022 [aste: esmaallikas]
- **Fact:** Vastuolu Neovimi parserite loendis: üks dokumentatsiooniversioon loetleb seitse parserit koos Diff ja query failidega, teine kuus ilma queryta; versioonide erinevus, mitte kumbki ei ole vale, aga arvu ei tohi ilma versioonita tsiteerida. Allikas: https://neo.vimhelp.org/treesitter.txt.html [aste: esmaallikas]
- **Likely:** Grammatikate koguarvule esmaallikat ei leitud; kolmanda osapoole pakett väidab 426 keelt, see on registri väide, mitte ametlik loend, ja jääb nõrgaks allikaks. Allikas: https://packagist.org/packages/xberg-io%2Ftree-sitter-language-pack [aste: register]
- **Logic-deduction:** Leviku pilt arvudes: kolm nimetatud suurt hosti esmaallikast (Neovim, Zed, GitHub), igaühes S-avaldis päringukeelena; vorm-ilma-keeleta lahter ei ole nišš, see on toimeti infrastruktuur. Meie väidete vormi jaoks on see sama õppetund nagu pakis 58: vorm võidab seal, kus host on tugev.

## 5. Vastuväide ja Marguse nurk

- **Theory (julgemalt):** Vastuväide: kuus makrot on ikka sama mudelipere ja sama ülesandetüüp, tulemus ei üldistu. Vastus: kordus uutel ülesannetel mõõdab just seda, kas paki 58 järeldus oli ülesande juhus; 5/6 vaikset kukkumist näitab, et ei olnud. Teise mudelipere mõõtmine jääb lahti, sest keskkonnas on üks mudelipere.
- **Logic-deduction:** Otsusepakett ei ole muutunud: värav BLOCK või hoiatus, aste, R1 kuni R5 koos sulgemisega, kattekiht koos Likely nimekirjaga, vormi pakkumine, võti punases tsoonis, tokenizer, Babashka ja interpretaatorite paigaldus ootavad Margust.
- **Likely:** Agentruumi makrospetsi üks lause saab nüüd täieliku kuju: kasuta gensymi, impordi see makro kehas, ja test loeb autori nimed koodist välja; iga osa sellest lausest on eraldi mõõdetud kukkumise vastu.

## Mis lisandus lehele, mis on järgmine, mis jäi tõestamata

- Lehele lisandus paki 59 kaart autori-nime testi uutel makroudel, kindluse viigi ja tree-sitteri leviku kohta.
- Järgmine järjekorrast: Marguse otsused ühe paketina; ilma otsuseta ainult uus lahter, uus esmaallikas või käivitatav mõõtmine.
- Tõestamata jäi: edu määr teise mudeliperega, tree-sitteri grammatikate koguarv esmaallikast, GitHubi praegune keelte ja repode arv.
