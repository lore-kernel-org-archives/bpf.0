Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798205218;
	b=wroTZ18hSFpzfPbdaxHYFLhlpmmRconON3+HX2MIwIGnWXsWWL4pkow7MZOxN832DWus
	 Ox+4+FcA+ho9Vs9rGbMw3XbiWWRDnQ+j2qOZd6lmQFQOJeNh9lSbGwkB24fYzuPCFHckc
	 00TAzFV01kiSfYf/liGmyimbFYrenSS84+8kwj13dSqqxdveY3EWiIGz/hmz3FK2jGTwo
	 2SzpfgK6ZSBLIU+CyXlvNhAhWxZLR8t6Spu1l/AN28pIav+t41irGTosGqog1H87DKl+d
	 Hy7fLgqmxallRMYFlYjAkhAjHdN1PMtcYQ6xcmDyFn3t489LnTgdXMTUtyLwh7TXY0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798205218;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=SJniJHX+FsxtIvFapPw7ew/xzQkrBV1DUmwHGqUpzY4=;
	b=2Aqj4Ll2V8+zpiVOuL6sQR0+EVZQodiyPN4OfGoUgBNjYSoe7m7B4u2gScjYXMeYlxRc
	 RLvZBfVHDF/MD11OlEVrC6Ueyit0fk8Qz8Vc/mjSsdB0/Gqv0e0KIA0Hl7D40PhsstHVW
	 hVVbDlLbjp9TtUIz/tQxA2sruc/7/KOWesliNy5dK6/MExc6G8F9fcJS9ByCvv91V9yqC
	 s8EC3zKXC1sbjUvWP1AWTreR4ir0qWKtC/j0UvRoHMxVXLkWuK1DEj48r/mvDDZOcWs5V
	 Laa0rwLHr2QJokMG017jfX5WEyXv7IYKgcexUTd8PgtiAhLSNIimxZsBjJYsxbqyJCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hQecpEa+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D128606A31A
	for <bpf@vger.kernel.org>; Fri, 25 Dec 2026 13:26:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hQecpEa+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A2F3F1F000D9;
	Fri, 25 Dec 2026 13:26:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798205217;
	bh=SJniJHX+FsxtIvFapPw7ew/xzQkrBV1DUmwHGqUpzY4=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=hQecpEa+50T9rB9SWOT9wDFcfonYoJfVjztZlNHbnK4+AfEdnV95i0ABUytgGi1sC
	 VwN+rgMp5KJKyXOBP9LQbJZmn5B0S8m7itY4Njr8/snLw3vEbUUA8gX5mhVGvZwoQp
	 i4yDO7P82pLhUy0fe9tLD5YcGJ4kp4rn5U/32+X5A/wcxr1CXciE6zZ4n9ugstcOUr
	 J0VMc8of1mQFb2ac0Tb/9hg4KlMbiRPiFGF0ZPVmqnal5xODYS1cIGb2q9SPzjlur8
	 Igjtoj1ZSD7LZ1wX3yhNUKxm0WmCVo3sNzS3QH3/VwM2hULiqplBd5FZN1E3gf4cac
	 RUvVoL+odXMjg==
Message-ID: <sashiko-outbox-288277@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf-next 08/15] bpf: Keep the difference of two pointers
 into one object
Reply-To: sashiko-reviews@lists.linux.dev
To: "Sebastian Drazsky" <sebastian@sebastiandrazsky.com>, bpf@vger.kernel.org
In-Reply-To: <20261225130949.55536-9-sebastian@sebastiandrazsky.com>
References: <20261225130949.55536-1-sebastian@sebastiandrazsky.com>
 <20261225130949.55536-9-sebastian@sebastiandrazsky.com>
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
Date: Fri, 25 Dec 2026 13:26:57 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] bpf: join_pkt() early return zeroes range without clamping to
  pkt_min_len
- [Medium] bpf: pkt_range_falls() uses stale loop->peel_cnt instead of
  peeled_cnt
- [Low] bpf: subs_ptrs() passes BPF_REG_FP to bpf_xreg_in_data_deps()
- [Low] bpf: unchecked pkt_bytes_left() overflows s64 in
  pkt_range_falls()
--

commit 608f037126d0397f244f7586eae783136044cdcc
Author: Sebastian Drazsky <sebastian@sebastiandrazsky.com>

bpf: Keep the difference of two pointers into one object

This commit records an offset-difference equation when subtracting two
pointers to the same object, and zeroes a shrinking packet pointer range
after 16 loop trips during widening joins.

> diff --git a/kernel/bpf/equation.c b/kernel/bpf/equation.c
> index 37afcd770a0c7..89a9610472551 100644
> --- a/kernel/bpf/equation.c
> +++ b/kernel/bpf/equation.c
> @@ -1511,6 +1511,31 @@ u16 bpf_args_with_equation(const struct bpf_verifi=
er_state *st)
>  	return args;
>  }
> =20
> +/*
> + * A pointer minus a pointer to the same object: the result is a number,=
 'off - off'. A loop can
> + * need more trips to find its range, so wait until an unproven insn nee=
ds it. @insn is "r1 -=3D r2".
> + */
> +static bool subs_ptrs(struct bpf_verifier_env *env, const struct bpf_ins=
n *insn)
> +{
> +	const struct bpf_verifier_state *st =3D env->cur_state;
> +	const struct bpf_reg_state *dst, *src;
> +
> +	if (st->speculative || insn->dst_reg > BPF_REG_FP || insn->src_reg > BP=
F_REG_FP)
> +		return false;
> +	dst =3D &cur_regs(env)[insn->dst_reg];
> +	src =3D &cur_regs(env)[insn->src_reg];
> +	if (dst->type =3D=3D SCALAR_VALUE ||
> +	    !ptr_off_is_tracked(env, dst) || !ptr_off_is_tracked(env, src) ||
> +	    !bpf_same_memory_origin(dst, src))
> +		return false;
> +	if (env->path_sensitive ||
> +	    (bpf_xreg_in_data_deps(env, st, st->curframe, insn->dst_reg) &&
> +	     bpf_xreg_in_data_deps(env, st, st->curframe, insn->src_reg)))
> +		return true;
> +	env->imprecise |=3D !env->err;
> +	return false;
> +}

[Severity: Low]
Can passing BPF_REG_FP to bpf_xreg_in_data_deps() miss rX -=3D r10?

XREG_STACK_ARGS aliases BPF_REG_FP in precision.h, and compute_insn_deps()
excludes R10 from XREG_REGS, setting bit XREG_STACK_ARGS only for stack
arguments.  For rX -=3D r10 in a function without stack arguments in
data_deps, no equation is recorded and env->imprecise is set on every pass.

Rejecting insn->dst_reg >=3D BPF_REG_FP and skipping the data_deps lookup
when insn->src_reg =3D=3D BPF_REG_FP would avoid testing XREG_STACK_ARGS.

[ ... ]

> diff --git a/kernel/bpf/join.c b/kernel/bpf/join.c
> index 1383eb531567a..8c388cd55641d 100644
> --- a/kernel/bpf/join.c
> +++ b/kernel/bpf/join.c
> @@ -107,21 +107,39 @@ static u32 join_pkt_id(struct bpf_verifier_env *env=
, const struct bpf_reg_state
>  	return new.id;
>  }
> =20
> +/*
> + * A loop can take from the bytes that are left in each trip, for as lon=
g as the pointer has a
> + * limit. No check in the loop is for this pointer, so there is no other=
 end:
> + *	loop { if (p - data > 4000) break; p++; }
> + * The first trips can show what the paths of the body leave. Then do no=
t follow it further.
> + */
> +static bool pkt_range_falls(const struct join *j, const struct bpf_reg_s=
tate *old,
> +			    const struct bpf_reg_state *src)
> +{
> +	const struct loop_stack_entry *top =3D bpf_top_loop(j->dst->frame[j->ds=
t->curframe]);
> +
> +	/* a join at the entry of a function has call_loop, that is not on the =
stack */
> +	return top && top->loop =3D=3D j->leftover_loop && j->widen &&
> +	       pkt_bytes_left(src) < pkt_bytes_left(old) && top->trip > top->lo=
op->peel_cnt + 16;
> +}

[Severity: Low]
Should pkt_range_falls() check pkt_has_bytes_left() before calling
pkt_bytes_left()?

When a widened packet pointer with reg_smax() =3D=3D S64_MAX takes a
p > data_end branch, mark_pkt_end() sets reg->range =3D BEYOND_PKT_END (-2).
Evaluating pkt_bytes_left() then computes (s64)(-2) - S64_MAX, underflowing
s64 and comparing wrapped or sentinel values as byte counts.

Guarding with pkt_has_bytes_left(old) && pkt_has_bytes_left(src) (and
testing top->trip first) avoids the underflow and matches the other callers.

[Severity: Medium]
Does comparing top->trip against top->loop->peel_cnt + 16 lose the 16-trip
grace period during peel-expansion passes?

try_peel_trip() peels up to loop->max_peel_cnt and updates
loop->this_pass.peeled_cnt, while loop->peel_cnt is only updated at pass
end in bpf_partition_more().  After peeling more than peel_cnt + 16 trips,
top->trip already exceeds peel_cnt + 16 on the first leftover widening join.

Zeroing dst->range on that first leftover join can break a valid leftover
access, and if peeling exhausted loop budget, bpf_partition_more() calls
undo_loop() without updating peel_cnt.  Using top->loop->this_pass.peeled_c=
nt
(like check_held_in_leftover()) preserves the 16-trip window.

>  /* The bytes that are left after the pointer in both states are left in =
the join */
>  static void join_pkt(struct join *j, struct bpf_reg_state *dst, const st=
ruct bpf_reg_state *src)
>  {
>  	struct bpf_reg_state old =3D *dst;
>  	struct cnum64 both =3D cnum64_union(old.r64, src->r64);
> +	bool falls =3D pkt_range_falls(j, &old, src);
> =20
>  	dst->id =3D join_pkt_id(j->env, &old, src);
>  	join_range(j, dst, src);
>  	dst->pkt_min_len =3D min(pkt_min_len(&old), pkt_min_len(src));
>  	if (old.r64.size =3D=3D dst->r64.size && src->r64.size =3D=3D dst->r64.=
size) {
>  		if (old.range !=3D src->range)
> -			dst->range =3D max(min(old.range, src->range), 0);
> +			dst->range =3D falls ? 0 : max(min(old.range, src->range), 0);
>  		return;
>  	}

[Severity: Medium]
Does this early return drop dst->pkt_min_len when falls is true?

The fallthrough path clamps dst->range to dst->pkt_min_len after zeroing
it, while this path returns immediately with dst->range =3D 0.  Because
check_packet_access() checks reg->range directly, this regression can
reject valid accesses within [0, pkt_min_len) that previously loaded.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261225130949.5553=
6-1-sebastian@sebastiandrazsky.com?part=3D8
