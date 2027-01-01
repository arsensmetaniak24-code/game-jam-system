# Lab 1 — Requirements

## Use case diagram

![Use case diagram](use-case-diagram.svg)

Source: [use-case-diagram.puml](use-case-diagram.puml)

| Actor | Kind | What they want from the system |
|---|---|---|
| **Organizer** | primary, a person | Create, conduct and finish Game Jams; accept or reject the submitted Entries |
| **Participant** | primary, a person | Take part in a Game Jam: submit the Entry of their Team and rate the Entries of other Teams |
| **itch.io** | supporting, an external system | The system uses it to check that the videogame of an Entry exists and is publicly accessible |

## Use case specification: UC5 Submit Entry

| Field | Content |
|---|---|
| **Primary actor** | Participant |
| **Level** | user goal |
| **Precondition** | The Participant is signed in and is the Captain of a Team registered in the Game Jam. |
| **Success guarantee** | The Entry of the Team is stored with the status Submitted and the submission time. The Organizer can review it. |

**Main success scenario**

1. _Participant chooses to submit an Entry for the Team._
2. _System checks that the Deadline of the Game Jam has not passed and asks for the Entry details._
3. _Participant provides the Entry details and submits the Entry._
4. _System checks that the Entry details are complete, that the link leads to itch.io, and that the Deadline has not passed._
5. _System checks through itch.io that the videogame from the Entry details exists and is publicly accessible._
6. _System stores the Entry with the status "Submitted" and the submission time, and makes it available to the Organizer._
7. _System confirms the submission to the Participant._

**Extensions**

- **2a.** The Deadline has already passed:
  System informs the Participant that submissions are closed. The use case ends.
- **2b.** The Team already has an Entry in this Game Jam, and it is not withdrawn:
  System shows the existing Entry, and the new Entry details will replace the old ones. The use case continues at step 3.
- **2c.** The Entry of the Team in this Game Jam is withdrawn:
  System informs the Participant that the Team cannot submit another Entry. The use case ends.
- **3a.** Participant cancels the submission:
  System discards the entered details. The use case ends.
- **4a.** Some Entry details are missing, or the link does not lead to itch.io:
  System shows which details must be corrected and keeps the rest. The use case continues at step 3.
- **4b.** The Deadline passed while the Participant was filling in the details:
  System rejects the submission and informs the Participant. The use case ends.
- **5a.** itch.io does not answer:
  System marks the Entry for a manual check of the videogame by the Organizer. The use case continues at step 6.
- **5b.** itch.io answers that the videogame does not exist or is not publicly accessible:
  System informs the Participant and stores nothing. The use case continues at step 3.

**Words used above.**
- **Entry**: what a Team submits to a Game Jam: the Entry details, the submission time and the status.
- **Entry details**: the title, the description and the link to the videogame on itch.io.
- **Videogame**: the game itself, published on itch.io. The system stores only the link to it.
- **Captain**: the Participant who manages the Team and is the only one allowed to submit or update its Entry.
- **Deadline**: the date and time after which no Entry of the Game Jam can be submitted or updated.
- **Submitted**: the Entry is received but not yet accepted or rejected by the Organizer.
