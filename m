Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798030566;
	b=coP17RjI6ZTNFPwi/yyZT1ynqvl7g7alSa1JeZFWH45X419Ps6pvVOuQyOH7MxqVctDi
	 pI4jy6fAbWOvY9sGDfjKgb3ToireXPjF0BJl4iP8PstQrzM1jDPd+uJuebWpXOzrcVVPe
	 zIMljMjcKZ/nMJl6pwAFsfTFA1IzBv+SzBZC1hcYqiU7gH/8zMVTEdKn6A70QqqlrKWWb
	 qlBPAhE2zahEfZZ8R+XODWBh+kx+RVfGUcgwz9qs0VSo5CxYIdoEJ94Klz0Twzbj6Zym0
	 sX1RipJa9ruBNzfY5xgQQUtnuZJSPCxpXA1CGtW500myj4L90P/b2R2YyYOcEGB0JsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798030566;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=+M1X2DIo1wmfo1RvIngP1zNelwFxahG43iuRL8FFE+8=;
	b=TwhOE3nTK/ylXuWXApqcAjuZPlxArYLRJLH8yqH36j6z25GZuklMsYO0SWeTVnzR+8e9
	 WGLTP+a35GENlsLM+Cdf23g5PJQQIomMFo35IDYnsUo+8ljjHtvycGf1rWlQcbwR3nDLD
	 dgLV7h1zTerihj8Tq2i/RwdTJ4q2Ka2poRaJDz7xDoktt3j5R4MIUWCIDLBY5OAPac0jg
	 u1M0wdIszxInLt9+c0VWHLhjR0mR1vFaashK2spPeYyWvNktrLK+lqwWcq9DB8dbe6f7z
	 mLlNUOMCc3a6PIRYG0HHAy+7zsqbas6C/YgVYTN79jVJnVoga7SBMroqrtPTRZtFNeQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bInYLCLN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08B1D606A336;
	Wed, 23 Dec 2026 12:56:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bInYLCLN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2A57A1F000DC;
	Wed, 23 Dec 2026 12:56:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798030565;
	bh=+M1X2DIo1wmfo1RvIngP1zNelwFxahG43iuRL8FFE+8=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=bInYLCLNXvDAt2ceR7sflpDz8Bo50A9hMA1dBRj9dPhQu3oNmysL0ktnUF8dOsxKg
	 0nEUxaKe7XBJ/KpH1zd70oWAsHSvLEZhPW+U0aAGGZlCZLMnVMup5iocoDg9C8Vmnp
	 XKMKyqx9RCeBKADPjZmRoVifnPH6NYqIik3j1oi38PU84bBEP+hN85z5O/L2PYQcnH
	 awQTgAB07RqeqUdgqNjyHeEzopuXmhdwzGG+bORYccRwEOVwOtwI6XhsnFefr3eHhZ
	 rWAzy3zzS8zZ8LkT5jDP8cbzaz6ZI/o+rOdThypH4jjdYzJrVTUiCsV02MzEeOOISA
	 IeyppmZfj3WPg==
Subject: Re: [PATCH net v2 5/8] net: ethernet: mtk_eth_soc: unregister MACs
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
Date: Wed, 23 Dec 2026 12:56:03 +0000
Message-ID: <179803056374.179043.4290513245289621552@kernel.org>
In-Reply-To: <20261219-mtk-eth-resource-fixes-v2-5-0723d5df86db@gmail.com>
References: <20261219-mtk-eth-resource-fixes-v2-5-0723d5df86db@gmail.com>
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

Critical: 0 · High: 0 (3) · Medium: 1 · Low: 2

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] Besides batching unregistration under RTNL, the patch reorders
  the rest of mtk_remove(), and the message never mentions it.
- [Low] The commit message lists "Drain reset work before teardown" as
  something this patch does.
- [Low] The guard comment in mtk_stop() says "Removal can also stop a MAC
  that is already down." It was written for the old mtk_remove(), which…

Pre-existing issues:
- [High] This problem wasn't introduced by this patch, but the teardown
  it rewrites still never destroys phylink.
- [High] This problem wasn't introduced by this patch, but the probe
  error ladder next to the mtk_unreg_dev() it rewrites leaves a…
- [High] This problem wasn't introduced by this patch, but mtk_remove()
  still does not detach or fence WED clients such as mt76 that are…

--

net: ethernet: mtk_eth_soc: unregister MACs together on removal

This patch removes the loop in mtk_remove() that called mtk_stop() and
phylink_disconnect_phy() directly. In its place, the registered MACs are
unregistered in one unregister_netdevice_many() batch under RTNL. It also
folds mtk_cleanup() into mtk_remove() and moves mtk_hw_deinit() to the end
of the teardown.

> Drain reset work before teardown. Collect the registered MACs
> and unregister them under RTNL in one batch.

[Severity: Low]
Is the first sentence accurate for this patch? In mtk_remove(), the
mtk_stop_reset_work(eth) call is unchanged context in this diff. The
helper and its calls in mtk_remove() and in the err_unreg_netdev unwind
of mtk_probe() come from the previous patch in the series, "net:
ethernet: mtk_eth_soc: drain reset work before teardown".

The message also doesn't say that this patch depends on that commit.
This patch carries Fixes: 79e9a4143852, but the prerequisite has
Fixes: 7c78b4ad9bbd. Without the prerequisite, this patch doesn't apply
or build. The "track DMA ownership per MAC" patch in the same series
names its stable prerequisite.

Could the message drop the drain sentence and name the dependency?

> diff --git a/drivers/net/ethernet/mediatek/mtk_eth_soc.c b/drivers/net/ethernet/mediatek/mtk_eth_soc.c
> index 455235ce3c83e..5c3b3f0d776aa 100644
> --- a/drivers/net/ethernet/mediatek/mtk_eth_soc.c
> +++ b/drivers/net/ethernet/mediatek/mtk_eth_soc.c

[ ... ]

> @@ -4550,13 +4552,16 @@ static int mtk_unreg_dev(struct mtk_eth *eth)
>  		if (MTK_HAS_CAPS(eth->soc->caps, MTK_QDMA))
>  			unregister_netdevice_notifier(&mac->device_notifier);

[Severity: High]
This is a pre-existing issue, not one introduced by this patch.
mtk_unreg_dev() is the only place that unregisters mac->device_notifier.
On MTK_QDMA SoCs, mtk_add_mac() does this:

	if (MTK_HAS_CAPS(eth->soc->caps, MTK_QDMA)) {
		mac->device_notifier.notifier_call = mtk_device_event;
		register_netdevice_notifier(&mac->device_notifier);
	}

The notifier_block lives inside netdev_priv(). In mtk_probe(),
mtk_unreg_dev() only runs from the err_unreg_netdev label. Several probe
failures skip that label:

  devm_request_irq() failure (two sites) -> goto err_free_dev
  mtk_mdio_init() failure                 -> goto err_free_dev
  mtk_ppe_init() returning NULL           -> goto err_deinit_ppe
  mtk_eth_offload_init() failure          -> goto err_deinit_ppe

All of these end in mtk_free_dev(), which calls free_netdev() on every
MAC.

Does that leave a freed notifier_block linked on netdev_chain? If so,
the next netdevice event would read n->next and call n->notifier_call
from freed memory.

of_mdiobus_register() can return -EPROBE_DEFER, so a later re-probe
would also walk the corrupted chain in raw_notifier_chain_register().

[ ... ]

> @@ -5439,28 +5435,17 @@ static int mtk_probe(struct platform_device *pdev)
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

[Severity: Low]
With this loop gone, removal goes through unregister_netdevice_many().
That only closes devices that have IFF_UP set. The guard comment in
mtk_stop() still says:

	/* Recovery can close a MAC after a failed reopen. Removal
	 * can also stop a MAC that is already down.
	 */
	if (!mac->dma_user)
		return 0;

Is the removal part of this comment still accurate? The remaining
callers of mtk_stop() are .ndo_stop and mtk_pending_work(). The guard
is still needed for recovery, but removal no longer stops a MAC that is
already down.

> +	mtk_unreg_dev(eth);
>  	mtk_wed_exit();

[Severity: High]
This isn't a bug introduced by this patch, but mtk_remove() still
doesn't detach or fence WED clients, such as mt76, that are attached to
this frame engine. mtk_wed_exit() in mtk_wed.c does:

	rcu_assign_pointer(mtk_soc_wed_ops, NULL);

	synchronize_rcu();

	for (i = 0; i < ARRAY_SIZE(hw_list); i++) {
		...
		hw_list[i] = NULL;
		debugfs_remove(hw->debugfs_dir);
		put_device(hw->dev);
		of_node_put(hw->node);
		kfree(hw);
	}

It does this without taking hw_lock and without checking hw->wed_dev.

synchronize_rcu() doesn't fence mtk_wed_attach(). That function drops
the RCU read lock before mutex_lock(&hw_lock), and mtk_wed_assign()
then reads hw_list[]. Can an attach that is already in flight race with
these kfree() calls?

Clients that are already attached keep dev->hw pointing at the freed
mtk_wed_hw. For example, wed_r32() does regmap_read(dev->hw->regs, ...).
Client teardown would go through:

mtk_wed_detach()
  __mtk_wed_detach()
    mtk_eth_set_dma_device(hw->eth, hw->eth->dev)
      rtnl_lock()
      walks eth->netdev[]

Here hw is already freed, eth->netdev[] was freed by mtk_free_dev(), and
eth itself is devm-freed after mtk_remove() returns.

try_module_get(THIS_MODULE) in attach blocks module unload, but it does
not block a sysfs unbind. The commit message also notes that no active
WED client was tested.

> -	mtk_hw_deinit(eth);
> -
>  	netif_napi_del(&eth->tx_napi);
>  	netif_napi_del(&eth->rx_napi);
> -	mtk_cleanup(eth);
> +	mtk_free_dev(eth);
> +	mtk_sgmii_destroy(eth);

[Severity: High]
This is a pre-existing issue, but the rewritten teardown still never
calls phylink_destroy(). mtk_add_mac() calls phylink_create() for each
MAC, and nothing under drivers/net/ethernet/mediatek/ calls
phylink_destroy().

Does this leak one struct phylink per MAC on every unbind?

If the MAC node has an SFP cage, phylink_create() registered the
phylink as the SFP bus upstream through sfp_bus_add_upstream(). Only
phylink_destroy() calls sfp_bus_del_upstream().

pl->config points at &mac->phylink_config, and pl->netdev points at the
net_device. mtk_free_dev() frees both. A later SFP driver unbind or
rmmod would then go through:

sfp_unregister_bus()
  bus->upstream_ops->detach()
    phylink_sfp_detach()
      pl->netdev->sfp_bus = NULL;

Can that write into the freed net_device?

A module insert has the same problem. It goes through
phylink_sfp_module_insert()->phylink_sfp_config_optical(), which reads
pl->config->supported_interfaces and calls mac_select_pcs on the freed
MAC, eth and PCS state.

>  	free_netdev(eth->dummy_dev);
>  	mtk_mdio_cleanup(eth);
> +	mtk_hw_deinit(eth);
>  }

[Severity: Medium]
Besides batching the unregister under RTNL, this reorders the rest of
mtk_remove(), and the commit message doesn't mention it:

  old: mtk_stop() loop, mtk_wed_exit(), mtk_hw_deinit(), napi_del,
       mtk_sgmii_destroy(), mtk_unreg_dev(), mtk_free_dev(),
       free_netdev(dummy_dev), mtk_mdio_cleanup()

  new: mtk_unreg_dev(), mtk_wed_exit(), napi_del, mtk_free_dev(),
       mtk_sgmii_destroy(), free_netdev(dummy_dev), mtk_mdio_cleanup(),
       mtk_hw_deinit()

Three things move:

  - mtk_hw_deinit() gates the clocks and drops runtime PM. It moves from
    before netdev unregistration to the very end.
  - mtk_sgmii_destroy() frees the LynxI PCS. It moves from before
    unregistration to after free_netdev().
  - mtk_mdio_cleanup() now runs with the clocks still on.

These moves look like what actually fixes the old sequential path. In
the old order, mtk_uninit() ran these writes after mtk_hw_deinit() had
already gated the frame-engine clocks:

	mtk_tx_irq_disable(eth, ~0);
	mtk_rx_irq_disable(eth, ~0);

mdiobus_unregister() also ran with the clocks gated, and the PCS was
freed while its netdevs were still registered.

The commit message instead says:

  "The first unregister runs ndo_uninit() while a sibling may still be
  using shared DMA and IRQs."

In the old flow, the explicit mtk_stop() loop and the dma_user guard
had already dropped every DMA user before the first unregister_netdev().
That scenario would only happen if userspace reopened a sibling in
between.

Could the commit message describe the reordering, and the MMIO in
mtk_uninit() on gated clocks that it fixes?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261219-mtk-eth-resource-fixes-v2-0-0723d5df86db%40gmail.com
