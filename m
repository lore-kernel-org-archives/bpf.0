Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796799581;
	b=vetXvla0UH+LV0b1MGAzODqBxjRycDMU+9xReG+Zb1LZ13TC3zkm8cMl9lco0/P6sKy7
	 P0hiVEe0vHt5EIGALO73nemT7xabe86BXScdPaZTEggCzDZywmmCyDNt4STuqCgtFMV0Y
	 AUsAysuOK/dg3THn7EVh42udB9583KhARoBKuZ2kn8S63PavbuCWTghUgCjf+iuxNHLHo
	 0eqe0jAg5mBbv9UCPUZLxVbOoizMbl3oUpzgvx7znp4I88asChOwhtYflsa35Rx3TXPFy
	 0IblaWBvUJEftFL2oRSxk9KZT5f3Eg++FgUnM+TQJ2wgzAnah3GO3Lvjq1LFU6IxIOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796799581;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=8Kpu+11Hx86Y3qs0NJR7YlRclHqhQKcONAHfKmvx1G4=;
	b=yAr/j9rEvo+8jGzM2Ppl0//nEdHBFT317tfDl6SOU7tq/aIObXR4+SsZb5R3rc3W2xUv
	 8jucWOTxabKz16/9GmaBGCc95xjJ7At+4VPDLnUdFHxm/rDwRQchizfVZ9kTvCHJKcpbl
	 u4AFT3q5hkX6vN4gx4BWRP3M+ptjvAYQoIb7LCUWwdp7ydMpenmIOBqA5WwA0pvT8aIat
	 9wUz3PFzXb+9FI8dFcGTcseWpeWVPqwA1eI2hmmxyHl2w3saHejvrUQxHp4UB9M2Rh11d
	 8Q4bYQOBWXIY8EH8clhrh2SWPntzQNeGKHnqwNfp0HYZxQB1A/PpCG21ekk65L2nPJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CPTE05fm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7690606A697;
	Wed,  9 Dec 2026 06:59:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CPTE05fm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E0C651F0092B;
	Wed,  9 Dec 2026 06:59:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796799581;
	bh=8Kpu+11Hx86Y3qs0NJR7YlRclHqhQKcONAHfKmvx1G4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=CPTE05fmhkWSka6dldFsZbzmUcCbYMZUAfd4z0X1crY7e/Z345nHB/ScW8TY83v8C
	 i3a8za27t4e8pn8XmdzSXUCTtase8GipXKFNlJMqflaqRQYOsTUjsd9MG54xueWLeX
	 +uuOMq2QoRF2oqlopl8Ua0bpQarsZGNzNL7S3rL9noQDhB6579IaR54q07QVqMcCR1
	 Wzfg5bIMtVxMlU85B//LFUoWk/iOlcJupQ0kvEM7y5jSd43CeKjPiJgxCkel9+hcET
	 BVXc9uTKIQSSa2gdhVMJHerEh1Lj0BXuNZkIN88jRiiTzPcO1yqqpjD5j2kanBUf0v
	 f7iOytPt+f4sg==
From: =?UTF-8?q?Bj=C3=B6rn=20T=C3=B6pel?= <bjorn@kernel.org>
To: Magnus Karlsson <magnus.karlsson@intel.com>,
	Maciej Fijalkowski <maciej.fijalkowski@intel.com>,
	Alexander Lobakin <aleksander.lobakin@intel.com>,
	Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Jesper Dangaard Brouer <hawk@kernel.org>,
	John Fastabend <john.fastabend@gmail.com>,
	Andrii Nakryiko <andrii@kernel.org>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	Tony Nguyen <anthony.l.nguyen@intel.com>,
	Przemek Kitszel <przemyslaw.kitszel@intel.com>,
	netdev@vger.kernel.org,
	bpf@vger.kernel.org
Cc: =?UTF-8?q?Bj=C3=B6rn=20T=C3=B6pel?= <bjorn@kernel.org>,
	Simon Horman <horms@kernel.org>,
	Stanislav Fomichev <sdf@fomichev.me>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Jiri Olsa <jolsa@kernel.org>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	intel-wired-lan@lists.osuosl.org,
	=?UTF-8?q?Cl=C3=A9ment=20Lecigne?= <clecigne@google.com>,
	Michal Swiatkowski <michal.swiatkowski@linux.intel.com>,
	Sriram Yagnaraman <sriram.yagnaraman@ericsson.com>,
	Kurt Kanzenbach <kurt@linutronix.de>,
	Michal Kubiak <michal.kubiak@intel.com>,
	Dragos Tatulea <dtatulea@nvidia.com>
Subject: [PATCH net v6 4/4] xsk: Keep the shared info of zero-copy buffers in kernel memory
Date: Wed,  9 Dec 2026 07:59:02 +0100
Message-ID: <20261209065904.1420738-5-bjorn@kernel.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261209065904.1420738-1-bjorn@kernel.org>
References: <20261209065904.1420738-1-bjorn@kernel.org>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A multi-buffer packet received in zero copy keeps its shared info, the
fragment list and its count, in the tailroom of the UMEM chunk of its
head. Userspace may write the UMEM at any time. A forged page, offset
and length of a fragment make xdp_copy_frags_from_zc() copy kernel
memory at an address userspace picks into an skb, and
bpf_xdp_frags_increase_tail() clear memory there. A forged count makes
the next fragment land up to 4 KB past the chunk. This needs
CAP_NET_RAW in the user namespace of the netns, a zero-copy device and
a socket bound with XDP_USE_SG.

Keep the shared info in the buffer pool, which outlives its buffers
and the queues that point to it. One shared info per pool is enough,
as a pool builds one multi-buffer packet at a time. Buffers carry a
flag for this, set again on every reuse, as drivers may clear it.

Multi-buffer pools keep the tailroom they reserved. Handing it to the
device changes buffer sizes, which is left for net-next.

A backport needs the first patch of this series.

Found by an AI code review agent, in its review of another series. Not
triggered at runtime.

Suggested-by: Maciej Fijalkowski <maciej.fijalkowski@intel.com>
Fixes: 24ea50127ecf ("xsk: support mbuf on ZC RX")
Reviewed-by: Maciej Fijalkowski <maciej.fijalkowski@intel.com>
Acked-by: Dragos Tatulea <dtatulea@nvidia.com>
Signed-off-by: Björn Töpel <bjorn@kernel.org>
---
 include/net/xdp.h           | 13 +++++++++++++
 include/net/xdp_sock_drv.h  |  7 +++++--
 include/net/xsk_buff_pool.h |  2 ++
 net/xdp/xsk_buff_pool.c     | 13 +++++++++++--
 4 files changed, 31 insertions(+), 4 deletions(-)

diff --git a/include/net/xdp.h b/include/net/xdp.h
index 07231adfb5f8..d0269a995b16 100644
--- a/include/net/xdp.h
+++ b/include/net/xdp.h
@@ -65,6 +65,10 @@ struct xdp_rxq_info {
 	u32 reg_state;
 	struct xdp_mem_info mem;
 	u32 frag_size;
+	/* Shared info of buffers with %XDP_FLAGS_SINFO_EXT, in the XSk buffer
+	 * pool, set by xsk_pool_set_rxq_info().
+	 */
+	struct skb_shared_info *ext_sinfo;
 } ____cacheline_aligned; /* perf critical, avoid false-sharing */
 
 struct xdp_txq_info {
@@ -81,6 +85,12 @@ enum xdp_buff_flags {
 	 * XDP program is not attached.
 	 */
 	XDP_FLAGS_FRAGS_UNREADABLE	= BIT(2),
+	/* The shared info lives in &xdp_rxq_info.ext_sinfo, not at the end of
+	 * the frame, as userspace may write the frame. The pool builds one
+	 * such buffer at a time, so a consumer that uses the shared info
+	 * later must copy what it needs.
+	 */
+	XDP_FLAGS_SINFO_EXT		= BIT(3),
 };
 
 struct xdp_buff {
@@ -189,6 +199,9 @@ xdp_prepare_buff(struct xdp_buff *xdp, unsigned char *hard_start,
 static inline struct skb_shared_info *
 xdp_get_shared_info_from_buff(const struct xdp_buff *xdp)
 {
+	if (xdp->flags & XDP_FLAGS_SINFO_EXT)
+		return READ_ONCE(xdp->rxq)->ext_sinfo;
+
 	return (struct skb_shared_info *)xdp_data_hard_end(xdp);
 }
 
diff --git a/include/net/xdp_sock_drv.h b/include/net/xdp_sock_drv.h
index a40ad3f90f13..af38cb1d8731 100644
--- a/include/net/xdp_sock_drv.h
+++ b/include/net/xdp_sock_drv.h
@@ -226,8 +226,11 @@ static inline void xsk_buff_set_size(struct xdp_buff *xdp, u32 size)
 	xdp->data = xdp->data_hard_start + XDP_PACKET_HEADROOM;
 	xdp->data_meta = xdp->data;
 	xdp->data_end = xdp->data + size;
-	/* Frags flag is cleared when the frags of a head are released */
-	xdp->flags &= XDP_FLAGS_HAS_FRAGS;
+	/* Frags flag is cleared when the frags of a head are released. The
+	 * shared info stays in the pool, see xp_set_rxq_info(), also for a
+	 * buffer whose flags a driver cleared.
+	 */
+	xdp->flags = (xdp->flags & XDP_FLAGS_HAS_FRAGS) | XDP_FLAGS_SINFO_EXT;
 }
 
 static inline dma_addr_t xsk_buff_raw_get_dma(struct xsk_buff_pool *pool,
diff --git a/include/net/xsk_buff_pool.h b/include/net/xsk_buff_pool.h
index 02e89350faf9..ef4bbf7f66b9 100644
--- a/include/net/xsk_buff_pool.h
+++ b/include/net/xsk_buff_pool.h
@@ -95,6 +95,8 @@ struct xsk_buff_pool {
 	 * destructor callback.
 	 */
 	spinlock_t cq_prod_lock;
+	/* Own cache lines, as zero-copy multi-buffer Rx writes it per packet */
+	struct skb_shared_info sinfo ____cacheline_aligned_in_smp;
 	struct xdp_buff_xsk *free_heads[];
 };
 
diff --git a/net/xdp/xsk_buff_pool.c b/net/xdp/xsk_buff_pool.c
index 5ec092f7cb6f..a7d23548fb9d 100644
--- a/net/xdp/xsk_buff_pool.c
+++ b/net/xdp/xsk_buff_pool.c
@@ -107,6 +107,7 @@ struct xsk_buff_pool *xp_create_and_assign_umem(struct xdp_sock *xs,
 		xskb = &pool->heads[i];
 		xskb->pool = pool;
 		xskb->xdp.frame_sz = umem->chunk_size - umem->headroom;
+		xskb->xdp.flags = XDP_FLAGS_SINFO_EXT;
 		INIT_LIST_HEAD(&xskb->list_node);
 		if (pool->unaligned)
 			pool->free_heads[i] = xskb;
@@ -125,8 +126,15 @@ void xp_set_rxq_info(struct xsk_buff_pool *pool, struct xdp_rxq_info *rxq)
 {
 	u32 i;
 
+	/* Userspace may write the UMEM, so keep the shared info in the
+	 * pool. A NAPI may still run on the buffers, so publish the shared
+	 * info first.
+	 */
+	rxq->ext_sinfo = &pool->sinfo;
+	/* Pairs with READ_ONCE(xdp->rxq) in xdp_get_shared_info_from_buff() */
+	smp_wmb();
 	for (i = 0; i < pool->heads_cnt; i++)
-		pool->heads[i].xdp.rxq = rxq;
+		WRITE_ONCE(pool->heads[i].xdp.rxq, rxq);
 }
 EXPORT_SYMBOL(xp_set_rxq_info);
 
@@ -629,7 +637,8 @@ struct xdp_buff *xp_alloc(struct xsk_buff_pool *pool)
 
 	xskb->xdp.data = xskb->xdp.data_hard_start + XDP_PACKET_HEADROOM;
 	xskb->xdp.data_meta = xskb->xdp.data;
-	xskb->xdp.flags &= XDP_FLAGS_HAS_FRAGS;
+	xskb->xdp.flags = (xskb->xdp.flags & XDP_FLAGS_HAS_FRAGS) |
+			  XDP_FLAGS_SINFO_EXT;
 
 	if (pool->dev)
 		xp_dma_sync_for_device(pool, xskb->dma, pool->frame_len);
-- 
2.56.1

