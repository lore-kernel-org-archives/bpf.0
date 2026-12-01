Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796103728;
	b=fVkW5dYUcZh61pFppkIB25X/FdkoGZRHV2s+od5DNN29ssUxc5MyDvk+YKFN6hA6yrS1
	 mZmK5cPzR5iq0cKSU4ZXwLMOvXPLUBKHHxfjuPlO7u7SEJOx0cwqJDjmyOmyIgVu7110T
	 /kygYiFnEYIXqcjV1Yom6xr2iTqv2BrCiSi48Hq7TvpqV0U37OVdqKxyfl5BnUPesLTqv
	 CXI78areBzk/6Tj1jRobZPElaVCntnuFhi4rJMMCUVX6kBqLfnOwGI2nuQDe6L80jK73V
	 LGwp9x53Rw1EaP8yLpmYY9nQzq1+47A3X/BUIBK/uDTH4weNLZdZVU87P4s7eDhxJlw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796103728;
	h=Received:DKIM-Signature:Content-Type:MIME-Version:Message-Id:
	 In-Reply-To:References:Subject:From:To:Cc:Date;
	bh=Q2P726BkkjbCd4yZH26KNfc53nL1ZLYmhXvfx6fvd4U=;
	b=ffEncYpnpmP9M/aiLAKH6YCbdzingZGjYfhYekvvJteEkxxtJ9+1Jekv/sgULT3BmsJ7
	 WLnYZOYuRZR0pMxuukDvFjhFOKFBiy9w9Ke/F7rdOTwfNf8cgy2wsMJo8BdBOtJsnp4VY
	 ehBnpAtNNTzVg0xAjaYIhtIN7M5IXBAf5Mk9oo/XqEv6BWLbRoZx/JGHRJJ57FQTA7w8l
	 FzUc3P44jy4D8v3qnnb6DKJpx5cda1I/Kf3tlnoSooZ863rCIdBIamxsiBQPOK5P8/s68
	 6rvzm/8ySMQ/hlPYlcDBHlRGwDAHI8RVcTMkON1eO8grcFFhXQxTYdzqzAvRSU2Adjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S2l1VIvH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22181606A31A
	for <bpf@vger.kernel.org>; Tue,  1 Dec 2026 05:42:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S2l1VIvH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4C3191F000C1;
	Tue,  1 Dec 2026 05:42:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796103727;
	bh=Q2P726BkkjbCd4yZH26KNfc53nL1ZLYmhXvfx6fvd4U=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=S2l1VIvHS/WVNSax+kzKQ7idbviGrjfB4Is+/ueUxfnq1rirl8pJbFewEKSllCLaY
	 tIDYsdSqQX+F5YD8idgSJUSR7ATE91CdtLiImf5RypDbof+B2z23sxbK8WND5EajVj
	 2ruEEewQyeCVGgb6QjbMUF+jYoOLPAPFcWSNfW83x2Q5UMTDPL2HAmZ1CNPJmdkNto
	 S3oGHBTRfsla4cLjqiqBZyVbYFenusmRPYX2DFP7eCVzx2Fqn1yPqZttps50+Blw/y
	 sz5h7I5BAKp2jgrN5jEOcmWSZJdNmZZAFa6wnyw/v/MWiho+G7eOotgd08fUWpSNvw
	 GzcIU3JOyzP1w==
Content-Type: multipart/mixed; boundary="===============8800578499211086996=="
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-Id: <16300ca646f324f0bd87b6c258413fbba4db6d1807f410dc32188145180e7a1d@mail.kernel.org>
In-Reply-To: <33bbfdec2a3e0b6c2d26bfddc849feeb82d0ec2c.1796099738.git.memxor@gmail.com>
References: <33bbfdec2a3e0b6c2d26bfddc849feeb82d0ec2c.1796099738.git.memxor@gmail.com>
Subject: Re: [PATCH bpf-next v1 49/73] bpf: Cancel the program when the time of its own may_goto is up
From: bot+bpf-ci@kernel.org
To: memxor@gmail.com,bpf@vger.kernel.org
Cc: ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,eddyz87@gmail.com,emil@etsalapatis.com,ihor.solodrai@linux.dev,kkd@meta.com,kernel-team@meta.com,ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,martin.lau@kernel.org,eddyz87@gmail.com,yonghong.song@linux.dev,mason@kernel.org,ihor.solodrai@linux.dev
Date: Tue,  1 Dec 2026 05:42:06 +0000 (UTC)

--===============8800578499211086996==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> bpf: Cancel the program when the time of its own may_goto is up

TL;DR:
- Selftests may fail on JITs without unwind support (s390x, riscv64,
  powerpc64, loongarch): may_goto_far, cond_break5, stack_arg
- Inaccurate may_goto_nop comment and commit message
- Misplaced prototype and stale test comment (nits)

> diff --git a/include/linux/bpf_verifier.h b/include/linux/bpf_verifier.h
> --- a/include/linux/bpf_verifier.h
> +++ b/include/linux/bpf_verifier.h

[ ... ]

> @@ -1310,6 +1311,8 @@ struct bpf_insn_aux_data {
>  	/* below flags are initialized once */
>  	u32 bb_end:1; /* last instruction of a basic block */
>  	u32 guard_place:1; /* it is the place for may_goto if the loop needs one */
> +	/* a may_goto that jumps over nothing but may_gotos: bpf_opt_remove_nops() removes it */
> +	u32 may_goto_nop:1;

Does this comment match what bpf_mark_may_goto_nops() actually marks?

The walk also skips 'ja' nops and every self addr_space_cast, so in
'may_goto +1; ja +0; r0 = 0' the may_goto is marked even though it does not
jump over only may_gotos.

Also, bpf_opt_remove_nops() does not always remove a marked insn.  Its own
comment says "If the cast stays, so does the may_goto that jumps over it",
and insn_is_nop() keeps insns with indirect_target or nospec set, which
bpf_mark_may_goto_nops() does not check.  When the program is not is_priv,
sanitize_dead_code() runs and no nops are removed at all.

The commit message repeats this with "The verifier removes such an insn".
Would something like "a may_goto that jumps only over nops and casts that
may become nops; it is not a site, and bpf_opt_remove_nops() usually
removes it" be accurate?

[ ... ]

> @@ -2262,6 +2283,7 @@ void bpf_flow_new_pass(struct bpf_verifier_env *env);
>  void bpf_flow_drop_guards(struct bpf_verifier_env *env);
>  bool bpf_flow_guard_is_guess(struct bpf_verifier_env *env, int idx);
>  int bpf_flow_place_guards(struct bpf_verifier_env *env);
> +void bpf_mark_may_goto_nops(struct bpf_verifier_env *env);
>  /* verifier.c, for flow.c */

this isn't a bug, but this prototype sits in the flow.c block of
bpf_verifier.h while bpf_mark_may_goto_nops() is defined in
kernel/bpf/fixups.c and called from bpf_check().  Could it move to the
'/* Functions in fixups.c, called from bpf_check() */' block next to
bpf_opt_remove_nops() and bpf_lower_cast_mov()?

[ ... ]

> diff --git a/tools/testing/selftests/bpf/prog_tests/may_goto_far.c b/tools/testing/selftests/bpf/prog_tests/may_goto_far.c
> --- a/tools/testing/selftests/bpf/prog_tests/may_goto_far.c
> +++ b/tools/testing/selftests/bpf/prog_tests/may_goto_far.c

[ ... ]

> @@ -74,14 +79,14 @@ static void test_far(int off, bool subprog)
>  	insn = fill(insn, back, BPF_REG_8);
>  	*insn++ = BPF_EXIT_INSN();
>  
> -	fd = bpf_prog_load(BPF_PROG_TYPE_SYSCALL, NULL, "GPL", insns, insn - insns, &opts);
> +	fd = bpf_prog_load(BPF_PROG_TYPE_SCHED_CLS, NULL, "GPL", insns, insn - insns, &opts);
>  	free(insns);
>  	if (!ASSERT_GE(fd, 0, "prog_load"))
>  		return;
>  
>  	err = bpf_prog_test_run_opts(fd, &topts);
>  	ASSERT_OK(err, "test_run");
> -	ASSERT_EQ(topts.retval, 0, "retval");
> +	ASSERT_EQ(topts.retval, 2, "retval");
>  	close(fd);
>  }

Does this expectation hold on every architecture?  Retval 2 only holds
where the may_goto is a cancellation site.  For the four 'subprog'
subtests the may_goto is in subprog 1, which has a caller in the program,
so it can be cancelled only when bail_unwinds is set:

    si[s].bail_unwinds = si[s].can_unwind ||
                         (s && env->prog->jit_requested &&
                          bpf_jit_supports_unwind() && ...);

Only the x86 and arm64 JITs override bpf_jit_supports_unwind().  On s390,
powerpc, riscv and loongarch, which do support the timed may_goto,
frame_cannot_unwind() returns BPF_CONFLICT_CANNOT_UNWIND, the subprog is
marked stuck and the insn stays a plain jump:

    if (sub->stuck || frame_cannot_unwind(env, env->cur_state)) {
            ...
            sub->stuck = true;
            return 0;
    }

After the time is up the jump goes to the target the program gives it, r0
is 0 from 'r0 = r9', and the program returns 0, so ASSERT_EQ(topts.retval,
2) fails.  The same happens with the interpreter (bpf_jit_enable=0), where
jit_requested is false and every subtest returns 0.

may_goto_far is not in DENYLIST.s390x, and s390x runs test_progs in BPF CI.
timed_may_goto.c, in contrast, skips when !is_jit_enabled() and stops
before its unwinding checks on anything but x86_64 and aarch64.

Should the subprog subtests be skipped, or expect 0, when the JIT cannot
unwind, and should the test skip without a JIT?

Also, this isn't a bug, but the header comment above test_far() still
begins 'Syscall prog that loops until may_goto expires', while the load now
uses BPF_PROG_TYPE_SCHED_CLS.

[ ... ]

> diff --git a/tools/testing/selftests/bpf/progs/verifier_iterating_callbacks.c b/tools/testing/selftests/bpf/progs/verifier_iterating_callbacks.c
> --- a/tools/testing/selftests/bpf/progs/verifier_iterating_callbacks.c
> +++ b/tools/testing/selftests/bpf/progs/verifier_iterating_callbacks.c

[ ... ]

>  SEC("socket")
> -__success __retval(1)
> +__load_if_JITed()
> +__success __retval(0)
>  int cond_break5(const void *ctx)
>  {
>  	int cnt1 = zero, cnt2;
>  
> -	/*
> -	 * There is one time slice for all may_goto of the prog. When it's used up a function that
> -	 * is called after that makes no iteration. So this loop has an end.
> -	 */
> +	/* This loop has an end: it does not use up the time slice of the prog. */
>  	for (; cnt1 < 100;) {
>  		cond_break;
>  		cnt1++;
>  	}
>  
> +	/* The loop of the subprog does. The prog is unwound from there. */
>  	cnt2 = static_subprog();
>  
> -	/* main and subprog have to loop a bit */
> -	return cnt1 > 1 && cnt2 > 1 ? 1 : 0;
> +	return cnt1 > 1 && cnt2 > 1 ? 1 : 2;
>  }

Will cond_break5 pass on JITs that cannot unwind?  __load_if_JITed() only
skips the interpreter, and the test has no __arch_x86_64/__arch_arm64 tag.

The time slice is used up in static_subprog(), whose frame has a caller in
the program.  Its cond_break is cancelled only if the subprog has
bail_unwinds, and frame_cannot_unwind() returns BPF_CONFLICT_CANNOT_UNWIND
for '!frame_is_top(st) && !sub->bail_unwinds'.  Only x86 and arm64 override
bpf_jit_supports_unwind(); s390x, riscv64, powerpc64 and loongarch use the
weak default of false but return true from bpf_jit_supports_timed_may_goto().

There check_may_goto_site() marks static_subprog stuck and the may_goto
stays a plain jump.  The commit message says this too: "a frame cannot be
cancelled if ... it has a caller in the program and the JIT has no
unwind_exit".  static_subprog() then leaves its loop with a large cnt, main
has no may_goto after the call, and the program returns 1 instead of 0.

Before this patch the test expected 1 and passed on every JIT.  Now
verifier_iterating_callbacks/cond_break5 would fail on s390x, which BPF CI
runs, and on riscv64, powerpc64 and loongarch.  cond_break4 is not affected
because its loop is in the main prog.

Should cond_break5 carry the same __arch_x86_64/__arch_arm64 tags used by
the other unwinding tests in this patch, or expect 1 where the subprog
cannot unwind?

[ ... ]

> diff --git a/tools/testing/selftests/bpf/progs/verifier_stack_arg.c b/tools/testing/selftests/bpf/progs/verifier_stack_arg.c
> --- a/tools/testing/selftests/bpf/progs/verifier_stack_arg.c
> +++ b/tools/testing/selftests/bpf/progs/verifier_stack_arg.c

[ ... ]

> @@ -982,9 +982,13 @@ static long spins_then_reads_8args(long a, long b, long c, long d, long e, long
>  	);
>  }
>  
> +/*
> + * The callee is unwound when the time is up: it does not get to the loads of its args, which
> + * are behind the jump of may_goto, and tc drops the packet.
> + */
>  SEC("tc")
> -__description("stack_arg: the time of may_goto is up, then the callee reads its args")
> -__success __retval(876)
> +__description("stack_arg: the time of may_goto is up, the callee with args in the stack is unwound")
> +__success __retval(2)
>  __naked void stack_arg_may_goto_timeout_in_callee(void)

Does __retval(2) hold on riscv64?  This test has no __arch_ tag and sits in
the block guarded by:

    #if (defined(__TARGET_ARCH_x86) || defined(__TARGET_ARCH_arm64) || \
        (defined(__TARGET_ARCH_riscv) && __riscv_xlen == 64)) && \
        defined(__BPF_FEATURE_STACK_ARGUMENT)

riscv64 implements bpf_jit_supports_timed_may_goto() but not
bpf_jit_supports_unwind().  spins_then_reads_8args() is a subprog called
from main, so frame_is_top() is false and bail_unwinds is false there.
frame_cannot_unwind() then returns BPF_CONFLICT_CANNOT_UNWIND,
check_may_goto_site() marks the function stuck and the may_goto stays a
plain jump.  When the time is up the callee loads its stack args and the
program returns 876 as before, so verifier_stack_arg fails on riscv64
(it is not in DENYLIST.riscv64).

verifier_patch_list.c in the same patch handles this split with
__arch_x86_64 __arch_arm64 on patch_list_insert_in_front and a separate
patch_list_insert_in_front_no_pads for s390x, riscv64 and loongarch.
Should this test get the same treatment, with a riscv64 variant that
still expects 876?

[ ... ]


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/46579809730
--===============8800578499211086996==--
