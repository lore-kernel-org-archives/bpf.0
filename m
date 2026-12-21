Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797878389;
	b=R93mM5PgrfT1Zo8hds/0JywvIWOxQOUXitmKE0t7s86YObaHb/A+fZ9XCLNbxiWSgFny
	 rcYyFI4hwr7P5VkvijdrMLy5e4bm4bykdXCdzuMgHR2tH5YJKr48eHGVLRkMKr+OSJGM0
	 URRkFIul7JjIz+HMBMrOlm5iKMZ1YrXWTnGLoUoFs+gc5LurH5hS9N6smEdoZZEUB7YZ9
	 mMD3YL/Y6xFJXsl3dEMTdMI+HNQ271NpBXiwhAuCjKy9zPCzKXCO+vQivGiZW6vd1uyug
	 CiPAr/Wk5ChZ7EpkObJQ2KEKz+wWhb0ZogR1pdFgV7wkL2D/yBcxKph0SWXZQzVNhXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797878389;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=tzg06fCdYmxFp0+PhmF6yVvy0gAzVSV4h63f/jtZmTA=;
	b=ZLWn6d5s1gDupMOsAfOL+UdFBNvjxJW8sCEcl2bSY5KOSqRagoIvrATLNHZiRJQQ9bcT
	 0ALLVewSiKahs7zzSSNmrZxpFRJ3REbeCAf6lVKBu9VVLJcx0c9BmTq5j2aG6ad8W6tJY
	 ovknI55Z0LQDgDySONymaAZy369XdNlaNM0t2R4SsTHMrc2mrkWolDqMQ9imlZVNoZQFN
	 7QlGaMsCI2e+eHhxQx6JNElvYZ3oi2q9yZjlOt/4HH5xe/hTLIfAm20ghATee0cPZBBqy
	 1ADTC4HRr17GVUFub/4KknPQrwMYB3KwsikqEsUn9FuiK1d/E//wvBcDBJ4eWZkr1hg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=t0.technology;
	spf=pass smtp.mailfrom=t0.technology;
	dkim=pass header.d=t0.technology header.i=@t0.technology header.a=rsa-sha256 header.s=google header.b=B06BcKhU;
	arc=none smtp.remote-ip=209.85.216.45
Received: from mail-pj1-f45.google.com (mail-pj1-f45.google.com [209.85.216.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E2A16081BB1
	for <bpf@vger.kernel.org>; Mon, 21 Dec 2026 18:39:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E2A16081BB1
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=t0.technology
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=t0.technology
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=t0.technology header.i=@t0.technology header.a=rsa-sha256 header.s=google header.b=B06BcKhU
Received: by mail-pj1-f45.google.com with SMTP id 98e67ed59e1d1-3bba3afdf60so377167a91.0
        for <bpf@vger.kernel.org>; Mon, 21 Dec 2026 10:39:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=t0.technology; s=google; t=1797878388; x=1798483188; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tzg06fCdYmxFp0+PhmF6yVvy0gAzVSV4h63f/jtZmTA=;
        b=B06BcKhU43z6ZmLTv6WYWxorctrMY16qdr4pbQzohZDdlsXPeIpqDkSIKf9NZSW0fu
         W7WEFakt4GgC5yF5ry+x57+qU8wJvsHQVePWByxr3B/SOBbaaEJgZYTf4UOlUCAnRdy4
         hsjyIKyiNBvvt/2BrsmrVMpui8i9fxQvCbsMe8KlMKRuB87E4hNrHyvltiZjOqLLxuEP
         pIkLx7M5gYNlzot3x7kvMKijRsVM94AIkgr6DKuQmhCkba/LxC1s4MRZfkAKnnRDBvW7
         ykBiX+ZvFRS8beaOnGN69aUR1UDg2aDnz4mezi9NRDi48yhRnZ6/s5kOJ9OMcCzz8JgX
         8AqA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797878388; x=1798483188;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=tzg06fCdYmxFp0+PhmF6yVvy0gAzVSV4h63f/jtZmTA=;
        b=FvVKHMBijLAVapAPt03FGhmipFS9Mg4PcDwGLBLjkoyj8ZWlzZuVLyKCopFOyZHJPC
         aRvgsfMWmg99bROQgV4UmWdyr+ntn1cnTO8v74uc5fUz1NanUrdeZYpakr6MxljyvOmo
         Jt8hUtloFOtC3pRLCawG4vVhEY1OXaVP2ImBgMFzVVTqYOq0pz3Rh+Go+y8ywx8dgO6i
         nmllqr8LajV5qOzNsK8acWo0/d1wAuyonPC82RQWNbZHz/s8e2AUDhR/MbHhnkx+3SYg
         mGbFcSaMhcZv1/qIkSNALPvBz0dm/UU8hyjQFiFqOHG7lRIA+Ll7p7jPHTIElUxblRAt
         GS7w==
X-Gm-Message-State: AB4q+uForaW57ePNz7ecqXiYFcGWnCDysOGVz39vLs0mqWv3zTde0fOw
	3Itcu3EEKUed8TpjPBqwkg4jWZigsICvTtXwBIFbVGBQkjooxi6YHorlU7MKBEBGeXY=
X-Gm-Gg: AZFdTZdiKVEymLcbVkLFZbuPO+J+mag3S75h5Wkuqb+zNCCeAtFHJISvomhR3HOsOfb
	y+n84gnKZlkIkWj6dicL5DBdrVdy3DhgDPnT3/tNX+eAqwD0m4BFyrgtzg5GsV12NBaEKmSNjEL
	1QEsERIipBrhoCSbtFSTwn+yOmr0PkAR+X8sI5cIfHjMdu658i3QyAhRDb91TYjkdXerQxFsNPL
	W12o3o/ivfp5tclm3Wqmss/2YaiUXxnL6pcxbTmOFmdpxqLDHHRB36V7AjRx6EvuY6C/g65E2j8
	XjKpNPzLQDvF0vuYSCyfGvCCoqWKFbNnzFfEISxmo699hy9Wb2ZSY9WS+xj0r9pl7zjrzQVRu6K
	kX9eYjZ95bEvJtyRJPcUe1TNBxjbfIF62TQmI7/lFr3g/uqtvY6qfjbQRaFIMzwXBn9f1sVGZJc
	MrpC3jc5LqLrsmLAV5ZzG13E9K/8LaxFm1f7nnvsomEizGmEbUjrQoIg3DbiCIoGcnN288D0IRT
	LH9XjLe/IZl6xwoEJl9b6kQLu6cmsJ2LwABmZPRb8d1lca6gW67Nvcn/42+73/QM2VWZcgJZtyw
	Q3x9XGgS9i0P/n+fRP4clKdoZoyvEgzrJg31shIDU1GdvLQY+9OaMsAXUiYDsZ59Vjdv1e+XTDp
	ADPwmc6Za6TTD/QbKHW1hpTqUqruqF/KYHj4=
X-Received: by 2002:a17:90b:2804:b0:3b9:ba79:fcd0 with SMTP id 98e67ed59e1d1-3b9ba7a017dmr4912896a91.15.1797878388511;
        Mon, 21 Dec 2026 10:39:48 -0800 (PST)
Received: from spillway.. (d75-157-214-184.bchsia.telus.net. [75.157.214.184])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24626d04dsm6314713b3a.37.2026.12.21.10.39.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 10:39:48 -0800 (PST)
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
Subject: [PATCH net v4 3/9] i40e: fix cleanup of multi-buffer XDP frames on AF_XDP Tx rings
Date: Mon, 21 Dec 2026 11:39:31 -0700
Message-ID: <20261221183927.15351-14-gsmecher@t0.technology>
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
index 03dd949a16b5c..ed7976150c17b 100644
--- a/drivers/net/ethernet/intel/i40e/i40e_xsk.c
+++ b/drivers/net/ethernet/intel/i40e/i40e_xsk.c
@@ -621,19 +621,38 @@ static bool i40e_xmit_zc(struct i40e_ring *xdp_ring, unsigned int budget)
 }
 
 /**
- * i40e_clean_xdp_tx_buffer - Frees and unmaps an XDP Tx entry
+ * i40e_clean_xdp_tx_frame - Frees and unmaps an XDP frame
  * @tx_ring: XDP Tx ring
- * @tx_bi: Tx buffer info to clean
+ * @ntc: index of the first descriptor of the frame
+ *
+ * Return: the number of descriptors used by the frame.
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
@@ -646,9 +665,8 @@ static void i40e_clean_xdp_tx_buffer(struct i40e_ring *tx_ring,
 bool i40e_clean_xdp_tx_irq(struct i40e_vsi *vsi, struct i40e_ring *tx_ring)
 {
 	struct xsk_buff_pool *bp = tx_ring->xsk_pool;
-	u32 i, completed_frames, xsk_frames = 0;
+	u32 i, nr_descs, completed_frames, xsk_frames = 0;
 	u32 head_idx = i40e_get_head(tx_ring);
-	struct i40e_tx_buffer *tx_bi;
 	unsigned int ntc;
 
 	if (head_idx < tx_ring->next_to_clean)
@@ -665,18 +683,17 @@ bool i40e_clean_xdp_tx_irq(struct i40e_vsi *vsi, struct i40e_ring *tx_ring)
 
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
@@ -763,22 +780,18 @@ void i40e_xsk_clean_tx_ring(struct i40e_ring *tx_ring)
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

