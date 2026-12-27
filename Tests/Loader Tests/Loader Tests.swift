import String
import String_Standard_Library_Integration
import Testing

@testable import Loader

enum `Loader.Section.Name Tests` {}

extension `Loader.Section.Name Tests` {
    @Suite struct Unit {

        @Test func `equal content from distinct literals compares equal and hashes equal`() {

            let reconstructed = Loader.Section.Name(
                machO: (segment: "__DATA_CONST", section: "__swift5_tests"),
                elf: "swift5_tests",
                pe: ".sw5test$B"
            )

            #expect(reconstructed == .swift.tests)
            #expect(reconstructed.hashValue == Loader.Section.Name.swift.tests.hashValue)
        }

        @Test func `equal content across storage representations compares equal and hashes equal`() {

            let scalar: StaticString = "t"
            let inline = Loader.Section.Name(elf: scalar)
            let pointer = Loader.Section.Name(elf: "t")

            #expect(inline == pointer)
            #expect(pointer == inline)
            #expect(inline.hashValue == pointer.hashValue)
        }

        @Test func `different content compares unequal`() {
            let a = Loader.Section.Name(elf: "swift5_tests")
            let b = Loader.Section.Name(elf: "swift5_type_metadata")

            #expect(a != b)
            #expect(Loader.Section.Name.swift.tests != .swift.types)
        }

        @Test func `defined and undefined identifiers compare unequal`() {
            let machOOnly = Loader.Section.Name(
                machO: (segment: "__DATA", section: "__swift5_tests")
            )
            let elfOnly = Loader.Section.Name(elf: "swift5_tests")

            #expect(machOOnly != elfOnly)
            #expect(Loader.Section.Name.swift.tests != .swift.fallbackTests)
        }
    }
}

enum `Loader.Message Tests` {

    static func same(_ a: borrowing String, _ b: borrowing String) -> Bool {
        guard a.count == b.count else { return false }
        for i in 0..<a.count {
            let left = unsafe a.unsafeBaseAddress[i]
            let right = unsafe b.unsafeBaseAddress[i]
            if left != right { return false }
        }
        return true
    }
}

extension `Loader.Message Tests` {
    @Suite struct Unit {

        @Test func `a literal message reads back its text`() throws {
            let message = Loader.Message("unknown error")
            let same = `Loader.Message Tests`.same(message.text, try String(ascii: "unknown error"))
            #expect(same)
        }

        @Test func `a literal message keeps a NUL inside its text`() {
            let text = Loader.Message("a\0b").text
            let units = unsafe text.withUnsafeBufferPointer { unsafe Array($0) }
            #expect(units == [0x61, 0x00, 0x62])
        }

        @Test func `a literal message keeps text outside ASCII`() {
            #expect(Swift::String(Loader.Message("\u{80} é 🧱").text) == "\u{80} é 🧱")
        }

        @Test func `an empty literal message has empty text`() {
            #expect(Loader.Message("").text.count == 0)
        }

        @Test func `an owned message reads back its text`() throws {
            let message = Loader.Message(try String(ascii: "dlopen failed"))
            let same = `Loader.Message Tests`.same(message.text, try String(ascii: "dlopen failed"))
            #expect(same)
        }
    }
}
