# Aliases & synonyms — for relational / vector / graph bases
One row per name form: `canonical | alias/synonym | language/country | type | source+date | do-not-merge note`
Seed: Protey Spetstekhnika = Protei ST LTD (OFAC/INN match, sorm-data).
SORM synonyms/neighbours to map carefully (similar, not same): lawful
intercept (LI), CALEA (US), DPI, СОРМ (RU), lawful disclosure, data retention.
Add cross-names as they appear; a shared name is not identity.
Graph export: relations.csv columns `from,to,relation,confidence,date,source`.

Added 2026-12-12 (Nursat combine):
nursat-kazakhstan | JSC Nursat | en/KZ | company | Academy.kz/Profit.kz 2019-03-29 | historical, liquidated 2019
nursat-kazakhstan | АО «Нурсат» / НУРСАТ | ru/KZ | company | business-humanrights.org ru 2015-07-28 | same entity
jsc-arna (no file yet) | АО «Арна» | ru/KZ | company | Insikt 2025-01-07 via sorm-data | do NOT merge with Arna Media holding 2008-2010
kazakhtelecom (no file yet) | АО «Казахтелеком» | ru/KZ | company | Academy.kz 2019-03-29 | Nursat owner/liquidator

Added 2026-12-13 (ETECSA combine):
etecsa-cuba | Empresa de Telecomunicaciones de Cuba S.A. | es/CU | company | etecsa.cu checked 2026-12-12 | sole operator, state-owned since 2011
etecsa-cuba | Etecsa | es/CU | company | Cubadebate 2025-06-06 | spelling variant, same entity
mincom-cuba (no file yet) | Ministerio de Comunicaciones | es/CU | ministry | mincom.gob.cu read 2026-12-12 | promoted PROTEI Informática 2026 talk
rostelecom-solar (no file yet) | Rostelecom Solar | en/RU | company | Cubadebate 2025-06-06 | ETECSA MoU partner 2025, do NOT merge with Protei

---
Update log: 2026-12-13 03:43 EET, Muse (main, audit) — markings audit append only, no content changed/deleted. Prior updates in this file may lack date/time/who; from now every update gets date + time EET + who + what changed. Big rewrite rule: leave visible physical _old_YYYY-MM-DD copy beside new file, not only git.

Added 2026-12-13 (Nexign combine):
nexign | Peter-Service / Петер-Сервис | en+ru/RU | company (former name) | Wikipedia/TAdviser checked 2026-12-12 | same entity, rebranded 2018, legal rename 2019
nexign | NEKSAIN AO / AO Neksain | en/RU | company | OFAC SDN 2023-04-12 via sorm-data | sanctions alias, same entity
iks-holding (no file yet) | ICS Holding / IKS | en/RU | holding | sorm-data 2026-12-13 Citadel entry | co-owned Citadel+Nexign ~2019-2022, do NOT merge with either
vas-experts (no file yet) | VAS Experts | en/RU | company | ComNews 2019-04-22 via sorm-data | creators ex-Peter-Service, people bridge only
megafon (no file yet) | PJSC MegaFon | en/RU | operator/owner | TAdviser via sorm-data 2026-12-13 | Nexign sole owner since 2023-01-17

Added 2026-12-13 13:42 EET (Citadel combine):
citadel | LLC Citadel / LIMITED LIABILITY COMPANY CITADEL | en/RU | company | EU Reg 2026/1708 + OFAC id 41111 via sorm-data | Moscow INN 9701012339, do NOT merge with MFI Soft NN entity
citadel | TSITADEL GROUP | en/RU | company alias | OFAC via sorm-data 2026-12-11 | sanctions alias, same entity
mfi-soft (no file yet) | MFI Soft | en/RU | company | sorm-data 2026-12-11/13 | NN INN 5260146265, cluster company, separate legal identity
vas-experts (no file yet) | VAS Experts | en/RU | company | EU 2026-07-13 via sorm-data | EU trio co-listed with Citadel, no corporate link found
norsi-trans | Norsi-Trans, CJSC Norsi-Trans, INN 7705051215 | en/RU | company | EU 2026-07-13 via sorm-data | EU trio co-listed with Citadel, no corporate link found

Added 2026-12-13 19:42 EET (NEOS combine):
neos-llc | ООО «НЕОС» / Neos LLC | ru+en/RU | company | EGRUL ru-inn-7802700779 + Insikt 2025-01-07 + KSE #17 via sorm-data | INN 7802700779, do NOT merge NEOS GRUPP/AO NEOS/Nevos/Neos d.o.o.
protey-it-engineering (no file yet) | Protey IT-Engineering | en/RU | company | EGRUL sibling map 2026-12-12 via sorm-data | INN 7203447485, Bogdanova 40%+Veliev, same address as NEOS
protey-technologies (no file yet) | Protey Technologies / Protey TL | en/RU | company | EGRUL sibling map 2026-12-12 via sorm-data | INN 7802862459, same address as NEOS

Added 2026-12-14 01:42 EET (Spetstekhnika combine):
protey-spetstekhnika | LLC Protey Spetstekhnika / ООО «Протей спецтехника» | en+ru/RU | company | EGRUL ru-inn-7802471913 + OFAC jy2318 via sorm-data | INN 7802471913, do NOT merge with Speech Technology Center (ЦРТ, 7805093681)
protey-spetstekhnika | Protei ST / PROTEI ST LTD | en/RU | company short name | Taiwan SHTC adjacency + 1C case via sorm-data | Likely same entity, not registry-proven
maksim-kabanov (no file yet) | Maksim Vladimirovich Kabanov | en/RU | person, GD since 2021-12-08 | EGRUL + EU Reg 2026/2281 person 2903 via sorm-data | do NOT merge with Aleksandr Anatolevich Kabanov (Radiant-ek)

Added 2026-12-14 07:42 EET (NTC Protei combine):
ntc-protei | LLC Scientific-Technical Center Protei / STC Protei / Proteus SEC | en+ru/RU | company | EGRUL ru-inn-7825483961 + TAdviser via sorm-data | INN 7825483961, do NOT merge with Protei Europa OU / Jordan PROTEI / Spetstekhnika / STC (TsRT)
rostelecom (no file yet) | PJSC Rostelecom | en/RU | operator/JV partner | Interfax 2026-05-18 via sorm-data | 51% of RTK Protei JV only, NOT of NTC Protei
vadim-sekeresh (no file yet) | Vadim Sekeresh | en/RU | person, SORM dept head 2011 | Foreign Policy 2015-09-16 via sorm-data | Likely = Vadim Vasilyevich Sekeresh, IT-Engineering director, not proven

Added 2026-12-14 13:42 EET (Protei Europa combine):
protei-europa-ou | PROTEI Europa OU / Protei Europa LLC | en/EE | company | RIK 14162440 + comunitat.tech/protei read 2026-12-10/12 | Tallinn, Kopli tn 81-11 (=81-11/12), do NOT merge with NTC Protei / PROTEI Jordan / PROTEI.CO OU crop co
comunitat-tech-andorra | Comunitat de la Generacio el Segle XXI, SL | ca/AD | company | RIK + 2022 report via sorm-data | 100% owner, RIK 2023-09-01, beneficial 2022-05-24, keep both dates
tarmin-eesti-trade (no file yet) | TarMin Eesti Trade OU 11059290 | et/EE | company | inforegister via sorm-data 2026-12-10 | procedural-documents receiver since 2017-10-05, cluster only, no SORM business shown

Added 2026-12-14 19:42 EET (NtechLab/VisionLabs combine):
ntechlab (in ntechlab-visionlabs.md) | LLC NtechLab / FindFace / FindFace Multi | en+ru/RU | company/product | GUR Rostec page + sorm-data 2026-12-13 | INN 7710499161, do NOT merge with VisionLabs/STC/Protei
visionlabs (in ntechlab-visionlabs.md) | VisionLabs LLC / LUNA / VisionLabs B.V. | en+ru/RU+NL | company/product | sorm-data 2026-12-13/14 | INN 7701954054, Dutch founders out 2023-12-27, do NOT merge with NtechLab
mkao-ntkh (no file yet) | IPJSC NTK / MKAO NTKh | en/RU | holding | sorm-data 2026-12-11/13 | NtechLab owner, EU-listed 2026-06-15, Cyprus->Kaliningrad
mws-ai (no file yet) | MWS AI / ex-MTS AI | en/RU | company | TAdviser via sorm-data 2026-12-14 | VisionLabs founder since 2023-12-27, renamed 2025-06-26

Added 2026-12-15 01:42 EET (Comunitat combine):
comunitat-tech-andorra | COMUNITAT DE LA GENERACI EL SEGLE XXI, S.L. / comunitat.tech | ca+en/AD | company | own site read 2026-12-12 + RIK via sorm-data | created 2019 self-published, do NOT merge with Protei Europa / NTC Protei / smartcity.services
smartcity-services (no file yet) | Smart City Andorra / smartcity.services | en+es+ru/AD | project site | read live 2026-12-12 via sorm-data | no legal operator named, one-way link from comunitat.tech
severin-tarasov (no file yet) | Severin Tarasov | en/EE+ES | person, indirect beneficial owner | RIK + ORCID 0000-0001-8457-0614 via sorm-data 2026-12-12 | Digital Immortality link to Comunitat is Theory, do NOT merge person/company
ella-perepechina (no file yet) | Ella Perepechina | en/EE+ES | person, indirect beneficial owner | RIK via sorm-data 2026-12-10 | no corroborating public hit found 2026-12-12

Added 2026-12-15 07:42 EET (EU Spetstekhnika event combine):
eu-sanctions-spetstekhnika-2026-10-12 | Council Implementing Regulation (EU) 2026/2281 + Decision (CFSP) 2026/2279 | en/EU | sanctions instrument | OJ 2026-10-12 via sorm-data | entity 1370 / Kabanov person 2903, MIC formula, SORM not named, do NOT merge with Reg (EU) 2026/1708 trio event
maksim-kabanov (no file yet) | Maksim Vladimirovich Kabanov, EU person No. 2903 | en/RU | person, GD since 2021-12-08 | EU Reg 2026/2281 via sorm-data | do NOT merge with Aleksandr Anatolevich Kabanov, EU person No. 2569 (Radiant-ek)

Added 2026-12-15 13:42 EET (EU trio event combine):
eu-sanctions-citadel-vas-norsi-2026-07-13 | Council Implementing Regulation (EU) 2026/1708 + Decision (CFSP) 2026/1709 | en/EU | sanctions instrument | OJ 2026-07-13 via sorm-data | entities 5/6/7, persons 89/90/91, SORM named, do NOT merge with Reg (EU) 2026/2281 Spetstekhnika event
dmitry-gachko (no file yet) | Dmitry Valerianovich Gachko, EU person 89 | en/RU | person, VAS GD since 2013-01-11 | EU Reg 2026/1708 via sorm-data | ultimate owner per EU vs 30% registry stake, Q39 open
sergey-ovchinnikov (no file yet) | Sergey Ovchinnikov, EU person 90 / OFAC id 41070 | en/RU | person, Norsi-Trans GD since 2006-06-20 | EU+OFAC via sorm-data | DOB conflict EU 5.5.1955 vs OFAC 20 Jan 1980, cite both
mikhail-fomin (no file yet) | Mikhail Mikhailovich Fomin, EU person 91 | en/RU | person, Citadel exec director | EU Reg 2026/1708 via sorm-data | NOT on OFAC/Australia, Ukraine NSDC after EU

Added 2026-12-15 19:42 EET (Andorran shareholder entry event combine):
andorra-shareholder-entry-2023-09-01 | Estonian OÜ shareholder-list register reform 2023-09-01 | et+en/EE | register event/law | Rödl + estonia-company.ee via sorm-data 2026-12-11 | automatic migration date, NOT transfer date, do NOT merge with 2022-05-24 beneficial start

Added 2026-12-16 01:42 EET (VAS Experts combine):
vas-experts | LLC VAS Experts / ООО «ВАС Экспертс» | en+ru/RU | company | EU Reg 2026/1708 entity 5 via sorm-data | INN 7841476577, do NOT merge with Citadel/Nexign/ITGLOBAL.COM/Protei
vas-experts | SKAT DPI / Stingray Service Gateway | en/RU | product/export name | vasexperts.com via sorm-data 2026-12-11/13 | same product line, announced != deployed
itglobalcom (no file yet) | ITGLOBAL.COM / ITG Corporation / IT-Grad group | en+ru/RU | group/distributor | ComNews 2019-04-22 + vasexperts.com Q1 2026 via sorm-data | VAS financing group + current export distributor, do NOT merge with VAS Experts

norsi-trans | Yakhont-UVM, Pantera-14 (products) | en/RU | hardware | sorm-data 2026-12-13 | Elbrus/x86 server-storage line, not separate companies
norsi-trans | Vitok-ROI / Vitok-OSINT (claimed product) | en | OSINT platform claim | MISP galaxy via sorm-data 2026-12-13 | single weak source, no second source found, do not upgrade

Added 2026-12-16 13:42 EET (Bastion combine):
bastion | LLC Bastion / LIMITED LIABILITY COMPANY BASTION / bastion-tech.ru | en+ru/RU | company | OFAC UID 41119 + TAdviser via sorm-data 2026-12-16 | INN 9701115327, do NOT merge with IT Bastion or Bastion Information Security OU (EE 16948250) or Citadel/Garda/IKS/Protei
boris-korolev (no file yet) | Boris Sergeyevich Korolev | en+ru/RU | person, Bastion founder | TAdviser/BBC + Dec 2025 investigation via sorm-data | son of Sergei Korolev (FSB first deputy), do NOT merge father/son; exit claim single mirrored source
garda-group (no file yet) | Garda group / Garda holding | en+ru/RU | holding | TAdviser 2023-08-08 via sorm-data | Garda Technologies+TechArgos+Weblock+Makves+Bastion, do NOT merge group with any member

Added 2026-12-16 19:42 EET (Fetisov combine):
andrey-fetisov | Andrey Alexandrovich Fetisov / Andrey Fetisov | en+ru/RU | person, ex-FSB NTS head from 2010/2011, claimed Bastion adviser since at least 2023 | RU Wikipedia FSB leadership table + PoraValit 2026-04-28 via sorm-data 2026-12-16 | do NOT merge with Andrey Sergeyevich Fetisov (basketball b.1972) or Andrey Anatolyevich Fetisov (ECHR b.1967); adviser claim single-chain, conf:weak
fsb-nts (no file yet) | FSB Scientific-Technical Service / NTS / 3rd Service | en+ru/RU | FSB service | RU Wikipedia + InOltre via sorm-data 2026-12-16 | contains 8th/10th/11th centres per weak source; successor chain in conflict, do not merge service with Bastion/Citadel

Added 2026-12-17 01:42 EET (EU dual-use law combine):
eu-dual-use-reg-2021-821-technical-assistance-gap | Regulation (EU) 2021/821 / EU dual-use recast, Art. 2(9) technical assistance, Art. 5 cyber-surveillance export catch-all, Art. 8 technical-assistance authorisation | en/EU | law/export control | EUR-Lex Arts. 4-9 primary read via sorm-data 2026-12-17 01:00 | do NOT merge with EU sanctions Regs 2026/1708 or 2026/2281, or with EE Strateegilise kauba seadus
strateegilise-kauba-seadus (no file yet) | Strategic Goods Act (EE), revision in force 2025-10-01 | et+en/EE | national law | riigiteataja.ee search extract via sorm-data 2026-12-17 | full act not read, Art. 8(4)/(5)/Art. 9 extensions unestablished

Added 2026-12-17 07:42 EET (Estonia Strategic Goods Act combine):
estonia-strategic-goods-act-section-2-11 | Strateegilise kauba seadus / Strategic Goods Act (EE) §2(11) §4 §6(2) §19(1)(3) §77, Government Regulation No. 171 (22.12.2011) | et+en/EE | law/export control | Riigi Teataja rev. in force 2025-10-01 via sorm-data 2026-12-17 06:00+07:00 | discretionary deeming door, no national cyber-surveillance list, do NOT merge with EU Reg 2021/821 or sanctions Regs 2026/1708/2281; supersedes 01:42 "no file yet / full act unread" line above

Added 2026-12-17 13:42 EET (Anton Pinchuk combine):
anton-pinchuk | Anton Vladimirovich Pinchuk / Anton Pinchuk | en+ru/RU | person, NEOS 6% co-owner since 2022-08-25, reported NTC/STC Protei 28.56%, NTC software co-author 2020-2024 | EGRUL + Rospatent mirror via sorm-data 2026-12-17 08:00+10:00 | do NOT merge with TarMin U202000004 author Anton Pinchuk (identity unproven), Pinchuk A.V. 2005/2006 SORM co-author (initials only), Kazakh boxer Anton Vladimirovich Pinchuk b.1988, or 2018 smart-city co-author
tarmin-eesti-trade (no file yet) | TarMin Eesti Trade OU, utility model U202000004 author Anton Pinchuk | et/EE | company/device | EE Utility Model Gazette 11/2020 via sorm-data 2026-12-17 08:00 | EM plant-pest device filed 2020-01-24, author identity vs Protei Pinchuk unproven, supersedes no earlier line

Added 2026-12-17 19:42 EET (EU 22nd package combine):
eu-22nd-package-2026-12-17 | Regulation (EU) 2026/2846 + Decision (CFSP) 2026/2827/2847 + Regulation (EU) 2026/2828/2829, Belarus 2026/2843/2844/2845 | en/EU | sanctions instruments | OJ primary/mirror via sorm-data 2026-12-17 17:00+18:00 | cluster NOT listed in this package, do NOT merge with Reg (EU) 2026/1708 trio or 2026/2281 Spetstekhnika events
bts-global (no file yet) | BTS Global LLC / Yury Uladzimiravich Serykh | en+ru/BY | company/person | Decision 2026/2844 via sorm-data 2026-12-17 18:00 | ex-KGB/OAC sole owner, Juliet UAV, no cluster link
engineering-team-sd-electro (no file yet) | Engineering Team LLC UNP 193883959 + SD Electro LLC UNP 193271844, Starinovskaya 7 premises 17N Minsk | en/BY | companies, shared premises | Regulation 2026/2845 via sorm-data 2026-12-17 18:00 | shared address Fact, common control unproven, no cluster link

Added 2026-12-18 01:42 EET (TENET combine):
tenet | OOO TENET / ООО «ТЕНЕТ» (Kazan) | ru+en/RU | company, billing software + LTE radio | Habr 555122 + ComNews 2021-05-27 via sorm-data 2026-12-17 | INN 1658042795 identity Likely only, do NOT merge with other Tenet companies, MTS or NTC Protei
tenet | RBS-100 | en/RU | LTE base station product | Habr 555122 + ComNews catalogue via sorm-data 2026-12-17 | Band 3 SDR Rel.8, lab-tested on Protei core, certification outcome not found 2026-12-18

Added 2026-12-18 07:42 EET (VoiceGrid combine):
voicegrid | VoiceGrid Stream/X / VoiceGrid Nation / SpeechPro speaker recognition SDK | en/RU | voice-biometric speaker search for lawful-intercept streams | WikiLeaks Spy Files 2011 leaflet + Computerworld 2012 via sorm-data 2026-12-18 07:00 | vendor STC TsRT SpeechPro, do NOT merge with STC Protei/NTC Protei or with AVIS (successor Likely, lineage unproven)
speech-technology-center (no file yet in this base) | Speech Technology Center / TsRT / SpeechPro | en+ru/RU | company, voice biometrics | Spy Files 2011 + sorm-strengthening 2026-12-15 | do NOT merge with STC Protei (INN 7825483961); personal-circle file outside this base, link do not copy

Added 2026-12-18 13:42 EET (Seligdar Gold combine):
seligdar-gold | AO Zoloto Seligdara / JSC Sakha Seligdar Gold / Seligdar Gold, Aldan, Sakha | en+ru/RU | company, gold miner, MTS pLTE customer on NTC Protei core + MCPTT since 2023 | TAdviser/MTS 2023-04-25 + ComNews map 2026 via sorm-data 2026-12-18 05:00 | civilian pLTE only, no SORM documented, do NOT merge with unnamed Oct 2026 Sakha deposit site or ALROSA Aikhal GOK; parent polymetallic holding Seligdar PJSC, deal-time GD Sergey Tatarinov
alrosa-aikhal-gok (no file yet) | Aikhal GOK, AK ALROSA, Mirninsky ulus, Sakha | ru/RU | diamond plant, reported MTS+Protei pLTE 2022 | ComNews 2023 map card single chain via sorm-data 2026-12-18 05:00 | Reported only, second source open, do NOT merge with Seligdar Gold or unnamed Oct 2026 Sakha site
mts (no file yet) | MTS / Mobile TeleSystems, operator-builder of Seligdar/Aikhal pLTE with NTC Protei core | en+ru/RU | operator/counterparty | TAdviser/MTS 2023-04-25 via sorm-data 2026-12-18 | ordinary big operator: deal-time people only (Oleg Aldoshin quoted 2023), do NOT profile all workers, do NOT merge with NTC Protei

Added 2026-12-18 19:42 EET (ITGLOBAL.COM combine):
itglobalcom | ITGLOBAL.COM group / ITG Corporation / IT-Grad group, Itglobalcom Rus INN 7838413489, ITGLOBAL.COM NL B.V. KvK 72889241 AS208951, ITGLOBAL.COM CORP Claymont, ITGLOBAL.COM DMCC Dubai | en+ru/RU+NL+US+AE | group, VAS financing + export distributor/integrator | ComNews 2019-04-22 + vasexperts.com Q1 2026 + serverspace terms via sorm-data 2026-12-18 | supersedes 2026-12-16 "no file yet" line above; do NOT merge entities into one legal person, or group with VAS Experts/Nexign/Protei; no own SORM product proven
starnet-moldova (no file yet) | StarNet Moldova, SSG-60/80 Complete incl Lawful Interception option 2018 | en/MD | ISP, Stingray integration customer via ITGLOBAL | vasexperts.com + itglobal.com cases via sorm-data 2026-12-18 04:00 | LI option licensed, enabled/used unproven, 2026 platform unknown
noor-albidaya (no file yet) | Noor Albidaya / Noor Al-Bedaya Iraq, BitByte LLC local partner | en/IQ | ISP, Stingray BNG/CGNAT/IPFIX customer via ITGLOBAL | eu.itglobal.com case via sorm-data 2026-12-18 04:00 | case undated circa 2024 Likely, single chain, current use unproven
german-leontyev (no file yet) | German Leontyev / Leontev, CEO ITGLOBAL.COM NL B.V., detained 2026-09-15 | en+ru/NL | person, deal-time management | The Insider 2026-09-22 via sorm-data | spelling variant Likely same person, outcome open, do NOT merge with namesakes

Added 2026-12-19 01:42 EET (Daria Obukhova combine):
daria-obukhova | Daria Obukhova, International Business Development Manager, Protei (Africa exhibitions 2023-2025) | en/MA+ZA | person, deal/exhibition-time | TechAfrica News 2023-06-20/2023-12-06/2025-05-22 via sorm-data 2026-12-18 | patronymic/employer entity unknown, RU form Дарья Обухова zero Protei hit, do NOT merge with film-editor/Yandex/Phuket/Oklahoma namesakes; sanctions form check owed, not proven unlisted

Added 2026-12-19 07:42 EET (Argus-M/Kaisant combine):
argus-m-kaisant | Argus-M Group / OOO Argus-M, EU22 entry 1991 | en+ru/RU | company group | Decision 2026/2827 + cta.ru Balandina via sorm-data 2026-12-19 | INN unknown, do NOT merge with Argus-M namesakes 7713023660/7811340515/7703634525/7710515871, Argus NV/Holding/SFK, or Rosatom Argus-M reactor
argus-m-kaisant | NPO Kaisant / NPO Kaysant / LLC Nauchno Proizvodstvennoe Obyedinenie Kaisant, INN 7733393203 OGRN 1227700641805, EU22 entry 1994, OFAC id 50741 | en+ru/RU | company, group member | OFAC primary via sorm-data 2026-12-19 05:00 | founded 2022-10-07, Stroitelnyi 7A korp.28 pomeshch.224 Moscow 125362 Likely (OFAC 125632 transposition), do NOT merge with KASANT AOOT 7717008912 / OOO KASANT SPb 7842333564
alyona-balandina (no file yet) | Balandina Alyona Yuryevna / Alyona Balandina, Argus-M development director | ru+en/RU | person, deal-time management | cta.ru transcript primary-read via sorm-data 2026-12-19 03:00 | do NOT merge with Olga Vladimirovna Balandina (EU-listed judge) or Elena Yuryevna Balandina; Ivanova Anastasis founder claim EN-only, patronymic unknown

Added 2026-12-19 13:42 EET (Alexey Khitrov combine):
alexey-khitrov | Alexey Khitrov, president SpeechPro (STC US arm, New York) 2009-2015, co-founder/president/CEO ID R&D (founded 2016), CEO still May 2024 after Mitek acquisition 2021 | en/US | person, deal-time upper management | Biometric Update 2014-01 + Nasdaq/Business Wire 2024-05-06 via sorm-data 2026-12-19 13:00 | patronymic unknown, RU form Алексей Хитров unsearched with patronymic, relation to Mikhail Vasilyevich Khitrov unstated Guess only, do NOT merge as son/relative, no personal sanctions listing found by search method 2026-12-19 (not proof)
mikhail-khitrov (no file yet) | Mikhail Vasilyevich Khitrov / Михаил Васильевич Хитров, b.1950, STC founder, ITMO chair | en+ru/RU | person, founder | RU Wikipedia + IFMO 2014 author note via sorm-data 2026-12-19 13:00 | founding-year wobble 1990 vs 1993 unresolved, do NOT merge with Alexey/Julia Khitrova on surname
dmitry-dyrmovsky (no file yet) | Dmitry Viktorovich Dyrmovsky / Дмитрий Викторович Дырмовский, STC general director since 2014, ex-MoD senior researcher 2001-2004 | en+ru/RU | person, upper management | TAdviser + dp.ru 2017-06-04 interview via sorm-data 2026-12-19 13:00 | spelling Dyrmovskiy variant in older entries, same person Likely; no personal sanctions listing found by search method 2026-12-19 (not proof)

Added 2026-12-19 19:42 EET (Afghanistan 4G core event combine):
protei-afghanistan-4g-core-2024 | Protey 4G core Afghanistan 2024, four provinces, up to 10M people, "first export" claim | en/AF+RU | deployment event | AnewZ 2025-06-06 citing Vedomosti + Jamestown/Moscow Times 2025-06-05 via sorm-data 2026-12-19 02:00 | customer operator unnamed, legal entity "Protey" unresolved, no SORM/LI function documented, do NOT merge with 45->47 presence count or with Salaam/Roshan/Etisalat/AWCC/ATOMA as customer
alesya-mamchur (no file yet) | Alesya Mamchur / Алеся Мамчур, Rostelecom strategic development director, ICK Mobile Communications secretary | ru+en/RU | person, customer/state-programme side | ComNews 2025-07-28 primary via sorm-data 2026-12-18 17:00 | NOT a Protei person, patronymic unknown, do NOT merge with Vitaly/Elena Mamchur namesakes

Added 2026-12-20 01:42 EET (Dmitry Markov combine):
dmitry-markov | Dmitry Aleksandrovich Markov / Дмитрий Александрович Марков, b.1978-10-27 Moscow, GM VisionLabs LLC since 2020-01-21 + VL Solutions since 2020-09-02 | en+ru/RU | person, deal-time upper management | TAdviser person page + registry aggregator via sorm-data 2026-12-19 21:00+23:00 | do NOT merge with photographer Dmitry Aleksandrovich Markov b.1982 d.2024, dmitrymarkov.pro developer, or pole-vaulter b.1975; sanctions-form check owed, not proven unlisted; no Protei link
vl-solutions (no file yet) | OOO VL SOLIUSHNS / VL Solutions LLC, INN 9709061627 OGRN 1207700161987, founded 2020-05-06, Moscow Podsosenskii 23 str.5 | en+ru/RU | company, VisionLabs hardware/licence arm (Theory) | registry aggregator via sorm-data 2026-12-19 21:00 | mutual 1% loop with VisionLabs, FSTEC licences 2025-09-18, do NOT merge with Belgian VL Solutions (Asse, stopped 2025-10-21) or VisionLabs LLC
nis-glonass (no file yet) | NIS GLONASS / ERA-GLONASS programme, Markov CEO from 2014-11 succeeding Fedor Barmin | en+ru/RU | state telematics programme/company | TAdviser via sorm-data 2026-12-19 23:00 | lawful-location adjacency only, no SORM link shown, CEO end-date unsourced

Added 2026-12-20 07:42 EET (Clementvale Baltic combine):
clementvale-baltic | Clementvale Baltic OÜ reg 12910090, ex-Balt-forvard OÜ 2015-2018, Baltic Clementvale LTD press form, Bubbletone brand, Estonia pst 5-309b Tallinn, deleted 2024-03-01 | et+en/EE | company, MVNO-flag/blockchain-roaming vehicle, Nexign exclusive partner 2018 via Ventura Digital Solutions | RIK official live-read + ITU primary via sorm-data 2026-12-20 06:00+07:00 | conf:weak second-order via Nexign conf:similar, do NOT merge with Clementvale Ltd Dublin, Clemco Baltic 10201136, Clement OÜ 16188106, Protei Europa OÜ, or Ventura Digital Solutions LLP Mumbai; Whisper Protei-Nexign partner claim unsupported by own references
yury-morozov (no file yet) | Yury/Yuri Morozov, Bubbletone founder/CEO, Clementvale Baltic sole shareholder/board, ex-CountryCom chairman | en+ru/EE+RU | person, deal-time management/owner | RIK + SAMENA/Light Reading via sorm-data 2026-12-20 | do NOT merge with namesakes; Fedor Rozhnov board and Alexandr Simonenko founding board identities open
ventura-digital-solutions (no file yet) | Ventura Digital Solutions, stated Nexign subsidiary, Clementvale contracting counterparty Aug 2018 | en | company | Light Reading/SAMENA release via sorm-data 2026-12-20 06:00 | jurisdiction/registry unresolved, do NOT merge with Ventura Digital Solutions LLP Mumbai

Added 2026-12-20 13:42 EET (Protei–Movitel Cuba event combine):
protei-movitel-cuba-agreement-2024-03 | Protei-Movitel private-network agreement Mar 2024 after Informática 2024 Havana | en+es/CU | deal event | Insikt TA-RU-2025-0107 2025-01-07 via sorm-data 2026-12-20 08:00 | single chain, protei.ru primary not retrieved, no SORM/intercept product named, do NOT upgrade to SORM deployment
movitel-cuba (no file yet) | MoviTel, founded 1996, Grupo GEIC under MINCOM, national trunking/critical-comms operator, Res. 309/2017 + 14/2019 security priority | es/CU | company, state operator | Cubadebate 2026-12-09 + MINCOM resolutions via sorm-data 2026-12-20 08:00 | NOT ETECSA, do not merge; Huawei eLTE modernisation proposed 2017
cn-cepla (no file yet) | CN CEPLA / NK SESLA, National Committee for Economic Cooperation with Latin America, founded 1998, ex-head Alexander Starovoitov d.2021 | es+en | channel organisation | INSS Nov 2022 + Farah Sep 2024 via Insikt, sorm-data 2026-12-20 08:00 | Reported Protei surveillance-product channel ES, tie to Movitel deal unproven

Added 2026-12-20 19:42 EET (T2 Volga voice Protei core event combine):
t2-volga-voice-protei-core-2026-11 | T2 VoLTE/VoWiFi voice migration to Protei packet core, 11 Volga regions, Nov 2026 | ru+en/RU | deployment event | iXBT 2026-11-23 + IT Russia 2026-12-01 via sorm-data 2026-12-20 18:00 | Reported two-chain, T2 primary not retrieved, no SORM/intercept module documented, do NOT upgrade
alexey-dmitriev-t2 (no file yet) | Alexey Dmitriev, T2 deputy DG technical infrastructure 2026, ex technical director c.2025 | ru+en | person, deal-time management | iXBT/IT Russia/T2 own page via sorm-data 2026-12-20 18:00+19:00 | patronymic/DOB/education/appointment not found RU+EN, do NOT merge with namesakes fenced in sorm-data 19:00
basis-bazis-rtk-tsod (no file yet) | Basis / Bazis, Dynamix virtualisation under Protei core, in GK RTK-TsOD Rostelecom data-centre group | ru+en | company, partner layer | ComNews 2026-07-21 + 3DNews/ServerNews tag pages via sorm-data 2026-12-20 18:00+19:00 | INN/owners primary not read, DG Martirosov / tech Sorokin / commercial Ermakov Reported, do NOT merge with other Basis/Bazis firms

Added 2026-12-21 01:42 EET (Silat combine):
silat | Silat Tech / Silat Solutions / Systems and Information-Leading Advance Technology (Silat), silattech.com, King Hussein Business Park Dabouq Amman + 16192 Coastal Highway Lewes DE 19958 | en/JO+US | company, former Protei MENA branch name 2013-2017, now separate-facing DPI/roaming vendor | silattech.com primary + employee CVs via sorm-data 2026-12-20 22:00 | current legal relation to Protei NOT established, do NOT merge with Silatech Qatar, Salasil/Selat Links, Saltus, Specto, or Protei Jordan/NTC Protei/Protei Europa as one legal person
silat | SPECTRE PCEF platform, regulator-blacklist auto-download URL/SNI/CN/IP+PORT, per-subscriber clickstream, 6000+ protocols, 160 Gbit/128M sessions claim | en/JO | DPI/PCEF product | silattech.com/services + PCEF PDFs 2025/02, 2025/09, 2026/04 via sorm-data 2026-12-21 00:00+01:00 | name only on Silat own PDFs, third-party/tender/customer use ei-leitud-selle-moodusega EN+AR+RU, do NOT merge with Spectre CPU vulnerability
eman-diab-sam-jaber (no files yet) | Eman Diab + Sam Jaber, only LinkedIn-listed Silat staff, role ei-leitud EN+AR | en+ar/JO | persons, standing unknown | LinkedIn company page via sorm-data 2026-12-21 00:00 | namesakes fenced in silat.md, do NOT merge; Raed Rumman is Protei Sales Director, NOT Silat staff

Added 2026-12-21 07:42 EET (DATYS combine):
datys-cuba | DATYS / Empresa para el Desarrollo de Aplicaciones de Tecnologia y Sistemas, Havana, 100% Cuban capital, ID products + Cryptographic Systems and Services Division + pattern-recognition AI | es+en/CU | company, NtechLab cooperation partner | ntechlab.com own-site announcement (undated, read 2026-12-21) + cuba.cu/RCCI/cubadigital.ai ES sources via sorm-data 2026-12-21 05:00 | conf:similar second-order via NtechLab, agreement date/deployment/product unnamed, GAESA link NOT documented (Guess only), do NOT merge with ETECSA, Movitel or NtechLab
robert-mustelier-martin (no file yet) | Robert Mustelier Martin, DATYS director general | es/CU | person, deal-time management | ES sources via sorm-data 2026-12-21 05:00 | patronymic/DOB/tenure not in material read, do NOT merge with namesakes

Added 2026-12-21 13:42 EET (GVG combine):
global-voice-group-gvg | GVG / Global Voice Group SA (Seychelles, Trident Chambers PO Box 1388 Victoria Mahe) / GVG Holdings Group II Limited (BVI, 2008) / KelniGVG Ghana brand form, founded 1998 Haiti -> Seychelles+Cape Town 2005 | en/HT+SC+ZA+GH+LS+ZW | company, government traffic-monitoring vendor | Intelwatch 2026-12-21 primary + Commsrisk via sorm-data 2026-12-21 13:00 | conf:similar template only, NO Protei link found EN+RU, do NOT merge with Global Voices media, Kelni Ltd, Transactly Limited, or Protei cluster; LinkedIn Spanish/1995-Ghana self-descriptions contradict chain, keep labelled
laurent-lamothe (no file yet) | Laurent Lamothe, GVG co-founder 1998, Haiti PM 2012-2014, claimed exit 2011, Pandora Papers BVI beneficial owner after, CA sanctioned 2022 US designated 2023, denies wrongdoing | en/HT | person, founder/owner deal-time | ICIJ via Intelwatch+Commsrisk via sorm-data 2026-12-21 13:00 | do NOT merge with namesakes; Susana Hiernaux = GVG global sales director (Lesotho Times 2025), no file

Added 2026-12-21 19:42 EET (SearchInform combine):
searchinform | SearchInform / Serchinform OOO Moscow 2015 / ex-SoftInform 1995 / SEARCHINFORM LIMITED UK 07207261 2010-2016 dissolved | en+ru/RU+GB | company, DLP/insider-monitoring vendor | own partners page + Companies House primary via sorm-data 2026-12-21 18:00 | conf:similar contrast template only, NO Protei link found RU, FSB licence + OFAC/EU primary unproven, do NOT merge with partners CYBERIX/Hafs/CIPS/Metrix/Aspire Tech
lev-leo-matveev (no file yet) | Lev Matveev founder 88% Oct 2026 / Leo Matveev UK first director 2010 b.Oct 1969 Belarusian | en+ru/RU+GB | person, founder/owner deal-time | TAdviser Reported + Companies House Fact via sorm-data 2026-12-21 18:00 | Lev/Leo same-person Likely not separately proven, do NOT merge with namesakes; Sergey Ozhegov CEO 7.75% no file

Added 2026-12-22 01:42 EET (Alexander Anatolyevich Ivanov combine):
alexander-anatolyevich-ivanov | Alexander Anatolyevich Ivanov / Александр Анатольевич Иванов, b.1940-05-15 Moscow d.2024-10-25, Citadel group president 2016-2022, MFI Soft president from 2007 | en+ru/RU | person, deal-time upper management | TASS/Kommersant/AiF obituaries via RU Wikipedia primary-read via sorm-data 2026-12-22 01:00 | NOT ex-head of Rossvyaz (1999 State Committee for Telecommunications - correction), do NOT merge with Alexander Alexandrovich Ivanov b.1960 sanctioned, Alexander Nikolaevich Ivanov b.1961 Roscosmos, or Viktor/Sergei Ivanov; no Protei link
sergey-efremov-eduard-ostroum-skobelev (no files yet) | Sergey Efremov (claimed ex-head FSB Center for Special Technology) + Eduard Ostroum-Skobelev (claimed Hero of Russia, ex-MegaFon board, VP MFI Soft), Citadel presidium names | ru+en/RU | persons, standing unproven | TAdviser Citadel GK page read 2026-12-11 via sorm-data 2026-12-22 01:00 | exact RU+EN search negative 2026-12-22 ei-leitud-selle-moodusega, single-source unupgraded, do NOT merge with Sergey Viktorovich Efremov 1973-2025 or Sergey Efimov

Added 2026-12-22 07:42 EET (Viktor Shlyapobersky combine):
viktor-shlyapobersky | Viktor Shlyapobersky / V.E. Shlyapobersky, head of SORM certification-testing laboratory, Leningrad branch FGUP TsNIIS (2013), co-author SORM Interfaces handbook 2006 ISBN 5-9775-0002-5 | en+ru/RU | person, state certification seat | Agentura/Citizen Lab/Privacy International 2013-02-22 RU mirror via sorm-data 2026-12-22 06:00 | identity initials-to-full-name Likely-strong not Fact, patronymic ei-leitud, RU full-name spelling not primary-read, no Protei product certification documented, do NOT merge with Kryukov Yu.S./Khegay I.P./Zarubin A.A./Beznosikov A.V. (all still initials-only)
kryukov-khegay (no files yet) | Kryukov Yu.S. + Khegay I.P., 2006 SORM Interfaces co-authors | ru/RU | persons, standing unproven | RU Wikipedia bibliography via sorm-data 2026-12-14 + 2026-12-22 06:00 | exact RU+EN search negative ei-leitud-selle-moodusega, do NOT merge Khegay I.P. with Alexander Khegay (Cross Technologies) or Kryukov with Kryukova/Krukov namesakes
vasily-elagin (no file yet) | Vasily Sergeevich Elagin, SPbGUT docent, Goldstein postgraduate, dissertation operative interception defence scheduled 2011, leading organisation OOO NTC Seventest | ru/RU | person, academic circle | dissercat abstract + NIITS document via sorm-data 2026-12-14 + 2026-12-22 06:00 | no Elagin-Protei employment link ei-leitud RU, do NOT merge with namesakes


Added 2026-12-22 13:42 EET (Alexander Khanin combine):
alexander-khanin | Alexander Khanin, VisionLabs co-founder/CEO, MTS VP AI Oct 2020, Polynome Dubai founder/director from Mar 2023 Reported | en+ru/RU+AE | person, deal-time upper management | SEC 6-K 2020-10-23 + Gulf Business/LinkedIn/Crunchbase via sorm-data 2026-12-22 11:00 | patronymic/DOB not in material read, do NOT merge with Alexander Kovalev third-founder claim or David Hess Tracxn version; sanctions consolidated-list check owed, no Protei link
polynome (no file yet) | Polynome / Intelligent Machines Consultancies L.L.C., Dubai Sheikh Rashid Tower DWTC, agentic vision+voice AI over existing cameras, Mastercard Lighthouse UAE 2026 | en/AE | company, similar-tech candidate | LinkedIn+Crunchbase+Gulf Business 2026 via sorm-data 2026-12-22 11:00 | NO corporate link to VisionLabs/MTS documented, people link via Khanin only, do NOT merge with VisionLabs
ivan-laptev (no file yet) | Ivan Laptev, VisionLabs co-founder, MBZUAI Associate Dean for Research + Professor of Computer Vision Abu Dhabi, on leave INRIA Paris, ORCID 0000-0001-7072-3325 | en/AE+FR | person, deal-time founder | MBZUAI primary + ORCID via sorm-data 2026-12-22 11:00 | ORCID still claims VisionLabs head of research, date unproven, do NOT merge with namesakes

Added 2026-12-22 19:42 EET (ALOE Systems combine):
aloe-systems | ALOE Systems Inc. / MERA Systems (pre-Aug 2010), Markham/Toronto Ontario L3R9X7, MVTS II/Pro softswitch, NetBeholder intercept product Reported | en/CA | company, Citadel/MFI Soft foreign door 2010-13 | own press 2010-11 + Access Now 2013 + Topwar/Wired chain via sorm-data 2026-12-22 14:00 | conf:medium, ownership by MFI/Citadel NOT primary-proven, EN silence after ~2011 not proof of closure, CEPA country list NOT SORM deployments (Insikt fence), do NOT merge with MERA services arm (Orion) or RSCom
konstantin-nikashov (no file yet) | Konstantin Nikashov, MERA Systems CEO 2005-2010, ALOE CEO Oct 2010-Mar 2011, Likely-strong MERA co-founder/Orion adviser 2019 | en/CA | person, deal-time upper management | own press + Orion release via sorm-data 2026-12-22 16:00 | ICIJ Pandora officer same name Guess/unproven, do NOT merge on name alone, no wrongdoing implied
vitaly-potapov (no file yet) | Vitaly Potapov, ALOE regional sales director USA & Canada 2011, NetBeholder sales face; Likely RSCom Ltd Aurora Ontario CEO/managing director | en/CA | person, deal-time sales face | own press 2011 + FCC/FTC/AG letters 2020-25 via sorm-data 2026-12-22 16:00 | identity bridge Likely 70-85% not Fact, robocall wording suspected/alleged not adjudicated, NO RSCom-MFI/Citadel corporate link found
