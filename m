Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796946503;
	b=Ouj8j9zRxlc/+kdDA1AFMvR5UOLnqTOkvKSSdNOmdKo8YfRPJfov69AV+5cJrK/boNCg
	 jnsAqygcFwhUkKHC/Mwe2FmRMIX6OCxM+gHJAGKshX7yJApppf2kqRvimlzN/JPYzQdLs
	 IhRnpR2bbTwMy0TfpI1DbQwMyzYX69zCXR2I4W8yn/b1TWtriA1gSON9q+CawpJltqbT4
	 usxBThADZJcHhH+TKsifnTJBl6NgR/TWVq3UnbLNI9jjpHZCsFy+ljcW79n2c9igGZ88A
	 I/rpfj/O+jPMOki0EjJsUgKTa+ZNdr5BhrbaGIL7XDatL6bps12uxMWpm2d3oF4co+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796946503;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=Jynx66b97c07wkjTHcz2Mnnj8+1PpF2E/zJknfNwki4=;
	b=EeBgc+SIXdhUkTzKUdGrDFRR4hxGhX+ifR8AS0fhtJChKTDdv1qIL2DNx3uu4ql5e7+F
	 qrmZ/Sdl5e67kPn0GyMF85EspJeJDK3ZjKFZoTiGXOXiFJA5KPaV6CT1lZkDnM41ITNyB
	 bDjRznt7aTzQUkgovApvJ5EXxQYWsehGBm/cFtepXQ2jMRVHDhoQ8nzOB/ZuLhNSx+JYG
	 x5Xx3As0nM1bBaIn2Py4LVdQV1xx7w86TbTH86Ah/HI48H7sgp7fDN6GjqpchTfO5fB2l
	 ZmpW880sxN3O7IVxmM7kWxyzH6ok1TphsH7Ob4Jo9yGgd7rDFnTeXQJ7BXTi/AfHFJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=R0MHJErd;
	arc=none smtp.remote-ip=209.85.214.171
Received: from mail-pl1-f171.google.com (mail-pl1-f171.google.com [209.85.214.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 376C2606A32D
	for <bpf@vger.kernel.org>; Thu, 10 Dec 2026 23:48:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 376C2606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=R0MHJErd
Received: by mail-pl1-f171.google.com with SMTP id d9443c01a7336-2f04b676219so1620275ad.0
        for <bpf@vger.kernel.org>; Thu, 10 Dec 2026 15:48:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796946503; x=1797551303; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Jynx66b97c07wkjTHcz2Mnnj8+1PpF2E/zJknfNwki4=;
        b=R0MHJErdm52/Ee+mpn1qj5Bo3ZR4oCr0/UZdEuKOot7bYkz88JmwrAxHPBrto+9CIc
         STCRrtANzBYIWYdey2rs0I3PtKI4EZm0D/SWijM4SuwFWv78p3Q9AHdhBm6OksOFXFAj
         nKWUH3qSGSmjqGVDL6cnrObWBw7ZOp8vd5BJYVSShDKvGB8+Vj6qH/tcbbzsVDl+yZva
         hamTcH+sSgjMxkf9mW//gyAoJYWy2NRVNk1jpTaOaoaxcayGVnJ+HYPfsPF+v/z1C77K
         oGcNc2RFZUnRoR6cxq4i5oCukGG30XKu4PjuuxcGgslVLXLGCVCikCRxW8W3JlH7phGq
         yMew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796946503; x=1797551303;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Jynx66b97c07wkjTHcz2Mnnj8+1PpF2E/zJknfNwki4=;
        b=V4jiy24hA5SNimtIUp/8YTGCISbXllGsGbrEHMbsEnvhsnNzemsPZnH74YDnUVoyi4
         ZizqNvi2LvU6LXrDdKUjR4BunvWEV2JeXpQZkNqof1wtGNLzpgMeUaEX6rHxXisypLqD
         Sw6Ekju78US6zT8kHsjjkmmQ86LyYbhO+J4NaiE9lIFKDGRv8G36tQFWDacoMNjwXPy5
         k6QeOEg1FiCJOGvW5NJMFtUu+9sEjH9JhhyByZQSu0WgNwujLTyaYuIquxite0JtvZPR
         W5y/WHOF167CBk0ZZ9v9M6KaCSVnIwU/VMelujnUWXinZTCD6Xn1yt6Iye4EaAB6Leno
         I8mA==
X-Forwarded-Encrypted: i=1; AL+hErGi/ctgkiS3m5jpRQUGKLmkf1HMnG1YO3hj037VjsrQ8QQPqmjleQDwfIzSaQyiBGPq1ww=@vger.kernel.org
X-Gm-Message-State: AB4q+uFoKdpZLdlSPQSz25rKSH/9ORo6bhUqqLsdO3Kbz6hL+Rut6KYW
	Kr+z1cLJcdWl4O7yJieG/cmk3slp7IQ38xRRFRnfYosFmcrIFwYp8F7M
X-Gm-Gg: AZFdTZez/g1njZ9bHI9LvpcUYoJm4z/8xN7G/hcdXLeUwNPhY0XVja+adY0V7sSVwxt
	PRw4AXa6TezezFXt5mVRd7tXzVrAFuXUNmJXPGh04+roI58nrs+tMESNE9+gJBb3Lru/y9mR4bT
	GnUfHw9lkg6tzwEEkppbXS6qFYCrne4pBSRAfwtoNIvIR4Zn78Y5k8lCpYk+/kmaE+D6R0MECL+
	kNePrQJ/H/FUNLQ9dqGPIGRyF83RG2tZaRdWwJsWo0oyAvhtVJqvxmvDz1GT5qC6rgSAnn0yzlS
	9ojGTK9PK6KYwkkZSVYl8F60kQD/JSV/V6NtkxURY4WolRHWVxtHRP/f3xeg97ZV9rb+6MgAlkK
	2YHk3YtXK4FBa3udJe+vT/4dSg1+iS7ZUC98JSwEnE5tzGJZBmqcSyWwODVgqwK6h9J1jbP3XBM
	FovM1/b2G6snE8HBCXiIXjGeCpaltxDKCaZzaVxSVWL7HgTmcw1G7HiXPAw00CszDgLY400W1/E
	QzwlQU8Z3G0IyuJGQkxHYOjVZeegh66v9+PbTc5thTTPJAah+9dMYNLtLGJx2XriAUuDGtn/9DI
	cXd/8nrsIXna5avT2026QIGVQVBKZ/JyEaM+aXjuHJm238/W7Fn6/+qhaz/UGgGhPNP/H615Pwj
	ALbosnbasJC/RqP4ymoa8dwdSBJrRYedU2ypZmKg=
X-Received: by 2002:a17:903:38c8:b0:2e9:3dd2:a90c with SMTP id d9443c01a7336-2f47b7f0e33mr9001715ad.20.1796946502519;
        Thu, 10 Dec 2026 15:48:22 -0800 (PST)
Received: from bogon ([43.128.120.24])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d9a44c6sm3031585ad.52.2026.12.10.15.48.16
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 10 Dec 2026 15:48:20 -0800 (PST)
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
Subject: [PATCH net-next v2 4/8] xsk: group the Tx read-mostly members of xsk_buff_pool
Date: Fri, 11 Dec 2026 07:47:39 +0800
Message-ID: <20261210234743.71506-5-kerneljasonxing@gmail.com>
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

Collect the members that only the Tx path reads into a xsk_pool_read_tx
group:

  - cq, tx_descs, tx_descs_nentries and xdp_zc_max_segs are read by
    xsk_tx_peek_release_desc_batch() and xskq_cons_read_desc_batch()
    in zero-copy mode and by xsk_tx_completed() on completion,
  - tx_metadata_len is read by xp_validate_desc() for every descriptor
    and by xsk_buff_get_metadata() in the drivers,
  - tx_sw_csum is read by xsk_skb_sw_csum() from __xsk_generic_xmit()
    in copy mode,
  - the list head of xsk_tx_list is only modified on bind and unbind,
    the Tx path walks the list under RCU.

None of them is written on the data path.

Signed-off-by: Jason Xing <kerneljasonxing@gmail.com>
Acked-by: Magnus Karlsson <magnus.karlsson@intel.com>
Reviewed-by: Björn Töpel <bjorn@kernel.org>
---
 include/net/xsk_buff_pool.h | 16 ++++++++++------
 net/xdp/xsk.c               | 10 ++++++++++
 2 files changed, 20 insertions(+), 6 deletions(-)

diff --git a/include/net/xsk_buff_pool.h b/include/net/xsk_buff_pool.h
index 3e836b608e20..a1a3ed23b4ee 100644
--- a/include/net/xsk_buff_pool.h
+++ b/include/net/xsk_buff_pool.h
@@ -71,28 +71,32 @@ struct xsk_buff_pool {
 	bool uses_need_wakeup;
 	__cacheline_group_end(xsk_pool_read_txrx);
 
-	struct xsk_queue *fq;
+	/* TX read-mostly hotpath cache lines */
+	__cacheline_group_begin(xsk_pool_read_tx);
+	u8 tx_metadata_len; /* inherited from umem */
+	bool tx_sw_csum;
+	u32 tx_descs_nentries;
+	u32 xdp_zc_max_segs;
 	struct xsk_queue *cq;
+	struct xdp_desc *tx_descs;
 	struct list_head xsk_tx_list;
+	__cacheline_group_end(xsk_pool_read_tx);
+
+	struct xsk_queue *fq;
 	/* Protects generic receive in shared and non-shared umem mode. */
 	spinlock_t rx_lock;
 	struct list_head free_list;
 	struct list_head xskb_list;
 	struct xdp_buff_xsk *heads;
-	struct xdp_desc *tx_descs;
 	u64 chunk_mask;
 	u32 free_list_cnt;
 	u32 free_heads_cnt;
 	u32 headroom;
 	u32 chunk_shift;
 	u32 frame_len;
-	u32 tx_descs_nentries;
 	u32 reclaim_descs;
 	u32 tx_zc_pending_descs;
-	u32 xdp_zc_max_segs;
-	u8 tx_metadata_len; /* inherited from umem */
 	u8 cached_need_wakeup;
-	bool tx_sw_csum;
 	/* Mutual exclusion of the completion ring in the SKB mode.
 	 * Protect: NAPI TX thread and sendmsg error paths in the SKB
 	 * destructor callback.
diff --git a/net/xdp/xsk.c b/net/xdp/xsk.c
index b6eae5d912ae..cf4b2e34e50d 100644
--- a/net/xdp/xsk.c
+++ b/net/xdp/xsk.c
@@ -2272,6 +2272,16 @@ static void __init xsk_struct_check(void)
 	CACHELINE_ASSERT_GROUP_MEMBER(struct xsk_buff_pool, xsk_pool_read_txrx, unaligned);
 	CACHELINE_ASSERT_GROUP_MEMBER(struct xsk_buff_pool, xsk_pool_read_txrx, uses_need_wakeup);
 	CACHELINE_ASSERT_GROUP_SIZE(struct xsk_buff_pool, xsk_pool_read_txrx, 46);
+
+	/* TX read-mostly hotpath cache lines */
+	CACHELINE_ASSERT_GROUP_MEMBER(struct xsk_buff_pool, xsk_pool_read_tx, tx_metadata_len);
+	CACHELINE_ASSERT_GROUP_MEMBER(struct xsk_buff_pool, xsk_pool_read_tx, tx_sw_csum);
+	CACHELINE_ASSERT_GROUP_MEMBER(struct xsk_buff_pool, xsk_pool_read_tx, tx_descs_nentries);
+	CACHELINE_ASSERT_GROUP_MEMBER(struct xsk_buff_pool, xsk_pool_read_tx, xdp_zc_max_segs);
+	CACHELINE_ASSERT_GROUP_MEMBER(struct xsk_buff_pool, xsk_pool_read_tx, cq);
+	CACHELINE_ASSERT_GROUP_MEMBER(struct xsk_buff_pool, xsk_pool_read_tx, tx_descs);
+	CACHELINE_ASSERT_GROUP_MEMBER(struct xsk_buff_pool, xsk_pool_read_tx, xsk_tx_list);
+	CACHELINE_ASSERT_GROUP_SIZE(struct xsk_buff_pool, xsk_pool_read_tx, 42);
 }
 
 static int __init xsk_init(void)
-- 
2.43.7

