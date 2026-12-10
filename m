Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796946509;
	b=ULUDZyGoWbX2qNVUXSY3fRy12iyAFoipZGgOsPbOID1n6vxWZl6DhUnsNPYFJs+GHusG
	 V3uRe9z1oMQrCzGSYjuuWq+4FSyvz+CcXuAtlzfUqRrDotDHKRyY+AcHD+1Rq40z7X+EX
	 AC7ew4cjM7ztedFw7RpZGgXlkej+LNa3YiKp6BFstRYnivGA62FIeBRA2T6qQ+kFaP/Oq
	 w95gtLH2XIiFG3lhWhZq4vG09qkBnZk4r2hQ9djAREc5TefcKh37Hns7k4JUYHiupEALu
	 KD7D+o/DBtj+fRsDUTGOtuQ/CrkLp6nzzyMelfADXaL1D1IqSG3dtQKoEBpidMWeF+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796946509;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=J2qQzClWr8fBe0pcD061fI6TFYnkXdPmcEGErfqrH+g=;
	b=zVwojvLIZXS1sDvTN7DE06RYS3tbM754V9lqnSPxxpJT1KMzYu9q1jxknyxUj4Aij2yv
	 xmE6ZXwSNSdsRKGDc2YSDo0GjKB610eTTFxpgq93DSDTGUB4jNtJRPhiI7NHJsLrDGcpP
	 bXTWCKvPYMSV7bCkoNC4uzRhMG5JdX27etqg/h63U3Jn9lM72pgiBOO3b2VIlUF7+5JU1
	 qHartuS/0HZ8YO1ELazech/l203XQQSszdT99xcbjHLOYVpcdc4co2BvZJOm5afr3PQZ4
	 C7MtMYpUuvZS/BDUv3RcbmiYOnfpC6hjjeiHKkrPNDbUX+pOz/s6403UyOXS83GcdiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b5FjSgxP;
	arc=none smtp.remote-ip=209.85.214.180
Received: from mail-pl1-f180.google.com (mail-pl1-f180.google.com [209.85.214.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A005606A31D
	for <bpf@vger.kernel.org>; Thu, 10 Dec 2026 23:48:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A005606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b5FjSgxP
Received: by mail-pl1-f180.google.com with SMTP id d9443c01a7336-2f04b676219so1620635ad.0
        for <bpf@vger.kernel.org>; Thu, 10 Dec 2026 15:48:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796946508; x=1797551308; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=J2qQzClWr8fBe0pcD061fI6TFYnkXdPmcEGErfqrH+g=;
        b=b5FjSgxPrXnK+7OJmYpMZsXlF4bzA+4v1770vL985uHcqlNmbhTsUBH0leascKb/oP
         /1LgVk05+esmSVwrP0PtU008znq8ti3WK38O5D2P0OWFy7t9L6tljKXXFgs/yYVU0d98
         a/gjgWnN1MlXGY8Mh1KA6/JHiBO0BmgdYn3JXPp3ChgzQW4EGUHadN8rP3rxhKS2gzy6
         EsoMdLopwHYFj18u1vo1xnVAw3LweV4lBafNOxKNxeq47QpgJM6+Eje+0b3DbRB9b2o0
         NSksIceBakgHAXodxvYcfzXgnoGgbmSeF0/iOgj05AwLlF4pMoiu3cAIzgjCpZMbWcNc
         2M6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796946508; x=1797551308;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=J2qQzClWr8fBe0pcD061fI6TFYnkXdPmcEGErfqrH+g=;
        b=ZjsO+LnZ8KCwidKAllT9kDzDwOhl//3iZC2SpPf0eZn4pD08B1Ji+xJR6i0mJT7jF9
         bd4zS2+DpD/qpD029iS6foLjyxZOHMPXKhxkvOmekdAq8H2i2eTbyd+m2gn/sIOsly4a
         /GtYn0aplJotL+QMMcevzwTK3tiXvprxTjtEUVqjlxfD/Jpk+Hm8Ne3cTnJyfcbkCR76
         a7ow6+GUL6K7e4ow5DhDB9eP8ZjWMaCD/22jyeEaiedo6DjzsOUsV0LWOZ6Y3YMcIgxU
         B6eL8U6IdTyNNEz9/lLAyvyAEpgWRWJ1vN4i69rLnsr2PSEFBONTnCx4QzEZ3mgpme73
         BwiA==
X-Forwarded-Encrypted: i=1; AL+hErF4lNgMsaiNwklPocV/rDbUyOfI+UOvVLkCqlW8GhTy+Oe4zyKGrJn6/4Z7dEOdPKT6fG8=@vger.kernel.org
X-Gm-Message-State: AB4q+uEE+E+wZdsJMBRCmGDfFNDLewJJSsTqs13OhwnjMozKHoV1sj3/
	V2f+50zCy6pZA3019FoQ9SBWbtw2SMLr3hqsai4NwU9TrPBITnFEtvOr
X-Gm-Gg: AZFdTZff23lChf1U8KdC6BbqR0AgErvA9UtQqejHtYrQNjSF3D8/EdnBpzNgVos7PXf
	I7NZp/U3fT157cvuGDyiGxIdvrI81wtXloVqTN396nWjZSI0pmIQg+0eaf3/IDSp9cx5lcyyzy/
	y2t3a7BH3AGayCPIkqDkjq/Tb3wpxbBw0v6AJSEiFpQfEAFLk1kc1EqOpng+I0uC0tXyUBzpmjT
	Vb5hu3BBMYmMrTKVSnz7He6aeeVIk9jx8icLXITv4xQp37WFlGxGy7OlOZS0u4a1Tr+rAqXhjT4
	QObaAP6MfKatagOAcoAypGd2Wm7G7ckQOT8K+nQAtOa9bOa3xsR4MEtzaI/wOHxIzHyJ7RbtbKz
	zCcEfw3y6Os1cv1rcGVMQUqydbam82s73W/MEkbKHwq+5HWN935a3aArHjf/UXHNdHaWuzQ2zUe
	bysqlwXEDUhlT4Uts0UbTqfkV5sBmFX6iAGc8FBnmXmwFMjpKFq2vVrb8sc+ISELBMhcic0kWeX
	N6JbD5CH5YFJsQTZcAnDiVrS2hZ+gU0QzD5d8bK/98lyT+KWWQpEkbE1cOTxAlZLn7RmiqAL7xk
	p3o6KYpmr2yq1kjPQEzKQnjInXuqDQcALO5T1Rts2tgpF5kyLzaB3M96O1/ClAzAzNh9A0AXXZ9
	nk+6O3gEvPXRdbIBIFOZBkhaNN4dS9Ugsmc3Bumv9
X-Received: by 2002:a17:903:37c7:b0:2e8:18ca:5f46 with SMTP id d9443c01a7336-2f47b7f0e6cmr7378245ad.14.1796946507942;
        Thu, 10 Dec 2026 15:48:27 -0800 (PST)
Received: from bogon ([43.128.120.24])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d9a44c6sm3031585ad.52.2026.12.10.15.48.22
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 10 Dec 2026 15:48:27 -0800 (PST)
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
Subject: [PATCH net-next v2 5/8] xsk: group the Rx read-mostly members of xsk_buff_pool
Date: Fri, 11 Dec 2026 07:47:40 +0800
Message-ID: <20261210234743.71506-6-kerneljasonxing@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261210234743.71506-1-kerneljasonxing@gmail.com>
References: <20261210234743.71506-1-kerneljasonxing@gmail.com>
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
Acked-by: Magnus Karlsson <magnus.karlsson@intel.com>
Reviewed-by: Björn Töpel <bjorn@kernel.org>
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

