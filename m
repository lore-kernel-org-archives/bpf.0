Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=173.37.86.75
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796087771;
	b=yft8z0X1mnSyEnFlVRooWKFVGLuTGV5Dj1azBleqvLbsR/66P2BUpC9eyirDA4o8AwZv
	 NhcZ/2NKq24S0a2z/gLvbUI0uyIma3PrU8ejPhkNZE3gVPN0etR+mmSfYI3Z4R1zWnZ9Y
	 yDrc6aS+0zbJlVCjrR4QRKaibQLIS7NorLersTGpm34fezyQcZZ2jsvGJZu/0dR1IIdOy
	 tuPVYyczdV9WyCZjiC1rB/nkObGOvdZmnuxFWi36K1c6c5YU/OxU15+QSQACdqoZBUoHc
	 oa8a8znhFVPlTKUH4YTKb0fVGW8/xCY0KNh+WC4FTbQgz0qCeVI8fjbqA5qubIQd0/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796087771;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IPAS-Result:IronPort-Data:IronPort-HdrOrdr:X-Talos-CUID:
	 X-Talos-MUID:X-IronPort-Anti-Spam-Filtered:X-IronPort-AV:Received:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Outbound-Client-TLS:X-Outbound-SMTP-Client:
	 X-Outbound-Node;
	bh=BFTpRMkS+e3FsjNAWdDL9kcUaMeUUWzmX3gPjiy3BmU=;
	b=JZEhi729d+6N2OBeUYonGAXUrWgy5CMMMmKazEr+9+T5HjqQoJN1IL+1gqNw8Ogy0gc1
	 2PJwpfPkIZzVjD3xwzahMZFQs3B5StGQg4Ux0XkZ6JQlgJI7Ki58wjT2L9xiyp9966kPE
	 6UDgiE5f4IAAIsL8TYxCzLMJmA+xVI8EzCH5i4KuttcPSeYzwe0SzAQabMP7JlC0H7r0Y
	 KlLq/WEEZsdy7qd0gG2/4neo2JcOhhS829zS0t0RXFOoS6S7bRdMbP01rHPS42QUK06wh
	 vGGqcf0BtpBkRPV6e7XpKe6bzRPgRsZc48T0w3t+EgADHoAkhgM9bqd8esxnH88lKEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cisco.com;
	spf=pass smtp.mailfrom=cisco.com;
	dkim=pass header.d=cisco.com header.i=@cisco.com header.a=rsa-sha256 header.s=iport01 header.b=WU4p3rI7;
	arc=none smtp.remote-ip=173.37.86.75
Received: from rcdn-iport-4.cisco.com (rcdn-iport-4.cisco.com [173.37.86.75])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49D84606A33A;
	Tue,  1 Dec 2026 01:16:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49D84606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=cisco.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cisco.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cisco.com header.i=@cisco.com header.a=rsa-sha256 header.s=iport01 header.b=WU4p3rI7
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=cisco.com; i=@cisco.com; l=2463; q=dns/txt;
  s=iport01; t=1796087770; x=1797297370;
  h=from:date:subject:mime-version:content-transfer-encoding:
   message-id:references:in-reply-to:to:cc;
  bh=BFTpRMkS+e3FsjNAWdDL9kcUaMeUUWzmX3gPjiy3BmU=;
  b=WU4p3rI7Gp/VvkJCeq21vg3Vj5oM1WFjSjShnjXCT66UfflsRy0JLT/V
   leXCO6oCg4dpO1RAMGRyTBnlwtwpRXYDx/ND5mKMWikLRVBlWFsRDSXTM
   588fscj6upT/G6dS+N6CsCkpGCpaAvcgY8kU9t4ynR3WcBnup0otJ6sLH
   swezNbSdsYwRYnW+15oErvM6fiPCHpagqokqG/uJkpFabcN4g8tCV4Ysn
   u2FySXomC55PyyPocW3bMeLWfULNRTp+JVVXx1fdgQjygo5t56x3pxQMf
   2ZKkJHhJ9CqXx84JSEWGSp8lA79XSkQu5rpwdFLgcZizkjN/vHNaR+fAA
   A==;
X-CSE-ConnectionGUID: W7QFihgtSfCBhZPmP21M0g==
X-CSE-MsgGUID: e+0nOtc/TQGhJzpPkYKdbA==
X-IPAS-Result: =?us-ascii?q?A0BEAgC6Hg5r/5D/Ja1aglmCV4FVQ0mEV49ToE2Bfg8BA?=
 =?us-ascii?q?QEPUQQBAYUFAo4jAiY0CQ4BAgQDAgMBAQEBAQEBAQEBAQEKAQEFAQEBAgEHB?=
 =?us-ascii?q?YEOE4ZckBMCAQMjBFIQJQImAgJGEBmDAoJ1A7ocen8zgQGEftlLgWgBCxQBg?=
 =?us-ascii?q?QouhXSCbgGBcYQJhH4nG4FJRIR/hRCDD4JqBIMcEpkmCT+BAhwDWSwBVRMNC?=
 =?us-ascii?q?gsHBWOBBQM1EioVMjwyHYEjOxcvWBsGBYEcgQcEE4ESgQNbgSsmXQEhgQaBd?=
 =?us-ascii?q?gKCUYIAAgFGQQ4HRVMJJUMSRyQiCBIJARMaLAqBGjU8CSY/FQxnCAMaBUACH?=
 =?us-ascii?q?wgCDQxyORAwHCQvBRcmPBsHgQwnHRsXDgIoBhUhC24YDUgRLDcVGQQ9AW4Hl?=
 =?us-ascii?q?DSCWEaBD4ITHZcKAUmNXWuhEYQrgWigEAEyl2qTCZkIqUaBaDyBWTMaCBsVg?=
 =?us-ascii?q?yJTGQ+OLQEWHNIfJjI9AgcCBw4DC5NmAQE?=
IronPort-Data: A9a23:/F6iTqJZdlHMeHBDFE+R7pUlxSXFcZb7ZxGr2PjKsXjdYENS1WMDx
 zMaUGrQbvqLYmryKtwia4q0oxtQuZ7Qx9VmQAMd+CA2RRqmiyZq6fd1j6vUF3nPRiEWZBs/t
 63yUvGZcoZpCCea9k3wWlTYhSEU/bmSQbbhA/LzNCl0RAt1IA8skhsLd9QR2uaEuvDnRVnS0
 T/Oi5eHYgH8gmUsajh8B5+r8XuDgtyj4Fv0gXRmDRx7lAe2v2UYCpsZOZawIxPQKqFIHvS3T
 vr017qw+GXU5X8FUrtJRZ6iLyXm6paLVeS/oiI+t5qK23CulQRuukoPD8fwXG8M49m/c3+d/
 /0W3XC4YV9B0qQhA43xWTEAe811FfUuFLMqvRFTvOTLp3AqfUcAzN1RU3gYPI0X5t15KktOx
 8QdEGpUS0iM0rfeLLKTEoGAh+w5J8XteYdasXZ6wHSBUrAtQIvIROPB4towMDUY358VW62BI
 ZBENHw2MEiojx5nYj/7DLollfupnXn8cxVTqUmeouw85G27IAlZjeW0bISOIYbbLSlTtkvb/
 mTh42++Pig1NP6N0QKGw1GgjMaayEsXX6pXTtVU7MVCjFSNy2k7BBQIWF6/pvelzEizR7p3M
 EAa0iQpqKk59EG1CNzwNzW6p36C+BAVQMZZGeA85CmCz6PV50CSAW1sZjtIY90rtok4RD4j0
 lyOgMjqBBRutqGYTTSW8bL8hTa7Ni4INikBbDUAVhAC5fHipp0+ilTESdMLOKK8iNz4HRnxx
 D+HpTI0gKVVi8MXv42y5kzvgD+2oJXNCAkv6W3/U2646wpraZKNZIGy71Xfq/FaI+6xTlCev
 1AHltKY4eRICouC/ASNR/8IB5mq6uyDPTmahkRgd7Ei6j6k032uZ4Zd5Hd5PkgBGt0EZDbpS
 EzeowVc4NlUJnTCRaZxb5i8FIcswLTsGMrNUu3SaJxFYvBZbAaN8SdvTVSd02DkjA4nlqRXE
 Z2Df+6yAnsAT6dq1jy7Q6Eay7BD7iQ/w37DAJP21RKq1ZKAa3OPD7QIKl2DaqY+9qzsiAHU9
 ctPcsiRxhFRTODlfgHJ/oMJa1MHN342AdbxscM/XuiOPgZrBkk/BPLLh7AsYYpom+JSjOigw
 52mclVTxFy6gTjMLh+HLyg8LrjuRp1463k8OETAIGqV5pTqWq73hI93Snf9VeNPGDBLpRKsc
 8Q4Rg==
IronPort-HdrOrdr: A9a23:1TetQaCaRY02p2PlHemK55DYdb4zR+YMi2TDGXoBLSC9Ffb4qy
 nOppomPHDP5Qr5NEtLpTnEAtjjfZq+z/FICPcqXYtKNTOO0ACVxcNZnOjfKlbbdxEWmNQtsJ
 uIC5IOb+HYPBxdkdvw5hW+HpILxdmK973tuMLlpk0dKz2Dr8pbnn9E4sHxKDwOeDV7
X-Talos-CUID: 9a23:p66iNWFDE/41eiL2qmJYq3c6G8AqbkbT513QEXe9MTwwbeWaHAo=
X-Talos-MUID: 9a23:a0IJFAp/NPBx4v5Mv+0ezzwhbMFP/6/pNHkikbcUo/GHBA98MR7I2Q==
X-IronPort-Anti-Spam-Filtered: true
X-IronPort-AV: E=Sophos;i="6.27,243,1787011200"; 
   d="scan'208";a="551463329"
Received: from rcdn-l-core-07.cisco.com ([173.37.255.144])
  by rcdn-iport-4.cisco.com with ESMTP/TLS/TLS_AES_256_GCM_SHA384; 01 Dec 2026 01:16:06 +0000
Received: from [127.0.0.1] (unknown [10.25.129.52])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by rcdn-l-core-07.cisco.com (Postfix) with ESMTPS id B5568180004B1;
	Tue,  1 Dec 2026 01:16:04 +0000 (GMT)
From: Satish Kharat <satishkh@cisco.com>
Date: Mon, 30 Nov 2026 17:15:27 -0800
Subject: [PATCH RFC net-next 03/12] net: enic: gate native XDP on mixed RQ
 descriptor capability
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
Message-Id: <20261130-enic-xdp-rfc-p1-20261130-v1-3-3be5458c9118@cisco.com>
References: <20261130-enic-xdp-rfc-p1-20261130-v1-0-3be5458c9118@cisco.com>
In-Reply-To: <20261130-enic-xdp-rfc-p1-20261130-v1-0-3be5458c9118@cisco.com>
To: netdev@vger.kernel.org
Cc: Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
 Jesper Dangaard Brouer <hawk@kernel.org>, 
 John Fastabend <john.fastabend@gmail.com>, 
 Stanislav Fomichev <sdf@fomichev.me>, 
 Magnus Karlsson <magnus.karlsson@intel.com>, 
 Maciej Fijalkowski <maciej.fijalkowski@intel.com>, 
 Simon Horman <horms@kernel.org>, Shuah Khan <shuah@kernel.org>, 
 bpf@vger.kernel.org, linux-kselftest@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Satish Kharat <satishkh@cisco.com>, 
 Hyong Youb Kim <hyonkim@cisco.com>
X-Mailer: b4 0.15.2
X-Outbound-Client-TLS: ANONYMOUS;unknown [10.25.129.52];TLSv1.3;TLS_AES_256_GCM_SHA384;256
X-Outbound-SMTP-Client: 10.25.129.52, [10.25.129.52]
X-Outbound-Node: rcdn-l-core-07.cisco.com

The VIC firmware advertises whether a vNIC supports mixed SOP and
non-SOP receive descriptors. Native XDP also requires a supported
physical-function vNIC. Centralize these checks so attach, AF_XDP pool
setup, and feature advertisement use the same gate.

Signed-off-by: Satish Kharat <satishkh@cisco.com>
---
 drivers/net/ethernet/cisco/enic/enic.h      | 1 +
 drivers/net/ethernet/cisco/enic/enic_main.c | 7 +++++++
 drivers/net/ethernet/cisco/enic/vnic_enet.h | 1 +
 3 files changed, 9 insertions(+)

diff --git a/drivers/net/ethernet/cisco/enic/enic.h b/drivers/net/ethernet/cisco/enic/enic.h
index a4f9f58c1adf..1dc2be74f1cd 100644
--- a/drivers/net/ethernet/cisco/enic/enic.h
+++ b/drivers/net/ethernet/cisco/enic/enic.h
@@ -475,6 +475,7 @@ int enic_sriov_enabled(struct enic *enic);
 int enic_is_valid_vf(struct enic *enic, int vf);
 int enic_is_dynamic(struct enic *enic);
 int enic_is_sriov_vf_v2(struct enic *enic);
+bool enic_xdp_supported(struct enic *enic);
 void enic_set_ethtool_ops(struct net_device *netdev);
 int __enic_set_rsskey(struct enic *enic);
 void enic_ext_cq(struct enic *enic);
diff --git a/drivers/net/ethernet/cisco/enic/enic_main.c b/drivers/net/ethernet/cisco/enic/enic_main.c
index f88ae4bd85be..430fd6b210e8 100644
--- a/drivers/net/ethernet/cisco/enic/enic_main.c
+++ b/drivers/net/ethernet/cisco/enic/enic_main.c
@@ -321,6 +321,13 @@ int enic_is_sriov_vf_v2(struct enic *enic)
 	return enic->pdev->device == PCI_DEVICE_ID_CISCO_VIC_ENET_VF_V2;
 }
 
+bool enic_xdp_supported(struct enic *enic)
+{
+	return ENIC_SETTING(enic, MIXED_RQ_DESC_TYPE) &&
+	       !enic_is_dynamic(enic) &&
+	       !enic_is_sriov_vf(enic);
+}
+
 int enic_is_valid_vf(struct enic *enic, int vf)
 {
 #ifdef CONFIG_PCI_IOV
diff --git a/drivers/net/ethernet/cisco/enic/vnic_enet.h b/drivers/net/ethernet/cisco/enic/vnic_enet.h
index 519d2969990b..895261c68dd0 100644
--- a/drivers/net/ethernet/cisco/enic/vnic_enet.h
+++ b/drivers/net/ethernet/cisco/enic/vnic_enet.h
@@ -43,6 +43,7 @@ struct vnic_enet_config {
 #define VENETF_RSSHASH_TCPIPV6_EX 0x400	/* Hash on TCP + IPv6 ext. fields */
 #define VENETF_LOOP		0x800	/* Loopback enabled */
 #define VENETF_VXLAN		0x10000	/* VxLAN offload */
+#define VENETF_MIXED_RQ_DESC_TYPE 0x2000000 /* SOP/non-SOP descs on RQ */
 
 #define VENET_INTR_TYPE_MIN	0	/* Timer specs min interrupt spacing */
 #define VENET_INTR_TYPE_IDLE	1	/* Timer specs idle time before irq */

-- 
2.43.0

