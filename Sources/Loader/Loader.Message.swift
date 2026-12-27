internal import ASCII
internal import Ownership
public import String
import String_Standard_Library_Integration
import _Concurrency

extension Loader {

    public struct Message: Sendable {

        @usableFromInline
        internal let storage: Storage

        public init(_ text: consuming String) {
            self.storage = .owned(Ownership.Immutable(text))
        }

        @inlinable
        public init(_ literal: StaticString) {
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
                return String(literal.description)
            }

        case .owned(let box):
            return Self.copy(box.value)
        }
    }

    private static func copy(_ text: borrowing String) -> String {
        String(copying: text.view)
    }
}
