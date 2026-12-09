Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796849010;
	b=DBMH7Me3eQygfvVNK4j4FjVmz/ahnxGZCWhWKh/mMGpWTGZLuxQ5BrUmmcJI7M5fA3Z5
	 LyHxuRBsQ0ffm3M9RoGECNNIQmSKZi2wMAaHa2I/X317zEQh+jKwfc0wnrH3GHYZavLy1
	 KfWwG0wqena/Ij5jNc66pwsoyZ+djnTFV3mbdnqIMhyMKRCTtZGqwP8Dafuw2gVJAWEjY
	 tFx+X1QvshtJEI+tkzcfCCFEpu7qOCjyC581tjVkBbXstWedf3p8lr8hErdTrhfpCHT7f
	 GG29rJ4KgRpFh2IQa0ptyGIoeCbj5NhK/P20j00Ppm5hR/r37enPQFmENuM/6P2U6fw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796849010;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=7PqZROzowFJ4+jDzudLOvb1IeSxUNpUgBqGgUXHLxM0=;
	b=fEpeTzWmDESEpyJp+8jERk3ebeLFoRvuaiwpnCNfC50EJkkBpxoPapaqTJ/eXb294rOP
	 nSM/NpQDbL/qzuuhHxPnwSqkXvCoeIIZUB25TBZ3s2WOVWaVe/KCZBnALtYD6rLdeIsPZ
	 VpWM2Vw6lb9rGWt2Z5Q84gYfNcLXBm9361OfLEXr0siZD1kKkC8N+2VqShDyFYJMUUYBM
	 0jh4P4JOiOcfiMxHdlcMqbHGlcrywjPkZfFecHJ3oRmyK6psmE0NVUwg2+BP669XR15Om
	 OoKHz9JGhh6EY6fItbxnOftQqYSjA50fy/rD3gLzsXhTfEeouBHAn2USfQkLhsis+eQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jeUmIE2p;
	arc=none smtp.remote-ip=209.85.128.174
Received: from mail-yw1-f174.google.com (mail-yw1-f174.google.com [209.85.128.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4444606A689
	for <bpf@vger.kernel.org>; Wed,  9 Dec 2026 20:43:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4444606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jeUmIE2p
Received: by mail-yw1-f174.google.com with SMTP id 00721157ae682-8b360828905so13630937b3.2
        for <bpf@vger.kernel.org>; Wed, 09 Dec 2026 12:43:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796849009; x=1797453809; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7PqZROzowFJ4+jDzudLOvb1IeSxUNpUgBqGgUXHLxM0=;
        b=jeUmIE2pqMH3f+hhJ1D34V6hlrtTgXMkpyqx37PFGXD3a9x92vukRXm+6YIoJYDxXb
         Rr/5RfZHbLVU4EmvRjWC24XxWBgD5OHW+EeoX8ch4UOcCHs50xy/9DJM4CTy6j0SvEL7
         f4QrKoKMyf6M6DiNELii2hMxM1fqcoydtF+UGpncEYhWcUqOFV/91MQflXzCykbPAvrf
         5+YRacEpGcDV2AfUIM+lBcUjdCOe4rRDEgc/OPS25vNzU9TYNjS9xttQuTf9ykM3vtBa
         J+MFgtjrONeZIwdDn87PqtM/MWboULe3IVT4X8NdDyW5vmLGiu8QJ1hERsfplD7Jd4vD
         M5Qg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796849009; x=1797453809;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7PqZROzowFJ4+jDzudLOvb1IeSxUNpUgBqGgUXHLxM0=;
        b=R7kkoZkg2fm4kMEVm4Bc216W3PtAetJIv2ZkmgKfFY6zcvNlsD9qSYqOP8k/Fxvjc1
         OgWKmBq9DFTdh+qg3hks/puV8ftVzGpwojpqoiVsiyxG9r7l0AJ2wC9AJkgkjrxlo6Dr
         BmpFEPgS/Lr6TzDORY72Um75sZ821oAZiNkqFt+XwpXSosERt3XeoEVqGg9YEb5BwkT8
         oYSALZin2pAUVy9o/DI+CWQsPVyYG04kglqIFtAJfwqT8W/y6dphVFT/hj2mACduXJNO
         sRbusZ1Em22uSMOmM2p8xYHkWBZZ7CvpRkuHTSah29T1x4CA51dK2noZ07cMmmSGB3IX
         AgzQ==
X-Forwarded-Encrypted: i=1; AL+hErHKpk7aBS6EehzHtwk6ccuWXLr1Z5fBzioxv0KZyR4pmHzl9zjHv8FAZ8xS14fCZM49YOI=@vger.kernel.org
X-Gm-Message-State: APuU4Z9YX+AUaF/RCPZxsF30UT0d6mmO273oohl641x3aiNB3EXsOFpT
	72qWyltefIT6ObtXtPHCy/CDSjPic+Mt8wkCYL63+dT/LSJSLZfaNYg9
X-Gm-Gg: AZFdTZd94WI0bOVl7MTihw7mW0DyprIktWwLR3tEGE601TAUbqWExFp1aziU/M2c1oU
	ON28ItIVJq2WQHEadbStmXPAKFQaTFkika3Am9IV7g2lr7sDEgJc5FOwYMTIbE5yERLBZf07lG2
	umTvnTlgYLSmltLgekcuwjh/LwX2dookaX7J6hrj01d1IdAuSVqtwWXkmUTDRbZmMMLNdYiO81o
	QUvkQIK9mHFoPiJLAeHONTZPQBTG82iO1AICmAMHldO5ZN+pbECgdWG5xxd47rbffN1gh17e3S4
	8Ix/dyNQGsw/arWzD+pVFnfCCT/QL3O+enRLXdQwDdcwETBhIetd1ywJXC27raj8dquQnxvXYXc
	k4TSQP27k2nifcoCWz7CN4V/qeZ87vm77vpoJVBls0cvgPJ0s0rY9EPWnJiX6BAEJzh6FfeY7n5
	CuyD4xwDJ1deYvOCkSo97K+OQinLoERhBdOFEXMc5GUMmfg8aQgMAgD/6kGYxpGICiUkVjBeOas
	uEYP/Y2VVw0ujAlUO5Mk4gs+ZAeK7aCsYBU0zleAm/0NBH23388be3rQmoS7Wb0xEBaMGTSo5/h
	7VZZOhcc/4r+9ysiHAnRs+xoBDo=
X-Received: by 2002:a05:690c:85:b0:8b0:cdf4:94a2 with SMTP id 00721157ae682-8b735b53955mr17003347b3.84.1796849008657;
        Wed, 09 Dec 2026 12:43:28 -0800 (PST)
Received: from localhost ([2a03:2880:30ff:5::])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b7364e9da9sm15143797b3.2.2026.12.09.12.43.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 12:43:28 -0800 (PST)
From: Daniel Zahka <daniel.zahka@gmail.com>
Date: Wed, 09 Dec 2026 12:43:18 -0800
Subject: [PATCH net-next 1/4] eth: mpnic: hash received frames over the Rx
 queues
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
Message-Id: <20261209-mpnic-rss-v1-1-76f5baa71327@gmail.com>
References: <20261209-mpnic-rss-v1-0-76f5baa71327@gmail.com>
In-Reply-To: <20261209-mpnic-rss-v1-0-76f5baa71327@gmail.com>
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
 bpf@vger.kernel.org, Dimitri Daskalakis <daskald@meta.com>
X-Mailer: b4 0.13.0

From: Dimitri Daskalakis <daskald@meta.com>

Up to this point, all received frames were sent to queue 0. The device
supports hashing packets to queues with a hash key and indirection
table. For each packet, the key and indir table offset/length are
assigned by the Rx action metadata pipeline.

Use these per-packet actions to implement a default RSS context. The
setup is to assign the default key and indir table to all packets, and
then use the packet type action lookup table to select the fields to
hash on.

Signed-off-by: Dimitri Daskalakis <daskald@meta.com>
Signed-off-by: Daniel Zahka <daniel.zahka@gmail.com>
---
 drivers/net/ethernet/meta/mpnic/mpnic_csr.h    |  82 ++++++++++++++++
 drivers/net/ethernet/meta/mpnic/mpnic_init.c   |   7 ++
 drivers/net/ethernet/meta/mpnic/mpnic_netdev.c |   4 +
 drivers/net/ethernet/meta/mpnic/mpnic_netdev.h |   7 ++
 drivers/net/ethernet/meta/mpnic/mpnic_rpc.c    | 129 +++++++++++++++++++++++++
 drivers/net/ethernet/meta/mpnic/mpnic_rpc.h    |  15 +++
 6 files changed, 244 insertions(+)

diff --git a/drivers/net/ethernet/meta/mpnic/mpnic_csr.h b/drivers/net/ethernet/meta/mpnic/mpnic_csr.h
index 94733b40a96f..e71fea55d00a 100644
--- a/drivers/net/ethernet/meta/mpnic/mpnic_csr.h
+++ b/drivers/net/ethernet/meta/mpnic/mpnic_csr.h
@@ -332,8 +332,90 @@ enum {
 #define MPNIC_RXB_DMAC_TCAM_OP_TCAM_ENTRY	CSR_GENMASK(11, 2)
 
 /* NIC_CORE_RPC */
+/* Rx action pipeline. Every frame is assigned 16B of action metadata. The
+ * baseline set of actions applied to every frame is stored in
+ * MPNIC_ACT_DEFAULT, and can be overwritten by the following action stages:
+ *   - packet type
+ *   - IP destination
+ *   - PSP
+ *   - flow
+ *   - action TCAM
+ * A stage entry overwrites only the fields it enables, either in the entry
+ * or for the whole stage through MPNIC_ACT_STG_EN_*.
+ *
+ * The stages have a configurable priority stored in MPNIC_ACT_STG_PRIO,
+ * higher values taking precedence. The field encodings in the 16B action
+ * space are:
+ */
+/* qword 0 */
+#define MPNIC_ACT_RSS_TBL_OFFSET		CSR_GENMASK(13, 0)
+#define MPNIC_ACT_RSS_HASH_KEY_ID		CSR_GENMASK(19, 14)
+#define MPNIC_ACT_RSS_HASH_ENABLES_ID		CSR_GENMASK(25, 20)
+#define MPNIC_ACT_RSS_MASK_LEN			CSR_GENMASK(29, 26)
+
+#define MPNIC_ACT_STG_PRIO		0x780006		/* 0x1e00018 */
+#define MPNIC_ACT_STG_PRIO_ACTF			CSR_GENMASK(2, 0)
+#define MPNIC_ACT_STG_PRIO_FLOW			CSR_GENMASK(5, 3)
+#define MPNIC_ACT_STG_PRIO_PSP			CSR_GENMASK(8, 6)
+#define MPNIC_ACT_STG_PRIO_IP_DEST		CSR_GENMASK(11, 9)
+#define MPNIC_ACT_STG_PRIO_PKT			CSR_GENMASK(14, 12)
+#define MPNIC_RSS_HASH_ENABLES(i)	(0x780040 + 2 * (i))	/* 0x1e00100 */
+#define MPNIC_RSS_HASH_ENABLES_CNT	64
+#define MPNIC_RSS_ENA_IP_SRC			CSR_BIT(0)
+#define MPNIC_RSS_ENA_IP_DST			CSR_BIT(1)
+#define MPNIC_RSS_ENA_L4_SRC			CSR_BIT(2)
+#define MPNIC_RSS_ENA_L4_DST			CSR_BIT(3)
+#define MPNIC_RSS_ENA_L2_DA			CSR_BIT(4)
+#define MPNIC_ACT_STG_EN_PKT		0x7800c0		/* 0x1e00300 */
+#define MPNIC_ACT_STG_EN_RSS_FIELD_SEL		CSR_BIT(23)
 #define MPNIC_RPC_MEM_INIT_REQ		0x780440		/* 0x1e01100 */
 #define MPNIC_RPC_MEM_INIT_DONE		0x780442		/* 0x1e01108 */
+#define MPNIC_RSS_KEYS(i, j)		(0x7905bc + 16 * (i) + 2 * (j))
+								/* 0x1e416f0 */
+#define MPNIC_RSS_KEYS_CNT		64
+#define MPNIC_RSS_KEY_QWORDS		7
+#define MPNIC_RSS_KEY_BYTES		(MPNIC_RSS_KEY_QWORDS * 8)
+#define MPNIC_RSS_KEY_LAST_MASK		CSR_GENMASK(41, 0)
+#define MPNIC_ACT_STG_PKT(i, j)		(0x79afbc + 4 * (i) + 2 * (j))
+								/* 0x1e6bef0 */
+enum {
+	MPNIC_PKT_IDX_L3_OTH			= 0,
+	MPNIC_PKT_IDX_L3_V4_L4_OTH		= 1,
+	MPNIC_PKT_IDX_L3_V4_L4_OTH_PSP_TRAN	= 2,
+	MPNIC_PKT_IDX_L3_V4_L4_TCP		= 3,
+	MPNIC_PKT_IDX_L3_V4_L4_TCP_PSP_TRAN	= 4,
+	MPNIC_PKT_IDX_L3_V4_L4_UDP		= 5,
+	MPNIC_PKT_IDX_L3_V4_L4_UDP_PSP_TRAN	= 6,
+	MPNIC_PKT_IDX_L3_V6_L4_OTH		= 7,
+	MPNIC_PKT_IDX_L3_V6_L4_OTH_PSP_TRAN	= 8,
+	MPNIC_PKT_IDX_L3_V6_L4_TCP		= 9,
+	MPNIC_PKT_IDX_L3_V6_L4_TCP_PSP_TRAN	= 10,
+	MPNIC_PKT_IDX_L3_V6_L4_UDP		= 11,
+	MPNIC_PKT_IDX_L3_V6_L4_UDP_PSP_TRAN	= 12,
+	MPNIC_PKT_IDX_L3_V6INV6_L4_OTH		= 13,
+	MPNIC_PKT_IDX_L3_V6INV6_L4_OTH_PSP_TRAN	= 14,
+	MPNIC_PKT_IDX_L3_V6INV6_L4_OTH_PSP_TUNL	= 15,
+	MPNIC_PKT_IDX_L3_V6INV6_L4_TCP		= 16,
+	MPNIC_PKT_IDX_L3_V6INV6_L4_TCP_PSP_TRAN	= 17,
+	MPNIC_PKT_IDX_L3_V6INV6_L4_TCP_PSP_TUNL	= 18,
+	MPNIC_PKT_IDX_L3_V6INV6_L4_UDP		= 19,
+	MPNIC_PKT_IDX_L3_V6INV6_L4_UDP_PSP_TRAN	= 20,
+	MPNIC_PKT_IDX_L3_V6INV6_L4_UDP_PSP_TUNL	= 21,
+	MPNIC_PKT_IDX_L3_V4INV6_L4_OTH		= 22,
+	MPNIC_PKT_IDX_L3_V4INV6_L4_OTH_PSP_TRAN	= 23,
+	MPNIC_PKT_IDX_L3_V4INV6_L4_OTH_PSP_TUNL	= 24,
+	MPNIC_PKT_IDX_L3_V4INV6_L4_TCP		= 25,
+	MPNIC_PKT_IDX_L3_V4INV6_L4_TCP_PSP_TRAN	= 26,
+	MPNIC_PKT_IDX_L3_V4INV6_L4_TCP_PSP_TUNL	= 27,
+	MPNIC_PKT_IDX_L3_V4INV6_L4_UDP		= 28,
+	MPNIC_PKT_IDX_L3_V4INV6_L4_UDP_PSP_TRAN	= 29,
+	MPNIC_PKT_IDX_L3_V4INV6_L4_UDP_PSP_TUNL	= 30,
+	MPNIC_PKT_IDX_DEFAULT			= 31,
+};
+
+#define MPNIC_ACT_DEFAULT(i)		(0x79f094 + 2 * (i))	/* 0x1e7c250 */
+#define MPNIC_RSS_IND(i)		(0x7a1298 + 2 * (i))	/* 0x1e84a60 */
+#define MPNIC_RSS_IND_CNT		16384
 
 /* NIC_CORE_ROF */
 #define MPNIC_RSC_GLOBAL_CONF		0x7e2002		/* 0x1f88008 */
diff --git a/drivers/net/ethernet/meta/mpnic/mpnic_init.c b/drivers/net/ethernet/meta/mpnic/mpnic_init.c
index 0c2878c18c54..57f3b5850341 100644
--- a/drivers/net/ethernet/meta/mpnic/mpnic_init.c
+++ b/drivers/net/ethernet/meta/mpnic/mpnic_init.c
@@ -294,6 +294,13 @@ static void mpnic_rxglb_init(struct mpnic_dev *mpd)
 	mpnic_wr64(mpd, MPNIC_RSC_GLOBAL_CONF,
 		   MPNIC_RSC_GLOBAL_CONF_RSC_DISABLE);
 
+	mpnic_wr64(mpd, MPNIC_ACT_STG_PRIO,
+		   FIELD_PREP(MPNIC_ACT_STG_PRIO_PKT, 0) |
+		   FIELD_PREP(MPNIC_ACT_STG_PRIO_IP_DEST, 1) |
+		   FIELD_PREP(MPNIC_ACT_STG_PRIO_PSP, 2) |
+		   FIELD_PREP(MPNIC_ACT_STG_PRIO_FLOW, 3) |
+		   FIELD_PREP(MPNIC_ACT_STG_PRIO_ACTF, 4));
+
 	mpnic_wr64(mpd, MPNIC_BDQ_MEM_INIT_REQ, MPNIC_MEM_INIT_BDQ_VAL);
 	mpnic_wr64(mpd, MPNIC_RCM_MEM_INIT_REQ, MPNIC_MEM_INIT_RCM_VAL);
 	mpnic_wr64(mpd, MPNIC_RDE_MEM_INIT_REQ, MPNIC_MEM_INIT_RDE_VAL);
diff --git a/drivers/net/ethernet/meta/mpnic/mpnic_netdev.c b/drivers/net/ethernet/meta/mpnic/mpnic_netdev.c
index fff35d150572..8e011db85b63 100644
--- a/drivers/net/ethernet/meta/mpnic/mpnic_netdev.c
+++ b/drivers/net/ethernet/meta/mpnic/mpnic_netdev.c
@@ -141,6 +141,8 @@ static int mpnic_open(struct net_device *netdev)
 	mpnic_enable(mpn);
 	mpnic_fill(mpn);
 
+	mpnic_rss_write(mpn);
+
 	netif_addr_lock_bh(netdev);
 	__mpnic_set_rx_mode(mpn->mpd, &netdev->uc, &netdev->mc);
 	netif_addr_unlock_bh(netdev);
@@ -438,6 +440,8 @@ struct net_device *mpnic_netdev_alloc(struct mpnic_dev *mpd)
 	mpn->num_rx_queues = queues;
 	mpn->num_napi = queues;
 
+	mpnic_rss_init(mpn);
+
 	netdev->gso_partial_features =
 		NETIF_F_GSO_GRE |
 		NETIF_F_GSO_GRE_CSUM |
diff --git a/drivers/net/ethernet/meta/mpnic/mpnic_netdev.h b/drivers/net/ethernet/meta/mpnic/mpnic_netdev.h
index 697b3ebb74b9..2423dc97edc7 100644
--- a/drivers/net/ethernet/meta/mpnic/mpnic_netdev.h
+++ b/drivers/net/ethernet/meta/mpnic/mpnic_netdev.h
@@ -11,6 +11,9 @@
 #include "mpnic.h"
 #include "mpnic_txrx.h"
 
+#define MPNIC_RSS_TBL_MIN	(MPNIC_RSS_IND_CNT / MPNIC_RSS_KEYS_CNT)
+#define MPNIC_RSS_TBL_MAX	(4 * MPNIC_MAX_RXQS)
+
 struct mpnic_base_stats {
 	struct {
 		u64 packets;
@@ -60,6 +63,10 @@ struct mpnic_net {
 		struct mpnic_base_stats __rcu *base;
 		struct mpnic_base_stats buf[2];
 	} stats;
+
+	u32 rss_indir[MPNIC_RSS_TBL_MAX];
+	u32 rss_flow_hash[MPNIC_NUM_HASH_OPT];
+	u8 rss_key[MPNIC_RSS_KEY_BYTES];
 };
 
 struct net_device *mpnic_netdev_alloc(struct mpnic_dev *mpd);
diff --git a/drivers/net/ethernet/meta/mpnic/mpnic_rpc.c b/drivers/net/ethernet/meta/mpnic/mpnic_rpc.c
index 509a63c271cd..8626df6bd4b0 100644
--- a/drivers/net/ethernet/meta/mpnic/mpnic_rpc.c
+++ b/drivers/net/ethernet/meta/mpnic/mpnic_rpc.c
@@ -3,8 +3,12 @@
 
 #include <linux/bitfield.h>
 #include <linux/etherdevice.h>
+#include <linux/ethtool.h>
+#include <linux/log2.h>
+#include <linux/unaligned.h>
 
 #include "mpnic.h"
+#include "mpnic_netdev.h"
 #include "mpnic_rpc.h"
 
 static bool mpnic_macda_free(struct mpnic_mac_addr *mac_addr)
@@ -127,3 +131,128 @@ void mpnic_write_macda(struct mpnic_dev *mpd)
 		mpnic_wr64(mpd, MPNIC_RXB_DMAC_TCAM_OP, tcam_op);
 	}
 }
+
+static u32 mpnic_rss_indir_size(unsigned int num_rx_queues)
+{
+	return max(MPNIC_RSS_TBL_MIN, roundup_pow_of_two(4 * num_rx_queues));
+}
+
+void mpnic_rss_init(struct mpnic_net *mpn)
+{
+	u32 l4 = RXH_IP_SRC | RXH_IP_DST | RXH_L4_B_0_1 | RXH_L4_B_2_3;
+	u32 size = mpnic_rss_indir_size(mpn->num_rx_queues);
+	u32 l3 = RXH_IP_SRC | RXH_IP_DST;
+
+	netdev_rss_key_fill(mpn->rss_key, sizeof(mpn->rss_key));
+
+	mpn->rss_flow_hash[MPNIC_ETHER_HASH_OPT] = RXH_L2DA;
+	mpn->rss_flow_hash[MPNIC_IPV4_HASH_OPT] = l3;
+	mpn->rss_flow_hash[MPNIC_IPV6_HASH_OPT] = l3;
+	mpn->rss_flow_hash[MPNIC_TCP4_HASH_OPT] = l4;
+	mpn->rss_flow_hash[MPNIC_TCP6_HASH_OPT] = l4;
+	mpn->rss_flow_hash[MPNIC_UDP4_HASH_OPT] = l4;
+	mpn->rss_flow_hash[MPNIC_UDP6_HASH_OPT] = l4;
+
+	for (int i = 0; i < size; i++)
+		mpn->rss_indir[i] =
+			ethtool_rxfh_indir_default(i, mpn->num_rx_queues);
+}
+
+static u64 mpnic_flow_hash_to_rss_en(u32 flow_hash)
+{
+	u64 en = 0;
+
+	if (flow_hash & RXH_L2DA)
+		en |= MPNIC_RSS_ENA_L2_DA;
+	if (flow_hash & RXH_IP_SRC)
+		en |= MPNIC_RSS_ENA_IP_SRC;
+	if (flow_hash & RXH_IP_DST)
+		en |= MPNIC_RSS_ENA_IP_DST;
+	if (flow_hash & RXH_L4_B_0_1)
+		en |= MPNIC_RSS_ENA_L4_SRC;
+	if (flow_hash & RXH_L4_B_2_3)
+		en |= MPNIC_RSS_ENA_L4_DST;
+
+	return en;
+}
+
+static const u8 mpnic_pkt_hash_opt[MPNIC_PKT_IDX_DEFAULT + 1] = {
+	[MPNIC_PKT_IDX_L3_OTH] = MPNIC_ETHER_HASH_OPT,
+	[MPNIC_PKT_IDX_L3_V4_L4_OTH] = MPNIC_IPV4_HASH_OPT,
+	[MPNIC_PKT_IDX_L3_V4_L4_OTH_PSP_TRAN] = MPNIC_IPV4_HASH_OPT,
+	[MPNIC_PKT_IDX_L3_V4_L4_TCP] = MPNIC_TCP4_HASH_OPT,
+	[MPNIC_PKT_IDX_L3_V4_L4_TCP_PSP_TRAN] = MPNIC_TCP4_HASH_OPT,
+	[MPNIC_PKT_IDX_L3_V4_L4_UDP] = MPNIC_UDP4_HASH_OPT,
+	[MPNIC_PKT_IDX_L3_V4_L4_UDP_PSP_TRAN] = MPNIC_UDP4_HASH_OPT,
+	[MPNIC_PKT_IDX_L3_V6_L4_OTH] = MPNIC_IPV6_HASH_OPT,
+	[MPNIC_PKT_IDX_L3_V6_L4_OTH_PSP_TRAN] = MPNIC_IPV6_HASH_OPT,
+	[MPNIC_PKT_IDX_L3_V6_L4_TCP] = MPNIC_TCP6_HASH_OPT,
+	[MPNIC_PKT_IDX_L3_V6_L4_TCP_PSP_TRAN] = MPNIC_TCP6_HASH_OPT,
+	[MPNIC_PKT_IDX_L3_V6_L4_UDP] = MPNIC_UDP6_HASH_OPT,
+	[MPNIC_PKT_IDX_L3_V6_L4_UDP_PSP_TRAN] = MPNIC_UDP6_HASH_OPT,
+	[MPNIC_PKT_IDX_L3_V6INV6_L4_OTH] = MPNIC_IPV6_HASH_OPT,
+	[MPNIC_PKT_IDX_L3_V6INV6_L4_OTH_PSP_TRAN] = MPNIC_IPV6_HASH_OPT,
+	[MPNIC_PKT_IDX_L3_V6INV6_L4_OTH_PSP_TUNL] = MPNIC_IPV6_HASH_OPT,
+	[MPNIC_PKT_IDX_L3_V6INV6_L4_TCP] = MPNIC_TCP6_HASH_OPT,
+	[MPNIC_PKT_IDX_L3_V6INV6_L4_TCP_PSP_TRAN] = MPNIC_TCP6_HASH_OPT,
+	[MPNIC_PKT_IDX_L3_V6INV6_L4_TCP_PSP_TUNL] = MPNIC_TCP6_HASH_OPT,
+	[MPNIC_PKT_IDX_L3_V6INV6_L4_UDP] = MPNIC_UDP6_HASH_OPT,
+	[MPNIC_PKT_IDX_L3_V6INV6_L4_UDP_PSP_TRAN] = MPNIC_UDP6_HASH_OPT,
+	[MPNIC_PKT_IDX_L3_V6INV6_L4_UDP_PSP_TUNL] = MPNIC_UDP6_HASH_OPT,
+	[MPNIC_PKT_IDX_L3_V4INV6_L4_OTH] = MPNIC_IPV4_HASH_OPT,
+	[MPNIC_PKT_IDX_L3_V4INV6_L4_OTH_PSP_TRAN] = MPNIC_IPV4_HASH_OPT,
+	[MPNIC_PKT_IDX_L3_V4INV6_L4_OTH_PSP_TUNL] = MPNIC_IPV4_HASH_OPT,
+	[MPNIC_PKT_IDX_L3_V4INV6_L4_TCP] = MPNIC_TCP4_HASH_OPT,
+	[MPNIC_PKT_IDX_L3_V4INV6_L4_TCP_PSP_TRAN] = MPNIC_TCP4_HASH_OPT,
+	[MPNIC_PKT_IDX_L3_V4INV6_L4_TCP_PSP_TUNL] = MPNIC_TCP4_HASH_OPT,
+	[MPNIC_PKT_IDX_L3_V4INV6_L4_UDP] = MPNIC_UDP4_HASH_OPT,
+	[MPNIC_PKT_IDX_L3_V4INV6_L4_UDP_PSP_TRAN] = MPNIC_UDP4_HASH_OPT,
+	[MPNIC_PKT_IDX_L3_V4INV6_L4_UDP_PSP_TUNL] = MPNIC_UDP4_HASH_OPT,
+	[MPNIC_PKT_IDX_DEFAULT] = MPNIC_ETHER_HASH_OPT,
+};
+
+void mpnic_rss_write(struct mpnic_net *mpn)
+{
+	u32 size = mpnic_rss_indir_size(mpn->num_rx_queues);
+	struct mpnic_dev *mpd = mpn->mpd;
+	u64 key;
+
+	/* RSS parameters for each packet are set by the device's Rx action
+	 * metadata pipeline. To implement RSS, we set these actions for every
+	 * packet: the hash key id, the indirection table offset and size, and
+	 * the enabled hash fields. The key id and table offset/size are
+	 * selected by the default action set. The set of hash fields is
+	 * selected by the ACT_STG_PKT lookup table.
+	 */
+	for (int i = 0; i < MPNIC_NUM_HASH_OPT; i++) {
+		u32 flow_hash = mpn->rss_flow_hash[i];
+
+		mpnic_wr64(mpd, MPNIC_RSS_HASH_ENABLES(i),
+			   mpnic_flow_hash_to_rss_en(flow_hash));
+	}
+
+	for (int i = 0; i < ARRAY_SIZE(mpnic_pkt_hash_opt); i++) {
+		mpnic_wr64(mpd, MPNIC_ACT_STG_PKT(i, 0),
+			   FIELD_PREP(MPNIC_ACT_RSS_HASH_ENABLES_ID,
+				      mpnic_pkt_hash_opt[i]));
+		mpnic_wr64(mpd, MPNIC_ACT_STG_PKT(i, 1), 0);
+	}
+	mpnic_wr64(mpd, MPNIC_ACT_STG_EN_PKT, MPNIC_ACT_STG_EN_RSS_FIELD_SEL);
+
+	/* Use key id 0 and indir offset 0 for the default RSS context. */
+	mpnic_wr64(mpd, MPNIC_ACT_DEFAULT(0),
+		   FIELD_PREP(MPNIC_ACT_RSS_TBL_OFFSET, 0) |
+		   FIELD_PREP(MPNIC_ACT_RSS_HASH_KEY_ID, 0) |
+		   FIELD_PREP(MPNIC_ACT_RSS_MASK_LEN, ilog2(size)));
+	mpnic_wr64(mpd, MPNIC_ACT_DEFAULT(1), 0);
+
+	for (int i = 0; i < size; i++)
+		mpnic_wr64(mpd, MPNIC_RSS_IND(i), mpn->rss_indir[i]);
+
+	for (int i = 0; i < MPNIC_RSS_KEY_QWORDS; i++) {
+		key = get_unaligned_le64(&mpn->rss_key[i * 8]);
+		if (i == MPNIC_RSS_KEY_QWORDS - 1)
+			key &= MPNIC_RSS_KEY_LAST_MASK;
+		mpnic_wr64(mpd, MPNIC_RSS_KEYS(0, i), key);
+	}
+}
diff --git a/drivers/net/ethernet/meta/mpnic/mpnic_rpc.h b/drivers/net/ethernet/meta/mpnic/mpnic_rpc.h
index 8ed507daaf6f..ab3de1139aec 100644
--- a/drivers/net/ethernet/meta/mpnic/mpnic_rpc.h
+++ b/drivers/net/ethernet/meta/mpnic/mpnic_rpc.h
@@ -10,6 +10,7 @@
 #include "mpnic_csr.h"
 
 struct mpnic_dev;
+struct mpnic_net;
 
 /*  The TCAM state definitions follow an expected ordering.
  *  They start out disabled, then move through the following states:
@@ -35,6 +36,17 @@ enum {
 #define MPNIC_TCAM_MACDA_HOST_ADDR_IDX	(MPNIC_RXB_DMAC_TCAM_CNT - 2)
 #define MPNIC_TCAM_MACDA_PROMISC_IDX	(MPNIC_RXB_DMAC_TCAM_CNT - 1)
 
+enum {
+	MPNIC_ETHER_HASH_OPT,
+	MPNIC_IPV4_HASH_OPT,
+	MPNIC_IPV6_HASH_OPT,
+	MPNIC_TCP4_HASH_OPT,
+	MPNIC_TCP6_HASH_OPT,
+	MPNIC_UDP4_HASH_OPT,
+	MPNIC_UDP6_HASH_OPT,
+	MPNIC_NUM_HASH_OPT,
+};
+
 struct mpnic_mac_addr {
 	u8 mask[ETH_ALEN];
 	u8 value[ETH_ALEN];
@@ -48,4 +60,7 @@ void mpnic_promisc_sync(struct mpnic_dev *mpd, bool uc_promisc,
 			bool mc_promisc);
 void mpnic_write_macda(struct mpnic_dev *mpd);
 
+void mpnic_rss_init(struct mpnic_net *mpn);
+void mpnic_rss_write(struct mpnic_net *mpn);
+
 #endif /* _MPNIC_RPC_H_ */

-- 
2.52.1

