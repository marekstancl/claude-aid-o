# AID — AI Development Orchestrator

**Multi-agent orchestration plugin for [Claude Code](https://claude.com/claude-code).** Current version: see [Changelog](#changelog).

You describe what you want to build. AID brainstorms the design with you, generates a plan, dispatches agents, runs quality gates, and delivers reviewed code — you approve the plan and the merge, everything in between is autonomous.

---

## Disclaimer — Autonomous Mode & Elevated Permissions

> **USE AT YOUR OWN RISK.** AID's autonomous mode (`/aid-run --auto`) grants Claude Code **elevated permissions** for the duration of the session. This means Claude can autonomously edit files, run shell commands, install packages, push code to remote repositories, and interact with configured MCP services — **all without asking for confirmation**.
>
> **What Claude CANNOT do (hard-deny list, non-overridable):**
> - `rm -rf /`, `git push --force`, `git reset --hard`, `sudo`, `chmod 777`, `chown`
> - Access `~/.ssh`, `~/.aws`, `~/.gnupg`, `/etc`, or Claude's own config
>
> **Safety mechanisms exist** (deny-list, escalation triggers, scope checking), but they do not eliminate all risk. Autonomous AI agents can produce unexpected results. Always review the plan before starting, use `--dry-run` to preview, and keep `/aid-stop` in mind.

## Quick Start

```bash
# Fast Mode — small task, < 2 min overhead
/aid-do "Add input validation to the login form"
# → implements, logs to Q-001.md, done

# Full Pipeline — plan + execute + gates
/aid-plan "Build a REST API with auth and CRUD"
# → brainstorm → architecture → plan.json

/aid-run P001
# → READY → EXECUTE (agents) → GATES (tests, lint, security) → DONE
```

Or go fully autonomous:

```bash
/aid-run P001 --auto
# → runs the plan unattended, pausing only on genuine escalations
```

## Installation

```bash
# In Claude Code CLI:
/plugin marketplace add marekstancl/claude-aid-o
/plugin install aid-orchestrator@claude-aid-o
/aid-init    # creates .aid-o/ workspace, detects your stack
```

## What You Get

**6-state bash FSM** — READY → EXECUTE → GATES → DONE (happy path), with ESCALATION and ERROR branches. State transitions enforced by bash scripts, not LLM instructions. Deterministic, auditable, crash-recoverable.

**Fast Mode (`/aid-do`)** — For tasks under 2 hours. < 2 min overhead. Creates a quick log (Q-NNN.md), skips the plan pipeline.

**5 agents** — Implementer (and its low-effort twin), Reviewer-light, Gate-fixer, Project-scanner. The Implementer is dispatched per step from your plan's dependency graph; every delivery is read by reviewer rounds (each step, then the whole plan), including an independent second-provider reviewer (Codex) where configured.

**Quality gates with auto-fix** — Tests, lint, build, security scan run via `aid-run-gates.sh`. Gate failures trigger the gate-fixer agent (up to 3 attempts) before escalating to you.

**Evidence trail** — Every event, gate result, and decision is recorded in `.aid-o/work/evidence/` as `timeline.jsonl`. Full auditability.


## Commands

| Command | What it does |
|---------|-------------|
| `/aid-do [task]` | Fast Mode — implement small task with < 2 min overhead |
| `/aid-plan [topic]` | Brainstorm → architecture → plan.json (merges old brainstorm + write-plan + plan-epic) |
| `/aid-run P<NNN>` | Run a plan as one run on `plan/<id>`: READY → EXECUTE → GATES → DONE. Use `--auto` for autonomous mode |
| `/aid-status [id]` | Plan and run status — FSM state, steps, gates |
| `/aid-init` | Create or upgrade the `.aid-o/` workspace — base manifest, stack auto-detection, idempotent |
| `/aid-setup [module]` | Configure what init created — permissions, integrations, CLAUDE.md, stack re-scan |
| `/aid-verify-plan` | Independent adversarial review of a plan before it goes to execution |
| `/aid-ui` | Guided UI design outside the AID pipeline: references, visual direction chosen by the PM, design standard, build, verification, brand page |
| `/aid-verify-implementation` | Independent adversarial DONE review of an implementation before it is trusted as complete |
| `/aid-stop` | Emergency stop — save progress, restore permissions |
| `/aid-help [topic]` | Progressive help — Level 0 cheat sheet → Level 3 architecture deep-dive |

The visual companion for UI brainstorming is a skill loaded by `/aid-plan`, not a separate command.

## How the Pipeline Works

```
/aid-plan → plan.json → /aid-run
                            │
                      ┌─────┴─────┐
                      ▼           ▼
                   READY    (aid-fsm.sh validates)
                      │
                      ▼
                   EXECUTE ◄──── dispatch agents (parallel where DAG allows)
                      │
                  all steps done
                      ▼
                    GATES ───► aid-run-gates.sh (tests, lint, build, security, scope)
                      │
               ┌──────┴──────┐
               ▼              ▼
           all pass      gate fails
               │              │
               ▼              ▼
             DONE      ESCALATION → gate-fixer (auto) or PM (manual)
               │              │
               ▼              └──► retry → GATES
   plan review + close
```

**Manual mode** — PM approves at READY and reviews at ESCALATION.
**Autonomous mode (`--auto`)** — Only genuine escalations require PM; all other checkpoints are agent-validated.

## Configuration

Init creates, setup configures: `/aid-init` writes the initial config files, `/aid-setup` owns
every change after that. Both live in `.aid-o/config/`:

| File | Controls | Changed by |
|------|----------|-----------|
| `execution.yaml` | Gate commands, retry limits, dispatch strategy | hand-edited; `/aid-init` only offers additive upgrades |
| `project.yaml` | Stack detection, project preferences | `/aid-setup scan` |
| `permissions.yaml` | Agent permission presets | `/aid-setup permissions` |
| `integrations.yaml` | MCP integrations (memory, …) | `/aid-setup integrations` |

## Changelog

- **v3.20.1** (current) — opravné vydání: bod plánu se změří i na systému s novým příkazem `date` a bod bez výsledku krok zastaví; kontroly před sloučením běží na strojích GitHubu
- **v3.20.0** — backlog má ve všech projektech jeden tvar a uzávěr plánu ho hlídá; projekt, který svůj soubor nepřevedl, pokračuje postaru
- **v3.19.2** — opravné vydání: devět chyb z nočních testů (tiše zastavené vydání, souběžné obnovení běhu, dvojí cena práce ve studiu, nástroje studia hned po instalaci)
- **v3.19.1** — logo ve studiu /aid-ui kreslí nejnovější obrázkový model OpenAI, ceny změřené
- **v3.19.0** — panel živého náhledu po otázkách bez posouvání; agent si každou variantu sám prohlédne přihlášený
- **v3.18.1** — živý náhled jako výchozí: /aid-init ho navrhne, kit řekne, kdy chybí, agent ví, kudy jít
- **v3.18.0** — značky a komentáře přímo v živé aplikaci: klikni nebo označ oblast, napiš poznámku, agent ví, o který prvek jde
- **v3.17.1** — živý náhled po první ostré zkoušce: přepnutí varianty bez načítání, jedna jasná volba, skrývací panel
- **v3.17.0** — živý náhled: PM otevře skutečnou aplikaci s variantami na vývojových datech a panelem pro volby, místo fotek
- **v3.16.0** — uzávěr, který doběhne: vadný měřicí příkaz nahradí posuzovatel bez změny plánu, brzda na pátý pokus, kolo navíc po verdiktu „oprav", obnova háků v projektech, revize kroků s Codexem
- **v3.15.0** — procesní mapy: proces jako klikací mapa v jednom vzhledu (BPMN nebo stavový diagram), označíš, co je špatně, agent to prověří; nabídka v brainstormingu, závazné v běhu
- **v3.14.1** — stránka průběhu roadmapy má pevnou strukturu: čeká na tebe, etapy, teď, čísla, co chybí od koho, rizika, hotovo, historie
- **v3.14.0** — stránka průběhu roadmapy (povinná, plán ji obnoví před uzávěrem), companion nepředá uříznutý náhled (kontrola každého snímku), kopie aplikace drží krok s nastavením, snímky celé stránky a opakování po síťové chybě, `down` zastaví, co spustil; jména testů bez původu
- **v3.13.0** — běh plánu bez ručních obchvatů: převzetí kroku s náhradním příkazem, prostředí pracovních stromů, spor po opravě jde do dalšího kola, obnova sloučení se nezacyklí, kontroly vydání před sloučením
- **v3.12.1** — odložené nálezy se značí i ve velkém repozitáři (WAN); zástupce dostává svoje pokyny (chyběla šablona)
- **v3.12.0** — uzávěr plánu konverguje: po opravě potvrzovací kolo místo nové plné revize, nový drobný nález mimo opravu jde do backlogu (`follow_up`), rozhodnutí PM platí pro věc napříč koly a pokusy a karta nese otisky nálezů, takže projde napoprvé; uzávěr jmenuje brány, které běží znovu jen kvůli chybějícímu `inputs:`
- **v3.11.0** — převzetí vráceného kroku na pozadí (`aid-step-land.sh`): sloučení a testy kroku běží mimo hlavní okno, plán se posune až po zelených kontrolách a `increment-step` ověří záznam; konec tahu s otevřeným krokem pustí `AID-WAIT` na vlastní převzetí; kontrola na konci tahu čte dlouhý přepis pod sekundu; volba bez hodnoty skript nezacyklí
- **v3.10.1** — studio `/aid-ui`: strukturu role hodnotí jen na kostře (stálá adresa servíruje čistou kostru, ne starý web), přestavěná kostra webu zneplatní verdikt struktury, brány nad fakty a zákonem nejde obejít „nejde posoudit“
- **v3.10.0** — stránky AID pro PM jdou vypnout (`AID_PM_PAGES=off`: jen soubor, nic se neposílá) a na požádání poslat přes nastavitelnou službu (share) se záznamem o doručení; bez nastavení artefakt jako dosud
- **v3.9.2** — popis brány z `execution.yaml` je ve výsledku každé brány (i neproběhlé a obnovené); noční sada čtenářů konfigurace zase zelená
- **v3.9.1** — opravy z hlášení projektů: smazání přes `git rm` v commitu kroku, konec výstupu brány, kolo kontroly plánu s otevřeným nálezem není „pass“, `plan-run` nic nezapíše před průchodem plánu, verze z CHANGELOGu mimo ukázky, méně falešných upozornění kontroly plánu, uzavření starých plánů se smazanou větví, úplný `.gitignore`; noční běh zase zelený
- **v3.9.0** — studio `/aid-ui` umí webové aplikace a je svižné a přesné: obrazovky a úlohy, kostra a testy úloh z jednoho modelu, předání jako zadání změn kódu; bez vlastních známek výrobce, nezávislý ověřovatel s rolemi v kole, kolo kolem 15 minut; ověřeno na aplikaci Trading (P116, P118)
- **v3.8.0** — plán dojede v `--auto` bez PM: registr odmítnutí (kdo jedná), nezávislý zástupce na technická rozhodnutí, chráněné dopady (data, peníze, zadání, tajemství) poznané kódem a poslané PM, předejití zastávek v kontrole plánu a startu běhu, uzávěr opakuje jen to, co oprava zasáhla
- **v3.7.0** — companion jako hotová stavebnice (`aid-companion.sh`: kopie aplikace, focení nad smyšlenými daty, pevná stránka s panelem vlevo, odpovědi PM; agent dodá jen varianty ze sdílených komponent) a 20 oprav z projektů (uzávěr plánu nesmaže neuložené soubory, delegace sporů, citace nálezů, `--bump none`, `Delete:`)
- **v3.6.0** — studio /aid-ui předává plánu a běhu: předávací balík, zadání plánu nasazení z balíku, brána běhu `check_ui_handover` (jen předaný web bez otevřeného kritického bodu), hodnocení po nasazení ve vlastní smyčce, Codex a ceník AIDu ve studiu
- **v3.5.0** — studio /aid-ui podle dílny: šest míst rozhodnutí, klient a odborník na Opusu s pamětí, brány v kódu, živá kostra, brána přes všechny stránky a šířky jedním průchodem, `cycle`, nástroje značky a pohybu loga
- **v3.4.0** — testy před sloučením zpět pod 10 min (919 → 544 s): T0 jen statické kontroly, přetečení do nočního běhu se záznamem, kontrola pater i při vydání, rychlejší skrývání tajných údajů
- **v3.3.0** — noční běh hlásí, když testy před sloučením přetáhnou rozpočet (`rozpocet-testu`, jedna zpráva za noc, `ok` po návratu)
- **v3.2.2** — ceny bez koncových nul, stejně s `jq` 1.6 i 1.7; testy a runnery na eco-dev s `jq` 1.7.1 (cesta ke sloučení −30 %)
- **v3.2.1** — rychlejší noční běh testů: strop úlohy 10 h, sdílené kopie přípravků, sady konce plánu, spuštění plánu a ověření UI zrychlené; opravy po první noci s 3.0.0
- **v3.2.0** — smyčka kvality /aid-ui: dva nezávislí kritici (majitel a technik) s pamětí a cestou k 10, hodnotí se práce studia, ne to, co klient nedodal; 3 kola nebo 8,5 u obou a audit; cena a čas každého kola; ve studiu jen rozdíly proti minulé verzi a milníky místo otázky na každou stránku
- **v3.1.1** — úklid nočního patra testů: osm celých sad a 46 případů archeologie, hlídačů změn a hledání vět pryč; všechny sady, které noční běh hlásil červeně, jsou zelené (tři skutečné nepravdy opravené)
- **v3.1.0** — testy s hodnotou: nový případ pojmenovaný po plánu, nálezu nebo položce backlogu zastaví uzavření plánu i vydání (`test_named_after_plan`); plán říká, které testy maže, revize kroku se ptá, který test změna zneplatnila
- **v3.0.0** — bez EPIC cesty: plán běží jen jako jeden běh `/aid-run P<NNN>`; generátory EPICů, fronta, task větve a revize EPICu (CP3) odstraněny, staré vstupy odmítnou s cestou ven (`epic_path_removed`) (P114)
- **v2.118.1** — cizí repo do konce: revize i měření bodů čtou worktree plánu, lint odmítne nedeklarované cizí repo, `plan-run --restart`, hook hlídá jen živý běh, timeout je neměřený bod; eskalace v `--auto` rozhoduje nezávislý agent (P112)
- **v2.118.0** — /aid-ui do vydání: produkční web se studiem, branou, texty, design standardem a předáním; opravy z testu s klientem-agentem (obsah bez skriptu, formulář, schválení podle rozsahu změny, záskok Claude, blokace publikace) (P103, P108)
- **v2.117.0** — běh rovnou z plánu: `/aid-run P<NNN>` jako jeden běh na `plan/<id>` bez EPIC souborů, `repo_roots` (cizí repo jako worktree), zrušení plánu až do FSM (P111)
- **v2.116.1** — oprava: revize kroků zastupují revizi EPICu jen při vypnutém CP3
- **v2.116.0** — levnější běh: revize kroku podle druhu změny, body hotovo po kroku a izolovaně v uzávěru, uzávěr se zadáním a dvěma rolemi, brány s testy projektu, CP3 vypnuté, cena běhu a plánu
- **v2.115.0** — plán drží zadání: zadání jako soubor, plán nese body doslova, povinný kritik, jedno kolo kontroly plánu se zadáním, oprava po kole i rozšíření rozsahu proti zadání
- **v2.114.0** — zavření plánu rozhodnutím (dispute CP7), retry před collect, cancel dispatch startu, měření zavírání, neměřená kritéria nahlas, companion na pevném portu a vždy nad skutečným snímkem aplikace
- **v2.113.0** — pět pastí z P010 zavřených mechanismem: close --at, retry bez bracketu, fix-check --also-steps, dvojí kopie plánu, lint v packetu CP1
- **v2.112.0** — nezávislý kritik ve dvou úrovních, Sonnet na psaní kódu, úklid karet agentů, inventura promptů revizorů
- **v2.111.0** — méně zastavení v automatickém režimu: stálý pokyn PM, plný revizor pro dlouhé zadání, upozornění na starou verzi pluginu
- **v2.110.0** — pracovní kopie čtou nastavení z hlavního checkoutu; stránka PM podle obsahu plánu; soubory z jiného repozitáře
- **v2.109.0** — méně kol revize u zdroje: nález nese porušené pravidlo, opravář opraví celou třídu, bezpečnostní revizor u každého kroku
- **v2.108.0** — `/aid-ui` umí vizi a slogany, identitu, SEO a obrázkové komposice pod bránou PM; stránka značky má skutečné kapitoly (IMP-663)
- **v2.107.1** — administrativní uzavření ručně sloučeného plánu vydá potvrzenku (P101 → P102 odblokováno)
- **v2.107.0** — mantinely místo slepých uliček: každé odmítnutí jmenuje příkaz, který pokračuje; revizní kola bez slepých uliček a spor k PM; autor plánu pouští kontrolu generování; rozsah, kandidát a uzavření plánu pokrývají, co kroky legitimně dělají
- **v2.106.0** — nový příkaz `/aid-ui` pro návrh vzhledu s PM
- **v2.105.2** — noční běh celý zelený
- **v2.105.1** — noční běh zase zelený a jmenuje padající sady
- **v2.105.0** — merge cesta zpět v normě: kontrola pater hlídá součet, jádro merge cesty, patra podle nočních měření
- **v2.104.1** — Codex na gpt-6-sol medium; stránka plánu až po revizích
- **v2.104.0** — hladký běh: Codex odpovídá (prompt na stdin, zástupce při jakékoli chybějící odpovědi); Opus všude s effortem podle role; Telegram jen „agent čeká" a „plán dodán"; dvě stránky pro PM; autonomní běh se sám nezastaví (ohraničené odmítnutí konce tahu); souběžné vlny opravdu běží; čas plánu na stránce dodávky
- **v2.103.0** — gate row je jedna smlouva (verze 2, uzavřený slovník důvodů); profily jsou seřazené seznamy s jedním resolverem; timeouty pevné, baseline jen navrhuje; `services:` a `required_when` odstraněny, runner je odmítá s příkazem na upgrade
- **v2.102.0** — audit testového portfolia (`/aid-audit-tests`) smazán; zůstává katalog, patra a výběr testů
- **v2.101.3** — Telegram bot `svc-mcp-tg-bot` vyřazen z pluginu; blok `notifications.telegram` má jen klíč, který se čte

See [CHANGELOG.md](CHANGELOG.md) for 2.90.0 and later, [CHANGELOG-archive.md](CHANGELOG-archive.md) for 0.1.0 – 2.89.3.

## Repository layout

- `plugins/aid-orchestrator/` — the plugin (what `/plugin install` ships)
- `docs/` — contributor-facing notes (`extending-aid.md`, design principles) and the plan records of this repository's own AID runs
- `bin/` — maintainer tools (plugin-issue collection)
- `CONTRIBUTING.md` — what a change must update, how a release is cut, test tiers, the testbed

## Requirements

- [Claude Code](https://claude.com/claude-code) >= 1.0.0
- Git repository

## License

AGPL-3.0-only — see [LICENSE](LICENSE)

## Plan-level release model

A plan declares its release model in its committed lifecycle manifest
(`.aid-lifecycle/manifests/<plan_id>.yaml`, key `mode`).

Under **`plan_branch`** each step merges into the plan branch and releases nothing.
The plan releases once, at the plan-final boundary: one gate profile run against
a frozen candidate, one review of the whole delivery by three reviewer roles,
one PM authorization bound to that candidate, one compare-and-swap
merge to the target branch, at most one tag, and a committed lifecycle receipt
without which the plan cannot be declared closed.

Under **`legacy_epic_release_mode`** (plans created before v3.0.0) each EPIC released on its own.

New plans default to `plan_branch` when the project declares a `gate_profiles`
table in its `execution.yaml`, and otherwise fall back to legacy with a logged
`plan_branch_unavailable: no_gate_profiles`. Existing plans are never migrated:
`aid-plan-fsm.sh inventory --apply` stamps them explicitly instead.
