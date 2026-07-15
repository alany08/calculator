import SwiftUI

struct ContentView: View {
    @StateObject private var model = InputModel()

    var body: some View {
        VStack {
            DisplayView(model: model)
            KeypadView(model: model)
        }
        .padding()
    }
}
