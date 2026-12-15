Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797358761;
	b=FUwxyOtlNp+oP92n3D2Gj4x7YPao+4NbWWqpr70GXMs/fDJkXwql2i7w/+VsScWYCuID
	 CBa/XZv3hdV2VTQNmAnEGUz13I0vqQ1vOM/h548Dqgooxqnh5hkHZNH4SFbd0TINCoWvs
	 Q5r2isuz48OiAY8N7WFW8YOicxhFldNhZBPOLwYDLY64cHRyv3ZcLS5Qu3I5h9ZCvKmF/
	 5uXG6kNN9HaxwtWAJbat8F4Z4SfOiELgl09tEYYg9RcA96il0A8cp3HwJp/3cEtl7IH6O
	 ieXezkSN4oZFRNKVXyqW1DF5+tSspf8PnHDY7SEi3npkebvpaux4XAPWoH2f7k12Ong==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797358761;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=7Ky7zA09sULW7hxiM41X2X+UsNYMNM5xtW8qaLFTiTc=;
	b=iqLP2x6s3Q20IZY45M2ODVgFnANRT3ZSPzHoTCw1oozQ4U8NDqPiswlOWZhYwayiuG+j
	 oDqpeTkVawmkxlfvEhs0MZ9ZrIn10BsVp0nowTWdejj9q7PtqNhXMtmFU5R/frOJ8bEd3
	 8Hte9CDMDsfb1kwEiaRKiwXe4rVR2roS2HCsCGbzwuS9/UVjNJwn3EKGV9fksjad70l0n
	 aBepjeOHqdQWNkQP6jHJed2AeyIsLT/cFOrdv+MXNFMSnLKc6FEUJ+Ica5A5zjejskcqN
	 yeXUzMTmstt8Fj08Vq9Io17H7mr+4vQzQaesihWzD0Gm7wgIIial9hYUKusg71vEJug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TG6mzNnt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9802D606A31D
	for <bpf@vger.kernel.org>; Tue, 15 Dec 2026 18:19:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TG6mzNnt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0BD1C1F00936;
	Tue, 15 Dec 2026 18:19:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797358761;
	bh=7Ky7zA09sULW7hxiM41X2X+UsNYMNM5xtW8qaLFTiTc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=TG6mzNntSzWHamcbElOhtXscTrV6MmYdXkphbU7pwvuuvzJ2atTsI3wRBWpY0yVa0
	 NAnyh4pyVkzKCuPUHM8iKvrCDDDW2hyvPwUPJQVDSu6SpuNklZkEpuOQcf0/SjRoW+
	 U8gDhD3jUjavZz0QyGlaxZu9QC0dI0GG4ByHv2b+YartMRJJVVsG+c1mp2ezZceTv0
	 zl51bVlABwzVa4QTu8UQpyhkdV5ck6Zz8KA1bCATm9MsTroLjXAvNKRusMTBctffck
	 LDRAT+5AHDsIc+4Cwar855f4e6wiQS2wfhVtA/flI9xflqI1nB32/EMTwDltdLTBLq
	 kyq9cFAJbih7A==
Message-ID: <sashiko-outbox-271220@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 6.18 1/2] bpf: Mark pending sub-register zero extension
 before pruning a state
Reply-To: sashiko-reviews@lists.linux.dev
To: "Tamir Duberstein" <tamird@kernel.org>
Cc: bpf@vger.kernel.org
In-Reply-To: <20261215-bpf-zext-6-18-v1-1-d32a88172720@kernel.org>
References: <20261215-bpf-zext-6-18-v1-0-d32a88172720@kernel.org>
 <20261215-bpf-zext-6-18-v1-1-d32a88172720@kernel.org>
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
Date: Tue, 15 Dec 2026 18:19:20 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] bpf: bpf_mark_live_subregs_zext() skips 32-bit pointer loads on
  32-bit arches
--

commit 5340a4672e227df28646ca2a38df4cd99457ae7d
Author: Daniel Borkmann <daniel@iogearbox.net>

bpf: Mark pending sub-register zero extension before pruning a state

This commit adds bpf_mark_live_subregs_zext() and calls it from
is_state_visited() when pruning a state to mark pending sub-register zero
extensions for live scalar registers across all active frames.

> diff --git a/kernel/bpf/verifier.c b/kernel/bpf/verifier.c
> index a8ac9ae53545d..99c012e60bf3f 100644
> --- a/kernel/bpf/verifier.c
> +++ b/kernel/bpf/verifier.c
> @@ -3829,6 +3829,44 @@ static void mark_insn_zext(struct bpf_verifier_env=
 *env,
>  	reg->subreg_def =3D DEF_NOT_SUBREG;
>  }
> =20
> +/*
> + * Reaching a state equivalent to an already explored one stops the walk=
, so a
> + * register that still carries a subreg_def may have its only 64-bit rea=
d on
> + * the path that is no longer walked, and without the mark the JIT of an
> + * architecture that needs explicit zero extension leaves the upper half=
 of the
> + * definition undefined. Mark the definitions of the registers live at t=
his
> + * instruction, i.e. the ones the equivalence was decided on and thus th=
e only
> + * ones that can still be read. This is conservative in that a live regi=
ster
> + * which is only ever read as a sub-register also gets its definition ma=
rked,
> + * at the cost of a zero extension that is not needed.
> + *
> + * Only scalars are considered since a live_regs_before bit does not imp=
ly that
> + * the register holds a readable value: the caller saved regs of a frame=
 below
> + * the current one are clobbered to NOT_INIT at the call while keeping t=
he
> + * subreg_def of the call insn. Such a definition must not be marked, th=
e call
> + * insn has no destination register to zero extend.
> + */
> +static void bpf_mark_live_subregs_zext(struct bpf_verifier_env *env,
> +				       struct bpf_verifier_state *vstate)
> +{
> +	struct bpf_insn_aux_data *aux =3D env->insn_aux_data;
> +	struct bpf_func_state *func;
> +	u16 live_regs;
> +	int i, j;
> +
> +	for (i =3D vstate->curframe; i >=3D 0; i--) {
> +		live_regs =3D aux[frame_insn_idx(vstate, i)].live_regs_before;
> +		func =3D vstate->frame[i];
> +		for (j =3D 0; j < BPF_REG_FP; j++) {
> +			if (!(live_regs & BIT(j)))
> +				continue;
> +			if (func->regs[j].type !=3D SCALAR_VALUE)
> +				continue;
> +			mark_insn_zext(env, &func->regs[j]);

[Severity: High]
Does skipping non-scalar registers here miss 32-bit pointer loads on
32-bit architectures?

On 32-bit kernels where bpf_jit_needs_zext() is true (such as x86-32 and
arm32), loading a pointer member from a BTF struct uses a 32-bit BPF_LDX.
check_load_mem() records subreg_def, and mark_btf_ld_reg() sets
PTR_TO_BTF_ID or PTR_TO_MEM while preserving it.

If that path is pruned against an equivalent state whose pointer already
has DEF_NOT_SUBREG, zext_dst stays false.  32-bit JITs then omit clearing
the upper 32 bits when verifier_zext is set, so stale upper bits can
defeat a 64-bit NULL check and cause a kernel NULL pointer dereference.

Skipping only func->regs[j].type =3D=3D NOT_INIT would still exclude clobbe=
red
caller-saved registers while marking all live initialized registers with a
pending subreg_def.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-bpf-zext-6=
-18-v1-0-d32a88172720@kernel.org?part=3D1
