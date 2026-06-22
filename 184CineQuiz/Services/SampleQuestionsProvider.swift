import Foundation

enum SampleQuestionsProvider {
    static let questions: [Question] = [
        Question(
            question: "Who played Jack Dawson in Titanic (1997)?",
            options: ["Brad Pitt", "Leonardo DiCaprio", "Tom Cruise", "Johnny Depp"],
            correctOptionIndex: 1,
            category: .actors,
            difficulty: .easy
        ),
        Question(
            question: "Which actor portrayed Tony Stark in the Marvel Cinematic Universe?",
            options: ["Chris Evans", "Chris Hemsworth", "Robert Downey Jr.", "Mark Ruffalo"],
            correctOptionIndex: 2,
            category: .actors,
            difficulty: .easy
        ),
        Question(
            question: "Who directed Inception?",
            options: ["Steven Spielberg", "Christopher Nolan", "Quentin Tarantino", "Ridley Scott"],
            correctOptionIndex: 1,
            category: .directors,
            difficulty: .medium
        ),
        Question(
            question: "In The Matrix, what color pill does Neo take?",
            options: ["Blue", "Red", "Green", "Yellow"],
            correctOptionIndex: 1,
            category: .plot,
            hint: "💊",
            difficulty: .easy
        ),
        Question(
            question: "What year was the first Star Wars film released?",
            options: ["1975", "1977", "1980", "1983"],
            correctOptionIndex: 1,
            category: .year,
            difficulty: .medium
        ),
        Question(
            question: "Complete the quote: 'May the Force be with...'",
            options: ["you", "us", "them", "me"],
            correctOptionIndex: 0,
            category: .quotes,
            difficulty: .easy
        ),
        Question(
            question: "Who is the main villain in The Dark Knight?",
            options: ["Bane", "Ra's al Ghul", "The Joker", "Scarecrow"],
            correctOptionIndex: 2,
            category: .characters,
            difficulty: .medium
        ),
        Question(
            question: "Which movie features a character named Forrest Gump?",
            options: ["Rain Man", "Forrest Gump", "Philadelphia", "Cast Away"],
            correctOptionIndex: 1,
            category: .plot,
            difficulty: .easy
        ),
        Question(
            question: "Who directed Pulp Fiction?",
            options: ["Martin Scorsese", "Quentin Tarantino", "Coen Brothers", "David Fincher"],
            correctOptionIndex: 1,
            category: .directors,
            difficulty: .medium
        ),
        Question(
            question: "What year was Avatar released?",
            options: ["2007", "2009", "2011", "2012"],
            correctOptionIndex: 1,
            category: .year,
            difficulty: .easy
        ),
        Question(
            question: "Who played the Joker in The Dark Knight (2008)?",
            options: ["Joaquin Phoenix", "Heath Ledger", "Jared Leto", "Jack Nicholson"],
            correctOptionIndex: 1,
            category: .actors,
            difficulty: .medium
        ),
        Question(
            question: "In which film does the quote 'Here's looking at you, kid' appear?",
            options: ["Gone with the Wind", "Casablanca", "Citizen Kane", "The Godfather"],
            correctOptionIndex: 1,
            category: .quotes,
            difficulty: .hard
        ),
        Question(
            question: "What is the name of the hobbit played by Elijah Wood?",
            options: ["Bilbo", "Frodo", "Sam", "Pippin"],
            correctOptionIndex: 1,
            category: .characters,
            difficulty: .easy
        ),
        Question(
            question: "Which director is known for films like E.T. and Jurassic Park?",
            options: ["James Cameron", "Steven Spielberg", "George Lucas", "Peter Jackson"],
            correctOptionIndex: 1,
            category: .directors,
            difficulty: .easy
        ),
        Question(
            question: "What year was The Godfather released?",
            options: ["1970", "1972", "1974", "1976"],
            correctOptionIndex: 1,
            category: .year,
            difficulty: .hard
        ),
        Question(
            question: "Who played Wolverine in the X-Men films?",
            options: ["Ryan Reynolds", "Hugh Jackman", "Chris Pratt", "Ben Affleck"],
            correctOptionIndex: 1,
            category: .actors,
            difficulty: .easy
        ),
        Question(
            question: "In Interstellar, what planet has extreme time dilation?",
            options: ["Miller's Planet", "Mann's Planet", "Edmunds' Planet", "Earth"],
            correctOptionIndex: 0,
            category: .plot,
            difficulty: .hard
        ),
        Question(
            question: "Which character says 'I am your father'?",
            options: ["Luke Skywalker", "Darth Vader", "Obi-Wan Kenobi", "Yoda"],
            correctOptionIndex: 1,
            category: .quotes,
            difficulty: .medium
        ),
        Question(
            question: "Who directed The Shawshank Redemption?",
            options: ["Frank Darabont", "Steven Spielberg", "Clint Eastwood", "Ron Howard"],
            correctOptionIndex: 0,
            category: .directors,
            difficulty: .hard
        ),
        Question(
            question: "Which film does this describe: 🦁👑🌍?",
            options: ["Madagascar", "The Lion King", "Jungle Book", "Tarzan"],
            correctOptionIndex: 1,
            category: .emoji,
            hint: "🦁👑",
            difficulty: .easy
        ),
        Question(
            question: "Which film does this describe: 🚢❄️💔?",
            options: ["Poseidon", "Titanic", "The Perfect Storm", "Master and Commander"],
            correctOptionIndex: 1,
            category: .emoji,
            hint: "🚢❄️",
            difficulty: .easy
        ),
        Question(
            question: "Which film does this describe: 👻🏠🔫?",
            options: ["Ghostbusters", "Poltergeist", "The Shining", "Beetlejuice"],
            correctOptionIndex: 0,
            category: .emoji,
            hint: "👻🏠",
            difficulty: .medium
        ),
        Question(
            question: "Which film does this describe: 🦇🌃🃏?",
            options: ["Batman Begins", "The Dark Knight", "Batman Returns", "The Batman"],
            correctOptionIndex: 1,
            category: .emoji,
            hint: "🦇🃏",
            difficulty: .medium
        ),
        Question(
            question: "Which film does this describe: 🧙‍♂️💍🌋?",
            options: ["Harry Potter", "The Lord of the Rings", "Narnia", "Eragon"],
            correctOptionIndex: 1,
            category: .emoji,
            hint: "💍🌋",
            difficulty: .easy
        ),
        Question(
            question: "Who played Ellen Ripley in Alien?",
            options: ["Sigourney Weaver", "Linda Hamilton", "Jamie Lee Curtis", "Meryl Streep"],
            correctOptionIndex: 0,
            category: .actors,
            difficulty: .hard
        ),
        Question(
            question: "What is the name of the AI in 2001: A Space Odyssey?",
            options: ["HAL 9000", "JARVIS", "Skynet", "VIKI"],
            correctOptionIndex: 0,
            category: .characters,
            difficulty: .medium
        ),
        Question(
            question: "In Fight Club, what is the first rule of Fight Club?",
            options: ["Always bring a friend", "You do not talk about Fight Club", "No shoes allowed", "Fight until knockout"],
            correctOptionIndex: 1,
            category: .quotes,
            difficulty: .medium
        ),
        Question(
            question: "What year was Jurassic Park released?",
            options: ["1991", "1993", "1995", "1997"],
            correctOptionIndex: 1,
            category: .year,
            difficulty: .medium
        ),
        Question(
            question: "Who directed Parasite (2019)?",
            options: ["Park Chan-wook", "Bong Joon-ho", "Lee Chang-dong", "Kim Ki-duk"],
            correctOptionIndex: 1,
            category: .directors,
            difficulty: .medium
        ),
        Question(
            question: "Which superhero is also known as the 'Friendly Neighborhood' hero?",
            options: ["Batman", "Spider-Man", "Superman", "Flash"],
            correctOptionIndex: 1,
            category: .characters,
            difficulty: .easy
        )
    ]
}
