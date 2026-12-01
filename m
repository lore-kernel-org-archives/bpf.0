Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796103693;
	b=SgjiRAuwJz6V8O3aX4xWKFUFAeBGdeud31wKYxdA6WBgKf/Rk2nqqptdZBGzCqmijZs1
	 ZaFW/PSUyE1uPbKLLopp8nxGnfg8euopokVaYL6PCi1TTrPxoA9EzDELnrh/IPDXnDV+h
	 cb+CSd8rkA2PZk4wgfAyUtkk/3KGX49Bmq14S0Kd0qFZmfYq/A8V/BGuOtDAOe2Jx73f1
	 VHjJIt+FVFrYeceQuDQewGiBGps1uL816s9z6AD5bByzdVgJb+x1XIwuIWMVkLkzyg865
	 SlBiqHET23wQoB/vJg+anYKCdI2kT+/EcGZuIVyfe5jMwCaD7haaYZvp/QEBRWkcdHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796103693;
	h=Received:DKIM-Signature:Content-Type:MIME-Version:Message-Id:
	 In-Reply-To:References:Subject:From:To:Cc:Date;
	bh=vfSLjdNRC+nSfFl0n993ki0Uym//IWS4wXyqmQUmyo8=;
	b=FZ/4xmSirY7nMZOt8zCxeDpbqie3lTt2YS9zpTT3jnhFruZU8YmUg91zH6KsaVNbHvZz
	 z8bBsV37M3LHD6NcJEkBm2jcFVEfqcwGhiF8C8CQhFnxaMlPUV2LH1nvAcaPzl97mXi+6
	 57oeBX9H413+KrYL1U48YLSAN78b7Rwhra3G7BSwGJoBxvP/1YliF0qzINo4nDWJb8M7k
	 CRd1YakqprTxRhUxZ7j+2xrUeACKMOJMBZ/C/cvOQjnQshDQU7o+EF1MMZ8l8c9Y8CVrP
	 104xJEZlw/LuoCMHXtjQ0ydDwHMRkWQQHrA9rzboSvGBKObr2mjwrAeNDvGhlSJR9ZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jmBjGMrB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65CE2606A31A
	for <bpf@vger.kernel.org>; Tue,  1 Dec 2026 05:41:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jmBjGMrB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D0EDD1F000C1;
	Tue,  1 Dec 2026 05:41:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796103693;
	bh=vfSLjdNRC+nSfFl0n993ki0Uym//IWS4wXyqmQUmyo8=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=jmBjGMrBsj3kVCqZA7ivnAcdsfGiiCJOjiYA0nAfptpuhjnQebzzzWQSGuUSxOv6k
	 Gdj8OUDiDAE2FjEUvCFbWfnYZMZzNbNSH7cG2Dqe2I4rjjnBBBltMwOL3WvvvgsM3P
	 BFIx+qFIBSL3NAMcZHJAVRpeYwrU121LHtZvKVexgirKOCux+rVLjcnoDhH4TuDVBp
	 uagTJAut2+MVkHyTCh+kbEwkVgpuOPaMDLJhitOI+ojFXCh/Ff1rze/xKtooyN3bLR
	 KtpSHLbbcd1e8l9Kju/x3m8+4Q76IrnRZEnMki75LVoVQiYikm1S4XyzHbgBn2ett5
	 CUA2+3EnDtaVg==
Content-Type: multipart/mixed; boundary="===============8505317671849950241=="
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-Id: <c47393c0574617f84f8fab7d81713edcd017ee76d4150f3d315adc26b30a3c34@mail.kernel.org>
In-Reply-To: <34d26948820d3bdbeea1541cc08b691feee86ad4.1796099737.git.memxor@gmail.com>
References: <34d26948820d3bdbeea1541cc08b691feee86ad4.1796099737.git.memxor@gmail.com>
Subject: Re: [PATCH bpf-next v1 28/73] bpf: Let hidden slots follow what a subprog does for its caller
From: bot+bpf-ci@kernel.org
To: memxor@gmail.com,bpf@vger.kernel.org
Cc: ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,eddyz87@gmail.com,emil@etsalapatis.com,ihor.solodrai@linux.dev,kkd@meta.com,kernel-team@meta.com,ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,martin.lau@kernel.org,eddyz87@gmail.com,yonghong.song@linux.dev,mason@kernel.org,ihor.solodrai@linux.dev
Date: Tue,  1 Dec 2026 05:41:31 +0000 (UTC)

--===============8505317671849950241==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> bpf: Let hidden slots follow what a subprog does for its caller

TL;DR:
- pads.c: if pad_note_get() allocation fails on a plain subprog return, the
  caller may get wrong hidden slots, so a pad could release an unheld resource
  or skip one
- nit: bpf_pad_arg split from bpf_func_state's comment

> diff --git a/include/linux/bpf_verifier.h b/include/linux/bpf_verifier.h
> --- a/include/linux/bpf_verifier.h
> +++ b/include/linux/bpf_verifier.h

[ ... ]

> @@ -651,12 +685,19 @@ static inline bool bpf_trip_is_saved(const struct loop_stack_entry *entry)
>  
>  #define LOOP_STACK_SIZE 16
>  
>  /* state of the program:
>   * type of all registers and stack info
>   */
> +/* What an argument register had when a frame was called. All 0 if it is no such pointer. */
> +struct bpf_pad_arg {
> +	s16 off;
> +	u8 frame;
> +	bool stack;	/* a pointer to the stack of 'frame', at the constant offset 'off' */
> +};
> +
>  struct bpf_func_state {

This isn't a bug, but struct bpf_pad_arg is now between struct
bpf_func_state and the comment that documents it.  The "state of the
program: type of all registers and stack info" comment now sits above
the bpf_pad_arg comment and definition, and bpf_func_state is left
without one.

Could the bpf_pad_arg definition move above the old comment?

[ ... ]

> diff --git a/kernel/bpf/pads.c b/kernel/bpf/pads.c
> --- a/kernel/bpf/pads.c
> +++ b/kernel/bpf/pads.c

[ ... ]

> +	head = plain ? pad_note_get(env, call_idx) : NULL;
> +	/*
> +	 * No store follows this return: the frame is a callback, which returns to its helper, it
> +	 * left with unwind_exit, or there is no memory for the note. The caller gets no slots for
> +	 * what the frame returns with, nor for a lock that the frame has released for it.
> +	 */
> +	if (!head) {
> +		for (i = 0; i < BPF_PAD_NR_SECTIONS; i++)
> +			if (frame_sections(st, i))
> +				sub_no_slots(sub, st, BIT(i));
> +		for (i = 0; i < nr; i++)
> +			sub_no_slots(sub, st, BIT(class_group(ref_class(&ref[i]))));
> +		took_locks_no_slots(env, st, callee->took_locks & BIT(caller->frameno));
> +		goto out;
> +	}

When pad_note_get() fails on a plain return, does this branch drop
information that the return carries?

The comment says "No store follows this return".  That holds for a
callback return and for unwind_exit, but not for the allocation failure.
That return is a normal exit and reaches the stores that
insert_slot_stores() emits after the call.  Those stores are built only
from the notes that other returns record.

For the failed return, the branch marks no_slots only for groups that the
frame comes back holding.  It skips what this return contributes
otherwise:

  aux->call_brings_nothing |= !reg_is_null(r0);   (set only in the head path)
  head->nohold_r0[] and head->hold_r0[]
  head->keeps

Only the first plain return to a call allocates the note, since
aux->pad_note is NULL until then in each pass.  The allocation uses
BPF_VERIFIER_GFP (GFP_KERNEL_ACCOUNT | __GFP_RETRY_MAYFAIL | __GFP_NOWARN),
so it can fail under memcg pressure or failslab, and a later return to the
same call can then allocate successfully.

For example, a callee returns a non-NULL scalar with nothing acquired on
its first explored path (state B, R0 = 1), and returns an acquired pointer
in R0 on another path (state A):

1. B returns first and the allocation fails.  nr == 0 and
   frame_sections() == 0, so nothing is marked and call_brings_nothing
   stays false.

2. A returns, the allocation succeeds, and note_acquire() records a REFS
   note with src R0.  At out: the test
   "aux->call_brings_nothing && insn_acquires(aux, BPF_PAD_GROUP_REFS)"
   is false.

3. If a site in the caller needs a slot for the pointer (for instance it
   is only in R1 at a call of a cancellable subprog), subprog_take_slots()
   gives the caller REFS slots with cond BPF_PAD_ALWAYS, and
   bpf_pad_insns_after() emits an unconditional "*(fp - off) = r0" after
   the call.

4. On the runtime path of B the slot holds 1.  plan_take_slots() added the
   slot to every pad of the subprog, so a pad reached on that path calls
   the release kfunc on 1.

Before this patch, B's return set
"aux->call_brings_nothing |= plain && !reg_is_null(r0)" without allocating
anything, and the later aux->pad_note->acquires test removed the REFS
slots.

Sections fail the same way.  Take a return without the section and with
R0 == 0 that fails the allocation, followed by a return with the section
and R0 == 0.  nohold_r0 stays 0, subprog_take_slots() picks
BPF_PAD_ALWAYS, and the slot is set to 1 on a path that holds no section,
so the pad calls rcu_read_unlock() or preempt_enable() without a matching
lock.  A lost 'keeps' does the same for a 'takes' clear: the slot is
cleared on a path that still holds the resource, so the pad never releases
it.

Should this give the caller no slots for any group when plain is true and
head is NULL, for example:

  sub->no_slots |= GENMASK(BPF_PAD_NR_GROUPS - 1, 0);

Or at minimum keep "aux->call_brings_nothing |= plain && !reg_is_null(r0)"
on this path?  The branch is unchanged up to the end of the series
(c916df4614a0, "sched_ext: Treat a cancelled program as a scheduler
error"), and I did not find a later fix.


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/46579809730
--===============8505317671849950241==--
