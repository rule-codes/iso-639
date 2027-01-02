#if Coder
    import Coder
    import ISO_639
    import Testing

    @Suite struct `ISO.639.Alpha2+Coder.Textual Tests` {

        @Test func `a language code is coded as its text`() throws {
            #expect(try ISO.`639`.Alpha2(coded: "en").coded == "en")
        }

        @Test func `a text that is not a language code is refused in exact words`() {
            #expect(throws: Coder::Coder.Refusal(expected: "ISO 639-1 language code", found: #""zz" (invalidAlpha2Code("zz"))"#)) { try ISO.`639`.Alpha2(coded: "zz") }
        }
    }
#endif
