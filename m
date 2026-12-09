Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796807407;
	b=s3YN95SfBqlD7gRBEYSFdcAv5bv7YKCnrEqS0mdI0FkJ1SOmHGVbQuazs560FvDg16ec
	 VGARXWp0jFg1Dmk9QwuZTpDSTL7JEu/qSnThff8JupMZp6NKO1WT2EFhsm0ecTOJwLI9c
	 j4JzA7nEY0SdSFZYU3wO3cMmaNevxth2UTsFohjqzoUmeol0QxsTFRiSIfFgeZnwOuLs+
	 zGkT6KnE8jy/9kN5VNDl44AeN4p85zJG430cilZDUb+FNPU/yFuyNb12Qytewl3u+1R8V
	 14m1XusL2kmkWgqPP9MBk8prJvkJd0NIHk+WlIlNvJQ167sxpDIJop1E16+rYcckE8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796807407;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=AeRdhhb+F2KWZM8WGWoJ9U/aBLG55KVkgeyvHOQQw/E=;
	b=RL0PbJj8O8u54mfo/tsci4BWJfwKQQJb5T16fAwuPnZW8icEgZSfl2ItO8jXTVas4Otu
	 yXCFkT5ZnQLw50CyDaMV8I80QG0GdJYDOEVaEzN9tr4ZKsg7ghGPeWNElgR0RpW9VzbKl
	 /tuDnCjnY9RW1xf+s0yS6dV3IWLF5GO2pxoKqiZYbwtyek3E2dKy7DWI3ETfy4EwsI+ID
	 QWVANInxDF7fI7f0UekGMjfV4/RSJDlvHZ7klpCQHG/l9l3knElMns5o4bqv/zsrzkOky
	 O1KxuXyYaShMJlQ8CDPWNfzDBbAYEJLDXWf/O0KPonL3FoVxn4R3Cag4gWvkJzOoOdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WHhzcBVt;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FB36606A31D
	for <bpf@vger.kernel.org>; Wed,  9 Dec 2026 09:10:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6FB36606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WHhzcBVt
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-3874cf7625cso944437eec.0
        for <bpf@vger.kernel.org>; Wed, 09 Dec 2026 01:10:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796807406; x=1797412206; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AeRdhhb+F2KWZM8WGWoJ9U/aBLG55KVkgeyvHOQQw/E=;
        b=WHhzcBVtPRTFTxMhbJhLFkZqdjtKchV4XdgG3TCx7fY14QZX4QISRlsjlduod0tTr4
         LXh6P9aZtwB7ndeqj6lfZJ05bQ5KT6dZlP9JvoZPNcQqYlI6MOXH4F/Dl2H6q1Xb91Kf
         na6et2dOcmtkMKhXM2C6NjwobMoPd8CbeY/o+bipGnyfXJYhmQEmZjg4Ea0oj8XMfhf6
         H2kz9y/lKLBf7uHHc5N3s2B0pOydh5GiUm1Xziw1kKnn823lJdGE3EUTKY+vOORSldFL
         9TmVnaqswDCMEZvr3t1fsN8IZuWRTem0MiLilvUBqDCb5ZawX/eN627uSj9jKtfEiDfY
         4dRQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796807406; x=1797412206;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=AeRdhhb+F2KWZM8WGWoJ9U/aBLG55KVkgeyvHOQQw/E=;
        b=ENlNWOMTF/jUylDDf6IzFMY5zphTEcememK9ePSPF2YOxeRBpEOexiPqskipGLVIfG
         MQ9Y+0XIutoWPDps/BuOMbmC6PAG9vk1QwmJohjXXLJy9lVJDPgKz6Sy6rpFmQiy9/fe
         qLQPJYYLW8BzrM3S2cUt9xo9GbpK13wPULOy0ji910/V69lEiUkhPPIChuK5EBar1N9+
         wB0fIlXTTaWQ4LQI/ev9BW0Tu+cK18D1nE1JdrmaEWP2HndewH0lYMJz8h211R7VCNBg
         lrXDq9FoQdhbG6iN0Tna5hqbnkjCH0Wl40zMyySOS3oP4ncyI3Ewzn2daLvGT5uQGXOx
         yQpg==
X-Forwarded-Encrypted: i=1; AL+hErHmcddOHQV6yWT3NvaOBIVGPYg5cvZWfeQ9NdFBWUFuJyM0rRo7tyfEFq8AUMbe0k66a3E=@vger.kernel.org
X-Gm-Message-State: AB4q+uFgU/dqlH9YwLAoVjFaN+LJnoaYEsrjBY5YnNdK6zqSCk7/zHup
	xBxIoV8b/Erhx9y25biCU2Gwlw6JB5j2+OC4iUx9e7r53JFU6ybdpjMU
X-Gm-Gg: AZFdTZdqDnEzc9Lq56TeLI5WFU2hKEATzKO5DEVLhoETSpxNZuvvxcJjBxn9dJWoP60
	lWiynFdOqYxowaeHA52gFAYPNcSrB7vSZm+Uid/aD0zcWwIXisYodcLYDxf3x03oRZv2z42xMdY
	s9dppPk4L8K0lsmMxIDyZtn3ftt1XWBE2E17QF73XQXSw6zkEbHIQML091rHvzgEWZd0yr98n0G
	uegcBX6rxBuZoE3zKBqPfr/RztNOYaYvCuSTFVHcFeJJyBnOCj0yA1dZhPAkyjhI7dVmi8+i8Pb
	wNfe/znElk3FD7GglCWarJpr9Eqk3zGWJx+6epKnRochwvzUwZ6w4g5RItGuAjSRkSMKjdYOJMN
	/G6G0Rk+/zvLTMH1FY9K/IvmJSVa9aPsQ0spjfG7GpTghJh3I3GIu9VinujjJQlb73tWC0g78Mi
	v5SdyDaa2L/D8Wby2hiPXEGY+nd4iYZjLtTwDZAd+v+TgOPArvO9VALB8X8jXX3Z8rm+bk8d8LZ
	VCvsAA4aliZzHM4iJIzCwmQuegB4S5D0DICY/cE3zPvmXM4OKd7V9f5q2eS0HGQOwyy12lGVwQC
	oZTyzcGRNF3X5hM9pMM6ytSqGRUKn5S+1BAxSS8FmfOpVq0EatT0utfcBcp6v2D4M/mfaIarhuw
	+KzOvy3gcEh5ALN0KF55u0+j5OLRZOaB/Vy84XWy14Egd9ls1J6RSFvcin4PoHC14XDiOXWhPfw
	==
X-Received: by 2002:a05:7300:8416:b0:387:490c:a366 with SMTP id 5a478bee46e88-389bc5edb7fmr2125864eec.41.1796807406313;
        Wed, 09 Dec 2026 01:10:06 -0800 (PST)
Received: from localhost.localdomain ([38.114.108.154])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389befe690csm5812060eec.28.2026.12.09.01.10.02
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 09 Dec 2026 01:10:05 -0800 (PST)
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
Subject: [PATCH net-next 6/8] xsk: group the members of xsk_buff_pool written by the zero-copy NAPI threads
Date: Wed,  9 Dec 2026 17:09:31 +0800
Message-ID: <20261209090933.58563-7-kerneljasonxing@gmail.com>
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

In zero-copy mode the NAPI threads write three members of the pool:
the Tx NAPI thread updates reclaim_descs and tx_zc_pending_descs in
xsk_tx_commit_batch() and xsk_tx_completed(), and both the Rx and the
Tx NAPI thread flip cached_need_wakeup through
xsk_{set,clear}_{rx,tx}_need_wakeup() at the end of every poll.

The group is called txrx rather than tx because of cached_need_wakeup:
on drivers with separate Rx and Tx NAPI instances, such as virtio_net,
the Rx poll dirties this line while the Tx poll reads reclaim_descs
from it.  The application also reads cached_need_wakeup from
sendmsg(), recvmsg() and poll().

Move them into a xsk_pool_write_txrx group on their own cacheline.

The group uses the _aligned() markers so that its end is padded and
the Rx members that follow start on a fresh line.

Signed-off-by: Jason Xing <kerneljasonxing@gmail.com>
---
 include/net/xsk_buff_pool.h | 10 +++++++---
 net/xdp/xsk.c               |  8 ++++++++
 2 files changed, 15 insertions(+), 3 deletions(-)

diff --git a/include/net/xsk_buff_pool.h b/include/net/xsk_buff_pool.h
index 614e357ea670..a05ee71edb5d 100644
--- a/include/net/xsk_buff_pool.h
+++ b/include/net/xsk_buff_pool.h
@@ -92,6 +92,13 @@ struct xsk_buff_pool {
 	u32 frame_len;
 	__cacheline_group_end(xsk_pool_read_rx);
 
+	/* TXRX read-write hotpath cache line */
+	__cacheline_group_begin_aligned(xsk_pool_write_txrx);
+	u32 reclaim_descs;
+	u32 tx_zc_pending_descs;
+	u8 cached_need_wakeup;
+	__cacheline_group_end_aligned(xsk_pool_write_txrx);
+
 	/* Members written on the data path. */
 	/* Protects generic receive in shared and non-shared umem mode. */
 	spinlock_t rx_lock ____cacheline_aligned_in_smp;
@@ -99,9 +106,6 @@ struct xsk_buff_pool {
 	struct list_head xskb_list;
 	u32 free_list_cnt;
 	u32 free_heads_cnt;
-	u32 reclaim_descs;
-	u32 tx_zc_pending_descs;
-	u8 cached_need_wakeup;
 	/* Mutual exclusion of the completion ring in the SKB mode.
 	 * Protect: NAPI TX thread and sendmsg error paths in the SKB
 	 * destructor callback.
diff --git a/net/xdp/xsk.c b/net/xdp/xsk.c
index d942c9fb901c..5d67824d63b4 100644
--- a/net/xdp/xsk.c
+++ b/net/xdp/xsk.c
@@ -2291,6 +2291,14 @@ static void __init xsk_struct_check(void)
 	CACHELINE_ASSERT_GROUP_MEMBER(struct xsk_buff_pool, xsk_pool_read_rx, chunk_shift);
 	CACHELINE_ASSERT_GROUP_MEMBER(struct xsk_buff_pool, xsk_pool_read_rx, frame_len);
 	CACHELINE_ASSERT_GROUP_SIZE(struct xsk_buff_pool, xsk_pool_read_rx, 36);
+
+	/* TXRX read-write hotpath cache line */
+	CACHELINE_ASSERT_GROUP_MEMBER(struct xsk_buff_pool, xsk_pool_write_txrx, reclaim_descs);
+	CACHELINE_ASSERT_GROUP_MEMBER(struct xsk_buff_pool, xsk_pool_write_txrx,
+				      tx_zc_pending_descs);
+	CACHELINE_ASSERT_GROUP_MEMBER(struct xsk_buff_pool, xsk_pool_write_txrx,
+				      cached_need_wakeup);
+	CACHELINE_ASSERT_GROUP_SIZE(struct xsk_buff_pool, xsk_pool_write_txrx, 16);
 }
 
 static int __init xsk_init(void)
-- 
2.43.7

