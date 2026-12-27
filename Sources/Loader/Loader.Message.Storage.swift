public import String

extension Loader.Message {

    @usableFromInline
    internal enum Storage: Sendable {

        case literal(StaticString)

        case owned([String.Char])
    }
}
