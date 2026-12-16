Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797447390;
	b=kRfE9Y6kC3FRwffH9/fKfYk8luoJOeuLfcPoRTLaMDHyHWp4VmZPGqUbnmwpVP5QaQ6B
	 RYxIp7vWLKgdPEckLCNJ28cyQJlLFbRA2MLiUTw3COv7m8YddziaaB41rxPiB1JO3rVZs
	 IS9b/8468zlKa3GAaT/aUn5ywaTgLDDyEVS3v+eNIwOqerv/xQMng3k1+qaeV0DuIZ/v8
	 r7M3lqPpSZSVKKWvWLasyYmsVRiCiqZMOd/N96cmqlQjSZq9Psw8ev+hGuKzNPjXXzZV3
	 hhQ52QuecJ1vO64z0Ttko8VTjWVOqd0bAZi9BKjX6sJm7kOdghkT/gVd63/qFYdKA+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797447390;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=JbiDy7503N2j8aliU3XyFpj2jr6+QIkeW5MGNtoWYCY=;
	b=sU6RSkE93rPOaPgTOXqDfsazeLiGB5SmuDjIciJV0O2eEpf2/WOnHxyM9zlFZ1QFJeXA
	 WX1CpaITv6ka9QceB/dxgGcwjw80HyB7eMinUxkXDLDX/DbkADGoGxnQJb7Q1kJKBsPuk
	 WDV5W7+9QheAOeUt9ZxjGUuBGE0VOQUpJsXCkqwM8eGAZUCMlyP/vxEaMdelAnrpEA+2g
	 W+CDx/b9JA6B333V3P6MNA9K4Xq9XPIoO+AauxsdLO+k/YQP7QnieQVsfuZx+0W6e0pOS
	 IAbSfvjqpCaeS6fXS4pDTwtzvy7AMaYZwOrdKyWA0FrizIx0TrpaoiNHOpYDtiqF08g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=t0.technology;
	spf=pass smtp.mailfrom=t0.technology;
	dkim=pass header.d=t0.technology header.i=@t0.technology header.a=rsa-sha256 header.s=google header.b="jS/VSBVt";
	arc=none smtp.remote-ip=209.85.214.178
Received: from mail-pl1-f178.google.com (mail-pl1-f178.google.com [209.85.214.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF8A9606A32D
	for <bpf@vger.kernel.org>; Wed, 16 Dec 2026 18:56:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF8A9606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=t0.technology
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=t0.technology
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=t0.technology header.i=@t0.technology header.a=rsa-sha256 header.s=google header.b=jS/VSBVt
Received: by mail-pl1-f178.google.com with SMTP id d9443c01a7336-2f53ee71e36so699565ad.2
        for <bpf@vger.kernel.org>; Wed, 16 Dec 2026 10:56:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=t0.technology; s=google; t=1797447389; x=1798052189; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=JbiDy7503N2j8aliU3XyFpj2jr6+QIkeW5MGNtoWYCY=;
        b=jS/VSBVtxcKfyQxVYHXWjhPCaKe0snY0rBFzakP+/7zuB3cHRll1HuYkB5RUz//xj/
         Xw/H8x012Mupr8YmsqIpLzBU4pZQEtYn0vorDwnFZ/2aKvreU0mzz3ajDHUmQcfYnGO7
         +RYBl7t1LFWRakCJ2v34ZhSi8MvmpyGupWeTJhD9lwCLWDl4gFLoh3MUnOi1gQfv4zbG
         JO5BOZjwLeN/Lbik92EUkKaRyZhaWuOBubMT6MpuYm7E8nlNKWDJcO1pwGWid73/5VjM
         6scDNSeRBdJ3ajLQ4k93C6CiwYbiFadloacOdBu0roDIHhIABdcvOkR3bRnW24aEUFOg
         U+Yg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797447389; x=1798052189;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=JbiDy7503N2j8aliU3XyFpj2jr6+QIkeW5MGNtoWYCY=;
        b=QF30RilMo5hsiEZaqXwClMgaWiM7QHA8eqdU5FBzd0QKZFPwT3Nf6KGBlBqGFNeDt6
         gahMuxq3ZawGoSft2WSHfDLuGm8vavuPq5ekxuInij9YgmxCF+a3h4ESzkwQhsppfWke
         OtjRis7DH7dBwrkicXb5FyQsjx8V5sPCxI9aY3/lO8ST92xztt7UCQxE4TCiTjmR/ObU
         yOwO3eBmPRYEuMPCfQicyMCqVUOsMVuKbRksSjqfTbfU680xRB2PUnrMk2nDr8vCXt/P
         Dkj/TKdCNkktRKQpwq6Xm5mkxcN5vWPoFk50/QhDvMwOCi4fp7CbbtVlFWLFpLvfbGk9
         9FcA==
X-Forwarded-Encrypted: i=1; AL+hErEDfDobOKs4XbBmllj+7m2fnwWnPm/rRcc5cuQ2Af/4ePW9ycoT02aLrC+La7A9v8g7ePg=@vger.kernel.org
X-Gm-Message-State: AB4q+uE2OjCyvQhNjluueIShTgNZooQAoid6rEToWNAEiSAZCB92MMRT
	Ntkj0Q1z+o7mphDTy6er8FtwmuuVWz891tIuBip5TZByygZJLtxvGQY8ul/6VP5MaCA=
X-Gm-Gg: AZFdTZcN91yVq6aE1Isx5/DRFanqpPEMLIIGvW02RZ2c2L0N4l8pHzfPl5znv7wTkV2
	ag2P+PtjoPiswLBPhKFvP1fGcgcKxITE5WzXe/0b7Y5+2qmilk0jRYML+iyEKkT2+RQwxCtVLvo
	Sfz+2pZz7iYo2KmizKM0CVyjcV3IeAzmIcex1afoRrguswSaS3wjCM/BhE36UuQVCVr27LXYUO+
	b4LuxN/bqfsOhR9rRWlU7A5plMOkglcO3nG3aNPoZEw18Tcf3ACvEpjrMWiBNEQRGES+x5uBBL2
	SCjKrokuu9TcP4lSMD8UwCjoJurvtAFs/25NOhE4YbAPtZAlnS35RK2U5L1vlEhr1cC/WhdAvsU
	fcHncWlMYihWzXGzAP8FotxJrOCG9TphvvO5HzPy/HMjlw4v06oYRRQKgKtiwcIJccv4q4KF1Vw
	kMKZBcdwDuTm6lRehOd6wAKWutPA1E3b+dDoMu5jJew75rKq9I7Q4Etw4TYEJ8Ew1HGNmlfvna/
	0vuSlhxtr8Ib/50/5cLV4Bz+uTmjqIsAqdSCr489ubJr5rGUMW+JDjTCrZC+c5H21edhXGMYrE3
	tug4wRd1wPORwVc875vqJ2vfFPQCeyBVWUiJYAczu2boHrrBS59YQJbs484zKHXzegX8AM1Y7rA
	9N2onkZMtJgOlYA==
X-Received: by 2002:a17:902:eccb:b0:2e9:734c:5025 with SMTP id d9443c01a7336-2f5212d4c32mr32762035ad.21.1797447389429;
        Wed, 16 Dec 2026 10:56:29 -0800 (PST)
Received: from spillway.. (d75-157-214-184.bchsia.telus.net. [75.157.214.184])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a66903sm53914515ad.39.2026.12.16.10.56.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 10:56:29 -0800 (PST)
From: Graeme Smecher <gsmecher@t0.technology>
To: gsmecher@t0.technology,
	bpf@vger.kernel.org,
	netdev@vger.kernel.org
Subject: [PATCH bpf 5/9] igb: free the frame copy when XSK zero-copy XDP_TX fails
Date: Wed, 16 Dec 2026 10:56:18 -0800
Message-ID: <20261216185622.5655-6-gsmecher@t0.technology>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261216185622.5655-1-gsmecher@t0.technology>
References: <20261216185622.5655-1-gsmecher@t0.technology>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

xdp_convert_buff_to_frame() copies an XSK zero-copy buff into a new page
and releases the original. If there is no Tx ring, or
igb_xmit_xdp_ring() fails, the copy is leaked. Free it.

Compile-tested only.

Fixes: 2c6196013f84 ("igb: Add AF_XDP zero-copy Rx support")
Cc: stable@vger.kernel.org
Signed-off-by: Graeme Smecher <gsmecher@t0.technology>
---
 drivers/net/ethernet/intel/igb/igb_main.c | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/drivers/net/ethernet/intel/igb/igb_main.c b/drivers/net/ethernet/intel/igb/igb_main.c
index 131df3e09ba1..8c564ba33d5e 100644
--- a/drivers/net/ethernet/intel/igb/igb_main.c
+++ b/drivers/net/ethernet/intel/igb/igb_main.c
@@ -2955,6 +2955,7 @@ static int igb_xdp(struct net_device *dev, struct netdev_bpf *xdp)
 
 int igb_xdp_xmit_back(struct igb_adapter *adapter, struct xdp_buff *xdp)
 {
+	bool zc = xdp->rxq->mem.type == MEM_TYPE_XSK_BUFF_POOL;
 	struct xdp_frame *xdpf = xdp_convert_buff_to_frame(xdp);
 	int cpu = smp_processor_id();
 	struct igb_ring *tx_ring;
@@ -2969,8 +2970,10 @@ int igb_xdp_xmit_back(struct igb_adapter *adapter, struct xdp_buff *xdp)
 	 */
 	tx_ring = igb_xdp_is_enabled(adapter) ?
 		igb_xdp_tx_queue_mapping(adapter) : NULL;
-	if (unlikely(!tx_ring))
-		return IGB_XDP_CONSUMED;
+	if (unlikely(!tx_ring)) {
+		ret = IGB_XDP_CONSUMED;
+		goto out;
+	}
 
 	nq = txring_txq(tx_ring);
 	__netif_tx_lock(nq, cpu);
@@ -2979,6 +2982,11 @@ int igb_xdp_xmit_back(struct igb_adapter *adapter, struct xdp_buff *xdp)
 	ret = igb_xmit_xdp_ring(adapter, tx_ring, xdpf);
 	__netif_tx_unlock(nq);
 
+out:
+	/* With zero-copy, xdpf is a copy and the XSK buff is already released */
+	if (unlikely(ret == IGB_XDP_CONSUMED) && zc)
+		xdp_return_frame(xdpf);
+
 	return ret;
 }
 
-- 
2.47.3

