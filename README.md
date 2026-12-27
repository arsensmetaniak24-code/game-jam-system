# Name of Your System

Small ssytem for publishing and conducting game jams: competitions for indie game developers who would like to have some fun creating videogames in tight deadlines and constraints. Organizers create Game Jams, Developers join them, submit their projects and rate each other's games. Managing game jams manually can be hard due to big amount of developers who will send their projects in originizer's private chats. With the system the whole workflow is centralized in just one screen. 

| | |
|---|---|
| **Author** | _Arsen Smetaniak, ІПЗ-33_ |
| **Roles** | _Organizer, Participant_ |
| **Main use case** | _Submit Entry_ |
| **Entity with a life cycle** | _Entry_ |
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
| BR-1 | _An Entry cannot be submitted or updated after deadline_ |
| BR-2 | _Participants cannot vote or rate their own entry_ |
| BR-3 | _Every team has strictly one captainn_ |
| BR-4 | _Entry can be submitted or updated by team's captain_ |
| BR-5 | _A team can enter the Game Jan with strictly one Entry_ |
| BR-6 | _Only participants vote for Entries. Orginizers cannot vote for any Entry_ |

<!-- Everything marked TODO is yours to replace. When a lab is finished, no TODO is left on its page. -->
