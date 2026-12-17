Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797528768;
	b=uEjfCeOsnXvGDgsKwZHiv2OV2tSYYbjbKhC2QpuObTNbkYREKLoa5IArisbvhhhzFfio
	 9/kzQ4UEbjGML5+ozsgftl7GDcSm0504dIyFK6HTGHyovYk/+UM9RSWIOK9waWxlIVhix
	 imwfCNqzyN+SbM9sRfzqer0CIivcnI1oPq2W53U3uDej5Gic4IkmIt8Zwez2pusMf9Jpw
	 R/BlCVJgEgVArt6bvAa9maWX6h51nW8tnOr92wZEQsSlID3dQ6D2I2761j9nbzI3fDKPQ
	 g3r3fc3tE1KgjYG12XbG5v5pFAV7y6LdaLtYPl4aNh9pDIC95qLKAHjRAAG0gzEd5Hg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797528768;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ibR6Qwz/en0Vfjua///CSdr4u4g00mYm0kp9+nr6G/8=;
	b=H4VAMxmN7ZTsh/R5yBDraRHdgJ+DwcJEICJAFlhiVgKpTG6/VkeNyK3bTEH9LmtIuPDX
	 cXyQsXhj4UJTbCcJ2TC44QiuJYAJf19rOSl8XZJsB5N/4rAqusTn/cJ0Ksncqy9MfPqKf
	 US9oj3Ol3yLjyg26aj1JaebZSvJBhxQsncMyZKRTM3KXn4yYfhxPN3V20Lxu7YZMGzNHo
	 6CzuDSHZ66jK0qjc37HUGsBzK4Tfa2V5zDeAkGMk0p/iMyirEoqaLbnSI2UwrSItvH89l
	 1918z2RO6oBpRnYWYMEOkOw0ajQEI2o6mU8V6ecXo7T6Lj9m0umoVUoD0nTs6XNm8wg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WWXp8FuT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B45F606A336
	for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 17:32:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WWXp8FuT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 465D71F000D9;
	Thu, 17 Dec 2026 17:32:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797528768;
	bh=ibR6Qwz/en0Vfjua///CSdr4u4g00mYm0kp9+nr6G/8=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=WWXp8FuTZ8FxJmqQKt0+9C/U6PKEj+Ore5UKPuWWm3/5+4nS+kfWYYHB2EHNvdX5S
	 1OvVcnNd3LYSBdEzMaByTeDk+npIhbT9D1QP4HPeB9mW350XehyL3dTKb0VzHZ/y8V
	 IzWK6WRYkMcOsiHtrtNurJUpQ1RcrbPXSLKrjHP16RQv4/5TBZFGKQKaeOZXLxuliI
	 TDbMq9u9XLagKyFlLaaFQLKJaUTtd2Oe7ZSCMaR7kXKpCHA7K08BD3IDWcOEiNjEap
	 52T0MqevhszZiTxLl+MxOltMKVrsa+QdnmGf/KUd8wOesXJ3z0Y4oxiGgvBpHd0XfB
	 jZKH9iVviriKw==
Message-ID: <sashiko-outbox-275779@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf-next v1 19/36] bpf: Let an arena map register typed
 arenas
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kumar Kartikeya Dwivedi" <memxor@gmail.com>, bpf@vger.kernel.org
In-Reply-To: <e01f215b07f7c7cb30060741a583f91d1f88755a.1797527075.git.memxor@gmail.com>
References: <cover.1797527075.git.memxor@gmail.com>
 <e01f215b07f7c7cb30060741a583f91d1f88755a.1797527075.git.memxor@gmail.com>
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
Date: Thu, 17 Dec 2026 17:32:47 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] bpf: unbounded typed arena growth and memcg bypass in
  bpf_typed_arena_get()
- [Medium] bpf: synchronous synchronize_rcu() on system_dfl_wq in
  typed_arenas_free()
- [Medium] bpf: missing VM_NO_GUARD in typed_init() doubles KVA stride
  and blocks reuse
--

commit 9488e8dc664c61d1eaf72abad95ef0a1cc6b980e
Author: Kumar Kartikeya Dwivedi <memxor@gmail.com>

bpf: Let an arena map register typed arenas

This commit adds bpf_typed_arena_get() to look up or lazily create a
4 GiB typed arena region per (btf, btf_id) on an arena map,
pre-populating its page tables down to the PTE level and freeing all
typed arenas when the map is destroyed.

> diff --git a/kernel/bpf/arena.c b/kernel/bpf/arena.c
> index 28a576148d9e4..d22fcc431ce2a 100644
> --- a/kernel/bpf/arena.c
> +++ b/kernel/bpf/arena.c

[ ... ]

> +static int typed_init(struct typed_region *r, u32 size)
> +{
> +	struct arena_base *base =3D &r->base;
> +	int err;
> +
> +	r->ta.slot_shift =3D order_base_2(size);
> +	r->ta.chunk_shift =3D max_t(u8, r->ta.slot_shift, PAGE_SHIFT);
> +	err =3D arena_base_init(base, typed_nr_chunks(r));
> +	if (err)
> +		return err;
> +
> +	base->vm =3D get_vm_area_align(SZ_4G, SZ_4G, VM_SPARSE);

[Severity: Medium]
Should this pass VM_NO_GUARD to get_vm_area_align()?

Without VM_NO_GUARD, __get_vm_area_node() adds PAGE_SIZE to the size,
so each 4 GiB-aligned reservation consumes 4 GiB + PAGE_SIZE.  The
trailing guard page occupies the start of the next 4 GiB boundary,
forcing consecutive typed arenas onto an 8 GiB stride.

When a region is freed and merges with its trailing hole into an 8 GiB
free block, find_vmap_lowest_match() searches for size + align - 1
(8 GiB + PAGE_SIZE - 1) and prunes subtrees holding only those 8 GiB
blocks.

Churn across typed arenas then allocates fresh KVA ranges instead of
reusing freed ones, permanently accumulating 8 MiB of init_mm PTE pages
per range.

[ ... ]

> +	bpf_map_memcg_enter(map, &old_memcg, &new_memcg);
> +	r =3D kzalloc(sizeof(*r), GFP_KERNEL_ACCOUNT);
> +	if (r) {
> +		r->base.arena =3D arena;
> +		btf_get(btf);
> +		r->ta.btf =3D btf;
> +		r->ta.btf_id =3D btf_id;
> +		r->ta.record =3D btf_record_dup(record);
> +		err =3D PTR_ERR_OR_ZERO(r->ta.record) ?: typed_init(r, t->size);
> +	}
> +	bpf_map_memcg_exit(old_memcg, new_memcg);

[Severity: High]
Can a single arena map accumulate an unbounded number of typed arenas
and bypass its memcg limit here?

There is no cap on arena->typed_arenas, and typed_find() matches on the
btf pointer, so each reload of a program against a pinned arena map
creates a new typed arena that stays pinned (along with its BTF and
kptr module references) until arena_map_destroy().

Although bpf_map_memcg_enter() wraps typed_init(), the 8 MiB of init_mm
PTE pages allocated by populate_pgtable_except_pte() use
GFP_PGTABLE_KERNEL without __GFP_ACCOUNT and are never freed by
vunmap_range_noflush().

A container delegated a BPF token with CAP_BPF and CAP_PERFMON can
therefore bypass its cgroup memory limit to exhaust host kernel memory
or vmalloc space.

[ ... ]

> +static void typed_arenas_free(struct bpf_arena *arena)
> +{
> +	struct typed_region *r, *tmp;
> +
> +	if (list_empty(&arena->typed_arenas))
> +		return;
> +	list_for_each_entry(r, &arena->typed_arenas, node)
> +		arena_unpublish(&r->base);
> +	synchronize_rcu();
> +	list_for_each_entry_safe(r, tmp, &arena->typed_arenas, node) {
> +		list_del(&r->node);
> +		typed_destroy(r);
> +	}
> +}
> +
>  static void arena_map_destroy(struct work_struct *work)
>  {
>  	struct bpf_arena *arena =3D container_of(to_rcu_work(work), struct bpf_=
arena,
>  					     destroy_work);
> =20
> +	typed_arenas_free(arena);

[Severity: Medium]
Can arena_unpublish() for arena->typed_arenas move to arena_map_free()
to avoid calling synchronize_rcu() here?

arena_map_destroy() already runs on system_dfl_wq via queue_rcu_work()
after arena_map_free() unpublishes arena->raw.  Calling
synchronize_rcu() here adds a second RCU grace period and stalls a
shared system_dfl_wq worker on every teardown with typed arenas.

Because arena_map_free() runs only after map->refcnt reaches zero,
unpublishing arena->typed_arenas alongside arena->raw lets the existing
queue_rcu_work() grace period cover both asynchronously.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797527075.gi=
t.memxor@gmail.com?part=3D19
