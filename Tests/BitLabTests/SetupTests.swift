import Testing
import BitLab
import CBits

@Suite("Setup smoke tests")
struct SetupTests {
    @Test func fixedWidthTypesAvailable() {
        #expect(UInt8.bitWidth == 8)
        #expect(UInt32.bitWidth == 32)
    }

    @Test func cModuleLoads() {
        // The final contract also rejects a null output pointer.
        #expect(!cbit_set(0, 0, nil))
        #expect(!cbit_add_checked(0, 0, nil))
    }
}
