Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798252017;
	b=JzVctPj4jzNIM1RxLXJ1UfMn+DUO1HOqrwAvIUprguwnkkLjrroEs4/94qlD1FM/hOPk
	 jNmqnFsPqXgu7WtHR8Y/vQBSWoRHPvo3RQy4JKFTw2clFLJ7JuVMdQTvV2wpaF0/Alfzb
	 i3fiwbKZJmgZg0Z/2jAA3Wc/0kIKd0QMZSwcwfm6U3w2+rrUgIY5GFHbnITOcZFyjKIss
	 ltURGiLW4ijIxq3L5F0Qtfjm3pk3Fl32/G7c9Bm4I0B8Rzf7WNuiEUMRDCFMRlFtExmaS
	 sGtGUwQ7skbYSy+K1P+zJn/liHltgcQVuHxFoCw+JCsyjGzLTmQcD/AbSEwA/GVo1dA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798252017;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=K492PE2SFC2A6CoUQTkOrUWQ/c6e4vorusYiOJ+FR+o=;
	b=vpyvy0xdjz/HOQYYy3pRtFHwgIqOsjCeXGNkaVDt9DNLOTGc1r2syCwLHbSwLqHEnsxX
	 +8XqUQoTuNDkOCNeqwqGl17gPNS0hn2NX2KJkuw568e1zxDwSMXAavKN8J0CrWxmbhoIP
	 y01yyQRN0lrmFB8ykNAg2bu4QLGTUNH7i9vmhkA3bgOCpriEfYZgxgnNGHPvp1LLPTFqx
	 O7Mh6jQxwt1tsaewBmrtFoC1Ige9K1vbxnRpilQwjZF7Z2KzE3/JVMZXRljZZAveIyTyh
	 0jpzZkNiTA+5kgEOLS+/jVJmRrRpGouzswmGrGDJvxATUMwY9cmqBVsF40U5B03nKVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ipvhecw+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85110606A338;
	Sat, 26 Dec 2026 02:26:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ipvhecw+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C63651F000D9;
	Sat, 26 Dec 2026 02:26:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798252017;
	bh=K492PE2SFC2A6CoUQTkOrUWQ/c6e4vorusYiOJ+FR+o=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=ipvhecw+zok2S9ooIs2qiodiKxPBFmjRcAqCT+fugeMNbWljbzvVsIwStSxxu4KmX
	 q4jVT8zylGMlmkoYimxsRSoYS4T7Kx9FVgmyAJ/AaiPIExx2siilaWS4uAn0x9UgAq
	 tqh0xTk+gA6UWnW9UPLFi98UAy9+rrivnr+SExW28XqMhu05nEc8Ppy42wgM9XSyYy
	 VOfBD/z8ANIizLJ1Aj/z6y3xAPn7g2Qn/BmZbCfFS/MHeMdF35R8pBUXOC6Vfzls/W
	 zzPWpop+ikiQKpNRFADrhkwuo2qw78y2dootpAvR0Ouj25iYhWFksbgfA+V5jMYwVe
	 MbiT0AszN+Jkg==
Subject: Re: [PATCH net v3 6/8] net: ethernet: mtk_eth_soc: update XDP without
 reopening the MAC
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
Date: Sat, 26 Dec 2026 02:26:55 +0000
Message-ID: <179825201539.179043.919453090716500531@kernel.org>
In-Reply-To: <20261223-mtk-eth-resource-fixes-v3-6-1d01af3e6104@gmail.com>
References: <20261223-mtk-eth-resource-fixes-v3-6-1d01af3e6104@gmail.com>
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

Critical: 0 · High: 0 (1) · Medium: 1 (3) · Low: 3

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] Attaching XDP no longer invalidates hardware-offloaded flows.
- [Low] The commit message says "Detach succeeds even if the device has
  subsequently changed MTU or HWLRO state." HWLRO state cannot change…
- [Low] mtk_xdp_setup() now rejects every program on SoCs without a page
  pool (NETSYS v1), but the shared mtk_netdev_ops still provides…
- [Low] The new comment in mtk_create_page_pool() justifies
  DMA_BIDIRECTIONAL with "A sibling MAC can enable XDP_TX while this…

Pre-existing issues:
- [High] This problem wasn't introduced by this patch, but at this commit
  eth->prog is one slot shared by all MACs, while the networking core…
- [Medium] This problem wasn't introduced by this patch, but
  mtk_rx_clean() calls dma_unmap_single(..., DMA_FROM_DEVICE) on every…
- [Medium] This problem wasn't introduced by this patch, but native XDP
  programs on this driver read the dummy NAPI device's ifindex from…
- [Medium] This problem wasn't introduced by this patch, but a partial
  mtk_rx_alloc() failure leaks memory.

--

net: ethernet: mtk_eth_soc: update XDP without reopening the MAC

This commit always creates the shared page pools with bidirectional DMA
mapping, so mtk_xdp_setup() can swap the XDP program with RCU instead of
stopping and reopening the MAC. It also rejects native XDP on devices without
a page pool, and skips the HWLRO and MTU checks on detach.

> Create page pools with bidirectional DMA mapping from the start
> on NETSYS v2/v3. Program changes can then use RCU replacement
> without stopping either MAC. Reject native XDP on devices
> without a page pool. Detach succeeds even if the device has
> subsequently changed MTU or HWLRO state.

[Severity: Low]
This isn't a bug in the code, but is the last sentence accurate?

In drivers/net/ethernet/mediatek/mtk_eth_soc.c, eth->hwlro is assigned only
once, in mtk_probe(), from fixed SoC capabilities:

	eth->hwlro = MTK_HAS_CAPS(eth->soc->caps, MTK_HWLRO);

so a device that accepted an attach can't gain HWLRO later.

For the MTU, mtk_change_mtu() already rejects an oversized value while a
program is set:

	if (rcu_access_pointer(eth->prog) &&
	    length > MTK_PP_MAX_BUF_SIZE) {
		netdev_err(dev, "Invalid MTU for XDP mode\n");
		return -EINVAL;
	}

The MTU case looks reachable only after a detach on a sibling MAC has cleared
the shared eth->prog, which the message doesn't mention.

Skipping the checks on detach still looks correct. Could the justification be
reworded?

> diff --git a/drivers/net/ethernet/mediatek/mtk_eth_soc.c b/drivers/net/ethernet/mediatek/mtk_eth_soc.c
> index 5fb4631b2a4d6..f8d36e0271d33 100644
> --- a/drivers/net/ethernet/mediatek/mtk_eth_soc.c
> +++ b/drivers/net/ethernet/mediatek/mtk_eth_soc.c
> @@ -1918,14 +1918,14 @@ static struct page_pool *mtk_create_page_pool(struct mtk_eth *eth,
>  		.pool_size = size,
>  		.nid = NUMA_NO_NODE,
>  		.dev = eth->dma_dev,
> +		/* A sibling MAC can enable XDP_TX while this pool is live. */

[Severity: Low]
This isn't a bug, but should this comment in mtk_create_page_pool() cover more
than sibling MACs?

mtk_xdp_setup() no longer stops the MAC being configured, so that MAC can also
go from no program to XDP_TX on a live pool. As written, the comment could
suggest that DMA_FROM_DEVICE is safe on a system with a single MAC.

Could it say that any MAC can attach a program without the pool being
recreated?

> +		.dma_dir = DMA_BIDIRECTIONAL,

[Severity: Medium]
This is a pre-existing issue, but should mtk_rx_clean() in mtk_eth_soc.c skip
its unmap when ring->page_pool is set?

The pool is created with PP_FLAG_DMA_MAP, so it owns the mapping and releases
it later in __page_pool_unmap_netmem_dma(). On the last close or a reset,
mtk_rx_clean() also unmaps every RX buffer:

	dma_unmap_single(eth->dma_dev, ((u64)rxd->rxd1 | addr64),
			 ring->buf_size, DMA_FROM_DEVICE);
	mtk_rx_put_buff(ring, ring->data[i], false);

For page pool buffers, this is an extra unmap. The address is offset by
MTK_PP_HEADROOM from the pool's mapping, and the size differs as well.

With every pool now DMA_BIDIRECTIONAL, the direction also mismatches when no
XDP program was ever attached.

If the buffers were bounced through swiotlb or mapped by an IOMMU, could this
release a mapping that the pool still owns?

>  		.offset = MTK_PP_HEADROOM,
>  		.max_len = MTK_PP_MAX_BUF_SIZE,
>  	};
>  	struct page_pool *pp;
>  	int err;
>  
> -	pp_params.dma_dir = rcu_access_pointer(eth->prog) ? DMA_BIDIRECTIONAL
> -							  : DMA_FROM_DEVICE;
>  	pp = page_pool_create(&pp_params);
>  	if (IS_ERR(pp))
>  		return pp;

[Severity: Medium]
This isn't a bug introduced by this patch, but do native XDP programs on this
driver see the wrong ctx->ingress_ifindex?

Right after this, mtk_create_page_pool() registers the shared RX queue against
the dummy NAPI device:

	err = __xdp_rxq_info_reg(xdp_q, eth->dummy_dev, id,
				 eth->rx_napi.napi_id, PAGE_SIZE);

mtk_poll_rx() then builds each xdp_buff from that queue:

	xdp_init_buff(&xdp, PAGE_SIZE, &ring->xdp_q);

xdp_convert_ctx_access() in net/core/filter.c turns ingress_ifindex into a
load of xdp->rxq->dev->ifindex. The program would then read the ifindex of
eth->dummy_dev instead of the receiving MAC.

mtk_poll_rx() knows the real netdev, but passes it only to mtk_xdp_run(). Can
a program that branches on ingress_ifindex take the wrong branch here?

> @@ -3815,35 +3815,18 @@ static int mtk_xdp_setup(struct net_device *dev, struct bpf_prog *prog,
>  	struct mtk_mac *mac = netdev_priv(dev);
>  	struct mtk_eth *eth = mac->hw;
>  	struct bpf_prog *old_prog;
> -	bool need_update;
>  
> -	if (eth->hwlro) {
> -		NL_SET_ERR_MSG_MOD(extack, "XDP not supported with HWLRO");
> +	if (prog && (eth->hwlro || !mtk_page_pool_enabled(eth))) {
> +		NL_SET_ERR_MSG_MOD(extack, "XDP unavailable on this device");
>  		return -EOPNOTSUPP;
>  	}

[Severity: Low]
Does an XDP attach with no mode flag now fail on NETSYS v1 instead of using
generic XDP?

With this check, mtk_xdp_setup() rejects every program on SoCs without a page
pool, but the shared mtk_netdev_ops in mtk_eth_soc.c still sets .ndo_bpf for
them. When no mode flag is given, dev_xdp_mode() in net/core/dev.c looks only
at whether ndo_bpf is present:

	return dev->netdev_ops->ndo_bpf ? XDP_MODE_DRV : XDP_MODE_SKB;

The core picks native mode, gets -EOPNOTSUPP, and dev_xdp_attach() has no
fallback to SKB mode.

Would a separate netdev_ops without ndo_bpf for v1 let the core choose SKB
mode?

[ ... ]

> -	need_update = !!eth->prog != !!prog;
> -	if (netif_running(dev) && need_update)
> -		mtk_stop(dev);
> -

[Severity: Medium]
Can a newly attached XDP program now miss flows that were already offloaded to
hardware?

On NETSYS v2/v3, ingress goes through the PPE. From the driver's PPE design,
flows in bind state appear to be forwarded in hardware without reaching
mtk_poll_rx()->mtk_xdp_run(). This was not tested on hardware.

Before this patch, attaching a program while this MAC was the only DMA user
went through:

  mtk_xdp_setup()
    mtk_stop()
      mtk_ppe_stop()

and mtk_ppe_stop() in mtk_ppe.c invalidated every entry:

	for (i = 0; i < MTK_PPE_ENTRIES; i++) {
		struct mtk_foe_entry *hwe = mtk_foe_get_entry(ppe, i);

		hwe->ib1 = FIELD_PREP(MTK_FOE_IB1_STATE,
				      MTK_FOE_STATE_INVALID);
	}

mtk_open() then cleared the table. In the RX path, mtk_poll_rx() calls
mtk_ppe_check_skb() only after XDP_PASS, so dropped flows were not bound again
that way.

mtk_xdp_setup() now only swaps the program pointer. With flow offload enabled
and an active bound flow, would an XDP_DROP program have no effect on that
flow for as long as its traffic keeps it bound?

Could the FOE entries and the PPE cache be invalidated when a program is first
attached, without stopping the MAC?

>  	old_prog = rcu_replace_pointer(eth->prog, prog, lockdep_rtnl_is_held());

[Severity: High]
This is a pre-existing issue, but can an XDP operation on one MAC replace or
remove the program of a sibling MAC?

mtk_xdp_setup() is called for one netdev, but eth->prog is a single slot
shared by all MACs. mtk_xdp_run() in mtk_eth_soc.c uses it for packets from
any of them:

	prog = rcu_dereference(eth->prog);

The networking core tracks attachment per net_device, so the checks in
dev_xdp_attach() in net/core/dev.c cover only the requested netdev and can't
protect a sibling.

Attaching on one MAC runs that program on every MAC's traffic and displaces a
sibling's program. Detaching on one MAC disables XDP on all of them, while the
core still reports the sibling's program as attached.

This is fixed by the next patch in the series, "net: ethernet: mtk_eth_soc:
keep XDP programs per MAC", which moves the pointer to mac->prog.

> -
> -	if (netif_running(dev) && need_update) {
> -		int err;
> -
> -		err = mtk_open(dev);

[Severity: Medium]
This isn't a bug introduced by this patch, and the patch removes one caller
that could reach it, but does a partial mtk_rx_alloc() failure leak ring->data
and the RX buffers?

The failure path in mtk_eth_soc.c is:

  mtk_open()
    mtk_start_dma()
      mtk_dma_init()
        mtk_rx_alloc()     <- fails under memory pressure
      mtk_dma_free()
        mtk_rx_clean()

mtk_rx_clean() frees ring->data only when ring->dma is also set:

	if (ring->data && ring->dma) {
		for (i = 0; i < ring->dma_size; i++) {

If the page pool or descriptor ring allocation fails, ring->dma is NULL and
ring->data is not freed.

If a buffer allocation fails on the first open, ring->dma_size is still 0,
because mtk_rx_alloc() sets it only after the fill loop completes:

	ring->dma_size = rx_dma_size;

The cleanup loop then releases none of the buffers already allocated, and the
descriptor ring is freed with size 0. Any page pool pages lost this way also
stay in flight and delay the release of the pool.

> -		if (err) {
> -			rcu_assign_pointer(eth->prog, old_prog);
> -
> -			return err;
> -		}
> -	}
> -
>  	if (old_prog)
>  		bpf_prog_put(old_prog);
>

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261223-mtk-eth-resource-fixes-v3-0-1d01af3e6104%40gmail.com
