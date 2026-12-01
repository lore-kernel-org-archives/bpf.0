Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=173.37.86.73
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796087772;
	b=f1HHFZ/Knz1rf+53oA4M9qEZVLFO27mmoXtccZx0+UWMi4vfk7FUGKFmRy6qCnCStNdN
	 C35kXeF+OoQDaG72n1XgaSdc5gHvzgXK1GgPaUqkZhn0eHcmJGMbmkl3sy4UpiFMzXSfc
	 DvAU85sspK2fPR6z1U3HpcdBxJRb92LDyzIbAzdKukupyXtBXVm+kRElwZASGrECh3II+
	 JTC80RPjwS6sWoW2BxTDgKgPX1jCVF5MFO0LIC5T54MoEoYZyWAskeSgV2p+cQ9H681+K
	 +vrrNwwYQN8BY8uMt6/ISVVJnsfTgKuDmYDsdiNP8mqAne/dVX/1oI1cXowf9KEF2TQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796087772;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IPAS-Result:IronPort-Data:IronPort-HdrOrdr:X-Talos-CUID:
	 X-Talos-MUID:X-IronPort-Anti-Spam-Filtered:X-IronPort-AV:Received:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Outbound-Client-TLS:X-Outbound-SMTP-Client:
	 X-Outbound-Node;
	bh=2qGqdr/wE+p4xyKE610bZhinbRDKX0Wom0WFoAtntEQ=;
	b=nuoNDvq1+4b5UROPYMogpxkcn7dREPH2DATXPDZBcS+IElT3kuwxvz0bbWZKuK4RF7AG
	 dMOarg4lgFa21KzZINN3z9AMfRTy88T7GXtxU/FBOgW+mzTL+QkAOarlr1rIqJ5nFd/Dn
	 cSV7bM6NNXzoz/2gOUGeiAz7WwP/jrGQfdr6IrjoATX3de2Tfq3S+vd+f2DiEzLVJq8w1
	 u8XAIOOMgz6nLkN+Lf+WXGGvSDCOkHIIrPIg2YnhqcuOTBL7orqgWdU871NLQVswdtMKj
	 ORLtmrY/UG+jHaBW7QY+e/IOndryWlWlKTzlaDgub3ffH8u03XTbsZ3UgQB48nPRKqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cisco.com;
	spf=pass smtp.mailfrom=cisco.com;
	dkim=pass header.d=cisco.com header.i=@cisco.com header.a=rsa-sha256 header.s=iport01 header.b=cdsjgruj;
	arc=none smtp.remote-ip=173.37.86.73
Received: from rcdn-iport-2.cisco.com (rcdn-iport-2.cisco.com [173.37.86.73])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DCAD606A6B1;
	Tue,  1 Dec 2026 01:16:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3DCAD606A6B1
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=cisco.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cisco.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cisco.com header.i=@cisco.com header.a=rsa-sha256 header.s=iport01 header.b=cdsjgruj
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=cisco.com; i=@cisco.com; l=3049; q=dns/txt;
  s=iport01; t=1796087772; x=1797297372;
  h=from:date:subject:mime-version:content-transfer-encoding:
   message-id:references:in-reply-to:to:cc;
  bh=2qGqdr/wE+p4xyKE610bZhinbRDKX0Wom0WFoAtntEQ=;
  b=cdsjgrujvTMo50mFbLMpiyZjfbXFOXLKTH6pbydZTCIi+HOtqD3J0/EI
   WvbQdpSJupn3IOL7EZNitmJbH4YA6rujJYPlJkpLL8rPT+gCaiCVgrbVe
   CPb8xDWn3FSeXEW89dIDZ7PvVubyZwHlS+5tCSzqVtw/4Aa6CBWadloi6
   6eBNfTyxTlj0Y9tABwDwuLf1QYYueGT3HsP0+QmItu83kh6mlxR59OsXW
   EVv4znd6LTncDz/iWpKbcOHaJibm9VcSX8k3BQUHfWMzGUE3rsVhhftUW
   kZHZBAKtMiHSO0vQruNXbYAqo3lyUeQoKxRD9HaK6nHNHiB79pbTYyxok
   w==;
X-CSE-ConnectionGUID: nbgwmiV5QPa7JA7jAm4v0A==
X-CSE-MsgGUID: mhXdr+xURLuiYMEEnp8WQw==
X-IPAS-Result: =?us-ascii?q?A0BFAgC6Hg5r/5D/Ja1aglmCV4FVQ0mEV49ToE0UgWoPA?=
 =?us-ascii?q?QEBD1EEAQGFBQKOIwImNAkOAQIEAwIDAQEBAQEBAQEBAQEBCgEBBQEBAQIBB?=
 =?us-ascii?q?wWBDhOGXJATAgEDIwRSECUCJgICRhAZgwKCdQO6HHp/M4EBhH7ZS4FoAQsUA?=
 =?us-ascii?q?YEKLoV0gm4BgXGECYR+JxuBSUSBFYNqhAaEGYJqBIMcEpAviHcJP4ECHANZL?=
 =?us-ascii?q?AFVEw0KCwcFY4EFAzUSKhVuMh2BIzsXL1gbBgWBHIEHBBOBEoEDW4ErJl0BI?=
 =?us-ascii?q?YEGgXYCglGCAAIBRkEOB0VTCSVDEkckIggSCQETGiwKgRo1PAkmPxUMZwgDG?=
 =?us-ascii?q?gVAAh8IAg0McjkQMBwkLwUXJjwbB4EMJx0bFw4CKAYVIQtuGA1IESw3FRkEP?=
 =?us-ascii?q?QFuB5Q0glhGgQ4BmToBSY1da6ERhCuBaKAQATKXapMJmQipRoFoPIFZMxoIG?=
 =?us-ascii?q?xWDIlMZD44uFtI7JjI9AQEHAgcOAwuBaJF+AQE?=
IronPort-Data: A9a23:THITj6n9hoB74svqRTtO2mHo5gy+JkRdPkR7XQ2eYbSJt1+Wr1Gzt
 xJKD2iAa/+CMzfwfopzYY6yoUNSv8XcnIVqTwRk+S02FVtH+JHPbTi7wugcHM8zwunrFh8PA
 xA2M4GYRCwMZiaC4Errav6x9yQUOZigHtLUEPTDNj16WThqQSIgjQMLs+Mii+aEu/Dha++2k
 Y20+ZK31GONgWYubDtNsPrb8nuDgdyr0N8mlg1mDRx0lAe2e0k9VPo3Oay3Jn3kdYhYdsbSb
 /rD1ryw4lTC9B4rDN6/+p6jGqHdauePVeQmoiM+t5mK2nCulARrukoIHKZ0hXNsttm8t4sZJ
 OOhGnCHYVxB0qXkwIzxWvTDes10FfUuFLTveRBTvSEPpqHLWyOE/hlgMK05FYsS9flyAF8Tz
 MQRdxIkMRKqgr6omJvuH4GAhux7RCXqFJkUtnclyXTSCuwrBMicBa7L/tRfmjw3g6iiH96HO
 JFfMmUpNkmdJUQTZj/7C7pm9AusrmL2bzxDqFGVjaE2+GPUigd21dABNfKIIYPTFZoPxx3wS
 mTu+mTJDgtZJOGl7SeEw1eBq+nXzRzCR9dHfFG/3rsw6LGJ/UQfAQMbUHO3qOe0j0q5Vc4ZL
 UEIkgI1oaYa+kuuT9L9UgP+pXPslhwbW9wWHeQh9AiHx6zYywmcD2kACDVGbbQOscY9RDEok
 FGIndrtBjtwq76UYXOb6rqQ6zi1PEA9KGYNYzIfCwgM+d34u4Y1phPJUttnVqWyi7XdFTj2w
 j2OhCk5iLgal8QMx+O98Eyvqzu3urDKQxQz6wGRWXiqhit0aJOgbp6l9XDY4OxGIYLfSUOO1
 FAEktedxOMDF5eAkGqKWuplNLGu/fOeGD7Rm1hiG98m7TvF032+d4l44zxkIkptdMEedlfBe
 0/OsAN555JJOnauK6htbOqZAsIm16X/VtLoSvzZcPJKf553MgSHlAl2bESd2WHFikUgkagjf
 5ycdK6EB24UIbpowSDwROoH17IvgCckygv7QZH90gTi0reEYnORYakKPUHIbe0j6q6A5gLP/
 L53M8qM1gUaU/bzZifL/JUPBU4FIGJ9Bp3srcFTMOmZLWJOHmw9B/LP6a0udpYjnKlPkOrMu
 HanVSdlJEHXn3bLL0COL3tkcr6qBck5pnMgNitqNlGts5Q+XbuSAG4kX8NfVdEaGCZLl5aYk
 9Ftlx28P8ly
IronPort-HdrOrdr: A9a23:BvseGqujIJMO2sS8FIAL4Akp7skDUNV00zEX/kB9WHVpmwKj5q
 STdZMgtCMc6Qx+ZJhOo7290cW7K080sKQFg7X5Xo3MYOCZgguVxehZhOOI/9SjIVycygc378
 tdmsZFebjN5CBB/KHHyTj9Nco8y9+a963tr+Lfw3BxCTxOUchbnmFE4sLxKDwPeOGAbqBJba
 ah2g==
X-Talos-CUID: 9a23:pfKmE2/fReBzqWlgaQGVv0geFd8gc0OA9U/ZfG2RVmRATeGLEXbFrQ==
X-Talos-MUID: 9a23:SuX46Ak4zPt51yZfxsTmdnpnNPdk+ee+NXopjJQ3nuSpMzQgBA6C2WE=
X-IronPort-Anti-Spam-Filtered: true
X-IronPort-AV: E=Sophos;i="6.27,243,1787011200"; 
   d="scan'208";a="537187213"
Received: from rcdn-l-core-07.cisco.com ([173.37.255.144])
  by rcdn-iport-2.cisco.com with ESMTP/TLS/TLS_AES_256_GCM_SHA384; 01 Dec 2026 01:16:10 +0000
Received: from [127.0.0.1] (unknown [10.25.129.52])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by rcdn-l-core-07.cisco.com (Postfix) with ESMTPS id CDAA818000228;
	Tue,  1 Dec 2026 01:16:08 +0000 (GMT)
From: Satish Kharat <satishkh@cisco.com>
Date: Mon, 30 Nov 2026 17:15:30 -0800
Subject: [PATCH RFC net-next 06/12] net: enic: reserve XDP head and
 tailroom in RX pages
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
Message-Id: <20261130-enic-xdp-rfc-p1-20261130-v1-6-3be5458c9118@cisco.com>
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

Reserve XDP_PACKET_HEADROOM and skb_shared_info tailroom when an RQ is
marked for native XDP. Derive descriptor DMA from the adjusted offset.
The flag is set by the later attach patch; ordinary RX keeps its
existing buffer geometry.

Signed-off-by: Satish Kharat <satishkh@cisco.com>
---
 drivers/net/ethernet/cisco/enic/enic.h     |  1 +
 drivers/net/ethernet/cisco/enic/enic_rq.c  | 11 ++++++++---
 drivers/net/ethernet/cisco/enic/enic_xdp.h | 13 +++++++++++++
 3 files changed, 22 insertions(+), 3 deletions(-)

diff --git a/drivers/net/ethernet/cisco/enic/enic.h b/drivers/net/ethernet/cisco/enic/enic.h
index 02fc3880a22b..eff80481c4ac 100644
--- a/drivers/net/ethernet/cisco/enic/enic.h
+++ b/drivers/net/ethernet/cisco/enic/enic.h
@@ -244,6 +244,7 @@ struct enic_rq {
 	struct vnic_rq vrq;
 	struct enic_rq_stats stats;
 	struct page_pool *pool;
+	bool xdp_enabled;
 } ____cacheline_aligned;
 
 enum enic_vf_type {
diff --git a/drivers/net/ethernet/cisco/enic/enic_rq.c b/drivers/net/ethernet/cisco/enic/enic_rq.c
index ccbf5c9a21d0..82ef15296a10 100644
--- a/drivers/net/ethernet/cisco/enic/enic_rq.c
+++ b/drivers/net/ethernet/cisco/enic/enic_rq.c
@@ -7,6 +7,7 @@
 #include "enic.h"
 #include "enic_res.h"
 #include "enic_rq.h"
+#include "enic_xdp.h"
 #include "vnic_rq.h"
 #include "cq_enet_desc.h"
 
@@ -273,13 +274,17 @@ int enic_rq_alloc_buf(struct vnic_rq *rq)
 	struct net_device *netdev = enic->netdev;
 	struct enic_rq *erq = &enic->rq[rq->index];
 	struct enic_rq_stats *rqstats = &erq->stats;
+	unsigned int headroom = erq->xdp_enabled ? ENIC_XDP_HEADROOM : 0;
 	unsigned int offset = 0;
 	unsigned int len = netdev->mtu + VLAN_ETH_HLEN;
 	unsigned int os_buf_index = 0;
 	dma_addr_t dma_addr;
 	struct vnic_rq_buf *buf = rq->to_use;
 	struct page *page;
-	unsigned int truesize = len;
+	unsigned int truesize = len + headroom;
+
+	if (erq->xdp_enabled)
+		truesize += ENIC_XDP_TAILROOM;
 
 	if (buf->os_buf) {
 		enic_queue_rq_desc(rq, buf->os_buf, os_buf_index, buf->dma_addr,
@@ -293,9 +298,9 @@ int enic_rq_alloc_buf(struct vnic_rq *rq)
 		rqstats->pp_alloc_fail++;
 		return -ENOMEM;
 	}
-	buf->offset = offset;
+	buf->offset = offset + headroom;
 	buf->truesize = truesize;
-	dma_addr = page_pool_get_dma_addr(page) + offset;
+	dma_addr = page_pool_get_dma_addr(page) + buf->offset;
 	enic_queue_rq_desc(rq, (void *)page, os_buf_index, dma_addr, len);
 
 	return 0;
diff --git a/drivers/net/ethernet/cisco/enic/enic_xdp.h b/drivers/net/ethernet/cisco/enic/enic_xdp.h
new file mode 100644
index 000000000000..87ae61c4974d
--- /dev/null
+++ b/drivers/net/ethernet/cisco/enic/enic_xdp.h
@@ -0,0 +1,13 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+/* Copyright 2026 Cisco Systems, Inc.  All rights reserved. */
+
+#ifndef _ENIC_XDP_H_
+#define _ENIC_XDP_H_
+
+#include <linux/skbuff.h>
+#include <net/xdp.h>
+
+#define ENIC_XDP_HEADROOM	XDP_PACKET_HEADROOM
+#define ENIC_XDP_TAILROOM	SKB_DATA_ALIGN(sizeof(struct skb_shared_info))
+
+#endif /* _ENIC_XDP_H_ */

-- 
2.43.0

