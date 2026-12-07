Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796614996;
	b=rF40pTl+4sVlvHmOb5aqctp2Sv/qZVEI9s+6cFXV5lhM4FKhmloI8h7+hRdCg0g7Dy0c
	 HROmqhDBHds5bGzbuAlxmSnucaf7j96H9SC54RkkwiaUjpahQxtehnBYMAum+mgARFv9n
	 OYAtr2ajwRczn7SeK231Hnkc2RrjzdYvVnLDAjqcUUu07sHZif1MQFcLZJm50ajXlSBt0
	 jSetqPikm8/ydRNV5gjbcWQfZ+IYF408GdNiP3aaXZA09Gzx2eZ9XgIDtpA3X5jWv07TT
	 gEq2Ga6nSuDFXkw2B7McEOX4mR83Hy0CTvcbvlWreV7to4XPOOKT5RcZxRezrmXvA/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796614996;
	h=Received:DKIM-Signature:Content-Type:MIME-Version:Message-Id:
	 In-Reply-To:References:Subject:From:To:Cc:Date;
	bh=1rZnlTftII6vIdFCF/gFLb6wOy0N+TprRmD7TXzIiw8=;
	b=g6bZQBFeovyze1YSJxYSo188rTpYC7kil6L4WNZU8IB8MDsETbNHSkOb+Dzwj9qE7zmV
	 L/Ym0Ao53wZxcAxt/DO3j5hCGW8di7SM3jGSxLBwFZjRoDn+KruHk7LfgVMPppDUJuhL5
	 Nhe8l6lL1TrfN4tSQcfuWdIKJ+7k2kK8VrvWp0xsifQMPC00Ho5HQrztRqQ9vv3LRK9Yk
	 6ZN0Pg16edb+2YFVFjJUxsTANN65yGhSZYQf0EXp8J0pGj9LFfaDl1TYDzEGMJX6jDlRs
	 +Pc8ZFkNXzAMfbFc9gXQC0uYrUu+MaNem/RkNpQbXIrB3OCA/3wE06ZZdSxkszH5V+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jAag1xQB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8E26606A31D
	for <bpf@vger.kernel.org>; Mon,  7 Dec 2026 03:43:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jAag1xQB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 49DBF1F0093B;
	Mon,  7 Dec 2026 03:43:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796614996;
	bh=1rZnlTftII6vIdFCF/gFLb6wOy0N+TprRmD7TXzIiw8=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=jAag1xQBH4yXm9+SfJEss7xJoySqMJvKCX2LR0S97yS33u03Sun1Kutfv4Z4p0CSA
	 JA2+m0sSZVCAyje62T/U+HO+Ro8FCrPdZHAsUydv/yVea68lZyhvPcom/vQKs2zvF1
	 KwsyrB6Cv2TjjDLctkzI2ZoNIANO+u8U/zObrD7BIudeEas0Gs/bHCKymhUfN60yqc
	 oWsUml+hA0MGyJluPsGW8b9hE+11F9nRI4X2Bloqqy9YuOjuHOXSygDwg3pYfxWOwz
	 ecM3KhhgTYrGLH72QQcSqZ9QND6hhE4LjtAW1PcW6oXSckVr4P2k4TlTMbzmY8vRA1
	 Fq/hClU+3EijQ==
Content-Type: multipart/mixed; boundary="===============5792208403252454175=="
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-Id: <fb9a5ac4d21e992d18aa95240aba811918293cbe0c26280f6423f132f4f2f24b@mail.kernel.org>
In-Reply-To: <20261207030454.1522917-2-alexei.starovoitov@gmail.com>
References: <20261207030454.1522917-2-alexei.starovoitov@gmail.com>
Subject: Re: [PATCH bpf-next 1/7] bpf: Load the arena base once per invocation
From: bot+bpf-ci@kernel.org
To: alexei.starovoitov@gmail.com,bpf@vger.kernel.org
Cc: daniel@iogearbox.net,andrii@kernel.org,eddyz87@gmail.com,memxor@gmail.com,puranjay@kernel.org,xukuohai@huaweicloud.com,linux-arm-kernel@lists.infradead.org,ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,martin.lau@kernel.org,eddyz87@gmail.com,yonghong.song@linux.dev,mason@kernel.org,ihor.solodrai@linux.dev
Date: Mon,  7 Dec 2026 03:43:15 +0000 (UTC)

--===============5792208403252454175==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> bpf: Load the arena base once per invocation

TL;DR: Commit message only, plus a comment nit: the stated reason for
excluding the exception callback (kernel can call it) looks wrong, though the
exclusion is safe, and a code comment misdescribes JITs not converted.

> bpf: Load the arena base once per invocation
>
> Each function that accesses arena saves r12 on x86 or x28 on arm64,
> loads the arena base into it and restores it on exit. A program that is
> split into small functions pays for it in every call:
> [ ... ]
> Add aux->direct_calls_only for subprogs that are entered by call insns of
> their own program only. Callbacks, targets of callx and the exception
> callback are not such subprogs, since the kernel can call them. Main
> programs and the functions that are not direct_calls_only load the base
> when any function of the program accesses arena. The rest inherit it.
> [ ... ]
> Signed-off-by: Alexei Starovoitov <ast@kernel.org>

The message says the exception callback is excluded because the kernel
can call it.  Is that accurate?

bpf_throw() is never called; the verifier replaces each call with a jump
to a landing pad (kernel/bpf/pads.c), and mark_subprog_exc_cb() notes
"The landing pads of the main program call it":

kernel/bpf/fixups.c emit_pad() emits BPF_CALL_REL(0) in the pads of a main
program, and that call is retargeted to the exception callback's start.
bpf_check_attach_target() also rejects fentry/freplace attachment to it
("programs cannot attach to exception callback").

So the exception callback appears to be entered only by call insns of its
own program, from a frame that has already loaded the base.  Excluding it
via !env->subprog_info[i].is_exception_cb is safe, since it only makes the
callback save and reload r12/x28 again, but the stated reason looks wrong.

Later patches in the series build on direct_calls_only (the short prologue
without ENDBR/CFI in 7e2797cc7001, sibling calls in 85fa41e6bfed and the
short arm64 frames in 70c87d825e08).  Could the message state the real
reason for keeping the exclusion (for example, being conservative), or
drop it?

> diff --git a/kernel/bpf/core.c b/kernel/bpf/core.c
> index 4249abbf6ae4..d9d6e2b7db3b 100644
> --- a/kernel/bpf/core.c
> +++ b/kernel/bpf/core.c
> @@ -3073,7 +3073,7 @@ static bool bpf_prog_select_interpreter(struct bpf_prog *fp)
>  
>  /*
>   * Whether a function has an insn that works with the arena base, which a JIT
> - * sets up in the prologue when bpf_prog_uses_arena_insns() says so. Decided on
> + * sets up in the prologue when bpf_prog_sets_arena_base() says so. Decided on
>   * the final insns of the function: an access through an arena pointer has been
>   * rewritten to a BPF_PROBE_MEM32 form by then, a cast to the user address
>   * space keeps BPF_ADDR_SPACE_CAST, and a kfunc call with an __arena argument,

This isn't a bug, but is the new wording accurate for every JIT?

Only the x86 and arm64 JITs are converted here.  The other arena-capable
JITs still decide per function with bpf_prog_uses_arena_insns():

arch/riscv/net/bpf_jit_core.c:     if (bpf_prog_uses_arena_insns(prog)) {
arch/powerpc/net/bpf_jit_comp.c:   if (bpf_prog_uses_arena_insns(fp)) {
arch/s390/net/bpf_jit_comp.c:      if (bpf_prog_uses_arena_insns(fp)) {
arch/loongarch/net/bpf_jit.c:      if (bpf_prog_uses_arena_insns(prog)) {

For those JITs a direct_calls_only subprog with arena insns still loads
the base in its own prologue even though bpf_prog_sets_arena_base() returns
false for it, and the old wording was correct for all of them.  The new
comment on bpf_prog_sets_arena_base() in filter.h ("For JITs that keep the
base in a callee saved register") has the same problem, since riscv keeps
the base in callee-saved S7 (RV_REG_ARENA) and does not use that helper.

Could the comment name both helpers, for example "... sets up in the
prologue when bpf_prog_sets_arena_base(), or bpf_prog_uses_arena_insns()
for the JITs that load it in every function, says so"?


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/47741295801
--===============5792208403252454175==--
