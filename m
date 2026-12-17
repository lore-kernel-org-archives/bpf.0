Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797529597;
	b=NLWbirwQgQK903LkKH2Tm4nLzvtKDoDUoE2Hs/aqF8128UF7xF+uQ3mAbdRHhatGQZ8C
	 pl0W1WCX52Md4yPqBQIbGrJ6bUbI9q1cFXFZCSRsgDQWN821UG95/bqMKx845NlpdiLop
	 5jsB9YrvLIGsxmGIW8SZrKZ9O30po8y5plOH5kz6rZH+96Pp7fXE8KsHxOoGUx9l19LOo
	 GaDdhVY1dfmpDY3G2Xb7yJok6uIWu80WpMPkp9c/GzbsQa0iJrme6gpkT/joIYzVtfKaW
	 qrE5ZFdd4KqJOWoHFjSh9irbpg82LdZ2ygt26wGi8quOkgbgoP76929na0ZtNxr1nqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797529597;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=bxVSzBa5S2O0dFIZZH65uG4LxnEB8sC3Xf6+kWNmjD0=;
	b=vnrwUA6fvLTNfCnA22MKWxJd7qC1S+kojnkDb/e+CENi05NLac2jtdFfrCfR0R7fFisG
	 xNMu17U2WSvq/PUw9JOqcf6OfDtXLMX31NFZ+weJYNV/J3RPRM7DYArLymGPJCgJlU+kd
	 whT+YGcGUIJV+DPUON8HmhIq8qdSHH5RyWInDe2Iz43o90gDvG58/yJVVt17Q854yuueG
	 UWFWTn70Mp2OorecieLHuYJDBfwWDZ2bgHAeS7raSKKCh/IIp4cxpgI+ygYw+c8NUYPFg
	 IQ2XpDJ8GF6a7SBbwK2KlO0hNXz+ZlYGBZ6CC12fpQ2Ky3Djj5HOg+OiA0ONCxNzxdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FKT9+rKI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33C4F606A31D
	for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 17:46:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FKT9+rKI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E9D611F000D9;
	Thu, 17 Dec 2026 17:46:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797529597;
	bh=bxVSzBa5S2O0dFIZZH65uG4LxnEB8sC3Xf6+kWNmjD0=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=FKT9+rKIKEoMMOmwBNuL9QBrSsP2ou6I6ISLvzZER5OpEC8iu80mIPX8blxLIyUIG
	 gbujit2n1ncEWSdDoWSJc3F5WA4gU6f5MXUjAzyre/P7JtUJYRJovg7fvJ7yATLVWG
	 EJT2ioTEmcfZaYyofjRlUjTWTcvF28z7D46aaVdOjrMI/MlgdrZWRU5OblQEBeLTkG
	 vnnXPxLkCygg0q9RCEy8/nAkEXdJExfgxb8t2xbqK2mX9CeEI3DyFO0KEaX1D42ON7
	 TFhNUllWasJkEyxkoj52RodYIvlc6NZsOxUDom6TlH551VrEzdQidLg0s6wXZVlYiW
	 8eEQJBW+mSCXg==
Message-ID: <sashiko-outbox-275811@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf-next v1 30/36] bpf: Add
 bpf_typed_arena_alloc_pages() and bpf_typed_arena_free_pages()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kumar Kartikeya Dwivedi" <memxor@gmail.com>, bpf@vger.kernel.org
In-Reply-To: <ef55bf6ec5f37e22358f783e2a45131f2bef423b.1797527076.git.memxor@gmail.com>
References: <cover.1797527075.git.memxor@gmail.com>
 <ef55bf6ec5f37e22358f783e2a45131f2bef423b.1797527076.git.memxor@gmail.com>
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
Date: Thu, 17 Dec 2026 17:46:36 +0000

Thank you for your contribution! Sashiko AI review found 8 potential
issues to consider:
- [Medium] bpf: typed_free_range() unmaps newly mapped chunks without
  grace period
- [Medium] bpf: arena_free_worker() can UAF map->objcg after
  synchronize_rcu_mult()
- [Medium] bpf: unchecked range_tree_set() failures leak typed arena
  chunks
- [Medium] bpf: per-chunk walks under IRQ-disabled lock stall typed
  arena frees
- [Medium] bpf: uncoalesced and unnecessary TLB shootdowns in
  typed_free_range()
- [Medium] bpf: unconditional 4 GiB PTE scan in
  typed_free_mapped_pages()
- [Medium] bpf: hardcoded non-sleepable alloc in
  bpf_typed_arena_alloc_pages()
- [Medium] bpf: ARM64 break-before-make ordering gap and ABA in scratch
  fault
--

commit 3e70250fa79aa9a2a878e6d5503030058bca4f83
Author: Kumar Kartikeya Dwivedi <memxor@gmail.com>

bpf: Add bpf_typed_arena_alloc_pages() and bpf_typed_arena_free_pages()

This commit adds the bpf_typed_arena_alloc_pages() and
bpf_typed_arena_free_pages() kfuncs along with verifier support and
deferred RCU and RCU Tasks Trace freeing for typed arena chunks.

> diff --git a/kernel/bpf/arena.c b/kernel/bpf/arena.c
> index d2b8a35573b5f..abcce48ee2a60 100644
> --- a/kernel/bpf/arena.c
> +++ b/kernel/bpf/arena.c

[ ... ]

> @@ -484,6 +511,12 @@ static int apply_range_set_scratch_cb(pte_t *pte, un=
signed long addr, void *data
> =20
>  	if (!pte_none(ptep_get(pte)))
>  		return 0;
> +	/*
> +	 * typed_free_range() clears the PTEs under the lock and flushes the TLB
> +	 * after dropping it, so the page that it freed can still be in a TLB h=
ere.
> +	 */
> +	if (arena_typed(base))
> +		flush_tlb_before_set(addr);
>  	/*
>  	 * Best-effort install. ptep_try_set() returns false only if another
>  	 * installer (real allocation or concurrent fault) won the cmpxchg.

[Severity: Medium]
Can apply_range_set_scratch_cb() violate arm64 break-before-make when
racing with typed_free_range()?

First, typed_free_range() clears the PTE via ptep_get_and_clear(), which on
arm64 uses xchg_relaxed() without a dsb(ishst), and defers
flush_tlb_kernel_range() until after unlocking.  Here ptep_get() is a plain
load and flush_tlb_before_set() -> flush_tlb_kernel_range() starts with a
store-only dsb(ishst), which does not order that prior load before
tlbi vaale1is.

Second, because no lock is held between flush_tlb_before_set() and
ptep_try_set(), an ABA race can leave a stale data-page TLB entry live when
the scratch PTE is installed:

CPU0              CPU1            CPU2             CPU3
                  ptep_get() -> 0
                  flush_tlb_before_set()
typed_map_pages()
  maps data page
  fails (-EBUSY)
                                  caches data PTE
                                                   typed_free_range()
                                                     clears PTE -> 0
                                                     unlock spinlock
                  ptep_try_set()  <-- BBM violation
                                                   flush_tlb_kernel_range()

Installing a valid scratch PTE while another PE still holds a cached valid
translation for the old data page can trigger arm64 TLB conflict aborts or
corrupted translations.

[ ... ]

> +static void typed_free_mapped_pages(struct typed_region *r)
> +{
> +	struct arena_base *base =3D &r->base;
> +	unsigned long addr;
> +	LLIST_HEAD(pages);
> +
> +	for (addr =3D base->start; addr !=3D base->end; addr +=3D PMD_SIZE) {
> +		arena_remove_pages(base, addr, PMD_SIZE >> PAGE_SHIFT, &pages);
> +		typed_free_pages(r, __llist_del_all(&pages));
> +		cond_resched();
> +	}
> +}

[Severity: Medium]
Can typed_free_mapped_pages() skip empty regions and stop early by checking
base->nr_pages?

typed_init() pre-populates all 2048 PMDs across the 4 GiB range via
populate_pgtable_except_pte(), so apply_to_existing_page_range() cannot
skip empty PMDs.  As written, every typed_destroy() scans all 1,048,576
PTEs, including failed program loads in bpf_typed_arena_put() where
base->nr_pages is always zero.

[ ... ]

> +	done =3D data.i / chunk_pages;
> +	if (done + 1 < count)
> +		range_tree_set(&base->rt, first + done + 1, count - done - 1);
> +	if (done && (span =3D kmalloc_nolock(sizeof(*span), __GFP_ACCOUNT, NUMA=
_NO_NODE))) {
> +		for (i =3D first; i < first + done; i++)
> +			set_bit(i, r->allocated);
> +		typed_queue_free(r, span, start, done * chunk_pages);
> +	}

[ ... ]

> +static bool typed_chunk_being_freed(struct typed_region *r, unsigned lon=
g chunk)
> +{
> +	return !test_bit(chunk, r->allocated) && is_range_tree_set(&r->base.rt,=
 chunk, 1);
> +}

[Severity: Medium]
Can typed_free_range() unmap and free freshly mapped pages without waiting
for an RCU or RCU Tasks Trace grace period?

typed_chunk_being_freed() treats any chunk absent from base->rt with
r->allocated clear as being freed.  When typed_map_pages() hits a scratch
page mid-range, chunk first + done (with its earlier pages just mapped when
chunk_pages > 1) and, if kmalloc_nolock() fails, chunks first through
first + done - 1 are left in that exact state:

CPU0 (free_worker)                  CPU1 (alloc)
typed_claim_range() (C is free)
synchronize_rcu_mult()
                                    typed_map_pages()
                                      takes chunk C from base->rt
                                      maps page 0, hits scratch on page 1
                                      leaves C out of rt, allocated clear
typed_free_range()
  typed_chunk_being_freed(r, C)
  arena_remove_pages()              <-- unmaps with no grace period
  typed_free_pages()
  range_tree_set(&base->rt, C, 1)   <-- returns scratch chunk to tree

Concurrent BPF programs that started after typed_claim_range() can already
reach the newly mapped page through arena_type_cast, so unmapping it and
running bpf_obj_free_fields() immediately causes unexpected faults or races
with field teardown, and putting chunk C back into base->rt defeats keeping
the scratch chunk out of future allocations.

> +static void typed_free_range(struct typed_region *r, struct arena_free_s=
pan *span)
> +{
> +	struct arena_base *base =3D &r->base;
> +	unsigned long first =3D (span->addr - base->start) >> r->ta.chunk_shift;
> +	unsigned long count =3D span->page_cnt / typed_chunk_pages(r);
> +	unsigned long start =3D span->addr, flags, i;
> +	unsigned long end =3D start + ((unsigned long)span->page_cnt << PAGE_SH=
IFT);
> +	LLIST_HEAD(pages);
> +
> +	flush_cache_vunmap(start, end);
> +	while (raw_res_spin_lock_irqsave(&base->spinlock, flags))
> +		cond_resched();
> +	for (i =3D first; i < first + count; i++) {
> +		if (!typed_chunk_being_freed(r, i))
> +			continue;
> +		__set_bit(i, r->unmapped);
> +		arena_remove_pages(base, base->start + (i << r->ta.chunk_shift),
> +				   typed_chunk_pages(r), &pages);
> +	}
> +	raw_res_spin_unlock_irqrestore(&base->spinlock, flags);
> +	flush_tlb_kernel_range(start, end);

[Severity: Medium]
Does typed_free_range() issue unnecessary and uncoalesced broadcast TLB
shootdowns?

Even when no chunk in the span passes typed_chunk_being_freed() (such as an
unallocated or duplicate range), typed_free_range() still runs
flush_cache_vunmap(), flush_tlb_kernel_range(), and the second
base->spinlock acquisition.  Because arena_free_worker() calls
typed_free_range() once per span in the batch collected behind
synchronize_rcu_mult(), N queued spans also trigger N separate synchronous
cross-CPU TLB shootdown IPIs on x86-64 without INVLPGB instead of
coalescing the batch into one flush.

> +	typed_free_pages(r, pages.first);
> +
> +	/* Give back the chunks unmapped above. */
> +	while (raw_res_spin_lock_irqsave(&base->spinlock, flags))
> +		cond_resched();
> +	for (i =3D first; i < first + count; i++) {
> +		if (__test_and_clear_bit(i, r->unmapped))
> +			range_tree_set(&base->rt, i, 1);
> +	}
> +	raw_res_spin_unlock_irqrestore(&base->spinlock, flags);
> +}

[Severity: Medium]
Does ignoring the return value of range_tree_set() leak typed-arena virtual
address chunks on -ENOMEM?

range_tree_set() allocates a struct range_node with kmalloc_nolock() using
__GFP_ACCOUNT whenever neither adjacent chunk is free.  Here
__test_and_clear_bit() clears r->unmapped[i] before range_tree_set() fails,
so chunk i is permanently lost from base->rt; the same unchecked call in
typed_map_pages() drops all count - done - 1 tail chunks at peak memcg
charge before bpf_free_pages() runs.

[Severity: Medium]
Can freeing a large typed-arena range stall interrupts and time out
concurrent allocations while holding base->spinlock?

For structs up to PAGE_SIZE, a 4 GiB range spans up to 1,048,576 chunks.
Under IRQ-disabled base->spinlock, typed_free_range() does an individual
is_range_tree_set() lookup and full arena_remove_pages() page-table walk
per chunk in the first loop and a per-chunk range_tree_set() in the second,
while typed_claim_range() and typed_map_pages() execute per-bit atomic
clear_bit() and set_bit() loops.  Coalescing contiguous runs and using
word-at-a-time bitmap updates would avoid hard-IRQ latency spikes and
exceeding RES_DEF_TIMEOUT (250 ms) in concurrent
bpf_typed_arena_alloc_pages() calls.

[ ... ]

> +	if (r) {
> +		llist_for_each_entry(s, batch, node)
> +			typed_claim_range(r, s);
> +		/*
> +		 * Wait for the programs that started before typed_claim_range(),
> +		 * sleepable ones too: they can still use the chunks.
> +		 */
> +		synchronize_rcu_mult(call_rcu_hurry, call_rcu_tasks_trace);
> +	}
> =20
> -	llist_for_each_safe(pos, t, llist_del_all(&base->free_spans)) {
> +	bpf_map_memcg_enter(&arena->map, &old_memcg, &new_memcg);

[Severity: Medium]
Can bpf_map_memcg_enter() dereference a freed map->objcg here during arena
map teardown?

When the map's last reference is dropped, bpf_map_free_deferred() calls
bpf_map_release_memcg(map) -> obj_cgroup_put(map->objcg) without clearing
map->objcg before arena_map_free(), which defers typed_arenas_free() and
flush_work(&r->base.free_work) across an RCU grace period via
queue_rcu_work().  Because arena_free_worker() also blocks in
synchronize_rcu_mult(), kfree_rcu() on map->objcg can complete before
bpf_map_memcg_enter() runs:

CPU0 (map teardown)               CPU1 (arena_free_worker)
bpf_map_free_deferred()
  bpf_map_release_memcg(map)
    obj_cgroup_put(map->objcg)
      kfree_rcu(objcg, rcu)
  arena_map_free()
    queue_rcu_work(destroy_work)
                                  synchronize_rcu_mult()
(RCU grace period ends, objcg freed)
                                  bpf_map_memcg_enter(&arena->map, ...)
                                    get_mem_cgroup_from_objcg(map->objcg)
                                      <-- use-after-free

If map->objcg held the last reference to its obj_cgroup (for instance after
cgroup migration between arena_map_alloc() and bpf_map_save_memcg()
followed by offlining that cgroup), get_mem_cgroup_from_objcg() reads freed
slab memory and can crash or livelock in css_tryget().

[ ... ]

> @@ -1765,8 +2024,85 @@ static void arena_free_irq(struct irq_work *iw)

[ ... ]

> +__bpf_kfunc void *bpf_typed_arena_alloc_pages(void *p__map, u64 local_ty=
pe_id__k, void *addr__ign,
> +					      u32 page_cnt, int node_id)
> +{

[ ... ]

> +	if (bpf_alloc_pages(node_id, count * typed_chunk_pages(r), &pages, fals=
e))
> +		goto out;

[Severity: Medium]
Should bpf_typed_arena_alloc_pages() use sleepable GFP_KERNEL allocations
when called from sleepable BPF programs, matching bpf_arena_alloc_pages()?

Hardcoding sleepable to false forces bpf_alloc_page() onto best-effort
alloc_pages_nolock() even in sleepable contexts, because specialize_kfunc()
does not specialize KF_bpf_typed_arena_alloc_pages based on
insn_aux_data[].non_sleepable.  Under zone->lock contention or memory
pressure, sleepable callers (especially for multi-page chunks) will see
spurious allocation failures and rollback churn where
bpf_arena_alloc_pages() succeeds.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797527075.gi=
t.memxor@gmail.com?part=3D30
