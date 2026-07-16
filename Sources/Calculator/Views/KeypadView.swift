import SwiftUI

struct HapticOnTouch: ViewModifier {
    @State var isDragging: Bool = false

    func body(content: Content) -> some View {
        content
            .simultaneousGesture(
                DragGesture(minimumDistance: 0)
                    .onChanged { _ in
                        if !isDragging {
                            let impactLight = UIImpactFeedbackGenerator(style: .medium)
                            impactLight.impactOccurred()
                        }

                        isDragging = true
                    }
                    .onEnded { _ in
                        isDragging = false
                    }
            )
    }
}

extension View {
    func hapticOnTouch() -> some View {
        modifier(HapticOnTouch())
    }
}

struct KeypadView: View {
    @ObservedObject var model: InputModel

    @ViewBuilder
    private func label(for key: String) -> some View {
        switch key {
            case "[BACKSPACE]": Image(systemName: "delete.left")
            case "[CLEAR]":     Text("C")
            case "*":           Image(systemName: "multiply")
            case "/":           Image(systemName: "divide")
            default:            Text(key)
        }
    }

    private func backgroundColor(for key: String) -> Color {
        switch key {
            case "+", "-", "*", "/", "=": return Color.blue
            case "[CLEAR]", "(", ")":     return Color(.systemGray2)
            default:                      return Color(.systemGray6)
        }
    }

    private let layout: [[String]] = [
        ["[CLEAR]", "(", ")", "/"],
        ["7", "8", "9", "*"],
        ["4", "5", "6", "-"],
        ["1", "2", "3", "+"],
        ["0", ".", "[BACKSPACE]", "="]
    ]

    var body: some View {
        VStack {
            ForEach(layout, id: \.self) { row in 
                HStack {
                    ForEach(row, id: \.self) { identifier in
                        Button(action: {model.doPress(identifier)}){
                            label(for: identifier)
                            .frame(width: 80, height: 80)
                        }
                        .font(.title)
                        .background(backgroundColor(for: identifier))
                        .cornerRadius(80)
                        .foregroundColor(Color.white)
                        .hapticOnTouch()
                    }
                }
            }
        }
        .padding()
    }
}
