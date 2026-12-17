Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.10.208.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797522568;
	b=1vgEZ3W7M9TjM+5mbK7I3ij02FTHDPkTt8gj22Q2g/2rcZyjWhxw9jR8Adrhl9cIJMWw
	 gvH/Pm9SMWIQPIMCsUrtIIZ636ImGLfMAsmdjoMvbQu7anWgVXAVpnQAYhoDu+uvbE8+0
	 qMyk+WjBeTJGbDYy0ahC3mRRkGKHHh1NuNBZrFNAXXrBPyOpficZsMLogUCTtzdjkL7ST
	 Kujgu9oobMor9apt4zJIwofV3SqZz4yn5Mx3wAVgrjL2RzQeQV37tUcwLwqn/Dy/Ke0OP
	 4VAfffqypDR2hiXBzvgrG+sOriOgJmW2xJdzyHaXP0IM/Mj/JNS+ykM9iNbkU2IdC9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797522568;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Rspamd-Queue-Id;
	bh=1nwz4LbK4zngCFSaF1qCNbLC5ekP+0WdJYSRL3l+bSE=;
	b=dDOdK8F2lBMnGMXH5IwAYZyyZhuYb1BTInuEMncJje0lmVc324TCzZn5L7RfgBah8AX8
	 MMuDQ+6uhGj1P14HpVh//f5bIUXbCeymBaMUDx1mBXFb1JC3Y+a8W5s+0XlwhlItQtq9O
	 bwdsIE/bCmCH85gfF3NdtGCNDv+b7syh//Ftz5TnsX7g5FYN/BC22r0Tg2JvlvyicBxhj
	 20b8OFtLdUp0kg8F6DrGI7o/65AqX4tVjOScJ5USCMebmrhyOtnb3QdMLBhOIyPX43/zJ
	 wKEKuGU+MWKxWavohqvGntO9wPZ/AeJseKUykivZzpKWj8dLUNAF16YtDbk8U6+jj1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mandelbit.com;
	spf=pass smtp.mailfrom=mandelbit.com;
	dkim=pass header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=R5RzXf2M;
	arc=none smtp.remote-ip=195.10.208.51
Received: from mout-b-206.mailbox.org (mout-b-206.mailbox.org [195.10.208.51])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DC43606A682;
	Thu, 17 Dec 2026 15:49:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6DC43606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mandelbit.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mandelbit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=R5RzXf2M
Received: from smtp202.mailbox.org (smtp202.mailbox.org [IPv6:2001:67c:2050:b231:465::202])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-b-206.mailbox.org (Postfix) with ESMTPS id 4jqwFb0W9kzcF;
	Thu, 17 Dec 2026 16:49:23 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mandelbit.com;
	s=MBO0001; t=1797522563;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=1nwz4LbK4zngCFSaF1qCNbLC5ekP+0WdJYSRL3l+bSE=;
	b=R5RzXf2Mgfl7ihtcWVXy/Fq5VXb0xGSVMKW5pPiYp7BbW49k5ALJm/U2p1lf+USMm87e6K
	tOsjyV+dez5DNi6wPzl+TSEsSCMx/D2cg5XfXmBJwnrSwA80sCeNkbJ8nOxpcawCNgCxrS
	PgOAfXZc9U/RGCAbVm4ajFTAMQHWP/w0VNzuxAcfvtA0g3VkuYA3UaTVZaRCcWiUBCyWqv
	eQzJUrDFXS1ViMZRA2AGtPvlg545sfKfB12G5KzDOE8qJfIkphMT0clPoi0ONe9hxRBhC8
	4FE+IJVQd27mqAaXlQmjl/a0hBrU94kEIV+UVynG3XGssYYtCtiHuf9AMdkj7A==
Authentication-Results: outgoing_mbo_mout;
	dkim=none;
	spf=pass (outgoing_mbo_mout: domain of antonio@mandelbit.com designates 2001:67c:2050:b231:465::202 as permitted sender) smtp.mailfrom=antonio@mandelbit.com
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
	Jedrzej Jagielski <jedrzej.jagielski@intel.com>,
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
Subject: [PATCH net v10 4/5] igb: keep the stack's Rx queues that still have an XSK pool
Date: Thu, 17 Dec 2026 16:49:06 +0100
Message-ID: <20261217154909.2455384-5-antonio@mandelbit.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261217154909.2455384-1-antonio@mandelbit.com>
References: <20261217154909.2455384-1-antonio@mandelbit.com>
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
X-Rspamd-Queue-Id: 4jqwFb0W9kzcF

When igb lowers its queue counts by itself, after a fallback from MSI-X
to MSI on resume or when enabling VFs, xsk_get_pool_from_qid() doesn't
find the pool of a socket bound to a removed queue anymore. Disabling
it then fails ("Failed to disable zero-copy!") and the pool's DMA
mappings are never unmapped.

ethtool refuses to remove a queue that still has an XSK pool, but igb
can't refuse a VF enable or a resume fallback. Keep the real Rx queue
count up to the highest queue that still has a zero-copy XSK pool
instead, so that the pool can still be disabled, and lower it at the
next open. Copy mode pools don't need the driver to be disabled. The
Tx count follows the device: an XSK pool is always bound to both an Rx
and a Tx queue, and the lookup finds it through the Rx one.

To disable the pool of a kept queue, whose rings may not exist, it needs
"igb: resume the device before changing XDP or XSK settings" and "igb:
don't touch rings that don't exist when disabling an XSK pool", and it
builds on "igb: fix RTNL assertions when resuming from runtime suspend".

Tested with the 82576 emulated by QEMU and a zero-copy AF_XDP socket,
bound to queue 2 when enabling a VF, and to queue 1 across a runtime
resume forced to use MSI with a single queue (with a test hook): closing
it warned and leaked before, not anymore.

Fixes: 80f6ccf9f116 ("igb: Introduce XSK data structures and helpers")
Cc: stable@vger.kernel.org # 6.14+
Reported-by: Janis Edvarts Lacis <janislacis06@gmail.com>
Closes: https://lore.kernel.org/netdev/xupy6jbpnziq2qji54zjbvm7neggrwkxg3sfrhlolmrd6ysifl@zptk6ynkbu5f/
Reviewed-by: Jedrzej Jagielski <jedrzej.jagielski@intel.com>
Signed-off-by: Antonio Quartulli <antonio@mandelbit.com>
---
v10: the message also names "igb: fix RTNL assertions when resuming from
runtime suspend", which it builds on
v9: tell zero-copy pools by pool->dev, as igb_xsk_pool() does, rather
than by pool->umem->zc, and say so in a comment; the message names the
patches it needs (Sashiko)
v8: the comment in __igb_open() mentions the kept Rx queues (Sashiko)
v7: no changes
v6: only zero-copy pools keep a queue: copy mode pools don't need the
driver to be disabled (Sashiko); dropped Janis's Reviewed-by
v5: new patch (Janis)

 drivers/net/ethernet/intel/igb/igb_main.c | 35 ++++++++++++++++++-----
 1 file changed, 28 insertions(+), 7 deletions(-)

diff --git a/drivers/net/ethernet/intel/igb/igb_main.c b/drivers/net/ethernet/intel/igb/igb_main.c
index d0c15cc..747fb41 100644
--- a/drivers/net/ethernet/intel/igb/igb_main.c
+++ b/drivers/net/ethernet/intel/igb/igb_main.c
@@ -4177,6 +4177,29 @@ static int igb_sw_init(struct igb_adapter *adapter)
 	return 0;
 }
 
+/* ethtool refuses to remove a queue that still has an XSK pool. igb can't
+ * refuse when it lowers its queue counts by itself, so keep the stack's Rx
+ * queue instead, or a zero-copy pool couldn't be disabled anymore: lower the
+ * count once it's gone, at the next open.
+ */
+static int igb_set_real_num_queues(struct igb_adapter *adapter)
+{
+	struct net_device *netdev = adapter->netdev;
+	unsigned int rxq = adapter->num_rx_queues;
+	struct xsk_buff_pool *pool;
+	unsigned int i;
+
+	for (i = netdev->real_num_rx_queues; i > rxq; i--) {
+		pool = xsk_get_pool_from_qid(netdev, i - 1);
+		if (pool && pool->dev) {
+			rxq = i;
+			break;
+		}
+	}
+
+	return netif_set_real_num_queues(netdev, adapter->num_tx_queues, rxq);
+}
+
 static void igb_link_queue_napis(struct igb_adapter *adapter)
 {
 	int i;
@@ -4203,9 +4226,7 @@ static void igb_rtnl_resume_task(struct work_struct *work)
 
 	rtnl_lock();
 	if (netif_running(adapter->netdev) && adapter->num_q_vectors) {
-		if (netif_set_real_num_queues(adapter->netdev,
-					      adapter->num_tx_queues,
-					      adapter->num_rx_queues))
+		if (igb_set_real_num_queues(adapter))
 			netdev_err(adapter->netdev,
 				   "error setting real queue count\n");
 		/* PCI error recovery unlinks them, igb_up() links them again */
@@ -4275,12 +4296,12 @@ static int __igb_open(struct net_device *netdev, bool resuming,
 	if (err)
 		goto err_req_irq;
 
-	/* Notify the stack of the actual queue counts. This needs RTNL: on
-	 * runtime resume igb_rtnl_resume_task() does it.
+	/* Notify the stack of the queue counts, keeping Rx queues that still
+	 * have a zero-copy XSK pool. This needs RTNL: on runtime resume
+	 * igb_rtnl_resume_task() does it.
 	 */
 	if (rtnl_held) {
-		err = netif_set_real_num_queues(netdev, adapter->num_tx_queues,
-						adapter->num_rx_queues);
+		err = igb_set_real_num_queues(adapter);
 		if (err)
 			goto err_set_queues;
 	}
-- 
2.56.1

