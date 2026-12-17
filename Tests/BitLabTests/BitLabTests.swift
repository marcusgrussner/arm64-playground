import Testing
import BitLab
import CBits

@Suite("Week 01 exercise contracts")
struct BitLabTests {
    @Test func setClearAndQuery() throws {
        let set = try BitLab.setBit(0b0010_0000, at: 0)
        #expect(set == 0b0010_0001)
        let high = try BitLab.setBit(0, at: 7)
        #expect(high == 0x80)
        let cleared = try BitLab.clearBit(0xFF, at: 7)
        #expect(cleared == 0x7F)
        let present = try BitLab.isBitSet(set, at: 5)
        #expect(present)
        let absent = try BitLab.isBitSet(set, at: 6)
        #expect(!absent)
    }

    @Test(arguments: [-1, 8, 100])
    func rejectsInvalidIndices(index: Int) {
        #expect(throws: BitLabError.invalidBitIndex) {
            try BitLab.setBit(0, at: index)
        }
        #expect(throws: BitLabError.invalidBitIndex) {
            try BitLab.clearBit(0, at: index)
        }
        #expect(throws: BitLabError.invalidBitIndex) {
            try BitLab.isBitSet(0, at: index)
        }
    }

    @Test func checkedAddition() throws {
        let normal = try BitLab.checkedAdd(127, 1)
        #expect(normal == 128)
        let maximum = try BitLab.checkedAdd(255, 0)
        #expect(maximum == 255)
        #expect(throws: BitLabError.overflow) {
            try BitLab.checkedAdd(255, 1)
        }
    }

    @Test func wrappingAddition() throws {
        let wrapped = try BitLab.wrappingAdd(255, 1)
        #expect(wrapped == 0)
        let normal = try BitLab.wrappingAdd(2, 3)
        #expect(normal == 5)
    }

    @Test func serializeBigEndian() throws {
        let bytes = try BitLab.bigEndianBytes(0x0123_4567)
        #expect(bytes == [0x01, 0x23, 0x45, 0x67])
    }

    @Test func cSetAndCheckedAddition() {
        var output: UInt8 = 99
        #expect(cbit_set(0, 7, &output))
        #expect(output == 128)
        output = 99
        #expect(!cbit_set(0, 8, &output))
        #expect(output == 99)
        #expect(cbit_add_checked(100, 20, &output))
        #expect(output == 120)
        #expect(!cbit_add_checked(255, 1, &output))
        #expect(output == 120)
    }
}
