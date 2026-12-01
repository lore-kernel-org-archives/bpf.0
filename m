Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796103701;
	b=tbcdQMbVa0JwCZSDTtI73xRwTLUxs2LMgwhIah+f/ctEom9ZLEZK1kG/XLNMfHWxNXxe
	 rxKVs/1kEgFjEHEUl6Ek/uukt72b0FFefKQ/XyJ9q7eYEcYPlCPfHA1hcurnrKGBS9Cx0
	 jGSdWJ3uuqsmWxXErZlYu+KOYGgM0l2d0Rs0xPWFxCYJcYs93p/WtaDDxpaC43ppJy7ZF
	 0E39nGvwEw+q0/jQ0r3tHxh+IbO6Q9p4n+wzDyWto0ykYYCTizVo0UGizolwHdZWO02Ee
	 KBeVLwEY8AfGHUX/QQ+TFOcBmUPEu+9nFvdA6OAnJV4Y11uoIA5874YufN+dfgBv14A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796103701;
	h=Received:DKIM-Signature:Content-Type:MIME-Version:Message-Id:
	 In-Reply-To:References:Subject:From:To:Cc:Date;
	bh=c7GZCA4udu/h2gux367nfAtOCXhNAHzh+mElSFH163w=;
	b=UQk9DOIWqW8tDbkkw/K0y1gYpel/3Iek6UYbrH1Kqe3eNleadgrclNQV2AcjypfjE0SJ
	 cZobJJ1VVpq2r8+TihswCkgSKauV9Qhj/sdD+l6bCl2HSG8zAadF/09nIbNTeeFiJV/+W
	 J6pfSd0DEKXvta/bmK+3sI7jjLLAjdbbwFxySirqh3SVo+tXUn6r2fVslIB60wVcNkfv/
	 5E6FdriOeBK9+5LXa6Rgwh5GE4EFUAP8TIAp8NN1F6BbzvhT56wyiSWl8Km2aE3rSoFQY
	 SeQ2AF0vgSR4qdhR6CE29kaFNsqQdOWEmSHkPJ8bU70QQM/xvRQLqFzH43CJ+SPPhbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XqNSxrdN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 189CB606A31A
	for <bpf@vger.kernel.org>; Tue,  1 Dec 2026 05:41:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XqNSxrdN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 441561F00893;
	Tue,  1 Dec 2026 05:41:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796103700;
	bh=c7GZCA4udu/h2gux367nfAtOCXhNAHzh+mElSFH163w=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=XqNSxrdNI9bQiMvUkeVtAvqTT5Sh3uFZishfACYlecx+hVGfXnaWZkUSBNQzJTy6T
	 bX6oH/rsaXeTgzk+5sXic3HZHYENBpbY+v17M3816JF951aOrUGrMSaG+hh+6VMF6r
	 LOFmTwnyyhpuxWU+QrrFtXRvIIbTXdg02b079dJG1hrdbKDPBF2nG2S37R37aLqp5Y
	 sHkZQCrfEBQ0aCOYc465ttLAmaIdgBQ+JKjkrfu/MnF305wzohU74GUpyO1/KPLvZk
	 4ItoCL6x+y8SfeHOr7cP7SiKjiy+jCogU7jZJFJs3syOYqUAR0XvyuNxl5Ie2F+saQ
	 ctmbZ2JhbLzdQ==
Content-Type: multipart/mixed; boundary="===============1654289277238489199=="
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-Id: <c66350e6cd63e388336fdca6c7c58e314785812849044aef795e4633d9a4d65d@mail.kernel.org>
In-Reply-To: <053e15f2f31d56bcf2387a5040ca7fdaa0b5fc27.1796099737.git.memxor@gmail.com>
References: <053e15f2f31d56bcf2387a5040ca7fdaa0b5fc27.1796099737.git.memxor@gmail.com>
Subject: Re: [PATCH bpf-next v1 13/73] bpf: Emit landing pads that leave RCU sections
From: bot+bpf-ci@kernel.org
To: memxor@gmail.com,bpf@vger.kernel.org
Cc: ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,eddyz87@gmail.com,emil@etsalapatis.com,ihor.solodrai@linux.dev,kkd@meta.com,kernel-team@meta.com,ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,martin.lau@kernel.org,eddyz87@gmail.com,yonghong.song@linux.dev,mason@kernel.org,ihor.solodrai@linux.dev
Date: Tue,  1 Dec 2026 05:41:39 +0000 (UTC)

--===============1654289277238489199==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> bpf: Emit landing pads that leave RCU sections

TL;DR:
- Possible load failure (-EFAULT, WARN) for CAP_BPF-only programs: loop latch
  seen only speculatively gets a landing pad
- Programs with over 8 nested RCU/preempt sections in a loop may now be
  rejected
- Comment block placed between a diagram and its struct (nit)

> diff --git a/include/linux/bpf_verifier.h b/include/linux/bpf_verifier.h
> --- a/include/linux/bpf_verifier.h
> +++ b/include/linux/bpf_verifier.h
> @@ -444,6 +444,48 @@ static inline u64 bpf_xreg(u32 frameno, u32 xregno)
>   *                                        |  widened |----+
>   *                                        +----------+
>   */
> +/* Landing pads that the verifier generates, see the head comment of kernel/bpf/pads.c */
> +
> +/* The kinds of site. An insn has at most one site of a kind. */
> +enum bpf_site_kind {

this isn't a bug, but the new block of landing pad definitions was inserted
between the "A state in a loop, see bpf_flow_loop_enter()" diagram comment
and struct loop_stack_entry, which that comment documents.

Could the new block go above that comment or below struct loop_stack_entry,
so the diagram stays next to the struct it describes?

[ ... ]

> diff --git a/kernel/bpf/fixups.c b/kernel/bpf/fixups.c
> --- a/kernel/bpf/fixups.c
> +++ b/kernel/bpf/fixups.c

[ ... ]

> @@ -606,40 +677,59 @@ static int emit_unwind_exit(struct bpf_verifier_env *env, int s, struct bpf_insn
>  	for (s = 0; s < env->subprog_cnt && !err; s++) {
>  		sub = &env->subprog_info[s];
> +		cnt = collect_pads(env, s, new, &pads);
> +		if (cnt < 0) {
> +			err = cnt;
> +			break;
> +		}
> +		/* a pad has no nospec barrier, see emit_pad() */
> +		if (verifier_bug_if(cnt && !bpf_may_unwind(env), env,
> +				    "func#%d has landing pads without CAP_PERFMON", s)) {
> +			err = -EFAULT;
> +			break;
> +		}

Can this verifier_bug_if() fire for a valid program loaded with CAP_BPF but
without CAP_PERFMON?

state_can_unwind() now returns false without bpf_may_unwind(), so
check_loop_guard() sets guard_no_unwind for non-speculative states.  A
speculative state skips that test though:

kernel/bpf/verifier.c:check_loop_guard() {
    ...
	if (env->cur_state->speculative)
		goto out;
    ...
out:
	aux->loop_guard = true;
	aux->guard_unwinds = !aux->guard_no_unwind;
	if (aux->guard_no_unwind)
		err = PTR_ERR_OR_ZERO(push_stack(env, aux->guard_to, env->insn_idx, false));
	else
		err = push_unwind_edge(env, BPF_SITE_GUARD);
    ...
}

push_unwind_edge() returns 0 for a speculative state, so if only speculative
states reach a guard, guard_no_unwind stays clear and guard_unwinds is set.
collect_pads() then creates an empty plan for it ("no state got there in the
pass") and emits a pad, so cnt is non-zero.

Speculative states exist only when !bypass_spec_v1, which is the same case
where bpf_may_unwind() is false.  A loop with two latches, where the second
latch is reached only through a branch the verifier knows is never taken,
would do it:

  h: r3 = *(u8 *)(r6 + 0); if r3 > 1000 goto B
  A: call bpf_get_prandom_u32; if r0 == 0 goto out; goto h
  B: call bpf_get_prandom_u32; if r0 == 0 goto out; goto h
  out: r0 = 0; exit

Latch A gets guard_no_unwind from the real states, and latch B gets
guard_unwinds from the speculative state.  bpf_flow_drop_guards() keeps
loop_guard on B because the loop needs a guard, and the dead code is only
removed after bpf_insert_sites().

Before this patch the same site got emit_unwind_exit() with a nospec barrier
and the program loaded.  Now the load fails with -EFAULT and a WARN_ONCE under
CONFIG_DEBUG_KERNEL.  This also looks to be at odds with the commit message
statement that only a program loaded with CAP_PERFMON gets landing pads.

Should guard_unwinds stay clear in check_loop_guard() when the state is
speculative and !bpf_may_unwind(env), or should collect_pads() skip a plan
that no non-speculative state visited?

The commit 2a7319aac6e1 ("bpf: Let a may_goto that the verifier adds go to
its landing pad only") later in the series removes guard_unwinds and
guard_no_unwind, but the commits in between still have this, so bisection
can land on it.  It was not confirmed that the later rework closes this
exact case.

[ ... ]

> diff --git a/kernel/bpf/pads.c b/kernel/bpf/pads.c
> --- /dev/null
> +++ b/kernel/bpf/pads.c

[ ... ]

> +	for (class = 0; class < BPF_PAD_NR_SECTIONS; class++) {
> +		nr = frame_sections(st, class);
> +		if (nr > BPF_PAD_MAX_SECTIONS)
> +			plan->conflict = BPF_CONFLICT_TOO_MUCH;

Can this reject a program that loads today?

Before this patch, state_can_unwind() returned false for a frame that had
entered a section, so may_goto left the loop and the code after it released
the sections.  The section test is gone, so such a frame now always takes
push_unwind_edge() and reaches bpf_pad_visit().

Nothing caps active_rcu_locks or active_preempt_locks, so a loop with more
than 8 nested bpf_rcu_read_lock() (or bpf_preempt_disable()) calls gets
BPF_CONFLICT_TOO_MUCH.  unwind_frame() then reports "landing pad of may_goto
at N: conflict: too much is held" and the program is rejected.

The commit message lists what changes for programs that load today, but does
not mention this rejection.  Should the loop be left the old way when
frame_sections() exceeds BPF_PAD_MAX_SECTIONS?  Only CAP_PERFMON loaders are
affected, and no later commit in the series was found that changes this.

[ ... ]


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/46579809730
--===============1654289277238489199==--
