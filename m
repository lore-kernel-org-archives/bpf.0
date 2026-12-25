Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798206992;
	b=xcVOnDfXStjapUOqoSO+ZX6SfHBHYFwRoLVSiKXqsnzU9lAcCnXuJhFDFhB2im7ym3RD
	 wgjBsGQhoNq+RBjtGlL8c467D/zH8AZGCB377Fj6/7JfoMY3tqk0ioGQHiDJ/ClIgiJmy
	 O9OnPVItrEYguVDpFdwlaEdIdCOiyA71+XhktwHj/uDGuI+SpwAADurxdkglFZSAGM68Z
	 Wr9juMncnr5OISSLhgZipEtsLGoL+3woODDoW/5q+gh6JH5Mc2TILMZtOsNXD4FEwVVZ9
	 y/KWqpZVHQ+E7caqgBHGRj2ykJvtZ7HFwgr2hFdb4DgFU8t5o3iSs+as1kvsAxWygyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798206992;
	h=Received:DKIM-Signature:Content-Type:MIME-Version:Message-Id:
	 In-Reply-To:References:Subject:From:To:Cc:Date;
	bh=5/MNLL3KLxygqEETrlQJsLKoo+dfHLMkxB89lagn8Xs=;
	b=k2ZDKxnX2k8oaHeaQDWo+3vquoBJEKXsA6VxrqDxU3eV9sjs+C0GZgBvNCTpQ/KLoj5L
	 VYmcsCL6vULrAkVIZpQ1UQ6CRq+g8gV3dJQykxKVhs55xDs4TNIRNacD8UCDSIaCkSo3x
	 DamSit+cXkK6kC77cjG2HuREvLTJjOhHdqLumSsTTdi5C1ZS8gGzHH1phCLZX/VElMBcr
	 MMu6JfZXMMzIbcHvxF+6iBc7txQ/yRJJHgSGxaCDZmXBIVBJy8Ci6euluJlvAseBdnZZW
	 piqDK/6IEeBuzqVcU9QJaPBsw+4cxtZBZJlRNK+d0idqyNjzeWKqflYkB0H4cZ0RtTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ARx20Yhu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33AF8606A31A
	for <bpf@vger.kernel.org>; Fri, 25 Dec 2026 13:56:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ARx20Yhu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E22F81F000D9;
	Fri, 25 Dec 2026 13:56:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798206991;
	bh=5/MNLL3KLxygqEETrlQJsLKoo+dfHLMkxB89lagn8Xs=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=ARx20Yhubl6ESja8MEmht6csA6aiEQt7xE/hDxSyLQxz/9jxqCo4j6QnDrEkJz7GN
	 wcnhJwn6OlNnf4qBb0l23+2b3UibJBENEMMHdO+lnReILcdmq2+WfP6xrG7yzGLof/
	 cCTexfobd29lANpqyWXf1e94JX8WOgNSc2NN0Z/zR1leFssDRuNJpk94zHs1v655Wl
	 v/Neu3UAQ47vOePt6KKoNLsy7Evauujc+xQsVtQLs5MSfCuC6c9P364f6XnUZQNTkO
	 dWVrqF7GA5VfWcg5RiPytL4qCSNGrKkN7eglXzjlFbmnqlMCY/LSUamYM2EB0aAzpF
	 RoMQJrzkQylPQ==
Content-Type: multipart/mixed; boundary="===============7760602938294360189=="
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-Id: <0f4f104c59d211f7a9329cedf5dedb695e84c6cb81be4bd060a82ac5b748d484@mail.kernel.org>
In-Reply-To: <20261225130949.55536-10-sebastian@sebastiandrazsky.com>
References: <20261225130949.55536-10-sebastian@sebastiandrazsky.com>
Subject: Re: [PATCH bpf-next 09/15] bpf: Bound the part that a truncation drops
From: bot+bpf-ci@kernel.org
To: sebastian@sebastiandrazsky.com,bpf@vger.kernel.org
Cc: ast@kernel.org,daniel@iogearbox.net,andrii@kernel.org,eddyz87@gmail.com,memxor@gmail.com,martin.lau@linux.dev,song@kernel.org,yonghong.song@linux.dev,jolsa@kernel.org,emil@etsalapatis.com,ihor.solodrai@linux.dev,sebastian@sebastiandrazsky.com,ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,martin.lau@kernel.org,eddyz87@gmail.com,yonghong.song@linux.dev,mason@kernel.org,ihor.solodrai@linux.dev
Date: Fri, 25 Dec 2026 13:56:29 +0000 (UTC)

--===============7760602938294360189==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> bpf: Bound the part that a truncation drops

TL;DR: sum_lacks_range() in equation.c may match any unknown-range sym scaled
by |coef| > 1, not just truncation quotients, so env->imprecise could stay
set, extra passes run, and a genuine verifier error may change.

> diff --git a/kernel/bpf/equation.c b/kernel/bpf/equation.c
> --- a/kernel/bpf/equation.c
> +++ b/kernel/bpf/equation.c

[ ... ]

> +/* The sum has a quotient whose range expr_low_bits() left out */
> +static bool sum_lacks_range(struct bpf_verifier_env *env, const struct bpf_equations *eqs,
> +			    const struct sum *sum)
> +{
[ ... ]
> +	for (i = 0; i < sum->cnt; i++) {
> +		var = sum->term[i].var;
> +		if (!var_is_sym(var) || !scalar_is_unknown(&eqs->syms[var_symno(var)]))
> +			continue;
> +		for (link = eq_env->scratch[var_symno(var)].first_use; link;
> +		     link = eq_env->use_links[link - 1]) {
> +			bpf_add_cost(env, 1, BPF_COST_COPY);
> +			if (abs64(eqs->sym_equations[(link - 1) / 3].coef[(link - 1) % 3]) > 1)
> +				return true;

Does this check find only a quotient whose range expr_low_bits() left out?
It returns true for any sym with an unknown range that appears with
|coef| > 1 at any position of any equation.

add_divmod_equation() puts the dividend sym at position 1 with coef
expr->coef, so for "w3 *= 8" or "w3 <<= 3" the dividend gets coef 8.
alu_add() equations likewise give a scaled operand's sym a coef > 1.  If
such a sym is unknown, for example an index loaded from a map and never
bounded, sum_lacks_range() returns true even when no truncation is involved,
or when the quotient got its range in this pass.

> +		}
> +	}
> +	return false;
> +}

[ ... ]

> +	/* The next pass knows which numbers this check needs */
> +	if (max > enough && lacks_range)
> +		env->imprecise |= !env->err;

No later pass can give that sym a range, because expr_low_bits() only ranges
the quotient.  So env->imprecise stays set, and in do_check_all():

    last = real = !env->imprecise

the error of a program that is genuinely unbounded is no longer treated as
real.  The loop continues with partition passes, and the reported error can
change.

The calls in size_at_max_offset() that pass enough = S64_MIN (PTR_TO_STACK, or
a map value with a record) make "max > enough" nearly always true, so
env->imprecise is set whenever such a sym is present, even when the access is
proven.  note_pessimized_insn() and check_fastcall_stack_contract() act on
env->imprecise in passes without errors.

Could sum_lacks_range() check that the sym is the quotient of a truncation
(sym[2] of a non-op equation with coef[2] == -2^bits), or could
expr_low_bits() record the sym it leaves without a range?


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/51792296267
--===============7760602938294360189==--
