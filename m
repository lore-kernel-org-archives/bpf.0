Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798205075;
	b=1H0sHvh6Xxag0pANxI7Bl8dNqxULhfjbngnM56TK9qOMuV55JrhbXsfOmflTRSiq6Ek6
	 11plcaWCMPSBYgf8Lh96uW5ZEszZ2JDZYrNVBUMcnjUDKHe3dcqX3aI3UioRTiZnxKSmK
	 2OJ/pETG249nASteTo0bXdXPH1wxOS0E1k3AWCl1gdpuubfIsy5t+mWSCSuEJmzwRx/jR
	 V2ixgXXUgz5Oo8mJI2sQDhJJNB2Mo7QoonG4mCsscS4VOtx0uRgRVLDWs+mQLyCED4QY5
	 x89CR5CEl5K2RKLQViWs8Cc7BzHRLqEVnuVQfDQ8jgv+sue9zN98vpdsXQ/L8vX8D+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798205075;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=lQpEByj91Aq8XzF0VXga54homyUS90MtpNaX95aHyUo=;
	b=BViEJqgt/j5TI4j28rMoD6Zb7Z0PzuJOV7WVpa+ZShSD1yf5Er4arqlIS8iwUIjiPlfc
	 UGlKI/n6gUoC4b/eBsSBmQhmOZ9oCRo5ZRWrWbUS5RMi5yHKhWIREEFvfoBzgs3XqttQU
	 0csUqRip0CePhsGKKWo4RoadPG3dW7uykN5ODZulsNZSKGBGvE0lib3DPJFVrUwK3WMxc
	 /mnumrKuhwSQQHC/as8ylXP2khEx81H0jVAQfPCbptCtnWdMS6XBqom2F+NOksthouH9x
	 sKkKGYwnhbVcjOsw27FI973Ak//nWbIbipd9geSHzj6cGR8EdUpxGAjvDlMrfE5aArg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UFnIczvA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EEED2606A31A
	for <bpf@vger.kernel.org>; Fri, 25 Dec 2026 13:24:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UFnIczvA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7FB571F000D9;
	Fri, 25 Dec 2026 13:24:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798205074;
	bh=lQpEByj91Aq8XzF0VXga54homyUS90MtpNaX95aHyUo=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=UFnIczvAu42mXkToTxomVPjYIZMJWiGZFPnSErvp9f6aCC1MDIP6Ttm7DPVtVhXzo
	 QSgh8OqyYMe2oVH7IKkbVup/D+32pLRZhP0YLTtohrl2C1RVQxky21Z/uFBE9V09xK
	 cCHrQuRdAB5CfLLKWMuq1k4fhKn64dRWGsXpFJAu2BFLlWg4WHRjUCPxUPsCBqTZ5P
	 Hdj+8HZCpvrkSvGPdSVcI7vjv+HvjBz5wCNjZfMyGagG1nXzlPrqILshTjWoW75fLo
	 6uvVL6rfxK06v/BepFbJSWocR6LB5K5VknpVU8oI61m6fJQ5d0mpnJlTeUbueKiADh
	 RFpzGK3UieoRQ==
Message-ID: <sashiko-outbox-288273@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf-next 07/15] bpf: Relate two numbers that a jump
 compares
Reply-To: sashiko-reviews@lists.linux.dev
To: "Sebastian Drazsky" <sebastian@sebastiandrazsky.com>, bpf@vger.kernel.org
In-Reply-To: <20261225130949.55536-8-sebastian@sebastiandrazsky.com>
References: <20261225130949.55536-1-sebastian@sebastiandrazsky.com>
 <20261225130949.55536-8-sebastian@sebastiandrazsky.com>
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
Date: Fri, 25 Dec 2026 13:24:34 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] bpf: needs_distance() ignores sym_equations for
  loop-invariant rest checks
--

commit e869458e55a78e60a278f5b161ced211352549a1
Author: Sebastian Drazsky <sebastian@sebastiandrazsky.com>

bpf: Relate two numbers that a jump compares

This commit generalizes distance equations in add_distance_equation() beyond
"constant - number" comparisons to arbitrary pairs of scalars and pointers
into the same object, adding heuristics in needs_distance() to limit when
equations are created.

> diff --git a/kernel/bpf/equation.c b/kernel/bpf/equation.c
> index ed26dec1c5d35..37afcd770a0c7 100644
> --- a/kernel/bpf/equation.c
> +++ b/kernel/bpf/equation.c
> @@ -1369,27 +1369,94 @@ void bpf_equations_next_trip(struct bpf_verifier_=
env *env, struct bpf_verifier_s
>  	bpf_equations_clean(env, st);
>  }
> =20
> +/* Another xreg has the number in @regno, or a number that is made of it=
 */
> +static bool reg_has_copy(struct bpf_verifier_env *env, u32 regno)
> +{
> +	const struct bpf_equations *eqs =3D &env->cur_state->equations;
> +	const struct bpf_xreg_equation *xreg_eq, *own;
> +
> +	own =3D bpf_find_xreg_equation(eqs, bpf_reg_to_xreg(env->cur_state, reg=
no));
> +	if (!own)
> +		return false;
> +	for_each_xreg_equation(env, eqs, xreg_eq)
> +		if (xreg_eq !=3D own && xreg_eq->sym =3D=3D own->sym)
> +			return true;
> +	return false;
> +}

[ ... ]

> +	/* the loop does not write the numbers: all trips go the same way, and =
no copy needs it */
> +	if (e && e->loop->kind =3D=3D BPF_LOOP_JUMPS &&
> +	    !(e->loop->def_regs & operands) &&
> +	    !reg_has_copy(env, insn->dst_reg) && !reg_has_copy(env, insn->src_r=
eg))
> +		return false;

[Severity: Medium]
Can this loop-invariant filter reject valid programs that tests_rest()
previously accepted when the remaining-space operand is tied to other
registers through sym_equations?

For example, before a BPF_LOOP_JUMPS loop a program can compute r1 =3D r8 +=
 r9
(relating r1's sym to r8 and r9 in sym_equations), compute r6 =3D 64 - r1, =
and
overwrite r1.  Inside the loop, which writes neither r6 nor r7, it checks
if (r7 > r6) break; and accesses buf + r8 + r9 with length r7.

reg_has_copy() only scans xreg_equations for another xreg with own->sym,
missing ties in sym_equations that number_is_used() checks.  needs_distance=
()
then returns false without setting env->imprecise, even in path-sensitive
mode, so the distance equation is never added and verification fails.

Checking sym_equations here (or exempting is_rest(), as the binary-search
check above does) would avoid this regression.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261225130949.5553=
6-1-sebastian@sebastiandrazsky.com?part=3D7
