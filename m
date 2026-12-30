Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798632642;
	b=Nv7PeQgzWz1EK6iYop4VJYJTM9TSYidATuZPuriYpb4jNnwq6mGUngSfFLrO80ZjGJYH
	 2ZWhRifRHxaaz73WVyyihqxHsralgul7dy/gRvg551BkW4MtnmmMKxn2yhh3N/vtJTuCG
	 Me+yq8QXMSMyl409gNBBpXUb0OIsG0wbD5ucjCDeP4xqYliqSproxyqnSqtIoulse2ZJ0
	 AvyrHvDJ85jBKCGX0xHlZ0LnsLMaEJsuuw0QnikS1kl53sCClP4AXjrAGhrvT86b2FXOD
	 4iSJClscmgskItU/Y7SWX2IMF7CurW81lHmWXI4RExxWA+uUHRfHXmb53XG7XtGjh4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798632642;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=1YhJVbBixIu/CHlwuD5khNUlyaR0NT/ld35JK5pfSFQ=;
	b=O8WIQROobrFn+e1i0KGUy57eK64aaUvzzezMxsqRcbhR9PvNAAvZ/cvTlJUqUMAw9bKU
	 aHd2EzZRmeJ43wdiQs1N2cdRmcF0vK+2U9pNA+K/wWRG5vGGhM8ZJpiSpBBIJ6tnphHxb
	 t8UTOzyKEMqeqzLUSPWRMsJY2Bj6XtlL39ufK8/7kQF0JJ5VZuC7uvAFE8QZH132MvilM
	 XvAY30iChI3VWQUg6O8lEOCeZREu4aTKAg09I0pzAXZ++COrpWkEYjeVsLO7epfVuLssu
	 MaHTF8uSPENY+GJAe+ssRMQsONBLeWc3AiyoWHEPevQ1qPIP8BQXCrsG+9zgbak2c/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hHNysqLU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4AEB606A6A7;
	Wed, 30 Dec 2026 12:10:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hHNysqLU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5C29B1F000D9;
	Wed, 30 Dec 2026 12:10:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798632642;
	bh=1YhJVbBixIu/CHlwuD5khNUlyaR0NT/ld35JK5pfSFQ=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=hHNysqLUk4gASUkIfKvy4H30B4QNlhLEu9Bq/xl5fdz4laORtTNrED/kTdOw/t+Ki
	 /G9A+wo6o0JugsP59Cb/bBdi5pgoB2B3VDYNXAbvVSUVAQejVzuA/5A+XjBmMmYukq
	 0G8Z7Qlt+9J9QAGcDaXngmR3bPbhdcIKYee6uKivAAQ15I9IkBebKS+JeehufOgjk3
	 XQ8goW1Qtrkb1baf0DbB0gXcLlgDZuOP2rvN4x/yu/CFINq7Xc8199Kt0lGEImpYC0
	 RgZTia2Mv8TYK4r4ihwXOEBZZTQHP3D/ZDA1bpSg8gTHMZkWqN4aQ/YY2Y2ppmr5bV
	 dzBF6uHXU3jdw==
Subject: Re: [PATCH v2 3/3] xdp: do not release the ZC buffer when a frame
 redirect fails
From: netdev-bot+sashiko@kernel.org
To: l1za0.sec@gmail.com
Cc: joshwash@google.com, hramamurthy@google.com, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 ast@kernel.org, daniel@iogearbox.net, hawk@kernel.org,
 john.fastabend@gmail.com, sdf@fomichev.me, martin.lau@linux.dev,
 andrii@kernel.org, eddyz87@gmail.com, memxor@gmail.com, song@kernel.org,
 yonghong.song@linux.dev, jolsa@kernel.org, emil@etsalapatis.com,
 ihor.solodrai@linux.dev, jordanrhee@google.com, nktgrg@google.com,
 maolson@google.com, eddiephillips@google.com, kees@kernel.org,
 jeroendb@google.com, pkaligineedi@google.com, willemb@google.com,
 liuhangbin@gmail.com, toke@redhat.com, horms@kernel.org,
 netdev@vger.kernel.org, bpf@vger.kernel.org, linux-kernel@vger.kernel.org
Date: Wed, 30 Dec 2026 12:10:39 +0000
Message-ID: <179863263991.2435140.13159360037789311592@kernel.org>
In-Reply-To: <20261228080926.1415359-4-l1za0.sec@gmail.com>
References: <20261228080926.1415359-4-l1za0.sec@gmail.com>
X-sashiko-severity: High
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue(s) to consider.

Critical: 0 (1) · High: 1 (2) · Medium: 0 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

New issues:
- [High] This patch makes octeontx2 leak an XSK buffer on every failed
  devmap, cpumap or map-less redirect of a zero-copy buffer.

Pre-existing issues:
- [Critical] This problem wasn't introduced by this patch, but a failed
  xdp_do_redirect() on an octeontx2 zero-copy queue corrupts memory…
- [High] This problem wasn't introduced by this patch, but the same leak
  remains in the zero-copy XDP_TX error paths of i40e, ixgbe, igc, igb,…
- [High] This problem wasn't introduced by this patch, but
  __xdp_convert_zc_to_xdp_frame() ignores the fragments of a multi-…

--

xdp: do not release the ZC buffer when a frame redirect fails

This commit changes xdp_do_redirect() so that a zero-copy buffer is copied
into a new frame without releasing the original XSK buffer first. The XSK
buffer is released only after a successful redirect, and the copy is released
if the redirect fails. xdp_convert_zc_to_xdp_frame() keeps releasing the
buffer for its XDP_TX users.

> diff --git a/net/core/filter.c b/net/core/filter.c
> index 4e1e1b71049cd..7520eb34e5c8a 100644
> --- a/net/core/filter.c
> +++ b/net/core/filter.c
> @@ -4784,12 +4784,31 @@ int xdp_do_redirect(struct net_device *dev, struct xdp_buff *xdp,

[ ... ]

> +	zc = xdp->rxq->mem.type == MEM_TYPE_XSK_BUFF_POOL;
> +	if (unlikely(zc))
> +		xdpf = __xdp_convert_zc_to_xdp_frame(xdp, false);
> +	else
> +		xdpf = xdp_convert_buff_to_frame(xdp);
> +	err = __xdp_do_redirect_frame(ri, dev, xdpf, xdp_prog);
> +	if (unlikely(zc)) {
> +		/*
> +		 * On error, the XSK buffer is still owned and freed by the
> +		 * driver, only its copy has to be released here.
> +		 */
> +		if (!err)
> +			xsk_buff_free(xdp);
> +		else if (xdpf)
> +			xdp_return_frame(xdpf);

[Severity: High]
Is the XSK buffer really freed by the driver on error for octeontx2?

otx2 registers its zero-copy rxq as MEM_TYPE_XSK_BUFF_POOL, so it takes the
new zc branch in xdp_do_redirect(). When a devmap, cpumap or map-less
redirect fails, for example with -EOPNOTSUPP or -ENETDOWN, the driver returns
false without calling xsk_buff_free():

drivers/net/ethernet/marvell/octeontx2/nic/otx2_txrx.c:
otx2_xdp_rcv_pkt_handler() {
	...
	case XDP_REDIRECT:
		cq->pool_ptrs++;
		if (xsk_buff) {
			err = xdp_do_redirect(pfvf->netdev, xsk_buff, prog);
			if (!err) {
				*need_xdp_flush = true;
				return true;
			}
			return false;
		}
	...
}

The only caller, otx2_rcv_pkt_handler(), treats false as not consumed and
goes on to build an skb, so it does not release the XSK buffer either.

The buffer was already popped from pool->xdp[], and the refill in
otx2_xsk_pool_alloc_buf() then overwrites that slot:

	pool->xdp[pool->xdp_top++] = xdp;

Before this patch, the conversion inside xdp_do_redirect() released the
buffer once on this path. Does each failed redirect now leak one XSK buffer
until the pool is drained and RX refill stops?

Could the otx2 redirect error path call xsk_buff_free(xsk_buff) and return
true, either in this patch or in a prerequisite patch?

[Severity: Critical]
This is a pre-existing issue, but can the same otx2 error path also drop a
page reference it never took, and write past the end of pool->xdp[]?

When xdp_do_redirect() fails for xsk_buff and otx2_xdp_rcv_pkt_handler()
returns false, otx2_rcv_pkt_handler() continues into the regular skb path.
otx2_skb_add_frag() then attaches the AF_XDP UMEM page to the skb without a
get_page():

	page = virt_to_page(va);
	if (likely(skb_shinfo(skb)->nr_frags < MAX_SKB_FRAGS)) {
		skb_add_rx_frag(skb, skb_shinfo(skb)->nr_frags, page,
				va - page_address(page) + off,
				len - off, pfvf->rbsize);

The UMEM page is not a page_pool page, so napi_pp_put_page() returns false
when the skb is freed, and skb_netmem_unref() falls through to
netmem_dec_ref().

Can that let the page be freed while it is still mapped in userspace?

The refill counter is also incremented twice for one popped buffer, first in
the XDP_REDIRECT case shown above and then in otx2_rcv_pkt_handler():

			if (otx2_skb_add_frag(pfvf, skb, *seg_addr,
					      seg_size[seg], parse, cq->cq_idx))
				cq->pool_ptrs++;

pool->xdp[] is allocated with exactly numptrs entries, and the initial fill
uses all of them. If the XSK pool has spare buffers, can a complete refill
after a failed redirect make otx2_xsk_pool_alloc_buf() store to
pool->xdp[numptrs] or beyond?

The stack would also be parsing packet data that the AF_XDP application can
modify concurrently.

Freeing the XSK buffer and returning true when the redirect fails would
address both this and the XSK buffer leak described above.

> +	}
> +
> +	return err;
>  }
>  EXPORT_SYMBOL_GPL(xdp_do_redirect);
>  
> diff --git a/net/core/xdp.c b/net/core/xdp.c
> index 1d679e8fd6493..0466b1d62231e 100644
> --- a/net/core/xdp.c
> +++ b/net/core/xdp.c
> @@ -573,7 +573,8 @@ void xdp_attachment_setup(struct xdp_attachment_info *info,
>  }
>  EXPORT_SYMBOL_GPL(xdp_attachment_setup);
>  
> -struct xdp_frame *xdp_convert_zc_to_xdp_frame(struct xdp_buff *xdp)
> +struct xdp_frame *
> +__xdp_convert_zc_to_xdp_frame(struct xdp_buff *xdp, bool release)
>  {
>  	unsigned int metasize, totsize;
>  	void *addr, *data_to_copy;

[Severity: High]
This isn't a bug introduced by this patch, but what happens to the fragments
of a multi-buffer zero-copy xdp_buff in __xdp_convert_zc_to_xdp_frame()?

The size calculation, the page-fit check and the memcpy() cover only the
linear head, and the memset() leaves xdpf->flags at zero:

	totsize = xdp->data_end - xdp->data + metasize;

	if (sizeof(*xdpf) + totsize > SKB_WITH_OVERHEAD(PAGE_SIZE))
		return NULL;
	...
	memset(xdpf, 0, sizeof(*xdpf));

i40e_clean_rx_irq_zc() and ice_clean_rx_irq_zc() build multi-buffer packets
with xsk_buff_add_frag() and pass the head to the XDP program. If the program
redirects such a packet to a devmap, cpumap or ifindex target:

xdp_do_redirect()
  __xdp_convert_zc_to_xdp_frame()   copies only the head buffer
  __xdp_do_redirect_frame()         sees a frame without the frags flag
  xsk_buff_free()                   releases the head and all fragments

Since xdp_frame_has_frags() is false for the copy, the
NETDEV_XDP_ACT_NDO_XMIT_SG check in __xdp_enqueue() passes, and
cpu_map_enqueue() accepts the frame as well.

Is the packet then forwarded truncated to its first buffer while
xdp_do_redirect() returns 0?

The kernel-doc added below for xdp_convert_zc_to_xdp_frame() describes
copying the buffer, or returning NULL if the data does not fit into a page,
and does not mention that fragments are dropped.

Could the conversion either copy the fragments, as xdp_build_skb_from_zc()
does, or return NULL when xdp_buff_has_frags() is true? With the new
ownership rule, NULL would give -EOVERFLOW, and drivers that free the buffer
on error would drop the packet cleanly.

[ ... ]

> @@ -607,9 +608,23 @@ struct xdp_frame *xdp_convert_zc_to_xdp_frame(struct xdp_buff *xdp)
>  	xdpf->frame_sz = PAGE_SIZE;
>  	xdpf->mem_type = MEM_TYPE_PAGE_ORDER0;
>  
> -	xsk_buff_free(xdp);
> +	if (release)
> +		xsk_buff_free(xdp);
> +
>  	return xdpf;
>  }
> +
> +/**
> + * xdp_convert_zc_to_xdp_frame - copy an XSk buffer into a new &xdp_frame
> + * @xdp: XSk buffer to copy, freed if the copy succeeds
> + *
> + * Return: new %MEM_TYPE_PAGE_ORDER0 frame, or %NULL if the data does not
> + * fit into a page or the allocation fails.
> + */
> +struct xdp_frame *xdp_convert_zc_to_xdp_frame(struct xdp_buff *xdp)
> +{
> +	return __xdp_convert_zc_to_xdp_frame(xdp, true);

[Severity: High]
This is a pre-existing issue, but do the XDP_TX users of
xdp_convert_zc_to_xdp_frame() leak the copied page in the same way when the
transmit fails?

The XSK buffer is released here as soon as the copy succeeds, before the
driver knows whether the frame was queued. In i40e, for example, a full XDP
TX ring gives:

i40e_xmit_xdp_tx_ring()
  xdp_convert_buff_to_frame()     copies, releases the XSK buffer
  i40e_xmit_xdp_ring()            returns I40E_XDP_CONSUMED, xdpf not freed

i40e_handle_xdp_result_zc()
  xsk_buff_free(xdp_buff)         releases the XSK buffer again

The only pointer to the copied page is lost at that point. Similar zero-copy
error paths appear in:

  ixgbe:      ixgbe_run_xdp_zc(), when ixgbe_xmit_xdp_ring() finds too few
              descriptors
  igc:        igc_xdp_xmit_back(), when igc_xdp_init_tx_descriptor() fails
  igb:        igb_xdp_xmit_back(), on a full ring or when tx_ring is NULL
  tsnep:      tsnep_xdp_xmit_back(), on a full ring
  icssg:      emac_run_xdp(), when emac_xmit_xdp_frame() has no descriptor
  virtio_net: virtnet_xdp_handler(), only when virtnet_xdp_xmit() returns a
              negative error

The second xsk_buff_free() looks harmless in these loops today, because
nothing is allocated between the two releases and xp_free() ignores a buffer
that is already on the free list. The page leak remains.

The commit message says the releasing behaviour is kept "for its XDP_TX
users". Could it also mention that these users have the same defect?

The earlier commit "gve: free converted XDP frame when DQO XDP_TX fails" in
this series fixes this leak for gve.

Could the other drivers return the copied frame on failure and skip the
second release, as stmmac_xdp_xmit_back() and mlx5e_xmit_xdp_buff() already
do? A non-releasing conversion would be another option, but
__xdp_convert_zc_to_xdp_frame() is not exported to modules.

> +}
>  EXPORT_SYMBOL_GPL(xdp_convert_zc_to_xdp_frame);

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261228080926.1415359-1-l1za0.sec%40gmail.com
