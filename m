Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797581961;
	b=VaZfHulaCwibGI3YP0I14PrZWk9uDYYevMPwZKTRdOdQRZ04Us6veSMygtR7+8q5zJjB
	 tkYk9iERkdUhIfK+7TxCJQDU47rQJf05vD3psQxKLE4LjKSDz3HWLiA0oHmf0FYC9yx8f
	 nn0C4NTrtC4HX80gTn6hraHE9JTpqjnwjhIXoYth5CmcdhXjWITdPFMSgL3VN7nXbvSLM
	 DXMo7Mjf5rZPM+aWUTX5l+qqnNn/vSPxX9dB8/R5HlOmEpj3VDMoypYz7l3THas7/7eW9
	 NV77ByNqeiSC7JxVBJaBRWpqDQw07Rw9pcxEyza/5wJL+icqZ3UZE0kL3CHxfvIWoLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797581961;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=qNGGcEQkHFWlmZDKVCcSc1VcLY5BRXbvO1PljVDsUqU=;
	b=GbljEn7V+iPD8SOdu14B8h2G6g1gPNNda3hmHxB7qPkYbCsH/3u5aSdEiASAfQKKunk6
	 wmPpGQGVmA1UD05QgiY2SBq351TYZjHi07bcFJveGzpFrCMbA9t5UIzgred1Ql95jAEcA
	 sM2PSUhrT7jtq6yM2wshFKYQpsGDAkMMKL/t7S++b71yEvte96czlhxuRQK5zYZ7mXS6K
	 plJspj0lHdmdn2smbvIcDnxZWO3zU2ZJb4LNoQNrMkzwjjtdd1WGpqeya7tnNnipRsvyA
	 syGNIjuOw45nycO1HWKxsukNkj5vF/F5xx/douJ2em6yRW15sGJGuqPcL7mcHrgHofQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BMPsMPwe;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0835D606A334;
	Fri, 18 Dec 2026 08:19:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BMPsMPwe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 74FDF1F000D9;
	Fri, 18 Dec 2026 08:19:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797581960;
	bh=qNGGcEQkHFWlmZDKVCcSc1VcLY5BRXbvO1PljVDsUqU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=BMPsMPweeOaZKDjD0OLNxiPBBcNG0ZEFTDmehNP2QjgKpKCOhP0kkJD7TfAYLJmwm
	 l2DQkjwJYm6fxCPnsluRC7059GNEcd83QOEM1GjSCuXoIr0ZSHbngBaP1ngpEReogo
	 655VySyGaIOzB4EOzUxmhCsuNslKH/q3QQp4im2rgfJz2L9PLq7HOB+CvGwUFTcWf7
	 chhmDSLCWC60Dtd5VlpkIIPIYm+d+8SpJDAJ4T/+lB/IjWJT5Si274h+OL9HGUdMya
	 8t8KNZ4z2wuL9lHDJJNyPf920uM3L4AuMZq9W4MW5RqfaqwlraVc+oNvq8255JFPJR
	 oEub5DVGlXW5Q==
From: =?UTF-8?q?Bj=C3=B6rn=20T=C3=B6pel?= <bjorn@kernel.org>
To: Magnus Karlsson <magnus.karlsson@intel.com>,
	Maciej Fijalkowski <maciej.fijalkowski@intel.com>,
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
	Shuah Khan <shuah@kernel.org>,
	Dragos Tatulea <dtatulea@nvidia.com>,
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
	linux-kselftest@vger.kernel.org
Subject: [PATCH net-next 1/2] xsk: Give zero-copy multi-buffer pools the whole chunk
Date: Fri, 18 Dec 2026 09:19:02 +0100
Message-ID: <20261218081905.831289-2-bjorn@kernel.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261218081905.831289-1-bjorn@kernel.org>
References: <20261218081905.831289-1-bjorn@kernel.org>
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

Commit 4c75f44bd87d ("xsk: Keep the shared info of zero-copy buffers
in kernel memory") moved the shared info of zero-copy buffers into the
buffer pool, but multi-buffer pools still reserve tailroom for it that
nothing uses. With 2K chunks, a buffer then holds 1408 bytes instead
of 1792, and a 1514 byte frame needs two buffers.

Give the device the whole chunk, as single-buffer pools already do,
and reserve no tailroom for buffers whose shared info lives in the
pool.

bpf_xdp_adjust_tail() can then grow a zero-copy packet to the end of
its chunk, in single-buffer pools too. The UMEM headroom limit no
longer counts the shared info, so every UMEM accepts a larger
headroom, also in copy mode. Copies of a head that fills a 4K chunk no
longer fit into a 4K page. On XDP_PASS, the skb head comes from
kmalloc instead of the page pool. XDP_TX in drivers that copy the
head, and devmap and cpumap redirects, drop heads longer than 3736
bytes. Single-buffer pools already behave this way.

Signed-off-by: Björn Töpel <bjorn@kernel.org>
---

 include/net/xdp.h          | 25 ++++++++++++++++---------
 include/net/xdp_sock_drv.h | 18 +-----------------
 net/core/filter.c          |  2 +-
 net/xdp/xdp_umem.c         |  3 +--
 net/xdp/xsk_buff_pool.c    | 13 ++++---------
 5 files changed, 23 insertions(+), 38 deletions(-)

diff --git a/include/net/xdp.h b/include/net/xdp.h
index d0269a995b16..052402766988 100644
--- a/include/net/xdp.h
+++ b/include/net/xdp.h
@@ -86,9 +86,10 @@ enum xdp_buff_flags {
 	 */
 	XDP_FLAGS_FRAGS_UNREADABLE	= BIT(2),
 	/* The shared info lives in &xdp_rxq_info.ext_sinfo, not at the end of
-	 * the frame, as userspace may write the frame. The pool builds one
-	 * such buffer at a time, so a consumer that uses the shared info
-	 * later must copy what it needs.
+	 * the frame, as userspace may write the frame. The frame reserves no
+	 * tailroom, so the data may reach its end. The pool builds one such
+	 * buffer at a time, so a consumer that uses the shared info later
+	 * must copy what it needs.
 	 */
 	XDP_FLAGS_SINFO_EXT		= BIT(3),
 };
@@ -188,13 +189,19 @@ xdp_prepare_buff(struct xdp_buff *xdp, unsigned char *hard_start,
 
 /* Reserve memory area at end-of data area.
  *
- * This macro reserves tailroom in the XDP buffer by limiting the
- * XDP/BPF data access to data_hard_end.  Notice same area (and size)
- * is used for XDP_PASS, when constructing the SKB via build_skb().
+ * This reserves tailroom in the XDP buffer by limiting the XDP/BPF data
+ * access to data_hard_end.  Notice same area (and size) is used for
+ * XDP_PASS, when constructing the SKB via build_skb(). Buffers with
+ * %XDP_FLAGS_SINFO_EXT keep the shared info elsewhere and reserve none.
  */
-#define xdp_data_hard_end(xdp)				\
-	((xdp)->data_hard_start + (xdp)->frame_sz -	\
-	 SKB_DATA_ALIGN(sizeof(struct skb_shared_info)))
+static __always_inline void *xdp_data_hard_end(const struct xdp_buff *xdp)
+{
+	u32 tailroom = SKB_DATA_ALIGN(sizeof(struct skb_shared_info));
+
+	if (xdp->flags & XDP_FLAGS_SINFO_EXT)
+		tailroom = 0;
+	return xdp->data_hard_start + xdp->frame_sz - tailroom;
+}
 
 static inline struct skb_shared_info *
 xdp_get_shared_info_from_buff(const struct xdp_buff *xdp)
diff --git a/include/net/xdp_sock_drv.h b/include/net/xdp_sock_drv.h
index 4026d6eaa72f..ec74bf3ffa51 100644
--- a/include/net/xdp_sock_drv.h
+++ b/include/net/xdp_sock_drv.h
@@ -41,11 +41,6 @@ static inline u32 xsk_pool_get_headroom(struct xsk_buff_pool *pool)
 	return XDP_PACKET_HEADROOM + pool->headroom;
 }
 
-static inline u32 xsk_pool_get_tailroom(bool mbuf)
-{
-	return mbuf ? SKB_DATA_ALIGN(sizeof(struct skb_shared_info)) : 0;
-}
-
 static inline u32 xsk_pool_get_chunk_size(struct xsk_buff_pool *pool)
 {
 	return pool->chunk_size;
@@ -58,18 +53,7 @@ static inline u32 __xsk_pool_get_rx_frame_size(struct xsk_buff_pool *pool)
 
 static inline u32 xsk_pool_get_rx_frame_size(struct xsk_buff_pool *pool)
 {
-	u32 frame_size =  __xsk_pool_get_rx_frame_size(pool);
-	struct xdp_umem *umem = pool->umem;
-	bool mbuf;
-
-	/* Reserve tailroom only for zero-copy pools that opted into
-	 * multi-buffer. The reserved area is used for skb_shared_info,
-	 * matching the XDP core's xdp_data_hard_end() layout.
-	 */
-	mbuf = pool->dev && (umem->flags & XDP_UMEM_SG_FLAG);
-	frame_size -= xsk_pool_get_tailroom(mbuf);
-
-	return ALIGN_DOWN(frame_size, 128);
+	return ALIGN_DOWN(__xsk_pool_get_rx_frame_size(pool), 128);
 }
 
 static inline u32 xsk_pool_get_rx_frag_step(struct xsk_buff_pool *pool)
diff --git a/net/core/filter.c b/net/core/filter.c
index 0b53d44f6f26..3fe0d8f506c1 100644
--- a/net/core/filter.c
+++ b/net/core/filter.c
@@ -4531,7 +4531,7 @@ BPF_CALL_2(bpf_xdp_adjust_tail, struct xdp_buff *, xdp, int, offset)
 		return bpf_xdp_frags_increase_tail(xdp, offset);
 	}
 
-	/* Notice that xdp_data_hard_end have reserved some tailroom */
+	/* Notice that xdp_data_hard_end may have reserved some tailroom */
 	if (unlikely(data_end > data_hard_end))
 		return -EINVAL;
 
diff --git a/net/xdp/xdp_umem.c b/net/xdp/xdp_umem.c
index ad72bd96905c..de8a2747ac9f 100644
--- a/net/xdp/xdp_umem.c
+++ b/net/xdp/xdp_umem.c
@@ -195,8 +195,7 @@ static int xdp_umem_reg(struct xdp_umem *umem, struct xdp_umem_reg *mr)
 	if (!unaligned_chunks && chunks_rem)
 		return -EINVAL;
 
-	if (headroom > chunk_size - XDP_PACKET_HEADROOM -
-		       SKB_DATA_ALIGN(sizeof(struct skb_shared_info)) - 128)
+	if (headroom > chunk_size - XDP_PACKET_HEADROOM - 128)
 		return -EINVAL;
 
 	if (mr->flags & XDP_UMEM_TX_METADATA_LEN) {
diff --git a/net/xdp/xsk_buff_pool.c b/net/xdp/xsk_buff_pool.c
index a1951582e5f7..1af639ee7018 100644
--- a/net/xdp/xsk_buff_pool.c
+++ b/net/xdp/xsk_buff_pool.c
@@ -126,9 +126,9 @@ void xp_set_rxq_info(struct xsk_buff_pool *pool, struct xdp_rxq_info *rxq)
 {
 	u32 i;
 
-	/* Userspace may write the UMEM, so keep the shared info in the
-	 * pool. A NAPI may still run on the buffers, so publish the shared
-	 * info first.
+	/* Userspace may write the UMEM. Keep the shared info in the pool,
+	 * and let the device write up to the end of each chunk. A NAPI may
+	 * still run on the buffers, so publish the shared info first.
 	 */
 	rxq->ext_sinfo = &pool->sinfo;
 	/* Pairs with READ_ONCE(xdp->rxq) in xdp_get_shared_info_from_buff() */
@@ -237,12 +237,7 @@ int xp_assign_dev(struct xsk_buff_pool *pool,
 		segs = 1;
 	}
 
-	/* open-code xsk_pool_get_rx_frame_size() as pool->dev is not
-	 * set yet at this point; we are before getting down to driver
-	 */
-	frame_size = __xsk_pool_get_rx_frame_size(pool) -
-		     xsk_pool_get_tailroom(mbuf);
-	frame_size = ALIGN_DOWN(frame_size, 128);
+	frame_size = xsk_pool_get_rx_frame_size(pool);
 
 	if (needed > frame_size * segs) {
 		err = -EINVAL;
-- 
2.53.1

