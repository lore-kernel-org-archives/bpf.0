Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797242907;
	b=2lvMks2Jeev9+2gZzqduj+wu/Luer16Ppb2R5VONkzx+E7pgR+nyf8Gv4143Ks89O41p
	 HfV2NdfCfXykl+AoKJ4EyUkz9oLcHK/GAG6jKmEA0nVw3TQfaPyiww/f5r0EyCsJgK/ai
	 HBvO5EC446OW7SUggueDnP3xHzFByyRFreKHU7p9grFQ6w+3OBOv7Shsc21zdyuS6GkbA
	 qc0z7x5+yggv56EOlUDPNA9DafDZsiX1l5jNq3fc3opDD9p6dlxcfNi6WQ1OeZ8j+ndB5
	 q13BsU4EjWheZHvWkaeSobfMAos0eSPX7pURG4mfF9+0eudVGPDpIkZ93bm8dJ2YRtg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797242907;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=bhRdHRqdGQZGAbfL+W2Fp2/uvwNdrC9s80KTokdHdAc=;
	b=OKwiJjWo23pbc2yJgEaxUg5iiVaSzpHhF+Ot2qq1Rv3oSJXve7FAI0aMYnt4t8GkaHpK
	 z8VLACcpvo9P2e0r9IcZA3aku/KIC0qoZnpl5H6+X3vQkTSu7qpVvdUDuH2t+ZqiDu5mQ
	 VBcBa1yTRIlywn5bQvkGjL4lAR97+mFLk0/FlmTeh/7Ivs7svYpGqb2YJBQkLnk+rp0Du
	 Wk+iCvFIkDDwRcsFL6xKuzLtruwuJrkr9/FNFZE1Rp3OMWJ3qpWxtA8Xa/b1emYAATgRt
	 2YWx/XjbvHSRnmpwWZJLZmZHOKn12i+U4TjrWypI4p3cBluXiF/66FMnI+UU+mufWLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X6yB7oCF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B68B3606A31D
	for <bpf@vger.kernel.org>; Mon, 14 Dec 2026 10:08:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X6yB7oCF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 36B2E1F00936;
	Mon, 14 Dec 2026 10:08:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797242907;
	bh=bhRdHRqdGQZGAbfL+W2Fp2/uvwNdrC9s80KTokdHdAc=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=X6yB7oCFs3xVRZbagcOGmy3t6kbr8hNGM4DVRCW7dQ7hCXTb0I+O+Qi99ZcxrWE9R
	 gcPyJIpUuwWd3IMUqK0HRgECeY5BmrDUcbfr6eag3PXWx2VzVAO7pEa4DzevFgwfqI
	 3gmrVtulgl+gB8nS0Z/4M5DpTtGj0Y015vd5bR/cfDxHF/yQ3QDdWmaISDKFlqM/sY
	 GKkERz9pOh8ZaJHwPMD/1a8we4s2Xv47VXU24ROjsg2wstavca4e9B2H4zwjkq00jD
	 oiR0N9UbEjQjiG7B9enO2bSvsKk4SYnRSgadnIZ+1tNwwKjy3dztCFQAyxnSqsI/p7
	 0mNJn9F2pD9aw==
Message-ID: <sashiko-outbox-268265@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [REGRESSION] bpf: SCEV loop widening rejects packet access
 through pkt_ptr + loop counter
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?QXVyw6lsaWVuIERlcm9pZGU=?= <aurelien.deroide@exoscale.ch>, bpf@vger.kernel.org
In-Reply-To: <20261214100104.4015511-1-aurelien.deroide@exoscale.ch>
References: <20261214100104.4015511-1-aurelien.deroide@exoscale.ch>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Mon, 14 Dec 2026 10:08:26 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] bpf: missing Signed-off-by trailer in commit message
- [Medium] selftests/bpf: failing widen_counter_added_to_pkt_pointer()
  test without fix
--

commit 19b9d31aca25c78ee4424e29d3d9d3934b12134a
Author: Aur=C3=A9lien Deroide <aurelien.deroide@exoscale.ch>

> bpf: SCEV loop widening rejects packet access through pkt_ptr + loop coun=
ter
>
> Hi,
>
> Since v7.4-rc1 the verifier rejects XDP programs that v7.3 accepts. This
> happens when a loop adds its counter to a packet pointer that was
> checked against data_end before the loop. This is the shape of the
> memcpy()/memset()/memmove() loops that aya-ebpf provides for Rust BPF
> programs, so copies within a packet using these fail to load:
>
>   invalid access to packet, off=3D70 size=3D1, R4(id=3D1,off=3D70,r=3D0)
>   R4 min value is outside of the allowed memory range
>
> We hit this in CI, where we load an XDP program written in Rust with
> aya, as root, on upstream kernels. The program loads on v7.3, and
> is rejected from v7.4-rc1 to v7.4-rc6. The program also loads correctly
> on bpf-next.
>
> Minimal reproducer
> =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
>
> This is the loop of aya-ebpf's memcpy(), 'for i in 0..n { *dest.add(i)
> =3D *src.add(i) }', for a 6-byte copy from pkt+70 to pkt+0:
>
>   0: r2 =3D *(u32 *)(r1 + 0)       ; xdp->data
>   1: r3 =3D *(u32 *)(r1 + 4)       ; xdp->data_end
>   2: r4 =3D r2
>   3: r4 +=3D 76
>   4: if r4 > r3 goto 16          ; 76 bytes are in the packet
>   5: r1 =3D r2                     ; dst =3D pkt + 0
>   6: r2 +=3D 70                    ; src =3D pkt + 70
>   7: r3 =3D 0                      ; i =3D 0
>   8: r4 =3D r2                     ; loop head
>   9: r4 +=3D r3                    ; src + i
>  10: r5 =3D *(u8 *)(r4 + 0)        ; reads pkt[70..75]
>  11: r4 =3D r1
>  12: r4 +=3D r3                    ; dst + i
>  13: *(u8 *)(r4 + 0) =3D r5        ; writes pkt[0..5]
>  14: r3 +=3D 1
>  15: if r3 < 6 goto 8
>  16: r0 =3D 0
>  17: exit
>
> Every access is within the 76 bytes checked at insn 4. The same
> program is below as a selftest for verifier_scev.c.
>
> As a control program, the same 6-byte copy written with incrementing
> pointers instead of a counter added to them still loads on v7.4-rc6.
> Insns 0-7 are the same as above, except that insn 4 jumps to the end of
> this shorter program:
>
>   8: r5 =3D *(u8 *)(r2 + 0)        ; loop head
>   9: *(u8 *)(r1 + 0) =3D r5
>  10: r2 +=3D 1                     ; src++
>  11: r1 +=3D 1                     ; dst++
>  12: r3 +=3D 1
>  13: if r3 < 6 goto 8
>
> This loop is widened too, but the widened registers are the packet
> pointers themselves, and they keep their range. With log_level 2:
>
>   loop header at 8, widening r2 to 70..75 step 1
>   8: ... R2=3Dpkt(id=3D2,r=3D76,smin=3Dumin=3Dsmin32=3Dumin32=3D70,smax=
=3Dumax=3Dsmax32=3Dumax32=3D75,...)
>
> r2 has the same offsets 70..75 as r4 at insn 10 of the reproducer, with
> r=3D76 instead of r=3D0. What breaks is a widened scalar added to a packet
> pointer that does not change in the loop.
>
> Results (x86_64, tinyconfig + BPF_SYSCALL/NET/BPF_JIT_ALWAYS_ON, qemu):
>
>   kernel                         reproducer   reproducer      control
>                                  as root      no CAP_PERFMON  as root
>   -----------------------------  -----------  --------------  -------
>   v7.3                           loads        loads           loads
>   1501b536818b (parent)          loads        loads           loads
>   6ccf49f79327 (first bad)       REJECTED     loads           loads
>   v7.4-rc6                       REJECTED     loads           loads
>   bpf-next b44c1fbc3808          loads        loads           loads
>
> Without CAP_PERFMON (CAP_BPF + CAP_NET_ADMIN only),
> bpf_compute_loop_iters() returns early (!allow_uninit_stack) and the
> loop is not widened. bpf-next deletes scalar evolution in
> 0b1c6041e9f1.
>
> Verifier log on v7.4-rc6 (log_level 1, without the "Verification
> failed" explanation that follows the error):
>
>   0: R1=3Dctx() R10=3Dfp0
>   0: (61) r2 =3D *(u32 *)(r1 +0)    ; R1=3Dctx() R2=3Dpkt(r=3D0)
>   1: (61) r3 =3D *(u32 *)(r1 +4)    ; R1=3Dctx() R3=3Dpkt_end()
>   2: (bf) r4 =3D r2                 ; R2=3Dpkt(r=3D0) R4=3Dpkt(r=3D0)
>   3: (07) r4 +=3D 76                ; R4=3Dpkt(r=3D0,imm=3D76)
>   4: (2d) if r4 > r3 goto pc+11   ; R3=3Dpkt_end() R4=3Dpkt(r=3D76,imm=3D=
76)
>   5: (bf) r1 =3D r2                 ; R1=3Dpkt(r=3D76) R2=3Dpkt(r=3D76)
>   6: (07) r2 +=3D 70                ; R2=3Dpkt(r=3D76,imm=3D70)
>   7: (b7) r3 =3D 0                  ; R3=3Dscalar(smin=3Dsmin32=3D0,smax=
=3Dumax=3Dsmax32=3Dumax32=3D5,var_off=3D(0x0; 0x7)) loop_stack=3D8
>   8: (bf) r4 =3D r2                 ; R2=3Dpkt(r=3D76,imm=3D70) R4=3Dpkt(=
r=3D76,imm=3D70) loop_stack=3D8
>   9: (0f) r4 +=3D r3                ; R3=3Dscalar(smin=3Dsmin32=3D0,smax=
=3Dumax=3Dsmax32=3Dumax32=3D5,var_off=3D(0x0; 0x7)) R4=3Dpkt(id=3D1,r=3D0,s=
min=3Dumin=3Dsmin32=3Dumin32=3D70,smax=3Dumax=3Dsmax32=3Dumax32=3D75,var_of=
f=3D(0x40; 0xf)) loop_stack=3D8
>   10: (71) r5 =3D *(u8 *)(r4 +0)
>   invalid access to packet, off=3D70 size=3D1, R4(id=3D1,off=3D70,r=3D0)
>   R4 min value is outside of the allowed memory range
>   ...
>   processed 11 insns (limit 1000000) max_states_per_insn 1 total_states 2=
 peak_states 2 mark_read 0
>
> With log_level 2, the verifier logs the widening at the loop head:
>
>   scev at header 8:
>     r3=3D(+ r3 1) / (linear r3 1)
>   ...
>   loop header at 8, header_count is 6
>   ...
>   loop header at 8, widening r3 to 0..5 step 1
>   8: R3=3Dscalar(smin=3Dsmin32=3D0,smax=3Dumax=3Dsmax32=3Dumax32=3D5,var_=
off=3D(0x0; 0x7)) loop_stack=3D8
>
> Analysis
> =3D=3D=3D=3D=3D=3D=3D=3D
>
> The first bad commit seems to be 6ccf49f79327 ("bpf: Use SCEV to widen
> bounded loops").
>
> Without widening, r3 is a constant in each iteration (0, 1, ..., 5).
> 'r4 +=3D r3' at insn 9 then adds a known value, and r4 keeps r=3D76.
>
> With 6ccf49f79327, the loop at insn 8 is widened and r3 becomes [0, 5].
> 'r4 +=3D r3' now adds an unknown value to a packet pointer, and
> adjust_ptr_min_max_vals() clears the range for that case (the "Clear
> range for unknown addends" branch). The range of r2 (76) would still
> cover the access: umax 75 + size 1 <=3D 76. But the pointer that results
> from the addition has r=3D0.
>
> 088a5477a9bd ("bpf: Avoid widening registers that hinder exact
> stack-slot tracking") keeps the loop from widening when a widened
> register is the base of a stack access. Nothing does the same for a
> register that is added to a packet pointer. 88e2c896d859 ("bpf: Keep the
> valid bytes of a packet pointer in scalar evolution") handles the case
> where the packet pointer is directly incremented (ie the control case),
> but not when it's a scalar that is incremented and then added to the
> packet pointer.
>
> bpf-next deletes scalar evolution and loads the reproducer, but v7.4
> will ship with 6ccf49f79327. Is a fix for 7.4 possible, or should
> programs work around it until 7.5?
>
> #regzbot introduced: 6ccf49f79327
>
> Thanks,
> Aur=C3=A9lien

[Severity: High]
This commit message is missing a Signed-off-by: trailer, which is required
by the Linux kernel Developer Certificate of Origin policy.  A valid
Signed-off-by: line (along with a patch commit message) needs to be added
before this change can be accepted.

> diff --git a/tools/testing/selftests/bpf/progs/verifier_scev.c b/tools/te=
sting/selftests/bpf/progs/verifier_scev.c
> index 0be4fe8aadc78..f0ea81d4cd2f0 100644
> --- a/tools/testing/selftests/bpf/progs/verifier_scev.c
> +++ b/tools/testing/selftests/bpf/progs/verifier_scev.c
> @@ -4118,4 +4118,42 @@ __naked void widen_pkt_pointer_beyond_pkt_end(void)
>  	:: PKT_IMMS : __clobber_all);
>  }
> =20
> +/*
> + * A loop counter added to a packet pointer that was compared with data_=
end in front of the loop.
> + * This is the loop of aya-ebpf's memcpy() for a 6-byte copy from pkt+70=
 to pkt+0. Without
> + * widening, each iteration adds a constant and r4 keeps the range of 76=
. Widened, r3 is 0..5 and
> + * 'r4 +=3D r3' adds an unknown value to a packet pointer: r4 has no ran=
ge and the read is rejected,
> + * though every iteration stays within the 76 bytes. v7.3 accepts this p=
rogram.
> + */
> +SEC("xdp")
> +__success
> +__naked void widen_counter_added_to_pkt_pointer(void)
> +{
> +	asm volatile (
> +	"r2 =3D *(u32 *)(r1 + %[data]);"
> +	"r3 =3D *(u32 *)(r1 + %[data_end]);"
> +	"r4 =3D r2;"
> +	"r4 +=3D 76;"
> +	"if r4 > r3 goto 9f;"
> +	"r1 =3D r2;"
> +	"r2 +=3D 70;"
> +	"r3 =3D 0;"
> +"1:"
> +	"r4 =3D r2;"
> +	"r4 +=3D r3;"
> +	"r5 =3D *(u8 *)(r4 + 0);"
> +	"r4 =3D r1;"
> +	"r4 +=3D r3;"
> +	"*(u8 *)(r4 + 0) =3D r5;"
> +	"r3 +=3D 1;"
> +	"if r3 < 6 goto 1b;"
> +"9:"
> +	"r0 =3D 0;"
> +	"exit;"
> +	:
> +	: __imm_const(data, offsetof(struct xdp_md, data)),
> +	  __imm_const(data_end, offsetof(struct xdp_md, data_end))
> +	: __clobber_all);
> +}

[Severity: Medium]
Will adding widen_counter_added_to_pkt_pointer() with __success break
test_verifier_scev without a kernel verifier fix?

This commit includes no changes under kernel/bpf/.  On this tree,
bpf_widen_scev_regs() widens r3 to [0, 5], adjust_ptr_min_max_vals()
clears r4->range to 0 on "r4 +=3D r3", and the load fails
check_packet_access().

Because test_verifier_scev() runs every program in verifier_scev.c,
merging this standalone deterministically breaks kselftests and git
bisect.  This selftest should be paired with and ordered after the
verifier fix.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214100104.4015=
511-1-aurelien.deroide@exoscale.ch?part=3D1
