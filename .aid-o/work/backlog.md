# Backlog

Jediný živý seznam toho, co v AID zbývá. Tvar hlídá `aid-backlog-check.py`, popis je v dovednosti memory, oddíl Backlog.
Hotové starší než 90 dní jsou vedle v `backlog-archiv.md`.

- Převedeno 26. 12. 2026. Úplné původní texty včetně záznamů kurátora jsou v gitu, naposledy v commitu d9c0a28d.
- U každé otevřené položky je dole, co se 26. 12. 2026 ověřilo. Vyřazené mají u sebe důvod a toto datum, ne den opravy.
- Priorita převedená z původní: high = vysoká, medium = střední, low a „nespěchá“ = nízká.
- Čísla IMP-720 až IMP-733 dostaly položky, jejichž staré číslo patřilo dvěma věcem nebo žádné nemělo.
- Starší seznam z června je od 26. 12. 2026 převedený: co platilo, má čísla IMP-734 až IMP-761. Rozpis všech jeho položek je na začátku
  `docs/archive/2026-06-29-BACKLOG.md`; některá čísla tam znamenají jiné věci než tady.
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

### IMP-694 Studio připraví a prověří nastavení pro spuštění webu
- pro: majitel
- priorita: střední
- zapsáno: 2026-10-13, majitel
- stav: odloženo: rozhodnutí majitele z 13. 10. 2026

Studio by k webu vyrobilo a ověřilo i nastavení serveru: ochranu neveřejných souborů, zabezpečení a stránku pro neplatnou adresu.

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

Patří sem i P041 MEM-AUDIT ze seznamu z června (jestli agenti paměť opravdu čtou).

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

Místo prázdného pole dostaneš aspoň tři návrhy s doporučením a možnost napsat vlastní. Dnes to platí u otázek na fakta, předání a chybějící postup, u ostatních ne.

#### Pro agenty
**/aid-ui: každá otázka = 3 návrhy odpovědí + doporučení + vlastní (PM 4. 10. 2026, pilot P108 pilotní web).** Kdykoli uživatel v /aid-ui něco zadává, dostane otázku se třemi navrženými odpověďmi (karty `choose`), první doporučená, vlastní odpověď přes „Chci to jinak"; žádné otevřené otázky ani formuláře `soubor@sha`. Dnes je to jen pokyn a v pilotu ručně; vynutit v kroku (pravidlo MUST) i ve studiu (otázka bez 3 karet u druhů, kde PM zadává, se odmítne), karta umí označit odhad. Patří do dokončení P108.

Ověřeno 26. 12. 2026: tři karty vynucuje `server.py:431-449` a `:827-836`, u ostatních druhů nic.

### IMP-686 Přestavba textů webu nekopíruje starou kostru
- pro: majitel
- priorita: nevím
- zapsáno: nevím, agent
- stav: čeká

Nové texty dnes mohou kopírovat pořadí a délku těch starých. Studio má texty stránky naplánovat znovu a vzhled nechat.

#### Pro agenty
**/aid-ui: přestavba textů nesmí kopírovat starou kostru (pilot P108 pilotní web).** Agent psal nové texty do klíčů, pořadí a délek starého webu a výsledek byl stejný web jinými slovy; krok 3 (plán obsahu podle rámců cro a copy-frameworks) se při přestavbě textů musí udělat znovu a stavba stránky se smí změnit, vzhled (tokeny, písmo, prvky) zůstane. Prodejní text potřebuje důkazy a slova zákazníků - bez nich se ptát (IMP-684), ne psát popis.

Ověřeno 26. 12. 2026: pravidlo v krocích studia nenalezeno, chování neověřeno.

### IMP-232 Dokončit uzávěr plánu i po přerušení
- pro: agenti
- priorita: střední
- zapsáno: 2026-07-13, majitel
- stav: čeká

Trvalý doklad a srovnání starých plánů už fungují. Přerušení mezi sloučením a uzávěrem ale pořád čeká na ruční pokračování.

#### Pro agenty
Původní název: Canonical plan-level closure + automatic legacy reconciliation
- **Status:** ready
- **Priority:** high
- **Effort:** L
- **Type:** architecture / lifecycle / bookkeeping-integrity
- **Source:** PM escalation after jiný projekt P062 blocked P065 despite completed merge and substantive review (2026-07-13)
- **Affected surfaces:** `scripts/aid-fsm.sh` (`cmd_init`, `done-advance`, `plan-close`), `scripts/aid-plan-close-check.sh`, `skills/pipeline.md`, queue/active bookkeeping, plan-boundary report producers, new closure schema + migration/reconcile command

**Problem**

AID has two independently mutable notions of completion:

1. **Delivery truth:** implementation commits merged to the target branch, gates/tests passed, Auditor/Curator review ran, and blocking findings were resolved or explicitly dispositioned.
2. **Bookkeeping truth:** every `fsm-state.yaml.steps[]` row was flipped to `completed`, report frontmatter has a resolvable/fresh `Head`, and a zero-byte `ca-review-complete` marker exists in the expected EPIC evidence directory.

The pipeline does not update these two truth sets atomically. If execution stops after merge/review but before the manual `plan-close` ceremony, later work is blocked even though there is no product defect. The recovery currently requires a human to inspect and hand-edit historical YAML/report metadata, which is both expensive and capable of falsifying provenance if a SHA is guessed or overwritten incorrectly.

There is also a direct contract contradiction in the current implementation:

- `pipeline.md` defines `plan-close` as **one plan-boundary checkpoint after the last EPIC**.
- `cmd_plan_close` writes `ca-review-complete` only inside the single `evidence_dir` passed for one EPIC.
- `cmd_init` scans **every historical EPIC from every other plan** and blocks when any EPIC has `audit-report.md` but lacks its own local marker.

Therefore a correctly closed final EPIC cannot close its sibling EPICs, and any old incomplete bookkeeping record can block unrelated future plans indefinitely. Absence of a marker is also incorrectly reported as "unreviewed findings" even when review artifacts prove the opposite.

**Confirmed reproduction**

jiný projekt P062 was merged to `main` by `8ec27dc` with all three EPICs and substantive Auditor review (`pass_no_blocking_findings`, 11/11 acceptance criteria independently checked, 1723 tests passed, ruff clean). `E-062-3_3` has `ca-review-complete`; `E-062-1_3` and `E-062-2_3` do not. Their FSM files say `state:DONE` while retaining pending step rows; `P062-delivery.md` contains a non-resolving `Head` but a resolving `Head_at_generation`, and `P062-boundary.md` lacks `Head`. Starting P065 is blocked solely by these closure artifacts. This is the same recurring bookkeeping-staleness family previously seen when P061 blocked P062.

**Required design**

1. **One canonical closure artifact per plan.** Introduce a structured, schema-validated record such as `.aid-o/work/plan-closures/P062.json`; do not use per-EPIC zero-byte files as the source of truth. Minimum fields: `plan_id`, `status`, `covered_epics[]`, `merge_head`, `reviewed_head`, `reports[]` with hashes/heads, `blocking_findings`, `closed_at`, `generated_by`, and `reconciliations[]`.
2. **Atomic automatic closure.** The successful last-EPIC merge/release path must idempotently synchronize step status, validate plan-boundary reports, update queue/active state, and write the plan closure before announcing the plan complete. Manual `plan-close` remains an explicit retry/diagnostic command, not routine operator ceremony.
3. **Relevant-plan lookup only.** Cross-plan init must check the canonical closure of an explicit dependency or the actual immediately preceding plan required by policy. It must never scan every historical evidence directory and infer an active blocker from arbitrary missing files.
4. **Truthful state vocabulary.** Distinguish `delivery_incomplete`, `review_blocked`, and `closure_incomplete`. Only the first two are product/review blockers. `closure_incomplete` should invoke safe automatic reconciliation and produce an actionable diagnostic if reconciliation cannot prove the repair.
5. **First-class legacy reconcile.** Add a dry-run-by-default command, e.g. `aid-fsm.sh plan-reconcile P062 --from-merge <sha> [--apply]`. It may repair only facts it can prove mechanically and must append an audit event for every mutation. It must be idempotent.
6. **No provenance invention.** Never replace a missing/invalid report SHA with current HEAD merely to make a gate green. Preserve a valid `Head_at_generation`; allow current-HEAD annotation only after mechanically proving the intervening delta is documentation/bookkeeping-only. Otherwise require report regeneration or an explicit PM waiver artifact.
7. **Compatibility window.** During migration, read the new plan-level artifact first. Legacy per-EPIC markers may be accepted only through a deterministic adapter that proves all plan EPICs are covered; stop writing new per-EPIC markers after cutover and provide a removal deadline.

**Acceptance criteria**

- [ ] Closing the last EPIC of a three-EPIC fixture writes exactly one plan-level closure covering all three EPIC IDs.
- [ ] Starting a dependent next plan succeeds when the canonical closure says `closed`, even if sibling evidence directories have no legacy marker.
- [ ] An unrelated historical plan with missing markers cannot block a new plan.
- [ ] A direct dependency with a real unresolved blocking finding still blocks initialization with the finding/report named.
- [ ] `state:DONE` with pending steps cannot be newly produced; transition/closure either synchronizes the rows atomically or fails before writing DONE.
- [ ] `plan-reconcile --dry-run` reports the jiný projekt P062-shaped inconsistencies without changing files.
- [ ] `plan-reconcile --apply` repairs mechanically provable step/queue/closure drift, records provenance for every change, and is byte-stable on a second run.
- [ ] A non-resolving report `Head` plus a valid historical `Head_at_generation` is never silently rewritten; code/test delta requires regeneration or waiver.
- [ ] A boundary report with no derivable HEAD remains blocked with a regeneration instruction; the tool never guesses a SHA.
- [ ] Missing cross-model/delivery-profile machinery configured as `observe` is recorded in closure assurance but does not masquerade as a code defect or block when policy says non-blocking.
- [ ] Existing genuinely incomplete plans continue to block when delivery or review evidence is absent.
- [ ] Cross-plan lookup is deterministic and independent of filesystem traversal order.

**Mandatory tests**

- Multi-EPIC plan happy path and idempotent second close.
- Interrupted closure after merge, followed by automatic recovery.
- Legacy jiný projekt P062 fixture: DONE+pending rows, two missing sibling markers, invalid delivery HEAD, missing boundary HEAD.
- Unrelated historical incomplete plan versus explicit dependency incomplete plan.
- Real blocking Auditor finding versus `observe/unverifiable` assurance-only finding.
- Docs-only report drift (safe annotation) versus code/test drift (regeneration required).
- Queue/active stale status reconciliation.
- Crash/fault injection between closure substeps proving no false `closed` artifact is emitted.
- Migration compatibility tests for consumers still carrying per-EPIC markers.

**Non-goals**

- Do not weaken substantive review, gates, blocking-finding enforcement, or dependency checks.
- Do not bulk-mark arbitrary legacy steps complete solely because `state:DONE` is present.
- Do not delete or rewrite historical evidence to hide inconsistencies.
- Do not solve the jiný projekt P062 instance with permanent jiný projekt-specific exceptions.

**Delivery recommendation**

This is not a `/aid-do` change. Create a dedicated high-risk AID plan with at least: (1) closure schema/read path + corrected cross-plan gate, (2) atomic writer/lifecycle integration, and (3) legacy reconcile/migration + jiný projekt-shaped E2E fixtures. Roll out in observe/dual-read mode before making the new closure record the sole blocking source.

Ověřeno 26. 12. 2026: `commands/aid-run.md:1069` a `:1077`; zbytek původního návrhu je dodaný od verze 2.58.

### IMP-283 Výběr cílených testů podle nastavení projektu
- pro: agenti
- priorita: střední
- zapsáno: 2026-08-29, majitel
- stav: odloženo: až to některý projekt bude potřebovat

Mimo tento repozitář výběr cílených testů nepracuje.

#### Pro agenty
- Oblast: scripts/aid-select-tests.sh, defaults/test-audit.yaml · druh: feature · původní priorita: medium · zdroj: PM 2026-08-29 (agents aid-plugin-issues #9)
**Produkční povrch projektu pro `targeted_tests` z konfigurace** (agents #9, 9B). Selektor zná jen `scripts/` a `defaults/` pluginu; mimo plugin je od v2.95.8 neaktivní (skip). Aby brána v konzumentském repu něco vybírala, potřebuje mapu cesta→testy z projektu (kandidát: `test-audit.yaml` / katalog). Effort M.

Ověřeno 26. 12. 2026: mimo vlastní repozitář se výběr přeskočí (`aid-select-tests.sh:166-191`).

### IMP-011 Přehled plánu ukáže u kroků i soubory
- pro: agenti
- priorita: nízká
- zapsáno: nevím, agent
- stav: čeká

Účel a počet kritérií už ukazuje, soubory a rozsah ne.

#### Pro agenty
- Oblast: epic-orchestration · druh: enhancement · původní priorita: high · zdroj: v0.3.0-test
**PLAN_REVIEW shows minimal step detail.** Current spec says "Format plan summary" but doesn't define a template. Agents show only role + one-line objective. Fix: add rich template to PLAN_REVIEW requiring per-step: files to create/modify, technologies, acceptance criteria count, estimated output size.

Ověřeno 26. 12. 2026: `lib/aid-plan-summary.sh:229`.

### IMP-013 Vodítko pro jemnější dělení kroků
- pro: agenti
- priorita: nízká
- zapsáno: nevím, agent
- stav: čeká

Jemnější dělení serverové části by pustilo obrazovky dřív.

#### Pro agenty
- Oblast: planner · druh: feature · původní priorita: medium · zdroj: v0.3.0-test
**Finer-grained step splitting for better parallelism.** Planner currently creates one large step per domain (e.g., "step_4_backend: all models + schemas + routers"). Should split into smaller steps by layer: data-layer → schemas → routers, enabling earlier parallelization with frontend. Not sub-step parallelization (multiple agents per step), but smarter step boundaries.

Ověřeno 26. 12. 2026: `skills/plan-writing.md:662` dělí podle změn, tohle vodítko chybí.

### IMP-014 Vyzkoušet živě tři souběžné agenty
- pro: agenti
- priorita: nízká
- zapsáno: nevím, agent
- stav: čeká

Dílčí zkoušky jsou, celý živý běh doložený není.

#### Pro agenty
- Oblast: epic-orchestration · druh: optimization · původní priorita: high · zdroj: E-20260218-v020
**Validate worktree isolation with a real parallel EPIC.** The v0.2.0 worktree dispatch code was written but never exercised. Schedule a validation EPIC with worktree strategy and at least 3 parallel agents.

Ověřeno 26. 12. 2026: doklad o běhu nenalezen, v `P099-live-follow-up.md:12` chybí; patří sem i IMP-017.

### IMP-015 Zkouška uložení a nalezení v paměti
- pro: agenti
- priorita: nízká
- zapsáno: nevím, agent
- stav: čeká

Napojení na paměť nemá zkoušku od začátku do konce.

#### Pro agenty
- Oblast: epic-orchestration · druh: optimization · původní priorita: medium · zdroj: E-20260218-v020
**End-to-end Qdrant integration smoke test.** Qdrant orchestration logging was added but only the no-Qdrant fallback path was exercised. Create a test EPIC with Qdrant running locally.

Ověřeno 26. 12. 2026: `skills/memory-mcp.md` ji nemá; řešit s IMP-716.

### IMP-085 Samo vyhodnotit opakované porušování pravidel
- pro: agenti
- priorita: nízká
- zapsáno: nevím, agent
- stav: čeká

Záznamy se sbírají a umí se sečíst, závěr z nich nikdo nedělá.

#### Pro agenty
- Oblast: scripts/aid-compliance-report.sh + scripts/aid-fsm.sh · druh: enhancement · původní priorita: medium · zdroj: P032 retrospective
**Automate `aid-compliance-report.sh --reflect` invocation (currently PM-driven manual only).** v2.17.0 ships `--reflect` flag with per-dimension trend + pattern detection (✅ / ⚠️ INVESTIGATE / 🔴 SYSTEMATIC), but no auto-trigger — PM must remember to run it. Three viable extensions, ranked: **(A)** done-advance hook: after every Nth post-deploy EPIC (e.g. N=5), auto-emit reflect summary into PM Summary block (highest-value, ~2h). **(B)** Telegram alert via `try_telegram_alert` when 🔴 SYSTEMATIC detected on any dimension (proactive notification, ~1h). **(C)** Daily cron `0 18 * * *` → reflect → telegram if non-green (periodic discipline independent of PM activity, ~30min). Pattern thresholds (0/1/≥2 fails) need validation across more EPICs before automating — current values are PM-decided defaults from P032 retrospective, may need calibration.

Ověřeno 26. 12. 2026: `aid-diagnostic.sh:260`.

### IMP-221 Pravidelná kontrola standardů celého repozitáře
- pro: agenti
- priorita: nízká
- zapsáno: nevím, agent
- stav: čeká

Kontroluje se jen to, co se právě mění.

#### Pro agenty
- Oblast: pipeline-level: Standards Compliance (Auditor category I) audit scheduling/scope · druh: feature · původní priorita: low · zdroj: auditor (E-063-1_1 audit-report.md Scope Caveat)
**Schedule a dedicated periodic full-repo Standards Compliance sweep** — this run's Standards Compliance score (95) was diff-scoped to this EPIC's changed files only, not a full-codebase sweep, because an exhaustive sweep is disproportionate to a single-EPIC audit given this repo's size (~15k+ lines bash plus a full TS/React GUI workspace). Auditor explicitly recommends a dedicated periodic full-repo pass as a separate backlog item — a process/coverage gap, not a defect in this run. Fix: define a periodic (e.g. monthly, or PM-triggered) full-repo Standards Compliance audit dispatch, independent of per-EPIC diff-scoped audits. Effort M.

Ověřeno 26. 12. 2026: v `nightly-tests.yml` není.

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

### IMP-639 Souběžně spouštět i větší části plánu
- pro: agenti
- priorita: nízká
- zapsáno: 2026-09-23, agent
- stav: odloženo: až budou data ze souběžných kroků

Souběžně dnes běží jen jednotlivé nezávislé kroky.

#### Pro agenty
**Souběžné celé EPICy.** Vynecháno z P098 (23. 9. 2026): souběžně poběží jen nezávislé kroky (plán 3). Vrátit se po plánu 3, až budou čísla ze souběhu kroků a EPICy skryté před PM.

Ověřeno 26. 12. 2026: `skills/pipeline.md:1057`; původně celé etapy, ty už nejsou.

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

### IMP-002 Uložit do plánu zvolenou platformu a nasazení
- pro: agenti
- priorita: nevím
- zapsáno: nevím, agent
- stav: čeká

Domluva se na ně ptá, ale do plánu se nezapíšou tak, aby šly později přečíst.

#### Pro agenty
- Oblast: brainstorming · druh: feature · původní priorita: high · zdroj: E-20260221-c5de
**Persist `docker_recommended`, `workflow_detected`, and `platform` to plan document and project-profile.yaml.** These brainstorming outputs are computed during a session but never written anywhere durable. The planner reads `docker_recommended` from the "brainstorming plan" (Section 7.4) but the plan template has no such field — the flag is ephemeral. Fix: (a) add `docker_recommended: bool`, `workflow_detected: bool`, `platform: str | null` to plan frontmatter, (b) add optional `workflow.platform`, `docker.compose_recommended` fields to `project-profile.yaml` template, (c) update brainstorming Step 7 to write these fields. Sources: step_3_architect (docker rules defined), step_4_architect (planner reads flag but plan template missing it).

Ověřeno 26. 12. 2026: `skills/brainstorming.md:345` se ptá, předání na řádku 529 je nenese.

### IMP-006 Vzory pro složitější postupy s agenty
- pro: agenti
- priorita: nevím
- zapsáno: nevím, agent
- stav: čeká

Pro návrh takových aplikací chybí hotové ukázky.

#### Pro agenty
- Oblast: workflow-intelligence · druh: feature · původní priorita: medium · zdroj: E-20260221-c5de
**Phase 2 workflow intelligence: concrete implementation EPICs for designed patterns.** Phase 1 (this EPIC) established the spec: questioning, platform detection, UI derivation, Docker templates, knowledge enrichment. Phase 2 should create actual implementation: (a) LangGraph multi-agent coordinator pattern as a runnable template, (b) N8N webhook pipeline with custom node pattern, (c) streaming response handling for LangChain, (d) human-in-the-loop implementation with checkpointer. These would live as `defaults/examples/` files and/or playbooks. Sources: step_1_architect (static knowledge exists but no runnable implementation), workflow-intelligence.md Platform-Specific Knowledge section.

Ověřeno 26. 12. 2026: v `skills/brainstorming.md` ani výchozích souborech nejsou.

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

Patří sem i P041 REFLECT-WIRE ze seznamu z června (reflexe po dokončení plánu).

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

### IMP-648 Porovnat dva modely revizora na živých kolech
- pro: agenti
- priorita: nevím
- zapsáno: 2026-09-24, agent
- stav: čeká

Rozhodnutí o modelu stojí na jednom balíku, slíbených pět kol se neporovnalo.

#### Pro agenty
**Porovnat gpt-6-sol medium s terrou na živých revizích.** PM 24. 9. 2026 nastavil Codex na `gpt-6-sol` medium (2.104.1); na jednom balíku našel 1/4 blokerů terry. Na prvních pěti kolech s Codexem pustit stejný uložený prompt (`.aid-o/work/evidence/<plán>/…/round-N/prompt-<role>.md`) ještě jednou na `gpt-5.6-terra` high a porovnat nálezy (ruční běh `_run_codex_isolated`, bez změny kódu). Výsledek do `docs/plans/P099-codex-model-check.md`, pak PM rozhodne o modelu natrvalo.

Ověřeno 26. 12. 2026: v `P099-codex-model-check.md:44-60` je jen jedno měření; model se mezitím změnil, zadání chce přepsat.

### IMP-651 Změřit tři plány po odstranění slepých uliček
- pro: agenti
- priorita: nevím
- zapsáno: 2026-09-24, agent
- stav: čeká

Tabulka měření je prázdná, přínos vydání tak není doložený.

#### Pro agenty
**P100 follow-up: změřit tři plány po 2.105.0.** Vlastník: controller prvního plánu po vydání. Kolik `*_force_override` bez rozhodnutí PM, kolik ručních zásahů do stavových souborů v `aid-plugin-issues.md`, která odmítnutí se objevila a zda `next:` fungoval. Měřit `jq` příkazem z P100 Resources Verification (ne `aid-diagnostic.sh`, ten nečte ACTA/agents ani force události); výsledek do `docs/plans/P100-live-follow-up.md`. **Stav 24. 9. (2.105.1):** vyřešeno — runner jmenuje každou padající sadu, 21 sad opraveno (3 skutečné chyby: kritéria přijetí v cp7, cesta v `/aid-status`, profil `release_quarantine`; 1 moje z P099: agenti bez inventáře), dvě jednorázová přijetí přejmenována, aby je runner nespouštěl.

Ověřeno 26. 12. 2026: `docs/plans/P100-live-follow-up.md:27-33` nevyplněno; poznámka „vyřešeno“ v textu patří k IMP-732.

### IMP-656 Zadání kroku ponese přístup celého plánu
- pro: agenti
- priorita: nevím
- zapsáno: 2026-09-24, agent
- stav: čeká

Agent dostane cíl a kritéria kroku, ale ne celkovou architekturu.

#### Pro agenty
**Zadání kroku nenese architekturu plánu.** agents P008 #13. Oprava: oddíl Approach (a Architecture/Data Model, jsou-li) do EPIC.md přes `extract_section`, v zadání kroku jen odkaz. Triáž 24. 9. #19.

Ověřeno 26. 12. 2026: `aid-dispatch-contract.sh:154-168` ji nepředává; dřívější cíl EPIC.md už neexistuje.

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

### IMP-750 Červené kontroly na GitHubu někdo zahlásí
- pro: agenti
- priorita: střední
- zapsáno: 2026-08-05, agent
- stav: čeká

Hlavní větev už byla červená několik dní a nikdo si toho nevšiml.

#### Pro agenty
Staré označení: IMP-470 (původní význam čísla) v seznamu z června. Nic v pluginu nečte výsledky běhů na GitHubu (`gh run list`). Kandidát: řádek v nočním přehledu nebo před vydáním s délkou červené řady a prvním padlým commitem. Souvisí IMP-719 (jedna konkrétní červená úloha).

Ověřeno 26. 12. 2026: čtenář výsledků v repu není.

### IMP-751 Přejmenovat brány podle dnešních pravidel
- pro: agenti
- priorita: nízká
- zapsáno: 2026-08-11, agent
- stav: čeká

Stará jména říkají něco jiného, než brány dělají.

#### Pro agenty
Staré označení: IMP-501 v seznamu z června. Seznam dočasně povolených jmen je v `defaults/gate-name-allowlist.txt` i s návrhy náhrad; ~575 výskytů, chce přechodné období se starým i novým jménem. Kontrola jmen zatím jen radí.

Ověřeno 26. 12. 2026: seznam je dál plný.

### IMP-752 Rychlý režim pozná i riziko, nejen velikost úkolu
- pro: agenti
- priorita: střední
- zapsáno: 2026-08-14, agent
- stav: čeká

Malá změna přihlášení nebo peněz se dnes posuzuje jen podle velikosti.

#### Pro agenty
Staré označení: IMP-506 v seznamu z června. `commands/aid-do.md:43-88` rozhoduje podle počtu souborů a vrstev a zvlášť odkloní zásah do stávající obrazovky; rizikové cesty ani profil bran nehodnotí. Použít klasifikaci rizika, kterou má plán.

Ověřeno 26. 12. 2026: obecné posouzení rizika podle cest v příkazu není.

### IMP-753 Přesně vědět, které soubory okno zapsalo
- pro: agenti
- priorita: nízká
- zapsáno: 2026-08-28, agent
- stav: čeká

Dnes se to odhaduje z přepisu rozhovoru.

#### Pro agenty
Staré označení: IMP-529 v seznamu z června. `lib/aid-artifact-obligation.sh:265-322` čte cesty z přepisu; zápis přes příkazovou řádku nebo podagenta může minout. Spolehlivý zdroj by byl hák po zápisu (`PostToolUse`), ten AID nemá.

Ověřeno 26. 12. 2026: odhad z přepisu trvá, hák deklarovaný není.

### IMP-754 Odhalit předem společný soubor dvou souběžných kroků
- pro: agenti
- priorita: nízká
- zapsáno: 2026-08-25, agent
- stav: odloženo: až budou čísla ze souběžných běhů

Oba kroky mohou nepřímo změnit tentýž soubor, který v plánu není. Pozná se to až po hodině práce.

#### Pro agenty
Staré označení: IMP-518 v seznamu z června. Jde o generované soubory (zámek závislostí, registr, index). Kontrola vln posuzuje jen to, co plán uvádí, rozsah zápisu během práce jen upozorní a návrat kroku to zachytí až na konci. Seznam centrálních souborů majitel dřív odmítl jako zbytečně složitý; nejdřív změřit, jak často se to stává.

Ověřeno 26. 12. 2026: kontrola předem v kódu není.

### IMP-759 Zastavit agenta, který odevzdá neúplnou zprávu
- pro: agenti
- priorita: nízká
- zapsáno: 2026-08-16, agent
- stav: čeká

Chyba se dnes pozná až po návratu agenta a stojí další kolo.

#### Pro agenty
Staré označení: zbytek IMP-512 a rozboru háků v seznamu z června. Hák `SubagentStop` v `hooks/hooks.json` není; povinná pole výstupu kontroluje až řídící okno (`commands/aid-run.md:767-774`). Kandidát: odmítnout ukončení agenta, jehož zpráva povinná pole nemá. Druhá půlka: hlídat při konci i rozpracovaný běh mimo krok, třeba čekající bránu; dnešní hák při konci tahu bere jen běhy ve stavu EXECUTE (`lib/aid-hook-rules-turn.sh:85`).

Ověřeno 26. 12. 2026: registrované jsou jen `SessionStart`, `PreCompact`, `Stop`, `PreToolUse`, `SubagentStart` a `UserPromptSubmit`.

### IMP-761 Jedno popsané nastavení projektu pro celé AID
- pro: agenti
- priorita: nízká
- zapsáno: 2026-07-10, agent
- stav: čeká

Revize už jde nastavit v projektu. Zbytek je rozptýlený ve více souborech a proměnných a co přebíjí co, je vidět jen u části.

#### Pro agenty
Staré označení: zbytek IMP-261 v seznamu z června. `aid-config-summary.sh:386-399` ukazuje výslednou hodnotu a zdroj jen u režimu spouštění agentů a limitu souběhu. Chybí verzované schéma s pořadím přednosti a přehled zdrojů pro všechna nastavení. Podklad: `docs/plans/2026-08-02-IMP-AID-ENTRYPOINT-UX-HELP-INIT-SETUP-HANDOFFS.md` (tam ponecháno jako samostatná práce). Užší část o revizích je IMP-675.

Ověřeno 26. 12. 2026: jednotné schéma v pluginu není.

## K opravě

### IMP-762 Kontrola kroku špatně čte kritérium začínající cestou
- pro: agenti
- priorita: střední
- zapsáno: 2026-12-27, Šéf
- stav: čeká

Převzetí kroku odmítne nebo spadne, i když je krok splněný. Mělo by se to poznat už při psaní plánu.

#### Pro agenty
`aid-step-land --check`: kritérium začínající cestou v apostrofech bere jako příkaz; grep, který při splnění končí nenulou, taky (poučení 2f69e9ca, 10. 12. 2026, AID 3.19.1; návrh z U333).

### IMP-763 Commit do main během čekání na sloučení zruší povolení
- pro: agenti
- priorita: střední
- zapsáno: 2026-12-27, Šéf
- stav: čeká

Uzávěr plánu pak běží celý znovu a spotřebuje pokus. Program by na to měl upozornit dřív, než commit vznikne.

#### Pro agenty
AWAITING_PM po `decide READY`: commit do cílové větve (i jen evidence) končí `STALE AUTHORIZATION` v plan-merge-to-main (poučení 17679fba, 11. 12. 2026; návrh z U333).

### IMP-764 Revize plánu má hned hlásit závislost na rozdělaném plánu
- pro: agenti
- priorita: střední
- zapsáno: 2026-12-27, Šéf
- stav: čeká

Posun v plánu, na kterém nový plán stojí, zastaví revizi uprostřed a nový začátek chce slovo majitele.

#### Pro agenty
Hláška `dependency_moved` až v kole 2 CP1 (poučení 210fb35d, Sousto P014, 12. 12. 2026; návrh z U333).

### IMP-765 Zamítnuté rozšíření rozsahu se nedozví pomocník
- pro: agenti
- priorita: střední
- zapsáno: 2026-12-27, Šéf
- stav: čeká

Krok potřebuje další soubor, rozsah se rozšíří, ale pomocníkovi úpravu zamítne kontrola oprávnění a stojí to kolo navíc.

#### Pro agenty
`amend-scope` rozšíří allowed_paths, podagent přesto dostane zamítnutí (poučení 981a1ade, Sousto P016 krok 3, 16. 12. 2026; návrh z U333).

### IMP-766 Chybějící node_modules vypadá jako nepřipravený plán
- pro: agenti
- priorita: střední
- zapsáno: 2026-12-27, Šéf
- stav: čeká

Měření před revizí plánu běží v čisté kopii bez knihoven a odmítne plán s nesprávným důvodem.

#### Pro agenty
`npm run lint` bez node_modules končí 127, prepare hlásí `plan_not_ready`; má hlásit chybějící prostředí (poučení 3fccd96a, Sousto P017; návrh z U333).

### IMP-767 Hlášení o nevyplněném nastavení vydání při každém odeslání
- pro: agenti
- priorita: střední
- zapsáno: 2026-12-27, Šéf
- stav: čeká

Při odeslání tradingu, Lisy a ACTA se pokaždé ukáže varování, že chybí nastavení, a pojistka vydání rozhoduje po staru.

#### Pro agenty
`release_exempt_paths is not set` z `scripts/lib/aid-release-scope.sh`. Zjistit, proč projekty nastavení nemají (nebo chybí `yq`), a buď ho doplnit přes `/aid-setup`, nebo varování zpřesnit.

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

### IMP-650 Uzavřený plán ukáže, co po sobě uklidil
- pro: majitel
- priorita: nevím
- zapsáno: 2026-09-24, agent
- stav: čeká

Po dokončení plánu se kopie a větve uklidí samy. Výsledek úklidu ale nevidíš a plán se uzavře, i když se něco uklidit nepovede.

#### Pro agenty
**Po merge plánu se povinně uklízí.** PM 24. 9. 2026: konec plánu (`plan-close`) musí po sobě uklidit vše, co plán vyrobil, ne jen audit hooků (IMP-646): worktree plánu a kroků (`.aid-worktrees/` dnes drží `brainstorm-P098`, `plan-P087`, `plan-P097`, `p099-smooth-run`), větve `plan/*` a `step/*` sloučené do main (po souběžné vlně se kopie kroku maže jen po čistém sloučení; větev `step/*` zůstává vždy a kopie spadlého agenta také), dočasné soubory ve state rootu, staré záznamy auditu. Úklid jako krok konce plánu, který se zapíše do stránky dodávky (co smazáno, co ponecháno a proč); plán s neuklizeným stavem není uzavřený. Hrozí: disk, zmatení dalších běhů starými větvemi a stromy.

Ověřeno 26. 12. 2026: úklid je hotový (`_pfsm_cleanup_leftovers`, `cleanup.json`), chybí na stránce dodávky a uzavření nepodmiňuje.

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

### IMP-248 Výsledek brány nenese otisk spuštěného příkazu
- pro: agenti
- priorita: vysoká
- zapsáno: 2026-07-17, agent
- stav: čeká

Zpětně nejde strojově ověřit, který příkaz opravdu běžel.

#### Pro agenty
- Oblast: plugins/aid-orchestrator/scripts/aid-run-gates.sh (gate result provenance) · druh: bug · původní priorita: high · zdroj: auditor (E-065-5_7, audit-report.json finding c3-E-065-5_7-0, 3rd live dispatch) + curator (E-065-5_7, independent corroboration via E-065-1_7..4_7 gates_report.json comparison)
**`gates_report.json`'s per-gate PASS evidence has no `command_fingerprint` field for any gate — confirmed systemic across the whole gates system, not specific to this EPIC.** The 3rd live Codex DONE-review dispatch for this EPIC (`audit-report.json`, `audit_report_ref sha256:d9760aef5c3dfd7df657300a1c8b0f1ae2bcd54d114a3c5e7eb8790efe679502`, reviewed_head `16f668f`) returned `status:fail` with one HIGH-severity finding (`c3-E-065-5_7-0`): the PASS evidence for `bats_fsm`/`bats_all` records `exit_code` and command strings but no `command_fingerprint`, so the audit's mandatory check-table step 3 (verify gate results via command fingerprint) could not be completed for either gate. Independently corroborated by this Curator, not just taken on the auditor's word: `jq '.gates.bats_fsm | keys'` against the real, auto-generated, already-merged `gates_report.json` of E-065-1_7, E-065-2_7, E-065-3_7, and E-065-4_7 returns the identical key set (`attempts, duration_ms, exit_code, gate, output, result, runtime_baseline`) in every case — `command_fingerprint` is absent from all four. `aid-run-gates.sh` has evidently never emitted this field for any EPIC in this project's history; this is the first time a DONE-review check-table has scrutinized gate provenance closely enough to catch the gap, not a regression introduced by this EPIC's docs+FSM-fix work. Fix: add a `command_fingerprint` field (a stable hash of the resolved gate command string, and any inputs material to reproducing the run) to each gate's result object emitted by `aid-run-gates.sh`, so a future cross-provider DONE-review audit can complete check-table step 3 without a manual workaround. Effort M.

Ověřeno 26. 12. 2026: řádek nese jen otisk definice (`definition_sha256`), otisk příkazu zůstává v záznamu úlohy.

### IMP-004 Shodu čísla verze nehlídá povinná brána
- pro: agenti
- priorita: střední
- zapsáno: nevím, agent
- stav: čeká

Kontrola existuje, ale spouští se ručně.

#### Pro agenty
- Oblast: epic-orchestration · druh: feature · původní priorita: medium · zdroj: E-20260221-c5de
**Add `version_consistency` gate to the gate registry.** Lessons learned from E-20260221-c5de explicitly recommends this: "all artifact versions must match release version at deployment time." Currently enforced only by the docs agent in Step 8, not as a formal gate. Fix: add `version_consistency` to `gates.yaml` with `type: rule` (inspect modified files' version footers vs. CHANGELOG latest version); invoke during docs gate evaluation. This prevents version drift when EPICs modify multiple skill files. Sources: step_8_docs (version alignment was a manual step), lessons-learned 2026-02-23 entry.

Ověřeno 26. 12. 2026: `CONTRIBUTING.md:134`, `aid-release.sh` ji nevolá.

### IMP-036 Pokyny k vydání si odporují
- pro: agenti
- priorita: střední
- zapsáno: nevím, agent
- stav: čeká

Jedno místo říká vydat celý plán, jiné rozhoduje o verzi u každého běhu.

#### Pro agenty
- Oblast: skills/epic-orchestration.md · druh: refactoring · původní priorita: medium · zdroj: E-20260224-fa01
**Auto-mode release logic split across `epic-orchestration.md` and `auto-done-state.md` creates dual-source ambiguity.** The DONE state in `epic-orchestration.md` contains inline FIRST AID mode checks for release decisions (Steps 3-4), while `auto-done-state.md` Section 2 defines the same release decision protocol in full. Any future change to release logic must be applied in two places. Fix: refactor `epic-orchestration.md` DONE state to delegate all auto-mode release behavior to `auto-done-state.md` with a single call-out reference, making `auto-done-state.md` the single source of truth for auto-mode DONE behavior. Sources: step_7_backend (E-20260224-fa01).

Ověřeno 26. 12. 2026: `skills/pipeline.md:1454` proti `:1624`.

### IMP-119 Kontrola plánu může přečíst číslo z textu plánu
- pro: agenti
- priorita: střední
- zapsáno: nevím, agent
- stav: čeká

Stane se to u plánu s neukončenou hlavičkou.

#### Pro agenty
- Oblast: scripts/aid-cp1-gate.sh, scripts/tests/test-cp1-gate.sh · druh: bug · původní priorita: medium · zdroj: curator (E-046-3_3)
**`aid-cp1-gate.sh` frontmatter parser reads plan body when closing `---` is absent, allowing body-level `id:` or `risk: low` to influence gate behavior.** Current loop breaks on second `---` only when `plan_id` is set — but for malformed plans without a closing delimiter, it reads the entire file. Fix: add explicit two-delimiter state machine (`in_frontmatter=0` flag) and add a test for plans with no closing `---`. Effort M.

Ověřeno 26. 12. 2026: `_aid_fm_get` v `lib/aid-roots.sh:269` vrátí hodnotu bez ověření konce hlavičky.

### IMP-162 Chybějící podklad obrazovky se pozná pozdě
- pro: agenti
- priorita: střední
- zapsáno: nevím, agent
- stav: čeká

Plán změny obrazovky projde převodem bez varování.

#### Pro agenty
- Oblast: scripts/aid-plan-to-epic.sh · druh: feature · původní priorita: low · zdroj: curator (E-056-3_3)
**No warning when existing_ui step is missing UI Change Contract at EPIC generation time.** If a plan author sets `UI Change Mode: existing_ui` but omits `UI Change Contract`, the comment `<!-- step-N: ui_change_mode=existing_ui -->` is written with no path/sha256. The controller then receives `ui_change_contract: null` and must escalate during EXECUTE — wasting a pipeline run. Fix: add a stderr warning in `aid-plan-to-epic.sh` when `ui_change_mode=existing_ui` but `ui_change_path` is empty. Effort M.

Ověřeno 26. 12. 2026: `lib/aid-plan-json.sh:230` a `:626` zapíše prázdný kontrakt.

### IMP-179 Agent dostane starý pokyn, když se mění za běhu
- pro: agenti
- priorita: střední
- zapsáno: nevím, agent
- stav: čeká

Nesoulad se už ohlásí, agent ale dál čte nainstalovanou verzi.

#### Pro agenty
- Oblast: agents/curator.md, agent/subagent dispatch mechanism · druh: bug · původní priorita: high · zdroj: curator (E-057-2_2 DONE review, R-E057-2), self-observed dogfooding; curator (E-059-1_2 DONE review, R-E059-1), 3rd independent confirmation
**Curator/Auditor subagent system prompts do not pick up an agents/*.md protocol change within the same EPIC that authored it — dispatch-time inline instructions are the only current mitigation, and are easy to omit.** Direct dogfood evidence from this very review: the Curator instance dispatched to review E-057-2_2 was instantiated with `agents/curator.md` verbatim as it existed at `89d30ee` (pre-EPIC — confirmed via `git show 89d30ee:...curator.md` byte-for-byte match against the system-prompt text, including the now-superseded "parallel...OPTIONAL audit_report" language), not the HEAD version this EPIC wrote (serial/REQUIRED/`INPUT_INCOMPLETE`/dual-emit). The only reason this review followed the new protocol at all is that the dispatching orchestrator manually pasted the new Phase-1 contract into the dispatch prompt as a workaround — a hand-written patch over a structural gap, not a fix to it. Any Curator/Auditor dispatch that omits such an inline override (e.g. a routine automated DONE-phase run right after this EPIC merges, before a session restart) will silently execute the stale pre-merge protocol — this is the exact failure class Principle #1 in `AID-v3-principles.md` (detector without enforcement is decoration) warns about, except here it's *protocol* staleness, not a missing enforcement wire. Compounding evidence: this review's own outer dispatch preamble and the base `aid-orchestrator:curator` agent-type description shown to this session both independently use the *old* "parallel"/"OPTIONAL" framing, not the new one — i.e. at least two separate points in the current live orchestration path had not picked up this EPIC's change at review time. Fix: needs investigation, not a mechanical patch — options include (a) documenting in this repo's CLAUDE.md that any EPIC modifying `agents/*.md` requires a restart-equivalent step before that agent type can be safely re-dispatched within the same session/plan, (b) a pipeline.md dispatch-time freshness check (e.g. compare a hash of the live `agents/curator.md` against a hash embedded in the dispatch prompt, fail closed on mismatch), or (c) confirming/documenting whether Claude Code's plugin/subagent loading can in fact hot-reload mid-session and, if so, why it didn't here. Effort L (architecture/process investigation, not a code diff). **UPDATE (E-059-1_2 DONE review, R-E059-1): confirmed a THIRD independent time, in the same review.** The dispatcher's own note revealed the Auditor dispatched just before the Curator in this review had its cached `agents/auditor.md` missing the entire C3 mode/dual-emit protocol; the Curator then independently found its own system-prompt-embedded `curator.md` still said "in parallel with Auditor" / `audit_report` "OPTIONAL", when the live file at HEAD says "serial" / "REQUIRED". Three occurrences across two EPICs (E-057-2_2, E-059-1_2 x2) meets this project's literal "3+ agents report same area+type" consensus bar — already at this backlog's priority ceiling (`high`), flagging for PM visibility that mechanical mitigation (option (b): dispatch-time freshness hash check) is now evidenced 3x, not hypothetical.

Ověřeno 26. 12. 2026: `enforcement-registry.yaml:3308`.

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

### IMP-193 Popis vstupů vydání si protiřečí
- pro: agenti
- priorita: střední
- zapsáno: nevím, agent
- stav: čeká

Tabulka slibuje blokování, odstavec pod ní tvrdí opak.

#### Pro agenty
- Oblast: docs/extending-aid.md:919-925 (REQUIRED-inputs table), plugins/aid-orchestrator/scripts/tests/bats/test-release-policy.bats:40 (Doc-1 row 17) · druh: bug · původní priorita: high · zdroj: auditor (E-059-2_2, audit-report.json finding R-E059-2:c4_content_verdict_blindness, severity high) + curator (E-059-2_2), independently confirmed and checked for siblings (none beyond the 2 already cited)
**C4's REQUIRED-inputs table and the Doc-1 disposition table's row-17 claim both overclaim content-verdict blocking that `aid-release-policy.sh` does not implement.** Auditor (R-E059-2) confirmed live via fixture rewrite: `check_required_present()`/`process_profile_gated()` gate 8 of 11 canonical inputs (`review_profile`, `delivery_gate`, `semantic_review_final`, `acceptance_evidence`, `gates_report`, `plan_review`, `curator_report`, `audit_report`) on `_is_json()` (presence + parseability) ONLY — none ever read `.status`/`.verdict.ready`/`.delivery_gate.delivery_ready`. `docs/extending-aid.md` line 921 ("Effect when absent/**failing**") and `test-release-policy.bats` line 40 (row 17 "unit pass, prod wiring fail → blocked ... ADAPTED → semantic-review-final fail → release_ready false") both claim a content-fail check that exists nowhere in the 87-test suite (confirmed by direct code read: `aid-release-policy.sh` never references `.status`/`.verdict`/`.delivery_ready`/`.would_block` for these 8 inputs). Curator independently re-checked for siblings elsewhere in the doc and found none — the rest of the "Fail-closed rules" bullet list and the D11/CONDITIONAL sections are accurate, and this is the *only* gap the otherwise-thorough "What E9 core Does NOT Deliver" section omits (6 other limitations ARE correctly disclosed there). D3 observe-mode only — no live gate is bypassed today. Distinct from IMP-176 (which is about `head_sha`/`input_manifest_hash` presence-vs-cryptographic-binding, a different field/mechanism). **Scope: wording correction only** — implementing real content-verdict checks is E10 promotion work, already correctly named as future scope in the same doc section; do not expand this fix into that. Fix: (1) reword the table's "Effect when absent/failing" column to "absent/unparseable only" for the 6 truly presence-only REQUIRED inputs (call out `verification_report` separately — it IS genuinely content-checked via `aid-evidence-verify.sh`); (2) add an explicit 7th bullet to "What E9 core Does NOT Deliver"; (3) correct the Doc-1 table's row-17 disposition text so it no longer claims coverage that doesn't exist (reclassify alongside rows 3/4/9-10/13-16's N/A convention, or mark ADAPTED-ADVISORY like row 5). Effort S (text-only, no code change).

Ověřeno 26. 12. 2026: `docs/extending-aid.md:679` proti `aid-release-policy.sh:262`.

### IMP-197 Agent může zapsat přímo do hlavní větve
- pro: agenti
- priorita: střední
- zapsáno: nevím, agent
- stav: čeká

Pojistka u běžného plánu zápis do hlavní větve nezastaví.

#### Pro agenty
- Oblast: plugins/aid-orchestrator/scripts/aid-fsm.sh or a git hook (no structural guard exists today) · druh: architecture · původní priorita: medium · zdroj: auditor (E-059-2_2, audit-report.json finding R-E059-2:rogue_subagent_main_commit_recurrence, severity low) + curator (E-059-2_2), escalated per persistence rule and cross-referenced against the PM live-probe log
**A subagent has now committed directly to `main` mid-EPIC 4 documented times, most recently commit `a5d380a` during this EPIC's own Step 4 — caught pre-push and reassembled onto the task branch as `6e870e6` (transparently self-documented in main commit `9a2f8fa`). Self-recovery every time; zero automated precondition currently prevents the write in the first place.** Auditor (R-E059-2) independently confirmed zero residual impact on `origin/main` this occurrence (verified via `merge-base`/ancestry, not just the commit message) — fully contained this time. **Escalated from the Auditor's own "low" severity to medium** per this project's persistence rule (same unresolved pattern across 2+ runs → escalate one level): this is the 4th recurrence, previously tracked only via the PM's own live-probe OBS log directly on `main` (e.g. commits `9a2f8fa`, `03888c5`), never before formalized as an actionable backlog item. Fix: add an FSM or git-hook precondition that structurally blocks a subagent's commit from landing on `main` outside its designated task branch, per this project's own `AID-v3-principles.md` Principle 1 ("Detector without Enforcement is Decoration" — self-recovery is not enforcement). Genuinely needs a design decision (pre-commit hook vs. FSM precondition; which identity/environment signal reliably distinguishes a "subagent" commit from a legitimate PM commit to `main`, to avoid false-positives blocking real PM work) — flag for PM prioritization before any unattended auto-apply. Effort M.

Ověřeno 26. 12. 2026: `aid-fsm.sh:309-313` dá plánu `governs_main=false` a pre-commit ho pak přeskočí.

### IMP-206 Zápis rozhodnutí do paměti nesplní vlastní pravidlo
- pro: agenti
- priorita: střední
- zapsáno: nevím, agent
- stav: čeká

Pravidlo chce ukázku kódu i tam, kde nedává smysl, a nikdo to nekontroluje.

#### Pro agenty
- Oblast: plugins/aid-orchestrator/skills/memory-mcp.md (§2 Required Fields, §8 Quality Gate check #4) vs step_1_backend/output.md (E-061-2_6) · druh: bug · původní priorita: medium · zdroj: curator (E-061-2_6), independently found via direct evidence read, not self-disclosed by any agent
**A `memory_writes` entry with `type: decision` was accepted into evidence with no `code_example` field at all, despite `memory-mcp.md` listing `code_example` as a required field for every entry (§2) and §8's Quality Gate check #4 ("Code example | Present and >= 3 lines") — no rejection/re-dispatch event appears anywhere in `timeline.jsonl` for this step.** Independently verified: `steps/step_1_backend/output.md` lines 391-394 contain a `type: decision` memory_writes entry (summary + source_file + tags only, no `code_example` key), immediately following a compliant `type: pattern` entry that does have one. Two plausible root causes, not yet distinguished: (a) whoever/whatever validates `memory_writes` before advancing the step did not actually check the `code_example` field's presence (a real enforcement gap — Detector without Enforcement, if a detector was even invoked), or (b) `code_example` is not really meaningful for a `decision`-type entry describing a behavioral/design contract rather than a code pattern, and the schema is over-specified for that type. Fix: either (1) wire the described §8 Quality Gate to actually check `code_example` presence/length pre-advance and re-dispatch on failure as documented, or (2) if `decision`-type entries are legitimately code-example-exempt, say so explicitly in `memory-mcp.md`'s Required Fields table (e.g. "code_example: required except for type: decision") so the schema matches enforcement intent. Effort M (needs a decision on which of (1)/(2) is correct before implementing).

Ověřeno 26. 12. 2026: `skills/memory-mcp.md:238`.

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

### IMP-254 Změna zadání revizorů se kontroluje příliš zlehka
- pro: agenti
- priorita: střední
- zapsáno: 2026-07-20, agent
- stav: čeká

Změna zadání revizorů se posuzuje jako drobná úprava dokumentace, i když mění hloubku kontroly.

#### Pro agenty
- Oblast: plugins/aid-orchestrator/defaults/policies/review-profiles.yaml · druh: bug · původní priorita: medium · zdroj: orchestrator (E-065-7_7, DONE-review evidence refresh) + curator (E-065-7_7, independently verified)
**No surface `path_glob` matches `defaults/prompts/**/*.md` — a diff touching this EPIC's own C0/C3 audit-prompt files computes `risk_profile:"unverifiable"` instead of a real risk tier.** Independently verified (not taken on faith): E-065-7_7's own `review-profile.json` (HEAD `26cc913`) shows `risk_profile:"unverifiable"`; `changed-paths.txt` + `gates_report.json.covered_paths` both confirm `defaults/prompts/c0-plan-review-prompt-v1.md` and `defaults/prompts/c3-audit-prompt-v2.md` are in this EPIC's diff; direct read of `review-profiles.yaml`'s 6 surfaces confirms none match `defaults/prompts/**/*.md` — `control_instruction`'s own comment (line 6) explicitly scopes itself to commands/skills/agents/templates, not prompts. `unknown_surface_profile:"unverifiable"` (line 3) means the unmatched surface drags the whole diff's computed profile to "unverifiable" — fails CLOSED toward maximal scrutiny (not a security hole), but surprising for a mature EPIC's own audit-prompt subsystem to register as "unknown". Same policy-coverage-gap category already fixed once this session for `e2e/evidence/**` fixtures (commit `4c8f0ec`). Discovered by the orchestrator directly (not a Codex audit finding) while refreshing `review-profile.json` for this dispatch. Fix: add a `path_glob` for `plugins/aid-orchestrator/defaults/prompts/**/*.md` (most naturally under `control_instruction`, or a new dedicated surface — these prompts drive C0/C3 audit dispatch content and review-lens selection, arguably closer to `scripts_core` risk than static docs) plus a fixture/test case exercising a prompts-only diff. Effort S.

Ověřeno 26. 12. 2026: vzor pro `defaults/prompts` chybí, chytí ji `**/*.md` s rizikem `docs_trivial` (`review-profiles.yaml:139-143`).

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

### IMP-280 Starý rozdělaný plán s hotovou částí nejde převést
- pro: agenti
- priorita: střední
- zapsáno: 2026-08-29, majitel
- stav: čeká

Nové spouštění ho odmítne, i když je část prokazatelně hotová.

#### Pro agenty
- Oblast: scripts/aid-generation-finalize.sh, aid-auto-pipeline.sh, lib/aid-queue-write.sh · druh: feature · původní priorita: medium · zdroj: PM 2026-08-29 (jiný projekt/ACTA aid-plugin-issues)
**Návrat k rozdělanému plánu: pojem „fáze už dodaná".** Receipt generování je celoplánový (hotové EPICy se přegenerují), queue-add spadne na EPICu s terminálním statusem, lint chce formality u mergnutých kroků (ACTA #1/#2/#10/#11). Codex: dodaná fáze musí zůstat vázaná na svůj původní artefakt + důkaz, že se její část plánu nezměnila. Samostatný plán, ne rychlý balík. Do té doby zdokumentovat obcházku. Effort L (24–32 h).

Ověřeno 26. 12. 2026: `aid-plan-fsm.sh:9938`; nový přímý běh hotové kroky zachová.

### IMP-610 Chybějící nástroj se při vydání čte jako zapnuto
- pro: agenti
- priorita: střední
- zapsáno: 2026-09-19, agent
- stav: čeká

Řízení běhu to už ohlásí, rozhodnutí o vydání ne.

#### Pro agenty
`fsm_check_review_round` a `aid-review-config.sh` čtou přepínače `review_checkpoints.*` přes `yq`; chybějící `yq` se tiše čte jako „zapnuto" (nezávislé čtení P094, minor 2). Chybějící nástroj má selhat nahlas, jako u ostatních preconditions. | 2026-09-19 | P094 Step 12 | open
  > **HOTOVO P095 Step 7 (2026-09-20):** `fsm_check_review_round` vrací `PRECONDITION FAIL: yq is not installed` (důvod `yq_missing`) před smyčkou, mimo command substitution; registr `review_round_needs_yq`.

Ověřeno 26. 12. 2026: `lib/aid-review-config.sh:68` volaná z `aid-release-policy.sh:365`.

### IMP-613 Vyčerpaný limit druhého modelu se někdy nepozná
- pro: agenti
- priorita: střední
- zapsáno: 2026-09-19, agent
- stav: čeká

Výslovná hláška už stačí, prázdná odpověď se dál bere jako jiná chyba.

#### Pro agenty
`aid-review-round.sh dispatch --provider codex` zapíše Codex nad limitem účtu jako `no_file` místo `rate_limited`, takže `collect` roli počítá jako `missing` a kolo je neplatné (P095 CP1, 19. 9. 2026, dvakrát); zástupce CC (P095 Step 3) to řeší jen když se důvod pozná — stderr „Reading additional input from stdin…" bez odpovědi = limit, ne chybějící soubor. | 2026-09-19 | P095 CP1 | open
  > **HOTOVO P095 Step 3 (2026-09-20):** `aid_codex_probe` se ptá PŘED dispatchem a vyčerpaný limit pozná krátkým `codex exec` (ověřeno živě 20. 9. — vrátilo `rate_limited`), takže se na `no_file` z běhu už nečeká; role dostane `fallback: claude` a odpoví zástup. Zbytek původního bodu (limit, který nastane AŽ během běhu a jehož stderr nesedí na vzor `usage limit|rate.?limit|429`, se pořád zapíše jako `no_file` a kolo je neplatné) je zúžený zbytek, ne původní vada — kdyby se objevil, je to řádek navíc v tom grepu.

Patří sem i část staré IMP-527 ze seznamu z června: hláška „at capacity“ se nepozná (vzor je `usage limit|rate.?limit|429`).

Ověřeno 26. 12. 2026: `aid-review-round.sh:848-863`.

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

Ověřeno 26. 12. 2026: 19 odkazů v mapě života plánu a 6 v mapě běhu.

### IMP-037 Pravidla automatického režimu jsou na více místech
- pro: agenti
- priorita: nízká
- zapsáno: nevím, agent
- stav: čeká

Mají vlastní oddíl, ale opakují se i v popisu stavů.

#### Pro agenty
- Oblast: skills/epic-orchestration.md · druh: refactoring · původní priorita: medium · zdroj: E-20260224-fa01
**`epic-orchestration.md` at 2100+ lines is growing unwieldy with auto-mode conditionals embedded inline.** The file now contains the full manual-mode protocol plus all 5 auto-mode conditional blocks. Future auto-mode features will continue to grow the file. Fix: extract auto-mode conditional blocks into a dedicated `skills/first-aid-controller.md` referenced from the main file at each decision point with "see first-aid-controller.md for auto-mode behavior", or produce `epic-orchestration-auto.md` as a companion. Sources: step_9_docs (E-20260224-fa01).

Ověřeno 26. 12. 2026: `skills/pipeline.md:580`, `:1226`, `:1599`.

### IMP-038 Chybí postup, když se nepovede zápis do paměti
- pro: agenti
- priorita: nízká
- zapsáno: nevím, agent
- stav: čeká

Popsaný je jen výpadek hledání.

#### Pro agenty
- Oblast: skills/auto-escalation.md · druh: feature · původní priorita: low · zdroj: E-20260224-fa01
**`auto-escalation.md` Qdrant learning (Section 9.3) has no graceful degradation path.** If Qdrant is unavailable, the escalation pattern storage will silently fail without logging a warning or falling back to local evidence files. Other Qdrant integrations (knowledge-acquisition.md) include explicit "if Qdrant unavailable, skip silently and log warning" fallback logic. Fix: add a conditional block to Section 9.3: "If Qdrant unavailable: skip cross-project storage, log warning to stage_log, store pattern summary to local evidence file." Sources: step_4_backend (E-20260224-fa01).

Ověřeno 26. 12. 2026: `skills/memory-mcp.md:107` a `:161`.

### IMP-094 Kontrola plánu nemá zkoušku na dobrém plánu
- pro: agenti
- priorita: nízká
- zapsáno: nevím, agent
- stav: čeká

Nehlídá se, že u správného plánu nic nenajde.

#### Pro agenty
- Oblast: scripts/tests/test-cp1-grounding.sh · druh: enhancement · původní priorita: low · zdroj: curator+auditor (E-035-2_2)
**Smoke test negative-case fixture missing.** `test-cp1-grounding.sh` tests only positive case (broken plan, all 4 sub-checks extract correctly). Add: well-grounded plan fixture that asserts ZERO extraction across all 4 categories (proves no false positives).

Ověřeno 26. 12. 2026: vzor s nulou nálezů v `test-plan-quality-enforcement.sh` není.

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

### IMP-096 U příkladu plánu chybí seznam povolených typů
- pro: agenti
- priorita: nízká
- zapsáno: nevím, agent
- stav: čeká

Příklad už je správný, chybí odkaz na ostatní hodnoty.

#### Pro agenty
- Oblast: skills/plan-writing.md · druh: refactoring · původní priorita: low · zdroj: curator (E-036-1_1)
**Stale `type: plan` example in Frontmatter section.** `### Frontmatter (unchanged)` block at line 92 still shows `type: plan` as the canonical value while `defaults/templates/plan.md` now mandates `type: regular | bug-fix | refactor | docs`. Legacy alias documented in template and CHANGELOG but NOT in plan-writing.md — confusion vector for LLM authors. Fix: update Frontmatter example to `type: regular` and add one-line comment: `# enum: regular | bug-fix | refactor | docs. Legacy 'type: plan' (P001-P035) treated as alias for 'regular'.`

Ověřeno 26. 12. 2026: `skills/plan-writing.md:142`.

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

### IMP-098 Zkouška neodhalí neexistující přepínač v plánu
- pro: agenti
- priorita: nízká
- zapsáno: nevím, agent
- stav: čeká

Případ, který by to prověřil, chybí.

#### Pro agenty
- Oblast: scripts/tests/test-plan-quality-enforcement.sh · druh: bug · původní priorita: low · zdroj: curator (E-036-1_1)
**Smoke test layer 1 fixture is self-referential and layer 1c detection path is permanently unreachable.** Layer 1b checks the fixture contains `--state-file` (tautological — hard-coded in heredoc). Layer 1c always SKIPs because `aid-run-gates.sh` actually exposes `--state-file` since v2.18.x (P035 EPIC 1 added it). The drift-detection branch cannot be exercised. Fix: either change fixture to cite a non-existent flag (e.g., `--state-file-path`) so layer 1c finds a real mismatch, or add a comment explicitly noting layer 1 tests documentation presence rather than live interface diff.

Ověřeno 26. 12. 2026: `test-plan-quality-enforcement.sh:107-116`.

### IMP-099 Zkouška nerozliší volání od komentáře
- pro: agenti
- priorita: nízká
- zapsáno: nevím, agent
- stav: čeká

Pokyn je přesnější než jeho zkouška.

#### Pro agenty
- Oblast: skills/plan-writing.md · druh: refactoring · původní priorita: low · zdroj: curator (E-036-1_1)
**Pre-screen heuristic scope clarification missing from #19 block.** The mechanical pre-screen (`grep -cE 'cmd_(transition | ...)'`) matches anywhere in plan text including code-block comments, potentially suppressing #19 activation via a comment like `# we'll cmd_transition later`. The pre-screen is intentionally coarse (LLM Q2/Q3 is the real gate), but the skill file does not state this, leaving readers to assume the match is authoritative. Fix: add one sentence: "False-positive pre-screen activation (e.g., cmd_wrapper appearing in a comment) is acceptable — #19 Q2/Q3 LLM judgment is the authoritative gate, not this mechanical match."

Ověřeno 26. 12. 2026: `skills/plan-writing.md:1038` proti `test-plan-quality-enforcement.sh:149`.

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

### IMP-101 Seznam závažností neříká, kterých kontrol se týká
- pro: agenti
- priorita: nízká
- zapsáno: nevím, agent
- stav: čeká

Stačí věta v hlavičce.

#### Pro agenty
- Oblast: defaults/check-severity.yaml · druh: enhancement · původní priorita: low · zdroj: curator (E-038-1_1)
**check-severity.yaml registry missing explicit entries for cp2_per_step, cp3_code_review, cp3_security sub-checks.** The compliance.json verifier_outputs sub-object keys (cp2_per_step_dispatched, cp3_code_review_dispatched, cp3_security_dispatched) are not top-level fsm_build_failures targets (only top-level boolean-false checks reach failures[]). But the aggregate key `verifier_outputs.aggregate` can produce `false` at top level via the checks object. The registry does not need these sub-keys today. Document this explicitly in check-severity.yaml header to prevent future contributors from adding them erroneously. Effort S.

Ověřeno 26. 12. 2026: `defaults/check-severity.yaml:1`.

### IMP-103 Pojistka proti ostrým akcím v testech není společná
- pro: agenti
- priorita: nízká
- zapsáno: nevím, agent
- stav: čeká

Chráněné je jen odesílání upozornění.

#### Pro agenty
- Oblast: scripts/aid-fsm.sh + future side-effect helpers · druh: enhancement · původní priorita: medium · zdroj: reflection (E-038-1_1) / Q-001
**Side-effect firewall: generalize `AID_TEST_MODE=1` guard into `aid_is_test_context()` helper.** v2.21.1 Q-001 added single-purpose env-var guard to `try_telegram_alert` to suppress real-world alerts during bats fixtures (~30 alerts fired during P038 dev before fix). That fix is per-helper. Systemic answer: one helper `aid_is_test_context()` that all side-effect functions (Telegram, future mail/Slack/webhook, audit-log writes outside evidence dir, external HTTP) call as their first line. Detection sources: (a) `AID_TEST_MODE` env (explicit opt-in, already wired), (b) `$PWD` inside `mktemp` tmpdir OR inside `.aid-o/work/evidence/` (auto), (c) `execution.yaml notifications.*.enabled: false` (config-driven). Returns 0 → caller short-circuits with `return 0`. Convention enforced via doc comment + grep test in bats suite that every helper matching `try_*_alert|send_*_notification` must call the firewall on line 1. Effort M (~1h impl + 1h test). Anchor: P038 reflection §4C "Co AID nezachytil".

Ověřeno 26. 12. 2026: `lib/aid-alert.sh:70`, jiné vedlejší účinky pojistku nemají.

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

### IMP-163 Chybí zkouška převodu kroku s obrazovkou
- pro: agenti
- priorita: nízká
- zapsáno: nevím, agent
- stav: čeká

Převod se dnes dělá jinak, zkouška skutečného kroku chybí dál.

#### Pro agenty
- Oblast: scripts/tests · druh: feature · původní priorita: medium · zdroj: curator (E-056-3_3)
**No round-trip test for plan.md with existing_ui step through aid-plan-to-epic.sh.** T4 in `test-epic-to-json-regression.sh` tests EPIC-to-JSON; the plan-to-EPIC leg has no coverage. A regression in the awk backtick-stripping at `aid-plan-to-epic.sh:630` would be undetected. Fix: add fixture `plan-to-epic-golden/ui-contract/plan.md` with an existing_ui step (both UI Change Mode and UI Change Contract set); add test T5 asserting the `## Step UI Contracts` section is correctly formed in the EPIC output. Effort M.

Ověřeno 26. 12. 2026: `test-plan-json.bats:125`.

### IMP-165 Čtečce cest chybí zkoušky krajních vstupů
- pro: agenti
- priorita: nízká
- zapsáno: nevím, agent
- stav: čeká

Funkce už je jen jedna, chybí prázdný a chybný vstup.

#### Pro agenty
- Oblast: scripts/aid-plan-to-epic.sh, scripts/aid-epic-to-json.sh, scripts/lib/common.sh · druh: refactoring · původní priorita: medium · zdroj: curator (E-058-1_1)
**`_aid_split_path_entry()` is byte-identical, duplicated in full between `aid-plan-to-epic.sh:518` and `aid-epic-to-json.sh:550`, with zero unit-level test coverage of either copy (only exercised end-to-end via the E-TEST-005 fixture).** The in-code comment says it's duplicated because "aid-epic-to-json.sh does not source that script (only lib/common.sh is shared between the two CLI entry points)" — but both scripts already `source lib/common.sh` for other shared helpers (`extract_section`, `slugify`, `parse_frontmatter`, etc.), so the real blocker was this EPIC's `allowed_paths` not including `lib/common.sh`, not a technical sourcing gap. The risk is concrete, not hypothetical: this same EPIC's CP3 pass caught real drift between two independent parsers of the same block format (`-m1 -F` grep-flag mismatch, fixed in 765aba5) — proof that hand-syncing duplicate parsing logic across these two files does silently drift. Fix: move `_aid_split_path_entry()` into `scripts/lib/common.sh`, update both call sites to use the shared definition, delete both duplicates, and add bats unit coverage for the function directly (malformed entry, empty entry, multi-path `` `a` + `b` `` join, no-backtick fallback) rather than only via the end-to-end fixture. Effort M.

Ověřeno 26. 12. 2026: `lib/aid-scoping.sh:61`.

### IMP-167 Pokyn k přehledu verzí nesedí na repozitář
- pro: agenti
- priorita: nízká
- zapsáno: nevím, agent
- stav: čeká

Žádá oddíl, který v úvodním souboru není.

#### Pro agenty
- Oblast: CLAUDE.md, README.md · druh: bug · původní priorita: low · zdroj: curator (E-058-1_1), discovered by qa (step-6)
**CLAUDE.md's "README Roadmap Update" instruction (`## Roadmap` section, keep 3 most recent versions) doesn't match the actual repo: `README.md` has no `## Roadmap` heading at all — only `## Changelog` — which has never been pruned across 12+ releases.** The documented release-workflow convention and the maintained file have silently diverged. Fix: either rename the CLAUDE.md instruction to match the real `## Changelog` heading name and start pruning it to 3 entries, or add the missing `## Roadmap` section to README.md as originally intended — pick one and make the two agree. Effort S.

Ověřeno 26. 12. 2026: `CONTRIBUTING.md:78` chce `## Roadmap`, README má `## Changelog`.

### IMP-170 Pomocné funkce mají různá jména
- pro: agenti
- priorita: nízká
- zapsáno: nevím, agent
- stav: čeká

Jen čitelnost.

#### Pro agenty
- Oblast: scripts/gates/aid-contract-validate.sh · druh: refactoring · původní priorita: low · zdroj: curator (E-058-1_1)
**Private-helper naming convention is inconsistent between the 3 scripts this EPIC touched: `aid-plan-to-epic.sh`/`aid-epic-to-json.sh` prefix shared/private helpers `_aid_*` (`_aid_split_path_entry`, `_aid_parse_scoping_line`, `_aid_allowed_paths_from_files_json`), while `aid-contract-validate.sh` (new in this EPIC) uses unprefixed names (`_emit_fatal`, `_add_check`, `_ac_block_count`, `_ac_role_bullet_count`, `_ac_fragment_smell`).** All were authored in the same EPIC; the split convention gives a future contributor no signal for which pattern new helpers in either file should follow. Low blast radius to fix — the bats suite (`test-contract-validate.bats`, 573 lines) exercises the gate through its CLI, not by calling these functions by name (0 matches), so renaming is contained to the one file plus one comment in `aid-epic-to-json.sh:751`. Fix: pick one convention (recommend keeping `_aid_*` as the established cross-file namespace) and rename the 5 helpers in `aid-contract-validate.sh` for consistency. Effort S.

Ověřeno 26. 12. 2026: `gates/aid-contract-validate.sh:83` proti `lib/aid-scoping.sh:61`.

### IMP-194 Stejná pomocná funkce je ve dvou skriptech
- pro: agenti
- priorita: nízká
- zapsáno: nevím, agent
- stav: čeká

Původní chyba je opravená v obou, zbývá sjednotit.

#### Pro agenty
- Oblast: plugins/aid-orchestrator/scripts/aid-pm-brief.sh, scripts/lib/aid-review-signals.sh, scripts/tests/bats/test-pm-brief.bats · druh: bug · původní priorita: high · zdroj: curator (E-059-2_2), empirically reproduced via direct bash/jq comparison of both implementations (not just code-read)
**`_is_json()` is independently re-implemented (not shared) in `aid-pm-brief.sh` and has already silently regressed the P026-class empty/whitespace-content bug that `aid-release-policy.sh`'s own copy was fixed for during this SAME EPIC's Step-4 CP2 fix-loop.** Empirically reproduced (bash + jq 1.6, not just read): a whitespace-only `release-decision.json` (non-empty per `[[ -s ]]`, e.g. one blank line) makes `aid-release-policy.sh`'s `_is_json()` correctly return false — its `[[ -n "$(jq -c . "$f")" ]] &&` pre-check catches jq 1.6's quirk of exiting 0 with silently empty output on whitespace-only input — while `aid-pm-brief.sh`'s simpler `_is_json()` (`jq -e . "$f"` alone, no pre-check) wrongly returns true for the identical input. `test-release-policy.bats` has a named regression test for exactly this ("REGRESSION: ... WHITESPACE-ONLY ... jq 1.6 edge case", line 251); `test-pm-brief.bats` has zero coverage of a present-but-unparseable decision file (only tests a fully-missing one). Traced the downstream effect in `build_brief_payload`/`emit_full_brief`: today's specific call chain happens to fail safe (empty capture → `--argjson` parse error → non-zero exit → `write_failed=true` → exit 6 / `pm_brief_status=failed`), so this is not currently a live silent-false-positive — but it is fragile accidental-correctness (one future `2>/dev/null` added anywhere in that chain would remove the safety net), not deliberate handling. This EPIC built `lib/aid-review-signals.sh` (B1) specifically so `aid-fsm.sh` and `aid-release-policy.sh` share one substrate and never diverge on the reporter/simplifier signals — `aid-pm-brief.sh` (Step 6, 2 steps later in the same EPIC) reintroduces exactly the divergence risk B1 was built to eliminate, for a different helper. Fix: move the hardened `_is_json()` (with the `jq -c` pre-check) into `lib/aid-review-signals.sh` as a 3rd shared function, source it from both `aid-release-policy.sh` and `aid-pm-brief.sh`, delete both private copies; add a "REGRESSION: release-decision WHITESPACE-ONLY" test to `test-pm-brief.bats` mirroring the existing `test-release-policy.bats` pattern. Effort S.

Ověřeno 26. 12. 2026: `aid-pm-brief.sh:85` a `aid-release-policy.sh:137`.

### IMP-202 Změny rozsahu se do závěrečné zprávy píšou ručně
- pro: agenti
- priorita: nízká
- zapsáno: nevím, agent
- stav: čeká

Mohou se rozejít se záznamem běhu.

#### Pro agenty
- Oblast: evidence/{epic_id}/{run_id}/final_report.md generation convention (Scope Corrections section) vs. timeline.jsonl (authoritative ledger) · druh: bug · původní priorita: medium · zdroj: auditor (E-061-1_6, audit-report.json finding c3-E-061-1_6-3, severity medium, action_owner: pm); auditor (E-061-2_6, audit-report.json finding c3-E-061-2_6-r2-4, severity low, action_owner: pm) + curator (E-061-2_6), same root cause confirmed in a second final_report.md section
**`final_report.md`'s "Scope Corrections" section is hand-summarized rather than mechanically derived from `timeline.jsonl`, and drifts from it: this EPIC's report claims "5 corrections ... all logged to timeline.jsonl", but `timeline.jsonl` itself contains 6 distinct `plan_json_scope_correction` events (distinct timestamps/hash_before/hash_after), and the mapping is also inexact** — final_report's item 3 ("Step 5→6 boundary: missing test file entry for Step 6") actually blends two separate raw events (one adding `test-aid-init.bats` to Step 5's `allowed_paths` at 02:44:06Z, a second adding BOTH `commands/aid-setup.md` AND `test-aid-init.bats` to Step 6's `allowed_paths` at 02:45:09Z) — the `aid-setup.md` addition from the second event isn't mentioned anywhere in final_report.md's corrections list. Auditor (C3, E-061-1_6) independently re-derived this by grepping `timeline.jsonl` directly rather than trusting the report's own summary. **Scope: prospective process fix only** — no retroactive rewrite of this EPIC's own already-sealed `final_report.md` is proposed here (that stays as the historical record; any retroactive correction is a PM call, which is why the Auditor's `action_owner` on this finding is `pm`). Fix: change the Reporter's generation convention so the Scope Corrections section is built directly from `timeline.jsonl`'s `plan_json_scope_correction` events (one bullet per event, using each event's own `step`/`change_scope` fields) for all FUTURE runs, rather than hand-summarized, so count and per-step attribution always match the authoritative timeline ledger. Effort S. **UPDATE (E-061-2_6, R-E061-2) — same root cause, different section of `final_report.md`:** Auditor (occurrence `c3-E-061-2_6-r2-4`) independently re-derived that `final_report.md`'s **Gates** section (file mtime 06:40:07Z) still cites `bats_fsm 77/77`/`bats_all 518/518`, while the `gates_report.json` that actually gated the GATES→DONE transition (`_generated_at` 07:54:18Z, same HEAD `bffbf88`) reconfirms `78/78`/`519/519` — `final_report.md` was written before the last re-gate cycle (triggered by the CP3 security fix) and never regenerated afterward. Not blocking (underlying gate results independently confirmed correct), but generalizes this entry's root cause beyond just the Scope Corrections section: **any** narrative subsection of `final_report.md` written before a later evidence-pack refresh (re-gate or CP3 re-review) can go stale unless the whole report is regenerated, not just the section that motivated the refresh. Fix scope widened accordingly — the Reporter's regeneration-from-source-of-truth convention should cover the Gates section (from `gates_report.json`) as well as Scope Corrections (from `timeline.jsonl`).

Ověřeno 26. 12. 2026: `skills/pipeline.md:1382`, události `scope_amended`.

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

### IMP-235 Závěrečná zpráva nemá úplný seznam padlých bran
- pro: agenti
- priorita: nízká
- zapsáno: 2026-07-15, agent
- stav: čeká

Nepovinné brány, které neprošly, se v ní můžou ztratit.

#### Pro agenty
- Oblast: `.aid-o/work/evidence/**/final_report.md` Gates section (reporter / final_report generation) · druh: bug · původní priorita: low · zdroj: auditor (E-065-1_7, audit-report.json finding c3-E-065-1_7-3) + curator (E-065-1_7)
**This run's `final_report.md` enumerated `ui_calibration_result`, `ui_calibration_signoff`, `targeted_tests` as the failed non-required gates but omitted `plan_diff`, which also failed (`result:fail, required:false`) — the overall `pass` verdict is correct and independently confirmed, but the failed-gate enumeration in the run's headline PASS-claim artifact is incomplete.** Found by this run's C3 Auditor (finding c3-E-065-1_7-3, low). Fix: enumerate ALL failed non-required gates (add `plan_diff`), or state generically "all non-required gates that failed", so the report matches `gates_report.json`. Effort S.

Ověřeno 26. 12. 2026: `commands/aid-run.md:874`, strojový výsledek je úplný.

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

### IMP-273 Řádek registru hlídá zrušený příkaz
- pro: agenti
- priorita: nízká
- zapsáno: 2026-07-23, agent
- stav: čeká

Vedený je jako živý a ukazuje na nesouvisející kód.

#### Pro agenty
- Oblast: plugins/aid-orchestrator/defaults/enforcement-registry.yaml · druh: refactoring · původní priorita: medium · zdroj: curator (E-064-2_2)
**Every line-number `source:` ref added by `35a59ed` is stale at `35a59ed`.** Verified at HEAD: `aid-plan-fsm.sh:1282` is `cmd_epic_merge_to_plan() {`, not the `epic_lineage_unproven` gate (`:1415`); `aid-plan-fsm.sh:1231` is a comment about gate accumulation, not the `--expected-plan-sha` guard (`:1362-1368`); `aid-queue-add.sh:529` is a comment about plan_id derivation, not `queue_append_entry` (`:593`). Only `:724` and `:776` are correct. Every in-description ref (`:1250 :1256 :1292 :1335-1337 :1391 :1421 :1478`) also lands on unrelated lines — captured before `936322f` shifted the file by +29 lines, even though the registry commit landed *after* that fix. The durable form already exists in the same commit (`plan_branch_merge_target` uses `(grep: '_queue_entry_merge_target')`). Fix: convert all `<file>:<line>` refs in the new rows and descriptions to the grep-anchored form. Effort S.

Ověřeno 26. 12. 2026: `enforcement-registry.yaml:1522` (`plan_branch_expected_sha_guard`).

### IMP-275 Komentář registru mluví o špatném počtu řádků
- pro: agenti
- priorita: nízká
- zapsáno: 2026-07-23, agent
- stav: čeká

Ohlašuje tři živé, pod ním jsou čtyři zrušené.

#### Pro agenty
- Oblast: defaults/enforcement-registry.yaml + skills/pipeline.md + commands/aid-run.md + scripts/aid-auto-pipeline.sh:526 · druh: refactoring · původní priorita: low · zdroj: curator (E-064-2_2)
**Documentation-hygiene bundle, three independent one-liners.** (1) The registry block comment reads "THREE rows, deliberately split by what is actually WIRED today" and is immediately followed by FOUR rows (`plan_branch_merge_target`, `plan_queue_append_locked`, `plan_queue_entry_block_structure`, `plan_queue_scripted_transitions`); the `totals:` comment in the same commit says FOUR correctly. (2) `pipeline.md` and `aid-run.md` carry `Last Updated: 2026-07-22` but `936322f` (2026-07-23 local) edited both again without bumping — `CLAUDE.md` makes the bump mandatory for every modified skill. (3) `aid-auto-pipeline.sh:526` still records `queue_status: "queued"` in its epics manifest while `aid-queue-add.sh` now writes `status: pending` into the queue — harmless (`queued` stays read-accepted) but the two records of the same fact now disagree in wording. Effort S.

Ověřeno 26. 12. 2026: `enforcement-registry.yaml:1413`.

### IMP-276 Popis přeskočených kroků slibuje víc, než platí
- pro: agenti
- priorita: nízká
- zapsáno: 2026-07-23, agent
- stav: čeká

Seznam řídí jen záznam, samotné přeskočení má vlastní podmínku.

#### Pro agenty
- Oblast: plugins/aid-orchestrator/scripts/aid-fsm.sh:3547-3579 · druh: refactoring · původní priorita: medium · zdroj: curator (E-064-2_2)
**`AID_PLAN_BRANCH_SKIPPED_STAGES` is an SSOT for the telemetry, not for the skip — but its header claims both.** The header states the spy test "never keeps its own copy, so the emitted list can never drift from what the code actually skips". The test binds the array to the `done_advance_plan_branch_mode` TIMELINE EVENT. The actual skipping is three separate guards (`aid-fsm.sh:4032`, `:4241`, `:4284`) and nothing binds the nine names to those guards: a tenth stage added inside the 625-line block at `:4284` would be silently skipped and never listed, and a deleted guard would leave the event still claiming the stage was skipped. For a control whose purpose is "these nine release stages are structurally silenced", the announce-vs-do gap is the one that matters. Fix: soften the claim to what the test proves, or add a test that each array name resolves to a guarded call site (the version consistent with `AID-v3-principles.md` §1). Effort M.

Ověřeno 26. 12. 2026: komentář `aid-fsm.sh:5865` proti podmínce na řádku 6469.

### IMP-279 Návod pro vývojáře popisuje zrušené spouštění plánu
- pro: agenti
- priorita: nízká
- zapsáno: 2026-07-23, agent
- stav: čeká

Posílá čtenáře do fronty, která už není.

#### Pro agenty
- Oblast: docs/extending-aid.md · druh: refactoring · původní priorita: medium · zdroj: curator (E-064-2_2)
**No P064 plan-branch section, while this EPIC added a whole new library plus CLI and changed the gate-profile resolver contract.** `CLAUDE.md` names `docs/extending-aid.md` as the contributor-facing reference for new AID surface, and the file follows that convention with dedicated sections for the C3 bridge (P065), C4 release policy (E9), plan-level closure (IMP-232), the invalidation map and the delivery map. P064 has none, across both phases. Undocumented there: `scripts/lib/aid-queue-write.sh` (new library AND standalone CLI `set-status`/`set-plan`/`claim-next`/`get`/`deps`, the declared single queue writer, with a 0/1/2/3 exit-code contract the controller is instructed to branch on by hand); `gate_profile_resolve`'s new fourth positional and `--floor-file` out-of-band channel including the subshell caveat; `AID_PLAN_BRANCH_SKIPPED_STAGES` and the `_fsm_declared_plan_mode` / `unresolved` contract. `pipeline.md`'s prose is good but it is *operator* documentation — a contributor extending the queue writer or adding a boundary has nowhere to look. Effort M.

Ověřeno 26. 12. 2026: `docs/extending-aid.md:1187`.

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

### IMP-047 Stavbu dovedností hlídá program jen zčásti
- pro: agenti
- priorita: nevím
- zapsáno: 2026-02-27, agent
- stav: čeká

Délku a pořadí povinných pravidel nehlídá nic.

#### Pro agenty
- Oblast: all-skills · druh: enhancement · původní priorita: high · zdroj: brainstorm-audit-2026-02-27 + auditor (E-063-1_1 audit-report.yaml Low finding #12: pipeline.md 1861 / plan-writing.md 1076 / project-scanner.md 1100 / auditor.md 1064 lines, all >800 — corroborating instance of this same systemic finding)
**Establish and enforce skill file structural rules to prevent context overload.** AID skill files have grown organically without structural discipline, causing lost-in-the-middle and primacy/recency failures. Define and enforce these rules across all skill/command files: (1) MUST Rules at beginning of file (right after TL;DR), never at end; (2) command files must have Critical Rules block before any step; (3) every step in a command must have progress output instruction and self-check checklist; (4) niche/conditional content extracted to sub-skills loaded on-demand; (5) single skill file should not exceed 800 lines; (6) no step should reference rules that are only defined in a different file without inline reinforcement; **(7) sub-skill references MUST be directive, not informational — use "ACTION REQUIRED: READ `skills/file.md`" with explicit conditions, never passive "Full protocol: file" labels (AI treats passive references as context, not instructions); (8) command files that depend on sub-skills MUST include an explicit "Load sub-skills" step with keyword/condition checks and a self-check verifying the files were actually loaded.** Proven in v1.1.0: passive "Full protocol:" references in brainstorming.md were silently ignored; switching to "ACTION REQUIRED: READ" + command-level load step fixed the issue. Apply via comprehensive refactoring EPIC across all 21 skills and 13 commands. Sources: brainstorm-audit-2026-02-27, Fixes #1-#5 applied to aid-brainstorm.md as proof-of-concept, sub-skill loading fix 2026-02-27.

Patří sem i P041 SKILL-RETROFIT ze seznamu z června: 11 souborů je pořád ve výjimkách (`GRANDFATHERED` v `scripts/tests/test-skill-lint.sh`).

Ověřeno 26. 12. 2026: `aid-lint-skill.sh` hlídá část, `pipeline.md` má přes 1600 řádků.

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

Zbytek staré IMP-490 ze seznamu z června: výjimka pro jednu bránu (`aid-gate-waiver.sh`) se použije jen při běhu, na už zapsaný červený výsledek se kvůli tomuhle neuplatní.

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

Ověřeno 26. 12. 2026: kolizi souborů hlídá B8; ostatní body jednotlivě NEOVĚŘENY.

### IMP-649 Dořešit převzatá hlášení projektů bez rozhodnutí
- pro: agenti
- priorita: nevím
- zapsáno: nevím, agent
- stav: čeká

U převzatých hlášení chybí zapsané rozhodnutí.

#### Pro agenty
**Hlášení z projektů označená jen `PŘEVZATO` jsou po P099 znovu otevřená.** Sběrač je vypíše (acta 30+ bodů); roztřídit a zapsat rozhodnutí do souborů projektů.

Ověřeno 26. 12. 2026: značku nese v jednom projektu 57 řádků, v dalších 14 a 16; jednotlivá hlášení NEOVĚŘENA.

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

### IMP-655 Kontrola plánu vrací už hotové kroky
- pro: agenti
- priorita: nevím
- zapsáno: 2026-09-24, agent
- stav: čeká

U pokračujícího plánu se chtějí nové povinné údaje i u kroků, které jsou dávno sloučené.

#### Pro agenty
**Readiness lintuje i kroky dodaných fází.** ACTA #1: povinná pole psaní plánu (Reuse check) u kroků, které už jsou v gitu. Oprava: lint umí přeskočit kroky fází, které git prokáže jako dodané (`queue_entry_delivered`, jako P100 krok 5), nikdy podle stavu fronty. Triáž 24. 9. #20.

Ověřeno 26. 12. 2026: `skills/plan-writing.md:1477-1489` to tak dál předepisuje.

### IMP-658 Projekt může chvíli ukazovat na starou verzi AID
- pro: agenti
- priorita: nevím
- zapsáno: 2026-09-24, agent
- stav: čeká

Cesta se opraví až při startu plánu, ne při otevření sezení.

#### Pro agenty
**Workspace pinuje mrtvou verzi pluginu.** agents P008 #1. Oprava: SessionStart přepíše `plugin.yaml` `plugin_path` jen když zapsaná cesta neexistuje (ne „když se liší" — dvě session na různých verzích by ji přepisovaly); opravit odstavec vlastníků v `commands/aid-init.md:544`. Triáž 24. 9. #16.

Ověřeno 26. 12. 2026: `aid-plan-fsm.sh:1052` je jediný volající opravy.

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

Ověřeno 26. 12. 2026: `aid-fsm.sh:6483` volá bez `--tree`; týká se jen starších běhů po etapách, uzávěr plánu dostává správnou kopii.

### IMP-669 Pokyny žádají profil revize ve špatné chvíli
- pro: agenti
- priorita: nevím
- zapsáno: 2026-09-24, agent
- stav: čeká

Pokyn ho chce v závěru běhu, vzniká až při uzávěru plánu.

#### Pro agenty
**Mrtvý pokyn: skills/pipeline.md:1270-1279 říká vyrobit review-profile.json per EPIC**, vzniká ale až na konci plánu. Oprava: pokyn smazat. Triáž 24. 9. III M7.

Ověřeno 26. 12. 2026: `skills/pipeline.md:1383-1388` proti `aid-plan-fsm.sh:8845`.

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

Rozpočet hlavních testů je 450 sekund. Jestli ho drží i při zátěži, se neověřilo.

#### Pro agenty
T1 cesta k merge po 3.16.0 trvala 9,5 min při zátěži 10-15 (souběžný testbed); rozpočet T1 450 s ověří noční deník. Když přetáhne, `aid-test-tier-assign.sh` přesune nejdražší (IMP-711 jádro). (8. 11. 2026)

Ověřeno 26. 12. 2026: NEOVĚŘENO, chce skutečný běh; rozpočet je v `aid-test-tier.sh:70`.

### IMP-715 Zbytky živého náhledu obrazovek
- pro: agenti
- priorita: nevím
- zapsáno: 2026-11-08, agent
- stav: čeká

Hlavně chybí vyzkoušení na skutečné aplikaci.

#### Pro agenty
Zbytky 3.17.0 živého náhledu (`docs/plans/2026-11-08-3170-zivy-nahled.md` §Po revizi): doba života proxy (`lifetime.js`), zastavení po `answers`, Tailwind v4 `@source` v kopii, `stop-server.sh --stale` o proxy; NEOVĚŘENO naživo na skutečné aplikaci (HMR přes proxy, přihlášení přes dev API) - ověřit při příštím návrhu obrazovky ve jiný projekt (potřebuje `ui.live` v jeho project.yaml). (8. 11. 2026)

Ověřeno 26. 12. 2026: NEOVĚŘENO na skutečné aplikaci; `lifetime.js` řeší jen companion.

### IMP-734 Kontrola vzhledu nepozná vlastní výsledek
- pro: agenti
- priorita: vysoká
- zapsáno: 2026-07-30, agent
- stav: čeká

Nástroj zapíše „prošlo“ jinam, než kde to AID čte. Krok s úpravou obrazovky proto nejde uzavřít skutečným měřením, jen výjimkou.

#### Pro agenty
Staré označení: hlášení z jiného projektu, tam IMP-470. `lib/ui-fidelity/ui-compare.mjs` (`writeVerdict`) zapisuje do `verdict.json` pole `verdict` na nejvyšší úrovni, `scripts/aid-fsm.sh:4939` čte `.ui_fidelity.result // "unverifiable"`. I úspěšné porovnání proto skončí `frontend_visual_fidelity_block`. Sady `test-fsm-ui-fidelity.sh` a `test-ui-fidelity-e2e.sh` si soubor píšou ručně ve tvaru, který brána čeká, takže rozpor nevidí. Oprava: jeden tvar na obou stranách a test, který bráně předá výstup skutečného `ui-compare.mjs`.

Ověřeno 26. 12. 2026: zapisovač i čtenář ve verzi 3.20.0 se dál rozcházejí.

### IMP-735 Krok může běžet souběžně s tím, na čem závisí
- pro: agenti
- priorita: vysoká
- zapsáno: 2026-08-26, agent
- stav: čeká

Kontrola plánu takové pořadí pustí a druhý krok pak staví na něčem, co ještě není.

#### Pro agenty
Staré označení: IMP-520 v seznamu z června. `aid-plan-parallel-check.sh` porovnává ve vlně soubory a rozhraní, ne `Depends on`. Oprava: odmítnout vlnu, v níž je krok i jeho (i nepřímá) závislost.

Ověřeno 26. 12. 2026: zkušební plán, kde krok 2 závisí na kroku 1 a oba jsou v téže skupině, prošel `aid-plan-parallel-check.sh` i `aid-generation-readiness.sh` (PASS).

### IMP-736 Zaseknutá brána neskončí ani po vypršení času
- pro: agenti
- priorita: střední
- zapsáno: 2026-08-09, agent
- stav: čeká

Program, který neposlechne první výzvu k ukončení, drží běh dál.

#### Pro agenty
Staré označení: IMP-486 v seznamu z června. `scripts/aid-run-gates.sh:218` volá `timeout "$timeout_s"` bez `-k`. Doplnit tvrdé ukončení po krátké lhůtě, jak už to má sloučení kroku (`-k 10`), a test s programem, který SIGTERM ignoruje.

Ověřeno 26. 12. 2026: řádek 218 je beze změny.

### IMP-737 Původ práce jde zapsat jako ověřený bez ověření
- pro: agenti
- priorita: nízká
- zapsáno: 2026-07-12, agent
- stav: čeká

Pomocný příkaz přijme tvrzení „prokázáno“ i bez důkazu.

#### Pro agenty
Staré označení: IMP-268 v seznamu z června. `scripts/lib/aid-plan-manifest.sh` jde spustit samostatně; `update` a `add-epic` (osmý parametr `lineage`) přijmou `proven` od kohokoli. Buď příkazovou podobu zrušit, nebo `proven` odmítat mimo ověřující funkci.

Ověřeno 26. 12. 2026: řádky 1653-1654 oba podpříkazy dál volají.

### IMP-738 Brána, která nemůže selhat, se počítá jako splněná
- pro: agenti
- priorita: střední
- zapsáno: 2026-07-27, agent
- stav: čeká

Příkaz, který vždy uspěje, vypadá v přehledu stejně jako skutečná kontrola.

#### Pro agenty
Staré označení: IMP-281 v seznamu z června. Runner pozná jen uzavřený seznam hlášek typu „0 souborů zkontrolováno“ (`vacuous_pass`). Brána s příkazem `true` nebo `:` projde a kontrola nastavení ji nehlásí. Původní případ byla brána dokumentace nahrazená za `true`. Oprava: upozornění při kontrole nastavení bran.

Ověřeno 26. 12. 2026: `aid-run-gates.sh:232-239` a `aid-gate-name-lint.sh` takový příkaz nehledají.

### IMP-739 Souhrn běhu může tiše vynechat revize kroků
- pro: agenti
- priorita: nízká
- zapsáno: 2026-07-13, agent
- stav: čeká

Na počítači se zjednodušeným vyhledávacím nástrojem by se kroky přeskočily bez hlášky.

#### Pro agenty
Staré označení: zbytek IMP-274 v seznamu z června. `scripts/aid-fsm.sh:2022` bere číslo kroku přes `grep -oP … || true`; bez podpory PCRE je prázdné a krok se přeskočí. Poslední produkční místo s `grep -P`. Nahradit výrazem v bashi.

Ověřeno 26. 12. 2026: řádek 2022 je beze změny, jiné produkční místo není.

### IMP-740 Falešné hlášení souboru mimo rozsah kroku
- pro: agenti
- priorita: nízká
- zapsáno: 2026-07-11, agent
- stav: čeká

Cesta zapsaná vzorem se v jedné kontrole porovnává doslova.

#### Pro agenty
Staré označení: OBS-20260711-03 v seznamu z června. Událost `commit_scope_violation` (`scripts/aid-fsm.sh:5259-5296`) porovnává povolené cesty doslova nebo předponou, kdežto brána rozsahu používá společné porovnání vzorů (`_aid_ancillary_glob_match`). Použít totéž. Událost jen upozorňuje, nic neblokuje.

Ověřeno 26. 12. 2026: porovnání se dál liší.

### IMP-741 Vydání může přepsat popis minulé verze
- pro: agenti
- priorita: střední
- zapsáno: 2026-07-11, agent
- stav: čeká

Předem napsané novinky pod „zatím nevydáno“ se nepřevedou a v úvodním souboru zůstane u nového čísla starý text.

#### Pro agenty
Staré označení: zbytek OBS-20260711-05 v seznamu z června. `scripts/aid-release.sh` nezná oddíl `[Unreleased]` a v README u řádku `(current)` vymění jen číslo verze, popis minulého vydání zůstane. Už vydané oddíly jsou chráněné (kontrola značky). Oprava: oddíl převzít, u README řádek přidat, nebo vydání zastavit s návodem.

Ověřeno 26. 12. 2026: slovo `Unreleased` ve skriptu není.

### IMP-742 Dokončené plány zůstávají mezi živými
- pro: agenti
- priorita: nízká
- zapsáno: 2026-08-11, agent
- stav: čeká

Uzávěr je nepřesune do archivu, složka plánů pak klame.

#### Pro agenty
Staré označení: IMP-496 v seznamu z června. Žádný příkaz nepřesouvá plán do `.aid-o/plans/archive/`; `aid-fsm.sh:7076` a `lib/aid-lifecycle.sh:1484` tam jen čtou. V tomto repozitáři je 12 plánů mimo archiv a 56 v něm, přesouvaly se ručně. Přesun patří do uzávěru plánu.

Ověřeno 26. 12. 2026: zápis do archivu v kódu není.

### IMP-743 Testy, jejichž kontrola nemůže selhat
- pro: agenti
- priorita: vysoká
- zapsáno: 2026-08-12, agent
- stav: čeká

Část testů projde, i když hlídaná věc neplatí.

#### Pro agenty
Staré označení: IMP-504 v seznamu z června. V sadách bats řádek `! příkaz`, po kterém v testu následuje další příkaz, test nikdy neshodí (bash u negace nekončí na chybě). Nahradit `run` + kontrolou kódu nebo přidat `|| false`; pak kontrola, která nový výskyt odmítne. Negace na posledním řádku testu je v pořádku.

Ověřeno 26. 12. 2026: hrubé strojové počítání našlo 103 takových míst ve 45 sadách, kontrola v repu není; u jednotlivých míst nutno ověřit ručně.

### IMP-744 Přehled testů hlásí dvojí běh, který se nekoná
- pro: agenti
- priorita: nízká
- zapsáno: 2026-08-14, agent
- stav: čeká

Zbytky zrušeného auditu testů nezná patra a nikdo je nepoužívá.

#### Pro agenty
Staré označení: IMP-492 a IMP-507 v seznamu z června. `scripts/aid-test-inventory.sh` nezná `--tier` a mimo testy ho nic nevolá; `.aid-o/config/test-catalog.yaml` má trvale `status: proposed`; registr vynucení nese záznamy o smazaných skriptech `aid-test-audit-*`. Rozhodnout, co z rodiny `aid-test-catalog-*` a `aid-test-adapter-*` smazat, a zbytek naučit patra.

Ověřeno 26. 12. 2026: skript patra dál nezná, volající v produkčním kódu není.

### IMP-745 Výjimka pro běhy ze starší verze už nic nedělá
- pro: agenti
- priorita: nízká
- zapsáno: 2026-07-08, agent
- stav: čeká

Datum, od kterého platí, zůstalo na květnu; po aktualizaci uprostřed běhu proto platí nová pravidla i na starou práci.

#### Pro agenty
Staré označení: OBS-20260708-02 v seznamu z června. `scripts/aid-fsm.sh` má `DEPLOY_DATE` 2026-05-08 a `fsm_check_grandfather` (řádek 1252, použití 2315, 4955, 5031) tak neplatí pro žádný dnešní běh. Buď výjimku smazat, nebo ji vázat na verzi, se kterou běh začal (nejdřív IMP-674).

Ověřeno 26. 12. 2026: datum je beze změny, verze se do běhu nezapisuje.

### IMP-746 Kontroly na GitHubu používají zastaralé kroky
- pro: agenti
- priorita: nízká
- zapsáno: 2026-06-04, agent
- stav: čeká

Tři místa mají starší verzi a nikdo neověřil, jestli ještě fungují.

#### Pro agenty
Staré označení: oddíl CI follow-ups v seznamu z června. `.github/workflows/ui-fidelity.yml:19,22` používá `actions/checkout@v4` a `actions/setup-node@v4`, `nightly-tests.yml:161` `actions/upload-artifact@v4`; tyhle verze vznikly pro Node 20, který GitHub ukončil. Ostatní úlohy mají `checkout` už na `@v5`.

Ověřeno 26. 12. 2026: verze v souborech přečtené; jestli úloha kvůli tomu na GitHubu opravdu padá, ověřeno není.

### IMP-747 Ručně smazaný stav běhu nikdo neohlásí
- pro: agenti
- priorita: nízká
- zapsáno: 2026-07-02, agent
- stav: čeká

Běh pak začne znovu pod stejným číslem, jako by předchozí nebyl.

#### Pro agenty
Staré označení: zbytek OBS-20260702-01 v seznamu z června. `aid-fsm.sh init` hlídá jen existující stavový soubor nebo jeho archiv (řádky 3593-3650). Když někdo `fsm-state.yaml` smaže ručně, dřívější `fsm_init` v časové ose nikdo nečte. Řádná cesta (`plan-run --restart`) starý běh archivuje. Oprava: init odmítne, když časová osa už začátek běhu má a není k tomu doklad o řádném nahrazení (`plan-state --supersede-epic` smí init zopakovat).

Ověřeno 26. 12. 2026: kontrola časové osy v `init` není.

### IMP-748 Část nastavení bran nikdo nečte
- pro: agenti
- priorita: nízká
- zapsáno: 2026-06-04, agent
- stav: čeká

Blok o tom, co se přijme samo a co chce revizi, nemá žádný účinek.

#### Pro agenty
Staré označení: oddíl P041, `config` non-role v seznamu z června. Blok `content_quality` v `defaults/execution.yaml:336-344` (`auto_accept_when`, `review_required_when`, `review_agent`, `max_review_fix_cycles`) nemá v kódu ani v dovednostech čtenáře a jmenuje roli `config`, která neexistuje. Smazat ze šablony; poznámka v `test-gates-hygiene.sh:66` ho mylně označuje za živý.

Ověřeno 26. 12. 2026: hledání celého pluginu vrátilo jen šablonu a tu poznámku.

### IMP-749 Zkušební běh může posunout skutečnou hlavní větev
- pro: agenti
- priorita: nízká
- zapsáno: 2026-07-27, agent
- stav: čeká

Zkouška AID na sobě samém sdílí větve s repozitářem, který zkouší. Od července se to neopakovalo.

#### Pro agenty
Staré označení: IMP-280 (původní význam čísla) v seznamu z června. Zkušební běh v připojené pracovní kopii sdílí `.git` se zdrojem. Kontrola, která by porovnala `git rev-parse --git-common-dir` a běh odmítla nebo chtěla samostatný klon, není. Zkoušet na samostatném klonu.

Ověřeno 26. 12. 2026: porovnání v kódu není; dnešní zkoušky takhle neběží.

### IMP-755 Uložení vlastních záznamů zastaví závěr plánu
- pro: agenti
- priorita: střední
- zapsáno: 2026-07-31, agent
- stav: čeká

Když se záznamy AID uloží do gitu hned po zmrazení, kontroly se odmítnou spustit, i když se na díle nic nezměnilo.

#### Pro agenty
Staré označení: hlášení z jiného projektu, tam IMP-474. Týká se projektů, které `.aid-o/work/plan-state/` verzují. `freeze` posun jen v doprovodných cestách uzná a poradí `--accept-ancillary`, kandidát zůstane. `plan-finalize --stage gates` ale dál chce, aby špička větve byla přesně kandidát (`scripts/aid-plan-fsm.sh:3869-3875`), a přijatou špičku (`accepted_head`) nečte. Oprava: přijatou špičku uznat i tady a brány přitom pustit nad původním `candidate_sha`; dnešní přepnutí by vzalo posunutou špičku větve a report by nesl jiný commit. Obejití: mezi `freeze` a `gates` nic neukládat.

Ověřeno 26. 12. 2026: přečteno v kódu 3.20.0, živě nezkoušeno.

### IMP-756 Úprava plánu před spuštěním chce ruční úklid
- pro: agenti
- priorita: střední
- zapsáno: 2026-08-27, agent
- stav: čeká

I když se ještě nic nespustilo, chce AID příkaz navíc a ruční vytvoření stránky plánu.

#### Pro agenty
Staré označení: IMP-524 v seznamu z června. `plan-run` po změně plánu skončí `plan_changed_since_seal` a radí `mv` transakce, i když žádný běh nevznikl; zastaralá stránka skončí `plan_page_missing` (`scripts/aid-plan-fsm.sh:10000-10036`). Řádná cesta s archivací a záznamem je `plan-run --restart --reason`, odmítnutí ji ale neporadí. Oprava: transakci bez běhu archivovat samo a zalogovat (nebo poradit restart), stránku vytvořit znovu samo.

Ověřeno 26. 12. 2026: obě odmítnutí v kódu jsou.

### IMP-757 Krok nepozná, že rozbil test celé aplikace
- pro: agenti
- priorita: střední
- zapsáno: 2026-07-11, agent
- stav: čeká

Změna sdíleného chování se s testy v prohlížeči potká až na konci plánu nebo v noci.

#### Pro agenty
Staré označení: zbytek OBS-20260711-02 v seznamu z června. Převzetí kroku spouští příkazy z jeho kritérií, uzávěr noční testy jmenované v plánu, které mají v `plan_tests` příkaz, zbytek noční běh. Při kroku ale nikdo nevybere celou e2e sadu podle dotčených cest: `scripts/aid-step-check.sh:235-245` sleduje jen změněné testovací soubory. Původní návrh chtěl tu sadu v povinném ověření kroku; standard testů mezitím dal drahé testy do noci, proto je tady navržené jen upozornění revizi kroku. Souvisí IMP-228 a IMP-283.

Ověřeno 26. 12. 2026: výběr podle cest v kontrole kroku není.

### IMP-758 Jedna drahá sada testů si staví začátek pořád znovu
- pro: agenti
- priorita: nízká
- zapsáno: 2026-08-14, agent
- stav: čeká

Prodlužuje běh testů, výsledek neovlivňuje.

#### Pro agenty
Staré označení: zbytek IMP-505 v seznamu z června. `test-aid-plan-release-boundary.bats` připravuje výchozí stav v `setup()` pro každý ze 125 případů; sesterská `test-aid-plan-final-boundary.bats` už používá snímek (`snapshot.bash`). Udělat totéž, předtím změřit.

Ověřeno 26. 12. 2026: snímek v téhle sadě použitý není; dnešní čas změřený není.

### IMP-760 Po pádu jedné brány běží znovu všechny
- pro: agenti
- priorita: střední
- zapsáno: 2026-08-11, agent
- stav: čeká

Opravený plán čeká znovu i na kontroly, které minule prošly a kterých se oprava netýká.

#### Pro agenty
Staré označení: zbytek IMP-498 v seznamu z června. Zelené brány se převezmou z minulého pokusu, jen když mají `definition_sha256` (`scripts/aid-plan-fsm.sh:3985-3988`). Když ale některá povinná brána spadne, `--stage gates` skončí dřív, než otisky zapíše (`:4197-4235`), takže další pokus nemá co převzít. Oprava: i při pádu zapsat do reportu otisky a také řádky převzaté z minula (dnes se přidávají až za návratem s chybou). Druhá část původního návrhu: nejdřív zopakovat spadlou sadu, pak teprve celek.

Ověřeno 26. 12. 2026: pořadí v kódu to potvrzuje, živě nezkoušeno.

## Hotové
- IMP-001 2026-12-26 Ukázky postupů pro složitější běhy - neplatí, staré příkazy a dovednosti zrušila přestavba z 3. 3. 2026
- IMP-003 2026-12-26 Pravidla pro kontejnery na jednom místě - neplatí, staré příkazy a dovednosti zrušila přestavba z 3. 3. 2026
- IMP-005 2026-12-26 Popis příkazu pro brainstorming bez předkroků - neplatí, staré příkazy a dovednosti zrušila přestavba z 3. 3. 2026
- IMP-007 2026-12-26 Dva různé popisy přizpůsobení ukázky - neplatí, staré příkazy a dovednosti zrušila přestavba z 3. 3. 2026
- IMP-008 2026-12-26 Rozdělit dlouhou dovednost pro brainstorming - vyřešeno, ověřeno v kódu
- IMP-009 2026-12-26 Nastavení přeskočí napojení na chat - neplatí, staré příkazy a dovednosti zrušila přestavba z 3. 3. 2026
- IMP-012 2026-12-26 Dělení práce odděluje server a obrazovky - neplatí, staré příkazy a dovednosti zrušila přestavba z 3. 3. 2026
- IMP-016 2026-12-26 Popsat úsporný tvar manifestu - neplatí, staré příkazy a dovednosti zrušila přestavba z 3. 3. 2026
- IMP-017 2026-12-26 Ověřit oddělené kopie při souběžném běhu - sloučeno s IMP-014, je to stejná zkouška
- IMP-028 2026-12-26 Zadání agentů bez značek nedůvěryhodného obsahu - neplatí, staré příkazy a dovednosti zrušila přestavba z 3. 3. 2026
- IMP-029 2026-12-26 Tři zastaralé cesty v pokynech - neplatí, staré příkazy a dovednosti zrušila přestavba z 3. 3. 2026
- IMP-030 2026-12-26 Odkazy na neexistující šablony - neplatí, staré příkazy a dovednosti zrušila přestavba z 3. 3. 2026
- IMP-031 2026-12-26 Ručně psané počty příkazů a dovedností - neplatí, staré příkazy a dovednosti zrušila přestavba z 3. 3. 2026
- IMP-032 2026-12-26 Verze na dvou místech bez kontroly - vyřešeno, ověřeno v kódu
- IMP-033 2026-12-26 Obnovení přeskočí rozdělanou práci - neplatí, staré příkazy a dovednosti zrušila přestavba z 3. 3. 2026
- IMP-034 2026-12-26 Dva různé zápisy zákazu přepnutí uživatele - neplatí, staré příkazy a dovednosti zrušila přestavba z 3. 3. 2026
- IMP-039 2026-12-26 Popis eskalace v chatu bez čtvrté volby - neplatí, staré příkazy a dovednosti zrušila přestavba z 3. 3. 2026
- IMP-040 2026-12-26 Schválení četlo audit, který ještě nevznikl - neplatí, staré příkazy a dovednosti zrušila přestavba z 3. 3. 2026
- IMP-041 2026-12-26 Nejde poznat, kdo udělil oprávnění - neplatí, staré příkazy a dovednosti zrušila přestavba z 3. 3. 2026
- IMP-042 2026-12-26 Zákazy příkazů šly obejít pořadím přepínačů - neplatí, staré příkazy a dovednosti zrušila přestavba z 3. 3. 2026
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
- IMP-086 2026-12-26 Otázky při brainstormingu chodí najednou - nahrazeno, původní návrh bez otázek předem se nepostavil
- IMP-087 2026-12-26 Dlouhý plán nešel převést na běh - neplatí, etapy, fronta a tehdejší závěrečná kontrola z AID odešly
- IMP-088 2026-12-26 Převod odmítal platnou roli - neplatí, etapy, fronta a tehdejší závěrečná kontrola z AID odešly
- IMP-102 2026-12-26 Počítání kritérií zakrylo prázdný soubor - vyřešeno, ověřeno v kódu
- IMP-104 2026-12-26 Popis sliboval zápis za všech okolností - vyřešeno, ověřeno v kódu
- IMP-105 2026-12-26 Test vypnutého upozornění, volba už neexistuje - vyřešeno, ověřeno v kódu
- IMP-106 2026-12-26 Test zprávy o dodávce bez úvodu - vyřešeno, ověřeno v kódu
- IMP-107 2026-12-26 Hotové kontroly vedené jako plánované - vyřešeno, ověřeno v kódu
- IMP-108 2026-12-26 Hledání závislé na verzi nástroje - vyřešeno, ověřeno v kódu
- IMP-115 2026-12-26 Odkaz na verzi, která nevyšla - vyřešeno, ověřeno v kódu
- IMP-116 2026-12-26 Nové řádky registru s jiným typem hodnoty - vyřešeno, ověřeno v kódu
- IMP-117 2026-12-26 Záporný počet stop prošel kontrolou - vyřešeno, ověřeno v kódu
- IMP-118 2026-12-26 Číslování závěrečných kroků - vyřešeno, ověřeno v kódu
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
- IMP-164 2026-12-26 Kontrola vzhledu bez odkazu na pravidlo - vyřešeno, ověřeno v kódu
- IMP-166 2026-12-26 Číslo plánu s pomlčkou - neplatí, etapy, fronta a tehdejší závěrečná kontrola z AID odešly
- IMP-168 2026-12-26 Kontrola zlomků kritérií měla mezeru - vyřešeno, ověřeno v kódu
- IMP-169 2026-12-26 Řádek registru bez přesného místa - vyřešeno, ověřeno v kódu
- IMP-171 2026-12-26 Zastaralá čísla řádků u kontrol - neplatí, etapy, fronta a tehdejší závěrečná kontrola z AID odešly
- IMP-172 2026-12-26 Výpis přihlášení se zapisoval celý - neplatí, etapy, fronta a tehdejší závěrečná kontrola z AID odešly
- IMP-173 2026-12-26 Popis kontroly sliboval víc, než uměla - neplatí, etapy, fronta a tehdejší závěrečná kontrola z AID odešly
- IMP-174 2026-12-26 Povinná pole se neověřovala - neplatí, etapy, fronta a tehdejší závěrečná kontrola z AID odešly
- IMP-175 2026-12-26 Zkušební data bez testu - neplatí, etapy, fronta a tehdejší závěrečná kontrola z AID odešly
- IMP-176 2026-12-26 Otisky se kontrolovaly jen tvarem - neplatí, etapy, fronta a tehdejší závěrečná kontrola z AID odešly
- IMP-180 2026-12-26 Test hledal text, který už neexistoval - neplatí, etapy, fronta a tehdejší závěrečná kontrola z AID odešly
- IMP-181 2026-12-26 Dva staré pády převodu plánu - neplatí, etapy, fronta a tehdejší závěrečná kontrola z AID odešly
- IMP-182 2026-12-26 Popis otisku neodpovídal výpočtu - neplatí, etapy, fronta a tehdejší závěrečná kontrola z AID odešly
- IMP-185 2026-12-26 Nezávislost se měřila možností, ne skutečností - neplatí, etapy, fronta a tehdejší závěrečná kontrola z AID odešly
- IMP-186 2026-12-26 Přepínače kontrol bez záznamu - neplatí, etapy, fronta a tehdejší závěrečná kontrola z AID odešly
- IMP-188 2026-12-26 Pět míst přepisovalo stejný soubor - neplatí, etapy, fronta a tehdejší závěrečná kontrola z AID odešly
- IMP-189 2026-12-26 Větev běhu bez pozdější opravy - vyřešeno, ověřeno v kódu
- IMP-190 2026-12-26 Závěrečná zpráva s vyřešenými body - neplatí, etapy, fronta a tehdejší závěrečná kontrola z AID odešly
- IMP-192 2026-12-26 Jedno pravidlo, kam patří zprávy o dodávce - vyřešeno, ověřeno v kódu
- IMP-195 2026-12-26 Špatný počet tříd odchylek v popisu - neplatí, etapy, fronta a tehdejší závěrečná kontrola z AID odešly
- IMP-196 2026-12-26 Dvě nezávislé kontroly měly stejný text - neplatí, etapy, fronta a tehdejší závěrečná kontrola z AID odešly
- IMP-198 2026-12-26 Dvakrát použitá čísla v backlogu - vyřešeno, ověřeno v kódu
- IMP-201 2026-12-26 Kosmetická změna zneplatnila důkazy - vyřešeno, ověřeno v kódu
- IMP-203 2026-12-26 Poznámka bez konkrétní práce, zamítnuto - vyřešeno, ověřeno v kódu
- IMP-204 2026-12-26 Výjimka jen pro vysoké riziko - neplatí, etapy, fronta a tehdejší závěrečná kontrola z AID odešly
- IMP-205 2026-12-26 Pravidla rizika psaná na dvou místech - neplatí, etapy, fronta a tehdejší závěrečná kontrola z AID odešly
- IMP-207 2026-12-26 Odkaz na kontrolu z budoucnosti - neplatí, týkalo se jedné historické zprávy tehdejšího auditu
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
- IMP-223 2026-12-26 Padající sada bran, 15 z 15 případů prochází - vyřešeno, ověřeno v kódu
- IMP-224 2026-12-26 Přehled změn bez dvou oprav - vyřazeno, přehled změn vydané verze se zpětně nepřepisuje
- IMP-225 2026-12-26 Kontrola hledala schválení, které nevznikalo - neplatí, etapy, fronta a tehdejší závěrečná kontrola z AID odešly
- IMP-227 2026-12-26 Rozpor, kolik souborů má kurátor zapsat - neplatí, etapy, fronta a tehdejší závěrečná kontrola z AID odešly
- IMP-229 2026-12-26 Ručně vedený seznam ploch vydání - neplatí, etapy, fronta a tehdejší závěrečná kontrola z AID odešly
- IMP-231 2026-12-26 Staré volání v sadě bran, 15 z 15 případů prochází - vyřešeno, ověřeno v kódu
- IMP-233 2026-12-26 Kontrola hledala výsledek bran jinde - neplatí, etapy, fronta a tehdejší závěrečná kontrola z AID odešly
- IMP-234 2026-12-26 Revizor nedostal seznam změněných souborů - neplatí, etapy, fronta a tehdejší závěrečná kontrola z AID odešly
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
- IMP-249 2026-12-26 Po dokončení nešly obnovit důkazy - nahrazeno, nové důkazy dává nový pokus o uzávěr plánu
- IMP-250 2026-12-26 Souhrn smyčky bez ochrany proti úpravě - neplatí, etapy, fronta a tehdejší závěrečná kontrola z AID odešly
- IMP-251 2026-12-26 Číslo nálezu podle pořadí - neplatí, etapy, fronta a tehdejší závěrečná kontrola z AID odešly
- IMP-252 2026-12-26 Poškozený výsledek se odmítal jen náhodou - neplatí, etapy, fronta a tehdejší závěrečná kontrola z AID odešly
- IMP-253 2026-12-26 Přepis souhrnu ztratil ruční eskalaci - neplatí, etapy, fronta a tehdejší závěrečná kontrola z AID odešly
- IMP-270 2026-12-26 Hledání čísla běhu závislé na verzi nástroje - neplatí, etapy, fronta a tehdejší závěrečná kontrola z AID odešly
- IMP-271 2026-12-26 Třetí způsob čtení režimu plánu - vyřešeno, ověřeno v kódu
- IMP-272 2026-12-26 Návod četl režim ze špatného místa - vyřešeno, ověřeno v kódu
- IMP-274 2026-12-26 Odkazy na přesunutý kód - neplatí, etapy, fronta a tehdejší závěrečná kontrola z AID odešly
- IMP-277 2026-12-26 Výjimka revize popsaná jen v textu - neplatí, etapy, fronta a tehdejší závěrečná kontrola z AID odešly
- IMP-278 2026-12-26 Varování neodpovídalo kódu - neplatí, etapy, fronta a tehdejší závěrečná kontrola z AID odešly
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
- IMP-646 2026-12-26 Záznam hooků má strop velikosti - vyřešeno, ověřeno v kódu
- IMP-647 2026-12-26 Čekání pozná i agenty na pozadí - vyřešeno, ověřeno v kódu
- IMP-659 2026-12-26 Čekání pozná agenta puštěného bez přepínače - vyřešeno, ověřeno v kódu
- IMP-666 2026-12-26 Závěr sám spustí noční testy z plánu - vyřešeno, ověřeno v kódu
- IMP-670 2026-12-26 Návrh směrů bez cizího generátoru - vyřešeno, ověřeno v kódu
- IMP-673 2026-12-26 Zástupce rozhoduje eskalace v automatickém režimu - vyřešeno, ověřeno v kódu
- IMP-676 2026-12-26 Přestavba etap na milníky - neplatí, etapy, fronta a tehdejší závěrečná kontrola z AID odešly
- IMP-685 2026-12-26 Kontrola textů nepustí nudný text - vyřešeno, ověřeno v kódu
- IMP-689 2026-12-26 Potvrzovací kolo čte jen opravu a otevřené nálezy - vyřešeno, celý rozdíl jde do zadání jen v náhradní cestě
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
