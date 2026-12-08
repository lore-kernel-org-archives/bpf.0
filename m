Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=13.77.154.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796712279;
	b=dxhnoHg9ddqm4P0ongWzS9AdKJL/0uusTOcNWehsg4uaab0PJRluMR6l6X63PWDWs4uJ
	 aqiLaR6AVvQB0Ig3FZ2LTlh/SiHNYB8QnSvE1EPzMsn3jSokdqJ/+gvMP6rNHrLcSp2PQ
	 o5KywCPEgXIwG2sL7DKPBeIG+xWvwSRYi2bEo8g/K/BD8zUONhX/36I2QBTmuhz0TWJy6
	 gxr3DzJWTcWL9r9EBLk88y/mCkInJLi9oTmmV8JNJTYjEnFlaM8aKiJgKORwV5UoUJFGf
	 r+icvzkSxmbVxyi7Qo1Z2eQJeCNag/xS8sj0yoyNHtRiXc9zLp9V9yeUj5W3tnLsabg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796712279;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=mGDZeASk/4XDTvhVG3u09+iXShv8SLqmbMu/1F+Ry1U=;
	b=KmBxLgvGfdSvehFSOu4w9U7JN8LaRs8FNz48ADxTW0lDjvOLYh7J1u3zNmnwaXiYniXm
	 dd+7dQfhschPh9Zze8UH8P9zsSpE2sse+BGWhX6HE/bwBMFj6r0NMpLarw8b7T0vOsP7S
	 xqlfdCOha4BfsjO1zBjTycL0g7JYd86c2XhbzfhNnmIXpK7TgXw647vbJPL8PaQaTeIEx
	 yEot37ejlRKW3lPInrijeOB0THZ9Zl0Ck8Ngy2eFwFM8rrb0AQLdjxNJfQle5AIblXW87
	 zTXvjwtT97ay8XSEUT/DP74nzM+WPiqCAD/FQiaNVqo04VCECjOqIYLfNY/K551XKFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.microsoft.com;
	spf=pass smtp.mailfrom=linux.microsoft.com;
	dkim=pass header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=UhtyMZUC;
	arc=none smtp.remote-ip=13.77.154.182
Received: from linux.microsoft.com (linux.microsoft.com [13.77.154.182])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 81200606A31D;
	Tue,  8 Dec 2026 06:44:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 81200606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=UhtyMZUC
Received: by linux.microsoft.com (Postfix, from userid 1134)
	id CDDE120B717B; Mon,  7 Dec 2026 22:44:36 -0800 (PST)
DKIM-Filter: OpenDKIM Filter v2.11.0 linux.microsoft.com CDDE120B717B
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.microsoft.com;
	s=default; t=1796712276;
	bh=mGDZeASk/4XDTvhVG3u09+iXShv8SLqmbMu/1F+Ry1U=;
	h=From:To:Cc:Subject:Date:From;
	b=UhtyMZUCknR0+X4VYndponlFWBCKnyriSH3kNuULbni+jmuj+fR1qFmSPX9zy5xDv
	 9GVwnEbCRWcLnBoR2VbNhDfLDkUGKpQ9fo2gfNRCzHneVsWhMB2RCyhf4lePr7jegg
	 LSBi2C9lbh+akfAZZu/6rRh8pTo6y6xLjWQ2lhuQ=
From: Shradha Gupta <shradhagupta@linux.microsoft.com>
To: netdev@vger.kernel.org
Cc: Shradha Gupta <shradhagupta@linux.microsoft.com>,
	linux-hyperv@vger.kernel.org,
	bpf@vger.kernel.org,
	Haiyang Zhang <haiyangz@microsoft.com>,
	Wei Liu <wei.liu@kernel.org>,
	Dexuan Cui <decui@microsoft.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Jesper Dangaard Brouer <hawk@kernel.org>,
	John Fastabend <john.fastabend@gmail.com>,
	Stanislav Fomichev <sdf@fomichev.me>
Subject: [PATCH net-next v2] net: mana: add XDP RX hash metadata
Date: Mon,  7 Dec 2026 22:44:33 -0800
Message-ID: <20261208064435.759203-1-shradhagupta@linux.microsoft.com>
X-Mailer: git-send-email 2.43.7
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

XDP programs attached to a MANA netdevice currently cannot access the
receive RSS hash or its protocol type. They must either recompute the
hash or operate without metadata that the hardware has already
provided.

Expose the hardware RSS hash and type through xdp_metadata_ops so XDP
programs can use the same receive-hash information as the skb path.
Keep the hash value packet-local for coalesced receive completions, and
decode the NDIS hash-type bitmask with protocol-specific L4 types
taking precedence over L3-only types. Return -ENODATA when no
recognized hash type is present.

Reviewed-by: Haiyang Zhang <haiyangz@microsoft.com>
Signed-off-by: Shradha Gupta <shradhagupta@linux.microsoft.com>
---
Changes in v2:
- Use an ordered mapping table for explicit precedence.
- Prefer IPv6 extension-header types over their base types.
- Link to v1: https://lore.kernel.org/netdev/20261203113055.431519-1-shradhagupta@linux.microsoft.com/

 .../net/ethernet/microsoft/mana/mana_bpf.c    | 52 +++++++++++++++++++
 drivers/net/ethernet/microsoft/mana/mana_en.c | 11 ++--
 include/net/mana/mana.h                       |  7 +++
 3 files changed, 67 insertions(+), 3 deletions(-)

diff --git a/drivers/net/ethernet/microsoft/mana/mana_bpf.c b/drivers/net/ethernet/microsoft/mana/mana_bpf.c
index 494267b30..08362c2b0 100644
--- a/drivers/net/ethernet/microsoft/mana/mana_bpf.c
+++ b/drivers/net/ethernet/microsoft/mana/mana_bpf.c
@@ -10,6 +10,58 @@
 
 #include <net/mana/mana.h>
 
+struct mana_xdp_rss_type {
+	u16 ndis_type;
+	enum xdp_rss_hash_type xdp_type;
+};
+
+static const struct mana_xdp_rss_type mana_xdp_rss_types[] = {
+	{ NDIS_HASH_TCP_IPV4, XDP_RSS_TYPE_L4_IPV4_TCP },
+	{ NDIS_HASH_UDP_IPV4, XDP_RSS_TYPE_L4_IPV4_UDP },
+	{ NDIS_HASH_TCP_IPV6_EX, XDP_RSS_TYPE_L4_IPV6_TCP_EX },
+	{ NDIS_HASH_UDP_IPV6_EX, XDP_RSS_TYPE_L4_IPV6_UDP_EX },
+	{ NDIS_HASH_TCP_IPV6, XDP_RSS_TYPE_L4_IPV6_TCP },
+	{ NDIS_HASH_UDP_IPV6, XDP_RSS_TYPE_L4_IPV6_UDP },
+	{ NDIS_HASH_IPV4, XDP_RSS_TYPE_L3_IPV4 },
+	{ NDIS_HASH_IPV6_EX, XDP_RSS_TYPE_L3_IPV6_EX },
+	{ NDIS_HASH_IPV6, XDP_RSS_TYPE_L3_IPV6 },
+};
+
+static enum xdp_rss_hash_type mana_xdp_rss_type(u16 hash_type)
+{
+	unsigned int i;
+
+	for (i = 0; i < ARRAY_SIZE(mana_xdp_rss_types); i++)
+		if (hash_type & mana_xdp_rss_types[i].ndis_type)
+			return mana_xdp_rss_types[i].xdp_type;
+
+	return XDP_RSS_TYPE_NONE;
+}
+
+static int mana_xdp_rx_hash(const struct xdp_md *ctx, u32 *hash,
+			    enum xdp_rss_hash_type *rss_type)
+{
+	const struct mana_xdp_buff *mxdp = (const void *)ctx;
+	enum xdp_rss_hash_type hash_type;
+
+	if (!(mxdp->xdp.rxq->dev->features & NETIF_F_RXHASH) ||
+	    !mxdp->cqe->rx_hashtype)
+		return -ENODATA;
+
+	hash_type = mana_xdp_rss_type(mxdp->cqe->rx_hashtype);
+	if (hash_type == XDP_RSS_TYPE_NONE)
+		return -ENODATA;
+
+	*hash = mxdp->pkt_hash;
+	*rss_type = hash_type;
+
+	return 0;
+}
+
+const struct xdp_metadata_ops mana_xdp_metadata_ops = {
+	.xmo_rx_hash		= mana_xdp_rx_hash,
+};
+
 void mana_xdp_tx(struct sk_buff *skb, struct net_device *ndev)
 {
 	u16 txq_idx = skb_get_queue_mapping(skb);
diff --git a/drivers/net/ethernet/microsoft/mana/mana_en.c b/drivers/net/ethernet/microsoft/mana/mana_en.c
index 95bf153c3..6bfc3cff1 100644
--- a/drivers/net/ethernet/microsoft/mana/mana_en.c
+++ b/drivers/net/ethernet/microsoft/mana/mana_en.c
@@ -2145,7 +2145,11 @@ static void mana_rx_skb(void *buf_va, bool from_pool,
 	struct net_device *ndev = rxq->ndev;
 	u16 rxq_idx = rxq->rxq_idx;
 	struct napi_struct *napi;
-	struct xdp_buff xdp = {};
+	struct mana_xdp_buff mxdp = {
+		.cqe = cqe,
+		.pkt_hash = pkt_hash,
+	};
+	struct xdp_buff *xdp = &mxdp.xdp;
 	struct sk_buff *skb;
 	u32 act;
 
@@ -2157,7 +2161,7 @@ static void mana_rx_skb(void *buf_va, bool from_pool,
 		return;
 	}
 
-	act = mana_run_xdp(ndev, rxq, &xdp, buf_va, from_pool, pkt_len);
+	act = mana_run_xdp(ndev, rxq, xdp, buf_va, from_pool, pkt_len);
 
 	if (act == XDP_REDIRECT && !rxq->xdp_rc)
 		return;
@@ -2165,7 +2169,7 @@ static void mana_rx_skb(void *buf_va, bool from_pool,
 	if (act != XDP_PASS && act != XDP_TX)
 		goto drop_xdp;
 
-	skb = mana_build_skb(rxq, buf_va, pkt_len, &xdp);
+	skb = mana_build_skb(rxq, buf_va, pkt_len, xdp);
 
 	if (!skb)
 		goto drop;
@@ -3968,6 +3972,7 @@ static int mana_probe_port(struct mana_context *ac, int port_idx,
 
 	ndev->netdev_ops = &mana_devops;
 	ndev->ethtool_ops = &mana_ethtool_ops;
+	ndev->xdp_metadata_ops = &mana_xdp_metadata_ops;
 	ndev->mtu = ETH_DATA_LEN;
 	ndev->max_mtu = gc->adapter_mtu - ETH_HLEN;
 	ndev->min_mtu = ETH_MIN_MTU;
diff --git a/include/net/mana/mana.h b/include/net/mana/mana.h
index 84afc4199..1085266e3 100644
--- a/include/net/mana/mana.h
+++ b/include/net/mana/mana.h
@@ -297,6 +297,12 @@ struct mana_rxcomp_oob {
 	u32 rx_wqe_offset;
 }; /* HW DATA */
 
+struct mana_xdp_buff {
+	struct xdp_buff xdp;
+	const struct mana_rxcomp_oob *cqe;
+	u32 pkt_hash;
+};
+
 struct mana_tx_comp_oob {
 	struct mana_cqe_header cqe_hdr;
 
@@ -717,6 +723,7 @@ void mana_pre_dealloc_rxbufs(struct mana_port_context *apc);
 void mana_unmap_skb(struct sk_buff *skb, struct mana_port_context *apc);
 
 extern const struct ethtool_ops mana_ethtool_ops;
+extern const struct xdp_metadata_ops mana_xdp_metadata_ops;
 extern struct dentry *mana_debugfs_root;
 
 /* A CQ can be created not associated with any EQ */

base-commit: a16891a6c2f7d76bc491eacfe35e9e6408d7e4b5
-- 
2.43.0

