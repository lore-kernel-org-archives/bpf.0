Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.10.208.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797522570;
	b=3cEwn5dxQlYCNHIUxUn6Re7BepHFHsR+mh++q6+OLIDefgxjyjs1FVZfHu7JgAzF38mY
	 MVCG0Jw4lrMXcVNiiGz6PBe+MWyRkeQPXuW5IZZkMO/n8Trubmd9WKSmtTfcx8sgjsoFC
	 9WrBEVcuJ+injBhsvO+kQsXWPjyVO+4Ac2B8g0VdiqbHelC9eeHYFGvdGPHxuzD6qr7kz
	 xaEnxddNVwJoGPKRMo3WiCH/TzxtxX0ZJAZywztJEBRxfFkzTpfUFwgYhWlGxxNy9VhFA
	 UpjjjV4HgSLar7vUWOuKkSwfNS69e8wpOQwTUe/hIPnXWuw8UsA+OYpVvZWdgFjuL+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797522570;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Rspamd-Queue-Id;
	bh=oEZWd7j3jpqUzD/Z8+V/HLZ3Xc3ROqCDWiW3FEyPmZo=;
	b=klEQKumZNw3Y5Q1x46cYZvAGBHGy7c0P5Ti3Oz4Bsft2fILVUzZFtMyyeBktHc5rgC2T
	 Hd54aUE0bgPN/KAegj9DXcMk1HVDSxCx672X2LmGDYZZuhM6Q02KZ9npNMXW+nx4QvDn7
	 PEmJ2W4vcAlM09o4NX32pR7EHr6lYJFpBHWx+UONB+MQ1Kq4brZE/Y8quUv2u2skpMNRT
	 orjjqhMLvYJnvnUQeAPunxBEkAxS6maSAhvS6Gslmwr/lmUeve8vLZwVwujQYMLGNClM8
	 akqWRhG2S6gwlbvxVYQIzmN6aHqqhbWhUD0jPUNVQpskbqyZNfeOHAsmmvvBZa/tLYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mandelbit.com;
	spf=pass smtp.mailfrom=mandelbit.com;
	dkim=pass header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=Z50SAt7n;
	arc=none smtp.remote-ip=195.10.208.55
Received: from mout-b-110.mailbox.org (mout-b-110.mailbox.org [195.10.208.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72BB3606A68B;
	Thu, 17 Dec 2026 15:49:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 72BB3606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mandelbit.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mandelbit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=Z50SAt7n
Received: from smtp202.mailbox.org (smtp202.mailbox.org [IPv6:2001:67c:2050:b231:465::202])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-b-110.mailbox.org (Postfix) with ESMTPS id 4jqwFd2q2czNlhk;
	Thu, 17 Dec 2026 16:49:25 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mandelbit.com;
	s=MBO0001; t=1797522565;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=oEZWd7j3jpqUzD/Z8+V/HLZ3Xc3ROqCDWiW3FEyPmZo=;
	b=Z50SAt7nzv1uCld3t9xIQhsaqPC2XAZRGrfAn0Jr9sFMu7TGmjrfaXbOe73Mb9XcWQGs8v
	GtFfomXjq+MmXeZ04OcuxO2lxYS9v5aCzRtJD3VJarO/tjU7WzpxBcC319MrKgQY5Mibou
	xDBl+xnMEw8DgoDUSnIJE+cvO6ndJY9I3IlwWO80p0Pfn6e7UoisgAsqjpcR5AAVuwInkL
	49QnJaZOP+baexIBRo5TtHmk561Xx4deJhGLJU4RGFgNswIqI+gGqvOuIKMkhYMNYEId7z
	IlwLJNq5wV4UKhFdCPhm8s/VxJbI6BYYK2TAKgdf1092TpyRoJ/uKNHohhzw9w==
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
Subject: [PATCH net v10 5/5] igb: only allow runtime PM if the device can wake up
Date: Thu, 17 Dec 2026 16:49:07 +0100
Message-ID: <20261217154909.2455384-6-antonio@mandelbit.com>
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
X-Rspamd-Queue-Id: 4jqwFd2q2czNlhk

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
Reviewed-by: Jedrzej Jagielski <jedrzej.jagielski@intel.com>
Signed-off-by: Antonio Quartulli <antonio@mandelbit.com>
---
v10: removed a comment about the work item of the dropped "igb: don't
wait for RTNL when runtime suspending"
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

 drivers/net/ethernet/intel/igb/igb_main.c | 20 +++++++++++++++++---
 1 file changed, 17 insertions(+), 3 deletions(-)

diff --git a/drivers/net/ethernet/intel/igb/igb_main.c b/drivers/net/ethernet/intel/igb/igb_main.c
index 747fb41..272d482 100644
--- a/drivers/net/ethernet/intel/igb/igb_main.c
+++ b/drivers/net/ethernet/intel/igb/igb_main.c
@@ -5676,6 +5676,15 @@ static void igb_watchdog(struct timer_list *t)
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
@@ -5828,8 +5837,7 @@ no_wait:
 					return;
 				}
 			}
-			pm_schedule_suspend(netdev->dev.parent,
-					    MSEC_PER_SEC * 5);
+			igb_schedule_runtime_suspend(adapter);
 
 		/* also check for alternate media here */
 		} else if (!netif_carrier_ok(netdev) &&
@@ -9792,13 +9800,19 @@ static int igb_runtime_idle(struct device *dev)
 	struct igb_adapter *adapter = netdev_priv(netdev);
 
 	if (!igb_has_link(adapter))
-		pm_schedule_suspend(dev, MSEC_PER_SEC * 5);
+		igb_schedule_runtime_suspend(adapter);
 
 	return -EBUSY;
 }
 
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

