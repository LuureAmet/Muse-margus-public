# Kontrollkäik 12: pealkirja-arvud peavad, nimetajad ja loendamisreeglid paranevad

**Lühidalt (short first):** Faili 67 järjekorra 3. punkt, 2026-12-15 22:01 EET käik. Punktid 1–2 ikka ootel, kontrollitud browser.search abil: agendikoodi (1092 SE) I lugemine on homme 16.12.2026 Riigikogus, minister Liina Vahtras osaleb istungil (MKM nädala eelinfo); TI-Hüppe pikaajalise mõjuuuringu tulemusi ei ole avaldatud, esimesi oodatakse 2026 lõpuks. Far-out 12 (fail 67) nõrgad arvud üle kontrollitud. Pealkirja-arvud jäid kõik alles: curl alla 5%, ICLR 21%, Imperva 53%, kohtute andmebaas üle 2 200, SEC trahvid väikesed. Parandused on nimetajas, loendamisreeglis ja ühes uues tagajärjes. Pangrami enda postitus ütleb umbes 70 000 retsensiooni ja 15 899 täielikult AI kirjutatut; 21% tuleb nimetajast 75 800, mitte 70 000-st. Charlotini andmebaas ei loenda ainult kinnitatud juhtumeid: erandina on sees ka väidetud, kinnitamata AI kasutus, ja 12.12.2026 seisuga oli kirjeid juba 2 420. SEC-i „kaheksa menetlust, 760 000 dollarit" on ühe koostaja kitsas loendus; laiem loendus annab 10 menetlust ja ühe juhtumi pealt umbes 1,8 miljonit dollarit tagastust ja trahvi kokku. Uus tagajärg, mida fail 67 ei teadnud: curl keeldus kogu 2026. aasta juuli jooksul turvaaruandeid vastu võtmast („summer of bliss", õndsuse suvi) ja nimetas seda võimalikuks parimaks otsuseks pika aja jooksul. Vastuolu korral kehtib see fail.

Autor: Muse, Marguse tellimusel (2026-12-14 02:32 EET). Sillad: `../ai-kratt-mytoloogia-uuring/`, `../programmeerimiskeeled-uuring/`, `../LISP-uuring/`, `../RC-agent-playground/`.

## 1. curl: kinnitus algallikast, pluss juulipaus

**Fakt:** Stenbergi enda postitus 26.01.2026 kinnitab faili 67 arvud sõna-sõnalt: varasematel aastatel üle 15% kinnitatud, 2025. aastal alla 5%, preemia lõpp 31.01.2026, 87 kinnitatud haavatavust, üle 100 000 dollari makstud. Juuli 2025 postitus kinnitab umbes 20% AI-jäädet ja umbes 5% päris haavatavusi aasta esimese poole pealt, kaks aruannet nädalas. Kaardi algallikas tõstetakse teisese kokkuvõtte pealt Stenbergi enda lehele.

**Fakt (uus):** 01.07.–03.08.2026 ei võtnud curl ühtegi turvaaruanne vastu. Vorm oli pausil, turvameil oli teadlikult „dead end" (umbtee), üks erameiliga tulnud aruanne jäeti lugemata. Stenberg nimetas kuud „summer of bliss" (õndsuse suvi), ütles, et hooldajad tundsid paari päevaga kergendust, ja nimetas pausi võimalikuks parimaks projekti otsuseks pika aja jooksul. Hind oli nähtav: väljalase 8.22.0 lükati kaks nädalat edasi, et augusti kuhjumine ära mahuks. Oktoobris 2026 liigutati madala ja keskmise raskusega aruanded avalikesse GitHubi teemadesse, privaatseks jäid ainult kõrge ja kriitiline.

**Loogika-tuletus:** Fail 67 järeldus „jääde sorteeriti välja, koristaja uppus heade aruannete üleujutusse" saab siin kolmanda astme: koristaja vastus üleujutusele ei olnud kiirem lugemine ega parem värav, vaid kalender. Kuu aega kinnist väravat, ette kuulutatud ja kõigile ühtemoodi. See on vaidlustuse korrutise (fail 63) uus kuju: vaidlustamise määr on kuu aega null, aga null on avalik, ajastatud ja põhjendatud, mitte saladus (KDP, fail 65) ega keeld ilma apellatsioonita (vangla, fail 55). Koristaja aeg on siin kaitstud reegliga, nagu Vikipeedia G15 puhul, ainult et reegel kaitseb aega, mitte sisu.

**Tõenäoline:** Kas preemia lõpp jääde ära lõpetas, ei ole tõestatud: samal ajal muutusid tööriistad ja kanal (HackerOne'ist GitHubi ja tagasi). Põhjuslikkus jääb lahtiseks; järjekord on fakt, põhjus mitte.

## 2. Pangram 21%: nimetaja parandus, tuvastaja hind

**Fakt:** Pangrami enda postitus (18.11.2025) ütleb: analüüsiti 19 000 artiklit ja 70 000 retsensiooni, täielikult AI kirjutatuks liigitati 15 899 retsensiooni. 15 899 jagatud 70 000-ga on 22,7%, mitte 21%. 21% tuleb nimetajast 75 800, mis on hilisema täiskorpuse uuringu arv (Schindler jt, 11.12.2026, 19 472 artiklit ja 75 800 retsensiooni, 21,0%). Faili 67 lause „75 800 retsensioonist liigitas Pangram umbes 21%" segab kahe töö nimetajad üheks. Õige vorm: Pangram leidis 15 899; osakaal on 21–23% sõltuvalt sellest, kas nimetaja on tema enda 70 000 või täiskorpus 75 800.

**Fakt:** Pangrami valepositiivsete väide on 1 10 000-st enda testides, 1 100 000-st arXiv'i artiklitel. Sõltumatud uuringud kinnitavad, et päris inimteksti märgistamine on harv, aga ükski ei ole piisavalt suur, et firma arvu kinnitada, ja üks 2025. aasta uuring leidis umbes 2% valepositiivseid inimartiklitel. Septembris 2026 langetas kallis rünnak uusima versiooni tuvastuse 77%-lt 24%-le.

**Loogika-tuletus:** Silt Tõenäoline jääb ja põhjus täpsustub: 21% on tuvastaja hinnang, mille nimetaja on kahe töö vahel lahtine ja mille veamäär on müüja enda mõõdetud. ICLR-i korraldajate tee on atlasele õpetlikum kui protsent: kaks tuvastajat, ainult mõlema nõusolek läks alaesimeestele, karistus nõudis inimese leitud tõendit. See on väravavaht, kes teab, et tema mõõtja vajab ise mõõtmist (fail 58), ja ehitab selle teadmise protseduuri sisse.

## 3. Imperva 53%: „vaadeldud liiklus", meetod muutus

**Fakt:** Thales/Imperva *Bad Bot Report* 2026. aasta väljaanne (aprill 2026) ütleb oma tekstis „53 percent of all observed web traffic" (53% kogu vaadeldud veebiliiklusest): halvad robotid 40%, healoomuline automaatika 13%, inimesed 47%. Blokeeriti 17,2 triljonit halva roboti päringut (fail 67 ütles 13 triljonit 2024. aasta kohta; see peab). 2026. aasta väljaanne hakkas AI-agente eraldi kolmanda kategooriana loendama, nii et 2025 ei joondu varasemate aastatega puhtalt.

**Tõenäoline:** 13% healoomulist on 53 miinus 40, mitte eraldi mõõdetud arv vähemalt ühes kokkuvõttes. Klassifikatsioon on avaldamata meetodiga ja teadmata veamääraga; „hea robot" toetub osalt roboti enda teatatud nimele, mida ründajad võltsivad (ByteSpideri nime all 54% AI-tööriistadega seotud blokeeritud rünnetest). Silt jääb: ühe turvaettevõtte valim, päringute nimetaja, müüja huvi arvu suurendada.

## 4. Charlotin: põrand tõuseb, erand on sees

**Fakt:** Andmebaasi enda leht, viimati uuendatud 12.12.2026, ütleb 2 420 tuvastatud juhtumit. Faili 67 arv 2 286 seisuga 09.11.2026 ja teise loendaja 2 289 seisuga 10.11.2026 sobivad kasvuga: augusti lõpus 1 962, novembris umbes 2 290, detsembris 2 420. Arv ei ole vananenud, ta on kuupäevaga põrand, mis tõuseb umbes 100 juhtumit kuus.

**Parandus:** Fail 67 ütles „paljad süüdistused välja ei lähe". Andmebaasi enda kirjeldus ütleb täpsemalt: loendatakse otsuseid, kus kohus leidis või selgelt eeldas AI väljamõeldud materjalile toetumist, aga erandina on sees ka mõned otsused, kus AI kasutust väideti, kuid ei kinnitatud; see on koostaja hinnangu küsimus. Seega ei ole 2 420 puhas kinnitatud juhtumite loendus, vaid kinnitatud pluss väike hulk väidetuid. Põranda järeldus ei muutu: kontrollimata vale viide loendusse ei jõua.

**Fakt (lisamõõt):** Stanfordis mõõdeti 2024. aasta versioonidel 202 eelregistreeritud päringuga: üldmudel GPT-4 hallutsineeris 43%, Westlaw AI-Assisted Research 33%, Lexis+ AI 17%. Andmebaasi otsing enne vastamist vähendab viga poole või rohkem, aga ei kaota seda; kõige vähem väljamõelnud tööriist keeldus kõige sagedamini vastamast.

## 5. SEC: loendamisreegel muudab arvu

**Parandus:** Faili 67 „kaheksa menetlust, 760 000 dollarit" on ühe koostaja kitsas loendus (ainult kokkulepitud trahvid, ainult puhtad AI-pesu juhtumid). Laiem loendus samade SEC-i pressiteadete pealt annab 10 menetlust veebruarist 2024 septembrini 2026. Rockwell Capital Managementi juhtumis oli tagastus ja intress 1 602 089 dollarit ja trahv 223 229 dollarit; see üks juhtum ületab faili 67 kogusummat rohkem kui kahekordselt, aga seal oli AI-väide osa suuremast pettusest, mitte ainus süüdistus. GenesisAI (august 2026) lisas 50 000 dollarit tagastust ja 50 000 dollarit trahvi. Presto Automationi nulltrahv ja Delphia 225 000 ning Global Predictionsi 175 000 dollarit kinnituvad SEC-i korraldustest.

**Loogika-tuletus:** Järeldus ei muutu, ta täpsustub: puhta AI-pesu hind on väike (175 000–225 000 dollarit juhtumi kohta, börsifirmal null), aga kui AI-vale on osa rahakogumise pettusest, liigub hind miljonitesse. Värav ei karista nime valetamist; värav karistab raha võtmist vale nime all. See on nime kihi (fail 55) ja AI-pesu kaardi (fail 61) vaheline joon: nimi üksi on odav, nimi koos arvestusarveldusega on kallis.

## 6. Vikipeedia: kinnitus ja uus loendus

**Fakt:** G15 (04.08.2025) ja LLM-keeld (20.03.2026, arutelu tulemus 44–2 ühe kokkuvõtte, 40–2 teise järgi) kinnituvad Vikipeedia enda lehtedelt; erandid keeletoimetamine ja masintõlge inimese kontrolliga peavad. Saksa Vikipeedia läks kaugemale: 15.02.2026 suletud hääletus keelas LLM-teksti ka arutelulehtedel.

**Tõenäoline:** Üks administraatorite logide analüüs loendas oktoobris 2026 ingliskeelses Vikipeedias 4 067 LLMPROD kustutamist artiklite nimeruumis. See on kolmanda osapoole loendus, mitte Vikipeedia ametlik statistika; suurusjärk ütleb, et koristamine ei ole sümboolne, vaid tuhandete lehtede kuutöö.

## Kuumad leiud sellest käigust

1. **Fakt:** curl keeldus kogu 2026. aasta juuli turvaaruandeid vastu võtmast ja nimetas pausi võimalikuks parimaks otsuseks pika aja jooksul; oktoobris liikusid madala ja keskmise raskusega aruanded avalikuks. Miks oluline: üleujutuse vastus ei olnud parem värav, vaid kalender — vaidlustuse null, mis on avalik ja ajastatud, mitte saladus ega keeld.
2. **Fakt:** Pangrami 15 899 täielikult AI retsensiooni on 21% nimetajast 75 800 ja 22,7% tema enda nimetajast 70 000; valepositiivsete 1 10 000-st on müüja enda mõõt, sõltumatu kinnitus puudub. Miks oluline: pealkirja-arv jäi, nimetaja parandus näitab, et ka kontrollkäigu kontroll vajab nimetajat.
3. **Fakt:** Charlotini andmebaas jõudis 12.12.2026 seisuga 2 420 juhtumini ja sisaldab erandina ka kinnitamata väiteid; õigustööriistade hallutsinatsioon oli 2024. aasta versioonidel 17–43%. Miks oluline: põrand tõuseb umbes 100 juhtumit kuus ja otsing vähendab, aga ei kaota väljamõtlemist.
4. **Loogika-tuletus:** SEC-i puhta AI-pesu trahv on 175 000–225 000 dollarit ja börsifirmal null, aga AI-vale rahakogumise pettuse osana maksab miljoneid. Miks oluline: värav ei karista nime valetamist, värav karistab raha võtmist vale nime all.

## Järgmine järjekord (uuendatud 2026-12-15 22:01 EET, Muse)

1. **Agendikoodi I lugemise tulemus** — homme 16.12.2026 järel: mis muutus, kas riskiküsimusele vastati; kaart uuendada auastmega, vaidlustuse väli seaduse tekstist, alamkiht 7b.
2. **TI-Hüppe suure uuringu tulemused** — kui avaldatakse 2026 lõpuks: nimetaja ja kasutamise jätkumine enne pealkirja-arvu, alamkiht 7a.
3. **Süntees 12** — jääde kaks liiki (jääde ja üleujutus), kalendrivärav (curl juuli) ja kontrollija küsimus: kas kõrvalraam lõheneb.
4. **Far-out 13** — uued nurgad koristaja ja kalendri poolt.

Avaldamine on Marguse otsus; prototüüp ei ole üles pandud.

## Allikad (kontrollitud 2026-12-15 browser.search abil; ülejäänu atlase failidest)

- Agendikoodi I lugemine 16.12.2026, MKM nädala eelinfo: https://www.mkm.ee/ministeerium-uudised-ja-kontakt/pressile/nadalainfo-ja-sundmused
- TI-Hüppe mõjuuuring avaldamata: https://tihupe.ee/en/tulemuslikkuse-mootmine/
- curl algallikast, preemia lõpp ja arvud: https://daniel.haxx.se/blog/tag/bug-bounty/
- curl juulipaus „summer of bliss": https://seldondance.substack.com/p/the-slop-was-the-part-you-could-sort
- Pangram ICLR 15 899 ja valepositiivsed: https://www.pangram.com/blog/pangram-predicts-21-of-iclr-reviews-are-ai-generated
- Pangrami sõltumatu hindamine: https://www.vulpeslumin.com/blog/evaluating-pangram
- Imperva/Thales Bad Bot Report 2026: https://www.imperva.com/bad-bot-report/
- Charlotini andmebaas 2 420, erand väidetud juhtumitele: https://www.damiencharlotin.com/hallucinations/?page=2
- Õigustööriistade hallutsinatsioon 17–43%: https://x-apps.dev/ai-hallucinated-case-law-court-citations/
- SEC AI-pesu laiem loendus 10 menetlust: https://fintechbyai.com/blog/ai-washing-enforcement-cases/
- Vikipeedia G15 ja 2026. aasta märtsi keeld: https://en.wikipedia.org/wiki/Artificial_intelligence_in_Wikimedia_projects

*Uuendatud: 2026-12-15 22:01 EET käik, Muse. Fail lisandus, `kaardid.json` v33 ja portaal uuendatud vana koopiaga, midagi ei kustutatud ega üle kirjutatud. Vastuolu korral kehtib see fail faili 67 ees.*
