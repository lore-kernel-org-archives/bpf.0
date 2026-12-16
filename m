Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797447389;
	b=M2RQuoX7224LPL3orbOb4GFShC1r1zP7wj03geUz7SW2gAvgTa+Rdcwxx1wXOFvNWPtR
	 sLLSxmVpxlfU7ql/MA2Dej0TfVgbtrSapXVfwOWj6dFSI8JJcmp3mnme6pj5Q3qAqNmql
	 2MVbXVg3PddcLHyXHCeK/CZ22fm33NcJlaws8WitqUHYJUWBg9QMkvmu6ZcvlwHfQFUIC
	 q7hAvmNzk4FTkcxb0qyTrwPJu9Zn3QNithL+GQHsMIiEOTljqVl9+upvc3I2qrjbYGA/U
	 kOHHiuNcCwGQEtSa4+aJqwxLZ4VDJ4YKVfKorXq5M0/5rnBxWs8w4PeHyeP8+XhvjXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797447389;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=gMWIHWQKAwv1LkqPyqmmsPw8x3PV+GuUvRqa0zske9w=;
	b=v3JWCpyLZpq4TgG0I+Ah8R8N279z/HhsrEQ3kKF1axdYDpVm3W6U0QnZcXUHF5TFo8zC
	 2bTNdVwyV/yUa/vgYAPSte4cdZe4E5Nz14yl2AtBlE7s3Krq06pfz5oCZCFTQwHUKl2A+
	 f4iw2OERHNRGwwFnmjRbTBJNW1y+Ls3T1F9cqodcCYeixZY5MIQkxylTwznVYkuCVJ9HV
	 O4XtV6PqfqpYytjsFR8bd19e6Gx6DYbzMwdi4WWwYKGE5PJe0SMfhQQ5Cm2PtqgI80/r7
	 rOJH8niOuRUHtAHl1r1LFlxBrYdLWFio8fViwCG29mWdHc4Jb0LJQrP84J5Yk2NMWHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=t0.technology;
	spf=pass smtp.mailfrom=t0.technology;
	dkim=pass header.d=t0.technology header.i=@t0.technology header.a=rsa-sha256 header.s=google header.b=J4TVLxXI;
	arc=none smtp.remote-ip=209.85.214.178
Received: from mail-pl1-f178.google.com (mail-pl1-f178.google.com [209.85.214.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DB24606A33C
	for <bpf@vger.kernel.org>; Wed, 16 Dec 2026 18:56:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1DB24606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=t0.technology
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=t0.technology
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=t0.technology header.i=@t0.technology header.a=rsa-sha256 header.s=google header.b=J4TVLxXI
Received: by mail-pl1-f178.google.com with SMTP id d9443c01a7336-2f046b0adc0so14429915ad.1
        for <bpf@vger.kernel.org>; Wed, 16 Dec 2026 10:56:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=t0.technology; s=google; t=1797447388; x=1798052188; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=gMWIHWQKAwv1LkqPyqmmsPw8x3PV+GuUvRqa0zske9w=;
        b=J4TVLxXIfnlyJPDJs3F5RPtcSm9q0DXAREQlkx/QwvEBt7sc5N96g3s47DzOtVPcYJ
         /wIr3tu9gL/wR+sISbPe1YZkITNERuLABSrPbKvw6MmI0jUqXHSeV4w69KUOjpntGJ5Y
         TwS4UoDwTQuWjB0QPQkCppj2LawJrZEdS0nGWLcLqt2DP4pxJd1Gr5CUgSWoSiCfL/aG
         akvP8rlqX79dgMvdxqiBFCw7DfRgu5TD6c2MiU0mEjHz9AHwpOAYxrGj1pJtzXOJokIx
         WYjHt5N4g6yR35pg7rrYcfrs1KIsMxJi2oX+kQ7JNsMklvpDXDKfJwYSP8IRoIxprbVA
         +zOw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797447388; x=1798052188;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=gMWIHWQKAwv1LkqPyqmmsPw8x3PV+GuUvRqa0zske9w=;
        b=KNVyf10KGziZAC6ETn2Nwbtzyft7pgejtoxHdSOwUKPvXPNJiz+rwJrRCElp59/88U
         Hmqtw0/JGZj9s9SXYHUvKG3nCf0cEcLxza1Hlbitm2jhy/C6vuh2KwyAIjTLrmcY5f8s
         Yh8AWAz8UVntquCnCSq5JdrLJk14CfEJrWBllLVYu38ucJUmJEOwgRamyUwjqo/DKsNT
         Roqe2OVaawDbY2loHXFZtrAJ7P7uSgv3WXs5wwyRb/6qyt2gR+kw8GD2ARynoRTn6Pjq
         t0y63dmgvgdNPpVI9+bQitHs5QOFkFE3fV7I4Yf0VBv0ZBpWlepOWnCwxmgq4dzosnPX
         SG8g==
X-Forwarded-Encrypted: i=1; AL+hErEzo+OQNUvyGczPhYJAdTC+w65I7eO9RK5nD8GnAoRc4Ak5w7iJJp70ZgFdnTbFPB+5TME=@vger.kernel.org
X-Gm-Message-State: AB4q+uECe7/s8OXcMtAx/Kn06oHbT417sv4CvIUJj9AilvvtIzbCJUHI
	6ENz1uLzR6rk5iuoFUmIIRUvp9eyIY7bNoQNoBrxtw2XDs85xURCEckH+QoUgAwQi3/mS4cWpX3
	1pBTnjkc=
X-Gm-Gg: AZFdTZe664uismUt6wImiXo4XgcGA5wtGeDVhHiU0vYuUWX9W4xZbk1PXOWHcF9jPa0
	vR9BGVGwSz9zYfESh0QN0vq/MDO5HYQ9kZRB+L4UBqjBER46tKLd8uVVw3w5j8+NzOzuCFmd3FC
	MHvZH4WIj3c8WxjMqkHiJJ2hwuUdMSvO1vHA3myfXZozluCQ4pTK8JWvCUYoqwco9PWYNzqS5uO
	U8191EQ7a+0ucYAZ7ydyR7go4IZO69n50HCwqmoWRui34DEQjekARe+11jOsmoJ2pMaiCJIEqRt
	/hoexISXEN6DKpOnWknPXlhBucAHa9Nx8Cj4dKqJdrCoudlyh9YuwCAjOm/24srn/3XRJwrzzx+
	GUAcn+xKlA0wg3n1iKxs8mV1yFR7DpmwHfdVVcBPfigbWHKsVvNnjKveiYMuQBfzLjJ7N9ALBEx
	XGeLdMFGsTuT/XMdN/lGR4YlyoWOnG7Jp+dD/gfug/iqVXzipxvR5UOcUPazc2jMyBXjrXyo3SD
	9SRUWQyX7Jqnp5gWNzoer7h/4YLmMcRY6muXW1eHO3GCGAMPQNs2/113/X+Hzb/uLfmMFQM3uQg
	vZjM5yt/5ccH0YPcxUAkYNAz5/8o9mFK8j6jaiadr5cVsU3YJBYppfc5SzfMJrzWMKX95VG1b9Y
	yLUfiNWzx6dZ46w==
X-Received: by 2002:a17:903:1b0f:b0:2ef:e9df:2432 with SMTP id d9443c01a7336-2f51f26006bmr32649285ad.68.1797447388418;
        Wed, 16 Dec 2026 10:56:28 -0800 (PST)
Received: from spillway.. (d75-157-214-184.bchsia.telus.net. [75.157.214.184])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a66903sm53914515ad.39.2026.12.16.10.56.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 10:56:28 -0800 (PST)
From: Graeme Smecher <gsmecher@t0.technology>
To: gsmecher@t0.technology,
	bpf@vger.kernel.org,
	netdev@vger.kernel.org
Subject: [PATCH bpf 3/9] i40e: fix cleanup of multi-buffer XDP frames on AF_XDP Tx rings
Date: Wed, 16 Dec 2026 10:56:16 -0800
Message-ID: <20261216185622.5655-4-gsmecher@t0.technology>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261216185622.5655-1-gsmecher@t0.technology>
References: <20261216185622.5655-1-gsmecher@t0.technology>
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

An XDP frame with frags uses one descriptor per buffer, but only the
first has tx_bi->xdpf set. The cleanup for rings with an AF_XDP socket
treats the others as AF_XDP descriptors: it reports bogus completions to
userspace and never unmaps the frags.

Clean all of a frame's descriptors together.

Compile-tested only.

Fixes: fe63ec97e394 ("i40e: add xdp frags support to ndo_xdp_xmit")
Cc: stable@vger.kernel.org
Signed-off-by: Graeme Smecher <gsmecher@t0.technology>
---
 drivers/net/ethernet/intel/i40e/i40e_xsk.c | 71 +++++++++++++---------
 1 file changed, 42 insertions(+), 29 deletions(-)

diff --git a/drivers/net/ethernet/intel/i40e/i40e_xsk.c b/drivers/net/ethernet/intel/i40e/i40e_xsk.c
index 5f5f33b2a097..8e38b124d625 100644
--- a/drivers/net/ethernet/intel/i40e/i40e_xsk.c
+++ b/drivers/net/ethernet/intel/i40e/i40e_xsk.c
@@ -622,19 +622,38 @@ static bool i40e_xmit_zc(struct i40e_ring *xdp_ring, unsigned int budget)
 }
 
 /**
- * i40e_clean_xdp_tx_buffer - Frees and unmaps an XDP Tx entry
+ * i40e_clean_xdp_tx_frame - Frees and unmaps an XDP frame
  * @tx_ring: XDP Tx ring
- * @tx_bi: Tx buffer info to clean
+ * @ntc: index of the first descriptor of the frame
+ *
+ * Returns the number of descriptors used by the frame.
  **/
-static void i40e_clean_xdp_tx_buffer(struct i40e_ring *tx_ring,
-				     struct i40e_tx_buffer *tx_bi)
+static u32 i40e_clean_xdp_tx_frame(struct i40e_ring *tx_ring, u32 ntc)
 {
-	xdp_return_frame(tx_bi->xdpf);
+	struct i40e_tx_buffer *tx_bi = &tx_ring->tx_bi[ntc];
+	struct xdp_frame *xdpf = tx_bi->xdpf;
+	u32 i, nr_descs = 1;
+
+	if (unlikely(xdp_frame_has_frags(xdpf)))
+		nr_descs += xdp_get_shared_info_from_frame(xdpf)->nr_frags;
+
+	tx_bi->xdpf = NULL;
+
+	for (i = 0; i < nr_descs; i++) {
+		tx_bi = &tx_ring->tx_bi[ntc];
+		dma_unmap_single(tx_ring->dev,
+				 dma_unmap_addr(tx_bi, dma),
+				 dma_unmap_len(tx_bi, len), DMA_TO_DEVICE);
+		dma_unmap_len_set(tx_bi, len, 0);
+
+		if (++ntc >= tx_ring->count)
+			ntc = 0;
+	}
+
+	xdp_return_frame(xdpf);
 	tx_ring->xdp_tx_active--;
-	dma_unmap_single(tx_ring->dev,
-			 dma_unmap_addr(tx_bi, dma),
-			 dma_unmap_len(tx_bi, len), DMA_TO_DEVICE);
-	dma_unmap_len_set(tx_bi, len, 0);
+
+	return nr_descs;
 }
 
 /**
@@ -647,9 +666,8 @@ static void i40e_clean_xdp_tx_buffer(struct i40e_ring *tx_ring,
 bool i40e_clean_xdp_tx_irq(struct i40e_vsi *vsi, struct i40e_ring *tx_ring)
 {
 	struct xsk_buff_pool *bp = tx_ring->xsk_pool;
-	u32 i, completed_frames, xsk_frames = 0;
+	u32 i, nr_descs, completed_frames, xsk_frames = 0;
 	u32 head_idx = i40e_get_head(tx_ring);
-	struct i40e_tx_buffer *tx_bi;
 	unsigned int ntc;
 
 	if (head_idx < tx_ring->next_to_clean)
@@ -666,18 +684,17 @@ bool i40e_clean_xdp_tx_irq(struct i40e_vsi *vsi, struct i40e_ring *tx_ring)
 
 	ntc = tx_ring->next_to_clean;
 
-	for (i = 0; i < completed_frames; i++) {
-		tx_bi = &tx_ring->tx_bi[ntc];
-
-		if (tx_bi->xdpf) {
-			i40e_clean_xdp_tx_buffer(tx_ring, tx_bi);
-			tx_bi->xdpf = NULL;
+	for (i = 0; i < completed_frames; i += nr_descs) {
+		if (tx_ring->tx_bi[ntc].xdpf) {
+			nr_descs = i40e_clean_xdp_tx_frame(tx_ring, ntc);
 		} else {
+			nr_descs = 1;
 			xsk_frames++;
 		}
 
-		if (++ntc >= tx_ring->count)
-			ntc = 0;
+		ntc += nr_descs;
+		if (ntc >= tx_ring->count)
+			ntc -= tx_ring->count;
 	}
 
 skip:
@@ -764,22 +781,18 @@ void i40e_xsk_clean_tx_ring(struct i40e_ring *tx_ring)
 {
 	u16 ntc = tx_ring->next_to_clean, ntu = tx_ring->next_to_use;
 	struct xsk_buff_pool *bp = tx_ring->xsk_pool;
-	struct i40e_tx_buffer *tx_bi;
 	u32 xsk_frames = 0;
 
 	while (ntc != ntu) {
-		tx_bi = &tx_ring->tx_bi[ntc];
-
-		if (tx_bi->xdpf)
-			i40e_clean_xdp_tx_buffer(tx_ring, tx_bi);
-		else
+		if (tx_ring->tx_bi[ntc].xdpf) {
+			ntc += i40e_clean_xdp_tx_frame(tx_ring, ntc);
+		} else {
+			ntc++;
 			xsk_frames++;
+		}
 
-		tx_bi->xdpf = NULL;
-
-		ntc++;
 		if (ntc >= tx_ring->count)
-			ntc = 0;
+			ntc -= tx_ring->count;
 	}
 
 	if (xsk_frames)
-- 
2.47.3

