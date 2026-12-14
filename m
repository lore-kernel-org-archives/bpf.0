Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797290892;
	b=pmGWmDYRuPr3jN1Uz/4lc8MYkAf5ke1uuwIjUsdaenOne1Zfht31qOLJ1+Rbm44kVI+K
	 qxOH4BeGe93rFEQ4gLBWc//5CL5gMzN9UlkcNocc4uAunPgiVFWZNizT7bQvhpHB7L75/
	 mQgDwSr6y7f2c+2Wpd7tunNQb0NR1i1q620gvgR5Db6Mc3BfW1ftQ6IHSFfDmdWpXmGgh
	 jlctM8kL7qCFZowsU00mQh66wsktUt6pTBOxKe/hubOR7TK4H6g1BAGWD9RbfH1T6a2vV
	 QNPFNhspqAPzR/NDl4u3+ylWbmW+ZxeoQyTsZYfiApOLJjhX5JMZ86PQF9RdsbrR0TQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797290892;
	h=Received:DKIM-Signature:Content-Type:MIME-Version:Message-Id:
	 In-Reply-To:References:Subject:From:To:Cc:Date;
	bh=0uzSG21i/sdgQAYx7KhAVE/G01v+CXpdyjhwtUtbVNw=;
	b=0SaDVQP3iy+MmG8YQLwZEp6xHWLQ68AFMEd4cU9tajy1gfRcLAZawvKCIjyqr9m1x7KW
	 A/wErrUSEzzF0gxJr2DR+Nn7Pki5g0lrUOeUl7l+rptzoV/uS8MEN75LOrkzs7cAAEQKF
	 HVocNxICssMOSO7kF7lAWSvdkA7yfq4+gcGmjVpEucOD8WwOgiGIdUGpIQwzveS1jx3/L
	 QFpr5oXptW3xPRwLZoPcvndKh6iLz7euCmUAEIDz1hPfeyWlCV99bd6CcxCX645ahIC/y
	 KEFwxn+IjRKpCXo33WRtDnMdOLcBH/YTO9xvXhMoWjsswBVMpPzhjLYEZGVgpR1B1dA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eKzdIdme;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1C3B606A31D
	for <bpf@vger.kernel.org>; Mon, 14 Dec 2026 23:28:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eKzdIdme
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 284511F01569;
	Mon, 14 Dec 2026 23:28:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797290892;
	bh=0uzSG21i/sdgQAYx7KhAVE/G01v+CXpdyjhwtUtbVNw=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=eKzdIdmeWXFm64u/YstcpSJcW00A6s3NJHLom9kX6v36iqbFi9SVJtJQgzI9lXBqN
	 KXONsvRyR1BuKc2itX4/gA/n94Tfi12XqINPDZgnmZVSP8IE3w7YVBW47jZiBLviXD
	 cUuR/CxM7qkZU25Zu9zQGl/iZPXkIB+noa3Pc4GEHgVwCJp1dpRbughuBHOx2zFbdm
	 5KbV/1gqfm5Gx557jaMQG5Gw5aFPUPvMJ1qnGu7SpKBt9o4eBatsuZRw15gVii1JLJ
	 o9Vv4WTpZ1+xIsKnh4mrqRSkNBTYYh/c/Mb6BThBLfNRXHRnibLDR7KJ5X6neEa3JX
	 P3PYoFLiGfjcg==
Content-Type: multipart/mixed; boundary="===============3100408778486257580=="
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-Id: <7b1bdb49add358d8e21231cb18ec1e119e0d8bc4de95823e5947586b2b857f93@mail.kernel.org>
In-Reply-To: <20261214224538.483666-4-langston@galois.com>
References: <20261214224538.483666-4-langston@galois.com>
Subject: Re: [PATCH bpf-next v5 3/3] bpf: Reject tail call targets too deep for their caller's frame
From: bot+bpf-ci@kernel.org
To: langston@galois.com,ast@kernel.org,daniel@iogearbox.net,andrii@kernel.org,eddyz87@gmail.com,memxor@gmail.com
Cc: langston@galois.com,bpf@vger.kernel.org,martin.lau@linux.dev,song@kernel.org,yonghong.song@linux.dev,jolsa@kernel.org,emil@etsalapatis.com,ihor.solodrai@linux.dev,langston.barrett@gmail.com,ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,martin.lau@kernel.org,eddyz87@gmail.com,yonghong.song@linux.dev,mason@kernel.org,ihor.solodrai@linux.dev
Date: Mon, 14 Dec 2026 23:28:10 +0000 (UTC)

--===============3100408778486257580==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> bpf: Reject tail call targets too deep for their caller's frame

TL;DR: Possible out-of-bounds stack write: if JIT fails and a tail-calling
program falls back to the interpreter, its caller's frame may not be reserved,
so the new stack_depth check can pass a target that overruns it.

> diff --git a/kernel/bpf/arraymap.c b/kernel/bpf/arraymap.c
> --- a/kernel/bpf/arraymap.c
> +++ b/kernel/bpf/arraymap.c

[ ... ]

> +/*
> + * The interpreter, and JITs without tail calls from subprogs, run a tail
> + * call target in its caller's frame, which is MAX_BPF_STACK deep.
> + */
> +static bool prog_fits_tail_call_frame(const struct bpf_prog *prog)
> +{
> +	if (prog->jited && bpf_jit_supports_subprog_tailcalls())
> +		return true;
> +	return prog->aux->stack_depth <= MAX_BPF_STACK;
> +}

The comment says the caller's frame is MAX_BPF_STACK deep.  Is that always
true?

bpf_do_misc_fixups() only reserves that frame when the verifier expects no
subprog tail call JIT:

    if (!bpf_allow_tail_call_in_subprogs(env))
        prog->aux->stack_depth = MAX_BPF_STACK;

bpf_allow_tail_call_in_subprogs() is evaluated before the program is
JITed.  On an arch with bpf_jit_supports_subprog_tailcalls() and
CONFIG_BPF_JIT_ALWAYS_ON=n, a single-function caller that does a tail call
and has jit_requested set does not get its frame reserved, and its
stack_depth stays small.

__bpf_prog_select_runtime() then picks an interpreter based on that small
depth and tries the JIT.  If bpf_int_jit_compile() fails, for example
because bpf_jit_binary_pack_alloc() returns NULL, or because
bpf_jit_charge_modmem() returns -EPERM once bpf_jit_limit is exceeded, the
program is still accepted as interpreted since tail calls do not set
jit_required:

    if (!fp->jited && jit_needed) { *err = -ENOTSUPP; return fp; }

An unjited target with stack_depth up to 512 then passes
prog_fits_tail_call_frame(), since prog->jited is false and
512 <= MAX_BPF_STACK.  It also passes __bpf_prog_map_compatible(), because
owner->jited == fp->jited == 0.

In ___bpf_prog_run(), JMP_TAIL_CALL only does 'insn = prog->insnsi; goto
select_insn;' and keeps the caller's FP, so the target's FP-512 stores can
land up to 480 bytes below the caller's 32-byte stack[].  Isn't that the
same out-of-bounds stack write that "bpf: Preserve stack depth reserved for
tail callers" addresses for the bpf_jit_enable=0 case?  That commit's
message says "x86_64 and arm64 always use a JIT that supports them", but
the JIT failure fallback above seems to contradict it.

Since __bpf_prog_map_compatible() forces the caller and target to agree on
->jited, a check that only looks at the target can't see this case.

Could the reservation follow the runtime that is actually chosen, for
example by keeping the MAX_BPF_STACK reservation for any program with a
tail call that could end up interpreted?  Or could the fallback refuse a
tail-calling program whose frame was not reserved?  At the least, should
the comment avoid claiming the frame is always MAX_BPF_STACK deep?

No later commit in the reviewed range addresses this.


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/49415172610
--===============3100408778486257580==--
