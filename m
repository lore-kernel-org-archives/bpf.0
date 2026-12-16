Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797447391;
	b=foTDFhEGYS6DD7sSBBrZs17ZXwhIx4OA9BlcoiIfWwAIvr5u/F7Xn/UpRkRyHkNXKP+o
	 wjiLmnUn4rb1TLW+yRmfuP+Ab4n9q0a+PO8mvC1yW4VUsfJ6akJQjvakVnAlNGcGoqOq0
	 GxCrU70eiBVJGpEV32N9d8cJJGp21LAJ+yvCoo690lQHN0afMDc5vvhVL8PlKZQGZxdmb
	 Lr+J6Ep7eermmnSMxtjHYBmyEjaeUo5SfoTzRRxLJdJOxAXPTOcH7G835A2wI+xxPNgGG
	 Wh3ZkeI2R+BpnwCdaFbM0OxN2pI872XS2BxnMzCdNNDCv/NSthcsvs8tHmUVWGAdhyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797447391;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+j5g/HXB4KfZUplskat4PK5PhICPpX24o9LkPqSM1VU=;
	b=xDdT8XHFkssVOo/AEpwpZ3JTbzBSxXWSJy3mzK99E3kAPmKuzzCvFRgHks49SryuEI2/
	 5gjfqpbivLn29r9tTKU8uAOozWI5H2/Y4uNUoNvsFdOKvEs6v5EW/OFCCt67Ftrib5trR
	 PJzrZ+W2Xi2QNq9xRt961HUmuGyMSEBqkUd+T2+6guHZ7Gpw9yqWSQZm3hSkDohIUhlxm
	 Pc2Rvy2uZhr4HT328M9EAmbvbK7dM7Od+uUpXj+HJZjF6s1ax6UEN6z5Vsb8XC4zsknRt
	 Ab8T8XXYsGW6qhRlUpH84tSaghuiE3NgO6XSpb/UP1ngSbMOFQAQLKGN+TOPf4yDv9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=t0.technology;
	spf=pass smtp.mailfrom=t0.technology;
	dkim=pass header.d=t0.technology header.i=@t0.technology header.a=rsa-sha256 header.s=google header.b=NxNmyJ+2;
	arc=none smtp.remote-ip=209.85.214.181
Received: from mail-pl1-f181.google.com (mail-pl1-f181.google.com [209.85.214.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0441606A33D
	for <bpf@vger.kernel.org>; Wed, 16 Dec 2026 18:56:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D0441606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=t0.technology
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=t0.technology
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=t0.technology header.i=@t0.technology header.a=rsa-sha256 header.s=google header.b=NxNmyJ+2
Received: by mail-pl1-f181.google.com with SMTP id d9443c01a7336-2f066274caeso15286345ad.2
        for <bpf@vger.kernel.org>; Wed, 16 Dec 2026 10:56:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=t0.technology; s=google; t=1797447390; x=1798052190; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=+j5g/HXB4KfZUplskat4PK5PhICPpX24o9LkPqSM1VU=;
        b=NxNmyJ+2LUGqLUPixVc1ZbbeMMYLT7Y6jTyvfA5WBZDihOZRYrxGzcsiq5X7fXLUsY
         4X/kff1+D3Fkj1qhQbvcfJREPAcUd8iHMPjxuoIWbieIFuKBJSZFch0UO1tfvSZn/Tap
         Fikm21xHTZQDh9KZiQ5a4Pv8my4JRbUZig+R57DY6XUc0JPdWNmc8FJakkymaJ81mp2e
         BTVqq3Snqnt9fxCyF+ZOun6pVR6enng+4gcMAOA95WpnyG5dbDmbKlk3DBIpP/bn/SQQ
         wrsEgDP3JrFk4EQnrs4lyFyOlX9h4iC0MzEMhNoOBtTxvLZ8OkU7nS5fWGo4LAKNGL7k
         wXtQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797447390; x=1798052190;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=+j5g/HXB4KfZUplskat4PK5PhICPpX24o9LkPqSM1VU=;
        b=lhKJr8PCT+H4dV9sM1M6khfTjnQBJBv85qfkwKkqysQp+CYGmhFFbeCgb+HZUGhT7y
         7VQs5xcV3oMXeD1+EUTghsUeagBSmadcMPcHzKatXNjbUpqXLOn7noNN2Cze3NjYQwzB
         K43BQuGeqKIADE0iJgVRTfs/MtbTWe99zKB6r4rjNpoNLYcENczwW3mN9EKZ90aEyReG
         kdRus1XH/G2Z/e/2ixTLlm4cR33A4CTZl7kwSMAVMloCliueB6zCPIE9ZFnH3ddhIhuq
         vjNNZ+tySrL8w/iOGn4yOuDY/UOcIbaU7wWD+0YIiUvby8Jk/uAN8Mu22gMmKIb7dlOM
         cSmg==
X-Forwarded-Encrypted: i=1; AL+hErGdHclBafjNu3ujhsb2Z5ds3Xzf9hH5qRYZV2BiC918AajWoycr9L9cNCm2j0xEifrmuWw=@vger.kernel.org
X-Gm-Message-State: AB4q+uH7vghBSLYZ0J3AC/p72QCTfUmYV7GQpDSOMeoX+GDJqTazPL02
	OCYn2K+j2Bk/D8d5EgN8qBvD7OZgERgEBrJAxJQ+NH6jHoOh4uuusyBQ6nCNVf+7iH4=
X-Gm-Gg: AZFdTZdvTeLzBg+kanwARCXebJV9LRGznnZljLXEApkA5d43gi9QigZzoNS/AtFbY2H
	7OT22bDwyDIL3BzGk7+iHxW0NB6HczLZfOqYgAdpFquXHcgZnXSAm4P4eY4Ly6tYRRcCi+RjRtL
	+Z/BoFZtZntmgCXzHOJ9sDprEz6bHP3+S5nxbaepWwCvgQl6F4Y4umgl2mEWtFj9NPZXmgQb4iq
	7leQ48yRE8HT252DrzDzqXOONbrm/2wgJmQfyrk61En1vsC3Br9Got0yaTVUgOvlrFaUiCHhZc3
	cND20qilM1oZO5yEdug8nHrS3b0Lrr2Cvo9UCerDyuuV0/877L0ZdG0drIqvEsDeL+pZ2908/kd
	oUvXi5vuIxS2uLVsRKv0VxHQpw9PkAZ4CnkGEnbgHL9FXw8xnrhrJ1rS1s2lmLYtqlyAVwzIBqu
	FeErhEWe+FWVuPepGvh4ntzF9jsIQlX3AHeV8bucBud4Slayu8/WjBxcnQyps2G2CimSY6A2C87
	YVJ/CMcqASfek70kL7LEx+28PMuv/eHuwQL3+nxD7b6NzS1ms+Kc5EuLT2S5dPnLrJkG9uTVcif
	spO2YasLNQmZVSJ2G4rXcLJoweW5qziTMn4eUv6U4YiIkDQ1+GtUrEKBHhvAg7yKOzTpL87kkAk
	3hvXDnQCnjuei7Q==
X-Received: by 2002:a17:903:228a:b0:2f5:1af0:36f5 with SMTP id d9443c01a7336-2f52121eabemr33606985ad.15.1797447390055;
        Wed, 16 Dec 2026 10:56:30 -0800 (PST)
Received: from spillway.. (d75-157-214-184.bchsia.telus.net. [75.157.214.184])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a66903sm53914515ad.39.2026.12.16.10.56.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 10:56:29 -0800 (PST)
From: Graeme Smecher <gsmecher@t0.technology>
To: gsmecher@t0.technology,
	bpf@vger.kernel.org,
	netdev@vger.kernel.org
Subject: [PATCH bpf 6/9] igc: free the frame copy when XSK zero-copy XDP_TX fails
Date: Wed, 16 Dec 2026 10:56:19 -0800
Message-ID: <20261216185622.5655-7-gsmecher@t0.technology>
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
and releases the original. If igc_xdp_init_tx_descriptor() then fails,
the copy is leaked. Free it.

Compile-tested only.

Fixes: fc9df2a0b520 ("igc: Enable RX via AF_XDP zero-copy")
Cc: stable@vger.kernel.org
Signed-off-by: Graeme Smecher <gsmecher@t0.technology>
---
 drivers/net/ethernet/intel/igc/igc_main.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/net/ethernet/intel/igc/igc_main.c b/drivers/net/ethernet/intel/igc/igc_main.c
index 1fb5f3cbe93c..2afcf31af695 100644
--- a/drivers/net/ethernet/intel/igc/igc_main.c
+++ b/drivers/net/ethernet/intel/igc/igc_main.c
@@ -2487,6 +2487,7 @@ struct igc_ring *igc_get_tx_ring(struct igc_adapter *adapter, int cpu)
 
 static int igc_xdp_xmit_back(struct igc_adapter *adapter, struct xdp_buff *xdp)
 {
+	bool zc = xdp->rxq->mem.type == MEM_TYPE_XSK_BUFF_POOL;
 	struct xdp_frame *xdpf = xdp_convert_buff_to_frame(xdp);
 	int cpu = smp_processor_id();
 	struct netdev_queue *nq;
@@ -2504,6 +2505,11 @@ static int igc_xdp_xmit_back(struct igc_adapter *adapter, struct xdp_buff *xdp)
 	txq_trans_cond_update(nq);
 	res = igc_xdp_init_tx_descriptor(ring, xdpf);
 	__netif_tx_unlock(nq);
+
+	/* With zero-copy, xdpf is a copy and the XSK buff is already released */
+	if (unlikely(res) && zc)
+		xdp_return_frame(xdpf);
+
 	return res;
 }
 
-- 
2.47.3

