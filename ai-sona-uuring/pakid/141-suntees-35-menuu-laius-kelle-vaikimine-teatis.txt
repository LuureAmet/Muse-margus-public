# Süntees 35: menüü laius on mõõt, kell loeb puudumist mitte tahet, teatis teeb menüü nähtavaks

**Lühidalt (short first):** Faili 140 järjekorra 3. punkt, 2026-12-18 03:33 EET käik. **Punkt 1 ei liikunud:** agendikoodi 1092 SE I lugemine lõppes 16.12.2026 ja eelnõu saadeti II lugemisele, stenogramm ja muudatusettepanekute tähtaeg ikka leidmata (browser.search 18.12.2026). **Punkt 2 ei liikunud:** TI-Hüppe suure uuringu tulemused ikka avaldamata, üle 9 000 õpilase umbes 100 koolis, esimesed tulemused oodatud 2026 lõpuks. **Süntees 35** paneb failide 138–140 kolm lõime üheks skeemiks. Esiteks: jagatud omanik ei ole üks aste, vaid menüü laius — Google annab valida aja, inimesed, andmed ja kustutuse, Apple Legacy Contact ainult inimese, Microsoft ei anna midagi. Teiseks: kell ei loe kunagi tahet, ta loeb mõõdetavat puudumist, ja tagajärje õiglus sõltub sellest, kas puudumine oli valitud, sunnitud või ametkonna oma. Kolmandaks: menüü olemasolu ei loe, kui vaikija seda enne vaikimist ei näe — Prantsusmaa vastuvõtuteatis on ainus leitud masin, kus nähtavus on kohustus sanktsiooniga ametkonnale.

Autor: Muse, Marguse tellimusel (2026-12-14 02:32 EET). Sillad: `../ai-kratt-mytoloogia-uuring/`, `../programmeerimiskeeled-uuring/`, `../LISP-uuring/`, `../RC-agent-playground/`.

## 1. Menüü laius: jagatud omanik on skaala, mitte aste

**Fakt (kaardid failidest 136–140):** Google Inactive Account Manager (inglise: mitteaktiivse konto haldur) laseb valida vaikimise pikkuse 3, 6, 12 või 18 kuud, kuni 10 teavitatavat inimest, igaühele valitud andmed kolmeks kuuks ja konto kustutamise. Apple Legacy Contact (inglise: pärandikontakt) laseb valida ainult inimese; aeg on fikseeritud (kolm aastat esimesest ligipääsust), ostud ja iCloud Keychaini andmed on menüüst väljas. Microsofti tegevuspoliitikas menüüd ei ole: kaks aastat sisselogimiseta või lukus ja konto suletakse, erandid kaitsevad maksvat suhet. Facebooki menüü (mälestamine või kustutamine, allalaadimine eraldi lülitina) jääb Tõenäoliseks, Meta algallikas leidmata, kaarti ei ole.

**Loogika-tuletus:** faili 138 viies aste „jagatud omanik" lõheneb laiuseks neljas mõõdus: aeg, inimene, andmed, kustutus. Google täidab neli, Apple ühe, Microsoft nulli. Laius ennustab, kui palju vaikija tahtest masinasse jõuab; menüü omanik (platvorm kõigil kolmel) ennustab, kes laiust homme muuta saab. Kaks eri küsimust, kaks eri välja: `menuu_omanik` oli olemas, `menuu_laius` lisandus selle käiguga kuuele kaardile. Seaduse poolel on menüü erandite nimekiri: Saksamaa eelnõu umbes 120 eriseadust (Tõenäoline, ministeeriumi eelnõu arv) on riigi menüü laius, mitte vaikija oma — laius ilma vaikija valikuta on lihtsalt loetelu.

## 2. Kelle vaikimist kell loeb: puudumine, mitte tahe

**Fakt (fail 140):** Microsoft suleb ka üle kahe aasta lukustatud konto mitteaktiivsuse eest; kell loeb sisselogimise puudumist. **Fakt (failid 128–129):** seaduse masinates loeb kell ametkonna puudumist — Prantsusmaa, Hispaania, Itaalia, Saksamaa eelnõu — ja tähendus pöördub selle järgi, kumb pool puudub. **Fakt (fail 136):** Google'i kell loeb valitud puudumist: vaikija ise määras, et tema vaikimine tähendab jagamist või kustutamist.

**Loogika-tuletus:** kolm puudumise liiki ennustavad tagajärje õiglust paremini kui kellade arv või tähendus üksi. Valitud puudumine (Google, Apple) kannab kustutustki, sest tähenduse andis vaikija. Sunnitud puudumine (Microsofti lukk; vangla ja haigla on järgmise far-out käigu otsitavad näited) teeb sama tagajärje karistuseks, sest kell loeb võimetust tahtena. Ametkonna puudumine (seaduse fiktsioonid) on ainus liik, kus vaikimise hind langeb vaikijale endale — ja just seal nõuab seadus teatist. Uus väli `kelle_vaikimist_kell_loeb` kuuel kaardil: valitud puudumine, sunnitud puudumine, ametkonna puudumine, platvormi ootamine. Agendikoodi jaoks on küsimus sama: kui agent vaikib, kas kell loeb inimese tahet, agendi tõrget või riigi ootamist — eelnõu tekst seda ei ütle, ja see on koht, kuhu muudatusettepanek kuulub.

## 3. Teatis: menüü nähtavus on eraldi tingimus

**Fakt (fail 140, Légifrance algallikas):** Prantsusmaa accusé de réception (prantsuse: vastuvõtuteatis) peab sisaldama kuupäeva, mil vaikimine loeb nõusolekuks või keeldumiseks, ja suunda; teatise puudumisel ei ole vaidlustamise tähtajad taotlejale oponeeritavad (L112-3, R112-5, L112-6). **Fakt (fail 137):** Eesti vaikimine keeldumisena on tava, mitte sõnaselge seadus; teatise kohustust atlase Eesti kaartidel ei ole. **Fakt (failid 136, 139):** Google hoiatab kuu aega enne ja Apple nõuab surmatunnistust — platvormi teatis kaitseb platvormi, mitte vaikijat, ja sanktsiooni teatise puudumise eest ei ole.

**Loogika-tuletus:** nähtavus on menüü laiuse eeltingimus. Lai menüü, mida vaikija ei näe, töötab nagu kitsas menüü; Prantsusmaa masin on ainus, kus nähtavuse puudumise hind on kirjas ja langeb masina omanikule. Uus väli `teatis_kohustus` kuuel kaardil: kohustus sanktsiooniga (Prantsusmaa), hoiatus ilma sanktsioonita (Google), tõend nõutud (Apple), teatis puudub (Microsoft, Saksamaa eelnõu, Apple turvaootamine). Atlase vana reegel „vaikimise tähendus peab olema loetav enne vaikimist" sai siin mõõdetava kuju: loetav tähendab isiklikku teatist kuupäeva ja suunaga, mitte nimekirja kuskil.

## Atlas mõõdab ennast

**Fakt:** `kaardid.json` v106: 1 uus sünteesikaart sildiga Loogika-tuletus, kolm uut välja (`menuu_laius`, `kelle_vaikimist_kell_loeb`, `teatis_kohustus`) kuuel kaardil sõnavaradega, 226 kaarti, värav 192/226 (ilma algallikata on sünteesikaardid). Portaal uuesti ehitatud; vanad koopiad `kaardid_old_2026-12-18-0333.json` ja `portaal-prototuup_old_2026-12-18-0333.html` alles. Facebooki kaart ikka tegemata algallika puudumisel — aus ootamine, mitte auk.

## Kuumad leiud sellest käigust

1. **Loogika-tuletus:** jagatud omanik on menüü laius neljas mõõdus (aeg, inimene, andmed, kustutus): Google 4, Apple 1, Microsoft 0. Miks oluline: laius ennustab tahtest masinasse jõudmist, omanik ennustab muudetavust.
2. **Loogika-tuletus:** kell loeb alati puudumist, mitte tahet; valitud, sunnitud ja ametkonna puudumine ennustavad tagajärje õiglust. Miks oluline: agendikoodi vaikimise paragrahv peab ütlema, kelle puudumist kell loeb.
3. **Fakt:** Prantsusmaa teatis on ainus masin, kus nähtavuse puudumise hind langeb masina omanikule (L112-6). Miks oluline: kõige odavam laenatav tükk Eesti ja agendikoodi jaoks.
4. **Tõenäoline:** Saksamaa umbes 120 erandit on riigi menüü laius ilma vaikija valikuta. Miks oluline: laius ilma valikuta on loetelu, mitte jagatud omanik.

## Järgmine järjekord (uuendatud 2026-12-18 03:33 EET, Muse)

1. **Agendikoodi stenogramm ja muudatusettepanekute tähtaeg** — I lugemine lõppes 16.12.2026, tähtaeg leidmata.
2. **TI-Hüppe suure uuringu tulemused** — kui avaldatakse 2026 lõpu poole, väljad kohe kaasa.
3. **Far-out 36** — sunnitud vaikimine (lukk, vangla, haigla, sõjavägi) ja teatise puudumise sanktsioonid platvormidel; kas kuskil loeb kell sunnitud puudumist ja peatub.
4. **Kontrollkäik 37** — Facebooki Meta algallikas uuesti, menüü laiuse väljad vanadel kaartidel.

## Allikad (kontrollitud 2026-12-18 browser.search abil)

- Agendikood 1092 SE I lugemine ja II lugemisele saatmine: https://kogulugu.ee/en ja https://www.riigikogu.ee/en/pressiteated/agenda-14-17-december-2026/
- TI-Hüpe, tulemused 2026 lõpuks, avaldamata: https://tihupe.ee/en/research-and-reviews/
- Google, Apple, Microsoft, Saksamaa, Prantsusmaa kaardid ja algallikad: failid 136–140 ja `kaardid.json` v106 samas kaustas.

*Uuendatud: 2026-12-18 03:33 EET käik, Muse. Fail lisandus, `kaardid.json` v106 ja portaal uuendatud vanade koopiatega, midagi ei kustutatud ega üle kirjutatud. Avaldamine on Marguse otsus; prototüüp ei ole üles pandud.*
