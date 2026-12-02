Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.10.208.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796171011;
	b=udlRO3eYGJkLj9gblYWD/RO3DbRza8lRFXTsJGCBlKANCkn4+lSobdt59+2uvDcWkLdb
	 WuyfJ2W4yqjGBt9ezyXztztatqmaZuwlt5ihYIVZxE9P33T32hPOivPaiofNv9y9LK5ca
	 DUNj41hU2rD6KDVxGahNUCycDSUWfUFqaF5JnzcR0+rNJvnKxxkOwWA8nyudciLql7F/c
	 dW/Mddi9x03w8TP+PD3lviMd+XB9DRUZFKzO2waQG23I5ftlxZdiA/BRjRjECyWMqi+RW
	 zOEfba5cJJl+2dES6Xpw4cxcZGwq3YfpYSW9HgXB5cRrtQ81DJ2KLNT6jPs9pnDCBwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796171011;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Rspamd-Queue-Id;
	bh=mIw5D5Q9Igkk8ILht5E3gmo2MX4ZQAvgicn+9nh7AUo=;
	b=x0K4lH6tdM+6rkRVBEw72yrsjWSCaAo/Q+9CwtjQCumnKs7eYWyz0uKI6lAuFcoO+NEx
	 pM5HfQFbhIaXuv5oQ2OOu+wkcgWPtbiUd9MbYF74Pl5WBd2xPzwNu4RBFBCYhgZt+a4zX
	 Q27rJ01mlf9q+BIVpxId7vkZtzJWjtA+FSh6je3WlQs6B1ft/FSCJ7UDpYc5nK1F6tOAL
	 ZPj3NGfoqfr/lm7gF2ieEr33Pv/G1kYV7flcnskn6ebvGju6/7QntI+tM6GgFTLwdOfHT
	 Gc2WdlYDYgmupvOopUD9U1Tbn06uhK8vPRwrbKUqGalvy8biI0SbnCL+c0X71AQ5VwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mandelbit.com;
	spf=pass smtp.mailfrom=mandelbit.com;
	dkim=pass header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=G3Pi3cZQ;
	arc=none smtp.remote-ip=195.10.208.47
Received: from mout-b-107.mailbox.org (mout-b-107.mailbox.org [195.10.208.47])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67D56606A327;
	Wed,  2 Dec 2026 00:23:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 67D56606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mandelbit.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mandelbit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=G3Pi3cZQ
Received: from smtp1.mailbox.org (smtp1.mailbox.org [IPv6:2001:67c:2050:b231:465::1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-b-107.mailbox.org (Postfix) with ESMTPS id 4jfJQ148Xgz3wd0;
	Wed, 02 Dec 2026 01:23:21 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mandelbit.com;
	s=MBO0001; t=1796171001;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=mIw5D5Q9Igkk8ILht5E3gmo2MX4ZQAvgicn+9nh7AUo=;
	b=G3Pi3cZQoCpKysQ3ZLkGXzdaMyl0807hsrLTp8o1qYwyGK8gy8C7lg5niRkhTI+eAXSpTp
	qgk2JQAS0u4/8twIgxU9Qg/1NhqpIV3Yp7VzAEQ3CDmL5nrXqF44SWmsGQkvpUimso7vR1
	/bG0GMaGGlTlZf44MCZFhFSDeG2xUBBvUXENno9I2SaG1Ie059TQqlORO6MnpN0lU74AT2
	s5Xv5QRPpd8sJR6vYgp911Mcf8RB8WsvfcPbvBhz00yTdnrkUvwruf5HcqSHxFMrksg1Qs
	9T2uQVr9xSSRC49SMyEjyKb2jJT66GYYQeI3nsqqzOccheo4wL95oQI0xiBn4Q==
Authentication-Results: outgoing_mbo_mout;
	dkim=none;
	spf=pass (outgoing_mbo_mout: domain of antonio@mandelbit.com designates 2001:67c:2050:b231:465::1 as permitted sender) smtp.mailfrom=antonio@mandelbit.com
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
Subject: [PATCH net v7 1/7] igb: don't wait for RTNL when runtime suspending
Date: Wed,  2 Dec 2026 01:23:09 +0100
Message-ID: <20261202002317.3140591-2-antonio@mandelbit.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261202002317.3140591-1-antonio@mandelbit.com>
References: <20261202002317.3140591-1-antonio@mandelbit.com>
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
X-Rspamd-Queue-Id: 4jfJQ148Xgz3wd0

The PM core marks the device as suspending before calling
igb_runtime_suspend(), which takes RTNL. An RTNL holder that resumes the
device meanwhile, e.g. ethtool, igb_open() or igb_close(), waits for the
suspend to end, and the suspend waits for RTNL: both hang, with RTNL
taken.

The suspend still needs RTNL, as it closes the interface and frees the
queues. When runtime suspending, only try to take it, and return -EBUSY
if it's taken, which keeps the device active. Retry from a work item:
resuming and releasing the device schedules a new suspend if the link
is still down.

Fixes: 9474933caf21 ("igb: close/suspend race in netif_device_detach")
Cc: stable@vger.kernel.org
Signed-off-by: Antonio Quartulli <antonio@mandelbit.com>
---
v7: no changes
v6: new patch (Sashiko)

 drivers/net/ethernet/intel/igb/igb.h      |  1 +
 drivers/net/ethernet/intel/igb/igb_main.c | 28 ++++++++++++++++++++++-
 2 files changed, 28 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/intel/igb/igb.h b/drivers/net/ethernet/intel/igb/igb.h
index 8c9b020..4250b4d 100644
--- a/drivers/net/ethernet/intel/igb/igb.h
+++ b/drivers/net/ethernet/intel/igb/igb.h
@@ -586,6 +586,7 @@ struct igb_adapter {
 
 	struct work_struct reset_task;
 	struct work_struct watchdog_task;
+	struct work_struct rpm_retry_task;
 	bool fc_autoneg;
 	u8  tx_timeout_factor;
 	struct timer_list blink_timer;
diff --git a/drivers/net/ethernet/intel/igb/igb_main.c b/drivers/net/ethernet/intel/igb/igb_main.c
index d4a897a..fffcb31 100644
--- a/drivers/net/ethernet/intel/igb/igb_main.c
+++ b/drivers/net/ethernet/intel/igb/igb_main.c
@@ -119,6 +119,7 @@ static void igb_set_rx_mode(struct net_device *);
 static void igb_update_phy_info(struct timer_list *);
 static void igb_watchdog(struct timer_list *);
 static void igb_watchdog_task(struct work_struct *);
+static void igb_rpm_retry_task(struct work_struct *);
 static netdev_tx_t igb_xmit_frame(struct sk_buff *skb, struct net_device *);
 static void igb_get_stats64(struct net_device *dev,
 			    struct rtnl_link_stats64 *stats);
@@ -3426,6 +3427,7 @@ static int igb_probe(struct pci_dev *pdev, const struct pci_device_id *ent)
 
 	INIT_WORK(&adapter->reset_task, igb_reset_task);
 	INIT_WORK(&adapter->watchdog_task, igb_watchdog_task);
+	INIT_WORK(&adapter->rpm_retry_task, igb_rpm_retry_task);
 
 	/* Initialize link properties that are user-changeable */
 	adapter->fc_autoneg = true;
@@ -3889,6 +3891,7 @@ static void igb_remove(struct pci_dev *pdev)
 
 	cancel_work_sync(&adapter->reset_task);
 	cancel_work_sync(&adapter->watchdog_task);
+	cancel_work_sync(&adapter->rpm_retry_task);
 
 #ifdef CONFIG_IGB_DCA
 	if (adapter->flags & IGB_FLAG_DCA_ENABLED) {
@@ -9501,7 +9504,18 @@ static int __igb_shutdown(struct pci_dev *pdev, bool *enable_wake,
 	u32 wufc = runtime ? E1000_WUFC_LNKC : adapter->wol;
 	bool wake;
 
-	rtnl_lock();
+	/* The PM core marks the device as suspending before a runtime
+	 * suspend, and an RTNL holder resuming it meanwhile (e.g. ethtool)
+	 * waits for the suspend to end: waiting for RTNL here would deadlock.
+	 * Only try to take it: -EBUSY keeps the device active, and
+	 * igb_rpm_retry_task() schedules a new suspend.
+	 */
+	if (!runtime) {
+		rtnl_lock();
+	} else if (!rtnl_trylock()) {
+		schedule_work(&adapter->rpm_retry_task);
+		return -EBUSY;
+	}
 	netif_device_detach(netdev);
 
 	if (netif_running(netdev))
@@ -9666,6 +9680,18 @@ static int igb_runtime_idle(struct device *dev)
 	return -EBUSY;
 }
 
+/* Resuming and releasing the device runs igb_runtime_idle(), which schedules
+ * a new suspend if the link is still down
+ */
+static void igb_rpm_retry_task(struct work_struct *work)
+{
+	struct igb_adapter *adapter = container_of(work, struct igb_adapter,
+						   rpm_retry_task);
+
+	pm_runtime_get_sync(&adapter->pdev->dev);
+	pm_runtime_put(&adapter->pdev->dev);
+}
+
 static int igb_runtime_suspend(struct device *dev)
 {
 	return __igb_shutdown(to_pci_dev(dev), NULL, 1);
-- 
2.56.1

