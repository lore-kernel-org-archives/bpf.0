Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797529628;
	b=0z1DIK7sKRwxs4Iu5gXTi5FEWyx0OIAE9fJOytz5Hnk8c3KmcT54LIwuBqeToPryMTvF
	 JuLwSWZZjrsGLQlD6Mf4y7AlCy29s85zbioBxUL+mLOumfDyVGPqt720jl9fvMSTdVD5y
	 Ff+O4MjcC8DdCNDExLuLeoBKjK+g1jHozKnImOWJV019J75vyN6PsrXa3OyeZYr56An2J
	 nGu4v82ZGtyJBKPzgdbJyG0P6G9xMGqxP54lS7yTmiVYkPUgfkXkwisrsiNngAlBeGqqS
	 5X2HOpD/MJ721xk3d70a+GJaFGbBS1Ig8TCLTIyse2dPhrxXU+Y/y8GggBUSOeaiETA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797529628;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=hkQdmrO4sianP06zTtoH8knAVBYmcqYkaDqCVh4rRU4=;
	b=DYpedOe+Y4SlNcDpow9PsyOuopyIeWztlaxHBvqbGiGHuebaiF/mizfP6npKH6C41W/9
	 2kJ2Zs9GM/AkvgUO7fWLhUhMddmq27wOgjRhj+pnXbHBszLi0XBVOimRDvLZPZnPUtE2p
	 0BXDmZ7/DBYddLI8mSYLA6pa/DP5rHN/Hxc/fLqlZ6dDBMXvfzNQbQpcTXoalWA3VcJqB
	 B41F/KfEnsqK0lyfssyiVbNBhAUjiNzbEfYDqfkVTirWL265usLvnfPsM6f0TLaVEt55/
	 +kHEgtJM8n8nFZx+xVxBHBSAPfL7lQuLtHQ5cwDLj0xEoJuoVdIYODt+CP2HlSFLzZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h4a+Jo4b;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF747606A32F
	for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 17:47:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h4a+Jo4b
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9BC4C1F000DA;
	Thu, 17 Dec 2026 17:47:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797529628;
	bh=hkQdmrO4sianP06zTtoH8knAVBYmcqYkaDqCVh4rRU4=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=h4a+Jo4bJDVeud4dwb7cmtp/5LwUutTg+WLTY58P8sOVquXeuSEunizlu1pn2FBbc
	 6MiWAtJjzxxedY7voChNzN3gM75/edNMbiD+507vmTCmECSUuqykwH4j24M18gi0eO
	 dGbtYzGzZEOox3bnQL4LHRKi2c3yKl4Xgs+7/ZuTInRegFNU74J+U2pUPpynR43qPM
	 PWpZqBIzHl/mXzrFyK1hWZ7FSLiWBjP/6paglfV2GzKMMsOykqpPM3Su4nwMzM2ekM
	 U3M34rT3ZfdoKWFlNyzkW71rgbdJqHEuRx3bBYiR6zLkLQRaPHESw0zp2t/9fqkH8k
	 +ds3hjdedAkRg==
Message-ID: <sashiko-outbox-275815@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf-next v1 33/36] bpf: Allow timers, workqueues and
 task work in typed arena objects
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kumar Kartikeya Dwivedi" <memxor@gmail.com>, bpf@vger.kernel.org
In-Reply-To: <b3254f187e16f836c2b3840a8f299b3a48f7d292.1797527076.git.memxor@gmail.com>
References: <cover.1797527075.git.memxor@gmail.com>
 <b3254f187e16f836c2b3840a8f299b3a48f7d292.1797527076.git.memxor@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 17:47:08 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] bpf: typed arena unmaps and reuses chunks before cancelling
  async callbacks
- [Medium] bpf: arena_release_uref() holds arena->lock across chunk scan
--

commit 8cdb2490df480cec22f6350f99f1e65a2e3370d3
Author: Kumar Kartikeya Dwivedi <memxor@gmail.com>

bpf: Allow timers, workqueues and task work in typed arena objects

This commit adds support for bpf_timer, bpf_wq, and bpf_task_work fields
in typed arena objects, wiring up verifier checks, helper lookups, and
teardown on chunk free and uref release.

> diff --git a/kernel/bpf/arena.c b/kernel/bpf/arena.c
> index abcce48ee2a60..f546c0b1ffa1b 100644
> --- a/kernel/bpf/arena.c
> +++ b/kernel/bpf/arena.c

[ ... ]

> +static void arena_release_uref(struct bpf_map *map)
> +{
> +	struct bpf_arena *arena =3D container_of(map, struct bpf_arena, map);
> +	unsigned long chunk, nr;
> +	struct typed_region *r;
> +	void *obj, *end;
> +
> +	guard(mutex)(&arena->lock);
> +	list_for_each_entry(r, &arena->typed_arenas, node) {
> +		if (!typed_has_async(r))
> +			continue;
> +		nr =3D typed_nr_chunks(r);
> +		for (chunk =3D 0; ; chunk++) {
> +			/* An outdated answer is fine, test_bit() below decides. */
> +			chunk =3D data_race(find_next_bit(r->allocated, nr, chunk));
> +			if (chunk >=3D nr)
> +				break;
> +			/*
> +			 * A free that clears the bit after the test leaves the chunk
> +			 * mapped until its worker's grace period has waited for us.
> +			 */
> +			rcu_read_lock();
> +			if (test_bit(chunk, r->allocated)) {
> +				obj =3D r->ta.base + (chunk << r->ta.chunk_shift);
> +				for (end =3D obj + bpf_typed_arena_chunk(&r->ta); obj < end;
> +				     obj +=3D bpf_typed_arena_slot(&r->ta))
> +					bpf_obj_free_internal_structs(r->ta.record, obj);
> +			}
> +			rcu_read_unlock();
> +			cond_resched();
> +		}
> +	}
> +}

[Severity: Medium]
Should arena_release_uref() hold arena->lock across the entire chunk scan
and cond_resched()?

A typed arena spans 4 GiB (up to 1M 4 KiB chunks), and each slot calls
bpf_obj_free_internal_structs(), which executes an unconditional smp_mb()
per async field type.  As bpf_typed_arena_get() notes, arena->lock is
acquired under mmap_write_lock(mm) by arena_map_mmap() and
arena_vm_close().

While attached BPF programs keep map->refcnt non-zero after usercnt drops
to zero, holding arena->lock across the scan stalls raw arena page freeing
in arena_free_range() -> zap_pages() (which waits on arena->lock while
holding arena->zap_mutex), as well as any mmap()/munmap() on an fd
re-acquired via bpf_map_get_fd_by_id().  Pinning or collecting the kept
typed_region entries under arena->lock and dropping the mutex across the
bitmap walk would avoid this stall.

[ ... ]

> @@ -1998,7 +2072,10 @@ static void arena_free_worker(struct work_struct *=
work)
>  			typed_claim_range(r, s);
>  		/*
>  		 * Wait for the programs that started before typed_claim_range(),
> -		 * sleepable ones too: they can still use the chunks.
> +		 * sleepable ones too. They can still use the chunks, and a helper
> +		 * they called may have found a chunk allocated and still be setting
> +		 * up a timer, workqueue or task work in it. Once they finish,
> +		 * typed_free_range() cancels what they set up.
>  		 */
>  		synchronize_rcu_mult(call_rcu_hurry, call_rcu_tasks_trace);
>  	}

[Severity: High]
Can an already-armed timer, workqueue, or task work callback still fire
after synchronize_rcu_mult() and run against an unmapped or reallocated
chunk?

typed_claim_range() only clears r->allocated without cancelling armed
callbacks, and bpf_timer_start()/bpf_wq_start() do not check r->allocated.
Because synchronize_rcu_mult() only waits for callbacks already executing,
an armed hrtimer, queued work item, or scheduled task work can start
afterward.

typed_free_range() then unmaps the chunk PTEs and flushes TLBs before
typed_free_pages() cancels the async fields, and the cancel helpers
(hrtimer_try_to_cancel(), cancel_work(), and irq_work-deferred task work
cancellation) do not wait for a running callback to finish before
range_tree_set() returns the chunk to base->rt:

kworker (arena_free_worker)          CPU1 (callback / realloc)
typed_claim_range()
synchronize_rcu_mult()
                                     bpf_wq_work() starts
                                       bpf_run_async_cb(..., value)
typed_free_range()
  arena_remove_pages()
  flush_tlb_kernel_range()
  typed_free_pages()
    cancel_work() (non-waiting)
  range_tree_set(&base->rt, ...)
                                     bpf_typed_arena_alloc_pages()
                                       reallocates same chunk
                                     bpf_wq_work() writes to value
                                       <-- use-after-free

A callback that runs past range_tree_set() can read or corrupt a newly
allocated object in the same slot.  In addition, if the callback invokes a
helper on the object while the chunk is unmapped, the fault handler maps
r->scratch_pages into the PTE and typed_free_range() still returns that
chunk to base->rt, causing later bpf_typed_arena_alloc_pages() calls on
that chunk to fail with -EBUSY in apply_range_set_cb() and permanently
leak that VA chunk.

Cancelling async fields via bpf_obj_free_internal_structs() on the claimed
chunks before unmapping, followed by a post-cancellation
synchronize_rcu_mult(call_rcu_hurry, call_rcu_tasks_trace) before
arena_remove_pages() and range_tree_set(), would close this window.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797527075.gi=
t.memxor@gmail.com?part=3D33
