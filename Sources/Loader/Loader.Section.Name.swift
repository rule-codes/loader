import _Concurrency

extension Loader.Section {

    public struct Name: Sendable, Equatable, Hashable {

        @usableFromInline
        internal let _machO: (segment: StaticString, section: StaticString)?

        @usableFromInline
        internal let _elf: StaticString?

        @usableFromInline
        internal let _pe: StaticString?

        @inlinable
        package init(
            machO: (segment: StaticString, section: StaticString)? = nil,
            elf: StaticString? = nil,
            pe: StaticString? = nil
        ) {
            self._machO = machO
            self._elf = elf
            self._pe = pe
        }
    }
}

extension Loader.Section.Name {

    @inlinable
    public var machO: (segment: StaticString, section: StaticString)? {
        _machO
    }

    @inlinable
    public var elf: StaticString? {
        _elf
    }
}

extension Loader.Section.Name {

    @inlinable
    public static func == (lhs: Self, rhs: Self) -> Bool {
        _same(lhs._machO?.segment, rhs._machO?.segment)
            && _same(lhs._machO?.section, rhs._machO?.section)
            && _same(lhs._elf, rhs._elf)
            && _same(lhs._pe, rhs._pe)
    }

    @inlinable
    public func hash(into hasher: inout Hasher) {
        if let machO = _machO {
            Self._hash(machO.segment, into: &hasher)
            Self._hash(machO.section, into: &hasher)
        }
        if let elf = _elf {
            Self._hash(elf, into: &hasher)
        }
        if let pe = _pe {
            Self._hash(pe, into: &hasher)
        }
    }

    private static func _withBytes<R>(of string: StaticString, _ body: (UnsafeBufferPointer<UInt8>) -> R) -> R {
        string.withUTF8Buffer(body)
    }

    @usableFromInline
    internal static func _hash(_ string: StaticString, into hasher: inout Hasher) {
        unsafe _withBytes(of: string) { bytes in
            unsafe hasher.combine(bytes: UnsafeRawBufferPointer(bytes))
        }
    }

    @usableFromInline
    internal static func _same(_ lhs: StaticString?, _ rhs: StaticString?) -> Bool {
        switch (lhs, rhs) {
        case (nil, nil):
            return true

        case (let lhs?, let rhs?):
            return unsafe _withBytes(of: lhs) { lhsBytes in
                unsafe _withBytes(of: rhs) { rhsBytes in
                    unsafe lhsBytes.elementsEqual(rhsBytes)
                }
            }

        default:
            return false
        }
    }
}
