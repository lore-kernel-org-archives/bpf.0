Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797548257;
	b=YOlutCPUWGeoeAT1sMP1pt0LDeAN3Q5rZzau1Kr+8OiGTTVJTUzHWx1EImYxNxwKpSLw
	 3AN1IwrbArs2tZT9vcUX8EWY/DF89qaICXhVt/0Ypsnqv6IElRMAEs5a9CdYIyy2hRRx8
	 Xxp12PfpSjHK9JjWliHuhP28uWJPirVs/e1Xfx9Q0cmnzpTPS7UQ9HOVOsyFNeDhDxEhh
	 qPNuTdL2NedZPyBw9FSro6O8s0q9bf2Gh+r0jUxhoTfLaeD+CWM7yV4DWcdlK8ClGYB0x
	 n3ASQlooDLHPL2La21Z0h8bbXPS7DlaVs5nbcx0qMIWVw2+y9O+UUUw6yfkAhHxuA+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797548257;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=7ZFnWA+dwNzpELVH82/mq20INTuiWYOn1n5CKdZE4zU=;
	b=QIWTUpTit77aVzRkSp9AXT4Or4n6o2FaKXPBjF8bTVjkk/yiHjSggg1ZhckR9lEIvMn5
	 bww57EnPobDzJjuIQqo8kF7/W/OkuIWrJoz6blwINvU2bTp9TO1kUQa/SXyDZ4DmIHC34
	 7D+XnXhaYytfmNTUj7FMDpPT4B78Qe4uITKjdycSQyCNlrw2UcCPJrIdjtl+DM+jICutm
	 hWQdY+NCCNfu6XAcJWcL6707od6sK0yJzpfgtHC40JNnqSI0VTE7d0UZxLtMJSa6Cy825
	 XAm3fCIzh4RhFzqzJZgrV918J1QMw5PTH10M0SI7gYj2fZlrU7hWZZfwvOfkGthvV2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H7YPv+4B;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72F32606A31D;
	Thu, 17 Dec 2026 22:57:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H7YPv+4B
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A58241F000DA;
	Thu, 17 Dec 2026 22:57:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797548257;
	bh=7ZFnWA+dwNzpELVH82/mq20INTuiWYOn1n5CKdZE4zU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=H7YPv+4BRPBVkFDoDiem9LGSS8fWEdMAVGLt+JAayOmca423ozhXBLe9skLFl6TMY
	 mlFOvgoPRgaUGxDz9yHaztyu4qKq2zSVToce6HJV8FPt1R7IHysAmmPQmez9orM2LL
	 9dFMAjHKAqTt1S2sjRk8a7tMJ0xKomsZH9Zn7xWetPgw7TK9JUzG6mPzlZoysiOclN
	 BdjnZ6DIBWV57zjpj5sKlghTQpn1yX96PGaJLGmkaMmD0f9tjNt2cEZICMsVOLOZ3i
	 H7UvSuThtXj0Ba1tcjq4RNJPowfR9OC/KWjhoKqSvM+OiJn6aeVP76035H6/VgxVeB
	 IQWkzgeZvRc0Q==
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
	linux-net-drivers@amd.com
Subject: [PATCH net-next 3/3] veth: enable dev_watchdog and recover stalled peer NAPI
Date: Thu, 17 Dec 2026 23:57:12 +0100
Message-ID: <20261217225712.4006907-4-hawk@kernel.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261217225712.4006907-1-hawk@kernel.org>
References: <20261217225712.4006907-1-hawk@kernel.org>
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
in net by "veth: order rx_notify_masked store before
__napi_schedule()". The peer rq has rx_notify_masked set while NAPI is
idle, so __veth_xdp_flush() never schedules NAPI and nothing drains the
ring.

Add ndo_tx_timeout, which enables dev_watchdog with its default
timeout of 5 seconds. On timeout, if the peer NAPI is not scheduled,
clear rx_notify_masked on the peer rq and call __veth_xdp_flush() to
schedule NAPI. Then wake the TXQ. A TXQ wake alone does not help,
because veth_xmit() hits the full ring and stops the TXQ again. If the
peer NAPI is already scheduled, rx_notify_masked is correct, and the
handler only wakes the TXQ.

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

Signed-off-by: Jesper Dangaard Brouer <hawk@kernel.org>
---
 drivers/net/veth.c | 38 ++++++++++++++++++++++++++++++++++++++
 1 file changed, 38 insertions(+)

diff --git a/drivers/net/veth.c b/drivers/net/veth.c
index ecbfe6ca8f59..bb9fbca4eca1 100644
--- a/drivers/net/veth.c
+++ b/drivers/net/veth.c
@@ -1472,6 +1472,43 @@ static int veth_set_channels(struct net_device *dev,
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
+			if (!(napi_state & NAPIF_STATE_SCHED)) {
+				WRITE_ONCE(rq->rx_notify_masked, false);
+				__veth_xdp_flush(rq);
+			}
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
@@ -1810,6 +1847,7 @@ static const struct net_device_ops veth_netdev_ops = {
 	.ndo_bpf		= veth_xdp,
 	.ndo_xdp_xmit		= veth_ndo_xdp_xmit,
 	.ndo_get_peer_dev	= veth_peer_dev,
+	.ndo_tx_timeout		= veth_tx_timeout,
 };
 
 static const struct xdp_metadata_ops veth_xdp_metadata_ops = {
-- 
2.43.0

