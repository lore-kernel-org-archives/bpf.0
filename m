Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798030563;
	b=hiCECBVevHZcxlPdPMm5GGVx9gdmc1aSJ8NaXrRgqBswNz+GnoHQV4UTX7zq5S6rRfNv
	 M/t/pybTNy27z2peniKCgq+xt3aCpbh3DqBFMP2WySo1FqQM7yjmtgadp+EovrIG1npE2
	 6Gj4ZBSksA8tcgHCVDN7Npn5RH0ZgaM5o4CCVtnIolf/MIXrzF2FS69TFQf9I0lpVpzmn
	 b9b0r5Yfm5XRyYr3w5P8gffVO7dPXYUP2YdZE0Bg2DjneeH5yWsf3Lb9KFthsroH++J73
	 8djzb90dBd5RS0D0E4eHctOyYbH8bnnWTtAtpdkj8Yrrx9RFX+wGAhb20ZJ+xLfRQOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798030563;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=/GK9O/qu0ECOQSlZBWKXZR7auPQb2mm9SdpV9AShCiQ=;
	b=sdFgopwF3hrABn0FWGn0V/r3WDzYBDmD+wYN4ESLplSu2Iqhb5TIJU+kpS+tQQSXawZV
	 bSSFcT9/u9GxoD27A7qvnSYHDC73eM+xNTiqxq8OeZArZEPhLe9hHaWex24afgpGHj9qS
	 x+LiKIyLX1CN8wEiqBYnEwW5F7HK4wZMTEbfoJOgCS9VX+URgKTJfuYVjH9TUp7NyN18J
	 TCAEXdyMvSLo2lQZgd4JJqjREQ8AXJpeBazHE47JAxLREiirdAhCF9zpIZI3/BTu7EFkO
	 IrE1h1HN9kPlDaG06KBWNIc3FUM1wjRZIIGYYsAYbwwzVy7bdF+gGbdKQFzJNcoPGtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e8pKtMPr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2DD1606A33A;
	Wed, 23 Dec 2026 12:56:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e8pKtMPr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1A6F31F000D9;
	Wed, 23 Dec 2026 12:56:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798030563;
	bh=/GK9O/qu0ECOQSlZBWKXZR7auPQb2mm9SdpV9AShCiQ=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=e8pKtMPrv95yzhLg4PIyIHKIDgmGKWp1Zn59PkQbR7sXutl+ZU2UANUnjZ9m/CjpQ
	 GDxx987YOM2ejq3kNFfIOXdkcPwNGqcjBRVyqzLWM2ZcgkwrE0tDbQfDiPEXK7TVbx
	 lDL1MUAftM8RtKhVeWbXHP7gIuvRg1FuZE4R2DfpNpI18yk3PLFUQnhxaj/8E4f/uo
	 3B2lYcsClVZrFsau7Rf1rb24Qfzgsdso34itomei/nCav4A9oChXVp6YKm4elUAtd/
	 m8pdKUr/zxpLRTGU6+lSsqxxaVLkw7F21XaEJIvYhJkywLPbUsX01eYzKCoWmFcWtz
	 BJgOzbgaORl8Q==
Subject: Re: [PATCH net v2 4/8] net: ethernet: mtk_eth_soc: drain reset work
 before teardown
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
Date: Wed, 23 Dec 2026 12:56:01 +0000
Message-ID: <179803056163.179043.4269114486611088120@kernel.org>
In-Reply-To: <20261219-mtk-eth-resource-fixes-v2-4-0723d5df86db@gmail.com>
References: <20261219-mtk-eth-resource-fixes-v2-4-0723d5df86db@gmail.com>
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

- [Low] The fix depends on the permanent-disable semantics of
  disable_delayed_work_sync() and disable_work_sync(), called in the new…

Pre-existing issues:
- [High] This problem wasn't introduced by this patch, but it is a use-
  after-free on probe failure.

--

net: ethernet: mtk_eth_soc: drain reset work before teardown

This patch adds mtk_stop_reset_work(), which disables and drains the DMA
monitor delayed work and the pending_work reset worker. The helper is
called before mtk_unreg_dev() in mtk_remove() and in the mtk_probe()
failure path. The old cancel calls are removed from mtk_cleanup().

> diff --git a/drivers/net/ethernet/mediatek/mtk_eth_soc.c b/drivers/net/ethernet/mediatek/mtk_eth_soc.c
> index 71d1e05d4bc55..455235ce3c83e 100644
> --- a/drivers/net/ethernet/mediatek/mtk_eth_soc.c
> +++ b/drivers/net/ethernet/mediatek/mtk_eth_soc.c
> @@ -4529,6 +4529,15 @@ static int mtk_free_dev(struct mtk_eth *eth)
>  	return 0;
>  }
>  
> +static void mtk_stop_reset_work(struct mtk_eth *eth)
> +{
> +	/* The monitor rearms itself and the TX watchdog can still queue
> +	 * a reset. Drain both before taking RTNL, which the reset needs.
> +	 */
> +	disable_delayed_work_sync(&eth->reset.monitor_work);
> +	disable_work_sync(&eth->pending_work);

[Severity: Low]
This isn't a bug in this tree, but should the commit message say that the
fix depends on disable_delayed_work_sync() and disable_work_sync()
disabling the work permanently?

These helpers first appeared in v6.10. The Fixes: tag points at
7c78b4ad9bbd from 2016, so stable will try to apply this to 5.10, 5.15,
6.1 and 6.6. None of those trees have these APIs.

Replacing them with cancel_*_sync() in a backport would not be
equivalent. In mtk_remove() the netdevs stay registered and running
between mtk_stop_reset_work() and the mtk_stop() loop. In that window the
TX watchdog can still queue the worker again:

mtk_tx_timeout() {
    ...
	schedule_work(&eth->pending_work);
}

Only the disabled state turns that call into a no-op. After a plain
cancel_work_sync(), mtk_pending_work() could be queued again. It could
then run after mtk_hw_deinit() has gated the clocks, or after
mtk_free_dev() has freed the netdevs.

Patch 2 of the series ("net: ethernet: mtk_eth_soc: track DMA ownership
per MAC") has explicit stable backport notes, and this patch has none.
Could a similar note be added here? Without one, a stable or OpenWrt
backporter has no way to tell that a cancel-based backport leaves the
race open.

> +}
> +
>  static int mtk_unreg_dev(struct mtk_eth *eth)
>  {
>  	int i;

[ ... ]

> @@ -5407,13 +5414,9 @@ static int mtk_probe(struct platform_device *pdev)
>  	return 0;
>  
>  err_unreg_netdev:
> +	mtk_stop_reset_work(eth);
>  	mtk_unreg_dev(eth);
>  err_deinit_ppe:
> -	/* A netdev opened while probe was still registering can have queued
> -	 * the frame-engine reset worker, which takes rtnl and drives the
> -	 * hardware; cancel it before anything below is torn down.
> -	 */
> -	cancel_work_sync(&eth->pending_work);
>  	if (eth->dummy_dev) {
>  		netif_napi_del(&eth->tx_napi);
>  		netif_napi_del(&eth->rx_napi);

[Severity: High]
This is a pre-existing issue and was not introduced by this patch. Can
the probe error paths that skip err_unreg_netdev leave a freed
notifier_block linked on the global netdev notifier chain?

On QDMA SoCs (MT7621/7622/7623/7981/7986/7988), mtk_add_mac() registers a
notifier that lives inside netdev_priv():

mtk_add_mac() {
    ...
	if (MTK_HAS_CAPS(eth->soc->caps, MTK_QDMA)) {
		mac->device_notifier.notifier_call = mtk_device_event;
		register_netdevice_notifier(&mac->device_notifier);
	}
    ...
}

The only matching unregister_netdevice_notifier() call is in
mtk_unreg_dev(). mtk_probe() reaches mtk_unreg_dev() only through the
err_unreg_netdev label.

Several failures after the mtk_add_mac() loop jump past that label:

  - devm_request_irq() failures go to err_free_dev.
  - mtk_mdio_init() failure goes to err_free_dev. This includes
    -EPROBE_DEFER from of_mdiobus_register().
  - mtk_ppe_init() and mtk_eth_offload_init() failures go to
    err_deinit_ppe.

All of these end in:

mtk_probe()->mtk_free_dev()->free_netdev(eth->netdev[i])

The netdevs were never registered, so their private area is freed right
away while mac->device_notifier is still on the chain.

The next call_netdevice_notifiers() anywhere in the system would then
read nb->priority, nb->next and nb->notifier_call from freed memory. The
same applies to the register_netdevice_notifier() walk when the device
is probed again after a deferral.

There is a related case when mtk_add_mac() fails for a later MAC. That
path does goto err_deinit_hw and skips mtk_free_dev(). Would the netdevs
of the earlier MACs then leak, with their notifiers still registered and
mac->hw pointing at the devm-freed eth?

These probe error labels are unchanged at the end of the series, so the
problem is still there after the whole series is applied.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261219-mtk-eth-resource-fixes-v2-0-0723d5df86db%40gmail.com
