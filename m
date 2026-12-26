Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798292431;
	b=o4ufgRyUZpJYBaEN1eSGUloPhyfMqI6mLFqTkEMOT5kO1oo9Y/uSQaQCSoDPelCB+kaV
	 mmu46NkgGNflU6Faw3NrfvBj6ZypYyL3sxJnhtIfwpRmnUnuhMJ84lV0gtnxV/QtovGdR
	 +wCIwQwuufbTanWgqq4bP2RBuCZDsDepaUzNPGMEfybqVftt9fJHXFlFHuZcSuZ2hnpe/
	 Kd9UVeGh3tzQQeUAp1ymeyX/y5N2SrKMrvdhC5XGD2YfFQmMUT3wYW4OYM+ZlAdoGg3VA
	 IkkPfTtBpY6CBWqtrbqky+NNF9dfKvvMJ3a5dtXbVXovExX1J95Qf1MulQRJq+ssxKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798292431;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ivzxUvlaNgF+rCI5AqcFlj7+owjKQK1PK/mRNDd201Q=;
	b=cTtvxaI8HSW/YcKAS4r5nkMCnITrmQzIa5x6q6Ohqg7DjOVLQKy3MbT7601YyrVRBEi8
	 wHCCILP3BAIbRSUV8b3zzzPmf/nlKgiRrTdECuWaEZaxqz1Zy7v9msXHN7XSOX/JW6m+X
	 ozzPPBaf0r/YNfZUC4jZ3WotLrlXA7OU3RvIMaMbjrVwrVglXRPOeGLIg/4b6uMxh/O+h
	 FUgMnN8jI3MO0Grcs7x5CIyZl4Jqx38uW5i2eMKq0R77cx4EfqX5og607STc4yLktxSYA
	 9hc3R0aR+4txpxkN+NwJSP7varoldbF/Sxuhk8zhWqJ0oVAuiVDyAGpeVtxLsQI8W9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NMVKIH2p;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84D79606A31A
	for <bpf@vger.kernel.org>; Sat, 26 Dec 2026 13:40:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NMVKIH2p
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1CE201F000DA;
	Sat, 26 Dec 2026 13:40:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798292431;
	bh=ivzxUvlaNgF+rCI5AqcFlj7+owjKQK1PK/mRNDd201Q=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=NMVKIH2pVefK37cr9d64eF9rqw7vMMXfaLXyuTY2a7I+NcolaWsQztPIM5usnk9zu
	 Bc279YTpYmE2rg/vhRIZY0wOfHLareoWCzTdzPSo4h0OBQuqAvDcg2OG7ZEDLHRShq
	 pxoFOVtG/sjKMnyfyO+iM4C/haiKPlTXcxG1Gn0FCgMbLgzWCx4BSmL3mRq2vt1AX4
	 5fm7uCNQy/n8jbSl5z8nVDK7e/KYN5AuNCwsh9CQ1zsEplDuAQWEEPygTUFqjK9pQA
	 cyuKIXxnEVldupnPhtcPGb9JYHwpZcpj+mo6pKJKcSoDacJmV+W13AAYdvO8QzCnxG
	 lI8Hpa2CoVb1Q==
Message-ID: <sashiko-outbox-288976@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf-next v2 07/15] bpf: Relate two numbers that a jump
 compares
Reply-To: sashiko-reviews@lists.linux.dev
To: "Sebastian Drazsky" <sebastian@sebastiandrazsky.com>, bpf@vger.kernel.org
In-Reply-To: <20261226132126.95296-8-sebastian@sebastiandrazsky.com>
References: <20261226132126.95296-1-sebastian@sebastiandrazsky.com>
 <20261226132126.95296-8-sebastian@sebastiandrazsky.com>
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
Date: Sat, 26 Dec 2026 13:40:30 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] bpf: add_distance_equation() runs bpf_equations_clean() on
  every peeled trip
- [Low] bpf: needs_distance() scans equation tables before checking
  data_deps
--

commit 7ff2efbeecf76cbee6d0e716c9aedf089bbe0e94
Author: Sebastian Drazsky <sebastian@sebastiandrazsky.com>

bpf: Relate two numbers that a jump compares

This commit generalizes add_distance_equation() so inequality jumps
between two scalars or two pointers into one object can create a
difference equation, bounded by heuristics in needs_distance() and
per-loop register masks from bpf_compute_live_registers().

> diff --git a/kernel/bpf/equation.c b/kernel/bpf/equation.c
> index fce9cf09c4afb..082e0b92e5b17 100644
> --- a/kernel/bpf/equation.c
> +++ b/kernel/bpf/equation.c

[ ... ]

> +static bool needs_distance(struct bpf_verifier_env *env, const struct bp=
f_insn *insn)
>  {
>  	const struct bpf_verifier_state *st =3D env->cur_state;
> -	const struct bpf_xreg_equation *xreg_eq, *trip;
> -	u32 i;
> +	const struct bpf_reg_state *regs =3D st->frame[st->curframe]->regs;
> +	const struct bpf_reg_state *dst =3D &regs[insn->dst_reg], *src =3D &reg=
s[insn->src_reg];
> +	const struct loop_stack_entry *e =3D bpf_top_loop(st->frame[st->curfram=
e]);
> +	bool has_rest =3D is_rest(st, insn->dst_reg) || is_rest(st, insn->src_r=
eg);
> +	u16 operands =3D BIT(insn->dst_reg) | BIT(insn->src_reg);
> =20
> -	xreg_eq =3D bpf_find_xreg_equation(&st->equations, bpf_reg_to_xreg(st, =
rest));
> -	if (!xreg_eq || xreg_eq->is_ptr || xreg_eq->coef > 0)
> +	/* the range of the other operand shows it all */
> +	if (tnum_is_const(dst->var_off) || tnum_is_const(src->var_off))
>  		return false;
> -	for (i =3D 0; i < st->frame[st->curframe]->loop_stack_cnt; i++) {
> -		trip =3D bpf_find_xreg_equation(&st->equations,
> -					      bpf_xreg(st->curframe, BPF_XREG_TRIP + i));
> -		if (trip && trip->sym =3D=3D xreg_eq->sym)
> -			return false;
> -	}
> -	if (env->path_sensitive || bpf_xreg_in_data_deps(env, st, st->curframe,=
 len))
> -		return true;
> +	/* a distance to a number that is gone shows nothing */
> +	if (!(number_is_used(env, insn, insn->dst_reg) &&
> +	      number_is_used(env, insn, insn->src_reg)))
> +		return false;
> +	/*
> +	 * low and high of a binary search: each trip gets both and changes the=
m, so no trip
> +	 * index bounds them, and nothing uses how far they are from each other.
> +	 */
> +	if (dst->type =3D=3D SCALAR_VALUE && e && !(operands & e->loop->sub_reg=
s) &&
> +	    !has_rest &&
> +	    !(operands & ~(e->loop->def_regs &
> +			   env->insn_aux_data[e->loop->header].live_regs_before)))
> +		return false;
> +	/*
> +	 * The loop does not write the numbers: all trips go the same way, and =
no copy needs it.
> +	 * With rest =3D 64 - (a + b) there can be a and b and no copy.
> +	 */
> +	if (e && e->loop->kind =3D=3D BPF_LOOP_JUMPS &&
> +	    !(e->loop->def_regs & operands) && !has_rest &&
> +	    !reg_has_copy(env, insn->dst_reg) && !reg_has_copy(env, insn->src_r=
eg))
> +		return false;
> +	if (env->path_sensitive ||
> +	    bpf_xreg_in_data_deps(env, st, st->curframe, insn->dst_reg) ||
> +	    bpf_xreg_in_data_deps(env, st, st->curframe, insn->src_reg))
> +		return dst->type !=3D SCALAR_VALUE || !st->frame[st->curframe]->loop_s=
tack_cnt ||
> +		       bpf_find_xreg_equation(&st->equations,
> +					      bpf_reg_to_xreg(st, insn->dst_reg)) ||
> +		       bpf_find_xreg_equation(&st->equations,
> +					      bpf_reg_to_xreg(st, insn->src_reg));
>  	env->imprecise |=3D !env->err;
>  	return false;
>  }

[Severity: Low]
Can needs_distance() avoid scanning the equation tables when neither
operand is in data_deps?

Before checking env->path_sensitive or bpf_xreg_in_data_deps(),
needs_distance() calls number_is_used() and reg_has_copy(), which walk
xreg_equations and sym_equations via for_each_xreg_equation() and
for_each_sym_equation().  Both macros unconditionally charge
BPF_COST_COPY times the table length against env->cost.

When neither operand is in data_deps (as in pass 0 when
env->precision->data_deps is NULL) and env->imprecise or env->err is
already set, needs_distance() always returns false and the
env->imprecise update is a no-op, so those scans only inflate env->cost
and per-loop budgets.

Checking env->path_sensitive || bpf_xreg_in_data_deps() first and
returning early when neither holds and env->imprecise || env->err is
already set would avoid the wasted scans and cost charges.

[ ... ]

> @@ -1423,13 +1495,12 @@ static void add_distance_equation(struct bpf_veri=
fier_env *env, const struct bpf
>  	struct equation_pos pos =3D {};
>  	u8 op =3D BPF_OP(insn->code);
>  	bool is_ptr, is_eq =3D op =3D=3D BPF_JEQ || op =3D=3D BPF_JNE;
> +	/* the first trip, or a trip that stands for all */
> +	bool eq_in_loop =3D is_eq && e && !(e->peeled && e->trip);
> =20
>  	if (op =3D=3D BPF_JSET || !compares_numbers(st, insn))
>  		return;
> -	if (is_eq && (!e || (e->peeled && e->trip)))
> -		return;
> -	if (!is_eq && !tests_rest(env, insn->dst_reg, insn->src_reg) &&
> -	    !tests_rest(env, insn->src_reg, insn->dst_reg))
> +	if (!eq_in_loop && (is_eq || !needs_distance(env, insn)))
>  		return;
>  	bpf_equations_clean(env, st);

[Severity: Medium]
Does this call bpf_equations_clean() on every peeled trip of an
inequality loop?

Unlike eq_in_loop, needs_distance() does not skip peeled trips after
trip 0, so a loop check like for (i =3D 0; i < n; i++) reaches
bpf_equations_clean() on every peeled trip.  Loop-body updates clear
eqs->normalized, so each trip runs the full normalize_equations() pass.

That defeats the amortized cleaning in bpf_equations_before_insn(),
only for bpf_find_next_diff() to find the difference equation already
created on trip 0 and return without adding anything.  It inflates
verification cost and the risk of hitting -E2BIG on peeled loops.

Checking whether a difference equation already exists via
bpf_xreg_expr() and bpf_find_next_diff() before calling
bpf_equations_clean() would avoid these redundant normalizations.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261226132126.9529=
6-1-sebastian@sebastiandrazsky.com?part=3D7
