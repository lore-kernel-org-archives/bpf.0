Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797625812;
	b=o2RJqYwlEcfGA+w3Xh5Y0UNxtqF8mF+OuWcLO5RZwhtuDWtiQQXr4Onlk0JWBbeZimAj
	 jMydNVqs9njGGnAgIywB8CIthpdFFCGKJd3l2uASR2H5nRqWaUviSw/Md3oZLV/aw1yWK
	 580PtZGRA0cFTi9Xj+opdbDpHnUhcjIPx/9CMcNOK85jqkyqLQcsCqoqggtyUW473/2tM
	 juvwmHPSXVNZXKrzAaSx92pL6LwpFN9zOfLMA8jaAA0PEodPKbmu1quj34WITLG/Jh4Ny
	 6np2r1K7M1HaTmvLu4NwfZh0OQdYrS4sH/nmofvXvIe3mgiKQQ1gWk/Jjs+ctkNkGOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797625812;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ooZKkKuEwcVGL9+To/VJizzZhc8rx3+QxcATenKIJgQ=;
	b=Sl8CmxsE7e0z29ClawqS6eI8gSZ7uNdxof01qDJ//U2xREOYIMJepBMsmnvHmozkg0gn
	 A88AuOdE4x3L6nvwJAdxYbqeOU4TkdnrsvT3RIE33vbqQ45Fnlqe9648h0D/kbwzLCmCW
	 Zhb6FLYGz//gA1H4kXI08LceUmUWwTCG8J6aKwZwojKQXX9P2JOAZfL0iC1o4NqO+W0H7
	 0evVF/eFJQE9O5m76v62kTaie7AsaABOTF4VqZrlmifapIflooK175hjhXHH/tlOKQKHy
	 DngpFZMMvHW9JpfFMp27KbNT/rPqzm0e7kiWULcNJG8ylLa5rQ4usBD6dkpwoI9a++g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=t0.technology;
	spf=pass smtp.mailfrom=t0.technology;
	dkim=pass header.d=t0.technology header.i=@t0.technology header.a=rsa-sha256 header.s=google header.b=PiRLgzfj;
	arc=none smtp.remote-ip=209.85.214.172
Received: from mail-pl1-f172.google.com (mail-pl1-f172.google.com [209.85.214.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B6B8606A32F
	for <bpf@vger.kernel.org>; Fri, 18 Dec 2026 20:30:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2B6B8606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=t0.technology
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=t0.technology
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=t0.technology header.i=@t0.technology header.a=rsa-sha256 header.s=google header.b=PiRLgzfj
Received: by mail-pl1-f172.google.com with SMTP id d9443c01a7336-2f53bb01f69so13746105ad.0
        for <bpf@vger.kernel.org>; Fri, 18 Dec 2026 12:30:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=t0.technology; s=google; t=1797625811; x=1798230611; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ooZKkKuEwcVGL9+To/VJizzZhc8rx3+QxcATenKIJgQ=;
        b=PiRLgzfj0yN8PSnE1eukAfG3dwbtLg4ABlq2o2viDtp/Jt2uVmVJrm5c2V+LJzwZQn
         2ybYo6F9KlVCuHnfAaF6AJxYx7kZ7byvSWRk5dZb9puy/39oaf/pDv409E9/kaZaTwQK
         Rdo0SBF1ooineHKiAube2xeR9SQRX47yIBb/Yir3nklkA0kqUTq85nv9UH2ELqIQ1W3V
         fNDfiDtv1K8AMf5h3ejOkncT8mX7GLs1BmMrZWW3AVnfkVX3EKCIAr5nDi3/H2dnjYPb
         1FU19yUCd6Z0Hw20rPl1qUYq/GdFVrvOlkfZvkYzkdHXgMkyvz0awr0lPjt6zrovKayo
         +WFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797625811; x=1798230611;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ooZKkKuEwcVGL9+To/VJizzZhc8rx3+QxcATenKIJgQ=;
        b=yGBq0uak/5zfEhk47OkBE5HNItSdR6kcZpqFwww4C4t7sBWYGh1bb1z1zveUtEbAPS
         eTPsn5chQBjBoIcI/woIjBYtvgraa41bLklRwXAjSKGA5OpQowT7c7/L2BZxNxK4q8MO
         qVQSum0uF8rW5TRaXQQkDNjROGbDDMfyLzPuU/W70hS9Dq3snu6nASEkArxpQa3zRUIH
         wwAHsNXqKiLhUphxlNG/28taXAQIUYSP47p2gqVN3t0PGnD5B9TFOH8ab4aEUAyZKlX5
         ALlCfcfDW4gDNzQ15qmEBE0Dexsml/tGOXgpiudh7cjmBXw67NSDqjNm7uOIm+4MgdmG
         6kuw==
X-Gm-Message-State: AB4q+uHOuhytC1URiymkKWdIbVWN5AlO0tf5aNph5Z0MeUr7F08TLH6Y
	Sv2psbfnIu3mnCFMvB/ZFoijRWoCQrq703CP7F3yolXe4/4ii6lbD11VNsKNTs10RsE=
X-Gm-Gg: AZFdTZf7C0PSXXas1SiZUD4vOwtp1B/WZFJ02XV+L7RRp2YV4+CVgQsDSSuBq8rYFv8
	aHlY6Vus46fByBLYtvvDq5SKzm8BZNpuEB+bB60TF3AlprQvG/9xd/ZmqzhWh3JmBYUazOGAkkQ
	o2ufJw1dB9UFjDiNk1OhypowcaebqYpoc+qLUcu6gXi3tEdF48tq9qXtHCAdiraalEQW8T/dN2j
	lyuRqlOBMqLE+nyA39jWfQEB0CWDazL1gy8yx6C/uy4A0w439K7Rn2VHOsEbAIMOjWB3rWMyms/
	9Cjhg8wb2osE9L/S+Qc4jqQ1Bz8gyKo+f3ToOumYAeIT9iFtC1R3quIfADULgf4mcl7Xwj2TVO2
	JrEUv7lY5nBML6X/RDtgWbz6702dzpCCWGvS8cIR8qq/TiaKPXxgXvHJFSDnS5SXZ1hhRPj7sH4
	8xMUVeHVT5Qx2dnmVixjHtby50hhOGSJq0BKKwSIkhdwG8AqWVwXd47rVjWSSS0WPibrJO7klmB
	HoeJtfnP0udD9/am2DX9jQGOdy7W8ciLInhsUwGBc/nc5c8hznxJkqZybJdnn7si5JxtbEE5zJg
	boQOIxxfkMsrlGXf6lcyUoT7Lx2E+pSOnkhV8BfPq1ZkQpTJc1xv5kyRLo7TU3Po2e8W5YQQ3Li
	OjFBjLu3Xl+ZirA==
X-Received: by 2002:a17:902:e551:b0:2ef:e59b:f562 with SMTP id d9443c01a7336-2f548cab329mr58646985ad.58.1797625811538;
        Fri, 18 Dec 2026 12:30:11 -0800 (PST)
Received: from spillway.. (d75-157-214-184.bchsia.telus.net. [75.157.214.184])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f56332eeedsm28897025ad.22.2026.12.18.12.30.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 12:30:11 -0800 (PST)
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
	linux-arm-kernel@lists.infradead.org,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	Ankit Garg <nktgrg@google.com>,
	Jordan Rhee <jordanrhee@google.com>,
	Philippe Schenker <philippe.schenker@impulsing.ch>
Subject: [PATCH net v3 9/9] ixgbe: fix cleanup of multi-buffer XDP frames on AF_XDP Tx rings
Date: Fri, 18 Dec 2026 13:30:03 -0700
Message-ID: <20261218202953.3275-20-gsmecher@t0.technology>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261218202953.3275-11-gsmecher@t0.technology>
References: <20261218202953.3275-11-gsmecher@t0.technology>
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
 drivers/net/ethernet/intel/ixgbe/ixgbe_main.c |  3 +-
 drivers/net/ethernet/intel/ixgbe/ixgbe_xsk.c  | 89 +++++++++++--------
 2 files changed, 52 insertions(+), 40 deletions(-)

diff --git a/drivers/net/ethernet/intel/ixgbe/ixgbe_main.c b/drivers/net/ethernet/intel/ixgbe/ixgbe_main.c
index b9496f0bee131..6afabdc6c1a19 100644
--- a/drivers/net/ethernet/intel/ixgbe/ixgbe_main.c
+++ b/drivers/net/ethernet/intel/ixgbe/ixgbe_main.c
@@ -9369,7 +9369,8 @@ int ixgbe_xmit_xdp_ring(struct ixgbe_ring *ring,
 	smp_wmb();
 
 	tx_head->next_to_watch = tx_desc;
-	ring->next_to_use = index;
+	/* Pairs with ixgbe_clean_xdp_tx_irq() */
+	smp_store_release(&ring->next_to_use, index);
 
 	return IXGBE_XDP_TX;
 
diff --git a/drivers/net/ethernet/intel/ixgbe/ixgbe_xsk.c b/drivers/net/ethernet/intel/ixgbe/ixgbe_xsk.c
index 37ca74862331d..d9fc5e71475fe 100644
--- a/drivers/net/ethernet/intel/ixgbe/ixgbe_xsk.c
+++ b/drivers/net/ethernet/intel/ixgbe/ixgbe_xsk.c
@@ -446,54 +446,71 @@ static bool ixgbe_xmit_zc(struct ixgbe_ring *xdp_ring, unsigned int budget)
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
+	tx_bi->next_to_watch = NULL;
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
 			    struct ixgbe_ring *tx_ring, int napi_budget)
 {
-	u16 ntc = tx_ring->next_to_clean, ntu = tx_ring->next_to_use;
+	/* Pairs with ixgbe_xmit_xdp_ring(), which may run on another CPU */
+	u16 ntu = smp_load_acquire(&tx_ring->next_to_use);
 	unsigned int total_packets = 0, total_bytes = 0;
 	struct xsk_buff_pool *pool = tx_ring->xsk_pool;
-	union ixgbe_adv_tx_desc *tx_desc;
+	u16 ntc = tx_ring->next_to_clean;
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
@@ -544,22 +561,16 @@ void ixgbe_xsk_clean_tx_ring(struct ixgbe_ring *tx_ring)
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

