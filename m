Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797904945;
	b=ApPsiWX6IZK4XC0qLh5sJldyDTGFkdePCbPGfRmbWAU+vlIPHG/lXRHYhGkgAiMO4UF/
	 IKS55zvvFUBFRd5lou3MwN/QVWVbVfTQXTQyh01JGEsYIojjt2qUv3f0AwEDQqLv71oBw
	 5/AMyApzUrqlgctsEBtp1gBiSZDS65/lgcpVQ32S1AKAh2u9w/k6r+9KMmb2kzyaM3pTd
	 s0IFMVboAg5J8m3DfIlyb/zDRH3idvXPhm3cXbcSiJLSnCozCRPKv1XDeRFfBx6MW7oxj
	 cqMqiLD3MasjvBXKwKdpcpLi3feVwtNP/4vgb1lP+6PaTUyV52FqivG5o+qzgWIZURw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797904945;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=mTGVQ4acTUEc4OeIoiYaNCjY/DS0LCGi2R+7l5tSLIc=;
	b=wZJVyxur3L57YkIEMC4uGBXruV3QacR10OPf3xgsR/L7OgfkqaUg7N7FZcOuiZ38tG6b
	 XSgsgzKymiP/QniuJPnhyPhE6MJvZzZwZiS3vY3+WfySstEf+iHcFjW8rS9SuMxAAR4aR
	 3vbZ7wGaIUeNbuI9g0wlLKVNdI0ePzpYPagng+sYEgh0ZU+ddoRWcNhFYFZmicJ1JJhO3
	 6nPSX10lOCrmHu/TbX5wu33Baj2e7jahzTHn3/TE6xB88ryvYxrqiu1/aZEv9W1cd0I0X
	 3A7hl013HKttzLJsik2j8bNiknideTM0MVdakw0qvB7i0aVSkkJ++Q3cTYbnS+oi26A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PnWPrkSU;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.53
Received: from mail-oa1-f53.google.com (mail-oa1-f53.google.com [209.85.160.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7965606A334
	for <bpf@vger.kernel.org>; Tue, 22 Dec 2026 02:02:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7965606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PnWPrkSU
Received: by mail-oa1-f53.google.com with SMTP id 586e51a60fabf-515a87ee2c8so159107fac.2
        for <bpf@vger.kernel.org>; Mon, 21 Dec 2026 18:02:24 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797904944; cv=none;
        d=google.com; s=arc-20260327;
        b=PfFLhpFg/V6brrB34gGy/Wfxc/tZiPSrPW+qOYeG9Wp8CQ/n/CiWBpX081tN2ATCMY
         Oe+8ryAX6FKYu9VpnJ4Me1qpb8nP2yuQBumtD/+zjrvxXCNDhJlsRaHBVEWil6bQikkF
         4hNdYOkJsOUpGv5M/7rZWD0qL+wqWXk7VWEEbuGgyDSZgIB27qSkKMhw6u1xhgA1Qh9D
         Ujbv9EztEKgMPDP2hcM8qjVj0NohEMnl8ag682ne5RNKyvBZqMyMNNpslZxdk6entzKn
         XRsKZaJ0oA8ETbpstAHVslxj8yWKcGFGyBs6FGD/JEHtRGfYhRfod5SNIBV6baxEnEi3
         m7Fw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=mTGVQ4acTUEc4OeIoiYaNCjY/DS0LCGi2R+7l5tSLIc=;
        fh=LJoLPs4HHkLLkd2o41KA3mKN+hXT5YoHUQ+W8rAf6o0=;
        b=B2wXL13DpeAWjXQbgEcA708GnHokSz2KoNjfON8T0gYPqpcFVdwXSeJ0sMykPqeycz
         rGJvx62rGwAvNB82Ic3fPj9ZYtgT7/vWU3Kc7mNmFbjShJDdDKwAPhZcNp0fYg4NIhdZ
         J8ZWTScWNcsXY8lhNMtPYMZQLduso1pXd5dy5+uzql0946cKXNQBW8XkASF8uU1gqquz
         CiTtZTK+4mESgO7PzoCZ/kjd5qDSWYEVdmWkQsNXpKqMhRPwGPb9qq70+sDq2LobRL/u
         KEFJcoxZSRLiYaL4FrAp5OMA91ZlMMzcNMGMcDXOw5WpVC6xdKfxeQF8QC7l+IOglt/A
         aqUw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797904944; x=1798509744; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=mTGVQ4acTUEc4OeIoiYaNCjY/DS0LCGi2R+7l5tSLIc=;
        b=PnWPrkSUKz3RtgVb4MrYTNq69k4O7llkdcSihmsx3+1Zyj1qeMAft55dp8KfKx+ztZ
         sZoF5gssspmKid2S6fxyGWp4idhY4gMDOZquJjQ1bNyveynsFZXORo8JfaXrgvYiqoUu
         Mw6yr/To0/O0fFLAcnBabFUAWcaUf3S+4KmE7v7A3KxqZjdy2u7BhmE1m4RMi/i1iRj8
         Dim/9LwxRFovqA6eSG5JM6JFEhQw2Z1WPL2hfQ1BbGXWCaG10rAY2/2sSAuDp84kHfXW
         Qo8Z9D3poC7doOWY8bNiY0qLtmbxHzc5y5SCgATSSRpV5SIxvNAYa3VpYpe7jy3XVdH/
         ELsg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797904944; x=1798509744;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mTGVQ4acTUEc4OeIoiYaNCjY/DS0LCGi2R+7l5tSLIc=;
        b=Va0xbRsNtWbM+zhpzOAWdfSLiZvNEWR+/ekUvIGGCgelb8vNjYulUh5toHJjltBvJL
         sxY+vk5vuNf+9JZmks2K3C5GW5K3Gue0Lx371oTkbG7en08kibD13feVU4YheB3dQnWm
         KZMBV82YrJSJeMDi1kMm6huV14kC02Z0MFaP46LrEwLG0HeQzK22QT8zI3O44B5SfG4f
         OqgohGIxa356zU/QwTWJ7BFTCHeynCu9eUrrYQ7NzHPPmAlMzdBH/yavP1XqYk5Vsw9W
         q10OoHra7fRxT6S8+d/11Zacxl3hDp5wk6Zh8Y+tsax/mHJ+KxGqgUzWDns0LypF0iWP
         TFkA==
X-Gm-Message-State: AB4q+uHPcNjlPnxiBm0vhIEM/bjEU+dt22JTzpNbGRXXZKxHKbLO/pvt
	ixsVpGrE/i1rJDgjNREUstDXJOOE7Hq0NrtcjweFlJgCjTdZAIxQrSFSeEij7NyA5VVNlZmDaL0
	z5qTprgyd4zR5kh7ldaSKSn1wQEglJog=
X-Gm-Gg: AZFdTZfzaO0H2ZDxrc7Gmt6Q74weT9ILVcWcRs6OyCYqlwYAnafSftDEVNTfjZXGoUJ
	XnnAvjL1mJrq6UnkvD+/KW9sf/kB28cUsOlUJ9H+Y5AZW+MYAuZuWq7vTQi6o1aIj6rpdlKbawX
	mZIaIocjAOKKYF2l5QozThZ7nI5q2kYgFTJSNHcbAssUpGi2hx0IZCAhGPW7bJXspiPAwDH1/Ts
	QFRTvuAQTjszmS+DYC5VOEbEbfGALGUXCHe0vUTGw6xnhvhhdFtGAEjVeP1b8Wr84zk1vH/SS5v
	6v2Ajp42eWiRZWFXB4E9NIyMJnHVQzTlGYr6CBLr4NiXDMfjxxkiD1zgJ/8SdL0mGkZQlis1gsO
	Q56hOIFn67YfiBSEaNlkAIfOnJ5Kdw5AJ0c0g4Dsoad5FUYS8qTUe0VuAi3UfDa8PP0XIkqxZh1
	2+lu+ZLAhbFwvQ+Q==
X-Received: by 2002:a05:6808:c125:b0:580:426a:63e3 with SMTP id
 5614622812f47-589a396ee03mr563418b6e.51.1797904943490; Mon, 21 Dec 2026
 18:02:23 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261221232806.4149866-1-priya13swarn@gmail.com>
 <20261221232806.4149866-2-priya13swarn@gmail.com> <sashiko-outbox-283497@kernel.org>
In-Reply-To: <sashiko-outbox-283497@kernel.org>
From: Swarn Priya <priya13swarn@gmail.com>
Date: Mon, 21 Dec 2026 18:02:12 -0800
X-Gm-Features: Aa3M54pl5LPasULzI-6aoWD7ywD5bKi25F6JFiZTuylNPnbTwK5tkntpcmv-KzM
Message-ID: <CALwH25RRC01r=AH6rYCw5oWMYUnpE-95ViwGHp0pN=OmdRCadA@mail.gmail.com>
Subject: Re: [PATCH bpf-next 1/2] bpf: Keep the difference of two numbers that
 a jump compares
To: sashiko-reviews@lists.linux.dev
Cc: bpf@vger.kernel.org, ast@kernel.org, eddyz87@gmail.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Thanks for the review. These are fair points. v2 will build the
difference on the existing equation helpers (assign_sym(),
bpf_eval_diff()), keep the gating that add_distance_equation() uses,
skip speculative states, check over_limit() before allocating syms,
reset equation_added for the other branch, and drop the extra
propagate_bounds() call. Please don't spend review time on v1.

Thanks,
Swarn


On Mon, Dec 21, 2026 at 3:47=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 6 potential
> issues to consider:
> - [Medium] bpf: unconditional diff equation creation in
>   bpf_equations_jump()
> - [Medium] bpf: shared equation_added skips forget_sym_equations() on
>   other_branch
> - [Medium] bpf: missing speculative guard in bpf_equations_jump()
> - [Low] bpf: add_diff() and jump_operand_sym() duplicate existing
>   equation helpers
> - [Low] bpf: jump_operand_sym() allocates syms before over_limit() check
>   in add_diff()
> - [Low] bpf: add_diff() calls propagate_bounds() without marking new sym
>   refined
> --
>
> commit 94305ee629825a1b0677985f18afa45eeba8f1bc
> Author: Swarn Priya <priya13swarn@gmail.com>
>
> bpf: Keep the difference of two numbers that a jump compares
>
> This commit updates bpf_equations_jump() to record a new sym and differen=
ce
> equation d =3D a - b when a conditional jump compares two registers whose
> difference is not already tracked and is exact in 64 bits.
>
> > diff --git a/kernel/bpf/equation.c b/kernel/bpf/equation.c
> > index c84ebcba9486b..2003278fe4e88 100644
> > --- a/kernel/bpf/equation.c
> > +++ b/kernel/bpf/equation.c
>
> [ ... ]
>
> > +/* Like assign_sym(), in @st: give @xreg a sym if its expr is @xreg it=
self */
> > +static bool jump_operand_sym(struct bpf_verifier_env *env, struct bpf_=
verifier_state *st, u64 xreg,
> > +                          struct expr *expr, bool is_ptr)
> > +{
> > +     if (!expr->coef || var_is_sym(expr->var))
> > +             return true;
> > +     if (expr->var !=3D xreg)
> > +             return false;
> > +     expr->var =3D bpf_new_sym(env, &st->equations, bpf_find_var_bound=
s(env, st, xreg, &is_ptr));
> > +     if (!var_is_sym(expr->var))
> > +             return false;
> > +     bpf_set_xreg_equation(env, &st->equations, xreg, expr, is_ptr);
> > +     return true;
> > +}
> > +
> > +/*
> > + * "@a - @b @op 0" holds and no sym is @a - @b: make one, in the range=
 the jump gives, so that a
> > + * bound found later for one of @a and @b reaches the other.
> > + *   if (x < y) goto l; if (y > 64) goto l; ... x            d =3D x -=
 y < 0, so x < 64
> > + */
> > +static void add_diff(struct bpf_verifier_env *env, struct bpf_verifier=
_state *st, int idx,
> > +                  const struct expr *a, const struct expr *b, u8 op)
> > +{
> > +     struct scalar bounds, zero, sa, sb;
> > +     u64 d;
> > +
> > +     if (op =3D=3D BPF_JNE || !var_is_sym(a->var) || !var_is_sym(b->va=
r) || a->var =3D=3D b->var ||
> > +         over_limit(env))
> > +             return;
> > +     bpf_eval_expr(env, st, a, &sa);
> > +     bpf_eval_expr(env, st, b, &sb);
> > +     scalar_add_scaled(&bounds, &sa, &sb, -1);
> > +     scalar_bounds_sync(&bounds);
>
> [Severity: Low]
> Can jump_operand_sym() and add_diff() reuse assign_sym() and
> bpf_eval_diff() instead of duplicating them?
>
> jump_operand_sym() only differs from assign_sym() by taking st instead of
> using env->cur_state, and its is_ptr parameter is never read before
> bpf_find_var_bounds() overwrites it.
>
> In add_diff(), calling bpf_eval_expr() on both operands followed by
> scalar_add_scaled() and scalar_bounds_sync() reimplements bpf_eval_diff()=
,
> with extra intermediate syncs and BPF_COST_XREG charges even when bounds
> is unknown.
>
> > +     scalar_set_const(&zero, 0);
> > +     scalars_refine_cond_op(&bounds, &zero, op, false);
> > +     if (!scalar_intersect(&bounds, &bounds, 64)) {
> > +             st->equations.infeasible =3D true;
> > +             return;
> > +     }
> > +     d =3D bpf_new_sym(env, &st->equations, &bounds);
> > +     if (env->no_mem || d =3D=3D VAR_NONE)
> > +             return;
> > +     if (!bpf_add_sym_equation(env, &st->equations, (struct bpf_sym_eq=
uation){
> > +                     { -1, a->coef, -b->coef }, { d, a->var, b->var },=
 idx, a->off - b->off }))
> > +             return;
>
> [Severity: Medium]
> Will calling bpf_add_sym_equation() from bpf_equations_jump() skip
> forget_sym_equations() on other_branch?
>
> check_cond_jmp_op() calls bpf_equations_jump() on this_branch and then
> other_branch for the same jump, while env->eq_env->equation_added is only
> cleared in bpf_equations_before_insn().  Once this_branch sets
> equation_added in append_sym_equation(), other_branch skips cleanup.
>
> On revisited loop jumps, stale equations accumulate in
> other_branch->equations between cleanups, inflating copy and scan costs a=
nd
> displacing newer equations in normalize_equations().  Resetting
> env->eq_env->equation_added in bpf_equations_jump() avoids this.
>
> > +     propagate_bounds(env, st, false);
> >  }
>
> [Severity: Low]
> Is this propagate_bounds() call a no-op?
>
> Before add_diff() runs, either propagate_bounds() already cleared all
> refined_sweep flags or no xreg equations existed, and refine_diff()
> returned false.  bpf_new_sym() initializes refined_sweep to 0 and neither
> jump_operand_sym() nor add_diff() calls mark_sym_refined().
>
> As a result, propagate_bounds() scans all syms and charges
> eqs->sym_cnt * BPF_COST_SCAN only to return immediately with
> refined_cnt =3D=3D 0.  Should add_diff() call mark_sym_refined() on d bef=
ore
> propagating, or drop the propagate_bounds() call?
>
> [ ... ]
>
> > @@ -1008,9 +1059,8 @@ void bpf_equations_jump(struct bpf_verifier_env *=
env, struct bpf_verifier_state
> >       refine_from_reg(env, st, insn->dst_reg);
> >       if (src_is_reg)
> >               refine_from_reg(env, st, insn->src_reg);
> > -     if (!st->equations.xreg_equation_cnt)
> > -             return;
> > -     propagate_bounds(env, st, false);
> > +     if (st->equations.xreg_equation_cnt)
> > +             propagate_bounds(env, st, false);
>
> [Severity: Medium]
> Should bpf_equations_jump() skip equation creation when st->speculative i=
s
> set?
>
> When CAP_BPF is held without CAP_PERFMON, env->eq_env is allocated while
> speculative simulation stays active.  Removing the !xreg_equation_cnt ear=
ly
> return lets speculative states reach jump_operand_sym() and add_diff(),
> which allocate a 1024-byte buffer via realloc_equations().
>
> Every other equation producer skips st->speculative, and
> bpf_equations_clean() zeroes the counts on speculative states at the next
> instruction or bpf_flow_deliver() without freeing the buffer.  The dead
> capacity remains charged to env->mem by bpf_equations_bytes().
>
> [ ... ]
>
> > @@ -1030,7 +1080,16 @@ void bpf_equations_jump(struct bpf_verifier_env =
*env, struct bpf_verifier_state
> >               op =3D bpf_signed_opcode(op);
> >               jmp32 =3D false;
> >       }
> > -     refine_diff(env, st, &a, &b, op, jmp32);
> > +     /*
> > +      * "a - b op 0" is exact in 64 bits: a 64-bit jump, or the differ=
ence does not wrap (above),
> > +      * or an equality of two numbers that fit in 32 bits
> > +      */
> > +     if (!refine_diff(env, st, &a, &b, op, jmp32) && op !=3D BPF_JNE &=
&
> > +         (BPF_CLASS(insn->code) =3D=3D BPF_JMP || !jmp32 ||
> > +          scalars_fit_in_bits(scalar_of(dst), scalar_of(src), 32)) &&
> > +         jump_operand_sym(env, st, bpf_reg_to_xreg(st, insn->dst_reg),=
 &a, is_ptr) &&
> > +         jump_operand_sym(env, st, bpf_reg_to_xreg(st, insn->src_reg),=
 &b, is_ptr))
> > +             add_diff(env, st, idx, &a, &b, op);
>
> [Severity: Medium]
> Could creating diff equations unconditionally on pass 0 regress verificat=
ion
> time and memory usage on large programs?
>
> add_distance_equation() gates non-equality jump diff equations behind
> tests_rest() (env->path_sensitive or bpf_xreg_in_data_deps()) and calls
> bpf_equations_clean().  This path creates syms and a retained diff equati=
on
> for every qualifying two-register jump without data_deps or liveness chec=
ks.
>
> Once sym_cnt becomes non-zero, bpf_equations_copy() loses its
> zero-allocation fast path and allocates via kvmalloc(), and
> bpf_equations_subsume() loses its empty-equations fast path, increasing
> verification latency, memory churn, and -E2BIG rejections.
>
> [Severity: Low]
> Should over_limit(env) be checked before calling jump_operand_sym()?
>
> When over_limit(env) is true, bpf_find_next_diff() returns false
> immediately, so !refine_diff() succeeds and jump_operand_sym() allocates =
up
> to two syms and xreg equations (potentially calling realloc_equations())
> before add_diff() checks over_limit(env) and returns.
>
> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221232806.41=
49866-1-priya13swarn@gmail.com?part=3D1
