Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797878399;
	b=Uk/BTylI7cDvr2S594tHmLFBGwN80UX2RyJkIc6yE1kasBNBR8052Mw6Ozb94D5qhxnK
	 +E4jdLzJWoQplLL6lYa8SB5143tjeBIXOv0wQQhQ7q+PxSz9ebnilTDE6OoaVH2Nhk/L5
	 xV/dv5Hqpcvh/4GBX414byyW2Uvk3e4HaeVNcmQPXe9tQVAkTwKeX+6zv4hbQGLMZMNse
	 tKHHW83989oAwjY5QZTc98e6RSE2Lflnl03asVSb3ErfQ1aJXVuxLDwMF1yCV39HjQh6I
	 dzgJsRFOPoGUx+ex6u4cY05kxhhxtnpq2rUzyOe7Xx2YknQZ4SDZCDgSXmEh1UTy8sQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797878399;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=8RzT9O3bRS1UejGOHhg2Hw12jo0EWj5+Qs9cnS/v0dY=;
	b=KwQ2sieWAkwWdAddS+upvVvg3Agp5hioB33DwDiGCo10HnV7gPI3hqmUWFJEtKtNZfYL
	 YD4ZU6+XL6wI/01lXEP4o1ub2hnrnf8uOdn5k88QdiJoH/tlCt+VejODq1sik12et2ZjE
	 xdEcbK6u+zXpU5EDVIQqQsbT5HVbLDkxBi1UwnhgI2hnFQk6a5wJo6ofaAlwUSYE/rlKf
	 2jjOhjlt8Q1V1JD7kK5pi1b+LaBeTKuDqDipcNuVbxHYOAAm9b3cOkf9lkqTeBMKgD1bK
	 IIKtBFuopuxNXFfZvYZXFTDr2eXJRwU8ATssaBKQdF9nUGRp85DjtMnUSfUMQ3vEI2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=t0.technology;
	spf=pass smtp.mailfrom=t0.technology;
	dkim=pass header.d=t0.technology header.i=@t0.technology header.a=rsa-sha256 header.s=google header.b=ce34eRvD;
	arc=none smtp.remote-ip=209.85.210.169
Received: from mail-pf1-f169.google.com (mail-pf1-f169.google.com [209.85.210.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC6916085E10
	for <bpf@vger.kernel.org>; Mon, 21 Dec 2026 18:39:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EC6916085E10
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=t0.technology
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=t0.technology
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=t0.technology header.i=@t0.technology header.a=rsa-sha256 header.s=google header.b=ce34eRvD
Received: by mail-pf1-f169.google.com with SMTP id d2e1a72fcca58-8b4c8b51b58so19727b3a.1
        for <bpf@vger.kernel.org>; Mon, 21 Dec 2026 10:39:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=t0.technology; s=google; t=1797878398; x=1798483198; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8RzT9O3bRS1UejGOHhg2Hw12jo0EWj5+Qs9cnS/v0dY=;
        b=ce34eRvDDJqYjs6mK2rIorPnIIT7lg2cW3Praucmy437dn+xHbBaosfFrnOM0TfJDM
         ZUnl/I17+uofQ0nkj+HMrUKAuIqIcaIjBnNosgUZG8NOA++VMo5qYSZHnDmBAMJyyov1
         S823WINlPvX+Pu0i+/3kAItaDOQEL2fz4+4ncTsjJhOoaBH49ITa8fakoQxQFsOi7/TT
         JpYWiGlMtLIfIvvtJe33NiCNc46FJPClRmh6NzREUMGWWDw5sYDI8+cFvAjG7dB9xvg6
         sxoH2ViWKKSVaYgXmCIKvxL5+mSQCKdLwzBvGb7dkFPkxc7T2XlBe+llCRGEJFNmWgKC
         NwYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797878398; x=1798483198;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=8RzT9O3bRS1UejGOHhg2Hw12jo0EWj5+Qs9cnS/v0dY=;
        b=WSCW7FpqxqG3Y3jPPyB7P85fYsd8oVPNsb59tJ81i3YNsgzHBwLiDwVpc6K+FKC6O9
         +owkAEU4VF2YEGx8ZrZ+LPaa3aRiLWsshGiChBlNKwLvwmnnuRAtPv5cZMqrSn76qVVL
         XLKqjdHVGNC1AIBUgOLorgpjnWFX2K6l+AsM42vtYqJtnIgdA2wIKUI2vI7c4XF7O2Qk
         Eqj8yl+W0vALgxfRr84zB6dO+HDv+TpvMXtWRJOLW8f17lUESl4GoIS5Pn1JJu5H3H/o
         RzwU6fKko1zqfJ+i9Z58psyD1/FU3IlpKU6qOfkheuAPW4ouzVqVvrwMmkr9zG04iTUi
         poBw==
X-Gm-Message-State: AB4q+uEuPNyVdV5P9AmX//Oe8Ws5nBKTgtWsEHJhmfiA5f4+0EyzW2tE
	JV6voKN5BKn3PDtIN9nQC/dn5NiwMjgY38XW1Z8vFlg331MAv1a9C7K1SIky3sjVq0E=
X-Gm-Gg: AZFdTZezUz4xvR1WZlxkB4OMLBhJ8Wrmd7gJc52snT4bkI5rBa2UzZDBUc1sinl+oBB
	wJ+YHauJeGLTIvMyd7IsriqEBe6t9ed+CCVr1OiqbywU1c2MBx55ByLRVlfeeYqbSgnUhDloFK0
	cKGYFsSwMcFo4zTv2pyhDT6XbhbYzkIkUmw1N6bvj0hD12/dpAbuI/wiEjf8uZFL8hr86GX8PlI
	FXGFnUvf1xeslKMnQhHEq7JFXMX2zCuVgN5SsFM0brTVKHn150PaYx5EiNwmuY80Kmm74gHFFG1
	8awEBKQ52CsJN6eB6a4Z0GeRNghbJlP0zmDGy8wYptvEdp+FK4zgPlBeXcl5aEmbEB/pZyoorkn
	BumNahHqt+TTzlkmzz5IMRQM35OG2qnvmAls7ASI5oSxGw5AnYk/HK8opDQPdb3oujI/jEU9e6s
	CDJu508f68UQMqaymJHTUb3e5NlqhzFXXkFxT6FfyZfpkvmwTW/sGpvLwIKBPHZ3tctMaD4SmLf
	YNukoGrd78zrOiWhq7ilzgia5Yn776+3PF4HwI1gByJxKKSCMWWvsoXJJ4Zuj2LXG68vnkZczJl
	oXU2DMEAOOkTl+E9zik508i9pqxh57QtDmIC1CiqeB2WzjPU3SLxlN4129+fPSlWTVmZ8pZCfwY
	0zO5DhyNdpxer3Q==
X-Received: by 2002:a05:6a00:a243:b0:8e1:b5e7:a95a with SMTP id d2e1a72fcca58-8f246112210mr5997568b3a.35.1797878398342;
        Mon, 21 Dec 2026 10:39:58 -0800 (PST)
Received: from spillway.. (d75-157-214-184.bchsia.telus.net. [75.157.214.184])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24626d04dsm6314713b3a.37.2026.12.21.10.39.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 10:39:57 -0800 (PST)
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
	Philippe Schenker <philippe.schenker@impulsing.ch>,
	Sergey Temerkhanov <sergey.temerkhanov@intel.com>,
	Aleksandr Loktionov <aleksandr.loktionov@intel.com>
Subject: [PATCH net v4 9/9] ixgbe: fix cleanup of multi-buffer XDP frames on AF_XDP Tx rings
Date: Mon, 21 Dec 2026 11:39:37 -0700
Message-ID: <20261221183927.15351-20-gsmecher@t0.technology>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261221183927.15351-11-gsmecher@t0.technology>
References: <20261221183927.15351-11-gsmecher@t0.technology>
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
ndo_xdp_xmit can run on another CPU and reuse the frame's slots as soon as
next_to_clean moves, so publish both ring indexes with release semantics.
This does not make a ring shared with ixgbe_xmit_zc() safe; that needs a
lock and is an older bug.

Tested on X520 by redirecting 1000 and 3014 byte frames to a ring with an
AF_XDP socket.

Fixes: 470bcfd6039b ("ixgbe: add xdp frags support to ndo_xdp_xmit")
Cc: stable@vger.kernel.org
Signed-off-by: Graeme Smecher <gsmecher@t0.technology>
---
 drivers/net/ethernet/intel/ixgbe/ixgbe.h      |  8 +-
 drivers/net/ethernet/intel/ixgbe/ixgbe_main.c |  8 +-
 drivers/net/ethernet/intel/ixgbe/ixgbe_xsk.c  | 92 +++++++++++--------
 3 files changed, 65 insertions(+), 43 deletions(-)

diff --git a/drivers/net/ethernet/intel/ixgbe/ixgbe.h b/drivers/net/ethernet/intel/ixgbe/ixgbe.h
index 9b8217523fd26..62a8a2d3c1f49 100644
--- a/drivers/net/ethernet/intel/ixgbe/ixgbe.h
+++ b/drivers/net/ethernet/intel/ixgbe/ixgbe.h
@@ -561,12 +561,18 @@ static inline __le32 ixgbe_test_staterr(union ixgbe_adv_rx_desc *rx_desc,
 	return rx_desc->wb.upper.status_error & cpu_to_le32(stat_err_bits);
 }
 
+static inline u16 __ixgbe_desc_unused(const struct ixgbe_ring *ring, u16 ntc,
+				      u16 ntu)
+{
+	return ((ntc > ntu) ? 0 : ring->count) + ntc - ntu - 1;
+}
+
 static inline u16 ixgbe_desc_unused(struct ixgbe_ring *ring)
 {
 	u16 ntc = ring->next_to_clean;
 	u16 ntu = ring->next_to_use;
 
-	return ((ntc > ntu) ? 0 : ring->count) + ntc - ntu - 1;
+	return __ixgbe_desc_unused(ring, ntc, ntu);
 }
 
 #define IXGBE_RX_DESC(R, i)	    \
diff --git a/drivers/net/ethernet/intel/ixgbe/ixgbe_main.c b/drivers/net/ethernet/intel/ixgbe/ixgbe_main.c
index b9496f0bee131..cc99d537d725b 100644
--- a/drivers/net/ethernet/intel/ixgbe/ixgbe_main.c
+++ b/drivers/net/ethernet/intel/ixgbe/ixgbe_main.c
@@ -9321,8 +9321,11 @@ int ixgbe_xmit_xdp_ring(struct ixgbe_ring *ring,
 	union ixgbe_adv_tx_desc *tx_desc = IXGBE_TX_DESC(ring, index);
 	u32 cmd_type, len = xdpf->len;
 	void *data = xdpf->data;
+	u16 ntc;
 
-	if (unlikely(ixgbe_desc_unused(ring) < 1 + nr_frags))
+	/* Pairs with ixgbe_clean_xdp_tx_irq() */
+	ntc = smp_load_acquire(&ring->next_to_clean);
+	if (unlikely(__ixgbe_desc_unused(ring, ntc, index) < 1 + nr_frags))
 		return IXGBE_XDP_CONSUMED;
 
 	tx_head->bytecount = xdp_get_frame_len(xdpf);
@@ -9369,7 +9372,8 @@ int ixgbe_xmit_xdp_ring(struct ixgbe_ring *ring,
 	smp_wmb();
 
 	tx_head->next_to_watch = tx_desc;
-	ring->next_to_use = index;
+	/* Pairs with ixgbe_clean_xdp_tx_irq() */
+	smp_store_release(&ring->next_to_use, index);
 
 	return IXGBE_XDP_TX;
 
diff --git a/drivers/net/ethernet/intel/ixgbe/ixgbe_xsk.c b/drivers/net/ethernet/intel/ixgbe/ixgbe_xsk.c
index 37ca74862331d..6bfe5c113d377 100644
--- a/drivers/net/ethernet/intel/ixgbe/ixgbe_xsk.c
+++ b/drivers/net/ethernet/intel/ixgbe/ixgbe_xsk.c
@@ -446,57 +446,75 @@ static bool ixgbe_xmit_zc(struct ixgbe_ring *xdp_ring, unsigned int budget)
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
 
-	tx_ring->next_to_clean = ntc;
+	/* Pairs with ixgbe_xmit_xdp_ring(): the slots are clean before reuse */
+	smp_store_release(&tx_ring->next_to_clean, ntc);
 	ixgbe_update_tx_ring_stats(tx_ring, q_vector, total_packets,
 				   total_bytes);
 
@@ -544,22 +562,16 @@ void ixgbe_xsk_clean_tx_ring(struct ixgbe_ring *tx_ring)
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

