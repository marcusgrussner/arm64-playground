# ARM64 Playground

Module M01 of the [Apple Platform Engineering Academy](https://github.com/marcusgrussner/engineering-roadmap). A hands-on investigation of the relationship between Swift/C source code, machine instructions, memory behavior, and algorithmic cost on Apple silicon.

**Status:** Week 01 started; exercise implementations intentionally unfinished. No performance results are claimed yet.

## Learning path

| Week | Focus | Deliverable |
| --- | --- | --- |
| 01 | Integer representation, bitwise operations, overflow, byte order, complexity | Swift/C bit manipulation functions and edge-case tests |
| 02 | ARM64 instructions, registers, calls, stack and alignment | Annotated compiler output and LLDB observations |
| 03 | Memory hierarchy, locality and layout | Reproducible access-pattern benchmarks |
| 04 | Data structures and algorithms | Binary heap, invariant tests, benchmark and module assessment |

## Start here

1. Complete the [initial diagnostic](docs/diagnostic.md) without consulting reference material.
2. Read [Week 01: Binary representation and integer arithmetic](labs/week-01/README.md).
3. Capture the local toolchain using `bash scripts/environment.sh`. Review output before publishing.
4. Implement the intentionally unfinished functions in `Sources/BitLab/` and `Sources/CBits/`. Use the tests as behavior specifications.
5. Record hypotheses, outputs, limitations and conclusions in an experiment note using [the template](docs/experiment-template.md).

## Reproduce

Requirements: macOS on Apple silicon, Swift 6-compatible toolchain, and Xcode Command Line Tools. Other environments are not validated.

```sh
swift --version
clang --version
swift build
swift test --filter SetupTests
swift test
```

The setup tests should pass. The full exercise suite is expected to fail until the student completes the TODOs; this is deliberate. Do not claim a passing module until tests and assessment are completed.

[Starter validation record](docs/starter-validation.md): compilation and setup smoke tests were verified; the exercise suite is intentionally red.

No external dependencies are required. Keep generated build artifacts, secrets, employer data, and machine identifiers out of Git. A license will be chosen before accepting external contributions or granting reuse permissions.
