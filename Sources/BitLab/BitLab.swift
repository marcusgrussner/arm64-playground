public enum BitLabError: Error, Equatable, Sendable {
    case invalidBitIndex
    case overflow
    case notImplemented
}

public enum BitLab {
    /// Set the bit at index 0...7 (LSB = 0). Reject any other index.
    public static func setBit(_ value: UInt8, at index: Int) throws -> UInt8 {
        // TODO: Implement and validate the index before shifting.
        throw BitLabError.notImplemented
    }

    /// Clear the bit at index 0...7 (LSB = 0). Reject any other index.
    public static func clearBit(_ value: UInt8, at index: Int) throws -> UInt8 {
        // TODO: Implement.
        throw BitLabError.notImplemented
    }

    /// Return whether the bit at index 0...7 is set. Reject any other index.
    public static func isBitSet(_ value: UInt8, at index: Int) throws -> Bool {
        // TODO: Implement.
        throw BitLabError.notImplemented
    }

    /// Return the sum if representable as UInt8; otherwise throw overflow.
    public static func checkedAdd(_ lhs: UInt8, _ rhs: UInt8) throws -> UInt8 {
        // TODO: Implement without relying on trapping arithmetic.
        throw BitLabError.notImplemented
    }

    /// Add modulo 256. This function must not trap for any UInt8 inputs.
    public static func wrappingAdd(_ lhs: UInt8, _ rhs: UInt8) throws -> UInt8 {
        // TODO: Implement. The throwing signature is a starter-only scaffold;
        // consider making the final API non-throwing and updating tests.
        throw BitLabError.notImplemented
    }

    /// Return exactly four bytes in big-endian order, independent of host layout.
    public static func bigEndianBytes(_ value: UInt32) throws -> [UInt8] {
        // TODO: Implement without assuming the host byte order.
        throw BitLabError.notImplemented
    }
}
