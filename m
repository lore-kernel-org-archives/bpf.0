Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798292735;
	b=Vaw9LyTn6LRPiHyNUeKmn8hVq7JREuYKk6vmUB0WTRuGBzv7m0kdNk0BXOTWz7K6iOEE
	 jNYeeg1o3Tig2EOXXmDHOia+e2tuW65FVVThyfBPjmpxM17X1BZliNSO9pEzodG252bx8
	 iTjY7a4gd7ACRKpgrRSzuRP3xYKINGNWtFaSFhEkUPuvLbKiSFyYENzUZcnmfOYlJxAMQ
	 aBdZUvqjm9smW9KGiC6Blo4RF2Npoly+7tD+xyHWIzP3pxjE1LSmhCFHHIYw7RZZGHQzx
	 eadWMMkWxRgykInI6YiqKAqJbNPt5rmxbPXGZTRLG3RYhDbFOCCfMqK/h3DP43zPm2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798292735;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=6JRAEl/59VfZ2H8A4D6W0+mTJEfCMvp7hIQBgAhKxec=;
	b=i2w2viwX8akleovIqviRBJm7qlf4qrigPic7PcAlMCEufjpulqxyN/mfcOwMyChe0hbI
	 7BFK/i6FKkSSWv5BqOysRbsj+E7ry3ed5PFqdZxoakOeyYuiZtQgZNnJW2fh7qPA1HRZ6
	 gnuWVx5auSFNheDOUM4uvxe0sat/R6USEA8pOqpz4PZDjrAbEeXQQUN7oa35aFVDUbJoQ
	 diMi4zsZZgNph54q4n5hobU2oTA1/4K6DYpfEZeaD23Y+cSfBW24ALsWsb2bRslnXTb73
	 zw8hWAHepAqXiSW2CF89pjQeTNIiM4CIqJhTdElRcOOfSe2MvXDhqUxY9VwqhL5QAZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kgbQKPFF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98961606A31A
	for <bpf@vger.kernel.org>; Sat, 26 Dec 2026 13:45:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kgbQKPFF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 135761F000DE;
	Sat, 26 Dec 2026 13:45:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798292735;
	bh=6JRAEl/59VfZ2H8A4D6W0+mTJEfCMvp7hIQBgAhKxec=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=kgbQKPFF+eGFml47/0ZTmAWmvlheTxB3bJZHQZQVc17aqbC48vhv8tDRa0ONqI6M7
	 3TJQfKKZdSqKgfvz1ow1f7WmzuWSpP/l1OBwwbp77zlRQVEAi1BoooKjWHtXsxSKQi
	 xc0fywUm4t/CoZ8CXeUOMCCVBWmzMUBVTOqE2Stp3rzA7uTw9YjIEvp5VcopxeRv2S
	 fXJblsH5i8wI2aSjIXPSosttjOk4Z6aelVUaoDCPcpxia8dpNx0wya/ZG5JxYUG8qn
	 ZhnWF7+SO21FFgnSiKMPV9xFtyWGInQK23E7pLJAb22dbvIF9IzqPveDRV5UWDRTbC
	 W8GlF8kmmXzDQ==
Message-ID: <sashiko-outbox-288985@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf-next v2 11/15] bpf: Track the length of the packet
 in the equations
Reply-To: sashiko-reviews@lists.linux.dev
To: "Sebastian Drazsky" <sebastian@sebastiandrazsky.com>, bpf@vger.kernel.org
In-Reply-To: <20261226132126.95296-12-sebastian@sebastiandrazsky.com>
References: <20261226132126.95296-1-sebastian@sebastiandrazsky.com>
 <20261226132126.95296-12-sebastian@sebastiandrazsky.com>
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
Date: Sat, 26 Dec 2026 13:45:34 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] bpf: LoongArch64 KFENCE packet pointer can wrap 2^64 under
  MAX_PKT_PTR_OFF
- [Low] bpf: quadratic scans in pkt_len_has_number() and
  forget_pkt_len_after_trip()
--

commit ed740cede63a474fc4689afa74964d4e8eb3f667
Author: Sebastian Drazsky <sebastian@sebastiandrazsky.com>

bpf: Track the length of the packet in the equations

This commit tracks the packet length (data_end - data) as an xreg in the
verifier's equation tables, allowing conditional jumps and pointer
subtractions on packet pointers to relate pointer offsets to the packet
length.

Link: https://lore.kernel.org/bpf/20230913122827.91591-1-gerhorst@amazon.de/

> diff --git a/include/linux/bpf_verifier.h b/include/linux/bpf_verifier.h
> index 3da8b7eebebd7..aff8e31ada765 100644
> --- a/include/linux/bpf_verifier.h
> +++ b/include/linux/bpf_verifier.h

[ ... ]

> @@ -3203,6 +3208,12 @@ static inline bool bpf_is_mem_insn(struct bpf_insn=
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
Can a packet pointer on 64-bit LoongArch still wrap 2^64 within
MAX_PKT_PTR_OFF (MAX_PACKET_OFF =3D 64 KB)?

In arch/loongarch/include/asm/pgtable.h, VMALLOC_END leaves a PMD_SIZE
gap below VMEMMAP_SIZE + KFENCE_AREA_SIZE, but vmemmap aligns
VMALLOC_END upward to VMEMMAP_ALIGN (at least PMD_SIZE).

When KFENCE_AREA_SIZE is just below a PMD_SIZE multiple (for example
CONFIG_KFENCE_NUM_OBJECTS=3D253 with 4KB pages and no KASAN), that
alignment cancels nearly the entire gap and places the top KFENCE
object page at 0xffffffffffffa000, only 24 KB below 2^64.

If a packet buffer is sampled into that slot, adding an offset in
0x6000..0xffff wraps past 2^64.  Unsigned comparisons like p < data_end
then evaluate true at runtime while bpf_equations_jump() assumes no
wrap, corrupting pkt_len and scalar bounds derived from packet pointers.

[ ... ]

> diff --git a/kernel/bpf/equation.c b/kernel/bpf/equation.c
> index 6784e27706d3e..45df469715095 100644
> --- a/kernel/bpf/equation.c
> +++ b/kernel/bpf/equation.c

[ ... ]

> @@ -1400,15 +1477,103 @@ void bpf_equations_fill(struct bpf_verifier_env =
*env, struct bpf_func_state *fra

[ ... ]

> +/* An equation relates the length of the packet to a number that is not =
a trip index */
> +static bool pkt_len_has_number(struct bpf_verifier_env *env)
> +{
> +	const struct bpf_verifier_state *st =3D env->cur_state;
> +	const struct bpf_equations *eqs =3D &st->equations;
> +	const struct bpf_xreg_equation *xreg_eq, *len, *trip;
> +	const struct bpf_sym_equation *sym_eq;
> +
> +	len =3D bpf_find_xreg_equation(eqs, BPF_XREG_PKT_LEN);
> +	trip =3D bpf_find_xreg_equation(eqs, bpf_xreg(st->curframe, BPF_XREG_TR=
IP +
> +						    st->frame[st->curframe]->loop_stack_cnt - 1));
> +	if (!len)
> +		return false;
> +	for_each_xreg_equation(env, eqs, xreg_eq)
> +		if (xreg_eq->sym =3D=3D len->sym && is_number_of_program(xreg_eq, trip=
))
> +			return true;
> +	for_each_sum(env, eqs, sym_eq) {
> +		if (find_sym_pos(sym_eq, len->sym) =3D=3D 3)
> +			continue;
> +		for_each_xreg_equation(env, eqs, xreg_eq)
> +			if (find_sym_pos(sym_eq, xreg_eq->sym) < 3 &&
> +			    is_number_of_program(xreg_eq, trip))
> +				return true;
> +	}
> +	return false;
> +}

[ ... ]

> +static void forget_pkt_len_after_trip(struct bpf_verifier_env *env, stru=
ct bpf_verifier_state *st,
> +				      const struct loop_stack_entry *e)
> +{
> +	const struct bpf_equations *eqs =3D &st->equations;
> +	const struct bpf_xreg_equation *xreg_eq, *len;
> +	struct expr len_expr, expr, dist;
> +	struct equation_pos pos;
> +	struct scalar bounds;
> +
> +	len =3D bpf_find_xreg_equation(eqs, BPF_XREG_PKT_LEN);
> +	if (!len || !e->peeled || st !=3D env->cur_state || !unproven_is_outsid=
e(env) ||
> +	    pkt_len_has_number(env))
> +		return;
> +	/* the other equations use a known length as a constant, the search wou=
ld not find it */
> +	if (tnum_is_const(eqs->syms[len->sym].var_off))
> +		return;
> +	len_expr =3D sym_expr(len->coef, len->sym, len->off);
> +	for_each_xreg_equation(env, eqs, xreg_eq) {
> +		if (!xreg_eq->is_ptr || xreg_eq =3D=3D len)
> +			continue;
> +		expr =3D sym_expr(xreg_eq->coef, xreg_eq->sym, xreg_eq->off);
> +		pos =3D (struct equation_pos){};
> +		if (!bpf_find_next_diff(env, eqs, &len_expr, &expr, &pos, &dist))
> +			continue;
> +		bpf_eval_expr(env, st, &dist, &bounds);
> +		if (cnum64_smin(bounds.r64) >=3D 0)
> +			return;
> +	}
> +	bpf_equations_forget_xreg(env, st, BPF_XREG_PKT_LEN);
> +}
> +
>  /*
>   * The state came back to the header of the loop at @depth.
>   * A trip count or may_goto ends the loop long before the trip index get=
s to 2^63.
>   */
>  void bpf_equations_next_trip(struct bpf_verifier_env *env, struct bpf_ve=
rifier_state *st, u32 depth)
>  {
> -	struct scalar *trip_index =3D &st->frame[st->curframe]->loop_stack[dept=
h].trip_index;
> +	struct loop_stack_entry *e =3D &st->frame[st->curframe]->loop_stack[dep=
th];
> +	struct scalar *trip_index =3D &e->trip_index;
>  	struct bpf_xreg_equation *xreg_eq;
> =20
> +	forget_pkt_len_after_trip(env, st, e);
>  	scalar_add_const(trip_index, 1);

[Severity: Low]
Can pkt_len_has_number() and forget_pkt_len_after_trip() cause quadratic
scans and inflate env->cost on peeled loop backedges?

In pkt_len_has_number(), each sum referencing len->sym runs a full
for_each_xreg_equation() scan without an over_limit(env) check, charging
BPF_COST_COPY per matching sum.  Marking program-number syms in a single
pass via env->eq_env->scratch would reduce this to linear time.

In forget_pkt_len_after_trip(), every xreg_eq->is_ptr triggers
bpf_find_next_diff() across sym_equations without filtering to
PTR_TO_PACKET (unlike join_pkt_dists()), so unrelated stack or map
pointers also pay for full scans.

Both functions also run in bpf_equations_next_trip() before
bpf_equations_clean() compacts the tables, which can add verifier
overhead and push complex programs toward premature -E2BIG rejections.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261226132126.9529=
6-1-sebastian@sebastiandrazsky.com?part=3D11
