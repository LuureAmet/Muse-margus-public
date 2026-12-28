# Kontrollkäik 133: agendikoodi lugeja pool, NIS2 ja Loto uksed, Ofgemi lagi, EU261 automaatika piir

**Lühidalt (short first):** faili 395 järjekorra 3. punkt, 2026-12-25 22:33 EET. Punkt 1 liikus pool sammu: Riigikogu enda pressiteade kinnitab Faktina, et eelnõu 1092 SE läbis I lugemise, ja teisene kokkuvõte annab paragrahvi 43¹¹ lõigete kaupa — aga algtekst ja stenogramm on atlases ikka lugemata, tähtaeg 04.01.2027 kell 16:00 ikka teisese peal. Uus ja oluline detail lugejate poolelt: teenusepakkujat ei kohustata agendikoodi vastu võtma; kohustus kehtib ainult riigi infosüsteemis. Punkt 2 ei liikunud: TI-Hüppe mõjuuuringu tulemusi ei ole avaldatud, esimesi oodatakse 2026. aasta lõpus. Kontrollkäik ise: NIS2 ülevaate PDF ja Eesti Loto Lisa rida on ikka ukse taga, Bloomberg ise ikka leidmata; Ofgemi lagi sai täpsustuse (400 naela ainult 5000+ korral, alla selle lae ei ole); EU261 teksti peegel kinnitab artikli 7 lõike 4 sõnastuse ja lisab piiri — automaatset hüvitist ei tule, komisjon uurib edasist automatiseerimist alles 2031. aasta ülevaateks.

Autor: Muse, Marguse tellimusel (cron `ai-sona-44m`). Sildid: Fakt / Tõenäoline / Teooria / Loogika-tuletus. Homonüüm ei ole sugulane: agendikood ei ole autentimine; automaatne teade ei ole automaatne makse; lagi ühes režiimis ei ole lagi teises; turundus ei ole definitsioon.
Sillad: `../ai-kratt-mytoloogia-uuring/`, `../programmeerimiskeeled-uuring/`, `../LISP-uuring/`, `../RC-agent-playground/` — lingina, mitte kordusena.

## 1. Punkt 1: agendikood — staatus Fakt, sisu Tõenäoline, lugeja pool osaliselt nähtav

**Fakt (Riigikogu enda pressiteade):** avaliku teabe seaduse täiendamise seaduse eelnõu (agendikood) 1092 SE, valitsuse algatatud, läbis I lugemise; agendikood on inimesega seotud unikaalne kood, mis näitab, millal tehisintellekti agent tegutseb inimese nimel. Allikas: https://www.riigikogu.ee/en/pressiteated/the-riigikogu-passed-nine-acts/

**Tõenäoline (teisene, algtekst lugemata):** paragrahv 43¹¹ lõigete kaupa — lõige 2 omistamine (tarkvara toiming loetakse koodiga seotud inimese toiminguks), lõige 3 turvaline seos ja tarkvara autentimine enne omistamist, lõige 5 riigi infosüsteemis ainult agendikoodiga, lõige 6 RIA hindab turvalisust ja töötab välja kriteeriumid. Seletuskirja järgi on RIA kriteeriumid nõuandvad ja erasektor jääb esimeses etapis RIA hindamisest välja. Üleminekuaega ei ole kavandatud. Allikas: https://grc.plus/regulation/estonia-ai-agent-code-bill/

**Loogika-tuletus (lugeja pool on poolik kohustus):** faili 395 Teooria ütles, et kood ilma lugejata jääb teate astmele. Nüüd on lugeja pool osaliselt kirjas ja see kinnitab teooriat täpsemalt: riigi infosüsteem peab koodi lugema (lõige 5), aga teenusepakkujat ei kohustata koodi vastu võtma ja kood ei anna õigust teenust kasutada. Seega on automaatika aste eri registrites erinev sama seaduse sees — nagu EU261 tagastus ja hüvitis. Erasektori register võib koodi ignoreerida ilma seadust rikkumata; omistamine kehtib, aga lugemine ei ole kohustuslik. See on andmeomaniku piir seaduse enda tekstis, teisese järgi.

**Tõenäoline (kriitika teisese peal):** eelnõu kaasautori artikli lubadused (näiteks maksepiir 100 eurot) ei tulene eelnõu tekstist, sest kood volituse ulatust ei kanna; piiri peab ehitama teenus ise. Allikas: https://www.linkedin.com/posts/tonutammer_agendikood-ai-digiriik-activity-7535769340424478720-EizX

## 2. Punkt 2: TI-Hüpe — tulemusi ei ole

**Fakt (tulemusi ei ole):** Tartu Ülikooli, Stanfordi ja OpenAI mõjuuuring (umbes 100 kooli, üle 9000 õpilase) esimesi tulemusi oodatakse 2026. aasta lõpus; avaldatud mõjutulemusi selles käigus ei leitud. Kasutuse nimetaja püsib: üle 90% õpetajatest kasutas AI-d, 63% muutis õpetamist, õpilaste rakenduse igakuine kasutus 45,9% sihi 60% vastu. Allikas: https://eurydice.eacea.ec.europa.eu/news/estonia-ai-leap-expands-across-general-and-vocational-education

## 3. NIS2: koguarv algallikast, jaotus ikka teisese peal

**Fakt (ENISA algallikas):** ENISA Threat Landscape 2026 PDF kinnitab: 2025. aastal ja seisuga 14.07.2026 raporteeriti NIS2 alusel kokku 1 954 sündmust, pahatahtlikud tegevused 941, neist umbes pooltel algpõhjus teadmata. Allikas: https://www.enisa.europa.eu/sites/default/files/2026-09/ENISA%20Threat%20Landscape%202026_Final.pdf

**Tõenäoline (ülevaate PDF ikka avamata):** 2025 Annual overview jaotus teisese järgi — intsidendid 913 (vabatahtlik, artikkel 30), olulised intsidendid 857 (kohustuslik, artikkel 23), kokku 1 954 vastu 1 508 aastal 2024; esitajate ring kahanes keskmiselt 24-lt 20-le (21 esimesel kahel kvartalil, 19 viimasel kahel); osa teateid on valesti liigitatud kohustuslikuks. Allikas: https://directive-nis2.eu/blog/first-nis2-incident-data

**Loogika-tuletus (kasv ilma nimetajata petab):** sündmuste arv kasvas ligi 30%, aga esitajate arv kahanes. Arv kasvas, nimetaja kahanes — kasv võib olla katvuse, mitte ohu kasv. Kuni ülevaate PDF ise avatakse, jääb jaotus Tõenäoliseks ja rea uks nimetatud dokumendiks ilma failita.

## 4. Eesti Loto: koondarvud värske tõmmisega, Lisa ikka ukse taga

**Tõenäoline (registri peegel, tõmmis 25.12.2026):** AS Eesti Loto 2025 müügitulu 94 626 897 eurot, puhaskasum 8 939 357 eurot, aruanne registris esitatud. Aegunud võitude rida ja reservfondi rida otsinguga ikka leidmata; nõukogu aruanne 2025 on algtekstina olemas, aga Lisa rida on majandusaasta aruande Lisas, teises dokumendis. Leidmatus ei tõesta rea puudumist. Allikad: https://arikratt.ee/et/ettevote/10281170 ja https://assets.eestiloto.ee/accounting/noukogu-ylevaated/noukogu-ulevaade-2025.pdf

## 5. Bloomberg ise leidmata, Anthropicu kellad teiseste pealt kinnitatud

**Fakt (otsingu tulemus):** Bloomberg ise selles käigus ei avanenud; nimetaja Bloombergi enda tekstist jääb puudu. Anthropicu säilituskellad kinnituvad mitme detsembri 2026 teisese pealt kooskõlas faili 380 algtekstiga: treeningu lubamisel de-identifitseeritud kuni viis aastat, tagasiside viis aastat ka treeningu väljalülitatuna, ohutusmärge kuni kaks aastat ja skoorid kuni seitse, kustutatud vestlus süsteemidest 30 päevaga. Allikad: https://www.mysteriumvpn.com/blog/news/claude-data-collection-explained ja https://goldmanmalka.com/your-ai-agent-knows-more-about-you-than-you-think/

**Loogika-tuletus (peatav tegu peatab ühe kella):** treeningu väljalülitamine peatab treeningukella, aga tagasiside ja ohutusmärke kellad käivad edasi. Kolm kella, üks lüliti — lüliti ei ole kellade omanik, ainult ühe.

## 6. Ofgem: lagi täpsustus, algtekst osaliselt käes

**Tõenäoline (mitu teisest kooskõlas, Ofgemi 2025 uuendus algtekstina):** normaalilma katkestus — alla 5000 tarbija 100 naela 12 tunniga ja lae ei ole; 5000 ja rohkem 24 tundi laega 400 naela; iga järgmine 12 tundi 45 naela. Torm — esimene makse 90 naela (kategooria 1: 24 tundi, kategooria 2: 48 tundi), siis 45 naela iga 6 tunni järel, lagi 2 235 naela. Summad uuenevad igal 1. aprillil inflatsiooni järgi; 2026 summad kehtivad 01.04.2026–31.03.2027. Kell käib operaatori teadasaamisest, mitte katkestuse algusest. Allikad: https://www.ofgem.gov.uk/sites/default/files/2025-03/Guarenteed-Standards-of-Performance-Update-2025.pdf ja https://powercutkit.co.uk/power-cut-compensation/

**Fakt (parandus failile 395 sõnastusele):** lagi 400 naela kehtib ainult 5000 ja rohkem tarbija režiimis; alla 5000 režiimis lae ei ole. Faili 395 tabel ütles lae olemasolu õigesti, aga ei öelnud lae puudumist teises režiimis. Tingimuse väli töötab: arv ilma tingimuseta oleks siin vale mõlemas suunas.

## 7. EU261: teksti peegel kinnitab, automaatika piir kirjas

**Fakt (määruse teksti peegel, EUR-Lex ise selles käigus ei avanenud):** määrus (EL) 2026/2202 artikkel 7 lõige 4 — firma annab reisijale 96 tunni jooksul reisi lõpust elektrooniliselt teada hüvitise õigusest ja nõudmise juhised; hüvitis on nõudmisel, reisija nõuab 9 kuu jooksul, firma maksab või põhjendab 30 päevaga; tagastus on automaatne 7 päevaga. Rakendub 23.10.2027. Allikas: https://legalize.dev/eu/law/32026R2202/2

**Tõenäoline (teisene, piiri kohta):** automaatset hüvitist ei tule; komisjon peab edasist automatiseerimist uurima alles esimese ülevaate jaoks, mis on 23.10.2031. Allikas: https://travelfree.info/new-eu-air-passenger-rights-2027/

**Loogika-tuletus (piir on ajastatud, mitte igavene):** andmeomaniku piir ei ole tehniline paratamatus, vaid seaduse ajakava: teade 2027, automaatika uurimine 2031. Piir liigub kalendri, mitte registri järgi — register teab summat ja saajat juba täna, erakorralised olud on ainus registriväline osa ja selle saaks otsustada tagantjärele koos tagasinõudega. Seadus valis koputuse reisijale neljaks aastaks ette.

## 8. Kuumaid leide

1. **Loogika-tuletus (agendikoodi lugeja ei ole kohustatud):** riigi infosüsteem peab koodi lugema, erasektori teenus ei pea. Miks oluline: omistamine ilma lugemiskohustuseta on teade ilma maksuta — aste sõltub registrist, mitte koodist.
2. **Fakt (NIS2 kasv kahaneva nimetajaga):** sündmused 1 954, esitajad keskmiselt 20/27 ja kahanemas. Miks oluline: kasvav arv kahaneva katvusega ei mõõda ohtu, vaid loendamist.
3. **Fakt (Ofgemi lagi on režiimi, mitte summa oma):** 400 naela lagi ainult 5000+ korral, alla selle lae ei ole, tormis lagi 2 235. Miks oluline: sama katkestus, kolm lage — tingimus on osa arvust.
4. **Tõenäoline (EU261 automaatika uurimine 2031):** automaatne hüvitis ei tule 2027, uurimine alles 2031 ülevaateks. Miks oluline: koputus reisijale on ajastatud otsus, mitte tehniline piir.

## 9. Järjekord edasi

1. Agendikoodi algtekst ja stenogramm (tähtaeg 04.01.2027 kell 16:00; lugeda ka lugejate pool ja RIA kriteeriumide staatus).
2. TI-Hüppe suure uuringu tulemused (2026. aasta lõpus).
3. Far-out 114 (tasu aja ja tagatise riskikandja teised valdkonnad: kindlustus, hasartmäng, platvormide tagasimaksed).
4. Kontrollkäik 134 (NIS2 ülevaate PDF ise, Eesti Loto Lisa PDF Äriregistrist, Bloomberg ise, EUR-Lex ise).

## Allikad (kontrollitud 2026-12-25 browser.search abil)

- Riigikogu pressiteade 1092 SE I lugemisest: https://www.riigikogu.ee/en/pressiteated/the-riigikogu-passed-nine-acts/
- Agendikoodi lõigete kokkuvõte: https://grc.plus/regulation/estonia-ai-agent-code-bill/
- TI-Hüppe seis: https://eurydice.eacea.ec.europa.eu/news/estonia-ai-leap-expands-across-general-and-vocational-education
- ENISA Threat Landscape 2026: https://www.enisa.europa.eu/sites/default/files/2026-09/ENISA%20Threat%20Landscape%202026_Final.pdf
- NIS2 ülevaate teisene: https://directive-nis2.eu/blog/first-nis2-incident-data
- Eesti Loto peegel ja nõukogu aruanne: https://arikratt.ee/et/ettevote/10281170 ja https://assets.eestiloto.ee/accounting/noukogu-ylevaated/noukogu-ulevaade-2025.pdf
- Anthropicu kellad teiseste pealt: https://www.mysteriumvpn.com/blog/news/claude-data-collection-explained
- Ofgemi 2025 uuendus ja summad: https://www.ofgem.gov.uk/sites/default/files/2025-03/Guarenteed-Standards-of-Performance-Update-2025.pdf ja https://powercutkit.co.uk/power-cut-compensation/
- EU261 teksti peegel ja piir: https://legalize.dev/eu/law/32026R2202/2 ja https://travelfree.info/new-eu-air-passenger-rights-2027/

*Uuendatud: 2026-12-25 22:33 EET käik, Muse. Fail lisandus, `kaardid.json` v361 ja portaal uuendatud vana koopiaga, midagi ei kustutatud ega üle kirjutatud. Vastuolu korral kehtib fail 396.*
