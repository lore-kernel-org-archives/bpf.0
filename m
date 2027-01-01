Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798779662;
	b=z7sXp39BvjkzZkEOvvDv9BdxqiL0nHBhL163tv8Qjc6fJUZA2ptkXpMuHLZDr0av/WoI
	 bN9qFl4Yy8kLQs5SADOHB43gUnAzYlTwzpYHSeo8N084sQ6Eyw5EFovlNnJrk/GEzX6tI
	 /R2QsALxBbwOA3EYxUPM06xul9ke23LLrLxEYM6lvqSGsW40O4TEJq1gN/aVujFvtz9wh
	 +a0S3PeKbvSYEgmPIOLvsdn/mDi4yt/ujNi3vMqUahbXqUf5j5lBOQf7Fq1sCvPFGN19D
	 /mZ3U0RyXEaHOBrehvTVi8OglCv87heBRYJhkL5Q11BNKcmXw3jL9QPZAiYUDb7OU7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798779662;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=LAgWIAQ2BKnbQ4QbhBL352LINZlYIGj77uGFLM8uuJo=;
	b=LXGpQi+3c86yXwl7WGWF27maWC7sH+E/tpoQVBHY2Sp2I7xLZz/jdUDk+AIlbQBYTdXE
	 Mt5Bo7uRxL7UKcyljQhY9RNCC3Drk3+YelWfH7gidlZgXYHCZtmgZIu6pvpWU5PX4fMqt
	 hnaulLuGNGZR5AQZ6sn5/t1MMIk8VI64jdiZRslj0PGBf3qsUeTnqjIxJ75adejbEI2nR
	 CKszh8dvvt9okxC4MCBbFFuXzxKdEZMYKFzAftT4krr/MQVp404ftXCG0em3qxYqIT15e
	 4ni+Y6rOtz/4WWrlEdg4E3FHFOD8aJgVgY4Ve6QpKwBPUiQ1SDQVdFYxhA4hPVBOR3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dZMOjGrh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B87D7606A685;
	Fri,  1 Jan 2027 05:01:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dZMOjGrh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 300F01F000CA;
	Fri,  1 Jan 2027 05:01:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798779662;
	bh=LAgWIAQ2BKnbQ4QbhBL352LINZlYIGj77uGFLM8uuJo=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=dZMOjGrhWx1yOZTIr7+X7x6hAtRHu9viZhDbf5a0Jank/gQwyrJT0qWA4muofGXbM
	 eg1svOy7h2ufP3rkgJ3hQr5g3OnlPdMykzrr0DrwIwjlB4YL8MjouyVo365/Tk9kP1
	 9y61TDt97AERgCf9q3PP4PXhVxTZCruLlQ2iwUyuWPKF+amvaim9RLqzIXQI7moNt3
	 9BaeTNY/PuY3NFrRAgDgypGm0J4KJubslo3IYNdzxtvJuqYkkfZTHJmvyMeHf0IyxX
	 5zeIKO+0Tl4WQ89/I9BrIOLyNZTRcTzIRsO4uAT2OIWxrTgigj3I1XYvdIs5BuQ2yw
	 aiVyWlD53kBSA==
Subject: Re: [PATCH net 07/11] net: enetc: sync XDP_TX buffers for the device
From: netdev-bot+sashiko@kernel.org
To: wei.fang@oss.nxp.com
Cc: claudiu.manoil@nxp.com, vladimir.oltean@nxp.com, xiaoning.wang@nxp.com,
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, ast@kernel.org, daniel@iogearbox.net,
 hawk@kernel.org, john.fastabend@gmail.com, sdf@fomichev.me, wei.fang@nxp.com,
 imx@lists.linux.dev, netdev@vger.kernel.org, bpf@vger.kernel.org
Date: Fri, 01 Jan 2027 05:01:00 +0000
Message-ID: <179877966079.2435140.1908869988792868824@kernel.org>
In-Reply-To: <20261229020022.2017011-8-wei.fang@oss.nxp.com>
References: <20261229020022.2017011-8-wei.fang@oss.nxp.com>
X-sashiko-severity: Low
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

Thank you for your contribution! Sashiko AI review found more severe
issue(s) in other patches of this series. This mail is only an FYI, in case
you want to address the nit picks below when you respin.

Low priority / nit picks for your consideration:

- [Low] The commit message suggests that i.MX95 and i.MX94 are exposed to
  stale XDP_TX data because their NETC instances are not DMA-coherent.
- [Low] net: enetc: double DMA sync on XDP_TX drops when TX ring is full

Pre-existing issues:
- [Critical] Resolved later in this series; retained only because
  requires_validation is set.
- [High] Resolved later in this series; retained only because
  requires_validation is set.
- [High] This problem wasn't introduced by this patch, but the XDP TX
  rings have two producers with no mutual exclusion.

--

net: enetc: sync XDP_TX buffers for the device

This commit adds a dma_sync_single_range_for_device() call for each RX buffer
that enetc_rx_swbd_to_xdp_tx_swbd() converts into an XDP_TX buffer. The goal
is to make BPF program writes visible to the hardware on platforms where
ENETC is not DMA-coherent.

> The LS1028A ENETC is DMA-coherent, so it is not affected, but the NETC
> instances on i.MX95 and i.MX94 are not marked as dma-coherent.
>
> Sync each XDP_TX buffer for the device before handing it to the TX
> ring.
>
> Fixes: 7ed2bc80074e ("net: enetc: add support for XDP_TX")

[Severity: Low]
This isn't a runtime bug, but can the i.MX95 and i.MX94 instances reach this
code today?

enetc_rx_swbd_to_xdp_tx_swbd() only runs when rx_ring->xdp.prog is set, and
the only .ndo_bpf in the driver is in enetc_ndev_ops in enetc_pf.c, which is
the LS1028A PF:

	.ndo_bpf		= enetc_setup_bpf,
	.ndo_xdp_xmit		= enetc_xdp_xmit,

The enetc4_ndev_ops tables in enetc4_pf.c and enetc_vf.c don't have it, and
enetc_pf_netdev_setup() in enetc_pf_common.c skips the xdp_features setup
when !is_enetc_rev1(si).

The sync itself looks correct under the DMA API. Could the changelog say that
native XDP is not yet supported on the non-coherent instances, and that this
is DMA API correctness or preparatory work?

Alternatively, could it name a configuration that fails today, such as
swiotlb bouncing, to support the Fixes: tag?

> diff --git a/drivers/net/ethernet/freescale/enetc/enetc.c b/drivers/net/ethernet/freescale/enetc/enetc.c
> index 60480ae0d7799..ffb2e492163a0 100644
> --- a/drivers/net/ethernet/freescale/enetc/enetc.c
> +++ b/drivers/net/ethernet/freescale/enetc/enetc.c
> @@ -2010,6 +2010,11 @@ static int enetc_rx_swbd_to_xdp_tx_swbd(struct enetc_tx_swbd *xdp_tx_arr,
>  		struct enetc_rx_swbd *rx_swbd = &rx_ring->rx_swbd[rx_ring_first];
>  		struct enetc_tx_swbd *tx_swbd = &xdp_tx_arr[n];
>  
> +		/* The BPF program may have written to the buffer */
> +		dma_sync_single_range_for_device(rx_ring->dev, rx_swbd->dma,
> +						 rx_swbd->page_offset,
> +						 rx_swbd->len, rx_swbd->dir);

[Severity: Low]
This isn't a correctness problem, but does this sync the buffers twice
when the TX ring is full?

enetc_clean_rx_ring_xdp() calls enetc_rx_swbd_to_xdp_tx_swbd() before
enetc_xdp_tx() has checked for ring space:

	if (unlikely(enetc_bd_unused(tx_ring) <
		     ENETC_TXBDS_NEEDED(num_tx_swbd)))
		return false;

If that check fails, the frame never reaches the hardware and the caller
goes straight to enetc_xdp_drop(). That calls enetc_put_rx_buff() for
each BD, which already does its own dma_sync_single_range_for_device()
over the full buffer_size.

So each buffer of a dropped XDP_TX frame gets two back-to-back syncs for
the device, and the one added here is wasted. It costs nothing on
coherent hardware with direct mapping, but with a non-coherent device or
swiotlb bouncing it adds cache maintenance or a copy per BD, at a point
where the TX ring is already saturated.

Could the sync be done in enetc_xdp_tx() instead, after the ring space
check? The tx_swbd entries already carry dma, page_offset, len and dir,
and enetc_update_tx_ring_tail() only runs after the RX loop, so the sync
would still happen before the hardware is told about the new BDs. Or is
there a reason to prefer keeping it in the conversion helper?

[Severity: High]
This is a pre-existing issue and was not introduced by this patch, but do
rx_swbd->page_offset and rx_swbd->len still describe the packet once the BPF
program has run?

Both are set before bpf_prog_run_xdp(), with the length recorded in
enetc_map_rx_buff_to_xdp() and enetc_add_rx_buff_to_xdp():

	/* To be used for XDP_TX */
	rx_swbd->len = size;

bpf_xdp_adjust_head(), bpf_xdp_adjust_tail() and bpf_xdp_pull_data() only
update the xdp_buff and its frags, and enetc_clean_rx_ring_xdp() doesn't pass
the xdp_buff to enetc_rx_swbd_to_xdp_tx_swbd().

If a program adjusts the packet and returns XDP_TX, are pushed headers and
grown tail bytes left out of both the sync and the TX descriptor, while popped
headers and trimmed bytes are still sent?

This appears to be fixed later in this series by the commit "net: enetc:
honour XDP buffer adjustments on XDP_TX".

[Severity: Critical]
This is also a pre-existing issue, not introduced by this patch, but can this
loop sync and transmit a page that the BPF program has already released?

enetc_add_rx_buff_to_xdp() puts rx_swbd->page in the frag without taking an
extra reference. If a multi-buffer program trims a whole fragment with
bpf_xdp_adjust_tail(), the XDP core drops that reference:

bpf_xdp_adjust_tail()
  xdp_buff_shrink_tail()
    xdp_frags_shrink_tail()
      xdp_buff_shrink_data()
        __xdp_return()

rx_swbd->page still points to the page afterwards. The loop here walks every
original RX BD without looking at nr_frags, so the page is queued for TX.

On TX completion, enetc_recycle_xdp_tx_buff() then either puts the page back
in the RX ring for device writes or frees it a second time:

	if (likely(enetc_swbd_unused(rx_ring))) {
		enetc_reuse_page(rx_ring, &rx_swbd);
	...
	} else {
	...
		__free_page(rx_swbd.page);
	}

The drop, pass and redirect paths use the same stale rx_swbd entries through
enetc_xdp_drop() and enetc_bulk_flip_buff().

This appears to be fixed later in this series by the commit "net: enetc:
forget XDP frags released by the BPF program".

> +
>  		/* No need to dma_map, we already have DMA_BIDIRECTIONAL */
>  		tx_swbd->dma = rx_swbd->dma;
>  		tx_swbd->dir = rx_swbd->dir;

[Severity: High]
This isn't a bug introduced by this patch, but is anything serializing the TX
ring that these buffers are handed to?

In enetc.c, the XDP_TX case in enetc_clean_rx_ring_xdp() picks the ring by RX
ring index:

	tx_ring = priv->xdp_tx_ring[rx_ring->index];

while enetc_xdp_xmit() picks from the same array by CPU number:

	tx_ring = priv->xdp_tx_ring[smp_processor_id()];

Neither path takes a TX lock. enetc_lock_mdio() is only a read_lock() under
the enetc_has_err050089 static key, so it doesn't exclude another producer.

If the NAPI for RX ring 0 runs on CPU1, for example after an IRQ affinity
change or with threaded NAPI, while frames are redirected to the same port on
CPU0, can this happen in enetc_xdp_tx()?

CPU1 (XDP_TX)                      CPU0 (enetc_xdp_xmit)
i = tx_ring->next_to_use;
                                   i = tx_ring->next_to_use;
write BD i and tx_swbd[i]
                                   write BD i and tx_swbd[i]
tx_ring->next_to_use = i + 1;
                                   tx_ring->next_to_use = i + 1;

One tx_swbd[] entry would be overwritten, leaking its page or xdp_frame and
its DMA mapping. If the lost entry was an XDP_TX one, xdp_tx_in_flight would
also stay elevated and reduce RX refill.

The later commit "net: enetc: consistently track dropped frames in
enetc_xdp_xmit()" mentions that both paths can use the same TX ring
concurrently and leaves serialization to a separate patch, but the race still
seems to be there at the end of this series.

Would holding a TX lock around both producers, including the tail update,
address this?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261229020022.2017011-1-wei.fang%40oss.nxp.com
