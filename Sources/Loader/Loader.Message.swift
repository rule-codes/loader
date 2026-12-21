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
                    precondition(byte < 0x80, "Loader.Message.init(ascii:): literal contains a non-ASCII byte at index \(i)")
                    precondition(byte != 0, "Loader.Message.init(ascii:): literal contains a NUL code unit at index \(i)")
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
            String(ascii: literal)

        case .owned(let box):
            Self.copy(box.value)
        }
    }

    private static func copy(_ text: borrowing String) -> String {
        String(copying: text.view)
    }
}
