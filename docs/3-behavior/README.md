# Lab 3 — Behavior

## Sequence diagram: UC5 Submit Entry

```mermaid
sequenceDiagram
    actor P as Participant
    participant Web as Web App
    participant API
    participant DB as Database
    participant itch as itch.io

    Note over P,Web: the form for the Entry details is open (steps 1–2)
    P->>Web: submit the Entry details
    Web->>API: POST /entries
    API->>DB: read the Deadline and the Entry of the Team
    DB-->>API: rows
    alt the deadline has passed (2a, 4b)
        API-->>Web: 409 Conflict, deadline has passed
        Web-->>P: informs the Participant that the submissions are closed
    else the Entry of the Team is withdrawn (2c)
        API-->>Web: 409 Conflict, Entry is withdrawn
        Web-->>P: informs the Participant that the submissions are closed for the Team
    else the submission is allowed
        API->>itch: check the videogame
        alt the videogame does not exist or is not public (5b)
            itch-->>API: not found
            API-->>Web: 422 Unprocessable Entity, the videogame does not exist
            Web-->>P: informs the Participant that the videogame was not found on itch.io
        else itch.io does not answer within 5 seconds (5a)
            API->>DB: insert or update the Entry (Submitted, needsManualCheck)
            DB-->>API: saved
            API-->>Web: 201 Created, with the Entry
            Web-->>P: informs the Participant that the Entry is submitted
        else the videogame exists
            itch-->>API: found
            API->>DB: insert or update the Entry (Submitted)
            DB-->>API: saved
            API-->>Web: 201 Created, with the Entry
            Web-->>P: informs the Participant that the Entry is submitted
        end
    end
```

How it follows the use case:

| Use case | In the diagram |
|---|---|
| steps 1-2: Participant opens the submission | _not drawn, see the note at the top_ |
| extension 2a: The deadline has passed | `409 Conflict, deadline has passed`, `informs the Participant that the submissions are closed` |
| extension 2b: The Team already has an Entry in this Game Jam, and it is not withdrawn | no branch of its own; `insert or update the Entry` |
| extension 2c: The Entry of the Team in this Game Jam is withdrawn | `409 Conflict, Entry is withdrawn`, `informs the Participant that the submissions are closed for the Team` |
| step 3: Participant provides the Entry details and submits the Entry | `submit the Entry details`, `POST /entries` |
| extension 3a: Participant cancels the submission | _not drawn, extension takes place before data is sent_ |
| step 4: System checks that the Entry details are complete, that the link leads to itch.io, and that the Deadline has not passed.| `read the Deadline and the Entry of the Team`, `rows` |
| extension 4a: Some Entry details are missing, or the link does not lead to itch.io | _not drawn, omitted to simplify the diagram_ |
| extension 4b: The deadline has passed | `409 Conflict, deadline has passed`, `informs the Participant that the submissions are closed` |
| step 5: System checks through itch.io that the videogame from the Entry details exists and is publicly accessible | `check the videogame`, `found` |
| extension 5a: itch.io does not answer. | `insert or update the Entry (Submitted, needsManualCheck)` |
| extension 5b: itch.io answers that the videogame does not exist or is not publicly accessible | `not found`, `422 Unprocessable Entity, the videogame does not exist`, `informs the Participant that the videogame was not found on itch.io` |
| step 6: System stores the Entry with the status "Submitted" and the submission time, and makes it available to the Organizer. | `insert or update the Entry (Submitted)`, `saved` |
| step 7: System confirms the submission to the Participant. | `201 Created, with the Entry`, `informs the Participant that the Entry is submitted` |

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
- **Rejected** can be the end of the life cycle: the Team might not update the Entry before the Deadline.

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
| TC1 | `submit`, `accept`, `publishResults` | the Entry is Ranked | the main path |
| TC2 | `submit`, `withdraw`, `accept` | reject; the Entry stays Withdrawn | a "reject" cell |
