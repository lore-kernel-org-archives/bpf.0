Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=173.37.86.79
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796087772;
	b=O2fhCXvALdoK9jj4e4eh1fvZ6K0d0N8L7HHDHD0rbyCsbQ4NAlpLqudLyIg5y4Pa1d/l
	 0rwfc9LZrgbNXf7cEgPZg33kBXIl7fA9zlI93DNsZH7H8iwca7CbJ/l203q48UZQL+iEN
	 iHq32a/kw6PR2g5qpETfn36ar+OuDubHQDtK2EkiutaVMwNumirrd50xas244xs6uB0oP
	 bXWuoUfLjEZEReJzhTGBIubaLkwXCmAS9wGBM5A2/A6wykbt/lk1qvClj3t1A1f/Xrl0k
	 achx7YBZB3yBETt90F1tohalT2XlA+Q8s2xjxw4wK0WyFj2OyexD5RWF83Sek/gueJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796087772;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IPAS-Result:IronPort-Data:IronPort-HdrOrdr:X-Talos-CUID:
	 X-Talos-MUID:X-IronPort-Anti-Spam-Filtered:X-IronPort-AV:Received:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Outbound-Client-TLS:X-Outbound-SMTP-Client:
	 X-Outbound-Node;
	bh=Y6JsJ/Qa+hLHF/qcGoULfD9UQClBKBeio0uwcOG++as=;
	b=pJqTV8NDW3zOvngfAMn/Fv2Wq82es35dDIF6uo8GY1v63XGmxJE3CqPnAioWYFBvUq5Y
	 aFoYoWoGSwzG7dhxso5UHQdvYhsvxr5mhZelp52OB2uSlXjWL1lTMqp9TYEypUE3kn9VP
	 jxcTuBtuhj98GYrxZOj7/QoOu9JPrhAUb+idXoqn90/mVm6fHL58Vr2E3Rol3RhusgKQS
	 xeBeyHxiHwZiJSk6P9p9UuuzlipCsiqR8da75NU3j7z/sTrEU+gxNRvcTi2A8SgCUS+or
	 eQu1zUvYIZqViNjJpfYPLr8zN3gDA5fcCadDl5m5jFcRcCh5ewcIiVUOLkJUnXn0tTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cisco.com;
	spf=pass smtp.mailfrom=cisco.com;
	dkim=pass header.d=cisco.com header.i=@cisco.com header.a=rsa-sha256 header.s=iport01 header.b=EFpwKKkG;
	arc=none smtp.remote-ip=173.37.86.79
Received: from rcdn-iport-8.cisco.com (rcdn-iport-8.cisco.com [173.37.86.79])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE07C606A6AC;
	Tue,  1 Dec 2026 01:16:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE07C606A6AC
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=cisco.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cisco.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cisco.com header.i=@cisco.com header.a=rsa-sha256 header.s=iport01 header.b=EFpwKKkG
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=cisco.com; i=@cisco.com; l=1496; q=dns/txt;
  s=iport01; t=1796087771; x=1797297371;
  h=from:date:subject:mime-version:content-transfer-encoding:
   message-id:references:in-reply-to:to:cc;
  bh=Y6JsJ/Qa+hLHF/qcGoULfD9UQClBKBeio0uwcOG++as=;
  b=EFpwKKkG0MLKrr1AnkGZ9sWxHBcjPyP4EiobqC7O+245jvQQ4DW5G61x
   sPW+DX19mx9Vj+fFN4kTJNISPlUZxZcezvtC7PZCBZHFLiNH8WyrsZtuF
   1Nh74IhVI+XxuQus9r0hJFrVoybw5+VFZkHHpSbNcfcajTCXLdJ7Cgg7n
   tE0WE9wIlro1sC6xyvpjDG294KulVH5bnTIx1kS0vHG/NMzPqEWtY7tyA
   W9xLRD0vDEYHSw08Y6plbXF5m+Kn9Y592Q4rECqgrsR7l4fai1NndarGb
   Grl+WNz9mugI7XfRvcXKcfWUpEKkJXARKmZW/+lxi9zvfmxGecfJOhugj
   Q==;
X-CSE-ConnectionGUID: jkXSTz2WQMqTHDTqGj2OoQ==
X-CSE-MsgGUID: +u6VMszrSD2QAp4ToDr/zg==
X-IPAS-Result: =?us-ascii?q?A0BFAgC6Hg5r/5D/Ja1aglmCV4FVQ0mEV49ToE0UgWoPA?=
 =?us-ascii?q?QEBD1EEAQGFBQKOIwImNAkOAQIEAwIDAQEBAQEBAQEBAQEBCgEBBQEBAQIBB?=
 =?us-ascii?q?wWBDhOGXJATAgEDIwRSECUCJgICRhAZgwKCdQO6HHp/M4EBhH7ZS4FoAQsUA?=
 =?us-ascii?q?YEKLoV0gm4BgXGECYR+JxuBSUSBFYNqhAaBCoMPgmoEgxwSkC+Idwk/gQIcA?=
 =?us-ascii?q?1ksAVUTDQoLBwVjgQUDNRIqFW4yHYEjOxcvWBsGBYEcgQcEE4ESgQNbgSsmX?=
 =?us-ascii?q?QEhgQaBdgKCUYIAAgFGQQ4HRVMJJUMSRyQiCBIJARMaLAqBGjU8CSY/FQxnC?=
 =?us-ascii?q?AMaBUACHwgCDQxyORAwHCQvBRcmPBsHgQwnHRsXDgIoBhUhC24YDUgRLDcVG?=
 =?us-ascii?q?QQ9AW4HlDSDHhZ4gUaXdQFJjV1roRGEK4FooBABMpdqkwmZCKlGgWg8gVkzG?=
 =?us-ascii?q?ggbFYMiUxkPji4WHNIfJjI/BwIHDwKTcQEB?=
IronPort-Data: A9a23:FTb1qKKQw5ufIxmJFE+R7pUlxSXFcZb7ZxGr2PjKsXjdYENS3j0Pz
 WFMWD+DOfbeZWvyeNkgYI+0o0ME75XVmtBqTVMd+CA2RRqmiyZq6fd1j6vUF3nPRiEWZBs/t
 63yUvGZcoZpCCea9k3wWlTYhSEU/bmSQbbhA/LzNCl0RAt1IA8skhsLd9QR2uaEuvDnRVnS0
 T/Oi5eHYgH8gmUsajh8B5+r8XuDgtyj4Fv0gXRmDRx7lAe2v2UYCpsZOZawIxPQKqFIHvS3T
 vr017qw+GXU5X8FUrtJRZ6iLyXm6paLVeS/oiI+t5qK23CulQRuukoPD8fwXG8M49m/c3+d/
 /0W3XC4YV9B0qQhA43xWTEAe811FfUuFLMqvRFTvOTLp3AqfUcAzN1sD3ENAZ9Cxd9SGF1u2
 cABBzJXSRe60rfeLLKTEoGAh+w5J8XteYdasXZ6wHSBUrAtQIvIROPB4towMDUY358VW62BI
 ZBENHw2MEiojx5nYj/7DLollfupnXn8cxVTqUmeouw85G27IAlZjeS2aoSNJIXXLSlTtgWF+
 Fzj5HbjOT1ADfWHlQaC3mjrlOCayEsXX6pXTtVU7MVCjFSNy2k7BBQIWF6/pvelzEizR7p3M
 EAa0iQpqKk59EG1CNzwNzW6p36C+BAVQMZZGeA85CmCz6PV50CSAW1sZjtIY90rtok4RD4j0
 lyOgMjqBBRutqGYTTSW8bL8hTa7Ni4INikBbDUAVhAC5fHipp0+ilTESdMLOKK8iNz4HRnxx
 D+HpTI0gKVVi8MXv42y5kzvgD+2oJXNCAkv6W3/U2646wpraZKNZIGy71Xfq/FaI+6xTlCev
 1AHltKY4eRICouC/ASNR/8IB5mq6uyDPTmahkRgd7Ei6j6k032uZ4Zd5Hd5PkgBGt0EZDbpS
 EzeowVc4NlUJnTCRaZxb5i8FIcswLTsGMrNUu3SaJxFYvBZbAaN8SdvTVSd02DkjA4nlqRXE
 Z2Df+6yAnsAT6dq1jy7Q6Eay7BD7iQ/w37DAJP21RKq1ZKAa3OPD7QIKl2DaqY+9qzsiAHU9
 ctPcsiRxhFRTODlfgHJ/oMJa1MHN342AdbxscM/XuiOPgZrBkk/BPLLh7AsYYpom+JSjOigw
 52mclVTxFy6gTjMLh+HLyg8LrjuRp1463k8OETAIGqV5pTqWq73hI93Snf9VeBPGDBLpRKsc
 8Q4Rg==
IronPort-HdrOrdr: A9a23:aqgwZ62QbGTP1hotptU0kAqjBJQkLtp133Aq2lEZdPWaSL39qy
 nIppUmPH7P5gr5N0tMpTntAsO9qDbnhPxICOoqUotKIjOHhILAFugLhrcKgQeQeBEWndQw6U
 4PSdkaNDSJNykcse/KpC+lDt0n3N6LtIqshevY0jNRaDsCUdAH0++8YTzranGfg2J9dOMEKK
 Y=
X-Talos-CUID: =?us-ascii?q?9a23=3AnDkqymt62m1tPvmle5Tje8jc6IsncU3m8GWKHHa?=
 =?us-ascii?q?dEFpJZIGMZl3K36Rdxp8=3D?=
X-Talos-MUID: =?us-ascii?q?9a23=3AhR5EUA5VUSLYqiy5aOSGMBUHxowr/vqQLVsfi64?=
 =?us-ascii?q?q4fCtLXBMPBuHyya4F9o=3D?=
X-IronPort-Anti-Spam-Filtered: true
X-IronPort-AV: E=Sophos;i="6.27,243,1787011200"; 
   d="scan'208";a="543260615"
Received: from rcdn-l-core-07.cisco.com ([173.37.255.144])
  by rcdn-iport-8.cisco.com with ESMTP/TLS/TLS_AES_256_GCM_SHA384; 01 Dec 2026 01:16:08 +0000
Received: from [127.0.0.1] (unknown [10.25.129.52])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by rcdn-l-core-07.cisco.com (Postfix) with ESMTPS id 79F39180003D4;
	Tue,  1 Dec 2026 01:16:07 +0000 (GMT)
From: Satish Kharat <satishkh@cisco.com>
Date: Mon, 30 Nov 2026 17:15:29 -0800
Subject: [PATCH RFC net-next 05/12] net: enic: complete XDP frames by WQ
 descriptor ownership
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
Message-Id: <20261130-enic-xdp-rfc-p1-20261130-v1-5-3be5458c9118@cisco.com>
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

The common WQ cleanup path also serves XDP frames. Use the ownership
tag to unmap DMA only when the driver mapped it, then return the frame.
The skb path is unchanged. XDP posting is enabled later in the series.

Signed-off-by: Satish Kharat <satishkh@cisco.com>
---
 drivers/net/ethernet/cisco/enic/enic_wq.c | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/drivers/net/ethernet/cisco/enic/enic_wq.c b/drivers/net/ethernet/cisco/enic/enic_wq.c
index 07936f8b4231..ceab5a8e68cf 100644
--- a/drivers/net/ethernet/cisco/enic/enic_wq.c
+++ b/drivers/net/ethernet/cisco/enic/enic_wq.c
@@ -2,6 +2,7 @@
 // Copyright 2025 Cisco Systems, Inc.  All rights reserved.
 
 #include <net/netdev_queues.h>
+#include <net/xdp.h>
 #include "enic_res.h"
 #include "enic.h"
 #include "enic_wq.h"
@@ -41,6 +42,21 @@ static void enic_wq_cq_desc_dec(const struct cq_desc *desc_arg, bool ext_wq,
 void enic_free_wq_buf(struct vnic_wq *wq, struct vnic_wq_buf *buf)
 {
 	struct enic *enic = vnic_dev_priv(wq->vdev);
+	struct xdp_frame *xdpf;
+
+	if (buf->type == VNIC_WQ_BUF_XDP) {
+		xdpf = buf->os_buf;
+		if (buf->xdp_dma_mapped)
+			dma_unmap_single(&enic->pdev->dev, buf->dma_addr,
+					 buf->len, DMA_TO_DEVICE);
+		if (xdpf)
+			xdp_return_frame(xdpf);
+		buf->os_buf = NULL;
+		buf->dma_addr = 0;
+		buf->xdp_dma_mapped = false;
+		buf->type = VNIC_WQ_BUF_SKB;
+		return;
+	}
 
 	if (buf->sop)
 		dma_unmap_single(&enic->pdev->dev, buf->dma_addr, buf->len,

-- 
2.43.0

