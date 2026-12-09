Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796849016;
	b=urW+xePeQEO0U0luH28GGX62sf0n55F/zs/4LjQMHgXZTSoyIUgB+1d5/KrLrQE2c5LX
	 kRP08bHVXGEPFh+uLAEHzC9hx7lX7URFtWyPRTQacIUPL9r1BRRRbk2l+Xrd9DDRrLJw5
	 5mSf71w3XxA2hOwSz0KDVX795w2eHIxZPJszaBMMHGiEjwvf0My/Ct7SjRJGHX8BK2j6q
	 FzbeZVwrfEF2RZaEWvpUC4jO39Dpw1uGJQYicS+/y/v5bSI1ApSOw1tA8vDX/tm4d8KRR
	 UHtHudozTYquWa31pDPbYMSjZoJeFAnV8AFu9v7sDiaIDU2qz2M1x6BuU/3FWOzuVMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796849016;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=vqYO50q/lIHBrZPnbwopnOIJwUq0HA5DlwvW/A2LXDw=;
	b=BzkNUrakqCxx4reDBi+RylCzu0jxtEW3I4bvBfO2iti9psrZabkUWSJphzVW6tUVKZ93
	 ITW0FRZ4FHmRe8C1sokVeNvyMGrYU6RSPCPW+kUfaelb9uicR6Am/43fzivEyCuAUmd8X
	 u0BYfY57gJB7K0Ce64vddsLZlCise8MVnWh7vVKLipvjVlrjpJXAT79xMxF+Cds1GP7mY
	 kkgVoGyG3ZuOxVjMEkTJXp1oDJgQBkgsu1F7yEHKl4xsP92ZmiN9y2YyZ6DXHBMu0FaJ4
	 ohhP4y32X87epu3x7bd++79FMwGitzwjjHyEQqxRiBME+v8Y/0tskObQcLTQegEoAhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Yk3zhtyf;
	arc=none smtp.remote-ip=209.85.128.179
Received: from mail-yw1-f179.google.com (mail-yw1-f179.google.com [209.85.128.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EAF79606A690
	for <bpf@vger.kernel.org>; Wed,  9 Dec 2026 20:43:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EAF79606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Yk3zhtyf
Received: by mail-yw1-f179.google.com with SMTP id 00721157ae682-8b4dd5cb4f6so10660537b3.2
        for <bpf@vger.kernel.org>; Wed, 09 Dec 2026 12:43:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796849015; x=1797453815; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vqYO50q/lIHBrZPnbwopnOIJwUq0HA5DlwvW/A2LXDw=;
        b=Yk3zhtyfVez3uOuG7lhkaNG8p4EYIRnKvh+vAe/y47z+m+1fi4A95VnYnPxqrJvnXi
         OStZwoANmwNk0gas6WW/GnIIOqUYz1mF96PSIiVtG0+O30gYa0WI4JIGHZHzTSA1WnjY
         1lpwUCusX/ZAN8CN2oA+VetBsX+qpxUdEUewAyBNYwa8AESxWqetL/zQ8CQupJxg6f8O
         2CAN+uKnlKz7vwzGuvvC/vA+A1D5YnxlA2ptD5O4gSSejCbayItbHypOLyKpEH6qvTTJ
         fgiZNND1ieHkKKq8Ro2tmX8AUYZGnYuS0H+/yrLqD/AI9CRsJ+HzBB2o+2sJciJsHXz8
         yb0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796849015; x=1797453815;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vqYO50q/lIHBrZPnbwopnOIJwUq0HA5DlwvW/A2LXDw=;
        b=RchHaYFHsD4JpDxWf7N3vE4MboeQ7FvX3vwSb23MQRGO8hue3Q11wkvuf5ac3QmmG8
         MZx0oqlLc31wQWmODxjXvHAFbqivi5GmS7GtDJt8hK55dDiTZfoBafQU7GYgNDkPuF2/
         a8xJYC3ZJDi8ICuVXwwIAU202elGVUORjeXhfZgXc28ADRLdJzEeVTf/MiL5njCnVEEE
         waf6KaX4FlxsV0VsXMa3SjT415KtKVlyHW8b+LId80E2pAosS8qxxFLGRcDFmKdI+NH5
         yO8b8X+bWfMZ/tVG/sDNkpWXYG/1zuzL6gk/xnVEWg/4SYBFIwQL4rK15VcqmqzE0O7i
         J4Ig==
X-Forwarded-Encrypted: i=1; AL+hErFB6AUrEOosSp6A9bk/ItQVfWRRJd/PfDW4HkxKelIgQSzTPxobXNeR+VWDz5bMMS3o2A0=@vger.kernel.org
X-Gm-Message-State: APuU4Z8Xwc3CdxRWHhG8kfkd+SSvUr0xRqVmy3l+BCtT7ESAJVI8C0Su
	YJkoa6Tye3ZC5Msiq4Bjb/COmihAW8GPIrgJELL29oU8fFzL9Hq/thSW
X-Gm-Gg: AZFdTZdWNtHfp0eG+GPm7AFJ0dxce30NHjGP4eytj22nvJ4P9jfdD/P6Vi0MhYuCew9
	ADWWsfXRdqp2L+bWAdlxQOL42nxKHPuCis2XbsS6xva1rmc87KqGPqDaRbe+fPaopWwsQ3Bviq6
	25gfqk4/n4v2AMKYlf/wxTmLFT+fzR5zHTltqTLDME7idYafmpPQarfptle9FEipwDpXXRVDmGN
	roZUod3moD3inqkr6G1lg92BV6ZT1vCIPZEBkAuBcWxAzrXZkWl6+Y3sBsZk2o0HBrn+ZJcHERJ
	bT7etSqcqK4R1pvrf+Sip0Mfu4gNhIb54y+5d9Ep5iu0IY17BiqDA1P5yLHCwOikaxaWUeqqLpY
	AO6w0dNXyAbso30MAEl8i3wydKhy1L06hukAX0q+6QJS7/AGQiwy9o2qzChDop8hQEI+aGfCIkj
	mmM2Gyc6w2bwpIjqqEPIBMqnGLxkd1brpX4bGZOeVn4umVoNQ7N1eJK99eD1KD+0neBpOsEtEXB
	fcFPw4YkMjQC48wxoprDyApEEt2CWMwO4J3MbMuOo1t63uZAavAkJwKJfwb0cV7ouN5IsAiH/iH
	RxoR2s+riICXS80/vgLxCc1FEg==
X-Received: by 2002:a05:690c:28b:b0:8b3:4122:f464 with SMTP id 00721157ae682-8b735ba75acmr21126037b3.55.1796849014969;
        Wed, 09 Dec 2026 12:43:34 -0800 (PST)
Received: from localhost ([2a03:2880:30ff:4::])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b7366d97efsm14974917b3.35.2026.12.09.12.43.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 12:43:34 -0800 (PST)
From: Daniel Zahka <daniel.zahka@gmail.com>
Date: Wed, 09 Dec 2026 12:43:21 -0800
Subject: [PATCH net-next 4/4] eth: mpnic: support configuring the RSS hash
 fields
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
Message-Id: <20261209-mpnic-rss-v1-4-76f5baa71327@gmail.com>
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

Let the user pick which header fields feed the RSS hash per flow type
with ethtool -N rx-flow-hash. TCP and UDP over IPv4 and IPv6 each have
their own field set; every other IP protocol shares the IPv4 or IPv6
set, and non-IP frames can only be hashed on the destination MAC.

The device has separate enables for the flow label of an outer and an
inner IPv6 header. Both are set when the user asks for the flow label,
meaning the lone flow label is used for IPv6 and two flow labels are
used for IPv6-in-IPv6.

Signed-off-by: Dimitri Daskalakis <daskald@meta.com>
Signed-off-by: Daniel Zahka <daniel.zahka@gmail.com>
---
 drivers/net/ethernet/meta/mpnic/mpnic_csr.h     |  2 +
 drivers/net/ethernet/meta/mpnic/mpnic_ethtool.c | 84 +++++++++++++++++++++++++
 drivers/net/ethernet/meta/mpnic/mpnic_rpc.c     |  2 +
 3 files changed, 88 insertions(+)

diff --git a/drivers/net/ethernet/meta/mpnic/mpnic_csr.h b/drivers/net/ethernet/meta/mpnic/mpnic_csr.h
index d7e874e07c46..0f6172cea1cf 100644
--- a/drivers/net/ethernet/meta/mpnic/mpnic_csr.h
+++ b/drivers/net/ethernet/meta/mpnic/mpnic_csr.h
@@ -384,6 +384,8 @@ enum {
 #define MPNIC_RSS_ENA_L4_SRC			CSR_BIT(2)
 #define MPNIC_RSS_ENA_L4_DST			CSR_BIT(3)
 #define MPNIC_RSS_ENA_L2_DA			CSR_BIT(4)
+#define MPNIC_RSS_ENA_IV6_FL_LBL		CSR_BIT(6)
+#define MPNIC_RSS_ENA_OV6_FL_LBL		CSR_BIT(7)
 #define MPNIC_ACT_STG_EN_PKT		0x7800c0		/* 0x1e00300 */
 #define MPNIC_ACT_STG_EN_RSS_FIELD_SEL		CSR_BIT(23)
 #define MPNIC_RPC_MEM_INIT_REQ		0x780440		/* 0x1e01100 */
diff --git a/drivers/net/ethernet/meta/mpnic/mpnic_ethtool.c b/drivers/net/ethernet/meta/mpnic/mpnic_ethtool.c
index a299dd785f12..a4ea32c8b492 100644
--- a/drivers/net/ethernet/meta/mpnic/mpnic_ethtool.c
+++ b/drivers/net/ethernet/meta/mpnic/mpnic_ethtool.c
@@ -69,12 +69,96 @@ static int mpnic_set_rxfh(struct net_device *netdev,
 	return 0;
 }
 
+static int mpnic_rss_hash_opt(u32 flow_type)
+{
+	switch (flow_type) {
+	case TCP_V4_FLOW:
+		return MPNIC_TCP4_HASH_OPT;
+	case TCP_V6_FLOW:
+		return MPNIC_TCP6_HASH_OPT;
+	case UDP_V4_FLOW:
+		return MPNIC_UDP4_HASH_OPT;
+	case UDP_V6_FLOW:
+		return MPNIC_UDP6_HASH_OPT;
+	case AH_V4_FLOW:
+	case ESP_V4_FLOW:
+	case AH_ESP_V4_FLOW:
+	case SCTP_V4_FLOW:
+	case IPV4_FLOW:
+		return MPNIC_IPV4_HASH_OPT;
+	case AH_V6_FLOW:
+	case ESP_V6_FLOW:
+	case AH_ESP_V6_FLOW:
+	case SCTP_V6_FLOW:
+	case IPV6_FLOW:
+		return MPNIC_IPV6_HASH_OPT;
+	case ETHER_FLOW:
+		return MPNIC_ETHER_HASH_OPT;
+	}
+
+	return -1;
+}
+
+static u32 mpnic_rss_hash_opt_fields(int opt)
+{
+	u32 fields = RXH_L2DA;
+
+	if (opt == MPNIC_ETHER_HASH_OPT)
+		return fields;
+
+	fields |= RXH_IP_SRC | RXH_IP_DST | RXH_IP6_FL;
+	if (opt >= MPNIC_TCP4_HASH_OPT)
+		fields |= RXH_L4_B_0_1 | RXH_L4_B_2_3;
+
+	return fields;
+}
+
+static int mpnic_get_rxfh_fields(struct net_device *netdev,
+				 struct ethtool_rxfh_fields *cmd)
+{
+	struct mpnic_net *mpn = netdev_priv(netdev);
+	int opt = mpnic_rss_hash_opt(cmd->flow_type);
+
+	if (opt < 0)
+		return -EOPNOTSUPP;
+
+	cmd->data = mpn->rss_flow_hash[opt];
+
+	return 0;
+}
+
+static int mpnic_set_rxfh_fields(struct net_device *netdev,
+				 const struct ethtool_rxfh_fields *cmd,
+				 struct netlink_ext_ack *extack)
+{
+	struct mpnic_net *mpn = netdev_priv(netdev);
+	int opt = mpnic_rss_hash_opt(cmd->flow_type);
+
+	if (opt < 0) {
+		NL_SET_ERR_MSG_MOD(extack, "Unsupported flow type");
+		return -EOPNOTSUPP;
+	}
+	if (!cmd->data || cmd->data & ~mpnic_rss_hash_opt_fields(opt)) {
+		NL_SET_ERR_MSG_MOD(extack, "Unsupported hash fields for flow type");
+		return -EINVAL;
+	}
+
+	mpn->rss_flow_hash[opt] = cmd->data;
+
+	if (netif_running(netdev))
+		mpnic_rss_write(mpn);
+
+	return 0;
+}
+
 static const struct ethtool_ops mpnic_ethtool_ops = {
 	.get_rx_ring_count	= mpnic_get_rx_ring_count,
 	.get_rxfh_key_size	= mpnic_get_rxfh_key_size,
 	.get_rxfh_indir_size	= mpnic_get_rxfh_indir_size,
 	.get_rxfh		= mpnic_get_rxfh,
 	.set_rxfh		= mpnic_set_rxfh,
+	.get_rxfh_fields	= mpnic_get_rxfh_fields,
+	.set_rxfh_fields	= mpnic_set_rxfh_fields,
 };
 
 void mpnic_set_ethtool_ops(struct net_device *dev)
diff --git a/drivers/net/ethernet/meta/mpnic/mpnic_rpc.c b/drivers/net/ethernet/meta/mpnic/mpnic_rpc.c
index 40b071ccb259..b28855077f89 100644
--- a/drivers/net/ethernet/meta/mpnic/mpnic_rpc.c
+++ b/drivers/net/ethernet/meta/mpnic/mpnic_rpc.c
@@ -172,6 +172,8 @@ static u64 mpnic_flow_hash_to_rss_en(u32 flow_hash)
 		en |= MPNIC_RSS_ENA_L4_SRC;
 	if (flow_hash & RXH_L4_B_2_3)
 		en |= MPNIC_RSS_ENA_L4_DST;
+	if (flow_hash & RXH_IP6_FL)
+		en |= MPNIC_RSS_ENA_IV6_FL_LBL | MPNIC_RSS_ENA_OV6_FL_LBL;
 
 	return en;
 }

-- 
2.52.1

