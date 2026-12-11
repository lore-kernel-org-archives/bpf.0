Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796989415;
	b=2xsAigeCBHU23BBFLlBJQ1fiH6FpkAGzP7bIrj/had22ZcuHFK72OryXI3GRrRNwa4zu
	 42xqNqYHX3ZAswh9HIzsFwGenPgaca008cu7ReMc8nneE9Hs6nYBPzsU06N9IKxTmkaQO
	 0ziHsjBhuYmGuiRLYTGkBEoDZK2r6sgmzubN4x5zC9CBilQfAdb6uQPnvi5ZkbN3I10kM
	 PUVpbWyvzfKnEx8CwMsNjPkzbrUQaBWJ4vLiHzO5faXEGuNGwCsjadO6neRWnXTLVZCXK
	 lHtszqQDuQ/06B7OpCZjbjMEmgmPxE56Z3KsGgTcN6bZOVdT793O4gKxpSeKxR08N2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796989415;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=HFO/A4kZWidlpVgPrSTBLzmMhVh/EhinyKVAWsaQRhI=;
	b=ANPk6pPORk9qAqxEGdCbJ+KtVIgC/NiWy9IEHpFDvTpoKvCPK/z60UNYT/7Gf6ST3iRw
	 A7XQYoMC+RFM0Rn0hi3rGmwqHGcDetO1yfFKFmHs/12H3U3DZhPJtxAcNlxYB66qOPpuc
	 5UuUW8DE5mmpYy0D30RPui3CXeczM2PfkGlvDwBDojU5ilILyt4SVtFWcQxkxJf6bXtX5
	 FlvHe92MDgti3wubyr9aQzkWpdTIGS8X4MWUuAR77b2yW+TLW4LdMmPsP7K2Ip38A7O57
	 QjhERWlT5sEz8oegbKdpm0My1zeFB0+HoL2AA2X9+8f2HalTHY57LDDvUqIAwkRkqWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QO6nWx1S;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05C26606A31A;
	Fri, 11 Dec 2026 11:43:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QO6nWx1S
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 36EA21F0092B;
	Fri, 11 Dec 2026 11:43:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796989414;
	bh=HFO/A4kZWidlpVgPrSTBLzmMhVh/EhinyKVAWsaQRhI=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=QO6nWx1S43Q1LCXISDgns//oPoLgJzviJlxE5athMFX9MxJBhoQsNnYJxNx/4ZKub
	 jhYX3vsqjvSHaN3cVfkysfhRwAddpzc+qRUiMFffuornJfFpxM4bO2je1svUtRWi75
	 lhPMa53Q6TsHRn/99V3C+btT9eXuJdzLq8TB71v7JpLjCqnTxdcNAk4MsYujHqzsih
	 NuUXQo4SoGLVolvx+C6vjcEJWxUPTRfKlDy3D9TGNqyyffZ5+7zRkB1/8x+Dwa13Oe
	 ItxCk0XpFEBJX5r0AJ5F/Zzq08laQSiuv3n169AxP4hoN0kpI9Qgf4EqVRdsWAi4hf
	 Mo3pXhMpvj42Q==
Subject: Re: [PATCH net-next 2/4] eth: mpnic: report per-skb Rx hashes
From: netdev-bot+sashiko@kernel.org
To: daniel.zahka@gmail.com
Cc: alexanderduyck@fb.com, kuba@kernel.org, kernel-team@meta.com,
 andrew+netdev@lunn.ch, davem@davemloft.net, pabeni@redhat.com, ast@kernel.org,
 daniel@iogearbox.net, hawk@kernel.org, john.fastabend@gmail.com,
 sdf@fomichev.me, dimitri.daskalakis1@gmail.com, mohsin.bashr@gmail.com,
 edumazet@kernel.org, linux-kernel@vger.kernel.org, netdev@vger.kernel.org,
 bpf@vger.kernel.org, daskald@meta.com
Date: Fri, 11 Dec 2026 11:43:32 +0000
Message-ID: <179698941267.3148.15430380908599657479@kernel.org>
In-Reply-To: <20261209-mpnic-rss-v1-2-76f5baa71327@gmail.com>
References: <20261209-mpnic-rss-v1-2-76f5baa71327@gmail.com>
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

- [Low] mpnic_rx_hash() in drivers/net/ethernet/meta/mpnic/mpnic_txrx.c
  only ever reports PKT_HASH_TYPE_L4 or PKT_HASH_TYPE_NONE.

--

eth: mpnic: report per-skb Rx hashes

This commit turns on NETIF_F_RXHASH for mpnic. It fills in the skb hash
from the 32b RSS hash in the Rx metadata completion descriptor.
mpnic_rss_write() builds a bitmap of RCD packet types that are hashed on
the full 4-tuple, and mpnic_rx_hash() uses it to decide when to report
PKT_HASH_TYPE_L4.

> diff --git a/drivers/net/ethernet/meta/mpnic/mpnic_txrx.c b/drivers/net/ethernet/meta/mpnic/mpnic_txrx.c
> index 90bb37fab8cad..c5b606e390901 100644
> --- a/drivers/net/ethernet/meta/mpnic/mpnic_txrx.c
> +++ b/drivers/net/ethernet/meta/mpnic/mpnic_txrx.c
> @@ -831,6 +831,21 @@ static void mpnic_rx_csum(u64 rcd, struct sk_buff *skb,
>  	}
>  }
>  
> +static void mpnic_rx_hash(u64 rcd, struct sk_buff *skb)
> +{
> +	unsigned int pkt_type = FIELD_GET(MPNIC_RCD_META_PKT_TYPE, rcd);
> +	struct mpnic_net *mpn = netdev_priv(skb->dev);
> +	enum pkt_hash_types type = PKT_HASH_TYPE_NONE;
> +
> +	if (unlikely(!(skb->dev->features & NETIF_F_RXHASH)))
> +		return;
> +
> +	if (READ_ONCE(mpn->rss_l4_hash_mask) & BIT(pkt_type))
> +		type = PKT_HASH_TYPE_L4;
> +
> +	skb_set_hash(skb, FIELD_GET(MPNIC_RCD_META_RSS_HASH, rcd), type);

[Severity: Low]
When the driver already knows the hash layer, should this also report
PKT_HASH_TYPE_L3 (and PKT_HASH_TYPE_L2)?

As written, mpnic_rx_hash() only ever picks PKT_HASH_TYPE_L4 or
PKT_HASH_TYPE_NONE.

mpnic_pkt_hash_opt[] maps the IPV4, IPV6, V6V4 and V6V6 packet types to
MPNIC_IPV4_HASH_OPT and MPNIC_IPV6_HASH_OPT. mpnic_rss_init() sets both
of those to an L3 hash:

drivers/net/ethernet/meta/mpnic/mpnic_rpc.c:mpnic_rss_init() {
    ...
	u32 l3 = RXH_IP_SRC | RXH_IP_DST;
    ...
	mpn->rss_flow_hash[MPNIC_ETHER_HASH_OPT] = RXH_L2DA;
	mpn->rss_flow_hash[MPNIC_IPV4_HASH_OPT] = l3;
	mpn->rss_flow_hash[MPNIC_IPV6_HASH_OPT] = l3;
    ...
}

So those frames get PKT_HASH_TYPE_NONE, which skbuff.h describes as
"Undefined type". The same is true for OTHER frames, which are hashed on
RXH_L2DA.

The comment above enum pkt_hash_types says "A driver should set the most
specific hash possible". It only allows a less specific type if the
driver "can't unambiguously determine" the layer.

mpnic_rss_write() already walks rss_flow_hash[] to build
rss_l4_hash_mask. Could it build L3 and L2 masks the same way? For
comparison, fbnic_skb_hash_type() in the fbnic driver reports L4, L3 and
L2.

skb_set_hash() only checks for type == PKT_HASH_TYPE_L4, and mpnic does
not implement xmo_rx_hash. That means the resulting skb hash fields are
the same either way. The only effect is that the reported type is less
specific than it could be.

The later patches in the series don't change mpnic_rx_hash(), so this is
still the case at the end of the series.

> +}
> +

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261209-mpnic-rss-v1-0-76f5baa71327%40gmail.com
