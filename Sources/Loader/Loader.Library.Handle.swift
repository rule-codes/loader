import _Concurrency

extension Loader.Library {

    @unsafe
    public struct Handle: Equatable {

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
