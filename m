Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.10.208.62
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797416646;
	b=RN1Wr3dP7frhAwrJrA0w9qAMMsTZqDf8KKTLTqdFNVsU6sFxUz23iCuQmq3VuXBxosG8
	 x9CM2hlxDPQQjvNb9PBw62BbT9umaXzetp0U62jmX7+B3Y90YRAZwwQ0GujpjtNDS5B0r
	 Y0EqbzA1g+KukmWY9N3zTdFVTyPoxmsWhdOnPcsS+BLJOhtHbjH3w/n8kMsJG1yL0grtZ
	 P0/vpHh13IZbwVlKDEncvyzQ7YNWsI7UcaBFrIlIykqE2MI13+IJo9D5BeWnQv9jCdQuU
	 o6nu/zOASRztYOKCwBBPNbCy0+MZa14Fg6gQwwFk83gTi++ryh1DlBTSiRDRsjr/gcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797416646;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Rspamd-Queue-Id;
	bh=YraTwOEVm9McI4pcBTurQAqyXMeEvzVlbeqyNMTGTH0=;
	b=EsPb3CBTNrAuhKUt4hQ7Hdle7zYmnywyY2AAgOUT9AO98gi8qFDD6pLsPRS8xf07yVkV
	 vfpn+OjQWF8vWflAtJd+BPa41QlMsdLYghFJmzEqgVGPxoa4EjwJW3vAOHn5xyvclAN6J
	 0QODgBEHTm0si6o4U/LhHdJ05rng57WQGdy1V/o6Qgh9dD0s+KPotm/q3U8GxFGdCjkXK
	 DGfkanHvBWG8z8anNXInUzt18tpPPBk21BtnbE0SSF8XEPAlG8cDYEapbJzVnbcQtvSCS
	 fsDbASXm65dXJM/BIshoAA/t6U/e/ZheuuRlCIWaraajVOL3V3AqBua/UmAPHVdu5sA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mandelbit.com;
	spf=pass smtp.mailfrom=mandelbit.com;
	dkim=pass header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=IuRC3opY;
	arc=none smtp.remote-ip=195.10.208.62
Received: from mout-b-202.mailbox.org (mout-b-202.mailbox.org [195.10.208.62])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9CCB606E968;
	Wed, 16 Dec 2026 10:24:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E9CCB606E968
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mandelbit.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mandelbit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=IuRC3opY
Received: from smtp2.mailbox.org (smtp2.mailbox.org [IPv6:2001:67c:2050:b231:465::2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-b-202.mailbox.org (Postfix) with ESMTPS id 4jq94f2twlzKnF8;
	Wed, 16 Dec 2026 11:24:02 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mandelbit.com;
	s=MBO0001; t=1797416642;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=YraTwOEVm9McI4pcBTurQAqyXMeEvzVlbeqyNMTGTH0=;
	b=IuRC3opYG5N23nDVtF/ztaGhM3tEvsEl6y8oKqiUH0j8IkuHwVLRCGwTwXTMYXOGDsa5tY
	/yto8mXVlR1CQZXd3UDlS0jG8neiG+rJzozULRW0jhYhLKhQPJ14jOhxpphrqYo6qcJKAM
	v/cRbOLZwQ8BCDDXqPjCBTcgtjxV1Ybp4NH1C6kaCCuzJO09owO/ukf4/vYkjZHsgvA2sn
	ukw4cHm4ZaKpvtpW6JMn7tMzfE/xdUGUO66MW7yQFsFQkH9SaOJfyj5IKypM6nGh3CiD2o
	K5xVDDEKqkWjVncvoAETqpGcWtj7imeSMWYrvTVfgKSpvf5K48WHVPrs47boQw==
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
Subject: [PATCH net v9 6/6] igb: only allow runtime PM if the device can wake up
Date: Wed, 16 Dec 2026 11:23:44 +0100
Message-ID: <20261216102346.2580138-7-antonio@mandelbit.com>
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
X-Rspamd-Queue-Id: 4jq94f2twlzKnF8

igb lets the device be runtime suspended even if it can't signal a
wake-up from D3. Such a device doesn't notice the link coming back, so
the port stays down until it is resumed from user space.

Only schedule a runtime suspend if pci_dev_run_wake() is true. Devices
that can't wake up no longer runtime suspend, even with power/control
set to auto. Checking it when scheduling the suspend, rather than at
probe and remove as e1000e and r8169 do, keeps the runtime PM usage
count balanced if the result changes while the driver is bound. Check
it again when suspending, as it can change after the suspend was
scheduled, e.g. through d3cold_allowed.

Tested with the 82576 emulated by QEMU.

Fixes: 749ab2cd1270 ("igb: add basic runtime PM support")
Cc: stable@vger.kernel.org
Closes: https://bugzilla.ipfire.org/show_bug.cgi?id=13562
Signed-off-by: Antonio Quartulli <antonio@mandelbit.com>
---
v9: check pci_dev_run_wake() again when suspending, as it can change
meanwhile (Sashiko); comments; dropped Janis's Reviewed-by, as the patch
changed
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

 drivers/net/ethernet/intel/igb/igb_main.c | 23 +++++++++++++++++++----
 1 file changed, 19 insertions(+), 4 deletions(-)

diff --git a/drivers/net/ethernet/intel/igb/igb_main.c b/drivers/net/ethernet/intel/igb/igb_main.c
index 1e8972f..0e4ce7d 100644
--- a/drivers/net/ethernet/intel/igb/igb_main.c
+++ b/drivers/net/ethernet/intel/igb/igb_main.c
@@ -5666,6 +5666,15 @@ static void igb_watchdog(struct timer_list *t)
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
@@ -5818,8 +5827,7 @@ no_wait:
 					return;
 				}
 			}
-			pm_schedule_suspend(netdev->dev.parent,
-					    MSEC_PER_SEC * 5);
+			igb_schedule_runtime_suspend(adapter);
 
 		/* also check for alternate media here */
 		} else if (!netif_carrier_ok(netdev) &&
@@ -9802,13 +9810,14 @@ static int igb_runtime_idle(struct device *dev)
 	struct igb_adapter *adapter = netdev_priv(netdev);
 
 	if (!igb_has_link(adapter))
-		pm_schedule_suspend(dev, MSEC_PER_SEC * 5);
+		igb_schedule_runtime_suspend(adapter);
 
 	return -EBUSY;
 }
 
 /* Once the failed suspend is over, igb_runtime_idle() schedules a new one if
- * the link is still down. A device suspended meanwhile is left alone.
+ * the link is still down and the device can wake up. A device suspended
+ * meanwhile is left alone.
  */
 static void igb_rpm_retry_task(struct work_struct *work)
 {
@@ -9821,6 +9830,12 @@ static void igb_rpm_retry_task(struct work_struct *work)
 
 static int igb_runtime_suspend(struct device *dev)
 {
+	/* Whether the device can wake up can change after the suspend was
+	 * scheduled, e.g. through d3cold_allowed
+	 */
+	if (!pci_dev_run_wake(to_pci_dev(dev)))
+		return -EBUSY;
+
 	return __igb_shutdown(to_pci_dev(dev), NULL, 1);
 }
 
-- 
2.56.1

