Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798030567;
	b=EjV9/fE+Cq3OlBcBLehAbKYyuI2DjvWC5phjZtRgL+9vBMJGBn+ik34qWMlT3wgaRr5h
	 VJYHAypNRc5Cew33oj0VEy2MnPjwtgRIx4EIuh3lSL2qNAjF23jI06KMfkVRtpw/aXu7o
	 Kxf6fMRVQD16c9y+ZfktnxjncU/ncl/x0qeIaYZGjhqMgNn3IrFQZTfPJx3O3uKccMh2k
	 BF165raJ8NEXD+y32YhzSL2CoQMT1k3SJ0DACYRL3Jt6SPWdQpbVT/GyhU9LRtJ7Jn5wd
	 tT2r+lLraJKTX8ls5VnYZr2qbCIEZw2olS9GeAZxj+coyEjB9lUoQs3buau71oZb6TA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798030567;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=+wy7tc0z+ygGr0RhPcATAuJ2FKffCAhx2FXNTV1NkbM=;
	b=yNNgFby9PEV4dPTkI68khOHgLIuBYJYQyg/W3i1ekKmJq2M5A/LnFifMbzTWFCWTjH4w
	 iKwOEpJ7XcbxqrbcKZYJaRo6rSw0MaCM5D9+wxen5S8o7gYzKxXtW8te7Z4fQHix8Dzh6
	 yE9rJNYlrHP7gQKiV0VJCyKJH79RB5KTpijWP9vQ41BtUcKbT2lKcTg1KLfdIJ4JrznUk
	 atpVA5Wsh0xVqzGzim+NPRHx2QHbCmau4Sz/r93M4OEFxG3KgDQNuzws/lYi9uoTYbl9x
	 PB3b1NAEt0n3Sp/asGQ36zXkqFKOSXThHewqiBjs95gcXXiJd+Fm74ibrGp+unGAb+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VWGLlMYr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA303606A69C;
	Wed, 23 Dec 2026 12:56:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VWGLlMYr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 12BE71F000DE;
	Wed, 23 Dec 2026 12:56:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798030567;
	bh=+wy7tc0z+ygGr0RhPcATAuJ2FKffCAhx2FXNTV1NkbM=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=VWGLlMYrWsR/LhVOUeeffFTjiduaMySDPfT5BzRH2yUXajwb8NS2uRQBnUakbk8Dk
	 AV9mMCk0KnihcQ+cjGbsdjtBu7sDAoU9ZTDCxFLzXY4L7b0RWIlBAMHdL504uvf/zN
	 FnZvJ3esLtgt587cPRLCfG6PAVkTNv+FXR46jYOidwMFbEQOW8ckSNg5266N74ABst
	 KS/4I3fco1KXgpob51FEHVec3eG7hW+Lfx/bCWTRnc8hmrinZad1x6ZcxWUpL8r62y
	 dQ7m3SG3fxKL8mWwNH3kLfMx/sIjkI3uoWlZFeYPRW6OAmTvoPRzjHpFZvtfWwLW/f
	 mq6aKvKl7+4Rw==
Subject: Re: [PATCH net v2 6/8] net: ethernet: mtk_eth_soc: update XDP without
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
Date: Wed, 23 Dec 2026 12:56:05 +0000
Message-ID: <179803056565.179043.10772779027859206088@kernel.org>
In-Reply-To: <20261219-mtk-eth-resource-fixes-v2-6-0723d5df86db@gmail.com>
References: <20261219-mtk-eth-resource-fixes-v2-6-0723d5df86db@gmail.com>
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

- [Low] The commit message says "Detach succeeds even if the device has
  subsequently changed MTU or HWLRO state." That cannot happen in this…
- [Low] Concern: rejecting native XDP on NETSYS v1 is an undisclosed
  behaviour change, and it leaves dead `eth->prog` checks in mtk_open().

Pre-existing issues:
- [Medium] Concern: all MACs share one XDP program slot (eth->prog),
  while the netdev core tracks XDP state per net_device.

--

net: ethernet: mtk_eth_soc: update XDP without reopening the MAC

On NETSYS v2/v3, this patch creates the shared page pools with
DMA_BIDIRECTIONAL from the start. mtk_xdp_setup() can then swap XDP
programs with rcu_replace_pointer() instead of stopping and reopening the
MAC. It also rejects native XDP on devices without a page pool, and applies
the HWLRO and MTU checks only when a program is being attached.

> diff --git a/drivers/net/ethernet/mediatek/mtk_eth_soc.c b/drivers/net/ethernet/mediatek/mtk_eth_soc.c
> index 5c3b3f0d776aa..fc8ac7c73cbcd 100644
> --- a/drivers/net/ethernet/mediatek/mtk_eth_soc.c
> +++ b/drivers/net/ethernet/mediatek/mtk_eth_soc.c

[ ... ]

> @@ -3796,35 +3796,18 @@ static int mtk_xdp_setup(struct net_device *dev, struct bpf_prog *prog,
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
Native XDP is now rejected when !mtk_page_pool_enabled(eth), so eth->prog
can no longer be set on NETSYS v1. Doesn't that make the eth->prog tests in
mtk_open() dead code?

drivers/net/ethernet/mediatek/mtk_eth_soc.c:mtk_open() {
    ...
	if (!mtk_is_netsys_v2_or_greater(eth) &&
	    mtk_uses_dsa(dev) && !eth->prog) {
    ...
	if (mtk_is_netsys_v2_or_greater(eth))
		return 0;

	if (!mtk_uses_dsa(dev) || eth->prog) {
    ...
}

The commit message does describe the rejection: "Reject native XDP on
devices without a page pool". It also matches mtk_add_mac(), which sets
xdp_features only when mtk_page_pool_enabled(eth) is true. In addition,
mtk_poll_rx() calls mtk_xdp_run() only when ring->page_pool is set, so a
program attached on v1 never ran.

The later commit "net: ethernet: mtk_eth_soc: keep XDP programs per MAC" in
this series removes both eth->prog tests from mtk_open(). Could that cleanup
move into this patch, or at least be mentioned in this commit message?

>  
> -	if (dev->mtu > MTK_PP_MAX_BUF_SIZE) {
> +	if (prog && dev->mtu > MTK_PP_MAX_BUF_SIZE) {
>  		NL_SET_ERR_MSG_MOD(extack, "MTU too large for XDP");
>  		return -EOPNOTSUPP;
>  	}

[Severity: Low]
The commit message says:

    Detach succeeds even if the device has subsequently changed MTU or
    HWLRO state.

Can either of those changes actually happen in this driver?

For the MTU, mtk_add_mac() caps max_mtu below MTK_PP_MAX_BUF_SIZE:

	eth->netdev[id]->max_mtu = MTK_MAX_RX_LENGTH_2K - MTK_RX_ETH_HLEN;

That is 2048 - 18 = 2030, or 1518 on MT7628. MTK_PP_MAX_BUF_SIZE is
PAGE_SIZE - MTK_PP_PAD, which is roughly 3520 with 4K pages. So
dev->mtu > MTK_PP_MAX_BUF_SIZE could never be true, before or after this
patch, and it could not have made a detach fail.

For HWLRO, mtk_probe() is the only place that assigns eth->hwlro:

	eth->hwlro = MTK_HAS_CAPS(eth->soc->caps, MTK_HWLRO);

An attach never succeeds while hwlro is set, so no installed program can
exist for a detach to fail on.

The prog && guards are harmless. Would it be more accurate to drop that
sentence from the commit message?

The new comment in mtk_create_page_pool() has a similar problem:

	/* A sibling MAC can enable XDP_TX while this pool is live. */
	.dma_dir = DMA_BIDIRECTIONAL,

The RX rings and page pools belong to the shared struct mtk_eth, so any MAC
can attach a program while the pool is live, including the one being
configured. The actual reason for DMA_BIDIRECTIONAL is that programs are now
swapped without recreating the pool. Could the comment say that instead?

>  
> -	need_update = !!eth->prog != !!prog;
> -	if (netif_running(dev) && need_update)
> -		mtk_stop(dev);
> -
>  	old_prog = rcu_replace_pointer(eth->prog, prog, lockdep_rtnl_is_held());

[Severity: Medium]
This is a pre-existing issue that this patch did not introduce. All MACs
share the single eth->prog slot, while the netdev core tracks XDP state per
net_device.

Attaching or detaching a program on one MAC changes what mtk_xdp_run() runs
for every sibling MAC:

drivers/net/ethernet/mediatek/mtk_eth_soc.c:mtk_xdp_run() {
    ...
	prog = rcu_dereference(eth->prog);
    ...
}

mtk_xdp_setup() checks only the MTU of the calling device, and
mtk_change_mtu() tests rcu_access_pointer(eth->prog) globally as well.

Couldn't a program attached on one port then run on a sibling port, or be
removed from it, even when that port is in another netns? The core's record
of which program is attached to that sibling would then be wrong.

Since dev_xdp_install() holds its own reference on the program, this is not
a memory-safety problem. The MTU part is also moot because max_mtu is always
below MTK_PP_MAX_BUF_SIZE.

The behaviour dates back to 7c26c20da5d4 ("net: ethernet: mtk_eth_soc: add
basic XDP support"). The later commit "net: ethernet: mtk_eth_soc: keep XDP
programs per MAC" in this series fixes it. That commit moves the program
into struct mtk_mac and switches mtk_xdp_run(), mtk_xdp_setup() and
mtk_change_mtu() to mac->prog.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261219-mtk-eth-resource-fixes-v2-0-0723d5df86db%40gmail.com
