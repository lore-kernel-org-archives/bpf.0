Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796889187;
	b=s5GXWrLG+zwzGkpp3LPO4X/GA+ye5yphpxJCrZTytuQMHLRz3uow+JgfS2Evoq63nmft
	 0IPc0bwnwYN4vocxlq3WfnV0PzzfllHkI77VbgskNMMP+rHTdP2h+iEpJX1V1RJW+NBgu
	 YX14Yfomz7Ww7OMx3SYYNCgQMiA4N5hy3QAlxM4TcLdAKBzsIJ1TCGUCuRqoGqa72cxeZ
	 o+fY7EkGl1bwknvkj10o9FFuG3skJf9gd6yZHgL710SPOnBUNYM7xe21i8Q88eKhvULA5
	 okJKe6JlyAs/dUkwA5nV/EKr8LzBD34pmkRjZOsCrti//H8fJw32ucLo+CXoK3OWGGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796889187;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=zb7hTvuNjIoxoZBwUEv7KCO+E/fr+BFHomYnDXiM1g4=;
	b=ISc8IohGwwh+SSOusI0WxIc5FjD7Ja0sQpfDEuDGWHZJtBtHDEW8vgA1SJRtfjaAwhTo
	 R4ZYl34uPFSZJ8rbBt8INSyUJMksBjYvdnx1FicJjG8gnQroy+H2i0k27KM8qaDtEes3t
	 qoL/tQXLxSjNVAqIIUN/CwZR+wDeECyVQcV4q7037y1MDh7Sn3fr1oPVCLdGfy8GttXB0
	 hozPkGh5C77tr3bwP2pMy5nsRGIIhPJAkVqY+e1qLPegsKKu/0Kx95IBdHUk/1GfIlXrI
	 PMZ8DLdtqYvQFkYuXuTcPXIjxgjdOCCG05YG6xrkqynDw2OaZip2YBT4bZaVPrHg2Jg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V2L478ZE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E0BE606A31A;
	Thu, 10 Dec 2026 07:53:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V2L478ZE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A97251F0092B;
	Thu, 10 Dec 2026 07:53:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796889187;
	bh=zb7hTvuNjIoxoZBwUEv7KCO+E/fr+BFHomYnDXiM1g4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=V2L478ZEpOWfVgx8YRteZKoiKM990BnziuxFB9hac9ZBXVIGvz8PoBp03z0bx3m4C
	 DqfoAxYeFLNS/BZj3Y2kMil7thn/PVa/dqD2+femXLhVRV7o80NAlfYtYG0vbi6Q6t
	 fn3Y8Mgly3/Ubz7z3xD5Ibze94/WemuQd+hVFuFsJEdnQNk2rMJd95toQBYgrgCTvh
	 6xqgTMEUr0EO+5N8CGxXqISjhZbhDavqewX3uvfVjEIdSazIYR2xPn/7wJ0Sa0+6Ag
	 jO63Bhl7902QbDxFMsAdz+MuHnrilPikaCCZQyZ4oLdJgnYXqyNyVLlUzfSaTnKJSx
	 dXEsmzt54f7fw==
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
	Dragos Tatulea <dtatulea@nvidia.com>,
	Jason Xing <kerneljasonxing@gmail.com>
Subject: [PATCH net v7 4/4] xsk: Keep the shared info of zero-copy buffers in kernel memory
Date: Thu, 10 Dec 2026 08:52:26 +0100
Message-ID: <20261210075229.2611142-5-bjorn@kernel.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210075229.2611142-1-bjorn@kernel.org>
References: <20261210075229.2611142-1-bjorn@kernel.org>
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

Keep the shared info in the buffer pool, which outlives its buffers and
the queues that point to it. One shared info per pool is enough, as a
pool builds one multi-buffer packet at a time. Buffers carry a flag for
this, set again on every reuse, as drivers may clear it. A free no
longer resets the fragment count, as the pool may be building another
packet by then. The first fragment of a packet sets it.

Multi-buffer pools keep the tailroom they reserved. Handing it to the
device changes buffer sizes, which is left for net-next.

A backport needs the first patch of this series.

Found by an AI code review agent, in its review of another series. Not
triggered at runtime.

Suggested-by: Maciej Fijalkowski <maciej.fijalkowski@intel.com>
Fixes: 24ea50127ecf ("xsk: support mbuf on ZC RX")
Reviewed-by: Maciej Fijalkowski <maciej.fijalkowski@intel.com>
Acked-by: Dragos Tatulea <dtatulea@nvidia.com>
Reviewed-by: Jason Xing <kerneljasonxing@gmail.com>
Signed-off-by: Björn Töpel <bjorn@kernel.org>
---
 include/net/xdp.h           | 13 +++++++++++++
 include/net/xdp_sock_drv.h  |  8 +++++---
 include/net/xsk_buff_pool.h |  2 ++
 net/xdp/xsk_buff_pool.c     | 13 +++++++++++--
 4 files changed, 31 insertions(+), 5 deletions(-)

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
index a40ad3f90f13..4026d6eaa72f 100644
--- a/include/net/xdp_sock_drv.h
+++ b/include/net/xdp_sock_drv.h
@@ -152,7 +152,6 @@ static inline void xsk_buff_free(struct xdp_buff *xdp)
 		xp_free(pos);
 	}
 
-	xdp_get_shared_info_from_buff(xdp)->nr_frags = 0;
 	xdp_buff_clear_frags_flag(xdp);
 out:
 	xp_free(xskb);
@@ -226,8 +225,11 @@ static inline void xsk_buff_set_size(struct xdp_buff *xdp, u32 size)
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
index ac2a188b2839..dd9c9b7470dc 100644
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

