; =====================================================================
; Custom Assembly Test Program for ARM Single-Cycle CPU
; Covers: ADD, SUB, SUBS, AND, ORR, LDR, STR, B, BEQ, BNE
; Features: Array initialization in DMEM, backward loop sum, forward branch
; =====================================================================
MAIN:
    SUB  R0, R15, R15       ; R0 = (PC+8) - (PC+8) = 0
    ADD  R1, R0, #4         ; R1 = 4 (word step = 4 bytes)

    ; Initialize array A[0..3] = {3, 5, 7, 9} at DMEM[64..76]
    ADD  R2, R0, #3         ; R2 = 3
    STR  R2, [R0, #64]      ; DMEM[64] = 3
    ADD  R2, R2, #2         ; R2 = 5
    STR  R2, [R0, #68]      ; DMEM[68] = 5
    ADD  R2, R2, #2         ; R2 = 7
    STR  R2, [R0, #72]      ; DMEM[72] = 7
    ADD  R2, R2, #2         ; R2 = 9
    STR  R2, [R0, #76]      ; DMEM[76] = 9

    ; Setup loop to sum array elements
    ADD  R3, R0, #64        ; R3 = 64 (array pointer)
    ADD  R4, R0, #4         ; R4 = 4  (loop counter)
    ADD  R5, R0, #0         ; R5 = 0  (sum = 0)

LOOP:
    LDR  R6, [R3, #0]       ; R6 = DMEM[ptr]
    ADD  R5, R5, R6         ; sum += A[i]
    ADD  R3, R3, R1         ; ptr += 4
    SUBS R4, R4, #1         ; counter -= 1, update Z flag
    BNE  LOOP               ; if counter /= 0, branch back to LOOP

    ; Bitwise logic & conditional branch verification (R5 = 24)
    AND  R7, R5, #15        ; R7 = 24 & 15 = 8
    ORR  R7, R7, #4         ; R7 = 8 | 4 = 12
    SUBS R8, R5, #24        ; R8 = 24 - 24 = 0 (Z = 1)
    BEQ  DONE               ; Branch taken: skip trap instruction
    ADD  R7, R0, #0         ; Trap instruction (MUST BE SKIPPED)

DONE:
    STR  R5, [R0, #84]      ; DMEM[84] = 24 (array sum)
    STR  R7, [R0, #88]      ; DMEM[88] = 12 (final verified result)

END:
    B    END                ; Infinite loop
