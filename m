Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798779653;
	b=AT0UQFm4dIDUxlbsDpMq6z84rb0K9w2QUGuxHYLKxl9FGGG27gisNwyayC0Rowbtys/Q
	 v1sotZND47zC9dFDp4w5oDjI2t9XWCqe9AXNEaYA8mmjR2/XgN3DHbMCJHjxPdydXNdtm
	 FOWBFRgWFpE4bo7kEDhhUGcVCcnw8YSi969juSgW/+n+UG8YhWtESLHITLvCZF9G8dojU
	 Aryaq08LE47GY8xKxMe1bGD74Fdyb0VIhdD6lCMIAVgLSWtZ6jULXrdLQOcoIMHskI9Cd
	 zI5zUBnU/S8pdx2e8+a5IKuYiEP//V4bwAJEtLcBJTU/CurHP5AGtEPZhwGsXQ6yx7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798779653;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=+35EX3mg8A2fiP8Nj5dMOmGppHU8cWHAgJpbcPYroOI=;
	b=DMfQfNwidPiQalR1vVphvIrKhMvyLVds1zYUpZDkSCi6mvDr1llzT6vPmCf9Cpb+oZsZ
	 1fwyotoIzeIRA+0tZw09PIlbwoY8/JuXfuN4X0g10n2XAXUglkYeP4VVB5ideyKWld1pU
	 kbkFhEew6+hzr/evklo6400FiI5yM/CtlMH5dxDbiEudhs9lL4VMs9Pau8hKb7FFGc4kS
	 LTT8WV1NL49fPZPApeB7B3joYbBr4OgZ1AUEpiOx7GQAbcJHHfPV05Fg+CKdIaq//PgNO
	 WReRa/XBfF1KTJiBBrkO4jWEDr9x7hMq+BFi7/DTV1Lhf4PVbgJhQq89KEEvAcCFkrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RRCqHAml;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D56A606A31F;
	Fri,  1 Jan 2027 05:00:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RRCqHAml
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3B5F71F000C4;
	Fri,  1 Jan 2027 05:00:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798779653;
	bh=+35EX3mg8A2fiP8Nj5dMOmGppHU8cWHAgJpbcPYroOI=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=RRCqHAmlWfRPHAtY+8qfvHa6o304mbwwbWxAgxZqo1rMGMCHE7Lg5sdx7CtLJ+zb/
	 sB3zJWjFjEyaUSODqKtcRsv3zcE46ifSwyD/jUpEjCdsnOWdeJiOVQudeXXBDXdJ20
	 xQV/TndgvYH9c6yM8wYup9gNvulx1zvtVURqsTon+g0pK3F8MSm1fyleK42ohqab0/
	 qISlGpqtZAmK4fDEdACO+SNqAq70hPVK4Ms8W0G0uEl5wM5De4YZEILLqY6R0uyIb1
	 av44p0iSajVR4B+CAJd+P5MDaS1ViZwbzQe/BEe/OlPE3zYgqJedFBYuSzsfuRaton
	 mYJ9bCEeV2TMQ==
Subject: Re: [PATCH net 01/11] net: enetc: make enetc_stop() wait for pending
 ndo_xdp_xmit()
From: netdev-bot+sashiko@kernel.org
To: wei.fang@oss.nxp.com
Cc: claudiu.manoil@nxp.com, vladimir.oltean@nxp.com, xiaoning.wang@nxp.com,
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, ast@kernel.org, daniel@iogearbox.net,
 hawk@kernel.org, john.fastabend@gmail.com, sdf@fomichev.me, wei.fang@nxp.com,
 imx@lists.linux.dev, netdev@vger.kernel.org, bpf@vger.kernel.org
Date: Fri, 01 Jan 2027 05:00:51 +0000
Message-ID: <179877965178.2435140.7266617167164512530@kernel.org>
In-Reply-To: <20261229020022.2017011-2-wei.fang@oss.nxp.com>
References: <20261229020022.2017011-2-wei.fang@oss.nxp.com>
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

- [Low] The comment added in enetc_stop() says synchronize_net() waits
  for in-flight .ndo_xdp_xmit() calls "to observe ENETC_TX_DOWN".

Pre-existing issues:
- [High] This problem wasn't introduced by this patch, but enetc_stop()
  still does not wait for in-flight ndo_start_xmit() callers.
- [High] This problem wasn't introduced by this patch, but the
  tx_onestep_tstamp work item is never cancelled or flushed, and…
- [High] This problem wasn't introduced by this patch, but on devices
  without ndo_xdp_xmit (VFs and the ENETC v4 PF) the new grace period is…
- [Medium] This problem wasn't introduced by this patch, but an
  enetc_stop()/enetc_start() cycle without enetc_setup_bdrs() loses the…

--

net: enetc: make enetc_stop() wait for pending ndo_xdp_xmit()

This commit adds a synchronize_net() call to enetc_stop() after
ENETC_TX_DOWN is set, for devices that implement ndo_xdp_xmit. The grace
period keeps enetc_close() and enetc_reconfigure() from freeing or replacing
the TX ring resources while a concurrent enetc_xdp_xmit() still uses them.

> diff --git a/drivers/net/ethernet/freescale/enetc/enetc.c b/drivers/net/ethernet/freescale/enetc/enetc.c
> index 0a0d23b31a39b..d3f97c5d6887c 100644
> --- a/drivers/net/ethernet/freescale/enetc/enetc.c
> +++ b/drivers/net/ethernet/freescale/enetc/enetc.c
> @@ -3147,6 +3147,10 @@ void enetc_stop(struct net_device *ndev)
>  
>  	set_bit(ENETC_TX_DOWN, &priv->flags);
>  
> +	/* Wait for in-flight .ndo_xdp_xmit() calls to observe ENETC_TX_DOWN */

[Severity: Low]
This isn't a functional problem, but is the wording of this comment in
enetc_stop() accurate? In enetc.c, enetc_xdp_xmit() tests the flag only once,
at function entry:

	if (unlikely(test_bit(ENETC_TX_DOWN, &priv->flags) ||
		     !netif_carrier_ok(ndev)))
		return -ENETDOWN;

The in-flight calls that make the wait necessary have already passed this
test, so they never observe the flag. synchronize_net() works here because it
waits for those calls to finish, while later calls see the flag and return
-ENETDOWN.

Would something like this describe it better?

	/* Wait for in-flight .ndo_xdp_xmit() calls which may have missed
	 * ENETC_TX_DOWN to finish. New calls will see it and bail out.
	 */

> +	if (ndev->netdev_ops->ndo_xdp_xmit)
> +		synchronize_net();

[Severity: High]
This is a pre-existing issue, but can the unlocked ENETC_TX_DOWN test in
enetc_clean_tx_ring() (enetc.c) still race with enetc_stop() on devices
without ndo_xdp_xmit, such as VFs and the ENETC v4 PF? The new grace period is
skipped there.

If a subqueue was stopped earlier because its ring was full:

CPU A                                CPU B
                                     enetc_clean_tx_ring()
                                       __netif_subqueue_stopped() is true
                                       test_bit(ENETC_TX_DOWN) is false
enetc_stop()
  set_bit(ENETC_TX_DOWN)
  netif_tx_stop_all_queues()
                                       netif_wake_subqueue()

napi_disable() then waits for the poll to end, but nothing stops the queue
again.

Can the stack then keep entering enetc_start_xmit() while enetc_reconfigure(),
reached from enetc_hwtstamp_set(), frees and replaces the TX rings?

On devices that do have ndo_xdp_xmit, the new synchronize_net() closes this
window as a side effect. Would making it unconditional cover the other devices
as well?

> +
>  	netif_tx_stop_all_queues(ndev);

[Severity: High]
This isn't a bug introduced by this patch, but does anything in enetc_stop()
wait for in-flight ndo_start_xmit() callers?

netif_tx_stop_all_queues() only sets the stopped bits and takes no TX queue
lock, and enetc_start_xmit() in enetc.c never tests ENETC_TX_DOWN. The new
synchronize_net() runs before the queues are stopped, and is skipped when
ndo_xdp_xmit is NULL, so it does not cover this sequence:

CPU A                                CPU B
enetc_reconfigure()
  enetc_stop()
    set_bit(ENETC_TX_DOWN)
    synchronize_net() (if called)
                                     sees the queue running
                                     enetc_start_xmit()
                                       tx_ring = priv->tx_ring[...]
    netif_tx_stop_all_queues()
  enetc_free_rxtx_rings()
  enetc_assign_tx_resources()
                                       writes through tx_ring

enetc_reconfigure() is reached on a running interface from
enetc_hwtstamp_set() and enetc_setup_xdp_prog(), without the qdisc
deactivation that precedes ndo_stop.

Can enetc_start_xmit() then use bd_base, tx_swbd or tso_headers after they
have been freed, or corrupt the state of the newly assigned ring?

A late transmitter could also advance TBPIR after enetc_wait_bdrs() saw the
ring idle, so that the ring is disabled with PI != CI. On ENETC v1,
enetc_setup_txbdr() does not clear that difference, so the new ring would
inherit it.

Would netif_tx_disable(), or an unconditional synchronize_net() after stopping
the queues and before enetc_wait_bdrs(), close the qdisc transmit side?

[Severity: High]
This is a pre-existing issue, but should the tx_onestep_tstamp work also be
cancelled, and priv->tx_skbs purged, when the interface is stopped,
reconfigured, closed or removed?

With one-step Sync timestamping enabled and a second Sync skb waiting in
priv->tx_skbs, enetc_clean_tx_ring() schedules the work when the first one
completes. The worker in enetc.c then transmits without checking
ENETC_TX_DOWN, the queue state or whether the rings still exist:

enetc_tx_onestep_tstamp() {
	...
	skb = skb_dequeue(&priv->tx_skbs);
	if (skb)
		enetc_start_xmit(skb, priv->ndev);
	...
}

If enetc_close() or enetc_reconfigure() runs before the worker does, can
enetc_start_xmit() use freed or NULL bd_base and tx_swbd pointers? The new
synchronize_net() doesn't help here, since work that has not started yet is
not an RCU reader.

There are a few related cases:

On removal, enetc_pf_remove() in enetc_pf.c calls free_netdev(). Can the
work_struct embedded in netdev_priv() still be pending at that point?

On the next enetc_open(), enetc_tx_onestep_tstamp_init() runs INIT_WORK() and
skb_queue_head_init() again. Does this leak any skbs left in priv->tx_skbs,
and can it re-initialise pending work?

enetc_free_tx_frame() can free an unreaped one-step skb without clearing
ENETC_TX_ONESTEP_TSTAMP_IN_PROGRESS or scheduling the work. Would every later
one-step Sync packet then be queued and never sent?

>  
>  	enetc_disable_rx_bdrs(priv);

[Severity: Medium]
This isn't a bug introduced by this patch, but does an enetc_stop() and
enetc_start() cycle without enetc_setup_bdrs() lose the TX ring priority and
VLAN insertion settings in TBMR?

Further down in enetc_stop(), enetc_disable_tx_bdrs() calls
enetc_disable_txbdr() (enetc.c), which clears PRIO and VIH along with EN:

	/* disable EN bit on ring */
	enetc_txbdr_wr(hw, idx, ENETC_TBMR, 0);

enetc_enable_txbdr() then only restores EN:

	tbmr = enetc_txbdr_rd(hw, idx, ENETC_TBMR);
	tbmr |= ENETC_TBMR_EN;
	enetc_txbdr_wr(hw, idx, ENETC_TBMR, tbmr);

enetc_set_coalesce() in enetc_ethtool.c does this on a running interface when
the interrupt mode or tx_ictt changes:

	if (netif_running(ndev) && changed) {
		...
		enetc_stop(ndev);
		enetc_start(ndev);
	}

After such an ethtool -C change, can the hardware no longer match
tx_ring->prio or NETIF_F_HW_VLAN_CTAG_TX?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261229020022.2017011-1-wei.fang%40oss.nxp.com
