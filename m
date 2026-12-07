Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796661441;
	b=mAJr4s5uj51luZnQJxoU4+npB3UIHBXuvoqw0vBohRLJI/G9e5zICImr7VYyS/DbZAET
	 Fv1xflA5/H+NkvOmkupilWFb08qDHu8UE5falzG4Mt8OqxVveJmQaR7g74yiNHXjwedTX
	 fd2+Q5XaXdFkkyJ2phPOX8fQoEjSh71VhTc9p8cKEtHO1m10hs2TddkRzeuVKDAY4rfaU
	 HK7pGP6VlTJuQ8W2RK7loW0pLSwwQitnnBd7V1IellyD9zUrZWlK3Kv+WRzYc92B3AgtG
	 zHwbccbclxGJOFI9+ByaM40NoxyEKYmJ16j6vQw03JKqc4kQ4zR41ONGnNxeqWFQLZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796661441;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=TUxGIZ57zpc3tqLJxFJGcJ9Sz6K3cjZUn7lJbwgiPAU=;
	b=co8Xr84G4P5jCFt7Gim2jKgAyHfxj7nT8LZkcsQQzoNs7j+TPzSU0xNnY2T4g2xSpwBt
	 0lHxqF9O/YREUEubJB3nR8EWKBdVyLK7mlRjvqK/z8EI+PFKPLlR+4+nk7zlBfwVUUejr
	 n9WEMwUkYOwytxqcxNtBIsWaS9xJvjXUCGPS8gmahpyJE3BY0+slyu8TSMzx0GlDlvjF1
	 v744FabVyC9LSDoD+zmVosbAnjICDd8M/GO7JJ2aChMZQzsLwLzwtHXrDmhcG+tkUlU9h
	 qE664nODfcUaPXMSg/IVSV5GIxFWAERyEqSy0kTUs06dAmE8JgW+8mpVRJBDRXD8CMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=orMBo8Cc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9E5C606A335;
	Mon,  7 Dec 2026 16:37:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=orMBo8Cc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DE1711F00A12;
	Mon,  7 Dec 2026 16:37:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796661440;
	bh=TUxGIZ57zpc3tqLJxFJGcJ9Sz6K3cjZUn7lJbwgiPAU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=orMBo8CcH0A6kHIHXl0qTEOxATlbrzHPiYO9fpYoi0IMTDYO8dWDKsnkbpEcYtwCX
	 Mryyd/qDJAZ0u459imQp1Dl2+s9+yJuQEUDCTc8wHV1o1dXU0mkCrmgsBOdBBxbJVe
	 dpzLHBcrgpYRqAjE8VLmhB88ugmbPnn8y+Cvve6ZZq+ZL5bnwHsWOOTDra4FLc4Oxd
	 inE/1VAYGERIp1zRWqi9SSPNEliUPcwoNcLHMijEstZBe3TwnEjUXg4/atT4nb5Bon
	 nNGDMnDfHGaZRcYVV+LZHJqHhIDLzaYxpOEaE4tfAVYn4kMGl/yuCt+vs9XQ0FQaHf
	 uqZ/xouQhlZZA==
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
Subject: [PATCH net 2/3] bnxt_en: Restart queues without unused AGG rings
Date: Mon,  7 Dec 2026 17:37:00 +0100
Message-ID: <20261207163704.3826223-3-bjorn@kernel.org>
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

bnxt_queue_start() allocates an aggregation ring in firmware whether
or not the device uses them. It does not at a 1500 byte MTU with
hardware GRO, LRO and header split off, nor with XDP in page mode up
to a 3.5K MTU. Such a ring was never reserved and has no ring memory,
so the request carries a stale DMA address and length. Firmware
accepts it, but after enough of them fails the next ring reservation:

  bnxt_en 0000:01:00.0 eth0: hwrm req_type 0x17 seq id 0xfbd3 error 0xf
  bnxt_en 0000:01:00.0 eth0: ring reservation/IRQ init failure rc: -5
  bnxt_en 0000:01:00.0 eth0: nic open fail (rc: fffffffb)

The device stays closed until it is reset. bnxt_tph_update() restarts
an RX queue when its IRQ moves to a CPU with another steering tag.

Allocate the aggregation ring on queue start only if the device uses
aggregation rings, as bnxt_hwrm_ring_alloc() does on open.
bnxt_queue_stop() already frees only rings that were allocated.

On a BCM57504, 75 RX queue restarts through that path, from a
test-only debugfs hook, made the next XDP attach fail as above. With
this patch, 300 restarts and 12 XDP attach and detach rounds passed.

Fixes: 2d694c27d32e ("bnxt_en: implement netdev_queue_mgmt_ops")
Signed-off-by: Björn Töpel <bjorn@kernel.org>
---
 drivers/net/ethernet/broadcom/bnxt/bnxt.c | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/drivers/net/ethernet/broadcom/bnxt/bnxt.c b/drivers/net/ethernet/broadcom/bnxt/bnxt.c
index d2d82d7808b5..a998d5c0a702 100644
--- a/drivers/net/ethernet/broadcom/bnxt/bnxt.c
+++ b/drivers/net/ethernet/broadcom/bnxt/bnxt.c
@@ -16703,9 +16703,11 @@ static int bnxt_queue_start(struct net_device *dev,
 				    rc);
 	}
 
-	rc = bnxt_hwrm_rx_agg_ring_alloc(bp, rxr);
-	if (rc)
-		goto err_reset;
+	if (bp->flags & BNXT_FLAG_AGG_RINGS) {
+		rc = bnxt_hwrm_rx_agg_ring_alloc(bp, rxr);
+		if (rc)
+			goto err_reset;
+	}
 
 	bnxt_db_write(bp, &rxr->rx_db, rxr->rx_prod);
 	if (bp->flags & BNXT_FLAG_AGG_RINGS)
-- 
2.56.1

