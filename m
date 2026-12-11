Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797008789;
	b=lp97mb/jYzfFfVH4AghR46E7qGIJZGPpmcVZl+6Z4bmJ5QU3eNhwuz+jluNKJaR0l2g/
	 DzP3LRyqlNjRq9R5OloiKSsCg3RjfCkXv61V1OCFPcMEQAR7+jaBvo6QVpil5BMxy3OWh
	 W6iESvTPpOGVT89pBtSBk455FqW0fct/eyg23DgpTQUxxRJK0iwufCg2SqhU/TdPJVigk
	 YyAQTypVGcg3a1Xu5YnRvDSUlCzwLqhYqMEsZTxqXxEme673JLKmZs6mDZYqI8dqHbzy7
	 7b1R3tqDgm9OSuYoH7ORExzjTni7Ui1V4kSqblQqFavp35TFrbmY4jtgqN1TNg6dVPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797008789;
	h=Received:DKIM-Signature:Content-Type:MIME-Version:Message-Id:
	 In-Reply-To:References:Subject:From:To:Cc:Date;
	bh=9VXZirjKvmO6R9W8qPZQFyUB/zoE/xVPOM1gf/DjZu4=;
	b=ftSt6JVCTHEQAA+Me3cjt3bMXGjiY94mrDn03QKsj9N8dSpxEdtkKrPwS93ogBecDJ93
	 QZG1KJXlYqFZe2+XMMCFsWOTUkmWPA6z+8YpL/gCJ7Io1kSL7b5uTz/vDz+GaAqbAIiIQ
	 Ea9VsK7hKGRuzOM6CVDfO7vY4z+3r1U1iLGF8cbojYFhXTFoVk2DRCo/aYDdpfl5Oe2dc
	 nwzFO6lLNwNxC3LCa/6US3B5XIk1TnT+YjxsP+UtnLp3doGy8YVFkR3eQllLpcj3nVLwX
	 QVnkIRpmy0sNM4AXkKPNABmLd9KNVCR9ogv7t0ySeubRYuqCI12V1k/s/YewLC0T/Ww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NXmNkOnD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E216B606AE96
	for <bpf@vger.kernel.org>; Fri, 11 Dec 2026 17:06:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NXmNkOnD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A87291F01562;
	Fri, 11 Dec 2026 17:06:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797008788;
	bh=9VXZirjKvmO6R9W8qPZQFyUB/zoE/xVPOM1gf/DjZu4=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=NXmNkOnDW/bcugxDXm7qhztoNPYUZt7MkUkVFGBifXTsV3b32/QFFQTPQXzTwwJeg
	 uS3M/iYFln730nscIpeRcTa7qsznnrCEPqNbTRDUmn1ahPgxAznY0XbCqj4I+ojJTw
	 CKl2y8eXyd4oH35odp85Bz0eTpVOV0CuZPsNVFYSEjS19+bcT2EtS1/zVSi27QgI83
	 ZJtfLygshRdvg0iWtaUmUvRiYfd7z+9+xQKoQyzXGVFpC/65g9FiWIQbcqx47DSS7X
	 XFEjuY6s2uTBYNMWQJNB1kh62ralfnFH2vyhhtmbbJO6paj9+UG7GxV66EAOmkvpRV
	 LqwzGiq6M/FkQ==
Content-Type: multipart/mixed; boundary="===============8571025404872065899=="
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-Id: <733ae866a896a8629f88b252a1c9bf32c71febb8f812f5508b7000b36f4e94ed@mail.kernel.org>
In-Reply-To: <20261211163317.4035150-1-langston@galois.com>
References: <20261211163317.4035150-1-langston@galois.com>
Subject: Re: [PATCH bpf-next v3] bpf: Preserve interpreter stack depth for tail calls
From: bot+bpf-ci@kernel.org
To: langston@galois.com,ast@kernel.org,daniel@iogearbox.net,andrii@kernel.org,eddyz87@gmail.com,memxor@gmail.com
Cc: langston@galois.com,bpf@vger.kernel.org,martin.lau@linux.dev,song@kernel.org,yonghong.song@linux.dev,jolsa@kernel.org,emil@etsalapatis.com,ihor.solodrai@linux.dev,langston.barrett@gmail.com,ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,martin.lau@kernel.org,eddyz87@gmail.com,yonghong.song@linux.dev,mason@kernel.org,ihor.solodrai@linux.dev
Date: Fri, 11 Dec 2026 17:06:26 +0000 (UTC)

--===============8571025404872065899==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> bpf: Preserve interpreter stack depth for tail calls

TL;DR:
- Possible stack out-of-bounds write remains in the interpreter if the JIT
  fails and falls back (pre-existing, not introduced here)
- Changelog (and maybe subject) should mention the fix also covers 32-bit JITs

> A tail call reuses the caller's stack space. The verifier initially
> reserves MAX_BPF_STACK for a tail caller, but this value is later
> overwritten. In the interpreter, a tail callee can then perform OOB
> writes to the kernel stack.
>
> [ ... ]
>
> This affects kernels built with the interpreter, i.e. with
> CONFIG_BPF_JIT_ALWAYS_ON=n, when net.core.bpf_jit_enable=0 or on
> architectures without a JIT. x86_64 and arm64 always use the JIT.

The stated impact covers only the interpreter, but the overwrite fixed here
also affected JITed programs on arches whose JIT does not implement
bpf_jit_supports_subprog_tailcalls().  On those arches
bpf_allow_tail_call_in_subprogs() is false, so the MAX_BPF_STACK
reservation was also overwritten for JITed tail callers.

Several of these JITs size the caller frame from prog->aux->stack_depth and
run the tail callee inside it, because the tail call jumps past the
callee's prologue:

- x86_32: emit_prologue(&prog, bpf_prog->aux->stack_depth), and
  emit_bpf_tail_call() adds prologue_size and jumps.
- arm32: _STACK_SIZE = ctx->prog->aux->stack_depth + SCRATCH_SIZE, and
  emit_bpf_tail_call() does 'goto *(prog->bpf_func + prologue_size)'.

So since 011832b97b31 a tail callee with a larger stack also wrote below
the caller's JIT frame on these 32-bit arches, and this patch fixes that
too.  Could the changelog (and possibly the subject, which says
"interpreter") mention the JIT case?

> diff --git a/kernel/bpf/fixups.c b/kernel/bpf/fixups.c
> index 82eb9185c3a8..15c48bb84cdc 100644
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

This isn't introduced by this patch, but it looks like a path the fix
leaves open in the same interpreter configuration
(CONFIG_BPF_JIT_ALWAYS_ON=n).

The new max_t() keeps MAX_BPF_STACK only when the tail-call branch stored
it, and that branch stores it only when !bpf_allow_tail_call_in_subprogs(),
which is:

    return env->prog->jit_requested &&
           bpf_jit_supports_subprog_tailcalls();

So the decision depends on whether the JIT was requested, not on whether
the program ends up JITed.  Consider an arch whose JIT supports subprog
tail calls but does not force JIT_ALWAYS_ON (riscv64, s390, powerpc64,
loongarch), running with bpf_jit_enable=1.  A single-function tail caller
then keeps prog->aux->stack_depth = subprogs[0].stack_depth.

__bpf_prog_select_runtime() calls bpf_prog_select_interpreter() before it
tries the JIT, and that picks interpreters[] from this small depth:

    u32 stack_depth = max_t(u32, fp->aux->stack_depth, 1);
    u32 idx = (round_up(stack_depth, 32) / 32) - 1;

If the JIT then fails, the program falls back to that interpreter, since
nothing sets jit_required for tail calls:

    if (!fp->jited && jit_needed) { *err = -ENOTSUPP; return fp; }

The JIT can fail when bpf_jit_charge_modmem() returns -EPERM for a
!bpf_capable() loader once bpf_jit_limit is exceeded, when an allocation
fails in bpf_int_jit_compile(), or when constant blinding fails.
__bpf_prog_map_compatible() only requires the prog array owner to be
non-JITed as well, and nothing compares stack depths.

Can an interpreted callee with a 512-byte stack then be tail called from an
interpreter frame sized for the caller alone?  ___bpf_prog_run() handles
JMP_TAIL_CALL with 'insn = prog->insnsi; goto select_insn;' on the same
stack[] array, which would give the same stack-out-of-bounds write this
commit fixes.

Should the reservation (or the interpreter selection) also cover a program
that falls back from the JIT, e.g. by keying on the tail call itself rather
than on jit_requested?


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/48828503655
--===============8571025404872065899==--
