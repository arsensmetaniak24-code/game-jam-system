# Lab 1 — Requirements

## Use case diagram

![Use case diagram](use-case-diagram.svg)

Source: [use-case-diagram.puml](use-case-diagram.puml)

| Actor | Kind | What they want from the system |
|---|---|---|
| **Role One** | Organizer | Create, conduct and finish the Game Jam competition |
| **Role Two** | Participant | Participate in created and not finished Game Jams by subbmitting their Entry and voting for Entries other teams' Entries  |
| **External System** | itch.io | _The system check if the submitted Entry contains existing and valid videogame on itch.io_ |

## Use case specification: UC2 Submit Entry

<!-- Replace the title with the number and the name of YOUR main use case — the same name as in the diagram. -->

| Field | Content |
|---|---|
| **Primary actor** | Participant |
| **Level** | user goal |
| **Precondition** | The Participant is the Captain of existing and registered Team. The deadline is not violated. |
| **Success guarantee** | The Entry is submitted and viable for accepting by the Orginizer |

**Main success scenario**

1. _Participant chooses to submit an Entry for the Team._
2. _System checks that the Competition is open for submissions and asks for the Entry details._
3. _Participant provides the Entry details and submits the Entry._
4. _System checks that the Entry details are complete and valid and that the Deadline has not passed._
5. _External System checks that the videogame provided in Entry Details exists and is valid._
6. _System stores the Entry with the status "Submitted" and the submission time, and makes it available to the Organizer._
7. _System confirms the submission to the Participant._

**Extensions**

- **2a.** The Deadline has already passed:
  System informs the Participant that submissions are closed. The use case ends.
- **3a.** Participant cancels the submission:
  System discards the entered details. The use case ends.
- **4a.** Some Entry details are missing or invalid:
  System shows which details must be corrected and keeps the rest. The use case continues at step 3.
- **4b.** The Deadline passed while the Participant was filling in the details:
  System rejects the submission and informs the Participant. The use case ends.
- **5a** External System is not accessible:
  System saves the Entry as submitted but adds the note for the orginizer to manually validate the videogame.

**Words used above.**
- **Entry**: the work that a Team submits to the Competition.
- **Entry details**: the title, the description and the link to the work.
- **Captain**: the Participant who manages the Team and is the only one allowed to submit its Entry.
- **Deadline**: the date and time after which the System accepts no Entries.
- **Submitted**: the Entry is received but not yet accepted or rejected by the Organizer.
