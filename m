Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798632640;
	b=SiXpe6b9ZFaUJoPuKg1ztOhS2hJRVtg8ym8rxnjGnmBWLaT5YGW9g7OziBX63f/pnQKE
	 X+/7auwhyPsxjcfC59RcjA8Tg85bFrE3SfGinTpf53i3l8RTmekbLCnGpXPB1G197cEwB
	 swQ3fUr1b9iQy5BLrTTo4MGvLcNPRWunv3VShRZicD3NXuimDJq/ER6esIZnO4I0xyKBW
	 +wouwgpts+fuHLUG/JWjGQWjYg6gVND7hzUeyZ1ORO2QkcB2mmmZ9gvfdxyrWSdgcfVGI
	 c0XszfE+ON8EE+TsgmRfByUPkw2OC94NqZC/UmsLcJ+LoPG0Z7pwEwmhwmbMtDrC/hA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798632640;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=X7TSTLsfvAmd72HuRMjH0/sgjNQTKK++CLvUx/KBSxw=;
	b=H1CuzWxuxAmKxTtEeB5h5dEhb0+5BlLWi3ryLXSLYXSToo3XqNV/OXEK9gqbM6l788EW
	 r4I+YU30LeDVLQxNuwv97fMsLpCYOI1oyaqiRCzttjGwpJoIQ77bWHIibngBe7wkeQ05n
	 siRqdm46Hx+9A5kqSC90zbpeloNihmxuZDycuoHmtz6KXr/CZ0xGezTH8xVwFe7wVTB8R
	 WvhE9yLGYL9Sda75LfE83Z2Aj1z8DlPS5nSJoJBS+esW3TYObguF6hjiDR36rsCIYcCli
	 CQSTzDGdrf+Rffzi29FAyt+yuH2G7PYg0Hv9EEHhhYDyw/uJ+dhhVmytl2LjXhD+Nig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KhJfFV0M;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29B07606A335;
	Wed, 30 Dec 2026 12:10:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KhJfFV0M
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F2D4A1F000DD;
	Wed, 30 Dec 2026 12:10:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798632639;
	bh=X7TSTLsfvAmd72HuRMjH0/sgjNQTKK++CLvUx/KBSxw=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=KhJfFV0Mmw8DiNg3hITOds/cxmh0bh6Rsf3HmeWndgobOFnA/Q5MbTVGSnlB1o6P+
	 8P9Qr36TabxUXy/1MChJmB9Y1J8WiMq3gFDWC717uUHSY91WbScYTpLP+RnGO+9thR
	 GqDVOO06m1q2wYvGARATf2ua8C0VXF2J8eRM0oektyP0I8ZovG2pwie89kVA65JMiS
	 vvWEuf+YxC3kSGWdgLMj4bP48tMZ6STuHVMwaMaGaJ63KzmIhcdGTNsAxDcGGPTooL
	 jqOm+1KAK0/gXlB+Ya/qf1RGn7N4K5TwYiAWshOu+7gRaGCJwJvpwc0lOs6gLEwLj4
	 VJ5krCaWN071Q==
Subject:
 Re: [PATCH v2 2/3] gve: free converted XDP frame when DQO XDP_TX fails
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
Date: Wed, 30 Dec 2026 12:10:37 +0000
Message-ID: <179863263757.2435140.18297633374206606669@kernel.org>
In-Reply-To: <20261228080926.1415359-3-l1za0.sec@gmail.com>
References: <20261228080926.1415359-3-l1za0.sec@gmail.com>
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

Critical: 0 · High: 1 (5) · Medium: 0 (3) · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

New issues:
- [High] The new error path in gve_xdp_tx_dqo() decides who owns the
  frame by reading rx->xsk_pool after the transmit attempt.

Pre-existing issues:
- [High] This problem wasn't introduced by this patch, but ixgbe's zero-
  copy XDP_TX path has the same leak that this patch fixes in gve.
- [High] This problem wasn't introduced by this patch, but enabling an
  XSK pool on a running DQO RDA queue causes type confusion for…
- [High] This problem wasn't introduced by this patch, but
  gve_tx_clean_pending_packets() frees every outstanding pending packet…
- [High] This problem wasn't introduced by this patch, but disabling an
  XSK pool leaves the live queue with the wrong memory model.
- [High] This problem wasn't introduced by this patch, but the DQO miss-
  completion path treats every pending packet as an skb.
- [Medium] This problem wasn't introduced by this patch, but enabling an
  XSK pool on a running DQO RDA queue leaks that queue's old page_pool.
- [Medium] This problem wasn't introduced by this patch, but
  gve_xdp_tx_flush_dqo() reads tx->dqo_tx.tail and writes the TX…
- [Medium] This problem wasn't introduced by this patch, but writers of
  tx->statss are not serialized.

--

gve: free converted XDP frame when DQO XDP_TX fails

On a zero-copy DQO queue, xdp_convert_buff_to_frame() copies the packet into
a new page and releases the original XSK buffer, so the copy leaks when
gve_xdp_xmit_one_dqo() fails. This patch calls xdp_return_frame() on the
converted frame in gve_xdp_tx_dqo() when the transmit fails and rx->xsk_pool
is set.

> diff --git a/drivers/net/ethernet/google/gve/gve_rx_dqo.c b/drivers/net/ethernet/google/gve/gve_rx_dqo.c
> index 349b42d60fc2d..b566a2e7220f3 100644
> --- a/drivers/net/ethernet/google/gve/gve_rx_dqo.c
> +++ b/drivers/net/ethernet/google/gve/gve_rx_dqo.c
> @@ -669,6 +669,9 @@ static int gve_xdp_tx_dqo(struct gve_priv *priv, struct gve_rx_ring *rx,
>  	err = gve_xdp_xmit_one_dqo(priv, tx, xdpf);
>  	spin_unlock(&tx->dqo_tx.xdp_lock);
>  
> +	if (unlikely(err) && rx->xsk_pool)
> +		xdp_return_frame(xdpf);
> +

[Severity: High]
Can this release a page_pool page twice if an XSK pool is being enabled on
the queue at the same time?

The check in gve_xdp_tx_dqo() reads rx->xsk_pool after the transmit attempt,
but frame ownership was decided earlier, when xdp_convert_buff_to_frame() in
include/net/xdp.h tested a different field:

	if (xdp->rxq->mem.type == MEM_TYPE_XSK_BUFF_POOL)
		return xdp_convert_zc_to_xdp_frame(xdp);

In drivers/net/ethernet/google/gve/gve_main.c, gve_xsk_pool_enable() calls
gve_reg_xsk_pool() on the running ring, before gve_configure_rings_xdp()
stops NAPI. That seems to allow:

CPU0 (RX NAPI)                      CPU1 (AF_XDP bind)
gve_xdp_tx_dqo()
  xdp_convert_buff_to_frame()
    mem.type is MEM_TYPE_PAGE_POOL
  spin_lock(&tx->dqo_tx.xdp_lock)
                                    gve_xsk_pool_enable()
                                      gve_reg_xsk_pool()
                                        rx->xsk_pool = pool;
  gve_xdp_xmit_one_dqo()
    returns -EBUSY
  rx->xsk_pool is now set
    xdp_return_frame(xdpf)
gve_xdp_done_dqo()
  goto err
    gve_free_buffer(rx, buf_state)

Here the frame lives inside the RX buffer, so both calls release the same
page.

page_pool_unref_netmem() returns 0 without decrementing when pp_ref_count is
already 1, so both puts look like the last one. Could the page then be
recycled twice and handed to two RX buffers? Before this patch, the same
interleaving released the buffer once.

There is also a smaller reverse case. If gve_configure_rings_xdp() fails,
gve_unreg_xsk_pool() clears rx->xsk_pool on the live ring, and a copied frame
in flight at that moment would still leak.

Would it be safer to test state that belongs to the frame, for example
xdpf->mem_type == MEM_TYPE_PAGE_ORDER0, or to do the free only for the XSK
caller, gve_xsk_done_dqo()?

>  	return err;
>  }

[Severity: High]
This is a pre-existing issue, but can enabling an XSK pool on a running DQO
RDA queue make xsk_buff_free() operate on an on-stack xdp_buff?

gve_xsk_pool_enable() in gve_main.c switches rx->xdp_rxq.mem.type to
MEM_TYPE_XSK_BUFF_POOL while NAPI is still running. For page_pool buffers
still in the ring, gve_rx_dqo() uses a stack object that points at the same
rxq:

	struct gve_xdp_buff gve_xdp;
	...
	xdp_init_buff(&gve_xdp.xdp, buf_state->page_info.buf_size,
		      &rx->xdp_rxq);

With an XDP_TX verdict in that window, the call chain would be:

gve_xdp_tx_dqo()
  xdp_convert_buff_to_frame()
    xdp_convert_zc_to_xdp_frame()
      xsk_buff_free(xdp)

xsk_buff_free() uses container_of() to get a struct xdp_buff_xsk, whose pool
and list_node members lie past the end of struct gve_xdp_buff. The NULL-frame
cleanup in gve_xdp_tx_dqo() can reach the same call once rx->xsk_pool is set.

Does xp_free() in net/xdp/xsk_buff_pool.c then read list_node out of bounds
on the stack, and write through a bogus pool pointer if that stale word looks
like an empty list?

On success, gve_reuse_buffer() also drops the driver's reference while the
transmitted frame is only a copy. Is the original page_pool page lost there?

Should NAPI or the queue be stopped before the memory model changes?

[Severity: High]
This isn't a bug introduced by this patch, but does gve_xsk_pool_disable() in
gve_main.c leave the live queue with the wrong memory model?

It restarts the rings first, which registers a new MEM_TYPE_PAGE_POOL model
through gve_reg_xdp_info(), and only then unregisters the pool:

	err = gve_configure_rings_xdp(priv, priv->rx_cfg.num_queues);
	...
	gve_unreg_xsk_pool(priv, qid);

gve_unreg_xsk_pool() removes whichever model is currently installed:

	if (xdp_rxq_info_is_reg(&rx->xdp_rxq))
		xdp_rxq_info_unreg_mem_model(&rx->xdp_rxq);

After that, mem.type is 0, which is MEM_TYPE_PAGE_SHARED, while the queue
keeps running on page_pool buffers.

If an AF_XDP zero-copy socket is closed while the XDP program stays attached,
would completed XDP_TX and XDP_REDIRECT frames then be freed with
page_frag_free() in __xdp_return() instead of going back to the page_pool?

XDP_PASS skbs would also miss skb_mark_for_recycle() in
xdp_build_skb_from_buff(), since that is conditional on MEM_TYPE_PAGE_POOL.

[Severity: Medium]
This is a pre-existing issue, but does enabling an XSK pool on a running DQO
RDA queue leak that queue's old page_pool?

gve_reg_xsk_pool() in gve_main.c registers the XSK model over the live
MEM_TYPE_PAGE_POOL registration without unregistering it first:

	err = xdp_rxq_info_reg_mem_model(&rx->xdp_rxq,
					 MEM_TYPE_XSK_BUFF_POOL, pool);

This overwrites mem->type and mem->id. When gve_close() later unregisters the
model, xdp_unreg_mem_model() in net/core/xdp.c calls page_pool_destroy() only
for MEM_TYPE_PAGE_POOL, so the user_cnt reference taken by
page_pool_use_xdp_mem() is not dropped.

The page_pool_destroy() call from gve_rx_free_ring_dqo() would then only take
user_cnt from 2 to 1. Do the pool, its cached pages and its xdp_mem_allocator
entry stay allocated after each such bind?

[Severity: High]
This isn't a bug introduced by this patch, but can ring teardown free an
in-flight xdp_frame as an skb?

gve_xdp_xmit_one_dqo() stores the frame in pkt->xdpf, which shares a union
with skb in struct gve_tx_pending_packet_dqo (gve.h):

	union {
		struct sk_buff *skb;
		struct xdp_frame *xdpf;
	};

gve_tx_clean_pending_packets() in gve_tx_dqo.c does not look at the packet
type:

	if (cur_state->skb) {
		dev_consume_skb_any(cur_state->skb);
		cur_state->skb = NULL;
	}

gve_tx_stop_ring_dqo() drains only the completions the device has already
written before calling this. If an XDP frame is still outstanding, for
example in gve_reset() after a TX hang, is the xdp_frame passed to
dev_consume_skb_any() and never returned with xdp_return_frame()?

The normal completion path, gve_handle_packet_completion(), does switch on
the type.

[Severity: High]
This is a pre-existing issue, but what happens if the device reports a miss
completion for an XDP or XSK packet?

gve_handle_miss_completion() in gve_tx_dqo.c checks the packet state but not
pending_packet->type before doing:

	*bytes += pending_packet->skb->len;

For packets posted by gve_xsk_tx_dqo(), skb is never set and the union is
NULL. Would this be a NULL pointer dereference?

For packets posted by gve_xdp_xmit_one_dqo(), the union holds an xdp_frame,
so the read returns unrelated bytes. If the re-injection completion then
times out, remove_miss_completions() does:

	dev_kfree_skb_any(pending_packet->skb);
	pending_packet->skb = NULL;

Does that free the xdp_frame as an skb?

This depends on the device sending miss completions for these tags. The driver
appears to expect that for XSK, since remove_timed_out_completions() handles
GVE_TX_PENDING_PACKET_DQO_XSK explicitly.

[Severity: Medium]
This isn't a bug introduced by this patch, but can the XDP TX doorbell move
backwards?

gve_rx_poll_dqo() calls gve_xdp_tx_flush_dqo() in gve_tx_dqo.c after XDP_TX
work, and the flush reads the tail and writes the doorbell without
tx->dqo_tx.xdp_lock:

	gve_tx_put_doorbell_dqo(priv, tx->q_resources, tx->dqo_tx.tail);

gve_xdp_xmit_dqo() advances the same tail and rings the same doorbell under
that lock, possibly on another CPU:

CPU A                               CPU B
gve_xdp_tx_flush_dqo()
  reads tail N
                                    gve_xdp_xmit_dqo()
                                      advances tail to N+k
                                      writes doorbell N+k
  writes doorbell N

If the device treats the older value as authoritative, would the last k
descriptors stay unannounced until the next doorbell? The device's reaction
isn't documented in the driver, so that part is uncertain.

gve_tx_update_tail() also stores the tail before it sets report_event. Could
an unlocked flush announce a descriptor before that bit is written?

[Severity: Medium]
This is a pre-existing issue, but are the writers of tx->statss serialized
against each other?

gve_xdp_xmit_dqo() in gve_tx_dqo.c updates the counters after dropping the
lock:

	spin_unlock(&tx->dqo_tx.xdp_lock);

	u64_stats_update_begin(&tx->statss);
	tx->xdp_xmit += n;

Several CPUs can pick the same ring through smp_processor_id() %
num_xdp_queues. gve_xsk_tx_dqo() also updates this syncp after unlocking, and
gve_clean_tx_done_dqo() updates it from TX NAPI without a common lock.

u64_stats_sync requires writers to be mutually exclusive for each syncp. Can
concurrent callers lose xdp_xmit and xdp_xmit_errors updates here, and on
32-bit SMP leave the sequence odd so that stats readers spin?

[Severity: High]
This isn't a bug introduced by this patch, but does the ixgbe zero-copy
XDP_TX path have the same leak that is being fixed here?

ixgbe_run_xdp_zc() in drivers/net/ethernet/intel/ixgbe/ixgbe_xsk.c converts
the XSK buffer into a new page-backed xdp_frame, and the conversion releases
the original buffer:

	xdpf = xdp_convert_buff_to_frame(xdp);
	...
	result = ixgbe_xmit_xdp_ring(ring, xdpf);
	...
	if (result == IXGBE_XDP_CONSUMED)
		goto out_failure;

ixgbe_xmit_xdp_ring() in ixgbe_main.c returns IXGBE_XDP_CONSUMED without
freeing xdpf when the XDP TX ring is full or when dma_map_single() fails, and
out_failure only emits a trace event.

ixgbe_clean_rx_irq_zc() then calls xsk_buff_free(bi->xdp) on the original
buffer. That buffer is already on the pool free list, so xp_free() returns
early.

Is the copied page leaked for each failed XDP_TX? If so, a fix would belong
in a separate patch.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261228080926.1415359-1-l1za0.sec%40gmail.com
