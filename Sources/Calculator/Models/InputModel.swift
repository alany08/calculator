import SwiftUI

class InputModel: ObservableObject {
    @Published var textbox: String = ""

    func doPress(_ textValue: String) {
        switch textValue {
            case "[CLEAR]":
                textbox = ""
            case "[BACKSPACE]":
                textbox = String(textbox.dropLast())
            default:
                textbox += textValue
        }
    }
}
