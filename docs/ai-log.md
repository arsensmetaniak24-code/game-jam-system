# AI log

One short entry per lab — a few honest lines are enough.
If you did not use AI in a lab, write one line instead: "Lab 2 — AI not used."
Never give an AI tool passwords, keys or other people's personal data.

## Lab 1 — 27.12.2026

| | |
|---|---|
| **Tool** | Claude (Claude Code in VS Code) |
| **What I asked** | Before the draft: to help choose a topic and discuss the rules of the system. Then I wrote and committed my own description, business rules and specification of Submit Entry, and asked Claude to review `README.md` and `docs/1-requirements/README.md`. After the review I asked it to apply the fixes I agreed with and to fill in this entry. For the use case diagram: to explain the PlantUML syntax and to help me list the use cases. I wrote `use-case-diagram.puml` myself and then asked for a review. |
| **What I accepted** | The Deadline removed from the precondition, because steps 2 and 4 check it; an ending for extension 5a; new extensions 2b (the Team already has an Entry) and 5b (the videogame does not exist); one name for one thing (Game Jam, Participant, rate); more exact BR-2, BR-4 and BR-5; new BR-7 and BR-8; a second problem in the description. In the diagram: the missing use case Review Entry added; Create Jam and Publish Jam merged into Publish Game Jam; the names Organizer and Game Jam made the same as in the text; the number of Submit Entry (UC5) made the same in the diagram and in the specification. |
| **What I rejected, and why** | While discussing the rules, Claude suggested that any member of a Team may submit the Entry. I decided that only the Captain may: one responsible person, and no conflicts between members who submit at the same time. Claude also suggested the name JamHub; I chose Game Jam System, because it says directly what the system is. |

## Lab 2 — 27.12.2026

| | |
|---|---|
| **Tool** | Claude (Claude Code in VS Code) |
| **What I asked** | Before the draft: to explain mermaid syntaxis, how to find classes, read multiplicities and turn a class diagram into an ERD. Claude gave a Mermaid skeleton with `GameJam` filled in, and later an ERD example with `organizers` and `game_jams`. I wrote the other attributes, associations, tables and the mapping table myself, and asked for a review of the class diagram and then of the ERD. |
| **What I accepted** | In the class diagram: a Participant can be in many Teams and lead any number of them (my first version said exactly one); the attribute `needsManualCheck`. In the ERD: the lines "participates in" and "rates" now have the same names as in the class diagram; a Participant rates an Entry at most once. |
| **What I rejected, and why** | Nothing in this lab. Each finding could be checked against the use case specification, the business rules or a sentence under the class diagram, and I agreed with all of them. |

## Lab 3 — 01.01.2027

| | |
|---|---|
| **Tool** | Claude (Claude Code in VS Code) |
| **What I asked** | Before the drafts: to explain the syntax and the idea of a state machine, a state-event table and a sequence diagram. Claude asked questions about the life cycle of an Entry, and I made the decisions. I wrote the state machine and filled in the table myself. For the sequence diagram Claude gave an example from another domain and an outline of the messages and branches; I wrote the diagram and its table, and Claude reviewed them several times. At the end Claude applied some of the fixes and filled in this entry. |
| **What I accepted** | In the state machine: the guards about the Deadline on `update` and `withdraw`, which I had forgotten; the guard "videogame is validated" on `accept`; Withdrawn × publishResults is "ignore" (finding F2). In the sequence diagram: it starts when the form is already filled in, because my first version had `POST /entries` twice; the Entry is now saved in the Database before the answer 201. Extension 2c in Lab 1 and the business rules BR-12 to BR-16. |
| **What I rejected, and why** | Claude suggested letting the Organizer change a decision (Accepted ↔ Rejected) until the results are published. I did not add it, to keep the life cycle simple: the decision is final, and before the Deadline the Team can update the Entry (finding F1). Claude also suggested removing the transition Rejected → Withdrawn; I kept it, so that a Team can withdraw its Entry from any state before the Deadline, except the final ones. |

## Lab 4 — 01.01.2027

| | |
|---|---|
| **Tool** | Claude (Claude Code in VS Code) |
| **What I asked** | Before the draft: to explain what the C4 model and an ADR are for, and the syntax of Structurizr DSL. Claude suggested Python and SQLite for the code of Lab 5, and the case "itch.io does not answer" as the topic of the ADR, with questions to answer in it. I wrote `workspace.dsl`, the table of containers and the ADR myself, and asked for a review of each. |
| **What I accepted** | In the model: descriptions about my system instead of the template ones. In the ADR: the limit of 5 seconds, a better reason against a background check, the cost of a rejection after the Deadline, and links to the places in Labs 1–3 where the decision is visible. |
| **What I rejected, and why** | Claude suggested adding the waiting time of up to 5 seconds to the consequences as a cost. I did not add it: itch.io can answer that slowly even when it works, for example under a high load, so the wait is not a price of this decision. |
