import _Concurrency

extension Loader.Section.Name {

    public struct Swift: Sendable {

        @inlinable
        public init() {}
    }
}

extension Loader.Section.Name {

    @inlinable
    public static var swift: Swift {
        Swift()
    }
}

extension Loader.Section.Name.Swift {

    public var tests: Loader.Section.Name {
        Loader.Section.Name(
            machO: (segment: "__DATA_CONST", section: "__swift5_tests"),
            elf: "swift5_tests",
            pe: ".sw5test$B"
        )
    }

    public var fallbackTests: Loader.Section.Name {
        Loader.Section.Name(machO: (segment: "__DATA", section: "__swift5_tests"))
    }

    public var types: Loader.Section.Name {
        Loader.Section.Name(
            machO: (segment: "__TEXT", section: "__swift5_types"),
            elf: "swift5_type_metadata",
            pe: ".sw5tymd"
        )
    }
}
