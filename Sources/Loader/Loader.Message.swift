internal import ASCII
internal import Ownership
public import String
import _Concurrency

extension Loader {

    public struct Message: Sendable {

        @usableFromInline
        internal let storage: Storage

        public init(_ text: consuming String) {
            self.storage = .owned(Ownership.Immutable(text))
        }

        @inlinable
        public init(ascii literal: StaticString) {
            literal.withUTF8Buffer { utf8 in
                for i in utf8.indices {
                    let byte = unsafe utf8[i]
                    precondition(byte < 0x80)
                    precondition(byte != 0)
                }
            }
            self.storage = .literal(literal)
        }

        @unsafe
        public init(copying view: borrowing String.Borrowed) {
            self.storage = .owned(Ownership.Immutable(String(copying: view)))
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
                preconditionFailure("init(ascii:) refuses every literal that has no text: \(error)")
            }

        case .owned(let box):
            return Self.copy(box.value)
        }
    }

    private static func copy(_ text: borrowing String) -> String {
        String(copying: text.view)
    }
}
