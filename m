Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798779659;
	b=gxTJeSxO/STeDdaREvlJJ3t2QV5xhzD9Acy8d9RpsNiddLerY2zrQ4MPu6HihNxiftxz
	 PvwwRy8J3XSnuowebE/kMyvZPGUQxsRuI4AG2wbhnLtVQsGJ+g3HDRrZM1QetU5NFagS1
	 GLgWpUrK4uxDOv/7F97y2VuUeWkixokCU1zvxHwjfIieR5hz/gFvWUpqLCY2PoZ+M4mJ3
	 l7OsFWtw2CDQ3T5uuuy0r4B4UoOXhO0nTTJ5kDsdqqja+13LUwTWt2BzkNaLInPNtNmru
	 ri6uefM7GAW/KlyrSO17HPV9AcOKCVkLaExfHYYPN2u+FyqND+5ZAeDvcoHaQDGJNNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798779659;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=vIF6S9mBRNN7B6HC6i9afySGIMvysPkxU3F7lGwVwr4=;
	b=1KkT2nwKB6amq9Lu4MsrkSPx/Yn1xpxbOcd+LKT1kgIvV9OMuo/2o2lfM1GJbJ85JtMC
	 m98noS0e8ScZl7g1o7KNZl9ZpWN63z3f7G/k84v54BK1xEI7kDT5tpE0UgKDTPU4b0ZxZ
	 g7iR43jUf0cGzmwhBKyVSpetx1oPh/YlsvnCgN1V64W3pc8bcqwLacxb+/WYxEUcX0TVs
	 QW3LYY46upyBWcIycfmg7tTpL0WEUTUqNmlUSl0EeAuOdjvCKO83WT3gsS5ViWM6j3fGU
	 tPynrVxnG7M4l7uoJDG/wUkDok3J1H4/s43T79LFbJ16x2M0r7RswyVIUw9t/vRBCQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="IDtZhA1/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DEE61606A688;
	Fri,  1 Jan 2027 05:00:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IDtZhA1/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 370EB1F000D0;
	Fri,  1 Jan 2027 05:00:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798779659;
	bh=vIF6S9mBRNN7B6HC6i9afySGIMvysPkxU3F7lGwVwr4=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=IDtZhA1/bX0bHW2eUkIKoZfRr9KuL23g3z/oOfOek2wV6bDWqu35abJvqpumFXoxI
	 33V7zq37QyARxxR1khTtbbS/iUXHPzeyql2704h+2bRo5PgamvK96kFHtzK7E8LjlA
	 DEraF91CyTcd8CTTids4ow7cLz7icbCb7AJcLvx/32OBx0JQsebvQ+En+v7waK/aOP
	 QoYeqdU9GyP3NXjTbxD5Xw7mhRlqK5+7RaGagL9NAt0cYnpzTcgM1aTIlMPwTtgC7Z
	 HehWmxjmffbT8Z9t1USYNffEtp3EuMTKOlGCbvd0FB+BvpdT8pqJt98CZEvts1PJPN
	 GP7s74cL4P5kw==
Subject: Re: [PATCH net 05/11] net: enetc: fix leak of pending XDP_TX frames
 when going down
From: netdev-bot+sashiko@kernel.org
To: wei.fang@oss.nxp.com
Cc: claudiu.manoil@nxp.com, vladimir.oltean@nxp.com, xiaoning.wang@nxp.com,
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, ast@kernel.org, daniel@iogearbox.net,
 hawk@kernel.org, john.fastabend@gmail.com, sdf@fomichev.me, wei.fang@nxp.com,
 imx@lists.linux.dev, netdev@vger.kernel.org, bpf@vger.kernel.org
Date: Fri, 01 Jan 2027 05:00:57 +0000
Message-ID: <179877965778.2435140.12086164115585760129@kernel.org>
In-Reply-To: <20261229020022.2017011-6-wei.fang@oss.nxp.com>
References: <20261229020022.2017011-6-wei.fang@oss.nxp.com>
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

Thank you for your contribution! Sashiko AI review found 3 potential
issue(s) to consider.

Critical: 0 · High: 0 (3) · Medium: 2 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The commit message's root cause does not match the current
  enetc_stop() in drivers/net/ethernet/freescale/enetc/enetc.c.
- [Medium] enetc_free_tx_frame() in
  drivers/net/ethernet/freescale/enetc/enetc.c now calls __free_page()…
- [Low] The commit message overstates the impact.

Pre-existing issues:
- [High] This problem wasn't introduced by this patch, but on ENETC v1
  (LS1028A) TX frames still pending at teardown leave the hardware ring…
- [High] This problem wasn't introduced by this patch, but at the target
  commit enetc_unmap_tx_buff() in…
- [High] This problem wasn't introduced by this patch, but XDP_TX and
  ndo_xdp_xmit() can enqueue to the same XDP TX ring from two CPUs with…

--

net: enetc: fix leak of pending XDP_TX frames when going down

This commit makes enetc_free_tx_frame() handle XDP_TX buffers that are still
pending when the TX rings are torn down. It frees the page and decrements
xdp_tx_in_flight on the matching RX ring, so that the RX ring no longer waits
for buffers that will not be returned.

> enetc_stop() calls enetc_disable_tx_bdrs() and this abruptly breaks the
> natural flow where enetc_recycle_xdp_tx_buff() returns XDP_TX buffers to
> the RX ring.
>
> There are two problems. One is that frames remain stuck in the TX ring,

[Severity: Medium]
Does this description match the current enetc_stop() in
drivers/net/ethernet/freescale/enetc/enetc.c? The TX rings are now drained
before they are disabled, with NAPI still enabled:

enetc_stop() {
	set_bit(ENETC_TX_DOWN, &priv->flags);
	...
	enetc_disable_rx_bdrs(priv);

	enetc_wait_bdrs(priv);

	enetc_disable_tx_bdrs(priv);

	for (i = 0; i < priv->bdr_int_num; i++) {
		...
		disable_irq(irq);
		napi_synchronize(&priv->int_vector[i]->napi);
		napi_disable(&priv->int_vector[i]->napi);
	}
	...
}

This ordering comes from commit 0a93f2ca4be6 ("net: enetc: disable Tx BD rings
after they are empty") and commit 6b58fadd44aa ("net: enetc: disable NAPI
after all rings are disabled"). The latter describes the same xdp_tx_in_flight
leak and addresses it by reordering.

The leak still looks reachable, but through two cases the changelog does not
mention:

- the hardware has completed the BDs, but the TX completion interrupt is still
  coalesced, so enetc_clean_tx_ring() has not reaped them by the time
  disable_irq() and napi_disable() run

- enetc_wait_txbdr() times out with the ring still busy

Could the changelog describe these cases against the existing
wait-then-disable ordering?

> We concentrate only on the latter here. The RX ring refuses to refill
> itself because xdp_tx_in_flight is high, but after we bring up the
> interface again, in reality we have no buffers. So all ingress traffic
> will be dropped.

[Severity: Low]
This isn't a bug in the code, but is it accurate that there are no buffers
after the interface comes back up?

enetc_setup_rxbdr() in drivers/net/ethernet/freescale/enetc/enetc.c refills
the whole RX ring on every bring-up, without looking at xdp_tx_in_flight:

	enetc_refill_rx_ring(rx_ring, enetc_bd_unused(rx_ring));

The stale counter only matters later, in enetc_clean_rx_ring_xdp():

	if (cleaned_cnt > rx_ring->xdp.xdp_tx_in_flight)
		enetc_refill_rx_ring(rx_ring, enetc_bd_unused(rx_ring) -
				     rx_ring->xdp.xdp_tx_in_flight);

So N leaked buffers leave N descriptors permanently empty, and RX stalls
completely only once N reaches about bd_count - 1 (2047 by default). That
would normally take several down/up or reconfigure cycles to accumulate.

Could the changelog describe the impact as cumulative?

> diff --git a/drivers/net/ethernet/freescale/enetc/enetc.c b/drivers/net/ethernet/freescale/enetc/enetc.c
> index d84860c9ff9f8..43d07d43c973e 100644
> --- a/drivers/net/ethernet/freescale/enetc/enetc.c
> +++ b/drivers/net/ethernet/freescale/enetc/enetc.c
> @@ -166,10 +166,18 @@ static void enetc_free_tx_frame(struct enetc_bdr *tx_ring,
>  	if (tx_swbd->dma)
>  		enetc_unmap_tx_buff(tx_ring, tx_swbd);

[Severity: High]
This is a pre-existing issue, but can this unmap discard CPU writes made to
the other half of the page?

For a pending XDP_TX buffer, enetc_unmap_tx_buff() in
drivers/net/ethernet/freescale/enetc/enetc.c unmaps the full page as
DMA_BIDIRECTIONAL, without DMA_ATTR_SKIP_CPU_SYNC:

	dma_unmap_page(tx_ring->dev, tx_swbd->dma,
		       tx_swbd->is_xdp_tx ? PAGE_SIZE : tx_swbd->len,
		       tx_swbd->dir);

enetc_flip_rx_buff() may already have given the other half to the network
stack or to a redirect target. With swiotlb, for example,
__swiotlb_tbl_unmap_single() then copies the whole bounce buffer back over it.

enetc_flip_rx_buff(), enetc_recycle_xdp_tx_buff() and enetc_free_rx_ring() use
the same pattern.

The later patch in this series, "net: enetc: skip CPU sync when unmapping RX
pages", converts all four sites to DMA_ATTR_SKIP_CPU_SYNC, so no change seems
to be needed in this patch.

>
> -	if (xdp_frame)
> +	if (tx_swbd->is_xdp_tx) {

[Severity: High]
This isn't a bug introduced by this patch, but can is_xdp_tx and page be lost
before this branch gets to look at them?

In drivers/net/ethernet/freescale/enetc/enetc.c, XDP_TX and ndo_xdp_xmit() can
pick the same XDP TX ring from two different CPUs:

enetc_clean_rx_ring_xdp()
	tx_ring = priv->xdp_tx_ring[rx_ring->index];

enetc_xdp_xmit()
	tx_ring = priv->xdp_tx_ring[smp_processor_id()];

Both then call enetc_xdp_tx(), which updates the producer state with no lock:

	i = tx_ring->next_to_use;
	... fill tx_swbd[] and the TX BDs ...
	tx_ring->next_to_use = i;

If the NAPI for RX ring k runs on a CPU other than k while CPU k handles a
redirect to this port, one producer can overwrite the slots of the other.
enetc_setup_irqs() only sets an affinity hint, so this placement is possible.

When an XDP_TX tx_swbd is overwritten this way, neither
enetc_recycle_xdp_tx_buff() nor this new branch can free the page or decrement
xdp_tx_in_flight, so the leak would survive a down/up cycle. A stale
next_to_use written back by the slower producer could also move the producer
index backwards.

The earlier patch "net: enetc: consistently track dropped frames in
enetc_xdp_xmit()" says that both paths can use the same TX ring concurrently
and leaves serialization to a separate patch, but there is none by the end of
this series. Is that planned as a follow-up?

> +		struct enetc_ndev_priv *priv = netdev_priv(tx_ring->ndev);
> +		struct enetc_bdr *rx_ring;
> +
> +		rx_ring = enetc_rx_ring_from_xdp_tx_ring(priv, tx_ring);
> +		rx_ring->xdp.xdp_tx_in_flight--;
> +		__free_page(tx_swbd->page);

[Severity: Medium]
Can the hardware still be reading this page when enetc_free_tx_frame() frees
it?

If the TX ring does not drain within about 120 ms, enetc_wait_txbdr() in
drivers/net/ethernet/freescale/enetc/enetc.c only logs a warning while
TBSR[BUSY] is still set:

	if (delay >= timeout)
		netdev_warn(tx_ring->ndev, "timeout for tx ring #%d clear\n",
			    idx);

enetc_stop() then calls enetc_disable_tx_bdrs(), without polling BUSY again or
resetting the ring. enetc_close() and enetc_reconfigure() go on to free the
buffers through enetc_free_rxtx_rings().

If TX DMA is still working on one of those BDs, could it read a page that has
been unmapped, freed and possibly reallocated, and either transmit unrelated
memory or raise an SMMU fault?

Before this patch the XDP_TX page was unmapped but leaked, so nobody else
could reuse it. The skb and xdp_frame branches already free buffers in this
state.

It isn't clear from the driver whether the hardware can still fetch a buffer
once the ring enable bit is cleared. Is there a guarantee that it cannot?

[Severity: High]
This is a pre-existing issue, but what happens on ENETC v1 (LS1028A) to the
hardware descriptors of frames that are still pending at teardown?

enetc_free_tx_ring() in drivers/net/ethernet/freescale/enetc/enetc.c frees the
buffers and clears the software tx_swbd entries, but leaves the hardware BDs
and the PI/CI registers alone. enetc_setup_txbdr() then resets the indices
only on later revisions:

	if (tx_ring->next_to_use != tx_ring->next_to_clean &&
	    !is_enetc_rev1(si)) {
		tx_ring->next_to_use = 0;
		tx_ring->next_to_clean = 0;
		enetc_txbdr_wr(hw, idx, ENETC_TBPIR, 0);
		enetc_txbdr_wr(hw, idx, ENETC_TBCIR, 0);
	}

So if enetc_wait_txbdr() timed out with PI != CI, a v1 ring is re-enabled with
the CI..PI range still marked as pending. On a normal reopen, that range
points into a new, zeroed BD ring.

The error path in enetc_reconfigure() reuses the old BD ring instead:

enetc_reconfigure()
  enetc_stop()
  enetc_free_rxtx_rings()
  enetc_reconfigure_xdp_cb()
    netif_set_real_num_tx_queues()    <- returns an error
  out_restart:
  enetc_setup_bdrs()
  enetc_start()

There the old descriptors still hold the DMA addresses of freed buffers. With
this patch those include XDP_TX pages, which were previously leaked and so
could not be reused.

Can the NIC then read and transmit reallocated memory, trigger an SMMU fault,
or leave the TX ring stuck?

The changelog defers the stuck frames problem, and this code is unchanged at
the end of the series. Is there a plan to handle the pending range on v1?

> +	} else if (xdp_frame) {
>  		xdp_return_frame(tx_swbd->xdp_frame);

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261229020022.2017011-1-wei.fang%40oss.nxp.com
