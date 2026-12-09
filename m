Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796807395;
	b=06aoMOQ5Pcpovg+SE6UHWFhtUtTULX6COQgVbTz6G+/eBSizNoGEec3L8nHUyo7m2qk5
	 Lfmjl6vToj7MXNC25Bvfj+h1DO06UpCPjOpESVrJDAgzHI3u5nNQbskmCx2i0FsPmLpUC
	 hv5JUDAoS+u7pn8JiD6f0nPIJhKebqN1vd+s+sUYYVieBJHRskVX42CDa4um3qPhhqYEp
	 4Do/YKJLa0HWX7imloxJYsqY9PG5EbHz91ZJRL6eJ73FPb2Ys2oXcQCwqi6hPcE20Igvm
	 QoV7K1/b0lRNEG1kA8UMYXaZXHAySRcRmfzekp7kitYKtUZ+HTQIMDfghYGdML3Xmfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796807395;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=f/tew7yH1buCHxYb95+l98M59EqLBdP60v3Dr1x1V4Q=;
	b=PQDm02MCILUZZuGgvmi3znjuyWJbLmwZBeLlgqw6JljOVqE8xYNV5QRFT7Pgj+vI2k2d
	 2JrgFccKOpSBxQrLwYDoqzFH8ivfUupyEXlM0cp1W/L25pRL8xWAj+UpUJeTQtpHSOraX
	 2hHdNXBRjT54lF/ECUa6DZaE0NnkwF/aFyhpEblwlkUQGo/zKmI7OaM6RgZoAb5920I+0
	 VUSYykoXfHblF31Krwg0HCtnzKQCowKOmWPNf+OnfCTJ+bqlxaFvWz3uBHbd52mHNQAi6
	 bxLyGmF96XopyKvpPqIAZtEh6hslrMObuqvWBZWNKvY7zsuY+QttDCN/vUjM9aIdNKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=omft4kc7;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17365606A31D
	for <bpf@vger.kernel.org>; Wed,  9 Dec 2026 09:09:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 17365606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=omft4kc7
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso1353746eec.0
        for <bpf@vger.kernel.org>; Wed, 09 Dec 2026 01:09:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796807394; x=1797412194; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=f/tew7yH1buCHxYb95+l98M59EqLBdP60v3Dr1x1V4Q=;
        b=omft4kc77+wTbi4ZbVLt50QsxwZKTSMJMA6U2PMxM+k8YiI7AWJAjd8yrHclLXMY7c
         GwYYWVKARU5xsxpXX22HZ4+t2dUktozle6AQnZkH3IYJKJIf8XUhbipyxnLgMCQcrEYB
         eij1u2UYzoV3mX6nHxm4UuBoXbHNc7s36TZIUVBZe5rawaBknCZa4yBqJwk/nhM2tE3F
         cbA7QEOCLkHiaYH5u2ydL4vJ8N40uCBGaQTgyq22Rb0mNtEaQkc78K3yf9eWa88WBjst
         iFPFiqzMM0vf/T22qQNa+R2Z/qP8+KAc32lnMuFB1VI8j5YqNxK+bJd1E8awAYNwbpur
         qccA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796807394; x=1797412194;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=f/tew7yH1buCHxYb95+l98M59EqLBdP60v3Dr1x1V4Q=;
        b=XNTbKOaduB5TEQaQPdOCiJarrjcucuDYgUx4W89RUkE+kXfFpkP1Tr8EUhWjd3DPJT
         FldMTKW/BUPQEdDiKTNwKVLUtEftOYI6yQGKO65dsdzz76UKffIYoe4MeBx9tiNRxZID
         4KcWpYEf33p6iiZxfWtuujHA4w0Hwe6rB7eyWTRcCUq1FI0QpuBLF9Gg7JJNJsUknFM6
         fzllzr0th1Xm9H+adfnEf8r0jtoXeOTtl8gA2PXObshXe1JleegnZ9msabYo5VEnL3z5
         cHEEjOqfnjfAlU5Ju8xMk/tb7u5whswB2HQjUQ/+MLFxPLhLqSeeXO2sFwbgmpoEuHEd
         JThg==
X-Forwarded-Encrypted: i=1; AL+hErG6XZzOEQAeeckYQqwzORjsSESQ0t+wQoOG1h5gLIMUyoESYRZP6mjg7eSCZiKoAugJIp0=@vger.kernel.org
X-Gm-Message-State: AB4q+uEzDLNyOO0Qc7gjaUzzRoKlrTlC8AyNohmaBQ1spT24QevcYuCV
	taLC6ePTRPx5l7UfwNbQsLNDqdH8AuUiOk/7czJMCGzIpT6+N2PwsP3d
X-Gm-Gg: AZFdTZeFNFLxfz4AjUyv4ZLAQ+fB6msNqDIudRUCG9nXgY51Jahk9wPZ0GorCVkpjCK
	BA9SHn1Vt59HRkjhXzrSo1Smdtuju4uqYDjz3D0Dah67WvqvKoB+wyMlCgRAEtFEn69BbwrjENL
	2I0CAJ110goJcaDKwcf0714Wbbtb4BrhQVYlT5RXfQLnBk47joMET8iAbsMNas/MXd1CkBFFSoX
	Vu+rYHOID2ARTF8frqy0cvH+4ndEIEktyRKq5NVFFGdsqM1uBQ4EPqTZyJe7rFj65ibqyjsyU9i
	8a7Gymz4aOWuk1W8/e/mUKpFc9ad0XZMNkNxz8lixO2iLDW69+ZJ3yfqJnC4veUyKzveeRuXYyr
	S17OgKDCulOSFZ8537PosiaBYkSiyID3fCHJfGuRaNeiCTUcD8CbpDUMAvTS2ZmHZPFSUvsg3Fk
	6mKBG7uvgDIAw8l3e6h6pbsneAC4ZbIFqUz14OWG+hnKqA2KqZmDmstjWk/PpbzmfhbMe89g6bq
	uPJyV04Fo6dPC5L2JJVkuypUalbWocj4sJLbSiv4VYXYD7J/52ksIBOYBk/edHmWjZra98AibSy
	qFj4wPHJlreWLsjjSH2VQY+FcxynDE1txbTC1Rm0CgW6ZzTioGcancc70Zk6sC1yx8MjxKtsDj6
	96fbSg/hb3YhMGssZGpwoXVwZYJ763Ck+KqUuw2x8Y7qyjYF97vxcLjvFvZu/CbsBvvLiGGqlxA
	==
X-Received: by 2002:a05:7300:22c1:b0:386:da66:671f with SMTP id 5a478bee46e88-389bc5a7a2emr2144339eec.28.1796807394129;
        Wed, 09 Dec 2026 01:09:54 -0800 (PST)
Received: from localhost.localdomain ([38.114.108.154])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389befe690csm5812060eec.28.2026.12.09.01.09.50
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 09 Dec 2026 01:09:53 -0800 (PST)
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
Subject: [PATCH net-next 3/8] xsk: group the read-mostly members shared by Tx and Rx in xsk_buff_pool
Date: Wed,  9 Dec 2026 17:09:28 +0800
Message-ID: <20261209090933.58563-4-kerneljasonxing@gmail.com>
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

