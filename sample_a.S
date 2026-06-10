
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

//trigger setup
mov.w	fp, #0x0
movt	fp, #0x4800
mov.w	sl, #4096
mov.w	ip, #0
movt	ip, #4096
mov.w	r8, #0
ldr.w	r9, =0x7FFFFFFF

//trigger
isb	sy
dsb	sy
str.w	sl, [fp, #24]
dsb	sy
ldr     r8, [r0, #28]           


// Target Assembly

mov.w r8, r8
mov.w r8, r8
mov.w r8, r8
mov.w r8, r8
mov.w r8, r8

mov.w r8, r8
mov.w r8, r8
mov.w r8, r8
mov.w r8, r8
mov.w r8, r8

// === Instructions ===
    sdiv.w r8, r1, r7
// ===========================
    
mov.w r8, r8
mov.w r8, r8
mov.w r8, r8
mov.w r8, r8
mov.w r8, r8

mov.w r8, r8
mov.w r8, r8
mov.w r8, r8
mov.w r8, r8        
mov.w r8, r8

isb	sy
dsb	sy
str.w	ip, [fp, #24]
dsb	sy

ldr.w r9, =0xE0001004 
ldr r9, [r9] // r9 = DWT->CYCCNT 
mov r0, r9 // return value -> r0

ldmia.w	sp!, {r1,r2,r3,r4,r5,r6,r7,r8,r9, sl, fp, pc}

