# single

Use this package when you need a one-element container that adds nothing but a named wrapper around a value, including a noncopyable or nonescapable one.

Class: atom.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €1,000 a year.

## Install

- `.package(url: "https://github.com/rule-codes/single", branch: "main")`
- `.product(name: "Single", package: "single")`
- `.product(name: "Single Test Support", package: "single")`

## Products

- `Single` (library)
- `Single Test Support` (library)

## Platforms

- macOS 27
- iOS 27
- tvOS 27
- watchOS 27
- visionOS 27

## Interface

### Single

- `Single` (struct)

### Single_Test_Support

- `Single.Laws` (enum)

## Laws

- `Single.Laws.equality(_:_:)`
- `Single.Laws.failure(_:)`
- `Single.Laws.hashing(_:)`
- `Single.Laws.layout()`
- `Single.Laws.order(_:_:)`
