Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=173.37.86.75
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796087770;
	b=C3GSkwBHJIIqZz5znReFl+P0mNxvIugj2J7FloL3Orsw04KCbcbA7EDYcPrn+80uRk71
	 u7puGF3/KBaC7BQUGPN+ktiUWhEkm3dwHdfMfktRspnFl3yJd0ejArFN66cpZG8c5ZSmD
	 QsKm7rjs77ZFujYKXAMGd+vOfC1KG5mfYO+Du1TWjunMiRsTDiN8zyibinnY0j+SdX0zL
	 z7D+njD6hty2WEDsVu/FVi3H3XTC3WMmxea2km67xrD3i/Jg7qAQLyq50jy5zzpvAJY+V
	 OcUlrWDehISzoKgZB4q/riSBfEvRzo/ubMJgAUdAVkcNyOUvF+op7fI9S7ftxLXrA0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796087770;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IPAS-Result:IronPort-Data:IronPort-HdrOrdr:X-Talos-CUID:
	 X-Talos-MUID:X-IronPort-Anti-Spam-Filtered:X-IronPort-AV:Received:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Outbound-Client-TLS:X-Outbound-SMTP-Client:
	 X-Outbound-Node;
	bh=gqoUNcnChxaSOsTgi8Ns/nQUtGe2hqOy5t/h1cFiFwY=;
	b=mvhzh0OLPaR2TVpkUzFS8tbrEjfnt/C3nCLlu6w6h74qwmy60ZDr1psNU8bi3ur5MU+8
	 qzVKkzySXz7LN/bsiIX8VGfCv04pSvRx9tJxZ8IHVite9uTnLXIdedmV3f5XJ+cOuZYfY
	 gwZGOyIO9uqwNjKveVpnOIDRQ7ifO4R8euSuW3PuBQiN6Pi0pW83Y0ng3Y2hqeCIo8Kpw
	 RwHtDwzPPJf0sa8qgSPSEZ6Rf0ZV5MYhfJGH6YVF9ft3/shTGI44SKhU6EVUtZqZnRvso
	 Ej+0WQw/8Ka+iE1lD8ZrtG667KwkH7ML7JuIN9P5TFJwWvVgKDZo4EklK9Lr6VMesaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cisco.com;
	spf=pass smtp.mailfrom=cisco.com;
	dkim=pass header.d=cisco.com header.i=@cisco.com header.a=rsa-sha256 header.s=iport01 header.b=AyWTpzWj;
	arc=none smtp.remote-ip=173.37.86.75
Received: from rcdn-iport-4.cisco.com (rcdn-iport-4.cisco.com [173.37.86.75])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFE11606A330;
	Tue,  1 Dec 2026 01:16:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EFE11606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=cisco.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cisco.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cisco.com header.i=@cisco.com header.a=rsa-sha256 header.s=iport01 header.b=AyWTpzWj
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=cisco.com; i=@cisco.com; l=1741; q=dns/txt;
  s=iport01; t=1796087770; x=1797297370;
  h=from:date:subject:mime-version:content-transfer-encoding:
   message-id:references:in-reply-to:to:cc;
  bh=gqoUNcnChxaSOsTgi8Ns/nQUtGe2hqOy5t/h1cFiFwY=;
  b=AyWTpzWjAWnVJGmA8O6zFRt00ttOt09HyTja9nJ+C8GvPTAitkVsG4Nq
   a5HrOS4w//zl7NGHdnbDd/9bjZ2lFUCbtgPeF9JAa3/NqK5G/VsQZ8M8s
   X7hsONomj88HQ8PZXvfQpeGJ9W0Wox7l6LJPYUwnvrrer6O3CWWmXAxrV
   FxkTCu4gBqffMxDu4If2eknMkd8GmDiVuZDkUjRmsYjMCmgdHgAObnGLw
   VhGFNQZ3dGak6hKIJuUyY5Nwbn7clZ/YYwXRb5hnlqSSxxPJDW+++khPO
   HWE2MtTf6Sj4c/lQDvK8WKj/k6FHHRD0lN6brFlOT28MnnG/4lP2rACTF
   g==;
X-CSE-ConnectionGUID: GktcTurYQZmTl6XGhOtyAA==
X-CSE-MsgGUID: lnuLubdlRwa4pdwsZJ8EKg==
X-IPAS-Result: =?us-ascii?q?A0DHAgC6Hg5r/5D/Ja1aglmCGD+BVUNJhFePU6BNgX4PA?=
 =?us-ascii?q?QEBD1EEAQGFBQKOIwImNQgOAQIEAwIDAQEBAQEBAQEBAQEBCgEBBQEBAQIBB?=
 =?us-ascii?q?wWBDhOGXJATAgEDIwRSECUCJgICRhAZgipYgnUDuhx6fzOBAYR+2UuBaAELF?=
 =?us-ascii?q?AGBCi6FdIJuAYFxhAmEficbgUlEgRWDaoUQgw+CagSDHBKIDZEZCT+BAhwDW?=
 =?us-ascii?q?SwBVRMNCgsHBWOBBQM1EioVbjIdgSM7Fy9YGwYFgRyBBwQTgRKBA1uBKyZdA?=
 =?us-ascii?q?SGBBoF2AoJRggACAUZBDgdFUwklQxJHJCIIEgkBExosCoEaNTwJJj8VDGcIA?=
 =?us-ascii?q?xoFQAIfCAINDHI5EDAcJC8FFyY8GweBDCcdGxcOAigGFSELbhgNSBEsNxUZB?=
 =?us-ascii?q?D0BbgeUNIMegQ6BRlKBC5YYAUmNXWuhEYQrgWigEAEyl2qTCZkIqUaBaQE6g?=
 =?us-ascii?q?VkzGggbFYMiUxkPji4W0jsmMj4BBwIHDwKBc5F+AQE?=
IronPort-Data: A9a23:Rkoosq6V5NAJzMlarbRHTQxRtAfHchMFZxGqfqrLsTDasY5as4F+v
 mIWWmGBaayCY2P0KNBybdi38klTsJ+DmNYwTwtr/3tkZn8b8sCt6fZ1gavT04J+CuWZESqLO
 u1HMoGowPgcFyGa+1H1dOi78BGQ7InQLpLkEunIJyttcgFtTSYlmHpLlvUw6mJSqYDR7zil5
 5Wo/KUzBHf/g2QqaztPs/rZwP9SlK2aVA0w7wRWic9j5Dcyp1FNZLoDKKe4KWfPQ4U8NoaSW
 +bZwbilyXjS9hErB8nNuu6TnpoiG+O60aCm0xK6aoD66vRwjnVaPpUTaJLwXXxqZwChxLid/
 jniWauYEm/FNoWU8AgUvoIx/ytWZcWq85efSZSzXFD6I0DuKxPRL/tS4E4eEo4E8dpqG1B3x
 /kkLG49QRCkm/Of6efuIgVsrpxLwMjDJogTvDRkiDreF/tjGc+FSKTR7tge1zA17ixMNa+BP
 IxCNnw1MUmGOkETUrsUIMpWcOOAnXDjciZYq1K9rqss6G+Vxwt0uFToGIeII4DUHp4Mzi50o
 ErC+XndHxsWMOaAwGad/m23tM2fsAD0Ddd6+LqQs6QCbEeo7mAaFhATfVeyv/S8jkmwR5RZJ
 lB80jEio4A880mqRdnwQVu9rRasvBkcXZxeGvYm4QuAzKb87AOQB2xCRTlEAPQjvcQ3SD5s2
 F6LltfqAiN0s7y9SHSB+7PSpjS3UQAQJGAEeDRCTgIf58L4p4cbjxTTQ9IlG6mw5vX5EDfxz
 jSirS8xirwJh8kbkaO24TjviimwjpvEVAg44kPQRG3Nxg51eYusdYG0wVvW9/BNKMCeVFbpl
 HgNhMu27+0UC5yJ0iuXT40lHLaz4u2tMzDGh1NrWZ47+FyF+GOpdKhT7St4KUMvNdwLERfyY
 FLauStS6YVVMX/sarV4C6q4DcgwwLejE9n5Wv3KRt5TZJ43fw/v1Dlnb0OW3kj3nUQsmL15M
 pCeGe6mFXgyF6tq1ny1Sv0b3LttwToxrUvXRJbm31Gk3KCYaXq9V7gIKh2NY/o/4afCpx/am
 /5bNs2X21BcS+D6bDXa6pI7M18HNz44CIrwpsgRcfSMSiJgFX0tBuH537wsYcpmkr5Tm+OO+
 WuyMnK003LljnHBbAHPYXd5Zfa3AtB0rGkwOmonOlPAN2UfXLtDJZw3L/MfFYTLPsQ6pRKoZ
 5Hpo/m9P8k=
IronPort-HdrOrdr: A9a23:32vt1K6Q3TyeIPp2ngPXwO7XdLJyesId70hD6qm+c20wTiX+ra
 GTdZUguyMc5wx9ZJhNo7q90ey7MBHhHP1OjrX5Q43DYOCOggLBR72Kr7GSoAEIcBeTygcy79
 YET0EHMqyWMXFKyeDn/QK/D9EshPOD8KyumKPi6k0Fd3ANV0mlhD0Jcjpy1SZNNXB7OaY=
X-Talos-CUID: =?us-ascii?q?9a23=3AfzqhCmiSlIQYMeM8VLf6ppDTcDJuXX7Bx0vNOX6?=
 =?us-ascii?q?BO2NVTOOlZl+35LJNup87?=
X-Talos-MUID: 9a23:Ke9JvQlWdMJGeHI1xCUrdnpmMtpM/q6iDHoSmMket9afBw4gFhSS2WE=
X-IronPort-Anti-Spam-Filtered: true
X-IronPort-AV: E=Sophos;i="6.27,243,1787011200"; 
   d="scan'208";a="551463318"
Received: from rcdn-l-core-07.cisco.com ([173.37.255.144])
  by rcdn-iport-4.cisco.com with ESMTP/TLS/TLS_AES_256_GCM_SHA384; 01 Dec 2026 01:16:04 +0000
Received: from [127.0.0.1] (unknown [10.25.129.52])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by rcdn-l-core-07.cisco.com (Postfix) with ESMTPS id 5998C18000489;
	Tue,  1 Dec 2026 01:16:03 +0000 (GMT)
From: Satish Kharat <satishkh@cisco.com>
Date: Mon, 30 Nov 2026 17:15:26 -0800
Subject: [PATCH RFC net-next 02/12] net: enic: tag work queue descriptor
 ownership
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
Message-Id: <20261130-enic-xdp-rfc-p1-20261130-v1-2-3be5458c9118@cisco.com>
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

Record whether a WQ descriptor belongs to an skb, XDP frame, or AF_XDP
TX. Initialize normal skb postings explicitly so later completion paths
can use the tag without changing existing skb behavior. Store the DMA
mapping and XSK pool ownership alongside the descriptor for the
corresponding completion path.

Signed-off-by: Satish Kharat <satishkh@cisco.com>
---
 drivers/net/ethernet/cisco/enic/vnic_wq.h | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/drivers/net/ethernet/cisco/enic/vnic_wq.h b/drivers/net/ethernet/cisco/enic/vnic_wq.h
index 1d448b7a9ba2..b631bab49b1c 100644
--- a/drivers/net/ethernet/cisco/enic/vnic_wq.h
+++ b/drivers/net/ethernet/cisco/enic/vnic_wq.h
@@ -12,6 +12,8 @@
 #include "vnic_dev.h"
 #include "vnic_cq.h"
 
+struct xsk_buff_pool;
+
 /* Work queue control */
 struct vnic_wq_ctrl {
 	u64 ring_base;			/* 0x00 */
@@ -37,6 +39,13 @@ struct vnic_wq_ctrl {
 	u32 pad9;
 };
 
+enum vnic_wq_buf_type {
+	VNIC_WQ_BUF_SKB,
+	VNIC_WQ_BUF_XDP,
+	VNIC_WQ_BUF_XSK,
+	VNIC_WQ_BUF_XSK_RX,
+};
+
 struct vnic_wq_buf {
 	struct vnic_wq_buf *next;
 	dma_addr_t dma_addr;
@@ -49,6 +58,9 @@ struct vnic_wq_buf {
 	uint8_t cq_entry; /* Gets completion event from hw */
 	uint8_t desc_skip_cnt; /* Num descs to occupy */
 	uint8_t compressed_send; /* Both hdr and payload in one desc */
+	u8 type;
+	bool xdp_dma_mapped;
+	struct xsk_buff_pool *xsk_pool;
 	struct vnic_wq_buf *prev;
 };
 
@@ -131,6 +143,9 @@ static inline void vnic_wq_post(struct vnic_wq *wq,
 	buf->dma_addr = dma_addr;
 	buf->len = len;
 	buf->wr_id = wrid;
+	buf->type = VNIC_WQ_BUF_SKB;
+	buf->xdp_dma_mapped = false;
+	buf->xsk_pool = NULL;
 
 	buf = buf->next;
 	wq->to_use = buf;

-- 
2.43.0

