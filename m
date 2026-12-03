Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=13.77.154.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796297458;
	b=PDk7/kETyRyufNhH3Sff7zc4yS/6gaSwB1fNJAT2Uq53enWI2SWkoQlzngzT/DdBr0ff
	 zGxYiJhREAz6298UI7TeD8uMcGNSaeCHkBSWD6rkP0kGcl2XTrI1OztBH2/fcCYTA7ZMT
	 OHOwgD4PYmotOZqSep4Nqq0vIaFp+agRUFymbD3uFAysE1opEehCpKuqQLayJ3vXKwSV9
	 rPemsL5g7DeB3b5AXzQ1q7sbnVynMnDUu30uFYKcpzhM27Gi19bFJArPXKdVj+g53Z+71
	 VqJZgS2BZrYApiyJ2fpBvFcddYn6dSSA8vC4yjBUQXMDrLsjETJTHl1cIGhWil/p/Ig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796297458;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=avBZn3TqqHDZ16q1FjihpbJpqasOa896CRPOqxMB6/Y=;
	b=3dzpqNh14a/ivc0KY73bPbg2BcjA3ky//UrKBHbLXQuE982hizHnKcdcqme6DdQ240ci
	 SeS+yYwtSatgQa24o8GjuCoC+XMjl4sX5KSCUJ3Omsyjfthp7+41NmGFYqPnvDizVl8yS
	 ChaefCC0IBGwI0qNE0Xg6lBGiqeIov4rRRh2z+rYj60F5UPSv9TbGpqf8fGSaFpln462s
	 gNmsp62vjMCpTMyoJECKmU4SZG9Ql+Uqyq6DLyhYUzj8umNObiVq3+HqnORlTfT+Gqk9n
	 SSfPmUMWgjdnCSDgSUR5P462oM4PFG/KM2GZoQu9iP/lw2hAnFURtPrqb01nMCux+hg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.microsoft.com;
	spf=pass smtp.mailfrom=linux.microsoft.com;
	dkim=pass header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=EzPa6wcl;
	arc=none smtp.remote-ip=13.77.154.182
Received: from linux.microsoft.com (linux.microsoft.com [13.77.154.182])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 39E38606A32C;
	Thu,  3 Dec 2026 11:30:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39E38606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=EzPa6wcl
Received: by linux.microsoft.com (Postfix, from userid 1134)
	id 7CEB720B7166; Thu,  3 Dec 2026 03:30:56 -0800 (PST)
DKIM-Filter: OpenDKIM Filter v2.11.0 linux.microsoft.com 7CEB720B7166
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.microsoft.com;
	s=default; t=1796297456;
	bh=avBZn3TqqHDZ16q1FjihpbJpqasOa896CRPOqxMB6/Y=;
	h=From:To:Cc:Subject:Date:From;
	b=EzPa6wclPxTlqWW5NA+NDZSWRJMnpoyTj4kEEna1qBA2XV92l2ydRiRpC07twRKyS
	 z4bEwWHBUp3a5DGNqXinS5qfnyzHi8jXmbb4/e7JIA2Z8dAjPnWmmbafFQlmMacudk
	 KXOfpMHlONxZy47+c/7dCppHaPbFHeKmHwyvmnjc=
From: Shradha Gupta <shradhagupta@linux.microsoft.com>
To: netdev@vger.kernel.org
Cc: Shradha Gupta <shradhagupta@linux.microsoft.com>,
	linux-hyperv@vger.kernel.org,
	bpf@vger.kernel.org,
	"K . Y . Srinivasan" <kys@microsoft.com>,
	Haiyang Zhang <haiyangz@microsoft.com>,
	Wei Liu <wei.liu@kernel.org>,
	Dexuan Cui <decui@microsoft.com>,
	Long Li <longli@microsoft.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@google.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Jesper Dangaard Brouer <hawk@kernel.org>,
	John Fastabend <john.fastabend@gmail.com>,
	Stanislav Fomichev <sdf@fomichev.me>
Subject: [PATCH net-next] net: mana: add XDP RX hash metadata
Date: Thu,  3 Dec 2026 03:30:54 -0800
Message-ID: <20261203113055.431519-1-shradhagupta@linux.microsoft.com>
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
 .../net/ethernet/microsoft/mana/mana_bpf.c    | 48 +++++++++++++++++++
 drivers/net/ethernet/microsoft/mana/mana_en.c | 11 +++--
 include/net/mana/mana.h                       |  7 +++
 3 files changed, 63 insertions(+), 3 deletions(-)

diff --git a/drivers/net/ethernet/microsoft/mana/mana_bpf.c b/drivers/net/ethernet/microsoft/mana/mana_bpf.c
index 494267b30..5aec18b19 100644
--- a/drivers/net/ethernet/microsoft/mana/mana_bpf.c
+++ b/drivers/net/ethernet/microsoft/mana/mana_bpf.c
@@ -10,6 +10,54 @@
 
 #include <net/mana/mana.h>
 
+static enum xdp_rss_hash_type mana_xdp_rss_type(u16 hash_type)
+{
+	if (hash_type & NDIS_HASH_TCP_IPV4)
+		return XDP_RSS_TYPE_L4_IPV4_TCP;
+	if (hash_type & NDIS_HASH_UDP_IPV4)
+		return XDP_RSS_TYPE_L4_IPV4_UDP;
+	if (hash_type & NDIS_HASH_TCP_IPV6_EX)
+		return XDP_RSS_TYPE_L4_IPV6_TCP_EX;
+	if (hash_type & NDIS_HASH_UDP_IPV6_EX)
+		return XDP_RSS_TYPE_L4_IPV6_UDP_EX;
+	if (hash_type & NDIS_HASH_TCP_IPV6)
+		return XDP_RSS_TYPE_L4_IPV6_TCP;
+	if (hash_type & NDIS_HASH_UDP_IPV6)
+		return XDP_RSS_TYPE_L4_IPV6_UDP;
+	if (hash_type & NDIS_HASH_IPV4)
+		return XDP_RSS_TYPE_L3_IPV4;
+	if (hash_type & NDIS_HASH_IPV6)
+		return XDP_RSS_TYPE_L3_IPV6;
+	if (hash_type & NDIS_HASH_IPV6_EX)
+		return XDP_RSS_TYPE_L3_IPV6_EX;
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

base-commit: ed3135d0881a926de56a7f490dea3d51698ba118
-- 
2.43.0

