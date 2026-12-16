Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797416650;
	b=ShgPpBvLQ5NMkNrBMSUDFo1+V3atDNCfeUKgYXCHd1RcgCHIDP5CDTH+LZBJxoEBnhfN
	 imF8wZnllsonhvAMP5YIOF1DrwtpncfmZKgvcefsQ02HRmSB7E30RbQvKKg3PfTEjGd0u
	 XzOIqvn2vLck6z+VrNtrJfRtHFWGIDZbxCG8BRaGUQ54KbDAv7QKX74Lbpa1uQoaBImHI
	 2gaenmLh5b7c6OUQgnA+UZCr6e0ecRANEg93gKXE2oTpaRJclAtpnwIQluwjFToabacJ/
	 r7VwYpyskKsJ2YzmxxRuFs/OSqqWE908j4TUUhvny5RIaT1QUaRB/OIcnSAPDxti+EA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797416650;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=EQU8CSc0yRYmH0ZsgLxZBSC1Xo0RJ9PUXD93RrRRmEI=;
	b=D1PnO9Yd9lawh6ApCvEcZnGmvdUSMkCHP9WNIdewr8ZzoNTkezvpZJ9gPFHComY5W319
	 IZu67HGHl5H0M3wTt2ew9f6o8rE4NlKWLdT17F37kZmYu/IxUqgnrYeWv4aZtUpGKRg+n
	 0Z4ups2Zc3etlKo7R0kBeokxjIyicUgcUCYDl5lY5XD63HN5znA5PXT+QawkN3xZU+/M7
	 wDtmQpUV1MHE1OT14kAMZZNDGTF7aImhJVjXn2uQOpkwaeLeVfwrmc6EYmSvD+pYr8T28
	 RTe3nynwcwDzNZDU5K+2rS85wMpN4ZZ1xv6f5/JiJ0oaCKdrDszjqF1V9vFNA1PVyHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="S3YGtWP/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50BF6606E97F;
	Wed, 16 Dec 2026 10:24:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S3YGtWP/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F245C1F01570;
	Wed, 16 Dec 2026 10:24:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797416650;
	bh=EQU8CSc0yRYmH0ZsgLxZBSC1Xo0RJ9PUXD93RrRRmEI=;
	h=From:To:Cc:Subject:Date;
	b=S3YGtWP/+ByupwUj/CAVdH9x+PyZu2Zw0XeQ1Kcm6rQmIiJx8ObfU34TPi+TIWBHv
	 gWUUc2F8J3ItlUpgVu9WR8cjVuh+WZaP46TEcanJC+kIUJzClKOpIhqxfsjWRsEebx
	 fRhApbOrk/ChlWZKyp3Z2uuUF23Dwxsk6q6jP/yw2S+eLtzB/Pa1ku/fj/gFY7TXeQ
	 81vHUp9dAGJjm3KNGhLkJPaSB9wqbr3ihrFnks7mUaspYZHA3lxvV3sO88c2zQEgox
	 O1vl4BuJXYhnhbFRHPDC37DHb2ZV/QxPKiaNjPbqgXesbMXa4HoQC4/zMxpXRFUiHO
	 +eDsgifVyUuKg==
From: =?UTF-8?q?Bj=C3=B6rn=20T=C3=B6pel?= <bjorn@kernel.org>
To: Magnus Karlsson <magnus.karlsson@intel.com>,
	Maciej Fijalkowski <maciej.fijalkowski@intel.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Jesper Dangaard Brouer <hawk@kernel.org>,
	John Fastabend <john.fastabend@gmail.com>,
	Alexander Lobakin <aleksander.lobakin@intel.com>,
	netdev@vger.kernel.org,
	bpf@vger.kernel.org
Cc: =?UTF-8?q?Bj=C3=B6rn=20T=C3=B6pel?= <bjorn@kernel.org>,
	Stanislav Fomichev <sdf@fomichev.me>,
	Simon Horman <horms@kernel.org>
Subject: [PATCH net v2] xsk: use pinned UMEM pages for zero-copy Rx frags
Date: Wed, 16 Dec 2026 11:23:58 +0100
Message-ID: <20261216102400.1409776-1-bjorn@kernel.org>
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
address is in the UMEM vmap(). With CONFIG_DEBUG_VIRTUAL=y, the 9K
receive case of drivers/net/xsk.py BUGs on E810 and X710 in netdev CI,
without kernel changes or error injection.

 kernel BUG at arch/x86/mm/physaddr.c:28!
 RIP: 0010:__phys_addr+0x3a/0x50
 Call Trace:
  <IRQ>
  ice_clean_rx_irq_zc+0x16a/0xba0 [ice]
  ice_napi_poll+0x2b3/0xfa0 [ice]
  __napi_poll+0x2c/0x1e0
  net_rx_action+0x122/0x2a0

Without the debug check, x86-64 gets the right address by accident. On
other architectures, XDP helpers and the XDP_PASS copy can access
unrelated memory.

Look up the pinned page in umem->pgs[] instead. Headroom can push the
data onto the next page.

Frag consumers use the linear map of that page. Require lowmem, and
for a frag spanning two pages, adjacent page addresses, which also
covers KASAN tags. Multi-buffer pools check each fill entry, as any
can become a frag. Other pools still get oversized frames as chains,
so check their frags as they arrive.

Leave the DMA contiguity check alone. Tx and pools without
multi-buffer only need DMA contiguity.

Multi-buffer pools now drop failing fill entries as invalid. On 32-bit
HIGHMEM, such a pool can run out of buffers. In other pools, a failing
frag splits the frame, and the rest arrives as a new packet, as with
too many frags.

Fixes: 51205f841a49 ("xsk: make xsk_buff_add_frag() really add the frag via __xdp_buff_add_frag()")
Signed-off-by: Maciej Fijalkowski <maciej.fijalkowski@intel.com>
Signed-off-by: Björn Töpel <bjorn@kernel.org>
---
Changes since v1
- Keep XSK_NEXT_PG_CONTIG_MASK DMA-only. Check possible frag access
  during fill validation for multi-buffer zero-copy pools (Björn,
  Sashiko).
- Check PageHighMem() and compare tagged linear addresses instead
  of PFNs. Skip headroom when determining the span (Sashiko).
- Check frags as they arrive on pools without multi-buffer. They skip
  the fill check, but still get oversized frames as chains.
- Describe the possible effect beyond x86-64 (Sashiko).

v1: https://lore.kernel.org/netdev/20261204160411.1167875-1-maciej.fijalkowski@intel.com/

 include/net/xdp_sock_drv.h | 29 +++++++++++++++++++++++++++--
 net/xdp/xsk_buff_pool.c    | 18 ++++++++++++++++--
 2 files changed, 43 insertions(+), 4 deletions(-)

diff --git a/include/net/xdp_sock_drv.h b/include/net/xdp_sock_drv.h
index 4026d6eaa..ff7f96dcf 100644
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
index a1951582e..55793b1cd 100644
--- a/net/xdp/xsk_buff_pool.c
+++ b/net/xdp/xsk_buff_pool.c
@@ -557,6 +557,18 @@ static bool xp_addr_crosses_non_contig_pg(struct xsk_buff_pool *pool,
 	return xp_desc_crosses_non_contig_pg(pool, addr, pool->chunk_size);
 }
 
+static bool xp_check_rx_frag(struct xsk_buff_pool *pool, u64 addr)
+{
+	addr += xsk_pool_get_headroom(pool);
+	if (!IS_ENABLED(CONFIG_HIGHMEM) &&
+	    offset_in_page(addr) + pool->frame_len <= PAGE_SIZE)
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
@@ -564,13 +576,15 @@ static bool xp_check_unaligned(struct xsk_buff_pool *pool, u64 *addr)
 	    *addr + pool->chunk_size > pool->addrs_cnt ||
 	    xp_addr_crosses_non_contig_pg(pool, *addr))
 		return false;
-	return true;
+	return xp_check_rx_frag(pool, *addr);
 }
 
 static bool xp_check_aligned(struct xsk_buff_pool *pool, u64 *addr)
 {
 	*addr = xp_aligned_extract_addr(pool, *addr);
-	return *addr < pool->addrs_cnt;
+	/* Aligned chunks never cross a page, so only highmem can fail. */
+	return *addr < pool->addrs_cnt &&
+	       (!IS_ENABLED(CONFIG_HIGHMEM) || xp_check_rx_frag(pool, *addr));
 }
 
 static struct xdp_buff_xsk *xp_get_xskb(struct xsk_buff_pool *pool, u64 addr)

base-commit: a219d9ce3b857f5ee15fd9c410213d24e78a56e4
-- 
2.53.1

