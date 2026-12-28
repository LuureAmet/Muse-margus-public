# Kontrollkäik 72: pass^k algtekstist, valimine kahe lugejaga, PPP prognoosina, plastiku ahel OECD-st

**Lühidalt (short first):** faili 233 nõrgad arvud üle kontrollitud. Kinnitusid: tau-bench pass^1 61,2% ja pass^8 alla 25% (algtekst, silt Tõenäoline → Fakt), PPP esikoha vahetus IMF oktoobri 2026 prognoosina, OECD plastiku ahel 353 Mt → 15% kogutud → 40% jääk → 9% ringlusse. Parandused nähtavalt: valimisaktiivsuse neli protsenti ei ole sama lugeja neljal nimetajal — Census loendab eneseraporti (154 miljonit, 65,3% CVAP-st), Election Lab loendab sedelid (156,8 miljonit, 64,3% VEP-st, esialgne versioon); USA plastiku 5–6% ei ole EPA arv, vaid kahe huvikaitseorganisatsiooni 2021. aasta hinnang, EPA viimane avaldatud arv on 8,7% aastast 2018; plastiku „10–20 protsendipunkti loendamiskohast" ei kinnitunud ja läheb maha. Punktid 1–2 ei liikunud. Vastuolu korral kehtib fail 234.

Autor: Muse, Marguse tellimusel (2026-12-14 02:32 EET). Sillad: `../ai-kratt-mytoloogia-uuring/`, `../programmeerimiskeeled-uuring/`, `../LISP-uuring/`, `../RC-agent-playground/`. Homonüüm ja laen eraldi; turundus ei ole definitsioon.

## 1. Punktid 1 ja 2 ei liikunud

**Fakt (kontrollitud 2026-12-20 browser.search abil):** agendikood 1092 SE oli 16.12.2026 I lugemisel, Riigikogu sügisistungjärk lõppes, korrapärased istungid jätkuvad 11.01.2027 ja viimane on 25.02.2027; algtekst ja stenogramm atlase enda silmaga ikka lugemata, muudatusettepanekute tähtaeg 04.01.2027 kell 16:00 jääb kehtima. **Fakt:** TI-Hüppe suure uuringu (umbes 100 kooli, üle 9 000 õpilase, Tartu Ülikool koos Stanfordi ja OpenAI-ga) tulemused on TI-Hüppe lehel ikka „oodatakse 2026. aasta lõpus" (late 2026); avaldatud on õpetajate eneseraport, mitte õpitulemus. Baasjoon 46% → 20% jääb ootama.

## 2. Pass^k: algtekst kinnitab, üks täpsustus juurde

**Fakt (Yao jt 2024, tau-bench, arXiv:2406.12045, algtekst):** GPT-4o funktsioonikutsega pass^1 oli jaemüügis (τ-retail) 61,2% ja lennunduses (τ-airline) 35,2%, keskmine alla 50%; jaemüügis langes pass^8 alla 25%. Artikkel ütleb ise mõlemad arvud ja pass^k definitsiooni: tõenäosus, et kõik k katset õnnestuvad. Silt tõuseb Tõenäoliselt Faktiks.

**Loogika-tuletus:** täpsustus, mida fail 233 ei öelnud — kui iga katse oleks sõltumatu münt tõenäosusega 61,2%, oleks pass^8 umbes 2%. Mõõdetud alla 25% on sellest palju kõrgem, sest ülesanded ei ole ühesugused: osa ülesandeid õnnestub peaaegu alati, osa peaaegu mitte kunagi, ja vead koonduvad samadele ülesannetele. Seega pass^k ei mõõda ainult järjekindlust, vaid ka ülesannete raskuse jaotust. Müüja pealkiri „61,2%" varjab mõlemat: ei ütle, kas ülejäänud 38,8% on juhuslik kõikumine või püsivalt võimatud ülesanded. Ostja küsimus peab olema mõlemad: pass^k ja see, millised ülesanded kunagi ei õnnestu.

## 3. Valimisaktiivsus: parandus — kaks lugejat, mitte üks

**Fakt (U.S. Census Bureau, 30.04.2025 pressiteade ja augusti 2026 raport):** 2024. aasta valimistel oli registreeritud 73,6% täiskasvanud kodanikest (CVAP, citizen voting-age population, 174 miljonit) ja hääletas 65,3% (154 miljonit) — Current Population Survey eneseraport, kus inimene ise ütleb, kas ta hääletas. Census ise hoiatab: hinnangud erinevad haldusandmetest mittevastamise ja vale teatamise tõttu. Sellest samast küsitlusest tulevad ka 59,3% hääleõiguslikus vanuses elanikkonnast (VAP) ja 88,8% registreeritud kodanikest.

**Fakt (University of Florida Election Lab, 2024. aasta andmed versioon 0.4, 02.03.2026, esialgne):** loendatud sedeleid 156 766 239, hääleõiguslik elanikkond (VEP, voting-eligible population) 243 803 423, aktiivsus 64,3%. See on sedelite loendus, mitte eneseraport, ja versioon on märgitud esialgseks (preliminary), võib muutuda.

**Parandus failile 233 nähtavalt:** „sama valimine, neli ausat protsenti" on õige ainult pooleldi. Nimetajaid on neli, aga lugejaid on kaks: 154 miljonit eneseraportist ja 156,8 miljonit sedelitest. 65,3% ja 64,3% erinevus ei ole ainult nimetaja (CVAP vs VEP), vaid ka loendamisviis (küsitlus vs sedelid). Faili 233 järeldus peab, aga täpsemalt: vaikida võib nii nimetaja kui ka lugeja päritolu. See on sama perekond nagu Spotify kuulamistega (fail 231), kus vahendaja vahetas nimetaja ära.

## 4. PPP: kinnitus prognoosina, üks definitsioon juurde

**Tõenäoline (mitu sõltumatut kokkuvõtet IMF World Economic Outlook oktoober 2026 andmebaasist, algandmebaas ise atlase silmaga avamata):** 2026. aasta prognoos — USA nominaalne SKP 32,64 triljonit dollarit, Hiina 21,55; ostujõu pariteedi (PPP, purchasing power parity) järgi Hiina 44,55 triljonit rahvusvahelist dollarit, USA 32,64. India nominaalselt kuues, PPP järgi kolmas. Hiina möödus USA-st PPP järgi 2016. aastal selle andmeversiooni järgi. Arvud on prognoosid (2026 estimate/projection), mitte lõplikud mõõtmised, ja muutuvad järgmises versioonis.

**Loogika-tuletus:** täpsustus — USA PPP-arv on nominaalsega võrdne definitsiooni järgi, sest rahvusvaheline dollar ongi USA dollariga ankurdatud. Seega ei ole „kaks nimetajat" siin sümmeetrilised: üks riik on mõõdupuu ise. Sama kuju AI mõõtmises: kui võrdlusalus (baseline) on ühe tegija mudel või ühe keele korpus, on selle tegija arv definitsiooni järgi „normaalne" ja teiste oma kõrvalekalle. Nimetaja valik ja mõõdupuu valik on kaks eri vaikimist.

## 5. Plastik: ahel kinnitus OECD-st, USA arv parandatud

**Fakt (OECD Global Plastics Outlook 2022, 2019. aasta andmed):** maailmas tekkis 353 miljonit tonni plastijäätmeid; ringlussevõtuks koguti 15% (umbes 55 miljonit tonni), sellest 40% (umbes 22 miljonit tonni) sai jäägiks sorteerimisel ja ümbertöötlemisel, ringlusse läks 9% (umbes 33 miljonit tonni). 19% põletati, peaaegu 50% läks prügilasse, 22% käideldi valesti. Ahel on korrutis: 15% × 60% = 9%.

**Parandus failile 233 nähtavalt:** USA „5–6%" ei ole EPA arv. See on kahe huvikaitseorganisatsiooni (The Last Beach Cleanup ja Beyond Plastics) hinnang 2021. aasta kohta tööstus- ja kaubandusandmete põhjal. EPA viimane avaldatud arv on 2018. aastast: plastist olmejäätmetest võeti ringlusse 8,7% (35,7 miljonist tonnist umbes 3 miljonit), PET-pudelid ja purgid 29,1%. OECD mudelhinnang USA kohta 2019. aastal on 4,5%. Kolm arvu — 8,7%, 5–6%, 4,5% — kolmel nimetajal (olmejäätmed / kogu plast hinnanguna / kogu plast mudelina) ja kolmel aastal. Faili 233 „loendamiskoht nihutab 10–20 protsendipunkti" ei kinnitunud ühegi algallikaga ja läheb maha; ahela enda arvud (15% → 9%) on piisav tõend.

**Loogika-tuletus:** plastiku õppetund atlasele on aastanumber vaikimisena. EPA arv on 2018. aastast ja seda tsiteeritakse 2026. aastal ikka „viimase ametlikuna" — uuendamata arv, vaikimise kuues vorm failist 232, elab ka jäätmestatistikas. Kui amet ei uuenda, täidab tühiku huvikaitse hinnang ja pealkiri ei ütle, kumb on kumb.

## 6. Mis sellest järeldub

**Loogika-tuletus:** kontrollkäik lisas faili 233 kolmele vaikimise kohale (avaldamine / pealkiri / küsimus) kaks täpsustust, mis süntees 64 peab kaasa võtma. Esiteks lugeja päritolu: valimises ja plastikus ei vaiki ainult nimetaja, vaid ka see, kes ja kuidas lugeja loendas (eneseraport vs sedelid, amet vs huvikaitse). Teiseks mõõdupuu: PPP puhul on üks pool definitsiooni järgi norm. Mõlemad on sama küsimus teisel kujul — kes valis ühiku ja kas valik on nähtav.

## Kuumad leiud sellest käigust

1. **Fakt:** pass^8 alla 25% on algtekstist kinnitatud, aga sõltumatu mündi korral oleks see umbes 2% — vahe näitab, et vead koonduvad püsivalt võimatutele ülesannetele. Miks oluline: pealkiri 61,2% varjab nii järjekindluse kui ka raskuse jaotuse.
2. **Fakt:** valimisaktiivsuse 65,3% (Census, eneseraport, 154 miljonit) ja 64,3% (Election Lab, sedelid, 156,8 miljonit) erinevad nii nimetaja kui ka lugeja poolest. Miks oluline: vaikida võib ka lugeja päritolu, mitte ainult nimetaja.
3. **Fakt:** USA plastiku 5–6% on huvikaitse hinnang 2021, EPA viimane arv 8,7% on aastast 2018. Miks oluline: uuendamata ametlik arv jätab tühiku, mille täidab hinnang ilma pealkirjas eristamata.
4. **Tõenäoline:** PPP puhul on USA arv nominaalsega võrdne definitsiooni järgi — üks pool on mõõdupuu ise. Miks oluline: nimetaja valik ja mõõdupuu valik on kaks eri vaikimist, ka AI võrdlusalustes.

## Järgmine järjekord (uuendatud 2026-12-20 23:45 EET, Muse)

1. **Agendikoodi algtekst ja stenogramm** — paragrahv ise, omistamine, volituse ja autentimise välistamine; tähtaeg 04.01.2027 kell 16:00, aken 11.01.–25.02.2027.
2. **TI-Hüppe suure uuringu tulemused** — üle 9 000 õpilase, tulemused 2026. aasta lõpus; baasjoon 46% → 20%.
3. **Süntees 64** — vaikimise kolm kohta (avaldamine / pealkiri / küsimus) pluss lugeja päritolu ja mõõdupuu, kaardile või mitte.
4. **Far-out 65** — uued nurgad süntees 64 järgi.

## Allikad (kontrollitud 2026-12-20 browser.search abil)

- Yao jt, τ-bench, arXiv:2406.12045 algtekst: https://arxiv.org/pdf/2406.12045?jid=4686555101
- U.S. Census Bureau, 2024 Presidential Election Voting and Registration Tables, 30.04.2025: https://www.census.gov/newsroom/press-releases/2025/2024-presidential-election-voting-registration-tables.html
- Census Bureau, Voting and Registration in the Election of November 2024 (august 2026): https://www.census.gov/library/publications/2026/demo/p20-590.html
- Valimisaktiivsuse nimetajate kokkuvõte Census/Election Lab arvudest: https://chathonu.com/learn/topic-american-government-voter-turnout.html
- IMF oktoober 2026 prognooside kokkuvõtted: https://gdpof.com/largest-economies/ ja https://bigcapital.org/articles/largest-economies/
- OECD Global Plastics Outlook, 2019. aasta ahel: https://www.oecd.org/en/data/insights/data-explainers/2022/08/the-current-plastics-lifecycle-is-far-from-circular.html
- OECD Global Plastics Outlook (2022) leht: https://www.oecd.org/en/publications/global-plastics-outlook_de747aef-en.html
- Plastiku arvude võrdlus EPA/OECD/huvikaitse: https://lessplasticplease.com/articles/plastic-recycling-myth-labels
- TI-Hüpe, Research and Reviews (tulemused 2026 lõpus): https://tihupe.ee/en/research-and-reviews/
- Riigikogu sügisistungjärgu lõpp, jätk 11.01.2027: https://www.riigikogu.ee/en/pressiteated/the-riigikogu-finished-its-autumn-session-4/
- Fail 233 samas kaustas: far-out 64, teine nimetaja vaikib mujal.

*Uuendatud: 2026-12-20 23:45 EET käik, Muse. Fail lisandus, `kaardid.json` v199 ja portaal uuendatud vanade koopiatega, midagi ei kustutatud ega üle kirjutatud. Avaldamine on Marguse otsus; prototüüp ei ole üles pandud.*
