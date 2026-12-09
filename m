Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796849014;
	b=Oswx9lePrtX4mh4kZxQn6kJ1GLQOsuWQhgOwZY+AKztfegq+dFOoUj1vxs1d6uT2Q198
	 MJPdBimEZR8E8OOO+AkZih0SX7ugtx2IAFPOsgWJLFTdiYX0SjNt6VBajmXtWrD+mbC4v
	 3gm2FA6UJcFizWPPd0W5LOg6QD5uhpOU4q6wRbJ3UOB4tHXAr99ynFFSzkO0WCfAEEDoX
	 3KpFOLuJB8e3OZWVl23+EMDQWS9KINYLr90F9E6cWSTXf5QfDOamW4Pxt8QJhkL3yN/SR
	 KaFRi5kQD5KXj1Surqqo8rHjp2oHfRXm/OTvE2bSDylNRprzZxJiLvFhOQQTLPLREGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796849014;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=3PMyPRRHz3N+OVrwDKOXCl5jLd9RtZnBUoj7WIeRCdQ=;
	b=GLoBD0IY0NSAmgz15J5uqdZAD4l3IYuiAjOVflZ2H/TrUa5vD4b/RnMnMOvFLYIuqaUT
	 g49h4BZD2Xtpb8COfWVLE4iTTgNkQeHp6lMlZaE/cUqv0HieCVsI/OZCvVxz0xxsrbrOk
	 yzBc2ihGp4IQxxy5W/n1BrtpKF7zN5l7me5X9nJUCnYMrjyUBzxcwl8fjhTmGBwqhckmT
	 WpgqVkxlEEehK7ZviwCZ9RzP/TMQJBTqB1WLR5fvzpjx329sBW9jgMYk5ZyxnpTChkp3+
	 vyHQMgQtoDMkSVX9eeMqeYZotsP8AUhxI/tC2Elh0E5g4HmzTv/NqsdYj6srAw61Mdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eFHEeCvN;
	arc=none smtp.remote-ip=209.85.128.181
Received: from mail-yw1-f181.google.com (mail-yw1-f181.google.com [209.85.128.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01E16606A69C
	for <bpf@vger.kernel.org>; Wed,  9 Dec 2026 20:43:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 01E16606A69C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eFHEeCvN
Received: by mail-yw1-f181.google.com with SMTP id 00721157ae682-8b0d126f631so13147667b3.2
        for <bpf@vger.kernel.org>; Wed, 09 Dec 2026 12:43:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796849013; x=1797453813; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3PMyPRRHz3N+OVrwDKOXCl5jLd9RtZnBUoj7WIeRCdQ=;
        b=eFHEeCvNyrt7tzZBDX4GWcW2+JCHv+3J2hKO7srz5ZE1uiiL4+mdbHk+jLdjqvueVu
         bxEK8SWEz8PyalOnm18FXwYyp9cpRBaaz2nA6Gzf36FN2OIIxrDQRuMj6zwAqzCroamr
         +MNjLl+FHHbf6CL0yxrVpB/+o4moi4koPcW1luyK6fK1YR0tpXnhQ8snIAYRTaZisgwP
         12ZEiyxhNb5cJoLhhSfFuNK6cYCMH1AkBw/kepOHedWkKVymzfppsN/VknC6/963W3tW
         4eKJBV7BvkVFxaQl1EQIc+whPjlQxfQYuNSuC5acGchRrdmUxS525SWo5if5a5a/WWFQ
         mzSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796849013; x=1797453813;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3PMyPRRHz3N+OVrwDKOXCl5jLd9RtZnBUoj7WIeRCdQ=;
        b=APObWVoXu843y8WHiFIv64VJVOQfJ3oPqMbHmG1PAvOVwB3YFXfcdyWUeVLvvDj0IH
         NoN0j1K9TDQxE13h36dxXRPGfSOUaPwixaqHGTrSEJw1t7H/XYA6BrkaZbAY+aSRXEeJ
         sOV1kcpcnm0VQT8nH2c/KIO0/5pLGkpz+reiCsJQYliphp7tVnxEUcLw2U33srtCZLF5
         0KfTOy06Xj+dOzl2frkGMJL1oqoY2j3chGi+4nB0f7S6tpcxpvJviNUJabSpMMYRszUZ
         u9jxRsSwx6alfFAdpv2CbK8DOhQSgtIi9wqQ+BsQ9f9pOLcKAy9TrtfKiDjHQhoujr//
         PEjw==
X-Forwarded-Encrypted: i=1; AL+hErFqWIU6PFzbfAPl/8SSZrf/ZdpOgAtYVK4bMhSUj8cDsukG29yQQcxVgQqZmUyiFN2VIjo=@vger.kernel.org
X-Gm-Message-State: APuU4Z+RmZnLnl8mTjVoekImMOEBCpWWCxBNj4xmQ/If/kf/6FmY0hNu
	oOhodAfumnkF555o2eWMkpscJNUhaSao8mU/czkISufw/lGnF0YdYOkUMhxX2ddq
X-Gm-Gg: AZFdTZcAGiI3UNqrfT25bVct5tEnd3xh1vQOpeO2H6WODMGXeHvZl86YwN5eNCBSsV2
	i6AVyrdiKKxO1yNyaTKFvnI32oeqtcJ2xVOjeDhldBb4vOaU6SxjJkaYwYjxjz8kE6CNE58CoWZ
	jHNWGyhty/spcVHDrD1KdoavVvi1k/DEevddmS7l2MUr8WOwpNRS+hyIwv5MCEweU0e1C8wdM8k
	7dPQt7p6QEviSZtVgTav0aBSp/qQGrEKK0IzYtEnCe1V7a1H35b4eKOxt4Z3fvbKWYfxB8Gb6n0
	L/AR806eiFWeE50P8bc/peWX9Pm9GkZIOVDaGzdyT9W2F74yiAJm/nJ7ZbalyR6kNDDE2940lWD
	h//agbtIFw8IIhMjZq4GY+XGBw04YDLiAb4upd6bRQZoXrbkM9mpPasx2we70l+rZGLIQ5eq/LO
	26Tnp1PWdOFcF4qt9JjYB1oQAuBZw60pBcH8/p/IN3Ph+nq6HmOCYCT3jRoys3lbbo7XVnnGfM1
	asPVre+gsa7MdmS7CNiASArMpjiNCVWQdF/g3fQ27J0AvrolIl6KWEdRuOsyEKpvCQYgHTjQZss
	piW/B/1WqxqdN7SZBnXTXPWRSg==
X-Received: by 2002:a05:690c:60c5:b0:8b5:6873:52c2 with SMTP id 00721157ae682-8b735789ca7mr22860247b3.0.1796849012866;
        Wed, 09 Dec 2026 12:43:32 -0800 (PST)
Received: from localhost ([2a03:2880:30ff:3::])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b7366ea58asm14941617b3.37.2026.12.09.12.43.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 12:43:32 -0800 (PST)
From: Daniel Zahka <daniel.zahka@gmail.com>
Date: Wed, 09 Dec 2026 12:43:20 -0800
Subject: [PATCH net-next 3/4] eth: mpnic: support configuring the RSS key
 and indirection table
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
Message-Id: <20261209-mpnic-rss-v1-3-76f5baa71327@gmail.com>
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
index 8f47188eff89..40b071ccb259 100644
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

