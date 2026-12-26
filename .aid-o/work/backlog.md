# Backlog

Jediný živý seznam toho, co v AID zbývá. Tvar hlídá `aid-backlog-check.py`, popis je v dovednosti memory, oddíl Backlog.
Hotové starší než 90 dní jsou vedle v `backlog-archiv.md`.

- Převedeno 26. 12. 2026. Úplné původní texty včetně záznamů kurátora jsou v gitu, naposledy v commitu ad567ad7.
- U každé otevřené položky je dole, co se 26. 12. 2026 ověřilo. Vyřazené mají u sebe důvod a toto datum, ne den opravy.
- Priorita převedená z původní: high = vysoká, medium = střední, low a „nespěchá“ = nízká.
- Čísla IMP-720 až IMP-733 dostaly položky, jejichž staré číslo patřilo dvěma věcem nebo žádné nemělo.
- Starší seznam `docs/plans/2026-06-29-BACKLOG.md` převedený není a některá čísla používá pro jiné věci.
- Nové číslo dává `aid-fsm.sh alloc imp-id`.

## Chci přidat

### IMP-703 Vyzkoušet studio na úplně novém webu
- pro: majitel
- priorita: vysoká
- zapsáno: 2026-10-17, majitel
- stav: čeká

Dosud vznikl jen přestavěný starý web. Celý postup od struktury po vzhled má projít nový projekt a výsledek posoudit někdo, kdo ho nezná.

#### Pro agenty
- Oblast: skills/ui-design (P113 krok 11) · druh: feature · původní priorita: high · zdroj: PM 17. 10. 2026 (vydat a dál)
**Ověření studia od nuly** (pilotní web 17. 10.: web byl přestavěný starý, ne nový): projít místa od struktury přes vzhled postupem studia na novém webu, hotový web a audit naslepo; nejlépe na novém projektu.

Ověřeno 26. 12. 2026: záznam o takovém běhu v repu není.

### IMP-694 Studio připraví i bezpečné nastavení hostingu
- pro: majitel
- priorita: střední
- zapsáno: 2026-10-13, majitel
- stav: odloženo: rozhodnutí majitele z 13. 10. 2026

Studio by k webu vyrobilo a ověřilo i nastavení hostingu: bezpečnostní hlavičky, přesměrování a stránku pro chybějící adresu.

#### Pro agenty
- Oblast: scripts/aid-ui-preview.py, scripts/aid-ui-verify.sh, skills/ui-design/steps/6-build.md · druh: feature · původní priorita: medium · zdroj: PM 13. 10. 2026 (2: neřešíme nyní, backlog); PM 14. 10.: nesmí se zapomenout, P113
**Konfigurace hostingu jako práce studia (/aid-ui).** Technik (kritik P113a) v kole 1 pilotní web dal „bezpečnost a spuštění“ 5: bezpečnostní hlavičky, přesměrování, 404, zákaz citlivých souborů nejdou ověřit. Plugin by je vyráběl jako soubor pro hosting (_headers/.htaccess podle hostingu), náhled by ho používal, brána otestovala a technik viděl v `overenie.json`; zbude jen doména a HTTPS (přístup klienta). Effort M (2–3 h).

Ověřeno 26. 12. 2026: soubor pro hosting plugin nevyrábí.

### IMP-698 Studio sloučí příbuzné otázky do jedné
- pro: majitel
- priorita: střední
- zapsáno: 2026-10-14, agent
- stav: čeká

Schválení stránek už přichází najednou. Fakta, plán obsahu a změny pro vyhledávače se pořád ptají po jedné.

#### Pro agenty
- Oblast: lib/aid-ui-studio/server.py, scripts/aid-ui-state.sh · druh: feature · původní priorita: medium · zdroj: P113a bod 8, revize Codexu 14. 10. 2026 (P113)
**Milníky i pro další druhy otázek /aid-ui** (fakta 8×, plán obsahu 7×, SEO 8× opakování na pilotní web): P113a bod 8 slučuje jen schválení stránek a výjimky. Sloučit související fakta, položky plánu obsahu a změny SEO do jedné otázky s položkami.

Ověřeno 26. 12. 2026: `ITEM_KINDS` v `server.py:579` zná jen dva druhy.

### IMP-716 AID čte a doplňuje společnou paměť
- pro: majitel
- priorita: střední
- zapsáno: 2026-11-30, majitel
- stav: čeká

Na začátku plánu si najde dřívější rozhodnutí a na konci uloží nová. Mimo AID už to tak funguje.

#### Pro agenty
**AID čte a zapisuje sdílenou paměť agentů** (PM 30. 11. 2026, ekosystém B-291; mimo AID platí od 29. 11. v „Vývoj mimo AID"). `/aid-plan` (brainstorm i plán) na začátku 1-3× `vulcan-find` k projektu a tématu (dřívější rozhodnutí PM, preference, pasti) a nález ověří ve zdroji; uzávěr plánu zapíše rozhodnutí PM s důvodem a poučení, která nejsou v plánu, CHANGELOGu ani gitu (`vulcan-store`, zastaralé `vulcan-replace`, `metadata.project` + `source`), průběh práce ne. Ověřit, zda instrukce a nástroje paměti dostávají i podagenti (implementer, reviewer) a jak se AID dostane k paměti mimo eco-dev (služba jen na `<adresa>`, jinak přes veřejnou bránu). Pravidla: `/ecosystem/specs/agent-memory-standard` § 6. Priorita střední.

Ověřeno 26. 12. 2026: příkazy AID paměť nevolají.

### IMP-678 Ve studiu vybrat víc vzorových webů naráz
- pro: majitel
- priorita: nízká
- zapsáno: 2026-09-28, agent
- stav: čeká

Mezi navrženými vzory jde dnes vybrat jen jeden, původně jsi chtěl vybírat až tři.

#### Pro agenty
**/aid-ui studio: u vzorových webů jde vybrat jen jeden.** P103 EPIC 2 (2026-09-28): studio přijímá u otázky jednu volbu (`choose` = jedno id karty), takže krok 4 skillu říká „PM vybere vzor“ místo 1–3. Původní zadání PM: agent najde ~6 vzorů, PM vybírá. Doplnit vícenásobný výběr (odpověď `choose` se seznamem id, cíl otázky beze změny), až to PM bude chtít. Nespěchá.

Ověřeno 26. 12. 2026: server přijímá jedno id karty; krok 4 na řádku 15 mluví o 1-3 vzorech, na řádku 47 o jednom.

### IMP-680 Vývoj obrazovek i přes druhého dodavatele modelů
- pro: majitel
- priorita: nízká
- zapsáno: 2026-09-30, majitel
- stav: odloženo: až bude překročený práh kvality

Obrazovky dnes programuje jen Claude. Cesta pro model od jiného dodavatele neexistuje a má smysl, až současný přestane stačit.

#### Pro agenty
**Implementer přes Codex a Astra (OpenAI) pro roli frontend.** PM 30. 9. 2026: návrh UI vždy Fable low v session; vývoj UI podle plánu Sonnet „ale musí fungovat“ (práh v `docs/plans/P107-model-measurement.md`). Astra by chtěl cestu implementer→Codex (dispatch, kontrakt, návrat souborů, commit), která neexistuje; samostatný plán, až bude důvod (práh překročen). Nespěchá.

Ověřeno 26. 12. 2026: cesta implementer přes Codex v kódu není.

### IMP-705 U čekání ukázat, kolik času zbývá
- pro: majitel
- priorita: nízká
- zapsáno: 2026-10-22, majitel
- stav: čeká

Při práci na pozadí vidíš, na co se čeká a jak dlouho, ale ne kolik ještě zbývá.

#### Pro agenty
- Oblast: skills/pipeline.md (AID-WAIT), scripts/aid-job.sh · druh: improvement · původní priorita: low · zdroj: PM 22. 10. 2026
**Odhad konce u čekání na pozadí** (PM 22. 10. 2026, varianta B k modu aid-progress 0.7.0): mod ukazuje, na co se čeká a jak dlouho, ale ne kolik zbývá. Agent ať píše k `AID-WAIT:` odhad (`AID-WAIT: brány uzávěru P110 (~15 min)`) a `aid-job.sh run` ať dostává vyplněný `label` a obvyklou délku `expect_p95` (dnes prázdné, ověřeno na úlohách ACTA 21. 10.). Mod pak ukáže pruh a „zbývá“.

Ověřeno 26. 12. 2026: odhad v pravidlech `AID-WAIT` není.

### IMP-640 Pokračovat samo, jakmile se obnoví limit účtu
- pro: majitel
- priorita: nevím
- zapsáno: 2026-09-23, agent
- stav: čeká

Když dojde limit účtu, práce stojí, dokud nenapíšeš „pokračuj“. Měla by se po obnovení rozběhnout sama.

#### Pro agenty
**Pokračování po resetu limitu účtu.** Měření P098: limity účtu sebraly 11-26 h na plán (P097 3×, P007 5×, P006 2×); agent pak čeká na PM „pokračuj“. Zjistit, zda Claude Code umí po resetu pokračovat sám (plánované probuzení, /loop), a když ano, zapojit do auto-režimu.

Ověřeno 26. 12. 2026: v kódu nic takového není.

### IMP-667 Karta řekne, že kontrolu dělal náhradní model
- pro: majitel
- priorita: nevím
- zapsáno: 2026-09-24, agent
- stav: čeká

Když druhý model není dostupný a zastoupí ho jiný, dozvíš se to jen v souhrnu, ne na kartě s rozhodnutím.

#### Pro agenty
**Karta PM neřekne lidsky, že Codex nahradil Claude.** Souhrn má „codex→claude N×", karta ne (P101: druhý poskytovatel chyběl celý konec plánu). Triáž 24. 9. III doplněk.

Ověřeno 26. 12. 2026: údaj je jen v `aid-review-summary.sh:116`.

### IMP-672 Plán předem řekne, co bude měřitelně lepší
- pro: majitel
- priorita: nevím
- zapsáno: 2026-09-25, majitel
- stav: čeká

Každý plán by měl oddíl s dnešním stavem v číslech a s tím, jak se přínos po dodání ověří. Zbývá rozhodnout, zda povinně u všech.

#### Pro agenty
**Přínos plánu dokázat už při brainstormingu (/aid-plan).** PM 25. 9. 2026: u každé opravy chce vědět, co bude měřitelně lepší, a mít důkaz, že tomu tak opravdu bude. Dnes se to dělá ručně až po roztřídění (zpětná simulace pravidla na skutečných datech, počty výskytů z evidence). Návrh k rozhodnutí: brainstorming a plán mají povinný oddíl „Co bude měřitelně lepší" s výchozím měřením z dat (kolikrát se to stalo, co to stálo) a s tím, čím se přínos po dodání ověří; kontrola plánu (CP1) ho posuzuje jako ostatní oddíly. Otázka pro PM: povinné u všech plánů, nebo jen u oprav/procesních změn?

Ověřeno 26. 12. 2026: oddíl v šabloně plánu není.

### IMP-683 Na začátku studia seznam, co se dodá
- pro: majitel
- priorita: nevím
- zapsáno: 2026-10-04, majitel
- stav: čeká

Studio by po úvodní analýze navrhlo, co se u projektu vyplatí dodat a proč. Seznam upravíš a zbytek práce se jím řídí.

#### Pro agenty
**/aid-ui: úvodní checklist dodávky podle projektu (PM 4. 10. 2026, další plán po P108).** Na začátku /aid-ui po úvodní analýze AI navrhne, co je u konkrétního webu nebo aplikace vhodné dodat (web, značka, SEO a AI, design standard, texty, tiskoviny a dokumenty, marketing…, s důvodem u každé položky) a uživatel seznam ve studiu upraví; zbytek běhu a stránka pro zákazníka se řídí schváleným seznamem. Dnes se rozsah odvozuje z voleb kroku 0 a varianty bez jednoho přehledu. Navazuje na P108 a plán tiskovin (rozšířená sada značky).

Ověřeno 26. 12. 2026: v kroku 0 seznam není.

### IMP-684 Každá otázka studia nabídne tři odpovědi
- pro: majitel
- priorita: nevím
- zapsáno: 2026-10-04, majitel
- stav: čeká

Místo prázdného pole dostaneš tři návrhy s doporučením a možnost napsat vlastní. Dnes to platí jen u otázek na fakta.

#### Pro agenty
**/aid-ui: každá otázka = 3 návrhy odpovědí + doporučení + vlastní (PM 4. 10. 2026, pilot P108 pilotní web).** Kdykoli uživatel v /aid-ui něco zadává, dostane otázku se třemi navrženými odpověďmi (karty `choose`), první doporučená, vlastní odpověď přes „Chci to jinak"; žádné otevřené otázky ani formuláře `soubor@sha`. Dnes je to jen pokyn a v pilotu ručně; vynutit v kroku (pravidlo MUST) i ve studiu (otázka bez 3 karet u druhů, kde PM zadává, se odmítne), karta umí označit odhad. Patří do dokončení P108.

Ověřeno 26. 12. 2026: server vynucuje tři karty jen u druhu `facts`.

### IMP-686 Přestavba textů webu nekopíruje starou kostru
- pro: majitel
- priorita: nevím
- zapsáno: nevím, agent
- stav: čeká

Nové texty dnes mohou kopírovat pořadí a délku těch starých. Studio má texty stránky naplánovat znovu a vzhled nechat.

#### Pro agenty
**/aid-ui: přestavba textů nesmí kopírovat starou kostru (pilot P108 pilotní web).** Agent psal nové texty do klíčů, pořadí a délek starého webu a výsledek byl stejný web jinými slovy; krok 3 (plán obsahu podle rámců cro a copy-frameworks) se při přestavbě textů musí udělat znovu a stavba stránky se smí změnit, vzhled (tokeny, písmo, prvky) zůstane. Prodejní text potřebuje důkazy a slova zákazníků - bez nich se ptát (IMP-684), ne psát popis.

Ověřeno 26. 12. 2026: pravidlo v krocích studia nenalezeno, chování neověřeno.

### IMP-283 Výběr cílených testů podle nastavení projektu
- pro: agenti
- priorita: střední
- zapsáno: 2026-08-29, majitel
- stav: odloženo: až to některý projekt bude potřebovat

Mimo tento repozitář výběr cílených testů nepracuje.

#### Pro agenty
- Oblast: scripts/aid-select-tests.sh, defaults/test-audit.yaml · druh: feature · původní priorita: medium · zdroj: PM 2026-08-29 (agents aid-plugin-issues #9)
**Produkční povrch projektu pro `targeted_tests` z konfigurace** (agents #9, 9B). Selektor zná jen `scripts/` a `defaults/` pluginu; mimo plugin je od v2.95.8 neaktivní (skip). Aby brána v konzumentském repu něco vybírala, potřebuje mapu cesta→testy z projektu (kandidát: `test-audit.yaml` / katalog). Effort M.

Ověřeno 26. 12. 2026: odloženo už ve zdroji.

### IMP-230 Zapsat past při filtrování nastavení
- pro: agenti
- priorita: nízká
- zapsáno: 2026-07-12, agent
- stav: čeká

Stejný omyl v zápisu filtru už opakovaně zdržel agenty.

#### Pro agenty
- Oblast: yq-usage convention (no single canonical home yet — candidate: skills/ or a scripts/lib/ header comment) · druh: documentation · původní priorita: low · zdroj: implementer (E-061-3_6 step_2_backend, output.md improvement_notes)
**yq v4 (mikefarah) rejects jq's `any(condition)` filter form used inline (`yq -e '[...] | any(...)'` → "bad expression, please check expression syntax") even though yq's docs suggest jq-like syntax; the established working pattern in this codebase (`aid-run-gates.sh`'s own `profile_defined_keys_json` line, now also `aid-select-tests.sh`'s Step 2 gate-registration test) is `yq -o=json '<path>' | jq '...'`.** Rediscovered independently by the Step 2 implementer this run — the same gotcha has evidently been hit and worked around more than once without ever being written down anywhere durable. Fix: add a one-line note to whichever convention doc/skill covers bash scripting patterns for this plugin (or a header comment in `scripts/lib/common.sh` if no such doc exists yet) so the next author doesn't rediscover it the hard way. Effort S.

Ověřeno 26. 12. 2026: poznámka v dokumentaci není.

### IMP-675 Nastavení revizí v projektu jen jako rozdíly
- pro: agenti
- priorita: nízká
- zapsáno: 2026-09-27, agent
- stav: čeká

Projekt dnes kopíruje celý blok a ten pak zastará.

#### Pro agenty
**Projektové nastavení revizí jen jako rozdíly proti pluginu.** Dnes projekt, který chce změnit jednu roli, musí zkopírovat celý blok a ten pak zamrzne (agents 21.–27. 9.: kopie z 2.101.3 kvůli jedné roli, minula 2.104.0 i 2.109.0; smazáno PM 27. 9.). Návrh: loader přepíše jen uvedené role/klíče, /aid-init upozorní na úplnou kopii. Nespěchá: od 2.104.0 pokrývá hlavní důvod (nedostupný/nevalidní Codex) automatický zástup, jiný projekt kopii nemá.

Ověřeno 26. 12. 2026: `aid-review-config.sh` čte celý blok.

### IMP-687 Oprava na konci plánu bez celého kola znovu
- pro: agenti
- priorita: nízká
- zapsáno: 2026-10-01, agent
- stav: odloženo: až data ukážou obvyklý počet pokusů

Každá malá oprava dnes spustí celý závěr znovu.

#### Pro agenty
**Oprava na konci plánu bez nového zmrazení kandidáta.** Zápis agents 1. 10. 2026 bod 4: každá oprava po CP7 = `freeze → gates → produce → kolo` znovu (~8 min bran na pokus; P010 devět pokusů). Návrh: oprava, která se nedotkla rozsahu, běží jako delta nad týmž kandidátem bez nového zmrazení. Velká změna v `aid-plan-fsm.sh`; rozhodnout, až data z `closing` (2.114.0) ukážou, kolik pokusů je typických. Nespěchá.

Ověřeno 26. 12. 2026: cesta v `aid-plan-fsm.sh` není.

### IMP-620 Závěrečná kontrola se ptá na sílu nových testů
- pro: agenti
- priorita: nevím
- zapsáno: 2026-09-20, agent
- stav: čeká

Revizoři nenašli test, který svou vadu nechytí. První pokus s otázkou nepomohl.

#### Pro agenty
**Čtení celého plánu se neptá, jak silný je nový test.** Akceptační běh P096 (`docs/plans/P096-acceptance-run.md`): ze zkoušených osmi nálezů auditora nové role nenašly jediný typ — „nová obrana má díru" (jiný projekt P101, hlídač izolace testů nehlídá transakční bublinu a nevidí `conftest.py`). Role se ptají na sliby, tvrzení a celek. Návrh: jedna otázka pro `final_generalist` („co nový test nebo hlídač z toho, proti čemu vznikl, NEchytí?"). Ověřit na stejném vzorku, než se přidá. **Pokus 20. 9. 2026 (po vydání 2.101.0): otázka v tomto znění přidána roli `final_generalist` a přečtena Sonnetem nad stejným kandidátem (148 tis. tokenů) — díru nenašla, nález žádný; otázka vrácena.** Další pokus má zkusit jiný tvar: samostatnou roli nebo otázku u `final_criteria`, která nové testy čte proti incidentu jmenovanému v plánu, ne obecnou otázku generalistovi.

Ověřeno 26. 12. 2026: otázka v rolích není.

### IMP-630 Služby spouštěné k branám
- pro: agenti
- priorita: nevím
- zapsáno: 2026-09-23, agent
- stav: odloženo: až o to požádá některý projekt

Vrstva odešla, protože ji žádný projekt nepoužíval.

#### Pro agenty
**Projekt, který bude chtít zpět `services:`.** Odložené měřením P097 kroku 1 (`scripts/tests/fixtures/gates/gates-baseline.json`): žádný projekt službu nedeklaroval, proto celá vrstva služeb odešla (kroky 6 a 9). Pokud ji některý projekt bude potřebovat, je to nový malý plán z historie (P076 v `CHANGELOG-archive.md`, knihovna v gitu před P097 krokem 9), ne oživení mazaného kódu. Nic nehrozí, dokud o to nikdo nepožádá.

Ověřeno 26. 12. 2026: nikdo si o ni neřekl.

### IMP-642 Rozhodnout, zda má plán nést hotový kód
- pro: agenti
- priorita: nevím
- zapsáno: 2026-09-02, agent
- stav: čeká

Čím víc vloženého kódu, tím delší revize plánu.

#### Pro agenty
**Plány s vloženým nespuštěným kódem (P092).** Vynecháno z P098: plocha revize roste s vloženým kódem, ne s rozhodnutími (ACTA 2. 9., odloženo). Rozhodnout, co po plánech chceme (kontrakt vs. spuštěný kód).

Ověřeno 26. 12. 2026: rozhodnutí v dokumentaci není.

### IMP-643 Sebezlepšování AID a paměť
- pro: agenti
- priorita: nevím
- zapsáno: 2026-09-23, agent
- stav: čeká

Zbytek dřívějšího plánu rozvoje.

#### Pro agenty
**Přestavba Brainu a sebezlepšování AID (roadmap D1/D2).** Vynecháno z P098; zdroj `docs/plans/AID-cleanup-roadmap.md` oddíl D.

Ověřeno 26. 12. 2026: nepostaveno; část o paměti převzalo IMP-716.

### IMP-644 Označit v plánu kroky, které smí udělat jen člověk
- pro: agenti
- priorita: nevím
- zapsáno: 2026-09-23, agent
- stav: čeká

Agent by nečekal uprostřed běhu na zásah s tajnými údaji.

#### Pro agenty
**Nasazovací kroky s tajnými údaji.** Měření P007: část z 34 zastavení byly kroky na hostech, které smí udělat jen PM (tajemství v .env). Vynecháno z P098; zvážit, jak je v plánu označit dopředu, aby agent nečekal uprostřed běhu.

Ověřeno 26. 12. 2026: značka v pravidlech plánu není.

### IMP-662 Závazek přenesený z kroku do dalšího kroku
- pro: agenti
- priorita: nevím
- zapsáno: 2026-09-24, agent
- stav: čeká

Když krok dočasně vypne kontrolu, nic nehlídá, že ji další vrátí.

#### Pro agenty
**Závazek z kroku do kroku.** agents P008 #11: krok dočasně vyjme kontrolu, další ji musí vrátit, nic to nenese. Nová funkce, samostatný plán. Triáž 24. 9. #21.

Ověřeno 26. 12. 2026: v kódu nic takového není.

### IMP-674 Zapisovat verzi AID do záznamu běhu
- pro: agenti
- priorita: nevím
- zapsáno: 2026-09-27, majitel
- stav: čeká

Zpětně nejde poznat, s jakou verzí běh pracoval.

#### Pro agenty
**Zapisovat verzi pluginu (skriptů) do záznamu každého běhu.** PM 27. 9. 2026 (2A): od zapnutí automatické aktualizace katalogu `claude-aid-o` může dlouhý běh dostat nové skripty ke starým pokynům; dnes to nejde zpětně poznat, protože timeline verzi neukládá. Jeden řádek do události startu běhu (a kroku), přibalit k nejbližšímu vydání. Až bude data, rozhodnout, zda je potřeba víc (ČEKÁ NA DŮKAZ).

Ověřeno 26. 12. 2026: `aid-fsm.sh` ani `aid-plan-fsm.sh` verzi nezapisují.

### IMP-679 Zkrátit zadání revizorů podle dat
- pro: agenti
- priorita: nevím
- zapsáno: 2026-09-30, agent
- stav: odloženo: až budou data z prvních plánů

Části zadání, které nikdo necituje, jsou kandidáti na vyškrtnutí.

#### Pro agenty
**Škrty v promptech revizorů — až nad daty inventury.** P107 (30. 9. 2026): `aid-prompt-inventory.sh` a zpráva `docs/plans/prompt-inventory-2026-10.md` říkají za každou roli, kolik řádků má který oddíl promptu a kolik nálezů ho cituje; oddíly, které nikdo necituje (Rules, Severity, Output, Your role, Standards, „confirmation round“ u všech rolí), jsou kandidáti. Rozhodnout s PM po prvních plánech na 2.112.0, kde je i `critic-response.md`; nic se neškrtá bez čísel. ČEKÁ NA DŮKAZ.

Ověřeno 26. 12. 2026: čeká na měření.

### IMP-689 Potvrzovací kolo bez celého rozdílu
- pro: agenti
- priorita: nevím
- zapsáno: 2026-10-01, agent
- stav: odloženo: až budou data z přehledu zadání

Revizor čte tisíce řádků, aby potvrdil jednu opravu.

#### Pro agenty
**Potvrzovací kolo bez celého `diff.patch`.** Agents 1. 10. 2026: u kroku 12 dostal revizor 3216 řádků, aby potvrdil jednu opravu; paket už nese otevřené nálezy + `fix.patch`, ale za nimi jde celý diff. Rozhodnout nad inventurou promptů (IMP-679): kolik nálezů potvrzovacích kol cituje diff mimo `fix.patch`. ČEKÁ NA DŮKAZ.

Ověřeno 26. 12. 2026: celý rozdíl je v paketu dál.

## K opravě

### IMP-692 Agent by dokázal podvrhnout tvoje rozhodnutí
- pro: majitel
- priorita: vysoká
- zapsáno: nevím, agent
- stav: čeká

Rozhodnutí na kartě se pozná podle času souboru a ten jde změnit. Karta má být svázaná s tvou skutečnou odpovědí.

#### Pro agenty
- Oblast: scripts/lib/aid-decision-card.sh (`aid_pm_card_check`, `_pm_replied_after`) · druh: bug · původní priorita: high · zdroj: P110 bezpečnostní revize zúžení (nález 6)
**Kartu PM jde padělat**: stačí soubor citující bod a jakýkoli prompt PM po jeho mtime (`touch -d` posune mtime do minulosti); `dispute --pm accepted` i `--defer-criterion` pak projdou. Starší než P110 (dispute od P094), P110 zúžilo revize, takže váha roste. Oprava: kartu svázat se záznamem hooku (otisk karty při zobrazení PM, odpověď s jejím ID) místo mtime. Do té doby uzávěr vidí nálezy zamítnuté PM (`dismissed_by_pm`, 2.116.0).

Ověřeno 26. 12. 2026: vazba na záznam hooku v kódu není.

### IMP-677 Agent by dokázal zfalšovat tvoje schválení ve studiu
- pro: majitel
- priorita: nízká
- zapsáno: 2026-09-28, agent
- stav: odloženo: kdyby přijatá mez přestala stačit

Studio zastaví agenta, který tvou odpověď přeskočí nebo použije špatně. Úmyslný podvod nepozná a tuhle mez jsi přijal.

#### Pro agenty
**/aid-ui: agent může úmyslně zfalšovat schválení PM (vědomě přijatá mez).** PM 28. 9. 2026 (P103 CP3, volba 1A): klíč studia leží v souboru čitelném agentem, takže agent, který by podváděl úmyslně, může odpovědět za PM; ochrana zastaví agenta, který odpověď PM přeskočí nebo použije špatně (druh, cíl, jednorázovost, ověření u běžícího studia), ne úmyslné padělání. Zapsáno ve standardu frontend-build-standard a v hlavičce aid-ui-state.sh. Kdyby bylo potřeba víc: odkaz do studia posílat PM přímo na Telegram a agentovi nechat jen čtení (odhad 2–3 h). Nálezy CP3 E-103-1_3 sha256:204be94…, 37d3bd1….

Ověřeno 26. 12. 2026: mez je dál popsaná v hlavičce `aid-ui-state.sh`.

### IMP-226 Dvě funkce kontroly důkazů jsou příliš dlouhé
- pro: agenti
- priorita: vysoká
- zapsáno: nevím, agent
- stav: čeká

Těžko se čtou a upravují.

#### Pro agenty
- Oblast: plugins/aid-orchestrator/scripts/aid-evidence-verify.sh (`run_freshness_check()` 148 lines, `run_protocol_checks()` 119 lines) · druh: refactoring · původní priorita: high · zdroj: auditor (E-063-1_1 reopen re-audit, Medium finding, code_quality + GEN-003 standards_compliance) + curator (E-063-1_1 reopen re-audit, standards-hotspot escalation, tag `systemic_standard_violation`)
**Both functions exceed the 50-line/complexity-10 thresholds — newly in Code Quality/Standards Compliance scope this pass because the reopen's waiver-freshness fix touched this file for the first time.** Both functions already exceeded the thresholds BEFORE the reopen (83/104 lines at `5d18f38`) and were made measurably longer by the fix (`run_freshness_check` +65 lines, to partition waiver vs non-waiver artifacts) — the added logic itself is correct and independently re-verified (54/54 `test-evidence-verify.sh`, 7/7 live `--at-head` run), this is pre-existing function-length debt becoming visible, not a defect in the fix. Also trips `GEN-003` twice. Combined with IMP-216 (`gate_baseline_update`, same rule, different file), `GEN-003` is now violated 3 times across 2 files this pass — meets this protocol's Phase 3 "Standards hotspot" trigger (auto-escalate to `high`, tag `systemic_standard_violation`). Fix: extract the new waiver-vs-non-waiver partition logic in `run_freshness_check` into its own helper; consider similarly extracting the per-artifact-type `protocol_validate` branch in `run_protocol_checks`. Effort M.

Ověřeno 26. 12. 2026: dnes 147 a 118 řádků.

### IMP-191 Otisk nálezu může být stejný pro dva různé nálezy
- pro: agenti
- priorita: střední
- zapsáno: nevím, agent
- stav: čeká

Pole se spojují bez ošetření oddělovače, takže dva různé nálezy mohou splynout.

#### Pro agenty
- Oblast: plugins/aid-orchestrator/scripts/lib/aid-finding-fingerprint.sh:45-58 (`fingerprint_audit_report`) · druh: bug · původní priorita: medium · zdroj: auditor (E-059-1_2 rerun R-E059-1, fresh audit-report.json @ HEAD `3b2314c`, finding c3-E-059-1_2-5, NEW)
**Deliberately deferred from P059** (out of C4/E9 scope — P059 Step 7 consciously left this fingerprint-injectivity fix OUT, NOT resolved; tracked here for a follow-up sweep that also covers the pre-existing universal `fingerprint()`). Original finding: **`fingerprint_audit_report()`'s 7-field (`project_id`, `artifact_type`, `occurrence_id`, `severity`, `area`, `finding`, `recommendation`) concatenation joined with a single raw `0x1F` (unit separator) byte, then sha256-hashed, is not injective — no escaping, length-prefixing, or rejection of embedded `0x1F` inside field values.** Auditor (C3.1 hotfix pass @ HEAD `3b2314c`, the commit that introduced this function) empirically confirmed a genuine collision by direct function call: `severity='p\x1fq', area='r'` and `severity='p', area='q\x1fr'` produce the IDENTICAL fingerprint `sha256:238f4148...` despite different field values — printf's own inter-field separator becomes indistinguishable from an embedded `0x1F` in a neighboring field, letting bytes redistribute across the boundary. `severity` is enum-validated earlier in `aid-protocol-validate.sh`, closing 2 of the 4 adjacent field boundaries (`occurrence_id|severity`, `severity|area`) to practical exploitation, but `area`, `finding`, `recommendation`, and `occurrence_id` are all free-text with no schema constraint on byte content (`audit-report.schema.json`'s `findings.items.properties` doesn't even list them) — leaving the `area|finding` and `finding|recommendation` boundaries genuinely open if either field ever contains a raw `0x1F` byte (valid to embed via a `` JSON escape, which `jq -r` decodes back to the raw byte). All 5 content fields individually confirmed to correctly invalidate the fingerprint under normal (non-colliding) tampering — the formula works for the common case; this is specifically a crafted-collision soundness gap, not a broken check. Capped at medium, not high/critical: the fingerprint mechanism carries no HMAC/secret key (a determinism/tamper-EVIDENCE check, not adversarial-forgery-resistant even in the non-colliding case — an actor with file-write access can already forge a fresh valid fingerprint for arbitrary content), so this doesn't create a new privilege escalation, but it is a real soundness gap in the specific guarantee the mechanism claims (finding content is bound to its fingerprint). Note: this same `\x1f`-join pattern also exists in the pre-existing universal `fingerprint()` function (not new to this EPIC) — same theoretical weakness, newly surfaced by dogfooding the new type-specific formula; out of scope for this fix but worth a follow-up sweep. Fix (3 options from the Auditor): (a) reject/strip control bytes `0x00`-`0x1F` from `occurrence_id`/`area`/`finding`/`recommendation` at write time (simplest — these are human/LLM-authored prose fields that should never legitimately contain them), (b) hash each field independently first (sha256 per field) and concatenate the fixed-length 32-byte digests before the final hash (domain separation, immune to delimiter redistribution regardless of content), or (c) JSON-canonicalize the 7-tuple and hash that instead of manual delimiter-joining. Add a regression test asserting `fingerprint_audit_report` is injective across an embedded-separator adversarial fixture. Effort M.

Ověřeno 26. 12. 2026: skládání otisku je beze změny.

### IMP-210 Zápis do gitignore neodmítne text s novým řádkem
- pro: agenti
- priorita: střední
- zapsáno: nevím, agent
- stav: čeká

Pomocná funkce by z jednoho vstupu zapsala dva řádky. Dnešní volající to nedělají.

#### Pro agenty
- Oblast: plugins/aid-orchestrator/scripts/lib/aid-gitignore-backfill.sh (`gitignore_exclude_append`) · druh: security · původní priorita: medium · zdroj: verifier (E-063-1_1 CP3 security, Finding 3) + auditor (E-063-1_1 audit-report.yaml Low finding #11, corroborating citation of the same finding)
**No defense against an embedded-newline `entry` argument in the gitignore-line-append helper.** CP3 security confirmed both current production call sites pass hardcoded literal strings (no attacker-influenced value reaches `entry` today) — a hardening note for the shared library function, not a finding against this diff's actual behavior. Escalated to `medium` priority per this backlog's security-type-minimum-medium rule. Fix: reject/strip embedded newlines from `entry` before the `printf >>` append; behavior-preserving for both existing literal-only callers. Effort S.

Ověřeno 26. 12. 2026: ošetření v kódu není.

### IMP-228 Výběr testů nezná další složky knihoven
- pro: agenti
- priorita: střední
- zapsáno: 2026-07-12, agent
- stav: čeká

Změna v takové složce nespustí žádné cílené testy.

#### Pro agenty
- Oblast: plugins/aid-orchestrator/scripts/aid-select-tests.sh (`map_path_to_tests()` Initial mapping) · druh: refactoring · původní priorita: medium · zdroj: implementer (E-061-3_6 step_1_backend, output.md improvement_notes); auditor (E-065-2_7, audit-report.json finding c3-E-065-2_7-2) + curator (E-065-2_7), realized+escalated
**`lib/` subtrees other than `lib/ui-fidelity/**` (e.g. `lib/brainstorm-server`) fall into the docs-only/no-op bucket rather than getting a dedicated Initial-mapping row, since the plan's own docs-only definition only names `scripts/` and `defaults/` as production surface.** Self-disclosed by the Step 1 implementer as a deliberate scope choice (matches the plan literally), not a defect. If `lib/brainstorm-server` or any future `lib/` addition grows its own test suite, a path change there today would silently get zero targeted-test coverage from this selector. Fix: add a dedicated Initial-mapping row (and probably a blanket `lib/`-is-production-surface treatment) the first time a `lib/` subtree other than `ui-fidelity` grows a dedicated test suite. Effort S. **UPDATE (E-065-2_7, R-E065-2): the predicted scenario has now MATERIALIZED and is auditor-confirmed.** `plugins/aid-orchestrator/scripts/lib/aid-c3-dispatch.sh` has a dedicated bats suite (`test-aid-c3-dispatch.bats`), and this run's `targeted_tests` gate returned exit 3 with `selected_tests=[]` and reasoning "unknown production path plugins/aid-orchestrator/scripts/lib/aid-c3-dispatch.sh — upgrade to standard/full profile" — i.e. the `lib/*.sh`→`tests/bats/test-<name>.bats` mapping is absent, so targeted selection gave zero coverage for the bridge change (real coverage existed only because the profile also ran `bats_all`). Auditor recommends teaching `aid-select-tests.sh` to map `plugins/aid-orchestrator/scripts/lib/*.sh` → `tests/bats/test-<name>.bats`. Persists 2 runs (E-061-3_6 latent → E-065-2_7 realized) unresolved → escalated one level **low→medium** per the persistence rule. Effort S.

Ověřeno 26. 12. 2026: řádek mapování dál chybí.

### IMP-247 Kontrola úniku nepozná identifikátor sezení
- pro: agenti
- priorita: střední
- zapsáno: 2026-07-15, agent
- stav: čeká

Testy hledají cesty, jména a známé klíče, ale ne identifikátor sezení.

#### Pro agenty
- Oblast: plugins/aid-orchestrator/scripts/lib/c3-dogfood.sh (`_verify_no_leaks_dir`) + plugins/aid-orchestrator/scripts/tests/bats/test-e2e-evidence-clean.bats (`_grep_leak_signatures`) · druh: bug · původní priorita: medium · zdroj: verifier (E-065-4_7 CP3 code-review v2, "test-completeness observation... a coverage gap for the future") + curator (E-065-4_7)
**Both automated leak-detection backstops built for this EPIC's committed dogfood fixture only check HOME-path/repo-path/username/known-token-prefix signatures — neither has a generic UUID/session-id-shaped pattern.** CP3 code-review v2 confirmed this EPIC's own real leak (a raw Codex session UUID committed in the pre-fix fixture at `b1e2eaf`) would NOT have been caught by either automated backstop on its own — it was caught only by manual `grep` during the PM-directed fix review (independently re-confirmed by CP2/CP3-v2 via manual grep, not by the automated tooling meant to guard exactly this class of leak). This is a genuine coverage gap in the security-leak-detection tooling itself (not merely an already-fixed one-off instance) — a FUTURE similar leak of this shape would again slip past the automated check. Priority floored to medium per the Phase-3 "security type → minimum medium" escalation rule: unlike IMP-246 (a confirmed-non-exploitable display nit), this is a live gap in the detection mechanism itself. Fix: add a generic UUID-shaped regex (standard 8-4-4-4-12 hex pattern) to both `_verify_no_leaks_dir` and `_grep_leak_signatures`, so future fixture commits are structurally checked for any UUID-shaped token, not only HOME/repo/user/known-token-prefix signatures. Effort S.

Ověřeno 26. 12. 2026: vzor v `test-e2e-evidence-clean.bats` není.

### IMP-254 Změna zadání revizorů nemá určené riziko
- pro: agenti
- priorita: střední
- zapsáno: 2026-07-20, agent
- stav: čeká

Soubory se zadáním revizorů nejsou v mapě, podle které se určuje hloubka kontroly.

#### Pro agenty
- Oblast: plugins/aid-orchestrator/defaults/policies/review-profiles.yaml · druh: bug · původní priorita: medium · zdroj: orchestrator (E-065-7_7, DONE-review evidence refresh) + curator (E-065-7_7, independently verified)
**No surface `path_glob` matches `defaults/prompts/**/*.md` — a diff touching this EPIC's own C0/C3 audit-prompt files computes `risk_profile:"unverifiable"` instead of a real risk tier.** Independently verified (not taken on faith): E-065-7_7's own `review-profile.json` (HEAD `26cc913`) shows `risk_profile:"unverifiable"`; `changed-paths.txt` + `gates_report.json.covered_paths` both confirm `defaults/prompts/c0-plan-review-prompt-v1.md` and `defaults/prompts/c3-audit-prompt-v2.md` are in this EPIC's diff; direct read of `review-profiles.yaml`'s 6 surfaces confirms none match `defaults/prompts/**/*.md` — `control_instruction`'s own comment (line 6) explicitly scopes itself to commands/skills/agents/templates, not prompts. `unknown_surface_profile:"unverifiable"` (line 3) means the unmatched surface drags the whole diff's computed profile to "unverifiable" — fails CLOSED toward maximal scrutiny (not a security hole), but surprising for a mature EPIC's own audit-prompt subsystem to register as "unknown". Same policy-coverage-gap category already fixed once this session for `e2e/evidence/**` fixtures (commit `4c8f0ec`). Discovered by the orchestrator directly (not a Codex audit finding) while refreshing `review-profile.json` for this dispatch. Fix: add a `path_glob` for `plugins/aid-orchestrator/defaults/prompts/**/*.md` (most naturally under `control_instruction`, or a new dedicated surface — these prompts drive C0/C3 audit dispatch content and review-lens selection, arguably closer to `scripts_core` risk than static docs) plus a fixture/test case exercising a prompts-only diff. Effort S.

Ověřeno 26. 12. 2026: `defaults/prompts` v review-profiles není.

### IMP-255 Tvar čísla běhu se ověřuje na více místech zvlášť
- pro: agenti
- priorita: střední
- zapsáno: 2026-07-21, agent
- stav: čeká

Při úpravě jednoho místa se ostatní rozejdou.

#### Pro agenty
- Oblast: plugins/aid-orchestrator/scripts/aid-fsm.sh, scripts/aid-plan-fsm.sh · druh: refactoring · původní priorita: medium · zdroj: curator (E-064-1_2)
**`epic_id` validation regex `^E-[0-9]{3}-[0-9]+_[0-9]+$` is byte-identical across 3 call sites in 2 files, never centralized.** `aid-plan-fsm.sh`'s `_pfsm_validate_epic_id()` (line 170-172, used at `:532`/`:728`) and the new inline check in `aid-fsm.sh` (`cmd_init`'s Step 5 lineage precondition, added by the CP3 jq-injection fix, `:2281`) implement the identical pattern independently. CP3's own security re-verification pass confirmed the two are "byte-for-byte identical... no drift" by manual comparison — exactly the kind of duplication that silently drifts if one copy is updated later without the other (the same risk category the historical IMP-165 fix addressed for `_aid_split_path_entry`). Both `aid-fsm.sh` and `aid-plan-fsm.sh` already source `lib/aid-plan-manifest.sh` (and `aid-fsm.sh` sources it conditionally at line 45-47), so a shared home is directly reachable without new sourcing. Fix: move `_pfsm_validate_epic_id` (or an equivalent named function) into a lib already sourced by both files, replace all 3 call sites (2 in `aid-plan-fsm.sh`, 1 inline check in `aid-fsm.sh`) with calls to the shared function, and add one regression test asserting identical accept/reject behavior at all 3 sites. Effort S.

Ověřeno 26. 12. 2026: vzor je dál na více místech.

### IMP-257 Jeden kód chyby má dvě různé příčiny
- pro: agenti
- priorita: střední
- zapsáno: 2026-07-21, agent
- stav: čeká

Agent z kódu nepozná, jestli chybí celý záznam, nebo jen řádek v něm.

#### Pro agenty
- Oblast: plugins/aid-orchestrator/scripts/aid-fsm.sh · druh: refactoring · původní priorita: medium · zdroj: verifier (E-064-1_2 CP3 code-review iteration-1, F2, deferred) + curator (E-064-1_2, captured to backlog)
**`_pb_reason="plan_manifest_missing"` is set for two operationally distinct causes, collapsed into one machine-readable reason code.** `aid-fsm.sh:2275` sets it when the runtime `plan-boundary-manifest.json` file is absent entirely (repair path: re-run `aid-plan-fsm.sh epic-start`); `:2291` sets it when the file exists and parses fine but has no `epic_runs[]` entry for this specific `epic_id` (repair path: same, but the underlying problem — never epic-started, or the entry was lost — is different). The two cases already have distinct human-readable `_pb_detail` text, but any tooling or operator scripting against the `_pb_reason` field alone (e.g. the timeline's `fsm_init_blocked reason=...` event, or a future automated triage) cannot distinguish "manifest file missing" from "manifest present, no entry for this epic" without also parsing free text. First identified by this EPIC's own CP3 code-review iteration-1 (finding F2), confirmed deliberate/deferred by the PM at the time (iteration-1's full detail is gone from the working evidence dir — gitignored, overwritten by iteration-2 — reconstructed here from iteration-2's "not re-litigated" summary plus direct re-reading of the current code). Fix: give the two cases distinct reason strings (e.g. `plan_manifest_missing` vs `plan_manifest_no_epic_entry`) and update the enforcement-registry row's description + any tests asserting on the string. Effort S.

Ověřeno 26. 12. 2026: obě příčiny mají stejný kód.

### IMP-258 Oprava stavu plánu zamlčí nepovedený zápis
- pro: agenti
- priorita: střední
- zapsáno: 2026-07-21, agent
- stav: čeká

Příkaz může ohlásit úspěch, i když se část záznamu nezapsala.

#### Pro agenty
- Oblast: plugins/aid-orchestrator/scripts/aid-plan-fsm.sh · druh: bug · původní priorita: medium · zdroj: verifier (E-064-1_2 CP3 code-review iteration-1, F5, deferred) + curator (E-064-1_2, captured to backlog)
**`_pfsm_plan_state_repair`'s per-epic reconstruction loop swallows write failures via bare `|| true` at 6 call sites, leaving a silently-incomplete repaired manifest with no signal to the operator.** Confirmed by direct read (`aid-plan-fsm.sh:925,926,938,945,957,959`): `plan_manifest_add_epic`, `plan_manifest_set_epic_status`, and the `lineage:unproven` flip's `plan_manifest_update` call inside the `for eid in "${declared_epics[@]}"` loop, plus the two trailing `plan_state_transition`/`plan_manifest_update` calls after the loop, all discard their exit code. If any one call fails mid-loop (e.g. transient lock contention, disk full, a malformed manifest entry), the loop silently continues to the next declared epic and the command's final `jq -c {...}` output still reports success-shaped JSON with no indication that one or more epics were not actually reconstructed. `--repair` exists specifically as a recovery path for an already-degraded manifest, making silent partial failure here worse than in the normal write path. First identified by this EPIC's own CP3 code-review iteration-1 (finding F5, "non-atomic writes / `|| true` swallowing"), confirmed deliberate/deferred by the PM at the time (iteration-1's full detail is gone from the working evidence dir — gitignored, overwritten by iteration-2 — reconstructed here from iteration-2's "not re-litigated" summary plus direct re-reading of the current code). Fix: track per-epic success/failure through the loop (e.g. accumulate a failed-epics array), surface a non-zero exit and the failed epic list in the final output when any write failed, rather than silently discarding. Effort M.

Ověřeno 26. 12. 2026: ze šesti míst zbyla dvě: `aid-plan-fsm.sh:8724` a `:8726`.

### IMP-691 Nehlídá se, který revizor kontrolu opravdu dělal
- pro: agenti
- priorita: střední
- zapsáno: 2026-10-10, agent
- stav: čeká

Místo plného revizora může projít lehčí a nikdo to nepozná.

#### Pro agenty
- Oblast: scripts/aid-review-round.sh (close), scripts/aid-emit-dispatch.sh · druh: bug · původní priorita: medium · zdroj: P110 bezpečnostní revize zúžení (nález 4, 10. 10. 2026)
**`full_when` se jen zapíše, nevynutí**: `round.json agents` říká, jakého podagenta pustit (u `review+security` plného), ale záznam dispatche typ agenta nenese a `close` ho neporovná — controller může pustit lehkého a kolo projde. Oprava: dispatch zapisuje `subagent_type` a model (hook je zná), `close` porovná s `agents`.

Ověřeno 26. 12. 2026: záznam typ agenta nenese.

### IMP-693 Rozsah kroku jde zmenšit podvrženým záznamem
- pro: agenti
- priorita: střední
- zapsáno: nevím, agent
- stav: čeká

Menší rozsah pak projde bez revize.

#### Pro agenty
- Oblast: scripts/aid-step-check.sh (základ rozsahu kroku) · druh: bug · původní priorita: medium · zdroj: P110 bezpečnostní revize zúžení (nález 10)
**Základ rozsahu kroku je poslední `step_commit` v `timeline.jsonl`**, kam zapisuje i controller: podvržená událost s mezilehlým commitem zmenší rozsah kroku pod práh přeskočení (od 2.116.0 3 soubory / 120 řádků). Oprava: základ brát z commitu, který FSM uložil při `increment-step`.

Ověřeno 26. 12. 2026: základ se dál bere z `timeline.jsonl`.

### IMP-708 Shoda s mapou procesu se při uzávěru nezměří
- pro: agenti
- priorita: střední
- zapsáno: 2026-11-01, agent
- stav: čeká

Ověří ji jen revizoři, protože měření nemá cestu k nástroji.

#### Pro agenty
- Oblast: scripts/aid-plan-diff.sh, scripts/lib/aid-measure-env.sh · druh: bug · původní priorita: medium · zdroj: P118 revize celku, 1. 11. 2026
**Bod `aid-process-map.sh approved` se při uzávěru plánu nezměří**: měřič pouští body v čistém prostředí bez `$AID_PLUGIN_PATH`, bod skončí `absent (verification_env_unset)` a shodu s mapami ověří jen revizoři (revize celku P118). Oprava: předat cestu k pluginu do prostředí bodu + test v bats. PM 1. 11. 2026 zvolil 1B: zatím nechat.

Ověřeno 26. 12. 2026: prostředí v `aid-measure-env.sh` cestu nepředává.

### IMP-711 Zrychlit hlavní testy a vrátit malé sady
- pro: agenti
- priorita: střední
- zapsáno: 2026-11-01, agent
- stav: čeká

Část testů běží jen v noci, protože denní sada je pomalá.

#### Pro agenty
- Oblast: scripts/aid-fsm.sh, scripts/lib/aid-cache-preflight.sh, scripts/lib/aid-init-execution-yaml.sh, scripts/tests/tier-core.txt · druh: improvement · původní priorita: medium · zdroj: úklid T1 před 3.15.0, 1. 11. 2026
**Zrychlit jádro T1 a vrátit malé sady na cestu k merge.** 1. 11. 2026 šlo 32 sad z T1 do noci kvůli rozpočtu 450 s (volba PM C); jádro samo má 408 s, test-aid-fsm 206 s (127 případů, každý `init` ~1 s: otisk stromů pluginu 0,27 s a počítaný dvakrát, příprava execution.yaml 0,21 s). Po zrychlení vrátit sady označené „returns to t1 once the core is faster (IMP-711)“ podle nočního deníku.

Ověřeno 26. 12. 2026: sady s poznámkou o návratu v repu jsou.

### IMP-718 Mapy procesů odkazují na čísla řádků
- pro: agenti
- priorita: střední
- zapsáno: 2026-12-22, agent
- stav: čeká

Po každé úpravě skriptu odkazy zastarají.

#### Pro agenty
**Procesní mapy života a běhu plánu ukazují na čísla řádků v `aid-plan-fsm.sh` a `pipeline.md`** a zastarají každou úpravou těch souborů (22. 12. 2026 jich bylo přepočítaných 25). Oprava: příkaz, který je přepočítá podle textu řádku, nebo odkaz na funkci místo řádku. Střední.

Ověřeno 26. 12. 2026: v mapách je 19 odkazů na řádky.

### IMP-095 Skripty nehlídá kontrola shellcheck
- pro: agenti
- priorita: nízká
- zapsáno: nevím, agent
- stav: čeká

V automatické kontrole chybí nástroj, který hledá časté chyby ve skriptech.

#### Pro agenty
- Oblast: scripts/tests/*.sh, CI · druh: enhancement · původní priorita: low · zdroj: curator+auditor (E-035-2_2)
**Shellcheck gate not present for tests/scripts.** No automated shellcheck on `scripts/tests/*.sh` or `scripts/*.sh`. By-inspection clean but unlinted. Add: shellcheck CI job OR pre-commit hook covering all `*.sh` in plugin scripts/ tree. Depends on CI setup.

Ověřeno 26. 12. 2026: v CI (`.github/workflows`) shellcheck není.

### IMP-097 Příkaz pro plán zná jen jeden typ plánu
- pro: agenti
- priorita: nízká
- zapsáno: nevím, agent
- stav: čeká

Popis příkazu nejmenuje další typy plánu, které šablona už nabízí.

#### Pro agenty
- Oblast: commands/aid-plan.md · druh: refactoring · původní priorita: low · zdroj: curator (E-036-1_1)
**`Mode: Generate EPIC` validate step uses legacy `type: plan` literal only.** Auto-detect table (line 41) and Mode: Generate EPIC Step 1 validation (line 280) only mention `type: plan` — new enum values (`regular | bug-fix | refactor | docs`) not listed. Plans using new template (`type: regular`) fall through to `# Plan:` header check (functionally OK), but a plan without that header and only `type: regular` in frontmatter would fail validation. Fix: extend both locations to `type: plan | regular | bug-fix | refactor | docs`.

Ověřeno 26. 12. 2026: `commands/aid-plan.md:62` jmenuje jen `type: plan`.

### IMP-100 Chybí testy krajních případů u závažnosti kontrol
- pro: agenti
- priorita: nízká
- zapsáno: nevím, agent
- stav: čeká

Souběžný zápis a krajní délka jména kontroly nemají test.

#### Pro agenty
- Oblast: scripts/tests/bats/test-tiered-severity.bats · druh: enhancement · původní priorita: low · zdroj: curator (E-038-1_1)
**P038 fixture suite missing concurrent promote-check race and very-long check_name tests.** Current 6 fixtures cover blocking/advisory/force/promote happy-path and promotion-candidates. Missing edge cases: (1) concurrent promote-check writes to same check-severity.yaml (TOCTOU flock race — MEDIUM-1 residual risk noted in CP3 security), (2) check_name at exact regex boundary (e.g., 64-char alphanumeric — ensure validate passes), (3) promote-check on a check not in registry (should exit 1 cleanly). Effort S — 3 new bats fixtures.

Ověřeno 26. 12. 2026: případy v sadě nejsou.

### IMP-113 Test chybějícího registru neověřuje cestu ve zprávě
- pro: agenti
- priorita: nízká
- zapsáno: nevím, agent
- stav: čeká

Hláška má říct, který soubor chybí, test to nehlídá.

#### Pro agenty
- Oblast: scripts/tests/bats/test-registry-ttl.bats · druh: enhancement · původní priorita: low · zdroj: curator (E-046-1_3)
**TTL guard exit-2 test does not verify the error message mentions the provided path.** The existing `@test "TTL guard: registry file not found → exit 2"` correctly asserts `$status -eq 2` and `*"not found"*`, but does not assert the specific path appears in the output. The fix in IMP-109 added an explicit path branch — a test verifying the path appears in stderr would pin that branch. Effort S — add one assertion `[[ "$output" == *"/nonexistent/path"* ]]` to the existing test.

Ověřeno 26. 12. 2026: test cestu dál neověřuje.

### IMP-114 Část řádků registru kontrol nemá posouzený stav
- pro: agenti
- priorita: nízká
- zapsáno: nevím, agent
- stav: čeká

U řádků bez verdiktu nejde říct, jestli pokyn a kontrola sedí.

#### Pro agenty
- Oblast: defaults/enforcement-registry.yaml · druh: feature · původní priorita: low · zdroj: curator (E-046-1_3)
**Phase-2 verdict backfill: 109 registry entries carry verdict: unmapped.** All entries in the `E87-E177` range (and others) have `verdict: unmapped` because the Phase-2 audit pass was deferred. Without verdicts, GAP/ORPHAN/CONTRADICTORY analysis for these entries is impossible. Effort L — requires methodical re-audit of each entry against its source+instruction pair, similar to the Phase-1 work documented in docs/plans/AID-audit-2026-06/. PM decision required on scope and timing.

Ověřeno 26. 12. 2026: `unmapped` má dnes 128 řádků (původně 109).

### IMP-120 Popis měření leží daleko od místa, kde je potřeba
- pro: agenti
- priorita: nízká
- zapsáno: nevím, agent
- stav: čeká

Agent v závěru běhu má odkaz na oddíl na konci dlouhého souboru.

#### Pro agenty
- Oblast: skills/pipeline.md · druh: refactoring · původní priorita: low · zdroj: curator (E-046-3_3)
**Telemetry Reference section is ~190 lines below the DONE Closure Checklist that references it, past typical context window for agents in DONE state.** Step 1 (E-046-3_3) correctly condensed the inline telemetry prose into a summary + reference, but the reference section is now at the end of a long file. Risk: agents executing DONE state won't have the reference section in context. Fix (deferred): evaluate extracting telemetry to a sub-skill file when IMP-047 (skill structural rules) is addressed. Effort L.

Ověřeno 26. 12. 2026: oddíl je dál v `skills/pipeline.md`.

### IMP-222 Kontrola výjimky předává gitu hodnotu bez oddělovače
- pro: agenti
- priorita: nízká
- zapsáno: nevím, agent
- stav: čeká

Pojistka do budoucna, zneužití dnes není známé.

#### Pro agenty
- Oblast: plugins/aid-orchestrator/scripts/aid-evidence-verify.sh:342,357 · druh: security · původní priorita: low · zdroj: verifier (E-063-1_1 CP3 security re-review, post-reopen-fix)
**Waiver ancestor-check git calls (`cat-file -e`, `merge-base --is-ancestor`) pass the untrusted `head_sha` field from a waiver JSON without an explicit `--` end-of-options separator.** Found during the PM-mandated reopen's CP3 security re-review (post-fix diff `5d18f38..c5587cc`). Currently safe: git rejects `-`-prefixed ref names, and the `cat-file` gate runs before `merge-base`, so a flag-like forged `head_sha` fails the first gate before reaching the second — confirmed via the existing forged-SHA regression test (T16, all-zeros case). No exploit path found; this is defense-in-depth against future refactoring (e.g. gate reordering) rather than a live vulnerability. Fix: add `--` before the revision argument in both git calls, and add one regression case with a flag-like `head_sha` (e.g. `-x` or `--upload-pack=x`, distinct from the existing all-zeros case) to lock in the defense explicitly. Effort S.

Ověřeno 26. 12. 2026: `--` ve volání chybí.

### IMP-256 Část skriptu má špatné odsazení
- pro: agenti
- priorita: nízká
- zapsáno: 2026-07-21, agent
- stav: čeká

Jen čitelnost, chování je v pořádku.

#### Pro agenty
- Oblast: plugins/aid-orchestrator/scripts/aid-fsm.sh · druh: refactoring · původní priorita: low · zdroj: verifier (E-064-1_2 CP3 code-review, minor nit) + curator (E-064-1_2, captured to backlog)
**`aid-fsm.sh:2287-2317` was not re-indented after being wrapped one level deeper by the CP3 jq-injection fix's new `if/else`.** The fix (commit `afdae19`) correctly wraps the pre-existing `plan_manifest_get`/status-check logic inside a new `else` branch of the `epic_id`-format validation `if`, but left that inner block at its old (now one-level-too-shallow) indentation — confirmed by direct read: lines 2287/2293/2316/2317 sit at the same 10-space indent as the new `if` at line 2284, rather than the 12-space indent of their own immediate siblings (lines 2285-2286). CP3's own code-review pass flagged this explicitly as a "minor nit (not blocking)... exactly the kind of thing a `/simplify` pass would clean up later" but it was never captured anywhere to make sure that pass actually happens. Purely cosmetic — no functional risk (confirmed by CP3, `bash -n` parses clean, 89/89 bats pass). Fix: re-indent lines 2287-2317 by 2 spaces to match their actual nesting depth. Effort S.

Ověřeno 26. 12. 2026: odsazení je beze změny.

### IMP-259 Kontrola větve plánu nemá odkaz na dokumentaci
- pro: agenti
- priorita: nízká
- zapsáno: 2026-07-21, agent
- stav: čeká

Registr neříká, kde je pravidlo popsané.

#### Pro agenty
- Oblast: plugins/aid-orchestrator/defaults/enforcement-registry.yaml · druh: refactoring · původní priorita: low · zdroj: curator (E-064-1_2)
**New `plan_boundary_manifest` registry row (added Step 5) sets `instruction:"n/a"`, repeating the exact traceability gap the historical IMP-164 fix closed for `frontend_visual_fidelity_block`.** `instruction: "n/a"` means the registry has no pointer to where this new blocking precondition is documented for LLM/human consumers — confirmed by direct search: neither `skills/pipeline.md` nor `docs/extending-aid.md` mentions `plan_boundary_manifest` or the plan-branch lineage check at all; the closest doc home today is `.aid-o/plans/P064-plan-branch-substrate.md §Data Model` (`### plan-boundary-manifest.json`, line 530), which is a plan artifact, not a skill. CLAUDE.md's "Register + document every enforcement" mandate expects a named instruction home at design time (AID-v3 principle #1), and the IMP-164 precedent fixed the identical gap by pointing `instruction:` at the actual doc location rather than leaving `n/a`. Fix: either add a short description of this precondition to `skills/pipeline.md` (or `docs/extending-aid.md`) and point `instruction:` at it, or at minimum point `instruction:` at the plan doc's `§Data Model` section as an interim traceability anchor. Effort S.

Ověřeno 26. 12. 2026: řádek má dál `instruction: n/a`.

### IMP-260 Pomocné funkce v jednom souboru mají dvojí jména
- pro: agenti
- priorita: nízká
- zapsáno: 2026-07-21, agent
- stav: čeká

Jen čitelnost.

#### Pro agenty
- Oblast: plugins/aid-orchestrator/scripts/lib/aid-plan-manifest.sh · druh: refactoring · původní priorita: low · zdroj: curator (E-064-1_2)
**Private-helper naming is split within the single new file itself, with no apparent rule distinguishing the two groups.** Confirmed by direct read of every top-level function in the new `lib/aid-plan-manifest.sh` (1048 lines): 6 private helpers use the `_pm_*` prefix (`_pm_warn`, `_pm_validate_plan_id_charset`, `_pm_lock_path`, `_pm_project_id`, `_pm_build_init_json`, `_pm_check_invariants`) while 5 others use the longer `_plan_manifest_*` prefix (`_plan_manifest_require_jq`, `_plan_manifest_project_root`, `_plan_manifest_dir`, `_plan_manifest_validate_file`, `_plan_manifest_atomic_mutate`) for the same kind of private helper in the same file — no naming-scheme split by concern (validation vs I/O vs path-building functions appear in both groups). Same category as the historical IMP-170 fix (`aid-contract-validate.sh`'s unprefixed-vs-`_aid_*` split), authored in this EPIC rather than inherited. Low blast radius: all 11 are private (leading underscore, no external callers per a repo-wide grep of the bare function names outside this file). Fix: pick one convention (recommend the shorter `_pm_*`, matching this file's own public `plan_manifest_*` prefix minus the `manifest_` middle segment) and rename the 5 `_plan_manifest_*` privates for consistency. Effort S.

Ověřeno 26. 12. 2026: dvě předpony jsou tam dál.

### IMP-282 Brána rozsahu čte soubor, který nikdo nevyrábí
- pro: agenti
- priorita: nízká
- zapsáno: 2026-08-29, majitel
- stav: čeká

Když ji projekt zapne, vždy spadne.

#### Pro agenty
- Oblast: defaults/execution.yaml, scripts/gates/scope-check.sh, defaults/enforcement-registry.yaml · druh: simplification · původní priorita: low · zdroj: PM 2026-08-29
**`scope_check` brána je dekorace**: čte `.aid-o/work/evidence/{epic_id}/allowed_paths.txt`, který plugin nikde nepíše, při zapnutí vždy spadne. Scope hlídají hook commitů, plan_json_hash, validátor návratu. Codex: vyhodit z výchozí šablony i registru, skript nechat pro projekt s vlastním souborem; pozor, hook je fail-open bez jq. Effort S (0,5–1 h).

Ověřeno 26. 12. 2026: `defaults/execution.yaml:175` ji dál nabízí, `aid-fsm.sh:5845` soubor jen čte.

### IMP-601 Pár řádků registru kontrol má neplatné hodnoty
- pro: agenti
- priorita: nízká
- zapsáno: 2026-09-18, agent
- stav: čeká

Hodnoty mimo povolený seznam a jeden prošlý termín.

#### Pro agenty
- Oblast: defaults/enforcement-registry.yaml (`cp1_critical_path_flow_trace` + 21 řádků se `severity: fail`) · druh: bug · původní priorita: low · zdroj: P093 audit zapojení CP1
**Řádky mimo schéma registru**: `severity: medium`/`fail` nejsou v povolených hodnotách, `test_anchor` místo `test`, termín 2026-09-01 prošel u aktivního řádku. Srovnat na schéma, nebo řádek vyřadit s důvodem.

Ověřeno 26. 12. 2026: platí: `severity: fail` a `medium`, `test_anchor`, prošlý termín.

### IMP-605 Stejný nález od více revizorů se neslučuje
- pro: agenti
- priorita: nízká
- zapsáno: 2026-09-18, agent
- stav: čeká

Jeden problém je v přehledu několikrát, protože se porovnávají první slova.

#### Pro agenty
- Oblast: scripts/aid-plan-review-adjudicate.sh (fingerprint) · druh: improvement · původní priorita: low · zdroj: P093 krok 12
**Stejný nález od více revizorů se neslučuje**: otisk obsahuje prvních osm slov tvrzení, takže v akceptačním běhu (docs/plans/P093-acceptance-run.md) zůstal jeden problém kroku 12 jako čtyři položky a `also_reported_by` je skoro vždy 1. Navrhnout slučování podle kroku a souboru důkazu, změřit na uložené evidenci P998.

Ověřeno 26. 12. 2026: otisk dál obsahuje klíč ze slov tvrzení (`aid-review-adjudicate.sh:278`).

### IMP-624 Dvakrát zapsaná brána tiše použije druhý zápis
- pro: agenti
- priorita: nízká
- zapsáno: 2026-09-23, agent
- stav: čeká

Kdo bránu upraví dvakrát, přijde o první úpravu.

#### Pro agenty
**Dvakrát zapsaná brána se tiše vezme ta druhá.** Našel P097 krok 8 (`docs/plans/P097-wiring-audit.md`, oddíl 4, případ v `test-gates-edge-matrix.bats`): když `execution.yaml` definuje stejné id brány dvakrát, yq vezme poslední definici a první (třeba přísnější) zmizí bez slova. Falešně zelený běh z toho nevznikne, skutečně běží ta druhá — ale kdo bránu upravil dvakrát, přijde o první úpravu. Oprava: runner (a upgrade, který už odmítá dva klíče `gates:`) odmítne duplicitní id s exit 2. Malá práce, nespěchá.

Ověřeno 26. 12. 2026: chování drží i test `test-gates-edge-matrix.bats:155`.

### IMP-625 Nezapsaný výsledek bran není chyba
- pro: agenti
- priorita: nízká
- zapsáno: 2026-09-23, agent
- stav: čeká

Volající, který se dívá jen na návratový kód, vidí úspěch bez výsledku.

#### Pro agenty
**Report, který nejde zapsat, není chyba.** P097 krok 8 (tamtéž): s `--report-file` do nezapisovatelné složky vypíše runner holé `Permission denied` a vrátí exit kód verdiktu bran, takže volající, který kouká jen na `$?`, vidí úspěch bez reportu. Dnes to zachraňují volající (`aid-plan-fsm.sh` odmítne „produced no report"). Oprava: `|| { echo ERROR …; return 1; }` přímo u zápisu. Malá práce; hrozí jen u nového volajícího.

Ověřeno 26. 12. 2026: test `test-gates-edge-matrix.bats:237` to popisuje.

### IMP-626 Celkový výsledek bran se počítá na mnoha místech
- pro: agenti
- priorita: nízká
- zapsáno: 2026-09-23, agent
- stav: čeká

Výsledek je správný, ale těžko se to čte.

#### Pro agenty
**`overall` se v runneru přiřazuje na sedmi místech, než ho rozhodne jeden odvozený průchod.** Nález nezávislého čtení P097 (`docs/plans/P097-agent-reading.md`): výsledek je dnes správně (poslední odvozený průchod vyhraje, `test-gate-overall-derived.bats`), ale čtenář musí projít sedm přiřazení, aby to zjistil. Oprava: přiřazení smazat a nechat jen odvození. Refaktoring, střední práce, nespěchá.

Ověřeno 26. 12. 2026: dnes 13 přiřazení (původně 7).

### IMP-628 Chybí věta o starých hodnotách zdroje profilu
- pro: agenti
- priorita: nízká
- zapsáno: 2026-09-23, agent
- stav: čeká

Čtenář starého výsledku neví, že nové hodnoty znamenají totéž.

#### Pro agenty
**`profile_source` změnil hodnoty a nic nezaznamenává historii.** Tamtéž: staré reporty nesou `cli_flag` / `fsm_resolved`, nové `caller` / `none`; čtenář starých dat neví, že jde o totéž. Oprava: jedna věta v `docs/extending-aid.md` (oddíl Gates); mapování starých hodnot až ve chvíli, kdy staré reporty začne něco číst strojově. Malá práce.

Ověřeno 26. 12. 2026: `docs/extending-aid.md:2371` jmenuje jen nové hodnoty.

### IMP-629 Chybí návod, jak číst staré výsledky bran
- pro: agenti
- priorita: nízká
- zapsáno: 2026-09-23, agent
- stav: čeká

Starší výsledky obsahují pole, která už nikde nejsou vysvětlená.

#### Pro agenty
**Stará evidence nese `runtime_baseline` a `attempts`, které už nic nevysvětluje.** Tamtéž: po odstranění baseline (P097 krok 5) zůstávají v reportech před 2.103 pole, o kterých dokumentace mlčí, a akceptační běh P097 narazil na `attempts: 2` proti `max_retries: 0`. Oprava: odstavec „jak číst report před 2.103" v `docs/extending-aid.md`. Malá práce, nespěchá.

Ověřeno 26. 12. 2026: odstavec v `docs/extending-aid.md` není.

### IMP-652 Stránka značky jde servírovat z libovolného projektu
- pro: agenti
- priorita: nízká
- zapsáno: 2026-09-24, agent
- stav: čeká

Přijatá zbytková mez, zneužil by ji jen ten, kdo už má přístup k serveru.

#### Pro agenty
**P101 aid-ui-serve.sh: dvě zbytkové hranice (PM přijal 24. 9. 2026, volba A po cp3 kole 3).** (1) `forward` pustí přes VPN libovolný lokální port, jehož naslouchající proces má v příkazovém řádku slovo `impeccable` — silnější: ověřit `/proc/<pid>/exe` proti binárce Impeccable nebo se ptát jeho endpointu. (2) `brand` pustí kteroukoli složku, jejíž cesta končí na `docs/brand` a má `state.json` + `index.html` — silnější: jen `<projekt>/docs/brand`. Útočník je v obou případech volající se shellem na eco-dev, který si socat spustí sám; proto nespěchá. Nálezy Codex cp3 E-101-1_2 (`sha256:fa1a69db…`, `sha256:927fe6ef…`).

Ověřeno 26. 12. 2026: první bod padl (`forward` ve skriptu není), druhý trvá v `aid-ui-serve.sh:153`.

### IMP-681 V dokumentaci jsou stránky zrušených agentů
- pro: agenti
- priorita: nízká
- zapsáno: nevím, agent
- stav: čeká

Čtenář najde popis agentů, kteří už neexistují.

#### Pro agenty
**Zastaralé stránky agentů v Docusauru.** `/opt/eco/docs/docs/aid/agents/{curator,lessons-extractor,run-validator,quality-gates-runner,code-reviewer,docs-reviewer}.md` popisují agenty, které plugin nemá (v1/v2 z března 2026); P107 smazal jen stránky agentů, které P107 odstranil, a přepsal overview. Smazat nebo přepsat při příštím úklidu docs. Nespěchá.

Ověřeno 26. 12. 2026: stránky v repu dokumentace stále jsou.

### IMP-682 Nepoužívaný sken paměti jmenuje zakázané nástroje
- pro: agenti
- priorita: nízká
- zapsáno: nevím, agent
- stav: čeká

Nic ho nespouští. Přepsat, nebo smazat.

#### Pro agenty
**Paměťový sken projekt-scanneru (Mode C, Qdrant).** Přesunut beze změny do `reference/memory-scan-protocol.md` (P107): nic ho nespouští (`/aid-init` bod f píše paměť z controlleru), jmenuje zakázané nástroje `qdrant-brain` (globální CLAUDE.md: jen vulcan-memory), žádný projekt ho neprovedl. Rozhodnout: přepsat na vulcan-memory jako skill, nebo smazat. Nespěchá.

Ověřeno 26. 12. 2026: `reference/memory-scan-protocol.md` beze změny.

### IMP-704 Testy studia mají pevné porty
- pro: agenti
- priorita: nízká
- zapsáno: 2026-10-21, agent
- stav: čeká

Dva běhy na jednom stroji se můžou srazit a testy falešně spadnou.

#### Pro agenty
- Oblast: scripts/tests/bats/test-aid-ui-*.bats · druh: bug · původní priorita: low · zdroj: P118 H2, 21. 10. 2026
**Pevné porty testů se srazí s nočním CI na tomtéž stroji** (P118, 21. 10. 2026 02:30): runner `actions-runner-aid-orchestrator-2` pustil test-aid-ui-verify.bats souběžně s místním během, oba na 39927 - 15 falešných pádů. Sady mají přepínač `AID_UI_TEST_PREVIEW_PORT`, ale výchozí je pevný; brát volný port (jako WPORT v quality/client od P118) nebo zámek na stroj. Nespěchá, obejde se přepínačem.

Ověřeno 26. 12. 2026: jmenovaná sada už pevný port nemá, `test-aid-ui-serve.bats:9` a `test-aid-ui-launch.bats:57` ano.

### IMP-707 Stav plánu má jméno po zrušených etapách
- pro: agenti
- priorita: nízká
- zapsáno: 2026-11-01, agent
- stav: čeká

Rozhodnout, zda ho přejmenovat, nebo jen vysvětlit.

#### Pro agenty
- Oblast: scripts/lib/aid-plan-state.sh · druh: improvement · původní priorita: low · zdroj: P118 krok 7, 1. 11. 2026 (otázka agenta v mapě)
**Stav `EPIC_INTEGRATION` nese jméno po EPICích, které 3.0.0 zrušil.** Otázka agenta z procesní mapy života plánu (P118, 1. 11. 2026): každý plán tímto stavem prochází; rozhodnout, zda jméno přejmenovat (dopad na záznamy stavů a testy) nebo jen popsat. Nespěchá.

Ověřeno 26. 12. 2026: stav `EPIC_INTEGRATION` v kódu je.

### IMP-709 Jeden test závisí na nastavení počítače
- pro: agenti
- priorita: nízká
- zapsáno: 2026-11-01, agent
- stav: čeká

Na vývojovém serveru padá, i když je kód v pořádku.

#### Pro agenty
- Oblast: scripts/tests/bats/test-brainstorm-summary.bats · druh: bug · původní priorita: low · zdroj: P118 běh T1, 1. 11. 2026
**Test „approve waits until the page reached the PM“ padá při `AID_PM_PAGES=off`**: test nenastaví vlastní hodnotu proměnné, takže převezme prostředí hostu (eco-dev má off). Padá i na main; T1 se proto pouští přes `env -u AID_PM_PAGES`. Oprava: test si proměnnou nastaví sám.

Ověřeno 26. 12. 2026: `test-brainstorm-summary.bats:155` proměnnou nenastaví.

### IMP-710 Stránka o plánování popisuje starý postup
- pro: agenti
- priorita: nízká
- zapsáno: 2026-11-01, agent
- stav: čeká

Dokumentace mluví o otázkách po jedné, dnes chodí v jedné dávce.

#### Pro agenty
- Oblast: /opt/eco/docs/docs/aid/commands/aid-plan.md · druh: improvement · původní priorita: low · zdroj: P118 revize celku, 1. 11. 2026
**Stránka `/aid-plan` v Docusauru popisuje brainstorming zastarale** („ONE question at a time“, 9 kroků s otázkami); dnes je jedno plánované zastavení s dávkou otázek (P109+). P118 doplnil jen větu o mapách. Oprava: přepsat sekci Mode: Brainstorm podle commands/aid-plan.md.

Ověřeno 26. 12. 2026: `aid-plan.md:101` v repu dokumentace.

### IMP-713 Drobné zbytky z úprav závěru plánu
- pro: agenti
- priorita: nízká
- zapsáno: 2026-11-08, agent
- stav: čeká

Čtyři malé věci, každá při dalším zásahu do daného místa.

#### Pro agenty
Zbytky 3.16.0 (vědomě nepostaveno, `docs/plans/2026-11-08-3160-uzaver.md` §Změny při stavbě): `/aid-status` nehlásí neexistující `plugin_path`; `job_timeout` neříká dobu posledního průchodu téže brány; D1 vybírá plán podle jména (`-vision.md`), ne podle frontmatteru; K5 chybí test „start revizora na začátku dlouhého přepisu". Nízká priorita, každé při dalším dotyku. (8. 11. 2026)

Ověřeno 26. 12. 2026: kontrola cesty v `/aid-status` ani doba posledního průchodu nenalezeny.

### IMP-719 Měřicí úloha na GitHubu je červená a nikdo ji nečte
- pro: agenti
- priorita: nízká
- zapsáno: 2026-12-22, agent
- stav: čeká

Dohledat dvě padající sady, nebo úlohu zrušit.

#### Pro agenty
**Měřicí úloha CI `merge-path-hosted-shadow` je červená a nikdo ji nečte** (22. 12. 2026). Padala už na main v T0, takže T1 na stroji GitHubu nikdy neběžel; po opravě (varování Pythonu, `gawk`, prohlížeč) projde 44 ze 46 sad T1. Zbývá `test-aid-fsm` (step-criteria: `--force` does not waive an absent point) a `test-plan-diff-step` (foreign-read bez repo_roots; effective timeout) - na eco-dev procházejí s mawk i gawk, příčina neznámá. Úloha neblokuje. Dohledat, nebo úlohu zrušit, když se přesun na stroje GitHubu nechystá. Nízká.

Ověřeno 26. 12. 2026: úloha v CI je, příčina neznámá.

### IMP-730 Souhrn kalibrační kontroly se při chybě nevypíše
- pro: agenti
- priorita: nízká
- zapsáno: nevím, agent
- stav: čeká

Jednotlivé chyby vidět jsou, chybí jen závěrečný řádek.

#### Pro agenty
Staré číslo: IMP-154 (použité dvakrát, tahle položka dostala nové).
Původní název: verify.sh summary message lost when Python exits non-zero under set -e (E-056-2_3 curator)
- **Status:** pending
- **Priority:** low
- **Effort:** M
- **Source:** curator (E-056-2_3)
- **What:** In `ui-calibration-verify.sh`, the line `VERIFY_FAILURES=$(python3 - <<'PYEOF' ...)` runs a Python block that calls `sys.exit(1)` on failures. Under `set -euo pipefail`, this assignment causes bash to exit immediately when Python exits non-zero — so `PY_EXIT=$?` and the summary line `"ui-calibration-verify: N check(s) failed"` are never printed. The individual per-case failure messages (printed by Python to stderr) do reach the terminal and the exit code is correctly 1, so no silent failure occurs — but the structured summary message is lost.
- **Fix:** Change the assignment to `VERIFY_FAILURES=$(python3 - <<'PYEOF' ...) || PY_EXIT=$?` so bash treats a non-zero exit as handled. Then restructure: initialize `PY_EXIT=0` before the block, use `|| PY_EXIT=$?` to capture the failure, and proceed to the `if [[ $PY_EXIT -ne 0 ]]` branch. This preserves the summary message and remains consistent with `set -e` semantics.

Ověřeno 26. 12. 2026: `ui-calibration-verify.sh:13` běží se `set -e` a `PY_EXIT` se nastaví až po bloku.

### IMP-731 Kalibrační záznam vzhledu nemá horní mez případů
- pro: agenti
- priorita: nízká
- zapsáno: nevím, agent
- stav: čeká

Schéma hlídá nejmenší počet případů, ale ne největší.

#### Pro agenty
Staré číslo: IMP-155 (použité dvakrát, tahle položka dostala nové).
Původní název: Schema: ui-calibration-record allows more than 5 cases (no maxItems constraint) (E-056-2_3 curator)
- **Status:** pending
- **Priority:** low
- **Effort:** S
- **Source:** curator (E-056-2_3)
- **What:** `defaults/schemas/ui-calibration-record.schema.json` sets `minItems: 5` on the `cases` array but has no `maxItems`. A record with 6+ cases would pass schema validation even though the verifier and PM sign-off process assume exactly 5 cases (A/B/C/D-desktop/D-mobile). If the calibration suite is extended beyond 5 cases in the future, schema and verifier would diverge silently.
- **Fix:** Either add `maxItems: 5` (lock to exactly the current fixture set — safe for now, breaking if suite expands), or add an enum-style enum constraint on `case_id` values. Defer if suite expansion is anticipated; otherwise S-effort to add `maxItems: 5`.

Ověřeno 26. 12. 2026: schéma má `minItems` 5 a žádné `maxItems`.

### IMP-733 Stažení webu ověřuje adresu jen před spojením
- pro: agenti
- priorita: nízká
- zapsáno: 2026-10-07, agent
- stav: čeká

Mezi ověřením a spojením se adresa může změnit na vnitřní.

#### Pro agenty
Staré číslo: IMP-690 (použité dvakrát, tahle položka dostala nové).
aid-ui-sources.py --fetch-site: adresa se ověří (veřejná, http(s)) a urllib ji při spojení přeloží znovu - DNS rebinding mezi oběma kroky nástroj nechytí. Cesta: spojit se na ověřenou IP (vlastní opener s Host/SNI) nebo ověřit adresu z otevřeného spojení. Nízká priorita: běží na hostu agenta pro adresu, kterou jmenoval PM. (7. 10. 2026, nález bezpečnostní revize commitu 1fa6cd1b)

Ověřeno 26. 12. 2026: `aid-ui-sources.py:505-545` ji při spojení překládá znovu.

### IMP-627 Stav brány se rozhoduje na dvou místech
- pro: agenti
- priorita: nevím
- zapsáno: 2026-09-23, agent
- stav: čeká

Úprava jednoho místa je může rozejít.

#### Pro agenty
**Konečný stav řádku brány se rozhoduje na dvou vzdálených místech.** Tamtéž: `gate_row_normalize` (`lib/aid-gate-row.sh`) a přepis exit 2 → skip přímo v `aid-run-gates.sh`. Dnes se shodují; příští úprava jednoho z nich je rozejde. Oprava: přepis exit 2 přesunout do `gate_row_normalize`. Střední práce.

Ověřeno 26. 12. 2026: přepis exit 2 je dál v `aid-run-gates.sh:1778`.

### IMP-633 Brány nad stejnou verzí nejdou pustit znovu
- pro: agenti
- priorita: nevím
- zapsáno: 2026-09-23, agent
- stav: čeká

Když je výsledek červený kvůli prostředí, musí se starý soubor smazat ručně.

#### Pro agenty
**Opakovaný `plan-finalize --stage gates` nepustí brány znovu.** Když `gates_report.json` kandidáta existuje, jen ho znovu přečte („gates were NOT re-run") — červený výsledek z prostředí se tak nedá přepsat novým během bez ručního mazání. Oprava: po `freeze` stejného kandidáta nabídnout čistý běh, ne jen znovupřečtení.

Ověřeno 26. 12. 2026: `aid-plan-fsm.sh:4134` výsledek jen znovu přečte.

### IMP-636 Návrh časového limitu brány má nízký strop
- pro: agenti
- priorita: nevím
- zapsáno: 2026-09-23, agent
- stav: čeká

Pro nejdelší bránu nástroj nedokáže navrhnout dost času.

#### Pro agenty
**`gate_baseline_propose` má strop 3600 s** a nemůže navrhnout číslo, které potřebuje brána `bats_all` tohoto repa (5400 s). Oprava: strop zvednout nebo vztáhnout k měření, ne pevné číslo.

Ověřeno 26. 12. 2026: strop 3600 s v `aid-gate-runtime-baseline.sh`.

### IMP-641 Drobnosti z rozboru hlášení projektů
- pro: agenti
- priorita: nevím
- zapsáno: 2026-09-23, agent
- stav: čeká

Sbírka menších vad z projektů, část už je hotová.

#### Pro agenty
**Drobnosti z rozboru hlášení (K12).** `docs/plans/plugin-issues-triage-2026-09-23.md` oddíl K12: kolize čísel souborů (`Create:` existujícího souboru), testy, které krok rozbije, ztracený výsledek kroku po ztrátě kontextu, smazaný test zamaskovaný počtem, `queue.yaml` validita, Stop hook po kartě, krok vyžadující `main` v režimu plánové větve, pre-push hook v projektech, brainstorm bez plánu bez záznamu.

Ověřeno 26. 12. 2026: kolizi souborů hlídá B8, ostatní body jednotlivě neověřeny.

### IMP-649 Dořešit převzatá hlášení projektů bez rozhodnutí
- pro: agenti
- priorita: nevím
- zapsáno: nevím, agent
- stav: čeká

U převzatých hlášení chybí zapsané rozhodnutí.

#### Pro agenty
**Hlášení z projektů označená jen `PŘEVZATO` jsou po P099 znovu otevřená.** Sběrač je vypíše (acta 30+ bodů); roztřídit a zapsat rozhodnutí do souborů projektů.

Ověřeno 26. 12. 2026: značku nese v jednom projektu 57 řádků, v dalších 14 a 16; jednotlivě neověřeno.

### IMP-653 Kontrola plánu má dva falešné poplachy
- pro: agenti
- priorita: nevím
- zapsáno: 2026-09-24, agent
- stav: čeká

Hlásí odkazy ve vygenerovaných souborech a úpravy uvnitř dlouhých funkcí.

#### Pro agenty
**Kontrola plánu: dva falešné poplachy (B10, B2).** B10 bere každý soubor z `verification_pattern` jako mazaný (i `must_contain`) a počítá odkazy v `graphify-out/` (`aid-plan-check.sh:501`); B2 hlásí „funkce není poblíž" u úpravy uvnitř dlouhé funkce (`:379-384`). Oprava: B10 jen `must_not_exist` + `--exclude-dir=graphify-out`; B2 uznat řádek definice, pokud mezi ní a úpravou nezačíná jiná funkce (ne pevné okno). Hlášeno 2× (agents P008, P101). Triáž `docs/plans/plugin-issues-triage-2026-09-24.md` #4.

Ověřeno 26. 12. 2026: B10 už nebere `must_contain`, ale `graphify-out` nevynechává; B2 má dál pevné okno 40 řádků.

### IMP-654 Kontrola plánu nepozná stejné číslo migrace
- pro: agenti
- priorita: nevím
- zapsáno: 2026-09-24, agent
- stav: čeká

Dva plány mohou založit migraci se stejným číslem a jiným názvem.

#### Pro agenty
**Kolize čísel migrací.** B8 (`aid-plan-check.sh:485`) chytí jen stejnou cestu; `0030_jiny.py` proti `0030_vat.py` ne. Oprava: stejná číselná předpona `^[0-9]{3,}_` ve stejné složce = blok (použít `$REPO_FILES`). ACTA #6, skutečný incident. Triáž 24. 9. #13.

Ověřeno 26. 12. 2026: B8 porovnává jen celou cestu.

### IMP-661 Domluva bez plánu nezanechá záznam
- pro: agenti
- priorita: nevím
- zapsáno: 2026-09-04, agent
- stav: čeká

Když se po domluvě rovnou vyvíjí, výsledek domluvy není v gitu.

#### Pro agenty
**Brainstorming bez plánu nezanechá záznam v gitu.** jiný projekt 4. 9. Oprava: `approve` uloží interim do `.aid-o/plans/brainstorm/P{NNN}.md` (podsložka — `aid_lifecycle_plan_file` bere první `P{NNN}-*.md`, soubor vedle plánu by četl jako plán); `skills/brainstorming.md` „rovnou vývoj → approve". Triáž 24. 9. #15.

Ověřeno 26. 12. 2026: `cmd_approve` ukládá jen vizi.

### IMP-664 Kritéria s pevným počtem testů zastarají
- pro: agenti
- priorita: nevím
- zapsáno: 2026-09-24, agent
- stav: čeká

Po opravě se počet změní a kritérium přestane platit.

#### Pro agenty
**Kritéria přijetí s pevnými počty testů zastarají.** „4/4" po opravném kole neplatí (P101). Oprava: plan-writing — „všechny prošly, 0 selhalo", nikdy N/N. Triáž 24. 9. II #15.

Ověřeno 26. 12. 2026: pravidlo v `skills/plan-writing.md` není.

### IMP-665 Vyčerpaný limit druhého modelu se zkouší pořád dokola
- pro: agenti
- priorita: nevím
- zapsáno: 2026-09-24, agent
- stav: čeká

Limit, o kterém se ví od rána, se ověřuje v každém kole znovu.

#### Pro agenty
**Negativní sonda Codexu platí jen 600 s.** Limit známý od rána se sonduje znovu v každém kole (lib/aid-codex-transport.sh:71). Oprava: výsledek rate_limited držet ~60 min. Triáž 24. 9. II #11.

Ověřeno 26. 12. 2026: platnost je dál 600 s.

### IMP-668 Kontrola vydání se dívá do hlavní kopie
- pro: agenti
- priorita: nevím
- zapsáno: 2026-09-24, agent
- stav: čeká

Má se dívat na kopii běhu. Jen pozoruje, nic neblokuje.

#### Pro agenty
**release-policy v režimu EPIC soudí čistotu hlavní kopie** (aid-fsm.sh:6148, bez --tree); jen pozoruje, neblokuje. Oprava jako M1: předat strom běhu. Triáž 24. 9. III M1.

Ověřeno 26. 12. 2026: `aid-fsm.sh:6483` volá bez `--tree`.

### IMP-688 Závěr zahazuje nálezy z jiného repozitáře
- pro: agenti
- priorita: nevím
- zapsáno: nevím, agent
- stav: odloženo: až měření ukáže, že to trvá

Nález s odkazem do jiného repozitáře padne na formě.

#### Pro agenty
**Pravidlo důkazů u závěrečné kontroly pro cesty v jiném repozitáři.** P010 CP7: všech 18 vážných nálezů Codexu padlo na formě, protože citoval `/opt/eco/docs` (jiný repo než kandidát). 2.114.0 je dovolí vyřídit rozhodnutím (`dispute --checkpoint cp7`) a měří `codex_form_invalid`. Až číslo v dalších plánech ukáže, že to přetrvává, rozhodnout: citace do deklarovaných cizích repozitářů povolit, nebo revizorům říct, ať je nehlásí. ČEKÁ NA DŮKAZ.

Ověřeno 26. 12. 2026: měření existuje, pravidlo se nezměnilo.

### IMP-690 Přehled běžících náhledů nevidí ty po aktualizaci
- pro: agenti
- priorita: nevím
- zapsáno: 2026-10-06, agent
- stav: čeká

Náhled spuštěný starší verzí se v seznamu neukáže a zůstane běžet.

#### Pro agenty
**`stop-server.sh --list/--stale` nevidí companiony ze smazaného adresáře pluginu.** 6. 10. 2026: 8 z 12 běžících companionů má cwd `…/brainstorm-server (deleted)` (aktualizace pluginu smazala cache starší verze), kontrola `*/brainstorm-server` je přeskočí. Oprava: ořezat příponu ` (deleted)` z `readlink /proc/<pid>/cwd`. Do 2.114.1. PM 6. 10.: staré companiony nechat běžet (B).

Ověřeno 26. 12. 2026: `stop-server.sh:19` příponu ` (deleted)` neořezává.

### IMP-712 Změna plánu během závěru projde bez povšimnutí
- pro: agenti
- priorita: nevím
- zapsáno: 2026-11-08, agent
- stav: čeká

Upravený plán se při dalším pokusu vezme jako součást dodávky.

#### Pro agenty
Freeze nehlídá změnu plánu mezi pokusy uzávěru: agents P017 pokus 3 vzal změnu `.aid-o/plans/P017-*.md` tiše jako `delivery`. Oprava: porovnat se zapečetěnými bajty plánu (plan-run seal), změna mimo náhradní měření (3.16.0 `aid-ac-substitute.sh`) = PM se stvrzenkou. (8. 11. 2026, revize zadání 3.16.0)

Ověřeno 26. 12. 2026: otisk plánu hlídá jen začátek běhu (`aid-plan-fsm.sh:10016`).

### IMP-714 Ověřit délku testů před sloučením
- pro: agenti
- priorita: nevím
- zapsáno: 2026-11-08, agent
- stav: čeká

Při zátěži trvaly 9,5 minuty, strop je 10.

#### Pro agenty
T1 cesta k merge po 3.16.0 trvala 9,5 min při zátěži 10-15 (souběžný testbed); rozpočet T1 450 s ověří noční deník. Když přetáhne, `aid-test-tier-assign.sh` přesune nejdražší (IMP-711 jádro). (8. 11. 2026)

Ověřeno 26. 12. 2026: rozpočet podle nočních běhů neověřen.

### IMP-715 Zbytky živého náhledu obrazovek
- pro: agenti
- priorita: nevím
- zapsáno: 2026-11-08, agent
- stav: čeká

Hlavně chybí vyzkoušení na skutečné aplikaci.

#### Pro agenty
Zbytky 3.17.0 živého náhledu (`docs/plans/2026-11-08-3170-zivy-nahled.md` §Po revizi): doba života proxy (`lifetime.js`), zastavení po `answers`, Tailwind v4 `@source` v kopii, `stop-server.sh --stale` o proxy; NEOVĚŘENO naživo na skutečné aplikaci (HMR přes proxy, přihlášení přes dev API) - ověřit při příštím návrhu obrazovky ve jiný projekt (potřebuje `ui.live` v jeho project.yaml). (8. 11. 2026)

Ověřeno 26. 12. 2026: `lifetime.js` řeší jen companion.

## Hotové
- IMP-001 2026-12-26 Ukázky postupů pro složitější běhy - neplatí, staré příkazy a dovednosti zrušila přestavba z 3. 3. 2026
- IMP-002 2026-12-26 Uložit doporučení k prostředí do plánu - neplatí, staré příkazy a dovednosti zrušila přestavba z 3. 3. 2026
- IMP-003 2026-12-26 Pravidla pro kontejnery na jednom místě - neplatí, staré příkazy a dovednosti zrušila přestavba z 3. 3. 2026
- IMP-004 2026-12-26 Brána na shodu čísla verze - neplatí, staré příkazy a dovednosti zrušila přestavba z 3. 3. 2026
- IMP-005 2026-12-26 Popis příkazu pro brainstorming bez předkroků - neplatí, staré příkazy a dovednosti zrušila přestavba z 3. 3. 2026
- IMP-006 2026-12-26 Druhá etapa chytrých postupů - neplatí, staré příkazy a dovednosti zrušila přestavba z 3. 3. 2026
- IMP-007 2026-12-26 Dva různé popisy přizpůsobení ukázky - neplatí, staré příkazy a dovednosti zrušila přestavba z 3. 3. 2026
- IMP-008 2026-12-26 Rozdělit dlouhou dovednost pro brainstorming - vyřešeno, ověřeno v kódu
- IMP-009 2026-12-26 Nastavení přeskočí napojení na chat - neplatí, staré příkazy a dovednosti zrušila přestavba z 3. 3. 2026
- IMP-011 2026-12-26 Přehled plánu ukazuje málo podrobností - neplatí, staré příkazy a dovednosti zrušila přestavba z 3. 3. 2026
- IMP-012 2026-12-26 Dělení práce odděluje server a obrazovky - neplatí, staré příkazy a dovednosti zrušila přestavba z 3. 3. 2026
- IMP-013 2026-12-26 Jemnější dělení kroků - neplatí, staré příkazy a dovednosti zrušila přestavba z 3. 3. 2026
- IMP-014 2026-12-26 Vyzkoušet oddělené kopie na souběžné práci - neplatí, staré příkazy a dovednosti zrušila přestavba z 3. 3. 2026
- IMP-015 2026-12-26 Zkouška propojení s pamětí od začátku do konce - neplatí, staré příkazy a dovednosti zrušila přestavba z 3. 3. 2026
- IMP-016 2026-12-26 Popsat úsporný tvar manifestu - neplatí, staré příkazy a dovednosti zrušila přestavba z 3. 3. 2026
- IMP-017 2026-12-26 Ověřit oddělené kopie při souběžném běhu - neplatí, staré příkazy a dovednosti zrušila přestavba z 3. 3. 2026
- IMP-028 2026-12-26 Zadání agentů bez značek nedůvěryhodného obsahu - neplatí, staré příkazy a dovednosti zrušila přestavba z 3. 3. 2026
- IMP-029 2026-12-26 Tři zastaralé cesty v pokynech - neplatí, staré příkazy a dovednosti zrušila přestavba z 3. 3. 2026
- IMP-030 2026-12-26 Odkazy na neexistující šablony - neplatí, staré příkazy a dovednosti zrušila přestavba z 3. 3. 2026
- IMP-031 2026-12-26 Ručně psané počty příkazů a dovedností - neplatí, staré příkazy a dovednosti zrušila přestavba z 3. 3. 2026
- IMP-032 2026-12-26 Verze na dvou místech bez kontroly - vyřešeno, ověřeno v kódu
- IMP-033 2026-12-26 Obnovení přeskočí rozdělanou práci - neplatí, staré příkazy a dovednosti zrušila přestavba z 3. 3. 2026
- IMP-034 2026-12-26 Dva různé zápisy zákazu přepnutí uživatele - neplatí, staré příkazy a dovednosti zrušila přestavba z 3. 3. 2026
- IMP-036 2026-12-26 Vydání v automatickém režimu popsané dvakrát - neplatí, staré příkazy a dovednosti zrušila přestavba z 3. 3. 2026
- IMP-037 2026-12-26 Příliš dlouhý popis řízení běhu - neplatí, staré příkazy a dovednosti zrušila přestavba z 3. 3. 2026
- IMP-038 2026-12-26 Eskalace bez náhradní cesty při výpadku paměti - neplatí, staré příkazy a dovednosti zrušila přestavba z 3. 3. 2026
- IMP-039 2026-12-26 Popis eskalace v chatu bez čtvrté volby - neplatí, staré příkazy a dovednosti zrušila přestavba z 3. 3. 2026
- IMP-040 2026-12-26 Schválení četlo audit, který ještě nevznikl - neplatí, staré příkazy a dovednosti zrušila přestavba z 3. 3. 2026
- IMP-041 2026-12-26 Nejde poznat, kdo udělil oprávnění - neplatí, staré příkazy a dovednosti zrušila přestavba z 3. 3. 2026
- IMP-042 2026-12-26 Zákazy příkazů šly obejít pořadím přepínačů - neplatí, staré příkazy a dovednosti zrušila přestavba z 3. 3. 2026
- IMP-047 2026-12-26 Pravidla pro stavbu dovedností hlídá program - vyřešeno, ověřeno v kódu
- IMP-048 2026-12-26 Nabídnout rovnou spuštění po přípravě běhu - neplatí, staré příkazy a dovednosti zrušila přestavba z 3. 3. 2026
- IMP-051 2026-12-26 Selhání zápisu nápadů bez ošetření - neplatí, přehledová aplikace odešla z AID 1. 11. 2026
- IMP-052 2026-12-26 Úprava nápadu mohla přepsat chráněné údaje - neplatí, přehledová aplikace odešla z AID 1. 11. 2026
- IMP-053 2026-12-26 Rozdílný tvar zpráv při přehrání - neplatí, přehledová aplikace odešla z AID 1. 11. 2026
- IMP-054 2026-12-26 Dva současné zápisy nápadů - neplatí, přehledová aplikace odešla z AID 1. 11. 2026
- IMP-055 2026-12-26 Pevná výška panelu - neplatí, přehledová aplikace odešla z AID 1. 11. 2026
- IMP-056 2026-12-26 Tlačítko pro založení plánu nic nedělalo - neplatí, přehledová aplikace odešla z AID 1. 11. 2026
- IMP-058 2026-12-26 Zpráva pro asistenta bez omezení délky - neplatí, přehledová aplikace odešla z AID 1. 11. 2026
- IMP-060 2026-12-26 Neukončený proud zpráv po zavření panelu - neplatí, přehledová aplikace odešla z AID 1. 11. 2026
- IMP-061 2026-12-26 Pomalý zápis dlouhých rozhovorů - neplatí, přehledová aplikace odešla z AID 1. 11. 2026
- IMP-062 2026-12-26 Pomalý seznam rozhovorů - neplatí, přehledová aplikace odešla z AID 1. 11. 2026
- IMP-063 2026-12-26 Záměna projektů v mezipaměti - neplatí, přehledová aplikace odešla z AID 1. 11. 2026
- IMP-064 2026-12-26 Zápis fronty se mohl přerušit v půlce - neplatí, přehledová aplikace odešla z AID 1. 11. 2026
- IMP-065 2026-12-26 Výběr rozhovoru bez ovládání z klávesnice - neplatí, přehledová aplikace odešla z AID 1. 11. 2026
- IMP-066 2026-12-26 Chybějící testy proudu zpráv - neplatí, přehledová aplikace odešla z AID 1. 11. 2026
- IMP-068 2026-12-26 Tlačítko pro stažení archivu nic nedělalo - neplatí, přehledová aplikace odešla z AID 1. 11. 2026
- IMP-069 2026-12-26 Klik na upozornění obcházel navigaci - neplatí, přehledová aplikace odešla z AID 1. 11. 2026
- IMP-070 2026-12-26 Vypnutá upozornění se po obnovení stránky zapnula - neplatí, přehledová aplikace odešla z AID 1. 11. 2026
- IMP-071 2026-12-26 Zbytečná podmínka u upozornění - neplatí, přehledová aplikace odešla z AID 1. 11. 2026
- IMP-072 2026-12-26 Hledání bez omezení počtu dotazů - neplatí, přehledová aplikace odešla z AID 1. 11. 2026
- IMP-073 2026-12-26 Výsledky hledání bez okolních řádků - neplatí, přehledová aplikace odešla z AID 1. 11. 2026
- IMP-074 2026-12-26 Nevysvětlené omezení na pět běhů - neplatí, přehledová aplikace odešla z AID 1. 11. 2026
- IMP-075 2026-12-26 Časová osa tiše uřízla dlouhé plány - neplatí, přehledová aplikace odešla z AID 1. 11. 2026
- IMP-076 2026-12-26 Obrazovka průběhu bez testů - neplatí, přehledová aplikace odešla z AID 1. 11. 2026
- IMP-077 2026-12-26 Pokyny jmenovaly soubor, který agenti nevyráběli - neplatí, staré příkazy a dovednosti zrušila přestavba z 3. 3. 2026
- IMP-078 2026-12-26 Chybějící odkaz na automatický režim - neplatí, staré příkazy a dovednosti zrušila přestavba z 3. 3. 2026
- IMP-079 2026-12-26 Soubory bez přípony se braly jako složky - neplatí, etapy, fronta a tehdejší závěrečná kontrola z AID odešly
- IMP-080 2026-12-26 Neověřená cesta u auditu - neplatí, přehledová aplikace odešla z AID 1. 11. 2026
- IMP-081 2026-12-26 Neověřená cesta při spuštění běhu - neplatí, přehledová aplikace odešla z AID 1. 11. 2026
- IMP-082 2026-12-26 Neověřená cesta u souborů běhu - neplatí, přehledová aplikace odešla z AID 1. 11. 2026
- IMP-083 2026-12-26 Nastavení serveru na třech místech - neplatí, přehledová aplikace odešla z AID 1. 11. 2026
- IMP-084 2026-12-26 Ručně psaný počet otevřených položek - vyřešeno, ověřeno v kódu
- IMP-085 2026-12-26 Automatické vyhodnocení dodržování pravidel - vyřešeno, ověřeno v kódu
- IMP-086 2026-12-26 Otázky při brainstormingu chodí najednou - vyřešeno, ověřeno v kódu
- IMP-087 2026-12-26 Dlouhý plán nešel převést na běh - neplatí, etapy, fronta a tehdejší závěrečná kontrola z AID odešly
- IMP-088 2026-12-26 Převod odmítal platnou roli - neplatí, etapy, fronta a tehdejší závěrečná kontrola z AID odešly
- IMP-094 2026-12-26 Zkouška kontroly plánu i na špatném vzorku - vyřešeno, ověřeno v kódu
- IMP-096 2026-12-26 Zastaralý příklad typu plánu - vyřešeno, ověřeno v kódu
- IMP-098 2026-12-26 Zkouška, která ověřovala sama sebe - vyřešeno, ověřeno v kódu
- IMP-099 2026-12-26 Rozsah předběžné kontroly popsaný - vyřešeno, ověřeno v kódu
- IMP-101 2026-12-26 Chybějící kontroly v seznamu závažností - vyřešeno, ověřeno v kódu
- IMP-102 2026-12-26 Počítání kritérií zakrylo prázdný soubor - vyřešeno, ověřeno v kódu
- IMP-103 2026-12-26 Testy neposílají skutečná upozornění - vyřešeno, ověřeno v kódu
- IMP-104 2026-12-26 Popis sliboval zápis za všech okolností - vyřešeno, ověřeno v kódu
- IMP-105 2026-12-26 Test vypnutého upozornění, volba už neexistuje - vyřešeno, ověřeno v kódu
- IMP-106 2026-12-26 Test zprávy o dodávce bez úvodu - vyřešeno, ověřeno v kódu
- IMP-107 2026-12-26 Hotové kontroly vedené jako plánované - vyřešeno, ověřeno v kódu
- IMP-108 2026-12-26 Hledání závislé na verzi nástroje - vyřešeno, ověřeno v kódu
- IMP-115 2026-12-26 Odkaz na verzi, která nevyšla - vyřešeno, ověřeno v kódu
- IMP-116 2026-12-26 Nové řádky registru s jiným typem hodnoty - vyřešeno, ověřeno v kódu
- IMP-117 2026-12-26 Záporný počet stop prošel kontrolou - vyřešeno, ověřeno v kódu
- IMP-118 2026-12-26 Číslování závěrečných kroků - vyřešeno, ověřeno v kódu
- IMP-119 2026-12-26 Kontrola plánu četla údaje z textu - vyřešeno, ověřeno v kódu
- IMP-122 2026-12-26 Dva stavy pro hotový krok - neplatí, přehledová aplikace odešla z AID 1. 11. 2026
- IMP-125 2026-12-26 Chybějící balíčky aplikace - neplatí, přehledová aplikace odešla z AID 1. 11. 2026
- IMP-126 2026-12-26 Překlep v číslu verze balíčku - neplatí, přehledová aplikace odešla z AID 1. 11. 2026
- IMP-127 2026-12-26 Druhá čtečka auditu vedle sdílené - neplatí, přehledová aplikace odešla z AID 1. 11. 2026
- IMP-128 2026-12-26 Špatný popisek zdroje blokujících nálezů - neplatí, přehledová aplikace odešla z AID 1. 11. 2026
- IMP-129 2026-12-26 Načtená data se hned zahodila - neplatí, přehledová aplikace odešla z AID 1. 11. 2026
- IMP-130 2026-12-26 Zbytečné odložené načtení modulu - neplatí, přehledová aplikace odešla z AID 1. 11. 2026
- IMP-131 2026-12-26 Stejné pomocné funkce ve třech modulech - neplatí, přehledová aplikace odešla z AID 1. 11. 2026
- IMP-132 2026-12-26 Popis funkce neodpovídal kódu - neplatí, přehledová aplikace odešla z AID 1. 11. 2026
- IMP-133 2026-12-26 Kontroly dodávky nedostávaly potřebné údaje - neplatí, etapy, fronta a tehdejší závěrečná kontrola z AID odešly
- IMP-134 2026-12-26 Kontroly dodávky chyběly v registru - neplatí, etapy, fronta a tehdejší závěrečná kontrola z AID odešly
- IMP-135 2026-12-26 Prázdná složka se zkušebními daty - neplatí, etapy, fronta a tehdejší závěrečná kontrola z AID odešly
- IMP-137 2026-12-26 Osiřelé staré obrazovky - neplatí, přehledová aplikace odešla z AID 1. 11. 2026
- IMP-138 2026-12-26 Stejná funkce času na osmi místech - neplatí, přehledová aplikace odešla z AID 1. 11. 2026
- IMP-139 2026-12-26 Nepoužívaná funkce v přehledu aktivity - neplatí, přehledová aplikace odešla z AID 1. 11. 2026
- IMP-140 2026-12-26 Test funkce času - neplatí, přehledová aplikace odešla z AID 1. 11. 2026
- IMP-141 2026-12-26 Jeden test celého serveru - neplatí, přehledová aplikace odešla z AID 1. 11. 2026
- IMP-142 2026-12-26 Zkušební data v sestavení - neplatí, přehledová aplikace odešla z AID 1. 11. 2026
- IMP-143 2026-12-26 Sjednotit načítání projektů - neplatí, přehledová aplikace odešla z AID 1. 11. 2026
- IMP-144 2026-12-26 Společná funkce pro čas česky - neplatí, přehledová aplikace odešla z AID 1. 11. 2026
- IMP-145 2026-12-26 Společné tabulky stavů - neplatí, přehledová aplikace odešla z AID 1. 11. 2026
- IMP-146 2026-12-26 Stejná funkce stavu na dvou místech - neplatí, přehledová aplikace odešla z AID 1. 11. 2026
- IMP-147 2026-12-26 Společná ochrana úložiště prohlížeče - neplatí, přehledová aplikace odešla z AID 1. 11. 2026
- IMP-148 2026-12-26 Barvy štítků podle návrhu - neplatí, přehledová aplikace odešla z AID 1. 11. 2026
- IMP-149 2026-12-26 Společné tlačítko záložky - neplatí, přehledová aplikace odešla z AID 1. 11. 2026
- IMP-150 2026-12-26 Sjednotit přepínací prvky - neplatí, přehledová aplikace odešla z AID 1. 11. 2026
- IMP-151 2026-12-26 Společná funkce pro české množné číslo - neplatí, přehledová aplikace odešla z AID 1. 11. 2026
- IMP-152 2026-12-26 Dvojí popis stejné události - neplatí, přehledová aplikace odešla z AID 1. 11. 2026
- IMP-153 2026-12-26 Neznámý podíl se ukazoval jako nula - neplatí, přehledová aplikace odešla z AID 1. 11. 2026
- IMP-154 2026-12-26 Dvě nepoužité proměnné v kontrole čísel - neplatí, tehdejší kontrola plánu odešla 18. 9. 2026
- IMP-155 2026-12-26 Složitý zápis cesty k plánu - neplatí, tehdejší kontrola plánu odešla 18. 9. 2026
- IMP-156 2026-12-26 Popis kontroly nejmenoval svůj skript - neplatí, tehdejší kontrola plánu odešla 18. 9. 2026
- IMP-157 2026-12-26 Dočasná složka testu podle čísla procesu - neplatí, tehdejší kontrola plánu odešla 18. 9. 2026
- IMP-158 2026-12-26 Test chybějícího plánu - neplatí, tehdejší kontrola plánu odešla 18. 9. 2026
- IMP-159 2026-12-26 Nepovinné pole se bralo jako povinné - neplatí, tehdejší kontrola plánu odešla 18. 9. 2026
- IMP-160 2026-12-26 Pomalé skládání vazeb - neplatí, tehdejší kontrola plánu odešla 18. 9. 2026
- IMP-161 2026-12-26 Nepřesná věta o blokování - vyřešeno, ověřeno v kódu
- IMP-162 2026-12-26 Chybějící varování u změny obrazovky - neplatí, etapy, fronta a tehdejší závěrečná kontrola z AID odešly
- IMP-163 2026-12-26 Test převodu kroku s obrazovkou - neplatí, etapy, fronta a tehdejší závěrečná kontrola z AID odešly
- IMP-164 2026-12-26 Kontrola vzhledu bez odkazu na pravidlo - vyřešeno, ověřeno v kódu
- IMP-165 2026-12-26 Stejná funkce ve dvou převodnících - neplatí, etapy, fronta a tehdejší závěrečná kontrola z AID odešly
- IMP-166 2026-12-26 Číslo plánu s pomlčkou - neplatí, etapy, fronta a tehdejší závěrečná kontrola z AID odešly
- IMP-167 2026-12-26 Pokyn k přehledu verzí neseděl na repozitář - vyřešeno, ověřeno v kódu
- IMP-168 2026-12-26 Kontrola zlomků kritérií měla mezeru - vyřešeno, ověřeno v kódu
- IMP-169 2026-12-26 Řádek registru bez přesného místa - vyřešeno, ověřeno v kódu
- IMP-170 2026-12-26 Dvojí jména pomocných funkcí - neplatí, etapy, fronta a tehdejší závěrečná kontrola z AID odešly
- IMP-171 2026-12-26 Zastaralá čísla řádků u kontrol - neplatí, etapy, fronta a tehdejší závěrečná kontrola z AID odešly
- IMP-172 2026-12-26 Výpis přihlášení se zapisoval celý - neplatí, etapy, fronta a tehdejší závěrečná kontrola z AID odešly
- IMP-173 2026-12-26 Popis kontroly sliboval víc, než uměla - neplatí, etapy, fronta a tehdejší závěrečná kontrola z AID odešly
- IMP-174 2026-12-26 Povinná pole se neověřovala - neplatí, etapy, fronta a tehdejší závěrečná kontrola z AID odešly
- IMP-175 2026-12-26 Zkušební data bez testu - neplatí, etapy, fronta a tehdejší závěrečná kontrola z AID odešly
- IMP-176 2026-12-26 Otisky se kontrolovaly jen tvarem - neplatí, etapy, fronta a tehdejší závěrečná kontrola z AID odešly
- IMP-179 2026-12-26 Změna pokynů agenta platila až v dalším běhu - neplatí, etapy, fronta a tehdejší závěrečná kontrola z AID odešly
- IMP-180 2026-12-26 Test hledal text, který už neexistoval - neplatí, etapy, fronta a tehdejší závěrečná kontrola z AID odešly
- IMP-181 2026-12-26 Dva staré pády převodu plánu - neplatí, etapy, fronta a tehdejší závěrečná kontrola z AID odešly
- IMP-182 2026-12-26 Popis otisku neodpovídal výpočtu - neplatí, etapy, fronta a tehdejší závěrečná kontrola z AID odešly
- IMP-185 2026-12-26 Nezávislost se měřila možností, ne skutečností - neplatí, etapy, fronta a tehdejší závěrečná kontrola z AID odešly
- IMP-186 2026-12-26 Přepínače kontrol bez záznamu - neplatí, etapy, fronta a tehdejší závěrečná kontrola z AID odešly
- IMP-188 2026-12-26 Pět míst přepisovalo stejný soubor - neplatí, etapy, fronta a tehdejší závěrečná kontrola z AID odešly
- IMP-189 2026-12-26 Větev běhu bez pozdější opravy - vyřešeno, ověřeno v kódu
- IMP-190 2026-12-26 Závěrečná zpráva s vyřešenými body - neplatí, etapy, fronta a tehdejší závěrečná kontrola z AID odešly
- IMP-192 2026-12-26 Jedno pravidlo, kam patří zprávy o dodávce - vyřešeno, ověřeno v kódu
- IMP-193 2026-12-26 Tabulka vstupů slibovala víc, než kontrola blokovala - neplatí, etapy, fronta a tehdejší závěrečná kontrola z AID odešly
- IMP-194 2026-12-26 Druhá verze stejné funkce v souhrnu - vyřešeno, ověřeno v kódu
- IMP-195 2026-12-26 Špatný počet tříd odchylek v popisu - neplatí, etapy, fronta a tehdejší závěrečná kontrola z AID odešly
- IMP-196 2026-12-26 Dvě nezávislé kontroly měly stejný text - neplatí, etapy, fronta a tehdejší závěrečná kontrola z AID odešly
- IMP-197 2026-12-26 Agent zapsal přímo do hlavní větve - vyřešeno, ověřeno v kódu
- IMP-198 2026-12-26 Dvakrát použitá čísla v backlogu - vyřešeno, ověřeno v kódu
- IMP-201 2026-12-26 Kosmetická změna zneplatnila důkazy - vyřešeno, ověřeno v kódu
- IMP-202 2026-12-26 Ručně psaný souhrn oprav rozsahu - neplatí, etapy, fronta a tehdejší závěrečná kontrola z AID odešly
- IMP-203 2026-12-26 Poznámka bez konkrétní práce, zamítnuto - vyřešeno, ověřeno v kódu
- IMP-204 2026-12-26 Výjimka jen pro vysoké riziko - neplatí, etapy, fronta a tehdejší závěrečná kontrola z AID odešly
- IMP-205 2026-12-26 Pravidla rizika psaná na dvou místech - neplatí, etapy, fronta a tehdejší závěrečná kontrola z AID odešly
- IMP-206 2026-12-26 Zápis do paměti bez ukázky - neplatí, etapy, fronta a tehdejší závěrečná kontrola z AID odešly
- IMP-207 2026-12-26 Odkaz na kontrolu z budoucnosti - neplatí, etapy, fronta a tehdejší závěrečná kontrola z AID odešly
- IMP-208 2026-12-26 Zapomenutý dočasný soubor po chybě - vyřešeno, ověřeno v kódu
- IMP-209 2026-12-26 Předvídatelné jméno dočasného souboru - vyřešeno, ověřeno v kódu
- IMP-211 2026-12-26 Odkaz na neexistujícího volajícího - vyřešeno, ověřeno v kódu
- IMP-212 2026-12-26 Zapomenutá poznámka v kódu - vyřešeno, ověřeno v kódu
- IMP-213 2026-12-26 Úprava gitignore jen z jednoho místa - neplatí, etapy, fronta a tehdejší závěrečná kontrola z AID odešly
- IMP-214 2026-12-26 Výpis neukázal doporučený postup - neplatí, etapy, fronta a tehdejší závěrečná kontrola z AID odešly
- IMP-215 2026-12-26 Rezervované číslo verze - vyřešeno, ověřeno v kódu
- IMP-216 2026-12-26 Příliš dlouhá funkce měření bran - vyřešeno, ověřeno v kódu
- IMP-217 2026-12-26 Dva agenti bez hlavičky - vyřešeno, ověřeno v kódu
- IMP-218 2026-12-26 Stav etapy se po dokončení neměnil - neplatí, etapy, fronta a tehdejší závěrečná kontrola z AID odešly
- IMP-219 2026-12-26 Dva různé údaje o čerstvosti - neplatí, etapy, fronta a tehdejší závěrečná kontrola z AID odešly
- IMP-220 2026-12-26 Počet pokusů o jeden vyšší - vyřešeno, ověřeno v kódu
- IMP-221 2026-12-26 Pravidelná kontrola celého repozitáře - vyřešeno, ověřeno v kódu
- IMP-223 2026-12-26 Padající sada bran, 15 z 15 případů prochází - vyřešeno, ověřeno v kódu
- IMP-224 2026-12-26 Přehled změn bez dvou oprav - vyřešeno, ověřeno v kódu
- IMP-225 2026-12-26 Kontrola hledala schválení, které nevznikalo - neplatí, etapy, fronta a tehdejší závěrečná kontrola z AID odešly
- IMP-227 2026-12-26 Rozpor, kolik souborů má kurátor zapsat - neplatí, etapy, fronta a tehdejší závěrečná kontrola z AID odešly
- IMP-229 2026-12-26 Ručně vedený seznam ploch vydání - neplatí, etapy, fronta a tehdejší závěrečná kontrola z AID odešly
- IMP-231 2026-12-26 Staré volání v sadě bran, 15 z 15 případů prochází - vyřešeno, ověřeno v kódu
- IMP-232 2026-12-26 Jednotné uzavření plánu a srovnání starých - vyřešeno, ověřeno v kódu
- IMP-233 2026-12-26 Kontrola hledala výsledek bran jinde - neplatí, etapy, fronta a tehdejší závěrečná kontrola z AID odešly
- IMP-234 2026-12-26 Revizor nedostal seznam změněných souborů - neplatí, etapy, fronta a tehdejší závěrečná kontrola z AID odešly
- IMP-235 2026-12-26 Výčet nepovedených bran nebyl úplný - neplatí, etapy, fronta a tehdejší závěrečná kontrola z AID odešly
- IMP-236 2026-12-26 Nepodporované podmínky ve schématu odpovědi - neplatí, etapy, fronta a tehdejší závěrečná kontrola z AID odešly
- IMP-237 2026-12-26 Zkušební data s neplatným vlastníkem - neplatí, etapy, fronta a tehdejší závěrečná kontrola z AID odešly
- IMP-238 2026-12-26 Jméno modelu se nedalo zjistit z výstupu - neplatí, etapy, fronta a tehdejší závěrečná kontrola z AID odešly
- IMP-239 2026-12-26 Neotestované poruchy zkušebního modelu - neplatí, etapy, fronta a tehdejší závěrečná kontrola z AID odešly
- IMP-240 2026-12-26 Kontrola odpovědi nehlásila chybějící pole - neplatí, etapy, fronta a tehdejší závěrečná kontrola z AID odešly
- IMP-241 2026-12-26 Mrtvý kód v předání kontroly - neplatí, etapy, fronta a tehdejší závěrečná kontrola z AID odešly
- IMP-242 2026-12-26 Neúplná vazba otisku vstupu - neplatí, etapy, fronta a tehdejší závěrečná kontrola z AID odešly
- IMP-243 2026-12-26 Důkazy neříkaly, ke kterému commitu patří - vyřešeno, ověřeno v kódu
- IMP-244 2026-12-26 Celkový výsledek zakryl nepovinné brány - vyřešeno, ověřeno v kódu
- IMP-245 2026-12-26 Zadání neodlišilo povolené čtení repozitáře - neplatí, etapy, fronta a tehdejší závěrečná kontrola z AID odešly
- IMP-246 2026-12-26 Výsledek vázaný jen v jedné větvi - neplatí, etapy, fronta a tehdejší závěrečná kontrola z AID odešly
- IMP-248 2026-12-26 Výsledek brány nese otisk její definice - vyřešeno, ověřeno v kódu
- IMP-249 2026-12-26 Po dokončení nešly obnovit důkazy - vyřešeno, ověřeno v kódu
- IMP-250 2026-12-26 Souhrn smyčky bez ochrany proti úpravě - neplatí, etapy, fronta a tehdejší závěrečná kontrola z AID odešly
- IMP-251 2026-12-26 Číslo nálezu podle pořadí - neplatí, etapy, fronta a tehdejší závěrečná kontrola z AID odešly
- IMP-252 2026-12-26 Poškozený výsledek se odmítal jen náhodou - neplatí, etapy, fronta a tehdejší závěrečná kontrola z AID odešly
- IMP-253 2026-12-26 Přepis souhrnu ztratil ruční eskalaci - neplatí, etapy, fronta a tehdejší závěrečná kontrola z AID odešly
- IMP-270 2026-12-26 Hledání čísla běhu závislé na verzi nástroje - neplatí, etapy, fronta a tehdejší závěrečná kontrola z AID odešly
- IMP-271 2026-12-26 Třetí způsob čtení režimu plánu - vyřešeno, ověřeno v kódu
- IMP-272 2026-12-26 Návod četl režim ze špatného místa - vyřešeno, ověřeno v kódu
- IMP-273 2026-12-26 Čísla řádků v registru, záměrně se nehlídají - vyřešeno, ověřeno v kódu
- IMP-274 2026-12-26 Odkazy na přesunutý kód - neplatí, etapy, fronta a tehdejší závěrečná kontrola z AID odešly
- IMP-275 2026-12-26 Tři drobnosti v dokumentaci - neplatí, etapy, fronta a tehdejší závěrečná kontrola z AID odešly
- IMP-276 2026-12-26 Popis přeskočených kroků sliboval víc - vyřešeno, ověřeno v kódu
- IMP-277 2026-12-26 Výjimka revize popsaná jen v textu - neplatí, etapy, fronta a tehdejší závěrečná kontrola z AID odešly
- IMP-278 2026-12-26 Varování neodpovídalo kódu - neplatí, etapy, fronta a tehdejší závěrečná kontrola z AID odešly
- IMP-279 2026-12-26 Chybějící popis větví plánu - vyřešeno, ověřeno v kódu
- IMP-280 2026-12-26 Pojem už dodané etapy při návratu k plánu - neplatí, etapy, fronta a tehdejší závěrečná kontrola z AID odešly
- IMP-281 2026-12-26 Zbytečné kroky, které stály čas - neplatí, etapy, fronta a tehdejší závěrečná kontrola z AID odešly
- IMP-600 2026-12-26 Řádek registru bez testu - neplatí, etapy, fronta a tehdejší závěrečná kontrola z AID odešly
- IMP-602 2026-12-26 Tři padající případy noční sady - neplatí, etapy, fronta a tehdejší závěrečná kontrola z AID odešly
- IMP-603 2026-12-26 Tři neshody se základnou registru - neplatí, etapy, fronta a tehdejší závěrečná kontrola z AID odešly
- IMP-604 2026-12-26 Červené noční sady - neplatí, etapy, fronta a tehdejší závěrečná kontrola z AID odešly
- IMP-606 2026-12-26 Oprava plánu se dá přiřadit i k více krokům - vyřešeno, ověřeno v kódu
- IMP-609 2026-12-26 Zkušební plán s neplatnou rolí - vyřešeno, ověřeno v kódu
- IMP-614 2026-12-26 Dvě kontroly plánu se vylučovaly - vyřešeno, ověřeno v kódu
- IMP-631 2026-12-26 Brána se stejnými soubory se pouští jen jednou - vyřešeno, ověřeno v kódu
- IMP-632 2026-12-26 Porovnání plánu v pracovní kopii - vyřešeno, ověřeno v kódu
- IMP-634 2026-12-26 Po uzavřeném kole jde potvrdit další opravu - vyřešeno, ověřeno v kódu
- IMP-637 2026-12-26 Krok smí smazat soubor - vyřešeno, ověřeno v kódu
- IMP-638 2026-12-26 Plán sloučený jinou cestou jde uzavřít - vyřešeno, ověřeno v kódu
- IMP-639 2026-12-26 Souběžné celé etapy - neplatí, etapy, fronta a tehdejší závěrečná kontrola z AID odešly
- IMP-646 2026-12-26 Záznam hooků má strop velikosti - vyřešeno, ověřeno v kódu
- IMP-647 2026-12-26 Čekání pozná i agenty na pozadí - vyřešeno, ověřeno v kódu
- IMP-648 2026-12-26 Volba modelu druhého revizora - vyřešeno, ověřeno v kódu
- IMP-650 2026-12-26 Uzávěr po sobě uklidí kopie a větve - vyřešeno, ověřeno v kódu
- IMP-655 2026-12-26 Kontrola plánu vracela už dodané etapy - neplatí, etapy, fronta a tehdejší závěrečná kontrola z AID odešly
- IMP-656 2026-12-26 Krok neznal architekturu plánu - neplatí, etapy, fronta a tehdejší závěrečná kontrola z AID odešly
- IMP-658 2026-12-26 Projekt neukazuje na smazanou verzi pluginu - vyřešeno, ověřeno v kódu
- IMP-659 2026-12-26 Čekání pozná agenta puštěného bez přepínače - vyřešeno, ověřeno v kódu
- IMP-666 2026-12-26 Závěr sám spustí noční testy z plánu - vyřešeno, ověřeno v kódu
- IMP-669 2026-12-26 Pokyn k vyrobení profilu, který vzniká jinde - neplatí, etapy, fronta a tehdejší závěrečná kontrola z AID odešly
- IMP-670 2026-12-26 Návrh směrů bez cizího generátoru - vyřešeno, ověřeno v kódu
- IMP-673 2026-12-26 Zástupce rozhoduje eskalace v automatickém režimu - vyřešeno, ověřeno v kódu
- IMP-676 2026-12-26 Přestavba etap na milníky - neplatí, etapy, fronta a tehdejší závěrečná kontrola z AID odešly
- IMP-685 2026-12-26 Kontrola textů nepustí nudný text - vyřešeno, ověřeno v kódu
- IMP-701 2026-12-26 Značka v PDF se hledá v čitelném textu - vyřešeno, ověřeno v kódu
- IMP-706 2026-12-26 Smyčka oprav v závěru má strop pokusů - vyřešeno, ověřeno v kódu
- IMP-720 2026-12-26 Porovnání AID s prací bez něj, nahradil srovnávací experiment - vyřešeno, ověřeno v kódu (dřív v040-TASK-C)
- IMP-721 2026-12-26 Test data začátku projektu - neplatí, přehledová aplikace odešla z AID 1. 11. 2026 (dřív IMP-127)
- IMP-722 2026-12-26 Výpis složek ztrácel cesty - neplatí, přehledová aplikace odešla z AID 1. 11. 2026 (dřív IMP-128)
- IMP-732 2026-12-26 Červené noční sady jsou vidět a opravené - vyřešeno, ověřeno v kódu (dřív IMP-651)
- IMP-717 2026-12-24 Rychlé kontroly vlastních záznamů běží zase před sloučením
- IMP-699 2026-10-25 Kostra ukazuje novou strukturu
- IMP-700 2026-10-25 Hodnocení struktury je svázané s kostrou
- IMP-702 2026-10-25 Kritérium nad faktem nejde přeskočit
- IMP-695 2026-10-17 Jeden příkaz na celý okruh po opravě
- IMP-696 2026-10-17 Kontrola textů se neopakuje pro všechny stránky
- IMP-697 2026-10-17 Brána studia běží jen jednou
- IMP-671 2026-10-03 Nápis v logu z písma
- IMP-657 2026-09-27 Automatický režim se zapíše správně
