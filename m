Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798779655;
	b=Oflz1mhEewU/jXy9lZG9ptEa4wXeIJE7g0Q9N8m25a9e8l9rrew6TGl7WRY6izbhd5sa
	 cE3gnC5vnwrVMq0DUHPh9zY4kQdvpqHtDGBKAv961itYtD1i35Syh8LBWPP1GZPp2JKRX
	 +HUKBCaw3zYSaiUJ68xLlpNMFGJJKzONS3QRRQm3wFwKZvHE/l4BQO1emmYghjCXgGIoe
	 vIolnGb32TZgljNJMrdW/8Zx1eYUxQMHnje+kKKoJMGsWdODUCp6/zBMml1BfVrhxev0n
	 qnigkWRSg9n1aJRyOQFu324PXD7jbE2N1wajSnB/0o8OzgxxMAzey8b+lBixWpWJepA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798779655;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=N407Wl+sigxePdBe79x6thuBYCnrvyHKkddQyexG80M=;
	b=5k0pXLFgBLDNl2cyak5Vz071+VGXbBTEvzd/HbWbkGkCGO1UaaKwzDgENuUClMhQwHMW
	 BAij9SU6ehHgoUI5d44ob2l+GEMTjxuDzwMjYHj4g6CWdKQyv8FqZ3mt2pmZ/oSM3FB16
	 b2Cj9S9I0eb1u1JZMvBVlsb4BRKVqAPvPpx32mL+9gBtVY5TXFM8cJKv6TxbYcHy3oLxY
	 pdT//17pMn2Pxu93D9FpgNi087Cqj5k+VqsgPAjGTIBwRVVz6o0uuFK4gh7LV2KCwhFjv
	 8YuYUL3r6qng9/PLXl+n5I7adp758fHCPFByycmey6N0Qhy5Iaj1jPYdbQZ3r1KpJSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c4df2MSw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D376606A684;
	Fri,  1 Jan 2027 05:00:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c4df2MSw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C19451F000C4;
	Fri,  1 Jan 2027 05:00:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798779654;
	bh=N407Wl+sigxePdBe79x6thuBYCnrvyHKkddQyexG80M=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=c4df2MSwfoKxFh16qpoWctQamHEBRcrV2NZDsRDSal8LRafu+WSJHGBEtLTIchPUo
	 psw8oQrLBiEH00DCLPYU2+37MVXxCc4raPCn4aC5aG7ixHVtqP9K4ZMq/TjgIfYAHI
	 ZfX5ckXiXz3rdJcl+URZBPRBj1xZPrdyoozne6Yv8mfHH/Hr4EbKTb3Fm8CAs5CIEU
	 mEVMpffzOc0BetLwqfeIRZv7YM8DdEu2uvAaEFCoyu86oRKJNDhjOexgHjQjPmefZz
	 C7oOPA7xadK9cZyAN5qE4FhsNMvXLTLgJ5YQWnX/tdqjKsFbSUKGk0YFx3hkA3hnMz
	 1kaZqHKTUZ4AQ==
Subject: Re: [PATCH net 02/11] net: enetc: consistently track dropped frames
 in enetc_xdp_xmit()
From: netdev-bot+sashiko@kernel.org
To: wei.fang@oss.nxp.com
Cc: claudiu.manoil@nxp.com, vladimir.oltean@nxp.com, xiaoning.wang@nxp.com,
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, ast@kernel.org, daniel@iogearbox.net,
 hawk@kernel.org, john.fastabend@gmail.com, sdf@fomichev.me, wei.fang@nxp.com,
 imx@lists.linux.dev, netdev@vger.kernel.org, bpf@vger.kernel.org
Date: Fri, 01 Jan 2027 05:00:53 +0000
Message-ID: <179877965335.2435140.1948060659447207343@kernel.org>
In-Reply-To: <20261229020022.2017011-3-wei.fang@oss.nxp.com>
References: <20261229020022.2017011-3-wei.fang@oss.nxp.com>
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

Thank you for your contribution! Sashiko AI review found 4 potential
issue(s) to consider.

Critical: 0 · High: 0 (1) · Medium: 2 (1) · Low: 2

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The ENETC_TX_DOWN / no-carrier exit in enetc_xdp_xmit()
  ignores XDP_XMIT_FLUSH and jumps past enetc_update_tx_ring_tail().
- [Medium] net: enetc: per-frame atomic_long_inc() on xdp_tx_drops in
  NAPI loop
- [Low] enetc_get_ethtool_stats() now stores the signed long returned by
  atomic_long_read() directly into the u64 data[] array for xdp_tx and…
- [Low] net: enetc: unconditional zero-add atomic_long_add() in
  enetc_xdp_xmit()

Pre-existing issues:
- [High] This problem wasn't introduced by this patch, but
  enetc_xdp_xmit() and the XDP_TX path in enetc_clean_rx_ring_xdp() can…
- [Medium] This problem wasn't introduced by this patch, but in
  enetc_xdp_xmit() the condition `k != xdp_tx_frm_cnt`, meant to ring…

--

net: enetc: consistently track dropped frames in enetc_xdp_xmit()

This commit makes enetc_xdp_xmit() add all frames it does not enqueue to the
xdp_tx_drops ethtool counter, including frames rejected while the interface
is down. It also converts xdp_tx and xdp_tx_drops to atomic_long_t, because
XDP_TX and enetc_xdp_xmit() can update the same TX ring's counters
concurrently.

> diff --git a/drivers/net/ethernet/freescale/enetc/enetc.c b/drivers/net/ethernet/freescale/enetc/enetc.c
> index d3f97c5d6887c..c6b654ca2ff4c 100644
> --- a/drivers/net/ethernet/freescale/enetc/enetc.c
> +++ b/drivers/net/ethernet/freescale/enetc/enetc.c
> @@ -1873,15 +1873,18 @@ int enetc_xdp_xmit(struct net_device *ndev, int num_frames,
>  	struct enetc_bdr *tx_ring;
>  	int xdp_tx_bd_cnt, i, k;
>  	int xdp_tx_frm_cnt = 0;
> +	int err = 0;
> +
> +	tx_ring = priv->xdp_tx_ring[smp_processor_id()];

[Severity: High]
This isn't a bug introduced by this patch, but can enetc_xdp_xmit() and the
XDP_TX path in enetc_clean_rx_ring_xdp() corrupt the state of a shared TX
ring when they run on different CPUs?

enetc_xdp_xmit() picks the ring by CPU, while XDP_TX picks it by RX ring
index:

drivers/net/ethernet/freescale/enetc/enetc.c:enetc_clean_rx_ring_xdp() {
    ...
		case XDP_TX:
			tx_ring = priv->xdp_tx_ring[rx_ring->index];
    ...
}

If the NAPI for RX ring N runs on a CPU other than N, while another device's
NAPI on CPU N redirects frames to this port, both paths can be inside
enetc_xdp_tx() for ring N at the same time:

CPU A (XDP_TX, RX ring N)          CPU N (enetc_xdp_xmit)
enetc_xdp_tx()                     enetc_xdp_tx()
  i = tx_ring->next_to_use;          i = tx_ring->next_to_use;
  fill tx_swbd[i], BD i              fill tx_swbd[i], BD i
  tx_ring->next_to_use = i;          tx_ring->next_to_use = i;

One frame's tx_swbd[] entry would then be overwritten, leaking its page or
xdp_frame and its DMA mapping. If the lost entry was an XDP_TX one,
xdp_tx_in_flight would never be decremented for it.

enetc_lock_mdio() doesn't exclude this. It is a read_lock(), and is only
taken when the enetc_has_err050089 static key is enabled.

The commit message says "Leave TX ring serialization to a separate patch",
but no patch in this series seems to add it. Is that planned as a follow-up?

>  
>  	if (unlikely(test_bit(ENETC_TX_DOWN, &priv->flags) ||
> -		     !netif_carrier_ok(ndev)))
> -		return -ENETDOWN;
> +		     !netif_carrier_ok(ndev))) {
> +		err = -ENETDOWN;
> +		goto out;
> +	}

[Severity: Low]
This is minor, but does enetc_xdp_xmit() need to do this
atomic_long_add() when xdp_tx_frm_cnt is 0?

That is always the case when the -ENETDOWN path jumps to out, and also
when the first frame has too many frags, fails DMA mapping or finds the
TX ring full. Each such call then does an atomic add of 0 to
stats.xdp_tx, followed by the add to stats.xdp_tx_drops that is actually
needed. The compiler can't drop the zero add, and before this patch the
-ENETDOWN path returned without touching any counter.

The xdp_tx update in enetc_clean_rx_ring_xdp() is already guarded by
if (xdp_tx_frm_cnt). Could the same check be used here? The add still
looks unconditional at the end of the series, where the count becomes k.

[Severity: Medium]
Can frames queued by an earlier call be reported as transmitted but never
sent when this exit in enetc_xdp_xmit() is taken with XDP_XMIT_FLUSH set?

The goto skips enetc_update_tx_ring_tail(), and only the current call's
num_frames are added to xdp_tx_drops. Consider more than DEV_MAP_BULK_SIZE
frames redirected in one NAPI poll:

bq_enqueue()
  bq_xmit_all(bq, 0)
    enetc_xdp_xmit()        flags == 0, next_to_use advances, frames are
                            added to xdp_tx, no doorbell

                            enetc_stop() sets ENETC_TX_DOWN, or the
                            carrier is lost

xdp_do_flush()
  bq_xmit_all(bq, XDP_XMIT_FLUSH)
    enetc_xdp_xmit()        goto out, no doorbell

In the enetc_stop() case, enetc_free_tx_ring() later unmaps and frees the
earlier frames without incrementing xdp_tx_drops, so they stay counted in
xdp_tx.

If only the carrier was lost, the descriptors and their DMA mappings stay in
the ring until a later doorbell, and the frames are then sent late.

Should this path still ring the doorbell on XDP_XMIT_FLUSH while the TX rings
are enabled, or otherwise account for the earlier frames?

[ ... ]

> @@ -1912,11 +1914,15 @@ int enetc_xdp_xmit(struct net_device *ndev, int num_frames,
>  	if (unlikely((flags & XDP_XMIT_FLUSH) || k != xdp_tx_frm_cnt))
>  		enetc_update_tx_ring_tail(tx_ring);

[Severity: Medium]
Could the xdp_tx_drops updates in enetc_clean_rx_ring_xdp() be batched
the same way this patch batches xdp_tx?

The patch moves the xdp_tx update out of the NAPI loop into a single
atomic_long_add() after it, but both XDP_TX drop paths, the
ENETC_TX_DOWN check and the enetc_xdp_tx() failure, still do an
atomic_long_inc(&tx_ring->stats.xdp_tx_drops) for every frame. These
were plain increments before this patch.

When the TX ring is full, enetc_xdp_tx() can fail for most frames in a
poll, so this can add up to work_limit atomic operations per call. That
extra cost comes when the ring is already overloaded, and
enetc_xdp_xmit() on another CPU may be updating the same counters.

tx_ring is always priv->xdp_tx_ring[rx_ring->index] here, so it doesn't
change during the poll. Would it work to count the drops in a local
variable next to xdp_tx_frm_cnt, and add them once after the loop if the
count is non-zero? The check matters because tx_ring is only assigned in
the XDP_TX case.

[Severity: Medium]
This is a pre-existing issue, but can k != xdp_tx_frm_cnt ever be true here
in enetc_xdp_xmit()?

Both counters advance once per successful iteration, and every break comes
before xdp_tx_frm_cnt++, so they are always equal when the loop ends.

If a call without XDP_XMIT_FLUSH queues some frames and then breaks out, for
example because the ring is full or a DMA mapping fails, next_to_use has
advanced but the hardware producer index is not written. The queued frames
are still returned as sent and added to stats.xdp_tx.

The final flush may not cover this either, since bq_xmit_all() in
kernel/bpf/devmap.c skips the driver when the devmap program drops every
remaining frame:

		if (!to_send)
			goto out;

This appears to be fixed later in the series by "net: enetc: ensure
enetc_xdp_xmit() calls enetc_update_tx_ring_tail()".

[ ... ]

> diff --git a/drivers/net/ethernet/freescale/enetc/enetc_ethtool.c b/drivers/net/ethernet/freescale/enetc/enetc_ethtool.c
> index e9d385fd09294..0b26ade8ba80a 100644
> --- a/drivers/net/ethernet/freescale/enetc/enetc_ethtool.c
> +++ b/drivers/net/ethernet/freescale/enetc/enetc_ethtool.c
> @@ -407,8 +407,8 @@ static void enetc_get_ethtool_stats(struct net_device *ndev,
>  
>  	for (i = 0; i < priv->num_tx_rings; i++) {
>  		data[o++] = priv->tx_ring[i]->stats.packets;
> -		data[o++] = priv->tx_ring[i]->stats.xdp_tx;
> -		data[o++] = priv->tx_ring[i]->stats.xdp_tx_drops;
> +		data[o++] = atomic_long_read(&priv->tx_ring[i]->stats.xdp_tx);
> +		data[o++] = atomic_long_read(&priv->tx_ring[i]->stats.xdp_tx_drops);

[Severity: Low]
Will these two values be sign-extended in enetc_get_ethtool_stats() on
32-bit builds?

atomic_long_read() returns a signed long, and data[] is u64. Without
CONFIG_64BIT, once either counter reaches 2^31, ethtool -S would report
0xFFFFFFFF8xxxxxxx instead of the real count, until the 32-bit counter wraps.

The previous unsigned long fields were zero-extended, as packets and win_drop
in the same loop still are. 64-bit kernels are not affected.

Would casting both reads to (unsigned long) restore the earlier behaviour?

>  		data[o++] = priv->tx_ring[i]->stats.win_drop;
>  	}
>

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261229020022.2017011-1-wei.fang%40oss.nxp.com
