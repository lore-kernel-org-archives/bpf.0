Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=173.37.86.74
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796087776;
	b=5OeOL4VYF7Chy3NRaYnj1t7+HHuMG/5nQGdvK88HN1Wbetky34ksXr/TkJJ8n/PPtWTi
	 NvVKU/FJqo9/HMCRuhhVT7PmpqIV6F8v8w2YTqi0W7b4L9dJqkaxthe0Tzlrzn2wMpdfJ
	 j+3tZNnLr8jGJXLToaI/HSN6mXJgfwngVp2MG3t8AZgtsu7K4X5rU+AE375CasRbn1/om
	 llMRV7OGQDS4k9XrtscydhSPs70TTDPPgBge8qdwiRjhY6EC/N2D7UN4Mobh7CoxeGAKz
	 37yBRJWFiULEBFhOdxq4UUzV5TB4mDxsMeOQaycbM4ZvQcsIh8cDyh8F0XPPaU09Hjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796087776;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IPAS-Result:IronPort-Data:IronPort-HdrOrdr:X-Talos-CUID:
	 X-Talos-MUID:X-IronPort-Anti-Spam-Filtered:X-IronPort-AV:Received:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Outbound-Client-TLS:X-Outbound-SMTP-Client:
	 X-Outbound-Node;
	bh=wFHngoQ8QCTFRNGqO6Ul20vAk0wUCsgbhp2edMFuUJk=;
	b=qxjYzTzhfqOQ+eJmDY0xOjpj7B1OEvSoJ09QC6XDDx11XpCH8CyA3X2gim++I5/r7Szr
	 o56wDmG/mS5jQKo15DHAo0JoFOQUBYhu2WemNPcgFekyO+ZOeOFMcLxO/SOhZNIsXp3wY
	 8s/1u/ss3Ss2jg4jLQR5fgA/IHKRTZLcMS99redDRUhFxb/Ftc3KI93ihb1puWU3/T4JX
	 Ppe7ElJ+ibiX6l5nropj9Iu1Iz3pees8AXr9y6Y+txUMWMf31uGovnTqdew45WnTHaa6n
	 8YJJJKmiaYs0Cl3Bvo7b0L6FQmzRnzIiCpOL7zc7u1uLJj+1vUlp62pXChRmLX0EbXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cisco.com;
	spf=pass smtp.mailfrom=cisco.com;
	dkim=pass header.d=cisco.com header.i=@cisco.com header.a=rsa-sha256 header.s=iport01 header.b=OomcOLnW;
	arc=none smtp.remote-ip=173.37.86.74
Received: from rcdn-iport-3.cisco.com (rcdn-iport-3.cisco.com [173.37.86.74])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59F6A60A261B;
	Tue,  1 Dec 2026 01:16:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 59F6A60A261B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=cisco.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cisco.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cisco.com header.i=@cisco.com header.a=rsa-sha256 header.s=iport01 header.b=OomcOLnW
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=cisco.com; i=@cisco.com; l=4160; q=dns/txt;
  s=iport01; t=1796087775; x=1797297375;
  h=from:date:subject:mime-version:content-transfer-encoding:
   message-id:references:in-reply-to:to:cc;
  bh=wFHngoQ8QCTFRNGqO6Ul20vAk0wUCsgbhp2edMFuUJk=;
  b=OomcOLnWuCTbuhGqL6mk7yhmvYKyUm1PrpFEUSUgMFx7ZM4E8YGYiJvq
   Ocu3EcNoTieh3VRJUPJY33Z3tahPxB8NzdmpHKZyamAd1yGqZ2U+kwDMf
   KPcQTD4aappQFzJDHgXUEg3li+k8dWgLtNwqj4ZxgoHkHQuJ36OOtiRHc
   Sr/1H1vEJCJOjmMO05QP84MBLBRrUEW86UzCWwgr4zw2qln6foJdmBLkA
   5Vs3Xm2AijmKLHuvvkLxv2RKDwaATuFmABn8MmWry++IZEcIXfHyaT0cH
   wpDjMDtdPNhWWwJ3KwT5bdAGlg7gWeLi6nGoSjDg5PYZICpppIG+W/N5E
   Q==;
X-CSE-ConnectionGUID: nroUn7JgQbu7EUSgR+OdBQ==
X-CSE-MsgGUID: H6QmOFYGTtaSZHUD6rTGYg==
X-IPAS-Result: =?us-ascii?q?A0A1AwC6Hg5r/5D/Ja1aglmCV4FVQ0mEV49ToksPAQEBD?=
 =?us-ascii?q?1EEAQGFBQKOIwImNwYOAQIEAwIDAQEBAQEBAQEBAQEBCgEBBQEBAQIBBwWBD?=
 =?us-ascii?q?hOGXJATAgEDIwRSECUCJgICRhAZgwKCdQO6HHp/M4EBhH7ZS4FoAQsUAYEKL?=
 =?us-ascii?q?oV0gm4BgXGECYR+JxuBSUSBFYNqiB+CagSDHBKZJgk/gQIcA1ksAVUTDQoLB?=
 =?us-ascii?q?wVjgQUDNRIqFW4yHYEjOxcvWBsGBYEcgQcEE4ESgQNbgSsmXQEhgQaBdgKCU?=
 =?us-ascii?q?YIAAgFGQQ4HRVMJJUMSRyQiCBIJARMaLAqBGjU8CSY/FQxnCAMaBUACHwgCD?=
 =?us-ascii?q?QxyORAwHCQvBRcmPBsHgQwnHRsXDgIoBhUhC24YDUgRLDcVGQQ9AW4HlDSDH?=
 =?us-ascii?q?QEWeJYhgxoBSY1da6ERhCuBaKAQATKXapMJLphao3SFUoF+JoFZMxoIGxWDI?=
 =?us-ascii?q?lMZD44uFtI7JjI/BwIHDwKTcQEB?=
IronPort-Data: A9a23:Dp5P6aPKODBYMMjvrR2al8FynXyQoLVcMsEvi/4bfWQNrUpx1DRVn
 WQZDT/TaKmJZjD0Kd5+bI2y8k9S6JLSx4RmS3M5pCpnJ55oRWUpJjg4wmPYZX76whjrFRo/h
 ykmQoCeap1yFjmM/ErF3oHJ9RFUzbuPSqf3FNnKMyVwQR4MYCo6gHqPocZh6mJTqYb/WVzlV
 e/a+ZWFZgb8gGYsaAr41orawP9RlKWq0N8nlgRWicBj5Df2i3QTBZQDEqC9R1OQapVUBOOzW
 9HYx7i/+G7Dlz91Yj9yuu+mGqGiaue60Tmm0hK6aYD76vRxjnBaPpIACRYpQRw/ZwNlMDxG4
 I4lWZSYEW/FN0BX8QgXe0Ew/ypWZcWq9FJbSJSymZT78qHIT5fj6/N0C3wwYq8Xw+xqXkxzz
 vMiaxcBRCnW0opawJrjIgVtrt4oIM+uOMYUvWttiGmGS/0nWpvEBa7N4Le03h9p2ZsIRqmYP
 ZdEL2MzMHwsYDUXUrsTIIk3gOazhnr/WzZZs1mS46Ew5gA/ySQsjeG8aYONKoLiqcN9vhiho
 0XozkvFHhghBvyi5WSfzl2dibqa9c/8cMdIfFGizdZmiUOew0QfAQMbUF+8r+X/jEOiM/pEJ
 0I89C0rrKMy+VLtS9SVdx+/oHjCsBcHR9NaHus2wA6Iw6vQpQ2eAwAsSzdKadEk8sE3RzUu1
 ViWhNDoLT1prLCRD3ma89+8qDq9PzUOa2wLfysfVgwDy9jlvIw3yBnIS75LHKezj9DxMTD3z
 D2DtiI5l/MVgNJj/6yg4XjEjiiqq5yPSRQ6ji3aUn+g5xF0eKamapau5Fyd6uxPRK6ZR0aCl
 HsJgc6T6KYJF57lvCyKWuAWNLKk/fCINHvbm1EHN5o8/T2F+HO5e41UpjZkKy9BKcYZcD/BY
 0LJvw5VophJMxOCZKl7eY+uSMIn0aTtC/zhS/bSKNFOCrBpfQWK+iBGf0Oc32nx1kMrlMkXM
 4+VWdijAGxcCql9yjeyAeAH3tcDwiE42HOWRp3hyRmj+aSRaWTTSrofNlaKKOcj48uspATT7
 sYaNNCHzxtDXfbiSjfY/JRVLl0QK3U/Q5fspKR/cOOfLgd4MH8uBuWXwr47fYFh2aNPmY/1E
 mqVQERUzh/7wHbAMwjPMi8lY7L0VpE5pnU+VcAxAWuVN7EYSd7HxM8im1EfJNHLKMQLISZIc
 sQ4
IronPort-HdrOrdr: A9a23:97UimKza++6SWJztrMWPKrPwCr1zdoMgy1knxilNoNJuA6ilfq
 eV/cjztCWbtN9/YhwdcLy7UpVoBEmsl6KdgrN/AV7dZmnbUQKTRekI0WKh+UyCJ8SUzIJgPM
 lbAs1D4aXLfD9HpPe/xhWkGNA9x9TC2qWpieDCi0pJd2hRGsddB8MTMHfiLqWwLzM2fKYEKA
 ==
X-Talos-CUID: 9a23:h/4Sa27ZHvmlkeSeo9ss8lQTJ8Z6UHLkxmqPDnKDBlwqb7G/cArF
X-Talos-MUID: =?us-ascii?q?9a23=3AEfKaCg9kcftrbRccVjPhwjCQf+c22qGJJnEirYk?=
 =?us-ascii?q?PgPukCAAuIQuyvTviFw=3D=3D?=
X-IronPort-Anti-Spam-Filtered: true
X-IronPort-AV: E=Sophos;i="6.27,243,1787011200"; 
   d="scan'208";a="551911086"
Received: from rcdn-l-core-07.cisco.com ([173.37.255.144])
  by rcdn-iport-3.cisco.com with ESMTP/TLS/TLS_AES_256_GCM_SHA384; 01 Dec 2026 01:16:14 +0000
Received: from [127.0.0.1] (unknown [10.25.129.52])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by rcdn-l-core-07.cisco.com (Postfix) with ESMTPS id E7AE518001AC0;
	Tue,  1 Dec 2026 01:16:12 +0000 (GMT)
From: Satish Kharat <satishkh@cisco.com>
Date: Mon, 30 Nov 2026 17:15:33 -0800
Subject: [PATCH RFC net-next 09/12] net: enic: batch AF_XDP TX completions
 by pool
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
Message-Id: <20261130-enic-xdp-rfc-p1-20261130-v1-9-3be5458c9118@cisco.com>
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

Keep a per-CQ batch of adjacent AF_XDP TX descriptors owned by the same
pool. Complete the batch on pool change and before leaving CQ service.
The producer is enabled by the following patch.

Signed-off-by: Satish Kharat <satishkh@cisco.com>
---
 drivers/net/ethernet/cisco/enic/enic_wq.c | 63 ++++++++++++++++++++++++++++++-
 1 file changed, 61 insertions(+), 2 deletions(-)

diff --git a/drivers/net/ethernet/cisco/enic/enic_wq.c b/drivers/net/ethernet/cisco/enic/enic_wq.c
index c02829e4c41e..0f01721fb9a2 100644
--- a/drivers/net/ethernet/cisco/enic/enic_wq.c
+++ b/drivers/net/ethernet/cisco/enic/enic_wq.c
@@ -3,6 +3,7 @@
 
 #include <net/netdev_queues.h>
 #include <net/xdp.h>
+#include <net/xdp_sock_drv.h>
 #include "enic_res.h"
 #include "enic.h"
 #include "enic_wq.h"
@@ -11,6 +12,41 @@
 #define ENET_CQ_DESC_COMP_NDX_BITS 14
 #define ENET_CQ_DESC_COMP_NDX_MASK GENMASK(ENET_CQ_DESC_COMP_NDX_BITS - 1, 0)
 
+struct enic_xsk_tx_completion {
+	struct xsk_buff_pool *pool;
+	u32 count;
+};
+
+static void enic_xsk_tx_complete(struct enic *enic, struct vnic_wq *wq,
+				 struct xsk_buff_pool *pool, u32 count)
+{
+	if (!count)
+		return;
+
+	xsk_tx_completed(pool, count);
+	enic->wq[wq->index].stats.xsk_tx_completed += count;
+}
+
+static void enic_xsk_tx_completion_flush(struct enic *enic,
+					 struct vnic_wq *wq,
+					 struct enic_xsk_tx_completion *comp)
+{
+	if (!comp->count)
+		return;
+
+	enic_xsk_tx_complete(enic, wq, comp->pool, comp->count);
+	comp->pool = NULL;
+	comp->count = 0;
+}
+
+static void enic_xsk_tx_buf_clear(struct vnic_wq_buf *buf)
+{
+	buf->os_buf = NULL;
+	buf->dma_addr = 0;
+	buf->xsk_pool = NULL;
+	buf->type = VNIC_WQ_BUF_SKB;
+}
+
 static void enic_wq_cq_desc_dec(const struct cq_desc *desc_arg, bool ext_wq,
 				u8 *type, u8 *color, u16 *q_number,
 				u16 *completed_index)
@@ -45,6 +81,16 @@ void enic_free_wq_buf(struct vnic_wq *wq, struct vnic_wq_buf *buf)
 	struct enic *enic = vnic_dev_priv(wq->vdev);
 	struct xdp_frame *xdpf;
 
+	if (buf->type == VNIC_WQ_BUF_XSK) {
+		if (WARN_ON_ONCE(!buf->xsk_pool)) {
+			enic_xsk_tx_buf_clear(buf);
+			return;
+		}
+		enic_xsk_tx_complete(enic, wq, buf->xsk_pool, 1);
+		enic_xsk_tx_buf_clear(buf);
+		return;
+	}
+
 	if (buf->type == VNIC_WQ_BUF_XDP) {
 		xdpf = buf->os_buf;
 		if (buf->xdp_dma_mapped)
@@ -73,10 +119,21 @@ void enic_free_wq_buf(struct vnic_wq *wq, struct vnic_wq_buf *buf)
 static void enic_wq_free_buf(struct vnic_wq *wq, struct cq_desc *cq_desc,
 			     struct vnic_wq_buf *buf, void *opaque)
 {
+	struct enic_xsk_tx_completion *comp = opaque;
 	struct enic *enic = vnic_dev_priv(wq->vdev);
 
 	enic->wq[wq->index].stats.cq_work++;
 	enic->wq[wq->index].stats.cq_bytes += buf->len;
+	if (buf->type == VNIC_WQ_BUF_XSK) {
+		if (comp->count && comp->pool != buf->xsk_pool)
+			enic_xsk_tx_completion_flush(enic, wq, comp);
+		comp->pool = buf->xsk_pool;
+		comp->count++;
+		enic_xsk_tx_buf_clear(buf);
+		return;
+	}
+
+	enic_xsk_tx_completion_flush(enic, wq, comp);
 	enic_free_wq_buf(wq, buf);
 }
 
@@ -84,6 +141,7 @@ static bool enic_wq_service(struct vnic_dev *vdev, struct cq_desc *cq_desc,
 			    u8 type, u16 q_number, u16 completed_index,
 			    bool skbs_only)
 {
+	struct enic_xsk_tx_completion comp = {};
 	struct enic *enic = vnic_dev_priv(vdev);
 	struct vnic_wq_buf *buf;
 	struct vnic_wq *vwq;
@@ -92,7 +150,7 @@ static bool enic_wq_service(struct vnic_dev *vdev, struct cq_desc *cq_desc,
 	vwq = &enic->wq[q_number].vwq;
 	if (skbs_only) {
 		/* A CQ entry can complete several descriptors. Defer the whole
-		 * entry if any buffer needs XDP or page-pool completion.
+		 * entry if any buffer needs XDP, XSK, or page-pool completion.
 		 */
 		buf = vwq->to_clean;
 		while (1) {
@@ -107,7 +165,8 @@ static bool enic_wq_service(struct vnic_dev *vdev, struct cq_desc *cq_desc,
 	}
 
 	vnic_wq_service(vwq, cq_desc,
-			completed_index, enic_wq_free_buf, NULL);
+			completed_index, enic_wq_free_buf, &comp);
+	enic_xsk_tx_completion_flush(enic, vwq, &comp);
 
 	if (netif_tx_queue_stopped(netdev_get_tx_queue(enic->netdev, q_number))
 	    && vnic_wq_desc_avail(&enic->wq[q_number].vwq) >=

-- 
2.43.0

