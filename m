Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.10.208.62
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796171016;
	b=dIEAwfNDU1JMaHkydtWNhpqMxRDrzI+L1HqjRKZHMGNoNB5397/gB0msb96t+DlXzLxz
	 RimVSL0ecNeiUyST6yJyYnMGjctHl0NBEigi8DUxY8GL3a3nPZIEVkfl3fnfEb00C7h6x
	 wl3Ky6C0sPJfdLQ6Lnxa6d+tisV21OR7vdPZ1IDjRsa9ZbYnD+J7McvfO30BcSZjPNOp9
	 GA3YSDdfLKe8BmMQZTymaSfJ3usJaq1IuNyyH3rd5L/QBV2ZuRDBkHDed9rhks2HW0yPn
	 51vKcgar0nkoBr3dgFU6ue+0CKC0WD5hbtc+AvDpi50/wwuhjvZY7f62LAPN3/ed9gg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796171016;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Rspamd-Queue-Id;
	bh=TNdkQ+XJF3XtgKhh/DLr5PTZHQVKuNewYGiu2wV9tIw=;
	b=gVEvXQJcERIfy1cAfWqqBsFPKGL0yrfYpSHUu3jqUeozMlyTNdPRksolxwEnWveIDHGW
	 bQ+pg/IAhOHqrSXSAKrN541/EcJmTjdteXeqMFt6GIPDyFY1rNAA17z2NZ6drW31CaH74
	 0UGAD18lWAfjLMyjG2ge89EkXHPP6bxPumO/Bg6hlHP/VMvGKzenFRHIv/BRLq7feITmg
	 FL6Iv3L8Ra3Nq4vPnNhv8H2zMrzLaUWxZjY3PVWDANk8PE363OsiO/F8JX6dn1V9E/2Bs
	 MFCq0O1ngcXVLOPXjNP4D5mnDdpwfW0qE8FsSpbaSCSHf5rFEWD3U7kVsc3pVXydF5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mandelbit.com;
	spf=pass smtp.mailfrom=mandelbit.com;
	dkim=pass header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=w0AAZMN6;
	arc=none smtp.remote-ip=195.10.208.62
Received: from mout-b-202.mailbox.org (mout-b-202.mailbox.org [195.10.208.62])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97C44606A33B;
	Wed,  2 Dec 2026 00:23:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 97C44606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mandelbit.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mandelbit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=w0AAZMN6
Received: from smtp1.mailbox.org (smtp1.mailbox.org [IPv6:2001:67c:2050:b231:465::1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-b-202.mailbox.org (Postfix) with ESMTPS id 4jfJQ54g49zKnfL;
	Wed, 02 Dec 2026 01:23:25 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mandelbit.com;
	s=MBO0001; t=1796171005;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=TNdkQ+XJF3XtgKhh/DLr5PTZHQVKuNewYGiu2wV9tIw=;
	b=w0AAZMN6opPN8vOgtA76fy2NuD3sRZIrKs05DJqZxRkGEExiumnRxHaTLm+lO5XQbVwwa+
	PWuwB/h78OYlgwDXul5ccv8YQLrm4/DoqYbNqsmKog3Vc6Qhf6LrxNuYWBJSxoyOZcV3Bl
	TkVML8ER0mo+3Jx3a/NkTCpEijic+emi1mQxmvZG4zO1b9n0NXCiQnmXdGMRdarXY0rUAS
	5mL8UxGeTB3qUaNwAQuaJMo8KtDItu07MKM7ARIazzJjx7Dstdud4LWiFjiD2ioYxD4BPF
	ckP+ElOJhlRtKRas+rmbk5JnQHwR8osWiSOHKdbWmJk0TA6IjlSm7iRrRydBUA==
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
Subject: [PATCH net v7 4/7] igb: keep the stack's Rx queues that still have an XSK pool
Date: Wed,  2 Dec 2026 01:23:12 +0100
Message-ID: <20261202002317.3140591-5-antonio@mandelbit.com>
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
X-Rspamd-Queue-Id: 4jfJQ54g49zKnfL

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

Tested with the 82576 emulated by QEMU and a zero-copy AF_XDP socket,
bound to queue 2 when enabling a VF, and to queue 1 across a runtime
resume forced to use MSI with a single queue (with a test hook): closing
it warned and leaked before, not anymore.

Fixes: 80f6ccf9f116 ("igb: Introduce XSK data structures and helpers")
Cc: stable@vger.kernel.org # 6.14+
Reported-by: Janis Edvarts Lacis <janislacis06@gmail.com>
Closes: https://lore.kernel.org/netdev/xupy6jbpnziq2qji54zjbvm7neggrwkxg3sfrhlolmrd6ysifl@zptk6ynkbu5f/
Signed-off-by: Antonio Quartulli <antonio@mandelbit.com>
---
v7: no changes
v6: only zero-copy pools keep a queue: copy mode pools don't need the
driver to be disabled (Sashiko); dropped Janis's Reviewed-by
v5: new patch (Janis)

 drivers/net/ethernet/intel/igb/igb_main.c | 30 +++++++++++++++++++----
 1 file changed, 25 insertions(+), 5 deletions(-)

diff --git a/drivers/net/ethernet/intel/igb/igb_main.c b/drivers/net/ethernet/intel/igb/igb_main.c
index bf24768..8b8e8c3 100644
--- a/drivers/net/ethernet/intel/igb/igb_main.c
+++ b/drivers/net/ethernet/intel/igb/igb_main.c
@@ -4129,6 +4129,29 @@ static int igb_sw_init(struct igb_adapter *adapter)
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
+		if (pool && pool->umem->zc) {
+			rxq = i;
+			break;
+		}
+	}
+
+	return netif_set_real_num_queues(netdev, adapter->num_tx_queues, rxq);
+}
+
 /* Some settings need RTNL, which isn't held when resuming from runtime
  * suspend: apply them from here instead, if the device is still up.
  * Resuming the device first waits for a resume or suspend in progress.
@@ -4142,9 +4165,7 @@ static void igb_rtnl_resume_task(struct work_struct *work)
 	pm_runtime_get_sync(&adapter->pdev->dev);
 	if (!test_bit(__IGB_DOWN, &adapter->state) &&
 	    netif_running(adapter->netdev)) {
-		if (netif_set_real_num_queues(adapter->netdev,
-					      adapter->num_tx_queues,
-					      adapter->num_rx_queues))
+		if (igb_set_real_num_queues(adapter))
 			netdev_err(adapter->netdev,
 				   "error setting real queue count\n");
 	}
@@ -4214,8 +4235,7 @@ static int __igb_open(struct net_device *netdev, bool resuming,
 	 * runtime resume igb_rtnl_resume_task() does it.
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

