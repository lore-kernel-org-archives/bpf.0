Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797503067;
	b=KriMAvIrcPUK2UbX7axPjDtRftq676OAyUcZ2YTubvLA+JHUI6iBd0+tiy99o7z5COW+
	 tSQujORbvuMu+T1WikRLFooZNdmdvV3hKMe82DX7GEBKhe0JqyI3h6sNFLZ4cZNq2zoNy
	 VjFNnRxCtPh7Ny7EAgK6zH68Is7LpGnlCOrREJhi/UEQLh5J20w+d9b6iRCcMUCCyHHf0
	 7ARoeFfKThQLyqDGIWsIVPvJzjwNwkQC1sfkaA9j5p0+svC9rr9Sin7cbz0ldlAQwmO+s
	 UkNEWVeQcr3bwogO9c3C+Y8Znz7m7r/X8IOzCyXb496gujcANxLPhG0kOiaVZT/eWbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797503067;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=e4Asr4Wt7i7ZM53L+hatWNTKyqH6IAKMia6fcrcA8W0=;
	b=3ZydvXjbnG5TU6Aq7ujYeeObnPfbKSSd3CtMNZzGh1WZP93RMf+WS43uy0LR6Cggy7N4
	 odm+QHARqz5zDR8dmdajG7EQ0LhvdhErX1EBvxkEebS7wMp7mDFSaRmoK6o+mLF86fGcY
	 tVgk6g3fjbHulNccB7O9NK0VGa8Nxrj0DkO/ng/Ixd6CqTjgsGsD+xyqSbydfmumHoUiz
	 ax7KEasfIXZhhsbqIS5SiXvgE+TrvbPAmMphTH33XiyeGWyW5yRc/hDV7JUEu/HzP3LU4
	 35cJqkIstCYVQNHwCBcIkqGhn9rs2Op7zDnUzfEDE1UyIBBRg/y0gIa5kKrQ5Yy+yag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C3UGGrlw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05AC7606A32D
	for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 10:24:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C3UGGrlw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8129E1F00936;
	Thu, 17 Dec 2026 10:24:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797503066;
	bh=e4Asr4Wt7i7ZM53L+hatWNTKyqH6IAKMia6fcrcA8W0=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=C3UGGrlwEVLeI4QhZAUWhTNZy8hea3K8i/3JXOl2yd+PZA0CjUHgkG/X0lF3BU8/P
	 2T7w9YJz/JFt+QUB5cs0veWhl4QNPZd/9DFvh2zkSBh6Rwmq7C5MjGF4slmsjHPy0o
	 1sWIwzYIGqZAhXWz/8UEoXuSpM66gAXBLpMVMoVk/QZYQgtqTDREWGzlxtci8hBeuw
	 ukwGroAKEgJJ1m4rsgS1ywgrIEW+GaJdv0IwxV49pT1kV9F7w9wT4Al8ol+J//81na
	 R5yB/jUvl+6MzThzgXM81C0grTsJBYBDnAJ22ZK4Ca+7YRB8BMbkqZRnDzubhc1o27
	 W6AgHZ2ZbFTJA==
Message-ID: <sashiko-outbox-275045@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net v2] xsk: use pinned UMEM pages for zero-copy Rx
 frags
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?QmrDtnJuIFTDtnBlbA==?= <bjorn@kernel.org>, bpf@vger.kernel.org
In-Reply-To: <20261216102400.1409776-1-bjorn@kernel.org>
References: <20261216102400.1409776-1-bjorn@kernel.org>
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
Date: Thu, 17 Dec 2026 10:24:26 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] xsk: hot-path pool->umem and umem->pgs[] chases in
  xp_check_rx_frag()
- [Low] xsk: data race on pool->umem->flags between NAPI Rx and
  xp_assign_dev()
--

commit 0fc9400d2f94a28d211c2d7dad54cb96006c01d6
Author: Maciej Fijalkowski <maciej.fijalkowski@intel.com>

xsk: use pinned UMEM pages for zero-copy Rx frags

This commit replaces virt_to_netmem() in xsk_buff_add_frag() with a lookup
in umem->pgs[], and checks that frag pages are lowmem and linearly
contiguous across page boundaries during fill-ring validation for
multi-buffer pools or on arrival for other pools.

> diff --git a/include/net/xdp_sock_drv.h b/include/net/xdp_sock_drv.h
> index 4026d6eaa72f1..ff7f96dcf875c 100644
> --- a/include/net/xdp_sock_drv.h
> +++ b/include/net/xdp_sock_drv.h
> @@ -157,22 +157,47 @@ static inline void xsk_buff_free(struct xdp_buff *x=
dp)
>  	xp_free(xskb);
>  }
> =20
> +static inline bool xsk_frag_mapped(struct xsk_buff_pool *pool, u64 addr)
> +{
> +	struct page **pgs =3D &pool->umem->pgs[addr >> PAGE_SHIFT];
> +
> +	if (PageHighMem(pgs[0]))
> +		return false;
> +	if (offset_in_page(addr) + pool->frame_len <=3D PAGE_SIZE)
> +		return true;
> +
> +	return !PageHighMem(pgs[1]) &&
> +	       page_address(pgs[0]) + PAGE_SIZE =3D=3D page_address(pgs[1]);
> +}
> +
>  static inline bool xsk_buff_add_frag(struct xdp_buff *head,
>  				     struct xdp_buff *xdp)
>  {
>  	struct xdp_buff_xsk *frag =3D container_of(xdp, struct xdp_buff_xsk, xd=
p);
> +	struct xsk_buff_pool *pool =3D frag->pool;
>  	const void *data =3D xdp->data;
> +	struct page *page;
> +	u64 addr;
> =20
>  	/* Duplicate fill ring entries map to the same xskb in aligned mode */
>  	if (unlikely(xdp =3D=3D head || !list_empty(&frag->list_node)))
>  		return false;
> =20
> -	if (!__xdp_buff_add_frag(head, virt_to_netmem(data),
> +	/* data points into the UMEM vmap(). Pools without multi-buffer skip
> +	 * the fill check, but still get oversized frames as chains.
> +	 */
> +	addr =3D data - pool->addrs;
> +	if (unlikely(!(pool->umem->flags & XDP_UMEM_SG_FLAG)) &&
> +	    !xsk_frag_mapped(pool, addr))
> +		return false;

[Severity: Low]
Can this unlocked read of pool->umem->flags race with xp_assign_dev() when a
second socket shares the UMEM?

CPU0 (NAPI Rx)                 CPU1 (XDP_SHARED_UMEM bind)
xsk_buff_add_frag()            xsk_bind()
  pool->umem->flags & ...        xp_assign_dev_shared()
    <-- data race                  xp_assign_dev()
                                     pool->umem->flags |=3D XDP_UMEM_SG_FLAG

xp_check_rx_frag() performs the same unlocked read on NAPI Rx, and
xp_assign_dev() also writes pool->umem->flags =3D umem_flags on its error
path.  Because the concurrent bind writes back the same byte value, this
only produces an unmarked data race and KCSAN splat rather than corruption,
but caching an immutable per-pool sg boolean on struct xsk_buff_pool (like
pool->unaligned) or using READ_ONCE()/WRITE_ONCE() would avoid it.

[ ... ]

> diff --git a/net/xdp/xsk_buff_pool.c b/net/xdp/xsk_buff_pool.c
> index a1951582e5f74..55793b1cd1abb 100644
> --- a/net/xdp/xsk_buff_pool.c
> +++ b/net/xdp/xsk_buff_pool.c
> @@ -557,6 +557,18 @@ static bool xp_addr_crosses_non_contig_pg(struct xsk=
_buff_pool *pool,
>  	return xp_desc_crosses_non_contig_pg(pool, addr, pool->chunk_size);
>  }
> =20
> +static bool xp_check_rx_frag(struct xsk_buff_pool *pool, u64 addr)
> +{
> +	addr +=3D xsk_pool_get_headroom(pool);
> +	if (!IS_ENABLED(CONFIG_HIGHMEM) &&
> +	    offset_in_page(addr) + pool->frame_len <=3D PAGE_SIZE)
> +		return true;
> +	if (!pool->dma_pages || !(pool->umem->flags & XDP_UMEM_SG_FLAG))
> +		return true;
> +
> +	return xsk_frag_mapped(pool, addr);
> +}
> +
>  static bool xp_check_unaligned(struct xsk_buff_pool *pool, u64 *addr)
>  {
>  	*addr =3D xp_unaligned_extract_addr(*addr);
> @@ -564,13 +576,15 @@ static bool xp_check_unaligned(struct xsk_buff_pool=
 *pool, u64 *addr)
>  	    *addr + pool->chunk_size > pool->addrs_cnt ||
>  	    xp_addr_crosses_non_contig_pg(pool, *addr))
>  		return false;
> -	return true;
> +	return xp_check_rx_frag(pool, *addr);
>  }
> =20
>  static bool xp_check_aligned(struct xsk_buff_pool *pool, u64 *addr)
>  {
>  	*addr =3D xp_aligned_extract_addr(pool, *addr);
> -	return *addr < pool->addrs_cnt;
> +	/* Aligned chunks never cross a page, so only highmem can fail. */
> +	return *addr < pool->addrs_cnt &&
> +	       (!IS_ENABLED(CONFIG_HIGHMEM) || xp_check_rx_frag(pool, *addr));
>  }

[Severity: Medium]
Does chasing pool->umem and umem->pgs[] in xp_check_rx_frag() regress
cache and dTLB locality on the fill-ring refill hot path?

xp_check_rx_frag() runs per fill-ring descriptor in xp_alloc_new_from_fq()
and __xp_alloc().  For every page-crossing descriptor in an unaligned
zero-copy pool (and every aligned descriptor under 32-bit CONFIG_HIGHMEM),
it now dereferences the control-path pool->umem pointer, and on
multi-buffer pools xsk_frag_mapped() indexes the shared kvzalloc array
umem->pgs[] (2 MiB for a 1 GiB UMEM).

Previously this path only touched the per-pool pool->dma_pages[] array,
which is already in the hot cacheline and immediately reused in
xp_get_xskb().  Indexing umem->pgs[] alongside it doubles the per-page
metadata cache and dTLB working set on NAPI Rx refill.

Because PageHighMem() and linear-map contiguity are immutable for the
lifetime of the DMA mapping, precomputing a separate flag bit in the unused
low bits of pool->dma_pages[] in xp_dma_map() (keeping
XSK_NEXT_PG_CONTIG_MASK DMA-only) and caching XDP_UMEM_SG_FLAG on struct
xsk_buff_pool would keep pool->umem and umem->pgs[] off the refill path.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216102400.1409=
776-1-bjorn@kernel.org?part=3D1
