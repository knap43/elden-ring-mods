/* Hook stubs that read game state (converted from CameraOffset's data.asm, MASM, to GNU as, Intel syntax). */
	.intel_syntax noprefix
	.text

	.globl GetCameraData
GetCameraData:
	mov QWORD PTR [rip + CamBaseAddr], rsi

	/* back up volatile registers: we are hooked into the middle of a function */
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

	lea rsp, [rsp - 0x20]		/* shadow space for the calls */
	call ReadCameraData
	call CalcCameraOffset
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
	ret

	.globl GetCameraSettings
GetCameraSettings:
	mov QWORD PTR [rip + CamSettingsPtr], rax
	ret

	.globl GetFrametime
GetFrametime:
	movss DWORD PTR [rip + Frametime], xmm1
	ret

	.globl GetInteractState
GetInteractState:
	push rcx
	lea rcx, [rsp + 16]
	push rax
	mov rax, QWORD PTR [rcx + 0x4D0]
	mov QWORD PTR [rip + InteractPtr], rax
	pop rax
	pop rcx
	ret

	.globl SetCrit
SetCrit:
	mov WORD PTR [rip + CritAnimElapsed], 0
	ret
