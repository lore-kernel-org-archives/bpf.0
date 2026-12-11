Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797014113;
	b=o1hdDweG5diM2P6Cm4iaGdoSfWzaeiyQEbHTeKm8F9t+U8UtSuvVWQCCdJ2LfkDuTsF6
	 M61V/QBPJiDmyqmwBkrqTMr5gtaytEgV99iG4DV7JV7VRn48YZEPN1th6n3L+KHtMrLMg
	 I16D+5WlZNQr5ZPKLGM8WhRu64wXnSZZd07p9Fktuw2GPNyz82jfZ7L9ZEmbEa33BlpSy
	 aIb6ruJ+oDiPOK9T2WehDpSY0qEV1hpb1i0u8MBBXGOu7ln8tBcP9HyffuzcWHTaOWIY1
	 ZC3HL4oweGbg61Hr5Ch2lZSuIrlXJdCv9Xd+x46HTnULE6jFOsjlwFpAPrFY3Qr/vBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797014113;
	h=Received:DKIM-Signature:Content-Type:MIME-Version:Message-Id:
	 In-Reply-To:References:Subject:From:To:Cc:Date;
	bh=nRsQ7OL2fhleLh7X/e0hfxhWnIBmI8Q8fTiYKtcqNZ4=;
	b=SvQEaQQ09OmhMBY6Xs4J8ou2ldQ7T4tFRVsPhvaJUPGQR+4p8bd+Xg1vWFHIweyao6EG
	 5A+R4LqJwesWU6PNRCx/RpkEqjT/86wghrXhX3J4ftyuL2dXWEIvkC78xLRB9kaedXeXT
	 kPgrtU/NlPQ+pQaE74hyq2J0iFIh1QVZ4y9iL+MO8CHoz6Ie8H+P+Y4gqWEr6ZkpQH6Zu
	 6bv16gYwlh42euhNipEWiMyH6oiE6exT5QfhQRAqJJB4JOAYJpk+z5dHTJ4fW4jiNaTSl
	 WmpXOQn0sTb9cNdhjNxCVTiazQRsEJCCJRkUhwZb+UySwgnd9vk+U6IeY4xZbhT9ENA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XmS3pcmK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CF02606A31A
	for <bpf@vger.kernel.org>; Fri, 11 Dec 2026 18:35:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XmS3pcmK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A93CA1F01563;
	Fri, 11 Dec 2026 18:35:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797014112;
	bh=nRsQ7OL2fhleLh7X/e0hfxhWnIBmI8Q8fTiYKtcqNZ4=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=XmS3pcmKrPjhdMZXjp5urDzf2oGZyWmLmdTtcSL2tVijaIqVx3O5LOx8qABUNeneG
	 iQh5xRmy/EgajNKxs0UFlREX9drR/mkD1gW/T/Mt4Io/hZuaC28NJmVa8ci2GU9uzh
	 O0/TTSF0SvFPJ7ANMslfVmx8QkZUEMiV/0zHOkOATXO9+omC9ZULUXudkAWA6S6Dqa
	 O9RcoBc5Nq3rE97mmHOmAC5SCjWrNS0lFo+F8lSPgakzUFSTne1agDUiKQ7BBo435v
	 cE1eeC+WjYv3KMUf5sDgPEYZDt/8vHlT/r2c1f3U30fCiiq/4h0IdF5OJA4VrtVK9V
	 NHISggZS4tnBg==
Content-Type: multipart/mixed; boundary="===============4617089298293215522=="
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-Id: <4b851fa69760e6e7d67e474d0a78c9e996f29bd9f97509eb9eca251d2b72257f@mail.kernel.org>
In-Reply-To: <20261211175712.19533-1-langston@galois.com>
References: <20261211175712.19533-1-langston@galois.com>
Subject: Re: [PATCH bpf-next v4] bpf: Preserve stack depth reserved for tail callers
From: bot+bpf-ci@kernel.org
To: langston@galois.com,ast@kernel.org,daniel@iogearbox.net,andrii@kernel.org,eddyz87@gmail.com,memxor@gmail.com
Cc: langston@galois.com,bpf@vger.kernel.org,martin.lau@linux.dev,song@kernel.org,yonghong.song@linux.dev,jolsa@kernel.org,emil@etsalapatis.com,ihor.solodrai@linux.dev,langston.barrett@gmail.com,ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,martin.lau@kernel.org,eddyz87@gmail.com,yonghong.song@linux.dev,mason@kernel.org,ihor.solodrai@linux.dev
Date: Fri, 11 Dec 2026 18:35:10 +0000 (UTC)

--===============4617089298293215522==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> bpf: Preserve stack depth reserved for tail callers

TL;DR: The fix may be incomplete: on JITs without subprog tail calls (x86_32,
arm32), a tail callee using may_goto can still overrun the caller's
MAX_BPF_STACK frame by 8 bytes, possibly clobbering the may_goto counter.

> diff --git a/kernel/bpf/fixups.c b/kernel/bpf/fixups.c
> --- a/kernel/bpf/fixups.c
> +++ b/kernel/bpf/fixups.c

[ ... ]

> @@ -4078,7 +4078,8 @@ int bpf_do_misc_fixups(struct bpf_verifier_env *env)
>  	if (ret)
>  		return ret;
>  	prog = env->prog;
> -	prog->aux->stack_depth = subprogs[0].stack_depth;
> +	prog->aux->stack_depth = max_t(u32, prog->aux->stack_depth,
> +				       subprogs[0].stack_depth);

Does this fully cover the JIT case named in the commit message (x86_32,
arm32)?  The tail caller reserves exactly MAX_BPF_STACK:

    if (!bpf_allow_tail_call_in_subprogs(env))
        prog->aux->stack_depth = MAX_BPF_STACK;

A tail callee can still be deeper than that.  When the JIT lacks subprog
tail call support, bpf_prog_stack_limit() caps the verified depth at
MAX_BPF_STACK, but the may_goto rewrite then adds 8 bytes on top:

    } else if (bpf_is_may_goto_insn(insn)) {
        int stack_off = -stack_depth - 8, ...
        stack_depth_extra = 8;

and the only check on the result skips JITed programs:

    if (stack_depth > MAX_BPF_STACK && !prog->jit_requested) {

So a JITed callee using fp-512 with a may_goto ends up with
subprogs[0].stack_depth = 520, its counter at fp-520, and
aux->stack_depth = 520.

The x86_32 JIT reuses the caller's frame on a tail call, since
emit_bpf_tail_call() jumps to bpf_func + PROLOGUE_SIZE and skips the callee's
'sub esp, STACK_SIZE'.  With a caller whose aux->stack_depth is 512, esp
stays at exactly fp-512, so the callee's may_goto counter at [fp-520, fp-512)
lies in the 8 bytes just below esp.  arm32 also skips the prologue and sizes
STACK_SIZE from aux->stack_depth, so the same applies there.

On x86_32 an interrupt pushes EFLAGS and CS into exactly those bytes, and
helper calls made by the callee write there too.  A clobbered counter would
remove the bound that may_goto gives the loop.

The comment above bpf_prog_stack_limit() states the invariant that this
breaks: "without subprogram tail calls, do_misc_fixups() gives every program
with tail calls a MAX_BPF_STACK frame, which a deeper frame would overrun."

The overrun now shrinks from (callee depth - caller depth) to at most 8
bytes, but it is still there.

Should the tail-call reservation also cover the largest post-verification
extra a callee can add (MAX_BPF_STACK + 8 for may_goto)?  Or should the
MAX_BPF_STACK recheck also apply to JITed programs when env->stack_limit ==
MAX_BPF_STACK, so that such JITs never get a frame deeper than the
reservation?


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/48844847883
--===============4617089298293215522==--
