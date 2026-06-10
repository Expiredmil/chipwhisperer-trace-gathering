
.syntax unified
.cpu cortex-m4

.align 4
.global sample_a
.type sample_a, %function
sample_a:
stmdb	sp!, {r1,r2,r3,r4,r5,r6,r7,r8,r9, sl, fp, lr}
//register setup
ldr     r1, [r0]
ldr     r2, [r0, #4]
ldr     r3, [r0, #8]
ldr     r4, [r0, #12]
ldr     r5, [r0, #16]
ldr     r6, [r0, #20]
ldr     r7, [r0, #24]
// r8 loaded after trigger (preamble clobbers it with 0)

// === Reset DWT->CYCCNT ===
movs    r8, #0
ldr.w   r9, =0xE0001004
str     r8, [r9]                 // CYCCNT = 0

// Trigger setup
mov.w	fp, #0x0
movt	fp, #0x4800
mov.w	sl, #4096
mov.w	ip, #0
movt	ip, #4096
mov.w	r8, #0
ldr.w	r9, =0x7FFFFFFF

// Trigger
isb	sy
dsb	sy
str.w	sl, [fp, #24]
dsb	sy
ldr     r8, [r0, #28]           

// Target Assembly

mov.w r7, r7
mov.w r7, r7
mov.w r7, r7
mov.w r7, r7
mov.w r7, r7

mov.w r7, r7
mov.w r7, r7
mov.w r7, r7
mov.w r7, r7
mov.w r7, r7

// === Instructions ===
    and.w r8, r5, r6
    eor.w r8, r2, r1
    ror.w r8, r5, r1
    orr.w r8, r1, r6
    lsl.w r8, r2, r5
    str.w r4, [r0, #24]
    eor.w r8, r6, r2
    lsr.w r8, r4, r1
    lsr.w r8, r1, r4
    asr.w r8, r3, r1
    eor.w r8, r5, r4
// ===========================
    
mov.w r7, r7
mov.w r7, r7
mov.w r7, r7
mov.w r7, r7
mov.w r7, r7

mov.w r7, r7
mov.w r7, r7
mov.w r7, r7
mov.w r7, r7
mov.w r7, r7

# Trigger low
isb	sy
dsb	sy
str.w	ip, [fp, #24]
dsb	sy

# Read DWT->CYCCNT and return in r0
ldr.w r9, =0xE0001004 
ldr r9, [r9] // r9 = DWT->CYCCNT 
mov r0, r9 // return value -> r0

ldmia.w	sp!, {r1,r2,r3,r4,r5,r6,r7,r8,r9, sl, fp, pc}

