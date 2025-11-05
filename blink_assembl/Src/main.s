.syntax unified
.cpu cortex-m4
.fpu softvfp
.thumb

.equ 	PERIPHERAL_BASE,	( 0x40000000 )

.equ	RCC_BASE,			( PERIPHERAL_BASE + 0x23800 )
.equ	RCC_AHB1ENR,		( RCC_BASE  + 0x30 )

.equ	GPIO_BASE, 			( PERIPHERAL_BASE + 0x20000 )
.equ	GPIOD_BASE,			( GPIO_BASE + 0x0C00)

.equ	GPIODEN,			( 1 << 3 )
.equ 	GPIOD_MODER,		( GPIOD_BASE + 0x00 )

.equ 	GPIOD_BSRR,			( GPIOD_BASE + 0x18 )
.equ 	GPIOD_ODR, 			( GPIOD_BASE + 0x14 )

.equ 	GPIOD_12_MASK,		( 0b11 << 24 )
.equ 	GPIOD_12_OUTPUT,	( 0b01 << 24 )

.equ 	DELAY_1_SECONDS,	( 5000000 )


.global main
main:

	@enable clock to gpiod
	ldr		r0, =RCC_AHB1ENR
	ldr 	r1, [r0]
	orr 	r1, GPIODEN
	str 	r1, [r0]

	@init gpio as output
	ldr 	r0, =GPIOD_MODER
	ldr 	r1, [r0]
	and 	r1, ~GPIOD_12_MASK
	orr 	r1, GPIOD_12_OUTPUT
	str 	r1, [r0]

loop:

	ldr		r0, =GPIOD_BSRR
	ldr 	r1, [r0]
	orr		r1, 1 << 12
	str		r1, [r0]

	ldr		r0, =DELAY_5_SECONDS
	bl 		delay

	ldr		r0, =GPIOD_BSRR
	ldr 	r1, [r0]
	orr		r1, 1 << 28
	str		r1, [r0]

	ldr		r0, =DELAY_5_SECONDS
	bl 		delay

	b	loop

delay:
delay_loop:
	subs 	r0, #1
	bne		delay_loop
	bx 		lr



