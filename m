Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796103680;
	b=Q6FiYok3E9daoOsCO9ELnhA+pOlZK+AWjPqpNo9ZW2fsdjfuwBtqMjsml7slWpxuVHae
	 rwrzI3qQEDTkXuB6FA3g31YOLiDrs24avzmqBR88Cs2Ijijs+9EPuCffVRAYM5uNPiPJ4
	 oIqRQzWCwcHiOQiyHp+Fy3naGAodnffCfVLqWAG7LAQe4/7nl/1cbRes58CKaf1uinAvM
	 K54XO7XqCHdVdfKCFcPVCUhN6KsozJQ+DgSKYq4FOKgs+B+/3Dk9AAIHNnIjL2iWA4dr8
	 rRiud79q2pIbjGZkc2yo+Y5cCyGRpZSxF3ZBCTaM2Pux2UT/FYPOS4P1TjkyFLG4YdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796103680;
	h=Received:DKIM-Signature:Content-Type:MIME-Version:Message-Id:
	 In-Reply-To:References:Subject:From:To:Cc:Date;
	bh=lkIqehCxQqdYNjpaAVkwczdxDk8tv51pz5HbdBL0aGg=;
	b=yeTZih6/CJCi0fDYlnagPYc2JRq+j9NrWYlDS4h+ZJrK5tSrTvtTirCchXMyhTXwETtq
	 y82Q/uv+o0Cb1pZGEz8Qo+ODMTK3OWIfE/pAOvQ8ovnRTnVMlqU4EmT3BR8NJGj4tMg4Q
	 FQofrXHfuW3rXElqj+TazwVoo4ed5C/HGlUn/Fzvnss5wPLa5uQfbPZauQpkXto9dnMd4
	 +YySKRdHENpvIyjxKPuTkK4pmw6yM4lHjJqB7sksv6g1DebSvNjl+UaiW930xA7QaQWiQ
	 gK0GQr8W7Hy8RrrhSZexqenTxV14AbjGPKsG1RD0i40Grg/MdLfuMN+HwW2UabNZbPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EU+UTBqS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F97E606A31A
	for <bpf@vger.kernel.org>; Tue,  1 Dec 2026 05:41:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EU+UTBqS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9F5FA1F00893;
	Tue,  1 Dec 2026 05:41:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796103680;
	bh=lkIqehCxQqdYNjpaAVkwczdxDk8tv51pz5HbdBL0aGg=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=EU+UTBqSIH7qWr7mAZp0FkTdE4dGZEUA7ZjhA17y2gC5eZVUIBUL0w0Ekvjn8qUkJ
	 Ufr5Bic/YxQO0rz2GoDbWRuxNn0Dwt0Te+LuMsZ1UavSBJV4QmiCdZerHXgVdHGo+v
	 b9sM2LEGVGaJsGa3wFb3rX5kxCULQBbdbC1il2zlT6T3e3o/bF6BpyQpiisqq1ufXE
	 PrZbNWnHcmaZaFa1wmmpU9w++IRElmuyDwPxVQ88KxXcqbiw1TZ5MmYGGhcKOE8Fvn
	 G+bNtbTRh1cfv+bZ20qr8ah9lYLfMpiqR5nci/en6bV1RLXF5EGqC0h8d6jqf4mDeF
	 6X6LKvlBHPGHg==
Content-Type: multipart/mixed; boundary="===============0117311556337687928=="
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-Id: <35ba65ded6bac5987130f1b5e42f5bc79202dc54b79adaa03511524fa35544f6@mail.kernel.org>
In-Reply-To: <5f8f3b50bf8a5eb438f1f0a17f314d5ebcb9d5aa.1796099737.git.memxor@gmail.com>
References: <5f8f3b50bf8a5eb438f1f0a17f314d5ebcb9d5aa.1796099737.git.memxor@gmail.com>
Subject: Re: [PATCH bpf-next v1 21/73] bpf: Add unwind_goto after helpers with a callback
From: bot+bpf-ci@kernel.org
To: memxor@gmail.com,bpf@vger.kernel.org
Cc: ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,eddyz87@gmail.com,emil@etsalapatis.com,ihor.solodrai@linux.dev,kkd@meta.com,kernel-team@meta.com,ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,martin.lau@kernel.org,eddyz87@gmail.com,yonghong.song@linux.dev,mason@kernel.org,ihor.solodrai@linux.dev
Date: Tue,  1 Dec 2026 05:41:18 +0000 (UTC)

--===============0117311556337687928==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> bpf: Add unwind_goto after helpers with a callback

TL;DR:
- Verifier may now reject programs that loaded before: subprogs called from
  non-unwindable callbacks, and recursive callbacks/rbtree comparators
- Commit message misstates these rejections
- Comment wording nit

> diff --git a/include/linux/bpf_verifier.h b/include/linux/bpf_verifier.h
> --- a/include/linux/bpf_verifier.h
> +++ b/include/linux/bpf_verifier.h

[ ... ]

> @@ -1358,13 +1358,13 @@ struct bpf_subprog_info {
>  	/*
>  	 * It can leave with unwind_exit: the verifier adds the unwind_goto that its calls lack. Not
> -	 * if a helper calls it, see subprog_cannot_unwind().
> +	 * if a helper without an unwind label calls it, see subprog_cannot_unwind().
>  	 */
>  	bool bail_unwinds: 1;

this isn't a bug, but the new wording does not cover the bpf_rbtree_add()
case.  check_kfunc_call() now calls subprog_cannot_unwind() for a comparator
whose kfunc does have an unwind label (kfunc_has_cb_pad() is true for
bpf_rbtree_add), which clears bail_unwinds as well:

	err = subprog_cannot_unwind(env, meta.subprogno);

Could the comment use wording similar to subprog_cannot_unwind()'s own, for
example "Not if the helper or kfunc that calls it cannot pass an unwind on"?

> diff --git a/kernel/bpf/verifier.c b/kernel/bpf/verifier.c
> --- a/kernel/bpf/verifier.c
> +++ b/kernel/bpf/verifier.c

[ ... ]

> @@ -6062,9 +6089,9 @@ static int mark_recursive_subprogs(struct bpf_verifier_env *env)
>  				 */
>  				if (bpf_pseudo_call(&insn[i]) ||
>  				    !func_is_kept_for_later(env, i, si[s + 1].start)) {
>  					err = bpf_call_graph_add(&cg, s, j);
> -					cg.marks[j] |= bpf_pseudo_call(&insn[i]) ? CALLED : CB;
> +					cg.marks[j] |= CALLED;
>  				}

[ ... ]

> @@ -6086,14 +6113,8 @@ static int mark_recursive_subprogs(struct bpf_verifier_env *env)
>  	bpf_call_graph_sort(&cg, 0);
>  
> -	/* A helper doesn't expect its callback to unwind, so what the callback calls cannot either */
> -	for (s = 0; s < cnt; s++)
> -		if (cg.marks[s] & CB)
> -			cg.marks[s] |= BELOW_CB;
> -	bpf_call_graph_mark_callees(&cg, BELOW_CB);
> -
>  	/*
>  	 * A function that the program calls can leave with unwind_exit or cancel_exit, if the JIT
>  	 * supports them and the loader has CAP_PERFMON. A function that only the kernel calls, like
>  	 * the main program or a timer callback, returns to the kernel.
> @@ -6101,9 +6122,9 @@ static int mark_recursive_subprogs(struct bpf_verifier_env *env)
>  	for (s = 0; s < cnt; s++) {
>  		si[s].bail_unwinds = si[s].can_unwind ||
>  				     (s && env->prog->jit_requested && bpf_jit_supports_unwind() &&
>  				      !bpf_prog_is_offloaded(env->prog->aux) && bpf_may_unwind(env) &&
> -				      (cg.marks[s] & (CALLED | BELOW_CB)) == CALLED);
> +				      (cg.marks[s] & CALLED));
>  		si[s].did_unwind = si[s].can_unwind;
>  	}

With BELOW_CB gone, what keeps a subprog called from a callback whose helper
has no unwind label from unwinding into a frame that cannot unwind?

subprog_cannot_unwind() clears bail_unwinds of the callback only, not of what
the callback calls.  So a static subprog C called from such a callback keeps
bail_unwinds = true.  If C has a loop the verifier cannot bound,
check_loop_guard() asks frame_can_unwind() for C's frame, which is true
because C is not in_callback_fn and sub->bail_unwinds is set, so
push_unwind_edge(BPF_SITE_GUARD) runs.  unwind_frame() then returns to the
callback frame, and check_unwound_arrival() calls
unwind_frame(..., BPF_SITE_CALL) for it, where
frame->in_callback_fn && !sub->bail_unwinds makes frame_can_unwind() false:

    if (kind == BPF_SITE_CALL && !frame_can_unwind(env, st, false)) {
        ...
        plan->conflict = BPF_CONFLICT_CANNOT_UNWIND;

The program is rejected ("landing pad of call at N: conflict: the frame
cannot unwind").  A global subprog called from such a callback ends the same
way through mark_unwind_above() and the next pass.  Before the patch C had
BELOW_CB and bail_unwinds false, so its may_goto left the loop and the
program loaded.

This affects bpf_rbtree_add() comparators that the new check_kfunc_call()
code marks as cannot-unwind when they call such a subprog.  On x86-64 and
arm64 kernels with BPF_HAS_CB_PADS == 0, it affects every bpf_loop(),
bpf_for_each_map_elem(), bpf_find_vma() and bpf_user_ringbuf_drain() callback
that calls such a subprog.

The commit message lists "The callback of a helper without an unwind label
cannot be cancelled" among the things that stay as they are, and its list of
what changes for programs that load today does not mention this rejection.
Also, a guarded loop in the callback itself still leaves the loop, while the
same loop one call below makes the load fail.  Should the changelog mention
that such programs no longer load at this point?

[ ... ]

> @@ -11661,13 +11664,12 @@ static int push_callback_call(struct bpf_verifier_env *env, struct bpf_insn *ins
>  		env->subprog_info[subprog].is_loop_cb = true;
>  	else
>  		env->subprog_info[subprog].is_other_cb = true;
>  
> -	err = check_cb_unwind(env, insn, insn_idx, subprog);
> +	err = check_cb_unwind(env, insn, subprog);
>  	if (err)
>  		return err;
> -	/* the helper has no pad, or nothing takes the program from its call to a pad */
> -	if (!insn_has_cb_pad(insn) || !bpf_is_unwind_goto(insn + 1)) {
> +	if (!insn_has_cb_pad(insn)) {
>  		err = subprog_cannot_unwind(env, subprog);
>  		if (err)
>  			return err;
>  	}

Is a recursive callback of a helper without an unwind label now rejected,
when it loaded before?

A callback whose address is not kept for later is now CALLED, so it starts
with bail_unwinds = true:

    si[s].bail_unwinds = si[s].can_unwind || (... && (cg.marks[s] & CALLED));

Here check_cb_unwind() runs before subprog_cannot_unwind() clears that
default.  check_cb_unwind() asks bpf_subprog_unwinds(), which is
can_unwind || (recursive && bail_unwinds), so for a recursive callback
without unwind_exit it returns true and takes:

    if (!BPF_HAS_CB_PADS) {
        verbose(env, "callback cannot unwind: the helpers have no pads\n");
        return -ENOTSUPP;
    }

Before the patch bail_unwinds was false at this point, check_cb_unwind()
returned 0, and subprog_cannot_unwind() ran.

BPF_HAS_CB_PADS is 0 on x86-64 and arm64 when CONFIG_CC_HAS_ASM_GOTO_OUTPUT
is off (GCC < 11.5, 12.0-12.3 and 13.0-13.2), while bpf_jit_supports_unwind()
is still true.  There the selftest verifier_budget.c "budget: recursion
through a helper that calls a callback" (__arch_x86_64 __arch_arm64
__success __retval(0)) would now fail: calls_loop() -> bpf_loop() ->
loop_cb() -> calls_loop() makes loop_cb recursive, and with CAP_PERFMON and
the JIT on, check_cb_unwind() returns -ENOTSUPP.

Should subprog_cannot_unwind() run before check_cb_unwind() for a helper
without an unwind label, so that a recursive callback without unwind_exit
keeps loading as it did?

[ ... ]

> @@ -16165,33 +16167,41 @@ static int check_kfunc_call(struct bpf_verifier_env *env, struct bpf_insn *insn,
>  		/*
> -		 * The pad of the kfunc drops the node when the comparator
[ ... ]
>  		if (bpf_obj_free_runs_dtor(meta.arg_btf, meta.arg_btf_id)) {
>  			if (bpf_subprog_unwinds(&env->subprog_info[meta.subprogno])) {
>  				verbose(env,
>  					"%s with a comparator that unwinds cannot be used on types with a list head, an rb root or a referenced kptr\n",
>  					func_name);
>  				return -EINVAL;
>  			}
>  			err = subprog_cannot_unwind(env, meta.subprogno);
>  			if (err)
>  				return err;
>  		}

The rbtree_add path has the same ordering.  It calls bpf_subprog_unwinds()
before subprog_cannot_unwind(), so a recursive comparator on a node type with
a list head, an rb root or a referenced kptr is now rejected with the
message above.  The same happens for a type with NMI unsafe fields in an
NMI-capable program.

The commit message says such a comparator "is rejected as before", but in
the parent bpf_subprog_unwinds() was false for it, so it was not rejected.
Is that statement accurate?


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/46579809730
--===============0117311556337687928==--
