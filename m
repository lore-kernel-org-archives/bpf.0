Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.10.208.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797416643;
	b=slwCoSi9l6sMYsnHaxXUA7QtNtIzlRDAJT6/kxk0Y7if/x02Gs561MwTWhOG3lYvMXeM
	 ALXIG6a8fiSCbKc0dgrR6LTbnl1KkY0EPrgeJsSwrb8Td5fsTiKgglmqhEjCMTACFmiGJ
	 NsdV3ubAGuYzG45/PfWVHbwG2M0mJfbi5CnUPM3YsJ7nQA5XY09mjZXzNnJFPcgFg6RIP
	 x2ari5g2QG/wiXC5+zogj9xhYNDzAG41LwVkOKpMfV7vG5v9sK4yRIpfs9iahGkXTKTHr
	 mnAHcQNpql8yze2Oapcd06fUw910n1AlZEDMUZmGXT5YzrtjMF2pHU3BFCiL0w5OQUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797416643;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Rspamd-Queue-Id;
	bh=ggnNqYoe5MnMVhFZw1K56xXzp03GPLdMxapgU2uktIA=;
	b=WZnREDWgg6/y5tiZSZgDRdi+STnMD/5P1ognp+zo7pEbAG686jycJhy5ucRUvvHCypNm
	 v45d3b92pR3Xg8nlsB2WECqwthALwisrKDtG2JfS81NxurNI8Pxtg0RfM5NNxgRv/Cf+8
	 V14q3cGxFXIEMRP0DkDWmMPSO37z/SpRABAVdU8WbL6CDCJAkUXkFhOOVaIDwCYiHotbE
	 V3S3LkKMLnyNLJHQO2wzAfp0R4VgGE2/xNv26x75qFgKb+zwpwcvGkE1Ot1Ej0chdnciY
	 fpUqSYHYOJDd5M/h/KH09CTcYbfY8bOcoRjbFAtUSB/n1TaxsA9eV0q5rNwnwT7CcZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mandelbit.com;
	spf=pass smtp.mailfrom=mandelbit.com;
	dkim=pass header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=qzoORFax;
	arc=none smtp.remote-ip=195.10.208.47
Received: from mout-b-107.mailbox.org (mout-b-107.mailbox.org [195.10.208.47])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE0CA606CB2B;
	Wed, 16 Dec 2026 10:24:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EE0CA606CB2B
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mandelbit.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mandelbit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=qzoORFax
Received: from smtp2.mailbox.org (smtp2.mailbox.org [IPv6:2001:67c:2050:b231:465::2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-b-107.mailbox.org (Postfix) with ESMTPS id 4jq94Z1Jbxz3wZ5;
	Wed, 16 Dec 2026 11:23:58 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mandelbit.com;
	s=MBO0001; t=1797416638;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=ggnNqYoe5MnMVhFZw1K56xXzp03GPLdMxapgU2uktIA=;
	b=qzoORFaxgD86au4Q2PUrd6SRga2LhtcL4zvvwf/bR9XvgGbVxcSKDtHO9sX71CxkLjtLAj
	wSw+X762jhBNNKGZlL/bowW/xczpGGyBold8ZYAy2jb7Q6sDAgIMpf3oPHy0BbJ/rNvyo3
	sMxF94C9xIDJKDCWnwpQeDL/NGV7TdbUjDo66ghJYEgRpAUvi9bpbAzhIzHvLk6fzJ3UPe
	X1ya9TS5SXtNNK8mPQPh+WoOiXRsAvR5ci5hY2+TPnMk+D3j/vYi91SXasZh2BZSQH7tV5
	KyiZgvwYm0gIhGuYSTUFBv5pPmJs1cTsKjJxTKP018PUp4vl3mGD3G7kdr3NHg==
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
Subject: [PATCH net v9 4/6] igb: fix RTNL assertions when resuming from runtime suspend
Date: Wed, 16 Dec 2026 11:23:42 +0100
Message-ID: <20261216102346.2580138-5-antonio@mandelbit.com>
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
X-Rspamd-Queue-Id: 4jq94Z1Jbxz3wZ5

Since commit ac8c58f5b535 ("igb: fix deadlock caused by taking RTNL in
RPM resume path") __igb_resume() doesn't take RTNL for runtime resume,
but __igb_open() still calls netif_set_real_num_{tx,rx}_queues() and,
since commit b75a1dea500f ("igb: Link queues to NAPI instances"),
netif_queue_set_napi(), which require it, as does igb_write_rss_key()
since commit dfaf57ef99cf ("igb: prepare for RSS key get/set support").
An asynchronous runtime resume (e.g. after the link comes back) then
triggers "RTNL: assertion failed".

Only set the real queue counts and link the queues to the NAPIs in
__igb_open() when RTNL is held (open and system sleep resume), and do it
from a work item taking RTNL on runtime resume. The links can't be kept
across a suspend, because __igb_shutdown() frees the q_vectors. The work
item resumes the device first, so that it doesn't run in the middle of
a later suspend or resume, and checks for q_vectors rather than
__IGB_DOWN, which PCI error recovery can set meanwhile, as nothing would
retry the update then.

Until it runs, after a fallback to fewer queues on resume (MSI-X to
MSI), the stack can use queues the device doesn't have: drop those
packets in igb_xmit_frame() instead of mapping several stack queues,
each with its own xmit lock, onto the same ring. The stack can't be kept
off those queues instead, as __igb_open() and netif_device_attach()
start all of them and changing the count needs RTNL.

The RSS key only changes in igb_set_rxfh(), which ethtool calls with
RTNL held and the device resumed: assert RTNL there instead of in
igb_write_rss_key().

Tested with the 82576 emulated by QEMU.

Fixes: ac8c58f5b535 ("igb: fix deadlock caused by taking RTNL in RPM resume path")
Fixes: b75a1dea500f ("igb: Link queues to NAPI instances")
Fixes: dfaf57ef99cf ("igb: prepare for RSS key get/set support")
Cc: stable@vger.kernel.org
Closes: https://bugzilla.ipfire.org/show_bug.cgi?id=13562
Signed-off-by: Antonio Quartulli <antonio@mandelbit.com>
---
v9: don't assert RTNL in igb_write_rss_key() either, which is called on
runtime resume since dfaf57ef99cf (7.3) (Sashiko); the work item checks
whether resuming worked and for q_vectors rather than __IGB_DOWN, which
PCI error recovery can set meanwhile, with nothing retrying the update
(Sashiko)
v8: merged with "igb: link queues to NAPIs under RTNL after runtime
resume", so that no commit keeps one of the two assertions (Sashiko);
subject was "fix RTNL assertion ..."; the work item is at the bottom of
struct igb_adapter
v7: no changes
v6: the work item resumes the device first, so that it can't run during
a suspend or resume (Sashiko); dropped Janis's Reviewed-by, as the patch
changed
v5: no changes
v4: no changes
v3:
- set the real queue counts when RTNL is held (open and system sleep
  resume), and from a work item on runtime resume, instead of not at all
  on resume (Janis, Sashiko)
- until then, drop packets for queues the device doesn't have
- stable: netif_set_real_num_queues() needs 5.15+ and
  dev_core_stats_tx_dropped_inc() 5.18+; older backports can use the
  separate tx/rx calls and netdev->stats.tx_dropped
v2:
- keep setting the queue counts in __igb_open() after igb_request_irq(),
  only skipping them on resume (Sashiko)
- drop the reference to igc

Note: igc has the same issue: it sets the real queue counts only in
igc_open(), before requesting the IRQs, and never on resume. A fix will
follow separately once it has been tested on igc hardware (Joe offered
to test).

Notes of the merged "igb: link queues to NAPIs under RTNL after
runtime resume":
v7: no changes
v6: don't cancel the work item in __igb_shutdown() anymore: it resumes
the device first (patch 3), and a runtime suspend no longer waits for
RTNL (patch 1), so cancelling it there could deadlock (Sashiko); dropped
Janis's Reviewed-by
v5: cancel the work item before a suspend (Sashiko)
v4: no changes
v3: link the NAPIs from the work item added by the previous patch, and
in __igb_open() whenever RTNL is held (also on system sleep resume);
dropped Joe's Reviewed-by, as the patch changed
v2: no code changes; mention the tested hardware

Note: igc has the same issue: __igc_open() also links queues to NAPIs
(igc_set_queue_napi()) on the RTNL-less runtime resume path. A fix will
follow separately once it has been tested on igc hardware.

Stable: trees before 6.16 don't have igb_set_queue_napi(); their
backports drop the NAPI link hunks.

 drivers/net/ethernet/intel/igb/igb.h         |  1 +
 drivers/net/ethernet/intel/igb/igb_ethtool.c |  6 +-
 drivers/net/ethernet/intel/igb/igb_main.c    | 90 +++++++++++++++-----
 3 files changed, 74 insertions(+), 23 deletions(-)

diff --git a/drivers/net/ethernet/intel/igb/igb.h b/drivers/net/ethernet/intel/igb/igb.h
index edba496..4570324 100644
--- a/drivers/net/ethernet/intel/igb/igb.h
+++ b/drivers/net/ethernet/intel/igb/igb.h
@@ -678,6 +678,7 @@ struct igb_adapter {
 	spinlock_t vfs_lock;
 
 	struct work_struct rpm_retry_task;
+	struct work_struct rtnl_resume_task;
 
 	/* Held by a runtime resume, which can't take RTNL, while it rebuilds
 	 * the rings, and by the RTNL holders that use them while the device
diff --git a/drivers/net/ethernet/intel/igb/igb_ethtool.c b/drivers/net/ethernet/intel/igb/igb_ethtool.c
index 65014a5..44039fb 100644
--- a/drivers/net/ethernet/intel/igb/igb_ethtool.c
+++ b/drivers/net/ethernet/intel/igb/igb_ethtool.c
@@ -3031,8 +3031,9 @@ void igb_write_rss_key(struct igb_adapter *adapter)
 {
 	struct e1000_hw *hw = &adapter->hw;
 
-	ASSERT_RTNL();
-
+	/* No RTNL on runtime resume: the key only changes in igb_set_rxfh(),
+	 * which ethtool calls with RTNL held and the device resumed
+	 */
 	for (int i = 0; i < IGB_RSS_KEY_SIZE / 4; i++) {
 		u32 val = get_unaligned_le32(&adapter->rss_key[i * 4]);
 
@@ -3387,6 +3388,7 @@ static int igb_set_rxfh(struct net_device *netdev,
 	}
 
 	if (rxfh->key) {
+		ASSERT_RTNL();
 		memcpy(adapter->rss_key, rxfh->key, sizeof(adapter->rss_key));
 		igb_write_rss_key(adapter);
 	}
diff --git a/drivers/net/ethernet/intel/igb/igb_main.c b/drivers/net/ethernet/intel/igb/igb_main.c
index 2398ddd..093bbf4 100644
--- a/drivers/net/ethernet/intel/igb/igb_main.c
+++ b/drivers/net/ethernet/intel/igb/igb_main.c
@@ -110,6 +110,7 @@ static void igb_init_queue_configuration(struct igb_adapter *adapter);
 static int igb_sw_init(struct igb_adapter *);
 int igb_open(struct net_device *);
 int igb_close(struct net_device *);
+static void igb_rtnl_resume_task(struct work_struct *);
 static void igb_configure(struct igb_adapter *);
 static void igb_configure_tx(struct igb_adapter *);
 static void igb_configure_rx(struct igb_adapter *);
@@ -3471,6 +3472,7 @@ static int igb_probe(struct pci_dev *pdev, const struct pci_device_id *ent)
 	INIT_WORK(&adapter->reset_task, igb_reset_task);
 	INIT_WORK(&adapter->watchdog_task, igb_watchdog_task);
 	INIT_WORK(&adapter->rpm_retry_task, igb_rpm_retry_task);
+	INIT_WORK(&adapter->rtnl_resume_task, igb_rtnl_resume_task);
 	mutex_init(&adapter->rpm_lock);
 
 	/* Initialize link properties that are user-changeable */
@@ -3936,6 +3938,7 @@ static void igb_remove(struct pci_dev *pdev)
 	cancel_work_sync(&adapter->reset_task);
 	cancel_work_sync(&adapter->watchdog_task);
 	cancel_work_sync(&adapter->rpm_retry_task);
+	cancel_work_sync(&adapter->rtnl_resume_task);
 
 #ifdef CONFIG_IGB_DCA
 	if (adapter->flags & IGB_FLAG_DCA_ENABLED) {
@@ -4170,10 +4173,45 @@ static int igb_sw_init(struct igb_adapter *adapter)
 	return 0;
 }
 
+static void igb_link_queue_napis(struct igb_adapter *adapter)
+{
+	int i;
+
+	for (i = 0; i < adapter->num_q_vectors; i++)
+		igb_set_queue_napi(adapter, i, &adapter->q_vector[i]->napi);
+}
+
+/* Some settings need RTNL, which isn't held when resuming from runtime
+ * suspend: apply them from here instead, if the device is still up. Once
+ * it's resumed, no resume or suspend can run until pm_runtime_put(). There
+ * are no q_vectors after a failed resume, or a system suspend or shutdown
+ * that started after the runtime resume.
+ */
+static void igb_rtnl_resume_task(struct work_struct *work)
+{
+	struct igb_adapter *adapter = container_of(work, struct igb_adapter,
+						   rtnl_resume_task);
+	struct device *dev = &adapter->pdev->dev;
+
+	rtnl_lock();
+	if (pm_runtime_get_sync(dev) >= 0 && netif_running(adapter->netdev) &&
+	    adapter->num_q_vectors) {
+		if (netif_set_real_num_queues(adapter->netdev,
+					      adapter->num_tx_queues,
+					      adapter->num_rx_queues))
+			netdev_err(adapter->netdev,
+				   "error setting real queue count\n");
+		igb_link_queue_napis(adapter);
+	}
+	pm_runtime_put(dev);
+	rtnl_unlock();
+}
+
 /**
  *  __igb_open - Called when a network interface is made active
  *  @netdev: network interface device structure
  *  @resuming: indicates whether we are in a resume call
+ *  @rtnl_held: indicates whether RTNL is held
  *
  *  Returns 0 on success, negative value on failure
  *
@@ -4183,7 +4221,8 @@ static int igb_sw_init(struct igb_adapter *adapter)
  *  handler is registered with the OS, the watchdog timer is started,
  *  and the stack is notified that the interface is ready.
  **/
-static int __igb_open(struct net_device *netdev, bool resuming)
+static int __igb_open(struct net_device *netdev, bool resuming,
+		      bool rtnl_held)
 {
 	struct igb_adapter *adapter = netdev_priv(netdev);
 	struct pci_dev *pdev = adapter->pdev;
@@ -4226,16 +4265,15 @@ static int __igb_open(struct net_device *netdev, bool resuming)
 	if (err)
 		goto err_req_irq;
 
-	/* Notify the stack of the actual queue counts. */
-	err = netif_set_real_num_tx_queues(adapter->netdev,
-					   adapter->num_tx_queues);
-	if (err)
-		goto err_set_queues;
-
-	err = netif_set_real_num_rx_queues(adapter->netdev,
-					   adapter->num_rx_queues);
-	if (err)
-		goto err_set_queues;
+	/* Notify the stack of the actual queue counts. This needs RTNL: on
+	 * runtime resume igb_rtnl_resume_task() does it.
+	 */
+	if (rtnl_held) {
+		err = netif_set_real_num_queues(netdev, adapter->num_tx_queues,
+						adapter->num_rx_queues);
+		if (err)
+			goto err_set_queues;
+	}
 
 	/* From here on the code is the same as igb_up() */
 	clear_bit(__IGB_DOWN, &adapter->state);
@@ -4243,7 +4281,8 @@ static int __igb_open(struct net_device *netdev, bool resuming)
 	for (i = 0; i < adapter->num_q_vectors; i++) {
 		napi = &adapter->q_vector[i]->napi;
 		napi_enable(napi);
-		igb_set_queue_napi(adapter, i, napi);
+		if (rtnl_held)
+			igb_set_queue_napi(adapter, i, napi);
 	}
 
 	/* Clear any pending interrupts. */
@@ -4289,7 +4328,7 @@ err_setup_tx:
 
 int igb_open(struct net_device *netdev)
 {
-	return __igb_open(netdev, false);
+	return __igb_open(netdev, false, true);
 }
 
 /**
@@ -6664,12 +6703,7 @@ cleanup_tx_tstamp:
 static inline struct igb_ring *igb_tx_queue_mapping(struct igb_adapter *adapter,
 						    struct sk_buff *skb)
 {
-	unsigned int r_idx = skb->queue_mapping;
-
-	if (r_idx >= adapter->num_tx_queues)
-		r_idx = r_idx % adapter->num_tx_queues;
-
-	return adapter->tx_ring[r_idx];
+	return adapter->tx_ring[skb->queue_mapping];
 }
 
 static netdev_tx_t igb_xmit_frame(struct sk_buff *skb,
@@ -6683,6 +6717,17 @@ static netdev_tx_t igb_xmit_frame(struct sk_buff *skb,
 	if (skb_put_padto(skb, 17))
 		return NETDEV_TX_OK;
 
+	/* After a fallback to fewer queues on runtime resume, the stack can
+	 * use more queues than the device has until igb_rtnl_resume_task()
+	 * updates it: drop those packets instead of sharing a ring between
+	 * queues, which aren't serialized with each other.
+	 */
+	if (unlikely(skb->queue_mapping >= adapter->num_tx_queues)) {
+		dev_kfree_skb_any(skb);
+		dev_core_stats_tx_dropped_inc(netdev);
+		return NETDEV_TX_OK;
+	}
+
 	return igb_xmit_frame_ring(skb, igb_tx_queue_mapping(adapter, skb));
 }
 
@@ -9707,8 +9752,11 @@ static int __igb_resume(struct device *dev, bool rpm)
 
 	wr32(E1000_WUS, ~0);
 
-	if (netif_running(netdev))
-		err = __igb_open(netdev, true);
+	if (netif_running(netdev)) {
+		err = __igb_open(netdev, true, !rpm);
+		if (!err && rpm)
+			schedule_work(&adapter->rtnl_resume_task);
+	}
 
 	if (!err)
 		netif_device_attach(netdev);
-- 
2.56.1

