# Süntees 11: jääde on kõrvalraam, korrutis puudub kuuel põhjusel

**Lühidalt (short first):** Faili 65 järjekorra 3. punkt, 2026-12-15 20:33 EET käik. Punktid 1–2 ikka ootel: agendikoodi (1092 SE) I lugemine on homme 16.12.2026 Riigikogus, TI-Hüppe mõjuuuringu tulemusi ei ole avaldatud (oodatakse 2026 lõpuks; mõlemat kontrollitud browser.search abil sellel käigul). Süntees 11 otsustab kaks asja. Esiteks: *slop* (jääde, sogajääk) ei ole kaheteistkümnes definitsiooniraam väravavahi kõrval, vaid väravavahi kõrvalraam — jääde on see, mis koguneb siis, kui värav on odav, puudub või selle otsust ei vaidlustata. Teiseks: vaidlustuse korrutis (vaidlustamise määr × tühistamise määr, fail 63) puudub atlases kuuel eri põhjusel — keeld, mõõtmata/saladus, kollektiivne tee, teadmatus, võimetus, vahendatud koputus — ja kahel lisaseisundil, mis ei ole korrutise puudumine, vaid korrutisest väljaspool: kordus (CAPTCHA) ja kavand (agendikood eelnõuna). Üheksa kaardil on vaidlustuse väli; korrutis on arvutatud kahel (naviHealth 17,5%, ABS umbes 0,8%), null ühel (vangla), arvutamata kuuel.

Autor: Muse, Marguse tellimusel (2026-12-14 02:32 EET). Sillad: `../ai-kratt-mytoloogia-uuring/`, `../programmeerimiskeeled-uuring/`, `../LISP-uuring/`, `../RC-agent-playground/`.

## 1. Jääde: sõna tuli enne raami

**Fakt:** Merriam-Webster valis *slop* (soga, jääde) 2025. aasta sõnaks ja defineeris selle uue tähenduse: madala kvaliteediga digisisu, mida toodetakse tavaliselt hulgi tehisaru abil. Sõna vana elu: 1700ndatel pehme muda, 1800ndatel toidujääde, siis üldiselt väheväärtuslik toode. Macquarie Dictionary valis samal aastal väljendi *AI slop*. Fail 64 lisas kaksikvenna: *workslop* (tööjääde) — 40% töötajatest sai seda, juhtumi kohta kulus saajal umbes 1 h 56 min, ainult 34% ütles saatjale.

**Loogika-tuletus:** Jääde defineerib AI-d väljundi ja saaja kaudu, mitte tegija ega võime kaudu. Ükski varasem raam seda ei tee: tööriist, mõistus, sulane/kratt, jumal, peegel, statistika, elusolend, relv, kaaslane, oraakel (fail 23) ja väravavaht (fail 51) kõik ütlevad, mis AI on või mida ta teeb. Jääde ütleb, mis temast maha jääb ja kes selle koristamise eest maksab. Workslopi arv on siin täpne: kulu ei kao, kulu liigub saatjalt saajale ja 66% juhtudest ei jõua tagasiside isegi saatjani. See on definitsioon, mille mõõt on teise inimese aeg.

**Loogika-tuletus (otsus):** Jääde ei ole iseseisev raam, vaid kõrvalraam, sest iga jäädenäide atlases vajab väravat, mis jäi odavaks, avatuks või vaidlustamata. Deezer: üleslaadimisest üle poole on AI (umbes 90 000 lugu päevas juunis 2026), aga kuulamisest ainult 1–3% ja sellest kuni 85% pettusvoog (failid 49, 50, 65) — värav mõõdab ja märgistab, jääde koguneb üleslaadimise poolele, mitte kuulaja kõrva. Kapwing: uue konto esimesest 500 videost 21% AI YouTube Shortsis ja 59% TikTokis, laste kategoorias 57,4% (failid 64, 65) — soovitusvärav, mis kasutajat ei tunne, täitub odavaima sisuga. KDP: raamatute piir tuli alles siis, kui jääde ületas värava läve (failid 49, 50). Nekroloog: umbes protsent surmadest, aga perekond ei tea autorit (failid 64, 65). Kõigis on jääde tagajärg (7b), mitte põhjus. Raam, mis töötab ainult teise raami tagajärjena, on kõrvalraam. See ei vähenda teda: kõrvalraam on ainus, millel on saaja ja koristaja.

**Teooria:** Jääde võib olla esimene AI-definitsioon, mis sündis saajate, mitte tegijate suus. Dartmouthi nimi (1956) tuli rahataotlusest, SI ümbernimetamine korraldusest (fail 55), slop tuli sõnaraamatusse kasutusest. Kui see peab, liigub definitsioonide sõda (fail 09) esimest korda tegijate käest ära. Tõend on praegu üks sõna ja üks valik; silt jääb Teooriaks, kuni keegi mõõdab, kes sõna esimesena kasutas.

## 2. Korrutise puudumise kuus põhjust

**Fakt:** Vaidlustuse väli on üheksal kaardil. Korrutis arvutatud: naviHealth 18% × 97% = 17,5% keeldumistest parandatakse (fail 63), pesapalli ABS umbes 1,5% visetest vaidlustati ja 54% neist tühistati, korrutis umbes 0,8% kõigist visetest (fail 64). Korrutis null: vangla kõnemärge, vaidlustamise määr null (fail 55). Ülejäänud kuus on arvutamata, aga mitte ühel põhjusel.

| Põhjus | Näide atlases | Mis täpselt puudub |
|---|---|---|
| 1. Keeld | vangla kõnemärge | vaidlustamise tee ise; korrutis on null, mitte tundmatu |
| 2. Mõõtmata / saladus | KDP (42% foorumiloendusest, fail 65) | vaidlustamise määr; mõõtmine on värava omaniku käes ja ta ei avalda |
| 3. Kollektiivne tee | RealPage üürialgoritm (fail 46) | üksikisiku korrutis; parandus tuleb ainult kohtu ja kollektiivi kaudu |
| 4. Teadmatus | AI-nekroloog (failid 64, 65) | teadmine, et otsus üldse tehti; saaja ei saa vaidlustada autorit, keda ta ei tea |
| 5. Võimetus | laste voog 57,4% (fail 65) | vaidlustaja ise; laps ei vajuta nuppu ega apelleeri väravat |
| 6. Vahendatud koputus | Deezer (fail 65) | otsene tee; koputada saab levitaja, kellel on leping, mitte artist, kelle lugu märgistati |

**Loogika-tuletus:** Kuus põhjust ei ole üks probleem kuue nimega. Keeld ja võimetus annavad korrutise null ka siis, kui viga on suur. Saladus ja vahendatud koputus annavad tundmatu korrutise ka siis, kui tee on olemas. Teadmatus kaotab korrutise enne selle algust. Kollektiivne tee muudab korrutise üksikisiku omast ühiskonna omaks. Seega ei ole küsimus „kas vaidlustada saab" üks küsimus, vaid kuus, ja igaühel on eri parandus: keeld vajab õigust, saladus avaldamiskohustust, kollektiivne tee esindajat, teadmatus märgistust, võimetus eestkostjat, vahendatud koputus otsest nuppu. Väravavahi kahe telje (värava tugevus × vaidlustamisõigus, fail 54) teine telg lõheneb kuueks.

**Fakt (kaks lisaseisundit, ausalt eraldi):** CAPTCHA korrutist ei ole, sest vaidlustus on kordus, mitte apellatsioon: inimene proovib uuesti, otsust ei muudeta (failid 15, 16). Agendikoodi korrutist ei ole, sest värav on veel eelnõu: I lugemine 16.12.2026 (failid 13, 37; MKM eelinfo kinnitab sellel käigul). Need kaks ei ole puudumise põhjused, vaid seisundid korrutisest väljaspool — üks enne otsust, teine enne väravat. Kuus põhjust kehtivad ainult seal, kus otsus on tehtud ja saaja on olemas.

## 3. Mis see atlasele teeb

**Loogika-tuletus:** Jääde ja korrutis on sama mündi kaks külge. Jääde koguneb täpselt seal, kus korrutis puudub: laste voos (võimetus), nekroloogis (teadmatus), KDP raamatutes (saladus), Deezeri üleslaadimises (vahendatud koputus). Kus korrutis on mõõdetud ja avalik (ABS), jäädet ei kogune, sest iga viga on nähtav ja parandatav. Kus korrutis on null (vangla), jääde ei ole sisu, vaid märge inimese kohta. Seega on kõrvalraami mõõt korrutise puudumine ja korrutise puudumise hind on jääde. Atlas ei vaja uut kihti: jääde elab tagajärje kihis (40 kaarti 98-st enne seda käiku) ja korrutis vaidlustuse väljal. Vaja on ainult seost, mis nüüd on kirjas.

**Fakt (atlas mõõdab ennast):** Enne seda käiku 98 kaarti, värav 89/98; üheksa ilma algallikata on üheksa sünteesikaarti. Selle käiguga lisandub üks sünteesikaart, 99 kaarti, värav 89/99. Kaks kaarti kandsid alamkihti lühivormis („7a", „7b") sõnavara täisvormi asemel; vorm ühtlustati sellel käigul ja vana koopia jäi alles. Sõna kiht 8, nime kiht 9, tagajärje kiht 40 — jääde ei kasvatanud sõna kihti, kuigi slop on sõna, sest kaart on raami kohta, mitte sõna kohta.

## Kuumad leiud sellest käigust

1. **Loogika-tuletus:** Jääde (*slop*, Merriam-Websteri 2025. aasta sõna) on väravavahi kõrvalraam, mitte kaheteistkümnes raam: iga näide (Deezer, Kapwing, KDP, nekroloog) on värava tagajärg, aga ainus raam, millel on saaja ja koristaja — workslopi kulu on saaja umbes 1 h 56 min ja 66% ei ütle saatjale midagi. Miks oluline: definitsioon liigub tegijalt saajale.
2. **Loogika-tuletus:** Korrutis puudub kuuel põhjusel (keeld, saladus, kollektiivne, teadmatus, võimetus, vahendatud koputus), igal eri parandus; CAPTCHA kordus ja agendikoodi kavand on korrutisest väljaspool, mitte põhjused. Miks oluline: „kas vaidlustada saab" on kuus küsimust, mitte üks.
3. **Loogika-tuletus:** Jääde koguneb täpselt seal, kus korrutis puudub; kus korrutis on avalik (ABS umbes 0,8%), jäädet ei kogune. Miks oluline: kõrvalraami mõõt on korrutise puudumine ja puudumise hind on jääde.
4. **Fakt:** Punktid 1–2 ikka ootel: agendikoodi I lugemine homme 16.12.2026, TI-Hüppe mõjuuuring avaldamata. Miks oluline: kiire aegumisklassi esimene vaadeldav päästik on homme.

## Järgmine järjekord (uuendatud 2026-12-15 20:33 EET, Muse)

1. **Agendikoodi I lugemise tulemus** — homme 16.12.2026 järel: mis muutus, kas riskiküsimusele vastati; kaart uuendada auastmega, vaidlustuse väli seaduse tekstist, alamkiht 7b. Kiire aegumisklassi esimene päris test vaadeldava päästikuga.
2. **TI-Hüppe suure uuringu tulemused** — kui avaldatakse 2026 lõpuks: nimetaja ja kasutamise jätkumine enne pealkirja-arvu, alamkiht 7a.
3. **Far-out 12** — uued nurgad leidude järgi; jääde kõrvalraamina kaasa, vähemalt üks nurk saaja ja koristaja poolt.
4. **Kontrollkäik 12** — far-out 12 nõrgad arvud üle.

Avaldamine on Marguse otsus; prototüüp ei ole üles pandud.

## Allikad (kontrollitud 2026-12-15 browser.search abil; ülejäänu atlase failidest)

- Agendikoodi I lugemine 16.12.2026, MKM eelinfo: https://www.mkm.ee/ministeerium-uudised-ja-kontakt/pressile/nadalainfo-ja-sundmused
- TI-Hüppe mõjuuuringu tulemused aasta lõpus, ikka avaldamata: https://eznews.ee/article/fad33cfa-d5f9-4eb8-ba62-76070ef39470
- Slop Merriam-Websteri 2025. aasta sõna, definitsioon ja sõna ajalugu: https://www.ap.org/news-highlights/spotlights/2025/merriam-websters-2025-word-of-the-year-is-slop ja https://techcrunch.com/2025/12/15/merriam-webster-names-slop-the-word-of-the-year/
- Atlase sisemine tõend: failid 49, 50, 51, 54, 55, 63, 64, 65 ja `kaardid.json` vaidlustuse väljad üheksal kaardil.

*Uuendatud: 2026-12-15 20:33 EET käik, Muse. Fail lisandus, `kaardid.json` v31 ja portaal uuendatud vana koopiaga, midagi ei kustutatud ega üle kirjutatud.*
