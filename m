Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796661445;
	b=pdKjMOUgMcyuqIF6a4YhH86YBFBZ2fWXeEir3PMWVUsoQnyt6Zu5rCPfi/PH79s7JUMy
	 Ovfwb91/XiTB80akKowaeHith8kN3IAyQy/vsCOfsh/wbiQrc2tlTrdbF6mrKmBBUml3H
	 LYO9nrQwN1j7lkqTQFKUlk63UNwNMUJYf9klE8pNgAyIrjgRrvT+R+sC5QQAOKTPDgpDy
	 k5NkMQJZ+n0Va+l/8N45RwfwU28dlXfLLQMPQ/xFUGozNGF+sVcjPfhoFt7PF3aikw8Ye
	 FPqxHTDbaEAYu5AXmgfnnUxVy8xxQeIKxT681vP3+Sl8QFfyfmq2kv9gsdFhKGPqTBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796661445;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=ZNnWFPuWzBcQQ+m2LstS7m5rpIiLlIB0z9598Er9S4w=;
	b=WKhvj7nppqDjNDm6uZvWco08gGFRarMUDzoY0M3hpJfDTTUZNUJ4Lmq5V3C4ynzk8iW8
	 s6kRmj/ul9ZGpKtoNAAPRw4qeG9qRmC8KqhDagKX6tuvgxRL43omHQ2ZGWdEA+Wgd6mGq
	 IAE4Bblifz/5to5gZinNDu6SWnBScdkOJl7XnLi7hoYjgI0kmuM8JAqT5hPLDT2HgufiA
	 NvtHDAiW9AcnFF0UX5/RdI/zxzPI/S8komy8RTnNzqnGau8tUVem7HxlBbUDxTmGT9Bwx
	 uthLalGOCw2rZ5tIyvACXnMkka9pu3oGY0DpnAdE0XDT9AGg2qSyzPiNvhao9G1+k5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AHZTp6nb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A15B606A31D;
	Mon,  7 Dec 2026 16:37:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AHZTp6nb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3BC2A1F00A10;
	Mon,  7 Dec 2026 16:37:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796661445;
	bh=ZNnWFPuWzBcQQ+m2LstS7m5rpIiLlIB0z9598Er9S4w=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=AHZTp6nbhVQH0or6lgK5mZeGXjfl/3Qe7+tzKeb2BOTaMGi/TSpGDIFw2OPmbQdF+
	 YZaJG6cSOTn0o33eac5f9R7VEdknchlNgxGY09esmrCJxivOwCqF+zMXjN31MPexDk
	 kM6AxSAd/QwOBpGywRMeIiEUoYUYjhkY/iGcvl/aQwOYSJ4Tj1TXSDCs+YLSMu1DQ7
	 xVj+LJEtw+VKxADv9979r05LdDfJ6GiX/RxPBIRQccdu2S3MjEFF42HqXGprnh+8uX
	 hUFfiCevSE0Kh8MpvYfhF5ssznkW6LrbTj+XOdEA/fMAK7qgAPmCvlrhdyBoM+Ap7b
	 nS5dsP8JtLCOg==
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
	David Wei <dw@davidwei.uk>,
	Simon Horman <horms@kernel.org>,
	Andy Gospodarek <gospo@broadcom.com>
Subject: [PATCH net 3/3] bnxt_en: Return XDP_TX fragments when freeing a TX ring
Date: Mon,  7 Dec 2026 17:37:01 +0100
Message-ID: <20261207163704.3826223-4-bjorn@kernel.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261207163704.3826223-1-bjorn@kernel.org>
References: <20261207163704.3826223-1-bjorn@kernel.org>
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
a queue restart frees and clears the completion ring right after the
TX ring, so frames still in flight never complete. Their fragments
never go back, as bnxt_free_one_tx_ring_skbs() frees only XDP_REDIRECT
frames, and the page pool keeps them in flight after it is destroyed.
Close is not affected, as the NAPI handles the completions of a freed
ring before its completion ring goes.

Return the fragments of XDP_TX frames still in flight to the page pool
of their RX ring, which frees the head. The NAPI still runs on a
restart, so let it finish the completions it saw first.
bnxt_tph_update() restarts an RX queue when its IRQ moves to a CPU
with another steering tag.

On a BCM57504 at MTU 9000, 50 RX queue restarts with multi-buffer
XDP_TX, from a test-only debugfs hook, left 22766 pages in flight for
good. With this patch, none.

Fixes: a7559bc8c17c ("bnxt: support transmit and free of aggregation buffers")
Signed-off-by: Björn Töpel <bjorn@kernel.org>
---
 drivers/net/ethernet/broadcom/bnxt/bnxt.c | 24 +++++++++++++++++++++++
 1 file changed, 24 insertions(+)

diff --git a/drivers/net/ethernet/broadcom/bnxt/bnxt.c b/drivers/net/ethernet/broadcom/bnxt/bnxt.c
index a998d5c0a702..1bb77f0ab7ce 100644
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
@@ -11862,6 +11882,10 @@ static void bnxt_tx_queue_stop(struct bnxt *bp, int idx)
 
 		bnxt_hwrm_tx_ring_free(bp, txr, true);
 		bnxt_hwrm_cp_ring_free(bp, txr->tx_cpr);
+		/* The NAPI may still complete frames it saw before the ring
+		 * free, so let it finish before freeing what is left
+		 */
+		synchronize_net();
 		bnxt_free_one_tx_ring_skbs(bp, txr, txr - bp->tx_ring);
 		bnxt_clear_one_cp_ring(bp, txr->tx_cpr);
 	}
-- 
2.56.1

