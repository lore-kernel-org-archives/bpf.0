Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=129.217.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796756778;
	b=cCbFCliPrsLkmCiqLCuaeZ2/S+7B8vEz+jlLreReOwBWhNXTYTSnloDI4Z6eJXWGnXDL
	 CAkxkiAhLw8UEV6rACn1Wk4FOoRjLKGb+TpyxFcldQPqgzl30MIsE1kAC/bbILBB9PqpX
	 iQnbjpcCx1kB59aCJBog/xScGoZ6cd8H3J4I819imi5CUmt36T2zJslSFspMb9s+eAkjq
	 8mUn7IZo4J3qehie8u2GQVWtVuH7D3vRJuVPdhg0NW+P7Cznn3lxS2gMeo1qiVYYFD99S
	 g/eiDr2UwDXt4c4J4rKpuOlLN6/iFZV40XdbzBzcevbQI2RsLVRETjPGdIiKLcefbsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796756778;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=bLQVja+MFNOO7amgQvPuOxYaQPX3iZgiwnSLFMxojC4=;
	b=P44OREMWAlLpgLGO2wMmPjN7lwuWTQaWaxLFHVrdoYMTKHVAnDgkla4E4AFNQ6WMd6vI
	 E3PLnhWqjdaVssLrf4WA6njvW68nuoK7oR153O3sdinfJrl8+P+4XquNCAozwzkh/jSDA
	 8tV442N03Gs5uWaj4vQyWO1KvKOgW/56DUyITJ0Ki4COVSbyf5bqqj2tEuZcbi5WoNBbr
	 U+Tascj7Z9BFx/knCEt4fP6hVvI3J0GZwmOq4yKy57EKwasmNua1f/ItPzKEFMRxrPY2Y
	 Bh9wTdgPnb8DbHeBEdG1tVslaiCwB1AhZcZQos8bhpmW/QXv5mhU9wCnAx2JWao7uKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=tu-dortmund.de;
	spf=pass smtp.mailfrom=tu-dortmund.de;
	dkim=pass header.d=tu-dortmund.de header.i=@tu-dortmund.de header.a=rsa-sha256 header.s=unimail header.b=KrOK0Z4s;
	arc=none smtp.remote-ip=129.217.128.51
Received: from unimail.uni-dortmund.de (mx1.hrz.uni-dortmund.de [129.217.128.51])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28876606A68F;
	Tue,  8 Dec 2026 19:06:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 28876606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=tu-dortmund.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=tu-dortmund.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=tu-dortmund.de header.i=@tu-dortmund.de header.a=rsa-sha256 header.s=unimail header.b=KrOK0Z4s
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=tu-dortmund.de;
	s=unimail; t=1796756743;
	bh=bLQVja+MFNOO7amgQvPuOxYaQPX3iZgiwnSLFMxojC4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=KrOK0Z4svqizV6hQbhLT0KzIfpKdtbPYgpOiJKGoVMkPAD814WdQBy9o9CaRG/Qyk
	 aQ1ZnIleruH8uEABn6Lr8Y2bKZ3fqDVXQGuEezLZbDJqWEQfVTI2aEk/ZpL+txobRh
	 irGGPb1ItCqe3ZNqGWQxvnQhigRQkKzKjMaUaZ/Y=
Received: from simon-Latitude-5450.fritz.box ([129.217.186.243])
	(authenticated bits=0)
	by unimail.uni-dortmund.de (8.19.0.2/8.19.0.2) with ESMTPSA id 6B8J5aws012048
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 8 Dec 2026 20:05:43 +0100 (CET)
From: Simon Schippers <simon.schippers@tu-dortmund.de>
To: netdev@vger.kernel.org
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
        kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
        horms@kernel.org, corbet@lwn.net, skhan@linuxfoundation.org,
        rdunlap@infradead.org, akpm@linux-foundation.org, ast@kernel.org,
        daniel@iogearbox.net, hawk@kernel.org, john.fastabend@gmail.com,
        sdf@fomichev.me, j.koeppeler@tu-berlin.de,
        linux-kernel@vger.kernel.org, linux-doc@vger.kernel.org,
        bpf@vger.kernel.org, Simon Schippers <simon.schippers@tu-dortmund.de>
Subject: [PATCH net-next v8 4/4] veth: implement Byte Queue Limits (BQL) for latency reduction
Date: Tue,  8 Dec 2026 20:05:31 +0100
Message-ID: <20261208190531.72492-5-simon.schippers@tu-dortmund.de>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261208190531.72492-1-simon.schippers@tu-dortmund.de>
References: <20261208190531.72492-1-simon.schippers@tu-dortmund.de>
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

Since commit dc82a33297fc ("veth: apply qdisc backpressure on full
ptr_ring to reduce TX drops") a qdisc on veth gets backpressure, but only
once the 256-entry ptr_ring is full. Until then the ring is a dark buffer
in front of the qdisc. Add BQL so the qdisc gets feedback much earlier.

BQL charges one unit per packet instead of skb->len, as veth takes about
the same time per packet regardless of its size. On veth, the limit,
limit_min, limit_max and inflight files in byte_queue_limits therefore
count packets.

veth_xdp_rx() charges under the producer_lock, after the ring-full check
and before the produce, as the peer NAPI can complete the skb as soon as it
is visible. The lock also serializes dql_queued(), as each txq feeds one
peer rq. The smp_wmb() in __ptr_ring_produce() orders the charge before the
entry and pairs with the smp_rmb() in __dql_completed_batched(). Charged
skbs carry VETH_BQL_FLAG in the ring entry, so a qdisc replaced while they
are in flight does not change how they are completed. BQL is only used
with NAPI and a real qdisc. veth_xmit() now only looks up a txq below
real_num_tx_queues, so an skb still mapped beyond it after a TX channel
shrink is dropped on a full ring instead of being requeued.

veth_xdp_rcv() completes each consumed skb through
netdev_tx_completed_queue_batched(), with a coalescing window of 100 us by
default.

At teardown, veth_napi_del_range() drains the ring once NAPI is gone and
reports the charges of the drained skbs before it wakes the peer txq.
Coalescing may hold them back, but only while at most limit are pending,
so BQL cannot have stopped the txq. They then stay in inflight until a
later poll applies them. This avoids netdev_tx_reset_queue(), whose
dql_reset() would race with a producer.

The table compares BQL with the unpatched kernel, with fq_codel and
threaded NAPI, in a VM on isolated host CPUs at a fixed frequency, over
20 alternating boots per kernel. iptables rules in the peer's netns slow
down the consumer, and ping measures the RTT through the same qdisc:

                                   unpatched           BQL
                                   RTT avg  RTT p99    RTT avg  RTT p99
  one 64 byte UDP stream,
  3500 rules                       13.1 ms  13.5 ms    0.79 ms  1.02 ms
  pktgen, 1000 rules               3.26 ms  3.72 ms    0.24 ms  0.29 ms
  pktgen, 100 rules                0.38 ms  0.44 ms    0.19 ms  0.25 ms
  two UDP streams, 100 rules       0.61 ms  0.69 ms    0.30 ms  0.68 ms

pktgen and the two streams lose at most 1.7% throughput with rules. With
softirq NAPI the consumer runs on the producer's CPU, and BQL lowers the
RTT avg at 1000 rules from 6.0 to 3.7 ms.

Without rules the limit grows beyond the 256 ring entries, so the txq
is mostly stopped by a full ring rather than by BQL, and the queue does
not get shorter. pktgen then loses 2.1 +-0.4% packets/s with threaded
and 1.6 +-0.3% with softirq NAPI (95% confidence intervals), about as
much as with a limit_min so high that BQL only counts. So this is the
cost of the accounting. iperf3 throughput with one or two streams drops
by at most 2.7%, and noqueue, which does not use BQL, changes by up to
1.6%.

The benchmark and the commands for these runs are at
https://github.com/simoschip2000/veth-txq-wake-bench/tree/main/veth-bql

Co-developed-by: Jesper Dangaard Brouer <hawk@kernel.org>
Signed-off-by: Jesper Dangaard Brouer <hawk@kernel.org>
Co-developed-by: Jonas Köppeler <j.koeppeler@tu-berlin.de>
Signed-off-by: Jonas Köppeler <j.koeppeler@tu-berlin.de>
Signed-off-by: Simon Schippers <simon.schippers@tu-dortmund.de>
---
 drivers/net/veth.c | 103 +++++++++++++++++++++++++++++++++++++--------
 1 file changed, 86 insertions(+), 17 deletions(-)

diff --git a/drivers/net/veth.c b/drivers/net/veth.c
index 911da9893e82d..393ab37c864d8 100644
--- a/drivers/net/veth.c
+++ b/drivers/net/veth.c
@@ -34,9 +34,12 @@
 #define DRV_VERSION	"1.0"
 
 #define VETH_XDP_FLAG		BIT(0)
+#define VETH_BQL_FLAG		BIT(1)
 #define VETH_RING_SIZE		256
 #define VETH_XDP_HEADROOM	(XDP_PACKET_HEADROOM + NET_IP_ALIGN)
 
+#define VETH_BQL_COAL_USECS	100
+
 #define VETH_XDP_TX_BULK_SIZE	16
 #define VETH_XDP_BATCH		16
 
@@ -286,6 +289,21 @@ static bool veth_is_xdp_frame(void *ptr)
 	return (unsigned long)ptr & VETH_XDP_FLAG;
 }
 
+static bool veth_ptr_is_bql(void *ptr)
+{
+	return (unsigned long)ptr & VETH_BQL_FLAG;
+}
+
+static struct sk_buff *veth_ptr_to_skb(void *ptr)
+{
+	return (void *)((unsigned long)ptr & ~VETH_BQL_FLAG);
+}
+
+static void *veth_skb_to_ptr(struct sk_buff *skb, bool bql)
+{
+	return bql ? (void *)((unsigned long)skb | VETH_BQL_FLAG) : skb;
+}
+
 static struct xdp_frame *veth_ptr_to_xdp(void *ptr)
 {
 	return (void *)((unsigned long)ptr & ~VETH_XDP_FLAG);
@@ -301,7 +319,21 @@ static void veth_ptr_free(void *ptr)
 	if (veth_is_xdp_frame(ptr))
 		xdp_return_frame(veth_ptr_to_xdp(ptr));
 	else
-		kfree_skb(ptr);
+		kfree_skb(veth_ptr_to_skb(ptr));
+}
+
+static unsigned int veth_ptr_ring_drain(struct ptr_ring *ring)
+{
+	unsigned int n_bql = 0;
+	void *ptr;
+
+	while ((ptr = ptr_ring_consume(ring))) {
+		if (!veth_is_xdp_frame(ptr) && veth_ptr_is_bql(ptr))
+			n_bql++;
+		veth_ptr_free(ptr);
+	}
+
+	return n_bql;
 }
 
 static void __veth_xdp_flush(struct veth_rq *rq)
@@ -315,15 +347,28 @@ static void __veth_xdp_flush(struct veth_rq *rq)
 	}
 }
 
-static int veth_xdp_rx(struct veth_rq *rq, struct sk_buff *skb)
+static int veth_xdp_rx(struct veth_rq *rq, struct sk_buff *skb, bool do_bql,
+		       struct netdev_queue *txq)
 {
 	struct ptr_ring *ring = &rq->xdp_ring;
 	int ret = NET_RX_SUCCESS; /* same as NETDEV_TX_OK */
 
 	spin_lock(&ring->producer_lock);
-	if (__ptr_ring_produce(ring, skb))
-		ret = NETDEV_TX_BUSY; /* signal qdisc layer */
-	else if (__ptr_ring_check_produce(ring) == -ENOSPC)
+	if (__ptr_ring_check_produce(ring)) {
+		spin_unlock(&ring->producer_lock);
+		return NETDEV_TX_BUSY; /* signal qdisc layer */
+	}
+
+	if (do_bql)
+		netdev_tx_sent_queue(txq, 1); /* one unit per packet */
+
+	/* __ptr_ring_produce() cannot fail here, as the slot was checked
+	 * above under the lock. Its smp_wmb() orders the BQL charge ahead of
+	 * the entry, so the peer NAPI cannot see the skb without its charge.
+	 * Pairs with the smp_rmb() in __dql_completed_batched().
+	 */
+	__ptr_ring_produce(ring, veth_skb_to_ptr(skb, do_bql));
+	if (__ptr_ring_check_produce(ring) == -ENOSPC)
 		ret = VETH_RING_FULL;
 	spin_unlock(&ring->producer_lock);
 
@@ -331,10 +376,11 @@ static int veth_xdp_rx(struct veth_rq *rq, struct sk_buff *skb)
 }
 
 static int veth_forward_skb(struct net_device *dev, struct sk_buff *skb,
-			    struct veth_rq *rq, bool xdp)
+			    struct veth_rq *rq, bool xdp, bool do_bql,
+			    struct netdev_queue *txq)
 {
 	return __dev_forward_skb(dev, skb) ?: xdp ?
-		veth_xdp_rx(rq, skb) :
+		veth_xdp_rx(rq, skb, do_bql, txq) :
 		__netif_rx(skb);
 }
 
@@ -360,11 +406,12 @@ static bool veth_skb_is_eligible_for_gro(const struct net_device *dev,
 static netdev_tx_t veth_xmit(struct sk_buff *skb, struct net_device *dev)
 {
 	struct veth_priv *rcv_priv, *priv = netdev_priv(dev);
+	struct netdev_queue *txq = NULL;
 	struct veth_rq *rq = NULL;
-	struct netdev_queue *txq;
 	struct net_device *rcv;
 	int length = skb->len;
 	bool use_napi = false;
+	bool do_bql = false;
 	int ret, rxq;
 
 	rcu_read_lock();
@@ -389,10 +436,15 @@ static netdev_tx_t veth_xmit(struct sk_buff *skb, struct net_device *dev)
 
 	skb_tx_timestamp(skb);
 
+	if (rxq < dev->real_num_tx_queues) {
+		txq = netdev_get_tx_queue(dev, rxq);
+		do_bql = use_napi && !qdisc_txq_has_no_queue(txq);
+	}
+
 	/* tx queue index of this device, meaningless as rx queue of the peer */
 	skb_set_queue_mapping(skb, 0);
 
-	ret = veth_forward_skb(rcv, skb, rq, use_napi);
+	ret = veth_forward_skb(rcv, skb, rq, use_napi, do_bql, txq);
 	switch (ret) {
 	case NET_RX_SUCCESS: /* same as NETDEV_TX_OK */
 		if (!use_napi)
@@ -401,8 +453,7 @@ static netdev_tx_t veth_xmit(struct sk_buff *skb, struct net_device *dev)
 			__veth_xdp_flush(rq);
 		break;
 	case VETH_RING_FULL:
-		txq = netdev_get_tx_queue(dev, rxq);
-		if (!qdisc_txq_has_no_queue(txq))
+		if (txq && !qdisc_txq_has_no_queue(txq))
 			netif_tx_stop_queue(txq);
 		__veth_xdp_flush(rq);
 		ret = NETDEV_TX_OK;
@@ -411,9 +462,7 @@ static netdev_tx_t veth_xmit(struct sk_buff *skb, struct net_device *dev)
 		/* If a qdisc is attached to our virtual device, returning
 		 * NETDEV_TX_BUSY is allowed.
 		 */
-		txq = netdev_get_tx_queue(dev, rxq);
-
-		if (qdisc_txq_has_no_queue(txq)) {
+		if (!txq || qdisc_txq_has_no_queue(txq)) {
 			dev_kfree_skb_any(skb);
 			goto drop;
 		}
@@ -967,9 +1016,13 @@ static int veth_xdp_rcv(struct veth_rq *rq, int budget,
 			}
 		} else {
 			/* ndo_start_xmit */
-			struct sk_buff *skb = ptr;
+			struct sk_buff *skb = veth_ptr_to_skb(ptr);
+			bool bql_charged = veth_ptr_is_bql(ptr);
 
 			stats->xdp_bytes += skb->len;
+			if (peer_txq && bql_charged)
+				netdev_tx_completed_queue_batched(peer_txq, 1, 1);
+
 			skb = veth_xdp_rcv_skb(rq, skb, bq, stats);
 			if (skb) {
 				if (skb_shared(skb) || skb_unclone(skb, GFP_ATOMIC))
@@ -1146,13 +1199,24 @@ static void veth_napi_del_range(struct net_device *dev, int start, int end)
 
 	for (i = start; i < end; i++) {
 		struct veth_rq *rq = &priv->rq[i];
+		struct netdev_queue *txq;
+		unsigned int n_bql;
 
 		rq->rx_notify_masked = false;
+
+		/* Drain leftover frames, counting the BQL-charged skbs */
+		n_bql = veth_ptr_ring_drain(&rq->xdp_ring);
 		ptr_ring_cleanup(&rq->xdp_ring, veth_ptr_free);
 
+		if (!peer || i >= peer->num_tx_queues)
+			continue;
+
+		txq = netdev_get_tx_queue(peer, i);
+		if (n_bql)
+			netdev_tx_completed_queue_batched(txq, n_bql, n_bql);
+
 		/* veth_poll() can no longer wake a txq stopped on a full ring */
-		if (peer && i < peer->num_tx_queues)
-			netif_wake_subqueue(peer, i);
+		netif_wake_subqueue(peer, i);
 	}
 
 	for (i = start; i < end; i++) {
@@ -1762,6 +1826,7 @@ static void veth_setup(struct net_device *dev)
 	dev->priv_flags |= IFF_PHONY_HEADROOM;
 	dev->priv_flags |= IFF_DISABLE_NETPOLL;
 	dev->lltx = true;
+	dev->bql = true;
 
 	dev->netdev_ops = &veth_netdev_ops;
 	dev->xdp_metadata_ops = &veth_xdp_metadata_ops;
@@ -1883,6 +1948,8 @@ static int veth_newlink(struct net_device *dev,
 	if (err)
 		goto err_register_peer;
 
+	netif_set_bql_coalesce_usecs(peer, VETH_BQL_COAL_USECS);
+
 	err = register_netdevice(peer);
 	if (err < 0)
 		goto err_register_peer;
@@ -1916,6 +1983,8 @@ static int veth_newlink(struct net_device *dev,
 	if (err)
 		goto err_register_dev;
 
+	netif_set_bql_coalesce_usecs(dev, VETH_BQL_COAL_USECS);
+
 	err = register_netdevice(dev);
 	if (err < 0)
 		goto err_register_dev;
-- 
2.43.0

