Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797625805;
	b=lNFWZ/Pa3QevF1YHCUqBddjvQpLemtIWT7Rmu7Jpat8Dh9o2jEBK4Wqy8Da9eTdl4aay
	 DUqMzD5E7JdgedAExWLqNJj9jLZXJLMkB9saaMgAAkbHw441HjZwMKWhzIst8MOxwwRZl
	 31F0/2eFQmjrYZTd5MMpYFV9FDIGcVeBA8JizzpPYKtqV+P4ChMoQh+wnW5i59h1MeRD/
	 4Ay6QR1hj/Kl4c4ZS+J6xRqPf/ji+AM7KaXYLL6FekfLVILk9+md1C23+LPebQcWRKthI
	 /dm1PfYu6qGzus63Ux5uV9YoHBgwMfk8lXfEHKtekqu4gza7GJZrZI3JICujNylg9Ng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797625805;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=tzg06fCdYmxFp0+PhmF6yVvy0gAzVSV4h63f/jtZmTA=;
	b=ftWB8ilOxOCxyT+E+cH+WsONivUzHrxoTI14Sgb9IQaJWFijKgSIis5QVGOzjOXUTfKt
	 XRnJGTMdT4j5qCLoybi6MsgijH71Mc9BronxWmC0bhNDIfQwFwytXTHxa3FzUTpXUjMm9
	 ISDYixU6aUA0GertVcZXiBgV9AKOLvkKeGUYoWdGq+x2/eO6phlZ0SrxvfJPfJN3vQEJz
	 cI6uaCrDm2Hco0vew09zgKwMsq0b4hTHAqF7pTgkwZEwken72DCOEFvUPPq9X0hk6DSLL
	 /ENGrMH+q+eqOlApZLRgqivG3mg4cDMjNMvxYUd9GYv5P1+QAOXUMmNIk+wfsd9GQNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=t0.technology;
	spf=pass smtp.mailfrom=t0.technology;
	dkim=pass header.d=t0.technology header.i=@t0.technology header.a=rsa-sha256 header.s=google header.b=SnX2+pqL;
	arc=none smtp.remote-ip=209.85.214.174
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com [209.85.214.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8C18606A333
	for <bpf@vger.kernel.org>; Fri, 18 Dec 2026 20:30:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8C18606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=t0.technology
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=t0.technology
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=t0.technology header.i=@t0.technology header.a=rsa-sha256 header.s=google header.b=SnX2+pqL
Received: by mail-pl1-f174.google.com with SMTP id d9443c01a7336-2f020d0169eso13298535ad.0
        for <bpf@vger.kernel.org>; Fri, 18 Dec 2026 12:30:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=t0.technology; s=google; t=1797625804; x=1798230604; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tzg06fCdYmxFp0+PhmF6yVvy0gAzVSV4h63f/jtZmTA=;
        b=SnX2+pqLz4HfZ4nAUoYdSNGavFTkBCCpT3uccpBALSjvFF32wKsjH6qHm7vRIbq3xc
         YivgafRMhskTJBPRKLbvlmbhf6oGGhgH4aQrYDHqePqVrxJvDTyNMIGc7pnzviVIp2vx
         11NB3UD2dgtL2AHvGKzTq+mhv3+qEKO3oYMg5hOXx230sdX3ftaKAy0u9w6XXZNTsBv3
         jkwZ783z58anWHNmFrSWumANXnTJ3UGV66PNwkbeK2nYrUXQa22CSrEjN5SW9n9yk1IH
         eZC6ME9sRVoPM0N4mZDzoWL6jrIqw9Zv75yHHFypI+heTaonNSxN1V+HOHvR9TztFKTA
         jHVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797625804; x=1798230604;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=tzg06fCdYmxFp0+PhmF6yVvy0gAzVSV4h63f/jtZmTA=;
        b=RpiymK4xtVh/p1yoX8uDIruqPzadig/Mh44RjobWQHN2xloYsI+fu3YD5yLZinjuxi
         91GH41xgPuNXmeyyP5reEpBJqel0sc7jvbzPdXxm9QsqXnnISdkAdQh0xhzNkdspBqkv
         GlfVq63x6cqu/lDNdIzwLwJ/YmF+AKi17e4sPkLtbeebHRADHr2VV7lvGojkocngC6xJ
         n/76yR9LI+7WK6YS51809D66PUcGm8YcSCYeqSNU2oRKMfO8GSgPuR6swAkhQbNFL/VY
         Vh+z3AuB8L/i8G8RV3s3ZZ/ha4gTYKhzCw/F0AVtmvnE/IocIwtFN45Wh6LTdpQZko32
         SwnQ==
X-Gm-Message-State: AB4q+uFnkgxf8ehDtTOeDEkwENPbp17KLBuOSOmaZ9/fmf447Z3tlg0S
	9UoEw4zcxin7lQi2Rfz8LS4FVLOerNPKK9512IAE4euzFRgGAVIALXNV2Xacywb5yDw=
X-Gm-Gg: AZFdTZd35nrsjjdbEVtv3/25hRCKP4U48+LXipNx2U4m/6TD7O1h5APAo2ix1Cv7s7A
	IpNH+j1p19pGV0Y+SwGEgdzZfUlJKZ2OPvuSR20BGID3trMi2g9pUQDtNp+WOYdzF1KaVjI7Nbn
	5TdLRdN9KShcGKbosthTvvxAKPK/bGVX3EuvoTxGN/IF6FlPUZW5M5AEN76YfwGS/BskfrOAp6p
	roLi2EWI8oF1DgisooMBbnv9b5Q0mq2LKv2Dae1qwgyaEV94qc2YpVYGHCtGrJCaRlVfIT98Tot
	UoUOD3KY/DWBDF4k3AA7TWWIoLzFCy41+kmUSS/h3YTl7s5OteiMBZ8zAV47ahUCFi5+/gNcFzE
	xmAmBlwSZ38h2R9E69cypG+VUPZnkSCAlROBy0GhM6neUt/xEO/dKl5AEnGCxiB/3OMqoh8TOjE
	yvkWdJyxaEvHwtg2H1N630Ub66dmwgtBejK9fX4zDFjppIoAsALdbifG90w+ATeXmVynOjnBO6a
	H5Zm/9/QLKwMb0jYlwQOrt8KMN8kD4tMky6sfeR1ifL91BDNzTlD6rubm9DsJdjbyatTBeYHY3A
	7Y9bgJmIDyuKRDFNIzMe7QkGPMwM49Hu58h9QF1HOWc/WLptWEIRpwrJvf3d5VlVKZLxUrHtmcP
	MgtKc9a9+WuFW7Q==
X-Received: by 2002:a17:902:cf42:b0:2e5:54b9:6b5c with SMTP id d9443c01a7336-2f548eb9209mr58686575ad.20.1797625804197;
        Fri, 18 Dec 2026 12:30:04 -0800 (PST)
Received: from spillway.. (d75-157-214-184.bchsia.telus.net. [75.157.214.184])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f56332eeedsm28897025ad.22.2026.12.18.12.30.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 12:30:03 -0800 (PST)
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
Subject: [PATCH net v3 3/9] i40e: fix cleanup of multi-buffer XDP frames on AF_XDP Tx rings
Date: Fri, 18 Dec 2026 13:29:57 -0700
Message-ID: <20261218202953.3275-14-gsmecher@t0.technology>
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

