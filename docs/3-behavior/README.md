# Lab 3 — Behavior

## Sequence diagram: UC2 Do Something Else

<!-- Replace the title with the number and the name of YOUR main use case — the one you specified in Lab 1. -->

```mermaid
sequenceDiagram
    actor User as Role One
    participant Web as Web App
    participant API
    participant DB as Database

    User->>Web: do something
    Web->>API: POST /things
    API->>DB: read what the rule needs
    DB-->>API: rows
    alt the rule says no
        API-->>Web: 409 Conflict, with the reason
        Web-->>User: shows the reason
    else it is allowed
        API->>DB: insert the thing
        DB-->>API: saved
        API-->>Web: 201 Created, with the thing
        Web-->>User: shows the result
    end
```

How it follows the use case:

| Use case | In the diagram |
|---|---|
| steps _TODO_ | _TODO: which messages_ |
| extension _TODO_ | _TODO: which branch of `alt`_ |

## State machine: Entry

```mermaid
stateDiagram-v2
    direction LR
    [*] --> Submitted : submit [before deadline]
    Submitted --> Accepted : accept [videogame is validated]
    Accepted --> Submitted : update [before deadline]
    Submitted --> Submitted : update [before deadline]
    Submitted --> Rejected : reject
    Rejected --> Submitted : update [before deadline]
    Accepted --> Ranked : publishResults [after deadline and all Entries of the Game Jam are reviewed]
    Submitted --> Withdrawn : withdraw [before deadline]
    Accepted --> Withdrawn : withdraw [before deadline]
    Rejected --> Withdrawn : withdraw [before deadline]
    Ranked --> [*]
    Withdrawn --> [*]
    Rejected --> [*]

```

The states are the values of the enumeration in the [class diagram](../2-structure/README.md).

- **videogame is validated**: itch.io confirmed the videogame, or the Organizer checked it manually, so `needsManualCheck` is not set.
- **all Entries of the Game Jam are reviewed**: no Entry of this Game Jam is in the state Submitted.
- **Rejected** can be the end of the life cycle: the Team may not update the Entry before the Deadline.

## State-event table

Every state meets every event. A cell says what happens: **→ State** (a transition), **reject** (the user gets an
error, nothing changes), **ignore** (nothing changes, no error) or **n/a** (the event cannot occur in this state).
No cell stays empty.

| State \ Event | update | accept | reject | publishResults | withdraw |
|---|---|---|---|---|---|
| **Submitted** | → **Submitted**, if before deadline; else _reject_ | → **Accepted**, if videogame is validated; else _reject_ | → **Rejected** | _reject_ | → **Withdrawn**, if before deadline; else _reject_ |
| **Accepted** | → **Submitted**, if before deadline; else _reject_ | _reject_ | _reject_ | → **Ranked**, if all Entries are reviewed and after deadline; else _reject_ | → **Withdrawn**, if before deadline; else _reject_ |
| **Rejected** | → **Submitted**, if before deadline; else _reject_ | _reject_ | _reject_ | _ignore_ | → **Withdrawn**, if before deadline; else _reject_ |
| **Ranked** | _reject_ | _reject_ | _reject_ | _reject_ | _reject_ |
| **Withdrawn** | _reject_ | _reject_ | _reject_ | _ignore_ | _reject_ |

## Findings

| # | Cell | What the table showed | Decision |
|---|---|---|---|
| **F1** | Rejected × accept | What if the Organizer changed their mind and decided to accept the Entry after rejecting it? | Organizer's decision is final and the Entry can be accepted only if the Team updates their Entry. The diagram does not change. |
| **F2** | Withdrawn × publishResults | The Organizer publishes the results of the whole Game Jam, not of one Entry. With "reject", one withdrawn Entry would block the results for everybody. | Ignore, the same as for Rejected: the results are published and the Entry does not change. The diagram does not change. |

## Tests that follow from the model (optional now — you automate at least one in Lab 5)

| Test | Events | Expected | Covers |
|---|---|---|---|
| TC1 | _TODO_ | _TODO_ | the main path |
| TC2 | _TODO_ | _TODO_ | a "reject" cell |
