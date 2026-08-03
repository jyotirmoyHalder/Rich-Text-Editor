//
//  ContentView.swift
//  Rich Text Editor
//
//  Created by jyotirmoy_halder on 3/8/26.
//

import SwiftUI

enum AppFont: CaseIterable {
    case largeTitle
    case title
    case title2
    case headline
    case body

    var font: Font {
        switch self {
        case .largeTitle: return .largeTitle
        case .title: return .title
        case .title2: return .title2
        case .headline: return .headline
        case .body: return .body
        }
    }

    var name: String {
        switch self {
        case .largeTitle: return "Large Title"
        case .title: return "Title"
        case .title2: return "Title 2"
        case .headline: return "Headline"
        case .body: return "Body"
        }
    }
}

struct ContentView: View {
    @State private var text = AttributedString(
        """
        Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry's standard dummy text ever since 1966, when designers at Letraset and James Mosley, the librarian at St Bride Printing Library in London, took a 1914 Cicero translation and scrambled it to make dummy text for Letraset's Body Type sheets. It has survived not only many decades, but also the leap into electronic typesetting, remaining essentially unchanged. It was popularised thanks to these sheets and more recently with desktop publishing software like Aldus PageMaker and Microsoft Word including versions of Lorem Ipsum.
            
        'Try to be a rainbow in someone's cloud'
            Maybe Angelou
        """
    )
    @State private var selection = AttributedTextSelection()
    @State private var selectedFont: AppFont = .body
    
    let foregroundColors: [Color] = [.black, .red, .blue, .green, .purple]
    let backgroundColor: [Color] = [
        .white,
        .gray.opacity(0.2),
        .yellow.opacity(0.3),
        .mint.opacity(0.3),
        .cyan.opacity(0.3),
        .orange.opacity(0.3)
    ]
    var body: some View {
        VStack {
            // Text Editor
            TextEditor(text: $text, selection: $selection)
                .overlay {
                    RoundedRectangle(cornerRadius: 12)
                        .stroke(Color.secondary.opacity(0.3))
                }
            HStack {
                // Color Picker - Foreground and Background
                VStack(alignment: .leading) {
                    // Foreground Color Picker
                    ColorPickerRow(
                        title: "Text Color",
                        colors: foregroundColors) { color in
                            text
                                .transformAttributes(in: &selection) { container in
                                    container
                                        .foregroundColor = color
                                }
                        }
                    
                    
                    // Background Color Picker
                    ColorPickerRow(
                        title: "Background",
                        colors: backgroundColor) { color in
                            
                        }
                }
                Spacer()
                // TODO: Implement bold and italic
                VStack(alignment: .leading) {
                    Text("BOLD")
                    Text("Italic")
                }
            }
            
            // Text Alignment
            HStack {
                Button(
                    "",
                    systemImage: "text.alignleft") {
                        text
                            .transformAttributes(in: &selection) { container in
                                container
                                    .alignment = .left
                            }
                    }
                
                Button(
                    "",
                    systemImage: "text.aligncenter") {
                        text
                            .transformAttributes(in: &selection) { container in
                                container
                                    .alignment = .center
                            }
                    }
                
                Button(
                    "",
                    systemImage: "text.alignright") {
                        text
                            .transformAttributes(in: &selection) { container in
                                container
                                    .alignment = .right
                            }
                    }
            }
            
            // Selecting Fonts
            HStack {
                VStack(spacing: -1) {
                    HStack {
                        let fonts: [Font] = [.largeTitle, .title, .body, .headline, .subheadline, .caption]
                        ForEach(fonts, id: \.self) { font in
                            Button("Aa") {
                                text
                                    .transformAttributes(in: &selection) { container in
                                        container
                                            .font = font
                                    }
                            }
                            .font(font)
                        }
                    }
                    Picker("Font", selection: $selectedFont) {
                        ForEach(AppFont.allCases, id: \.self) { font in
                            Text(font.name)
                                .tag(font)
                        }
                    }
                    .onChange(of: selectedFont) { _, _ in
                        text.transformAttributes(in: &selection) { container in
                            container.font = selectedFont.font
                        }
                    }
                }
            }
        }
        .padding()
    }
}

#Preview {
    ContentView()
}
