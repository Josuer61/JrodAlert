import SwiftUI

struct ContentView: View {
    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 24) {

                    // Header
                    VStack(alignment: .leading, spacing: 6) {
                        Text("JrodAlert")
                            .font(.largeTitle)
                            .fontWeight(.bold)

                        Text("Your AI market co‑pilot")
                            .font(.subheadline)
                            .foregroundColor(.secondary)
                    }
                    .padding(.top, 16)

                    // Signals card
                    NavigationLink {
                        SignalsView()
                    } label: {
                        HomeCard(
                            title: "Run Signals",
                            subtitle: "View demo AI scores for stocks.",
                            systemImage: "waveform.path.ecg"
                        )
                    }

                    // Future portfolio placeholder
                    NavigationLink {
                        Text("Portfolio coming soon.")
                            .padding()
                            .navigationTitle("Portfolio")
                    } label: {
                        HomeCard(
                            title: "Paper Portfolio",
                            subtitle: "Track practice trades and performance.",
                            systemImage: "chart.line.uptrend.xyaxis"
                        )
                    }

                    Spacer()
                }
                .padding(.horizontal, 16)
                .padding(.bottom, 24)
            }
        }
    }
}

struct HomeCard: View {
    let title: String
    let subtitle: String
    let systemImage: String

    var body: some View {
        HStack(spacing: 16) {
            Image(systemName: systemImage)
                .font(.system(size: 28))
                .frame(width: 44, height: 44)
                .background(
                    Circle()
                        .fill(Color.accentColor.opacity(0.15))
                )

            VStack(alignment: .leading, spacing: 4) {
                Text(title)
                    .font(.headline)
                Text(subtitle)
                    .font(.caption)
                    .foregroundColor(.secondary)
            }

            Spacer()

            Image(systemName: "chevron.right")
                .foregroundColor(.secondary)
        }
        .padding()
        .background(
            RoundedRectangle(cornerRadius: 16)
                .fill(Color(.secondarySystemBackground))
                .shadow(color: .black.opacity(0.06), radius: 6, x: 0, y: 3)
        )
    }
}

#Preview {
    ContentView()
}

