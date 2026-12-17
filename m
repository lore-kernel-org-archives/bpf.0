Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797528274;
	b=S4eFSb7kUVolmahVZwufpAdDzq3xkjI2Sbh91qtasMrD2Mm+nAxU1YERGk5QnPdLEwFT
	 A90yzq/hI4YM6NucnmHxKM5KEF0aB3xvMPHYY3OmmCsCMtfyptMrEURLspMmIhJAha0AX
	 EKSiYkgUsOT1UgWQHakHZhbPTuqKZLqUmJmaOxslW1BVbPyGM/oyR0FG1qlw+c+NinseI
	 shTyR1m2btV3nefY9QKFgQl8z/jXti4yuKnn0VLA+QWXeerN+5iCXBrfc2S6x40kbIYC+
	 rAXdy3wrFUUAlq/EQMOn8T2A5doOHrtNzsHMFjN/0BAGiUvB4h/KSnMAbvttgOFBz3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797528274;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ILMTF/HRLanWmahfO1LJzpVAxKw+WZmlVRwjPF/HUjI=;
	b=NQtDJGLCzQYdq0vIxkU3Pyyv+b0ESEZ/11bGYilvHRhYOviZwKoNxBlDGIDWpOVCvgpD
	 U639y04QkhLQ4EhvfeeHMo/ErAHBpyP2N54UW6/AdyGThFn32Y8oB9O6XryQnTHEXA/rt
	 /pNTKPu0R94khMPQw/P+aLlA42p9tWdyPufrMcyk6f5qxqOwdEnZCIB+0qiJpVJ/oRxrf
	 mkE7TjtVkUV/fzj7gQZl4nniP13NfH7xbK2+L46bnmGCDboc4Jlaa0YzD5LfjjSD7uZ3B
	 7Nlx43mhgyM/8JEIyHnyJrEu40WtGoJEbx+tpCFf+tmCqZL0Fapb8NhkZODr+/shEXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q2g8nzCb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 057F0606A680
	for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 17:24:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q2g8nzCb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 789F21F000D9;
	Thu, 17 Dec 2026 17:24:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797528273;
	bh=ILMTF/HRLanWmahfO1LJzpVAxKw+WZmlVRwjPF/HUjI=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=Q2g8nzCbirLpujjRXbBizU5rmEhFdLLuJswFY25PLl8ED5chMst7mChZfL+FGYE0/
	 WTywmqYQkusfQavQhmEP9upqJZ9XzIeOmoC2+mpeOd83NbS/X54l3oQZmUM9cCr8EO
	 czdmfJXfxXXcKQAj9MqIecDWyMN1ntdVmYyCe/XJ12pffiolybEJkmUQuRt8406SIu
	 R2BJrqWpZS+iDuJovkoa9Tqak40LtxxZrNNT1sOVH3FF+Fz8/mmpK037kh1jOoac3P
	 LhyOmrK8juC/zdfAdkLkO3t+RGEfdbz91QwLnq7fMfdF/ko8WHc0n1R/CrpRQbinGA
	 dQI1Z8IfvASVA==
Message-ID: <sashiko-outbox-275761@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf-next v1 08/36] bpf, arm64: Return to the landing pad
 through a BPF trampoline
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kumar Kartikeya Dwivedi" <memxor@gmail.com>, bpf@vger.kernel.org
In-Reply-To: <e1fada2180bb50eaba86e6cb64b0da5ef026dc35.1797527075.git.memxor@gmail.com>
References: <cover.1797527075.git.memxor@gmail.com>
 <e1fada2180bb50eaba86e6cb64b0da5ef026dc35.1797527075.git.memxor@gmail.com>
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
Date: Thu, 17 Dec 2026 17:24:33 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] bpf: KASAN-instrumented write to stack slot in
  bpf_arch_cancel_caller()
--

commit 301d11d3e816b5131f38dc1b5a76c48cac41de92
Author: Kumar Kartikeya Dwivedi <memxor@gmail.com>

bpf, arm64: Return to the landing pad through a BPF trampoline

This commit lets bpf_arch_cancel_caller() walk through fexit and fmod_ret B=
PF
trampolines on arm64 so a kfunc faulting in a BPF arena can still redirect
its return address to the landing pad.  It records the unsigned
return-address slot in the trampoline's first frame record and updates it
directly.

> diff --git a/arch/arm64/net/bpf_jit_comp.c b/arch/arm64/net/bpf_jit_comp.c
> index bb7bd1dda1d82..587f604f85043 100644
> --- a/arch/arm64/net/bpf_jit_comp.c
> +++ b/arch/arm64/net/bpf_jit_comp.c

[ ... ]

> @@ -2349,11 +2382,12 @@ bool bpf_arch_cancel_caller(u64 ret_addr, u64 sp,=
 u64 bp)
>  	target =3D ret_addr + e->fixup;
> =20
>  	/*
> -	 * x30 holds the address unsigned. Where a tracer has put its trampolin=
e,
> -	 * write its tracer entry, which is unsigned too, and leave the frame
> -	 * record and the shadow call stack alone.
> +	 * x30 and the word of a trampoline hold the address unsigned. Where a
> +	 * tracer has put its trampoline, write its tracer entry, which is
> +	 * unsigned too, and leave the frame record and the shadow call stack
> +	 * alone.
>  	 */
> -	plain =3D w.word =3D=3D (unsigned long *)&w.regs->regs[30];
> +	plain =3D w.word =3D=3D (unsigned long *)&w.regs->regs[30] || w.word =
=3D=3D w.tramp;
>  	old =3D READ_ONCE_NOCHECK(*w.word);
>  	word =3D bpf_ret_addr_word(w.word, plain ? old : ptrauth_strip_kernel_i=
nsn_pac(old), bp,
>  				 ret_addr);

[Severity: Low]
Can the WRITE_ONCE() updates to *word and *w.word in bpf_arch_cancel_caller=
()
trigger a false-positive KASAN stack-out-of-bounds splat under
CONFIG_KASAN_GENERIC and CONFIG_KASAN_STACK?

This patch extends the plain path to write directly to JIT-pushed BPF
trampoline frame records (w.word =3D=3D w.tramp), and both WRITE_ONCE(*word,
target) and WRITE_ONCE(*w.word, new) remain KASAN-instrumented even though
*w.word is read with READ_ONCE_NOCHECK() right above.  When stale KASAN sta=
ck
poison covers the return-address slot, the store reports a stack-out-of-bou=
nds
write.

Using a noinline __no_sanitize_address helper, like write_ret_addr() in com=
mit
"bpf, x86: Return to the landing pad of a call that faulted in arena", would
avoid KASAN checks on these stack slots.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797527075.gi=
t.memxor@gmail.com?part=3D8
