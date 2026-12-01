Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796103704;
	b=sPCTeBjFcukbD68ffy3HPkSE2IpotUhTN61ste6roU867GkR+UlUEdec+Ti3pOMCoeYZ
	 JuoaLSCtzT+r6pfgrQzlRnO7+DGsezQK0dY2IX3qRdcZyksYIbq/cC8JZQHL2PwIgL4yM
	 jztoZA/IzbCBQC0gVXaArBuANIhYY/6b1840R32HS8GKnC19XraCcfBTlrBMwYX+gagEh
	 9Q9yYet99kykYlVkodI63BB7RybzCB8PJjjAu7Lt63aqFTnLpQAhp3TL7S/zWpLXo4w+T
	 xMfQqGmakdtap5xqtB4+7lNN9IrZWhukJO7Dpm4JlDr0YcdVB9EOnHt/10390E1hvIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796103704;
	h=Received:DKIM-Signature:Content-Type:MIME-Version:Message-Id:
	 In-Reply-To:References:Subject:From:To:Cc:Date;
	bh=fh/4E9qHCMwEaKBZOiyv7C7YCj/YkVmn/kh+x+A1uPY=;
	b=Ghy8x363XSmb73chejCPS8lvnBVDur4euHolLiXQYzvZ7m0NGs/0HOkdisdVokECceBP
	 56hvb9VwpxdObRMi4nwRqbn2f16Oa+RQBqb/MhFgt6ed1kmGPvP3ieN0P7KkZMDATjswd
	 ljfq70ZgIO66brluS8HEIWB2hkrJnxTScYHIFeml8DmNHoVl4sOgK7ruiXZ3FbjxzFpCe
	 5J6Z2Vk7UlHxh7C6vNcadrNm3/j2XAfOCW0u5weaCTRcJyAvHhpIjyfGAcAtrEaQ/6N5k
	 oxa50BxYZYTibWWooLfNLq/fHSlcaCM/c1AXvNHPyfsaHL92Uk6gJTMNQqWkDeJuESg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lR1put4o;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7518C606A31A
	for <bpf@vger.kernel.org>; Tue,  1 Dec 2026 05:41:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lR1put4o
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 84C1F1F000C1;
	Tue,  1 Dec 2026 05:41:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796103704;
	bh=fh/4E9qHCMwEaKBZOiyv7C7YCj/YkVmn/kh+x+A1uPY=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=lR1put4o+6oWhWNVpB0LZv6B4NBu0hLHpIsILb8vGWiojs6J4trhCR12BDnGJMjcQ
	 K1M/oMcoDhxIzo55RkuOztJDpQhX3OW0wkn8IWwfHOLSWsfosSMRillNiEzfcPU8+g
	 7w5QxFdWyQnZDWGUKDAhBLBv2O1o73RG6WmC4OcnANihabUYMn5VxpUmbbPmE7zJHc
	 ZpsXHWHNH1OD2p7p0QurzwDiO7rwXMmZWmhXvLHrDd0kQRSCPkDvhi9y1vEPZFp2GP
	 juh+OG6qDlbRJ2Vb5Qhu8E5RY2ItIjS/HcXoKFMZH1psQyNXpPyQ/MIPgI9G9URuc7
	 +EjWRc5Uh3cJw==
Content-Type: multipart/mixed; boundary="===============5178933958467668561=="
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-Id: <5c1c7662068e540ceed7b077830dc1d66ae2c0a283e3684e550a871c9d561b84@mail.kernel.org>
In-Reply-To: <41bf0d2933ec449a5c55a45416f89680de6dab1f.1796099737.git.memxor@gmail.com>
References: <41bf0d2933ec449a5c55a45416f89680de6dab1f.1796099737.git.memxor@gmail.com>
Subject: Re: [PATCH bpf-next v1 15/73] bpf: Add unwind_goto after calls of subprogs
From: bot+bpf-ci@kernel.org
To: memxor@gmail.com,bpf@vger.kernel.org
Cc: ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,eddyz87@gmail.com,emil@etsalapatis.com,ihor.solodrai@linux.dev,kkd@meta.com,kernel-team@meta.com,ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,martin.lau@kernel.org,eddyz87@gmail.com,yonghong.song@linux.dev,mason@kernel.org,ihor.solodrai@linux.dev
Date: Tue,  1 Dec 2026 05:41:42 +0000 (UTC)

--===============5178933958467668561==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> bpf: Add unwind_goto after calls of subprogs

TL;DR:
- Programs using function-table callbacks may be rejected by the verifier,
  depending on call order, though they loaded before
- Possible NULL write to cg.marks in mark_recursive_subprogs() on allocation
  failure

> diff --git a/include/linux/bpf_verifier.h b/include/linux/bpf_verifier.h
> --- a/include/linux/bpf_verifier.h
> +++ b/include/linux/bpf_verifier.h

[ ... ]

> @@ -1311,12 +1330,15 @@ struct bpf_subprog_info {
> +	/*
> +	 * It can leave with unwind_exit: the verifier adds the unwind_goto that its calls lack. Not
> +	 * if a helper calls it, see subprog_cannot_unwind().
> +	 */
>  	bool bail_unwinds: 1;
> -	/* some call of it is not followed by unwind_goto */
> -	bool plain_call: 1;
> +	/* it has an unwind_exit, or a state left it with unwind_exit in this pass */
> +	bool did_unwind: 1;

The comment says a subprog that a helper calls does not get bail_unwinds.
Is that true for a subprog whose address comes from a table of functions
(env->func_ptrs) rather than from ld_imm64?

mark_recursive_subprogs() marks only ld_imm64 callbacks as CB/BELOW_CB.  A
subprog in env->func_ptrs gets CALLED only:

	for (i = 0; i < env->func_ptr_cnt; i++) {
		...
			cg.marks[j] |= CALLED;

So with CAP_PERFMON and an unwinding JIT it starts the pass with
bail_unwinds set.  The program can still read the pointer from the table
and pass it to a helper (check_func_ptr_read(), see the selftest
callx_rodata_callback_one_of_two), and then two programs that loaded before
this patch are now rejected:

(a) The subprog is recursive (it calls itself, or it does callx and is in
the table).  In push_callback_call() check_cb_unwind() runs before
subprog_cannot_unwind(), and bpf_subprog_unwinds() still returns
sub->recursive && sub->bail_unwinds.  So bpf_loop(n, table[0], ctx, 0)
without an unwind_goto fails with "no unwind_goto after the call of
bpf_loop()".  Before the patch the plain call that forms the recursion set
plain_call, so bail_unwinds was false and the program loaded.

(b) The subprog has a loop that gets a may_goto.  If the program first
calls it with callx and later passes it to bpf_loop(), check_loop_guard()
-> frame_can_unwind() sees bail_unwinds and unwinds, and unwind_frame() sets
did_unwind.  At the bpf_loop() call subprog_cannot_unwind() then fails with
"callback cannot unwind at insn N: X() does".  If bpf_loop() comes first,
bail_unwinds is cleared and the same subprog loads, so the result depends on
insn order.  Before the patch, plain_callx && addr_taken set plain_call and
the may_goto left the loop.

did_unwind combines two things: the subprog has an unwind_exit of its own,
and the verifier chose to unwind it at a site where it could have fallen
back.  Because of that, subprog_cannot_unwind() cannot tell a real conflict
from a choice it could undo.

The commit message lists the cases that fail with "the frame cannot
unwind".  It does not mention these two errors, and no selftest covers
"callback cannot unwind at insn".

Later commits in the series fix this.  0c46504b2d72 ("bpf: Add unwind_goto
after helpers with a callback") removes the unwind_goto requirement from
check_cb_unwind(), which fixes (a) for helpers that have a callback pad such
as bpf_loop().  e25530913ac3 ("bpf: Check that a helper whose callback may
unwind has an unwind label") makes subprog_cannot_unwind() repeat the pass
(env->faults_late) instead of failing on did_unwind, which fixes (b).  The
regression is present in this commit and in the commits between.

> diff --git a/kernel/bpf/verifier.c b/kernel/bpf/verifier.c
> --- a/kernel/bpf/verifier.c
> +++ b/kernel/bpf/verifier.c

[ ... ]

> @@ -3359,12 +3359,30 @@ static int record_callx_edge(struct bpf_verifier_env *env, int caller, int calle
> +static int subprog_cannot_unwind(struct bpf_verifier_env *env, int subprog)
> +{
> +	struct bpf_subprog_info *sub = &env->subprog_info[subprog];
> +
> +	if (sub->did_unwind) {
> +		verbose(env, "callback cannot unwind at insn %d: %s() does\n",
> +			env->insn_idx, bpf_subprog_name(env, subprog));
> +		return -EINVAL;
> +	}
> +	sub->bail_unwinds = false;
> +	return 0;
> +}

Can this reject programs that loaded before this commit, depending on the
order in which the verifier explores the program?

A subprog F that is reached through a function-pointer table in a frozen map
only gets CALLED, so it has bail_unwinds when JIT unwind and CAP_PERFMON are
available.  check_func_ptr_read() turns a single-target read of the table
into a PTR_TO_FUNC, and ARG_PTR_TO_FUNC accepts it, so F can also be the
callback of bpf_loop().

Consider a program that calls F directly (or through callx) and later passes
table[0] == F to bpf_loop(), with no unwind_goto after the helper call, and
F contains a loop with no trip count:

On the direct call, check_loop_guard() finds that frame_can_unwind() is true
for F's frame.  push_unwind_edge() is followed by unwind_frame(), which does:

	st->unwound = sub->bail_unwinds && !frame_is_top(st);
	...
	sub->did_unwind |= st->unwound;

Later push_callback_call() runs for bpf_loop().  check_cb_unwind() returns 0
because F neither can_unwind nor is recursive.  bpf_is_unwind_goto(insn + 1)
is false, so subprog_cannot_unwind() runs, sees did_unwind and fails with
"callback cannot unwind at insn N: F() does".

-EINVAL is recoverable, but every pass explores in the same order and
restores did_unwind from the snapshot, so do_check_all() ends in REJECT.
Before the patch the plain call (or plain_callx) set plain_call, so
bail_unwinds was false, the may_goto left the loop and the program loaded.
If the helper call happens to be explored first, bail_unwinds is cleared and
the same program loads.

The comment says "Fails if @subprog already left at a site", but the commit
message's list of what changes for programs that load today does not mention
this rejection.

The same root cause has a second effect.  subprog_cannot_unwind() clears
bail_unwinds only for the callback itself.  The callees of such a
function-table callback keep bail_unwinds, because nothing marks them
BELOW_CB.  A may_goto in a callee then unwinds into the callback frame,
where frame_can_unwind() returns false (in_callback_fn), and the program is
rejected with "landing pad of call at N: conflict: the frame cannot unwind".
This contradicts the commit message's statement that in a callback and in
what it calls 'a may_goto still leaves the loop'.  A recursive
function-table callback fails even earlier, in check_cb_unwind() ("no
unwind_goto after the call of bpf_loop()"), because recursive &&
bail_unwinds holds before subprog_cannot_unwind() can clear it.

Later in the series, 0c46504b2d72 ("bpf: Add unwind_goto after helpers with
a callback") stops calling subprog_cannot_unwind() for helpers that have an
unwind label, such as bpf_loop().  e49eff9842d3 ("bpf: Cancel a program at a
fault in arena") and e67560bb7d19 ("bpf: Cancel the program when the time of
its own may_goto is up") change subprog_cannot_unwind() to repeat the pass
instead of failing, and e67560bb7d19 adds stuck_frame_calls().  The
regression still exists at this commit.

[ ... ]

> @@ -6007,55 +6023,62 @@ static int mark_recursive_subprogs(struct bpf_verifier_env *env)
[ ... ]
>  	for (i = 0; i < env->func_ptr_cnt; i++) {
>  		j = bpf_find_subprog(env, env->func_ptrs[i].xlated_off);
> -		if (j >= 0)
> +		if (j >= 0) {
>  			si[j].addr_taken = true;
> +			cg.marks[j] |= CALLED;
> +		}
>  	}

Can this write through a NULL cg.marks?  This loop has no check of err,
unlike the loops around it that are guarded by !err.

bpf_call_graph_init() allocates cg->marks with kvcalloc(cnt, sizeof(u16),
BPF_VERIFIER_GFP), and BPF_VERIFIER_GFP is GFP_KERNEL_ACCOUNT |
__GFP_RETRY_MAYFAIL | __GFP_NOWARN, so it can fail, for example when the
loader's memcg is at its limit:

	cg->marks = kvcalloc(cnt, sizeof(u16), BPF_VERIFIER_GFP);
	if (!cg->first || !cg->marks)
		return -ENOMEM;

On failure cg->marks is NULL.  Before this patch the loop only set
si[j].addr_taken.  Now it also does 'cg.marks[j] |= CALLED;', which writes
through NULL whenever env->func_ptr_cnt > 0.

resolve_func_ptrs() fills env->func_ptrs before this function runs
(bpf_check() calls it before mark_recursive_subprogs()), for any program
that uses callx and has a frozen map holding function offsets (this needs
allow_ptr_leaks).  So a privileged loader under memory pressure, or with
failslab injection, can hit a NULL write during program load instead of
getting -ENOMEM.  The code is unchanged at the end of the series
(c916df4614a0).  Would gating the loop on !err, or jumping to out right
after a failed init, avoid this?

[ ... ]

>  		si[s].bail_unwinds = si[s].can_unwind ||
> -				     (s && !si[s].plain_call && !bpf_subprog_is_global(env, s) &&
> -				      bpf_jit_supports_unwind() &&
> -				      !bpf_prog_is_offloaded(env->prog->aux));
> +				     (s && !bpf_subprog_is_global(env, s) &&
> +				      env->prog->jit_requested && bpf_jit_supports_unwind() &&
> +				      !bpf_prog_is_offloaded(env->prog->aux) && bpf_may_unwind(env) &&
> +				      (cg.marks[s] & (CALLED | BELOW_CB)) == CALLED);

Can valid programs that loaded before this patch be rejected here when a
helper calls a callback whose address comes from a table of functions
(env->func_ptrs) rather than from ld_imm64?

CB, and through it BELOW_CB, is set only for a bpf_pseudo_func ld_imm64.  A
subprog in func_ptrs gets only CALLED.  push_callback_call() expects such a
callback ("might be taken in another function or read from a map, see
check_func_ptr_read()"), and its callees do not get BELOW_CB, so they keep
bail_unwinds too.

Before this patch, any plain callx set plain_callx, which made every
addr_taken subprog plain_call.  Their plain calls made their callees
plain_call too.  None of them had bail_unwinds, and a may_goto there left
the loop.  Now:

1. A table-derived callback X passed to bpf_loop() calls static Y, and Y has
a loop without a trip count.  frame_can_unwind(Y) is true, because Y has
bail_unwinds and no reference and is not in_callback_fn.  So the guard
unwinds Y.  The state comes back to X at the call, and
check_unwound_arrival() runs unwind_frame(BPF_SITE_CALL).
frame_can_unwind(X) is false because X's frame is in_callback_fn, so the
plan gets BPF_CONFLICT_CANNOT_UNWIND and bpf_pads_settle() rejects the
program with "conflict: the frame cannot unwind".  The commit message says
that in a callback and in what it calls 'a may_goto still leaves the loop',
and that does not hold here.

2. If X itself contains a callx, then X -> node cnt -> X is a cycle, so X is
recursive with bail_unwinds.  In push_callback_call(), check_cb_unwind() runs
before the new subprog_cannot_unwind() block, bpf_subprog_unwinds(X) is
true, and the program fails with "no unwind_goto after the call of
bpf_loop()" before bail_unwinds can be cleared.

3. If X is also reached through callx earlier in the pass, its guard unwinds
and sets did_unwind.  The later bpf_loop(X) then fails in
subprog_cannot_unwind() with "callback cannot unwind at insn N: X() does".
Each pass restores subprog_info from the initial snapshot, so every pass
repeats the same order and the program is rejected.  Whether it loads
depends on the order of the two calls.

The comment above check_cb_unwind() also still describes the old rule
("unwinds ... when it is recursive and unwind_goto follows every call of it
that mark_recursive_subprogs() saw").  That rule no longer decides
bail_unwinds.

Later in the series this is reworked.  0c46504b2d72 ("bpf: Add unwind_goto
after helpers with a callback") removes CB/BELOW_CB and lets callbacks of
helpers with an unwind label unwind.  0d9be4be994d ("bpf: Use cancel_exit to
leave a frame that the kernel cancels") adds stuck_frame_calls(), which
marks the callees of a frame that cannot unwind at run time and repeats the
pass, and e49eff9842d3 ("bpf: Cancel a program at a fault in arena") makes
subprog_cannot_unwind() repeat the pass instead of failing.  At this commit
the rejection is real.


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/46579809730
--===============5178933958467668561==--
