Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798779657;
	b=BryVL4mGch0Fg29HcR0MGok+vXHfYiY76Cm+Ii76bHm7bSPvhVdzM7PAqe0yo3/68oWz
	 K4MvBJRnLM1b0fXx2j+UqReYqkBoA9fL8StQTTwp3z9ZUfMRKjkAur7f7n2OkrGpfkfTz
	 agpRnUs+JJQO5OJ/bjJlcbjKxObTQqFbQZySowqujYRvWqiSr0Uy9kuudrNGI2NdvyMPi
	 TA6REi9EVbSsxTIByGOLCiEIyR6hm0RaksfjzCxeOGlf6U7LF6Wof21Gj2etDBZ79kl5s
	 OnAkZ/ZPPRhTq6fxj3M38KgPMPT6M4CAzoUwMg1icfwq5tp6oGUXQrKrGAPis2TvfqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798779657;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=WxmK/sRk63Em/uNMa7cM8PJcV+rrxGmX8UCXKAYFaNk=;
	b=mF5V9D/cB5tcJbO+Bd7MaBKhVWhRuHF8bzpL2MfnC4Av85TOf1Vna2IDwPRVkMlF9HV4
	 c/R6pu1qlGiS05RDgH4gST+ANpYsXR0auQ7Y87YsnkcoGCGpKxfUXCuRApK6LK2aiyl7U
	 IS7iUhj802069YtmWXxRTsP2SMdF/aZ3UHlts7yroRKhDqqCT94kz9KVDMZA+mHOCxvAg
	 emjZaL4e+kB+y1Jg0aUvnXNHWUVR0dupuoApJWQh0RRoYpsn53DQMc/prEPq1OGwC5ap5
	 YYzY8udhAs87tEyPH2EgD6ZrMDo0gLdWu5YZd3XqKU9sf4S2OmLZVuRyvghztPECYQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DTEbW1L+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D68B5606A68C;
	Fri,  1 Jan 2027 05:00:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DTEbW1L+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B6A6C1F000C4;
	Fri,  1 Jan 2027 05:00:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798779657;
	bh=WxmK/sRk63Em/uNMa7cM8PJcV+rrxGmX8UCXKAYFaNk=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=DTEbW1L+c8PO6rtfYcDZVWQGoy2I6sgiauQ5/x/n+kh/CBMX6Znr9obKfONtczhP3
	 vYV6V/RRdcxqW9AOwBNAazcmLI7sFMia1VWyiWzpj0MwBKXw7wJxwTBOuinrF8qFFM
	 4UC/FBaI5mGCNJFffO4MwhX4hjnYBq3EITyRadFXS5U7aw2NaVPjGi085AFaSbnqfO
	 sr004nIq6KAJC8FOFtReV5l/MbA2PET6RE5URMtXwZfYsFbABcvYSks81N6aijaLXc
	 E+xd9o+b2VaUsLU3zzoISMdICx1j4LzaIpuO7GcRWq0rGQ4D+b7OceJv0yVhLtinqL
	 BiotWb4HZTwWQ==
Subject:
 Re: [PATCH net 04/11] net: enetc: scrub tx_swbd when unwinding a TX frame
From: netdev-bot+sashiko@kernel.org
To: wei.fang@oss.nxp.com
Cc: claudiu.manoil@nxp.com, vladimir.oltean@nxp.com, xiaoning.wang@nxp.com,
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, ast@kernel.org, daniel@iogearbox.net,
 hawk@kernel.org, john.fastabend@gmail.com, sdf@fomichev.me, wei.fang@nxp.com,
 imx@lists.linux.dev, netdev@vger.kernel.org, bpf@vger.kernel.org
Date: Fri, 01 Jan 2027 05:00:56 +0000
Message-ID: <179877965634.2435140.6973620366966606222@kernel.org>
In-Reply-To: <20261229020022.2017011-5-wei.fang@oss.nxp.com>
References: <20261229020022.2017011-5-wei.fang@oss.nxp.com>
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

- [Low] The commit message names a DMA mapping failure as the only
  trigger for stale tx_swbd state ("a DMA mapping failure leaves stale…
- [Low] The commit message says enetc_lso_hw_offload() is switched to
  enetc_unwind_tx_frame() "so that it also benefits" from the scrub.

Pre-existing issues:
- [High] This problem wasn't introduced by this patch, but at this commit
  enetc_free_tx_frame() does not free the page owned by an XDP_TX…
- [High] This problem wasn't introduced by this patch, but the one-step
  PTP Sync TX path never releases ENETC_TX_ONESTEP_TSTAMP_IN_PROGRESS…
- [High] This problem wasn't introduced by this patch, but
  priv->tx_onestep_tstamp is scheduled from NAPI in…
- [High] This problem wasn't introduced by this patch, but enetc_stop()
  does not wait for in-flight ndo_start_xmit() callers.
- [Low] This problem wasn't introduced by this patch, but the kernel-doc
  of enetc_unwind_tx_frame() does not match its contract.

--

net: enetc: scrub tx_swbd when unwinding a TX frame

This commit zeroes each tx_swbd in enetc_free_tx_frame(), so that unwinding a
TX frame no longer leaves stale is_eof and is_dma_page state for later frames
to inherit. It also converts the enetc_lso_hw_offload() error path to use
enetc_unwind_tx_frame() instead of an open-coded loop.

> enetc_unwind_tx_frame() does not do that, so a DMA mapping failure
> leaves stale state in the swbds of the unwound frame.
>
> This matters for software TSO, where a frame spans several segments
> and enetc_map_tx_tso_data() sets is_eof on the last data BD of each
> segment, but never touches is_dma_page. If mapping fails in a later
> segment, the slots of earlier segments keep is_eof = 1 and possibly
> is_dma_page = 1 (left over from a previous frag BD).

[Severity: Low]
Is a DMA mapping failure the only trigger here? In
drivers/net/ethernet/freescale/enetc/enetc.c, enetc_map_tx_tso_buffs() also
unwinds when every mapping succeeded, if one TSO segment needs more than
priv->max_frags data BDs:

	if (unlikely(bd_data_num >= priv->max_frags && data_len))
		goto err_chained_bd;

Earlier segments of the same skb already have is_eof = 1 at that point.
ENETC_MAX_SKB_FRAGS is 13, which is below MAX_SKB_FRAGS, so a segment built
from 14 or more small fragments can get there.

The code change does cover this path. Could the commit message mention it, so
that the is_eof half of the problem isn't read as depending only on DMA
mapping errors?

> Scrub the swbd in enetc_free_tx_frame(), like enetc_clean_tx_ring()
> does. Also make enetc_lso_hw_offload() use enetc_unwind_tx_frame()
> instead of its own copy of the same loop, so that it also benefits.

[Severity: Low]
Is the "so that it also benefits" part accurate? The loop removed from
enetc_lso_hw_offload() in drivers/net/ethernet/freescale/enetc/enetc.c already
called enetc_free_tx_frame() for every BD:

	do {
		tx_swbd = &tx_ring->tx_swbd[i];
		enetc_free_tx_frame(tx_ring, tx_swbd);
		...
	} while (--count);

The memset() was added in enetc_free_tx_frame(), so the LSO error path would
have been scrubbed without this hunk.

LSO was added by 69797ff888d3, well after the commit in the Fixes: tag, so
there are trees with software TSO but no LSO.

Could the LSO change be described as a cleanup, or split into its own patch,
so that backporters know it isn't needed for the fix?

> diff --git a/drivers/net/ethernet/freescale/enetc/enetc.c b/drivers/net/ethernet/freescale/enetc/enetc.c
> index b9e083ac4b840..d84860c9ff9f8 100644
> --- a/drivers/net/ethernet/freescale/enetc/enetc.c
> +++ b/drivers/net/ethernet/freescale/enetc/enetc.c
> @@ -166,13 +166,15 @@ static void enetc_free_tx_frame(struct enetc_bdr *tx_ring,
>  	if (tx_swbd->dma)
>  		enetc_unmap_tx_buff(tx_ring, tx_swbd);
>  
> -	if (xdp_frame) {
> +	if (xdp_frame)
>  		xdp_return_frame(tx_swbd->xdp_frame);
> -		tx_swbd->xdp_frame = NULL;
> -	} else if (skb) {
> +	else if (skb)
>  		dev_kfree_skb_any(skb);

[Severity: High]
This is a pre-existing issue, but can a one-step PTP Sync frame that fails or
is torn down leave ENETC_TX_ONESTEP_TSTAMP_IN_PROGRESS set forever?

enetc_start_xmit() in drivers/net/ethernet/freescale/enetc/enetc.c takes the
bit before any step that can fail:

	if (test_and_set_bit_lock(ENETC_TX_ONESTEP_TSTAMP_IN_PROGRESS,
				  &priv->flags)) {
		skb_queue_tail(&priv->tx_skbs, skb);
		return NETDEV_TX_OK;
	}

The only clear_bit_unlock() is in the enetc_tx_onestep_tstamp() worker, which
is scheduled only from enetc_clean_tx_ring() when a one-step skb completes.

These exits appear to leave the bit set:

  - the DMA mapping error in enetc_map_tx_buffs(), which goes through
    enetc_unwind_tx_frame() and then drop_packet_err
  - skb_checksum_help() or skb_linearize() failure
  - the NETDEV_TX_BUSY return, which the worker also ignores when it calls
    enetc_start_xmit() directly
  - ring teardown, when the pending skb is freed here in
    enetc_free_tx_frame()

After any of these, wouldn't every later one-step Sync packet be parked on
priv->tx_skbs, reported as NETDEV_TX_OK and never transmitted?

An interface down/up doesn't seem to recover it either.
enetc_tx_onestep_tstamp_init() doesn't clear the bit, and it calls
skb_queue_head_init() without purging the queue, so are the skbs left on
priv->tx_skbs leaked as well?

> -		tx_swbd->skb = NULL;
> -	}
> +
> +	/* Like enetc_clean_tx_ring(), scrub the swbd so that no
> +	 * stale state is inherited when it is reused during xmit.
> +	 */
> +	memset(tx_swbd, 0, sizeof(*tx_swbd));

[Severity: High]
This isn't a bug introduced by this patch, but does enetc_free_tx_frame() in
drivers/net/ethernet/freescale/enetc/enetc.c leak the page owned by a pending
XDP_TX tx_swbd at this point in the series?

For an is_xdp_tx swbd, both xdp_frame and skb are NULL, so only the DMA unmap
runs. The memset() then clears tx_swbd->page, the last software reference to
the page.

This is reached for XDP_TX buffers still in the ring when enetc_close() or
enetc_reconfigure() calls:

enetc_free_rxtx_rings()
  enetc_free_tx_ring()
    enetc_free_tx_frame()

The increment from enetc_clean_rx_ring_xdp() isn't undone either:

	rx_ring->xdp.xdp_tx_in_flight += xdp_tx_bd_cnt;

Can the elevated count then throttle or block later RX refill, which is gated
by this check?

	if (cleaned_cnt > rx_ring->xdp.xdp_tx_in_flight)

This is resolved later in the series by "net: enetc: fix leak of pending
XDP_TX frames when going down", which adds an is_xdp_tx branch that frees the
page and decrements the counter, so no change seems to be needed here.

[Severity: High]
This is a pre-existing issue, but can the priv->tx_onestep_tstamp work run
while these swbds are being scrubbed, or after they are freed?

enetc_clean_tx_ring() in drivers/net/ethernet/freescale/enetc/enetc.c
schedules the work from NAPI. It doesn't appear to be cancelled or flushed in
enetc_stop(), enetc_close(), enetc_reconfigure() or enetc_pf_remove().

If a second Sync skb is waiting on priv->tx_skbs when the interface goes down:

CPU1                                    CPU2
enetc_clean_tx_ring()
  schedule_work(&priv->tx_onestep_tstamp)
                                        enetc_close()
                                          enetc_stop()
                                          enetc_free_rxtx_rings()
                                          enetc_assign_tx_resources(priv, NULL)
enetc_tx_onestep_tstamp()
  skb_dequeue(&priv->tx_skbs)
  enetc_start_xmit()
    enetc_map_tx_buffs()
      writes through tx_ring->tx_swbd

The worker holds the TX lock but teardown does not, and enetc_start_xmit()
checks neither ENETC_TX_DOWN nor the queue stopped state. Could this
dereference a NULL or freed tx_swbd?

On PF removal, free_netdev() in enetc_pf_remove()
(drivers/net/ethernet/freescale/enetc/enetc_pf.c) also frees the
enetc_ndev_priv containing the work_struct. Can work that is still pending
then touch freed memory?

Would cancel_work_sync(&priv->tx_onestep_tstamp), after NAPI is disabled and
before the rings are cleaned, address this?

[Severity: High]
This isn't a bug introduced by this patch, but can enetc_free_tx_frame() run
from teardown and from ndo_start_xmit() on the same tx_swbd at the same time?

enetc_stop() in drivers/net/ethernet/freescale/enetc/enetc.c does:

	if (ndev->netdev_ops->ndo_xdp_xmit)
		synchronize_net();

	netif_tx_stop_all_queues(ndev);

The grace period comes before the queues are stopped, and
netif_tx_stop_all_queues() doesn't wait for transmitters that are already
running. enetc_start_xmit() doesn't test ENETC_TX_DOWN, so a transmit can
start after synchronize_net() and still be running when enetc_reconfigure()
cleans the rings:

CPU1                                    CPU2
enetc_start_xmit()                      enetc_reconfigure()
                                          enetc_stop()
                                          enetc_free_rxtx_rings()
  enetc_unwind_tx_frame()                   enetc_free_tx_ring()
    enetc_free_tx_frame()                     enetc_free_tx_frame()

Xmit runs under the TX queue lock and teardown under RTNL. Can both sides see
tx_swbd->dma set and unmap the same buffer twice? Could the transmit also
write to the old tx_swbd and BD ring after enetc_assign_tx_resources() has
freed them?

enetc_reconfigure() is reachable on a running interface from
enetc_setup_xdp_prog(), and from enetc_hwtstamp_set() when RX timestamping is
toggled.

Would netif_tx_disable(), or stopping the queues before synchronize_net(),
close this window for the stack xmit path?

>  }

[ ... ]

> @@ -906,13 +907,7 @@ static int enetc_lso_hw_offload(struct enetc_bdr *tx_ring, struct sk_buff *skb)
>  	return count;
>  
>  dma_err:
> -	do {
> -		tx_swbd = &tx_ring->tx_swbd[i];
> -		enetc_free_tx_frame(tx_ring, tx_swbd);
> -		if (i == 0)
> -			i = tx_ring->bd_count;
> -		i--;
> -	} while (--count);
> +	enetc_unwind_tx_frame(tx_ring, count, i);

[Severity: Low]
This is a pre-existing issue, but could the kernel-doc of
enetc_unwind_tx_frame() in drivers/net/ethernet/freescale/enetc/enetc.c be
updated to match how it is called?

 * @count: Number of Tx buffer descriptors which need to be unmapped
 * @i: Index of the last successfully mapped Tx buffer descriptor

Callers pass the full range of prepared BDs, including header and extension
BDs that have no streaming DMA mapping. In enetc_lso_hw_offload(), if the
first mapping in enetc_lso_map_data() fails, count is 2 and i is the index of
the extension BD, and neither BD has tx_swbd->dma set.

The code handles this correctly, but the kernel-doc also doesn't mention that
every visited swbd is now zeroed.

>  
>  	return 0;
>  }

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261229020022.2017011-1-wei.fang%40oss.nxp.com
