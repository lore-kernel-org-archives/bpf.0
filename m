Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797533031;
	b=dikrNcJXMK1lsVnekGZ6cXuwfQvDVEfX0zmE6d2uBMJBoO0eaapFPFTabSOjA7W5v+fZ
	 zyLWDHF/E1Xozv5P5o2Y7ukF7v+rFb0Y/7CoiI4Wh+u+2N9zjfRpMxXw6PH8p7/zBLkLH
	 nH06ZjS6DpwN2PeDkds/Kiz6DFzfM2gZ9J7qWp0YTnXwqdsTv6Sd/6FfviN+ydw58Egl4
	 cQxFZBBxCB+Jy2yCw/ndMUx2XYlH4seMhyBOss7thFuHwTfgm9k86qtzI0W4VMXhch5aK
	 9QWbkW0G3STf8aY1amEUTW+T4uyEId7bHF8xrFnQBf3YzHIgp0bLlQveAgjxS9Onwpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797533031;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Q0rDk2TMebIWB6LY+G3OghKBzhzlZ8wriyS6YtIf6rI=;
	b=tzLFQndXcf1SkKhZjZ396i95Aa9hMxGkopcnxqQbRahY6ZTxxrdXsg6A6OBXOJiltI1m
	 nol28rLnRlfKFVHtJE9Kqmjtkvwvxjv0DZYL+f5FARYRq53YZJ/lCdMsAtp1+W+fVYaQd
	 t5dFpCjVPJcmu6m9koAPYUngLLMepvS8j3J34Qjv7qEoBgmREJ9uZe1L9dWd9qGiHWYTJ
	 ur5eqqko7J3+ljCxolkAEiD33jQT8UafZGgm9VFZe4snWFIdjbsoUtqej8iYx3e3nmqia
	 CE7zu58Exo7jIsVvh0WITaJQM2OV+twB925bVJS4K7hv8XWTereWNbhhilbDBk8RTzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=t0.technology;
	spf=pass smtp.mailfrom=t0.technology;
	dkim=pass header.d=t0.technology header.i=@t0.technology header.a=rsa-sha256 header.s=google header.b=eDM25Wdg;
	arc=none smtp.remote-ip=209.85.214.170
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com [209.85.214.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 836B8606A689
	for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 18:43:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 836B8606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=t0.technology
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=t0.technology
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=t0.technology header.i=@t0.technology header.a=rsa-sha256 header.s=google header.b=eDM25Wdg
Received: by mail-pl1-f170.google.com with SMTP id d9443c01a7336-2f56797e5c1so810555ad.1
        for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 10:43:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=t0.technology; s=google; t=1797533031; x=1798137831; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Q0rDk2TMebIWB6LY+G3OghKBzhzlZ8wriyS6YtIf6rI=;
        b=eDM25WdgJTFKCyK8E5F4ddIFbvvTH2sy5h2FX65FTNpvQCl7TN0lRMiLIl7D/Ekmpt
         qHESglmioms3cizDNSNBVrGTNK5UFOl/W/gb09D32LJHPs5AwdeWVCdJnZLzJripnrSv
         yxyO6OS5xOHFpxyqq+bMvlW8D5zBreOGcN9/ZNDI7QBpKsAnc22WHA309jcA1CB26RW4
         VvNLjFomtgmjbeZcNtZIv2G+2ALT8nvauK6+iv8ksNf0YB34PDqrBc9X+L0nOUOvlrKr
         Ozoh8CUciogAB6FUgvIbLJd59Ik8hBKddGGEzAV1AedTNAsGQwe07Ccw6ucQmll7sEk7
         eChg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797533031; x=1798137831;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Q0rDk2TMebIWB6LY+G3OghKBzhzlZ8wriyS6YtIf6rI=;
        b=MYdggaJeS+jr1qKV7GPiKzIpBMmojW3q51h1JBHUBW5nfdUNqhjJ0N1ibDdpRWuPBA
         ged8uSWyC6NAqKwXKb0euNQ8/i17e+8NvNLm/M5+8/S5FjL59ydbwEa5rOE5e4tddoHO
         o0fXNX4p8SpGTZ6M+B0qrFYvqRAgKzZZ0kX5muZi9xIaBVCeWJ03xZegYXLauT79IlZi
         LFEAysfhhpce3Zw33xrROYbRLIf4GUowFXrPJh3T4BrvhM0bWcW3Yah9ME3X0tpQ9EWE
         aSG8TAX/HBX/mWrSuXQ0q2yccEgH37gv7B/5FqjYqUsUbBOEAP8TDT/B8BA3J8zmvzsE
         ESaw==
X-Gm-Message-State: AB4q+uGKA8GhgwybWBHJM2Pbwyp0Y+TEwqYUellqgRzoPAvsPYZkgoMr
	QCbWsCnBaHZxF8EVbIk7+7oNfkDE0sFaB0+dakJF1QkuWCKpYMH/laEKH21RqLmgp60=
X-Gm-Gg: AZFdTZeKIs5d4ORcaSZRJIRYbeZ0F1LeKBl0npy9jIiKpWYvaMGbkzYbJoiR9iL3Xb+
	ra83IL9ZQAhO7z2rOqHZjcmDTYWWvduGnNyVADjnm2ZEITwFwhxVCwPqUG4B4N52boCufa2mcJe
	KUsybQw0n3KuUF2DADTufHx2VDAeghYiHahrl/fo1VIdU0zdwhLSzPJo/bSNTlB82p38e+pkbzH
	0+YT90Ua7bSwMiqcmhk8EJyE5BUTYwygG0Ulol+cvLLOArDi2MKxhzfORgJ/mGGX1A0DLATzeke
	aGjcLpQYg5Dzda2jz/KtyX9KrJlxGfePQMSSPPJPEvVJC+L+DLqD1ErzcpOXElYzNwEX6wTrtqj
	MOjhuuzK1nigalEq0ordBZg8BwppWzRlzJyB9emnoCkerFzY/4YJHW0S+zVhZNS9CXW+FY74Ivv
	F+W20zOVR+jarUFyUMalFkk5115nG2n6KDQyTo4tutIICe9VZKwOl8nd6ifE+x7IkPveDtN5Tf2
	kEJFe1ZBOAfkMhDa0Kn0zKDxkAyA1DjZwg2Ij8ihCx9hVopNUA7wBA1fiwiYgq2kBhY21aj2eRJ
	AT3rA8hRsCKtl2HjSV3HF5S21MxIxK1kDVSQK4otvySq3VjNcnSz7wYBAzD6FeXZ5fSNBjamtyG
	UrPalK5G0ZZE=
X-Received: by 2002:a17:90b:1d0a:b0:3b9:54a6:5a5f with SMTP id 98e67ed59e1d1-3b9702a214bmr2011416a91.46.1797533030913;
        Thu, 17 Dec 2026 10:43:50 -0800 (PST)
Received: from spillway.. (d75-157-214-184.bchsia.telus.net. [75.157.214.184])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934bbc45csm17817580a91.13.2026.12.17.10.43.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 10:43:50 -0800 (PST)
From: Graeme Smecher <gsmecher@t0.technology>
To: netdev@vger.kernel.org
Cc: bpf@vger.kernel.org,
	Daniel Borkmann <daniel@iogearbox.net>,
	John Fastabend <john.fastabend@gmail.com>,
	Stanislav Fomichev <sdf@fomichev.me>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Alexei Starovoitov <ast@kernel.org>,
	Andrii Nakryiko <andrii@kernel.org>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Jiri Olsa <jolsa@kernel.org>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Jesper Dangaard Brouer <hawk@kernel.org>,
	Magnus Karlsson <magnus.karlsson@intel.com>,
	Maciej Fijalkowski <maciej.fijalkowski@intel.com>,
	=?UTF-8?q?Bj=C3=B6rn=20T=C3=B6pel?= <bjorn@kernel.org>,
	Tony Nguyen <anthony.l.nguyen@intel.com>,
	Przemek Kitszel <przemyslaw.kitszel@intel.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	intel-wired-lan@lists.osuosl.org,
	Joshua Washington <joshwash@google.com>,
	Harshitha Ramamurthy <hramamurthy@google.com>,
	Gerhard Engleder <gerhard@engleder-embedded.com>,
	Alexander Lobakin <aleksander.lobakin@intel.com>,
	Dima Ruinskiy <dima.ruinskiy@intel.com>,
	Jacob Keller <jacob.e.keller@intel.com>,
	Jeroen de Borst <jeroendb@google.com>,
	Kurt Kanzenbach <kurt@linutronix.de>,
	Praveen Kaligineedi <pkaligineedi@google.com>,
	Sriram Yagnaraman <sriram.yagnaraman@ericsson.com>,
	MD Danish Anwar <danishanwar@ti.com>,
	Roger Quadros <rogerq@kernel.org>,
	Meghana Malladi <m-malladi@ti.com>,
	David Carlier <devnexen@gmail.com>,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH net v2 9/9] ixgbe: fix cleanup of multi-buffer XDP frames on AF_XDP Tx rings
Date: Thu, 17 Dec 2026 11:43:26 -0700
Message-ID: <20261217184316.28888-20-gsmecher@t0.technology>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261217184316.28888-11-gsmecher@t0.technology>
References: <20261217184316.28888-11-gsmecher@t0.technology>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

An XDP frame with frags uses one descriptor per buffer, and only the last
one has the RS bit. The cleanup for rings with an AF_XDP socket frees the
frame when the first one is done, and treats the others as AF_XDP
descriptors: it reports bogus completions to userspace, and never unmaps
the frags.

Wait for the last descriptor of a frame, and clean all of them together.

Tested on X520 by redirecting 1000 and 3014 byte frames to a ring with an
AF_XDP socket.

Fixes: 470bcfd6039b ("ixgbe: add xdp frags support to ndo_xdp_xmit")
Cc: stable@vger.kernel.org
Signed-off-by: Graeme Smecher <gsmecher@t0.technology>
---
 drivers/net/ethernet/intel/ixgbe/ixgbe_xsk.c | 84 +++++++++++---------
 1 file changed, 46 insertions(+), 38 deletions(-)

diff --git a/drivers/net/ethernet/intel/ixgbe/ixgbe_xsk.c b/drivers/net/ethernet/intel/ixgbe/ixgbe_xsk.c
index 37ca74862331..ac46a71f4105 100644
--- a/drivers/net/ethernet/intel/ixgbe/ixgbe_xsk.c
+++ b/drivers/net/ethernet/intel/ixgbe/ixgbe_xsk.c
@@ -446,14 +446,34 @@ static bool ixgbe_xmit_zc(struct ixgbe_ring *xdp_ring, unsigned int budget)
 	return !!budget && work_done;
 }
 
-static void ixgbe_clean_xdp_tx_buffer(struct ixgbe_ring *tx_ring,
-				      struct ixgbe_tx_buffer *tx_bi)
+/* Unmap and free the XDP frame that starts at ntc. Returns the index of the
+ * descriptor after the frame.
+ */
+static u16 ixgbe_clean_xdp_tx_frame(struct ixgbe_ring *tx_ring, u16 ntc)
 {
-	xdp_return_frame(tx_bi->xdpf);
-	dma_unmap_single(tx_ring->dev,
-			 dma_unmap_addr(tx_bi, dma),
-			 dma_unmap_len(tx_bi, len), DMA_TO_DEVICE);
-	dma_unmap_len_set(tx_bi, len, 0);
+	struct ixgbe_tx_buffer *tx_bi = &tx_ring->tx_buffer_info[ntc];
+	union ixgbe_adv_tx_desc *eop_desc = tx_bi->next_to_watch;
+	struct xdp_frame *xdpf = tx_bi->xdpf;
+	union ixgbe_adv_tx_desc *tx_desc;
+
+	tx_bi->xdpf = NULL;
+
+	do {
+		tx_bi = &tx_ring->tx_buffer_info[ntc];
+		tx_desc = IXGBE_TX_DESC(tx_ring, ntc);
+
+		dma_unmap_single(tx_ring->dev,
+				 dma_unmap_addr(tx_bi, dma),
+				 dma_unmap_len(tx_bi, len), DMA_TO_DEVICE);
+		dma_unmap_len_set(tx_bi, len, 0);
+
+		if (++ntc == tx_ring->count)
+			ntc = 0;
+	} while (tx_desc != eop_desc);
+
+	xdp_return_frame(xdpf);
+
+	return ntc;
 }
 
 bool ixgbe_clean_xdp_tx_irq(struct ixgbe_q_vector *q_vector,
@@ -462,38 +482,32 @@ bool ixgbe_clean_xdp_tx_irq(struct ixgbe_q_vector *q_vector,
 	u16 ntc = tx_ring->next_to_clean, ntu = tx_ring->next_to_use;
 	unsigned int total_packets = 0, total_bytes = 0;
 	struct xsk_buff_pool *pool = tx_ring->xsk_pool;
-	union ixgbe_adv_tx_desc *tx_desc;
+	union ixgbe_adv_tx_desc *eop_desc;
 	struct ixgbe_tx_buffer *tx_bi;
 	u32 xsk_frames = 0;
 
-	tx_bi = &tx_ring->tx_buffer_info[ntc];
-	tx_desc = IXGBE_TX_DESC(tx_ring, ntc);
-
 	while (ntc != ntu) {
-		if (!(tx_desc->wb.status & cpu_to_le32(IXGBE_TXD_STAT_DD)))
+		tx_bi = &tx_ring->tx_buffer_info[ntc];
+
+		/* Only the last descriptor of an XDP frame has the RS bit */
+		eop_desc = tx_bi->xdpf ? tx_bi->next_to_watch :
+					 IXGBE_TX_DESC(tx_ring, ntc);
+		if (!(eop_desc->wb.status & cpu_to_le32(IXGBE_TXD_STAT_DD)))
 			break;
 
 		total_bytes += tx_bi->bytecount;
 		total_packets += tx_bi->gso_segs;
 
-		if (tx_bi->xdpf)
-			ixgbe_clean_xdp_tx_buffer(tx_ring, tx_bi);
-		else
+		if (tx_bi->xdpf) {
+			ntc = ixgbe_clean_xdp_tx_frame(tx_ring, ntc);
+		} else {
 			xsk_frames++;
-
-		tx_bi->xdpf = NULL;
-
-		tx_bi++;
-		tx_desc++;
-		ntc++;
-		if (unlikely(ntc == tx_ring->count)) {
-			ntc = 0;
-			tx_bi = tx_ring->tx_buffer_info;
-			tx_desc = IXGBE_TX_DESC(tx_ring, 0);
+			if (unlikely(++ntc == tx_ring->count))
+				ntc = 0;
 		}
 
 		/* issue prefetch for next Tx descriptor */
-		prefetch(tx_desc);
+		prefetch(IXGBE_TX_DESC(tx_ring, ntc));
 	}
 
 	tx_ring->next_to_clean = ntc;
@@ -544,22 +558,16 @@ void ixgbe_xsk_clean_tx_ring(struct ixgbe_ring *tx_ring)
 {
 	u16 ntc = tx_ring->next_to_clean, ntu = tx_ring->next_to_use;
 	struct xsk_buff_pool *pool = tx_ring->xsk_pool;
-	struct ixgbe_tx_buffer *tx_bi;
 	u32 xsk_frames = 0;
 
 	while (ntc != ntu) {
-		tx_bi = &tx_ring->tx_buffer_info[ntc];
-
-		if (tx_bi->xdpf)
-			ixgbe_clean_xdp_tx_buffer(tx_ring, tx_bi);
-		else
+		if (tx_ring->tx_buffer_info[ntc].xdpf) {
+			ntc = ixgbe_clean_xdp_tx_frame(tx_ring, ntc);
+		} else {
 			xsk_frames++;
-
-		tx_bi->xdpf = NULL;
-
-		ntc++;
-		if (ntc == tx_ring->count)
-			ntc = 0;
+			if (++ntc == tx_ring->count)
+				ntc = 0;
+		}
 	}
 
 	if (xsk_frames)
-- 
2.47.3

