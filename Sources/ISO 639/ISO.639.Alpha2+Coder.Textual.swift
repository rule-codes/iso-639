#if Coder
    public import Coder

    extension ISO.`639`.Alpha2: Coder::Coder.Textual {

        public init(coded text: Swift::String) throws(Coder::Coder.Refusal) {
            do throws(ISO.`639`.Alpha2.Error) {
                try self.init(text)
            } catch {
                throw Coder::Coder.Refusal(expected: "ISO 639-1 language code", text: text, reason: error)
            }
        }

        public var coded: Swift::String { value }
    }
#endif
