import Testing
import SwiftUI
@testable import ExpandableText

@MainActor
@Suite("ExpandableText")
struct ExpandableTextTests {

    @Test("Chained modifiers customize a copy and leave the original defaults intact")
    func customization() {
        let original = ExpandableText(verbatim: "   \n  ")
        let animation = Animation.easeInOut(duration: 0.5)
        let modified = original
            .font(.title)
            .foregroundStyle(.red)
            .lineLimit(5)
            .moreButtonText("Read more")
            .moreButtonFont(.caption)
            .moreButtonForegroundStyle(.tint)
            .expandAnimation(animation)

        #expect(original.font == .body)
        #expect(original.color == .primary)
        #expect(original.lineLimit == 3)
        #expect(original.moreButtonText == "more")
        #expect(original.moreButtonFont == nil)
        #expect(original.expandAnimation == .spring)

        #expect(modified.font == .title)
        #expect(modified.color == .red)
        #expect(modified.lineLimit == 5)
        #expect(modified.moreButtonText == "Read more")
        #expect(modified.moreButtonFont == .caption)
        #expect(modified.expandAnimation == animation)
    }

    @Test("Setting the text font last preserves the line limit and button overrides")
    func textFontLast() {
        let original = ExpandableText("**bold** text")
        let modified = original
            .moreButtonText("Continue")
            .moreButtonFont(.footnote)
            .lineLimit(2)
            .font(.headline)

        #expect(original.font == .body)
        #expect(modified.font == .headline)
        #expect(modified.lineLimit == 2)
        #expect(modified.moreButtonText == "Continue")
        #expect(modified.moreButtonFont == .footnote)
    }

    @Test("Deprecated foregroundColor still sets the text color")
    func deprecatedForegroundColor() {
        let text = ExpandableText(verbatim: "").foregroundColor(.red)
        #expect(text.color == .red)
    }
}
