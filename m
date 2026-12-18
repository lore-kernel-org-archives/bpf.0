Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797560225;
	b=uAdGEF4iVJSKtqnxaCUsMLcrTBDwLhrDKCei6j9Zd01k2gryF6hJRfUxjTUuzZnIJj6U
	 ikaN5mqToMdEZ/jqnd0aBRedIV+wT2I5ip9Db9CY1DKiUw+F84y7XxP4E1FvZ2cid6/CH
	 gh+I9kirSTvSzkmIi5jKvK0f/gi6y112jisUMyKJbl0C1qjKDDTIzv68JQ24lNOVCKXay
	 wAhfx8eIlzqLcSgJMjjV1D8OkHnLBDJzybIIvqFbEr1ew1fg/nT+3Seif55L5/tAhdyPq
	 D7vH6nMosdl2xRGz3mABSTVTDoicXm6BTACTgcJyahWwG+q+Vt/tEl+iA+rTOX3ToEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797560225;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=ZPDzIaubOo/RRO2EbTbE/M7xCOd4IyfDbXm5vpVLXVI=;
	b=DrwgwfvFqOYdGNVDEtv7iJaxzliDj+Vg9tPh0BtwUU1ixICxaW/hqmPaAhcDizRJ2+q7
	 4X5udUgmBQvD++Q+L1CHTzAC+0tlFxGEDzZ5w5nvaCXFwpp+nP6/DSNSTwqhkzWTpDIto
	 jaCjkJdymc3+Qm020TwxJWgJSbsce/L1sai8Q/76Gc9PgXChwLcjRs/rP/qffiiNZVLdc
	 8ZP9S6KtyfAn+f0DVu/cXECUDbUQ+h7Egr6EgsTyTSWNEK4g8cIHRR4QbtKZlm+KTC517
	 uN8a3PsDwVP78MGtcF8AV8m1XjsY4dGDndCxODVIA2YYWkuWocrnITjnPZtQNFGwyhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bHVOMaGV;
	arc=none smtp.remote-ip=74.125.82.52
Received: from mail-dl1-f52.google.com (mail-dl1-f52.google.com [74.125.82.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DB94606A32C
	for <bpf@vger.kernel.org>; Fri, 18 Dec 2026 02:17:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6DB94606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bHVOMaGV
Received: by mail-dl1-f52.google.com with SMTP id a92af1059eb24-1b6202bd026so123306c88.0
        for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 18:17:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797560225; x=1798165025; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ZPDzIaubOo/RRO2EbTbE/M7xCOd4IyfDbXm5vpVLXVI=;
        b=bHVOMaGVbNysf4Z6nEwThf1quQ1rx48dPmgNQC6YJ7DwyVhCHnbYGn7gg5BYSSZ1n2
         o0IUXUiCPPaBFbDuG3aOdGxs6nwKAmlSXb5N+ofn7OdSRR5aWCQRQxe3dLnDgeQ7wPyE
         txeFIWKmbYxPoVtDRbYs0Vd5U81XSmzwpWqU2Spq1SEt71JU7DML1b5jkTLV3JsjQbGQ
         vaWJdFMqAkN6eWi9e/CdaMShsPUru0KOgeOFc9BqUc00HZxX5muCFuIUa1hH9GWcMi8Q
         sQ+BJ+rjgF/l6YZgG7vVGEaqpSfUurq2Vr0+mcTQz86YTSxSEL2xlBC0JsHZoixfXg2f
         AVww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797560225; x=1798165025;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZPDzIaubOo/RRO2EbTbE/M7xCOd4IyfDbXm5vpVLXVI=;
        b=to11J5dShZEZ6z9JlmQXzcEn3AbyLLBT0xJbxrepMkx361ELSswwhSgCktCg7JWFjZ
         7x7cnmyhmEK0LxZxzFt/e7eVZ4ORhJD9veTdpTqbOWXhcHzewhnHMT8ll/epbophBIGM
         MHtrtIBCqZBw4WDyUCDbMfiyTh7ITc0RL0Hhrag7XEegb+Dw+0ScAO3Srw3yoBilo/UI
         Eua0//E45XgU5f4+lyISH0R1PxHVG1ZG0EzgFgAvxCsWN4kPnXQe21q4z6Xo5aBpIkDO
         nUjqsNRGdoA0ISB+GeEojdWrWiKKgx0tQX7IYLilyj/+HZq2fFlC/qvrHftCeE7Asw3J
         dlvQ==
X-Forwarded-Encrypted: i=1; AL+hErE51x6DjuSsX8nhKsB8Cybd/Wh6A0CKYfkuD+47JFRzsM7b4k+ME6Hv/nkY+VMSuLGWDNI=@vger.kernel.org
X-Gm-Message-State: AB4q+uERcYPVSpF4ezPrJiD+dJiUGCeEPpZtPyJdssfycsNeuir2NIfy
	AgpRg7F5jGK2ijGitdNMeDjoTqZYRZ/Wh7cUlj4xRXSQzOmgsDPCcXPD
X-Gm-Gg: AZFdTZetjP9Mb6jSifjkOqw3XhRbR3Ggq7vVK4VWk/s5TnxoXvZ7OmzPJfxKT/Vqq/W
	neseY9sbeJqSIod5YCrbcScOzGpRCXO8v0cY7H16Djz8/mr/73RRNjAfosIFa8VMOuta1hyMmHm
	yR7iHcHhmBCUXKhEH3GKXC6GfwY+1CftwPkPxWIyF15vlNOChgL/d/NzDZTENKcO42onngiUcZH
	0A91/XQPYUQUEXl36L+tKynKUuUy9F8+d30gcwj+0N3nV4SPCg5FDGNkGe7GOYWjPocRvBqHNVe
	bjL0cg1cN3NP26usPARihpD3nxQfrNvajujvg+NEjddtdwJlibvHUcixjTu9NMbmxaquQXvwd1R
	wArquo9dB0SlYB902/z1Pnn5hWmw4JoVDoRs8TMDj6DSA2PKUuCclgoTb7xNVYMvc7dzVvQZ12z
	y6Xt6EPVs8YZXwO/vQ9nvHbw+h/C3dwEMXDCVHzzb4PQylmacNx0lT5uAYaWktTLxq4l+Zlowde
	wC6GLlYIsjEyOZYoN1Wmb/BEci/XMJIYV6ZB75C8Ki51VKSjqzOF6x1eBkR6b5LWuwXuF0SATWM
	ULxzE9Ai8gnfgnQdt4yUNIrQLku+hIBTe/RlJlsBCX6VWihxJKVuyio/GsheepwiaJU9Qn1qeHB
	h6VXL6n3JBgiKvv6xhtYcUtEf357m79bV7ATyKG0ZEdPZmLZhxBuFvOZgPvTgItU5tgsTDMW1MD
	zK5Bjv0c1y0wLM1VCzrA==
X-Received: by 2002:a05:701a:cbd0:20b0:1b2:42db:8a5d with SMTP id a92af1059eb24-1bc089df994mr3930763c88.3.1797560224580;
        Thu, 17 Dec 2026 18:17:04 -0800 (PST)
Received: from localhost.localdomain ([38.114.108.154])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b784187b86sm21298690c88.3.2026.12.17.18.17.01
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 17 Dec 2026 18:17:04 -0800 (PST)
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
Subject: [PATCH net-next v3 3/8] xsk: group the read-mostly members shared by Tx and Rx in xsk_buff_pool
Date: Fri, 18 Dec 2026 10:16:40 +0800
Message-ID: <20261218021645.7963-4-kerneljasonxing@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261218021645.7963-1-kerneljasonxing@gmail.com>
References: <20261218021645.7963-1-kerneljasonxing@gmail.com>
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
index 172282bc19e2..baecd6e1fb8e 100644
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
@@ -86,10 +93,7 @@ struct xsk_buff_pool {
 	u8 tx_metadata_len; /* inherited from umem */
 	u8 cached_rx_need_wakeup;
 	u8 cached_tx_need_wakeup;
-	bool uses_need_wakeup;
-	bool unaligned;
 	bool tx_sw_csum;
-	void *addrs;
 	/* Mutual exclusion of the completion ring in the SKB mode.
 	 * Protect: NAPI TX thread and sendmsg error paths in the SKB
 	 * destructor callback.
diff --git a/net/xdp/xsk.c b/net/xdp/xsk.c
index 0318e02e8e0c..665d7d588c9f 100644
--- a/net/xdp/xsk.c
+++ b/net/xdp/xsk.c
@@ -2334,10 +2334,26 @@ static struct pernet_operations xsk_net_ops = {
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

