	.file	"sum.c"
	.text
	.globl	sumplus
	.def	sumplus;	.scl	2;	.type	32;	.endef
	.seh_proc	sumplus
sumplus:
	.seh_endprologue
	addl	%edx, %ecx
	movl	%ecx, (%r8)
	ret
	.seh_endproc
	.section .rdata,"dr"
.LC0:
	.ascii "%ld + %ld ---> %ld\12\0"
	.text
	.globl	main
	.def	main;	.scl	2;	.type	32;	.endef
	.seh_proc	main
main:
	pushq	%rsi
	.seh_pushreg	%rsi
	pushq	%rbx
	.seh_pushreg	%rbx
	subq	$56, %rsp
	.seh_stackalloc	56
	.seh_endprologue
	movq	%rdx, %rsi
	call	__main
	movq	8(%rsi), %rcx
	call	atoi
	movl	%eax, %ebx
	movq	8(%rsi), %rcx
	call	atoi
	movl	%eax, %esi
	leaq	44(%rsp), %r8
	movl	%eax, %edx
	movl	%ebx, %ecx
	call	sumplus
	movl	44(%rsp), %r9d
	movl	%esi, %r8d
	movl	%ebx, %edx
	leaq	.LC0(%rip), %rcx
	call	printf
	movl	$0, %eax
	addq	$56, %rsp
	popq	%rbx
	popq	%rsi
	ret
	.seh_endproc
	.def	__main;	.scl	2;	.type	32;	.endef
	.ident	"GCC: (Rev2, Built by MSYS2 project) 14.2.0"
	.def	atoi;	.scl	2;	.type	32;	.endef
	.def	printf;	.scl	2;	.type	32;	.endef
