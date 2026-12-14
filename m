Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797255316;
	b=OUCfDh64uuJVBIBZwyS3O1Hyd2pfVXAFtBNJTRg9yLH1DcE33cWPKlMc136xiVLBK5C6
	 S88pKph2kmigSHK94jJRaf3gNvAhBPOlkB3oWBfUyB7+DcyPfn+9drKeF+d1pkWHFWQlc
	 TZDvpSCjon/QLISzACjcHFPsVnECmcMA0Xf93YkPL5m6Q5sxmTsRxeFKhbOJ3DCxwRCZN
	 70myXejC+ff4Ie2+qaXiB6BLuGgtaj/69MGpCjGfDP9Mx0TVDXIGv67qTqVSGaPpsLpyi
	 /ujKsb3CfP3gaKYmFxJgP332CMtBAOk2DTSYztcVAXzZIWVbGT80zlRzsXs2AQsdVVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797255316;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=hbZ8EhjZsL0RNzUnIeLa3/OLsG++vS43W116ERn+QMM=;
	b=JcAdjTLvZ5KBcnFp5tUX+8Vts1M8NGDU7M0prdVJDkcUBgpjvRCEY2jZ5taoRTA0T8Er
	 QB+DpAUOmDUPwpIp4xo6IKck+cP0GOsJtX8ojGsyFFzj0XESD9FA/OqPsqBx374qrYzXp
	 bh3RCSSvfsiZ+1JiMznKXS0IJcZ6k6CkJoMKMEy+jsDml5BUIw3szVfhkC7lul1TUkwrc
	 8TKVoBCDoDbJ8RkliJnv1ijuNyNOQWb+xHJXerwB6wUt6Z1UAHGblhC1tVPlnhvxeoGs1
	 J/xWIe7AO+Z5jAhCJ4rYa4pV5YdO0H+T4OkA89UHoi6scMkObkAFAJ2RExCeKdIQE7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WKhbElcK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F34FC606A31D;
	Mon, 14 Dec 2026 13:35:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WKhbElcK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D36B61F00936;
	Mon, 14 Dec 2026 13:35:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797255315;
	bh=hbZ8EhjZsL0RNzUnIeLa3/OLsG++vS43W116ERn+QMM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=WKhbElcKx325HSCgy2bWewh4VCVXwhip4WqkAM8D7za5/K5t7zasbi/swN25PdEHF
	 U/Pqve1pmYC/ihoB980DR3nsZtfYSsaXssIbcFgsOflgKanJgi+97gZEwT2WgV9wXQ
	 /0xLUDM9f7zi7kLX5zbAWwuoLiyTwLIkQdis0BgMSgJxl9bZKfsbPkBD8yR5NtEnVU
	 UY1q6UM4vu/WRrpsTA1GmKAN3xD4OxJWGKQfyp1OVch7RZ3X3obi9y4rWYnqPjMkur
	 RPSIvz1L9X6IN/YwCijtdziTt5LbjNDFrkTg+OlmdSQIsxuRBc9gLRheuHLSEMHayT
	 6jK59mh7FSBWw==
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
	Michal Swiatkowski <michal.swiatkowski@linux.intel.com>,
	Ajit Khaparde <ajit.khaparde@broadcom.com>,
	Somnath Kotur <somnath.kotur@broadcom.com>,
	Simon Horman <horms@kernel.org>,
	David Wei <dw@davidwei.uk>
Subject: [PATCH net v3 3/3] bnxt_en: Return XDP_TX fragments when freeing a TX ring
Date: Mon, 14 Dec 2026 14:34:40 +0100
Message-ID: <20261214133447.3099126-4-bjorn@kernel.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261214133447.3099126-1-bjorn@kernel.org>
References: <20261214133447.3099126-1-bjorn@kernel.org>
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

Return the fragments to the page pool of their RX ring. Close, reset
and a failed open run the same walk, with the NAPI disabled or never
enabled. Like the one for skbs, it must not race with the NAPI
completing the same frames, but the restart walks the TX ring before
it disables the NAPI. Free only the TX ring while the NAPI runs, as
the ring free waits for a completion that the NAPI handles. Free the
completion ring and walk the TX ring once the NAPI is disabled. A
failed ring free is handled as before.

On a BCM57504 at MTU 9000, a link partner sent 8062-byte UDP frames at
49.9 Gb/s, which XDP_TX returned, so the XDP ring was full. 300 RX
queue restarts from a test-only debugfs hook left 154 page pools with
47764 pages in flight. With this patch, none, also under KASAN,
kmemleak and lockdep.

Fixes: fe96d717d38e ("bnxt_en: Extend queue stop/start for TX rings")
Reviewed-by: Michael Chan <michael.chan@broadcom.com>
Signed-off-by: Björn Töpel <bjorn@kernel.org>
---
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
