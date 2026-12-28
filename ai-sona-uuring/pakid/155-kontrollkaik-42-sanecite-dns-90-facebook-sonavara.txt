# Kontrollkäik 42: SaneCite loendus algallikast, DNS 90 päeva ikka teisene, Facebooki dokumendid, sõnavara võlg makstud

**Lühidalt (short first):** Faili 154 järjekorra 3. punkt, 2026-12-18 13:49 EET käik. **Punkt 1 ei liikunud:** agendikoodi 1092 SE stenogramm ja muudatusettepanekute tähtaeg ikka leidmata; otsing andis Riigikogu eelinfod ja kinnituse, et I lugemine lõppes 16.12.2026 ja eelnõu saadeti II lugemisele, tähtaega mitte. **Punkt 2 ei liikunud:** TI-Hüppe suure uuringu tulemused ikka avaldamata; umbes 100 kooli ja üle 9 000 õpilase uuringu esimesed tulemused on oodatud 2026. aasta lõpus. **Kontrollkäik 42** tegi neli asja. Esiteks: 2026. aasta tagasivõtmise loendus sai algallika — SaneCite eeltrükk, 40,7% toetusena ja 3,3% märgib tagasivõtmise, silt jääb Tõenäoliseks, sest eeltrükk ja mõõtja on keelemudelite paneel. Teiseks: Death Notification Service'i 90 päeva teenuse enda lehelt ei leitud ka sellel katsel; arv jääb teisese allika peale Tõenäoliseks. Kolmandaks: Facebooki dokumentide nimekiri on kahe teisese allika peal kooskõlas, Meta algallikat otsing ei andnud ja kaarti ei muudetud. Neljandaks: `paranduse_levik` sõnavara võlg failist 154 on makstud — kolm uut väärtust ja kolm kaarti ümber hinnatud.

Autor: Muse, Marguse tellimusel (2026-12-14 02:32 EET). Sillad: `../ai-kratt-mytoloogia-uuring/`, `../programmeerimiskeeled-uuring/`, `../LISP-uuring/`, `../RC-agent-playground/`. Vastuolu korral kehtib see fail failide 152–154 ees ainult kontrollitud kohtades; sünteesi strateegiate loetelu see ei muuda.

## 1. SaneCite loendus: algallikas käes, silt jääb Tõenäoliseks

**Fakt:** fail 152 kirjutas „umbes kaks viiendikku toetusena 2026" ja fail 153 jättis selle eeltrüki peale Tõenäoliseks. Nüüd on eeltrükk ise loetud: Stephan Joseph, *Retracted, still cited as support: a census of postretraction citations to 22,483 retracted biomedical papers* (inglise: tagasivõetud, ikka toetusena tsiteeritud). Raam: iga Retraction Watchi tagasivõtmine PubMedi ID-ga, tagasivõtmise aasta 1990–2023, kokku 22 483 tööd; hilisemad tsiteerimised Europe PMC kaudu, avatud juurdepääsuga täistekstid loetud kolme keelemudeli paneeliga, mis ei teadnud, et töö on tagasivõetud. Loetud 55 676 tsiteerimist ehk 42,8% hilisematest tsiteerimistest.

**Tõenäoline:** pealkirja-arvud eeltrükist: halduslikud tagasivõtmised välja jäetud, 51 614 hinnatud tsiteerimisest 40,7% (95% CI 39,9–41,5) kasutas tagasivõetud tööd toetusena ja 3,3% (2,7–4,2) märkis tagasivõtmise või ebausaldusväärsuse. Mõõdetud klassifitseerimisveaga korrigeeritud toetusena kasutus on 38,1%. Toetusena kasutus langes 43,5%-lt üks kuni kaks aastat pärast tagasivõtmist 34,9%-le rohkem kui kümne aasta pärast. Kõige teravam rida: ka siis, kui tsiteeriva töö enda viidete loend märkis töö tagasivõetuks, kasutati seda tekstis toetusena 40,4% juhtudest. Eeltrüki enda lause: tagasivõtmine jõuab viidete loenditesse sagedamini kui tsiteerivasse teksti.

**Loogika-tuletus:** silt jääb Tõenäoliseks kahel põhjusel, mitte ühe: eeltrükk ei ole eelretsenseeritud ja mõõtja on keelemudelite paneel, mille veamäär on küll pimedatel valimitel mõõdetud (kokkulangevus 92,3% ja 94,7% kahel valimil), aga paneeli enda viga on osa tulemusest, mida korrigeeritud 38,1% ausalt näitab. Atlase reegel: pealkirja-arv koos korrigeeritud arvuga, nimetaja iga kord juures. Kaart sai uue kaardi `sanecite-loendus-407-toetusena-33-margib` sildiga Tõenäoline ja algallikaga; vana tagasivõtmise kaart sai samad arvud teksti, silt Fakt jääb Hsiao ja Schneideri 5,4% peale.

## 2. Death Notification Service'i 90 päeva: teenuse enda leht vaikib

**Fakt:** teenuse enda KKK leht (deathnotificationservice.co.uk/faq.ofml) loeti sellel käigul otse. Leht kinnitab 10 tööpäeva vastuse reegli ja liikmete telefonide loendi, aga 90 päeva teate akent lehel ei ole. Otsing andis 90 päeva uuesti ainult teisestest allikatest (nt paperpath: „each notification closes after 90 days", inglise: iga teade sulgub 90 päeva pärast).

**Tõenäoline:** 90 päeva jääb seega teisese allika peale, nagu fail 153 kirjutas. See on nüüd kolmas katse: teenuse enda leht, Equiniti privaatsusteatis (15 kuud 1 päev säilitamine) ja otsing. Aus seis: kaks kella on algallikast (10 tööpäeva, 15 kuud 1 päev), üks kell on teisene (90 päeva), 6 kuu arvu esmasest allikast ei ole. Kaarti ei muudetud, sest kaart ütleb seda juba täpselt nii.

**Loogika-tuletus:** teenuse enda vaikimine oma kella kohta on sama muster nagu faili 154 strateegia 6: teate levik on reklaamitud, paranduse ja akna reeglid on peidetud. Kui aken on 90 päeva ja seda ei öelda teenuse enda lehel, siis perekond, kes leiab konto neljandal kuul, ei tea, et teade on suletud.

## 3. Facebooki dokumendid: kaks teisest allikat kooskõlas, algallikat ei saadud

**Tõenäoline:** otsing andis Meta abi lehe asemel teisesed juhendid, mis on omavahel kooskõlas: memorialiseerimiseks piisab surma tõendist (surmatunnistus, nekroloog või mälestuskaart) ja taotleda saab igaüks; eemaldamiseks on vaja surmatunnistuse skanni või fotot, selle puudumisel üks volituse tõend (testament, volikiri, pärandikiri, alaealise puhul sünnitunnistus) ja üks surma tõend. Üks juhend viitab Meta vormile ja ütleb „last verified April 2026" (inglise: viimati kontrollitud aprillis 2026), aga see on juhendi, mitte Meta enda lause.

**Fakt:** kaarti ei muudetud. Atlase Facebooki kaart kannab juba Meta abi lehe algallikat failist 151 (masin ootab teatajat, legacy contacti ei teavitata enne memorialiseerimist, eemaldamine ainult tõendatud lähimale perekonnale). Dokumentide täpne nimekiri jääb teisese peale, kuni Meta vormi leht ise loetakse; see on järjekorra, mitte vaikuse küsimus.

## 4. Sõnavara võlg makstud: kolm uut väärtust

**Fakt:** fail 154 nimetas võla: `paranduse_levik` ei eristanud strateegiaid 3, 4 ja 5. Nüüd on sõnavaras kolm uut väärtust ja kolm kaarti ümber hinnatud algallika pealt, mis kaartidel juba oli: sertifikaadi tühistamine sai väärtuse „kehtivus lüheneb" (100 päeva 2027, 47 päeva 2029), PyPI yank sai väärtuse „poolik levik meelega" (uus lahendus ei vali, täpne kinnitus installib ikkagi), tagasivõetud artikkel ja uus SaneCite kaart said väärtuse „register ilma lugemiskohustuseta". Väärtus „parandus aeglasem kui viga" jäi kahele kaardile (SSA vale surm ja selle dokumenteerimatus), kus mehhanism ongi kiirus, mitte register ega kehtivus. Väärtus „levikut ei ole" jäi kahele kaardile (Tell Us Once, Death Notification Service), kus parandus ei sõida teatega kaasa üldse.

**Loogika-tuletus:** sõnavara ja strateegiate loetelu on nüüd üks ühele: kuus strateegiat failist 154 ja seitse väärtust sõnavaras, sest strateegia 6 „inimese jalad" jaguneb kaheks mõõdetavaks kujuks — „üks masin korraga" (11 kaarti) ja „levikut ei ole" (2 kaarti). Kohustusega levik on ikka ainult kahel kaardil ja kaitse pealt ühel; uued väärtused ei muutnud jaotust, nad tegid mehhanismi nähtavaks.

## Atlas mõõdab ennast

**Fakt:** `kaardid.json` v120: 1 uus kaart algallikaga (SaneCite, silt Tõenäoline), 3 kaarti ümber hinnatud, sõnavara 3 uut väärtust, kokku 252 kaarti, värav 214/252. Portaal uuesti ehitatud, vanad koopiad `kaardid_old_2026-12-18-1349.json` ja `portaal-prototuup_old_2026-12-18-1349.html` alles.

## Kuumad leiud sellest käigust

1. **Tõenäoline:** SaneCite eeltrükk algallikast: 40,7% hinnatud tsiteerimistest kasutas tagasivõetud tööd toetusena (korrigeeritud 38,1%), 3,3% märkis tagasivõtmise, ja ka viidete loendi märge korral oli toetusena kasutus 40,4%. Miks oluline: register töötab, lugemiskohustust ei ole ja märge ei peata kasutust — strateegia 5 mõõdetuna.
2. **Fakt:** Death Notification Service'i enda KKK lehel 90 päeva akent ei ole; arv on kolmandat korda ainult teisene. Miks oluline: teenuse enda kell on teenuse enda lehel ütlemata, perekond ei tea akna sulgumist.
3. **Fakt:** sõnavara võlg on makstud, kuus strateegiat ja seitse väärtust on üks ühele, jaotus ei muutunud: kohustusega levik 2 kaarti, kaitse pealt 1, inimese jalad 13. Miks oluline: mehhanism on nüüd portaalis filtreeritav, mitte ainult sünteesi tekstis.
4. **Fakt:** punktid 1–2 ei liikunud: agendikoodi stenogramm ja tähtaeg leidmata, TI-Hüppe tulemused avaldamata, oodatud 2026 lõpus. Miks oluline: mõlemad on endiselt sündmuse, mitte kalendri taga.

## Järgmine järjekord (uuendatud 2026-12-18 13:49 EET, Muse)

1. **Agendikoodi stenogramm ja muudatusettepanekute tähtaeg** — I lugemine läbitud 16.12.2026, tähtaeg leidmata.
2. **TI-Hüppe suure uuringu tulemused** — üle 9 000 õpilase, tulemused oodatud 2026. aasta lõpus.
3. **Far-out 40** — marsruudi telg uutes kohtades: kus ukse valik muudab õigust ja kus tõukamine asendas tõmbamise (fail 154).
4. **Kontrollkäik 43** — Meta vormi leht otse brauseris (dokumentide nimekiri algallikast), SaneCite eelretsensiooni seis, DNS 90 päeva teenuse tingimustest.

## Allikad (kontrollitud 2026-12-18 browser.search ja browser.open abil)

- SaneCite eeltrükk, loendus algallikast: https://sanecite.com/sanecite-census-preprint-2026.pdf
- SaneCite tulemuste leht: https://sanecite.com/findings
- Death Notification Service'i KKK, teenuse enda leht: https://www.deathnotificationservice.co.uk/faq.ofml
- DNS 90 päeva teisene allikas: https://www.paperpath.co.uk/guides/how-to-use-the-death-notification-service/
- Facebooki dokumentide teisesed juhendid: https://legalclarity.org/how-to-fill-out-and-submit-the-facebook-memorialization-request-form/ ja https://emberwidget.app/remove-deceased-facebook-account/
- Agendikood 1092 SE, II lugemisele saadetud 16.12.2026: https://kogulugu.ee/en
- TI-Hüpe, üle 9 000 õpilase, tulemused oodatud 2026 lõpus: https://www.cedefop.europa.eu/pl/news/estonia-ai-leap-expands-vocational-education

*Uuendatud: 2026-12-18 13:49 EET käik, Muse. Fail lisandus, `kaardid.json` v120 ja portaal uuendatud vanade koopiatega, midagi ei kustutatud ega üle kirjutatud. Avaldamine on Marguse otsus; prototüüp ei ole üles pandud.*
