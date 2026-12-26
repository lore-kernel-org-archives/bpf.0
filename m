Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798252011;
	b=T2ntSznMIpcdBSgRgSMB2XYov9wTzYIv2S4/QPZoSKcX8gtp3iKRhRHCIEwHIbkMOMQW
	 UNAb8fv+usykzKA+pb64lNtosAvWQ4IWns6BlrcMhdStrYxEdiCz8JTLCKFhXUMZvvbae
	 cxk8KeA4jf1+GqcMpSqQHB1Qh06UioXQdF0wMGOgViK4KW5yRSqvI/1QkvPWUFWwQ45GY
	 +OkS8zVyQwjDJ34MOqr+5YqadOA6cCZSr3U0dwFlWod1BBryCzPu+TY1qJF86gohOTioq
	 MuScPMbqQo9V0AXebG+yO/DLLxMzPZSPqG5gXBI5GdKcT0sc2OXFBmG0w89t53lFzcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798252011;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=JCdYI1d27RlLya2pHn7YimRRrMm3i1N0VN7lrEPm5Uk=;
	b=wA1x5UZoqbcRel3SIGzDuD+WayePYdF3j8sYZ4NWFxWnRfg/rhDnJu4U/LqmrXyT0Q0m
	 VqwTD5XLbJ/pw4YHN3MXDtiFkf8CZXuCWpZYEx92ebgp9jTcONABpfIkDP++kPYlaAFbb
	 MV7FKebvHMgLLY7BodV2fn2MjefZ/Amwj0BRIUXcDi7OVhMiK06mNLnVwIgnpZtLVIIt0
	 j27xNLkKKMFuVHupMrXbVecc3q6yQx5uL7FFwvJZ5BcB2gBSZT2c3bc1yyVxYikG12Gm3
	 aYyLtk7n/WQQ0iRdddfqSQhLtpFXRjRywS3FVk0K9Bkigl6h9n8E1WaG+V15Cr5VNsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GpZqzQ90;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FA19606A31A;
	Sat, 26 Dec 2026 02:26:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GpZqzQ90
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ED8D21F000D9;
	Sat, 26 Dec 2026 02:26:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798252011;
	bh=JCdYI1d27RlLya2pHn7YimRRrMm3i1N0VN7lrEPm5Uk=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=GpZqzQ90Gn4Em0acDcVPPhJ4DI42TdizR2uY1SNEwZYmO3X/YZIjN0MH12/Qq4189
	 YgTLEeiHAFaapBym5sXX9wNXLq6cWyl7zbfbv59Qosf+QTt+sLjkcfZhuNrjfUJ1NU
	 2MmYqQbKQjG7btsrmGgWgTilu6HGcweS2q+nASsgyvvcQvlCu83SxmRrjZYmyEF5Es
	 1hRADCd662OmT1HkjDyycFaM+IkzmHsmO+9Rc4nuEU1NfYUlrmv9WqD8mYhAFCwGdQ
	 lzNwkyXv8yCYsxLgogyxmmhebe7g+1lIOaGr/zXzN1OgnkJKzJQsv8qQWIAprQ5oAb
	 9SNYKNUM8tWRw==
Subject: Re: [PATCH net v3 1/8] net: ethernet: mtk_eth_soc: allocate DSA
 metadata before starting DMA
From: netdev-bot+sashiko@kernel.org
To: dormancygrace@gmail.com
Cc: nbd@nbd.name, lorenzo@kernel.org, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 matthias.bgg@gmail.com, angelogioacchino.delregno@collabora.com,
 linux@armlinux.org.uk, ast@kernel.org, daniel@iogearbox.net, hawk@kernel.org,
 john.fastabend@gmail.com, sdf@fomichev.me, sean.wang@mediatek.com, sr@denx.de,
 arinc.unal@arinc9.com, netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-mediatek@lists.infradead.org, john@phrozen.org, bpf@vger.kernel.org,
 igvtee@gmail.com, piotr@kubik.pl, linux-arm-kernel@lists.infradead.org
Date: Sat, 26 Dec 2026 02:26:49 +0000
Message-ID: <179825200951.179043.474475951409542612@kernel.org>
In-Reply-To: <20261223-mtk-eth-resource-fixes-v3-1-1d01af3e6104@gmail.com>
References: <20261223-mtk-eth-resource-fixes-v3-1-1d01af3e6104@gmail.com>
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

Critical: 0 · High: 1 (1) · Medium: 0 (1) · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] Real in this patch taken alone, but resolved by the end of the
  series.

Pre-existing issues:
- [High] This problem wasn't introduced by this patch, but mtk_cleanup()
  in drivers/net/ethernet/mediatek/mtk_eth_soc.c frees the netdevs…
- [Medium] This problem wasn't introduced by this patch, but mtk_remove()
  in drivers/net/ethernet/mediatek/mtk_eth_soc.c calls mtk_stop() at…

--

net: ethernet: mtk_eth_soc: allocate DSA metadata before starting DMA

This commit moves the DSA metadata allocation in mtk_open() ahead of the PHY
connection and DMA setup, so that an allocation failure on NETSYS v1 no longer
leaves the PHY attached and a DMA reference held. The allocation loop becomes
a new helper, mtk_dsa_metadata_init(), and the per-engine cache is kept so a
retry can reuse entries that were already allocated.

Link: https://lore.kernel.org/r/20261213-mt7620-dsa-rfc-draft-20261208-v5-3-04f79bebed10@gmail.com

> diff --git a/drivers/net/ethernet/mediatek/mtk_eth_soc.c b/drivers/net/ethernet/mediatek/mtk_eth_soc.c
> index 2acadebb036e5..31f056ff75ee0 100644
> --- a/drivers/net/ethernet/mediatek/mtk_eth_soc.c
> +++ b/drivers/net/ethernet/mediatek/mtk_eth_soc.c

[ ... ]

> @@ -3629,10 +3651,17 @@ static int mtk_open(struct net_device *dev)
>  	struct mtk_mac *mac = netdev_priv(dev);
>  	struct mtk_eth *eth = mac->hw;
>  	struct mtk_mac *target_mac;
> -	int i, err, ppe_num, mtu;
> +	int err, ppe_num, mtu;
>  
>  	ppe_num = eth->soc->ppe_num;
>  
> +	if (!mtk_is_netsys_v2_or_greater(eth) &&
> +	    mtk_uses_dsa(dev) && !eth->prog) {
> +		err = mtk_dsa_metadata_init(eth);
> +		if (err)
> +			return err;
> +	}
> +

[Severity: High]
Can this early return leave eth->dma_refcnt unbalanced for the callers that
stop and reopen a running MAC internally?

For ndo_open the new ordering looks correct, since IFF_UP is not set on
failure. However, mtk_xdp_setup() and mtk_pending_work() in mtk_eth_soc.c
call mtk_stop() and then mtk_open() with IFF_UP still set.

If metadata_dst_alloc() fails during that reopen, mtk_open() now returns
before taking a DMA reference. mtk_xdp_setup() restores only the program
pointer:

	err = mtk_open(dev);
	if (err) {
		rcu_assign_pointer(eth->prog, old_prog);

		return err;
	}

and mtk_pending_work() closes the device:

	if (mtk_open(eth->netdev[i])) {
		netif_alert(eth, ifup, eth->netdev[i],
			    "Driver up/down cycle failed\n");
		dev_close(eth->netdev[i]);
	}

In both cases dev_close() or a later ifdown reaches mtk_stop() a second time,
and it drops the reference unconditionally:

	if (!refcount_dec_and_test(&eth->dma_refcnt))
		return 0;

If a second MAC holds the last reference, would this free the shared rings
through mtk_dma_free()->mtk_tx_clean() while that MAC is still running and can
enter mtk_start_xmit()->mtk_tx_map()?

With a single MAC, does dma_refcnt underflow and saturate, so that later opens
skip mtk_start_dma()?

This needs a NETSYS v1 device with MTK DSA tagging, a failed GFP_KERNEL
allocation, and an eth->dsa_meta[] cache that is not fully populated at reopen
time. The cache can be empty if the MAC was first opened with XDP attached or
before the DSA switch was bound.

This appears to be resolved later in the series by these commits:

  net: ethernet: mtk_eth_soc: track DMA ownership per MAC
  net: ethernet: mtk_eth_soc: update XDP without reopening the MAC
  net: ethernet: mtk_eth_soc: gate TX on per-MAC DMA ownership

The first makes mtk_stop() return early when mac->dma_user is false. Could
that ownership check come before this patch, so the intermediate state is
balanced too?

[Severity: High]
This is a pre-existing issue and was not introduced by this patch, but can
mtk_pending_work() run on freed netdevs during driver removal?

mtk_cleanup() in mtk_eth_soc.c frees the netdevs before cancelling the work
items that use them:

	mtk_unreg_dev(eth);
	mtk_free_dev(eth);
	cancel_work_sync(&eth->pending_work);
	cancel_delayed_work_sync(&eth->reset.monitor_work);

mtk_free_dev() calls free_netdev() without clearing eth->netdev[i]. If a frame
engine reset is queued or running at that point, this check in
mtk_pending_work() dereferences a stale pointer:

	if (!eth->netdev[i] || !netif_running(eth->netdev[i]))
		continue;

mtk_stop() and mtk_open() could then be called on the same freed netdev.

Is the cancel order also reversed? mtk_hw_reset_monitor_work() can call
schedule_work(&eth->pending_work) after pending_work has been cancelled.

This appears to be resolved later in the series by "net: ethernet:
mtk_eth_soc: drain reset work before teardown", which disables the monitor
work and then pending_work before the netdevs are unregistered and freed.

[Severity: Medium]
This isn't a bug introduced by this patch, but does mtk_remove() drop
eth->dma_refcnt references that a MAC does not hold?

mtk_remove() in mtk_eth_soc.c stops every netdev that exists, whether or not
it is running:

	if (!eth->netdev[i])
		continue;
	mtk_stop(eth->netdev[i]);

For a MAC that was never opened, mtk_stop() has no matching reference to drop.

For a MAC that is up, IFF_UP stays set after this direct call, so mtk_stop()
runs again through:

mtk_remove()
  mtk_cleanup()
    mtk_unreg_dev()
      unregister_netdev()
        ndo_stop

Can this underflow dma_refcnt when the driver is unbound with an interface up,
or on a board where only some of the MACs are open? If a MAC that was never
opened is stopped first, could shared DMA also be torn down while the running
MAC's queues are still active?

This appears to be resolved later in the series by "net: ethernet:
mtk_eth_soc: unregister MACs together on removal", which removes the direct
mtk_stop() loop, and by the mac->dma_user check from "net: ethernet:
mtk_eth_soc: track DMA ownership per MAC".

>  	err = phylink_of_phy_connect(mac->phylink, mac->of_node, 0);
>  	if (err) {
>  		netdev_err(dev, "%s: could not attach PHY: %d\n", __func__,

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261223-mtk-eth-resource-fixes-v3-0-1d01af3e6104%40gmail.com
