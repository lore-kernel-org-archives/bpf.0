Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796824725;
	b=xsQyy+tIl33+QDn3foOZ0BlvcCmYCEqlarsP/Ybqk7FyvDKD8HmD9yrHV9xwacXf6aB4
	 FlhVKkT51BJ4Myku3zWL1Jx6OcT2Gsf/6rRR/Fhzi9+n+vRTNbpbMQAUR8tTgdGSLVdBh
	 vyRsiMA7dasO1KRssunp6kB7sVeeBvULjDvgN4ZLz8A5sBxBMG5vDFeHydP44Eoy2UXYb
	 XhC/hcKeXiy55CAVP2ScYe6sQDylCMAAeTv6Q9OBO8hJNKHbpFINCJaOb8pEJqOutoh6f
	 dLREoRBRZRCytOW81wPoyDDz0fkq4+ahOhgXxGIolO/XFTHci8wX+Q/eV0yuLB8Fg0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796824725;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=QL0j273qy5Fnzhk8zDwlcLwFpIZM8ThApPHKDdGJvwE=;
	b=xexHsBykEAFWSizuXP9CvY8LFNxAWPwteuE8GGzoRb09SRM+nC4XYNiBhWVsACGV0PW1
	 aTuE5sE1lYfhPr8+Fg/L7vo0eVt+vNUgrLIMvAOnkqeTNAbgUZh8wQMq5UI4OQ0/EV43P
	 fTtWfLJ0kC3wRJdl+YyXv/zDGwiiPSAqq5fRGDCBQ/xOaOKQs6HObm7yG7Wj11T354hrY
	 g7jktUi5WuHeex/K1hXDyYBorAxWPFesxDyn7P/iiAu3oPwniWOeMIonF7VYnty46STJb
	 TXSF57u+M4y2bGBzHnqLH/mD4WzzNUDiO7z+v3APXl/FAj0ryXZnpBCK028WLrN0ZBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i+2l5Ami;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51150606A32D;
	Wed,  9 Dec 2026 13:58:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i+2l5Ami
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 637371F0092B;
	Wed,  9 Dec 2026 13:58:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796824724;
	bh=QL0j273qy5Fnzhk8zDwlcLwFpIZM8ThApPHKDdGJvwE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=i+2l5AmiqIKULJoGaS0Ze+sIsMt3XbSKGOiglSWhWtUdxgW8fSrfG3kLXIWuUh/TS
	 u8z+NfQFG95pFHKBtKHThfux1SVDI9r0CPCjD6WnPBwTtYL+avpydyQVi0G3pQc30k
	 LSS031R24UNV55/+CObglglpZewszWuYpfEuUkRGiE3iX9fdfR/kDKHNS5Zuyckl4C
	 KWfI5b3yUQO4+oehL7pdvJwK7aJzmBnlEx2NLVPRrmL3Gw8oxAv9WvuJ2Gj033inJx
	 tvYWVUKLOmpb52cG3vIy2vMCHOmsRE+F7vHD9hDjmNx296W/iHnNp8zROUPiYLwQGc
	 GpfNudYk47QBg==
From: hawk@kernel.org
To: netdev@vger.kernel.org
Cc: andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	ast@kernel.org,
	daniel@iogearbox.net,
	hawk@kernel.org,
	john.fastabend@gmail.com,
	sdf@fomichev.me,
	bpf@vger.kernel.org,
	mkroemeke@cloudflare.com,
	matt@readmodwrite.com,
	kernel-team@cloudflare.com,
	simon.schippers@tu-dortmund.de,
	willemb@google.com,
	toshiaki.makita1@gmail.com
Subject: [PATCH net v2 2/2] veth: order rx_notify_masked store in the veth_poll() re-arm path
Date: Wed,  9 Dec 2026 14:58:31 +0100
Message-ID: <20261209135831.191149-3-hawk@kernel.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261209135831.191149-1-hawk@kernel.org>
References: <20261209135831.191149-1-hawk@kernel.org>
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

From: Jesper Dangaard Brouer <hawk@kernel.org>

The re-arm path at the end of veth_poll() has the same store sequence
as __veth_xdp_flush(), without the barrier added in the previous patch.

Normally this is safe. The next poll runs in the same NAPI kthread, or
in softirq on the same CPU, so program order keeps the two stores in
order. Busy polling breaks this. veth GRO sets the NAPI ID on the skb,
so a socket can busy-poll the veth NAPI from another CPU. When the busy
poll loop ends, busy_poll_stop() calls veth_poll() on the busy-polling
CPU, and the re-arm hands NAPI to the kthread on another CPU:

  busy-poll CPU                   NAPI kthread
  -------------                   ------------
  busy_poll_stop()
    veth_poll()
      napi_schedule_prep()
      WRITE_ONCE(masked, true)
      set_bit(SCHED_THREADED)
                                  test_bit(SCHED_THREADED)
                                  veth_poll()
                                    napi_complete_done()
                                    smp_store_mb(masked, false)
  store masked = true lands, overwrites false

The race needs all three: threaded NAPI, busy polling on the same
queue, and an awake kthread. A kthread that sleeps is woken by
wake_up_process(), which orders the stores. The result is the same
latch as in the previous patch. We found this by code review, not in
production. herd7 confirms it: with the barrier only in
__veth_xdp_flush(), the veth-busypoll-rearm litmus tests still reach
the latch. With the helper, they do not. The tests are here:

  https://github.com/netoptimizer/veth-backpressure-performance-testing/tree/main/memory-model

Move the schedule sequence into a helper, veth_napi_schedule(), and use
it in both places. Both callers schedule NAPI the same way, so the
ordering rule now lives in one place.

No functional change for __veth_xdp_flush().

Fixes: 68468d8c4cd4 ("veth: fix races around rq->rx_notify_masked")
Reviewed-by: Simon Schippers <simon.schippers@tu-dortmund.de>
Signed-off-by: Jesper Dangaard Brouer <hawk@kernel.org>
---
 drivers/net/veth.c | 32 +++++++++++++++++---------------
 1 file changed, 17 insertions(+), 15 deletions(-)

diff --git a/drivers/net/veth.c b/drivers/net/veth.c
index 3429d5e6de13..add764c9127d 100644
--- a/drivers/net/veth.c
+++ b/drivers/net/veth.c
@@ -299,19 +299,25 @@ static void veth_ptr_free(void *ptr)
 		kfree_skb(ptr);
 }
 
+static void veth_napi_schedule(struct veth_rq *rq)
+{
+	if (!napi_schedule_prep(&rq->xdp_napi))
+		return;
+
+	WRITE_ONCE(rq->rx_notify_masked, true);
+	/* Order rx_notify_masked before NAPI_STATE_SCHED_THREADED.
+	 * Pairs with try_cmpxchg() in napi_complete_done().
+	 */
+	smp_wmb();
+	__napi_schedule(&rq->xdp_napi);
+}
+
 static void __veth_xdp_flush(struct veth_rq *rq)
 {
 	/* Write ptr_ring before reading rx_notify_masked */
 	smp_mb();
-	if (!READ_ONCE(rq->rx_notify_masked) &&
-	    napi_schedule_prep(&rq->xdp_napi)) {
-		WRITE_ONCE(rq->rx_notify_masked, true);
-		/* Order rx_notify_masked before NAPI_STATE_SCHED_THREADED.
-		 * Pairs with try_cmpxchg() in napi_complete_done().
-		 */
-		smp_wmb();
-		__napi_schedule(&rq->xdp_napi);
-	}
+	if (!READ_ONCE(rq->rx_notify_masked))
+		veth_napi_schedule(rq);
 }
 
 static int veth_xdp_rx(struct veth_rq *rq, struct sk_buff *skb)
@@ -1003,12 +1009,8 @@ static int veth_poll(struct napi_struct *napi, int budget)
 	if (done < budget && napi_complete_done(napi, done)) {
 		/* Write rx_notify_masked before reading ptr_ring */
 		smp_store_mb(rq->rx_notify_masked, false);
-		if (unlikely(!__ptr_ring_empty(&rq->xdp_ring))) {
-			if (napi_schedule_prep(&rq->xdp_napi)) {
-				WRITE_ONCE(rq->rx_notify_masked, true);
-				__napi_schedule(&rq->xdp_napi);
-			}
-		}
+		if (unlikely(!__ptr_ring_empty(&rq->xdp_ring)))
+			veth_napi_schedule(rq);
 	}
 
 	/* Release backpressure per NAPI poll */
-- 
2.43.0

