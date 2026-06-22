import Foundation

enum QuestionPacksProvider {
    static let packs: [String: [Question]] = [
        "marvel": marvelPack,
        "oscar": oscarPack,
        "nineties": ninetiesPack
    ]

    static var packInfos: [QuestionPackInfo] {
        [
            QuestionPackInfo(id: "marvel", name: "Marvel Universe", description: "MCU & Marvel heroes trivia", questionCount: marvelPack.count),
            QuestionPackInfo(id: "oscar", name: "Oscar Winners", description: "Academy Award winning films", questionCount: oscarPack.count),
            QuestionPackInfo(id: "nineties", name: "90s Movies", description: "Classic films from the 1990s", questionCount: ninetiesPack.count)
        ]
    }

    static func questions(for packID: String) -> [Question] {
        packs[packID] ?? []
    }

    static func installPack(_ packID: String, repository: QuestionRepository) {
        guard let questions = packs[packID] else { return }
        for question in questions {
            repository.saveQuestion(question)
        }
    }

    private static let marvelPack: [Question] = [
        Question(question: "What is Tony Stark's superhero name?", options: ["Iron Man", "War Machine", "Vision", "Hawkeye"], correctOptionIndex: 0, category: .characters, difficulty: .easy),
        Question(question: "Which infinity stone is in Loki's scepter?", options: ["Power", "Mind", "Soul", "Time"], correctOptionIndex: 1, category: .plot, difficulty: .medium),
        Question(question: "Who plays Thor in the MCU?", options: ["Chris Evans", "Chris Hemsworth", "Chris Pratt", "Tom Hiddleston"], correctOptionIndex: 1, category: .actors, difficulty: .easy),
        Question(question: "What year was the first Iron Man film released?", options: ["2006", "2008", "2010", "2012"], correctOptionIndex: 1, category: .year, difficulty: .medium),
        Question(question: "What is Wakanda's most valuable resource?", options: ["Gold", "Vibranium", "Uru", "Adamantium"], correctOptionIndex: 1, category: .plot, difficulty: .easy),
        Question(question: "Who directed The Avengers (2012)?", options: ["Russo Brothers", "Joss Whedon", "Taika Waititi", "James Gunn"], correctOptionIndex: 1, category: .directors, difficulty: .medium),
        Question(question: "Which film does this describe: 🕷️🏙️🎓?", options: ["Ant-Man", "Spider-Man", "Deadpool", "Venom"], correctOptionIndex: 1, category: .emoji, hint: "🕷️🎓", difficulty: .easy),
        Question(question: "What is Captain America's shield made of?", options: ["Steel", "Vibranium", "Titanium", "Uru"], correctOptionIndex: 1, category: .plot, difficulty: .easy),
        Question(question: "Who is the main villain in Black Panther?", options: ["Killmonger", "Thanos", "Ultron", "Red Skull"], correctOptionIndex: 0, category: .characters, difficulty: .medium),
        Question(question: "Complete the quote: 'I am...' ", options: ["Batman", "Groot", "Iron Man", "Hulk"], correctOptionIndex: 2, category: .quotes, difficulty: .easy)
    ]

    private static let oscarPack: [Question] = [
        Question(question: "Which film won Best Picture in 2020?", options: ["1917", "Parasite", "Joker", "Once Upon a Time in Hollywood"], correctOptionIndex: 1, category: .plot, difficulty: .medium),
        Question(question: "Who directed The Shape of Water?", options: ["Guillermo del Toro", "Alfonso Cuarón", "Alejandro Iñárritu", "Bong Joon-ho"], correctOptionIndex: 0, category: .directors, difficulty: .hard),
        Question(question: "Which actor won Oscar for The Revenant?", options: ["Tom Hardy", "Leonardo DiCaprio", "Brad Pitt", "Christian Bale"], correctOptionIndex: 1, category: .actors, difficulty: .easy),
        Question(question: "What year did Titanic win Best Picture?", options: ["1995", "1997", "1998", "2000"], correctOptionIndex: 2, category: .year, difficulty: .medium),
        Question(question: "Which film features the quote 'My precious'?", options: ["Harry Potter", "The Lord of the Rings", "Pirates of the Caribbean", "Gladiator"], correctOptionIndex: 1, category: .quotes, difficulty: .easy),
        Question(question: "Who played the Joker in the 2019 Oscar-winning film?", options: ["Heath Ledger", "Joaquin Phoenix", "Jared Leto", "Jack Nicholson"], correctOptionIndex: 1, category: .actors, difficulty: .medium),
        Question(question: "Which film does this describe: 🎹🌧️🏆?", options: ["La La Land", "Whiplash", "A Star Is Born", "Bohemian Rhapsody"], correctOptionIndex: 0, category: .emoji, hint: "🎹🌧️", difficulty: .medium),
        Question(question: "Who directed Schindler's List?", options: ["Steven Spielberg", "Martin Scorsese", "Clint Eastwood", "Francis Ford Coppola"], correctOptionIndex: 0, category: .directors, difficulty: .medium),
        Question(question: "Which animated film won Best Picture nomination buzz with 'Let It Go'?", options: ["Moana", "Frozen", "Coco", "Encanto"], correctOptionIndex: 1, category: .plot, difficulty: .easy),
        Question(question: "Who played Queen Elizabeth in The King's Speech era drama rival The Queen?", options: ["Helen Mirren", "Meryl Streep", "Judi Dench", "Cate Blanchett"], correctOptionIndex: 0, category: .actors, difficulty: .hard)
    ]

    private static let ninetiesPack: [Question] = [
        Question(question: "What year was The Matrix released?", options: ["1997", "1999", "2001", "1995"], correctOptionIndex: 1, category: .year, difficulty: .easy),
        Question(question: "Who played Forrest Gump?", options: ["Tom Hanks", "Tom Cruise", "Kevin Costner", "Brad Pitt"], correctOptionIndex: 0, category: .actors, difficulty: .easy),
        Question(question: "Which film features the line 'Life is like a box of chocolates'?", options: ["The Green Mile", "Forrest Gump", "Cast Away", "Philadelphia"], correctOptionIndex: 1, category: .quotes, difficulty: .easy),
        Question(question: "Who directed Pulp Fiction?", options: ["Coen Brothers", "Quentin Tarantino", "David Fincher", "Paul Thomas Anderson"], correctOptionIndex: 1, category: .directors, difficulty: .medium),
        Question(question: "What is the name of the dinosaur park in Jurassic Park?", options: ["Dino World", "Jurassic Park", "Prehistoric Land", "Lost World"], correctOptionIndex: 1, category: .plot, difficulty: .easy),
        Question(question: "Who played Jack in Titanic?", options: ["Leonardo DiCaprio", "Matt Damon", "Brad Pitt", "Johnny Depp"], correctOptionIndex: 0, category: .actors, difficulty: .easy),
        Question(question: "Which film does this describe: 👻💀📞?", options: ["The Ring", "Scream", "I Know What You Did", "Urban Legend"], correctOptionIndex: 1, category: .emoji, hint: "👻📞", difficulty: .medium),
        Question(question: "What toy does Andy receive in Toy Story?", options: ["Buzz Lightyear", "Slinky", "Mr. Potato Head", "Rex"], correctOptionIndex: 0, category: .characters, difficulty: .easy),
        Question(question: "Who directed Fight Club?", options: ["David Fincher", "Christopher Nolan", "Steven Soderbergh", "Spike Jonze"], correctOptionIndex: 0, category: .directors, difficulty: .medium),
        Question(question: "In which 1994 film does Andy Dufresne escape prison?", options: ["The Green Mile", "The Shawshank Redemption", "Primal Fear", "Se7en"], correctOptionIndex: 1, category: .plot, difficulty: .medium)
    ]
}
