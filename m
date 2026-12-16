Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.10.208.62
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797416643;
	b=Fn++x9E1uP+1PAmPyqXISv2ZCZ49YSDFvydmtqAfFY9BdD0Jn0087K19n0Tz+PZ/TpkL
	 MD0peFmgmGbiU/nKAloq/FwCevuGAWzmmEaVeXk0okDJnePXe7VX1qo/TOUJq7+VyZhHu
	 5Eor8/xXOb5W5DDv+3ZJon42ySaW2ix3BIymaoOs/pDBtEIveP3N0r2Xf8CRPlMREXzgm
	 cNlv+x7VyQMXSpArpALwCL6IhQ5cYLL6B+B/u2t2gb4bg+Q7wX9qYGHQhFCyLbYPF7pjD
	 CMpe10/yE+B2qZBFCPPVbM1QDz67phZJRoxj+piZvgZQ8JRRBULpL7xWaShcfbj6eyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797416643;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Rspamd-Queue-Id;
	bh=b06DoAoH4kSk+TYoQSA1iT0qA+cznLICPCgGOc5fYcg=;
	b=Yiv/LL4IUu8WA9HSAI+sq3DXenc02oORpl4vdfuhUP+CbYuo/tQ4j7YvLnx/aS+y0Rmg
	 OhCyXhZWghy2tSngIDitjpbJRS/oJWaNaUee1a7+bT3vdKvdroQyMcWUt3OH/1QgzXJib
	 sTjAHuVU2aHVPIi4AJsrlPgGuvOjXb7Xm+HPYJw4Y7pqvneWE+ocYHjAO6G3G9xy5U2WM
	 fJ37J4AhHjPIxTwdI3KPO2w3of8uXvmlTpKDJpRoU/3pVk3B+8ElPoxyJOYG13GtcYiue
	 6yNnhzKuO3kG3a0bOvrPFF+apJ009yRnWjsJeiJFLaEFfaUkpaFEV2RCOUa636yx1hA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mandelbit.com;
	spf=pass smtp.mailfrom=mandelbit.com;
	dkim=pass header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=lgUPav73;
	arc=none smtp.remote-ip=195.10.208.62
Received: from mout-b-202.mailbox.org (mout-b-202.mailbox.org [195.10.208.62])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C3FB60A263F;
	Wed, 16 Dec 2026 10:24:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1C3FB60A263F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mandelbit.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mandelbit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=lgUPav73
Received: from smtp2.mailbox.org (smtp2.mailbox.org [IPv6:2001:67c:2050:b231:465::2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-b-202.mailbox.org (Postfix) with ESMTPS id 4jq94c061pzKnWC;
	Wed, 16 Dec 2026 11:24:00 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mandelbit.com;
	s=MBO0001; t=1797416640;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=b06DoAoH4kSk+TYoQSA1iT0qA+cznLICPCgGOc5fYcg=;
	b=lgUPav73djqeVsB4M6S4OYLM0O9GI86GLHjMofrfgDJqxh0HYvp0G91TgT7dfd9LZEMpgo
	ZT1BdgN9dGr7LusEuYzh1UMjZgW3417fXzUUv4EjxX7kpmq6B2KhT5cCdEXtqj6sUbYBvs
	atR2yMW/cA10Q8JH8avSfnMenx65kl8F0WezM4hxktTmZYBfPxFLOL/ccr8blVN/aIIsXD
	/3KzP1cLst18muaFzKBlk588oRDhpBbizwJPSDN7NzMRtmlHwPWt58xgyht4CACf5Tyc+J
	EVLrJy2RDv6MvyCyY1W3bw2dYLWKt1W2depD5emvLfXEk++o1ZHP+9sw09ICKA==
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
Subject: [PATCH net v9 5/6] igb: keep the stack's Rx queues that still have an XSK pool
Date: Wed, 16 Dec 2026 11:23:43 +0100
Message-ID: <20261216102346.2580138-6-antonio@mandelbit.com>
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
X-Rspamd-Queue-Id: 4jq94c061pzKnWC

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
don't touch rings that don't exist when disabling an XSK pool".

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
index 093bbf4..1e8972f 100644
--- a/drivers/net/ethernet/intel/igb/igb_main.c
+++ b/drivers/net/ethernet/intel/igb/igb_main.c
@@ -4173,6 +4173,29 @@ static int igb_sw_init(struct igb_adapter *adapter)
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
@@ -4196,9 +4219,7 @@ static void igb_rtnl_resume_task(struct work_struct *work)
 	rtnl_lock();
 	if (pm_runtime_get_sync(dev) >= 0 && netif_running(adapter->netdev) &&
 	    adapter->num_q_vectors) {
-		if (netif_set_real_num_queues(adapter->netdev,
-					      adapter->num_tx_queues,
-					      adapter->num_rx_queues))
+		if (igb_set_real_num_queues(adapter))
 			netdev_err(adapter->netdev,
 				   "error setting real queue count\n");
 		igb_link_queue_napis(adapter);
@@ -4265,12 +4286,12 @@ static int __igb_open(struct net_device *netdev, bool resuming,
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

