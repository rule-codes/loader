import String
import String_Standard_Library_Integration
import Testing

@testable import Loader

enum `Loader.Message Copy Tests` {}

extension `Loader.Message Copy Tests` {
    @Suite struct `What a message and a handle hand back` {

        @Test
        func `a message copied from a view reads back the text it viewed`() throws {
            let original = try String(ascii: "symbol not found")
            let message = unsafe Loader.Message(copying: original.view)
            let same = `Loader.Message Tests`.same(message.text, original)
            #expect(same)
        }

        @Test
        func `a message outlives the text it was copied from, empty or not ASCII`() {
            func message(_ text: Swift::String) -> Loader.Message {
                let original = String(text)
                return unsafe Loader.Message(copying: original.view)
            }
            #expect(message("").text.count == 0)
            #expect(Swift::String(message("é 🧱: undefined symbol").text) == "é 🧱: undefined symbol")
        }

        @Test
        func `a handle gives back the address it was made from`() {
            var value = 0
            withUnsafeMutablePointer(to: &value) { pointer in
                let raw = UnsafeMutableRawPointer(pointer)
                let handle = unsafe Loader.Library.Handle(rawValue: raw)
                #expect(unsafe handle.address == raw)
            }
        }

        @Test
        func `the swift testing section carries the names the linkers use`() {
            let tests = Loader.Section.Name.swift.tests
            #expect(tests.machO?.segment.description == "__DATA_CONST")
            #expect(tests.machO?.section.description == "__swift5_tests")
            #expect(tests.elf?.description == "swift5_tests")
        }
    }
}
