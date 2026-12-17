Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797529242;
	b=RowK7n3gp6E08BmzZyGf7XvEN6XMHgeOcBBM7I1Bmjv/mC9MflyDjealoDl+lfdbIlPF
	 GUhgegHJh99BQdX56rZvq0jgVoXMlt3pN8oukx4UBtuQ5ajdKe0eqQjj1wJoDk9wgoTkE
	 dOgUf11q8P5ZfWuAcNTn2XI4Mp+05lWYf2xjoazoZdDQbZf/hMLNGvIRJ8jhIaygDVzK3
	 FBKK1kpblfaUXhM3wcR/HQCUW/GsihE2IGzH/A8DWAGy9FPLboP4vNJiFy/sCexSYD81z
	 N+XqlNk8LUr+0vXfca3N7HVuDqQcTzX+RlnqCfbCnWgkEO27X1D1LMDzkiwLqgGL4/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797529242;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=3MSc8XM6xBt43K39KpysJcziLOufxTfpcUk4gzZ3PiM=;
	b=bYcFuzq9sLfQzgug5yq5BgH1ZWipm7vNCXwEsTpev74alzNfQXsUBzA2jA5/1To+LdeG
	 uesNJjEGPstDjUsFm35fTWmveWpzO0cdF5RjWIXQOMUuYCr3XFWLuYX2tdyhrYyJd0FPb
	 SboqtAZMkBrWmeqLh/6hhbdQnk7brr2qAGPqfDR8pv/Fg7mvA2eSWKIbYVLmOVvVFEJ2/
	 ISRCyrBRZDbl4xupNHPhtKmY8yiHKumLcmSILmjqHD62GY0hwdOBxEKlIMcgjdMHXWiok
	 a2Zc5+Php6EcXMjSyd/NfKOiENe1ivoZqoLdNay01SbRBBuiyanhjzGx6VEQjmflggQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g2aojcML;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DAEC5606A683
	for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 17:40:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g2aojcML
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 96A621F000DA;
	Thu, 17 Dec 2026 17:40:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797529242;
	bh=3MSc8XM6xBt43K39KpysJcziLOufxTfpcUk4gzZ3PiM=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=g2aojcMLkF3bgLZX0zA+cIHwLGPtYET9CvQlj8MkLKgv28djj9LlRYjgmYZZ84DdO
	 DbdXbPaAOcbDT8ujsRifjF07FA25pKrhsb3WoM1BvgW6SV6jt1nknVTGaLxgof+E5b
	 qr9ib1CuDZmaXrRx7oJMmAI4jNreDtEdkUU0qOA37iBVu55oPSGmXnSx35ldPlysnT
	 UKtIXikDrEeclHagd8YZ1otfPAxsqhC1YUQGlAQvKS8aolpnfuw8y6ZTBrlQUjJn37
	 veqWNqsbLIVQAptaVRYFRKtKLjiHFnXEd/EZblt4jPGt4uyXPOD0rsk/nV8ji3Ja2r
	 1TUMDaz1azc0Q==
Message-ID: <sashiko-outbox-275797@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf-next v1 07/36] bpf, arm64: Return to the landing pad
 of a call that faulted in arena
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kumar Kartikeya Dwivedi" <memxor@gmail.com>, bpf@vger.kernel.org
In-Reply-To: <8eadf527e098f0b2602291fca5fee9fa2fd9b84d.1797527075.git.memxor@gmail.com>
References: <cover.1797527075.git.memxor@gmail.com>
 <8eadf527e098f0b2602291fca5fee9fa2fd9b84d.1797527075.git.memxor@gmail.com>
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
Date: Thu, 17 Dec 2026 17:40:40 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] bpf, arm64: KASAN-instrumented WRITE_ONCE() in
  bpf_arch_cancel_caller()
- [Low] bpf: bpf_ret_sign() emits pacia1716 without ARM64_ASM_PREAMBLE
  or hint #8
--

commit 542a4deefcca036e5234346c74a8095e6c3f3e9a
Author: Kumar Kartikeya Dwivedi <memxor@gmail.com>

bpf, arm64: Return to the landing pad of a call that faulted in arena

This commit implements bpf_arch_cancel_caller() for arm64 so that when
kernel code called from a BPF program faults in an arena, the JIT
redirects its return address (and shadow call stack copy, if enabled) to
the call's landing pad.

> diff --git a/arch/arm64/net/bpf_jit_comp.c b/arch/arm64/net/bpf_jit_comp.c
> index e82b433b8031a..bb7bd1dda1d82 100644
> --- a/arch/arm64/net/bpf_jit_comp.c
> +++ b/arch/arm64/net/bpf_jit_comp.c

[ ... ]

> @@ -2188,6 +2208,188 @@ static notrace long bpf_cancel_fixup(u64 lr)

[ ... ]

> +/* Sign @addr like paciasp at the entry of a function, where SP is @sp */
> +static unsigned long bpf_ret_sign(unsigned long addr, unsigned long sp)
> +{
> +#ifdef CONFIG_ARM64_PTR_AUTH_KERNEL
> +	register unsigned long x17 asm("x17") =3D addr;
> +	register unsigned long x16 asm("x16") =3D sp;
> +
> +	/* a hint, which does nothing without pointer authentication */
> +	asm("pacia1716" : "+r"(x17) : "r"(x16));
> +	return x17;
> +#else
> +	return addr;
> +#endif
> +}

[Severity: Low]
Can assembling pacia1716 here fail when inline asm defaults to armv8-a?

arch/arm64/Makefile does not pass -march=3Darmv8.3-a to the compiler, so
Clang's integrated assembler parses inline asm blocks at armv8-a, and GNU
as does the same if bpf_ret_sign() is emitted before any ARM64_ASM_PREAMBLE
block.  That causes a build error on pacia1716.

Prepending ARM64_ASM_PREAMBLE or emitting hint #8 directly, as xpaclri()
in arch/arm64/include/asm/compiler.h does, avoids this.

[ ... ]

> +bool bpf_arch_cancel_caller(u64 ret_addr, u64 sp, u64 bp)
> +{

[ ... ]

> +	plain =3D w.word =3D=3D (unsigned long *)&w.regs->regs[30];
> +	old =3D READ_ONCE_NOCHECK(*w.word);
> +	word =3D bpf_ret_addr_word(w.word, plain ? old : ptrauth_strip_kernel_i=
nsn_pac(old), bp,
> +				 ret_addr);
> +	if (!word)
> +		return false;
> +	if (plain || word !=3D w.word) {
> +		WRITE_ONCE(*word, target);
> +		return true;
> +	}

[ ... ]

> +		/* written in assembly, because KASAN poisons the shadow call stack */
> +		asm volatile("str %0, [%1]" : : "r"(copy), "r"(scs) : "memory");
> +	}
> +	WRITE_ONCE(*w.word, new);
> +	return true;
> +}

[Severity: Medium]
Can both WRITE_ONCE() calls here trigger false-positive KASAN splats?

bpf_arch_cancel_caller() is KASAN-instrumented.  Unlike READ_ONCE_NOCHECK()
and the inline-asm shadow call stack store, WRITE_ONCE(*word, target) on
&w.regs->regs[30] and WRITE_ONCE(*w.word, new) on the callee frame record
are checked by KASAN.

Under CONFIG_KASAN_STACK, stack slots written by uninstrumented exception
entry or prologue code can retain stale redzone poison from earlier frames,
causing spurious KASAN reports or panics under panic_on_warn.

Wrapping these writes in a noinline __no_sanitize_address helper, as x86-64
does with write_ret_addr() in arch/x86/net/bpf_jit_comp.c, avoids this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797527075.gi=
t.memxor@gmail.com?part=3D7
