Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797333675;
	b=AvpObgQuvv+UCZXMpxOyAHvaPza0UQ7w1d6kTlK/J2wYL4dUcwis4Q1naf638uLTk6Oh
	 wcFTStkD5MihS+eTjaJaX8PDl9o7QPMsAt6Bme/Z8GCKHYhjTDWTs9RCsdBrhILIxhzDJ
	 LMjfB92YVRxD6gn6vMcoYPFh9bd698wgqj5ZQHg8t6XCseUW1bkRIzyYOzYFAsXrWNqBp
	 D0RND8KJSsiKdHNdPvvscCjFSvlz7sU4DmpxG6W5Ky+7AbzSeAXern5k4HP7euroR/mqo
	 zwBo8kmwLu+dr6588cf90KTqJLjMYU4YI1oprh5nSl9M39FIAHGigK9B2hFrH7MHK1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797333675;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=sBFhu2ho0tnNl3XDyl98PKLbvN3mhrYYXpWFCpa+8dw=;
	b=SzuxELMBH7NAxLHwXDn3ZZYBsqVCnoVM0VebnbaN6iGBkVKy76RUEz3GjFS7hD42mefi
	 jszuqWskC8v3xTyL7hLc09pT5aoyBLrZjoQokWE1/5rgN7mQ0+V+yEUkLHhfRle9BDmiw
	 N5eVgD8bYsvyxFVwaeFM59niL2jK+pVMnZGPOctIgGAYCqQdqEh7/lsU3kNIYMGdtMmBr
	 iqVsuYovy5bBTeab0tX5T+flNwxMkgQSH7P/CN+/+TUuxFMWrs0YlAkdjqGcy5hz7s3B5
	 cltmXitVCmDKULLTT2vPvowTwfOP25u8MhEdtVBFADiJAjpx5zrBmQ72IruW5LAg7pw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UzkITDge;
	arc=none smtp.remote-ip=209.85.160.179
Received: from mail-qt1-f179.google.com (mail-qt1-f179.google.com [209.85.160.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBCAB606A33D
	for <bpf@vger.kernel.org>; Tue, 15 Dec 2026 11:21:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CBCAB606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UzkITDge
Received: by mail-qt1-f179.google.com with SMTP id d75a77b69052e-56031b4d70eso4343601cf.1
        for <bpf@vger.kernel.org>; Tue, 15 Dec 2026 03:21:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797333674; x=1797938474; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sBFhu2ho0tnNl3XDyl98PKLbvN3mhrYYXpWFCpa+8dw=;
        b=UzkITDge556ugH4X4+Ens/XiC18jXEmFjqQDI7AG+TcNNlemsLc141IEgU/TDxALqd
         b/CAbm2sOtbQSQt1Bu4+Q0fBqZmRB0BAEZ14LuTn0qNdRlxk1U8fgyc8gZkboBCuyHF2
         xTZOshWPwNb/GrM5+MVZ8pyFVdAkSJow8bQhJcnaAuC9xMzj5gVIAiDVjrQ1j0S6j9wx
         7y7txL+205g4Ihvbv13Kq+ucAqx1matuJlw/MbL4uyYB2R3Y+b/0yWw9GKiCX8Lxi5ej
         59fRjoL9CMik1HTQJ8VZMmO9g5C+Usz8Coayh74xwFIw0PowHy49FbllJ6Xak5qOFxD0
         2hUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797333674; x=1797938474;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sBFhu2ho0tnNl3XDyl98PKLbvN3mhrYYXpWFCpa+8dw=;
        b=W3f/X0kMr+ZU6pWjEB0/77glaxbC3E6uYqOs0pnxsr0A67OtByEkqeSsBUuvCxI+2j
         pHyTodgme6H5XtrikIaa4GsK619uKifM2uY6GHMnnYrJdcH6YeAymrkvIOOy45hdl41m
         qav9tkMrCe2DlBOVgqgRunebJpL3/8Ju0xPdSzFXeIPpyEhhlrPA08ell4Pu6F9HnG6k
         XgP5SazvxJ8rxnSpBMaLpSxFQPgLhQIb5ipXHAsMLvSK3G+T1KF0PCj62xXzmVUMNeb+
         RIrAkb92DJ4wa1qzf7RC3P362FepZOGTPkGtP7Bl8h3e7P30fmheTGd47KL79RizUG/y
         2NwQ==
X-Forwarded-Encrypted: i=1; AL+hErGlXohVWtb6k5N5Py2tfX3BGiVXyouS40j9RCP53YHJbY0HmnJEPR5WamF8qNaxThqu1uY=@vger.kernel.org
X-Gm-Message-State: AB4q+uGP4fNwxzwmmoiuTS16qijnKeGhG2ZVXEwo347YN40ggm8lzypK
	cZ2e6qjaoxk5Tec1lkleXYvtM1QlHy3/lJ6wZhN1+Hgo2JjrI1VMw/7+
X-Gm-Gg: AZFdTZfYwU8I1jH4lz85kIAAzv7LZUAOyuuj+SbPiva1AZhdqkugKBiK4S88l355eS/
	CFEJmImjnpZQZm6Z1enAEn/2WoXleur3i+Bo6OFIFv5BGFcJVAsetEzkc3iq3SC4l8FQAZEzE9u
	Byo76/RpqtnZ7AigLHbZygkQpbSWESvkVrMpzAf7tkDIZcCzYzX27zqWJ2H8qY/kTS42Uf0EU3r
	g7Kvfe2xWdxYC9gqheuVpi4IylQrhKyk2pnFmha/3cziZR5xz8Lk1ZkB9Y3lmO2cb0hZ7sftg6Z
	o+ReibGq19YX1vThwg0jsn9IodIjX4nwVCSZ1BQe9TBawFGpjMDN4SjGvMjFM9SDFwUql0QHbpQ
	RZIv1J4EmhgBwABFP23IHrdFu7eTOcr3b4xWm87w3VdbbmxoCwXbD4ZfjhMFZZ1xoAV//nn3djl
	A2jTBWZavs0+wiWcb66vv5fLVzTqyvhx+3NUZ6L24Mr56VKB3EZvcKnpISoHVxvNbrVKuE7AzDc
	SWL0enu4uAjppN+/7eA5z5/QQMzFcTBQf0JJNPCbwaAT6ngO4fS3/FzmyifIv/wfnAaPqXLHV/9
	eK3Zwf0WtmgzyyNKoEE4s2Cslrw=
X-Received: by 2002:a05:620a:1a10:b0:94c:981a:7441 with SMTP id af79cd13be357-94c981a7697mr1012650185a.64.1797333673733;
        Tue, 15 Dec 2026 03:21:13 -0800 (PST)
Received: from localhost ([2a03:2880:30ff:75::])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94cb2ee08e2sm92321985a.8.2026.12.15.03.21.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 03:21:13 -0800 (PST)
From: Daniel Zahka <daniel.zahka@gmail.com>
Date: Tue, 15 Dec 2026 03:21:02 -0800
Subject: [PATCH net-next v2 3/4] eth: mpnic: support configuring the RSS
 key and indirection table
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
Message-Id: <20261215-mpnic-rss-v2-3-3cf8fa0481f4@gmail.com>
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
 bpf@vger.kernel.org
X-Mailer: b4 0.13.0

Let the user read and replace the RSS key and indirection table with
ethtool -x / -X. Only the Toeplitz hash function is supported.

Signed-off-by: Daniel Zahka <daniel.zahka@gmail.com>
---
 drivers/net/ethernet/meta/mpnic/Makefile        |  1 +
 drivers/net/ethernet/meta/mpnic/mpnic_ethtool.c | 83 +++++++++++++++++++++++++
 drivers/net/ethernet/meta/mpnic/mpnic_netdev.c  |  1 +
 drivers/net/ethernet/meta/mpnic/mpnic_netdev.h  |  2 +
 drivers/net/ethernet/meta/mpnic/mpnic_rpc.c     |  2 +-
 drivers/net/ethernet/meta/mpnic/mpnic_rpc.h     |  1 +
 6 files changed, 89 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/meta/mpnic/Makefile b/drivers/net/ethernet/meta/mpnic/Makefile
index 1910df806d77..d31969343d57 100644
--- a/drivers/net/ethernet/meta/mpnic/Makefile
+++ b/drivers/net/ethernet/meta/mpnic/Makefile
@@ -8,6 +8,7 @@
 obj-$(CONFIG_MPNIC) += mpnic.o
 
 mpnic-y := \
+	mpnic_ethtool.o \
 	mpnic_init.o \
 	mpnic_irq.o \
 	mpnic_netdev.o \
diff --git a/drivers/net/ethernet/meta/mpnic/mpnic_ethtool.c b/drivers/net/ethernet/meta/mpnic/mpnic_ethtool.c
new file mode 100644
index 000000000000..a299dd785f12
--- /dev/null
+++ b/drivers/net/ethernet/meta/mpnic/mpnic_ethtool.c
@@ -0,0 +1,83 @@
+// SPDX-License-Identifier: GPL-2.0
+/* Copyright (c) Meta Platforms, Inc. and affiliates. */
+
+#include <linux/ethtool.h>
+#include <linux/netdevice.h>
+
+#include "mpnic.h"
+#include "mpnic_netdev.h"
+
+static u32 mpnic_get_rx_ring_count(struct net_device *netdev)
+{
+	struct mpnic_net *mpn = netdev_priv(netdev);
+
+	return mpn->num_rx_queues;
+}
+
+static u32 mpnic_get_rxfh_key_size(struct net_device *netdev)
+{
+	return MPNIC_RSS_KEY_BYTES;
+}
+
+static u32 mpnic_get_rxfh_indir_size(struct net_device *netdev)
+{
+	struct mpnic_net *mpn = netdev_priv(netdev);
+
+	return mpnic_rss_indir_size(mpn->num_rx_queues);
+}
+
+static int mpnic_get_rxfh(struct net_device *netdev,
+			  struct ethtool_rxfh_param *rxfh)
+{
+	struct mpnic_net *mpn = netdev_priv(netdev);
+	u32 size = mpnic_rss_indir_size(mpn->num_rx_queues);
+
+	rxfh->hfunc = ETH_RSS_HASH_TOP;
+
+	if (rxfh->key)
+		memcpy(rxfh->key, mpn->rss_key, sizeof(mpn->rss_key));
+	if (rxfh->indir) {
+		for (int i = 0; i < size; i++)
+			rxfh->indir[i] = mpn->rss_indir[i];
+	}
+
+	return 0;
+}
+
+static int mpnic_set_rxfh(struct net_device *netdev,
+			  struct ethtool_rxfh_param *rxfh,
+			  struct netlink_ext_ack *extack)
+{
+	struct mpnic_net *mpn = netdev_priv(netdev);
+
+	if (rxfh->hfunc != ETH_RSS_HASH_NO_CHANGE &&
+	    rxfh->hfunc != ETH_RSS_HASH_TOP) {
+		NL_SET_ERR_MSG_MOD(extack, "Only Toeplitz hash is supported");
+		return -EOPNOTSUPP;
+	}
+
+	if (rxfh->key)
+		memcpy(mpn->rss_key, rxfh->key, sizeof(mpn->rss_key));
+	if (rxfh->indir) {
+		for (int i = 0; i < rxfh->indir_size; i++)
+			mpn->rss_indir[i] = rxfh->indir[i];
+	}
+
+	if (netif_running(netdev))
+		mpnic_rss_write(mpn);
+
+	return 0;
+}
+
+static const struct ethtool_ops mpnic_ethtool_ops = {
+	.get_rx_ring_count	= mpnic_get_rx_ring_count,
+	.get_rxfh_key_size	= mpnic_get_rxfh_key_size,
+	.get_rxfh_indir_size	= mpnic_get_rxfh_indir_size,
+	.get_rxfh		= mpnic_get_rxfh,
+	.set_rxfh		= mpnic_set_rxfh,
+};
+
+void mpnic_set_ethtool_ops(struct net_device *dev)
+{
+	dev->ethtool_ops = &mpnic_ethtool_ops;
+}
diff --git a/drivers/net/ethernet/meta/mpnic/mpnic_netdev.c b/drivers/net/ethernet/meta/mpnic/mpnic_netdev.c
index 634d8c8006e1..28147870d3c5 100644
--- a/drivers/net/ethernet/meta/mpnic/mpnic_netdev.c
+++ b/drivers/net/ethernet/meta/mpnic/mpnic_netdev.c
@@ -417,6 +417,7 @@ struct net_device *mpnic_netdev_alloc(struct mpnic_dev *mpd)
 	mpd->netdev = netdev;
 
 	netdev->netdev_ops = &mpnic_netdev_ops;
+	mpnic_set_ethtool_ops(netdev);
 	netdev->stat_ops = &mpnic_stat_ops;
 	netdev->request_ops_lock = true;
 	netdev->priv_flags |= IFF_UNICAST_FLT;
diff --git a/drivers/net/ethernet/meta/mpnic/mpnic_netdev.h b/drivers/net/ethernet/meta/mpnic/mpnic_netdev.h
index cbc397dabfc1..26eb06c5dd15 100644
--- a/drivers/net/ethernet/meta/mpnic/mpnic_netdev.h
+++ b/drivers/net/ethernet/meta/mpnic/mpnic_netdev.h
@@ -74,4 +74,6 @@ struct net_device *mpnic_netdev_alloc(struct mpnic_dev *mpd);
 void mpnic_netdev_free(struct mpnic_dev *mpd);
 int mpnic_netdev_register(struct net_device *netdev);
 
+void mpnic_set_ethtool_ops(struct net_device *dev);
+
 #endif /* _MPNIC_NETDEV_H_ */
diff --git a/drivers/net/ethernet/meta/mpnic/mpnic_rpc.c b/drivers/net/ethernet/meta/mpnic/mpnic_rpc.c
index ddc8b4f7c3a6..97e9ec8cf55d 100644
--- a/drivers/net/ethernet/meta/mpnic/mpnic_rpc.c
+++ b/drivers/net/ethernet/meta/mpnic/mpnic_rpc.c
@@ -132,7 +132,7 @@ void mpnic_write_macda(struct mpnic_dev *mpd)
 	}
 }
 
-static u32 mpnic_rss_indir_size(unsigned int num_rx_queues)
+u32 mpnic_rss_indir_size(unsigned int num_rx_queues)
 {
 	return max(MPNIC_RSS_TBL_MIN, roundup_pow_of_two(4 * num_rx_queues));
 }
diff --git a/drivers/net/ethernet/meta/mpnic/mpnic_rpc.h b/drivers/net/ethernet/meta/mpnic/mpnic_rpc.h
index ab3de1139aec..0b051e4abc75 100644
--- a/drivers/net/ethernet/meta/mpnic/mpnic_rpc.h
+++ b/drivers/net/ethernet/meta/mpnic/mpnic_rpc.h
@@ -60,6 +60,7 @@ void mpnic_promisc_sync(struct mpnic_dev *mpd, bool uc_promisc,
 			bool mc_promisc);
 void mpnic_write_macda(struct mpnic_dev *mpd);
 
+u32 mpnic_rss_indir_size(unsigned int num_rx_queues);
 void mpnic_rss_init(struct mpnic_net *mpn);
 void mpnic_rss_write(struct mpnic_net *mpn);
 

-- 
2.52.1

