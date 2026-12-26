Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798252015;
	b=DtxmkscJnZ4FfGdpmbOt8n6D0Kfj2cMuR5ya+iZqYCshDAhjMkxaFHV6jCMlefIKr1jk
	 StIlCVUHhpViHXWcqsdNv3JbPY7C7ql3CmAM3M+cwyqdZSkn8FORcGoNT7JoRnBjs4DLl
	 idS9wDlTcwoK78wZna4gDYStLyfT47086HjGeOigf9FnoDwhhw4Vfx0RNPbz+A5iZ2GW9
	 wgn4g1o+QW19Ru3fQIUzmelXnbnRtWuNNV5IDh0fR/lBzWvb9kOhI/7KHVCfqHL5tpa6h
	 IW1MmaFgfHPgeg+gF6qQ7uFM1rl3Wtfr7QZBn4dmPoyG04q9QjvizjsJmay9JGWv01g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798252015;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Nsw/CYX71A6nILv+fkxNs7h0zf17iwJOrAiBzO19gUk=;
	b=5tiHFpa36DfhQS4nM9NaFd9XVMZh9qTdcFNi91YCUM3yZQ9VKgjcSzgQqgGXfMv0t7/e
	 XJhGrdTp6dbIc5c9DnAv8LfWChnoXQix3VL8iY4uimCqPgkxTzaqC0asLRhMq71otn0LJ
	 DaRjfub5IGQmc1q2WL+u1t8sFtSovMQsk5qVh9J+3ARX9jp0ZReLgxo41yPEYBWQCx1fW
	 SAoLEhUvyYDg5ruzT51nAIQWVLez598xtx3/HL7aVUuhKPjqeH9e4Q/9vQxafaSRsOj6c
	 0WyfEexq2TXmw9xeHDCnGIKzv48clBCDy7aNwPVPzRhF7DvI5FjI5nKnkhOu03xZKgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=meq53vOd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8390D606A326;
	Sat, 26 Dec 2026 02:26:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=meq53vOd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C93E71F000D9;
	Sat, 26 Dec 2026 02:26:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798252015;
	bh=Nsw/CYX71A6nILv+fkxNs7h0zf17iwJOrAiBzO19gUk=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=meq53vOdXHy1OpDQQk21sED32DHdiMkRUoW28pQ4VYoDS1gARKLdPauMk7HOiUCRE
	 810BjmdhPyPkXtJnX3h2kRVW3/JpZMSw6IV1p4A/rZAPlgp3pPwo9sANMGpK0HQ0AZ
	 qZIt+DpxbUK/jB4rN1n2qm7isnjUOvu/Or2vzZJE0Dr9FFnCyAPeZUw2c8Cto4M2rr
	 MUAJZSDiC2qiUx1fXpwpZ39lVw+34O0gPjHKiU+1RokeziZR9zFDGO7f9Uw8ZzmhKF
	 zMOZWvRcQSSqoyQYRVGz9sMp6gS1gOio42nxzqrDmKUfCCic3afgqGFIdzXOLzgtjU
	 EP4lIIehG3Gng==
Subject: Re: [PATCH net v3 5/8] net: ethernet: mtk_eth_soc: unregister MACs
 together on removal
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
Date: Sat, 26 Dec 2026 02:26:53 +0000
Message-ID: <179825201336.179043.13233003784945196985@kernel.org>
In-Reply-To: <20261223-mtk-eth-resource-fixes-v3-5-1d01af3e6104@gmail.com>
References: <20261223-mtk-eth-resource-fixes-v3-5-1d01af3e6104@gmail.com>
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

Critical: 0 · High: 0 (5) · Medium: 1 (1) · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The commit message does not match the change.
- [Low] The comment in mtk_stop() says "Removal can also stop a MAC that
  is already down." This patch removes the unconditional mtk_stop() loop…

Pre-existing issues:
- [High] This problem wasn't introduced by this patch, but mtk_remove()
  calls mtk_wed_exit() without detaching or stopping an attached WED…
- [High] This problem wasn't introduced by this patch, but mtk_remove()
  never destroys the PPE rhashtables.
- [High] This problem wasn't introduced by this patch, but mtk_remove()
  never removes the PPE debugfs files.
- [High] This problem wasn't introduced by this patch, but mtk_wed_exit()
  clears hw_list[] and frees each struct mtk_wed_hw without taking…
- [High] This problem wasn't introduced by this patch, but RTNL and the
  WED hw_lock are taken in opposite orders.
- [Medium] This problem wasn't introduced by this patch, but teardown
  ignores hardware stop timeouts.

--

net: ethernet: mtk_eth_soc: unregister MACs together on removal

This patch replaces the direct mtk_stop() and phylink_disconnect_phy() loop
in mtk_remove() with a single batched unregister of all MACs under RTNL. It
also reorders the rest of mtk_remove() so that the WED, SGMII and clock
teardown run after the MACs have been unregistered.

> mtk_remove() directly calls mtk_stop() and
> phylink_disconnect_phy() without RTNL, then unregisters each MAC.
> The first unregister runs ndo_uninit() while a sibling may still
> be using shared DMA and IRQs. A concurrent reset or userspace
> link change can also overlap the direct stop.
>
> Drain reset work before teardown. Collect the registered MACs
> and unregister them under RTNL in one batch. The netdev core
> closes every MAC before running ndo_uninit() on the first one.

[Severity: Medium]
Does this description match the change to mtk_remove() in
drivers/net/ethernet/mediatek/mtk_eth_soc.c?

The message says "Drain reset work before teardown", but the
mtk_stop_reset_work(eth) call is an unchanged context line here. It was
added by the preceding patch, "net: ethernet: mtk_eth_soc: drain reset work
before teardown".

The old code also stopped every MAC before the first unregister. Should the
message say that a sibling can only be active at that point if it was
reopened after the unlocked stop loop?

The teardown reordering is not mentioned either:

  - mtk_hw_deinit() moves from before unregistration to the very end
  - mtk_wed_exit() moves from before to after unregistration
  - mtk_sgmii_destroy() moves to after mtk_free_dev()

The new design depends on that order. ndo_stop now runs inside
unregister_netdevice_many() and needs live clocks and PCS instances, and
mtk_uninit() writes the IRQ mask registers. Before this patch, those
mtk_uninit() writes happened after mtk_hw_deinit() had disabled the clocks.

Could the message describe these ordering requirements, and also note that
the mtk_probe() failure path changes behaviour because it shares
mtk_unreg_dev()?

> diff --git a/drivers/net/ethernet/mediatek/mtk_eth_soc.c b/drivers/net/ethernet/mediatek/mtk_eth_soc.c
> index a9926a29e0623..5fb4631b2a4d6 100644
> --- a/drivers/net/ethernet/mediatek/mtk_eth_soc.c
> +++ b/drivers/net/ethernet/mediatek/mtk_eth_soc.c
> @@ -4563,21 +4563,21 @@ static void mtk_stop_reset_work(struct mtk_eth *eth)
>  	disable_work_sync(&eth->pending_work);
>  }
>  
> -static int mtk_unreg_dev(struct mtk_eth *eth)
> +static void mtk_unreg_dev(struct mtk_eth *eth)
>  {
> +	LIST_HEAD(unreg_list);
>  	int i;
>  
> +	/* All MACs must stop before ndo_uninit masks shared IRQs. */
> +	rtnl_lock();

[ ... ]

> +		if (dev && dev->reg_state == NETREG_REGISTERED)
> +			unregister_netdevice_queue(dev, &unreg_list);
>  	}
> -
> -	return 0;
> +	unregister_netdevice_many(&unreg_list);
> +	rtnl_unlock();
>  }

[Severity: High]
This is a pre-existing issue and was not introduced by this patch, but can
RTNL and the WED hw_lock deadlock against each other during removal?

The two locks are taken in opposite orders:

CPU0                              CPU1
mtk_wed_attach()                  mtk_pending_work()
  mutex_lock(&hw_lock);             rtnl_lock();
  mtk_eth_set_dma_device()          mtk_wed_fe_reset()
    rtnl_lock();                      mutex_lock(&hw_lock);

The attach side takes RTNL when the ethernet node is DMA coherent, which is
the case in mt7622.dtsi. __mtk_wed_detach() has the same order when dma_dev
differs from eth->dev.

If these interleave, mtk_remove() would then block forever in
mtk_stop_reset_work():

	disable_work_sync(&eth->pending_work);

There also seems to be an indirect path from mtk_unreg_dev() itself. With
RTNL held, closing a MAC can flush the flow offload delete work, and that
work needs hw_lock:

mtk_unreg_dev()
  unregister_netdevice_many()
    nf_flow_table_cleanup()
      nf_flow_table_offload_flush()
        waits for mtk_flow_offload_destroy()
          mtk_wed_flow_remove()
            mutex_lock(&hw_lock);

If an attach or detach holds hw_lock while waiting for RTNL, can any of these
tasks make progress?

[ ... ]

> @@ -5461,28 +5452,17 @@ static int mtk_probe(struct platform_device *pdev)
>  static void mtk_remove(struct platform_device *pdev)
>  {
>  	struct mtk_eth *eth = platform_get_drvdata(pdev);
> -	struct mtk_mac *mac;
> -	int i;
>  
>  	mtk_stop_reset_work(eth);
> -
> -	/* stop all devices to make sure that dma is properly shut down */
> -	for (i = 0; i < MTK_MAX_DEVS; i++) {
> -		if (!eth->netdev[i])
> -			continue;
> -		mtk_stop(eth->netdev[i]);
> -		mac = netdev_priv(eth->netdev[i]);
> -		phylink_disconnect_phy(mac->phylink);
> -	}
> -
> +	mtk_unreg_dev(eth);

[Severity: Low]
This isn't a runtime bug, but is the comment in mtk_stop() in mtk_eth_soc.c
now stale?

	/* Recovery can close a MAC after a failed reopen. Removal
	 * can also stop a MAC that is already down.
	 */
	if (!mac->dma_user)
		return 0;

The second sentence described the mtk_stop() loop removed here. Removal now
goes through unregister_netdevice_many(), and netif_close_many() in
net/core/dev.c drops devices without IFF_UP before ndo_stop is called. A MAC
that is administratively down no longer reaches mtk_stop() during removal.

The check is still needed for the failed reopen case, so could just the
second sentence be dropped?

>  	mtk_wed_exit();

[Severity: High]
This isn't a bug introduced by this patch, but what happens here if a WED
client is still attached when the ethernet driver is unbound?

mtk_wed_exit() in drivers/net/ethernet/mediatek/mtk_wed.c frees every struct
mtk_wed_hw without checking hw->wed_dev, and it calls neither mtk_wed_stop()
nor __mtk_wed_detach(). The WLAN driver keeps the pointer that
mtk_wed_attach() stored:

	dev->hw = hw;

mtk_wed_attach() only takes a module reference, which does not prevent a
sysfs unbind. A later WLAN removal would then do:

mtk_wed_device_detach()
  mtk_wed_detach()
    __mtk_wed_detach()
      mtk_eth_set_dma_device(hw->eth, hw->eth->dev);

Is that a use-after-free of hw, and then of hw->eth and the netdevs freed by
mtk_free_dev()?

mtk_wed_setup_tc_block_cb() looks exposed in the same way, since flow blocks
on the WLAN netdev remain registered and dereference hw->eth.

The WED and WDMA engines also appear to be left running when mtk_hw_deinit()
gates the frame engine clocks. Should an attached client be detached or
stopped before this point?

[Severity: High]
This is another pre-existing issue that the patch does not introduce, but can
mtk_wed_exit() race with a WED operation that is already in progress?

mtk_wed_exit() clears hw_list[] and frees each entry without taking hw_lock.
Its synchronize_rcu() does not cover all of mtk_wed_attach(), which leaves
the RCU read section before acquiring the mutex:

CPU0                              CPU1
                                  mtk_wed_attach()
                                    rcu_read_unlock();
                                    mutex_lock(&hw_lock);
                                    hw = mtk_wed_assign(dev);
mtk_wed_exit()
  synchronize_rcu();
  hw_list[i] = NULL;
  kfree(hw);
                                    dev->hw = hw;
                                    dev->dev = hw->dev;

mtk_wed_flow_add() and mtk_wed_flow_remove() also load hw_list[index] before
taking hw_lock, so the pointer can be stale once the lock is held.

RTNL does not exclude any of this, because mtk_unreg_dev() has already
released it. Could an attach running here also reach netdevs freed by
mtk_free_dev() through mtk_eth_set_dma_device(), given that eth->netdev[] is
not cleared?

> -	mtk_hw_deinit(eth);
> -
>  	netif_napi_del(&eth->tx_napi);
>  	netif_napi_del(&eth->rx_napi);
> -	mtk_cleanup(eth);
> +	mtk_free_dev(eth);
> +	mtk_sgmii_destroy(eth);

[Severity: High]
This problem predates the patch and was not introduced by it, but does
mtk_remove() leak the PPE rhashtables?

The mtk_probe() error path calls mtk_ppe_deinit(), which destroys each
ppe->l2_flows table. mtk_remove() has no such call, so the bucket tables
allocated by mtk_ppe_init() in mtk_ppe.c are lost on every unbind of an
offload-capable SoC.

eth->flow_table has no rhashtable_destroy() anywhere in the driver. On SoCs
with more than one PPE, mtk_probe() also calls mtk_eth_offload_init() from
mtk_ppe_offload.c once per PPE, and each call re-initializes the same table:

	return rhashtable_init(&eth->flow_table, &mtk_flow_ht_params);

Can the deferred resize work also outlive its container? Both tables enable
automatic_shrinking, so removing flows while the MACs are unregistered can
queue ht->run_work. Only the rhashtable destroy path cancels that work, and
devres frees the mtk_ppe and mtk_eth structures after mtk_remove() returns.

>  	free_netdev(eth->dummy_dev);
>  	mtk_mdio_cleanup(eth);

[Severity: High]
This one is also pre-existing rather than introduced by this patch, but
should mtk_remove() remove the PPE debugfs files?

mtk_ppe_debugfs_init() in mtk_ppe_debugfs.c passes a raw ppe pointer to the
files and does not save the directory dentry:

	root = debugfs_create_dir(ppe->dirname, NULL);
	debugfs_create_file("entries", S_IRUGO, root, ppe, &mtk_ppe_debugfs_foe_all_fops);
	debugfs_create_file("bind", S_IRUGO, root, ppe, &mtk_ppe_debugfs_foe_bind_fops);

The ppe object and its FOE table are device-managed, so both are freed once
mtk_remove() returns. If ppe0/entries is read after an unbind, does
mtk_ppe_debugfs_foe_show() walk freed memory through m->private and print it
to userspace?

mtk_ppe_deinit() does not remove the files either, so a probe failure after
mtk_ppe_init() appears to leave them behind as well.

> +	mtk_hw_deinit(eth);
>  }

[Severity: Medium]
This is a pre-existing issue, not something introduced by this patch, but is
it safe to free the DMA memory and gate the clocks if the hardware did not
stop?

mtk_stop_dma() in mtk_eth_soc.c polls the busy bits for about 200 ms and then
returns void, with no error or log message:

	for (i = 0; i < 10; i++) {
		val = mtk_r32(eth, glo_cfg);
		if (val & (MTK_TX_DMA_BUSY | MTK_RX_DMA_BUSY)) {
			msleep(20);
			continue;
		}
		break;
	}

mtk_stop() then calls mtk_dma_free() unconditionally. It also ignores the
return value of mtk_ppe_stop() in mtk_ppe.c, which returns before clearing
MTK_PPE_GLO_CFG_EN on a timeout:

	if (mtk_ppe_wait_busy(ppe))
		return -ETIMEDOUT;

The source does not show whether the hardware can still issue writes after
the DMA enable bits have been clear for that long. If the engine is hung at
unbind, is there anything that guarantees no outstanding transactions, or
would a reset be needed before the memory is freed?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261223-mtk-eth-resource-fixes-v3-0-1d01af3e6104%40gmail.com
