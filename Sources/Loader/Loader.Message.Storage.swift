public import Ownership
public import String

extension Loader.Message {

    @usableFromInline
    internal enum Storage: Sendable {

        case literal(StaticString)

        case owned(Ownership.Immutable<String>)
    }
}
