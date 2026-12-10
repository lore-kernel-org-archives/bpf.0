Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796946496;
	b=TBgKUOMKiYxA1AhGAmdGZYHQDD9qgUF6gX4CAbjD8TyHGT24Mai8Kp0H1554v7dHiytn
	 3ruMVtpdazQaGpvzt2/5uVZfFfV8N0XGilkHAlQ88l8ELMX11ZkyJyFRAy+p1vys/YTDk
	 3xnoCjh5GZDe+zNQ62ZNLTt5kkvyfFQoUZA2iLLRzF3FlKvp9luOb+IwvMQJ6mlaOFXZr
	 cyHFg9WAxImPnsQcdLYh6/bb9wcOV68/iOhZthQv8qyP1/4xsdJUuJzpwn8eSJ9M0KNxK
	 PoxLzDgzxuiC1/R57gXs05TMs7T5eL9USVoUl1CKlsOujDPfo1iGhbZehHhq2sAkMSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796946496;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=Cz2BcKtkU5E6MylAVEZiENgL9tfjjcku8VDNJIPKVBY=;
	b=5oQIXc3WrMNVBdH8n3srMJXPS5aV/G9rPeDNh9b+vjJ8eQhzKk4E3dgXyj7mmrZrSTma
	 srCAqjue77J50GiFo1GEAnNUuwoSfDKCd3LAlnP7MLHKftd5nEFMe2WmarnUOiMA+C3gb
	 bRK5o9fTWcV6OCuEyVW455XdkTLrHUqNes0had8AZB66xaU8OlHkkbO8k+VGjGz3TthgT
	 ZMNWQ+lFycPD12Hnk7qEe3Y8pCdpEzoieCMnzpaC5ptN/wT1cx/d2wq0AQ2yOhtPFn4xJ
	 4uVE0KjhjrCikhocD5RNg+c/fXYzDv5Ok40vm6/cR2JLoqoNsvpZnRM9mS765e2XkPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=atSmUKPq;
	arc=none smtp.remote-ip=209.85.214.181
Received: from mail-pl1-f181.google.com (mail-pl1-f181.google.com [209.85.214.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62CA4606A31A
	for <bpf@vger.kernel.org>; Thu, 10 Dec 2026 23:48:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 62CA4606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=atSmUKPq
Received: by mail-pl1-f181.google.com with SMTP id d9443c01a7336-2f04ad2c46dso1495755ad.2
        for <bpf@vger.kernel.org>; Thu, 10 Dec 2026 15:48:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796946496; x=1797551296; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Cz2BcKtkU5E6MylAVEZiENgL9tfjjcku8VDNJIPKVBY=;
        b=atSmUKPqwTAAW886/TRm6rXegMtdjzzsKZMF7EulM44ltAvevkXDNqbWaqSwWBasFs
         dLEzNpQPt0ZJypwQJtsbJgVbKanGQbK9Rsmfau46anxaCwxDGHM+263uiCDR9Ut2GIrx
         z0s3SE842H7plMaI702bf762BUkWHdhHPLKtGhFwrSjIetD57A9PdcfOtDU8q+ccAQAD
         HgDBXzUqd7OLoWnIxd0l2ZA6pipejdA5hxpmon86xSfGtnO3/Vc90FYz8w7s4CRfqGMq
         0J1Dd9YAKDZhhT/2g3a0w9CihZScztM4bU8Ezkr+Loiq5u7rXuiSS2SzjnEZuoHn+X13
         Q5sg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796946496; x=1797551296;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Cz2BcKtkU5E6MylAVEZiENgL9tfjjcku8VDNJIPKVBY=;
        b=VUJZmygbLWo8U3tNtgHHxmxh5ItqUt+wx8M4r67MHySewtgSrYk4w2J+Oxl3I0jUKs
         xzi2MrsAm96wZKAgPGvF03bSpx51rKlqtk/SKN4MTzEvSAP+EMLHy7lv+uslUoTuFGeT
         7KJDS2+K93k+A9eHDx5ZIm3ZOLsp25H/L+rP1R8ebXTLnTPx5ulkLSN6ZcvqshWUmvjX
         womqPbk+417vz6IkQCI9l1DTG0U7/veGB5BhfsEh68a64xlZCUGKUQc5OYCqxZykGY8a
         qeW9SXlxbrfj3ZM1twSB/c7T3j7D/LgEExYEMdI1h4jTM3Vw+85XHigRnAlel7yYmrfP
         q3vA==
X-Forwarded-Encrypted: i=1; AL+hErFawhPKEoH69g0EOFaSu461ScX3WLgVjE3KY5Z41KxbxF787JEiIfMp49xFTG5s+J+CWT8=@vger.kernel.org
X-Gm-Message-State: AB4q+uE2T2tmClZGOOBCy3eXOuY5gegBA0dIulhfdPD8D53PqQQiF5Ky
	ykHKhaOWmi0Wu3he665DWDyYwVdzZmLHusY8W4dY49N23IHKFTMZXpuQ
X-Gm-Gg: AZFdTZeh5XQjzbKboH/EFtbnQzuIq49P1vD6fkRGiVN+BTi9BGDR/+g9IayffOpG1Lu
	MBuD18Kx4y86mDGe+6BY+37xOKnVMaUjSJPWVCwUxfYQ/yZQ3beruPc6vjidzyycLRr/3UNn94t
	QBnEB4d7MArmrynZ4OcMJ67HM8pWWpq4F6hZSCGYVNTnWo46pAmE6T31vdnj3RWhn+cQQLzxi1s
	VYRuGOjxBuqIYJAyE9kDqW5FWxuTliKQEgfN5fre+tC4pNdFT8STNKoPAc72NWu+Vl8aUQyPdEh
	31E/QwGhRVEovAA9rYl0R/P5b3loo4FKhrQ8wMnt07acLTWGrv5eM4BeJJ9ZMcewvmwB8ndo0Te
	QDc928ouoqf3VYf9vOhLj9w1Rio2zF60WZ8yPnwQKtct2WcNWZIx3uh336QDbVN/11AKC8m/s6G
	1EdsE89/H0BMpWdjLg93+4juqYYc6z1QxT5Dh2ytTYrHvH5NIpt5MotyEfes2ULkNmeG7R2WHgk
	WkT4bQa4yXO2ijLqp7UwcDXg8kDtzdXHFQBmIU5/4Qk/eR9SR6dWyeEb3TvpOv2j6GBdmvEf9+V
	+QYIdhImE5/ESxqsw/amZ2uDkpyMvty3H1Y0hf+c/nxZkvqZZqnu+d7BJasswK9KiQI5oRTw+s0
	sdWqPdQFj+62a5lP/NY7p0T01bWVgL0jpAsITgVvqDtM4W7aBU3dLZQ5dB7lr
X-Received: by 2002:a17:902:cf4a:b0:2f0:f6a2:213c with SMTP id d9443c01a7336-2f47b59a51dmr9150325ad.8.1796946495835;
        Thu, 10 Dec 2026 15:48:15 -0800 (PST)
Received: from bogon ([43.128.120.24])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d9a44c6sm3031585ad.52.2026.12.10.15.48.09
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 10 Dec 2026 15:48:15 -0800 (PST)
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
Subject: [PATCH net-next v2 3/8] xsk: group the read-mostly members shared by Tx and Rx in xsk_buff_pool
Date: Fri, 11 Dec 2026 07:47:38 +0800
Message-ID: <20261210234743.71506-4-kerneljasonxing@gmail.com>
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

The data path section of struct xsk_buff_pool mixes members that are
only read per packet with members that are written per packet, so a
CPU that merely needs the pool geometry shares cachelines with the
counters and locks that other CPUs keep dirtying.

Start sorting the read-mostly members by the code path that reads
them. This patch collects the members that both the Tx and the Rx
path read into a xsk_pool_read_txrx group:

  - addrs, addrs_cnt, chunk_size and unaligned are read by
    xp_validate_desc() and xp_raw_get_data() on Tx and by xp_alloc()
    and xp_get_handle() on Rx,
  - dma_pages is read by xp_raw_get_dma() on Tx and by
    xp_alloc_batch() on Rx,
  - dev is checked by xp_alloc() on Rx and by
    xsk_buff_raw_dma_sync_for_device() on Tx,
  - umem is read by xsk_build_skb_zerocopy() on Tx and, together with
    dev, by xsk_pool_get_rx_frame_size() which virtio_net calls for
    every received buffer,
  - uses_need_wakeup is read by the drivers at the end of every NAPI
    poll in both directions.

Add xsk_struct_check() with CACHELINE_ASSERT_GROUP_MEMBER() and
CACHELINE_ASSERT_GROUP_SIZE() so that the layout is verified at build
time.

The remaining data path members are left in place and sorted by the
following patches.

Signed-off-by: Jason Xing <kerneljasonxing@gmail.com>
Acked-by: Magnus Karlsson <magnus.karlsson@intel.com>
Reviewed-by: Björn Töpel <bjorn@kernel.org>
---
 include/net/xsk_buff_pool.h | 30 +++++++++++++++++-------------
 net/xdp/xsk.c               | 16 ++++++++++++++++
 2 files changed, 33 insertions(+), 13 deletions(-)

diff --git a/include/net/xsk_buff_pool.h b/include/net/xsk_buff_pool.h
index c5fccc8fc222..3e836b608e20 100644
--- a/include/net/xsk_buff_pool.h
+++ b/include/net/xsk_buff_pool.h
@@ -6,6 +6,7 @@
 
 #include <linux/if_xdp.h>
 #include <linux/types.h>
+#include <linux/cache.h>
 #include <linux/dma-mapping.h>
 #include <linux/bpf.h>
 #include <net/xdp.h>
@@ -55,28 +56,34 @@ struct xsk_buff_pool {
 	u32 dma_pages_cnt;
 	u16 queue_id;
 
-	/* Data path members as close to free_heads at the end as possible. */
-	struct xsk_queue *fq ____cacheline_aligned_in_smp;
-	struct xsk_queue *cq;
+	/* TXRX read-mostly hotpath cache lines */
+	__cacheline_group_begin_aligned(xsk_pool_read_txrx);
 	struct device *dev;
-	struct list_head xsk_tx_list;
+	void *addrs;
+	/* For performance reasons, each buff pool has its own array of dma_pages
+	 * even when they are identical.
+	 */
+	dma_addr_t *dma_pages;
 	struct xdp_umem *umem;
+	u64 addrs_cnt;
+	u32 chunk_size;
+	bool unaligned;
+	bool uses_need_wakeup;
+	__cacheline_group_end(xsk_pool_read_txrx);
+
+	struct xsk_queue *fq;
+	struct xsk_queue *cq;
+	struct list_head xsk_tx_list;
 	/* Protects generic receive in shared and non-shared umem mode. */
 	spinlock_t rx_lock;
 	struct list_head free_list;
 	struct list_head xskb_list;
-	/* For performance reasons, each buff pool has its own array of dma_pages
-	 * even when they are identical.
-	 */
-	dma_addr_t *dma_pages;
 	struct xdp_buff_xsk *heads;
 	struct xdp_desc *tx_descs;
 	u64 chunk_mask;
-	u64 addrs_cnt;
 	u32 free_list_cnt;
 	u32 free_heads_cnt;
 	u32 headroom;
-	u32 chunk_size;
 	u32 chunk_shift;
 	u32 frame_len;
 	u32 tx_descs_nentries;
@@ -85,10 +92,7 @@ struct xsk_buff_pool {
 	u32 xdp_zc_max_segs;
 	u8 tx_metadata_len; /* inherited from umem */
 	u8 cached_need_wakeup;
-	bool uses_need_wakeup;
-	bool unaligned;
 	bool tx_sw_csum;
-	void *addrs;
 	/* Mutual exclusion of the completion ring in the SKB mode.
 	 * Protect: NAPI TX thread and sendmsg error paths in the SKB
 	 * destructor callback.
diff --git a/net/xdp/xsk.c b/net/xdp/xsk.c
index 48a835e53518..b6eae5d912ae 100644
--- a/net/xdp/xsk.c
+++ b/net/xdp/xsk.c
@@ -2260,10 +2260,26 @@ static struct pernet_operations xsk_net_ops = {
 	.exit = xsk_net_exit,
 };
 
+static void __init xsk_struct_check(void)
+{
+	/* TXRX read-mostly hotpath cache lines */
+	CACHELINE_ASSERT_GROUP_MEMBER(struct xsk_buff_pool, xsk_pool_read_txrx, dev);
+	CACHELINE_ASSERT_GROUP_MEMBER(struct xsk_buff_pool, xsk_pool_read_txrx, addrs);
+	CACHELINE_ASSERT_GROUP_MEMBER(struct xsk_buff_pool, xsk_pool_read_txrx, dma_pages);
+	CACHELINE_ASSERT_GROUP_MEMBER(struct xsk_buff_pool, xsk_pool_read_txrx, umem);
+	CACHELINE_ASSERT_GROUP_MEMBER(struct xsk_buff_pool, xsk_pool_read_txrx, addrs_cnt);
+	CACHELINE_ASSERT_GROUP_MEMBER(struct xsk_buff_pool, xsk_pool_read_txrx, chunk_size);
+	CACHELINE_ASSERT_GROUP_MEMBER(struct xsk_buff_pool, xsk_pool_read_txrx, unaligned);
+	CACHELINE_ASSERT_GROUP_MEMBER(struct xsk_buff_pool, xsk_pool_read_txrx, uses_need_wakeup);
+	CACHELINE_ASSERT_GROUP_SIZE(struct xsk_buff_pool, xsk_pool_read_txrx, 46);
+}
+
 static int __init xsk_init(void)
 {
 	int err;
 
+	xsk_struct_check();
+
 	err = proto_register(&xsk_proto, 0 /* no slab */);
 	if (err)
 		goto out;
-- 
2.43.7

