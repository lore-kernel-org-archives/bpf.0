Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797899752;
	b=cq9vQIjCX0YMOeaJaReQjamXoDJv1mnz3bgBxXeW4OykQgeSZjCBGisBXbua/NHmbrCu
	 +9EDDJWUT2YK/X/LeFwIKELd5+h7caYzM+yF3hgELs0vWULANZSUMCtnQ3bi6ZnaUyLNN
	 91QaE1n/idjJUWRYwaPst7BLRwlxHGLabpXB03wKf2N4xorXnfJ/6vv4hxkggWldqMl32
	 OfumzbFYbax7SBvKO9lO0cBAtB9Z3zXdG2jM/gJ1tIEMBXuGaetlW7JNZXis8XsjcnyQi
	 9jul7X9595GtmAybu6XXYfDfgLQvXKKIXGKXvFvuSJRJn3cZkOenWEaElYLsFXIlB8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797899752;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ykdis1mG8inXHlud2guDa+g7QYwrXlEllfFh/jzR+z8=;
	b=ExgFO8rRFjOJnJ+eNUHiD+9Jof7EsLIDtf/R4E+tiLVHnrwNA4calco6FOHTdvtbjKaF
	 9ZPEEQJWjMzm2d4QJWUw+1hwapH2V22gMad1wSWldCM9W29wbf1g7dvWdtCDAo8WLXOpc
	 r1o+kmbQZElyp3Kx1Gw4aDEMojs81gPv2MLyH8Rw/6xqS22PwLC/f5rzDLmd6QCkXvwnW
	 LJKLdNGG5Zz6lMqRKG8Grco7xYBzhpmzmBwhk/lBxkj9jy8eyYdA2TlkujZaq+YmKkWlq
	 ns5Qk60/Q1TQV7yfuWZnlQmCO/4LIKrqIi1u65/JzggX5zErwiu0nzQ7WUyZ4sak3UA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="m8IvG1/f";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A109606A31A
	for <bpf@vger.kernel.org>; Tue, 22 Dec 2026 00:35:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m8IvG1/f
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3497E1F000D9;
	Tue, 22 Dec 2026 00:35:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797899752;
	bh=ykdis1mG8inXHlud2guDa+g7QYwrXlEllfFh/jzR+z8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=m8IvG1/fTALHM9/KF/i5xSOm5eYRwrO5lnO4h0CFsEivuiKlU2BRCSLPiY5+sg+62
	 pGSg/txkcqv5BiJUIoQI8btcSLbcPSuwRcy/0R9nZGq/xyzWEfzKca/lMYyAKnnmHB
	 +MZNu1gVDLI3m/5A1E2ImHhDLCs0o20FmTHKIk/vraEP6UDkfWUubLbFOjIZbGZarT
	 h/gah8fCtBNxxBcsrXGxk5xpg0xHyc2JATNojMjLZG77w5R9KI0Cu8rd6deFX4iqP3
	 kvq5342O6W1dhFjz1VPKsKotFRuTUKpcuYIa7OguOML7mDKoGiaqHxMTog8i5X9ArA
	 4+EPASYAJPamQ==
Message-ID: <sashiko-outbox-283545@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf-next] bpf, arm32: Implement 32- and 64-bit
 BPF_ATOMIC JIT
Reply-To: sashiko-reviews@lists.linux.dev
To: "Wei-chung Hsu" <weihsu@google.com>
Cc: bpf@vger.kernel.org
In-Reply-To: <20261222001432.2966576-1-weihsu@google.com>
References: <20261222001432.2966576-1-weihsu@google.com>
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
Date: Tue, 22 Dec 2026 00:35:51 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] bpf: emit_a32_atomic() ignores maybe_misaligned on PTR_TO_MEM
  atomics
--

commit c57e6114b71f8edfd6aeefa1c430c929881dbe51
Author: Wei-chung Hsu <weihsu@google.com>

bpf, arm32: Implement 32- and 64-bit BPF_ATOMIC JIT

This commit adds JIT support for 32- and 64-bit BPF_ATOMIC instructions in
the ARM32 eBPF JIT by dispatching to C atomic_*() and atomic64_*() wrapper
helpers.

> diff --git a/arch/arm/net/bpf_jit_32.c b/arch/arm/net/bpf_jit_32.c
> index 16ae9c435c619..b728cf41c509f 100644
> --- a/arch/arm/net/bpf_jit_32.c
> +++ b/arch/arm/net/bpf_jit_32.c
[ ... ]
> @@ -1490,6 +1596,140 @@ static inline void emit_push_r64(const s8 src[], =
struct jit_ctx *ctx)
>  	emit(ARM_PUSH(reg_set), ctx);
>  }
> =20
> +static int emit_a32_atomic(const s8 dst[], const s8 src[], s16 off, s32 =
imm,
> +			   bool is_dw, struct jit_ctx *ctx)
> +{
[ ... ]
> +	emit_mov_i(ARM_IP, fn, ctx);
> +	emit_blx_r(ARM_IP, ctx);

[Severity: High]
Can emit_a32_atomic() trigger a kernel oops when a verified BPF program
executes an atomic instruction on a misaligned PTR_TO_MEM pointer?

The verifier permits BPF_ATOMIC on PTR_TO_MEM (such as a pointer from
bpf_dynptr_data() at an unaligned offset) and sets maybe_misaligned in
check_mem_access().  bpf_int_jit_compile() does not pass env down or
check bpf_insn_maybe_misaligned(), so the helper gets the raw address.

On ARMv6 and ARMv7, atomic_*() and atomic64_*() use ldrex/strex and
ldrexd/strexd, which raise an Alignment Fault on misaligned addresses.
do_alignment() does not decode exclusive instructions and returns 1,
causing do_DataAbort() -> arm_notify_die() to oops the kernel.

When bpf_insn_maybe_misaligned() is true, checking pointer alignment
before calling the helper, skipping the atomic op (zeroing the fetch
destination register if needed), and calling bpf_prog_report_misaligned()
would handle this without adding overhead to aligned atomics.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222001432.2966=
576-1-weihsu@google.com?part=3D1
