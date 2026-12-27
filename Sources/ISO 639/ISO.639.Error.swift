import Standard_Library_Extensions

extension ISO.`639` {

    public enum Error: Swift::Error, Sendable, Equatable {

        case invalidCodeLength(Int)

        case invalidCharacters(String)

        case invalidAlpha2Code(String)

        case invalidAlpha3Code(String)
    }
}

extension ISO.`639`.Error: Swift.Hashable {}

extension ISO.`639`.Error {

    init(_ error: ISO.`639`.Alpha2.Error) {
        switch error {
        case .invalidCodeLength(let count): self = .invalidCodeLength(count)
        case .invalidCharacters(let text): self = .invalidCharacters(text)
        case .invalidAlpha2Code(let code): self = .invalidAlpha2Code(code)
        }
    }
}

extension ISO.`639`.Error {

    init(_ error: ISO.`639`.Alpha3.Error) {
        switch error {
        case .invalidCodeLength(let count): self = .invalidCodeLength(count)
        case .invalidCharacters(let text): self = .invalidCharacters(text)
        case .invalidAlpha3Code(let code): self = .invalidAlpha3Code(code)
        }
    }
}
