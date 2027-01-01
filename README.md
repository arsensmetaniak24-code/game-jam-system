# Game Jam System

Small system for publishing and conducting game jams: competitions for indie game developers who would like to have some fun creating videogames in tight deadlines and constraints. Organizers create Game Jams; Participants join them in Teams, submit their Entries and rate the Entries of other Teams. Today a small game jam is managed manually: Participants send their videogames to the Organizer's private chats, where some of them get lost. Nobody can say for sure which videogames were sent after the deadline, and nothing stops people from rating their own videogame.

| | |
|---|---|
| **Author** | _Arsen Smetaniak, ІПЗ-33_ |
| **Roles** | _Organizer, Participant_ |
| **Main use case** | _Submit Entry_ |
| **Entity with a life cycle** | _Entry: Submitted → Accepted → Ranked; or Rejected, Withdrawn_ |
| **External system** | _itch.io_ |

## Labs

| Lab | What is in it | Page |
|---|---|---|
| 1 — Requirements | use case diagram; the specification of one use case | [docs/1-requirements](docs/1-requirements/README.md) |
| 2 — Structure and data | class diagram; ERD; how one maps to the other | [docs/2-structure](docs/2-structure/README.md) |
| 3 — Behavior | one sequence diagram; one state machine with its state-event table | [docs/3-behavior](docs/3-behavior/README.md) |
| 4 — Architecture | C4 model: system context and container views; one decision record | [docs/4-architecture](docs/4-architecture/README.md) |
| 5 — Build and check | the code of the main use case, and the code compared with the models | [docs/5-build](docs/5-build/README.md) |

How AI was used: [docs/ai-log.md](docs/ai-log.md).

## Business rules

The rules of your subject area that the system must keep, whoever uses it. Write two in Lab 1; add a row whenever
you find another one (a guard or a time event of your state machine in Lab 3 is a business rule too).

| # | Rule |
|---|---|
| BR-1 | _An Entry cannot be submitted or updated after the Deadline of the Game Jam_ |
| BR-2 | _A Participant cannot rate the Entry of their own Team_ |
| BR-3 | _Every Team has exactly one Captain_ |
| BR-4 | _An Entry can be submitted or updated only by the Captain of the Team_ |
| BR-5 | _A Team has at most one Entry in a Game Jam_ |
| BR-6 | _Only Participants rate Entries. Organizers cannot rate any Entry_ |
| BR-7 | _A Team has at least one member and no more members than the maximum team size of the Game Jam_ |
| BR-8 | _A Participant is a member of at most one Team in a Game Jam_ |
| BR-9 | _The Captain of a Team is a member of this Team_ |
| BR-10 | _A Participant rates an Entry at most once_ |
| BR-11 | _The score of a Rating is a whole number from 1 to 5_ |
| BR-12 | _Results of a Game Jam can be published only after its Deadline_ |
| BR-13 | _Results of a Game Jam can be published only if it has no Entries with the status **Submitted**_ |
| BR-14 | _Only **Accepted** Entries can be ranked_ |
| BR-15 | _An Entry can be withdrawn only before the Deadline. A withdrawn Entry cannot be updated or submitted again_ |
| BR-16 | _Only **Accepted** Entries can be rated, and only after the Deadline_ |

<!-- Everything marked TODO is yours to replace. When a lab is finished, no TODO is left on its page. -->
