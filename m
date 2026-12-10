Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796921473;
	b=MpG8lbUiMKBtwtZhk+ZbO9jwRLUYAw9ftEt5WwT8jH+B24vSunxYdQZfg4Ke9aip3Zs4
	 5kzg9/vdQKzXF/KAE5dO/OvpcsaMCPLx/nESoXHyrIvwjuml1fjW5YVrybZXEESMRJqab
	 f2lwuMH20bVj2ui8Q80f3j0KqhHu29p5Bv4QT6pwBUHlTclMbpNl37UjVnyQ2gwtrXxj2
	 Gkuss2XL2PvgLgTlGHdH5+Baa+Af6Wa8uVyYhc52Txjrm4WmbiJQHJqdUxtNgQHL36QSq
	 OqnUGTVG5InVLOjKqmygMjbQwdPnhZN5+FXL/CjHNrvukxnOEQW53oowLxBRM0tVh3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796921473;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=Y0fJJCSUt9vYapgx+2CT0Xttgjs404St/7lCNB2ff6Q=;
	b=ZPhf7vNLFX/E7geWHWu9SHN5YSXBbKHBMzRI+R3d8lAhqcAFYerKO7RSH4jtQ5zZ2fRA
	 I/73wEC3Y08z/UsW9BGc2b7dvsXoOVLXdXmE+wWNkG87riWbAfKKtx/Jr2tM/E3tdD9IG
	 zYR2MHL4PFUelrEy1xf5Yr/QDR7gHxP8hT/FRSRhvi7DnTLo5kobmpxlKGFX2Sda87KlI
	 EyYecDfU83IJWNmsxv14onhxX+ZzJapwugp9qge1AgGdSnxgV7DdWi9mXIT7vleKNEGmA
	 YnE7YZycyl5ETwbQlDv+w+Ymfp755wmZ3JWcgsUMFpU/mJRY8EokajQmgpzKspiqoiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bqtcg+er;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98F5B606A31D;
	Thu, 10 Dec 2026 16:51:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bqtcg+er
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8F9701F00A07;
	Thu, 10 Dec 2026 16:51:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796921473;
	bh=Y0fJJCSUt9vYapgx+2CT0Xttgjs404St/7lCNB2ff6Q=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=bqtcg+erDvQgXg3tW1XWOBhwLI/2DrJZnLZlk5KsvNwcYtNEcr9KjfWA+XTx20qPR
	 rzh/sA02/oArAwMp8MNVk2dT8SHvbdoKpLdw/qaQo4+TsmvcuHOSqhv21/ediHQWVK
	 jqeJwmiqnggckAujV1GuxTDv0fShvqB8kxbNLVQZ/4EKmbo2pwjNj2BF5smByfKSKT
	 /INkws/lliz96jd14UQZ66FaHtEWBD1Jf7vxHP5tV291O086HwTKlcWHtSYkwpH3Qx
	 koNqn7v5m1WyGL8pxCKVYqa88ZriYitwx87daWL3AJ3K6rA+wUzX96MLnM6i2fF8v6
	 camMNBJfypfiA==
From: =?UTF-8?q?Bj=C3=B6rn=20T=C3=B6pel?= <bjorn@kernel.org>
To: Michael Chan <michael.chan@broadcom.com>,
	Pavan Chebbi <pavan.chebbi@broadcom.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Jesper Dangaard Brouer <hawk@kernel.org>,
	John Fastabend <john.fastabend@gmail.com>,
	netdev@vger.kernel.org,
	bpf@vger.kernel.org
Cc: =?UTF-8?q?Bj=C3=B6rn=20T=C3=B6pel?= <bjorn@kernel.org>,
	Stanislav Fomichev <sdf@fomichev.me>,
	Ajit Khaparde <ajit.khaparde@broadcom.com>,
	Somnath Kotur <somnath.kotur@broadcom.com>,
	Michal Swiatkowski <michal.swiatkowski@linux.intel.com>,
	Simon Horman <horms@kernel.org>,
	David Wei <dw@davidwei.uk>
Subject: [PATCH net v2 3/3] bnxt_en: Return XDP_TX fragments when freeing a TX ring
Date: Thu, 10 Dec 2026 17:50:46 +0100
Message-ID: <20261210165050.3047125-4-bjorn@kernel.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210165050.3047125-1-bjorn@kernel.org>
References: <20261210165050.3047125-1-bjorn@kernel.org>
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

bnxt sends the fragments of a multi-buffer XDP_TX frame from pages of
the RX page pool, and returns them when the frame completes. With TPH,
a queue restart, as bnxt_tph_update() does, frees the TX ring, so
frames still in flight never complete. bnxt_free_one_tx_ring_skbs()
frees only skbs and XDP_REDIRECT frames, so their fragments stay in
flight, and the old page pool is never released.

Return the fragments to the page pool of their RX ring. This walk,
like the one for skbs, must not race with the NAPI completing the same
frames. The restart walks the TX ring before it disables the NAPI.
Free only the TX ring while the NAPI runs, as the ring free waits for
a completion that the NAPI handles. Free the completion ring and walk
the TX ring once the NAPI is disabled. A failed ring free is handled
as before.

Found while testing queue restarts with XDP. On a BCM57504 at MTU
9000, a link partner sent 8062-byte UDP frames at 49.9 Gb/s, returned
by XDP_TX, so the XDP ring was full. 300 RX queue restarts from a
test-only debugfs hook left 154 page pools with 47764 pages in flight.
With this patch, none, also under KASAN, kmemleak and lockdep.

Fixes: fe96d717d38e ("bnxt_en: Extend queue stop/start for TX rings")
Signed-off-by: Björn Töpel <bjorn@kernel.org>
---
Changes in v2:
- Free the TX completion ring, walk the TX ring and clear the
  completion ring after napi_disable_locked(). Free only the TX ring
  before it, while the NAPI handles the ring-free completion. Drop the
  synchronize_net() that v1 added per TX ring. (Sashiko)
- Fixes: fe96d717d38e, which added the TX ring free to queue stop,
  instead of a7559bc8c17c.
- Test with XDP_TX at line rate from a link partner and a full XDP
  ring, instead of v1's numbers.

 drivers/net/ethernet/broadcom/bnxt/bnxt.c | 34 +++++++++++++++++++++--
 1 file changed, 31 insertions(+), 3 deletions(-)

diff --git a/drivers/net/ethernet/broadcom/bnxt/bnxt.c b/drivers/net/ethernet/broadcom/bnxt/bnxt.c
index 00a2d5b36c11..5e8ce7cffe86 100644
--- a/drivers/net/ethernet/broadcom/bnxt/bnxt.c
+++ b/drivers/net/ethernet/broadcom/bnxt/bnxt.c
@@ -3511,6 +3511,26 @@ static void bnxt_free_one_tx_ring_skbs(struct bnxt *bp,
 			continue;
 		}
 
+		/* The head of an XDP_TX frame stays on the RX ring, but its
+		 * fragments go back to the page pool only on completion, see
+		 * bnxt_tx_int_xdp()
+		 */
+		if (idx < bp->tx_nr_rings_xdp && tx_buf->action == XDP_TX) {
+			struct page_pool *pool = txr->bnapi->rx_ring->page_pool;
+
+			last = tx_buf->nr_frags;
+			tx_buf->action = 0;
+			for (j = 1; j <= last; j++) {
+				tx_buf = &txr->tx_buf_ring[(i + j) &
+							   bp->tx_ring_mask];
+				page_pool_put_full_page(pool, tx_buf->page,
+							false);
+				tx_buf->page = NULL;
+			}
+			i += last + 1;
+			continue;
+		}
+
 		skb = tx_buf->skb;
 		if (!skb) {
 			i++;
@@ -11913,9 +11933,6 @@ static void bnxt_tx_queue_stop(struct bnxt *bp, int idx)
 			continue;
 
 		bnxt_hwrm_tx_ring_free(bp, txr, true);
-		bnxt_hwrm_cp_ring_free(bp, txr->tx_cpr);
-		bnxt_free_one_tx_ring_skbs(bp, txr, txr - bp->tx_ring);
-		bnxt_clear_one_cp_ring(bp, txr->tx_cpr);
 	}
 }
 
@@ -16809,6 +16826,7 @@ static int bnxt_queue_stop(struct net_device *dev, void *qmem, int idx)
 {
 	struct bnxt *bp = netdev_priv(dev);
 	struct bnxt_rx_ring_info *rxr;
+	struct bnxt_tx_ring_info *txr;
 	struct bnxt_cp_ring_info *cpr;
 	struct bnxt_vnic_info *vnic;
 	struct bnxt_napi *bnapi;
@@ -16842,6 +16860,16 @@ static int bnxt_queue_stop(struct net_device *dev, void *qmem, int idx)
 	napi_disable_locked(&bnapi->napi);
 
 	if (bp->tph_mode) {
+		/* With the NAPI disabled, nothing else uses the TX rings
+		 * bnxt_tx_queue_stop() freed or their completion rings.
+		 */
+		if (bp->flags & BNXT_FLAG_SHARED_RINGS)
+			bnxt_for_each_napi_tx(i, bnapi, txr) {
+				bnxt_hwrm_cp_ring_free(bp, txr->tx_cpr);
+				bnxt_free_one_tx_ring_skbs(bp, txr,
+							   txr - bp->tx_ring);
+				bnxt_clear_one_cp_ring(bp, txr->tx_cpr);
+			}
 		bnxt_hwrm_cp_ring_free(bp, rxr->rx_cpr);
 		bnxt_clear_one_cp_ring(bp, rxr->rx_cpr);
 	}
-- 
2.56.1

