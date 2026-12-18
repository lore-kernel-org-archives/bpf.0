Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797633443;
	b=CGczMtF9CQ19gZ7QJDlRoiUixrzMEoCBnJOGeAR2HpXlqxxbBMJZDldGQD04xQ6Jp22G
	 8SvO052Z5IbxSsqpYtXMJXA21U+ep8rXheS4Yx5UTR2kczYArBjB9JEDPVk0BnuQHW2da
	 SFC9RXEE3BZy5BVjNxFyfu/T104Gmnr55YK5fqkPds/Q1m2esn20SJ35yBYP8KYDKUiQT
	 6JFOtn8ljtV/bSKWR3OVVctzIvbmJUx19a0Io8W/iJb0QG7qNtsYVBkJaubIuYROwBp2C
	 XFOai+Zz1j8suJCdmQeZFIDpUvpCGzHquoI9C4ioohBP+x717iaUUIW0aRkJP1iCQDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797633443;
	h=Received:DKIM-Signature:Content-Type:MIME-Version:Message-Id:
	 In-Reply-To:References:Subject:From:To:Cc:Date;
	bh=CokwSLcg/NBOt5a/bXNNzUyC+XCAyFEwoSmkhi4CbIA=;
	b=PhA0fBJPBwE903ls4An3PwwRj9DfZ9ENFNcn/baNlgweoQpNyDAawbpDxRMtCVMZ0USQ
	 dav8Ipb2MLX1nNlYkIeNjv+OeYNYjGh6WEuXKVH5a5ZvkeqrPtD3ze5Xs88ns54jfPk2r
	 jjyfyaE7W3OXvQo0fzpvzRtNu1oYMJ4jSeGSt2+GBK+/8ndH+FFZZvsYXJNGYRPBuSpen
	 Aw1StMCSO/TRPQDOmdG4TwsVg1EVqI+TtRJlGoSLi8U1eAaXTEiiNrA4mC7eO9mYdeUOQ
	 6Kqu07TwHU7Sr+V/EpuRkhHPeEVre/QqcvaeTcgnwoLZdS9fY2SyWo1J/QzC0d0BysA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bFwPOreJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 276FC606A32D;
	Fri, 18 Dec 2026 22:37:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bFwPOreJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 31BAC1F000D9;
	Fri, 18 Dec 2026 22:37:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797633442;
	bh=CokwSLcg/NBOt5a/bXNNzUyC+XCAyFEwoSmkhi4CbIA=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=bFwPOreJxdWkl8ZHFn5YUZJ3pu0cP8RLYG1OWfvwDU7hPNJ/E1bigtj0lbjjOq5vw
	 gQdDebywPon3NpKgNldw219s930EzMf9AKo2jCqQK7C8GnZaXW3Tiwi+w2qZewwdfR
	 4uoC3aZtWfOuSCVyTsQy0r4Z6/rtlJRmKdVcTnutHAYT+86X5HyjN9lorr/jc8onrG
	 gGJDWfnunHJyVNmvNko+jYKUt7/A4Fx6C49QnniiSn0oWKvPviKsdXOHXQsGz+SOfy
	 uOowz+xr6wvYU8eurkoCLjr8saRDihlgeGaly6DzrYKuz0gT7kaivoxIZmjvPJUcyn
	 iLW5DToqFWp0A==
Content-Type: multipart/mixed; boundary="===============4832933845164086326=="
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-Id: <e2f633f0ad5188bb4751daea123dbf51b98859c06ad1c1e61e5ce93949ab64e4@mail.kernel.org>
In-Reply-To: <20261218212936.2353958-2-langston@galois.com>
References: <20261218212936.2353958-2-langston@galois.com>
Subject: Re: [PATCH bpf-next v7 1/2] bpf: Size the tail call frame when selecting the runtime
From: bot+bpf-ci@kernel.org
To: langston@galois.com,ast@kernel.org,daniel@iogearbox.net,andrii@kernel.org,eddyz87@gmail.com,memxor@gmail.com
Cc: langston@galois.com,bpf@vger.kernel.org,martin.lau@linux.dev,song@kernel.org,yonghong.song@linux.dev,jolsa@kernel.org,emil@etsalapatis.com,ihor.solodrai@linux.dev,john.fastabend@gmail.com,maciej.fijalkowski@intel.com,James.Bottomley@HansenPartnership.com,deller@gmx.de,linux-parisc@vger.kernel.org,langston.barrett@gmail.com,ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,martin.lau@kernel.org,eddyz87@gmail.com,yonghong.song@linux.dev,mason@kernel.org,ihor.solodrai@linux.dev
Date: Fri, 18 Dec 2026 22:37:20 +0000 (UTC)

--===============4832933845164086326==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> bpf: Size the tail call frame when selecting the runtime

TL;DR: Commit message understates the cost: on ppc32, mips and riscv32
tail-calling programs may now reserve about 528 extra stack bytes per frame,
not 32.

>     A JIT with subprog tail calls never shares the
>     frame, since a subprog's frame sits below the main program's frames.
>     [ ... ]
>     Not all of these JITs run the target in the caller's frame:
>     ppc32, mips and riscv32 give it its own frame and just reserve 32 bytes
>     more than they need.

> diff --git a/kernel/bpf/core.c b/kernel/bpf/core.c
> --- a/kernel/bpf/core.c
> +++ b/kernel/bpf/core.c

[ ... ]

> @@ -3185,6 +3187,14 @@ static struct bpf_prog *bpf_prog_jit_compile(struct bpf_verifier_env *env, struc
>  #ifdef CONFIG_BPF_JIT
>  	struct bpf_prog *orig_prog;
>
> +	/*
> +	 * A JIT without subprog tail calls can run the target in the frame of
> +	 * the caller. On top of MAX_BPF_STACK the target needs 8 bytes for
> +	 * may_goto and 24 bytes for inlined bpf_loop().
> +	 */
> +	if (prog->aux->tail_call_reachable && !bpf_jit_supports_subprog_tailcalls())
> +		prog->aux->stack_depth = MAX_BPF_STACK + 32;

Is "just reserve 32 bytes more than they need" accurate for ppc32, mips and
riscv32?

These JITs tear down the caller's frame before jumping to the target, so a
tail caller there only needs its own stack_depth.  For example, mips
emit_tail_call() calls build_epilogue(), ppc32 bpf_jit_emit_tail_call()
calls bpf_jit_emit_common_epilogue(), and riscv32 uses __build_epilogue(true).

bpf_jit_supports_subprog_tailcalls() is false on all three (ppc32 returns
IS_ENABLED(CONFIG_PPC64), mips and riscv32 use the weak default), and they
all size their frame from aux->stack_depth.  So a tail-calling program with
16 bytes of stack now gets a frame of MAX_BPF_STACK + 32 bytes.  Before this
patch the end of bpf_do_misc_fixups() overwrote the MAX_BPF_STACK store with
the program's own depth, so the extra is about 528 bytes per frame, not 32.

The "32 bytes" figure only holds relative to the MAX_BPF_STACK that was
reserved before 011832b97b31.

Could the changelog give the real cost for these JITs, up to
MAX_BPF_STACK + 32 minus the program's own depth?


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/50394111354
--===============4832933845164086326==--
