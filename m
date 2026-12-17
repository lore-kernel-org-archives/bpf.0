Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797546296;
	b=I4MsoU8joB7FN3hg9OyJNkFB5t+N0eK4k4kSo6yjhoCK5vsi5I1oSt8REhrsUwbAxcBL
	 5ZzP1LeueX6zf7D3odlGbuxSAw45ffs2EbIwhoQiiGmBxUqjPOvVbe5jAIVBluHei2018
	 WsNQ/5SO9ztcFlINhbdA6H/3tqY1ij6BNpUVPAWFAnnCpJp00qjdTG/Sls93oQolbfFHk
	 prPIxrOchJ14LkzAf93ehDFHV8xsW/gvojczrP8XFBGBGsYq3mGrtSkvtF7uN2RXgzaRM
	 KKU6Y5qb3plXNeo5DFkM4cHOp3qBtQaiWZXP9+lk7WYfvBqBqscF/y2OgEPV0o56mfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797546296;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=nSNnn/IgCVaT2bbXTD3bDRpaLXiAnhT8q7NYndyYOpI=;
	b=TQJdUEZL47Byc6iM4Wp+nT+8JKeUdcS3CajnenebobHIymTjdFzT9IFwwOIosuAPvVGi
	 VssUaSLlyJ9rgitxLc+JAlQblUeLPnOLikB3kcUN2VPXobIrIHeOq/yo1TTqAKDYGAcMP
	 wIGaxM6Rk/Ek/zcKc7TcEWta46CZDREColIESxAZHrER7zs+UapJV6SduMi+iduEJaZzn
	 2NIxWF11RdiV5hWpblwNtjpVKY8+Q+nXrPfHZDgG+552ES/vf2AGHAOa+JZcSKSLL3tEh
	 RazLy+0meKxvrruAxigkpINssV266FOEeQ8+Azm5YmDbKQ9CSNPgk1ROWJqBXN4IGkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZJgg20JC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 515B4606A31D;
	Thu, 17 Dec 2026 22:24:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZJgg20JC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0B93E1F000DA;
	Thu, 17 Dec 2026 22:24:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797546295;
	bh=nSNnn/IgCVaT2bbXTD3bDRpaLXiAnhT8q7NYndyYOpI=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=ZJgg20JCzFplbe7tmaWMc0/3fdyUlNaMfnCm90s25k4WJq8yFz0Lu81ienOowRe80
	 TFROVrGXRyKeqgHpbLlbWyzPhxc2IXQFhVh6jXEZQXlmgpysDQmJN9Jjs5rxhYWTGh
	 r3vexw2xYm3iQv30Nwqs6WGgr9InhyHL3exElarpbi0w+8llKBbFCOGtFsu6Eehs5L
	 80+fnP7GuLLvoW5peFNwGhpc/GmLCitjolY8qSS1xAJjCUSsoy2iqGXzwJxrcK7r2y
	 o6xZPFNcjjSP3XIlDYbiieS3JPPrUF+bwCf/e8xMaPr8yTsbQcEbY0OxFp5Td3hqn8
	 UgqqF4dPl8lpQ==
Subject: Re: [PATCH net v2] xsk: use pinned UMEM pages for zero-copy Rx frags
From: netdev-bot+sashiko@kernel.org
To: bjorn@kernel.org
Cc: magnus.karlsson@intel.com, maciej.fijalkowski@intel.com,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 willemb@google.com, ast@kernel.org, daniel@iogearbox.net, hawk@kernel.org,
 john.fastabend@gmail.com, aleksander.lobakin@intel.com,
 netdev@vger.kernel.org, bpf@vger.kernel.org, sdf@fomichev.me,
 horms@kernel.org
Date: Thu, 17 Dec 2026 22:24:54 +0000
Message-ID: <179754629455.3147.9179560257079764002@kernel.org>
In-Reply-To: <20261216102400.1409776-1-bjorn@kernel.org>
References: <20261216102400.1409776-1-bjorn@kernel.org>
X-sashiko-severity: Medium
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Thank you for your contribution! Sashiko AI review found 2 potential
issue(s) to consider.

Critical: 0 · High: 0 (1) · Medium: 2 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The Fixes: tag understates which kernels have the bug.
- [Medium] With CONFIG_HIGHMEM, the new fill-time check rejects every
  fill-ring entry of a zero-copy multi-buffer pool whose UMEM page is…

Pre-existing issues:
- [High] This problem wasn't introduced by this patch, but mlx5 has the
  same kind of virt_to_page()-on-UMEM-vmap crash, and this fix does not…

--

xsk: use pinned UMEM pages for zero-copy Rx frags

xsk_buff_add_frag() now looks up the pinned UMEM page in umem->pgs[]
instead of passing a vmap() address to virt_to_netmem(). A new helper,
xsk_frag_mapped(), requires lowmem pages and adjacent linear addresses
for a frag that spans two pages. Multi-buffer zero-copy pools run this
check during fill ring validation, and other pools run it when each frag
is added.

> Fixes: 51205f841a49 ("xsk: make xsk_buff_add_frag() really add the frag via __xdp_buff_add_frag()")

[Severity: Medium]
Does this Fixes: tag point at the commit that introduced the problem?

51205f841a49 (v6.14) moved existing driver code into the common helper.
Before it, ice_add_xsk_frag() in drivers/net/ethernet/intel/ice/ice_xsk.c
and i40e_add_xsk_frag() in drivers/net/ethernet/intel/i40e/i40e_xsk.c
already did:

	__skb_fill_page_desc_noacc(sinfo, sinfo->nr_frags++,
				   virt_to_page(xdp->data_hard_start),
				   XDP_PACKET_HEADROOM, size);

Those helpers came in v6.6 with 1bbc04de607b ("ice: xsk: add RX
multi-buffer support") and 1c9ba9c14658 ("i40e: xsk: add RX multi-buffer
support"). At that point xdp_umem_addr_map() already set up umem->addrs
with vmap(), so xdp->data_hard_start was a vmap() address then as well.

With only this tag, stable tooling would skip 6.6.y and 6.12.y. Both seem
to have the same CONFIG_DEBUG_VIRTUAL BUG on E810/X710, and the same wrong
frag page on other architectures.

Could Fixes: tags for the two driver commits be added? Alternatively,
could the commit message say that older trees need a separate fix in the
drivers?

> diff --git a/include/net/xdp_sock_drv.h b/include/net/xdp_sock_drv.h
> index 4026d6eaa72f1..ff7f96dcf875c 100644
> --- a/include/net/xdp_sock_drv.h
> +++ b/include/net/xdp_sock_drv.h
> @@ -157,22 +157,47 @@ static inline void xsk_buff_free(struct xdp_buff *xdp)

[ ... ]

>  static inline bool xsk_buff_add_frag(struct xdp_buff *head,
>  				     struct xdp_buff *xdp)
>  {

[ ... ]

> -	if (!__xdp_buff_add_frag(head, virt_to_netmem(data),
> +	/* data points into the UMEM vmap(). Pools without multi-buffer skip
> +	 * the fill check, but still get oversized frames as chains.
> +	 */
> +	addr = data - pool->addrs;
> +	if (unlikely(!(pool->umem->flags & XDP_UMEM_SG_FLAG)) &&
> +	    !xsk_frag_mapped(pool, addr))
> +		return false;
> +
> +	page = pool->umem->pgs[addr >> PAGE_SHIFT];
> +	if (!__xdp_buff_add_frag(head, page_to_netmem(page),
>  				 offset_in_page(data), xdp->data_end - data,
>  				 xdp->frame_sz, false))
>  		return false;

[Severity: High]
This is a pre-existing issue and was not introduced by this patch. mlx5
also calls virt_to_page() on a UMEM vmap() address, and this patch does
not change that code:

drivers/net/ethernet/mellanox/mlx5/core/en/xdp.c:mlx5e_xmit_xdp_buff() {
	struct page *page = virt_to_page(xdp->data);
	...
	if (xdp->rxq->mem.type == MEM_TYPE_XSK_BUFF_POOL) {
		/* The xdp_buff was in the UMEM and was copied into a newly
	...
}

The virt_to_page() call runs before the MEM_TYPE_XSK_BUFF_POOL branch, and
that branch never uses page. On an AF_XDP zero-copy queue, XDP_TX goes
through:

mlx5e_xsk_skb_from_cqe_linear() / mlx5e_xsk_skb_from_cqe_mpwrq_linear()
  mlx5e_xdp_handle()
    mlx5e_xmit_xdp_buff()
      virt_to_page(xdp->data)

With CONFIG_DEBUG_VIRTUAL on x86-64, could this hit the same
VIRTUAL_BUG_ON in __phys_addr() from NAPI context that the commit message
shows?

Could the virt_to_page() be moved into the non-XSK path?

> diff --git a/net/xdp/xsk_buff_pool.c b/net/xdp/xsk_buff_pool.c
> index a1951582e5f74..55793b1cd1abb 100644
> --- a/net/xdp/xsk_buff_pool.c
> +++ b/net/xdp/xsk_buff_pool.c
> @@ -557,6 +557,18 @@ static bool xp_addr_crosses_non_contig_pg(struct xsk_buff_pool *pool,
>  	return xp_desc_crosses_non_contig_pg(pool, addr, pool->chunk_size);
>  }
>  
> +static bool xp_check_rx_frag(struct xsk_buff_pool *pool, u64 addr)
> +{
> +	addr += xsk_pool_get_headroom(pool);
> +	if (!IS_ENABLED(CONFIG_HIGHMEM) &&
> +	    offset_in_page(addr) + pool->frame_len <= PAGE_SIZE)
> +		return true;
> +	if (!pool->dma_pages || !(pool->umem->flags & XDP_UMEM_SG_FLAG))
> +		return true;
> +
> +	return xsk_frag_mapped(pool, addr);
> +}
> +

[ ... ]

> @@ -564,13 +576,15 @@ static bool xp_check_unaligned(struct xsk_buff_pool *pool, u64 *addr)

[ ... ]

>  static bool xp_check_aligned(struct xsk_buff_pool *pool, u64 *addr)
>  {
>  	*addr = xp_aligned_extract_addr(pool, *addr);
> -	return *addr < pool->addrs_cnt;
> +	/* Aligned chunks never cross a page, so only highmem can fail. */
> +	return *addr < pool->addrs_cnt &&
> +	       (!IS_ENABLED(CONFIG_HIGHMEM) || xp_check_rx_frag(pool, *addr));
>  }

[Severity: Medium]
With CONFIG_HIGHMEM, will this reject every fill entry whose UMEM page is
in highmem in a zero-copy multi-buffer pool? That would include buffers
that only ever carry single-buffer frames.

Under HIGHMEM, xp_check_rx_frag() skips its first early return. If
pool->dma_pages and XDP_UMEM_SG_FLAG are both set, it calls
xsk_frag_mapped(), and that returns false on PageHighMem(pgs[0]).

The rejected entry is consumed and never returned to userspace:

__xp_alloc():
	if (!ok) {
		pool->fq->invalid_descs++;
		xskq_cons_release(pool->fq);
		continue;
	}

xp_alloc_new_from_fq():
	if (unlikely(!ok)) {
		pool->fq->invalid_descs++;
		nb_entries--;
		continue;
	}
	...
	xskq_cons_release_n(pool->fq, max);

UMEM is pinned user memory, normally allocated with GFP_HIGHUSER_MOVABLE.
On a 32-bit HIGHMEM system, most of those pages may be in ZONE_HIGHMEM.
i40e can be built for 32-bit and sets xdp_zc_max_segs.

In that setup, would the pool drain and stop receiving entirely? That
would also break single-buffer traffic, which worked before this patch.

The commit message says "On 32-bit HIGHMEM, such a pool can run out of
buffers". This looks closer to nearly certain exhaustion. The application
also has no way to tell which addresses were dropped.

Would a lazy check in xsk_buff_add_frag() avoid silently losing UMEM
frames? This patch already does that for non-SG pools. Rejecting the
bind up front would be another option.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261216102400.1409776-1-bjorn%40kernel.org
