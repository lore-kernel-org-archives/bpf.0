Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796103724;
	b=UzzFnQAakhcK4+OxMunpNiSPUhPYG4Z5y1J37635FhkptBGVFnubZHHCvv9Ur9vu09Mj
	 JpJD6pul7Ca2utspLsEb6IVj6UhcT9fmtTvZJ9ttrygzB9d53VOq62lzp7nrswSN/zbFi
	 nlmzvS3KTBoZAg2TRwz5R4L6EtQeQMuavU6UuP0OW6F8YFf5N7ySuUVvz+E1SogJNKUbo
	 ERDO2ulkt47sZrsLDuJ94Hra6xUWkZv3qTBbgD+v1L+fahI6E5tPeVnhd5JtIy6zOsDfS
	 pPKdyP9BosON4WxS0GnS/8VWloq5mrZg8CrYOo3ZywCGNC2G7FEK2hVzJwMPSt29MQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796103724;
	h=Received:DKIM-Signature:Content-Type:MIME-Version:Message-Id:
	 In-Reply-To:References:Subject:From:To:Cc:Date;
	bh=wbqUhT/s0xN7opThsmzJ7f5OwzfraNDzxFiDAUY5sw0=;
	b=S95K/1DLA7E3yqx0T36wl41osxz1EMzLMFpjXaTQvbZNjNHh2q+ZON/+BY66kCW4IVDt
	 wluk+1dJ3sHzhlQ3itEJEJEwrB+LNEyyVJrPq6J0EhseeAjRyINYd6MvmVBKAs3G/SEBo
	 pl18J1lLZ0Y8j2hPyIZ5mrVfRF75c0M/QP1ck0G/M1+OvDrDu5jUksC3FOis4Cztrazi/
	 u9CeM0fv59SHjbWqhhZSmLyGaWf0XzIz3xsuUJ0Qq3E8TGVJSFCO2YcXZfwEt/VtEHmV1
	 KX7Xt/lFH3qB2lgRpTEMJxEycm3LM6GUCR15DrcFJc06P9HGyup9v9BzPn+5MLI/vzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J1gVrLlT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D187B606A31A
	for <bpf@vger.kernel.org>; Tue,  1 Dec 2026 05:42:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J1gVrLlT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 153EB1F00897;
	Tue,  1 Dec 2026 05:42:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796103724;
	bh=wbqUhT/s0xN7opThsmzJ7f5OwzfraNDzxFiDAUY5sw0=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=J1gVrLlT7iPbrgbmbjHQw3lPR3dfXWZ/daXQj0w9rTD0zeZZGHbLPaTbmbH+/WIsy
	 OKzyrGyJy+5m4x9WFMZnoZWf/ydrwoZjil+Ys1yyYski/f8l9FLXhYTMKrRQ52Hh1F
	 HnZrQpv07xKi9RvSSBynnZfDRsOeqVamJzklrAp2JKxpLX4DA1O/aTm9gbR4hjcGKx
	 sL3RiAtxt4jaWhkC1RCCVMbEssCoceyQE859ifto/xiYSbg9vEXxMA4DnpIEAZ68od
	 2WrzCcrjPONFwP/0/Dkx8f5LeJiRclcOgeJ3eNueRG7K3RoySW8LrJzOTzTuV3y2Xk
	 dUMrXHlqnH2Jg==
Content-Type: multipart/mixed; boundary="===============3386800610475746264=="
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-Id: <ab8c7b7ec64dcd33e787643597e5150a34482939d892a154096a5d206a8f6f4f@mail.kernel.org>
In-Reply-To: <d900a27eff4df580fd1b0853ae793975435194c6.1796099737.git.memxor@gmail.com>
References: <d900a27eff4df580fd1b0853ae793975435194c6.1796099737.git.memxor@gmail.com>
Subject: Re: [PATCH bpf-next v1 25/73] bpf: Add hidden stack slots for landing pads
From: bot+bpf-ci@kernel.org
To: memxor@gmail.com,bpf@vger.kernel.org
Cc: ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,eddyz87@gmail.com,emil@etsalapatis.com,ihor.solodrai@linux.dev,kkd@meta.com,kernel-team@meta.com,ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,martin.lau@kernel.org,eddyz87@gmail.com,yonghong.song@linux.dev,mason@kernel.org,ihor.solodrai@linux.dev
Date: Tue,  1 Dec 2026 05:42:03 +0000 (UTC)

--===============3386800610475746264==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> bpf: Add hidden stack slots for landing pads

TL;DR:
- Possible out-of-bounds write past plan->ents[] in subprog_take_slots(): room
  check skips unused plans, though they are still modified
- Hidden stack words may enable the private stack for small programs (not a
  safety issue)

> diff --git a/kernel/bpf/pads.c b/kernel/bpf/pads.c
> --- a/kernel/bpf/pads.c
> +++ b/kernel/bpf/pads.c

[ ... ]

> +static int subprog_take_slots(struct bpf_verifier_env *env, int s, int group)
> +{

[ ... ]

> +	for (i = sub->start; i < sub[1].start; i++) {
> +		for (plan = aux[i].pad_plans; plan; plan = plan->next) {
> +			for (j = 0, left = 0; j < plan->nr_ents; j++)
> +				left += class_group(plan->ents[j].class) != group;
> +			if (plan->used && plan_has_slots(plan) &&
> +			    left + slots > BPF_PAD_MAX_ENTS)
> +				return 0;
> +		}
> +	}

[ ... ]

> +	for (i = sub->start; i < sub[1].start; i++) {
> +		for (plan = aux[i].pad_plans; plan; plan = plan->next) {
> +			err = plan_has_slots(plan) ? plan_take_slots(plan, group, notes, nr) : 0;
> +			if (err)
> +				return err;
> +		}
> +	}

Can this overflow plan->ents[] for a plan that is not used?

The room check above only covers plans with plan->used set, but the loop
that converts the plans calls plan_take_slots() for every plan where
plan_has_slots() is true, used or not.

plan_take_slots() keeps the left entries of the other groups and then calls
add_ent() once per slot.  add_ent() has no capacity check:

	ent = &plan->ents[pos];
	memmove(ent + 1, ent, (plan->nr_ents++ - pos) * sizeof(*ent));
	*ent = *new;

and plan->ents is allocated with kzalloc_objs(*plan->ents,
BPF_PAD_MAX_ENTS, ...).  When nr_ents is already BPF_PAD_MAX_ENTS, this
writes past the end of the array.

Unused plans that hold entries do occur.  bpf_pads_mark_used() says the
first pass takes the edge of may_goto in every loop that nothing else
stops, and a loop that turns out to have a trip count gets no may_goto.
Such a GUARD plan still has the entries its visits recorded, has no
conflict, and passes plan_has_slots().

For example, a function holds 8 task references while it runs a bounded
loop, which leaves an unused GUARD plan with 8 REFS entries.  Elsewhere in
the same function, a call that can be cancelled is reached with and
without bpf_rcu_read_lock(), so the RCU group needs one slot.  The used
plan holds at most 7 other entries and passes the room check, but then:

check_pass()
  bpf_pads_settle()
    settle_slots()
      subprog_take_slots()
        plan_take_slots()
          add_ent()

keeps the 8 entries of the unused GUARD plan and inserts the RCU slot at
position 0, so the memmove() writes one struct bpf_pad_ent past the
allocation.  The same can happen with the LOCKS group and an unused plan
holding 8 references, or when several groups are taken one after another.

The comment above bpf_pad_slot_notes() relies on a bound described as
"see plan_has_room()", but plan_has_room() does not exist in this commit.

A later commit in the series, e49eff9842d3 ("bpf: Cancel a program at a
fault in arena"), adds plan_has_room() and sets plan->conflict =
BPF_CONFLICT_SLOTS_FULL on any plan without room before plan_take_slots()
can run on it.  This commit and the ones before that fix still have the
overflow.  Should the room check cover every plan that plan_take_slots()
changes, not only the used ones?

[ ... ]

> diff --git a/kernel/bpf/verifier.c b/kernel/bpf/verifier.c
> --- a/kernel/bpf/verifier.c
> +++ b/kernel/bpf/verifier.c

[ ... ]

> @@ -24184,9 +24237,12 @@ static int check_pass(struct bpf_verifier_env *env, struct bpf_snapshot *initial
>  	mark_used_sites(env, initial);
> -	ret = check_after_pass(env) ?: bpf_pads_settle(env);
> +	ret = bpf_pads_settle(env) ?: check_after_pass(env);

Do the hidden words now count toward the private stack threshold?

bpf_pads_settle() sets sub->stack_depth = bpf_stack_depth_with_slots(sub)
for each subprog with hidden words, and check_after_pass() ->
check_max_stack_depth() then tests:

	if (round_up_stack_depth(env, si[s].stack_depth) >= BPF_PRIV_STACK_MIN_SIZE) {
		si[s].priv_stack_mode = PRIV_STACK_ADAPTIVE;
		env->prog->aux->jits_use_priv_stack = true;
	}

try_max_stack_depth() makes the same decision with the hidden words
included.  A tracepoint, raw_tp, perf_event or kprobe.multi function on a
JIT with private stack support, with 48 bytes of stack and one hidden slot,
gets depth round_up(48, 8) + 8 = 56, which rounds to 64, so it becomes
PRIV_STACK_ADAPTIVE where it would otherwise stay on the kernel stack.
The words of removed bpf_fastcall spills that keep_fastcall_stack leaves in
the frame count the same way.

This is not a safety problem, since the private stack is sized from the
same stack_depth, and only functions that need hidden slots are affected.
The commit message lists the costs of hidden slots but not this one.

A later commit in the series, 3de7ddfb1533 ("bpf: Don't let hidden stack
words turn on the private stack"), adds hidden_in_depth and
fastcall_spills_gone and compares bpf_stack_depth_of_prog() with
BPF_PRIV_STACK_MIN_SIZE instead.


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/46579809730
--===============3386800610475746264==--
