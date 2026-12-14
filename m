Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797290888;
	b=WnNrq2mVJzA/AStkQcwpR0zc9R5G210qdWLGTXrNU8UVoXFibJn82WTbu5GCYVdhA8aa
	 LDN8ihUzqCHapoFbkbb3w04b222uGQzBSXJ/DHDHt+jmRwkm9O3ReMaj3NJxlqspceVv1
	 yGRHXnrm+C3F3D6At+1k1UOARrWcmJJ/Rg0bZAitBlXiplZdIg6fekfjdkVOStb/T0CYo
	 fGqgBUxP4scCapse4RWZ05yT/wiNgu0pXjJkjPZHH43drkVrNRGhpi6hm50bCPBiIXWuG
	 daob0eHgQ94RhsSjMSBpyF5lfCs3YTz2Jf37ZNU1iMvMgwS1m5ACnF5ZQAfrosBeWAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797290888;
	h=Received:DKIM-Signature:Content-Type:MIME-Version:Message-Id:
	 In-Reply-To:References:Subject:From:To:Cc:Date;
	bh=THcIpDZPMKeOD/OwgFFMc0/VAhkW1sf94JwJB+RUUEk=;
	b=GQZuAiDdPUOheyAUXqxluQEfsnmhwNs5O8d15YD6RFMtxk5BGXEnrLAkZk/7vFp7a9vO
	 U7THqdWLLTVeG8GPXmB31TXo+xqX66XBHZxsG+TW51qXyQc3u22qEkdf4B1ubqxS9R5NC
	 pEdBmB2Qqo6Sed4V+Y96oPF0WBuprWJq5KS/kVsYnSRETc90FtDQEyPXhuTbF6P2gl2hX
	 aL2LMVkJZ67BIEtMsyczw3QAyWPWE77edfMY5PrK8uW4/sVaN/EQdjDpgvMIRhne26fZW
	 qfPcPw0VhInI6l1niz90+hVx8H9xjR4H+v0iO5yZxCGaE6AAfAM00lBkKd61pPp26hA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="O6YR/4WX";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9CC5606A31D
	for <bpf@vger.kernel.org>; Mon, 14 Dec 2026 23:28:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O6YR/4WX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5F8C81F00936;
	Mon, 14 Dec 2026 23:28:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797290888;
	bh=THcIpDZPMKeOD/OwgFFMc0/VAhkW1sf94JwJB+RUUEk=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=O6YR/4WXij/fp6aXL10Zpynt9wzHTAyM9sVp+p2gV0keNjhBwItnLG4xX0wOZubdZ
	 3zMJ76ijsMZTeUXRK98LUmDhFvlzQYw1lZ+bkz9tQDzmZ+ksy19Dp1CQD2O9F6npei
	 jOzC5XnyZKsQPzWhdjJHfhozxuFHXy1S51jCgbgjJn9QRSfKYcOH04Uxvv+Yy1Jaf/
	 mc6USosImimi0TBsK9JFKs3F+3izgF5BljcxJDybhcXx9+d/fMhIjtXTb7OeoKQbdF
	 is11Sf+w2nmKoWDlwzQ+DFk32CXrZLW+33FMfkdh83jUSHiDfMEPNBYXan9CM63tmQ
	 md5fF8dfO2u4Q==
Content-Type: multipart/mixed; boundary="===============8142864910152647411=="
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-Id: <958bc05e4cf114d145d4799f95d98cbf32241228167d7168cb9a83d32d5dbdc8@mail.kernel.org>
In-Reply-To: <20261214224538.483666-3-langston@galois.com>
References: <20261214224538.483666-3-langston@galois.com>
Subject: Re: [PATCH bpf-next v5 2/3] bpf: Limit stack depth on JITs without subprog tail calls
From: bot+bpf-ci@kernel.org
To: langston@galois.com,ast@kernel.org,daniel@iogearbox.net,andrii@kernel.org,eddyz87@gmail.com,memxor@gmail.com
Cc: langston@galois.com,bpf@vger.kernel.org,martin.lau@linux.dev,song@kernel.org,yonghong.song@linux.dev,jolsa@kernel.org,emil@etsalapatis.com,ihor.solodrai@linux.dev,langston.barrett@gmail.com,ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,martin.lau@kernel.org,eddyz87@gmail.com,yonghong.song@linux.dev,mason@kernel.org,ihor.solodrai@linux.dev
Date: Mon, 14 Dec 2026 23:28:06 +0000 (UTC)

--===============8142864910152647411==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> bpf: Limit stack depth on JITs without subprog tail calls

TL;DR: Behaviour change: the new stack check may reject programs that are
never tail call targets (e.g. 512 bytes plus may_goto) on JITs without subprog
tail calls, breaking an existing selftest; the changelog doesn't mention it.

> diff --git a/kernel/bpf/fixups.c b/kernel/bpf/fixups.c
> --- a/kernel/bpf/fixups.c
> +++ b/kernel/bpf/fixups.c

[ ... ]

> @@ -4005,7 +4005,13 @@ int bpf_do_misc_fixups(struct bpf_verifier_env *env)
>  			subprogs[cur_subprog].stack_extra = stack_depth_extra;
>  
>  			stack_depth = subprogs[cur_subprog].stack_depth;
> -			if (stack_depth > MAX_BPF_STACK && !prog->jit_requested) {
> +			/*
> +			 * The interpreter can't run a deeper frame, and a JIT
> +			 * without subprog tail calls runs a tail call target in
> +			 * its caller's MAX_BPF_STACK frame.
> +			 */
> +			if (stack_depth > MAX_BPF_STACK &&
> +			    !bpf_allow_tail_call_in_subprogs(env)) {
>  				verbose(env, "stack size %d(extra %d) is too large\n",
>  					stack_depth, stack_depth_extra);
>  				return -EINVAL;

Does this reject programs that are never used as tail call targets?

Only a tail call target runs in its caller's reserved MAX_BPF_STACK frame.
A program attached directly gets its own frame; on x86_32, emit_prologue()
sizes it from bpf_prog->aux->stack_depth via STACK_SIZE, and arm32 does the
same.

Before this change, a program using 512 bytes of stack plus may_goto (520
after fixups) was JITed and ran correctly on these JITs.  Now it fails with
-EINVAL ("stack size 520(extra 8) is too large") on x86_32, arm32, mips,
sparc64, ppc32 and riscv32.

tools/testing/selftests/bpf/progs/verifier_stack_ptr.c has
stack_check_size_512_with_may_goto_jit ("PTR_TO_STACK stack size 512 with
may_goto with jit"), marked __load_if_JITed() __success __retval(42).
test_loader.c runs it whenever bpf_jit_enable is non-zero, on any
architecture, so it would now fail on those JITs.  Neither this commit nor
the next one in the range updates it.

The commit message says the check applies "whenever the JIT doesn't support
subprog tail calls", but doesn't say that programs which are never tail
call targets are now refused.

The next commit, 9dcf6313a271 ("bpf: Reject tail call targets too deep for
their caller's frame"), adds prog_fits_tail_call_frame() in
prog_fd_array_get_ptr(), which refuses exactly the programs that would
overrun the caller's frame, at the point where they become tail call
targets.  Its message says it "shouldn't trigger at all" with this patch
applied, so the load-time rejection here is broader than the overflow
requires.

Could the selftest be restricted to JITs with subprog tail calls (or its
expectation changed), and could the changelog mention that these programs no
longer load on such JITs?  Alternatively, could the prog-array check in
9dcf6313a271 be the only guard, so standalone programs keep loading?


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/49415172610
--===============8142864910152647411==--
