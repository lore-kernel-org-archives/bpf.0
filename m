Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798832824;
	b=zOyPOd1LDlonjTp4khvxwpcQGk+PZcsjUpGkZCLv2yUFM+yLBhQOkKwXxu0JXVoljlP8
	 2Ov0z7aGpBnl7D6LBnAmdaidFKAl5Sdwr6gzD7Bc53AVVm+JNMe2GCUjqrlI/UrwbyEO1
	 +JZpS75dbhZlnEHCMAgwWPfQvdABFTcao2EY5XGrNYmGDNWB3w8FMWKcpAa1pLhgbq1ki
	 6q2iOxRScieiuaR4JO13qh3Qd+PpRBFakKH4Dd+XvLwHzAzo/a7vfVefV95nDujFBMGd4
	 IVPBZQBKLGPSmUzAV91ofdBodK5CYOzwXZ3LnDEXUOL/Ac3oT9j+KXgmwPRPVzVN5Uw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798832824;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=IQuLsTG8euIGosAkFLZ8/Ll12LW9b5sdY/y51AAxu8A=;
	b=1bQeZ5EyFfuC4aBOuV3UFffxbuBOoNcHviR0P6XgDTiWJQDuwPW1yeTa+JBM5Od5Wmet
	 TmP8BYfqaZsPKFLeAxaXbbYAABxtI/HkhCuQYVrgH3fgtYrslrVnkTO9WgQSZ3E7luwoO
	 /9RepGFIRHfIa4tiq9ugGOg6Upbq+9UOgnpAhsKn/G6Q0qW7dhVoIlCIE5ItyAUVF5/Yv
	 HpVj/Wi68nWTdqqAPlf/i88MyCykfAk5ssHs8leEZlQ5qi3EVKTwDfq37v4K/tCV4QuHB
	 Wa9Gd/Xd/0eP1ayXb11kYD1zsCax1yUIGOxg83gO/lu9UeFtwGIbP1s5KOqYYe11Zhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rAlBvQzN;
	arc=none smtp.remote-ip=209.85.167.44
Received: from mail-lf1-f44.google.com (mail-lf1-f44.google.com [209.85.167.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2195D606A6A1
	for <bpf@vger.kernel.org>; Fri,  1 Jan 2027 19:47:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2195D606A6A1
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rAlBvQzN
Received: by mail-lf1-f44.google.com with SMTP id 2adb3069b0e04-5c5c43be287so5165655e87.2
        for <bpf@vger.kernel.org>; Fri, 01 Jan 2027 11:47:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798832822; x=1799437622; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IQuLsTG8euIGosAkFLZ8/Ll12LW9b5sdY/y51AAxu8A=;
        b=rAlBvQzN3HyWlvHQcQ9y5KOAh75vKIHbVSQvECle9d0fEbR2TzwkTb5owKB3LvfgYc
         d67IX6soSylhmRumNKU2oYARH6N+mqMfMgwEKFIZz0gbbHgh/pMVI4oI+77e7ilaU7d0
         dl8CZu7tbNhFTsl3FO7PUFyiSBxPGzGyx+opNdSng7RWHR5JXe7qqxG9nemr7iUny0/I
         s7wwJ8jZrjJfTEN/ujJLIFmIHWyG4mgxYvBQ0MrED3wxes+uJBu5FDYxM2oir0Pl2FAt
         gwSReB27GB/fk1K2XdjZDegmV3AFf6SWVYlr3p0/8xgX4FSb7Z0AEeWH94ONyQSA/eRV
         +fkA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798832822; x=1799437622;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IQuLsTG8euIGosAkFLZ8/Ll12LW9b5sdY/y51AAxu8A=;
        b=TSCwskiBDW/du86EfhrQoGs/k3+3OHgEE2Kb/aSMd6zFGg7KsPS4VQ+4VCFCR0eYbm
         nvc+9IKfqQ+PfNlaebzfZGrwN896LvuGBA8IpK+Tu/gNhMtRAiy7qkSkdJ1MD0cRMcbs
         0LrjNKyeKtcZjDTtI5YAOk5XyiAvQA4e4XeujG0jRwwf9Dcy66NSeM4dBGvYCRx8SkJm
         LM5mUzotF4B01aZarspBUmf++5Abrfh/5LuCoYIgakKotm+nBmphuD0f0C5yGtkV4LPf
         +al3KZya+OCm0ZYuKgT9h4Vn6WVWrtfm6TSI2oaeOOZ6XtivALiBzS1/EDDJKTxeqZ1m
         LOQQ==
X-Forwarded-Encrypted: i=1; AL+hErHT/WKmA3tsRtQ2TxcPTEKFP7b/AMLv5rablCDfVcKmRN+CPvdXjKHMCtzv26ZfQZv1WR4=@vger.kernel.org
X-Gm-Message-State: AB4q+uF6lzro6IGJqAxG/5CWzpzN98QLvsk15VS2AH9gGBmPG0v7Do0P
	ls2Wp8D2UbWgQyFM3E+1WAgWz0m+1xaume6qEye/NokOFs4OlCAqKGBL
X-Gm-Gg: AZFdTZdUXGimxjiDntqOj2nxhjEkzTFjorYsDzniSr86eEwR/jfa+nwVfUXF3SNjpU1
	EC+EUnqmiUum0QZr7dstN+zxQtCHmPJbDEI/ycGEZGNhVWO8U/uQFdKRIXS9qs6a/JHL3uNN3lq
	H7+3/HOEfQVofmK0OETNCQGw/W1jEbMIGlj/3QGPqBBAbcQmG97+4rsKHNBkA235jW0VVenOrx/
	vWaviqjXHG/euGbSDzDPp81KMbcR7uXn/6C99qz8h1E1M/M1CiKrpSsq9kOVep3V61ARADYtyr5
	Lg2iU1fYbXmBN1ZYRb7XOtcfGmffP87jJFrKt7Sb1MwZ4XhsZ2h9/bqDcClC3Kf0Rx5wSrc35lX
	RSb4bYu4k9LB4k1K32qGbOrQsyzGddocCIkVqqUY/Sxmb+cRN8PYvNPsu54wT1mHQ42oxPI5BEp
	krHJZKLsDYPMHvNlZgziQlSZHQxkdtm1IqrKH+P3/mqfyXOE6gPT7GYJYWAys8Zgw4I4SFKnHHd
	YuhhxXVLyTTBowb0uvhgwyH4qQy5p+tPLqfyD+ICJP+UmfTaJehAL0Q0vhYjCwgaKTdFgaYMxQb
	D1qsQLhYTojIhXJ3T5o5zIQ/S/NEuRDm2k1qQJntMYWIc1jpNPitNjm3Q6VCFYDcCwSxRMiCO+y
	J9nCDW/LfSRrby7qL2ZSVkLqgkIprwAiTcRczMXvd8FEzx56KijTT1bBlu5gWVpzyNII=
X-Received: by 2002:a05:6512:3b27:b0:5c5:ccfd:e480 with SMTP id 2adb3069b0e04-5c5ccfde6femr6189522e87.51.1798832822103;
        Fri, 01 Jan 2027 11:47:02 -0800 (PST)
Received: from laptop.tail250202.ts.net ([2a03:ec00:b98a:f004:775e:56ca:ded0:5997])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c7785fcf61sm634446e87.56.2027.01.01.11.47.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 11:47:01 -0800 (PST)
From: Janis Edvarts Lacis <janislacis06@gmail.com>
To: netdev@vger.kernel.org
Cc: willemdebruijn.kernel@gmail.com,
	jasowangio@gmail.com,
	andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	mst@redhat.com,
	eperezma@redhat.com,
	horms@kernel.org,
	magnus.karlsson@intel.com,
	maciej.fijalkowski@intel.com,
	sdf@fomichev.me,
	bjorn@kernel.org,
	ast@kernel.org,
	daniel@iogearbox.net,
	hawk@kernel.org,
	john.fastabend@gmail.com,
	kvm@vger.kernel.org,
	virtualization@lists.linux.dev,
	bpf@vger.kernel.org
Subject: [RFC PATCH net-next 5/8] tun: add XSK pool management
Date: Fri,  1 Jan 2027 21:45:35 +0200
Message-ID: <20270101194538.934666-6-janislacis06@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20270101194538.934666-1-janislacis06@gmail.com>
References: <20270101194538.934666-1-janislacis06@gmail.com>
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

Handle XDP_SETUP_XSK_POOL for tap queues with IFF_NO_PI. The XSK
descriptor path does not supply a tun_pi header.

An XSK pool belongs to a queue index, detaching a queue can move the
last tun file into that index. Clean pools on both affected files before
the move and restore the pool for the new index. Restore the TX wakeup
request when reattaching a pool.

Block new readers during teardown and wait for active copies to finish
with cpy_done completion. Drain the ring, notify external consumers and
drain the ring again to catch entries added during notification. Only
xdp_descs are drained - skbs and xdp_frames stay on the ring.

Add tun_xsk_get_teardown_ring() helper to allow consumer retrieve the ring
that is contained by the tfile that's xsk pool is being torn down.

Signed-off-by: Janis Edvarts Lacis <janislacis06@gmail.com>
---

Could tun_ptr_ring_produce_budget() be a ptr_ring.h helper? It
essentially counts free slots in a ptr_ring.

It is also noticed that reattaching to a persistent tap device
with a retained XSK pool can change IFF_NO_PI after the pool has
been restored. The XDP descriptor path does not currently handle
the tun_pi header in this case.
---
 drivers/net/tun.c      | 293 +++++++++++++++++++++++++++++++++++++++++
 include/linux/if_tun.h |   7 +
 2 files changed, 300 insertions(+)

diff --git a/drivers/net/tun.c b/drivers/net/tun.c
index 661ad2341530..0f6ba89b2623 100644
--- a/drivers/net/tun.c
+++ b/drivers/net/tun.c
@@ -119,8 +119,10 @@ struct tap_filter {
 
 #define TUN_FLOW_EXPIRE (3 * HZ)
 
+#define TUN_XSK_BATCH 256
 struct tun_xsk_pool {
 	struct xsk_buff_pool *pool;
+	struct tun_xdp_desc *descs;
 	spinlock_t lock; /* Protects XSK pool state (this struct's members). */
 	bool tearing_down;
 	u32 nb_descs;
@@ -623,6 +625,98 @@ static void tun_queue_purge(struct tun_file *tfile)
 	skb_queue_purge(&tfile->sk.sk_error_queue);
 }
 
+static void tun_xsk_pool_set(struct tun_file *tfile, struct xsk_buff_pool *pool)
+{
+	if (!pool)
+		return;
+
+	xsk_pool_set_rxq_info(pool, &tfile->xdp_rxq);
+
+	spin_lock_bh(&tfile->xsk_pool.lock);
+	tfile->xsk_pool.nb_descs = 0;
+	tfile->xsk_pool.readers = 0;
+	tfile->xsk_pool.pool = pool;
+	tfile->xsk_pool.tearing_down = false;
+	spin_unlock_bh(&tfile->xsk_pool.lock);
+}
+
+static void tun_xsk_pool_restore(struct net_device *dev, struct tun_file *tfile)
+{
+	struct xsk_buff_pool *pool;
+
+	pool = xsk_get_pool_from_qid(dev, tfile->queue_index);
+	if (pool && pool->umem->zc) {
+		tun_xsk_pool_set(tfile, pool);
+		if (xsk_uses_need_wakeup(pool))
+			xsk_set_tx_need_wakeup(pool);
+	}
+}
+
+static void tun_xsk_drain_ring(struct tun_file *tfile)
+{
+	struct ptr_ring *r = &tfile->tx_ring;
+	int pos, n = 0;
+	void *ptr;
+
+	spin_lock_bh(&r->consumer_lock);
+	spin_lock(&r->producer_lock);
+
+	__ptr_ring_zero_tail(r, r->consumer_head);
+
+	for (pos = r->consumer_head; n < r->size && r->queue[pos]; n++)
+		if (++pos >= r->size)
+			pos = 0;
+
+	while (n--) {
+		ptr = __ptr_ring_consume(r);
+		/* Add back the pointer if it is not of type xdp_desc */
+		__ptr_ring_zero_tail(r, r->consumer_head);
+		if (!tun_is_xdp_desc(ptr))
+			__ptr_ring_produce(r, ptr);
+	}
+
+	spin_unlock(&r->producer_lock);
+	spin_unlock_bh(&r->consumer_lock);
+}
+
+static void tun_xsk_notify_disable(struct tun_file *tfile)
+{
+	struct tun_struct *tun = rtnl_dereference(tfile->tun);
+
+	call_netdevice_notifiers(NETDEV_XSK_POOL_DISABLE, tun->dev);
+}
+
+static void tun_xsk_pool_cleanup(struct tun_file *tfile)
+{
+	bool wait;
+
+	if (!tfile->xsk_pool.pool)
+		return;
+
+	spin_lock_bh(&tfile->xsk_pool.lock);
+	tfile->xsk_pool.tearing_down = true;
+	wait = tfile->xsk_pool.readers != 0;
+	spin_unlock_bh(&tfile->xsk_pool.lock);
+
+	if (wait)
+		wait_for_completion(&tfile->xsk_pool.cpy_done);
+
+	tun_xsk_drain_ring(tfile);
+	tun_xsk_notify_disable(tfile);
+	/*
+	 * vhost may have put descriptors back into the ring
+	 * in the meantime.
+	 */
+	tun_xsk_drain_ring(tfile);
+
+	spin_lock_bh(&tfile->xsk_pool.lock);
+	if (tfile->xsk_pool.nb_descs)
+		tun_xsk_finish_batch(tfile);
+
+	tfile->xsk_pool.pool = NULL;
+	spin_unlock_bh(&tfile->xsk_pool.lock);
+}
+
 static void __tun_detach(struct tun_file *tfile, bool clean)
 {
 	struct tun_file *ntfile;
@@ -640,6 +734,11 @@ static void __tun_detach(struct tun_file *tfile, bool clean)
 		u16 index = tfile->queue_index;
 		BUG_ON(index >= tun->numqueues);
 
+		ntfile = rtnl_dereference(tun->tfiles[tun->numqueues - 1]);
+		tun_xsk_pool_cleanup(tfile);
+		if (ntfile != tfile)
+			tun_xsk_pool_cleanup(ntfile);
+
 		spin_lock(&tfile->tx_ring.consumer_lock);
 		rcu_assign_pointer(tun->tfiles[index],
 				   tun->tfiles[tun->numqueues - 1]);
@@ -674,6 +773,8 @@ static void __tun_detach(struct tun_file *tfile, bool clean)
 			netif_wake_subqueue(tun->dev, index);
 		spin_unlock(&ntfile->tx_ring.producer_lock);
 		spin_unlock_bh(&ntfile->tx_ring.consumer_lock);
+		if (ntfile != tfile)
+			tun_xsk_pool_restore(tun->dev, ntfile);
 		tun_set_real_num_queues(tun);
 	} else if (tfile->detached && clean) {
 		tun = tun_enable_queue(tfile);
@@ -691,6 +792,7 @@ static void __tun_detach(struct tun_file *tfile, bool clean)
 		if (tun)
 			xdp_rxq_info_unreg(&tfile->xdp_rxq);
 		ptr_ring_cleanup(&tfile->tx_ring, tun_ptr_free);
+		kfree(tfile->xsk_pool.descs);
 	}
 }
 
@@ -864,6 +966,7 @@ static int tun_attach(struct tun_struct *tun, struct file *file,
 	rcu_assign_pointer(tun->tfiles[tun->numqueues], tfile);
 	WRITE_ONCE(tun->numqueues, tun->numqueues + 1);
 	tun_set_real_num_queues(tun);
+	tun_xsk_pool_restore(dev, tfile);
 out:
 	return err;
 }
@@ -1268,6 +1371,47 @@ tun_net_get_stats64(struct net_device *dev, struct rtnl_link_stats64 *stats)
 		(unsigned long)atomic_long_read(&tun->rx_frame_errors);
 }
 
+static int tun_xsk_pool_enable(struct net_device *dev,
+			       struct xsk_buff_pool *pool,
+			       u16 qid)
+{
+	struct tun_struct *tun = netdev_priv(dev);
+	struct tun_file *tfile;
+
+	if (qid >= tun->numqueues || !(tun->flags & IFF_NO_PI))
+		return -EINVAL;
+
+	tfile = rtnl_dereference(tun->tfiles[qid]);
+	tun_xsk_pool_set(tfile, pool);
+
+	return 0;
+}
+
+static int tun_xsk_pool_disable(struct net_device *dev, u16 qid)
+{
+	struct tun_struct *tun = netdev_priv(dev);
+	struct tun_file *tfile;
+
+	if (qid >= MAX_TAP_QUEUES)
+		return -EINVAL;
+
+	tfile = rtnl_dereference(tun->tfiles[qid]);
+	if (tfile) {
+		tun_xsk_pool_cleanup(tfile);
+		/* The drain may have emptied a ring that stopped the queue */
+		tun_force_wake_queue(tun, tfile);
+	}
+	return 0;
+}
+
+static int tun_xsk_pool_setup(struct net_device *dev,
+			      struct xsk_buff_pool *pool,
+			      u16 qid)
+{
+	return pool ? tun_xsk_pool_enable(dev, pool, qid) :
+			tun_xsk_pool_disable(dev, qid);
+}
+
 static int tun_xdp_set(struct net_device *dev, struct bpf_prog *prog,
 		       struct netlink_ext_ack *extack)
 {
@@ -1303,6 +1447,8 @@ static int tun_xdp(struct net_device *dev, struct netdev_bpf *xdp)
 	switch (xdp->command) {
 	case XDP_SETUP_PROG:
 		return tun_xdp_set(dev, xdp->prog, xdp->extack);
+	case XDP_SETUP_XSK_POOL:
+		return tun_xsk_pool_setup(dev, xdp->xsk.pool, xdp->xsk.queue_id);
 	default:
 		return -EINVAL;
 	}
@@ -1407,6 +1553,127 @@ static int tun_xdp_tx(struct net_device *dev, struct xdp_buff *xdp)
 	return nxmit;
 }
 
+/* Should be called under tx_ring.producer_lock */
+static size_t tun_xsk_produce(struct tun_file *tfile, u32 budget)
+{
+	struct xsk_buff_pool *pool = tfile->xsk_pool.pool;
+	u32 nb_descs;
+	void *ptr;
+	int i;
+
+	nb_descs = xsk_tx_peek_release_desc_batch(pool, budget);
+	if (!nb_descs)
+		return 0;
+
+	tfile->xsk_pool.nb_descs = nb_descs;
+	atomic_set(&tfile->xsk_pool.descs_rem, nb_descs);
+
+	for (i = 0; i < nb_descs; i++) {
+		struct tun_xdp_desc *entry = &tfile->xsk_pool.descs[i];
+
+		entry->desc = pool->tx_descs[i];
+		ptr = tun_xdp_desc_to_ptr(entry);
+		if (__ptr_ring_produce(&tfile->tx_ring, ptr))
+			break;
+	}
+
+	if (unlikely(i != nb_descs))
+		tun_xsk_complete_n_descs(tfile, nb_descs - i);
+
+	return i;
+}
+
+/* Should be called under ring.producer_lock */
+static int tun_ptr_ring_produce_budget(struct ptr_ring *ring, int cap)
+{
+	int pos, i;
+
+	pos = ring->producer;
+	for (i = 0; i < cap; i++) {
+		/* Concurrent consumers can only free slots, increasing the available budget */
+		if (i == ring->size || data_race(ring->queue[pos++]))
+			break;
+
+		if (pos == ring->size)
+			pos = 0;
+	}
+
+	return i;
+}
+
+static int __tun_xsk_wakeup(struct tun_file *tfile)
+{
+	struct xsk_buff_pool *pool = tfile->xsk_pool.pool;
+	u32 produced, budget;
+
+	if (tfile->xsk_pool.tearing_down || !tfile->xsk_pool.pool)
+		return -EINVAL;
+
+	if (unlikely(!tfile->xsk_pool.descs)) {
+		int i;
+
+		tfile->xsk_pool.descs = kmalloc_objs(struct tun_xdp_desc, TUN_XSK_BATCH,
+						     GFP_NOWAIT);
+		if (!tfile->xsk_pool.descs)
+			return -ENOMEM;
+
+		for (i = 0; i < TUN_XSK_BATCH; i++)
+			tfile->xsk_pool.descs[i].tfile = tfile;
+	}
+
+	spin_lock_bh(&tfile->tx_ring.producer_lock);
+
+	/* Current batch not finished yet, try later */
+	if (tfile->xsk_pool.nb_descs) {
+		spin_unlock_bh(&tfile->tx_ring.producer_lock);
+		return 0;
+	}
+
+	if (!netif_running(pool->netdev)) {
+		spin_unlock_bh(&tfile->tx_ring.producer_lock);
+		return -ENETDOWN;
+	}
+
+	if (xsk_uses_need_wakeup(pool))
+		xsk_set_tx_need_wakeup(pool);
+
+	budget = tun_ptr_ring_produce_budget(&tfile->tx_ring, TUN_XSK_BATCH);
+	produced = tun_xsk_produce(tfile, budget);
+	if (produced && xsk_uses_need_wakeup(pool))
+		xsk_clear_tx_need_wakeup(pool);
+
+	spin_unlock_bh(&tfile->tx_ring.producer_lock);
+
+	if (produced)
+		__tun_xdp_flush_tfile(tfile);
+
+	return 0;
+}
+
+static int tun_xsk_wakeup(struct net_device *dev, u32 queue_id, u32 flags)
+{
+	struct tun_struct *tun = netdev_priv(dev);
+	struct tun_file *tfile;
+	int err;
+
+	if (queue_id >= READ_ONCE(tun->numqueues))
+		return -EINVAL;
+
+	rcu_read_lock();
+	tfile = rcu_dereference(tun->tfiles[queue_id]);
+	if (!tfile) {
+		err = -EINVAL;
+		goto done;
+	}
+
+	spin_lock_bh(&tfile->xsk_pool.lock);
+	err = __tun_xsk_wakeup(tfile);
+	spin_unlock_bh(&tfile->xsk_pool.lock);
+done:
+	rcu_read_unlock();
+	return err;
+}
+
 static const struct net_device_ops tap_netdev_ops = {
 	.ndo_init		= tun_net_init,
 	.ndo_uninit		= tun_net_uninit,
@@ -1422,6 +1689,7 @@ static const struct net_device_ops tap_netdev_ops = {
 	.ndo_set_rx_headroom	= tun_set_headroom,
 	.ndo_bpf		= tun_xdp,
 	.ndo_xdp_xmit		= tun_xdp_xmit,
+	.ndo_xsk_wakeup         = tun_xsk_wakeup,
 	.ndo_change_carrier	= tun_net_change_carrier,
 };
 
@@ -2436,6 +2704,8 @@ static ssize_t tun_xsk_process_desc(struct tun_struct *tun, struct tun_file *tfi
 		complete(&tfile->xsk_pool.cpy_done);
 
 	tun_xsk_complete_n_descs(tfile, 1);
+	if (!atomic_read(&tfile->xsk_pool.descs_rem) && !tfile->xsk_pool.tearing_down)
+		__tun_xsk_wakeup(tfile);
 
 unlock:
 	spin_unlock_bh(&tfile->xsk_pool.lock);
@@ -4101,6 +4371,29 @@ void tun_wake_queue(struct file *file, int consumed)
 }
 EXPORT_SYMBOL_GPL(tun_wake_queue);
 
+/* For NETDEV_XSK_POOL_DISABLE handlers, which run under RTNL */
+struct ptr_ring *tun_xsk_get_teardown_ring(struct net_device *dev)
+{
+	struct tun_struct *tun;
+	struct tun_file *tfile;
+	int i;
+
+	ASSERT_RTNL();
+
+	if (dev->rtnl_link_ops != &tun_link_ops)
+		return NULL;
+
+	tun = netdev_priv(dev);
+	for (i = 0; i < tun->numqueues; i++) {
+		tfile = rtnl_dereference(tun->tfiles[i]);
+		if (tfile->xsk_pool.pool && tfile->xsk_pool.tearing_down)
+			return &tfile->tx_ring;
+	}
+
+	return NULL;
+}
+EXPORT_SYMBOL_GPL(tun_xsk_get_teardown_ring);
+
 module_init(tun_init);
 module_exit(tun_cleanup);
 MODULE_DESCRIPTION(DRV_DESCRIPTION);
diff --git a/include/linux/if_tun.h b/include/linux/if_tun.h
index d11345e0b431..db6619023f12 100644
--- a/include/linux/if_tun.h
+++ b/include/linux/if_tun.h
@@ -31,6 +31,7 @@ struct socket *tun_get_socket(struct file *);
 struct ptr_ring *tun_get_tx_ring(struct file *file);
 /* Callers must hold the consumer_lock of the ring of file */
 void tun_wake_queue(struct file *file, int consumed);
+struct ptr_ring *tun_xsk_get_teardown_ring(struct net_device *dev);
 
 static inline bool tun_is_xdp_frame(void *ptr)
 {
@@ -68,6 +69,7 @@ void tun_ptr_free(void *ptr);
 #include <linux/errno.h>
 struct file;
 struct socket;
+struct net_device;
 
 static inline struct socket *tun_get_socket(struct file *f)
 {
@@ -81,6 +83,11 @@ static inline struct ptr_ring *tun_get_tx_ring(struct file *f)
 
 static inline void tun_wake_queue(struct file *f, int consumed) {}
 
+static inline struct ptr_ring *tun_xsk_get_teardown_ring(struct net_device *dev)
+{
+	return NULL;
+}
+
 static inline bool tun_is_xdp_frame(void *ptr)
 {
 	return false;
-- 
2.43.0

