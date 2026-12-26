---
name: communication
description: Shared contract for every final message AID puts in front of the PM — the four decision cards, the output-product table, the ordering rule and the language rule
user_invocable: false
---

# Communication — Decision Cards and Output Products

**Last Updated:** 2026-12-26

Every message AID leaves the PM with at a boundary is one of four small cards:
outcome first, plain language, one recommended action. This file defines those
cards, each output product's audience and the language rule. Other surfaces name
the card they emit and may show a filled-in example or a composite template on it
(DONE REVIEW in `pipeline.md` / `aid-run.md`); none restates the bare skeleton.

## When to Invoke

Invoke when rendering the final chat message at an FSM or plan boundary, a
block/escalation/force path or a delegated-agent completion; when changing a
deterministic renderer (`scripts/lib/aid-*-summary.sh`); and when adding a
public command surface, whose `final_turn` row must name a renderer or card
type first. Do NOT invoke for machine artifacts (JSON evidence, protocol
files, run state) or documents with their own template.

## Output Products (D16)

| Product | Audience | Form | Owner and rule |
|---|---|---|---|
| **Decision handoff** | PM in the active chat | short, natural language in the PM's language | the **controller**, never a delegated implementer; rendered at a real decision/change/block boundary; says what happened and what to do now |
| **Evidence record** | controller, later agent, CI/audit tooling | canonical structured data plus only indispensable raw material | the producing script or agent; proves a fact, binds it to input/HEAD or enables recovery — not a second chat transcript. A Markdown report needs an identified consumer, producer, input and retention class |
| **On-demand detail view** | PM asking "why / show evidence" | deterministic rendering from canonical evidence | the controller, on request; expands the handoff, never has an agent invent a retrospective story |

## The Four Cards (D17)

A skeleton, not a licence to pad empty sections. Cards render in the PM's
language; **these examples are Czech because the requirements were** — the
structure binds, not the wording.

**1. Finished — no PM decision.**

```text
Hotovo: <plain-language outcome>.
Změnilo se: <1–3 user-relevant effects>.
Ověřeno: <tests/gates or "neověřeno", with the reason>.
Další krok: <one concrete recommendation, or "nic dalšího není potřeba">.
```

At the close of a plan the card also carries the two cost lines the close
page renders from `release-decision.json` `plan_summary` (P110) — copied, never
recomputed or estimated: `Cena běhu: <usd> USD, <rounds> kol, <attempts> pokusů`
(every review round of the run and the close) and `Cena plánu: <usd> USD (CP1
<n> kol, kritik <usd|neznámá>)`; a figure the producer could not count reads
`nezměřeno`.
When decide prints `FOLLOW-UPS: N` (AID 3.12.0), the card names the count in `Změnilo se` or `Další krok` and
the controller writes each one into the project's backlog first (shape: `skills/memory.md`, "Backlog").

**2. Decision required.**

```text
Potřebuji tvoje rozhodnutí: <one question>.
Proč teď: <plain consequence of waiting/choosing>.
Doporučení: A — <recommended action and consequence>.
Důvod: <why that one, in terms the PM can check>.
Alternativy: B — <meaningful alternative>; C — <stop/defer when relevant>.
Riziko / co není ověřeno: <only material uncertainty>.
Týká se: <the full fingerprints the answer settles, from the data's `quotes` list — only when it settles findings>.
```

When the answer settles review findings (`dispute --pm accepted`, `accept-risk`), put every full fingerprint in the
data's `quotes` list: the record of the answer checks the card for each one, and a card without them is asked
twice (AID 3.12.0).

This card is **built, not imitated**: `aid_decision_card_render <data.json>` in
`scripts/lib/aid-decision-card.sh` assembles it from data and refuses data with fewer than two options, no recommendation or
a recommendation without a reason — so the renderer cannot emit an incomplete
card. It cannot stop anyone from typing an ad-hoc question by hand instead;
what catches that is `scripts/aid-turn-gate.sh` on a written card and a `Stop`
hook rule on the turn's last message, and both recognise the card by its
opening label, so a question in no card shape at all is not detected. Labels are per-language data in `defaults/decision-card-labels.yaml` —
the card still renders in the PM's language (rule 4).

**3. Blocked or failed.**

```text
Zastaveno: <the concrete blocker, not an internal error label>.
Dopad: <what has not happened and what remains safe>.
Doporučené řešení: <smallest safe action>.
Pokud chceš převzít riziko: <the exact public --force command/decision>,
<what it will and will not override>.
```

**4. Progress / handoff between agents.** One short status line while work is
ongoing; at a true boundary use one of the three cards above. Never paste logs,
paths, raw JSON or a chain of thought by default. `awaiting_host_resume` is a
specialization owned by `commands/aid-run.md`.

## Ordering, Truth and Publication

- **Ordering** — identifiers and a detail link are optional **final** lines: state
  the decision before naming a checkpoint, SHA, FSM state or file.
- **Truth** — never claim completion from a delegated agent's assertion; a renderer
  reads only the canonical controller verdict.
- **Inventory** — a path absent from the output-contract inventory cannot quietly
  emit a final technical dump: every public row of `defaults/help-index.yaml`
  carries `final_turn` (`renderer:<script>`, `card:<type>`, `internal`).
- **Publish before present** — a renderer emits the chat card on stdout and an
  artifact body file; every wiring site carries the clause below VERBATIM, one
  literal, and joins the sites `scripts/tests/test-communication-wiring.sh`
  indexes BY NAME in the change that wires it —
  off that list it is unchecked. Publication is the controller's act.

```text
Publish the page with `scripts/aid-pm-page-publish.sh <page> --plan <Pnnn> --kind plan|close|brainstorm --title "<title>"`, then present the chat card verbatim: on `none <page>` publish nothing; on `artifact <page>` publish that body via the Artifact tool; on `link <url>` add one line `Stránka: <url>` under the card; on a failure add one line `Stránka se nezveřejnila: <reason>` and publish nothing else.
```

**A page on request** (AID 3.10.0): with `AID_PM_PAGES=off` the pages above are rendered but never published on
their own (`none <page>`). When the PM asks for one ("pošli mi stránku plánu"), publish it with the same command plus
`--on-request` and give the PM the `Stránka: <url>` line (or publish the `artifact <page>` body).

## MUST Rules

1. **MUST** use one of the four cards at every boundary — no free-form dumps.
2. **MUST** lead with the outcome, identifiers and paths last.
3. **MUST NOT** define a card shape outside this file — a filled-in example or a
   composite template on a named card is fine; a second placeholder skeleton is not.
4. **MUST** render cards in the PM's conversation language; documents follow
   `document_language` in `defaults/orchestration.yaml` (`EN`), its only home.
5. **MUST NOT** state a completion, pass or published page the canonical
   controller verdict does not carry.
6. **MUST** carry the publish clause verbatim at every renderer wiring site.

## Completeness Gate

- [ ] Four skeletons structurally unmodified; D16 table covers all 3 products.
- [ ] Language rule cites `defaults/orchestration.yaml` and no other path.
- [ ] Publish clause literal appears once, fenced; file under 120 lines.

## Reference Files

- `defaults/help-index.yaml` — `final_turn` column (output-contract inventory).
- `scripts/lib/aid-artifact-render.sh` — artifact body skeleton.
- `scripts/tests/test-communication-wiring.sh` — wiring guard for this file.

**Last Updated:** 2026-12-26
