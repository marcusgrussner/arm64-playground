# Initial diagnostic — M01

Time box: 25–30 minutes. Work without documentation, a compiler, or AI. Briefly explain your reasoning, give a confidence score (0–3) and explicitly say when something is unknown. This is a diagnostic baseline, not an approval exam.

1. **Integer representation:** Interpret the fixed-width bit pattern 1111 1110 as both an unsigned 8-bit integer and a signed two's-complement 8-bit integer. Why can the same bits have different meanings?
2. **Assembly:** Given this simplified AArch64 function, and the assumption that W0 = 7 and W1 = 5 on entry, what is the value in W0 immediately before RET? What roles do registers and the stack serve across function calls?
   ```asm
   add w0, w0, w1
   ret
   ```
3. **Algorithmic cost:** For a sorted array of one million distinct elements, compare the approximate worst-case number of element comparisons for linear search and binary search. State your assumptions and what Big-O does not tell you about observed runtime.
4. **ARC:** A view model stores a closure that captures the view model strongly. Explain when a retain cycle exists and how you would verify that the object is released.
5. **Concurrency:** Two asynchronous operations perform read-modify-write on a shared counter. Explain why the final value might be wrong, and identify two ways to preserve the invariant.
6. **Performance:** In a synthetic Instruments trace, a main-thread call occupies 200 ms during a button interaction. What can you conclude, what remains unknown, and what would you measure next?
7. **Architecture:** Two Swift packages import each other to share domain models. Explain a reasonable boundary change and the trade-off.

Record the answers privately or in the learning conversation; publishing the answers is optional. Repeat these exercises at the end of the program to compare reasoning, not just recall. The M01 assessment will use new practical examples.
