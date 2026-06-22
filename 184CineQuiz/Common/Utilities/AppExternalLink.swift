import Foundation

enum AppExternalLink: String {
    case privacyPolicy = "https://www.termsfeed.com/live/03a01445-343f-4ad4-bd3a-b91a505aec64"
    case termsOfUse = "https://www.termsfeed.com/live/e462a574-86c7-4d20-8ea3-854342aa1314"

    var url: URL? {
        URL(string: rawValue)
    }
}
