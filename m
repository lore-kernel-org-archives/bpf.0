Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797587041;
	b=fZQbuqGMEXALPlAbHisOVRMngxYRfpwKJoyfv8AP+GXIGsr5vsg+XYi/5HK2yHSUlA8j
	 HFrI4iSwFskJ2g3SngCGWlL0fSoIxaa9ixOTZXzicaYveTPSp/8MT/BKfqQTiL9xJb63R
	 ZaAQ/H1TmJu7mldaeZQxMhrkPA3IEg5u6ceEQJDAu2gQU9d9AKV4TM4cECKmFCsqGWMN9
	 IwKinsxznm+bOtg2rsVMYzrutXqK6dAjuVK/jZHGYgi5mRbgR3Ku1LNJkuhAaBhqqmxMf
	 fEGJS3RCJAu0mNmAqwdKsp7dbv9kFyF2tU9hz595rt+1xX9ZLSktpNOEfvzD0u5MVLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797587041;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=YE4XXtST8AIqzv0tgMR3tEQbPgDk5HRUcR80PxkFPVw=;
	b=y4LvcU3yIMOq4vgJtpvvYIemWuOaNxu6VubnJUxyS7ZWuz+GN0r5b0JABGEpWUmr5Cru
	 A6ZPis7PkfsfzmEBqbUFbFeNXhIF00M0ISbLcmxyCMv3re5tZffDhj8aw4aPyE1zPkMnI
	 S5iGZsz2bS8QpvZNF/pn7DZxD7jAakVDdOrU7DrNeuTQRDZO2UfpYt7REJff6Z00pGJF+
	 mGucYQVDOJ3wWOAi6QS2qETbk6JEhkE5ABmKQmQIdxl3NgHL00wCoYq2cwUpGy6OKe2xd
	 cskc7uizxA/5U7unjFYyoqHjHhsnshuruxltwLh2iKtOUv6qzfWjVLH7qsw60s7Fwlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L98iLsgY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CEDD5606A32D;
	Fri, 18 Dec 2026 09:44:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L98iLsgY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8AF161F000D9;
	Fri, 18 Dec 2026 09:43:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797587041;
	bh=YE4XXtST8AIqzv0tgMR3tEQbPgDk5HRUcR80PxkFPVw=;
	h=From:To:Cc:Subject:Date;
	b=L98iLsgY8GrfZuvfW4gzVl4Rf6DBnTOX71t1PEljm90vH0BOS4ruBxSL4+NHQ4o7M
	 7WamyhW4gvYOdUY51waSe5XoETkKOO55wy+D/zDwqN9QiuJjW+9UVUUtmSsZ/bu8jk
	 cJ7fyCVuBnKHr75On+Cpoo6bxh9nXqL1y6b4aQCXplPp6rWQddrxgFBWLDvq/XgrHp
	 v3rNYhH7QbtmnjHvrO8eRQ6wkqpXc1h3U76ZDSW/SJn3/DiY5NtmsBbDXLHwr4CGC3
	 8oRj/0XeiW8HgKOxhFmNGGrmeEu8rh6wIFBVVS0G0eNl5tzievlXlsxaQg9mrPwGs7
	 Ac9MljWgaVWEQ==
From: =?UTF-8?q?Bj=C3=B6rn=20T=C3=B6pel?= <bjorn@kernel.org>
To: Magnus Karlsson <magnus.karlsson@intel.com>,
	Maciej Fijalkowski <maciej.fijalkowski@intel.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Tony Nguyen <anthony.l.nguyen@intel.com>,
	Przemek Kitszel <przemyslaw.kitszel@intel.com>,
	Jacob Keller <jacob.e.keller@intel.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	netdev@vger.kernel.org,
	bpf@vger.kernel.org
Cc: =?UTF-8?q?Bj=C3=B6rn=20T=C3=B6pel?= <bjorn@kernel.org>,
	Stanislav Fomichev <sdf@fomichev.me>,
	Simon Horman <horms@kernel.org>,
	Alexei Starovoitov <ast@kernel.org>,
	Tirthendu Sarkar <tirthendu.sarkar@intel.com>,
	Alexander Lobakin <aleksander.lobakin@intel.com>,
	intel-wired-lan@lists.osuosl.org
Subject: [PATCH net v3] xsk: use pinned UMEM pages for zero-copy Rx frags
Date: Fri, 18 Dec 2026 10:43:49 +0100
Message-ID: <20261218094350.962097-1-bjorn@kernel.org>
X-Mailer: git-send-email 2.56.1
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

From: Maciej Fijalkowski <maciej.fijalkowski@intel.com>

xsk_buff_add_frag() passes xdp->data to virt_to_netmem(), but the
address is in the UMEM vmap(). With CONFIG_DEBUG_VIRTUAL=y, the
SEND_RECEIVE_9K_PACKETS case of the AF_XDP selftests BUGs on E810 and
X710 in netdev CI, without kernel changes or error injection.

 kernel BUG at arch/x86/mm/physaddr.c:28!
 RIP: 0010:__phys_addr+0x3a/0x50
 Call Trace:
  <IRQ>
  ice_clean_rx_irq_zc+0x16a/0xba0 [ice]
  ice_napi_poll+0x2b3/0xfa0 [ice]
  __napi_poll+0x2c/0x1e0
  net_rx_action+0x122/0x2a0

Without the debug check, x86-64 gets the right address by accident.
Other architectures can access unrelated memory. Before v6.14, ice and
i40e open-coded the same translation, so older kernels need driver
fixes.

Look up the pinned page in umem->pgs[] instead. Headroom can push the
data onto the next page.

Frag consumers use the linear map of that page. Require lowmem, and
for a frag spanning two pages, adjacent page addresses, which also
covers KASAN tags. Any fill entry of a multi-buffer zero-copy pool can
become a frag, so check page crossings on fill and refuse highmem
UMEMs at bind. Other pools still get oversized frames as chains, so
check their frags as they arrive.

Leave the DMA contiguity check alone. Tx and pools without
multi-buffer only need DMA contiguity.

Multi-buffer zero-copy pools now drop fill entries that cross into a
non-adjacent page as invalid. On 32-bit HIGHMEM, such a bind falls
back to copy mode, or fails if XDP_ZEROCOPY is set. In other pools, a
failing frag splits the frame, as with too many frags.

Fixes: 1bbc04de607b ("ice: xsk: add RX multi-buffer support")
Fixes: 1c9ba9c14658 ("i40e: xsk: add RX multi-buffer support")
Acked-by: Alexander Lobakin <aleksander.lobakin@intel.com>
Signed-off-by: Maciej Fijalkowski <maciej.fijalkowski@intel.com>
Signed-off-by: Björn Töpel <bjorn@kernel.org>
---
Changes since v2
- Point Fixes: at the ice and i40e commits that first translated the
  vmap() address, and say that older kernels need driver fixes (Olek,
  Sashiko).
- Refuse multi-buffer zero-copy at bind if the UMEM has highmem pages,
  instead of dropping every highmem fill entry (Sashiko).
- Drop the highmem check from aligned fill validation.
- Fix the libeth kernel-doc for the failure case. Adding a frag can
  fail for other reasons than a full frag array.

Changes since v1
- Keep XSK_NEXT_PG_CONTIG_MASK DMA-only. Check possible frag access
  during fill validation for multi-buffer zero-copy pools (Björn,
  Sashiko).
- Check PageHighMem() and compare tagged linear addresses instead
  of PFNs. Skip headroom when determining the span (Sashiko).
- Check frags as they arrive on pools without multi-buffer. They skip
  the fill check, but still get oversized frames as chains.
- Describe the possible effect beyond x86-64 (Sashiko).

v2: https://lore.kernel.org/netdev/20261216102400.1409776-1-bjorn@kernel.org/
v1: https://lore.kernel.org/netdev/20261204160411.1167875-1-maciej.fijalkowski@intel.com/

 drivers/net/ethernet/intel/libeth/xsk.c |  4 ++--
 include/net/xdp_sock_drv.h              | 29 +++++++++++++++++++++++--
 net/xdp/xsk_buff_pool.c                 | 28 ++++++++++++++++++++++--
 3 files changed, 55 insertions(+), 6 deletions(-)

diff --git a/drivers/net/ethernet/intel/libeth/xsk.c b/drivers/net/ethernet/intel/libeth/xsk.c
index 4882951d5c9c..1cb5bddbc252 100644
--- a/drivers/net/ethernet/intel/libeth/xsk.c
+++ b/drivers/net/ethernet/intel/libeth/xsk.c
@@ -47,8 +47,8 @@ EXPORT_SYMBOL_GPL(libeth_xsk_buff_free_slow);
  * External helper used by libeth_xsk_process_buff(), do not call directly.
  * Frees both main and frag buffers on error.
  *
- * Return: main buffer with attached frag on success, %NULL on error (no space
- * for a new frag).
+ * Return: main buffer with attached frag on success, %NULL if the frag could
+ * not be added.
  */
 struct libeth_xdp_buff *libeth_xsk_buff_add_frag(struct libeth_xdp_buff *head,
 						 struct libeth_xdp_buff *xdp)
diff --git a/include/net/xdp_sock_drv.h b/include/net/xdp_sock_drv.h
index 4026d6eaa72f..ff7f96dcf875 100644
--- a/include/net/xdp_sock_drv.h
+++ b/include/net/xdp_sock_drv.h
@@ -157,22 +157,47 @@ static inline void xsk_buff_free(struct xdp_buff *xdp)
 	xp_free(xskb);
 }
 
+static inline bool xsk_frag_mapped(struct xsk_buff_pool *pool, u64 addr)
+{
+	struct page **pgs = &pool->umem->pgs[addr >> PAGE_SHIFT];
+
+	if (PageHighMem(pgs[0]))
+		return false;
+	if (offset_in_page(addr) + pool->frame_len <= PAGE_SIZE)
+		return true;
+
+	return !PageHighMem(pgs[1]) &&
+	       page_address(pgs[0]) + PAGE_SIZE == page_address(pgs[1]);
+}
+
 static inline bool xsk_buff_add_frag(struct xdp_buff *head,
 				     struct xdp_buff *xdp)
 {
 	struct xdp_buff_xsk *frag = container_of(xdp, struct xdp_buff_xsk, xdp);
+	struct xsk_buff_pool *pool = frag->pool;
 	const void *data = xdp->data;
+	struct page *page;
+	u64 addr;
 
 	/* Duplicate fill ring entries map to the same xskb in aligned mode */
 	if (unlikely(xdp == head || !list_empty(&frag->list_node)))
 		return false;
 
-	if (!__xdp_buff_add_frag(head, virt_to_netmem(data),
+	/* data points into the UMEM vmap(). Pools without multi-buffer skip
+	 * the fill check, but still get oversized frames as chains.
+	 */
+	addr = data - pool->addrs;
+	if (unlikely(!(pool->umem->flags & XDP_UMEM_SG_FLAG)) &&
+	    !xsk_frag_mapped(pool, addr))
+		return false;
+
+	page = pool->umem->pgs[addr >> PAGE_SHIFT];
+	if (!__xdp_buff_add_frag(head, page_to_netmem(page),
 				 offset_in_page(data), xdp->data_end - data,
 				 xdp->frame_sz, false))
 		return false;
 
-	list_add_tail(&frag->list_node, &frag->pool->xskb_list);
+	list_add_tail(&frag->list_node, &pool->xskb_list);
 
 	return true;
 }
diff --git a/net/xdp/xsk_buff_pool.c b/net/xdp/xsk_buff_pool.c
index a1951582e5f7..790ad8f4df3a 100644
--- a/net/xdp/xsk_buff_pool.c
+++ b/net/xdp/xsk_buff_pool.c
@@ -169,6 +169,19 @@ static void xp_disable_drv_zc(struct xsk_buff_pool *pool)
 	}
 }
 
+/* Multi-buffer zero-copy frags are reached through the linear map. */
+static bool xp_umem_has_highmem(struct xdp_umem *umem)
+{
+	u32 i;
+
+	for (i = 0; i < umem->npgs; i++) {
+		if (PageHighMem(umem->pgs[i]))
+			return true;
+	}
+
+	return false;
+}
+
 int xp_assign_dev(struct xsk_buff_pool *pool,
 		  struct net_device *netdev, u16 queue_id, u16 flags)
 {
@@ -229,7 +242,7 @@ int xp_assign_dev(struct xsk_buff_pool *pool,
 	}
 
 	if (mbuf) {
-		if (segs == 1) {
+		if (segs == 1 || xp_umem_has_highmem(pool->umem)) {
 			err = -EOPNOTSUPP;
 			goto err_unreg_pool;
 		}
@@ -557,6 +570,17 @@ static bool xp_addr_crosses_non_contig_pg(struct xsk_buff_pool *pool,
 	return xp_desc_crosses_non_contig_pg(pool, addr, pool->chunk_size);
 }
 
+static bool xp_check_rx_frag(struct xsk_buff_pool *pool, u64 addr)
+{
+	addr += xsk_pool_get_headroom(pool);
+	if (offset_in_page(addr) + pool->frame_len <= PAGE_SIZE)
+		return true;
+	if (!pool->dma_pages || !(pool->umem->flags & XDP_UMEM_SG_FLAG))
+		return true;
+
+	return xsk_frag_mapped(pool, addr);
+}
+
 static bool xp_check_unaligned(struct xsk_buff_pool *pool, u64 *addr)
 {
 	*addr = xp_unaligned_extract_addr(*addr);
@@ -564,7 +588,7 @@ static bool xp_check_unaligned(struct xsk_buff_pool *pool, u64 *addr)
 	    *addr + pool->chunk_size > pool->addrs_cnt ||
 	    xp_addr_crosses_non_contig_pg(pool, *addr))
 		return false;
-	return true;
+	return xp_check_rx_frag(pool, *addr);
 }
 
 static bool xp_check_aligned(struct xsk_buff_pool *pool, u64 *addr)

base-commit: 210f0db78707eca357ab77be475bb32593532aa6
-- 
2.56.1

