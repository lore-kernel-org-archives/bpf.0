Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796807403;
	b=rncjUUgGdiQTs18nFOGe8qQsQ6pd1bthsYlOXyQVVyOUQ3+N7mTsgbGVJJ8tXZzQPcqr
	 c2z8hWoSXZHQSumDOdC2q6yHrnScZtDMWNzLPelPP2ihGNAVbrbFdp5rBuwf2Nw7eNUD4
	 J+mh3hv1CGIEWswt68FADA9KxzWq89pYGV5jYO6NyT3v3i65exIt1IlrCt4+G4RMGL6fK
	 idQk9bcCHTzbBTuQ/xW08uNRzG/ijwqaHx6BfwbGKcnwKT1X5nB9lhKHpI3nlx2s+bCtQ
	 DpraniVJmyjPKkJzGoEx3rHxaJzBdnWERTUp+tMC1TB6VazxDxYEHHW328fjhzzS3iw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796807403;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=XGRKmBcvfak586ggXgNAhBQIfyjE0RCUYuNF9SEJ4yE=;
	b=iVQajZrZQy26NACe/r0XYdDLaCWIEWm5I7HW2QAHaJJwvDrxy/cfTsm2L50zcZwD+EaD
	 41wDly/oo8ypu25vg9QlIzb0eceUl05tJPnRk4ylqOxWL1oHgROtg31On4o16B+GjdBMA
	 JKlgtAj7Xq67XwnIoFptDSSgFqS6lF2fKL3cLwJKbr3IVR8c/tFLM6iRF+CKYb3sbzqzv
	 gKzC1hzk6bUHPlYy9AiNfKAhY7lYDrPzI4XAx9veg2KRboVmPXlcYWGezratibPGBu6FG
	 T7nsIE6bRN3sjilpmTaRWAQtvYsSLmZykIIkHMVsKad+BvqAiIBTok+2SUfaO0bXpNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ne9FBdEG;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43948606A330
	for <bpf@vger.kernel.org>; Wed,  9 Dec 2026 09:10:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43948606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ne9FBdEG
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-3874cf7625cso944323eec.0
        for <bpf@vger.kernel.org>; Wed, 09 Dec 2026 01:10:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796807402; x=1797412202; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XGRKmBcvfak586ggXgNAhBQIfyjE0RCUYuNF9SEJ4yE=;
        b=Ne9FBdEGdBPVXkMtRl5Y3yL8ZJfxHthDR7bFUQRycSW9Qk929VA5pIPLlv+LOxJc3M
         a3oJWvi5HK5l7ILcDxUr5fJFuJwr6SUzJ4+9h/Xgkeeis1QxfG4LnvwVf/g8k1+P4mnh
         YMukvpz9UVJnVXAbeq4C2xcAC+oFEmBHzjY/LXT7nl4jO7G1ClEqNlUnCI7EzmwF0pzg
         j0AxtbfbTN4JrJMeKAzyIip1dMOd6RFu3m17V9OlrRCBudfLVKxCFHoC7TJEZbsvAUjP
         0rbor4wQ4QQ1APg8mzu89nRW7gYlym5m7gDFi4TdN9kROmf0+HI4roZdivFnSmW9fWb4
         SVjQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796807402; x=1797412202;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XGRKmBcvfak586ggXgNAhBQIfyjE0RCUYuNF9SEJ4yE=;
        b=Q5DSPeWZqSsxCbE7s17dm8seEDMgqi4R5xtitGNySxWxGhqKcHGlRDHzuLVzYPJRu7
         cWjRoJzkQn0sHbfpdbgjlKRqPO7gGPupKqNk3gFGBevQEfYyK6FGcQsKsNSuwq17kr3r
         7QIGYZ04ksEhkcCGu9W7C5f6LPYlmaVdQaTVwaUaXyyVOTS3rLF3Ex/cPKMiheG4/jI/
         dvZPhD0vDPlYLIa98aqSvCmS1J4cDE0ehCLLTmaWB1qxAW4dumT7jPec3tVIWFuYPoAa
         Qvk2Odo0/8IEvkyvsxxDdy3+TPvvpRwQKdaTUrKBmX3jzf/weP0rwgdVwOSbN4OhTJfP
         DwZg==
X-Forwarded-Encrypted: i=1; AL+hErFAz6a7jTOC7DtH8IXQnG8tBPICcLwNeIPFl1gOeLwCXL7h+L/eQ6CFrJ3Fs1LmusPzqpE=@vger.kernel.org
X-Gm-Message-State: AB4q+uF2cnhdOKfbWgqaqqSal874Y/KdSmClNTTYov7gYmY0YnG23/JU
	bsRdeDhXtcz/Kq0bj56UdMA2YijTvAiB7nJ11fonMs1UTRSu4MHqROLh
X-Gm-Gg: AZFdTZffYirMePYR/4A2pGIs9Hn20xqS5J905oOA2TQWxtQ+K00T+eAbW5c3LUgytXv
	weivuCRN6cHsSyXKv2gRTeTmOIkAdxd+auKmMLee8fG4pDPgIwN2eMayxRvk7BJ2oyuk/22cEYQ
	s/r+K+ZHsPbyrpc8xyN6POsyJdumcOgoijpIIVVQQQlqCC/G88HVcaVb+G0OExOX5PYnHrw67r8
	1YSyhDNpD+RB2YpCXNueDnAqp/JGtGG8Ps6cB/b81XX6vA+dqS4nOfg4656dB5bsL6ad/Ak5qpj
	l/EivP3zHUC79EFpsTZXlhpJk85/el55c0nta7czhlotQJy793zApRYD+vRAJnhbihSrXi3najE
	y9uxddHLSzWM6+HzNeaTbK4FztP0G2D8R+/Tbx9RvRSo7/CzxNrDqeDGdfv2my6eHPOHHNcsRe6
	blurtxVko+iZWuYzU8Ry73tS3QPDlHSB6Jd108CgekRuM0Yxp1fOaN7pN2FP/A0VLD7yPiQAAGJ
	0UAWM1/8a0Tn3Qp9B4nNUhBmALtWkucKzIgBmgtMEmSBmerzoahAZ2E0QHpR6jvJDxEHsDP0eDv
	2MrIYdYi7lUjLBo1DgAeQE3SI0A1C2IRKOW6mydNjm6dQgFP9nfHLCiDgwVu8rr7djXZlIR7QS0
	PfLVDYP+A+VOAlpThkbCyvCbFF57fvMsC3R99N0i1wsueg6RbLTaSskqSoBbNouvNjDGCJNQKMw
	==
X-Received: by 2002:a05:693c:69dc:b0:386:a70b:75dc with SMTP id 5a478bee46e88-389bc54f4abmr2113251eec.11.1796807402411;
        Wed, 09 Dec 2026 01:10:02 -0800 (PST)
Received: from localhost.localdomain ([38.114.108.154])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389befe690csm5812060eec.28.2026.12.09.01.09.58
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 09 Dec 2026 01:10:01 -0800 (PST)
From: Jason Xing <kerneljasonxing@gmail.com>
To: willemb@google.com,
	magnus.karlsson@intel.com,
	maciej.fijalkowski@intel.com,
	sdf@fomichev.me,
	bjorn@kernel.org,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	horms@kernel.org
Cc: netdev@vger.kernel.org,
	bpf@vger.kernel.org,
	Jason Xing <kerneljasonxing@gmail.com>
Subject: [PATCH net-next 5/8] xsk: group the Rx read-mostly members of xsk_buff_pool
Date: Wed,  9 Dec 2026 17:09:30 +0800
Message-ID: <20261209090933.58563-6-kerneljasonxing@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261209090933.58563-1-kerneljasonxing@gmail.com>
References: <20261209090933.58563-1-kerneljasonxing@gmail.com>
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

Collect the members that only the Rx path reads into a xsk_pool_read_rx
group:

  - fq, heads, chunk_mask and chunk_shift are read by xp_alloc() and
    xp_alloc_batch() for every buffer handed to the driver, chunk_mask
    through xp_aligned_extract_addr(),
  - headroom is read by the same allocation path, by xp_get_handle()
    for every received buffer and by __xsk_pool_get_rx_frame_size()
    in xsk_rcv_check(),
  - frame_len is read by xp_dma_sync_for_cpu() and
    xp_dma_sync_for_device().

All of them are set up by xp_create_and_assign_umem() or
xp_assign_dev() on bind and never written afterwards.

Signed-off-by: Jason Xing <kerneljasonxing@gmail.com>
---
 include/net/xsk_buff_pool.h | 17 +++++++++++------
 net/xdp/xsk.c               |  9 +++++++++
 2 files changed, 20 insertions(+), 6 deletions(-)

diff --git a/include/net/xsk_buff_pool.h b/include/net/xsk_buff_pool.h
index a1a3ed23b4ee..614e357ea670 100644
--- a/include/net/xsk_buff_pool.h
+++ b/include/net/xsk_buff_pool.h
@@ -82,18 +82,23 @@ struct xsk_buff_pool {
 	struct list_head xsk_tx_list;
 	__cacheline_group_end(xsk_pool_read_tx);
 
+	/* RX read-mostly hotpath cache lines */
+	__cacheline_group_begin(xsk_pool_read_rx);
 	struct xsk_queue *fq;
-	/* Protects generic receive in shared and non-shared umem mode. */
-	spinlock_t rx_lock;
-	struct list_head free_list;
-	struct list_head xskb_list;
 	struct xdp_buff_xsk *heads;
 	u64 chunk_mask;
-	u32 free_list_cnt;
-	u32 free_heads_cnt;
 	u32 headroom;
 	u32 chunk_shift;
 	u32 frame_len;
+	__cacheline_group_end(xsk_pool_read_rx);
+
+	/* Members written on the data path. */
+	/* Protects generic receive in shared and non-shared umem mode. */
+	spinlock_t rx_lock ____cacheline_aligned_in_smp;
+	struct list_head free_list;
+	struct list_head xskb_list;
+	u32 free_list_cnt;
+	u32 free_heads_cnt;
 	u32 reclaim_descs;
 	u32 tx_zc_pending_descs;
 	u8 cached_need_wakeup;
diff --git a/net/xdp/xsk.c b/net/xdp/xsk.c
index cf4b2e34e50d..d942c9fb901c 100644
--- a/net/xdp/xsk.c
+++ b/net/xdp/xsk.c
@@ -2282,6 +2282,15 @@ static void __init xsk_struct_check(void)
 	CACHELINE_ASSERT_GROUP_MEMBER(struct xsk_buff_pool, xsk_pool_read_tx, tx_descs);
 	CACHELINE_ASSERT_GROUP_MEMBER(struct xsk_buff_pool, xsk_pool_read_tx, xsk_tx_list);
 	CACHELINE_ASSERT_GROUP_SIZE(struct xsk_buff_pool, xsk_pool_read_tx, 42);
+
+	/* RX read-mostly hotpath cache lines */
+	CACHELINE_ASSERT_GROUP_MEMBER(struct xsk_buff_pool, xsk_pool_read_rx, fq);
+	CACHELINE_ASSERT_GROUP_MEMBER(struct xsk_buff_pool, xsk_pool_read_rx, heads);
+	CACHELINE_ASSERT_GROUP_MEMBER(struct xsk_buff_pool, xsk_pool_read_rx, chunk_mask);
+	CACHELINE_ASSERT_GROUP_MEMBER(struct xsk_buff_pool, xsk_pool_read_rx, headroom);
+	CACHELINE_ASSERT_GROUP_MEMBER(struct xsk_buff_pool, xsk_pool_read_rx, chunk_shift);
+	CACHELINE_ASSERT_GROUP_MEMBER(struct xsk_buff_pool, xsk_pool_read_rx, frame_len);
+	CACHELINE_ASSERT_GROUP_SIZE(struct xsk_buff_pool, xsk_pool_read_rx, 36);
 }
 
 static int __init xsk_init(void)
-- 
2.43.7

