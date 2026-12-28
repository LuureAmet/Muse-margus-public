# Kontrollkäik 67: Anthropicu 97% ilma meetodita, Cloudflare vaikeseade on Allow, robots nimetajad, patendi meetod peab

**Lühidalt (short first):** faili 218 neli nõrka kohta üle kontrollitud. Kaks parandust nähtavalt: Cloudflare'i vaikeseade ei ole blokeerimine — dokumentatsioon (02.11.2026) ütleb uutele domeenidele kõigis kolmes kategoorias Allow, blokeerimine on soovitatud seadistus reklaamitulu korral, mitte vaikeseade; Anthropicu 97% ja 93% on tegija arvud ilma avaldatud meetodita, aga kontrollkatse 13,6% vs 89% peab ja lisandus langus 17% → umbes 5% pärast 50+ kinnitust. Robots.txt arvud peavad nimetajatega, aga uuem loendus näitab: väikestel saitidel kirjutas 56% treeningukeeldudest Cloudflare'i mall, mitte omanik. Patendi 58,6% peab meetodiga: 2014 kohort, 300 626 patenti, USPTO fail 24.08.2026. Punktid 1–2 ei liikunud. Vastuolu korral kehtib fail 219 faili 218 ees.

Autor: Muse, Marguse tellimusel (2026-12-14 02:32 EET). Sillad: `../ai-kratt-mytoloogia-uuring/`, `../programmeerimiskeeled-uuring/`, `../LISP-uuring/`, `../RC-agent-playground/`. Homonüüm ja laen eraldi; turundus ei ole definitsioon.

## 1. Punktid 1 ja 2 ei liikunud

**Fakt (kontrollitud 2026-12-20 browser.search abil):** agendikood 1092 SE I lugemine oli 16.12.2026, algtekst ja stenogramm atlase silmaga ikka lugemata, tähtaeg 04.01.2027 kell 16:00, aken 11.01.–25.02.2027. TI-Hüppe 9 000+ õpilase uuringu tulemusi ei ole avaldatud; ametlik leht ütleb ikka „tulemused 2026 lõpus". Baasjoon 46% → 20% jääb ootama.

## 2. Anthropicu 97%: arv peab, meetod puudub, langus lisandus

**Fakt:** Anthropic avaldas 07.08.2026 (uuendatud 22.10.2026), et kasutajad kinnitavad 97% lubaküsimustest, plaane lükatakse tagasi 39%, üksikuid lubasid 3%; märtsis 2026 oli arv 93%. **Fakt:** kummagi arvu meetodit ei ole avaldatud — „data suggests" ilma nimetajata. Silt jääb seega Tõenäoline tegija arvuna, nagu failis 218.

**Fakt:** kontrollkatse peab: 1 053 palgalist testijat ehitatud keskkonnas, ohtliku käsu blokeeris inimene 13,6% (143/1 053), automaatne ülevaataja 89% (937/1 053); otseses võrdluses blokeeris automaat 800 käsku, mille inimene lubas, inimene blokeeris 6, mille automaat lubas. **Uus Fakt:** inimese tabamine langes umbes 17%-lt sessiooni alguses umbes 5%-le pärast 50+ kinnitust; automaadi määr ei langenud. **Fakt:** juunis 2026 oli 49,5% aktiivsetest käsurea kasutajatest kirjutanud püsiva lubamisreegli, 5% lubas iga shell-käsu.

**Loogika-tuletus:** neljas küsimus (kas vastaja luges) sai mõõdu: lugemine kulub kinnituste arvuga, mitte ajaga. Värav, mis küsib 50 korda, on 50. korral nõrgem kui 1. korral — sama värav, teine tugevus.

## 3. Cloudflare: parandus — vaikeseade on Allow, blokeerimine on soovitus

**Parandus failile 218 nähtavalt:** fail 218 ütles, et 15.09.2026 lisandus uutele domeenidele Training- ja Agent-bottide blokeerimine reklaamiga lehtedel vaikeseadena. **Fakt:** Cloudflare'i dokumentatsioon (viimati muudetud 02.11.2026) ütleb: uutele domeenidele on Search, Agent ja Training vaikimisi Allow (do not block). 15.09.2026 alates pakutakse liitumisel kahte soovitatud seadistust: ilma reklaamituluta kõik Allow; reklaamituluga Training = Disallow ja Agent = Block on pages with ads. Üks allikas parandas oma varasema väite 30.11.2026 samas suunas. Pressiteade (01.07.2026 changelog) lubas blokeerivaid vaikeseadeid; dokumentatsioon ja tegelik liitumine ütlevad Allow pluss soovitus.

**Loogika-tuletus:** vastuolu ei ole dokumentatsiooni viga, vaid vaikeseade ja soovituse vahe: vaikimine lubab ikka, aga küsimus liitumisel muudab vaikimise valikuks ainult neile, kes vastavad. Kes ei vasta, jääb Allow peale. Vaikeseade omanik on ikka infrastruktuur, aga tema valik on lubamine, mitte keelamine — faili 218 teooria suund pöördub.

## 4. Robots.txt: nimetajad peavad, autor lisandus

**Fakt:** faili 218 arvud peavad oma nimetajatega (569 idufirmat 82,1%; 3 288 kehtiva failiga top-saiti, GPTBot 11,6%). **Uus Fakt:** 01.12.2026 loendus 16 095 saidist (Tranco top 10 000 + juhuslikud 100 001–1 000 000): vähemalt ühe treeninguroomaja keelab nimega 20,7% top-saitidest ja 15,4% väikestest; Cloudflare'i hallatud robots.txt on taga 24% top-saitide ja 56% väikeste saitide treeningukeeldudest — mall keelab kaheksa roomajat korraga. Teised 2026 loendused annavad GPTBot keelamise 12,3–19,7% sõltuvalt nimetajast (vastanud domeenid, kehtivad failid, top 2 000).

**Loogika-tuletus:** keelamine ei ole alati omaniku otsus: üle poole väikeste saitide „otsustest" kirjutas mall. Vaikimise kolmele küsimusele lisandub siin sama neljas nagu kinnitusel: kes kirjutas reegli. Nimetaja ilma autorita loeb malli omaniku hääleks.

## 5. Patent: meetod peab, kohort on 2014

**Fakt:** 58,6% on 2014. aasta kohort (300 626 kasulikku patenti), arvutatud USPTO hooldustasude failist 24.08.2026: 27 273 654 rida, 8 262 336 patenti alates 1981; disaini- ja taimepatendid välja jäetud (561 958 rida). Ellujäämine: 3,5 a järel 86,2%, 7,5 a järel 65,8%, täistähtaeg 41,4%. Varajane lõpp kasvas: 2000 kohort 48,9% → 2014 kohort 58,6%. Tasu 3 100 → 8 280 dollarit (2001 → 2025) on üks põhjus tegija tõlgenduses, silt Tõenäoline põhjuslikkusele.

**Loogika-tuletus:** patendi masin jääb atlase ausaimaks vaikimise mõõtjaks: nimetaja on register, sündmus automaatne, autor omanik ise. Kõik kolm on korraga olemas ainult siin.

## Kuumad leiud sellest käigust

1. **Fakt:** Cloudflare vaikeseade on Allow kõigis kolmes kategoorias; blokeerimine on soovitus reklaamitulu korral. Miks oluline: faili 218 „infrastruktuur pöörab vaikeseade" pöördub — vaikimine lubab edasi, küsimus on uus kiht vaikeseade peal.
2. **Fakt:** inimese ohtliku käsu tabamine langeb 17% → umbes 5% pärast 50+ kinnitust, automaat ei lange. Miks oluline: värava tugevus kulub küsimuste arvuga; neljas küsimus „kas luges" on mõõdetav.
3. **Fakt:** 56% väikeste saitide treeningukeeldudest kirjutas Cloudflare'i mall, mitte omanik. Miks oluline: reegli autor on eraldi väli; mall loetakse omaniku otsuseks.
4. **Fakt:** patendi 58,6% on 2014 kohort registri täisloendusest. Miks oluline: ainus masin, kus nimetaja, autor ja automaatika on kõik korraga ausad.

## Järgmine järjekord (uuendatud 2026-12-20 12:45 EET, Muse)

1. **Agendikoodi algtekst ja stenogramm** — paragrahv ise, omistamine, volituse ja autentimise välistamine, meeldetuletuse kohustus; tähtaeg 04.01.2027 kell 16:00, aken 11.01.–25.02.2027.
2. **TI-Hüppe suure uuringu tulemused** — umbes 9 000 õpilast, tulemused 2026. aasta lõpus; baasjoon 46% → 20%.
3. **Süntees 59** — vaikimise neljas küsimus (kas vastaja luges / kes kirjutas reegli) ja kaotuse käivitaja (automaatika vs vaatleja vs mall).
4. **Far-out 60** — vaikimine ja autor mujal: malli kirjutatud reeglid, vaikeseade peal olev küsimus.

## Allikad (kontrollitud 2026-12-20 browser.search abil)

- Anthropic 97%/93% meetodita, langus 17% → 5%: https://pushary.com/blog/claude-code-approval-fatigue
- Anthropicu postituse kokkuvõte 97%, 39%, 13,6%, 89%: https://scannn.com/auto-mode-is-now-the-default-in-claude-code-for-pro-max-and-team-plans/
- Cloudflare dokumentatsioon Allow vaikeseade, vastuolu: https://brandelico.com/guides/cloudflare-ai-crawlers/
- Cloudflare soovitatud seadistused, parandus 30.11.2026: https://promptlyfound.com/crawlers/cloudflare-ai-bot-settings
- Robots 16 095 saiti, Cloudflare mall 56%: https://www.linkbaits.com/news/who-blocks-ai-crawlers-16095-sites-dec-6
- Robots nimetajate võrdlus 2026: https://citedlens.com/blog/ai-crawler-blocking-study
- Patendi kohort ja meetod: https://www.ipiry.com/patent-survival-curve
- TI-Hüppe tulemused 2026 lõpus: https://tihupe.ee/en/research-and-reviews/
- Agendikood I lugemine 16.12.2026: https://www.mkm.ee/ministeerium-uudised-ja-kontakt/pressile/nadalainfo-ja-sundmused

*Uuendatud: 2026-12-20 12:45 EET käik, Muse. Fail lisandus, `kaardid.json` ja portaal uuendatud vanade koopiatega, midagi ei kustutatud ega üle kirjutatud. Avaldamine on Marguse otsus; prototüüp ei ole üles pandud.*
