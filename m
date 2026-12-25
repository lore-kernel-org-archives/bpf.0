Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798205170;
	b=InLS7FpHqK1EJak6lJn0NdvNyQHMjn5dhFR20QRv96bhnZefhASrMYBzmPK+ZFA2/P5Q
	 O9v5cx9rvPFnok2lIVeSsqgZ6OYHsQiAQvzQ6ixT3RYGBFMuVJucbZY01nsYYN5TSxBdY
	 iYej5bG2SP3KgUXPG3tyVLPqT3yX269XiJQeebYjE4aq2eE4WssZIlaKzWLPBjcyGwt1U
	 TRXOdVbwnneue6pHrUaYIOeD6dtx5fx6KiM4KCsfTGYLhkAaBh/bUJ4Kqk+WFVLPkhYmv
	 V1wF50mhqOPfYCNCYSXES56CNqhkrT5yuz9p3CZOzhik42JSIpukpV7m29eoxVsWbsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798205170;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=I8mqrBUoGEaeHEiz/9KFWlb4mxj3mqX2c9aNphp92Oo=;
	b=Oqu8JWr7zwXg+NIfOiWO0IqpQg/s5oPQh2KIOwwW2FQkj8nxRFk5avt/qopGCvFMLNVQ
	 RIsHW2AvJbl/2XeIibWpCsIc+5/zoczWaA3zexSK+NjZOaAluy3yBe1p05PGUN1rjt52R
	 qabO8CTyI4XtbaX3FEmCvll4jtLOledLBWSc4OVLKeIXLLoN+CAwNX08SDPiaN/osLeBo
	 FZGZNTrPXcN/vKg9rNV7Dg8hUWGO9RZ6V2GlsumkIxPyTDajaTH3m018xpeb8L7r459ST
	 Zg8xGvr8ylOHgeL9ywem0nDbJUTBcKCx7iR7OJ8+uAppuOyzUUiuBD+u4nWuXb6vlCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Mjriaomv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADC90606A31A
	for <bpf@vger.kernel.org>; Fri, 25 Dec 2026 13:26:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Mjriaomv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2F5C61F000DB;
	Fri, 25 Dec 2026 13:26:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798205170;
	bh=I8mqrBUoGEaeHEiz/9KFWlb4mxj3mqX2c9aNphp92Oo=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=MjriaomvATebqYUqRqkQ06z/dRF4KhDwDGC0XZ+c9gWvUH4GIXTRtR1mIIglYzM2t
	 +ksCOK+o2kv8/3OOcsZecNlnelLvcEJlj8Sz13EEo9qAw4t18sU2msq3C3v+A2oPf0
	 cTBWf3VlULi4mhW/sVYSw82oXTwOOLEoedZ4W1eTPU4jO2ejdLB6DH49UXgBDif7pJ
	 KvkV6r/XeDpg3ep9JLx60dexjAt+/0mhcvGGtBsx/WEQ0f234PJnZFN1CMEBXCSc7j
	 bc6X0a7B4iyTqTICJkbqmmFJ98beZJnE+FgqiwDqky/ZiwF8IZco+XLhjMzzXMEL1R
	 YFJqia7ODC0/w==
Message-ID: <sashiko-outbox-288275@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf-next 06/15] bpf: Search the equations for the
 largest offset of an access
Reply-To: sashiko-reviews@lists.linux.dev
To: "Sebastian Drazsky" <sebastian@sebastiandrazsky.com>, bpf@vger.kernel.org
In-Reply-To: <20261225130949.55536-7-sebastian@sebastiandrazsky.com>
References: <20261225130949.55536-1-sebastian@sebastiandrazsky.com>
 <20261225130949.55536-7-sebastian@sebastiandrazsky.com>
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
Date: Fri, 25 Dec 2026 13:26:09 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] bpf: unnecessary link_sym_equations() in max_of_sum() with no
  sym terms
- [Medium] bpf: redundant form re-evaluation and budget burn in
  max_of_sum()
- [Medium] bpf: mem_end() uses value_size instead of map_mem_size() for
  INSN_ARRAY
- [Medium] bpf: size_at_max_offset() runs wasted searches with S64_MIN
  and const sizes
--

commit 59b3536494bf0df1e49378ea2225bb3d526884e5
Author: Sebastian Drazsky <sebastian@sebastiandrazsky.com>

bpf: Search the equations for the largest offset of an access

This commit replaces the single-equation lookup in bpf_equations_max_sum()
with a multi-step equation rewrite search in max_of_sum(), and adds
bpf_equations_refine_ptr() to tighten pointer upper bounds before memory
accesses.

> diff --git a/kernel/bpf/equation.c b/kernel/bpf/equation.c
> index 7e08e910658ce..ed26dec1c5d35 100644
> --- a/kernel/bpf/equation.c
> +++ b/kernel/bpf/equation.c

[ ... ]

> +static s64 max_of_sum(struct bpf_verifier_env *env, const struct bpf_ver=
ifier_state *st, s64 enough)
> +{
> +	struct sum_form *forms =3D env->eq_env->forms;
> +	s64 max =3D sum_max(env, st, &forms[0].sum);
> +	int depth, cnt =3D 0, longer;
> +
> +	if (max <=3D enough || !forms[0].sum.cnt || !st->equations.sym_equation=
_cnt ||
> +	    !link_sym_equations(env, &st->equations))
> +		return max;

[Severity: Medium]
Can max_of_sum() skip link_sym_equations() when none of the terms in
forms[0].sum is a sym?

bpf_xreg_expr() returns make_expr(1, xreg, 0) for any non-constant register
without an xreg equation, so forms[0].sum can be non-empty even when no term
satisfies var_is_sym().  On a stack helper call with a constant fp offset a=
nd
a variable size that has no xreg equation, size_at_max_offset() passes
enough =3D S64_MIN and max_of_sum() runs link_sym_equations() in
O(sym_cnt + sym_equation_cnt) time and charges BPF_COST_COPY * sym_equation=
_cnt,
only for sum_next_form() to skip every term.  Before this patch,
bpf_find_next_diff() checked var_is_sym() in O(1) before scanning
sym_equations.

> +	/* Few steps make a sum shorter, and each proof ends with them: the oth=
ers are rare */
> +	for (longer =3D 0; longer <=3D MAX_LONGER; longer++) {
> +		forms[0].longer =3D longer;
> +		forms[0].term =3D forms[0].link =3D 0;
> +		depth =3D 0;
> +		while (cnt < MAX_FORMS && depth >=3D 0 && max > enough && !over_limit(=
env)) {
> +			if (depth =3D=3D MAX_REWRITES || !sum_next_form(env, &st->equations, =
depth)) {
> +				depth--;
> +				continue;
> +			}
> +			depth++;
> +			cnt++;
> +			max =3D min(max, sum_max(env, st, &forms[depth].sum));
> +		}
> +	}
> +	return max;
> +}

[Severity: Medium]
Does each pass with longer > 0 re-evaluate every form already checked in
the previous pass and charge it against MAX_FORMS?

When pass longer - 1 finishes without hitting cnt =3D=3D MAX_FORMS or
max <=3D enough, every node reached in pass longer with
forms[depth].longer > 0 used at most longer - 1 non-shortening steps and was
already visited.  Yet the loop still increments cnt and calls sum_max() on
each duplicate, and sum_next_form() does not prune branches where
MAX_REWRITES - depth < forms[depth].longer cannot reach any new form.  This
inflates verifier cost and can exhaust the 64-form budget on duplicates
before exploring forms that need more non-shortening steps.  Skipping
sum_max() and cnt++ when forms[depth].longer > 0 (and pruning when remaining
depth is below longer) would avoid the redundant work.

> diff --git a/kernel/bpf/verifier.c b/kernel/bpf/verifier.c
> index b84cd6b3b1fcb..8d455bca89c3c 100644
> --- a/kernel/bpf/verifier.c
> +++ b/kernel/bpf/verifier.c
> @@ -5336,6 +5336,21 @@ static bool may_access_direct_pkt_data(struct bpf_=
verifier_env *env,
>  	}
>  }
> =20
> +/* Where the memory of the pointer ends, S64_MAX if that is not known he=
re */
> +static s64 mem_end(const struct bpf_reg_state *reg)
> +{
> +	switch (base_type(reg->type)) {
> +	case PTR_TO_STACK:
> +		return 0;
> +	case PTR_TO_MAP_VALUE:
> +		return reg->map_ptr->value_size;
> +	case PTR_TO_MEM:
> +		return reg->mem_size;
> +	default:
> +		return S64_MAX;
> +	}
> +}

[Severity: Medium]
Should mem_end() return map_mem_size(reg->map_ptr) here instead of
reg->map_ptr->value_size?

For BPF_MAP_TYPE_INSN_ARRAY, check_map_access() bounds the region with
map_mem_size(), which is max_entries * sizeof(long), while value_size is
fixed at 16 bytes (sizeof(struct bpf_insn_array_value)).  When
max_entries =3D=3D 1 on 64-bit, mem_end() overestimates the end as 16, so
size_at_max_offset() can take the fast path and skip bpf_equations_max_sum(=
),
causing check_map_access() to reject a valid access that was accepted before
this patch.  When max_entries > 2, mem_end() underestimates the end as 16
and makes refine_far_ptr() run unnecessary max_of_sum() searches on
in-bounds jump-table loads.

[ ... ]

> @@ -8594,13 +8624,23 @@ enum bpf_mem_size_failure {
>  static u32 size_at_max_offset(struct bpf_verifier_env *env, struct bpf_r=
eg_state *mem_reg,
>  			      struct bpf_reg_state *size_reg, argno_t mem_argno, argno_t size=
_argno)
>  {
> -	u32 type =3D base_type(mem_reg->type);
> -	s64 end;
> +	s64 end =3D mem_end(mem_reg);
> =20
> -	if ((type !=3D PTR_TO_MAP_VALUE && type !=3D PTR_TO_MEM && type !=3D PT=
R_TO_STACK) ||
> -	    reg_smin(mem_reg) <=3D -BPF_MAX_VAR_OFF || reg_smax(mem_reg) >=3D B=
PF_MAX_VAR_OFF)
> +	if (end =3D=3D S64_MAX || reg_smin(mem_reg) <=3D -BPF_MAX_VAR_OFF ||
> +	    reg_smax(mem_reg) >=3D BPF_MAX_VAR_OFF)
> +		return reg_umax(size_reg);
> +	/*
> +	 * The bytes of the stack that the call can use are marked, and a map v=
alue can have a lock
> +	 * or a kptr behind the buffer. So there the smallest bound counts.
> +	 */
> +	if (base_type(mem_reg->type) =3D=3D PTR_TO_STACK ||
> +	    (base_type(mem_reg->type) =3D=3D PTR_TO_MAP_VALUE &&
> +	     !IS_ERR_OR_NULL(mem_reg->map_ptr->record)))
> +		end =3D S64_MIN;
> +	else if (reg_smax(mem_reg) + (s64)reg_umax(size_reg) <=3D end)
>  		return reg_umax(size_reg);
> -	end =3D bpf_equations_max_sum(env, reg_from_argno(mem_argno), reg_from_=
argno(size_argno));
> +	end =3D bpf_equations_max_sum(env, reg_from_argno(mem_argno), reg_from_=
argno(size_argno),
> +				    end);
>  	end =3D clamp(end, reg_smax(mem_reg) + (s64)reg_umin(size_reg),
>  		    reg_smax(mem_reg) + (s64)reg_umax(size_reg));
>  	return end - reg_smax(mem_reg);

[Severity: Medium]
Can size_at_max_offset() return early when size_reg is constant, and pass
reg_smax(mem_reg) + (s64)reg_umin(size_reg) instead of S64_MIN?

When reg_umin(size_reg) =3D=3D reg_umax(size_reg) (such as ARG_CONST_MEM_SI=
ZE or
a constant-length helper call on a variable-offset stack pointer), clamp()
forces end to reg_smax(mem_reg) + reg_umax(size_reg) regardless of what
bpf_equations_max_sum() returns, so the entire search is discarded.  Even
when size_reg is variable, clamp() never uses a value below
reg_smax(mem_reg) + (s64)reg_umin(size_reg); passing S64_MIN keeps
max > enough true in max_of_sum() even after reaching that floor, forcing it
to explore up to 64 forms and inflate verifier cost.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261225130949.5553=
6-1-sebastian@sebastiandrazsky.com?part=3D6
