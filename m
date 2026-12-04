Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796381261;
	b=gBCPVDRa8mfsyv5z2vK3KY0Zbuwcx0RnQoqVJ/ZY1A4L/2Az0UFDH1z9Gzc4mWIJ/npw
	 Vhpxw2mMm3NGOO2wBk5GxrqbzU7YzOELByioLXMMTqKBL0u1ewoRD43AGUbboYMxtuusd
	 DzuMr8uhVHXCV018O5Tpt2ge6EkOZ9Ef+7CAWiQefrXp9QJdu5VYNWcx1bYC1jHVCAzpS
	 B9e9nBavKuxdTQsxW2equ6iRyu65n8zKdA/e5cVj7ZoSv/HwJ73acaJI0QW0fOSYOmRYm
	 n/yum9MK5EDCou8P/z1HtxBd2osVhrHExouFSnCze/j9EN+Als9vK0Fvp8gDzaHf0hA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796381261;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=pWOW7ee0ymGG0cJjrYXinmUbtZq8wvvntPTUud+wCOI=;
	b=HwkMFKaQONedBQm3HHrT3ARDa3eTtMFsWdB6p1+i44dnFOQHLik7uJ8ux7hdEEAJJvD5
	 s3oKgjBkJEdBfWQoKC5bFtvE+1ho+/WdPK2VM/mNR0SQ4ZLgMyjz2VAXEcyTz+ceTi7O7
	 PFknnEeuZM+DQ92xVif4MUSk1Wqg1dHSDxEq4ghTpnTZGbLZK7lxdzyDA/ObItwI0SdkM
	 Zptq6fozg7m0+u8qoZHeXPlxXo9s1NHE13hA/KvGX0bMn2IyrllP9k0N7n8pHPB0apGBE
	 cytXMzEuid6foqGo07Z8zowWVgckizmxOsc17r89d2bG6KUCfkhcKe3jVkGpGs5m3sw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V9ocCHYp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D488606A337;
	Fri,  4 Dec 2026 10:47:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V9ocCHYp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2B4C71F000CE;
	Fri,  4 Dec 2026 10:47:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796381261;
	bh=pWOW7ee0ymGG0cJjrYXinmUbtZq8wvvntPTUud+wCOI=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=V9ocCHYptXEyuFNNwaskRJ+9yAGZGmxbS1hu6qcc0VzDv4uKSVlGl8YxXDHDRYCOG
	 NmVHgK4aJTiKDYaehC2JsvcFLZqC5Z3OUsrXTfS2KySeptZHDH8Qo3C3zYYSVnrcbX
	 katikzx0RYEG2YFPmnCig7fqbSHXe076J8fKnXc04lgT7rKYy3oecegkibq6b8BJ/7
	 Ign93ora+T2qgL4XrxVjGTgZpS9Ft9yT6pjGv5iFnbRmvXU0eReyUeKFVB68sTVxnU
	 Ydj8Tv8wBtUJkOMZ96FdXQy4vQpat1Wgaj1Mmaw1co9Z5j0AQIuVgO1tsJaSk8TmY4
	 E8Gcv9nxDWmxw==
Message-ID: <58dfd816-19ab-4340-a8b1-646405b07609@kernel.org>
Date: Fri, 4 Dec 2026 11:47:35 +0100
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net-next] net: mana: add XDP RX hash metadata
To: Shradha Gupta <shradhagupta@linux.microsoft.com>, netdev@vger.kernel.org
Cc: linux-hyperv@vger.kernel.org, bpf@vger.kernel.org,
 "K . Y . Srinivasan" <kys@microsoft.com>,
 Haiyang Zhang <haiyangz@microsoft.com>, Wei Liu <wei.liu@kernel.org>,
 Dexuan Cui <decui@microsoft.com>, Long Li <longli@microsoft.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S . Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@google.com>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Simon Horman <horms@kernel.org>, Alexei Starovoitov <ast@kernel.org>,
 Daniel Borkmann <daniel@iogearbox.net>,
 John Fastabend <john.fastabend@gmail.com>,
 Stanislav Fomichev <sdf@fomichev.me>
References: <20261203113055.431519-1-shradhagupta@linux.microsoft.com>
Content-Language: en-US
From: Jesper Dangaard Brouer <hawk@kernel.org>
In-Reply-To: <20261203113055.431519-1-shradhagupta@linux.microsoft.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 12/3/26 12:30, Shradha Gupta wrote:
> XDP programs attached to a MANA netdevice currently cannot access the
> receive RSS hash or its protocol type. They must either recompute the
> hash or operate without metadata that the hardware has already
> provided.
> 
> Expose the hardware RSS hash and type through xdp_metadata_ops so XDP
> programs can use the same receive-hash information as the skb path.
> Keep the hash value packet-local for coalesced receive completions, and
> decode the NDIS hash-type bitmask with protocol-specific L4 types
> taking precedence over L3-only types. Return -ENODATA when no
> recognized hash type is present.
> 
> Reviewed-by: Haiyang Zhang <haiyangz@microsoft.com>
> Signed-off-by: Shradha Gupta <shradhagupta@linux.microsoft.com>
> ---
>   .../net/ethernet/microsoft/mana/mana_bpf.c    | 48 +++++++++++++++++++
>   drivers/net/ethernet/microsoft/mana/mana_en.c | 11 +++--
>   include/net/mana/mana.h                       |  7 +++
>   3 files changed, 63 insertions(+), 3 deletions(-)
> 
> diff --git a/drivers/net/ethernet/microsoft/mana/mana_bpf.c b/drivers/net/ethernet/microsoft/mana/mana_bpf.c
> index 494267b30..5aec18b19 100644
> --- a/drivers/net/ethernet/microsoft/mana/mana_bpf.c
> +++ b/drivers/net/ethernet/microsoft/mana/mana_bpf.c
> @@ -10,6 +10,54 @@
>   
>   #include <net/mana/mana.h>
>   
> +static enum xdp_rss_hash_type mana_xdp_rss_type(u16 hash_type)
> +{
> +	if (hash_type & NDIS_HASH_TCP_IPV4)
> +		return XDP_RSS_TYPE_L4_IPV4_TCP;
> +	if (hash_type & NDIS_HASH_UDP_IPV4)
> +		return XDP_RSS_TYPE_L4_IPV4_UDP;
> +	if (hash_type & NDIS_HASH_TCP_IPV6_EX)
> +		return XDP_RSS_TYPE_L4_IPV6_TCP_EX;
> +	if (hash_type & NDIS_HASH_UDP_IPV6_EX)
> +		return XDP_RSS_TYPE_L4_IPV6_UDP_EX;
> +	if (hash_type & NDIS_HASH_TCP_IPV6)
> +		return XDP_RSS_TYPE_L4_IPV6_TCP;
> +	if (hash_type & NDIS_HASH_UDP_IPV6)
> +		return XDP_RSS_TYPE_L4_IPV6_UDP;
> +	if (hash_type & NDIS_HASH_IPV4)
> +		return XDP_RSS_TYPE_L3_IPV4;
> +	if (hash_type & NDIS_HASH_IPV6)
> +		return XDP_RSS_TYPE_L3_IPV6;
> +	if (hash_type & NDIS_HASH_IPV6_EX)
> +		return XDP_RSS_TYPE_L3_IPV6_EX;

Why does NDIS_HASH_IPV6 take precedence over NDIS_HASH_IPV6_EX?

Especially when above NDIS_HASH_TCP_IPV6_EX takes precedence over 
NDIS_HASH_TCP_IPV6.

Other drivers have a lookup table to avoid this kind of if-statements,
but I assume you have some good reason for not doing a lookup table(?)

--Jesper

> +
> +	return XDP_RSS_TYPE_NONE;
> +}
> +
> +static int mana_xdp_rx_hash(const struct xdp_md *ctx, u32 *hash,
> +			    enum xdp_rss_hash_type *rss_type)
> +{
> +	const struct mana_xdp_buff *mxdp = (const void *)ctx;
> +	enum xdp_rss_hash_type hash_type;
> +
> +	if (!(mxdp->xdp.rxq->dev->features & NETIF_F_RXHASH) ||
> +	    !mxdp->cqe->rx_hashtype)
> +		return -ENODATA;
> +
> +	hash_type = mana_xdp_rss_type(mxdp->cqe->rx_hashtype);
> +	if (hash_type == XDP_RSS_TYPE_NONE)
> +		return -ENODATA;
> +
> +	*hash = mxdp->pkt_hash;
> +	*rss_type = hash_type;
> +
> +	return 0;
> +}
> +
> +const struct xdp_metadata_ops mana_xdp_metadata_ops = {
> +	.xmo_rx_hash		= mana_xdp_rx_hash,
> +};
> +
>   void mana_xdp_tx(struct sk_buff *skb, struct net_device *ndev)
>   {
>   	u16 txq_idx = skb_get_queue_mapping(skb);
> diff --git a/drivers/net/ethernet/microsoft/mana/mana_en.c b/drivers/net/ethernet/microsoft/mana/mana_en.c
> index 95bf153c3..6bfc3cff1 100644
> --- a/drivers/net/ethernet/microsoft/mana/mana_en.c
> +++ b/drivers/net/ethernet/microsoft/mana/mana_en.c
> @@ -2145,7 +2145,11 @@ static void mana_rx_skb(void *buf_va, bool from_pool,
>   	struct net_device *ndev = rxq->ndev;
>   	u16 rxq_idx = rxq->rxq_idx;
>   	struct napi_struct *napi;
> -	struct xdp_buff xdp = {};
> +	struct mana_xdp_buff mxdp = {
> +		.cqe = cqe,
> +		.pkt_hash = pkt_hash,
> +	};
> +	struct xdp_buff *xdp = &mxdp.xdp;
>   	struct sk_buff *skb;
>   	u32 act;
>   
> @@ -2157,7 +2161,7 @@ static void mana_rx_skb(void *buf_va, bool from_pool,
>   		return;
>   	}
>   
> -	act = mana_run_xdp(ndev, rxq, &xdp, buf_va, from_pool, pkt_len);
> +	act = mana_run_xdp(ndev, rxq, xdp, buf_va, from_pool, pkt_len);
>   
>   	if (act == XDP_REDIRECT && !rxq->xdp_rc)
>   		return;
> @@ -2165,7 +2169,7 @@ static void mana_rx_skb(void *buf_va, bool from_pool,
>   	if (act != XDP_PASS && act != XDP_TX)
>   		goto drop_xdp;
>   
> -	skb = mana_build_skb(rxq, buf_va, pkt_len, &xdp);
> +	skb = mana_build_skb(rxq, buf_va, pkt_len, xdp);
>   
>   	if (!skb)
>   		goto drop;
> @@ -3968,6 +3972,7 @@ static int mana_probe_port(struct mana_context *ac, int port_idx,
>   
>   	ndev->netdev_ops = &mana_devops;
>   	ndev->ethtool_ops = &mana_ethtool_ops;
> +	ndev->xdp_metadata_ops = &mana_xdp_metadata_ops;
>   	ndev->mtu = ETH_DATA_LEN;
>   	ndev->max_mtu = gc->adapter_mtu - ETH_HLEN;
>   	ndev->min_mtu = ETH_MIN_MTU;
> diff --git a/include/net/mana/mana.h b/include/net/mana/mana.h
> index 84afc4199..1085266e3 100644
> --- a/include/net/mana/mana.h
> +++ b/include/net/mana/mana.h
> @@ -297,6 +297,12 @@ struct mana_rxcomp_oob {
>   	u32 rx_wqe_offset;
>   }; /* HW DATA */
>   
> +struct mana_xdp_buff {
> +	struct xdp_buff xdp;
> +	const struct mana_rxcomp_oob *cqe;
> +	u32 pkt_hash;
> +};
> +
>   struct mana_tx_comp_oob {
>   	struct mana_cqe_header cqe_hdr;
>   
> @@ -717,6 +723,7 @@ void mana_pre_dealloc_rxbufs(struct mana_port_context *apc);
>   void mana_unmap_skb(struct sk_buff *skb, struct mana_port_context *apc);
>   
>   extern const struct ethtool_ops mana_ethtool_ops;
> +extern const struct xdp_metadata_ops mana_xdp_metadata_ops;
>   extern struct dentry *mana_debugfs_root;
>   
>   /* A CQ can be created not associated with any EQ */
> 
> base-commit: ed3135d0881a926de56a7f490dea3d51698ba118

