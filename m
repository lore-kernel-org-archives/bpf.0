Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797728142;
	b=ZYG0oZJWE06a10zc6nGurBk3IS0KKUpdcljPeH6ibWbkUEfuAmc2nI9B1WL7ld8zF1gg
	 1Un1Cw/s3smo1SGJJ5xYKlR5zWsT1xXtMlbc89Kivh54LpaPJJ2d7JbNcbE2doJ7DfhYt
	 6Y0JHbFcqo9agKD6MiKIhOS3o3+qOMrbsxn9XPFaQ0jgsBy55k5RF6NYklMUseUNb+B8M
	 1VBccZ+ClpXmN83TFCmkv2qqGS260zEgEeDPDwkXJ/cWys2qxLY2syPStIEX3tQlKT1a1
	 Oe20xT42cALa58aZY6zSXMrLi4pEIlq/9IU3vuyY53Dyj4LDTv6tPx1n/VBa3uNoXbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797728142;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=7dzgfbtXwyiQAmvq3xH9lG0y0hJMVwSlE8/qEmDt+r8=;
	b=gD83AYg5yfHXmQE1XdTl5Kqu0tkd/4XgVnib0euyuY7ofdxEPx6KVgNqPg/La6L4m64n
	 hnGYanfg95m1tWj6B0h3gKm4lCwQmm1Eqzk+VYnT42mSatFJhpunu3/mRoeHKJG+AJ1yM
	 X+I04lUczUmPiYQ9yMB4l2lpUpujDxv00Pl2KjQm6NaICESWNwmuLVHFeEC7Y4m8dBFQe
	 eQI6vJVFTGcrX4EAV4HBi2fojiugqhzYdDGPeCiWVbZghULw25noHCRXg71b+K/qPA/PR
	 /9ldKaOsjQbeAcn0L3PfO7ZW/LWRc0UvGiI5YLkV/nv2L8s0Y7DB7CNsdskDAPdB8mQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MGFY+uam;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE6AD606A338;
	Sun, 20 Dec 2026 00:55:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MGFY+uam
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9A2391F000DA;
	Sun, 20 Dec 2026 00:55:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797728142;
	bh=7dzgfbtXwyiQAmvq3xH9lG0y0hJMVwSlE8/qEmDt+r8=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=MGFY+uamPKZy9HlU3PDj9bLB8MFgbTorTRIP/JdAyc+LSxPsPurEKV6UPafBPDI7M
	 7w4TKkSCHI44WYsB9uVPztr3Zoy6Qi6lbuYSx864Ck/LykkeAV+YQixIV/GICXV70s
	 2Ov7OMppiZKQgcs+Uaw69Ky0MB6xPK11UqofW/4YoeB2oZsctEmKptCpgcWB5pDje+
	 tMIUIyN7uQf9eiZAanW/VLnigo2c+PYfY2ksT0I6F2X7Kozkutw5nXs3h+dsMdTWmG
	 ztQBajyplKmuYpKpRcBrTCne5txTZ1rLvw+kba3UM5t8nWW+4jYzHXacUDWuVzZnh5
	 /gsyqMaTpFkFA==
Subject:
 Re: [PATCH net-next v16 2/5] net: stmmac: remove software VLAN tag stripping
From: netdev-bot+sashiko@kernel.org
To: lorenzo.bianconi@oss.qualcomm.com
Cc: maxime.chevallier@bootlin.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 mcoquelin.stm32@gmail.com, alexandre.torgue@foss.st.com, ast@kernel.org,
 daniel@iogearbox.net, hawk@kernel.org, john.fastabend@gmail.com,
 sdf@fomichev.me, Jose.Abreu@synopsys.com, boon.leong.ong@intel.com,
 horms@kernel.org, andrii@kernel.org, eddyz87@gmail.com, memxor@gmail.com,
 martin.lau@linux.dev, song@kernel.org, yonghong.song@linux.dev,
 jolsa@kernel.org, emil@etsalapatis.com, ihor.solodrai@linux.dev,
 matthew.gerlach@altera.com, boon.khai.ng@altera.com, linux@armlinux.org.uk,
 willemb@google.com, netdev@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, bpf@vger.kernel.org, nb@tipi-net.de
Date: Sun, 20 Dec 2026 00:55:40 +0000
Message-ID: <179772814015.3147.13873630655765076704@kernel.org>
In-Reply-To: <20261218-stmmac-rx-mb-v16-2-7b4c8bcc18c3@oss.qualcomm.com>
References: <20261218-stmmac-rx-mb-v16-2-7b4c8bcc18c3@oss.qualcomm.com>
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

Critical: 0 · High: 0 · Medium: 1 · Low: 2

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] On DWXLGMAC, the RX checksum is now trusted for frames that
  still carry a VLAN C-tag in the payload, and nothing in the hardware…
- [Low] The patch carries 'Fixes: 534df0c1724b', but most of the diff is
  unrelated cleanup with behaviour changes.
- [Low] The comment this patch adds in stmmac_phylink_setup() gives a
  reason that does not depend on VLAN, yet the condition only depends on…

--

net: stmmac: remove software VLAN tag stripping

This commit removes the stmmac_rx_vlan() software VLAN stripping fallback.
It reworks stmmac_has_ip_ethertype() so that RX checksum trust depends on
whether the core provides RX VLAN offload ops. It also changes which VLAN
RX features are advertised on dwmac100/dwmac1000/DWXLGMAC, and makes the
EEE RX clock-stop policy depend on CONFIG_VLAN_8021Q.

> diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac.h b/drivers/net/ethernet/stmicro/stmmac/stmmac.h
> index db5d144adbc94..34add81e8b5aa 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/stmmac.h
> +++ b/drivers/net/ethernet/stmicro/stmmac/stmmac.h
> @@ -477,4 +477,16 @@ static inline int stmmac_selftest_get_count(struct stmmac_priv *priv)
>  }
>  #endif /* CONFIG_STMMAC_SELFTESTS */
>  
> +static inline bool stmmac_rx_8021q_offload(struct stmmac_priv *priv)
> +{
> +	return priv->hw->vlan && priv->hw->vlan->set_hw_vlan_mode &&
> +	       priv->hw->vlan->rx_hw_vlan;
> +}

[ ... ]

> diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
> index 889e3975fe1c9..602fbc6e3e578 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
> +++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
> @@ -1418,10 +1418,12 @@ static int stmmac_phylink_setup(struct stmmac_priv *priv)
>  	config->mac_requires_rxc = true;
>  
>  	/* Disable EEE RX clock stop to ensure VLAN register access works
> -	 * correctly.
> +	 * correctly. Some register accesses, e.g. from ndo_set_rx_mode(),
> +	 * need RXC and cannot block clock stop, so keep the RX clock running
> +	 * whenever VLAN support is enabled.
>  	 */
>  	if (!(priv->plat->flags & STMMAC_FLAG_RX_CLK_RUNS_IN_LPI) &&
> -	    !(priv->dev->features & NETIF_F_VLAN_FEATURES))
> +	    !IS_ENABLED(CONFIG_VLAN_8021Q))
>  		config->eee_rx_clk_stop_enable = true;

[Severity: Low]
This isn't a bug, but does the new comment in stmmac_phylink_setup() match
the condition below it?

The comment says ndo_set_rx_mode() needs RXC and cannot block clock stop.
That is true whether or not VLAN is configured. The FIXME above
stmmac_set_rx_mode() says the same thing:

 *  FIXME: This may need RXC to be running, but it may be called with BH
 *  disabled, which means we can't call phylink_rx_clk_stop*().

The condition, however, only keeps RXC running when CONFIG_VLAN_8021Q is
enabled. On CONFIG_VLAN_8021Q=n kernels eee_rx_clk_stop_enable is still
set. The PHY can then stop RXC in LPI while
stmmac_set_rx_mode()->stmmac_set_filter() runs.

Runtime behaviour matches the old NETIF_F_VLAN_FEATURES test, so this
only concerns the wording. Could the comment say that the
ndo_set_rx_mode() case is only avoided on VLAN-enabled kernels? The other
option is to keep the original VLAN-specific reason.

[ ... ]

> @@ -4895,16 +4899,26 @@ static netdev_tx_t stmmac_tso_xmit(struct sk_buff *skb, struct net_device *dev)
>   * Return: true if the ethertype can trigger the checksum engine, false
>   * otherwise
>   */
> -static bool stmmac_has_ip_ethertype(struct sk_buff *skb)
> +static bool stmmac_has_ip_ethertype(struct stmmac_priv *priv,
> +				    struct sk_buff *skb, bool xmit)
>  {
> -	int depth = 0;
> -	__be16 proto;
> +	__be16 proto, h_proto = eth_header_parse_protocol(skb);
> +	int max_l2_hlen, depth = 0;
> +
> +	/* An S-tag still in the payload may not have been parsed by the
> +	 * checksum engine; only trust it when the hardware stripped it, in
> +	 * which case h_proto is no longer ETH_P_8021AD.
> +	 */
> +	if (h_proto == htons(ETH_P_8021AD))
> +		return false;
>  
> -	proto = __vlan_get_protocol(skb, eth_header_parse_protocol(skb),
> -				    &depth);
> +	proto = vlan_get_protocol_offset_inline(skb, h_proto,
> +						skb_mac_offset(skb), &depth);
>  
> -	return (depth <= ETH_HLEN) &&
> -		(proto == htons(ETH_P_IP) || proto == htons(ETH_P_IPV6));
> +	max_l2_hlen = xmit || stmmac_rx_8021q_offload(priv) ? ETH_HLEN
> +							    : VLAN_ETH_HLEN;

[Severity: Medium]
With this change, is the RX checksum now trusted on DWXLGMAC for frames
that still carry a C-tag in the payload?

DWXLGMAC uses dwxgmac210_desc_ops together with dwxlgmac2_vlan_ops. Those
VLAN ops have no .rx_hw_vlan:

const struct stmmac_vlan_ops dwxlgmac2_vlan_ops = {
	.update_vlan_hash = dwxgmac2_update_vlan_hash,
	.enable_vlan = vlan_enable,
	.set_hw_vlan_mode = dwxlgmac2_set_hw_vlan_mode,
};

So stmmac_rx_8021q_offload() is false and max_l2_hlen becomes
VLAN_ETH_HLEN. An IPv4/IPv6 frame with a single 802.1Q tag then passes
with depth 18. stmmac_rx() and stmmac_dispatch_skb_zc() set
CHECKSUM_UNNECESSARY for it.

Before this patch, probe set hw_vlan_en = true on every xmac core, so
stmmac_rx_vlan() never ran on DWXLGMAC. The tag stayed in the payload,
depth was above ETH_HLEN, and these frames always got a software checksum.

The status check also can't catch a frame that the checksum engine
skipped. dwxgmac2_get_rx_status() never returns csum_none and doesn't
look at the L34T field:

	if (unlikely((rdes3 & XGMAC_RDES3_ES) && (rdes3 & XGMAC_RDES3_LD)))
		return discard_frame;
	...
	return good_frame;

DWXGMAC uses the same descriptor ops. With rx-vlan-offload off it keeps
the ETH_HLEN limit and rejects in-payload tags. The two cores share an RX
status format but now get opposite trust policies. The choice depends on
whether the driver implements .rx_hw_vlan, not on what the checksum
engine does.

The commit message puts DWXLGMAC among "cores that cannot strip VLAN tags
in hardware". However, dwxlgmac2_set_hw_vlan_mode() already writes
VLAN_EDVLP into the VLAN_TAG register. What the driver lacks for this core
is .rx_hw_vlan.

Is it known that the XLGMAC checksum engine verifies L4 checksums on
frames with a single C-tag? If it doesn't, a corrupted TCP/UDP payload
from a peer would be passed up as CHECKSUM_UNNECESSARY. The patch also
carries a Fixes: tag, so this change would be backported to stable.

> +	return depth <= max_l2_hlen &&
> +	       (proto == htons(ETH_P_IP) || proto == htons(ETH_P_IPV6));
>  }

[ ... ]

> @@ -8269,15 +8245,15 @@ static int __stmmac_dvr_probe(struct device *device,
>  	ndev->features |= ndev->hw_features | NETIF_F_HIGHDMA;
>  	ndev->watchdog_timeo = msecs_to_jiffies(watchdog);
>  #ifdef STMMAC_VLAN_TAG_USED
> -	/* Both mac100 and gmac support receive VLAN tag detection */
> -	ndev->features |= NETIF_F_HW_VLAN_CTAG_RX;
> -	if (priv->plat->core_type == DWMAC_CORE_XGMAC)
> -		ndev->features |= NETIF_F_HW_VLAN_STAG_RX;
> -
> -	if (dwmac_is_xmac(priv->plat->core_type)) {
> +	if (stmmac_rx_8021q_offload(priv)) {
> +		ndev->features |= NETIF_F_HW_VLAN_CTAG_RX;
>  		ndev->hw_features |= NETIF_F_HW_VLAN_CTAG_RX;
>  		priv->hw->hw_vlan_en = true;
>  	}
> +
> +	if (stmmac_rx_8021ad_offload(priv))
> +		ndev->features |= NETIF_F_HW_VLAN_STAG_RX;
> +

[Severity: Low]
The Fixes: tag points at 534df0c1724b. That commit only widened this probe
gate from GMAC4 to all xmac cores. Gating CTAG_RX, hw_vlan_en and STAG_RX
on .rx_hw_vlan here looks like the part that actually fixes it.

The rest of the patch does other things:

  - removes stmmac_rx_vlan() on all cores
  - drops NETIF_F_HW_VLAN_CTAG_RX from dwmac100/dwmac1000
  - reworks the checksum trust logic in stmmac_has_ip_ethertype()
  - rewrites the EEE RX clock-stop condition

stmmac_has_ip_ethertype() now calls vlan_get_protocol_offset_inline().
That relies on the struct vlan_type_depth implementation from
7a4cd71fa4514c (February 2026). Stable trees that contain 534df0c1724b
(6.16 and later) don't have it. A backport will either fail to apply or
need manual edits to the checksum code. If it does get backported, it
also brings the dwmac100/dwmac1000 feature change and the DWXLGMAC
checksum change to stable.

The patch is also part of a net-next series (XDP RX multi-buff), not a
standalone net submission.

Would it make sense to send the probe gating fix to net on its own with
the Fixes: tag? The software stripping removal and the checksum rework
could then go to net-next without it.

>  	if (priv->dma_cap.vlhash) {
>  		ndev->features |= NETIF_F_HW_VLAN_CTAG_FILTER;
>  		if (priv->plat->core_type == DWMAC_CORE_XGMAC)

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261218-stmmac-rx-mb-v16-0-7b4c8bcc18c3%40oss.qualcomm.com
