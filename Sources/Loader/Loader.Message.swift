internal import ASCII
public import String
import String_Standard_Library_Integration
import _Concurrency

extension Loader {

    public struct Message: Sendable {

        @usableFromInline
        internal let storage: Storage

        public init(_ text: consuming String) {
            self.storage = .owned(Self.units(of: text.view))
        }

        @inlinable
        public init(_ literal: StaticString) {
            self.storage = .literal(literal)
        }

        @unsafe
        public init(copying view: borrowing String.Borrowed) {
            self.storage = .owned(Self.units(of: view))
        }
    }
}

extension Loader.Message {

    public var text: String {
        switch storage {
        case .literal(let literal):
            do throws(String.Error) {
                return try String(ascii: literal)
            } catch {
                return String(literal.description)
            }

        case .owned(let units):
            return units.span.withUnsafeBufferPointer { units in
                guard let start = units.baseAddress else { return String("") }
                // SAFETY: `units(of:)` puts the terminator after the text, so the unit after the last one of the text is the terminator.
                return unsafe String(copying: String.Borrowed(start, count: Cardinal(UInt(units.dropLast().count))))
            }
        }
    }

    private static func units(of view: borrowing String.Borrowed) -> [String.Char] {
        let span = view.span
        var units: [String.Char] = []
        units.reserveCapacity(span.count + 1)
        for index in span.indices {
            units.append(span[index])
        }
        units.append(String.terminator)
        return units
    }
}
