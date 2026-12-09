Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796840679;
	b=cxijEt9FrlzZk8ABJuO7j1cV8omlXdNBLh0ZPe/HTZtWEWnFcyhluSZFAYlokHqgzwyu
	 kaoqcuAvYM2BnpaqOKW9GRjmc+vFVypkSaJAeRieI3NZGJaYuXnNyLhRqKO+oxnbcZoQJ
	 /RhQHMXvAiUyhQaRQgJCNDuBkBtdmsXEi534Vdltlo6yfpcnw48qXsIovjcm1gThL0llQ
	 HOtEX9/1E+Gp+MdULptCc+ybcisfwwMkdCysJiXLrpTmPSesXwXvknL9B66JdRrmDjwCk
	 CxhUJ9bOh55l2oczwm6n0wydRlZT3ZupXi/uR86NmqNX4h/01AwohEfbJ9GWT3ulCng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796840679;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=E/yLDXtYXOxSYnipjG0KNSPS7rvbqrLoJaKWxNgKdo4=;
	b=d2dtNPBgSBDRK8kf20/eiLsetRO6eth5hbEHkbAQjcuJy6x1PxhnVsPxo22gSRdFtmTy
	 okbIUTpgsBhtW1+hl0Rq1qp/pJ5RKluCM7cJaphCiGjs44EnQm77bGwRWLhSOYhdkJWah
	 +aHzJ5ro2q9A0jQA3rhlMoN87Q3rieAMAAnGWKccC9NOjXo3INLxvzjdBrrmLjURk7QhT
	 ynygSmX9TCD83WkE88jLF8s45+9Jcc0vj05raq+/LiBb1Fe17fyruSrVPvXEnxEgAkuF4
	 HmCzHRyS3w8xy+QES+X6+atGfk6PoGXvSPGPhYnRliyAgYfHm5wc+wfZVIRIcslSnRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LP2qNj1b;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2032606A31A;
	Wed,  9 Dec 2026 18:24:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LP2qNj1b
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6FB3D1F0092B;
	Wed,  9 Dec 2026 18:24:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796840679;
	bh=E/yLDXtYXOxSYnipjG0KNSPS7rvbqrLoJaKWxNgKdo4=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=LP2qNj1bwFp7y6rmy0dTFyjzV0N9Ztb37/4P22/6lqGgfBznaaMQglpzHkLbbtIb1
	 +gRAwmiXHJA2oNpFyPPDmvf3RJZHYzmmipTFXbsgsHPnXrDIB+EsAWRmLE//fIPiVB
	 giET2z3lxsfD5qILB2rhSbLmaLBYktmAYKNBnJ7EjzpNKRIzC34gdKYpczt+7XweBH
	 4p0ifhJKCGwsmAt+tkVdYqhZTBSqrFRIlDISSOLV0NVieCkD7RNcDTT0tZT1lrNuMO
	 jDi4ZKnqC6klDeSQSSRgt2wc/YNpdk+NM9G0nJwRwhvhhQO7ZQvRV+El908bsD/sP9
	 2+w+Sb/RK3lTA==
Message-ID: <188342a2-423d-4c43-b34a-6fd5a7058aeb@kernel.org>
Date: Wed, 9 Dec 2026 19:24:33 +0100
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
Subject: Re: [PATCH net-next v2] net: mana: add XDP RX hash metadata
To: Shradha Gupta <shradhagupta@linux.microsoft.com>, netdev@vger.kernel.org
Cc: linux-hyperv@vger.kernel.org, bpf@vger.kernel.org,
 Haiyang Zhang <haiyangz@microsoft.com>, Wei Liu <wei.liu@kernel.org>,
 Dexuan Cui <decui@microsoft.com>, Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S . Miller" <davem@davemloft.net>, Eric Dumazet
 <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>,
 Simon Horman <horms@kernel.org>, Alexei Starovoitov <ast@kernel.org>,
 Daniel Borkmann <daniel@iogearbox.net>,
 John Fastabend <john.fastabend@gmail.com>,
 Stanislav Fomichev <sdf@fomichev.me>
References: <20261208064435.759203-1-shradhagupta@linux.microsoft.com>
Content-Language: en-US
From: Jesper Dangaard Brouer <hawk@kernel.org>
In-Reply-To: <20261208064435.759203-1-shradhagupta@linux.microsoft.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit




On 12/8/26 07:44, Shradha Gupta wrote:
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
> Changes in v2:
> - Use an ordered mapping table for explicit precedence.
> - Prefer IPv6 extension-header types over their base types.
> - Link to v1: https://lore.kernel.org/netdev/20261203113055.431519-1-shradhagupta@linux.microsoft.com/
> 
>   .../net/ethernet/microsoft/mana/mana_bpf.c    | 52 +++++++++++++++++++
>   drivers/net/ethernet/microsoft/mana/mana_en.c | 11 ++--
>   include/net/mana/mana.h                       |  7 +++
>   3 files changed, 67 insertions(+), 3 deletions(-)
> 
> diff --git a/drivers/net/ethernet/microsoft/mana/mana_bpf.c b/drivers/net/ethernet/microsoft/mana/mana_bpf.c
> index 494267b30..08362c2b0 100644
> --- a/drivers/net/ethernet/microsoft/mana/mana_bpf.c
> +++ b/drivers/net/ethernet/microsoft/mana/mana_bpf.c
> @@ -10,6 +10,58 @@
>   
>   #include <net/mana/mana.h>
>   
> +struct mana_xdp_rss_type {
> +	u16 ndis_type;
> +	enum xdp_rss_hash_type xdp_type;
> +};
> +
> +static const struct mana_xdp_rss_type mana_xdp_rss_types[] = {
> +	{ NDIS_HASH_TCP_IPV4, XDP_RSS_TYPE_L4_IPV4_TCP },
> +	{ NDIS_HASH_UDP_IPV4, XDP_RSS_TYPE_L4_IPV4_UDP },
> +	{ NDIS_HASH_TCP_IPV6_EX, XDP_RSS_TYPE_L4_IPV6_TCP_EX },
> +	{ NDIS_HASH_UDP_IPV6_EX, XDP_RSS_TYPE_L4_IPV6_UDP_EX },
> +	{ NDIS_HASH_TCP_IPV6, XDP_RSS_TYPE_L4_IPV6_TCP },
> +	{ NDIS_HASH_UDP_IPV6, XDP_RSS_TYPE_L4_IPV6_UDP },
> +	{ NDIS_HASH_IPV4, XDP_RSS_TYPE_L3_IPV4 },
> +	{ NDIS_HASH_IPV6_EX, XDP_RSS_TYPE_L3_IPV6_EX },
> +	{ NDIS_HASH_IPV6, XDP_RSS_TYPE_L3_IPV6 },
> +};
> +
> +static enum xdp_rss_hash_type mana_xdp_rss_type(u16 hash_type)
> +{
> +	unsigned int i;
> +
> +	for (i = 0; i < ARRAY_SIZE(mana_xdp_rss_types); i++)
> +		if (hash_type & mana_xdp_rss_types[i].ndis_type)
> +			return mana_xdp_rss_types[i].xdp_type;
> +
> +	return XDP_RSS_TYPE_NONE;
> +}


Thanks for fixing the _EX order. But I don't like a for-loop here.
This is XDP fast-path code, and it runs for every packet where the
prog reads the RX hash. The loop is a search, not a lookup: an L3-only
IPv6 packet walks all 9 entries.

By "lookup table" I meant a table that the hash type indexes, like igc
and mlx5 do. Their HW gives a small encoded type, so they index the
table with it directly. MANA's rx_hashtype is a bitmask, with a
separate bit for each NDIS hash type. So, I understood the V1 choice
of a simple if-statement function.


I asked AI, and it suggested using __fls() to find the highest set
bit, and using that bit position as an index into a lookup table.

The bits come in three groups, one per IP type. In each group, the
L3-only bit is the lowest bit, and the two L4 bits follow:

   group     L3 bit       L4 bits
   IPv4      0 IPV4       1 TCP_IPV4      2 UDP_IPV4
   IPv6      3 IPV6       4 TCP_IPV6      5 UDP_IPV6
   IPv6 EX   6 IPV6_EX    7 TCP_IPV6_EX   8 UDP_IPV6_EX

So the highest set bit gives the precedence you want: L4 wins over L3
inside a group, and the _EX types win over the base types. There is
one exception: the L3 bit IPV6_EX (bit 6) is above the IPv6 L4 bits
(4 and 5). The fix is to clear the L3 bits when any L4 bit is set,
which is the MANA_HASH_L4 test that mana_rx_skb() already does for
the skb path.

This is the untested AI code:

static const enum xdp_rss_hash_type mana_xdp_rss_type[] = {
	[ilog2(NDIS_HASH_IPV4)]		= XDP_RSS_TYPE_L3_IPV4,
	[ilog2(NDIS_HASH_TCP_IPV4)]	= XDP_RSS_TYPE_L4_IPV4_TCP,
	[ilog2(NDIS_HASH_UDP_IPV4)]	= XDP_RSS_TYPE_L4_IPV4_UDP,
	[ilog2(NDIS_HASH_IPV6)]		= XDP_RSS_TYPE_L3_IPV6,
	[ilog2(NDIS_HASH_TCP_IPV6)]	= XDP_RSS_TYPE_L4_IPV6_TCP,
	[ilog2(NDIS_HASH_UDP_IPV6)]	= XDP_RSS_TYPE_L4_IPV6_UDP,
	[ilog2(NDIS_HASH_IPV6_EX)]	= XDP_RSS_TYPE_L3_IPV6_EX,
	[ilog2(NDIS_HASH_TCP_IPV6_EX)]	= XDP_RSS_TYPE_L4_IPV6_TCP_EX,
	[ilog2(NDIS_HASH_UDP_IPV6_EX)]	= XDP_RSS_TYPE_L4_IPV6_UDP_EX,
};

static int mana_xdp_rx_hash(const struct xdp_md *ctx, u32 *hash,
			    enum xdp_rss_hash_type *rss_type)
{
	const struct mana_xdp_buff *mxdp = (const void *)ctx;
	u16 type = mxdp->cqe->rx_hashtype;

	if (!(mxdp->xdp.rxq->dev->features & NETIF_F_RXHASH) || !type)
		return -ENODATA;

	/* L4 wins over L3. Needed as IPV6_EX is above the IPv6 L4 bits */
	if (type & MANA_HASH_L4)
		type &= MANA_HASH_L4;

	*hash = mxdp->pkt_hash;
	*rss_type = mana_xdp_rss_type[__fls(type)];

	return 0;
}

rx_hashtype is a 9-bit field, so __fls() returns 0..8, and the table
has an entry for every bit. That is one instruction and one load, no
loop and no bounds check, and the XDP_RSS_TYPE_NONE case goes away.
The precedence is the same as in your v2.

Can the HW set more than one hash-type bit in a CQE? If it always sets
exactly one bit, then the MANA_HASH_L4 masking is not needed either,
and the commit message does not need the precedence rule.


Did you test this with the xdp_hw_metadata tool
(tools/testing/selftests/bpf/xdp_hw_metadata.c) on MANA? It would be
good to mention the result in the commit message.

--Jesper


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
> base-commit: a16891a6c2f7d76bc491eacfe35e9e6408d7e4b5

