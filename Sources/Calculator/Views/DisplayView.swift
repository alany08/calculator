import SwiftUI

struct DisplayView: View {
    @ObservedObject var model: InputModel

    var body: some View {
        VStack {
            (model.textbox.isEmpty ? Text("Enter an Expression").foregroundColor(Color.gray) : Text(model.textbox))
            .font(.title)
            .fixedSize(horizontal: true, vertical: true)
        }
        .padding()  
    }
}
