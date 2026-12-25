Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798205780;
	b=CxuDtywmS4kHxvZmQ8+heYgz8pLMuWVd4v0ZL+VM+KLJmBccK2+sFJ2COgelp46TDdGm
	 A8qA9o5F8T45Qxo8NsNRli5qN571iwTsKtLiiB8vFLtZz80oIlW/ZVtJ7YqdfaOPl5Zz9
	 2XUKr0bpHvcZfFy6KJKrLoIVgVHWY0cRGi0cbvjcF9s1tfNF+WCiFrGoeTxOXDDjo/aEK
	 qsGg8I8APNFy8fMktndahVahpW16UhTNP3cmrKyNsmR2e+MWa/awuhPKbJxkEz7Omz3+C
	 eoe1ADIIcPd8a/9tHojHPBQsGxprju4xw8Dc3z9xzcElkpSX3q/soct1bYO+KjOsZnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798205780;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=disewBiSSsIVlG41jnN2fBuRNSSsxDP+HYa5awj2y7M=;
	b=qCqNOzmz9yed+MSf6taMHsq/Jg3xSP8VTh12essZhfEbOqvcZq6sPtYXV0Z9jQl9m7e2
	 xw3Ewyy1yHK/v1ktg+Ie0VoBeAhY6FIkgrFjQMJcXtYRq81HBAE6j+v0vglxsYRsa9MKv
	 qPEg2o5gx0pbL8bmwuNeDWOX+VM9Yd3Y25tYywRVY3kuf22tiPanMsyj6+v5ZD+WyfTQ9
	 J1WLYbznNXXbotMaEFQkibnXlzeGJ3Hcrdk6QpcIMHWSeuPg0lOeARJgxszgi8vOsvW1N
	 ISBUH1UmbQ6w4loIfHQkJ5HXc1Tyh87VtN6zopBGOmsGWKXsJWmlC+WC5MIQ6DdwJEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I+JAMbDT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B67AF606A31A
	for <bpf@vger.kernel.org>; Fri, 25 Dec 2026 13:36:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I+JAMbDT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 79DEF1F000D9;
	Fri, 25 Dec 2026 13:36:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798205780;
	bh=disewBiSSsIVlG41jnN2fBuRNSSsxDP+HYa5awj2y7M=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=I+JAMbDTFZ1EjQwuJmQcykmOIgYFcd42v5U6DDsModdcK+XNcRr8O3T8fyPtJD270
	 FI1xCuurqKNNHaPasHA9EVKuqhBF7hJElYQDtCmYQ4hRg9J4Nqh7Zty4JeL8rq6wAw
	 FdYhr9vECmrb9rVF6oFS/vmqpPxwUWyoM2avl/N5oHaSnHM4e7EeLQQG9O/iYNHdgF
	 ojz1QUYa4qlG+xtHOyFCdBOeMJVGcpd9+EmDTwnX516iJ4/jbQQ9lngC4HtCGbGlW5
	 hkdt2EvHEhojAtfXmBaKtyK8qJKNEbDyfmcVuwp4V0vpraMIZE7bm79LTzyez0lrRv
	 HM8dAJAYxRmKg==
Message-ID: <sashiko-outbox-288285@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf-next 11/15] bpf: Track the length of the packet in
 the equations
Reply-To: sashiko-reviews@lists.linux.dev
To: "Sebastian Drazsky" <sebastian@sebastiandrazsky.com>, bpf@vger.kernel.org
In-Reply-To: <20261225130949.55536-12-sebastian@sebastiandrazsky.com>
References: <20261225130949.55536-1-sebastian@sebastiandrazsky.com>
 <20261225130949.55536-12-sebastian@sebastiandrazsky.com>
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
Date: Fri, 25 Dec 2026 13:36:20 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] bpf: LoongArch64 KFENCE packet pointer can wrap 2^64 under
  MAX_PKT_PTR_OFF
- [Medium] bpf: O(X * S) scan and unbounded cost billing in
  pkt_len_has_number()
- [Low] bpf: forget_useless_equations() checks raw sym bounds for
  BPF_XREG_PKT_LEN
- [Low] bpf: BUILD_BUG_ON(MAX_PKT_LEN < KMALLOC_MAX_SIZE - 1) fails high
  MAX_ORDER
--

commit 0daff892996722d242eb6135d1d0b68e85451e6f
Author: Sebastian Drazsky <sebastian@sebastiandrazsky.com>

bpf: Track the length of the packet in the equations

This commit tracks the packet length (data_end - data) as an xreg in the
verifier's equation table so pointer comparisons and pointer differences
against data_end can be related across instructions and loops.

Link: https://lore.kernel.org/bpf/20230913122827.91591-1-gerhorst@amazon.de/

> diff --git a/include/linux/bpf_verifier.h b/include/linux/bpf_verifier.h
> index 1bce5a8f4fd89..f4a6b1caaf74d 100644
> --- a/include/linux/bpf_verifier.h
> +++ b/include/linux/bpf_verifier.h

[ ... ]

> @@ -3201,6 +3206,12 @@ static inline bool bpf_is_mem_insn(struct bpf_insn=
 *insn)
>   */
>  #define MAX_PKT_LEN	(BPF_MAX_VAR_OFF - 1)
> =20
> +/*
> + * A packet pointer with this offset does not wrap: no packet is in the =
last GB of the address
> + * space. On LoongArch vmalloc() and KFENCE can have addresses close to =
the end.
> + */
> +#define MAX_PKT_PTR_OFF	(IS_ENABLED(CONFIG_LOONGARCH) ? MAX_PACKET_OFF :=
 2 * MAX_PKT_LEN)
> +
>  #define CALLER_SAVED_REGS 6

[Severity: Medium]
Can a KFENCE-allocated packet buffer still wrap past 2^64 within
MAX_PACKET_OFF on 64-bit LoongArch?

With 4KB pages, CONFIG_KFENCE=3Dy, !CONFIG_KASAN, and a non-default
CONFIG_KFENCE_NUM_OBJECTS such as 253, aligning VMALLOC_END up to
VMEMMAP_ALIGN places KFENCE_AREA_END 8 KB below 2^64 and the highest
KFENCE object at 0xffffffffffffa000 (24 KB below 2^64).

Adding an offset within MAX_PACKET_OFF (0xffff) to a packet pointer in
that object wraps 64-bit arithmetic to a small address.  At runtime
p < data_end then evaluates true, while bpf_equations_jump() assumes no
wrap occurred and refines pkt_len and pointer-difference equations to
unsound bounds.

> diff --git a/kernel/bpf/equation.c b/kernel/bpf/equation.c
> index 6dda7117137ba..cb1afe5075f9d 100644
> --- a/kernel/bpf/equation.c
> +++ b/kernel/bpf/equation.c

[ ... ]

> @@ -514,6 +516,20 @@ static bool ptr_off_is_tracked(struct bpf_verifier_e=
nv *env, const struct bpf_re
>  	       !(reg->type & PTR_UNTRUSTED);
>  }
> =20
> +/* No register has the length of the packet, so its range is made here. =
It is not inlined. */
> +static noinline struct scalar *pkt_len_bounds(struct bpf_verifier_env *e=
nv)
> +{
> +	struct scalar *len =3D &env->eq_env->pkt_len;
> +
> +	/* The allocation has other data too, or a sk_msg helper checks the len=
gth */
> +	BUILD_BUG_ON(MAX_PKT_LEN < KMALLOC_MAX_SIZE - 1);
> +	scalar_set_unknown(len);
> +	len->var_off =3D tnum_range(0, MAX_PKT_LEN);
> +	len->r64 =3D cnum64_from_urange(0, MAX_PKT_LEN);
> +	len->r32 =3D cnum32_from_urange(0, MAX_PKT_LEN);
> +	return len;
> +}

[Severity: Low]
Will this BUILD_BUG_ON() break builds with a custom
CONFIG_ARCH_FORCE_MAX_ORDER?

KMALLOC_MAX_SIZE is 1UL << (MAX_PAGE_ORDER + PAGE_SHIFT), and
architectures like LoongArch and MIPS allow CONFIG_ARCH_FORCE_MAX_ORDER
above 13 with 64KB pages under CONFIG_FLATMEM (where the default 13 + 16
already sits at 29).  Setting CONFIG_ARCH_FORCE_MAX_ORDER=3D14 makes
KMALLOC_MAX_SIZE 1 GB and triggers a compile-time failure here.

[ ... ]

> @@ -1376,15 +1446,96 @@ void bpf_equations_fill(struct bpf_verifier_env *=
env, struct bpf_func_state *fra
>  	env->eq_env->fill_bits =3D size * BITS_PER_BYTE;
>  }
> =20
> +/* An equation relates the length of the packet to a number that is not =
a trip index */
> +static bool pkt_len_has_number(struct bpf_verifier_env *env)
> +{
> +	const struct bpf_verifier_state *st =3D env->cur_state;
> +	const struct bpf_xreg_equation *xreg_eq, *len, *trip;
> +	const struct bpf_sym_equation *sym_eq;
> +
> +	len =3D bpf_find_xreg_equation(&st->equations, BPF_XREG_PKT_LEN);
> +	trip =3D bpf_find_xreg_equation(&st->equations,
> +				      bpf_xreg(st->curframe, BPF_XREG_TRIP +
> +					       st->frame[st->curframe]->loop_stack_cnt - 1));
> +	if (!len)
> +		return false;
> +	for_each_xreg_equation(env, &st->equations, xreg_eq) {
> +		if (xreg_eq->is_ptr || (u32)xreg_eq->xreg >=3D BPF_XREG_TRIP ||
> +		    (trip && xreg_eq->sym =3D=3D trip->sym))
> +			continue;
> +		if (xreg_eq->sym =3D=3D len->sym)
> +			return true;
> +		for_each_sum(env, &st->equations, sym_eq)
> +			if (find_sym_pos(sym_eq, len->sym) < 3 &&
> +			    find_sym_pos(sym_eq, xreg_eq->sym) < 3)
> +				return true;
> +	}
> +	return false;
> +}

[Severity: Medium]
Does nesting for_each_sum() inside for_each_xreg_equation() cause
quadratic scanning and cost billing here?

for_each_sum() unconditionally scans all sym_equation_cnt entries and
charges sym_equation_cnt * BPF_COST_COPY to env->cost, even when len->sym
appears in zero sum equations, with no over_limit(env) check.  Both
callers (forget_pkt_len_after_trip() in bpf_equations_next_trip() and
add_distance_equation()) run before bpf_equations_clean(), so this can
inflate env->cost and push valid programs over the verification limit.

Checking xreg_eq->sym =3D=3D len->sym in one pass and then scanning
for_each_sum() once, only checking scalar xregs when len->sym is in
sym_eq (with an over_limit(env) check), would keep this linear in the
common case.

[ ... ]

> @@ -2280,7 +2497,11 @@ static void forget_useless_equations(struct bpf_ve=
rifier_env *env, struct bpf_ve
>  	forget_sym_equations(env, eqs, S32_MIN);
>  	next =3D eqs->xreg_equations;
>  	for_each_xreg_equation(env, eqs, xreg_eq) {
> -		if (xreg_eq->coef && !sym_has_one_use(scratch, xreg_eq->sym))
> +		/* the bounds of the packet length are only here, a register has its o=
wn */
> +		if (xreg_eq->coef && (!sym_has_one_use(scratch, xreg_eq->sym) ||
> +				      (xreg_eq->xreg =3D=3D BPF_XREG_PKT_LEN &&
> +				       (cnum64_smin(eqs->syms[xreg_eq->sym].r64) > 0 ||
> +					cnum64_smax(eqs->syms[xreg_eq->sym].r64) < MAX_PKT_LEN))))
>  			*next++ =3D *xreg_eq;
>  		else if (xreg_eq->coef)
>  			scratch[xreg_eq->sym].use_cnt =3D 0;

[Severity: Low]
Should this check the evaluated packet length rather than raw sym bounds?

substitute_sym() during normalization can give BPF_XREG_PKT_LEN a
non-zero off or negative coef, such as pkt_len =3D sym + 14.  Even when
pkt_len spans the full [0, MAX_PKT_LEN], sym spans [-14, MAX_PKT_LEN - 14],
so cnum64_smax() < MAX_PKT_LEN falsely retains the useless equation.

Keeping an unconstrained BPF_XREG_PKT_LEN entry leaves xreg_equation_cnt
non-zero and bypasses both pkt_jump_shows_nothing() and the empty-table
fast path in bpf_equations_jump().  Evaluating coef * sym + off via
eval_expr_nosync() before comparing against 0 and MAX_PKT_LEN would avoid
this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261225130949.5553=
6-1-sebastian@sebastiandrazsky.com?part=3D11
