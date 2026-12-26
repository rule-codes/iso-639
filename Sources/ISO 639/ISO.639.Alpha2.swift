import ASCII
import Standard_Library_Extensions

extension ISO.`639` {

    public struct Alpha2: Sendable, Equatable, Hashable {

        public let value: String

        public init(_ value: some StringProtocol) throws(Error) {
            self.value = try Self.validCodes.member(
                value,
                cased: { $0.lowercased() },
                where: { $0.ascii.isLetter },
                else: Error.init
            )
        }
    }
}

extension ISO.`639`.Alpha2 {

    internal init(unchecked value: String) {
        self.value = value
    }

    internal static let validCodes: Set<String> = {
        Set(allCases.map { $0.value })
    }()
}

extension ISO.`639`.Alpha2: CustomStringConvertible {
    public var description: String { value }
}

#if !hasFeature(Embedded)
    extension ISO.`639`.Alpha2: Codable {
        public func encode(to encoder: any Encoder) throws {
            var container = encoder.singleValueContainer()
            try container.encode(value)
        }

        public init(from decoder: any Decoder) throws {
            let container = try decoder.singleValueContainer()
            let string = try container.decode(String.self)
            try self.init(string)
        }
    }
#endif

extension ISO.`639`.Alpha2 {

    public init?(_ alpha3: ISO.`639`.Alpha3) {

        guard let alpha2 = ISO.`639`.alpha3ToAlpha2[alpha3] else {
            return nil
        }
        self = alpha2
    }
}
