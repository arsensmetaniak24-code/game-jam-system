# Lab 2 — Structure and data

## Class diagram (domain model)

```mermaid
classDiagram
    direction LR
    class Organizer {
        firstName
        lastName
        username
        email
    }
    class GameJam {
        title
        theme
        deadline
        maxTeamSize
    }
    class Participant {
        firstName
        lastName
        username
        email
    }
    class Team {
        name
    }
    class Entry {
        title
        description
        gameLink
        submittedAt
        needsManualCheck
        status : EntryStatus
    }
    class Rating {
        score
        submittedAt
    }
    class EntryStatus {
        <<enumeration>>
        Submitted
        Accepted
        Ranked
        Withdrawn
        Rejected
    }

    Organizer "1" -- "0..*" GameJam : publishes
    Team "0..*" -- "1" GameJam : participates in
    Team "0..*" -- "1..*" Participant : includes
    Participant "1" -- "0..*" Team : leads
    Team "1" -- "0..1" Entry : submits
    Participant "1" -- "0..*" Rating : gives
    Rating "0..*" -- "1" Entry : rates
    Entry ..> EntryStatus
```

How to read it:

- Organizer publishes any number of Game Jams; a Game Jam has exactly one Organizer.
- Team can participate in exactly one Game Jam; Game Jam can include any number of Teams.
- Team includes at least one Participant; Participant belongs to any number of Teams.
- Participant can lead any number of Teams; a Team has exactly one captain.
- Team can have at most one Entry; Entry belongs to exactly one Team
- Participant gives any number of Ratings; Rating belongs to exactly one Participant.
- Entry has any number of Ratings; Rating belongs to exactly one Entry

A rule that the diagram cannot show: _Two teams in the same Game Jam cannot contain the same participant._

## ERD

```mermaid
erDiagram
    organizers ||--o{ game_jams : publishes
    teams }o--|| game_jams : "participates in"
    participants ||--o{ teams : leads
    teams ||--|{ team_members : includes
    participants ||--o{ team_members : "belongs to"
    teams ||--o| entries : submits
    participants ||--o{ ratings : gives
    ratings }o--|| entries : rates

    organizers {
        integer id PK
        text first_name
        text last_name
        text username UK
        text email UK
    }
    game_jams {
        integer id PK
        integer organizer_id FK
        text title
        text theme
        timestamp deadline
        integer max_team_size
    }
    participants {
        integer id PK
        text first_name
        text last_name
        text username UK
        text email UK
    }
    teams {
        integer id PK
        integer game_jam_id FK
        integer captain_id FK "references participants"
        text name
    }
    team_members {
        integer team_id PK, FK
        integer participant_id PK, FK
    }
    entries {
        integer id PK
        integer team_id FK, UK
        text title
        text description
        text game_link
        timestamp submitted_at
        boolean needs_manual_check
        text status "Submitted, Accepted, Ranked, Withdrawn, Rejected"
    }
    ratings {
        integer id PK
        integer participant_id FK
        integer entry_id FK
        integer score
        timestamp submitted_at
    }
```

## From the class diagram to the ERD

| In the class diagram | In the ERD | Rule used |
|---|---|---|
| class `GameJam` | table `game_jams` | a class becomes a table; its name is plural and lower-case |
| attribute `maxTeamSize` | column `max_team_size` | an attribute becomes a column; its name is in snake_case |
| `Organizer "1" -- "0..*" GameJam` | `game_jams.organizer_id` FK | one-to-many: the foreign key is on the "many" side |
| `Team "0..*" -- "1" GameJam` | `teams.game_jam_id` FK | one-to-many: the foreign key is on the "many" side |
| `Participant "1" -- "0..*" Team : leads` | `teams.captain_id` FK | one-to-many: the foreign key is named after the role, not the table |
| `Team "0..*" -- "1..*" Participant : includes` | table `team_members` with `team_id` FK and `participant_id` FK | many-to-many: a join table with two foreign keys, which together form the primary key |
| `Team "1" -- "0..1" Entry` | `entries.team_id` FK, UNIQUE | one-to-zero-or-one: the foreign key is on the optional side and is unique |
| `Participant "1" -- "0..*" Rating` | `ratings.participant_id` FK | one-to-many: the foreign key is on the "many" side |
| `Rating "0..*" -- "1" Entry` | `ratings.entry_id` FK | one-to-many: the foreign key is on the "many" side |
| enumeration `EntryStatus` | column `entries.status` | an enumeration becomes a column with a fixed set of allowed values |

**Rules the ERD cannot express — and where they will be enforced:**

- _Two teams in the same Game Jam cannot contain the same participant._ Enforced in the API code.
- _A Captain of a team must be included as member of this team._ Enforced in the API code.

One more rule needs a key that the ERD does not show: _A Participant rates an Entry at most once._ Enforced in the database by a unique constraint on (`participant_id`, `entry_id`) in `ratings`.
