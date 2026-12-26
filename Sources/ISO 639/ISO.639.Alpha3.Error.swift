import Standard_Library_Extensions

extension ISO.`639`.Alpha3 {
    public enum Error: Swift::Error, Sendable, Equatable {

        case invalidCodeLength(Int)

        case invalidCharacters(String)

        case invalidAlpha3Code(String)
    }
}

extension ISO.`639`.Alpha3.Error: Swift.Hashable {}

extension ISO.`639`.Alpha3.Error {

    init(_ refusal: Set<String>.Refusal) {
        self = refusal.fold(
            count: Self.invalidCodeLength,
            characters: Self.invalidCharacters,
            absent: Self.invalidAlpha3Code
        )
    }
}
