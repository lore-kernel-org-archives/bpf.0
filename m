Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797255311;
	b=3AKu/AeUm2O1LiYWL/3W1/vuefYuWmzCPer51a+GBy8w7leymnt4nBP9EfGxmO4l/RgB
	 q1XcGOvvgj8J0nMgHVU3HIOj3EYiRQENuIYAOYrnBx1cfYBgkU3r+r3ozj1YqIszlJhKL
	 a0EJqvMmaUwZGlUqVXRfMWQ3MKpJY00AA6nfXwVamzpb0LIldr4Oeh4ZL5HJmdlxuXQNo
	 i7w9/dLFiD+EffYymsCq6y9sOp603FmsMJKVAH9JTS9TEesTGq90aRQqxapoSL6tn118M
	 9HjNWkNHzTElHDJsQ4bC93H7WMB+9gSjCiqeTcIc1Cc8plo5i+AzSSBAF5Pvz2o97sg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797255311;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=0hyyBqiZDtkCxvFDTWeTKiJ5K/stBxJ3rdBzS8JhcoE=;
	b=I+dFD0HLb8BXV8yFaSgwml0I88wIqw/b7IcgRqmxNoXX6vsOKdl3LvAzDJnvHfW9cStT
	 E7p2hVXLlUHbIQmkTCsSKkwktkQKNUr9ndde2WbEPN6swdMG0VxHb5y+81pMDXCIeN1CO
	 W4fbMxxnv9XOu0Lmxnp0M7fN7gbf09kv/5Hrw1R6gHAEJN4OQP98YHprGjwOUyQR+Qw2T
	 rj5HcA0wUBsFQbJ8kfdAzetgTQJ2KepJ/xz0RiLgwpQwB53YCjrf5fHb8+w2p5W/AWt/o
	 B2PMxPb6DxKl+mC86ul0luJE+WBME8xi04kYU8SRJCPeecai0HYKzbXR3z0ZAPGv8EA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="faGdTS/o";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CF4F606A327;
	Mon, 14 Dec 2026 13:35:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=faGdTS/o
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C60D41F00936;
	Mon, 14 Dec 2026 13:35:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797255311;
	bh=0hyyBqiZDtkCxvFDTWeTKiJ5K/stBxJ3rdBzS8JhcoE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=faGdTS/oqE1mUHf00G6660x8ovnRcg8hWI8ZupvFObdluYctPQ/Vx3onEHMXEhuEJ
	 b4TNklfvMNJ89PFg8CdKIGM3LpB6Hzlh3bcETtiQZuR9DfbHTKtLo9i32y9CLV6x63
	 Na1xJ4WyAihZcAIMizrpjHPJDrviB+WtX9M7UwnmRlBYzRRCIMPM+pCwQWb7meKSBv
	 MYcq+N/I9YolLxnjt6UqIrpHuQSf3IO86y3GoG9cKuEBKQHMsqy0Wl8sICq0hASwbt
	 StsBnuHkssKU8VgZg1FLgZgARzvopWnHMf9GIBRzNKuTb5TwSb7Y6/BAnXJ+N1qkxH
	 hNTwh9P9/RBJA==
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
Subject: [PATCH net v3 2/3] bnxt_en: Restart queues without unused AGG rings
Date: Mon, 14 Dec 2026 14:34:39 +0100
Message-ID: <20261214133447.3099126-3-bjorn@kernel.org>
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
Reviewed-by: Michael Chan <michael.chan@broadcom.com>
Signed-off-by: Björn Töpel <bjorn@kernel.org>
---
 drivers/net/ethernet/broadcom/bnxt/bnxt.c | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/drivers/net/ethernet/broadcom/bnxt/bnxt.c b/drivers/net/ethernet/broadcom/bnxt/bnxt.c
index 7d4a0b232d2f..00a2d5b36c11 100644
--- a/drivers/net/ethernet/broadcom/bnxt/bnxt.c
+++ b/drivers/net/ethernet/broadcom/bnxt/bnxt.c
@@ -16766,9 +16766,11 @@ static int bnxt_queue_start(struct net_device *dev,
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
