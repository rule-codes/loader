import _Concurrency

extension Loader.Library {

    @unsafe
    // swift-linter:disable:next unchecked sendable without reason
    // REASON: an opaque loader handle; this type never reads or writes through the pointer, and dlopen and LoadLibrary handles may be used from any thread.
    public struct Handle: @unchecked Sendable, Equatable {

        @unsafe
        // swift-linter:disable:next unsafe pointer in public signature
        // REASON: the raw handle returned by dlopen or LoadLibrary is the value this type wraps.
        public let rawValue: UnsafeMutableRawPointer

        @inlinable
        // swift-linter:disable:next unsafe pointer in public signature
        // REASON: the raw handle returned by dlopen or LoadLibrary is the value this type wraps.
        public init(rawValue: UnsafeMutableRawPointer) {
            unsafe self.rawValue = rawValue
        }
    }
}

extension Loader.Library.Handle {

    public static func == (lhs: Self, rhs: Self) -> Bool {

        unsafe lhs.rawValue == rhs.rawValue
    }
}
