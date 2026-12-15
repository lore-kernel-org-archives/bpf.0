Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797358911;
	b=xM6xMGGEhVL1yraDOzrGddyq+uqqfQFR2JGyXPPcTFtRWXTNnmcwZi4afuEPmm1TcKMc
	 3ERQxqy4i4mwuh5OUgEeNQSZoSgkaNhgkWaJExacLNNeOp8FSwlqXaOfC/UgEfjDbKMuQ
	 jjOjkTRrZ9AX0s4ifhCrCiYTMOBUgjP+Cmw+WkVkIbJPi2A76+ilRZ20VxKExd0PRt/T4
	 s+iUMmQJUJBvVJ8TWfF7IIYcKLPcA4ams/LKLkvEjdh+kNuH5p2H27D5icoLfED7J+aoD
	 vfczarTOATIujOYI6nUk11K7NHr7KXaADJRxiltQpWmibDv6Fu+IXsJpd/9vM/mUGiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797358911;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Wf/tztQdIILlpV2abv+uEk+/RiocjtYMkstxf/Y5RlI=;
	b=k+fuK44P9Cny+6caQ/djpMXVHu+nMuduViHOcYvRxL32nqAMSp5ZWE7pf3b33ECEori7
	 tCF8twlHL5sjLLucLpx62W5pRaLKriIMAyTIneET+uk2DjhUeAPBE/ALXEtM8/Xik4j4m
	 0tACzcdTOwtt0A5A+jCkGpk0wbOlqPmjsBOmD6Zn923EEetrhmtKb/R82y0qHFbJYNAZz
	 rgU7qzswk7QpIwfX4ECn22a2BbRPpbC59DbdYJxPe/RS/Tujp041dyXER4JuGYieFmFiL
	 H55LlgOW6S4j46/Qdomlq1R7gcxNurJo5o9g84jjEchP+TnStH8za214mx+Dm3ORMEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I+mKsiOw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52494606A31D
	for <bpf@vger.kernel.org>; Tue, 15 Dec 2026 18:21:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I+mKsiOw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AFF101F00936;
	Tue, 15 Dec 2026 18:21:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797358910;
	bh=Wf/tztQdIILlpV2abv+uEk+/RiocjtYMkstxf/Y5RlI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=I+mKsiOwv6LYSx+a6EUlaV7b+7KjOYj/9meaVcjiWb6smEjq1CZb0o2PUc+U9XzB3
	 izzOI9E/crSxyXxJbNA8vOiet7CR4dOUHcZPUjPZ/kfYdd3fqIads7o67iAumCAJ9g
	 krJMyCfQ4B200Yw+Xtc02seciLSKv+XPEr8GxxZKDciD/Bz7/hyR2GvOy4ok/X0aNo
	 iui11MrzmDVpHl9WssBDiP5IzE1G3hY7V8h579dQR3Fc6VMtRwJqo5ICIb6L/qRUEX
	 f1Irgvpg+xxJr3PEOjBKnhT/paZhXvOOUF7GHtu3V2NOeUKEEn55swRlnns21HAdAj
	 PNRXPgBuC/Tvw==
Message-ID: <sashiko-outbox-271224@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 6.18 2/2] bpf: Mark pending zero extension of arena ptrs
 before pruning a state
Reply-To: sashiko-reviews@lists.linux.dev
To: "Tamir Duberstein" <tamird@kernel.org>
Cc: bpf@vger.kernel.org
In-Reply-To: <20261215-bpf-zext-6-18-v1-2-d32a88172720@kernel.org>
References: <20261215-bpf-zext-6-18-v1-0-d32a88172720@kernel.org>
 <20261215-bpf-zext-6-18-v1-2-d32a88172720@kernel.org>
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
Date: Tue, 15 Dec 2026 18:21:50 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] bpf: bpf_mark_live_subregs_zext() skips 32-bit BTF/MEM pointer
  loads
- [Low] bpf: commit message misstates riscv64 and s390 cast_kern zext
  behavior
--

commit f2e3da56d19a8f8506eaeaebd3a6b7162f901f82
Author: Daniel Borkmann <daniel@iogearbox.net>

bpf: Mark pending zero extension of arena ptrs before pruning a state

This commit extends bpf_mark_live_subregs_zext() to also mark pending
sub-register zero extensions for live PTR_TO_ARENA registers before
pruning a verifier state.

> On x86-64 and riscv64 that upper half is cleared regardless of the mark:
> x86-64 zero extends natively, and the riscv64 JIT emits its own zextw for
> the cast. On a pure bpf_jit_needs_zext() architecture such as s390 the
> cast_kern emits nothing and relies solely on the mark driven BPF_ZEXT_REG.

[Severity: Low]
Is this description of riscv64 and s390 cast_kern zero extension inverted?

do_misc_fixups() rewrites cast_kern into a plain 32-bit move (BPF_ALU |
BPF_MOV | BPF_X with off =3D 0) before JIT compilation.  On riscv64,
bpf_jit_emit_insn() skips emit_zextw() when aux->verifier_zext is true, so
riscv64 relies on mark-driven BPF_ZEXT_REG for cast_kern.

On s390, bpf_jit_insn() unconditionally emits llgfr for BPF_ALU | BPF_MOV |
BPF_X, always zero-extending the cast.  The PTR_TO_ARENA path on s390 that
relies on mark-driven BPF_ZEXT_REG is 32-bit ALU arithmetic recorded in
adjust_reg_min_max_vals().

> diff --git a/kernel/bpf/verifier.c b/kernel/bpf/verifier.c
> index 99c012e60bf3f..e1b6c7ec46fbd 100644
> --- a/kernel/bpf/verifier.c
> +++ b/kernel/bpf/verifier.c

[ ... ]

> @@ -3860,7 +3863,8 @@ static void bpf_mark_live_subregs_zext(struct bpf_v=
erifier_env *env,
>  		for (j =3D 0; j < BPF_REG_FP; j++) {
>  			if (!(live_regs & BIT(j)))
>  				continue;
> -			if (func->regs[j].type !=3D SCALAR_VALUE)
> +			if (func->regs[j].type !=3D SCALAR_VALUE &&
> +			    func->regs[j].type !=3D PTR_TO_ARENA)
>  				continue;
>  			mark_insn_zext(env, &func->regs[j]);
>  		}

[Severity: High]
Can this allowlist still miss PTR_TO_BTF_ID and PTR_TO_MEM registers with a
pending subreg_def on 32-bit architectures?

On 32-bit kernels, loading a pointer field from BTF or a map uses a 32-bit
BPF_LDX | BPF_MEM | BPF_W.  check_load_mem() records subreg_def via
check_reg_arg(), and mark_btf_ld_reg() assigns PTR_TO_BTF_ID or PTR_TO_MEM
without clearing subreg_def.  If is_state_visited() prunes the path before
a 64-bit read, this check skips the register and leaves zext_dst false.

On 32-bit JITs with verifier_zext enabled (such as x86-32 and arm32), the
load then leaves stale upper 32 bits in the destination register.  A later
64-bit NULL check on a NULL pointer sees a non-zero register and takes the
non-NULL branch, causing a kernel NULL pointer dereference.

Skipping only NOT_INIT instead of allowlisting register types would cover
all pointer types with a pending subreg_def.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-bpf-zext-6=
-18-v1-0-d32a88172720@kernel.org?part=3D2
