#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Loader
    import String
    import Testing

    extension Allocations {
        static let bytes: [UInt8] = [1, 2, 3, 4]

        @Test
        func `Loader.Library.Handle`() {
            let pointer = UnsafeMutableRawPointer(bitPattern: 0x1000)!
            Self.record("Loader.Library.Handle.init(rawValue:)", expected: 0) {
                Benchmark.consume(unsafe Loader.Library.Handle(rawValue: pointer))
            }
            let handle = unsafe Loader.Library.Handle(rawValue: pointer)
            Self.record("Loader.Library.Handle.==(_:_:)", expected: 0) {
                Benchmark.consume(unsafe handle == handle)
            }
            Self.record("Loader.Library.Handle.address", expected: 0) {
                Benchmark.consume(unsafe handle.address)
            }
        }

        @Test
        func `Loader.Message`() throws {
            let source = try String(ascii: "dlopen failed")
            Self.record("Loader.Message.init(copying:)", expected: 1) {
                // CEILING: run-time text is a ~Copyable String, and Loader.Error must be Copyable, so the text is held in an Ownership.Immutable box.
                Benchmark.consume(unsafe Loader.Message(copying: source.view))
            }
            Self.record("Loader.Message.init(_:)", expected: 1) {
                // CEILING: as init(copying:).
                do throws(String.Error) {
                    Benchmark.consume(Loader.Message(try String(ascii: "dlopen failed")))
                } catch {
                    Issue.record(error)
                }
            }
            let message = Loader.Message(ascii: "unknown error")
            Self.record("Loader.Message.text", expected: 1) {
                // CEILING: text returns a new String, which owns its buffer.
                let text = message.text
                Benchmark.consume(text.count)
            }
        }

        @Test
        func `Loader.Section.Bounds`() {
            Self.bytes.withUnsafeBytes { buffer in
                let bounds = unsafe Loader.Section.Bounds(imageAddress: buffer.baseAddress, buffer: buffer)
                Self.record("Loader.Section.Bounds.init(imageAddress:buffer:)", expected: 0) {
                    Benchmark.consume(unsafe Loader.Section.Bounds(imageAddress: buffer.baseAddress, buffer: buffer))
                }
                Self.record("Loader.Section.Bounds.span", expected: 0) {
                    Benchmark.consume(bounds.span.byteCount)
                }
                Self.record("Loader.Section.Bounds.withSpan(_:)", expected: 0) {
                    Benchmark.consume(bounds.withSpan { span in span.byteCount })
                }
                Self.record("Loader.Section.Bounds.withSpan(of:_:)", expected: 0) {
                    Benchmark.consume(bounds.withSpan(of: UInt8.self) { span in span.count })
                }
            }
        }

        @Test
        func `Loader.Section.Name`() {
            let name = Loader.Section.Name.swift.tests
            Self.record("Loader.Section.Name.machO", expected: 0) {
                Benchmark.consume(name.machO != nil)
            }
            Self.record("Loader.Section.Name.elf", expected: 0) {
                Benchmark.consume(name.elf != nil)
            }
            Self.record("Loader.Section.Name.==(_:_:)", expected: 0) {
                Benchmark.consume(name == .swift.types)
            }
            Self.record("Loader.Section.Name.hash(into:)", expected: 0) {
                var hasher = Hasher()
                name.hash(into: &hasher)
                Benchmark.consume(hasher.finalize())
            }
        }
    }
#endif
