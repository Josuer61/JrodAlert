import Foundation

// MARK: - Local model (moved in here to avoid any target issues)

struct Signal: Identifiable, Codable {
    let ticker: String
    let score: Int
    let message: String

    // Unique id for SwiftUI Lists
    var id: String { "\(ticker)-\(score)" }
}

// MARK: - Demo ApiService

final class ApiService {
    static let shared = ApiService()
    private init() {}

    /// Demo data only — no backend required.
    func fetchTopSignals(completion: @escaping ([Signal]) -> Void) {
        let demo: [Signal] = [
            Signal(ticker: "NVDA", score: 88, message: "Strong AI/gaming demand."),
            Signal(ticker: "TSM", score: 82, message: "Chip foundry strength."),
            Signal(ticker: "LMT", score: 76, message: "Defense spending tailwind.")
        ]

        // Short delay so it feels like a network call
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) {
            completion(demo)
        }
    }
}

