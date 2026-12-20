#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import ISO
    import ISO_639
    import Testing

    extension Allocations {
        @Test
        func `ISO 639 Alpha2 init from a string makes no allocation`() {
            Self.record("ISO.`639`.Alpha2.init(_: some StringProtocol)", expected: 0) { do { Benchmark.consume(try ISO.`639`.Alpha2("en")) } catch {} }
        }

        @Test
        func `ISO 639 Alpha2 init from an Alpha3 makes no allocation`() {
            Self.record("ISO.`639`.Alpha2.init(_: ISO.`639`.Alpha3)", expected: 0) { Benchmark.consume(ISO.`639`.Alpha2(ISO.`639`.Alpha3.eng)) }
        }

        @Test
        func `ISO 639 Alpha2 encode makes no allocation`() {
            Self.record("ISO.`639`.Alpha2.encode(to:)", expected: 0) {
                do { Benchmark.consume(try ISO.`639`.Alpha2.en.encode(to: Allocations.Encoder())) } catch {}
            }
        }

        @Test
        func `ISO 639 Alpha2 decode makes no allocation`() {
            Self.record("ISO.`639`.Alpha2.init(from:)", expected: 0) {
                do { Benchmark.consume(try ISO.`639`.Alpha2(from: Allocations.Decoder(text: "en"))) } catch {}
            }
        }

        @Test
        func `ISO 639 Alpha3 init from a string makes no allocation`() {
            Self.record("ISO.`639`.Alpha3.init(_: some StringProtocol)", expected: 0) { do { Benchmark.consume(try ISO.`639`.Alpha3("eng")) } catch {} }
        }

        @Test
        func `ISO 639 Alpha3 init from an Alpha2 makes no allocation`() {
            Self.record("ISO.`639`.Alpha3.init(_: ISO.`639`.Alpha2)", expected: 0) { Benchmark.consume(ISO.`639`.Alpha3(ISO.`639`.Alpha2.en)) }
        }

        @Test
        func `ISO 639 Alpha3 encode makes no allocation`() {
            Self.record("ISO.`639`.Alpha3.encode(to:)", expected: 0) {
                do { Benchmark.consume(try ISO.`639`.Alpha3.eng.encode(to: Allocations.Encoder())) } catch {}
            }
        }

        @Test
        func `ISO 639 Alpha3 decode makes no allocation`() {
            Self.record("ISO.`639`.Alpha3.init(from:)", expected: 0) {
                do { Benchmark.consume(try ISO.`639`.Alpha3(from: Allocations.Decoder(text: "eng"))) } catch {}
            }
        }

        @Test
        func `ISO 639 LanguageCode init from a string makes no allocation`() {
            Self.record("ISO.`639`.LanguageCode.init(_:)", expected: 0) { do { Benchmark.consume(try ISO.`639`.LanguageCode("en")) } catch {} }
        }

        @Test
        func `ISO 639 LanguageCode encode makes no allocation`() {
            Self.record("ISO.`639`.LanguageCode.encode(to:)", expected: 0) {
                do { Benchmark.consume(try ISO.`639`.LanguageCode(alpha3: .eng).encode(to: Allocations.Encoder())) } catch {}
            }
        }

        @Test
        func `ISO 639 LanguageCode decode makes no allocation`() {
            Self.record("ISO.`639`.LanguageCode.init(from:)", expected: 0) {
                do { Benchmark.consume(try ISO.`639`.LanguageCode(from: Allocations.Decoder(text: "en"))) } catch {}
            }
        }
    }
#endif
