#ifndef CBITS_H
#define CBITS_H

#include <stdbool.h>
#include <stdint.h>

/// Set bit index 0...7; return false without modifying *result for invalid
/// input (including a null result pointer).
bool cbit_set(uint8_t value, uint8_t bit_index, uint8_t *result);

/// Checked UInt8 addition. Return false for overflow or a null result pointer;
/// do not modify *result on failure.
bool cbit_add_checked(uint8_t lhs, uint8_t rhs, uint8_t *result);

#endif
