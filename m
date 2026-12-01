Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=173.37.86.77
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796087779;
	b=OVx87Dd+GMoB9Zm1zJd/rzkAC3ONcKUGho2mRZE+q7MvkfVBNyDrWsBfQG2HednXtSrd
	 rBLPxA/7uJAidHPFXRAZRZzBJ2lRok7wzZQOJoM/C29Nb/9bOkBSh/UjhdqVWK9IcyOId
	 56g1qhVC/ICpZm2O6shDQWIQOCt/xWOOJLGkyVsWpsWVp9OPZa5oFob5/eMHitqb4PMca
	 fPUnl20WIXYsUAjE0RVdNn6Ua44eA4IuZmPZD7TJN3E5SedISXZoPy+LMGYgxpU8xDsRE
	 jm1RLA4lmJlMxvLdXZI9yOqXOUkiTdeQNEq9KS4zlIrmWnsn8o6Z70oGFFE9/fNSqKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796087779;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IPAS-Result:IronPort-Data:IronPort-HdrOrdr:X-Talos-CUID:
	 X-Talos-MUID:X-IronPort-Anti-Spam-Filtered:X-IronPort-AV:Received:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Outbound-Client-TLS:X-Outbound-SMTP-Client:
	 X-Outbound-Node;
	bh=5u27v7p6Ync9fMax7iFrWM1aLLYwXHiv/4/xiF5rFCA=;
	b=W8IOKYEu4qhsOq1tOdPiK6BWnWIYwazTVzhzldDyl0gpCaepcycC+IiqS+6qVgbVPfQM
	 +hu1zsa12koLHxn/wrYX/pmktwkPs9ipqX7hJA8BiemZkQD5V9m4NGiU9nPGcWP5pKjDb
	 PuAC1bhPYt6/+t/LYrho+j02z0BFsW8tqPtnnvVoEZNeTVWv+GZGI1lUWYKxeG1tyjR96
	 8AUGVKe3zAopbjTv+NwO6hxt1zy43MZn6K7cOuVeYj9+SNFRcEyYeDCQvVhhGHzS7Mvgu
	 OFTshDm5iafF94ypEk6EV7ygh3jVktLl8m6+yt3NiJDiYqQtk1VffG7bBP4WUnW0AXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cisco.com;
	spf=pass smtp.mailfrom=cisco.com;
	dkim=pass header.d=cisco.com header.i=@cisco.com header.a=rsa-sha256 header.s=iport01 header.b=cdN9q6kT;
	arc=none smtp.remote-ip=173.37.86.77
Received: from rcdn-iport-6.cisco.com (rcdn-iport-6.cisco.com [173.37.86.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAAA560A5BE0;
	Tue,  1 Dec 2026 01:16:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AAAA560A5BE0
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=cisco.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cisco.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cisco.com header.i=@cisco.com header.a=rsa-sha256 header.s=iport01 header.b=cdN9q6kT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=cisco.com; i=@cisco.com; l=1839; q=dns/txt;
  s=iport01; t=1796087778; x=1797297378;
  h=from:date:subject:mime-version:content-transfer-encoding:
   message-id:references:in-reply-to:to:cc;
  bh=5u27v7p6Ync9fMax7iFrWM1aLLYwXHiv/4/xiF5rFCA=;
  b=cdN9q6kTgK4cwVK/fuN81RKFcpzBR2zV9+ADsqsJ79hqePKuXggyyxsw
   T117FROAoe7+njAZT6Er0vcd5jwNiH6YaC3qfD0BLRZUM9AKV2hKkFif2
   x4RGevZccpHvvcDxWiydqas9MtEVi5XYD/4y2lbQouy7MHV8Bt1bFsgfK
   wYzQnJNTHa2w4c0wJ+aK4WTtJnr1yq5X1dBvbaE07XLzAFafQSdSyv8NL
   YRly8bdChg8sOTBsf2KZ0GQ/K15p+GlxYRaR/Zb+gKxYA1bMi5RKvcsJW
   5loe7vAfbMQiPEgtuwGKfM50BMKgvPn5aCgv+kZHhgj90qFRgcE71DaMw
   w==;
X-CSE-ConnectionGUID: GRbB/UEkT32gnEKMvEUiQg==
X-CSE-MsgGUID: tEPvpxL+SpWfn1dpdljY0g==
X-IPAS-Result: =?us-ascii?q?A0D6AgCJHQ5r/5D/Ja1aglmCV4FVQ0mEV49ToE2Bfg8BA?=
 =?us-ascii?q?QEPUQQBAYUFAo4jAiY2Bw4BAgQDAgMBAQEBAQEBAQEBAQEKAQEFAQEBAgEHB?=
 =?us-ascii?q?YEOE4ZckBMCAQMjBFIQJQImAgJGEBmDAoJ1A7ocen8zgQGEftlLgWgBCxQBg?=
 =?us-ascii?q?QouhXSCbgGBcYQJhH4nG4FJRIEVg2qFEIMPgmoEgxwSiA2RGQk/gQIcA1ksA?=
 =?us-ascii?q?VUTDQoLBwVjgQUDNRIqFW4yHYEjOxcvWBsGBYEcgQcEE4ESgQNbgSsmXQEhg?=
 =?us-ascii?q?QaBdgKCUYIAAgFGQQ4HRVMJJUMSRyQiCBIJARMaLAqBGjU8CSY/FQxnCAMaB?=
 =?us-ascii?q?UACHwgCDQxyORAwHCQvBRcmPBsHgQwnHRsXDgIoBhUhC24YDUgRLDcVGQQ9A?=
 =?us-ascii?q?W4HlDSDHoEOgQB9gSaWGAFJjV1roRGEK4FooBABMpdqkwkumFqjdIVSgW8IL?=
 =?us-ascii?q?YFZMxoIGxWDIlMZD44rGRzSHyYyPgEHAgcPAoFzkX4BAQ?=
IronPort-Data: A9a23:0j6qFqk3DP+/yFSd10G6UU/o5gy+JkRdPkR7XQ2eYbSJt1+Wr1Gzt
 xIdCj+AOfeIMWSnKtt+PIS3/BxUsZ/SmNNnSAJp+31nQVtH+JHPbTi7wugcHM8zwunrFh8PA
 xA2M4GYRCwMZiaC4Errav6x9yQUOZigHtLUEPTDNj16WThqQSIgjQMLs+Mii+aEu/Dha++2k
 Y20+ZK31GONgWYubDtNsPrb8nuDgdyr0N8mlg1mDRx0lAe2e0k9VPo3Oay3Jn3kdYhYdsbSb
 /rD1ryw4lTC9B4rDN6/+p6jGqHdauePVeQmoiM+t5mK2nCulARrukoIHKZ0hXNsttm8t4sZJ
 OOhGnCHYVxB0qXkwIzxWvTDes10FfUuFLTveRBTvSEPpqHLWyOE/hlgMK05FaIi8MwwPExNy
 adCJzYgTTWdqt+3+b3uH4GAhux7RCXqFJkUtnclyXTSCuwrBMicBa7L/tRfmjw3g6iiH96HO
 JFfMmUpNkmdJUQTZj/7C7pm9AusrmL2bzxDqFGVjaE2+GPUigd21dABNfKIJ4XRGZwNwRfwS
 mTu40nBHAkKEJ+k0QWL9CugnuPLnxKjV9dHfFG/3rsw6LGJ/UQfAQMbUHO3qOe0j0q5Vc4ZL
 UEIkgI1oaYa+kuuT9L9UgP+pXPslhwbW9wWHeQh9AiHx6zYywmcD2kACDVGbbQOscY9RDEok
 FGIndrtBjtwq76UYXOb6rqQ6zi1PEA9KGYNYzIfCwgM+d34u4Y1phPJUttnVqWyi7XdFTj2w
 j2OhCk5iLgal8QMx+O98Eyvqzu3urDKQxQz6wGRWXiqhit0aJOgbp6l9XDY4OxGIYLfSUOO1
 FAEktedxOMDF5eAkGqKWuplNLGu/fOeGD7Rm1hiG98m7TvF032+d4l44zxkIkptdMEedlfBe
 0/OsAN555JJOnauK6htbOqZAsIm16X/VtLoSvzZcPJKf553MgSHlAl2bESd2WHFikUgkagjf
 5ycdK6EB24UIbpowSDwROoH17IvgCckygv7QZH90gTi0reEYnORYakKPUHIbe0j6q6A5gLP/
 L53M8qM1gUaU/bzZifL/JUPBU4FIGJ9Bp3srcFTMOmZLWJOHmw9B/LP6a0udpYjnKlPkOrMu
 HanVSdlJEHXn3bLL0COL3tkcr6qBck5pnMgNitqNlGts5Q+XbuSAG4kX8NfVdEaGCZLlJaYk
 9Ftlx28P8ly
IronPort-HdrOrdr: A9a23:if+cmaGwhd0d4cUEpLqEzseALOsnbusQ8zAXPo5KOHhom6uj9v
 xG/c506faaslsssR0b8+xofZPwI080lqQb3WBuB9eftWDd0QPCEGgh1/qA/9SKIUHDH4BmpM
 JdmtBFebrNJGk/q9rm6w+lFNtl6tyG/Ke0wdr69R5WPGdXg2UK1XYANu5deXcGPTV7OQ==
X-Talos-CUID: 9a23:ISb+UGNxx0LEQe5DdxNt3gkpN8MZKSfSylrzBlGVNGdQR+jA
X-Talos-MUID: 9a23:H+LZrgjY4/ua3b14vLrJxMMpKOpQ/by+LAM2iaoIvZCILSB0OQbFg2Hi
X-IronPort-Anti-Spam-Filtered: true
X-IronPort-AV: E=Sophos;i="6.27,243,1787011200"; 
   d="scan'208";a="551341079"
Received: from rcdn-l-core-07.cisco.com ([173.37.255.144])
  by rcdn-iport-6.cisco.com with ESMTP/TLS/TLS_AES_256_GCM_SHA384; 01 Dec 2026 01:16:18 +0000
Received: from [127.0.0.1] (unknown [10.25.129.52])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by rcdn-l-core-07.cisco.com (Postfix) with ESMTPS id 0B2DD180003D4;
	Tue,  1 Dec 2026 01:16:16 +0000 (GMT)
From: Satish Kharat <satishkh@cisco.com>
Date: Mon, 30 Nov 2026 17:15:36 -0800
Subject: [PATCH RFC net-next 12/12] net: enic: count XDP and AF_XDP TX in
 queue statistics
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
Message-Id: <20261130-enic-xdp-rfc-p1-20261130-v1-12-3be5458c9118@cisco.com>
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

The netdev TX queue-statistics callback reports packets and bytes from
the ENIC work queue. Stack skb transmit updates these counters, but
native XDP and AF_XDP transmit do not. The XDP driver selftest therefore
sees fewer TX packets than the XDP program transmitted.

Count successfully queued XDP frames, XSK RX-to-TX frames, and AF_XDP TX
descriptors under the existing work-queue lock. Keep the XSK-specific
counters for AF_XDP diagnostics.

Signed-off-by: Satish Kharat <satishkh@cisco.com>
---
 drivers/net/ethernet/cisco/enic/enic_xdp.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/net/ethernet/cisco/enic/enic_xdp.c b/drivers/net/ethernet/cisco/enic/enic_xdp.c
index b6989a4dd79b..f9d3090251ec 100644
--- a/drivers/net/ethernet/cisco/enic/enic_xdp.c
+++ b/drivers/net/ethernet/cisco/enic/enic_xdp.c
@@ -114,6 +114,8 @@ static int enic_xdp_xmit_frame(struct enic *enic, unsigned int wq_index,
 	enic_queue_wq_desc(vwq, xdpf, dma_addr, xdpf->len, 0, 0, 1, 0);
 	buf->type = VNIC_WQ_BUF_XDP;
 	buf->xdp_dma_mapped = dma_mapped;
+	wq->stats.packets++;
+	wq->stats.bytes += xdpf->len;
 	WRITE_ONCE(wq->xdp_tx_pending, true);
 
 	spin_unlock(&wq->lock);
@@ -145,6 +147,8 @@ static int enic_xdp_xmit_xsk_rx(struct enic *enic, unsigned int wq_index,
 	buf = wq->vwq.to_use;
 	enic_queue_wq_desc(&wq->vwq, xdp, dma_addr, len, 0, 0, 1, 0);
 	buf->type = VNIC_WQ_BUF_XSK_RX;
+	wq->stats.packets++;
+	wq->stats.bytes += len;
 	WRITE_ONCE(wq->xdp_tx_pending, true);
 	spin_unlock(&wq->lock);
 
@@ -480,6 +484,8 @@ bool enic_xsk_tx_service(struct enic *enic, unsigned int wq_index)
 				   0, 0, 1, 0);
 		buf->type = VNIC_WQ_BUF_XSK;
 		buf->xsk_pool = pool;
+		wq->stats.packets++;
+		wq->stats.bytes += descs[i].len;
 		wq->stats.xsk_tx_pkts++;
 		wq->stats.xsk_tx_bytes += descs[i].len;
 	}

-- 
2.43.0

