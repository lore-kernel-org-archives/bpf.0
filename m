Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798573209;
	b=LYS8jUmS8yXEywj/lHmPtYYSdsvP3DEBPoYxSC6AVBk8KbQUz3WkEtMrfQ+n5hYafJaf
	 GT7LdUTnCO/fyNcCqTI7TrX24Y9iOpkFeLDjIndbRjq1Dpd1aCQb+DDkykmqZ/jmGC0S8
	 dXq6la+3VaZAoqEp38MUpmqZeMfLTiasUK3ZGsOvIoN/7MqK0fIY/nSvalN6kqJl7aKVc
	 B+Fx1W4LdlYAsUGUmTQJDiY0EZYDF7YJbyaK0tB0BtBTxoLKH/OuvwtNh2Q2CKgcbxknu
	 Z14jlhvcHSiAPUqigRpLRf9Wd9TOuKcbZC3gowMa/zpWsJpUG77x81eYKdWKIzvMa+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798573209;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=e2bUl5NqWZfxd7IhaSu8S+iC0BwA1GJ+8a4S9PNK0L8=;
	b=bZ5EcbpC1SXwcaHxyyhJCatot7tOm7sHpAIR9VWNzmLjK10JC4Yy0gH/xNrw1zgfrCWk
	 yrmyEXSu5WEOD4upLB7pkxi5qQ3EjCZTO4uFsTFIYvttZgQdgjsCK1COOzEPxSkfKM6lQ
	 pvVmE7bcrqA9I0p/nQUJSx+ZzDzZMzxIxbOjurdBD6CAjIdDEXhfjPYVndv8Cnvyo3WHP
	 98P8RqcaV1U5hGoAHXC9q7lu3DLVIQANZiRaEcfyw4vwj/h2/QMw+eBTzdKSMTjo0wcqe
	 FKg2pIjeUrcqxGKAkAPHYevNNU9b2cxraVA5TGk5VCpMi9TLUi5gPXZCuN5Ug0Oweog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="MZ9/DV9Z";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA3EF606A31F
	for <bpf@vger.kernel.org>; Tue, 29 Dec 2026 19:40:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MZ9/DV9Z
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 573AE1F000D9;
	Tue, 29 Dec 2026 19:40:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798573209;
	bh=e2bUl5NqWZfxd7IhaSu8S+iC0BwA1GJ+8a4S9PNK0L8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=MZ9/DV9ZAa0LiBc1ill4Q0I8mcHWD63LW7b9N9tMaoYV6VN5M5NqL12U/cTtIySmB
	 jOGlruQBUOEcHLUTi9L4A1c3U8Q1ElMxYbAMCy+mLzpVI4lwQ9HSTW6g657OtXS/0A
	 c8ecgFecb0GqIFsYSncZU4A7mUXbPPAglYRVLo+FpG+bJiI8y3eQzNdju974AO+wiL
	 NmUjeeUCq5t5Vu9B1EEb8S8vBug/+Xd06I6cjdBa0ezVsW3JLnhqyMwZoL/zWbrJj8
	 A66xlwtm/B4i0u1HzNPVi83kAEtw3xMkf5Ci84sx7RSW9BDErP/4vlH1A4B8vwMIYX
	 8NhtLjP5Jjn/A==
Message-ID: <sashiko-outbox-292019@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf] mips, bpf: Do not count a NULL-slot tail call in
 the MIPS32 JIT
Reply-To: sashiko-reviews@lists.linux.dev
To: "Utku Erol" <utkuerol71@gmail.com>
Cc: bpf@vger.kernel.org
In-Reply-To: <20261229193312.1130089-1-utkuerol71@gmail.com>
References: <20261229193312.1130089-1-utkuerol71@gmail.com>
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
Date: Tue, 29 Dec 2026 19:40:08 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] mips, bpf: redundant TCC stack reload and nops in MIPS32
  emit_tail_call()
--

commit 219c22b10a52e7f77246744c2dc41b1f929a2a9b
Author: Utku Erol <utkuerol71@gmail.com>

mips, bpf: Do not count a NULL-slot tail call in the MIPS32 JIT

This commit defers decrementing the tail call counter in the 32-bit MIPS BPF
JIT until after verifying that the target program slot is non-NULL.

> diff --git a/arch/mips/net/bpf_jit_comp32.c b/arch/mips/net/bpf_jit_comp3=
2.c
> index 01f1fec7d9b7b..e1153a180922e 100644
> --- a/arch/mips/net/bpf_jit_comp32.c
> +++ b/arch/mips/net/bpf_jit_comp32.c
> @@ -1385,12 +1385,17 @@ static int emit_tail_call(struct jit_context *ctx)
>  	emit(ctx, sltu, t1, ind, t1);            /* t1 =3D ind < t1            =
*/
>  	emit(ctx, beqz, t1, get_offset(ctx, 1)); /* PC +=3D off(1) if t1 =3D=3D=
 0  */
>  						 /* (next insn delay slot)   */
> -	/* if (TCC-- <=3D 0) goto out */
> +	/*
> +	 * if (TCC <=3D 0) goto out;
> +	 *
> +	 * Only check the counter here; it is decremented below once the
> +	 * target program is known to be non-NULL, so that a tail call to an
> +	 * empty slot does not consume the counter (matching the interpreter).
> +	 */
>  	emit(ctx, lw, t2, ctx->stack_size, MIPS_R_SP);  /* t2 =3D *(SP + size) =
*/
>  	emit_load_delay(ctx);                     /* Load delay slot         */
>  	emit(ctx, blez, t2, get_offset(ctx, 1));  /* PC +=3D off(1) if t2 <=3D =
0 */
> -	emit(ctx, addiu, t2, t2, -1);             /* t2-- (delay slot)       */
> -	emit(ctx, sw, t2, ctx->stack_size, MIPS_R_SP);  /* *(SP + size) =3D t2 =
*/
> +	emit(ctx, nop);                           /* Delay slot              */
> =20
>  	/* prog =3D ary->ptrs[ind] */
>  	off =3D offsetof(struct bpf_array, ptrs);
> @@ -1405,6 +1410,12 @@ static int emit_tail_call(struct jit_context *ctx)
>  	emit(ctx, beqz, t2, get_offset(ctx, 1));  /* PC +=3D off(1) if t2 =3D=
=3D 0 */
>  	emit(ctx, nop);                           /* Delay slot              */
> =20
> +	/* The tail call will be taken, so consume one from the counter. */
> +	emit(ctx, lw, t1, ctx->stack_size, MIPS_R_SP);  /* t1 =3D *(SP + size) =
*/
> +	emit_load_delay(ctx);                     /* Load delay slot         */
> +	emit(ctx, addiu, t1, t1, -1);             /* t1--                    */
> +	emit(ctx, sw, t1, ctx->stack_size, MIPS_R_SP);  /* *(SP + size) =3D t1 =
*/

[Severity: Low]
Can emit_tail_call() avoid reloading the tail call counter from the stack
after the NULL check?

Replacing addiu t2, t2, -1 in the blez delay slot with a nop and loading
prog into t2 forces a second stack load, load-delay slot, and decrement on
every taken tail call (3 extra instructions on MIPS II+, 4 on MIPS I).

Because t1 and t2 are scratch registers that are dead across eBPF
instructions, keeping addiu t2, t2, -1 in the blez delay slot leaves the
stack untouched when the branch is taken.  Loading prog into t1 instead of
t2 lets the taken path store t2 back directly with no extra instructions.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229193312.1130=
089-1-utkuerol71@gmail.com?part=3D1
