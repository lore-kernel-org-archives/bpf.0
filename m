Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796102747;
	b=Op+4SHA2yBxT0Q0K5VC+GmKGoMaeoDcN5XmSCHUVWD8amHTBk8UkfXzSEoTxjT0LGDat
	 S3tm23Qn3l+CILy9zyx6+SeQqsXtsscN+OwvxpMA+E0G6JjWB3bZpkiDTa4qFXxmy3+Lu
	 AezUQiOsx9l7PbAYKhTkZdI1OxZGhG1oSJ6KOGO/AW6Nu0ibPjoMcAggwG/d35jb9nBMe
	 C4soCemkb0tm6ZjRuyE/QCiDphyJq9VrBdHZ//intPx00Ex6f4dTv96HPH0qzY8ZKbFgO
	 TV61N/v/M1B/KFvzZck0o0/IjtqBUPQGFyCkjUDfWlJ68szo2r3CSqQkmoeqpJ7fQjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796102747;
	h=Received:DKIM-Signature:Content-Type:MIME-Version:Message-Id:
	 In-Reply-To:References:Subject:From:To:Cc:Date;
	bh=wGcj4Id0CDv1Tu2iuKbTowtshWXUEE3fxZpp7dkqgH8=;
	b=WrUJENUsp2xq6xLHnNFpzkCiCFlaxaZzliGuYNH+p7oN//fcjERMPo2yx+qj4CUh0u0j
	 ybj3zt6dqopePyz1n8yMRtYG/E3hZdQrCs8ZrNx0UxKIEb/rTuZg5iymzVZ01KvU4FzQ2
	 4kV7SjPsNjjEzHLXpVGPr6is6QIAHEMe+Te1ozEBr+Pk7isiljtuOSLCefYQcto4eWTGu
	 17LnTOTbYri9VaNsP5n0E6l6GlxEI9YpPSSSoh8BRzqKtXQl7unCiNTIgyhpShucxqAh7
	 UIY9lMrq5qiET1J1j0Mkd+xJtBEJfJUikR65sl7+ST/BBL4tOuL2iRaXMuRqnPE3Pig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DAVnS17a;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C006606A31A
	for <bpf@vger.kernel.org>; Tue,  1 Dec 2026 05:25:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DAVnS17a
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 48C421F000C1;
	Tue,  1 Dec 2026 05:25:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796102746;
	bh=wGcj4Id0CDv1Tu2iuKbTowtshWXUEE3fxZpp7dkqgH8=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=DAVnS17aG+5SiF15nIiKzWzuEgbqz79nsgvKORJ2h6GZMZoY/LPK6uR2JFvNrJZ0J
	 FL51U/anzPa3bfbtQBGog1HPxoOumgK0Aly+6DzVf6sUMtzlpg/5Ls3sga0fO5XIGl
	 ZAWjowXTTThoa71SqJzz0G+oAndeb/E1v8BoTJa9HA595KyreAU+l5iEb+QlgFFAq2
	 nilQtQg3OLZKGum+ZZ0IIxqbO32mKM0EEPeVnM0tqUhnV23DZTNyrYLZ9ZmYja6ATV
	 r0HJfoNKDb/SLqyGCQWdJ0DIaZCQRrmv33kajpUV+HITjPO3PC+dkzAriKE7JqTZ39
	 IYfGzeffXmXqw==
Content-Type: multipart/mixed; boundary="===============1702572976567059473=="
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-Id: <7f88620295f3fa76f57c98988e1d325e5fb4bce950a37a1778196aeb9f6e23d0@mail.kernel.org>
In-Reply-To: <d732b4bfe44c57e2efe36639e3896b4f57d32071.1796099738.git.memxor@gmail.com>
References: <d732b4bfe44c57e2efe36639e3896b4f57d32071.1796099738.git.memxor@gmail.com>
Subject: Re: [PATCH bpf-next v1 60/73] bpf: Don't let hidden stack words turn on the private stack
From: bot+bpf-ci@kernel.org
To: memxor@gmail.com,bpf@vger.kernel.org
Cc: ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,eddyz87@gmail.com,emil@etsalapatis.com,ihor.solodrai@linux.dev,kkd@meta.com,kernel-team@meta.com,ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,martin.lau@kernel.org,eddyz87@gmail.com,yonghong.song@linux.dev,mason@kernel.org,ihor.solodrai@linux.dev
Date: Tue,  1 Dec 2026 05:25:45 +0000 (UTC)

--===============1702572976567059473==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> bpf: Don't let hidden stack words turn on the private stack

TL;DR: Excluding hidden words from the private-stack decision may move small
frames to the kernel stack, so a deep subprog chain that loaded before could
now fail with -EINVAL; the changelog says placement is unchanged.

> diff --git a/kernel/bpf/verifier.c b/kernel/bpf/verifier.c
> --- a/kernel/bpf/verifier.c
> +++ b/kernel/bpf/verifier.c

[ ... ]

> @@ -6392,14 +6403,17 @@ static int check_max_stack_depth(struct bpf_verifier_env *env)
>  			continue;
>  		}
>  		/*
>  		 * Request private stack support only if the subprog stack
>  		 * depth is no less than BPF_PRIV_STACK_MIN_SIZE. This is to
>  		 * avoid jit penalty if the stack usage is small.
> +		 * Only the stack that the insns of the program use counts: the hidden words of
> +		 * the landing pads must not make a small function pay for a private stack.
>  		 */
> -		if (round_up_stack_depth(env, si[s].stack_depth) >= BPF_PRIV_STACK_MIN_SIZE) {
> +		if (round_up_stack_depth(env, bpf_stack_depth_of_prog(&si[s])) >=
> +		    BPF_PRIV_STACK_MIN_SIZE) {
>  			si[s].priv_stack_mode = PRIV_STACK_ADAPTIVE;
>  			env->prog->aux->jits_use_priv_stack = true;
>  		}

This changes which frames count against the combined kernel stack limit,
so a program that loaded before this patch can now be rejected.

A PRIV_STACK_ADAPTIVE subprog is left out of the chain sum, because
subprog_stack_size() returns only its outgoing args:

    if (sub->priv_stack_mode == PRIV_STACK_ADAPTIVE)
        return args;
    return round_up_stack_depth(env, sub->stack_depth + args);

Before the patch, hidden words that took a frame to 64 bytes or more gave
it a private stack, which removed the whole frame from the sum that
check_call_depth() compares with env->stack_limit.

After the patch, a frame whose program stack rounds below 64 stays on the
kernel stack, and adds stack_depth (hidden words included) to the chain.

bpf_hidden_slots_fit() runs this same check_max_stack_depth() as a trial
via try_max_stack_depth(env, true).  If the trial now fails while the
check without hidden words passes, take_value_word() returns
BPF_CONFLICT_NO_ROOM, plan_rejects() is true in bpf_pads_settle(), and the
load fails with -EINVAL ("no room in the stack for the value").

For example, take a tracing program on an arch with a private stack but
no large stack (riscv64, ppc64), so env->stack_limit = MAX_BPF_STACK =
512.  With a static chain of 9 subprogs, each with 48 bytes of program
stack and one hidden word:

    before: each frame is 56 bytes, rounds to 64, goes to the private
            stack, chain sum is about 0
    after:  each frame stays on the kernel stack at 64 bytes,
            9 * 64 = 576 > 512, so the hidden words do not fit
            (without them 9 * 48 = 432 fits)

The last paragraph of the commit message says "Where the hidden words are
kept does not change", but for every frame that loses its private stack
the hidden words move from the private stack to the kernel stack.

Could the changelog state this trade-off?  Or should a frame fall back to
the private stack when the hidden words do not fit in the kernel stack
chain?


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/46579809730
--===============1702572976567059473==--
