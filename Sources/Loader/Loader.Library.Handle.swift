import _Concurrency

extension Loader.Library {

    @unsafe
    // SAFETY: an opaque loader handle; this type never reads or writes through the pointer, and dlopen and LoadLibrary handles may be used from any thread.
    public struct Handle: @unchecked Sendable, Equatable {

        @unsafe
        public let rawValue: UnsafeMutableRawPointer

        @inlinable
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

extension Loader.Library.Handle {

    @unsafe
    @inlinable
    public var address: UnsafeMutableRawPointer { unsafe rawValue }
}
