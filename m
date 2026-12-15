Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797333673;
	b=IqN2mlGfyvWPRT5wm7gLxbcA1Ye9pwjHGplyCgRLqftAnPFJgsWNfyXrpI/ub5gF/VuJ
	 zsQBYh1vH7hhQ926jP4AWhtLyS5cL+tXcbfkbMpp9CEsdc0cpBxh5UyDwfiSRefSoKYW1
	 Yo0IjNqjAXtvVMJjCCCHpMs43Z2pYXnmqc5IZqSaSfM5eo+/pRXa6j1MtMWRbQe03GYmQ
	 uHxDQqNfQkNStXbHPxPvkZv1NnlX5vAofkxX0UDeByX/WdbXur+qyiCB1kj/Q3CaLXcgH
	 tCknsS8B2Q3hhWMcsV2W+rK0VJWm8zakzZHAKaP83cOxaZuQ9D2QSizJo+hLO3sHj7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797333673;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=zGjijSTjqSX+zoVXAVkyHpIey2Fe8zUT/M9MkgQmFVw=;
	b=Gl0AP3kauk5VhoYoPR4vulGnt3+LqDkblpIo1oBW+RxH7D/wftIYXLtjDQpAotBRWa0w
	 U6n8BAuQXk/sLQC1PtcrxSAtZz2NnyjnD2DK2oCaWbIkzoCsSb7WggqdjZu5yC2rumguc
	 Mb3kzYw13L3JVBtFp0/PvGrvUslzTLco1Ot8SCjOWLIx0cEjQWLRkusEILwVGd3oUoov7
	 xDsVALyKRuziEy6YtA+wgc6UGmfJQXHaQoQTrF8oGyDhyJJaVfxG7YQFzQMjz6XSijMkT
	 wQ0xIKbmAV7yT0YA8o0Tm3ruLL7mipTMsznv78p91FuottskbUHIj2x/Ceumm3eEwJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HSAlWAhm;
	arc=none smtp.remote-ip=209.85.222.181
Received: from mail-qk1-f181.google.com (mail-qk1-f181.google.com [209.85.222.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8312606A68F
	for <bpf@vger.kernel.org>; Tue, 15 Dec 2026 11:21:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B8312606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HSAlWAhm
Received: by mail-qk1-f181.google.com with SMTP id af79cd13be357-93f2049ea7aso43598385a.2
        for <bpf@vger.kernel.org>; Tue, 15 Dec 2026 03:21:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797333672; x=1797938472; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zGjijSTjqSX+zoVXAVkyHpIey2Fe8zUT/M9MkgQmFVw=;
        b=HSAlWAhmavG0X8CXv7FOA0o6lZhzHIAfrthVFl9b4YwevGbr+2j8Z/EnGrM0AlaoXD
         QOMCRqIPAWVG9EWNx/DLAFsOX0wqnj12X09Zw4phsGQDSEe/IHMfGSL7qHH+BlYUiO3Y
         nxu1AAqExskF72jZcIAFh9TYbJVO6trioVcb31izJaWnQ3uaCOQSdcrgQbb4WbHqsboN
         8G/L955xUjFCrIGJyNB1vsyi6yIQpEUBlrPgqTzNMqBPkFojMdDuouoiq0XhkHcI3OtL
         6q8cx2x2DnJKAGcZB3CeEtBcWADMwSy70xiw2glaoLvIJopXsmnccmbHNcRZQYSiyk9F
         t3mg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797333672; x=1797938472;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zGjijSTjqSX+zoVXAVkyHpIey2Fe8zUT/M9MkgQmFVw=;
        b=v5vTgV4LDQjmjekhMKzHMP0cHP41X1HW+eOS+pnfqXRJXCd9/EYuxhaM4qdV0Kr/98
         Mh1Qdyyu5NilnajolDFPMMZHtUEOkuIQilhNa495GcTFNwDiQVQ7+92rpuploPRZ62F4
         iWNBoW/BdXYDs4ZdNiWwOpx8zmmE6TdPwSc6FylUrZTzEX2Vh+mIpTBJy0Uz8YGnNR8r
         R5Dl6QUaUAtRC7ejNqZZYnmM6IU+Oyegd1aI1jj6m89nsO/VjGL+mL+tbcKDqhCEzlqS
         U9en6aJ8pf80DYy9X04nhV8B+fw6oMjzT+Ga9yKiEqM4QoDp8In0FS20oi95lciWW2DM
         mVeA==
X-Forwarded-Encrypted: i=1; AL+hErEt7RebSPPPkXY0mpA2RL+vQUxs/adMom4bHaxVYKEkFsos8gVy3X8YbDrPsfTTFTQQ7+k=@vger.kernel.org
X-Gm-Message-State: AB4q+uE8AmkYGcV0SoJa8hVQVT920b74ogi/FoRzUXgJvWcGfAB2HglL
	vCMedMCTcP+qjz4nSTf2vdn4UYU3AzowPo8RhdoNXX3Vsv6nSkHlpNPo
X-Gm-Gg: AZFdTZclsvzrjFZ9cZlNIBZkiFoX1A21FEtLY1hJPrLPnBp6pDgMNcD+nHVHV5mIjn0
	mNKBcNBPUQjv/HfInq477mqhE4zUe5Rmi2Xv9Gd8zYMkNRQ5kXC/mih1LKz6lwy7mfH9sOEM/1U
	aYbOi0SaoBZQYksimMBa9ucPzntwG8Qp4gfmOz8SMm17LgKvnr2uE7mSh1ZgTV8Wv2VxcZPjnuC
	wPhHyR7qs2/9/TjaX3MzpDn5qyv5C7DDk+zp/0AepK3v8WnFQ+RdyErCSINL5q6B7kpb3yAU2Qn
	fpoKAi2XnLD8F5o3GJd0LlIJ0LxN7RBqSixr1nR0x8FBUjIsxObWKqFWnUqZfC9Ntj4W0l3WcR4
	E2o7CVje2hu/ont6Y0Z5Ic6SamqHABV67UYYJHnyDlFF5DZVOJt7PdeyrVcxavPNS6ka7u5SpwA
	sFo/XHhFndZ+pgjsEGP1mBiDiG/XonMNwcTiMMseytEGnPB5PlfnYIo4cmLvNyvQyrUQpWwpBnK
	omGt2gsRvRKGR3fWGxn9NAptOsqvFCcFazmYgRAcuZ5vJPk7TQuAbcqkOIudx2pkPclYx7FFHzs
	S9TZaNDycFr8c7RdidbIeybWS9E=
X-Received: by 2002:a05:620a:4404:b0:93e:c12c:9b6f with SMTP id af79cd13be357-94b00435533mr1821259485a.74.1797333671724;
        Tue, 15 Dec 2026 03:21:11 -0800 (PST)
Received: from localhost ([2a03:2880:30ff:48::])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94cb2efe5c9sm93313985a.23.2026.12.15.03.21.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 03:21:11 -0800 (PST)
From: Daniel Zahka <daniel.zahka@gmail.com>
Date: Tue, 15 Dec 2026 03:21:01 -0800
Subject: [PATCH net-next v2 2/4] eth: mpnic: report per-skb Rx hashes
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261215-mpnic-rss-v2-2-3cf8fa0481f4@gmail.com>
References: <20261215-mpnic-rss-v2-0-3cf8fa0481f4@gmail.com>
In-Reply-To: <20261215-mpnic-rss-v2-0-3cf8fa0481f4@gmail.com>
To: Alexander Duyck <alexanderduyck@fb.com>, 
 Jakub Kicinski <kuba@kernel.org>, kernel-team@meta.com, 
 Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Paolo Abeni <pabeni@redhat.com>, 
 Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
 Jesper Dangaard Brouer <hawk@kernel.org>, 
 John Fastabend <john.fastabend@gmail.com>, 
 Stanislav Fomichev <sdf@fomichev.me>, 
 Dimitri Daskalakis <dimitri.daskalakis1@gmail.com>, 
 Mohsin Bashir <mohsin.bashr@gmail.com>, Eric Dumazet <edumazet@kernel.org>
Cc: linux-kernel@vger.kernel.org, netdev@vger.kernel.org, 
 bpf@vger.kernel.org, Dimitri Daskalakis <daskald@meta.com>, 
 Mohsin Bashir <hmohsin@meta.com>
X-Mailer: b4 0.13.0

From: Dimitri Daskalakis <daskald@meta.com>

Populate skb hash fields per NETIF_F_RXHASH. The device reports a 32b
RSS hash and 4b packet type for every frame.

To minimize the amount of logic needed to determine the type of the
hash, we keep a bitmap of packet types that use PKT_HASH_TYPE_L4. The
reason we can't check the packet type directly is because a future
change allows reconfiguring the hash fields used per flow type e.g, hash
TCP6 only on L3 addresses.

Signed-off-by: Dimitri Daskalakis <daskald@meta.com>
Co-developed-by: Mohsin Bashir <hmohsin@meta.com>
Signed-off-by: Mohsin Bashir <hmohsin@meta.com>
Signed-off-by: Daniel Zahka <daniel.zahka@gmail.com>
---
v2:
- report PKT_HASH_TYPE_L4 when the hash fields are a superset of the
  4-tuple, e.g. with the flow label added
---
 drivers/net/ethernet/meta/mpnic/mpnic_csr.h    | 18 ++++++++++++++++++
 drivers/net/ethernet/meta/mpnic/mpnic_netdev.c |  1 +
 drivers/net/ethernet/meta/mpnic/mpnic_netdev.h |  1 +
 drivers/net/ethernet/meta/mpnic/mpnic_rpc.c    | 16 ++++++++++++++++
 drivers/net/ethernet/meta/mpnic/mpnic_txrx.c   | 16 ++++++++++++++++
 5 files changed, 52 insertions(+)

diff --git a/drivers/net/ethernet/meta/mpnic/mpnic_csr.h b/drivers/net/ethernet/meta/mpnic/mpnic_csr.h
index e71fea55d00a..d7e874e07c46 100644
--- a/drivers/net/ethernet/meta/mpnic/mpnic_csr.h
+++ b/drivers/net/ethernet/meta/mpnic/mpnic_csr.h
@@ -80,7 +80,25 @@ enum {
 #define MPNIC_RCD_AL_PAGE_FIN		DESC_BIT(53)
 
 /* Metadata Completion Descriptors */
+#define MPNIC_RCD_META_RSS_HASH			DESC_GENMASK(31, 0)
 #define MPNIC_RCD_META_L2_CSUM			DESC_GENMASK(47, 32)
+#define MPNIC_RCD_META_PKT_TYPE			DESC_GENMASK(51, 48)
+enum {
+	MPNIC_RCD_META_PKT_TYPE_OTHER		= 0,
+	MPNIC_RCD_META_PKT_TYPE_IPV4		= 1,
+	MPNIC_RCD_META_PKT_TYPE_IPV6		= 2,
+	MPNIC_RCD_META_PKT_TYPE_V6V4		= 5,
+	MPNIC_RCD_META_PKT_TYPE_V6V6		= 6,
+	MPNIC_RCD_META_PKT_TYPE_IPV4_TCP	= 8,
+	MPNIC_RCD_META_PKT_TYPE_IPV4_UDP	= 9,
+	MPNIC_RCD_META_PKT_TYPE_IPV6_TCP	= 10,
+	MPNIC_RCD_META_PKT_TYPE_IPV6_UDP	= 11,
+	MPNIC_RCD_META_PKT_TYPE_V6V4_TCP	= 12,
+	MPNIC_RCD_META_PKT_TYPE_V6V4_UDP	= 13,
+	MPNIC_RCD_META_PKT_TYPE_V6V6_TCP	= 14,
+	MPNIC_RCD_META_PKT_TYPE_V6V6_UDP	= 15,
+};
+
 #define MPNIC_RCD_META_L4_CSUM_UNNECESSARY	DESC_BIT(52)
 #define MPNIC_RCD_META_ERR_MAC_EOP		DESC_BIT(53)
 #define MPNIC_RCD_META_ERR_TRUNCATED_FRAME	DESC_BIT(54)
diff --git a/drivers/net/ethernet/meta/mpnic/mpnic_netdev.c b/drivers/net/ethernet/meta/mpnic/mpnic_netdev.c
index 8e011db85b63..634d8c8006e1 100644
--- a/drivers/net/ethernet/meta/mpnic/mpnic_netdev.c
+++ b/drivers/net/ethernet/meta/mpnic/mpnic_netdev.c
@@ -452,6 +452,7 @@ struct net_device *mpnic_netdev_alloc(struct mpnic_dev *mpd)
 	netdev->features |=
 		netdev->gso_partial_features |
 		NETIF_F_GSO_IPXIP6 |
+		NETIF_F_RXHASH |
 		NETIF_F_SG |
 		NETIF_F_HW_CSUM |
 		NETIF_F_RXCSUM |
diff --git a/drivers/net/ethernet/meta/mpnic/mpnic_netdev.h b/drivers/net/ethernet/meta/mpnic/mpnic_netdev.h
index 2423dc97edc7..cbc397dabfc1 100644
--- a/drivers/net/ethernet/meta/mpnic/mpnic_netdev.h
+++ b/drivers/net/ethernet/meta/mpnic/mpnic_netdev.h
@@ -66,6 +66,7 @@ struct mpnic_net {
 
 	u32 rss_indir[MPNIC_RSS_TBL_MAX];
 	u32 rss_flow_hash[MPNIC_NUM_HASH_OPT];
+	u32 rss_l4_hash_mask;
 	u8 rss_key[MPNIC_RSS_KEY_BYTES];
 };
 
diff --git a/drivers/net/ethernet/meta/mpnic/mpnic_rpc.c b/drivers/net/ethernet/meta/mpnic/mpnic_rpc.c
index 8626df6bd4b0..ddc8b4f7c3a6 100644
--- a/drivers/net/ethernet/meta/mpnic/mpnic_rpc.c
+++ b/drivers/net/ethernet/meta/mpnic/mpnic_rpc.c
@@ -211,10 +211,23 @@ static const u8 mpnic_pkt_hash_opt[MPNIC_PKT_IDX_DEFAULT + 1] = {
 	[MPNIC_PKT_IDX_DEFAULT] = MPNIC_ETHER_HASH_OPT,
 };
 
+static const u16 mpnic_l4_pkt_types[MPNIC_NUM_HASH_OPT] = {
+	[MPNIC_TCP4_HASH_OPT] = BIT(MPNIC_RCD_META_PKT_TYPE_IPV4_TCP) |
+				BIT(MPNIC_RCD_META_PKT_TYPE_V6V4_TCP),
+	[MPNIC_TCP6_HASH_OPT] = BIT(MPNIC_RCD_META_PKT_TYPE_IPV6_TCP) |
+				BIT(MPNIC_RCD_META_PKT_TYPE_V6V6_TCP),
+	[MPNIC_UDP4_HASH_OPT] = BIT(MPNIC_RCD_META_PKT_TYPE_IPV4_UDP) |
+				BIT(MPNIC_RCD_META_PKT_TYPE_V6V4_UDP),
+	[MPNIC_UDP6_HASH_OPT] = BIT(MPNIC_RCD_META_PKT_TYPE_IPV6_UDP) |
+				BIT(MPNIC_RCD_META_PKT_TYPE_V6V6_UDP),
+};
+
 void mpnic_rss_write(struct mpnic_net *mpn)
 {
+	u32 l4_fields = RXH_IP_SRC | RXH_IP_DST | RXH_L4_B_0_1 | RXH_L4_B_2_3;
 	u32 size = mpnic_rss_indir_size(mpn->num_rx_queues);
 	struct mpnic_dev *mpd = mpn->mpd;
+	u32 l4_mask = 0;
 	u64 key;
 
 	/* RSS parameters for each packet are set by the device's Rx action
@@ -229,7 +242,10 @@ void mpnic_rss_write(struct mpnic_net *mpn)
 
 		mpnic_wr64(mpd, MPNIC_RSS_HASH_ENABLES(i),
 			   mpnic_flow_hash_to_rss_en(flow_hash));
+		if ((flow_hash & l4_fields) == l4_fields)
+			l4_mask |= mpnic_l4_pkt_types[i];
 	}
+	WRITE_ONCE(mpn->rss_l4_hash_mask, l4_mask);
 
 	for (int i = 0; i < ARRAY_SIZE(mpnic_pkt_hash_opt); i++) {
 		mpnic_wr64(mpd, MPNIC_ACT_STG_PKT(i, 0),
diff --git a/drivers/net/ethernet/meta/mpnic/mpnic_txrx.c b/drivers/net/ethernet/meta/mpnic/mpnic_txrx.c
index 90bb37fab8ca..c5b606e39090 100644
--- a/drivers/net/ethernet/meta/mpnic/mpnic_txrx.c
+++ b/drivers/net/ethernet/meta/mpnic/mpnic_txrx.c
@@ -831,6 +831,21 @@ static void mpnic_rx_csum(u64 rcd, struct sk_buff *skb,
 	}
 }
 
+static void mpnic_rx_hash(u64 rcd, struct sk_buff *skb)
+{
+	unsigned int pkt_type = FIELD_GET(MPNIC_RCD_META_PKT_TYPE, rcd);
+	struct mpnic_net *mpn = netdev_priv(skb->dev);
+	enum pkt_hash_types type = PKT_HASH_TYPE_NONE;
+
+	if (unlikely(!(skb->dev->features & NETIF_F_RXHASH)))
+		return;
+
+	if (READ_ONCE(mpn->rss_l4_hash_mask) & BIT(pkt_type))
+		type = PKT_HASH_TYPE_L4;
+
+	skb_set_hash(skb, FIELD_GET(MPNIC_RCD_META_RSS_HASH, rcd), type);
+}
+
 static int mpnic_clean_rcq(struct mpnic_napi_vector *nv,
 			   struct mpnic_q_triad *qt, int budget)
 {
@@ -879,6 +894,7 @@ static int mpnic_clean_rcq(struct mpnic_napi_vector *nv,
 			if (likely(skb)) {
 				mpnic_rx_csum(rcd, skb, &csum_complete,
 					      &csum_unnecessary, &csum_none);
+				mpnic_rx_hash(rcd, skb);
 				napi_gro_receive(&nv->napi, skb);
 			} else {
 				mpnic_put_pkt_buff(&state->pkt, true);

-- 
2.52.1

