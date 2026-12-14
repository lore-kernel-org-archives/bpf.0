Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=13.77.154.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797228723;
	b=fepIpG0QwshL5hXF1wY+moejtl21703U6HFvcaqKF4F+T8rEqi6s5/1HUdOZnQoMapcg
	 mBr9yjxWqvYnenyU2GRud2YHCbr25sVMDrKxSqiGnbgf8fowtxC5odMNISWa13gqky60C
	 Nu6gDqdoAzvjUBxTtK1lQXorbneJCnt9+9Ge/euJVPKJ7YBXhgKWoUVR17J2PUnOQHqAj
	 1rjCts1Ch3Vt1Du/QdQV154tfTfuncSaB/MxqZf51+relyny30vjbzp8ZM6UqPqPxdiE6
	 eZH1xY2iVI3GUZidH9OXxVnfhIRgonpzcsoeKQ9pjT1S6v4AogvVtICiuT2rqSqGW7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797228723;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To;
	bh=349XLq/l59uY5q9qisEzwluuw6yH4gThvysmCDHnIrk=;
	b=q33tqVJ7Pp++IQdfD5VhLCmM1QuIm6LKEVyiEnOqBDKhTOeIIf+0PSgYQN6aTJxJhXVK
	 l/gmp1yxZYHENZjTtmt9MD+ovjb9YYjnaFUUt7n1Xt5WYqH1BUHlilXbizmWP/TiBx++D
	 FyAZ1zZDdGdKISK7PwTfxKnYMFawg2HxPyGvxttZKUm92YgjRb6A/UoSa8ugvhXhu1Er8
	 D3f5YWB9fYiYFTBE9LKj5fI4TDf1HUqfghaaGhIHmmmm4kkF0vOU8tZ+FhJYskxUlZ+Ne
	 ZCd+8Dt6VUh0bwUuVpDv7leOBdL/czVYQi1rYiWqxtSuCq3PsqrffvSlLhLHNH7fg8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.microsoft.com;
	spf=pass smtp.mailfrom=linux.microsoft.com;
	dkim=pass header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b="byXP/c9P";
	arc=none smtp.remote-ip=13.77.154.182
Received: from linux.microsoft.com (linux.microsoft.com [13.77.154.182])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9A804606A31D;
	Mon, 14 Dec 2026 06:12:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A804606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=byXP/c9P
Received: by linux.microsoft.com (Postfix, from userid 1134)
	id 9622120B7168; Sun, 13 Dec 2026 22:11:56 -0800 (PST)
DKIM-Filter: OpenDKIM Filter v2.11.0 linux.microsoft.com 9622120B7168
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.microsoft.com;
	s=default; t=1797228716;
	bh=349XLq/l59uY5q9qisEzwluuw6yH4gThvysmCDHnIrk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=byXP/c9PXaJL+OsbUx4d166UL1K092TKEY28AorguO5KsOl3zE7naq6/aVvN8wATr
	 mCON8lyL2nZA358aAXY6lZqSpPZFT+7hFwd2BW77oxkiPMF+pFCh+afqZOy9cUdWVw
	 GrTMTzIdOV0y7XWe9u11sv/evGvM6wv6MlMAvuTQ=
Date: Sun, 13 Dec 2026 22:11:56 -0800
From: Shradha Gupta <shradhagupta@linux.microsoft.com>
To: Jesper Dangaard Brouer <hawk@kernel.org>
Cc: netdev@vger.kernel.org, linux-hyperv@vger.kernel.org,
	bpf@vger.kernel.org, Haiyang Zhang <haiyangz@microsoft.com>,
	Wei Liu <wei.liu@kernel.org>, Dexuan Cui <decui@microsoft.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	John Fastabend <john.fastabend@gmail.com>,
	Stanislav Fomichev <sdf@fomichev.me>
Subject: Re: [PATCH net-next v2] net: mana: add XDP RX hash metadata
Message-ID: <ax+IrGiJvRGLYc3Z@linuxonhyperv3.guj3yctzbm1etfxqx2vob5hsef.xx.internal.cloudapp.net>
References: <20261208064435.759203-1-shradhagupta@linux.microsoft.com>
 <188342a2-423d-4c43-b34a-6fd5a7058aeb@kernel.org>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <188342a2-423d-4c43-b34a-6fd5a7058aeb@kernel.org>

On Wed, Dec 09, 2026 at 07:24:33PM +0100, Jesper Dangaard Brouer wrote:
> 
> 
> 
> On 12/8/26 07:44, Shradha Gupta wrote:
> > XDP programs attached to a MANA netdevice currently cannot access the
> > receive RSS hash or its protocol type. They must either recompute the
> > hash or operate without metadata that the hardware has already
> > provided.
> > 
> > Expose the hardware RSS hash and type through xdp_metadata_ops so XDP
> > programs can use the same receive-hash information as the skb path.
> > Keep the hash value packet-local for coalesced receive completions, and
> > decode the NDIS hash-type bitmask with protocol-specific L4 types
> > taking precedence over L3-only types. Return -ENODATA when no
> > recognized hash type is present.
> > 
> > Reviewed-by: Haiyang Zhang <haiyangz@microsoft.com>
> > Signed-off-by: Shradha Gupta <shradhagupta@linux.microsoft.com>
> > ---
> > Changes in v2:
> > - Use an ordered mapping table for explicit precedence.
> > - Prefer IPv6 extension-header types over their base types.
> > - Link to v1: https://lore.kernel.org/netdev/20261203113055.431519-1-shradhagupta@linux.microsoft.com/
> > 
> >   .../net/ethernet/microsoft/mana/mana_bpf.c    | 52 +++++++++++++++++++
> >   drivers/net/ethernet/microsoft/mana/mana_en.c | 11 ++--
> >   include/net/mana/mana.h                       |  7 +++
> >   3 files changed, 67 insertions(+), 3 deletions(-)
> > 
> > diff --git a/drivers/net/ethernet/microsoft/mana/mana_bpf.c b/drivers/net/ethernet/microsoft/mana/mana_bpf.c
> > index 494267b30..08362c2b0 100644
> > --- a/drivers/net/ethernet/microsoft/mana/mana_bpf.c
> > +++ b/drivers/net/ethernet/microsoft/mana/mana_bpf.c
> > @@ -10,6 +10,58 @@
> >   #include <net/mana/mana.h>
> > +struct mana_xdp_rss_type {
> > +	u16 ndis_type;
> > +	enum xdp_rss_hash_type xdp_type;
> > +};
> > +
> > +static const struct mana_xdp_rss_type mana_xdp_rss_types[] = {
> > +	{ NDIS_HASH_TCP_IPV4, XDP_RSS_TYPE_L4_IPV4_TCP },
> > +	{ NDIS_HASH_UDP_IPV4, XDP_RSS_TYPE_L4_IPV4_UDP },
> > +	{ NDIS_HASH_TCP_IPV6_EX, XDP_RSS_TYPE_L4_IPV6_TCP_EX },
> > +	{ NDIS_HASH_UDP_IPV6_EX, XDP_RSS_TYPE_L4_IPV6_UDP_EX },
> > +	{ NDIS_HASH_TCP_IPV6, XDP_RSS_TYPE_L4_IPV6_TCP },
> > +	{ NDIS_HASH_UDP_IPV6, XDP_RSS_TYPE_L4_IPV6_UDP },
> > +	{ NDIS_HASH_IPV4, XDP_RSS_TYPE_L3_IPV4 },
> > +	{ NDIS_HASH_IPV6_EX, XDP_RSS_TYPE_L3_IPV6_EX },
> > +	{ NDIS_HASH_IPV6, XDP_RSS_TYPE_L3_IPV6 },
> > +};
> > +
> > +static enum xdp_rss_hash_type mana_xdp_rss_type(u16 hash_type)
> > +{
> > +	unsigned int i;
> > +
> > +	for (i = 0; i < ARRAY_SIZE(mana_xdp_rss_types); i++)
> > +		if (hash_type & mana_xdp_rss_types[i].ndis_type)
> > +			return mana_xdp_rss_types[i].xdp_type;
> > +
> > +	return XDP_RSS_TYPE_NONE;
> > +}
> 
> 
> Thanks for fixing the _EX order. But I don't like a for-loop here.
> This is XDP fast-path code, and it runs for every packet where the
> prog reads the RX hash. The loop is a search, not a lookup: an L3-only
> IPv6 packet walks all 9 entries.
> 
> By "lookup table" I meant a table that the hash type indexes, like igc
> and mlx5 do. Their HW gives a small encoded type, so they index the
> table with it directly. MANA's rx_hashtype is a bitmask, with a
> separate bit for each NDIS hash type. So, I understood the V1 choice
> of a simple if-statement function.
> 
> 
> I asked AI, and it suggested using __fls() to find the highest set
> bit, and using that bit position as an index into a lookup table.
> 
> The bits come in three groups, one per IP type. In each group, the
> L3-only bit is the lowest bit, and the two L4 bits follow:
> 
>   group     L3 bit       L4 bits
>   IPv4      0 IPV4       1 TCP_IPV4      2 UDP_IPV4
>   IPv6      3 IPV6       4 TCP_IPV6      5 UDP_IPV6
>   IPv6 EX   6 IPV6_EX    7 TCP_IPV6_EX   8 UDP_IPV6_EX
> 
> So the highest set bit gives the precedence you want: L4 wins over L3
> inside a group, and the _EX types win over the base types. There is
> one exception: the L3 bit IPV6_EX (bit 6) is above the IPv6 L4 bits
> (4 and 5). The fix is to clear the L3 bits when any L4 bit is set,
> which is the MANA_HASH_L4 test that mana_rx_skb() already does for
> the skb path.
> 
> This is the untested AI code:
> 
> static const enum xdp_rss_hash_type mana_xdp_rss_type[] = {
> 	[ilog2(NDIS_HASH_IPV4)]		= XDP_RSS_TYPE_L3_IPV4,
> 	[ilog2(NDIS_HASH_TCP_IPV4)]	= XDP_RSS_TYPE_L4_IPV4_TCP,
> 	[ilog2(NDIS_HASH_UDP_IPV4)]	= XDP_RSS_TYPE_L4_IPV4_UDP,
> 	[ilog2(NDIS_HASH_IPV6)]		= XDP_RSS_TYPE_L3_IPV6,
> 	[ilog2(NDIS_HASH_TCP_IPV6)]	= XDP_RSS_TYPE_L4_IPV6_TCP,
> 	[ilog2(NDIS_HASH_UDP_IPV6)]	= XDP_RSS_TYPE_L4_IPV6_UDP,
> 	[ilog2(NDIS_HASH_IPV6_EX)]	= XDP_RSS_TYPE_L3_IPV6_EX,
> 	[ilog2(NDIS_HASH_TCP_IPV6_EX)]	= XDP_RSS_TYPE_L4_IPV6_TCP_EX,
> 	[ilog2(NDIS_HASH_UDP_IPV6_EX)]	= XDP_RSS_TYPE_L4_IPV6_UDP_EX,
> };
> 
> static int mana_xdp_rx_hash(const struct xdp_md *ctx, u32 *hash,
> 			    enum xdp_rss_hash_type *rss_type)
> {
> 	const struct mana_xdp_buff *mxdp = (const void *)ctx;
> 	u16 type = mxdp->cqe->rx_hashtype;
> 
> 	if (!(mxdp->xdp.rxq->dev->features & NETIF_F_RXHASH) || !type)
> 		return -ENODATA;
> 
> 	/* L4 wins over L3. Needed as IPV6_EX is above the IPv6 L4 bits */
> 	if (type & MANA_HASH_L4)
> 		type &= MANA_HASH_L4;
> 
> 	*hash = mxdp->pkt_hash;
> 	*rss_type = mana_xdp_rss_type[__fls(type)];
> 
> 	return 0;
> }
> 
> rx_hashtype is a 9-bit field, so __fls() returns 0..8, and the table
> has an entry for every bit. That is one instruction and one load, no
> loop and no bounds check, and the XDP_RSS_TYPE_NONE case goes away.
> The precedence is the same as in your v2.
> 
> Can the HW set more than one hash-type bit in a CQE? If it always sets
> exactly one bit, then the MANA_HASH_L4 masking is not needed either,
> and the commit message does not need the precedence rule.
> 
> 
> Did you test this with the xdp_hw_metadata tool
> (tools/testing/selftests/bpf/xdp_hw_metadata.c) on MANA? It would be
> good to mention the result in the commit message.
> 
> --Jesper
> 
>

Hi Jesper,

You’re right, the v2 visits all nine entries. I’ll replace the scan with
an indexed lookup in v3.

On your question about multiple bits, the RSS configuration says which
hash types are enabled, while the CQE reports which type was used for
the packet. In the receive-side RTL I checked, the CQE type is zero or a
single bit. An L4 match suppresses the L3 bit, and that implementation
doesn’t emit IPV6_EX, so the bit-6 case can’t occur there.

I’ll confirm whether that holds across all supported MANA devices. If I
can’t confirm it, I’ll apply your MANA_HASH_L4 mask before __fls() so an
IPv6 L4 type wins over IPV6_EX.

I used a custom XDP program for testing; I haven’t run "xdp_hw_metadata
-c" on MANA yet. But I will run it on the v3 and share results.

Thanks and Regards,
Shradha
 
> > +static int mana_xdp_rx_hash(const struct xdp_md *ctx, u32 *hash,
> > +			    enum xdp_rss_hash_type *rss_type)
> > +{
> > +	const struct mana_xdp_buff *mxdp = (const void *)ctx;
> > +	enum xdp_rss_hash_type hash_type;
> > +
> > +	if (!(mxdp->xdp.rxq->dev->features & NETIF_F_RXHASH) ||
> > +	    !mxdp->cqe->rx_hashtype)
> > +		return -ENODATA;
> > +
> > +	hash_type = mana_xdp_rss_type(mxdp->cqe->rx_hashtype);
> > +	if (hash_type == XDP_RSS_TYPE_NONE)
> > +		return -ENODATA;
> > +
> > +	*hash = mxdp->pkt_hash;
> > +	*rss_type = hash_type;
> > +
> > +	return 0;
> > +}
> > +
> > +const struct xdp_metadata_ops mana_xdp_metadata_ops = {
> > +	.xmo_rx_hash		= mana_xdp_rx_hash,
> > +};
> > +
> >   void mana_xdp_tx(struct sk_buff *skb, struct net_device *ndev)
> >   {
> >   	u16 txq_idx = skb_get_queue_mapping(skb);
> > diff --git a/drivers/net/ethernet/microsoft/mana/mana_en.c b/drivers/net/ethernet/microsoft/mana/mana_en.c
> > index 95bf153c3..6bfc3cff1 100644
> > --- a/drivers/net/ethernet/microsoft/mana/mana_en.c
> > +++ b/drivers/net/ethernet/microsoft/mana/mana_en.c
> > @@ -2145,7 +2145,11 @@ static void mana_rx_skb(void *buf_va, bool from_pool,
> >   	struct net_device *ndev = rxq->ndev;
> >   	u16 rxq_idx = rxq->rxq_idx;
> >   	struct napi_struct *napi;
> > -	struct xdp_buff xdp = {};
> > +	struct mana_xdp_buff mxdp = {
> > +		.cqe = cqe,
> > +		.pkt_hash = pkt_hash,
> > +	};
> > +	struct xdp_buff *xdp = &mxdp.xdp;
> >   	struct sk_buff *skb;
> >   	u32 act;
> > @@ -2157,7 +2161,7 @@ static void mana_rx_skb(void *buf_va, bool from_pool,
> >   		return;
> >   	}
> > -	act = mana_run_xdp(ndev, rxq, &xdp, buf_va, from_pool, pkt_len);
> > +	act = mana_run_xdp(ndev, rxq, xdp, buf_va, from_pool, pkt_len);
> >   	if (act == XDP_REDIRECT && !rxq->xdp_rc)
> >   		return;
> > @@ -2165,7 +2169,7 @@ static void mana_rx_skb(void *buf_va, bool from_pool,
> >   	if (act != XDP_PASS && act != XDP_TX)
> >   		goto drop_xdp;
> > -	skb = mana_build_skb(rxq, buf_va, pkt_len, &xdp);
> > +	skb = mana_build_skb(rxq, buf_va, pkt_len, xdp);
> >   	if (!skb)
> >   		goto drop;
> > @@ -3968,6 +3972,7 @@ static int mana_probe_port(struct mana_context *ac, int port_idx,
> >   	ndev->netdev_ops = &mana_devops;
> >   	ndev->ethtool_ops = &mana_ethtool_ops;
> > +	ndev->xdp_metadata_ops = &mana_xdp_metadata_ops;
> >   	ndev->mtu = ETH_DATA_LEN;
> >   	ndev->max_mtu = gc->adapter_mtu - ETH_HLEN;
> >   	ndev->min_mtu = ETH_MIN_MTU;
> > diff --git a/include/net/mana/mana.h b/include/net/mana/mana.h
> > index 84afc4199..1085266e3 100644
> > --- a/include/net/mana/mana.h
> > +++ b/include/net/mana/mana.h
> > @@ -297,6 +297,12 @@ struct mana_rxcomp_oob {
> >   	u32 rx_wqe_offset;
> >   }; /* HW DATA */
> > +struct mana_xdp_buff {
> > +	struct xdp_buff xdp;
> > +	const struct mana_rxcomp_oob *cqe;
> > +	u32 pkt_hash;
> > +};
> > +
> >   struct mana_tx_comp_oob {
> >   	struct mana_cqe_header cqe_hdr;
> > @@ -717,6 +723,7 @@ void mana_pre_dealloc_rxbufs(struct mana_port_context *apc);
> >   void mana_unmap_skb(struct sk_buff *skb, struct mana_port_context *apc);
> >   extern const struct ethtool_ops mana_ethtool_ops;
> > +extern const struct xdp_metadata_ops mana_xdp_metadata_ops;
> >   extern struct dentry *mana_debugfs_root;
> >   /* A CQ can be created not associated with any EQ */
> > 
> > base-commit: a16891a6c2f7d76bc491eacfe35e9e6408d7e4b5
