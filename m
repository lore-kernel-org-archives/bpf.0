Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797497754;
	b=gn3SfTCA2TvDhuxJKhIdZgC9Zrcirs66d64rhfZb5kXiA/fjk7eDuw3HS0iyJHDB1JIP
	 y85R3js4ITFLUOdZ3C0d4Diz8ikkgkKEr3198tH02/xS9GkxkZSe0G832ymGIlSDVsfgJ
	 iu3hPjzUAHNRYvPUUR2Cy5SjX5brjHu5DNBRIY92MBJyLAd1W9NHbdchrU31YTXe7ht+8
	 H2fC4XQ5CC3V0MBaT49EZ1pHlCUhPJO9PJjsv8Bxsf59xpLNvny/en9cWdGhDRwKMLC7u
	 hj2/Ux1cw6i0swVTezV61JpyNb5fV9qpEDHmtlvojodDHlgGx1e4YZN5MGmxYUOFN0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797497754;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=st8bQSwzeYI3aCPy+CUsymlGSU1Ct1jfIKf5toAWr4c=;
	b=neoPeFAVLDB9binrTBSOyMPiHzvbK/yfoQ0mCAsRA5vLbiInneMgwL3dEmb5r4DcyE4T
	 YzZJR524EYmXEYazro7aWtcr1xfnL8PXTrKrDvLdG4Vu8w9LUehzH06qB/C8ajS+Pwh0D
	 /ix2JmnpajGwGev5sk6xdG/lIkF0A37io7YCeV6tO61JYsaqaDZwksen+u2u1mgVOwipW
	 pIbyy5nn4j+PXCxIKWtnSwZAg02LLXzs9pzE24xftHAMCB3CScIjZD0yh0P0h7q+NH6Vn
	 I3yrL7X/4R84ZVS7edO1gCHwLfWyHWhUsS1OGSF4SzaSDuSdNZCzQ/WkZNPsRnoCtiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=OzpgbTRY;
	arc=none smtp.remote-ip=192.198.163.11
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F5B3606A33A;
	Thu, 17 Dec 2026 08:55:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F5B3606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=OzpgbTRY
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797497751; x=1829033751;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=st8bQSwzeYI3aCPy+CUsymlGSU1Ct1jfIKf5toAWr4c=;
  b=OzpgbTRYGrrhIAUU13BnuKccpEx6qJHfcmrfDCD1SwOhn23Es4XyJi7q
   6SLXj3eMixtfE+OMUW3S8Zx7Pql+6dI9kPZQL20HTF8NVtc+rTRuEikZz
   6TRU9jep8cF6mE1bKwZ0ztemy2/LvidNKspUwNscF4rwSbZbr69+ZH80P
   vWE2kt7kWuVW2qakVzCgYOYcv9JsEOj6BGi520AKTTzcVzWyky9nprV0W
   scEHF8FtR23Jp4uVqWsyG+QpSaL0tALm61B4UkW1dj3MuhK9lB8GjF1id
   FPfUoptjLzNmMtakK76mIhKKm1Dr8wnnoS0iN7Qs6cWJnzN5C9rI3DTEt
   A==;
X-CSE-ConnectionGUID: GxCCeyskRPWAoDuWms6jlw==
X-CSE-MsgGUID: bjUv2bIJQ1er4l/Xq02Q+Q==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6534055"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6534055"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
  by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 00:55:50 -0800
X-CSE-ConnectionGUID: xAB+glCJTjea8+4ZwneYRQ==
X-CSE-MsgGUID: t4Iim5DzQSuhFKjA27gdeQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="18135564"
Received: from boxer.igk.intel.com ([10.102.20.173])
  by fmviesa006.fm.intel.com with ESMTP; 17 Dec 2026 00:55:47 -0800
From: Magnus Karlsson <magnus.karlsson@intel.com>
To: netdev@vger.kernel.org,
	magnus.karlsson@intel.com,
	magnus.karlsson@gmail.com,
	maciej.fijalkowski@intel.com,
	sdf@fomichev.me,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	horms@kernel.org,
	bjorn@kernel.org,
	kerneljasonxing@gmail.com
Cc: Willem de Bruijn <willemb@google.com>,
	Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Jesper Dangaard Brouer <hawk@kernel.org>,
	John Fastabend <john.fastabend@gmail.com>,
	Tirthendu Sarkar <tirthendu.sarkar@intel.com>,
	bpf@vger.kernel.org
Subject: [PATCH net] xsk: retry a busy packet instead of moving the Tx consumer back
Date: Thu, 17 Dec 2026 09:54:57 +0100
Message-Id: <20261217085459.1251993-1-magnus.karlsson@intel.com>
X-Mailer: git-send-email 2.38.1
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

When the driver returns NETDEV_TX_BUSY in copy mode, __xsk_generic_xmit()
puts the descriptors of the packet back on the Tx ring with
xskq_cons_cancel_n(), so that user space can retry the send. This
assumes that none of them has been released to user space yet. For a
multi-buffer packet that does not hold, as its first descriptors can
already have been released while the rest were read:

- xskq_cons_peek_desc() refreshes the ring when the cached entries run
  out, and xskq_cons_get_entries() then publishes cached_cons to the
  consumer pointer of the ring, or

- an earlier call returned in the middle of the packet, as max_tx_budget
  ran out or the completion ring was full, with the packet pending in
  xs->skb, and __xsk_tx_release() at the out label published the
  descriptors read so far.

The second one only takes a packet that straddles the Tx budget, which
is 32 descriptors by default, and a device queue that is stopped when
the rest of the packet is sent. Straddling packets are common with
multi-buffer packets, but as the skbs of a socket are limited by its
send buffer, a single socket usually only finds the queue stopped if it
has a raised SO_SNDBUF, shares the queue with other traffic, or the
device has a small Tx ring. Cancelling all descriptors of the packet
then moves cached_cons behind the consumer pointer of the ring, and
__xsk_tx_release() at the out label stores that value, so the consumer
pointer goes backwards. User space may already have refilled the
released slots, so the kernel reads its new descriptors as the start of
the old packet, and the buffers of the released descriptors are never
completed.

The descriptors do not need to go back on the Tx ring at all. Their
buffers are only returned to user space through the completion ring, for
which the skb already holds reserved entries, so releasing the Tx ring
slots is safe. Keep the complete packet in xs->skb instead, marked with
the new skb_ready, and retry it first in the next call. As a driver can
change skb->dev before it returns NETDEV_TX_BUSY, as veth does when it
has started to forward the skb to its peer, skb->dev is set to the bound
device again before the retry. User space still gets -EAGAIN, no packet
is dropped, and the order of the packets is kept. A packet still pending
when the socket is released is dropped there, as a partial one already
is. xskq_cons_cancel_n() and xsk_consume_skb() have no users left and
are removed, so that the Tx consumer cannot be moved back again.

This bug was found by an AI while implementing something else. I have
written a test for it that can trigger the problem. This test will be
added to the selftests in net-next.

Fixes: cf24f5a5feea ("xsk: add support for AF_XDP multi-buffer on Tx path")
Signed-off-by: Magnus Karlsson <magnus.karlsson@intel.com>
---

I will be on vacation next week, so Björn has gracefully accepted to
answer any questions during that time period and take this fix
forward.
---
 include/net/xdp_sock.h |  4 ++-
 net/xdp/xsk.c          | 72 ++++++++++++++++++++++--------------------
 net/xdp/xsk_queue.h    |  5 ---
 3 files changed, 40 insertions(+), 41 deletions(-)

diff --git a/include/net/xdp_sock.h b/include/net/xdp_sock.h
index 6e70b320b399..1ba55733f07f 100644
--- a/include/net/xdp_sock.h
+++ b/include/net/xdp_sock.h
@@ -77,9 +77,11 @@ struct xdp_sock {
 
 	/* When __xsk_generic_xmit() must return before it sees the EOP descriptor for the current
 	 * packet, the partially built skb is saved here so that packet building can resume in next
-	 * call of __xsk_generic_xmit().
+	 * call of __xsk_generic_xmit(). A complete packet that the device was too busy to take is
+	 * also saved here, with skb_ready set, so that the next call retries it first.
 	 */
 	struct sk_buff *skb;
+	bool skb_ready;
 	bool drain_cont;
 
 	struct list_head map_list;
diff --git a/net/xdp/xsk.c b/net/xdp/xsk.c
index 0318e02e8e0c..1e9f243de05e 100644
--- a/net/xdp/xsk.c
+++ b/net/xdp/xsk.c
@@ -950,24 +950,6 @@ static int xsk_skb_init_misc(struct sk_buff *skb, struct xdp_sock *xs,
 	return 0;
 }
 
-static void xsk_consume_skb(struct sk_buff *skb)
-{
-	struct xdp_sock *xs = xdp_sk(skb->sk);
-	u32 num_descs = xsk_get_num_desc(skb);
-	struct xsk_addrs *xsk_addr;
-
-	if (unlikely(!xsk_skb_destructor_is_addr(skb))) {
-		xsk_addr = (struct xsk_addrs *)skb_shinfo(skb)->destructor_arg;
-		kmem_cache_free(xsk_tx_generic_cache, xsk_addr);
-	}
-
-	skb->destructor = sock_wfree;
-	xsk_cq_cancel_locked(xs->pool, num_descs);
-	/* Free skb without triggering the perf drop trace */
-	consume_skb(skb);
-	xs->skb = NULL;
-}
-
 static void xsk_drop_skb(struct sk_buff *skb)
 {
 	struct xdp_sock *xs = xdp_sk(skb->sk);
@@ -975,6 +957,7 @@ static void xsk_drop_skb(struct sk_buff *skb)
 	xs->tx->invalid_descs += xsk_get_num_desc(skb);
 	consume_skb(skb);
 	xs->skb = NULL;
+	xs->skb_ready = false;
 }
 
 static int xsk_skb_metadata(struct sk_buff *skb, void *buffer,
@@ -1271,6 +1254,30 @@ static struct sk_buff *xsk_build_skb(struct xdp_sock *xs,
 	return ERR_PTR(err);
 }
 
+/* Transmit a complete packet. On NETDEV_TX_BUSY, it is kept in xs->skb and
+ * retried first in the next call, as its descriptors may already have been
+ * released to user space, so they cannot be put back on the Tx ring.
+ */
+static int xsk_xmit_skb(struct xdp_sock *xs, struct sk_buff *skb)
+{
+	int err = __dev_direct_xmit(skb, xs->queue_id);
+
+	if (err == NETDEV_TX_BUSY) {
+		xs->skb = skb;
+		xs->skb_ready = true;
+		/* Tell user-space to retry the send */
+		return -EAGAIN;
+	}
+
+	xs->skb = NULL;
+	xs->skb_ready = false;
+	/* Ignore NET_XMIT_CN as packet might have been sent */
+	if (err == NET_XMIT_DROP)
+		/* SKB completed but not sent */
+		return -EBUSY;
+	return err;
+}
+
 static int __xsk_generic_xmit(struct sock *sk)
 {
 	struct xdp_sock *xs = xdp_sk(sk);
@@ -1292,6 +1299,16 @@ static int __xsk_generic_xmit(struct sock *sk)
 	if (xs->queue_id >= xs->dev->real_num_tx_queues)
 		goto out;
 
+	if (unlikely(xs->skb_ready)) {
+		/* A driver that returned NETDEV_TX_BUSY can have changed
+		 * skb->dev, as veth does when it forwards the skb to its peer.
+		 */
+		xs->skb->dev = xs->dev;
+		err = xsk_xmit_skb(xs, xs->skb);
+		if (err < 0)
+			goto out;
+	}
+
 	max_batch = READ_ONCE(xs->max_tx_budget);
 	while (xskq_cons_peek_desc(xs->tx, &desc, xs->pool)) {
 		if (max_batch-- == 0) {
@@ -1342,24 +1359,9 @@ static int __xsk_generic_xmit(struct sock *sk)
 			goto out;
 		}
 
-		err = __dev_direct_xmit(skb, xs->queue_id);
-		if  (err == NETDEV_TX_BUSY) {
-			/* Tell user-space to retry the send */
-			xskq_cons_cancel_n(xs->tx, xsk_get_num_desc(skb));
-			xsk_consume_skb(skb);
-			err = -EAGAIN;
-			goto out;
-		}
-
-		/* Ignore NET_XMIT_CN as packet might have been sent */
-		if (err == NET_XMIT_DROP) {
-			/* SKB completed but not sent */
-			err = -EBUSY;
-			xs->skb = NULL;
+		err = xsk_xmit_skb(xs, skb);
+		if (err < 0)
 			goto out;
-		}
-
-		xs->skb = NULL;
 	}
 
 	if (xskq_has_descs(xs->tx)) {
diff --git a/net/xdp/xsk_queue.h b/net/xdp/xsk_queue.h
index 1bc42c8902f4..7428ebddf78a 100644
--- a/net/xdp/xsk_queue.h
+++ b/net/xdp/xsk_queue.h
@@ -390,11 +390,6 @@ static inline void xskq_cons_release(struct xsk_queue *q)
 	q->cached_cons++;
 }
 
-static inline void xskq_cons_cancel_n(struct xsk_queue *q, u32 cnt)
-{
-	q->cached_cons -= cnt;
-}
-
 static inline u32 xskq_cons_present_entries(struct xsk_queue *q)
 {
 	/* No barriers needed since data is not accessed */
-- 
2.38.1

