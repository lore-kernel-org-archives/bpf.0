Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797255307;
	b=z7ob+Jxozau4MzKSjqQb4/XqxO4oaOJSm3QD/kNEjE0DY/jfhg33Vn0Vp0AtrF2l7AbB
	 TnjfOH+JqU9giLJc+9l594gddjhI2ZTc1N/rSLtEX6+u5T4RUmv25vwyQHG0G55pgTK+P
	 FC9XzhUz7ubY2QjItVugLrSefo6FKzrLChjeKxWaFFLbeckNrbCopiUIoDBxpuVPijj05
	 AHIinlYbATPUz7B6dmHnl1gH7Fb/0MXQa3Dq7tStNt4ioVGaa4blKso039ZkTtCn8nL7H
	 kzjL5mMIopnGXFLNUg/QUlMJXzx/FNcVpOpP7zypVG709XOTiriTNlS8/TFeNCHl3cQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797255307;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=8XztyAZ6xrt7Bnu9/rvBwcA6yaq4/3cOGIZ18BQ0qi8=;
	b=tzh/NqTBCG6uEl10VUWw9mijC1jgtkNSr1F3iZnjiZtQEWv83Gw/iWY2uOyQ/vgKGnnz
	 REnRgdIkTJebRy5tt57vqPJ35iGoVK8E2EiOalWo1ZUFL8dR4Yhl6cKRjEcR/xmlRosjl
	 T+JxVKFV8eHt9e+yK0BB+BsPA1kJv9siCfslhxp4JMqzzaCEUV3N9I+3e8Sx1E0F0a7UW
	 GE1v2cvbNpMejGVqfk5bJZsJ7icc+U8ZaK3uN01ab6TVoFoGf+BuU7jctOGLY6Adt/ZaM
	 V3vAr+KW7yg+xq+B0fyoU+ARzR6ephCVgt9t+7E4fHQl1KEgr9cZSHH97n9oeTeqLTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N1l6eR2l;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB084606A31D;
	Mon, 14 Dec 2026 13:35:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N1l6eR2l
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B83D41F01563;
	Mon, 14 Dec 2026 13:35:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797255307;
	bh=8XztyAZ6xrt7Bnu9/rvBwcA6yaq4/3cOGIZ18BQ0qi8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=N1l6eR2lW0iIcjSPx7hWfzMSnVGfGBlDZVTTk7oteBuujtpxL/vbzT1SYaTrmfxE0
	 cxed7qh6XO5SNfCJHTAG9WLy/hwhsPAHrpGeP6klzIeWDuv5/k9HBhk8LYYb/A+LSe
	 /MwJbt9FmnxY4B6d4fPq/C2ZRkGHAtZ3QZAq2nSFp9TjhK4XpFSBWDA4kPADHJzHNk
	 c9uTJvTXYwW4mp4HPtJVZ3q4XKh+vLp6Mwe3Ba0MRYDNX89Lc7YGS30jS2BMI/M0XJ
	 Fb0GX+PeMxhvBOIGSRm9nFjUwKsoSIOgd3yfpk09vFwe2m34i6W4oGvR5X7CHvrlO1
	 dqPzOqcPpMcbg==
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
Subject: [PATCH net v3 1/3] bnxt_en: Do not reset BQL of TX queue 0 when stopping an XDP ring
Date: Mon, 14 Dec 2026 14:34:38 +0100
Message-ID: <20261214133447.3099126-2-bjorn@kernel.org>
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
Reviewed-by: Michael Chan <michael.chan@broadcom.com>
Signed-off-by: Björn Töpel <bjorn@kernel.org>
---
 drivers/net/ethernet/broadcom/bnxt/bnxt.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/drivers/net/ethernet/broadcom/bnxt/bnxt.c b/drivers/net/ethernet/broadcom/bnxt/bnxt.c
index a69c8eb94063..7d4a0b232d2f 100644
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
@@ -11911,7 +11914,7 @@ static void bnxt_tx_queue_stop(struct bnxt *bp, int idx)
 
 		bnxt_hwrm_tx_ring_free(bp, txr, true);
 		bnxt_hwrm_cp_ring_free(bp, txr->tx_cpr);
-		bnxt_free_one_tx_ring_skbs(bp, txr, txr->txq_index);
+		bnxt_free_one_tx_ring_skbs(bp, txr, txr - bp->tx_ring);
 		bnxt_clear_one_cp_ring(bp, txr->tx_cpr);
 	}
 }
