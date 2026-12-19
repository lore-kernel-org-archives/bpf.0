Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797711430;
	b=zb5k05puWGt2r+324icA8QRnYP6mjNcbh4UuWDBLGRBMY1/tbzntwbbB+3Ya46A0EUDN
	 PNkCT2hDkizazkwklEb40xbyw+RY+1iGre1JGP5HDFtxjoGVOgbIm2FEkqw1VzALKpSd1
	 cKiXwQwo2BELXxpEYVszF59haaRV9JJnVbnGO8CinCBNFuBOQc35NM6KfGjaOpO9BRGDr
	 swqw28wQPxhFDOXZ/cGKGTIDOzjL7arYosvjYNKShNmDnUVBvpYlOzy3fanIdG/zCaeeR
	 MnWR/6rB9Zrr1+Zn0KprFgwmKL+W/QZCmBC79J91YN/ZtYQ4OL41Vz1iDP2rzoEIIvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797711430;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=VzmmAzUjib8clzAplk2zs+pjm6YkbWmKwZEmxqA723I=;
	b=1XSPTrVTDo7cp8mPMXm9GLNzOJfB7wjygL0dNXcceGyUMJ34ifYrpyivRc16s3mvrZAo
	 nVlNHwpnFoJivxpzuyQ3netWvTTTeh1wa30KCe1295rkOgDNt2f474cPgozP7toi2ls7s
	 g5vXP6H0nYEyBwNJ4nneuoENHRGeIidgEGx2g5rJRknxKnbNx6viX1Z1rbfakP74ICKNB
	 i31WQHK4lsJDu0bM/6RuHChbt1MKU1Iv6GTbRI2+ZvD9gbagZz0bAebT8ZdWDIAToLFF9
	 OIOJzCtSlfN5JkHLkTnQzXPxsGKPSUhVJf4YG4QYaUCXizugb1xnAJ/6Vc3cO04hMzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=gqdeEZC8;
	arc=none smtp.remote-ip=209.85.218.42
Received: from mail-ej1-f42.google.com (mail-ej1-f42.google.com [209.85.218.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83E65606A6B5
	for <bpf@vger.kernel.org>; Sat, 19 Dec 2026 20:17:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 83E65606A6B5
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=gqdeEZC8
Received: by mail-ej1-f42.google.com with SMTP id a640c23a62f3a-c59a1620ef2so71577466b.1
        for <bpf@vger.kernel.org>; Sat, 19 Dec 2026 12:17:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797711428; x=1798316228; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VzmmAzUjib8clzAplk2zs+pjm6YkbWmKwZEmxqA723I=;
        b=gqdeEZC83BuJN9idZUy2CZNXcwoxE0SqE3bB24xJw1MVFOQIj4Lc1SUwWH8f+Mz+n1
         gIWFVdx9ideldBcTtSYXZTPIqTzIEM2opSS4d2nRRDb4BFc0BxQm41PDxW4zUaRNooKh
         tFbg5Aag/K7F5HYvt9U1twPk6zNEPdw15L4PH7QPVTRP/qaH4TG9cvF8+GXX7RRukFah
         LeAycs1u9e5WE4BpWDf13+nxlPWXT6Jds7YFDNT845vOGpohoywPAh6lDCyZGlvVqP7M
         ZgP5FQoyRCOqDGCVAsGCDZUh0Y/YrU4s+q3MqR23N63J6NTeB7TD+V31oJxVdjP2rMrm
         TBbQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797711428; x=1798316228;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VzmmAzUjib8clzAplk2zs+pjm6YkbWmKwZEmxqA723I=;
        b=UqEUsjSS5r9jlkCBJCFg8ZWtf41XlV9zv3f6X2Ckbw7bOW8VrHSrBd0Qh6K0+7t/KU
         Qn4L5EI4AhWPsctxn5xfiOasGCCmkCX/vKWCwKspLBdvTxLZUskaRtVe/4xGuU/zNDi1
         vA1c1SjJ3/Dj2ubkLQtfvp0LBL5oTXV7TAIttzxeXn4hJYGsTZOxL/QqZOPZJOX5Rx/8
         NlKgsYAavOpjdF5NQFI5KzHw6c2O5ARUMpBad4LltkEGYHyPSmTdeNEXEm2wf7a91VN2
         GusTuR1YMi9QPZyv57PPh7C/1fQ8UkaxFhdmjrBe7Sx0AEqs7RekddGMBVaDmeJXnQqh
         8eaQ==
X-Forwarded-Encrypted: i=1; AL+hErEVMyWNnNaLNSMwH0vryzKWaCsBuVaSQHjdsHZDAp84HMGwRwjt8EPabVhp0pDsFiBJ03s=@vger.kernel.org
X-Gm-Message-State: AB4q+uHTI6YOTSPwg3AOi/vjT/d1ICz4Qd7+z56C6qebybJHu2tzCxXJ
	bFb8DKpWDUFxCGsKUJ0wRY1fOPv3RqNHV9fg7nIOjuygg9XjjaurjTvq0mqwUGSeDg==
X-Gm-Gg: AZFdTZfMKuRqIQxQ2SkLYPOJYhlE7dQcrx0O10pWXvRZ4aOwqfi3TRYQz98NgFANVkJ
	2jGYQvWic7csOs2j/722eXCU/HG1Chafg326Kc9dNT9S/3LpkCzybKrEVq+GIg14xam6iSTlHG+
	OhgQVyHzH6biThfdVT6Txz6cJBF6CbDot9PjnPYG+HdIgCM11/ZbV5adYUU05DXcRTJrDd+Uqul
	hFFhsHSW3SzdUExVsy4L+3uMvnFaaJ/hN+z+mxytdCLH/fB7gA0z/WiehnIiOEqGeSBgpVMQix8
	sEYz+ycNlI5bHeTUk1qgwzpXScQXfeAOp649yrqyVG3coL/TFtNSvLbsTxXpZCJVldGQbYvnmxC
	wniecjE/gVX8z1aQQjnAJUMfYjrQyQWtzcSoNiPKlSIi4y6rRu88yO+vFGX+l52LSQhmq8Jth7e
	hmlHYe/wLRG20hJjzdoLu/dy3hoZkJn0UXyQOgiPZogsGF8qjx0jj3rYMqu1M4WL04GW5wZG6Zh
	ESBSxVqN3dbCI0kLegOR+XnqSHRs5wzb7bw5MxQMpoYWwtwjeIiHfpz+qrUHtwrMDTS4HPeNTVD
	hh+hlYvuPoAUbac5Fj2pssxCudL7VDxu2ThV3bkWcrNhztLucmXHCaHwFqz020ILdN7qkW+t6tj
	4Fz4vXxxxC7LwKeejxqBc21gc2bnXMWN1kkbiSn2GOEeYEForSzPELw/p/1y6MbMitDgga9Vbbc
	R9J0CHyroZ7DdKzgG5xnntui9FUigrrPMRYAo42JAVdlin/5AuL1Bo5ntsjixlKBS0HQIOu68BT
	KFvNnsHlPEveTnphZhrUtzKsvM0CjUpT9U2dUqZQIKR9KPCthvN2sTGSOFXQ0fv1XOPG9GCj5SY
	STYcOMxf+D6x+j7U3oVVJHRTEqCzv0IfRw==
X-Received: by 2002:a17:907:2da2:b0:c55:410f:73a1 with SMTP id a640c23a62f3a-c599c683901mr117970366b.14.1797711427884;
        Sat, 19 Dec 2026 12:17:07 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([185.152.146.51])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a633975sm58060866b.54.2026.12.19.12.17.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 12:17:06 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: netdev@vger.kernel.org,
	linux-hyperv@vger.kernel.org
Cc: haiyangz@microsoft.com,
	wei.liu@kernel.org,
	decui@microsoft.com,
	andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	horms@kernel.org,
	ast@kernel.org,
	daniel@iogearbox.net,
	hawk@kernel.org,
	john.fastabend@gmail.com,
	sdf@fomichev.me,
	bpf@vger.kernel.org,
	gargaditya@linux.microsoft.com,
	mhklinux@outlook.com,
	mikelley@microsoft.com,
	sashal@kernel.org,
	sashiko-reviews@lists.linux.dev,
	ernis@linux.microsoft.com,
	stephen@networkplumber.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net v3 3/3] hv_netvsc: fall back to one queue when a sub channel fails to open
Date: Sat, 19 Dec 2026 21:17:01 +0100
Message-ID: <20261219201701.1672758-4-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261219201701.1672758-1-julius@bairaktaris.de>
References: <20261219201701.1672758-1-julius@bairaktaris.de>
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

netvsc_sc_open() counts a sub channel in open_chn even when vmbus_open()
fails, for example when the order-8 ring buffer allocation fails in a
guest with fragmented memory. The channel stays in chan_table with no
ring buffer and a disabled NAPI, and rndis_set_subchannel() goes on as if
it had opened.

The next netvsc_detach() or netvsc_close() then hangs in
netvsc_wait_until_empty(), with RTNL held: napi_synchronize() waits for
NAPI_STATE_SCHED to clear, and a disabled NAPI keeps it set.

  hv_netvsc ... eth0: sub channel open failed: -12
  task:GnsEngine state:D
   msleep+0x38/0x60
   netvsc_wait_until_empty+0x49/0x100
   netvsc_detach+0x135/0x1b0
   netvsc_change_mtu+0xb9/0x120

netvsc_device_remove() would also call napi_disable() on it a second
time, which never returns either.

Record in netvsc_sc_open() which sub channels opened, and fall back to
one queue unless all of them did. A sub channel that opened cannot be
closed on its own; vmbus_close() closes it together with the primary
channel. So when one opened, both callers set the device up again with
one channel, as netvsc_set_channels() does: netvsc_attach() removes and
adds the device, and netvsc_subchan_work(), where the device may already
be up, detaches and attaches it. When none opened, they only drop to one
channel. Either way the device keeps the channel maximum the host
offers, so ethtool -L can raise the count again, and its indirection
table points at the one queue. netvsc_subchan_work() takes the device
info it needs for this before it asks for the sub channels.

netvsc_attach() now sets the real queue counts to 1 whenever the device
ends up with one channel, which also covers ethtool -L combined 1; that
kept the previous counts before. netvsc_subchan_work() runs only after
probe, which set them to 1.

If adding the device again fails, it is left without a netvsc_device, as
after a channel or MTU change whose restore fails: netvsc_attach()
returns the error to its caller, and netvsc_subchan_work() logs it.

Fixes: 7b2ee50c0cd5 ("hv_netvsc: common detach logic")
Link: https://github.com/microsoft/WSL/issues/41622
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
v3:
- the netvsc_detach() check from patch 1 moves into the new
  netvsc_detach() wrapper
v2: https://lore.kernel.org/netdev/20261218155018.993217-3-julius@bairaktaris.de/

 drivers/net/hyperv/hyperv_net.h   |  4 ++
 drivers/net/hyperv/netvsc.c       | 32 ++++++----
 drivers/net/hyperv/netvsc_drv.c   | 98 ++++++++++++++++++++++++++-----
 drivers/net/hyperv/rndis_filter.c | 28 ++++++++-
 4 files changed, 134 insertions(+), 28 deletions(-)

diff --git a/drivers/net/hyperv/hyperv_net.h b/drivers/net/hyperv/hyperv_net.h
index 9edff5e054dbe..bb4f36046e6da 100644
--- a/drivers/net/hyperv/hyperv_net.h
+++ b/drivers/net/hyperv/hyperv_net.h
@@ -228,6 +228,9 @@ struct netvsc_device *netvsc_device_add(struct hv_device *device,
 int netvsc_alloc_recv_comp_ring(struct netvsc_device *net_device, u32 q_idx);
 void netvsc_device_remove(struct hv_device *device);
 void netvsc_drop_channels(struct netvsc_device *nvdev, u32 num_chn);
+bool netvsc_subchan_opened(const struct netvsc_device *nvdev);
+void netvsc_subchan_setup(struct net_device *ndev,
+			  struct netvsc_device *nvdev);
 int netvsc_send(struct net_device *net,
 		struct hv_netvsc_packet *packet,
 		struct rndis_message *rndis_msg,
@@ -1146,6 +1149,7 @@ struct netvsc_channel {
 	struct bpf_prog __rcu *bpf_prog;
 	struct xdp_rxq_info xdp_rxq;
 	bool xdp_flush;
+	bool opened;	/* sub channel opened by netvsc_sc_open() */
 
 	struct netvsc_stats_tx tx_stats;
 	struct netvsc_stats_rx rx_stats;
diff --git a/drivers/net/hyperv/netvsc.c b/drivers/net/hyperv/netvsc.c
index 2e247c505d73b..0e7d2c585f012 100644
--- a/drivers/net/hyperv/netvsc.c
+++ b/drivers/net/hyperv/netvsc.c
@@ -127,6 +127,25 @@ void netvsc_drop_channels(struct netvsc_device *nvdev, u32 num_chn)
 	synchronize_net();
 }
 
+/**
+ * netvsc_subchan_opened - check whether a sub channel of a device opened
+ * @nvdev: the netvsc device
+ *
+ * Return: true if netvsc_sc_open() opened one of the sub channels below
+ * @nvdev->num_chn.
+ */
+bool netvsc_subchan_opened(const struct netvsc_device *nvdev)
+{
+	u32 i;
+
+	for (i = 1; i < nvdev->num_chn; i++) {
+		if (nvdev->chan_table[i].opened)
+			return true;
+	}
+
+	return false;
+}
+
 /* Worker to setup sub channels on initial setup
  * Initial hotplug event occurs in softirq context
  * and can't wait for channels.
@@ -136,7 +155,6 @@ static void netvsc_subchan_work(struct work_struct *w)
 	struct netvsc_device *nvdev =
 		container_of(w, struct netvsc_device, subchan_work);
 	struct rndis_device *rdev;
-	int ret;
 
 	/* Avoid deadlock with device removal already under RTNL */
 	if (!rtnl_trylock()) {
@@ -145,16 +163,8 @@ static void netvsc_subchan_work(struct work_struct *w)
 	}
 
 	rdev = nvdev->extension;
-	if (rdev) {
-		ret = rndis_set_subchannel(rdev->ndev, nvdev, NULL);
-		if (ret == 0) {
-			netif_device_attach(rdev->ndev);
-		} else {
-			/* fallback to only primary channel */
-			netvsc_drop_channels(nvdev, 1);
-			nvdev->max_chn = 1;
-		}
-	}
+	if (rdev)
+		netvsc_subchan_setup(rdev->ndev, nvdev);
 
 	rtnl_unlock();
 }
diff --git a/drivers/net/hyperv/netvsc_drv.c b/drivers/net/hyperv/netvsc_drv.c
index ab9f13d7b6211..e246f2f03a6b6 100644
--- a/drivers/net/hyperv/netvsc_drv.c
+++ b/drivers/net/hyperv/netvsc_drv.c
@@ -978,25 +978,13 @@ static void netvsc_devinfo_put(struct netvsc_device_info *dev_info)
 	kfree(dev_info);
 }
 
-static int netvsc_detach(struct net_device *ndev,
-			 struct netvsc_device *nvdev)
+static int __netvsc_detach(struct net_device *ndev,
+			   struct netvsc_device *nvdev)
 {
 	struct net_device_context *ndev_ctx = netdev_priv(ndev);
 	struct hv_device *hdev = ndev_ctx->device_ctx;
 	int ret;
 
-	/* Don't try continuing to try and setup sub channels */
-	cancel_work_sync(&nvdev->subchan_work);
-
-	/*
-	 * cancel_work_sync() also returns false when the work was running and
-	 * its requeue after a failed rtnl_trylock() was dropped. Setting up the
-	 * sub channels leaves open_chn >= num_chn, so a lower open_chn means
-	 * that never happened.
-	 */
-	if (atomic_read(&nvdev->open_chn) < nvdev->num_chn)
-		netvsc_drop_channels(nvdev, 1);
-
 	netvsc_xdp_set(ndev, NULL, NULL, nvdev);
 
 	/* If device was up (receiving) then shutdown */
@@ -1025,14 +1013,34 @@ static int netvsc_detach(struct net_device *ndev,
 	return 0;
 }
 
+static int netvsc_detach(struct net_device *ndev,
+			 struct netvsc_device *nvdev)
+{
+	/* Don't try continuing to try and setup sub channels */
+	cancel_work_sync(&nvdev->subchan_work);
+
+	/*
+	 * cancel_work_sync() also returns false when the work was running and
+	 * its requeue after a failed rtnl_trylock() was dropped. Setting up the
+	 * sub channels leaves open_chn >= num_chn, so a lower open_chn means
+	 * that never happened.
+	 */
+	if (atomic_read(&nvdev->open_chn) < nvdev->num_chn)
+		netvsc_drop_channels(nvdev, 1);
+
+	return __netvsc_detach(ndev, nvdev);
+}
+
 static int netvsc_attach(struct net_device *ndev,
 			 struct netvsc_device_info *dev_info)
 {
 	struct net_device_context *ndev_ctx = netdev_priv(ndev);
 	struct hv_device *hdev = ndev_ctx->device_ctx;
+	struct netvsc_device_info one_chn;
 	struct netvsc_device *nvdev;
 	struct rndis_device *rdev;
 	struct bpf_prog *prog;
+	bool reopen;
 	int ret = 0;
 
 	nvdev = rndis_filter_device_add(hdev, dev_info);
@@ -1042,13 +1050,27 @@ static int netvsc_attach(struct net_device *ndev,
 	if (nvdev->num_chn > 1) {
 		ret = rndis_set_subchannel(ndev, nvdev, dev_info);
 
-		/* if unavailable, just proceed with one queue */
+		/* If unavailable, proceed with one queue */
 		if (ret) {
+			reopen = netvsc_subchan_opened(nvdev);
 			netvsc_drop_channels(nvdev, 1);
-			nvdev->max_chn = 1;
+			if (reopen) {
+				rndis_filter_device_remove(hdev, nvdev);
+
+				one_chn = *dev_info;
+				one_chn.num_chn = 1;
+				nvdev = rndis_filter_device_add(hdev, &one_chn);
+				if (IS_ERR(nvdev))
+					return PTR_ERR(nvdev);
+			}
 		}
 	}
 
+	if (nvdev->num_chn == 1) {
+		netif_set_real_num_tx_queues(ndev, 1);
+		netif_set_real_num_rx_queues(ndev, 1);
+	}
+
 	prog = dev_info->bprog;
 	if (prog) {
 		bpf_prog_inc(prog);
@@ -1087,6 +1109,50 @@ static int netvsc_attach(struct net_device *ndev,
 	return ret;
 }
 
+/**
+ * netvsc_subchan_setup - open the sub channels of a device after probe
+ * @ndev: the network device
+ * @nvdev: its netvsc device
+ *
+ * Falls back to one channel if a sub channel fails to open.
+ *
+ * Context: RTNL held.
+ */
+void netvsc_subchan_setup(struct net_device *ndev, struct netvsc_device *nvdev)
+{
+	struct netvsc_device_info *dev_info;
+	bool reopen;
+	int ret;
+
+	/* Taken before a sub channel opens: the fallback needs it */
+	dev_info = netvsc_devinfo_get(nvdev);
+	if (!dev_info) {
+		netvsc_drop_channels(nvdev, 1);
+		return;
+	}
+
+	ret = rndis_set_subchannel(ndev, nvdev, NULL);
+	if (ret == 0) {
+		netif_device_attach(ndev);
+		goto out;
+	}
+
+	/* fallback to only primary channel */
+	reopen = netvsc_subchan_opened(nvdev);
+	netvsc_drop_channels(nvdev, 1);
+	if (reopen) {
+		dev_info->num_chn = 1;
+		ret = __netvsc_detach(ndev, nvdev);
+		if (!ret)
+			ret = netvsc_attach(ndev, dev_info);
+		if (ret)
+			netdev_err(ndev, "unable to set up one channel: %d\n",
+				   ret);
+	}
+out:
+	netvsc_devinfo_put(dev_info);
+}
+
 static int netvsc_set_channels(struct net_device *net,
 			       struct ethtool_channels *channels)
 {
diff --git a/drivers/net/hyperv/rndis_filter.c b/drivers/net/hyperv/rndis_filter.c
index bb0fde6487f85..d9857fa708e84 100644
--- a/drivers/net/hyperv/rndis_filter.c
+++ b/drivers/net/hyperv/rndis_filter.c
@@ -1272,6 +1272,8 @@ static void netvsc_sc_open(struct vmbus_channel *new_sc)
 		netif_queue_set_napi(ndev, chn_index, NETDEV_QUEUE_TYPE_RX,
 				     NULL);
 		napi_disable(&nvchan->napi);
+	} else {
+		nvchan->opened = true;
 	}
 
 	if (atomic_inc_return(&nvscdev->open_chn) ==
@@ -1291,7 +1293,7 @@ int rndis_set_subchannel(struct net_device *ndev,
 	struct net_device_context *ndev_ctx = netdev_priv(ndev);
 	struct hv_device *hv_dev = ndev_ctx->device_ctx;
 	struct rndis_device *rdev = nvdev->extension;
-	u32 num_subchn;
+	u32 num_subchn, opened = 0;
 	int i, ret;
 
 	ASSERT_RTNL();
@@ -1331,6 +1333,30 @@ int rndis_set_subchannel(struct net_device *ndev,
 	wait_event(nvdev->subchan_open,
 		   atomic_read(&nvdev->open_chn) == nvdev->num_chn);
 
+	/* Pairs with atomic_inc_return() in netvsc_sc_open() */
+	smp_rmb();
+
+	/* open_chn also counts the sub channels that failed to open */
+	for (i = 1; i < nvdev->num_chn; i++) {
+		if (nvdev->chan_table[i].opened)
+			opened++;
+	}
+	if (opened != nvdev->num_chn - 1) {
+		netdev_warn(ndev, "%u of %u sub channels opened, using one queue\n",
+			    opened, nvdev->num_chn - 1);
+		for (i = 1; i < nvdev->num_chn; i++) {
+			if (!nvdev->chan_table[i].opened)
+				continue;
+
+			netif_queue_set_napi(ndev, i, NETDEV_QUEUE_TYPE_TX,
+					     NULL);
+			netif_queue_set_napi(ndev, i, NETDEV_QUEUE_TYPE_RX,
+					     NULL);
+			napi_disable(&nvdev->chan_table[i].napi);
+		}
+		return -EIO;
+	}
+
 	for (i = 0; i < VRSS_SEND_TAB_SIZE; i++)
 		ndev_ctx->tx_table[i] = i % nvdev->num_chn;
 
-- 
2.53.0

