# iso-639

Use this package when you need to validate, store or convert language codes: ISO 639-1 two-letter codes such as en and ISO 639-2 three-letter codes such as eng.

Class: standard.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €1,000 a year.

## Install

- `.package(url: "https://github.com/rule-codes/iso-639", branch: "main")`
- `.product(name: "ISO 639", package: "iso-639")`

Module `Either` here has the same name as the one of pointfreeco/swift-prelude; to use both, write:

`.product(name: "Either", package: "swift-prelude", moduleAliases: ["Either": "PointFreeEither"])`

Module `Lazy` here has the same name as the one of guillermomuntaner/Burritos; to use both, write:

`.product(name: "Burritos", package: "Burritos", moduleAliases: ["Lazy": "BurritosLazy"])`

Module `Storage` here has the same name as the one of supabase/supabase-swift; to use both, write:

`.product(name: "Storage", package: "supabase-swift", moduleAliases: ["Storage": "SupabaseStorage"])`

Module `Tagged` here has the same name as the one of pointfreeco/swift-tagged; to use both, write:

`.product(name: "Tagged", package: "swift-tagged", moduleAliases: ["Tagged": "PointFreeTagged"])`

## Products

- `ISO 639` (library)

## Platforms

- macOS 27
- iOS 27
- tvOS 27
- watchOS 27
- visionOS 27

## Interface

### ISO_639

- `ISO.639` (enum)
- `ISO.639.Alpha2` (struct)
- `ISO.639.Alpha2.Error` (enum)
- `ISO.639.Alpha3` (struct)
- `ISO.639.Alpha3.Error` (enum)
- `ISO.639.Error` (enum)
- `ISO.639.LanguageCode` (struct)
