Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796661436;
	b=M5UerpTrukb9+P0znwDl/qLrHkg7LiN6yaLOw9KU1b3umxLK6N7Co1hHWt6hDKqca5UQ
	 gvMrW8VN0S3dnOzh6xe3GX5rW8dAVMKfmJFT7HyBVUsF6XPqU3Iq5Jc3blHqqid00qEII
	 6PsUvdJdA1oneTkIkznKb7eMfw9RmA6t3FXpNPic81KxRgcPHqhR4vFIFCJkTjYuPbAGQ
	 cUn43aVnp+6s0gZ6o4b/MTwSeXNv4xxH9m1OrLWJBmRZjXpeAD23YTPngOzbgrb3nO0Hc
	 Zqo9Atpf855Cfko0hVs6MNN8wt1nFqhNhsF+d1l4WbUnE9kzPmbJsUpUmXGnsOzhzmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796661436;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=QqrmSEXWuyOYT7m2AfW06Zyj5uiC7krlSgl2bgSlLPA=;
	b=4hUcj0aIZyu1d2mfc7UfOY/qc8YhxZW9AGNz6xeLSnboARi26gDiAlsnJEPag0pfa6Ll
	 AdicFE0CBk2T/+G0oQz7enCPI3gDaMRCnb2iiwcAQ8asO6LT59F1sR8nEgjVLCVwZVhwr
	 FdLrBRiW8KEaE+3aIUC7knPK9jMFiamcZjAKa2wQb0V3qkppaZBqgqND2XAbvl6hr9Izd
	 Xo15MtShW0VQ+r/HxGDSCI24Tw6OY0bYS1v6jDJefoJAhRN8gRXqhVGurZyF7WUulCGVq
	 rpQpKAOG52Nrx6GLzDw0J3k3TCAxv4s7joqzXkZEmp8llf14kzOED8F/hyK0smHYv0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iVKNmFno;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD2F2606A31D;
	Mon,  7 Dec 2026 16:37:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iVKNmFno
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8DBBF1F00A13;
	Mon,  7 Dec 2026 16:37:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796661436;
	bh=QqrmSEXWuyOYT7m2AfW06Zyj5uiC7krlSgl2bgSlLPA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=iVKNmFnoX+M//14e1L1aZXLAxviZ8w86H4HVXup6MPLF8g96O8gXLJA5qPncgcZYP
	 XHrl837cTl0F1eDU+m7FhSROwZmKBbDiKqZnz5Gw1AwbffU0ziMVQCSS5y02VGrfwO
	 HG9hJmlMTLyMAmktYUOnCE2kywlaifyjbXfrS2MapYjgMQhMhmyRFb5MpUt5Qjo7ZO
	 i1tfF7Ai58cz37FCDzzG917DTeNn8oNnIZoQfcLMnAbRYBnajAHwAGI1ykf3TpKBEf
	 sxtkZnzUkeuMyh5M/mBtXZy8qma53Opq9PIWQagb0mbcAIFjj1i9l5wL1ojVSBAPlz
	 XmSeU2mMu058g==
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
Subject: [PATCH net 1/3] bnxt_en: Do not reset BQL of TX queue 0 when stopping an XDP ring
Date: Mon,  7 Dec 2026 17:36:59 +0100
Message-ID: <20261207163704.3826223-2-bjorn@kernel.org>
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

With TPH, bnxt_tx_queue_stop() frees the TX rings of the stopped
queue's NAPI. It passes txr->txq_index to
bnxt_free_one_tx_ring_skbs(), which wants a ring index to tell XDP
rings from stack rings, and resets BQL of the TX queue with that
number.

An XDP ring has no TX queue, and its txq_index is 0. With XDP
attached, the NAPI of an RX queue holds only its XDP ring, so each
restart of an RX queue resets BQL of TX queue 0 while that queue keeps
sending. When a packet queued before the reset completes,
dql_completed() finds more completed than queued:

  kernel BUG at lib/dynamic_queue_limits.c:99!
  RIP: 0010:dql_completed+0x23a/0x240
   bnxt_tx_int+0x291/0x390
   __bnxt_poll_work_done+0x28/0x100
   bnxt_poll_p5+0x283/0x460

bnxt_tph_update() restarts an RX queue when its IRQ moves to a CPU
with another steering tag.

Pass the ring index, and reset BQL only for stack rings, by their
txq_index. bnxt_free_tx_skbs() already passes the ring index.

On a BCM57504 with XDP attached and TX queue 0 busy, the first RX
queue restart through that path, from a test-only debugfs hook, hit
the BUG. With this patch, 200 restarts ran clean.

Fixes: fe96d717d38e ("bnxt_en: Extend queue stop/start for TX rings")
Signed-off-by: Björn Töpel <bjorn@kernel.org>
---
 drivers/net/ethernet/broadcom/bnxt/bnxt.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/drivers/net/ethernet/broadcom/bnxt/bnxt.c b/drivers/net/ethernet/broadcom/bnxt/bnxt.c
index 9f8ceca047f7..d2d82d7808b5 100644
--- a/drivers/net/ethernet/broadcom/bnxt/bnxt.c
+++ b/drivers/net/ethernet/broadcom/bnxt/bnxt.c
@@ -3563,7 +3563,10 @@ static void bnxt_free_one_tx_ring_skbs(struct bnxt *bp,
 		if (skb)
 			dev_kfree_skb(skb);
 	}
-	netdev_tx_reset_queue(netdev_get_tx_queue(bp->dev, idx));
+	/* XDP rings have no TX queue */
+	if (idx >= bp->tx_nr_rings_xdp)
+		netdev_tx_reset_queue(netdev_get_tx_queue(bp->dev,
+							  txr->txq_index));
 }
 
 static void bnxt_free_tx_skbs(struct bnxt *bp)
@@ -11859,7 +11862,7 @@ static void bnxt_tx_queue_stop(struct bnxt *bp, int idx)
 
 		bnxt_hwrm_tx_ring_free(bp, txr, true);
 		bnxt_hwrm_cp_ring_free(bp, txr->tx_cpr);
-		bnxt_free_one_tx_ring_skbs(bp, txr, txr->txq_index);
+		bnxt_free_one_tx_ring_skbs(bp, txr, txr - bp->tx_ring);
 		bnxt_clear_one_cp_ring(bp, txr->tx_cpr);
 	}
 }
-- 
2.56.1

