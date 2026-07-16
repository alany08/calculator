import SwiftUI

struct ContentView: View {
    @StateObject private var model = InputModel()

    var body: some View {
        VStack {
            DisplayView(model: model).frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .topLeading)
            OutputView()
            KeypadView(model: model).frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .bottom)
        }
        .padding()
        .frame(maxWidth: .infinity, maxHeight: .infinity)
    }
}
