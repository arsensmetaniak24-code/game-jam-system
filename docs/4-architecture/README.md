# Lab 4 — Architecture

The model is one text file: [workspace.dsl](workspace.dsl) (Structurizr DSL). Both pictures below are **views of that
one model**, exported from it.

## System context view

![System context view](context.svg)

## Container view

![Container view](containers.svg)

| Container | Technology | What it is responsible for |
|---|---|---|
| **Web App** | `HTML`, `JavaScript` | _Web site for Organizers and Participants with which they can access the System. No business rules._ |
| **API** | `Python` | _Ensures that all the business rules are not violated (deadlines, publishing, submissions, Videogame validation). Manages the life cycle of Entry._ |
| **Database** | `SQLite` | _Stores data about Organizers and Participants, Game Jams, Teams, Entries, Ratings etc_ |

## ADR-001 — The API checks the videogame during the request and waits at most 5 seconds

**Status:** `accepted`

**Context.** The Team submits their Entry but itch.io is not accessible so the System cannot check if the videogame is really present. Itch.io is an external API that can be inaccessible for multiple unsolvable for us reasons. The worst scenario: the Team submits their Entry 5 minutes before the deadline and the itch.io does not respond. If the System just rejects the submission, the Team can't make it to the ranking stage even though their Entry is valid. 

Represented as [extension 5a to step 5 in Lab 1](../1-requirements/README.md), [`needs_manual_check` field in ERD in Lab 2](../2-structure/README.md), [the branch `itch.io does not answer within 5 seconds (5a)` and the guard `videogame is validated` in Lab 3](../3-behavior/README.md).

**Decision.** The API checks the videogame on itch.io while it handles the request, not in a background task, and waits for the answer for at most 5 seconds. If there is no response, the API stores the Entry with `Submitted` status and **with `needsManualCheck` flag toggled on**. The videogame accessibility is checked by Organizer of the Game Jam later.

**Consequences.**

- ✓ The System is capable of storing the data when the external system is not accessible;
- ✗ More manual work for Organizer;
- ✗ If the videogame was rejected after deadline manually, the Team cannot update their Entry. 

**Alternatives that were rejected.** 

1. Reject the Entry submission. **Why not:** the Team has a risk of auto-losing even though the Entry is valid.
2. Retry validation later. **Why not:** the System needs a background task that would manage waiting. Itch.io can become accessible too late (deadline passed, ranking stage ended etc).