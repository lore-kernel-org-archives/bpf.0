Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797896820;
	b=wSAILJZkouvK0ZjQnN1egqeNLZ77noBW4xGz5AUxdYRJkN+WXDerXCXoMp740MIOKHio
	 ftDXUnrhNFmGYv4RbmFKtwtDiFsJn4BP8YDUDslU+VfojgjBr1NsHTZ6EwvL0KDIjaeJc
	 SYoIJe1wASxxJ7dRX0o3La22DZs+q248XE4uvWVes0yP43Knb3/rYBDAggNt6dE3vGdfR
	 8KooCaZnn/nZaj3aNiUbDE65sxphEpqVtQvLwjSnKmsnLaEnrxd3rxUI/FtUwGImazG7M
	 IycJHnGkhb636orLvCYMA63HYCo7mHRn2/SjgY0OF7mlY2Ufpv2ORFavqHCXMFE2fSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797896820;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=0WH0NTaTfElfbETgcQzV9SVpkCtnweNlwuBvE+3YVcY=;
	b=bOXPr0I6NH/4i/NkYHhYMoJgY/lWGVz4lNSNfPA4848wbCZYFKYEkr4HVX3UGTJ4X5oZ
	 X/S9eNBvbqQ7WbHxLwu4UpccNDaYMUIUVqeiktPRPDriIOswXCjRMHBIu09MI8Q1ZAqW3
	 ES64i2wGIHqeso4ey3z3n+ZQiU4vpERwI7ethCb9+z8LCjIs37hWCwZ2iuws4/jxqOcRI
	 OaJezr8y4fK4bPJdDcPr2DMc8dUnuwnrLgFPYxCobUij3rjEsZjYqxawxZaqEqX9pEjMD
	 jo3wPYZxDSQiVKrz/jOcE2yH/0yf7xkfThq+bQTUNjgfEz/eeHJUkrMqEQ4DhGm30qQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GVNz2dhK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0057606A334
	for <bpf@vger.kernel.org>; Mon, 21 Dec 2026 23:47:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GVNz2dhK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 98A721F000D9;
	Mon, 21 Dec 2026 23:47:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797896820;
	bh=0WH0NTaTfElfbETgcQzV9SVpkCtnweNlwuBvE+3YVcY=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=GVNz2dhKnaOecEAVa4A/5JJ6834UdFrNKwgANXDjwbts2R/df/a6zy72pkfw1FvmK
	 MJtRSNL685gYziZZNyhWzZaGIpJ8TayDpDwqkpridZsAXOdowcbAcG0pWG5cj/14/l
	 lw4KjjhgJ5RdjjIDIUGCthUUd6Njam1QF76wjTeGvM6Wmiz5s83j1U7Vx9SzIm2g71
	 d320Tfl+op9coTFt1QOO2djHHOPQCasOsxxRCE5RViKUgFMUUyMolb2W3iml7ebwV0
	 ihzJt4M6uGSqihvsH+sUG1h82V9PdBQM2KtiBO69BdSp+H15PwkSUD9pDVqlAuURNo
	 F3xqkjAwyVj2A==
Message-ID: <sashiko-outbox-283497@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf-next 1/2] bpf: Keep the difference of two numbers
 that a jump compares
Reply-To: sashiko-reviews@lists.linux.dev
To: "Swarn Priya" <priya13swarn@gmail.com>, bpf@vger.kernel.org
In-Reply-To: <20261221232806.4149866-2-priya13swarn@gmail.com>
References: <20261221232806.4149866-1-priya13swarn@gmail.com>
 <20261221232806.4149866-2-priya13swarn@gmail.com>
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
Date: Mon, 21 Dec 2026 23:47:00 +0000

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [Medium] bpf: unconditional diff equation creation in
  bpf_equations_jump()
- [Medium] bpf: shared equation_added skips forget_sym_equations() on
  other_branch
- [Medium] bpf: missing speculative guard in bpf_equations_jump()
- [Low] bpf: add_diff() and jump_operand_sym() duplicate existing
  equation helpers
- [Low] bpf: jump_operand_sym() allocates syms before over_limit() check
  in add_diff()
- [Low] bpf: add_diff() calls propagate_bounds() without marking new sym
  refined
--

commit 94305ee629825a1b0677985f18afa45eeba8f1bc
Author: Swarn Priya <priya13swarn@gmail.com>

bpf: Keep the difference of two numbers that a jump compares

This commit updates bpf_equations_jump() to record a new sym and difference
equation d =3D a - b when a conditional jump compares two registers whose
difference is not already tracked and is exact in 64 bits.

> diff --git a/kernel/bpf/equation.c b/kernel/bpf/equation.c
> index c84ebcba9486b..2003278fe4e88 100644
> --- a/kernel/bpf/equation.c
> +++ b/kernel/bpf/equation.c

[ ... ]

> +/* Like assign_sym(), in @st: give @xreg a sym if its expr is @xreg itse=
lf */
> +static bool jump_operand_sym(struct bpf_verifier_env *env, struct bpf_ve=
rifier_state *st, u64 xreg,
> +			     struct expr *expr, bool is_ptr)
> +{
> +	if (!expr->coef || var_is_sym(expr->var))
> +		return true;
> +	if (expr->var !=3D xreg)
> +		return false;
> +	expr->var =3D bpf_new_sym(env, &st->equations, bpf_find_var_bounds(env,=
 st, xreg, &is_ptr));
> +	if (!var_is_sym(expr->var))
> +		return false;
> +	bpf_set_xreg_equation(env, &st->equations, xreg, expr, is_ptr);
> +	return true;
> +}
> +
> +/*
> + * "@a - @b @op 0" holds and no sym is @a - @b: make one, in the range t=
he jump gives, so that a
> + * bound found later for one of @a and @b reaches the other.
> + *	if (x < y) goto l; if (y > 64) goto l; ... x		d =3D x - y < 0, so x <=
 64
> + */
> +static void add_diff(struct bpf_verifier_env *env, struct bpf_verifier_s=
tate *st, int idx,
> +		     const struct expr *a, const struct expr *b, u8 op)
> +{
> +	struct scalar bounds, zero, sa, sb;
> +	u64 d;
> +
> +	if (op =3D=3D BPF_JNE || !var_is_sym(a->var) || !var_is_sym(b->var) || =
a->var =3D=3D b->var ||
> +	    over_limit(env))
> +		return;
> +	bpf_eval_expr(env, st, a, &sa);
> +	bpf_eval_expr(env, st, b, &sb);
> +	scalar_add_scaled(&bounds, &sa, &sb, -1);
> +	scalar_bounds_sync(&bounds);

[Severity: Low]
Can jump_operand_sym() and add_diff() reuse assign_sym() and
bpf_eval_diff() instead of duplicating them?

jump_operand_sym() only differs from assign_sym() by taking st instead of
using env->cur_state, and its is_ptr parameter is never read before
bpf_find_var_bounds() overwrites it.

In add_diff(), calling bpf_eval_expr() on both operands followed by
scalar_add_scaled() and scalar_bounds_sync() reimplements bpf_eval_diff(),
with extra intermediate syncs and BPF_COST_XREG charges even when bounds
is unknown.

> +	scalar_set_const(&zero, 0);
> +	scalars_refine_cond_op(&bounds, &zero, op, false);
> +	if (!scalar_intersect(&bounds, &bounds, 64)) {
> +		st->equations.infeasible =3D true;
> +		return;
> +	}
> +	d =3D bpf_new_sym(env, &st->equations, &bounds);
> +	if (env->no_mem || d =3D=3D VAR_NONE)
> +		return;
> +	if (!bpf_add_sym_equation(env, &st->equations, (struct bpf_sym_equation=
){
> +			{ -1, a->coef, -b->coef }, { d, a->var, b->var }, idx, a->off - b->of=
f }))
> +		return;

[Severity: Medium]
Will calling bpf_add_sym_equation() from bpf_equations_jump() skip
forget_sym_equations() on other_branch?

check_cond_jmp_op() calls bpf_equations_jump() on this_branch and then
other_branch for the same jump, while env->eq_env->equation_added is only
cleared in bpf_equations_before_insn().  Once this_branch sets
equation_added in append_sym_equation(), other_branch skips cleanup.

On revisited loop jumps, stale equations accumulate in
other_branch->equations between cleanups, inflating copy and scan costs and
displacing newer equations in normalize_equations().  Resetting
env->eq_env->equation_added in bpf_equations_jump() avoids this.

> +	propagate_bounds(env, st, false);
>  }

[Severity: Low]
Is this propagate_bounds() call a no-op?

Before add_diff() runs, either propagate_bounds() already cleared all
refined_sweep flags or no xreg equations existed, and refine_diff()
returned false.  bpf_new_sym() initializes refined_sweep to 0 and neither
jump_operand_sym() nor add_diff() calls mark_sym_refined().

As a result, propagate_bounds() scans all syms and charges
eqs->sym_cnt * BPF_COST_SCAN only to return immediately with
refined_cnt =3D=3D 0.  Should add_diff() call mark_sym_refined() on d before
propagating, or drop the propagate_bounds() call?

[ ... ]

> @@ -1008,9 +1059,8 @@ void bpf_equations_jump(struct bpf_verifier_env *en=
v, struct bpf_verifier_state
>  	refine_from_reg(env, st, insn->dst_reg);
>  	if (src_is_reg)
>  		refine_from_reg(env, st, insn->src_reg);
> -	if (!st->equations.xreg_equation_cnt)
> -		return;
> -	propagate_bounds(env, st, false);
> +	if (st->equations.xreg_equation_cnt)
> +		propagate_bounds(env, st, false);

[Severity: Medium]
Should bpf_equations_jump() skip equation creation when st->speculative is
set?

When CAP_BPF is held without CAP_PERFMON, env->eq_env is allocated while
speculative simulation stays active.  Removing the !xreg_equation_cnt early
return lets speculative states reach jump_operand_sym() and add_diff(),
which allocate a 1024-byte buffer via realloc_equations().

Every other equation producer skips st->speculative, and
bpf_equations_clean() zeroes the counts on speculative states at the next
instruction or bpf_flow_deliver() without freeing the buffer.  The dead
capacity remains charged to env->mem by bpf_equations_bytes().

[ ... ]

> @@ -1030,7 +1080,16 @@ void bpf_equations_jump(struct bpf_verifier_env *e=
nv, struct bpf_verifier_state
>  		op =3D bpf_signed_opcode(op);
>  		jmp32 =3D false;
>  	}
> -	refine_diff(env, st, &a, &b, op, jmp32);
> +	/*
> +	 * "a - b op 0" is exact in 64 bits: a 64-bit jump, or the difference d=
oes not wrap (above),
> +	 * or an equality of two numbers that fit in 32 bits
> +	 */
> +	if (!refine_diff(env, st, &a, &b, op, jmp32) && op !=3D BPF_JNE &&
> +	    (BPF_CLASS(insn->code) =3D=3D BPF_JMP || !jmp32 ||
> +	     scalars_fit_in_bits(scalar_of(dst), scalar_of(src), 32)) &&
> +	    jump_operand_sym(env, st, bpf_reg_to_xreg(st, insn->dst_reg), &a, i=
s_ptr) &&
> +	    jump_operand_sym(env, st, bpf_reg_to_xreg(st, insn->src_reg), &b, i=
s_ptr))
> +		add_diff(env, st, idx, &a, &b, op);

[Severity: Medium]
Could creating diff equations unconditionally on pass 0 regress verification
time and memory usage on large programs?

add_distance_equation() gates non-equality jump diff equations behind
tests_rest() (env->path_sensitive or bpf_xreg_in_data_deps()) and calls
bpf_equations_clean().  This path creates syms and a retained diff equation
for every qualifying two-register jump without data_deps or liveness checks.

Once sym_cnt becomes non-zero, bpf_equations_copy() loses its
zero-allocation fast path and allocates via kvmalloc(), and
bpf_equations_subsume() loses its empty-equations fast path, increasing
verification latency, memory churn, and -E2BIG rejections.

[Severity: Low]
Should over_limit(env) be checked before calling jump_operand_sym()?

When over_limit(env) is true, bpf_find_next_diff() returns false
immediately, so !refine_diff() succeeds and jump_operand_sym() allocates up
to two syms and xreg equations (potentially calling realloc_equations())
before add_diff() checks over_limit(env) and returns.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221232806.4149=
866-1-priya13swarn@gmail.com?part=3D1
