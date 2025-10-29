import SwiftUI

struct BreathingView: View {
    @State private var animate: Bool = false

    var body: some View {
        ZStack {
            Circle()
                .fill(LinearGradient(colors: [Color.teal.opacity(0.6), Color.blue.opacity(0.6)], startPoint: .topLeading, endPoint: .bottomTrailing))
                .frame(width: 220, height: 220)
                .scaleEffect(animate ? 1.05 : 0.85)
                .shadow(color: .teal.opacity(0.3), radius: 20, x: 0, y: 10)
                .animation(.easeInOut(duration: 4).repeatForever(autoreverses: true), value: animate)

            Text("дыши")
                .font(.system(size: 22, weight: .semibold, design: .rounded))
                .foregroundColor(.white)
                .shadow(radius: 4)
        }
        .onAppear { animate = true }
    }
}
