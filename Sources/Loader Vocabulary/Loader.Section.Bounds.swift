public import Standard_Library_Extensions_Span
import _Concurrency

extension Loader.Section {

    @safe
    public struct Bounds: Sendable {

        // SAFETY: a `let` set once by the initializer and never mutated; it points into a loaded image that stays mapped while the image is loaded.
        @unsafe
        // swift-linter:disable:next unsafe pointer in public signature
        // REASON: the bounds of a loaded section are an address range; the span accessors give the safe form.
        nonisolated(unsafe) public let imageAddress: UnsafeRawPointer?

        // SAFETY: a `let` set once by the initializer and never mutated; it points into a loaded image that stays mapped while the image is loaded.
        @unsafe
        // swift-linter:disable:next unsafe pointer in public signature
        // REASON: the bounds of a loaded section are an address range; the span accessors give the safe form.
        nonisolated(unsafe) public let buffer: UnsafeRawBufferPointer

        @inlinable
        // swift-linter:disable:next unsafe pointer in public signature
        // REASON: the bounds of a loaded section are an address range; the span accessors give the safe form.
        public init(
            imageAddress: UnsafeRawPointer?,
            buffer: UnsafeRawBufferPointer
        ) {
            unsafe self.imageAddress = imageAddress
            unsafe self.buffer = buffer
        }
    }
}

extension Loader.Section.Bounds {

    @inlinable
    public var span: Span.Raw {
        @_lifetime(borrow self)
        borrowing get {
            unsafe .init(_unsafeBytes: buffer)
        }
    }

    @inlinable
    public borrowing func withSpan<R, E: Swift::Error>(
        _ body: (Span.Raw) throws(E) -> R
    ) throws(E) -> R {
        try body(span)
    }

    @inlinable
    public borrowing func withSpan<R, E: Swift::Error>(
        of element: UInt8.Type,
        _ body: (Swift::Span<UInt8>) throws(E) -> R
    ) throws(E) -> R {
        guard let baseAddress = unsafe buffer.baseAddress else {
            let emptySpan = Swift::Span<UInt8>()
            return try body(emptySpan)
        }
        let pointer = unsafe baseAddress.assumingMemoryBound(to: UInt8.self)
        let span = unsafe Span(_unsafeStart: pointer, count: buffer.count)
        return try body(span)
    }
}
