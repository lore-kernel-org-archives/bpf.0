Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797599997;
	b=VlrpOvtyzpXEzoSo3pis3jkCOLlzOhJtjOitnmmoo+UaLp9M9zLCkBM/7V4VWAsXgp1o
	 Yc2tK0QmEDwvb2GQ84swDr22jziPAAH25fK0WjrD2Ctg9wST+UiNRhqvjGiJGGmRmy+Vz
	 39cAp0hUh7+KZ4AuUOKcAhupDVXvRMjgofRtJu5wGgAx2QygoY2mNIcsqMaNR23z84jQm
	 0eIn1r0d5EnnKQRYhItMWh3738J4YtJUwRVSYb35YHYISCrgNkGh7uWYZay7wUHx4rHgg
	 3hh/uMIwxlLLeVKMWlmewTQL2vJIxLFJEQccFJVze8a1F8COInnQr8dYoAkKcIiik4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797599997;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=Tt/olR7zvzpKvMWWFkv6SVOgdn0R4iZbYP7bvtFoXrQ=;
	b=BnPIix9t9njAWGc1Yi+Q0RSEoGjvAwip7MwxY50pOr0BIGtjBf9f6ee667DHJIoWD/xA
	 ctrAAf1waDwz6F1Gyu1DczwxzA7LCGf8hLdvp4K7pRdM375vhLOJxzREsJ9WZ9XKwST93
	 G7soB7PhLZ7lutvk2aGKa/zdqQmmNqKYOxQpIZ7NgIIGqs/4ZSPlNNStJ0bGuo/2dVkMa
	 XLD3kouDTilO+daGr1qp1aDuLLpaqKnhOCWVuuFsLW4qq7jMI36Ou1DGDMs0qBtiOhfmW
	 MoZslGKdR2FKBX7s+G4wVGE4EdQc9d0cI6Ai5PkdEeFNQDVyYNJbtqZRu6N0Lx+R+8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=icgf3MFg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 570E9606A32D;
	Fri, 18 Dec 2026 13:19:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=icgf3MFg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7452C1F000DD;
	Fri, 18 Dec 2026 13:19:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797599997;
	bh=Tt/olR7zvzpKvMWWFkv6SVOgdn0R4iZbYP7bvtFoXrQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=icgf3MFg1qOODFzJlPe0rgbKoHKWtJee7gFf/bf8RlNAwqGutJSnHSjowLeN8oRJk
	 19NVK+1EiiVlDCqpEADP0fyNY6VAgNPYToVIm3ySX8GkFZ2DREHSeeZPszkkmX1BNq
	 mWu1SBZAQOk3fMgxT23NqCBhp9g9mktEd3ucz3Z0hM4kmcbCXh5F54WUqQb8djcz1R
	 ykuQGlzVcFQB1/UGn7nFmgI7Hr4+WPJvswv72SQBDNRdvv3RSvfWqP9ndRQou8gKdr
	 xIdcS2ZgZmQOFo94Xlveicj6ugFFB/I0N0MoKYsFKG0ANQGem0qNukfUM/NwYqABlt
	 FAz+lWcTMeuCQ==
From: Jesper Dangaard Brouer <hawk@kernel.org>
To: netdev@vger.kernel.org
Cc: andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	horms@kernel.org,
	tianyi.gao@linux.dev,
	jhs@mojatatu.com,
	jiri@resnulli.us,
	willemb@google.com,
	ast@kernel.org,
	daniel@iogearbox.net,
	john.fastabend@gmail.com,
	sdf@fomichev.me,
	bpf@vger.kernel.org,
	hawk@kernel.org,
	kernel-team@cloudflare.com,
	simon.schippers@tu-dortmund.de,
	j.koeppeler@tu-berlin.de,
	toshiaki.makita1@gmail.com,
	mkroemeke@cloudflare.com,
	matt@readmodwrite.com,
	alex.austin@amd.com,
	andy.moreton@amd.com,
	linux-net-drivers@amd.com,
	ecree.xilinx@gmail.com,
	habetsm.xilinx@gmail.com,
	ihuguet@redhat.com
Subject: [PATCH net-next v2 5/5] veth: enable dev_watchdog and recover stalled peer NAPI
Date: Fri, 18 Dec 2026 14:19:18 +0100
Message-ID: <20261218131918.595978-6-hawk@kernel.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261218131918.595978-1-hawk@kernel.org>
References: <20261218131918.595978-1-hawk@kernel.org>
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

Since commit dc82a33297fc ("veth: apply qdisc backpressure on full
ptr_ring to reduce TX drops"), veth stops the TXQ when the peer ptr_ring
is full, and only the peer veth_poll() wakes it again. If a race loses
the NAPI wakeup, the TXQ stays stopped and the qdisc cannot send. veth
has no ndo_tx_timeout, so the stall is permanent and nothing is logged.

Lost wakeups in this path keep showing up. Each of these commits fixed
one that caused a permanent TXQ stall:
commit 5442a9da6978 ("veth: more robust handing of race to avoid txq
getting stuck"), commit 60db47f02bfa ("veth: fix queue index used to
wake the peer txq in veth_poll"), commit 8a0b03058ff7 ("veth: wake a
stopped peer txq beyond real_num_tx_queues") and commit b2f4c44d7d83
("veth: wake the peer txq when deleting NAPI"). We found the first one
with a watchdog like this one, which never went upstream.

The latest one is a missing barrier on ARM64 with threaded NAPI, fixed
by commit 3eebbf8fa996 ("veth: order rx_notify_masked store before
__napi_schedule()"). The peer rq has rx_notify_masked set while NAPI is
idle, so __veth_xdp_flush() never schedules NAPI and nothing drains the
ring.

Add ndo_tx_timeout, which enables dev_watchdog with its default
timeout of 5 seconds. On timeout, if the peer NAPI is not scheduled,
schedule it with veth_napi_schedule(). That helper does not check
rx_notify_masked, so it also recovers a stuck flag. When NAPI
completes, veth_poll() clears the flag again. The handler never clears
the flag itself, so it cannot race with a producer that just scheduled
NAPI. Then wake the TXQ. A TXQ wake alone does not help, because
veth_xmit() hits the full ring and stops the TXQ again. If the peer
NAPI is already scheduled, the handler only wakes the TXQ.

This covers the whole class on veths with a qdisc. If a race we do not
know about yet loses a wakeup, the TXQ stalls for about 5 seconds
instead of permanently, and the log shows the state needed to debug it.
Without a qdisc the TXQ never stops, so the watchdog cannot help there.

The timer runs on every veth with carrier, like on any driver with
ndo_tx_timeout. Since "net: sched: limit dev_watchdog() scan to
real_num_tx_queues", each run checks only the real_num_tx_queues
queues, 1 by default for veth, not the num_possible_cpus() allocated
ones. dev_watchdog() handles one timed-out queue per run, so with
several stalled queues, each one waits for its own run.

The log line prints the state from before the recovery, to show which
lost wakeup happened. state is the raw napi_struct state word of the
peer rq, for diagnostics only (hinic and hns3 print it the same way).
It is 0 if the peer rq has no NAPI. xoff holds the XOFF bits of the
TXQ: 0x1 is the driver stop (DRV_XOFF), 0x2 is the BQL stop
(STACK_XOFF):

 veth0: NETDEV WATCHDOG: CPU: 34: transmit queue 0 timed out 5393 ms (n:1)
 veth0: veth backpressure stalled(n:1) TXQ(0) masked:1 state:0x110 xoff:0x1

Reviewed-by: Simon Schippers <simon.schippers@tu-dortmund.de>
Signed-off-by: Jesper Dangaard Brouer <hawk@kernel.org>
---
 drivers/net/veth.c | 36 ++++++++++++++++++++++++++++++++++++
 1 file changed, 36 insertions(+)

diff --git a/drivers/net/veth.c b/drivers/net/veth.c
index 99f5d587208e..e22d1cb8d5de 100644
--- a/drivers/net/veth.c
+++ b/drivers/net/veth.c
@@ -1480,6 +1480,41 @@ static int veth_set_channels(struct net_device *dev,
 	goto out;
 }
 
+static void veth_tx_timeout(struct net_device *dev, unsigned int txqueue)
+{
+	struct netdev_queue *txq = netdev_get_tx_queue(dev, txqueue);
+	struct veth_priv *priv = netdev_priv(dev);
+	unsigned long napi_state = 0;
+	struct net_device *rcv;
+	bool masked = false;
+	unsigned long xoff;
+
+	xoff = READ_ONCE(txq->state) & QUEUE_STATE_ANY_XOFF;
+
+	rcu_read_lock();
+	rcv = rcu_dereference(priv->peer);
+	if (rcv && txqueue < rcv->real_num_rx_queues) {
+		struct veth_priv *rcv_priv = netdev_priv(rcv);
+		struct veth_rq *rq = &rcv_priv->rq[txqueue];
+
+		if (rcu_access_pointer(rq->napi)) {
+			masked = READ_ONCE(rq->rx_notify_masked);
+			napi_state = READ_ONCE(rq->xdp_napi.state);
+			/* Recover lost NAPI wakeup if rx_notify_masked stuck */
+			if (!(napi_state & NAPIF_STATE_SCHED))
+				veth_napi_schedule(rq);
+		}
+	}
+	rcu_read_unlock();
+
+	netdev_err(dev,
+		   "veth backpressure stalled(n:%ld) TXQ(%u) masked:%d state:%#lx xoff:%#lx\n",
+		   atomic_long_read(&txq->trans_timeout), txqueue,
+		   masked, napi_state, xoff);
+
+	netif_tx_wake_queue(txq);
+}
+
 static int veth_open(struct net_device *dev)
 {
 	struct veth_priv *priv = netdev_priv(dev);
@@ -1818,6 +1853,7 @@ static const struct net_device_ops veth_netdev_ops = {
 	.ndo_bpf		= veth_xdp,
 	.ndo_xdp_xmit		= veth_ndo_xdp_xmit,
 	.ndo_get_peer_dev	= veth_peer_dev,
+	.ndo_tx_timeout		= veth_tx_timeout,
 };
 
 static const struct xdp_metadata_ops veth_xdp_metadata_ops = {
-- 
2.43.0

