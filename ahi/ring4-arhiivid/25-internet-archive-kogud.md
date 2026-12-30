# 25 — Internet Archive ja raamatukogude kogud: MKUltra, FOIA, psühhotroonika, Frey, suunatud energia
2026-12-25. Sildid: Fact / Likely / Theory / Logic-deduction. Arvud on archive.org advancedsearch API numFound samal päeval — need on otsingutabamused, mitte kvaliteedifilter.

## 1. Kogude inventuur

### Internet Archive (archive.org)
| Kogu / otsing | Arv | Märkus |
|---|---|---|
| collection:ciareadingroom | 1 047 675 | **Fact:** CIA FOIA Reading Room peegel, iga dokument eraldi item |
| collection:cia-collection | 377 875 | **Fact:** CIA kogu laiemalt |
| collection:mkultrafiles | 1 780 | **Fact:** MKULTRA failid, koostatud Black Vaulti TIF-piltidest, panustaja Michael Best (That 1 Archive) |
| collection:nationalsecurityarchive | 2 403 757 | **Fact:** NSIA peegel, sisaldab ka palju muud kui NSA |
| collection:dticarchive | 585 220 | **Fact:** DTIC tehnilised raportid |
| collection:usgovernmentmirrors | 4 752 890 | **Fact:** valitsusdokumentide peeglid, väga mürane |
| collection:government-documents | 18 752 146 | **Fact:** maailma valitsusdokumendid, mürane |
| otsing MKULTRA | 7 987 | **Logic-deduction:** enamik pole dokumendid — podcastid, videod, fännilehed |
| title:(MKUltra) | 2 616 | sama |
| psychotronics | 186 | **Fact:** sh JPRS tõlked ja CIA dokumendid |
| psychotronic | 752 | enamik muusika/raadio |
| "directed energy" weapon | 438 | **Fact:** DTIC raportid domineerivad |
| "microwave hearing" | 13 | **Fact:** sh CIA "Microwave use as Soviet arms held likely" |
| "voice to skull" | 207 | **Logic-deduction:** peamiselt TI-kogukonna materjal, allikakriitika kohustuslik |
| "Havana syndrome" | 260 | peamiselt podcastid |
| Frey microwave auditory | 6 | sh James Lin 1978 raamat (vt allpool autoriõigus) |

**Fact:** üksikitem `cia-and-ussr-research-on-electromagnetic-frequencies-collection` sisaldab ~70 PDFi ühes itemis: NASA Petrov 1972, DIA LaMothe 1972, CIA JPRS tõlked 1976–82, Glaser bibliograafiad, Tri-Service konverentsid 1957–60, Project Pandora, WHO raportid. See on teema parim üksikuks — meie valikust 4 faili sealt.
**Fact:** CIA ise kirjutas 2003 FOIA vastuses (00998640), et MKULTRA kohta on avaldatud üle 20 000 lehekülje, enamik finantsdokumendid, kliinilised andmed jäid uurijatele; kõige kokkuvõtlikum on 1977 Senati kuulamise 171 lk transkriptsioon.
**Fact:** National Security Archive + ProQuest avaldasid 23.12.2024 kogu *CIA and the Behavioral Sciences: Mind Control, Drug Experiments and MKULTRA*, üle 1 200 dokumendi, tuum John Marksi FOIA kogust. Täiskogu on tasuline (ProQuest), briefing book avalik: https://nsarchive.gwu.edu/briefing-book/dnsa-intelligence/2024-12-23/cia-behavior-control-experiments-focus-new-scholarly

### The Black Vault (theblackvault.com)
**Fact:** John Greenewald Jr FOIA arhiiv, enda sõnul suurim FOIA dokumendikeskus, sadu tuhandeid lehekülgi. Tag `directed-energy` annab täpselt 2 dokumenti: Biological Effects of Directed Energy 2002 (60 lk, 3,5 MB, DTIC ADA408809) ja Directed Energy Weapons Test Facility 1963 (199 lk, 9,2 MB, endine SECRET, Ion Physics AF leping) — mõlemad alla laetud.
**Fact:** AAWSAP/DIRD: 37 dokumenti, 1 473 lk, FOIA-00159-2018, sh DIRD Pulsed High-Power Microwave Source Technology. Üks 38-st kinni peetud SECRET//NOFORN.
**Logic-deduction:** Black Vault on ka archive.org mkultrafiles kogu algallikas — ahel CIA → FOIA → Black Vault TIF → archive.org PDF. Provenance on jälgitav, sisu tuleb ikka dokumendist endast lugeda.

### HathiTrust ja Google Books
**Fact:** HathiTrust kataloogis on James C. Lin *Microwave Auditory Effects and Applications* (1978, ISBN 0-398-03704-3) ja Tri-Service Conference 1960 proceedings. Lin raamat on autoriõiguse all (© 1978 Charles C. Thomas), HathiTrustis otsinguvaade, mitte täistekst.
**Fact:** archive.org-is on Lin 1978 PDF olemas (8,2 MB), aga see on kasutaja üles laetud autoriõigusega raamat — **ei laadinud alla**, märgin olemasolu ja piiri. Sama kehtib Scribd koopia kohta.
**Likely:** HathiTrust/Google Books avalik kasu sellel teemal on bibliograafiline: valitsusraportid enne ~1970 on sageli full view, monograafiad mitte. DTIC ja archive.org katavad sama materjali paremini.

## 2. Alla laetud valik — 15 PDFi, 53,9 MB
Kaust `dokumendid/`, manifest `MANIFEST-25-internet-archive.md` (fail, baiti, sha256, allika URL). Kõik 15 kontrollitud %PDF päisega.
1. MKULTRA DOC_0000027417 (29 lk) ja DOC_0000190564 — mkultrafiles näidised
2. CIA FOIA vastus 00998640 (2003) — 20 000 lk väide ja 1977 kuulamise viide
3. MKULTRA Subproject 119 (1960)
4. Bioeffects of Selected Nonlethal Weapons (1998) — NGIC lisa, mikrolaine kuulmine ametlikus dokumendis
5. JPRS L5022-2 (1974) — esimese psühhotroonika konverentsi (Praha 1973) proceedings II osa tõlge
6. CIA "Microwave use as Soviet arms held likely"
7. Adey 2003 mittetermilised bioefektid
8. DTIC ADA443237 RF/mikrolaine mittesurmavad relvad
9. NASA Petrov 1972 NSVL mikrolaine monograafia tõlge
10. Steneck 1980 USA ohutusstandardite päritolu
11. DIA LaMothe 1972 Controlled Offensive Behavior — USSR
12. Black Vault: Biological Effects of Directed Energy 2002 (ADA408809)
13. Black Vault: DEW Test Facility 1963 (ex-SECRET)
14. Miller 2001 Mind Control Technologies — **sekundaarne konverentsiettekanne, Theory-tase**, Frey/Sharp-Grove viited kontrollimiseks, mitte tõendiks

## 3. Ausad piirid
- **Fact:** archive.org arvud sisaldavad prügi; mkultrafiles 1 780 on ainus puhas MKULTRA kogu, ülejäänu vajab filtrit collection + mediatype:texts.
- **Theory:** psühhotroonika/v2k materjali hulk archive.org-is ei tõesta võimet — see tõestab kogukonna ja tõlgete olemasolu. JPRS dokumendid tõestavad, et USA tõlkis ja jälgis NSVL psühhotroonika konverentsi, mitte et see töötas.
- **Logic-deduction:** parim offline tuum on kolm ahelat: CIA Reading Room peegel (1,05M), mkultrafiles (1 780) ja cia-ussr EMF koguitem (~70 PDFi). Black Vault lisab DTIC/FOIA originaalid, mida archive.org-is ei pruugi olla.

## Kokkuvõte
1. **Fact:** archive.org ciareadingroom 1 047 675 itemit, mkultrafiles 1 780, dticarchive 585 220 — mõõdetud API-ga 25.12.2026.
2. **Fact:** Black Vault directed-energy tag = 2 dokumenti, mõlemad alla laetud; AAWSAP 37 DIRDi/1 473 lk eraldi.
3. **Fact:** HathiTrust/Google Books annavad Lin 1978 bibliograafia, täistekst autoriõiguse tõttu suletud — ei laadinud.
4. **Fact:** 15 PDFi, 53 899 254 baiti, manifest sha256-ga kaustas dokumendid/.
5. **Logic-deduction:** kogude suurus ei ole tõend võime kohta; provenance ahel CIA→FOIA→Black Vault→archive.org on jälgitav ja see on väärtus.
Arv: 15 PDFi alla laetud.
