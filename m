Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.10.208.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916908;
	b=yhQG5h5jF+v6Il5/BRUh3xeoPMxfNH74dKwR/X+hjvelI/VPZHGInO/4p6w5NZd/OdD6
	 ELk+OqkdDdHLEHKZIhj+GKIIW5HhsmPQmkDX+eEzZrkPl1IuhPJz+9swdCGPbE1r9hU9C
	 Y+svJ0Rbsz3Du/y78dHyG6E+VJxGGH5DUTOs2AIxhADFKq9vtdM/Or5uQqMof9zXJrXhZ
	 xZxlBisc0krMzFq5RcmzppUkJO5YLxJr7vQV7lLpOyYBFCMcDiIBmEmq8G+JVPsMexfzf
	 D9Q/o2nZXcmGuR3Pr8vqEwonWzS06ks4wDGRJHlkXO/72fsJMq/NOj6fNVm9+/Q0dTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916908;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Rspamd-Queue-Id;
	bh=f8cduq5cJ4HjmyRSZ72bXurhZ03K9BKlNRMPKUB/I30=;
	b=i0pCAcSOKDPSOaFyQZDQNpNZJTfH5Avbxe3dBJyasaPctQdbdN5Ak2IkffTOy5AIVRSe
	 6HkKub2zxSKVoYNcsHTPqHH3aaVZJtrbPr47mHGmBZBBiTA8rJO8lGTSVmiQfLggsXetq
	 Lj/KxzaVzbNm4E2+ddXlGegksy3QeMtTPD3SE7Bep5zBotmjT7Fbn4kfauryLKgEW0+LH
	 q+JCVWdb6n5/DURx+aPEIlr4gG3hoxTKSwXzcAQNo4HHQfCKPRLUvvR8Lig3Cw52l3PW/
	 TbHC1EGyJeJik8QY6QhyZ8+gkpEvneIya61da0h4mwKX/ExYFbNKwxHbVE19rGEMjPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mandelbit.com;
	spf=pass smtp.mailfrom=mandelbit.com;
	dkim=pass header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=FIViL0f8;
	arc=none smtp.remote-ip=195.10.208.42
Received: from mout-b-112.mailbox.org (mout-b-112.mailbox.org [195.10.208.42])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54A07606A6AD;
	Thu, 10 Dec 2026 15:35:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 54A07606A6AD
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mandelbit.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mandelbit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=FIViL0f8
Received: from smtp1.mailbox.org (smtp1.mailbox.org [IPv6:2001:67c:2050:b231:465::1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-b-112.mailbox.org (Postfix) with ESMTPS id 4jlcGH3thDz5w9W;
	Thu, 10 Dec 2026 16:35:03 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mandelbit.com;
	s=MBO0001; t=1796916903;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=f8cduq5cJ4HjmyRSZ72bXurhZ03K9BKlNRMPKUB/I30=;
	b=FIViL0f8mnE1fUjxUK89csFpf71WAV2yceAFJqPjh+EvMWrPHj783bq2GhOUxOkShTDqCM
	9jsgukvfMczp4Ooo2tQahPu1jmiO2LXeOhjhNz8sbLlkTXcRnrGhwFLcsSeddkyfRlgfav
	E1h7vbKo8bKEklj29Thl7/upQFU/SWDeKRKJ29xMvGrh+MZF8QQaySLwJe6dg411kGz5aS
	545yWI+wSdQrKwy1T6oWwRzz8Q9k9Vx/cLTqN/QOaD1O2m2DfLVra7bELVnvBP8bGHQqwg
	v2IGJkhad48IXU5SR6CjFpUV8ONRhWV3jimcP795JkUPZK25Ft1AF9c8OxueDg==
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
Subject: [PATCH net v8 6/6] igb: only allow runtime PM if the device can wake up
Date: Thu, 10 Dec 2026 16:34:48 +0100
Message-ID: <20261210153450.1913294-7-antonio@mandelbit.com>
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
X-Rspamd-Queue-Id: 4jlcGH3thDz5w9W

igb lets the device be runtime suspended even if it can't signal a
wake-up from D3. Such a device doesn't notice the link coming back, so
the port stays down until it is resumed from user space.

Only schedule a runtime suspend if pci_dev_run_wake() is true. Devices
that can't wake up no longer runtime suspend, even with power/control
set to auto. Checking it when scheduling the suspend, rather than at
probe and remove as e1000e and r8169 do, keeps the runtime PM usage
count balanced if the result changes while the driver is bound.

Tested with the 82576 emulated by QEMU.

Fixes: 749ab2cd1270 ("igb: add basic runtime PM support")
Cc: stable@vger.kernel.org
Closes: https://bugzilla.ipfire.org/show_bug.cgi?id=13562
Reviewed-by: Janis Edvarts Lacis <janislacis06@gmail.com>
Signed-off-by: Antonio Quartulli <antonio@mandelbit.com>
---
v8: no changes
v7: mention the wake-up condition in two comments (Sashiko)
v6: no changes
v5: check pci_dev_run_wake() when scheduling the suspend rather than
at probe and remove, which keeps the usage count balanced (Sashiko)
v4: no changes
v3: no changes
v2: no code changes; mention the tested hardware

Note: igc has the same issue: igc_probe() also allows runtime PM
regardless of pci_dev_run_wake().

 drivers/net/ethernet/intel/igb/igb_main.c | 18 +++++++++++++-----
 1 file changed, 13 insertions(+), 5 deletions(-)

diff --git a/drivers/net/ethernet/intel/igb/igb_main.c b/drivers/net/ethernet/intel/igb/igb_main.c
index 6e96461..d5e16eb 100644
--- a/drivers/net/ethernet/intel/igb/igb_main.c
+++ b/drivers/net/ethernet/intel/igb/igb_main.c
@@ -5659,6 +5659,15 @@ static void igb_watchdog(struct timer_list *t)
 	schedule_work(&adapter->watchdog_task);
 }
 
+/* A device that can't wake up wouldn't notice the link coming back while
+ * runtime suspended
+ */
+static void igb_schedule_runtime_suspend(struct igb_adapter *adapter)
+{
+	if (pci_dev_run_wake(adapter->pdev))
+		pm_schedule_suspend(&adapter->pdev->dev, MSEC_PER_SEC * 5);
+}
+
 static void igb_watchdog_task(struct work_struct *work)
 {
 	struct igb_adapter *adapter = container_of(work,
@@ -5811,8 +5820,7 @@ no_wait:
 					return;
 				}
 			}
-			pm_schedule_suspend(netdev->dev.parent,
-					    MSEC_PER_SEC * 5);
+			igb_schedule_runtime_suspend(adapter);
 
 		/* also check for alternate media here */
 		} else if (!netif_carrier_ok(netdev) &&
@@ -9613,7 +9621,7 @@ static int __igb_shutdown(struct pci_dev *pdev, bool *enable_wake,
 	 * suspend, and an RTNL holder resuming it meanwhile (e.g. ethtool)
 	 * waits for the suspend to end: waiting for RTNL here would deadlock.
 	 * Only try to take it: -EBUSY keeps the device active, and
-	 * igb_rpm_retry_task() schedules a new suspend.
+	 * igb_rpm_retry_task() schedules a new suspend if it can still wake up.
 	 */
 	if (!runtime) {
 		rtnl_lock();
@@ -9783,13 +9791,13 @@ static int igb_runtime_idle(struct device *dev)
 	struct igb_adapter *adapter = netdev_priv(netdev);
 
 	if (!igb_has_link(adapter))
-		pm_schedule_suspend(dev, MSEC_PER_SEC * 5);
+		igb_schedule_runtime_suspend(adapter);
 
 	return -EBUSY;
 }
 
 /* Resuming and releasing the device runs igb_runtime_idle(), which schedules
- * a new suspend if the link is still down
+ * a new suspend if the link is still down and the device can wake up
  */
 static void igb_rpm_retry_task(struct work_struct *work)
 {
-- 
2.56.1

