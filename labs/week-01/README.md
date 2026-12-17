# Week 01 — Binary representation and integer arithmetic

**Time:** 7 hours. **Primary goal:** explain, implement, and test fixed-width integer behavior in Swift and C without relying on undefined behavior or host byte layout.

## Schedule

| Session | Time | Task |
| --- | ---: | --- |
| 1 | 1h | Initial diagnostic (25–30 min), then positional binary and hexadecimal |
| 2 | 1h | Two's complement, representable ranges, bitwise operators and overflow |
| 3 | 1h | Implement Swift set, clear and query bit contracts |
| 4 | 1h | Implement checked/wrapping addition and big-endian serialization; begin C equivalents |
| 5 | 1h | Run and extend boundary tests; record behavior and differences |
| 6 | 2h | Complete C equivalents, compare behavior, read algorithmic cost examples, produce experiment report |

## Study prompts

- How does a bit pattern acquire a numeric interpretation from its type?
- How do the representable ranges of signed and unsigned fixed-width integers differ?
- What is the difference between integer overflow, wraparound and invalid access? How do Swift and C express their contracts?
- How does the significance of a byte differ from its location in memory?
- What does asymptotic complexity establish, and what still requires measurement?

## Lab 1A — Bit masks

Implement `setBit`, `clearBit` and `isBitSet` using bitwise operations, with explicit input validation. Write a table of at least five representative cases that includes indices 0 and 7 and invalid inputs. Predict outputs before executing the tests. Add at least two tests beyond the provided examples.

## Lab 1B — Arithmetic and byte order

Implement `checkedAdd`, `wrappingAdd`, and `bigEndianBytes`. State each function's overflow or byte order policy. Test zero, maximum values, and at least one overflowing input. Compare expected and observed outputs. Treat the serialization format as a protocol contract, not a consequence of host endianness.

## Lab 1C — C interoperability

Implement the C functions declared in `CBits.h`. Preserve the output pointer on invalid input or overflow. Explain C integer promotions for small unsigned operands and the difference between overflow policies in both languages. Never deliberately evaluate signed overflow, invalid shifts, or invalid pointers. Compare equivalent Swift/C cases using tests.

## Lab 1D — Complexity baseline

Given sorted inputs, first reason about linear and binary search comparison counts for N = 16, 1,024 and 1,000,000. Record assumptions, then write a tiny comparison-count experiment if time permits. Do not treat comparison counts as latency measurements. Week 04 will revisit this with benchmarks.

## References

- [The Swift Programming Language — Advanced Operators](https://docs.swift.org/latest/documentation/the-swift-programming-language/advancedoperators/): bitwise and overflow operators. Read selectively, after the diagnostic.
- Computer Systems: A Programmer's Perspective, Chapter 2, "Representing and Manipulating Information" (optional textbook; see the [curriculum](https://github.com/marcusgrussner/engineering-roadmap/blob/main/docs/curriculum.md) for the bibliography).
- [CS:APP supplemental material](https://csapp.cs.cmu.edu/2e/waside.html): selected integer-representation notes; this page complements an older, x86-oriented edition. Use the material for general concepts, not as an ARM64 instruction reference.

## Completion checklist

- [ ] Initial diagnostic completed; confidence recorded.
- [ ] Environment and versions recorded (without private machine identifiers).
- [ ] All provided exercise tests pass; additional boundary tests included.
- [ ] Swift and C differences explained using observed results and language contracts.
- [ ] Experiment report contains inputs, expected and observed outputs, commands, limitations, and next question.
- [ ] Progress tracker updated only after the evidence is available.

Do not change tests merely to make an incorrect implementation pass. If requirements are intentionally refined (e.g., remove throws from a non-throwing operation), document the API decision and adjust tests without weakening behavior coverage.
