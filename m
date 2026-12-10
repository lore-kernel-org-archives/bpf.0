Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796921465;
	b=2V/ubQLQr3zxthWy6Tnq/4PIK1ZNaU+zve6l3cuhMwk9hqvRFKkxoesoOgMBpOhfDQnS
	 v2zZQaZjzEuWEoVJvbf2v+8ua1ni17xpKJzFt6ZXzazuNvWcve7VXVBY6oRGBLFXDkVHt
	 wWqDYRC/UKJm0ah0K5XIi1tbAqetHNB3v9DqFJdtipEFLC1bI8m4FHwB1mXrkSlg+F4tr
	 vxtzQnKgJVx9HtKPukk+18OxwbCIXxelRiv1hMfXk5miY5tbuEDWzm2leUoNJU16ge/O1
	 0M9h6cYzTPOBqMiKsvo16W0CjerdWqewkv7jxL3pkfXFTmlBqAnSACVPcgOhIuviX/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796921465;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=rfoyc42aTKK2Kwx/w1WDrE0jQ8/DRFqUKiRb5/xDhCA=;
	b=1kL0E1u8T/E2gaWBgsv7yQiAFLrr+Jli5lpcm+x3D7SJTCSSGgDhRf1tDYHj5xgVXvHw
	 OgI/0L9+MPikfvQ8ItWOh8Ohx3voSbxx3ZkIARb68/YTifXHy8+iQyg+OTy4i1zu2MvqF
	 BX6ULUEDSSjnJmfh4auW/+nRmX2PVKdFqBu9CRAzRXjloLA8PQl+jnDeStly3kN7eiV2M
	 jOn1cEaEXJrDPXmkgODxLN+MYxIrUmjolIk0Ti9luHzi+DfRUQaEFuD511koP4ZUAc4kA
	 Q8jRW6Te/oFpk/Jz598er4OwqC41LCGFWc2DD31xIqK/J0A2xdEX4XPVm9YdG2xkiFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="dp0/l4x6";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 354BA606A690;
	Thu, 10 Dec 2026 16:51:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dp0/l4x6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 647321F0092B;
	Thu, 10 Dec 2026 16:51:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796921465;
	bh=rfoyc42aTKK2Kwx/w1WDrE0jQ8/DRFqUKiRb5/xDhCA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=dp0/l4x65d+tYyhprlbP42jGBTasUD1XKhJ3ouHy+8FpFIWRvywcXyNmExHxVadyi
	 MqCmOUXbbcJv4gRVri4ECzlnpR1sJk5ZoSdiDczaqsgP5B1/HP6Xb9savq4+J7Lzfo
	 ZIl/UtUERmFwoSn8nWd0thwX23QqaPVXBGQZvtJShjgP9NzKtlqViZNeDK1gigWomn
	 iCm+OFNGBLAHk1amzFV+YbfTJNj9EPwNqXE2WvUPmcq56blVDLxUqQCoA6xkOdQHbp
	 sWgdFN7WzeXsWmhV4Lasn56U9XdtrIjWmMSIjgRGdt6tT4HdTVFZiZ5FYYs9MHdrgE
	 YLHcYG56EV6Gg==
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
Subject: [PATCH net v2 1/3] bnxt_en: Do not reset BQL of TX queue 0 when stopping an XDP ring
Date: Thu, 10 Dec 2026 17:50:44 +0100
Message-ID: <20261210165050.3047125-2-bjorn@kernel.org>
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
-- 
2.56.1

