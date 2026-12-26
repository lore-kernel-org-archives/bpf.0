Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798292798;
	b=X2iH87Q+FCNaTeRQ6VviSZ6tVcEEuEJXAqGvkmp8wLFN7BWDKloksiJsL34st7aAJLRG
	 cia0Geve8uzbgldame6hBzf44lnpGrOW2LwqF5P22o6UcVTa9XZqFP/Oa4Uy9ytIp3xFr
	 reHGzcjWuUttjInbQtzrtpKJPOY9Fo7JOer2SEIwDiNWUTXsAtG3PQRnPAU8FpX4WK07T
	 rkkI1Ire4xz8Q6JTV/e8uthqokRJAUrv3gpmRZoPX5hofxgMWnowPftZhYmtRxVw19Xn2
	 pWg9jm2GpSMA5CXPy4ZBdHNxYEd4HPHMJBcO7Iu2YNnCYHwzlil1d1H2SlYpbwGUQzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798292798;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=jMPvAudK5L0TuwcW8OPMdnM5RX8oydo2+Yw48KPbb04=;
	b=RayNGciwUCyWdd4qYRPQGrPSl+9B9nkccLft0HVxVLNgmgI1pgrQ7exiwcrKWUjjDBoz
	 P9Co2lVLEO7WeoinmB7uJoQnOyQrFA+NcZSvsDVxP7JnuJgN6WxSkugXxO6Ap+4r7uyX9
	 FvX61nNupTUESv1U5ws1YEvCLgapA57jPpM7EWpUieMFN1j/GVN+Enw4rlHPzk+9CvpQ8
	 Pszx9q9aKtvLhO5AC7h6DwcXMZHBrNN4odlBaG+9uLc/H5GLNH1HO5jKMLgCf2/owmFCv
	 FAxb+vZB1uB/J8qklMo5dL08huZMJZILd+6aDL6YxgBKl6qd34360kSH9mpW1pgQUfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kgOihaxr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26BA8606A31A
	for <bpf@vger.kernel.org>; Sat, 26 Dec 2026 13:46:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kgOihaxr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9BE3B1F000D9;
	Sat, 26 Dec 2026 13:46:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798292797;
	bh=jMPvAudK5L0TuwcW8OPMdnM5RX8oydo2+Yw48KPbb04=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=kgOihaxrARvgjInQz3uBpMkIhhKL0jW9cynp6bZeZyXX/L9Rjgq3Pf06BMxms+PdZ
	 nLyxVZpj3lMeb27yqNvK3TOPObDCaDE02tDf1Lu8hP1C7vgjQeHuaPfb9raWnTXoFF
	 YQ0f8fE+NOpiWm8ar3cLa6HXit+Nuywn/MN/ahG9C6Vq+2bBXi9RpHs7I5RiAjrlAb
	 lDsPNFStOmN/TLNfclADJQ19l//QxWZdCCkE5az5MKClvWNj8xA8KntTFe9GJNsGgd
	 zcZkwu0Z7e/VQzNo6CcozLqg0TWZCzfpl0yRv4FZzZPOAp1MFKWNb46SRDgJDWYET9
	 13dkHSuYguqHg==
Message-ID: <sashiko-outbox-288986@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf-next v2 03/15] bpf: Compare packet pointers with a
 64-bit jump
Reply-To: sashiko-reviews@lists.linux.dev
To: "Sebastian Drazsky" <sebastian@sebastiandrazsky.com>, bpf@vger.kernel.org
In-Reply-To: <20261226132126.95296-4-sebastian@sebastiandrazsky.com>
References: <20261226132126.95296-1-sebastian@sebastiandrazsky.com>
 <20261226132126.95296-4-sebastian@sebastiandrazsky.com>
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
Date: Sat, 26 Dec 2026 13:46:37 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] bpf: widen_pkt_jmp32() misses pass restart after speculative
  visit
- [Medium] bpf: stale zext_dst after widen_pkt_jmp32() breaks
  speculative 64-bit jumps
--

commit 2f90e7d44660028d6c046cdf3668ff9d840a8c59
Author: Sebastian Drazsky <sebastian@sebastiandrazsky.com>

bpf: Compare packet pointers with a 64-bit jump

This commit widens 32-bit conditional jumps to 64-bit when both operands
are packet pointers, reverting the jump and restarting the pass if another
non-speculative path reaches it with non-packet operands.

> diff --git a/kernel/bpf/verifier.c b/kernel/bpf/verifier.c
> index 410131e5eee42..3d6da088c5166 100644
> --- a/kernel/bpf/verifier.c
> +++ b/kernel/bpf/verifier.c
> @@ -20194,6 +20194,50 @@ static int cut_range(struct bpf_verifier_env *en=
v, const struct bpf_insn *insn,
[ ... ]
> +static int widen_pkt_jmp32(struct bpf_verifier_env *env, struct bpf_insn=
 *insn)
> +{
> +	const struct bpf_reg_state *regs =3D cur_regs(env);
> +	struct bpf_insn_aux_data *aux =3D cur_aux(env);
> +	bool is_jmp32 =3D BPF_CLASS(insn->code) =3D=3D BPF_JMP32;
> +	bool pkt =3D BPF_SRC(insn->code) =3D=3D BPF_X && BPF_OP(insn->code) !=
=3D BPF_JSET &&
> +		   reg_is_pkt_pointer_any(&regs[insn->dst_reg]) &&
> +		   reg_is_pkt_pointer_any(&regs[insn->src_reg]);
> +
> +	/* a speculative state has registers that no run has here */
> +	if ((!is_jmp32 && !aux->pkt_jmp) || env->cur_state->speculative)
> +		return 0;
[ ... ]
> +	/* If a path has numbers here, repeat the pass and leave the jump as it=
 is. */
> +	env->faults_late |=3D !pkt;

[Severity: Medium]
Should this also restart the pass when aux->speculative_first is set?

flow_less() orders states by callsite position before speculative flags, so
a speculative state from an earlier callsite of a static subprogram can
verify this jump as BPF_JMP32 before a non-speculative packet-pointer
callsite widens it to BPF_JMP.

Because env->faults_late is only set when !pkt, the pass finishes without
re-verifying the speculative path.  Under transient execution, the CPU then
runs the 64-bit jump while the verifier proved bounds and omitted a nospec
barrier under 32-bit semantics, bypassing Spectre v1 mitigations.

Setting env->faults_late |=3D !pkt || aux->speculative_first, matching
check_proven_mains(), would force a restart to re-verify that path.

> +	aux->pkt_jmp =3D pkt;
> +	insn->code =3D (pkt ? BPF_JMP : BPF_JMP32) | BPF_OP(insn->code) | BPF_X;

[Severity: Medium]
Can widening BPF_JMP32 to BPF_JMP here leave stale zext_dst flags on 32-bit
definitions that feed the jump?

bpf_compute_live_registers() runs once in bpf_check() before
do_check_mains(), and compute_insn_live_regs() only marks 32-bit operand
uses for BPF_JMP32.  If the upper 32 bits are dead after the jump, a 32-bit
definition feeding it keeps zext_dst false.

When a non-speculative packet-pointer path widens the jump and a speculative
path later reaches it after a 32-bit definition (such as 32-bit BPF_CMPXCHG
on x86_64), widen_pkt_jmp32() returns early for the speculative state and
check_cond_jmp_op() verifies it as a 64-bit jump assuming zero-extension.

Because zext_dst is stale, bpf_opt_subreg_zext_lo32_rnd_hi32() later skips
inserting BPF_ZEXT_REG (or injects rnd_hi32_patch under BPF_F_TEST_RND_HI32=
).
Under transient execution, the widened 64-bit jump then compares nonzero
upper 32 bits, bypassing bounds checks and nospec insertion.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261226132126.9529=
6-1-sebastian@sebastiandrazsky.com?part=3D3
