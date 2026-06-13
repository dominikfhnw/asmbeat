BITS 32
org 0x10000

[section .rodata align=1]
SNDCARD: db '/dev/snd/pcmC0D0p'

[section .text]
%assign OFF `D\r`	; dominikr / Desire
dd `\x7fELF`, 1, OFF, $$+OFF, 0x60002, _start, _start, 4

_start:
mov	al, 5
inc	ecx
mov	ebx, SNDCARD
dec	edi
test	eax, 0x10020
int	0x80
xchg	ebx, eax

_sethw:
sub	esp, eax
mov	edx, esp
mov	byte  [edx+4], 8
mov	byte  [edx+36], 4
mov	dword [edx+68], edi
mov	cl, 66
lea	edx, [edx+4*ecx]
mov	dword [edx+0], edi
mov	dword [edx+12], edi
mov	byte  [edx+24], 2
mov	dword [edx+36], 48000
mov	dword [edx+48], edi
mov	byte  [edx+57], 4
mov	dword [edx+60], edi
mov	dword [edx+72], edi
mov	byte  [edx+84], 2
mov	dword [edx+96], edi
mov	dword [edx+108], edi
mov	dword [edx+120], edi

_hwparams:
mov	ecx, 3260825873
mov	edx, esp
lea	eax, [esi + 54]
int	0x80

_prepare:
mov	ecx, 16704
mov	al, 54
int	0x80

_loop:
xor	ecx, ecx
mov	ch, 0x80
mov	edi, esp

_noise:
%define T ebp
inc	T
%include BEAT
stosb
loop	_noise

_write:
mov	ecx, esp
xor	edx, edx
mov	dh, 0x80
push	4
pop	eax
int	0x80
jmp	_loop
