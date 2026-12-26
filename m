Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798252019;
	b=BmkERGtXyA1FQgIHnNsGI1vwhdnqDyEFQtLGd/Milp4wshANaHQF2WucjECbjqoI1Yrp
	 wEQbQ3uM3QNc8vC/h3ioSKpNn6LKHP8Hv09kotZX1DaFam5/nb+4KgsSKU1KYnGD3IAJH
	 lvgLdp4bWGm2DnTLcZLCks5x6t9p/l+T1E4lobqawA+5p6QhInLCGWSGYT76zhydVXIbb
	 6xJbsJVULyJHqd9mp4NdxI70jkggAOc8iz51I/6oyDB83E2dEX0bxLcIhnbAX7LS1vwKI
	 UVvJOjfed9hp65nd9cvhpA8ewJM5S+Tc0lY09frwAWHywVmlSbGIQkjsBau3jhL42Bw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798252019;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=cKnzocfsORzlgpLC8CMgPdgXjEerFh9KxGlKpA2rDqg=;
	b=S7fe2uJPxM5hNXucCD6aqt76rPCZXbUlDUhhXruJi/TonYE0OiEMPUp4Hzlvvy/esOTp
	 vEamuFHOcZfrnoxP7inibo3ZIHcNVUTiS1ym/RMuumTD+hIkEhHT6QNEubT4haEuicxIY
	 TBCACM7GtIRzDzHIPzfXVw6oPBVB60YarlLqWzVoT2192lMtboASITS64MJmL6pvZ7Cu4
	 4IYG8ciXM8Eun7s4giJkW1QwJdQ0+rbmxxKx9pVxnUPLgAKBEbgFlcZ3UY/9YG1HTUsrp
	 5oJQ9mxpP25LoBJv/Ljl8267AAXl1axQLIbumrJnLA7OA51sxGssg/jR8CGmXgtrNtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R4CgDnlI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F240606A32C;
	Sat, 26 Dec 2026 02:26:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R4CgDnlI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B583A1F000DC;
	Sat, 26 Dec 2026 02:26:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798252019;
	bh=cKnzocfsORzlgpLC8CMgPdgXjEerFh9KxGlKpA2rDqg=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=R4CgDnlIKU4qUp565mRX5oUcUgc/7ZQRQP/IIrVYSxi3ctpY3ezOsq1hZGsaz14Hv
	 o4t1y9Sj8nNny+jN6WOWaXlztwHtgUFvZoDNE5sYXMObeSqkDw492Dp1srpFJC+BQ+
	 O4uZkaTtzXwCOspR+w4Ey5KGq9O7ViOPt/ZDpQ7n1sjuFJ5o9XstO5CXojVgyvxrLK
	 8omoVhr7EF0U5GDuA9BmG1krMKupZtgyWeOhkPMvyT9ywF+YLfpWFeZxnAVZrYL/S+
	 RjuT1vTlPUDWzhtMMy3cBNZj+G4rhJcc7X2KU4K4+J2MoBY7dq4GbXSoLGwpRVxdDR
	 2nyaFTUefRJdg==
Subject:
 Re: [PATCH net v3 7/8] net: ethernet: mtk_eth_soc: keep XDP programs per MAC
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
Date: Sat, 26 Dec 2026 02:26:57 +0000
Message-ID: <179825201728.179043.15916261770352313796@kernel.org>
In-Reply-To: <20261223-mtk-eth-resource-fixes-v3-7-1d01af3e6104@gmail.com>
References: <20261223-mtk-eth-resource-fixes-v3-7-1d01af3e6104@gmail.com>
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

Thank you for your contribution! Sashiko AI review found 3 potential
issue(s) to consider.

Critical: 0 · High: 1 · Medium: 0 (3) · Low: 2

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] On NETSYS v2 (MT7981/MT7986), mtk_xdp_run() can still run the
  wrong MAC's program for DSA special-tagged frames.
- [Low] The commit message says "NETSYS v1 has no page pool and cannot
  attach native XDP" as an unconditional fact and uses it to drop the…
- [Low] The commit message says that real BPF links on two synthetic MACs
  "showed the same program ID on both with the old driver".

Pre-existing issues:
- [Medium] This problem wasn't introduced by this patch, but the per-MAC
  program selected in mtk_xdp_run() still runs with an xdp_buff whose…
- [Medium] This problem wasn't introduced by this patch, but the per-MAC
  hw_stats->syncp and XDP counters have writers that do not exclude each…
- [Medium] This problem wasn't introduced by this patch, but
  mtk_rx_get_desc() checks RX_DMA_DONE in rxd2 and then reads rxd1,…

--

net: ethernet: mtk_eth_soc: keep XDP programs per MAC

This patch moves the XDP program pointer from the shared struct mtk_eth into
struct mtk_mac, so that each net_device owns its own program. mtk_xdp_run()
now selects the program from the RX source MAC, and the eth->prog checks are
dropped from the NETSYS v1 DSA setup in mtk_open().

> Move the RCU program pointer into struct mtk_mac and use the
> RX source MAC to select it. NETSYS v1 has no page pool and
> cannot attach native XDP; remove the unrelated program
> check from its DSA setup.

[Severity: Low]
This isn't a runtime bug, but could the commit message name the patch that
makes the NETSYS v1 statement true?

The preceding patch in this series, "net: ethernet: mtk_eth_soc: update XDP
without reopening the MAC", adds the rejection in
drivers/net/ethernet/mediatek/mtk_eth_soc.c:mtk_xdp_setup():

	if (prog && (eth->hwlro || !mtk_page_pool_enabled(eth))) {

Before that patch, mtk_xdp_setup() only rejected hwlro or an oversized MTU,
so a program could be installed on NETSYS v1 and the eth->prog tests in
mtk_open() were still reachable.

The preceding patch also removes the other eth->prog users, in
mtk_create_page_pool():

	pp_params.dma_dir = rcu_access_pointer(eth->prog) ? DMA_BIDIRECTIONAL
							  : DMA_FROM_DEVICE;

and in the reopen and rollback logic of mtk_xdp_setup():

	need_update = !!eth->prog != !!prog;

Both patches carry the same Fixes: tag, so they can be considered separately
for stable. If this one is applied alone, wouldn't it conflict in
mtk_xdp_setup() and leave references to the deleted eth->prog member?

The patch "net: ethernet: mtk_eth_soc: track DMA ownership per MAC" in this
series already documents its prerequisite. Could a similar sentence be added
here?

> An AI code review agent flagged the XDP reopen path. OpenAI
> Codex (GPT-6) found this shared-program error while testing
> the fix. In QEMU, real BPF links on two synthetic MACs showed
> the same program ID on both with the old driver. With the
> change, replacing and detaching one program left the other
> port's ID unchanged.

[Severity: Low]
How was the program ID read in this test?

The standard interfaces don't look at the driver's eth->prog pointer.
net/core/dev.c:dev_xdp_prog_id() uses dev_xdp_prog(), which returns
per-device state:

	if (link)
		return link->link.prog;
	return dev->xdp_state[mode].prog;

and kernel/bpf/syscall.c:bpf_link_get_info_by_fd() reports from link->prog:

	info.prog_id = prog->aux->id;

Wouldn't both of these have shown different IDs on the two MACs with the old
driver?

The message also doesn't say whether a received packet was shown to run its
own MAC's program in mtk_xdp_run(), which is the behavior changed here. Could
the commit message state how the ID was obtained, and whether RX program
selection was exercised?

> diff --git a/drivers/net/ethernet/mediatek/mtk_eth_soc.c b/drivers/net/ethernet/mediatek/mtk_eth_soc.c
> index f8d36e0271d33..5036512090715 100644
> --- a/drivers/net/ethernet/mediatek/mtk_eth_soc.c
> +++ b/drivers/net/ethernet/mediatek/mtk_eth_soc.c
> @@ -2164,7 +2164,7 @@ static u32 mtk_xdp_run(struct mtk_eth *eth, struct mtk_rx_ring *ring,
>  
>  	rcu_read_lock();
>  
> -	prog = rcu_dereference(eth->prog);
> +	prog = rcu_dereference(mac->prog);

[Severity: High]
Can this select the wrong MAC's program for DSA special-tagged frames on
NETSYS v2 (MT7981/MT7986)?

The mac used here comes from the source port decode in
drivers/net/ethernet/mediatek/mtk_eth_soc.c:mtk_poll_rx(). On v2 that decode
is skipped when RX_DMA_SPECIAL_TAG is set, so mac stays 0:

	} else if (!MTK_HAS_CAPS(eth->soc->caps, MTK_SOC_MT7628) &&
		   !(trxd.rxd4 & RX_DMA_SPECIAL_TAG)) {
		mac = RX_DMA_GET_SPORT(trxd.rxd4) - 1;
	}

mtk_gdm_config() enables the special tag on every GDM whose netdev uses DSA,
not only the first one:

	if (eth->netdev[id] && netdev_uses_dsa(eth->netdev[id]))
		val |= MTK_GDMA_SPECIAL_TAG;

When commit d5c53da2b4a5 ("net: ethernet: mtk_eth_soc: fix parsing packets in
GDM") introduced the "special tag means mac 0" decode, the tag was only
enabled on GDM 0.

If GMAC2 is a DSA conduit, are its tagged frames then attributed to MAC 0? A
program attached to GMAC2 would never see them, and a program attached to
GMAC1 would run on them instead.

The topology looks reachable with in-tree boards. mt7986a-rfb.dts and
mt7986b-rfb.dts wire both GMACs to an MT7531 switch, and
mt753x_port_change_conduit() allows moving user ports to the second conduit
on that switch.

Before this patch the engine-wide program still ran on these frames. With the
change, is an XDP filter attached to GMAC2 silently bypassed for its DSA
traffic?

This is from code inspection. It has not been confirmed on hardware that
frames received through GDM2 report the special tag bit.

Could the source GMAC be recovered for special-tagged frames on v2, or native
XDP be refused on a conduit whose frames can't be attributed? NETSYS v3 looks
unaffected, since it reads the source port from rxd5.

[Severity: Medium]
This isn't a bug introduced by this patch, but should the per-MAC program
also run with an xdp_buff whose rxq->dev is that MAC?

mtk_create_page_pool() registers the shared ring's rxq info against the dummy
device:

	err = __xdp_rxq_info_reg(xdp_q, eth->dummy_dev, id,
				 eth->rx_napi.napi_id, PAGE_SIZE);

and mtk_poll_rx() uses it for every packet, even though the source netdev is
already known:

	xdp_init_buff(&xdp, PAGE_SIZE, &ring->xdp_q);

The dummy device comes from alloc_netdev_dummy() and is never registered. For
a native XDP program on a NETSYS v2/v3 MAC, doesn't this mean:

  - ctx->ingress_ifindex reads 0 on every MAC, so one program attached to two
    ports can't tell them apart

  - bpf_xdp_check_mtu() with ifindex 0 checks the dummy device's MTU

  - bpf_xdp_fib_lookup() and the bpf_xdp_sk*_lookup_*() helpers use init_net,
    even if the MAC was moved to another namespace

  - the XDP_TX master redirect in bpf_prog_run_xdp() is skipped for a MAC
    enslaved to a bond, because netif_is_bond_slave(xdp->rxq->dev) is false

Would one xdp_rxq_info per source MAC work here?

[Severity: Medium]
This is a pre-existing issue, but is a dma_rmb() missing in the descriptor
read that now also decides which program runs?

drivers/net/ethernet/mediatek/mtk_eth_soc.c:mtk_rx_get_desc() checks
RX_DMA_DONE and then loads the remaining words with only READ_ONCE():

	rxd->rxd2 = READ_ONCE(dma_rxd->rxd2);
	if (!(rxd->rxd2 & RX_DMA_DONE))
		return false;

	rxd->rxd1 = READ_ONCE(dma_rxd->rxd1);
	rxd->rxd3 = READ_ONCE(dma_rxd->rxd3);
	rxd->rxd4 = READ_ONCE(dma_rxd->rxd4);

READ_ONCE() doesn't order loads from different addresses on arm64. If rxd4
(or rxd5 on v3) is loaded before the hardware writes the descriptor, and rxd2
is loaded after, the CPU can see the done bit together with source port bits
left over from the slot's previous packet.

mtk_poll_rx() would then pick the wrong netdev. With this patch, wouldn't
another MAC's XDP program, or none, also run on that packet?

Would adding dma_rmb() right after the RX_DMA_DONE check address this?

>  	if (!prog)
>  		goto out;
>  

[Severity: Medium]
This problem wasn't introduced by this patch, but can XDP counter updates be
lost because the writers of hw_stats->syncp don't exclude each other?

Later in mtk_xdp_run(), RX NAPI updates the per-MAC counters without a lock:

	u64_stats_update_begin(&hw_stats->syncp);
	*count = *count + 1;
	u64_stats_update_end(&hw_stats->syncp);

drivers/net/ethernet/mediatek/mtk_eth_soc.c:mtk_xdp_xmit() does the same from
any CPU redirecting to the netdev:

	u64_stats_update_begin(&hw_stats->syncp);
	hw_stats->xdp_stats.tx_xdp_xmit += nxmit;
	hw_stats->xdp_stats.tx_xdp_xmit_errors += num_frame - nxmit;
	u64_stats_update_end(&hw_stats->syncp);

mtk_stats_update_mac() uses the same syncp under stats_lock, which neither XDP
path takes. include/linux/u64_stats_sync.h requires mutual exclusion between
writers.

If two CPUs run mtk_xdp_xmit() for the same MAC at the same time, can both
read tx_xdp_xmit and lose one of the updates?

Would per-CPU XDP stats or a common lock be suitable here?

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261223-mtk-eth-resource-fixes-v3-0-1d01af3e6104%40gmail.com
