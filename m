Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796444966;
	b=mqw6Yx0kyvxJ6fPmqaKic0rNVJWLEllWop0PQZ8LeOpvxWfWx9bxFy9/zIF3znJwtquM
	 QOjF99S/u15Ib7+KNTlC68Blww875CTjsfvnJsuaNZU9cHyazemwd7RK6yrOyBz6m8fmL
	 AUOgqreSAEzxZB6DCZxGnUChZAnXYjAlAiZFjpyNz7SfPwzL5go08Gwpf6Jp3NEJUjgsE
	 8NiA8UFOA6GNKHVJpRdqWJVdGvjEKLsCdJDpU9CtJOqs5EHnZm318PZzIBd2jXeIqpTPn
	 egAowm4JSjM/0kXa6cNdFCo3Ph/WDQ26UNt3wzKoty1hwmxl8qsGfZluDuw2Jl60f1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796444966;
	h=Received:DKIM-Signature:Content-Type:MIME-Version:Message-Id:
	 In-Reply-To:References:Subject:From:To:Cc:Date;
	bh=TqB7/2g1NMmHXugGyHBzQ6/sqzLdlbE9rgPDFwwJgrM=;
	b=kvP4kQVKjApI+zNzzQOO+4UsShYifeEPCj26YXLlUKSCEqXFLpRNdQjKnvlQYh7FO57T
	 xoXg0jo11u6pVoBS6rfYxl0UXSXVvLaOcEeWWPgZ+FuplptmlvC7TW1GIm6JPVqWaVekf
	 feJYb8NR7fwCtKbyp9v0ywadT83MQ39Za5Gvj58ix/kxYjf9CyZaoUT7B6Z8x+Kpu2qBV
	 C/jI6z8uqJOgMrVneKEl9CIm6SjieLgHG4hJCh667gi1XOVGgFt5bMFZap1YtlP7sRoFI
	 z8XIdBaIdaFRrAeCL9/fZeIxQAwaPjbzUzujThmnjVD8SYnsDkFuzEtzU6UxU/sIvrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bF+rhn7l;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8FB7606A322
	for <bpf@vger.kernel.org>; Sat,  5 Dec 2026 04:29:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bF+rhn7l
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 21F9B1F00936;
	Sat,  5 Dec 2026 04:29:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796444966;
	bh=TqB7/2g1NMmHXugGyHBzQ6/sqzLdlbE9rgPDFwwJgrM=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=bF+rhn7lzZuC3clzq4GIUx9V7OdsaVQCkBr7ujr0w1MukTdYXhzFhZBFkUe2/oz73
	 eBkXZ+jkH4Sy/S2M9+n/nF3ZOA0njHL+lKUdb0HU9xM8ur2OKxBRTqZcboapDB9kgp
	 RKGEITSdOo3KH0QCPOgBcwuWe8P/ySJjRZpWnO5c94Zf4yXfEHuvhzdEDSIY9CMg9N
	 vdhyYQKxAcIKQ1TsRlWVujlJdXUvYRHdhKtg/8ZJA5Na4172NhG6NlkBVrfaiGMqkT
	 GJCOJ9oq7SRBXy9/QuAHF+i2ho1hdK6TayGkk/sfaTN2JbxMi80t9S3fqIZtRErcsk
	 wkTVZP4A/0xtw==
Content-Type: multipart/mixed; boundary="===============7203485088127200422=="
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-Id: <13d66e1c99a6b76ce201555a90eb32e5da50bd4f7a366d92e0bef6da5eed0c52@mail.kernel.org>
In-Reply-To: <20261205033801.1046411-5-alexei.starovoitov@gmail.com>
References: <20261205033801.1046411-5-alexei.starovoitov@gmail.com>
Subject: Re: [PATCH bpf-next 4/7] bpf, x86: Keep the state of may_goto in %r11
From: bot+bpf-ci@kernel.org
To: alexei.starovoitov@gmail.com,bpf@vger.kernel.org
Cc: daniel@iogearbox.net,andrii@kernel.org,eddyz87@gmail.com,memxor@gmail.com,ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,martin.lau@kernel.org,eddyz87@gmail.com,yonghong.song@linux.dev,mason@kernel.org,ihor.solodrai@linux.dev
Date: Sat,  5 Dec 2026 04:29:25 +0000 (UTC)

--===============7203485088127200422==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> bpf, x86: Keep the state of may_goto in %r11

TL;DR: Nit only: the comment on the landings array in struct jit_context
should mention may_goto, since max_landings now counts it too.

> diff --git a/arch/x86/net/bpf_jit_comp.c b/arch/x86/net/bpf_jit_comp.c
> --- a/arch/x86/net/bpf_jit_comp.c
> +++ b/arch/x86/net/bpf_jit_comp.c

[ ... ]

> @@ -5051,7 +5289,8 @@ struct bpf_prog *bpf_int_jit_compile(struct bpf_verifier_env *env, struct bpf_pr
>  	if (!addrs)
>  		goto out_addrs;
>  	for (i = 0; i < prog->len; i++)
> -		ctx.max_landings += bpf_is_pad_goto(&prog->insnsi[i]);
> +		ctx.max_landings += bpf_is_pad_goto(&prog->insnsi[i]) ||
> +				    insn_is_jit_may_goto(&prog->insnsi[i]);
>  	if (ctx.max_landings) {
>  		ctx.landings = kvmalloc_objs(*ctx.landings, ctx.max_landings);
>  		if (!ctx.landings)

This isn't a bug, but the comment on the landings array in struct
jit_context still reads:

	/*
	 * Room for one landing per unwind_goto and cancel_goto of the prog.
	 * Each pass fills the array again. ...
	 */
	struct jit_landing *landings;
	int max_landings;

Now that max_landings also counts each may_goto, and do_jit() takes a landing
for its slow path, could the comment mention may_goto as well?


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/47475675368
--===============7203485088127200422==--
