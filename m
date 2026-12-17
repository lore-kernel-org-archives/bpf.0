Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797528582;
	b=QfRiUCaimhC7baHG9glbbwD7g4KWOFAZiyP0XmkCJOLnGRI2i0Ipudd1I00ZhCGD3j7i
	 VJRg3e46OXZLx3ZfTvdtQMf/PWK7uXX7SAGM6z+IUfZy1hFroyjDnu+Q4QEGy/0U4auP8
	 VJkWs+Efku2xw1jOhNny+8k98NrKP+ytIIzlz3bYlKwkTartVHW7cBgzPK0iNc02hREzD
	 o7ZWRyBxAtrVtWoGJSKfA19FIZiPO5/UENnoIWnZaT+Tpi5ioWj6KQBym+CHJvjD/JDs9
	 dfOz5l+m/swO8u71k15guAmts6T8RLDnMFwZbHnSMF021MI/AmEy21eUD7JR3+Ib1Tg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797528582;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=YpxpBacqZ8tsIjQlhYR9ee/VkeMj/UtZCdP4jy5lB1o=;
	b=L/e78AzQ8PIMefOwqlevRwf1i+hlSl0yBfQL4nHh2VmDfxfHOs+sZr1D2GLca7RShi1r
	 vUvU/eS13Wi7ooAzBYzVA2l9g714ydgFD9/wYreVY90ZY2w8QQATlMjyCTe5hRdJL1EXk
	 fwtgVIfIMpHsIbc2W17dOdKrYsXufHIKWSXWCsSkxwKs+l9Sqbmy8JM0OJykujNSdgQyR
	 gxCvfWDO3gVQM1B5JfutTWI24Bpl//FLkZ/9EF2L0YayF3Pxx2CTesv6NNR1Ykr4/X5Fe
	 lnUlZUsqBdXQt5vlB3i/0uhx1MLTcR8cGFJLd99HuS6xw8X3kJOjXnQ0vHLYcEf54bg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="BeSVknn/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44235606A336
	for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 17:29:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BeSVknn/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E120C1F000D9;
	Thu, 17 Dec 2026 17:29:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797528582;
	bh=YpxpBacqZ8tsIjQlhYR9ee/VkeMj/UtZCdP4jy5lB1o=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=BeSVknn/3iJGgBVHCsOlqUZVI5kEHrbMKGEYeW2x2Sk5L901vF1pqE403yJ+sw8YW
	 bLXK4uEcJJRB49XGnOzF1do6wSJSgkocEWw8rOpKtkVlJ0wkSvengARyC2HBsgsp6e
	 SDUBE4F+OEBGfeOFeYLb/cchzdSr2mm2PpT4/Qo+89CWyawLIMwaY1HuDrsXCLB10P
	 wnWk1UShCK9cSJ31FASuVs2PUi09Po3NTQELdoW2DoLHfEPoDJsGSNLRsUVXfSpcyW
	 EIN/CE07ayxQoy08s1EPV5xfRiCpBDUpaQZAq2sXtUyxkvukQvb0OfePcvygNwycTh
	 8o75YRM9t3PoQ==
Message-ID: <sashiko-outbox-275770@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf-next v1 01/36] bpf: Allow the atomic exchange
 instruction on kptr fields
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kumar Kartikeya Dwivedi" <memxor@gmail.com>, bpf@vger.kernel.org
In-Reply-To: <0da9d8cf37b6a7b18b6836bfd5936ccefd08273c.1797527075.git.memxor@gmail.com>
References: <cover.1797527075.git.memxor@gmail.com>
 <0da9d8cf37b6a7b18b6836bfd5936ccefd08273c.1797527075.git.memxor@gmail.com>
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
Date: Thu, 17 Dec 2026 17:29:41 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] bpf: polymorphic atomic kptr xchg can corrupt hidden reference
  slots
--

commit 113becde5df04db67da182145b05eb12fedd7723
Author: Kumar Kartikeya Dwivedi <memxor@gmail.com>

bpf: Allow the atomic exchange instruction on kptr fields

This commit allows 64-bit BPF_XCHG instructions to operate directly on
referenced kptr fields with the same rules as bpf_kptr_xchg(), avoiding
the helper call on 64-bit JITs that support pointer exchange.

> diff --git a/kernel/bpf/verifier.c b/kernel/bpf/verifier.c
> index cc2aa0391b435..41734573670ce 100644
> --- a/kernel/bpf/verifier.c
> +++ b/kernel/bpf/verifier.c

[ ... ]

> +static int check_kptr_xchg(struct bpf_verifier_env *env, struct bpf_insn=
 *insn,
> +			   struct btf_field *field)
> +{

[ ... ]

> +	convert_rcu =3D in_rcu_cs(env) && (src->type & MEM_ALLOC) && (src->type=
 & MEM_PERCPU);
> +	err =3D release_reg(env, src, convert_rcu, false);
> +	if (err)
> +		return err;
> +
> +	err =3D check_reg_arg(env, insn->src_reg, DST_OP);
> +	if (err)
> +		return err;
> +	mark_reg_known_zero(env, regs, insn->src_reg);
> +	src->type =3D PTR_TO_BTF_ID | PTR_MAYBE_NULL;
> +	if (!btf_is_kernel(field->kptr.btf)) {
> +		src->type |=3D MEM_ALLOC;
> +		if (field->type =3D=3D BPF_KPTR_PERCPU)
> +			src->type |=3D MEM_PERCPU;
> +	}
> +	src->btf =3D field->kptr.btf;
> +	src->btf_id =3D field->kptr.btf_id;
> +	id =3D acquire_reference(env, env->insn_idx, 0);
> +	if (id < 0)
> +		return id;
> +	src->id =3D id;
> +	bpf_pad_note_acquire(env, src);
> +	return 0;
> +}

[Severity: High]
Can a polymorphic BPF_XCHG instruction corrupt a hidden reference slot here?

Suppose a 64-bit BPF_XCHG with src_reg in R0-R5 is reached on two paths with
different join keys (such as two callsites of a static subprogram) and the
same dst_reg pointer type (such as PTR_TO_MAP_VALUE).

On the kptr path with src_reg equal to NULL, release_reg() does not call
bpf_pad_note_release(), so hidden slots stay enabled. bpf_pad_note_acquire()
then records aux[insn_idx].pad_note because it only excludes
BPF_FUNC_map_lookup_elem, not non-call instructions.

On the second path, dst_reg points to a plain u64 field instead of a kptr.
kptr_xchg_field() returns NULL, check_atomic_rmw() takes the scalar atomic
path, save_aux_ptr_type() accepts the matching pointer type, and
aux[insn_idx].pad_note remains set.

insert_slot_stores() -> bpf_pad_insns_after() then unconditionally emits a
store of src_reg into the hidden slot after the BPF_XCHG. At runtime on the
non-kptr path, an arbitrary 64-bit scalar loaded from memory is written to
the slot, and a landing pad passes it to the kptr release kfunc.

Should bpf_pad_note_acquire() disable hidden slots for non-call instructions
like bpf_pad_note_release() does, or should check_atomic_rmw() reject mixing
kptr and scalar accesses at the same instruction?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797527075.gi=
t.memxor@gmail.com?part=3D1
