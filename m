Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798030562;
	b=YwiI+3HHKaHOnzl7tGN/vr6ifx8gOFToBU6IipsIycN3dsKPiB6+tk+Iai4HbwKcSutI
	 uWl+QCKVs2UPC/D5cAZLKpuy5FxBZm24SB8yNOCoRLg9J+E1M8UyApEhUvpWIX7pIzTnn
	 qyPowePbYOj6T0aZh7/LXj7L6TIKmF4sa+RXcRXJPAEb2gCMRFnv+gunRYZEoPWN2Bqmg
	 CNURD7SI0efRqSCXUJ0vvAbRik6Ax0AswFaVj9YzfJhvgiL1jCJ/3YaYQB8iMXZ2jTlcA
	 pHbeFaytypYvr11PNzHMr119YhXopqmAZciyPIyWfhyJzjyx4YAHIrUbO0IQKlJiPEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798030562;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=/cMQxeyy/DQRMzaJpjqTL/+4bgPSqWSNxA2vh7/F6wk=;
	b=myJjw95Jmy9s1ta0oI77K1Nr82R9G+78NYVZpjB6EEm+kVcFCkCh4jMH8GOZX7+hAL6Y
	 3cCGIanDbYZzifk/lfwW6k8c3FSE6oW9KbafLDg0FZYNqfsxg4XC13Vn9X3BDolhioz/9
	 8/acae3rP6cslIGGxTb0LJcZSE9osrzPlRSaXuMbwMGCMXpcChWDSzvdUbCcsf0zz7FSq
	 ruWUADj7755/tRICvdFAqhozrTGiXLuZVKKIH0DiNyTCkLHKjKWMGbB7S6ZjR//lPgluf
	 Y4N9N2ajlIlYXnBJD81pXyrcgKSeUqOcSrvmG7jAJ98F52fgFxSRxvg2xA6/846keGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gU2oPaGd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFEA1606A31F;
	Wed, 23 Dec 2026 12:56:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gU2oPaGd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 17E581F000D9;
	Wed, 23 Dec 2026 12:56:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798030561;
	bh=/cMQxeyy/DQRMzaJpjqTL/+4bgPSqWSNxA2vh7/F6wk=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=gU2oPaGdQJxAElgFLOuRiESyBp6A48SzmHrWnX+GjxwvKi53jQ89q8Mr/9Te2MSi+
	 frWRvURX7u0rDCYAa7TrAArEU6qpV2uOztogYZNTqUpP/hzjGY8WNwtZkzgKc4wrlK
	 zVzRFx0rCi2cid7B+8Duo6/KgEOkg14n0yT4EUq8sy4GlNsQUWOSNKcWd1NIR9TVeJ
	 PAXEiaRiK1lsTSTcPRcNBCDIRkJK5MiNapqW0R6ZFqzmM4vINd/9bBW99mv2gpsFpR
	 yn3SW0LB3/ur/XuXDXQknD5hHLZzKR2xuuZkYikKf2YIf9ixZu4CAe36ASDSIgMLrQ
	 a+spCBrc9pamQ==
Subject: Re: [PATCH net v2 2/8] net: ethernet: mtk_eth_soc: track DMA
 ownership per MAC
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
Date: Wed, 23 Dec 2026 12:55:59 +0000
Message-ID: <179803055963.179043.6939714528666827607@kernel.org>
In-Reply-To: <20261219-mtk-eth-resource-fixes-v2-2-0723d5df86db@gmail.com>
References: <20261219-mtk-eth-resource-fixes-v2-2-0723d5df86db@gmail.com>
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

Thank you for your contribution! Sashiko AI review found 2 potential
issue(s) to consider.

Critical: 0 · High: 1 · Medium: 0 (1) · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] At this commit, mtk_stop() checks and then clears mac->dma_user
  using plain loads and stores (lines 3756-3759), with no lock.
- [Low] The permanent changelog of "net: ethernet: mtk_eth_soc: track DMA
  ownership per MAC" refers to its stable prerequisite by series…

Pre-existing issues:
- [Medium] In mtk_xdp_setup()
  (drivers/net/ethernet/mediatek/mtk_eth_soc.c), attaching or detaching…

--

net: ethernet: mtk_eth_soc: track DMA ownership per MAC

This adds a per-MAC dma_user flag. mtk_open() sets it once the MAC holds
a reference on the shared DMA engine. mtk_stop() checks and clears the
flag before it stops phylink and drops dma_refcnt, so a repeated stop
after a failed reopen does nothing.

> For stable backports, this patch requires patch 1/7,
> "net: ethernet: mtk_eth_soc: allocate DSA metadata before
> starting DMA", on trees containing c6d96df9fa2c.

[Severity: Low]
This isn't a bug, but the series position will mean nothing once this is
merged. The series also seems to have 8 patches, not 7. Could the note
name the prerequisite by its commit title only, or move below the ---
line?

The paragraph about the AI tools and the host harness might also fit
better below the --- line.

> I did not
> test the failure on multi-MAC hardware or run kernel selftests.
>
> Tested-by: Piotr Kubik <piotr@kubik.pl>

The message says the failure was not tested on multi-MAC hardware or with
selftests. The Tested-by tag has no note on what was tested. Could a short
note say what was checked on hardware, so stable backporters know what
was validated?

> diff --git a/drivers/net/ethernet/mediatek/mtk_eth_soc.c b/drivers/net/ethernet/mediatek/mtk_eth_soc.c
> index cb8cc2f33be6d..0c4446d249d06 100644
> --- a/drivers/net/ethernet/mediatek/mtk_eth_soc.c
> +++ b/drivers/net/ethernet/mediatek/mtk_eth_soc.c

[ ... ]

> @@ -3749,6 +3750,13 @@ static int mtk_stop(struct net_device *dev)
>  	struct mtk_eth *eth = mac->hw;
>  	int i;
>  
> +	/* Recovery can close a MAC after a failed reopen. Removal
> +	 * can also stop a MAC that is already down.
> +	 */
> +	if (!mac->dma_user)
> +		return 0;
> +
> +	mac->dma_user = false;

[Severity: High]
Is this check-then-clear safe against callers that RTNL does not
serialize? ndo_stop, mtk_xdp_setup() and mtk_pending_work() all hold
RTNL. mtk_remove() calls mtk_stop() without it, while the netdevs are
still registered:

mtk_remove() {
    ...
	for (i = 0; i < MTK_MAX_DEVS; i++) {
		if (!eth->netdev[i])
			continue;
		mtk_stop(eth->netdev[i]);
    ...
}

mtk_cleanup() unregisters the netdevs and cancels pending_work only
later:

mtk_cleanup() {
    ...
	mtk_unreg_dev(eth);
	mtk_free_dev(eth);
	cancel_work_sync(&eth->pending_work);
	cancel_delayed_work_sync(&eth->reset.monitor_work);
    ...
}

Say an "ip link set down", or a reset worker in mtk_pending_work(), runs
at the same time as mtk_remove(). Can both callers see dma_user == true
and both drop eth->dma_refcnt?

If so, the final teardown (napi_disable(), mtk_dma_free(), mtk_ppe_stop())
could run while a sibling MAC is still open. napi_disable() could also be
called twice.

A different interleaving might let the device be reopened after the
removal path has skipped its stop.

The unserialized mtk_stop() in mtk_remove() was already there before this
patch, when the stop was unconditional. Later patches in the series seem
to close the window:

- "net: ethernet: mtk_eth_soc: drain reset work before teardown" adds
  mtk_stop_reset_work().
- "net: ethernet: mtk_eth_soc: unregister MACs together on removal"
  removes the direct mtk_stop() from mtk_remove() and unregisters all
  MACs under rtnl_lock().
- "net: ethernet: mtk_eth_soc: gate TX on per-MAC DMA ownership" moves
  the dma_user test-and-clear under spin_lock_bh(&eth->page_lock).

[Severity: Medium]
This is a pre-existing issue, not one introduced by this patch. The
commit message says the guard "also covers a close after a failed XDP
reopen". In mtk_xdp_setup(), though, a failed reopen returns without
calling dev_close():

mtk_xdp_setup() {
    ...
	if (netif_running(dev) && need_update)
		mtk_stop(dev);

	old_prog = rcu_replace_pointer(eth->prog, prog, lockdep_rtnl_is_held());

	if (netif_running(dev) && need_update) {
		int err;

		err = mtk_open(dev);
		if (err) {
			rcu_assign_pointer(eth->prog, old_prog);
    ...
}

mtk_pending_work() handles the same failure by calling dev_close():

		if (mtk_open(eth->netdev[i])) {
			netif_alert(eth, ifup, eth->netdev[i],
				    "Driver up/down cycle failed\n");
			dev_close(eth->netdev[i]);
		}

Suppose mtk_open() fails here, in phylink_of_phy_connect() or
mtk_start_dma(). With this patch a later close does nothing.

Does the device then stay IFF_UP with no PHY, stopped TX queues and no
DMA reference, until the user takes it down and up again?

A later patch in the series, "net: ethernet: mtk_eth_soc: update XDP
without reopening the MAC", appears to fix this. It removes the
stop/reopen pair from mtk_xdp_setup().

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261219-mtk-eth-resource-fixes-v2-0-0723d5df86db%40gmail.com
