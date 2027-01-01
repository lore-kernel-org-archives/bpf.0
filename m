Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798779661;
	b=OEBFtmL+NB/r76XhnF6+lT2W4/DaOEuV8B1hRPHxhIu+Gdug+lSdxoEWT3apOof+F9bL
	 1yI0HORugNgl0oVaMot1tK2WL3GWWFzp/SuaiT2gbCEUGLJgDdDcG/SuxgkDNKHNmbDVp
	 tHsbW8CeSDzpK8Be6vlo2TA89kgUXgODFfLYW/iVil80C5RoFOA1qTOwKuPLP/BDnXr3V
	 Du9fBn0kHEtO7d0fQhHG9Ne5/Q+qELbu+uDQ9WOE7d2p/gtviQTutuET/lQIX8ydLuiy6
	 M2zcW+/Ap1VMYa1YJajzxdqpkKFEALjMiGm0yBHRCwfuM4vQ9n7x6NF+aMFjiJk6qVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798779661;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=S06nxbonVo5vLQ6DR2xgqKunAkNUEnJ+s1SWVfzoBsI=;
	b=lVXVV+H1jblfqSOSKlSIccz2YhieJ/y/D2KCKv25+2f4bduysr//Cvqq8Owkdp1tYfg2
	 wR8uBZFAO6pFp3N1kbHq96+Dig7OX0MZMt8PRS63A58+1qhOfDua7SvtVRtLvXddldjMJ
	 DcmPPk1BrYgh5fqh0APnxwcuOLjUMra1AJ0M9IeBXCksLvuFQu4WevK5uGzxmlVRo42Vd
	 VP+JC1RLixXEoK+yCegMpMfKie3qT1uEtdP7T1WmYPiS6M33bWLYmT+oAL51XNmC40aqo
	 1Y1CbX3e5nikdemtaJ1slr08QISPbF+WVgADmgRKUmG9WL2WP/T7ny7WBsUKXrhZDFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PC8AZhER;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08B7A606A68F;
	Fri,  1 Jan 2027 05:01:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PC8AZhER
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B42661F000CA;
	Fri,  1 Jan 2027 05:00:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798779660;
	bh=S06nxbonVo5vLQ6DR2xgqKunAkNUEnJ+s1SWVfzoBsI=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=PC8AZhER8wJPLfC7SeN8lk8q55Wb1RHzHSmfWJAgnQodWCdNLC3JG4Nc07xa5e9rt
	 /I4DqDcf61L45cImKZnShb/h/MGBHz055ZahvQnrou/EsV0OzAsDkgoq6MeTSprVGM
	 Vb1vf9ItGXNAvgb3b89jHWS12VHQE9+3vnX5iUwks3eJsqdHsXEcWJigZ3TtZh8fUl
	 KQuFgT9fMu+IikfWbVzVI/JNZEthVmbE59vfzKkWpvKGSij+Qh7cfVSd74IHJyEdFw
	 C2pTrXBjSEyQvG22qgcS/d7Kg01fApQ23/Cfo66mcIj7xnZqkfR/0YS0lD6TOJO8TC
	 ex4BVhCqlaNLw==
Subject: Re: [PATCH net 06/11] net: enetc: ensure enetc_xdp_xmit() calls
 enetc_update_tx_ring_tail()
From: netdev-bot+sashiko@kernel.org
To: wei.fang@oss.nxp.com
Cc: claudiu.manoil@nxp.com, vladimir.oltean@nxp.com, xiaoning.wang@nxp.com,
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, ast@kernel.org, daniel@iogearbox.net,
 hawk@kernel.org, john.fastabend@gmail.com, sdf@fomichev.me, wei.fang@nxp.com,
 imx@lists.linux.dev, netdev@vger.kernel.org, bpf@vger.kernel.org
Date: Fri, 01 Jan 2027 05:00:59 +0000
Message-ID: <179877965933.2435140.10416005564514928534@kernel.org>
In-Reply-To: <20261229020022.2017011-7-wei.fang@oss.nxp.com>
References: <20261229020022.2017011-7-wei.fang@oss.nxp.com>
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

Critical: 0 · High: 0 (1) · Medium: 2 (1) · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The new doorbell condition in enetc_xdp_xmit(), `(flags &
  XDP_XMIT_FLUSH) || (k && k < num_frames)`, still rings no doorbell…
- [Medium] In enetc_xdp_xmit(), a call with XDP_XMIT_FLUSH that finds
  ENETC_TX_DOWN set or the carrier down sets err = -ENETDOWN and jumps…

Pre-existing issues:
- [High] This problem wasn't introduced by this patch, but the XDP TX
  rings have two producers with no common lock.
- [Medium] This problem wasn't introduced by this patch, but
  bq_xmit_all() in kernel/bpf/devmap.c loses the XDP_XMIT_FLUSH request…

--

net: enetc: ensure enetc_xdp_xmit() calls enetc_update_tx_ring_tail()

This commit changes the doorbell condition in enetc_xdp_xmit() so that the TX
ring tail is updated on an explicit flush, or when only part of a non-flush
batch was queued. It also removes xdp_tx_frm_cnt, which always equals k once
the loop exits.

> diff --git a/drivers/net/ethernet/freescale/enetc/enetc.c b/drivers/net/ethernet/freescale/enetc/enetc.c
> index 43d07d43c973e..60480ae0d7799 100644
> --- a/drivers/net/ethernet/freescale/enetc/enetc.c
> +++ b/drivers/net/ethernet/freescale/enetc/enetc.c
> @@ -1874,8 +1874,8 @@ int enetc_xdp_xmit(struct net_device *ndev, int num_frames,
>  	struct enetc_ndev_priv *priv = netdev_priv(ndev);
>  	struct skb_shared_info *shinfo;
>  	struct enetc_bdr *tx_ring;
> -	int xdp_tx_bd_cnt, i, k;
> -	int xdp_tx_frm_cnt = 0;
> +	int xdp_tx_bd_cnt;
> +	int i, k = 0;
>  	int err = 0;
>  
>  	tx_ring = priv->xdp_tx_ring[smp_processor_id()];

[Severity: High]
This is a pre-existing issue, but can two producers end up using the same XDP
TX ring at the same time here?

enetc_xdp_xmit() picks the ring by current CPU, while the XDP_TX case in
enetc_clean_rx_ring_xdp() picks it by RX ring index:

	tx_ring = priv->xdp_tx_ring[rx_ring->index];

These are only exclusive if RX ring N is always polled on CPU N. The driver
sets an initial affinity with irq_set_affinity_hint() in enetc_setup_irqs(),
but userspace can change it, and threaded NAPI can run on another CPU.

On PREEMPT_RT without CONFIG_PREEMPT_RT_NEEDS_BH_LOCK, two NAPI contexts can
also interleave on one CPU with the default affinity.

For example, with RX ring 0 polled on CPU 1:

CPU0
enetc_xdp_xmit()
   enetc_xdp_tx(xdp_tx_ring[0])

CPU1
enetc_clean_rx_ring_xdp()
   enetc_xdp_tx(xdp_tx_ring[0])

Both can read the same tx_ring->next_to_use, fill the same descriptor and
tx_swbd slots, and then store their own next_to_use. enetc_lock_mdio() only
takes enetc_mdio_lock for reading, and only when enetc_has_err050089 is
enabled, so it doesn't serialize them.

Would this leak the DMA mapping and the page or xdp_frame of the overwritten
tx_swbd entry, and could next_to_use and the hardware producer index move
backwards? If the lost entry was an XDP_TX one, it looks like
rx_ring->xdp.xdp_tx_in_flight is never decremented for it either.

The commit "net: enetc: consistently track dropped frames in
enetc_xdp_xmit()" in this series acknowledges that both paths can use the
same ring concurrently and leaves serialization to a separate patch, but no
patch in the series adds it. Could both producers take a per-ring lock, for
example __netif_tx_lock() on the matching queue?

> @@ -1910,22 +1910,20 @@ int enetc_xdp_xmit(struct net_device *ndev, int num_frames,
>  						    &xdp_redirect_arr[i]);
>  			break;
>  		}
> -
> -		xdp_tx_frm_cnt++;
>  	}
>  
> -	if (unlikely((flags & XDP_XMIT_FLUSH) || k != xdp_tx_frm_cnt))
> +	if (unlikely((flags & XDP_XMIT_FLUSH) || (k && k < num_frames)))
>  		enetc_update_tx_ring_tail(tx_ring);

[Severity: Medium]
Why is k == 0 excluded from the non-flush case? When a call without
XDP_XMIT_FLUSH breaks on its first frame, this still doesn't ring the
doorbell, even though earlier batches may have left descriptors pending.

devmap submits each full bulk queue without the flush flag:

kernel/bpf/devmap.c:bq_enqueue() {
    ...
	if (unlikely(bq->count == DEV_MAP_BULK_SIZE))
		bq_xmit_all(bq, 0);
    ...
}

If enetc_xdp_xmit() accepts all of those frames, k == num_frames and
tx_ring->next_to_use advances without a tail write. If the next non-flush
batch then fails on frame 0, the earlier descriptors remain invisible to the
hardware.

Frame 0 can fail because enetc_xdp_tx() finds too few free descriptors,
because of a DMA mapping error, or because nr_frags + 1 is greater than
ENETC_MAX_SKB_FRAGS.

The flush from __dev_flush() normally bounds the delay, but that flush may
not reach the doorbell in the cases described in the next two comments. If
the ring is full of unannounced descriptors at that point, later non-flush
calls would also break at k == 0 and could not restart it.

Would testing k < num_frames without the k && term work here, at the cost of
an occasional redundant tail write? Otherwise, could the commit message
explain why k == 0 is excluded?

[Severity: Medium]
This is a pre-existing issue, but can the XDP_XMIT_FLUSH request be lost
before it reaches this check?

If a program attached to the devmap entry drops every frame of the final
bulk, bq_xmit_all() skips ndo_xdp_xmit():

kernel/bpf/devmap.c:bq_xmit_all() {
    ...
	if (bq->xdp_prog) {
		to_send = dev_map_bpf_prog_run(bq->xdp_prog, bq->q, cnt, dev, bq->dev_rx);
		if (!to_send)
			goto out;
	}
    ...
}

__dev_flush() then unlinks the queue without retrying. Any batch that
enetc_xdp_xmit() accepted in full earlier in the same NAPI poll with
flags == 0 would stay unannounced until a later doorbell on the same ring.

The root cause is in the devmap core, so could this affect any driver that
defers its doorbell until XDP_XMIT_FLUSH?

>  
>  	enetc_unlock_mdio();
>  
>  out:

[Severity: Medium]
The commit message says:

    Ring the doorbell on an explicit flush even if no frames were queued
    in this call, so descriptors from earlier batches reach the hardware.

Does this hold for the -ENETDOWN exit at the top of enetc_xdp_xmit()? It
jumps to this label, past the only enetc_update_tx_ring_tail() call in the
function, regardless of XDP_XMIT_FLUSH:

	if (unlikely(test_bit(ENETC_TX_DOWN, &priv->flags) ||
		     !netif_carrier_ok(ndev))) {
		err = -ENETDOWN;
		goto out;
	}

The link can drop, or enetc_stop() can set ENETC_TX_DOWN, between an accepted
flags == 0 batch and the flush call in the same NAPI poll:

bq_enqueue()
   bq_xmit_all(bq, 0)
      enetc_xdp_xmit()          <- frames queued, no tail write

                                <- carrier lost or ENETC_TX_DOWN set

__dev_flush()
   bq_xmit_all(bq, XDP_XMIT_FLUSH)
      enetc_xdp_xmit()          <- returns -ENETDOWN, no tail write

__dev_flush() unlinks the queue regardless of the result, so the flush isn't
repeated. The accepted xdp_frames then stay DMA-mapped until a later doorbell
on that ring.

Recovery doesn't seem to publish them either. enetc_pl_mac_link_up() doesn't
write the ring tails. The coalescing update in enetc_ethtool.c calls
enetc_stop() and then enetc_start() without freeing or re-initialising the
rings, and enetc_enable_txbdr() only sets the enable bit.

Could the carrier-down case honour the flush before returning? For
ENETC_TX_DOWN, would the pending descriptors need to be published or
reclaimed in the stop/start path instead?

> -	atomic_long_add(xdp_tx_frm_cnt, &tx_ring->stats.xdp_tx);

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261229020022.2017011-1-wei.fang%40oss.nxp.com
