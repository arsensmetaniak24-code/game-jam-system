workspace "Game Jam System" "Publish Game Jams, submit Entries and rate them." {

    model {
        organizer = person "Organizer" "Create, conduct and finish Game Jams; accept or reject the submitted Entries"
        participant = person "Participant" "Take part in a Game Jam: submit the Entry of their Team and rate the Entries of other Teams"

        yourSystem = softwareSystem "Game Jam System" "Small system for publishing and conducting Game Jams: competitions for indie game-developers." {
            webApp = container "Web App" "Web site for Organizers and Participants with which they can access the System" "HTML, JavaScript" "Browser"
            api = container "API" "Ensures that all the business rules are not violated (deadlines, publishing, submissions, Videogame validation). Manages the life cycle of Entry." "Python"
            database = container "Database" "Stores data about Organizers and Participants, Game Jams, Teams, Entries, Ratings etc" "SQLite" "Database"
        }

        itchIo = softwareSystem "itch.io" "Hosts the videogames that Teams submit" "External"
        organizer -> webApp "Creates Game Jams, validates Entries, publishes results with"
        participant -> webApp "Takes part in Game Jams, submits Entries and rates other Teams' Entries with"
        webApp -> api "Calls" "JSON/HTTP"
        api -> database "Reads and writes" "SQL"
        api -> itchIo "Checks if the Videogame really exists through" "HTTPS"
    }

    views {
        systemContext yourSystem "context" {
            include *
            autolayout tb
        }
        container yourSystem "containers" {
            include *
            autolayout tb
        }
        styles {
            element "Person" {
                shape Person
                background #08427b
                color #ffffff
            }
            element "Software System" {
                background #1168bd
                color #ffffff
            }
            element "External" {
                background #8a8a8a
                color #ffffff
            }
            element "Container" {
                background #438dd5
                color #ffffff
            }
            element "Database" {
                shape Cylinder
            }
            element "Browser" {
                shape WebBrowser
            }
        }
    }
}
