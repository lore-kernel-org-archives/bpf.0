Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.10.208.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797416649;
	b=xhk8B+xjvKP2wY9LGGba7tO+2DNz1Dhmfs8CBiLZcZQfppHNwow+yw5HjWIqO4kb+EXT
	 8IUfwquC0lE9WWhDbyundDYuTGj0qU7ZKfUVWz30LSlyw/u2qm0bVL3re081YUXvvJHRR
	 Lm1MzKJKBlWl46fYkILXP/z54z3+ZTQsSHhwTPwLpFPq7uqRbgeSefk1j4zWYTS7aaH9B
	 uG3hFVwnsjZVh6U80WaV6Dm5EkVOOrHkTWbL0Og8bzSeQN0P5wj3lRzXxhKLLQ/8XApQb
	 86fhKrBmiWJmNp5x1mW7lrpVRJnImVdYK6m8Y8c8Ia7JggTBXfN3cer9pE65VVOMlYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797416649;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Rspamd-Queue-Id;
	bh=Aoh+AT3aO70DBa7VnvQEXYGStLMTA8XlYzHGfcJa3EU=;
	b=JN8zNj0eyQ6TGXBWPDGYRcCw7yb0rKeCUHyC+MG4Z+iVxx+2iiBCbIk0LXMKU4Tu97qc
	 oSIq3jOIaosFoewY1HjQTU4H2914O1mFwE+y8hje45rNu8VyKfltoGpUHxfkcglfkpgRE
	 K4OjxTUvxuKBcWOS7FF//reCwPLiWTEn9luT/xm7E2sV3z8jA4S45ATLFcgzKxuiB1cXc
	 zsEpE4JJVUfTFxo2qikijF1Q4+5VwXrBNuWxS6bjzGKXC4iv87012eFNMDPUBSvAoBB3K
	 mz/5D78vV5M32eQHRX3nLa2yHGE9Y1vdpDnTnwBnyFSSkZ9/2DK/K7kF7IaxZAWXAqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mandelbit.com;
	spf=pass smtp.mailfrom=mandelbit.com;
	dkim=pass header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=FzgT0uzc;
	arc=none smtp.remote-ip=195.10.208.51
Received: from mout-b-206.mailbox.org (mout-b-206.mailbox.org [195.10.208.51])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BF85606E949;
	Wed, 16 Dec 2026 10:24:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8BF85606E949
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mandelbit.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mandelbit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=FzgT0uzc
Received: from smtp2.mailbox.org (smtp2.mailbox.org [IPv6:2001:67c:2050:b231:465::2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-b-206.mailbox.org (Postfix) with ESMTPS id 4jq94V2J5wzjw;
	Wed, 16 Dec 2026 11:23:54 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mandelbit.com;
	s=MBO0001; t=1797416634;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Aoh+AT3aO70DBa7VnvQEXYGStLMTA8XlYzHGfcJa3EU=;
	b=FzgT0uzcuuYH8vGQ4SUAg9CeP37nmgS6jMuRX4kwMJEkiCud9x1m8HVk3IdxpOyfhDKMoS
	f51TtRWTJIgCVR5vcvyPnZfuc56ePwa/V3O3LPkwEyUZzJSy/pn1s38f3OAbtR68rOE+5z
	p7z9RboLYoEWaVPm3wuk0M6p4Fidyq/Ev86wKJ68lHaJXLYfaohlRC4A/RLRzFnN15w4x5
	BtEQPdRjNREt6z4Nfmmbk77Kg/Vfynfe3NK0zIAFSTtwATNlqBlJiNKJV7/2GceaSXPnyf
	Drt9ftHbAabMzxoLPuo80iKm8gImDEpXRY6kwsfJiGzu2KRX1Cmw6rvbnnI32w==
Authentication-Results: outgoing_mbo_mout;
	dkim=none;
	spf=pass (outgoing_mbo_mout: domain of antonio@mandelbit.com designates 2001:67c:2050:b231:465::2 as permitted sender) smtp.mailfrom=antonio@mandelbit.com
From: Antonio Quartulli <antonio@mandelbit.com>
To: intel-wired-lan@lists.osuosl.org
Cc: Antonio Quartulli <antonio@mandelbit.com>,
	Tony Nguyen <anthony.l.nguyen@intel.com>,
	Przemek Kitszel <przemyslaw.kitszel@intel.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Janis Edvarts Lacis <janislacis06@gmail.com>,
	Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Jesper Dangaard Brouer <hawk@kernel.org>,
	John Fastabend <john.fastabend@gmail.com>,
	Stanislav Fomichev <sdf@fomichev.me>,
	Sriram Yagnaraman <sriram.yagnaraman@ericsson.com>,
	Kurt Kanzenbach <kurt@linutronix.de>,
	Maciej Fijalkowski <maciej.fijalkowski@intel.com>,
	Heiner Kallweit <hkallweit1@gmail.com>,
	Joe Damato <joe@dama.to>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Sven Auhagen <sven.auhagen@voleatech.de>,
	netdev@vger.kernel.org,
	linux-pm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	bpf@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH net v9 2/6] igb: resume the device before changing XDP or XSK settings
Date: Wed, 16 Dec 2026 11:23:40 +0100
Message-ID: <20261216102346.2580138-3-antonio@mandelbit.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216102346.2580138-1-antonio@mandelbit.com>
References: <20261216102346.2580138-1-antonio@mandelbit.com>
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
X-Rspamd-Queue-Id: 4jq94V2J5wzjw

igb_xdp() can run while the device is runtime suspended or resuming,
and __igb_resume() rebuilds the queue counts and the rings without
RTNL. igb_xdp_setup() and igb_xsk_pool_setup() can then see no rings,
or a queue count whose rings don't exist yet (NULL dereference), or a
NAPI that isn't enabled yet (napi_disable() never returns). Changing the
XDP program of a runtime suspended device also opened it twice, leaking
its rings and leaving IRQs requested for freed q_vectors.

Resume the device for the duration of igb_xdp(), as ethtool does. A
runtime resume can't take RTNL, and one that failed can be retried
without it while igb_xdp() runs, so serialize igb_xdp() with the ring
rebuild of a runtime resume through a new mutex, rpm_lock, taken after
RTNL. A system resume now takes RTNL before rebuilding the rings. This
needs "igb: don't wait for RTNL when runtime suspending", so that a
runtime suspend doesn't wait for RTNL.

If resuming fails, the rings don't exist, or have no resources and their
NAPIs were never enabled: don't touch them when disabling an XSK pool,
and refuse to enable one. igb_close() doesn't close the device then, as
it's detached: only update the software state when changing the XDP
program.

Rings that a resume allocated while the interface is down aren't
configured yet, so they don't know their Rx buffer size, and removing a
program, or adding one with an MTU that needs 3K buffers, failed. Check
the frame size only when adding or replacing a program, and for any ring
without resources against the largest buffer it can get, also when
changing the MTU.

PCI error recovery, which also detaches the device, isn't changed.

Tested with the 82576 emulated by QEMU by closing a zero-copy AF_XDP
socket and attaching an XDP program while the device is runtime
suspended; the latter no longer warns in __netif_napi_del_locked()
because of the double open. Also, with a test hook making the open fail
on resume, by closing a socket and changing the XDP program after a
failed resume, and by removing and adding a program that needs 3K
buffers while the interface is down and runtime suspended. The races
themselves weren't reproduced.

Fixes: 9cbc948b5a20 ("igb: add XDP support")
Fixes: 80f6ccf9f116 ("igb: Introduce XSK data structures and helpers")
Cc: stable@vger.kernel.org
Signed-off-by: Antonio Quartulli <antonio@mandelbit.com>
---
v9: moved before the XSK ring patch, so that a backport doesn't need it
(Sashiko); a new mutex, rpm_lock, serializes igb_xdp() with the ring
rebuild of a runtime resume, as a failed resume can be retried without
RTNL meanwhile (Sashiko); a system resume takes RTNL before rebuilding
the rings; the message describes what the double open did (Sashiko);
this patch needs patch 1
v8: only update the software state after a failed resume (rings
without resources), and leave PCI error recovery as it was, as v7
replaced its double open with an out-of-bounds write (Sashiko); check
rings without resources against the largest buffer they can get, also
when changing the MTU, as v7 refused an MTU that needs 3K buffers
(Sashiko); fix a comment in igb_xdp() (Sashiko)
v7: igb_xdp_setup(): only update the software state on a detached device
(failed resume, PCI error recovery), and only check the Rx buffer size
when adding or replacing a program (Sashiko)
v6: handle a failed resume: skip rings without resources, refuse to
enable a pool or add an XDP program, and only update the software state
when removing or replacing one (Sashiko); dropped Janis's Reviewed-by
v5: new patch (Sashiko)

 drivers/net/ethernet/intel/igb/igb.h      |  6 ++
 drivers/net/ethernet/intel/igb/igb_main.c | 86 +++++++++++++++++++----
 drivers/net/ethernet/intel/igb/igb_xsk.c  | 14 +++-
 3 files changed, 91 insertions(+), 15 deletions(-)

diff --git a/drivers/net/ethernet/intel/igb/igb.h b/drivers/net/ethernet/intel/igb/igb.h
index 55c542f..edba496 100644
--- a/drivers/net/ethernet/intel/igb/igb.h
+++ b/drivers/net/ethernet/intel/igb/igb.h
@@ -678,6 +678,12 @@ struct igb_adapter {
 	spinlock_t vfs_lock;
 
 	struct work_struct rpm_retry_task;
+
+	/* Held by a runtime resume, which can't take RTNL, while it rebuilds
+	 * the rings, and by the RTNL holders that use them while the device
+	 * may be resuming. Lock order: RTNL, then rpm_lock.
+	 */
+	struct mutex rpm_lock;
 };
 
 /* flags controlling PTP/1588 function */
diff --git a/drivers/net/ethernet/intel/igb/igb_main.c b/drivers/net/ethernet/intel/igb/igb_main.c
index 40affe4..2398ddd 100644
--- a/drivers/net/ethernet/intel/igb/igb_main.c
+++ b/drivers/net/ethernet/intel/igb/igb_main.c
@@ -2887,6 +2887,16 @@ static int igb_setup_tc(struct net_device *dev, enum tc_setup_type type,
 	}
 }
 
+/* The largest Rx buffer that igb_set_rx_buffer_len() can choose */
+static unsigned int igb_rx_max_bufsz(struct igb_adapter *adapter)
+{
+#if (PAGE_SIZE < 8192)
+	if (!(adapter->flags & IGB_FLAG_RX_LEGACY))
+		return IGB_RXBUFFER_3072;
+#endif
+	return IGB_RXBUFFER_2048;
+}
+
 static int igb_xdp_setup(struct net_device *dev, struct netdev_bpf *bpf)
 {
 	int i, frame_size = dev->mtu + IGB_ETH_PKT_HDR_PAD;
@@ -2895,15 +2905,32 @@ static int igb_xdp_setup(struct net_device *dev, struct netdev_bpf *bpf)
 	bool running = netif_running(dev);
 	bool need_reset;
 
-	/* verify igb ring attributes are sufficient for XDP */
-	for (i = 0; i < adapter->num_rx_queues; i++) {
+	ASSERT_RTNL();
+	lockdep_assert_held(&adapter->rpm_lock);
+
+	/* After a failed resume the device is detached and its rings have no
+	 * resources, and igb_close() wouldn't close it: only update the
+	 * software state
+	 */
+	if (running && !netif_device_present(dev) &&
+	    (!adapter->num_rx_queues || !adapter->rx_ring[0]->desc))
+		running = false;
+
+	/* verify igb ring attributes are sufficient for XDP when adding or
+	 * replacing a program. Rings without resources, e.g. allocated by a
+	 * resume while the device is down, aren't configured yet: they get
+	 * large buffers if needed then.
+	 */
+	for (i = 0; prog && i < adapter->num_rx_queues; i++) {
 		struct igb_ring *ring = adapter->rx_ring[i];
+		unsigned int bufsz = ring->desc ? igb_rx_bufsz(ring) :
+						  igb_rx_max_bufsz(adapter);
 
-		if (frame_size > igb_rx_bufsz(ring)) {
+		if (frame_size > bufsz) {
 			NL_SET_ERR_MSG_MOD(bpf->extack,
 					   "The RX buffer size is too small for the frame size");
 			netdev_warn(dev, "XDP RX buffer size %d is too small for the frame size %d\n",
-				    igb_rx_bufsz(ring), frame_size);
+				    bufsz, frame_size);
 			return -EINVAL;
 		}
 	}
@@ -2942,16 +2969,32 @@ static int igb_xdp_setup(struct net_device *dev, struct netdev_bpf *bpf)
 static int igb_xdp(struct net_device *dev, struct netdev_bpf *xdp)
 {
 	struct igb_adapter *adapter = netdev_priv(dev);
+	int err;
+
+	/* The rings only exist while the device is resumed, and a runtime
+	 * resume rebuilds them holding rpm_lock. If resuming fails, the device
+	 * stays detached, with rings that have no resources: igb_xdp_setup()
+	 * and igb_xsk_pool_setup() check for that.
+	 */
+	pm_runtime_get_sync(&adapter->pdev->dev);
+	mutex_lock(&adapter->rpm_lock);
 
 	switch (xdp->command) {
 	case XDP_SETUP_PROG:
-		return igb_xdp_setup(dev, xdp);
+		err = igb_xdp_setup(dev, xdp);
+		break;
 	case XDP_SETUP_XSK_POOL:
-		return igb_xsk_pool_setup(adapter, xdp->xsk.pool,
-					  xdp->xsk.queue_id);
+		err = igb_xsk_pool_setup(adapter, xdp->xsk.pool,
+					 xdp->xsk.queue_id);
+		break;
 	default:
-		return -EINVAL;
+		err = -EINVAL;
 	}
+
+	mutex_unlock(&adapter->rpm_lock);
+	pm_runtime_put(&adapter->pdev->dev);
+
+	return err;
 }
 
 int igb_xdp_xmit_back(struct igb_adapter *adapter, struct xdp_buff *xdp)
@@ -3428,6 +3471,7 @@ static int igb_probe(struct pci_dev *pdev, const struct pci_device_id *ent)
 	INIT_WORK(&adapter->reset_task, igb_reset_task);
 	INIT_WORK(&adapter->watchdog_task, igb_watchdog_task);
 	INIT_WORK(&adapter->rpm_retry_task, igb_rpm_retry_task);
+	mutex_init(&adapter->rpm_lock);
 
 	/* Initialize link properties that are user-changeable */
 	adapter->fc_autoneg = true;
@@ -6715,8 +6759,10 @@ static int igb_change_mtu(struct net_device *netdev, int new_mtu)
 
 		for (i = 0; i < adapter->num_rx_queues; i++) {
 			struct igb_ring *ring = adapter->rx_ring[i];
+			unsigned int bufsz = ring->desc ? igb_rx_bufsz(ring) :
+							  igb_rx_max_bufsz(adapter);
 
-			if (max_frame > igb_rx_bufsz(ring)) {
+			if (max_frame > bufsz) {
 				netdev_warn(adapter->netdev,
 					    "Requested MTU size is not supported with XDP. Max frame size is %d\n",
 					    max_frame);
@@ -9633,9 +9679,19 @@ static int __igb_resume(struct device *dev, bool rpm)
 	pci_enable_wake(pdev, PCI_D3hot, 0);
 	pci_enable_wake(pdev, PCI_D3cold, 0);
 
+	/* Don't let RTNL holders that use the rings (e.g. XDP and XSK changes)
+	 * see them being rebuilt. A runtime resume can't take RTNL, as RTNL
+	 * holders resume the device synchronously: it takes rpm_lock instead.
+	 */
+	if (rpm)
+		mutex_lock(&adapter->rpm_lock);
+	else
+		rtnl_lock();
+
 	if (igb_init_interrupt_scheme(adapter, true)) {
 		dev_err(&pdev->dev, "Unable to allocate memory for queues\n");
-		return -ENOMEM;
+		err = -ENOMEM;
+		goto unlock;
 	}
 
 	igb_reset(adapter);
@@ -9651,14 +9707,16 @@ static int __igb_resume(struct device *dev, bool rpm)
 
 	wr32(E1000_WUS, ~0);
 
-	if (!rpm)
-		rtnl_lock();
-	if (!err && netif_running(netdev))
+	if (netif_running(netdev))
 		err = __igb_open(netdev, true);
 
 	if (!err)
 		netif_device_attach(netdev);
-	if (!rpm)
+
+unlock:
+	if (rpm)
+		mutex_unlock(&adapter->rpm_lock);
+	else
 		rtnl_unlock();
 
 	return err;
diff --git a/drivers/net/ethernet/intel/igb/igb_xsk.c b/drivers/net/ethernet/intel/igb/igb_xsk.c
index ce4a7b5..39c0858 100644
--- a/drivers/net/ethernet/intel/igb/igb_xsk.c
+++ b/drivers/net/ethernet/intel/igb/igb_xsk.c
@@ -110,6 +110,10 @@ static int igb_xsk_pool_enable(struct igb_adapter *adapter,
 	    qid >= netdev->real_num_tx_queues)
 		return -EINVAL;
 
+	/* After a failed resume the rings have no resources */
+	if (netif_running(netdev) && !adapter->rx_ring[qid]->desc)
+		return -ENODEV;
+
 	err = xsk_pool_dma_map(pool, &adapter->pdev->dev, IGB_RX_DMA_ATTR);
 	if (err)
 		return err;
@@ -148,7 +152,12 @@ static int igb_xsk_pool_disable(struct igb_adapter *adapter, u16 qid)
 		return -EINVAL;
 
 	rx_ring = adapter->rx_ring[qid];
-	if_running = netif_running(adapter->netdev) && igb_xdp_is_enabled(adapter);
+	/* After a failed resume the rings don't exist, or have no resources:
+	 * skip them
+	 */
+	if_running = netif_running(adapter->netdev) &&
+		     igb_xdp_is_enabled(adapter) &&
+		     qid < adapter->num_rx_queues && rx_ring->desc;
 	if (if_running)
 		igb_txrx_ring_disable(adapter, qid);
 
@@ -169,6 +178,9 @@ int igb_xsk_pool_setup(struct igb_adapter *adapter,
 		       struct xsk_buff_pool *pool,
 		       u16 qid)
 {
+	ASSERT_RTNL();
+	lockdep_assert_held(&adapter->rpm_lock);
+
 	return pool ? igb_xsk_pool_enable(adapter, pool, qid) :
 		igb_xsk_pool_disable(adapter, qid);
 }
-- 
2.56.1

