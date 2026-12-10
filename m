Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796921469;
	b=yIWjneuqPPEcgRiO+kFSB/IDH/iLXan3LOkBlnk8sqndTuyXKCaKvGteBrl1oSNm/cBI
	 EoIcnAhM47I4oPEHc/Q3KAFO/xja9JsRqK5ySPKO8UxRWGgu+PKmt8232WTJ/muGtRDsr
	 LHKRMsfZj9WMjlwy5h6rPo4NRbCQ2UKc4bcch/slDFMfaVdZc/6x7+dqkGGjP2qkGmAz9
	 1/xOsUbXa/RoCXK2+KgGtIV/WLHh2FHGZmkvS9VjUrEAH90SQ5QSCM7ss0Df7vPuBYjeH
	 6RfodDrPvPTTKAZS6QzSvcElYslEwydTtO4EB+RSVo2zVcaiUEUZkrmmPsxgHMfA+Lw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796921469;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=ft1ps7TL4VbEI9hF/7jOrtO6fxUknTltaxK4nYwyaoY=;
	b=KScYJcaVE3V4JGrM3imRUjSrH09CmKUX17xaZHTDxNtrjPu/8weIvzFAE1MxtT7A+u5C
	 f1U2wXz8vaJsM9dHHaMoF1bm0rjE0QqknkduDkvlDbRN7V8gxByvspyaBKLIvxR00BbQ3
	 xyVyFLFXe65xkhI5fhLeWdnC9T6TJsNqGgfxKyspOz3yij6rnflcKcyRoSr+rSyJs8xBL
	 5Yihv04xDCZNG4OJvm+WM7FroHzLBagTbxvIdaBHYSrBoVcEmtcuHIjoqheDxU1fWmkMb
	 60uUG48zwsUvF+nRAfU7aKaBsHgGA1Zwa/mvb977mnUn9pPWY8QH7fufJj+U/sVaw5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nzb+SuO8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B5B7606A325;
	Thu, 10 Dec 2026 16:51:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nzb+SuO8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7AC571F00A06;
	Thu, 10 Dec 2026 16:51:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796921469;
	bh=ft1ps7TL4VbEI9hF/7jOrtO6fxUknTltaxK4nYwyaoY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=nzb+SuO8RmMo3tFBWy4qNrHvzV9WkcNY77m1HP/lnVZfr+hlMzfvrxlCnR4c1Du62
	 PGxa/Zh+phYSQ3jeRKi5wvkdKC60z/nPhRFHy84jxj1BMhcFTvmvCx7cKyQwswbzR4
	 mxi1VwdsJ54I9JRgYGQX1xGMQ/qfJYRlfzqj4sUbF5ch21pr6EHK2DLObe2MjdbHhw
	 60PKY1ny77KKe3G0BIqbZKXCh6Bud3GWew11DVIR2/7h6Zyb1fDiR+Q79FEL5UooO3
	 Y9ym4Dtmow2NAtR4ygjnE897BehJG/b0LogScdMMPxQ3YDKQqghMufHf2Xkvlm/4Aq
	 w1tLEHodoa4rA==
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
Subject: [PATCH net v2 2/3] bnxt_en: Restart queues without unused AGG rings
Date: Thu, 10 Dec 2026 17:50:45 +0100
Message-ID: <20261210165050.3047125-3-bjorn@kernel.org>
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
-- 
2.56.1

