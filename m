Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796102775;
	b=RnlZhQASN3gZq/vNQnBM04R9ZrBJAvzeVl5TuS/9e4AJL/dGBDw3FlmTr9VGsXeFb8kb
	 Eio1OOmfTgpboiqpQiza5AvU4JhK8pTCGSk+y/BBsJgQCLZxwjYVs+1hCUJv547f/jpZk
	 1IDLXPsxwb0QQAhXCb7zFnw9hmNI+NAHOccw71DfJbD934X487QFuos09aFA9NPMJIk7v
	 +2fGeb0/k9pKYSNun/qz210rbAGR2V8epWJixPc9vZiM5wc+RyEeFwbRulxxrzBR5Flak
	 bQXGi7EnD6or+pas+igPp7cgOc9Ksz9BY0UyrDIEkIv/s5r4g1b0i8repIgFMt2uNUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796102775;
	h=Received:DKIM-Signature:Content-Type:MIME-Version:Message-Id:
	 In-Reply-To:References:Subject:From:To:Cc:Date;
	bh=rWWA/K88Cmj7oIvuYSGT7BZ0pekzrDcaxtm+ZXkB9BM=;
	b=btqc/yEszTJf6fZKCkahsNdHXJnyuFJmymQT3WIBfFLiwhvqltZVF9Esb7JUp6Fhzy8j
	 2to4PRDE1/dGAXvRiZ3D7BTvT0Z1mcQt4RRJESgMEtNx6dzfr8fHDhS4pDD4XvgT7ljqD
	 hCXw397usBVe8ghkXLKtDxrUcy7Tac5sacbVnaqbcPxeMZmDcCnEt8TTQE5rLXGkbNWfx
	 xIzuYg7Gcktmss/aSWhf7lXt9bQ0UUM1MvDvMCxG6C4Sv7sxTnOElHv7iDxE6fl6UTpW7
	 PAD88nJ+O0HHvSwhL+IxjkANCAqBbjd0jJPEj3oK8/P4LNa3cbR25x+VkRO7VxaV+uQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SgoPCY5W;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4DDF606A31A
	for <bpf@vger.kernel.org>; Tue,  1 Dec 2026 05:26:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SgoPCY5W
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 458551F00893;
	Tue,  1 Dec 2026 05:26:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796102775;
	bh=rWWA/K88Cmj7oIvuYSGT7BZ0pekzrDcaxtm+ZXkB9BM=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=SgoPCY5WvC4ZdfIl7/2+aze/9Fl+sMJE1HNCuCniAFzbLgz3UPLAG6HtzSIFmlymy
	 0v62PdwUziMZ4ST8uKOZZfg5irreL5woUDhWhobmwlP1uQTNtTKzbH0jf1sDSEsh8k
	 ztWQdR4dYlWNBv8kpga3wSRel6lDsHfCZH5ygR/9qMvnKhggCZtLokByv2Ci3dIjT+
	 QcYCY9wZ82eeLKEWYPpUvYypg3vx56sElgLeH2hH6iCOtIx5th2wzP4qYuC4wo2cHN
	 /YI4zUvA5ptxZKm/VtHYLMfK2It3fOLsgPi5s/fkUr3UaMnVN/8TjSTSOOzFOmSO1B
	 g3urVo4JYCALQ==
Content-Type: multipart/mixed; boundary="===============3140579947564610449=="
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-Id: <7495f51413841c11cb74f41621b87a4894e34afdbe520f34f3189ac8bab85b10@mail.kernel.org>
In-Reply-To: <1c939772ffa4ca6566a0ae0956b0750751b436e8.1796099738.git.memxor@gmail.com>
References: <1c939772ffa4ca6566a0ae0956b0750751b436e8.1796099738.git.memxor@gmail.com>
Subject: Re: [PATCH bpf-next v1 50/73] bpf: Reject a program that has no landing pad for a fault in arena
From: bot+bpf-ci@kernel.org
To: memxor@gmail.com,bpf@vger.kernel.org
Cc: ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,eddyz87@gmail.com,emil@etsalapatis.com,ihor.solodrai@linux.dev,kkd@meta.com,kernel-team@meta.com,ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,martin.lau@kernel.org,eddyz87@gmail.com,yonghong.song@linux.dev,mason@kernel.org,ihor.solodrai@linux.dev
Date: Tue,  1 Dec 2026 05:26:14 +0000 (UTC)

--===============3140579947564610449==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> bpf: Reject a program that has no landing pad for a fault in arena

TL;DR: Nits only: three code comments in the arena landing-pad patch look
inaccurate or incomplete (the "faulted access not verified" claim, a dropped
kfunc case, the bail_unwinds restart description). No functional bug is
reported.

> diff --git a/kernel/bpf/pads.c b/kernel/bpf/pads.c

[ ... ]

> /*
> + * Is the conflict of @plan an error? It is one at every site: a prog that goes on from a loop that
> + * was out of time, or from an access that faulted, was not verified. But not where the frame cannot
> + * unwind and the site has another way out, see bpf_pad_must_unwind(): what comes back to a call
> + * there is stuck, see bpf_pad_skip_faults().
>   */
>  static bool plan_rejects(struct bpf_verifier_env *env, const struct bpf_pad_plan *plan)
>  {
> +	return plan->conflict && (bpf_pad_must_unwind(env, plan) || !plan_is_stuck(plan));
>  }

This isn't a bug, but is the claim that a prog that goes on "from an access
that faulted, was not verified" accurate?

In a function that can be cancelled, check_arena_site() pushes the cancelled
copy of the state with push_unwind_edge() and the normal path goes on
through the access:

    frame->fault_edge = true;
    return push_unwind_edge(env, BPF_SITE_FAULT);

On that normal path check_mem_access() leaves the destination of an arena
load unknown:

    } else if (reg->type == PTR_TO_ARENA) {
        if (t == BPF_READ && value_regno >= 0)
            mark_reg_unknown(env, regs, value_regno);

So a skipped fault (load reads 0, store not done) is an execution that the
main pass already verified.  bpf_pad_must_unwind() itself says the access
can be skipped when it faults, and check_arena_site() keeps the skip as the
fallback for stuck functions and JITs without unwind_exit.

The statement holds for may_goto of the program, where check_may_goto_site()
returns 1 and no state takes the jump.  For faults the reason given in the
commit message is that "a program that loads does not tell which of its
faults end it".  Could the comment say that instead?

> diff --git a/kernel/bpf/verifier.c b/kernel/bpf/verifier.c

[ ... ]

>  /*
> + * The current frame calls @subprog, with a call, callx or a helper that has an unwind label. If the
> + * frame cannot be cancelled, or its function is 'stuck' and has a caller in the program, a
> + * cancellation of @subprog would have nowhere to go. So mark @subprog 'stuck' too, see
> + * check_may_goto_site(). If a state has left @subprog before, or a frame of @subprog has made a
> + * call before, the pass is repeated with the mark set from its start.
>   */
>  static void stuck_frame_calls(struct bpf_verifier_env *env, int subprog)

This isn't a bug, but the old comment listed "a call, callx, a helper or a
kfunc that has a landing pad for its callback", and the new one drops the
kfunc.

push_callback_call() is reached from check_kfunc_call() as well as
check_helper_call(), and it calls stuck_frame_calls(env, subprog)
unconditionally, before the insn_has_cb_pad() test:

    stuck_frame_calls(env, subprog);
    ...
    if (!insn_has_cb_pad(insn)) {
        err = subprog_cannot_unwind(env, subprog);

That covers the bpf_rbtree_add kfunc, which has an unwind label through
kfunc_has_cb_pad().  Could the comment say "a helper or a kfunc" again, and
mention that the call is made whether or not the helper has an unwind label?

[ ... ]

>  		/*
> +		 * A repeated run starts with bail_unwinds as subprog_cannot_unwind() left it. Any
> +		 * other run starts from the first value: it may not get to the call that clears it.
>  		 */
>  		if (!env->pass_again)
>  			initial->subprogs[i].bail_unwinds =
>  				initial->subprogs[i].bail_unwinds_at_first;
>  		else if (env->faults_late)
>  			initial->subprogs[i].bail_unwinds &= env->subprog_info[i].bail_unwinds;

This isn't a bug, but the comment says a repeated run starts with
bail_unwinds as subprog_cannot_unwind() left it, while the code carries the
value over only when env->faults_late is set.

do_check_all() also repeats a pass through pass_needs_restart() for
env->restart with bpf_flow_loops_lost_bound(), env->guards_late and
env->pads_late.  In that case pass_again is true, faults_late is false, and
the snapshot keeps its old value.  For example push_callback_call() ->
subprog_cannot_unwind() sets sub->bail_unwinds = false for a callback
without a callback pad without setting faults_late, and a pass repeated for
a loop or guard reason then starts with bail_unwinds == true again.

The value is cleared again at the call, so nothing breaks, but could the
comment say that the value is carried only when the pass is repeated
because of faults_late, and why other repeats may start from the snapshot
value?


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/46579809730
--===============3140579947564610449==--
