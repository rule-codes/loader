# loader

Use this package when you implement or consume a platform's dynamic loader binding and need the shared, platform-neutral values it speaks in: which binary section to read (Loader.Section.Name), the bytes found there (Loader.Section.Bounds), an opened library (Loader.Library.Handle), where a symbol lookup searches...

Class: atom.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €1,000 a year.

## Install

- `.package(url: "https://github.com/rule-codes/loader", branch: "main")`
- `.product(name: "Loader", package: "loader")`

Module `Either` here has the same name as the one of pointfreeco/swift-prelude; to use both, write:

`.product(name: "Either", package: "swift-prelude", moduleAliases: ["Either": "PointFreeEither"])`

Module `Lazy` here has the same name as the one of guillermomuntaner/Burritos; to use both, write:

`.product(name: "Burritos", package: "Burritos", moduleAliases: ["Lazy": "BurritosLazy"])`

Module `Storage` here has the same name as the one of supabase/supabase-swift; to use both, write:

`.product(name: "Storage", package: "supabase-swift", moduleAliases: ["Storage": "SupabaseStorage"])`

Module `Tagged` here has the same name as the one of pointfreeco/swift-tagged; to use both, write:

`.product(name: "Tagged", package: "swift-tagged", moduleAliases: ["Tagged": "PointFreeTagged"])`

## Products

- `Loader` (library)

## Platforms

- macOS 27
- iOS 27
- tvOS 27
- watchOS 27
- visionOS 27

## Interface

### Loader

- `Loader` (enum)
- `Loader.Error` (enum)
- `Loader.Image` (enum)
- `Loader.Library` (enum)
- `Loader.Library.Handle` (struct)
- `Loader.Message` (struct)
- `Loader.Section` (enum)
- `Loader.Section.Bounds` (struct)
- `Loader.Section.Name` (struct)
- `Loader.Section.Name.Swift` (struct)
- `Loader.Symbol` (enum)
- `Loader.Symbol.Scope` (enum)
