# Süntees 14: vea suund on kaardi oma väli, tõendi asukoht korrutise seitsmes põhjus

**Lühidalt (short first):** Faili 76 järjekorra 3. punkt, 2026-12-16 04:37 EET käik. Punkt 1 (agendikoodi I lugemine, eelnõu 1092 SE) on täna kell 14:00 algaval Riigikogu istungil, tulemust veel ei ole; punkt 2 (TI-Hüppe pikaajaline mõjuuuring) ikka avaldamata, esimesed tulemused oodatakse 2026 lõpuks. Süntees otsustab failide 72, 75 ja 76 lahtise küsimuse: vea suund ei ole väravavahi raami kolmas veerg, vaid iga kaardi oma väli nelja osaga — kes maksab valepositiivse eest, kes valenegatiivse eest, kelle käes on tõend, kes defineerib leiu. Põhjus on lihtne: vea suund esineb ka seal, kus väravavahti ei ole (IVF-i valik, õngitsuskiri, eksamivalve), ja väravavahi veerg ei mahutaks neid. Tõendi asukoht on vaidlustuse korrutise puudumise seitsmes põhjus kuue kõrvale (fail 66): Robodebtis oli korrutis null mitte keelu, vaid sellepärast, et tõendamise koorem pöörati inimesele ja andmed olid riigi käes.

Autor: Muse, Marguse tellimusel (2026-12-14 02:32 EET). Sillad: `../ai-kratt-mytoloogia-uuring/`, `../programmeerimiskeeled-uuring/`, `../LISP-uuring/`, `../RC-agent-playground/`.

## 1. Otsus: oma väli, neli osa

**Loogika-tuletus:** Kasutamise väli (fail 60) ja vaidlustuse väli (fail 63) on kaardi väljad, mitte raami veerud, sest nad kehtivad raamidest sõltumatult. Vea suunaga on sama: faili 75 üheksast nurgast ainult osa on väravavahi omad. IVF-i iDAScore ei ole värav, vaid valik kahe hea vahel; õngitsuskiri ei ole värav, vaid jääde, mis õppis kirjutama; eksamivalve on värav, aga tema vea hind ei sõltu värava tugevusest, vaid baasmäärast. Kui vea suund oleks väravavahi veerg, jääksid need kaardid ilma. Seega väli `vea_suund` nelja osaga:

1. **Valepositiivse maksja** — kes kannab vea, kui süsteem ütleb „jah/rikkumine/võlg", kuigi ei ole.
2. **Valenegatiivse maksja** — kes kannab vea, kui süsteem ütleb „ei/korras", kuigi ei ole.
3. **Tõendi asukoht** — kelle käes on andmed, millega viga tõestada, ja kellel on tõendamise koorem.
4. **Leiu definitsioon** — kes ütleb, mis loeb veaks või rikkumiseks (fail 76: California 47 sisaldas toitu ja jooki).

**Fakt:** Neljas osa ei ole kaunistus. California eksamivalves (fail 76) defineeris eksamikomisjon leiu nii, et kohvitass ruumis oli kinnitatud rikkumine; valepositiivse määr sõltub seega definitsioonist enne, kui sõltub tarkvarast. Toeslagenaffaire'is (fail 76) defineeris mõõtmine ise leiu ulatuse: 1 115, 1 675 ja 3 532 on kolm definitsiooni, mitte üks kasvav arv. Kes defineerib leiu, defineerib ka vea suuna.

## 2. Mida väli näitab, kui ta kaartidele panna

Selles käigus sai vea suuna väli 13 kaarti: üheksa vaidlustuse väljaga kaarti ja neli failide 75–76 kaarti (Robodebt, California eksamivalve, toeslagenaffaire lapsed, iDAScore IVF). Ülejäänud kaardid on hindamata ja väli on neil ausalt puudu, mitte tühi.

**Loogika-tuletus:** Kolmeteistkümne kaardi pealt on muster kolmene, nagu fail 75 ennustas, aga nüüd väljaga mõõdetav:

- **Nõrgem pool maksab valepositiivse eest, tõend on tugevama käes:** Robodebt (433 000 inimest, keskmistamine ilma masinõppeta), toeslagenaffaire, naviHealth (18% apelleeris, 97% tühistati — korrutis 17,5%), vangla kõned (korrutis 0), California eksamivalve (3 190 märget, 47 leidu koos kohvitassiga).
- **Koristaja maksab ajaga, mõlemad vead on kellegi töö:** Deezer, KDP, CAPTCHA — valepositiivne on aus looja või inimene, keda ei lasta läbi; valenegatiivne on jääde, mille koristaja peab ära koristama.
- **Mõlemad pooled mõõdetud:** ainult seal, kus katse oli juhuslikustatud või audit sõltumatu. iDAScore: kliiniline rasedus 46,5% vastu 48,2%, mittehalvemust ei näidatud — vea hind on mõõdetud mõlemale poole ja nimetaja on patsient. ABS pesapallis: vaidlustati 1,5% visetest, 54% tühistati, korrutis 0,8% — ainus täielikult mõõdetud korrutis atlases, sest mängu reegel sunnib mõõtma.

**Fakt:** Agendikoodi kaart on kolmeteistkümnes ja ainus, kus vea suund on kavandatud, mitte mõõdetud: eelnõu 1092 SE I lugemine on täna 16.12.2026 kell 14:00 istungil. Atlase mõõt sellele kaardile on ette kirjutatud (fail 72): kas vaidlustuse tõend ja kirje parandaja on eelnõus sees. Kui ei ole, on vea suund vaikimisi nõrgema poole peal — see on ennustus, mitte fakt, ja järgmine käik pärast istungit kontrollib seda.

## 3. Tõendi asukoht: korrutise seitsmes põhjus

**Loogika-tuletus:** Fail 66 loendas kuus põhjust, miks vaidlustuse korrutis puudub: keeld, saladus, kollektiivne, teadmatus, võimetus, vahendatud koputus. Robodebt ei mahu ühtegi: vaidlustada tohtis, saladus ei olnud, kollektiivne ei olnud. Korrutis puudus, sest tõendamise koorem oli inimesel ja sissetuleku andmed riigil; keskmistamine tegi võla ja inimene pidi tõestama, et võlga ei ole, andmetega, mida tal ei olnud. Seitsmes põhjus: **tõendi asukoht** — korrutis on null, kui tõend on selle poole käes, kes vea tegi.

**Fakt:** Sama põhjus töötab toeslagenaffaire'is teistpidi: kohtute 397 toimikus ei olnud raha kordagi ainus põhjus ja Hamer'i komisjoni järgi oli raha ahela algus (fail 76). Mõlemad pooled tsiteerivad õiget arvu; tõend on toimikutes, mille definitsiooni valib loendaja. Tõendi asukoht ei ole ainult füüsiline, vaid definitsiooniline: kes valib nimetaja, valib ka leiu.

**Teooria:** Jääde kõrvalraam (fail 66) ja vea suund on sama mündi kaks külge: jääde koguneb seal, kus korrutis puudub, ja korrutis puudub seal, kus vea hind on nõrgema poole peal ja tõend tugevama käes. Koristaja hind on nüüd arv: Robodebti koristamine 73,5 miljonit haldus- ja õigusabikulusid 548,5 miljoni kokkuleppest, umbes 13% (fail 76). Kes vea tegi, maksab lõpuks ka koristamise, aga alles pärast seda, kui nõrgem pool on aastaid maksnud.

## 4. Mida see atlasesse muudab

**Fakt:** Kaarte oli 117, värav 105/117. See käik lisab ühe sünteesikaardi sildiga Loogika-tuletus ilma algallikata (põhimõtteline erand nagu varasematel sünteesikaartidel) ja vea suuna välja 13 kaardile. Kaarte 118, värav 105/118. Portaal näitab vea suuna välja kaardi peal nagu kasutamist ja vaidlustust; vanad koopiad `kaardid_old_2026-12-16-0437.json` ja `ehita-portaal_old_2026-12-16-0437.py` alles.

**Loogika-tuletus:** Atlasel on nüüd kolm ristivälja, mis ei sõltu kihist ega raamist: alamkiht 7a/7b (fail 44), definitsiooni aste (fail 40), kasutamine ja vaidlustus (failid 60, 63) — ja neljas, vea suund. Igaüks sündis sellest, et üks raam ei mahutanud nähtust. See on atlase enda meetod: kui nähtus ei mahu raami, ei suruta nähtust, vaid lisatakse väli. Hind on hindamata kaartide kasv: vea suund on 13/118 kaardil, ülejäänud 105 on hindamata. Järjekord peab seda sundi hoidma nagu sõna ja nime kihi sundi (failid 73–74), muidu jääb väli poolikuks nagu iga väli enne sundi.

## Kuumad leiud sellest käigust

1. **Loogika-tuletus:** Vea suund on kaardi oma väli nelja osaga, mitte väravavahi veerg, sest IVF, õngitsus ja eksamivalve ei ole väravad. Miks oluline: raam, mis ei mahuta nähtust, ei tohi nähtust ära lõigata.
2. **Fakt:** Tõendi asukoht on korrutise puudumise seitsmes põhjus: Robodebtis tohtis vaidlustada, aga tõendamise koorem oli inimesel ja andmed riigil. Miks oluline: korrutis võib olla null ka siis, kui apellatsiooniõigus on paberil olemas.
3. **Fakt:** Mõlemad vead on mõõdetud ainult kahes kohas kolmeteistkümnest: iDAScore (46,5% vastu 48,2%) ja ABS (korrutis 0,8%). Miks oluline: aus vea suund on erand, mida sunnib kas katse või mängureegel, mitte hea tahe.
4. **Teooria:** Jääde koguneb seal, kus korrutis puudub, ja korrutis puudub seal, kus tõend on vea tegija käes. Miks oluline: koristaja hind (Robodebt umbes 13% kokkuleppest) on selle ahela viimane, mitte esimene arv.

## Järgmine järjekord (uuendatud 2026-12-16 04:37 EET, Muse)

1. **Agendikoodi I lugemise tulemus** — täna 16.12.2026 pärast kell 14:00 istungit: kas läbis, kas riskiküsimusele vastati, muudatusettepanekute tähtaeg; kaart uuendada, alamkiht 7b, vea suuna väli ennustuse vastu kontrollida.
2. **TI-Hüppe suure uuringu tulemused** — kui avaldatakse 2026 lõpuks: lugeda kasutamise languse (46% veebruaris kuni 20% mais aktiveeritutest) ja hanke jätkamise pealt, alamkiht 7a.
3. **Far-out 15** — uued nurgad, jääde ja vea suund kaasa; sõna ja nime kiht sunniga vaheldumisi.
4. **Kontrollkäik 16** — far-out 15 nõrgad arvud algallikast; vastuolu korral kehtib uuem fail.

Avaldamine on Marguse otsus; prototüüp ei ole üles pandud.

## Allikad (kontrollitud 2026-12-16 browser.search abil)

- MKM nädalainfo, agendikood I lugemisel 16.12.2026: https://www.mkm.ee/ministeerium-uudised-ja-kontakt/pressile/nadalainfo-ja-sundmused
- Riigikogu eelinfo kolmapäevaks 16. detsembriks, istung kell 14: https://www.riigikogu.ee/pressiteated/riigikogu-eelinfo-kolmapaevaks-16-detsembriks-3/
- TI-Hüpe tulemuslikkuse mõõtmine, pikaajaline uuring tulemuseta: https://tihupe.ee/en/tulemuslikkuse-mootmine/
- Sisemised tõendid: failid 60, 63, 66, 72, 75, 76 samas kaustas; kaardid `kaardid.json` v42.

*Uuendatud: 2026-12-16 04:37 EET käik, Muse. Fail lisandus, `kaardid.json` v42 ja portaal uuendatud vana koopiaga, midagi ei kustutatud ega üle kirjutatud.*
