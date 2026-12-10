Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.10.208.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916906;
	b=opQKrtzV0mfTvD9Hqnck8TDyVWFuseDdjnlnt6oVh23SL72hdiD+ZGxK1LH2rpGjZEcm
	 lVFlNTCEArwx++fBqW0ozwzhrSoO/xPXDx5K1zl2HrELO+jvkipIU9t4vCu0GFxOwNvG+
	 P5E0DD1DoZTSCQ308oFeJ3Z5GC8Q34XZQqlBtGT817FFGAD8PcdVQV6ONiunfQlhQXa0D
	 g68R3+kixmK6b1575S7UXnDNNJiBp3SUzXq/aTe99jmXcF795hN+IggyCT8TCP7U52ZWR
	 Mf6wq0AiTOgXdm8aolJVLA0A0elE55yYrof4ZGmbQN/CCpTo4gVG1TavgkDrJ3kdPoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916906;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Rspamd-Queue-Id;
	bh=82Wjz0EKDSBVdtX+H4IQi5X+NjligrUiHxYR9cFyt9g=;
	b=1naRRQzoKFTZMWL0QomRsE4sBzW3pRrnRlvytc4kXIn3wF3VAmBJdpspJ+q63UoW6E3O
	 91FY/gMnWk5v6BxmSorWEgkHEoqZag4BDYT/U9PidhPMOUHq5oi53Lksojw8VKCwTyZ0g
	 ZtZtTP7KigABYOz21A0lo/GNUQdBBEwqIXas46kZaoXHa8ldoWHPLIpC/rN7KsaKoaSKc
	 Z9Hu1XzaIBoGv/qip+WhIhlp4a1/afhwh2Uq68mHQ12bh2F3wzjU2s2xcxIL+x+uaUBc1
	 J08CeodHlTxmCqWxgYvmq7Ybk11Q27Z37Evx4Jq8NQ76ar2dn7trP73FeZzwmpIWVHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mandelbit.com;
	spf=pass smtp.mailfrom=mandelbit.com;
	dkim=pass header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b="y/hg2lVU";
	arc=none smtp.remote-ip=195.10.208.52
Received: from mout-b-203.mailbox.org (mout-b-203.mailbox.org [195.10.208.52])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A263606A329;
	Thu, 10 Dec 2026 15:35:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A263606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mandelbit.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mandelbit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=y/hg2lVU
Received: from smtp1.mailbox.org (smtp1.mailbox.org [IPv6:2001:67c:2050:b231:465::1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA512)
	(No client certificate requested)
	by mout-b-203.mailbox.org (Postfix) with ESMTPS id 4jlcGF6vtvzLmBt;
	Thu, 10 Dec 2026 16:35:01 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mandelbit.com;
	s=MBO0001; t=1796916902;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=82Wjz0EKDSBVdtX+H4IQi5X+NjligrUiHxYR9cFyt9g=;
	b=y/hg2lVUBDIyruAkSCKp1qarFkbpFwwDu6KyebXDUWmq6X5SGs64sypGe9x53ibWZjqjsM
	0J3Jaenw7gyImB6ENh2DvBRaRUf7AzhRn4H3Vq+T6YRkuym47ibcRJevn350D+VKtkMinP
	2HqkNfiy0VUU/aKLOrmGIaPeLdHm3YxwT4D3xJ98Qp3OgpJlhufEWuYSsWbg2w5UB7ov7E
	TqcK6FW6Hd7vLzx9TDjrlN9CqO6RjVAEMo8Sl80CAYlBhvNcDBPbN6YI2cNiTDB+Tvnvi2
	u9a/7rYWHP5PXDUuooXggq+HHnULoFfN7uYu4MYSQKLitfDZBeZJp+sYkh77aQ==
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
Subject: [PATCH net v8 5/6] igb: resume the device before changing XDP or XSK settings
Date: Thu, 10 Dec 2026 16:34:47 +0100
Message-ID: <20261210153450.1913294-6-antonio@mandelbit.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210153450.1913294-1-antonio@mandelbit.com>
References: <20261210153450.1913294-1-antonio@mandelbit.com>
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
X-Rspamd-Queue-Id: 4jlcGF6vtvzLmBt

igb_xdp() can run while the device is runtime suspended or resuming,
and __igb_resume() rebuilds the queue counts and the rings without
RTNL. igb_xdp_setup() and igb_xsk_pool_setup() can then see a queue
count whose rings don't exist yet (NULL dereference), or a NAPI that
isn't enabled yet (napi_disable() never returns). Changing the XDP
program of a runtime suspended device also opened it twice.

Resume the device for the duration of igb_xdp(), as ethtool does. If
resuming fails, the rings don't exist, or have no resources and their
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

 drivers/net/ethernet/intel/igb/igb_main.c | 58 +++++++++++++++++++----
 drivers/net/ethernet/intel/igb/igb_xsk.c  |  8 +++-
 2 files changed, 55 insertions(+), 11 deletions(-)

diff --git a/drivers/net/ethernet/intel/igb/igb_main.c b/drivers/net/ethernet/intel/igb/igb_main.c
index 94c8b83..6e96461 100644
--- a/drivers/net/ethernet/intel/igb/igb_main.c
+++ b/drivers/net/ethernet/intel/igb/igb_main.c
@@ -2888,6 +2888,16 @@ static int igb_setup_tc(struct net_device *dev, enum tc_setup_type type,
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
@@ -2896,15 +2906,29 @@ static int igb_xdp_setup(struct net_device *dev, struct netdev_bpf *bpf)
 	bool running = netif_running(dev);
 	bool need_reset;
 
-	/* verify igb ring attributes are sufficient for XDP */
-	for (i = 0; i < adapter->num_rx_queues; i++) {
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
@@ -2943,16 +2967,30 @@ static int igb_xdp_setup(struct net_device *dev, struct netdev_bpf *bpf)
 static int igb_xdp(struct net_device *dev, struct netdev_bpf *xdp)
 {
 	struct igb_adapter *adapter = netdev_priv(dev);
+	int err;
+
+	/* The rings only exist while the device is resumed, and resuming
+	 * rebuilds them without RTNL. If resuming fails, the device stays
+	 * detached, with rings that have no resources: igb_xdp_setup() and
+	 * igb_xsk_pool_setup() check for that.
+	 */
+	pm_runtime_get_sync(&adapter->pdev->dev);
 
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
+	pm_runtime_put(&adapter->pdev->dev);
+
+	return err;
 }
 
 int igb_xdp_xmit_back(struct igb_adapter *adapter, struct xdp_buff *xdp)
@@ -6780,8 +6818,10 @@ static int igb_change_mtu(struct net_device *netdev, int new_mtu)
 
 		for (i = 0; i < adapter->num_rx_queues; i++) {
 			struct igb_ring *ring = adapter->rx_ring[i];
+			unsigned int bufsz = ring->desc ? igb_rx_bufsz(ring) :
+							  igb_rx_max_bufsz(adapter);
 
-			if (max_frame > igb_rx_bufsz(ring)) {
+			if (max_frame > bufsz) {
 				netdev_warn(adapter->netdev,
 					    "Requested MTU size is not supported with XDP. Max frame size is %d\n",
 					    max_frame);
diff --git a/drivers/net/ethernet/intel/igb/igb_xsk.c b/drivers/net/ethernet/intel/igb/igb_xsk.c
index b6234e3..e70f818 100644
--- a/drivers/net/ethernet/intel/igb/igb_xsk.c
+++ b/drivers/net/ethernet/intel/igb/igb_xsk.c
@@ -120,6 +120,10 @@ static int igb_xsk_pool_enable(struct igb_adapter *adapter,
 	    qid >= netdev->real_num_tx_queues)
 		return -EINVAL;
 
+	/* After a failed resume the rings have no resources */
+	if (netif_running(netdev) && !adapter->rx_ring[qid]->desc)
+		return -ENODEV;
+
 	err = xsk_pool_dma_map(pool, &adapter->pdev->dev, IGB_RX_DMA_ATTR);
 	if (err)
 		return err;
@@ -160,11 +164,11 @@ static int igb_xsk_pool_disable(struct igb_adapter *adapter, u16 qid)
 	rx_ring = adapter->rx_ring[qid];
 	/* The stack can know more queues than the device has, e.g. while
 	 * runtime suspended, which frees the rings: skip the rings it
-	 * doesn't have.
+	 * doesn't have, or that have no resources after a failed resume.
 	 */
 	if_running = netif_running(adapter->netdev) &&
 		     igb_xdp_is_enabled(adapter) &&
-		     qid < adapter->num_rx_queues;
+		     qid < adapter->num_rx_queues && rx_ring->desc;
 	if (if_running)
 		igb_txrx_ring_disable(adapter, qid);
 
-- 
2.56.1

