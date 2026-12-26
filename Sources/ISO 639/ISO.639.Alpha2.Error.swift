import Standard_Library_Extensions

extension ISO.`639`.Alpha2 {
    public enum Error: Swift::Error, Sendable, Equatable {

        case invalidCodeLength(Int)

        case invalidCharacters(String)

        case invalidAlpha2Code(String)
    }
}

extension ISO.`639`.Alpha2.Error: Swift.Hashable {}

extension ISO.`639`.Alpha2.Error {

    init(_ refusal: Set<String>.Refusal) {
        self = refusal.fold(
            count: Self.invalidCodeLength,
            characters: Self.invalidCharacters,
            absent: Self.invalidAlpha2Code
        )
    }
}
