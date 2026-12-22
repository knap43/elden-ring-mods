/* Hook stubs that apply the offsets (converted from CameraOffset's offset.asm, MASM, to GNU as, Intel syntax). */
	.intel_syntax noprefix
	.text

	.globl SetCameraOffset
SetCameraOffset:
	/* back up registers on the stack */
	push rax
	push rcx
	push rdx
	push r8
	push r9
	push r10
	push r11
	lea rsp, [rsp - 0x60]
	movaps XMMWORD PTR [rsp], xmm0
	movaps XMMWORD PTR [rsp + 0x10], xmm1
	movaps XMMWORD PTR [rsp + 0x20], xmm2
	movaps XMMWORD PTR [rsp + 0x30], xmm3
	movaps XMMWORD PTR [rsp + 0x40], xmm4
	movaps XMMWORD PTR [rsp + 0x50], xmm5

	lea rsp, [rsp - 0x20]		/* shadow space */
	call CalcSpringbackOffset
	lea rsp, [rsp + 0x20]

	movaps xmm0, XMMWORD PTR [rsp]
	movaps xmm1, XMMWORD PTR [rsp + 0x10]
	movaps xmm2, XMMWORD PTR [rsp + 0x20]
	movaps xmm3, XMMWORD PTR [rsp + 0x30]
	movaps xmm4, XMMWORD PTR [rsp + 0x40]
	movaps xmm5, XMMWORD PTR [rsp + 0x50]
	lea rsp, [rsp + 0x60]
	pop r11
	pop r10
	pop r9
	pop r8
	pop rdx
	pop rcx
	pop rax

	push rax
	mov al, BYTE PTR [rip + bLastCollisionHit]
	test al, al
	jne 1f
	addps xmm1, XMMWORD PTR [rip + CameraOffset]
	addps xmm1, XMMWORD PTR [rip + SpringbackOffset]
1:
	pop rax
	ret

	.globl SetCollisionOffset
SetCollisionOffset:
	addps xmm6, XMMWORD PTR [rip + CollisionOffset]
	movaps XMMWORD PTR [rip + LastCollisionEnd], xmm6
	mov BYTE PTR [rip + bLastCollisionHit], 0
	ret

	.globl AdjustCollision
AdjustCollision:
	/* runs only when the collision trace hits this frame */
	mov BYTE PTR [rip + bLastCollisionHit], 1
	movaps XMMWORD PTR [rip + LastCollisionPos], xmm2
	ret

	.globl SetTargetOffset
SetTargetOffset:
	addps xmm9, XMMWORD PTR [rip + TargetBaseOffset]
	addps xmm9, XMMWORD PTR [rip + TargetOffset]
	ret

	.globl GetTargetViewOffset
GetTargetViewOffset:
	mulss xmm13, DWORD PTR [rip + TargetAimAreaMul]
	movss DWORD PTR [rip + TargetViewMaxOffset], xmm13
	movaps XMMWORD PTR [rip + TargetViewOffset], xmm6
	ret

	.globl TargetViewYOffset
TargetViewYOffset:
	mulss xmm13, DWORD PTR [rip + TargetViewOffsetMul]
	ret
