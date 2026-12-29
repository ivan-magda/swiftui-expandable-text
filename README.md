<h1 align="center">ExpandableText</h1>

<p align="center">
  A SwiftUI view that adds a <b>more</b> button when text exceeds the line limit.
</p>

<p align="center">
  <a href="https://github.com/ivan-magda/swiftui-expandable-text/actions/workflows/swift.yml"><img src="https://github.com/ivan-magda/swiftui-expandable-text/actions/workflows/swift.yml/badge.svg" alt="Swift"></a>
  <a href="https://swiftpackageindex.com/ivan-magda/swiftui-expandable-text"><img src="https://img.shields.io/endpoint?url=https%3A%2F%2Fswiftpackageindex.com%2Fapi%2Fpackages%2Fivan-magda%2Fswiftui-expandable-text%2Fbadge%3Ftype%3Dswift-versions" alt="Swift versions"></a>
  <a href="https://swiftpackageindex.com/ivan-magda/swiftui-expandable-text"><img src="https://img.shields.io/endpoint?url=https%3A%2F%2Fswiftpackageindex.com%2Fapi%2Fpackages%2Fivan-magda%2Fswiftui-expandable-text%2Fbadge%3Ftype%3Dplatforms" alt="Platforms"></a>
  <a href="LICENSE"><img src="https://img.shields.io/badge/License-MIT-blue.svg" alt="License: MIT"></a>
</p>

<p align="center">
  <picture>
    <source media="(prefers-reduced-motion: reduce) and (prefers-color-scheme: dark)" srcset="docs/demos/hero-dark.png">
    <source media="(prefers-reduced-motion: reduce)" srcset="docs/demos/hero-light.png">
    <source media="(prefers-color-scheme: dark)" type="image/avif" srcset="docs/demos/hero-dark.avif">
    <source type="image/avif" srcset="docs/demos/hero-light.avif">
    <img src="docs/demos/hero-light.png" width="100%" alt="Tapping More at the end of the third line reveals the rest of a cabin review.">
  </picture>
</p>

## Usage

```swift
import SwiftUI
import ExpandableText

struct Review: View {
    let comment: String

    var body: some View {
        ExpandableText(verbatim: comment)
            .moreButtonText("More")
    }
}
```

By default, you see up to three lines. Tap **More** to reveal the rest of the text. The button disappears once the text expands.

## Installation

The package requires Swift 6.0 or later. It supports iOS 15+, macOS 12+, tvOS 15+, and watchOS 8+.

### Xcode

Choose **File → Add Package Dependencies…**, enter the URL below, and add **ExpandableText** to your target.

```text
https://github.com/ivan-magda/swiftui-expandable-text.git
```

### Package.swift

Add the package to your dependencies.

```swift
.package(url: "https://github.com/ivan-magda/swiftui-expandable-text.git", from: "2.1.0")
```

Then add the product to your target’s dependencies.

```swift
.product(name: "ExpandableText", package: "swiftui-expandable-text")
```

## Markdown and plain text

SwiftUI treats a string literal as a `LocalizedStringKey` and renders inline Markdown, including bold, italics, strikethrough, inline code, and links.

```swift
ExpandableText("Take the **lake trail** past the *old boathouse*.")
```

For user comments or other `String` values, use `ExpandableText(verbatim:)`. It trims leading and trailing whitespace and leaves Markdown syntax intact.

## Customization

```swift
ExpandableText(verbatim: comment)
    .lineLimit(2)
    .moreButtonText("Read more")
    .moreButtonFont(.callout.bold())
    .moreButtonForegroundStyle(.indigo)
    .expandAnimation(.easeOut)
```

| Modifier | Description | Default |
|----------|-------------|---------|
| `font(_:)` | Text font | `.body` |
| `foregroundStyle(_:)` | Text color | `.primary` |
| `lineLimit(_:)` | Maximum lines shown when collapsed | `3` |
| `moreButtonText(_:)` | Text on the expand button | `"more"` |
| `moreButtonFont(_:)` | Font for the button | Inherits `font(_:)` |
| `moreButtonForegroundStyle(_:)` | `ShapeStyle` for the button | `.accentColor` |
| `expandAnimation(_:)` | Animation used when expanding | `.spring` |

> `foregroundColor(_:)` remains available but is deprecated in favor of `foregroundStyle(_:)`.

`moreButtonForegroundStyle(_:)` accepts any `ShapeStyle`, including gradients.

## Documentation

See the [API reference](https://ivan-magda.github.io/swiftui-expandable-text/documentation/expandabletext/) for initializers and modifiers.

[ExpandableText](Sources/ExpandableText/ExpandableText.swift) measures the text twice, once with the line limit and once without it. If the sizes differ, the [gradient mask](Sources/ExpandableText/TruncationTextMask.swift) fades the last line into the button. In right-to-left layouts, the fade appears on the left.

## Contributing

Issues and pull requests are welcome. Run `swift build` and `swift test` locally. CI also runs [SwiftLint](.swiftlint.yml) in strict mode.

## License

[MIT](LICENSE)
