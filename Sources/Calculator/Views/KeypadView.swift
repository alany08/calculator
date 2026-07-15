import SwiftUI

struct KeypadView: View {
    @ObservedObject var model: InputModel

    private let buttons: [String: String] = [
        "1": "1",
        "2": "2",
        "3": "3",
        "4": "4",
        "5": "5",
        "6": "6",
        "7": "7",
        "8": "8",
        "9": "9",
        "0": "0",
        "C": "[CLEAR]",
        ".": ".",
        "(": "(",
        ")": ")",
        "[DELETE]": "[BACKSPACE]"
    ]

    private let layout: [[String]] = [
        ["C", "(", ")"],
        ["7", "8", "9"],
        ["4", "5", "6"],
        ["1", "2", "3"],
        ["0", ".", "[DELETE]"]
    ]

    var body: some View {
        VStack {
            ForEach(layout, id: \.self) { row in 
                HStack {
                    ForEach(row, id: \.self) { display in
                        Button(action: {model.doPress(buttons[display] ?? display)}){
                            switch display {
                                case "[DELETE]":
                                    Image(systemName: "delete.left")
                                    .frame(width: 80, height: 80)
                                default:
                                    Text(display)
                                    .frame(width: 80, height: 80)
                            }
                        }
                        .font(.title)
                        .background(Color(.systemGray4))
                        .cornerRadius(80)
                        .foregroundColor(Color.white)
                    }
                }
            }
        }
        .padding()
    }
}
