import _Concurrency

extension Loader {

    public enum Error: Swift::Error {

        case open(Message)

        case close(Message)

        case symbol(Message)

        case section(Message)
    }
}
