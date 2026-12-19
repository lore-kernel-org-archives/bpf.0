Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797711426;
	b=QbEnSBK1BDhmla7BsO0dPOc2WoxdTgXIlyepjpY2vxwWId41cD6DHV+G4v5tOYYuMylg
	 Elrv8YQIguJ3CTcaDI2C0DgELgAhgn8TNgS+En3EWO8MtnV0EDS6IBpQr4k5xKhdZ37Ay
	 97Xuzp7Hf5HUKdORXrrZ3n+Wa+B/SUeLvR5m76ss1LEiW3kAYNo/Tx+2h9K2/b55K4ykN
	 0P1F1/f3Ts6dnPYRzjXMjzLPL79/H8sCQxGM3ILs5TREZC8TJbHNdu44LsmyVPnvAJhQY
	 Kdo9BxqhApgPqdCzinGy8CEdwi7uuB0bwxoP8zZoQG7EbwFhlTPdBRfGubo25xwAlCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797711426;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ekrpt/yyaq5E5ajbp3Ewht6QjNiOFPfWZ53bPTO8zj0=;
	b=5fiE2IvnsE6qfjRJVNPqQOZhxHozgzL5vaE6LJ0+CdM8jydW0f46Z0V0RG4Ifcjppsmo
	 mXeEzctTkkr9wVJwJJgMUCC2Xp1IdgfxVP8FF0auzK66TOwElTNHpijC+2BjARHl5XJil
	 Xl9jQ/GCljLXH1LhrfI+n6bbkHN76gimrQYGeWIw1Q8wQ3gTTo/Dr3CEA+ZYAF8vIRADK
	 o4sdHKQeIU+ayNA7DQtYvqof4SCzHun43a7G1W+FXcBoj2PtyLkhK20oeTL1S8p5Agmup
	 PHKvf1TgkUUvb45GHBNEr+FIejCKmStEyx8u+H6REZf2dz5F53RG97d8TCGQOOvrQVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=oKlosGPO;
	arc=none smtp.remote-ip=209.85.218.45
Received: from mail-ej1-f45.google.com (mail-ej1-f45.google.com [209.85.218.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D35C606A691
	for <bpf@vger.kernel.org>; Sat, 19 Dec 2026 20:17:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9D35C606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=oKlosGPO
Received: by mail-ej1-f45.google.com with SMTP id a640c23a62f3a-c59a1620ef2so71572466b.1
        for <bpf@vger.kernel.org>; Sat, 19 Dec 2026 12:17:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797711424; x=1798316224; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ekrpt/yyaq5E5ajbp3Ewht6QjNiOFPfWZ53bPTO8zj0=;
        b=oKlosGPOvbDSnVXg/UZpa7D6HNSmqU1kKUgMlIukR+bse5cz0RQkPVadFn/7o7rrqB
         np4r3E7jEEDTZVijiT3erQiYPnax/b9Ntd7QMV4WKKY+S2wNFGgPWuF2vnoKIGhCAres
         g0CFN0QHyeKZdECeLCOq27pf25XNSgogFMg5Nq8jmQ2s1k8e7gcR3O/1SauY2oV7Zj1g
         6WfwXKtF2NOweTpiBVktdFdxf5mDYA827Cx1MEqTxAlwzW0T3lkp3ijgkHGzMFUtg5KN
         07m4jqGzjHikpH7fgRlyrW26pL7zGKDmKd/d40Q/jgDgVNBqBmFudlTP/BqFX0CoUoF0
         pTtw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797711424; x=1798316224;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ekrpt/yyaq5E5ajbp3Ewht6QjNiOFPfWZ53bPTO8zj0=;
        b=neTP4nh09mQSemNOIclSdln+UnWakbpyUCXx0wazlmg9j40wL7kC9OBq7MBZG3igYu
         Ia+5o/w8Tc6eHFX7NhnZ5ungslzRpZGH2sQzZIWfU1rHy8X6zO9bdT8fo54B0yDHQa9p
         lWKW0hcfXd9zv+xjcLPnBJi4E0ijQq9aFijlIsXTyRer4nRWHtXpBAyzuXUNN7qWyS7i
         e7lHvvyFK8hWsQmN7v//nVRRs6JL9ByjK4DhVxD1PwGQoX8KOvwVBOvR+4re5SGCQA8/
         QbDo3g7BgHgSghj+lIZgmZDAD9C6gTXY365DS32RqKglIcKhdg5dWS62CZ60JshpcRZK
         7iMw==
X-Forwarded-Encrypted: i=1; AL+hErGVswiIPyQsobjFTAWAY/ty4ghIzuJhxAqPfLj6STZDSgMBl1UJNYD+wNbaTPsvNuAIRXM=@vger.kernel.org
X-Gm-Message-State: AB4q+uG9XBWqE9YqFvsQ42RNTK66ZacUHflfzHAqVNu2+cVm0CQEuZ/t
	fJRHRnpo0ApxU2qXNvx2yeGMmIX+bHbKfmIkauw7kc4HE52s/JjhAo5kIHHY1zLRZw==
X-Gm-Gg: AZFdTZd6EJGnUlmZMLfNuJ988XYde1jCl6OSFVG8HUoBZBDAeIfHOblfiKyYgl0sAXG
	9PKFF4dE7Y8uV8NY/E/x9XU/s5xthny1mzzSuK3X7ymNgqqewm6MAbeHBCE0UmghW1YR7BUB7P/
	opU07JSK4YSV2PguTT/cuVwZcHzVzpjQ3ZuCsN6NIGcGkEn5e/YI15n0mZ925059Umiys64RtMk
	XnMXU4bfgDJwu9U5GBdCEG/tm9mdUhG7ucZErm+oP9UtYVldaWdpCHFCq/SmlMrT7bERXVgEgGF
	ubi5ke/pL1APXvbxP6Sze64ehv4sJ8n4AZ6YaZ5e5pszqtlsHWeFuaScD8BmkpGJpo/hWdQF4cP
	9sZ2xy205Pd7dY/nzdEQWRmnD8k6CPCNN+Ct9+64VhXrZgHF29wZbkRlvsmyFIBd8CVOWv89MoY
	XAtQB6ZO5aoHhZSOp9RmZhrUeApNfdkhElIDott/wnJ48EbQXTtedLZTroN/tiL5HNmvBVDyHUD
	ukhqNLbz7agvoWeq9SlHBlJRCAhpPTE+s5xfwWGNhoLxnAM8Ky08k+OLJApuFthhWSX7EGg78bw
	VxSJJ6eB953p2NPCqK1H7vAjf2WQx7jE2TQNy7eCD8VSGv1ye7w/F/0Rccy8ZSfaDE+MbB7kkLN
	SHRdUBSV2Htf7CNj3qcw1AN4ZfQpRXyyjXOmRsJSE23h35N1nVSUqUc6OD1nf0DCZNPqejtACjU
	LNPpUGS31TJ1WOMRxGA+VZLph82GGFuOqF2B+aiwpIBcWFXrJRK2qaAwIzREn7U9TitclGlh4Ze
	FLtIE5YUikH4EXRgpyqtURvabmiVCh5P243ZKIRwKfTpnM5flQ2nXGVK9Ut6ZEZv81/J8CbKYPk
	mV+DY+qLao5J1B1CFqQBshUQewbc3JpFzh4=
X-Received: by 2002:a17:907:3e0f:b0:c56:42e0:c2db with SMTP id a640c23a62f3a-c599c79c695mr132664566b.44.1797711423929;
        Sat, 19 Dec 2026 12:17:03 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([185.152.146.51])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a633975sm58060866b.54.2026.12.19.12.17.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 12:17:03 -0800 (PST)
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
Subject: [PATCH net v3 1/3] hv_netvsc: delete the NAPIs of the channels a lower count drops
Date: Sat, 19 Dec 2026 21:16:59 +0100
Message-ID: <20261219201701.1672758-2-julius@bairaktaris.de>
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

rndis_filter_device_add() adds a NAPI for every channel it asks the host
for and fills the RSS indirection table for that count. When the count
is lowered afterwards (the host grants fewer sub channels, netvsc_detach()
cancels a pending subchan_work, the fallback in netvsc_attach()), the
NAPIs above it stay: netvsc_device_remove() deletes only num_chn of
them, and the others are left on the napi_list of the net_device after
their netvsc_device is freed. The indirection table keeps entries for
queues that do not exist, and an XDP program attached while
subchan_work was pending keeps the references it took for the dropped
channels.

netvsc_detach() also misses the case where subchan_work was running and
failed rtnl_trylock() because the caller holds RTNL: the cancel drops its
requeue and cancel_work_sync() returns false, so num_chn stays at the
requested count while the sub channels never opened. If the device is
up, netvsc_wait_until_empty() then waits forever in napi_synchronize()
on a NAPI that was never enabled, with RTNL held.

Add netvsc_drop_channels(), which lowers num_chn, deletes the NAPIs
above it and puts their program references, and use it wherever num_chn
is lowered. num_chn goes down first, as netvsc_sc_open() checks offers
against it without RTNL. In netvsc_detach(), drop to one channel when
open_chn is below num_chn: setting up the sub channels, and every
fallback from it, leaves open_chn >= num_chn. Fill the indirection table
in rndis_set_subchannel() once the count is final; until then it is all
zeros, which points every entry at the primary channel.

Fixes: 8195b1396ec8 ("hv_netvsc: fix deadlock on hotplug")
Fixes: 3ffe64f1a641 ("hv_netvsc: split sub-channel setup into async and sync")
Fixes: 7b2ee50c0cd5 ("hv_netvsc: common detach logic")
Fixes: 351e1581395f ("hv_netvsc: Add XDP support")
Reported-by: Aditya Garg <gargaditya@linux.microsoft.com>
Closes: https://lore.kernel.org/netdev/93b9f942-2d5b-414b-82ed-973cbebce681@linux.microsoft.com/
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
v3:
- drop to one channel in netvsc_detach() when open_chn is below num_chn,
  not only when cancel_work_sync() returned true, which it does not when
  the work was running and failed rtnl_trylock() (Aditya Garg)
- netvsc_drop_channels() also puts the XDP program references of the
  channels it drops, so no path that lowers num_chn leaks them (Aditya
  Garg)
- netvsc_drop_channels() lowers num_chn before the NAPI deletes and
  waits for one RCU grace period for all of them (Sashiko)
v2: https://lore.kernel.org/netdev/20261218155018.993217-2-julius@bairaktaris.de/

 drivers/net/hyperv/hyperv_net.h   |  1 +
 drivers/net/hyperv/netvsc.c       | 41 +++++++++++++++++++++++++++----
 drivers/net/hyperv/netvsc_drv.c   | 14 ++++++++---
 drivers/net/hyperv/rndis_filter.c | 24 +++++++++---------
 4 files changed, 61 insertions(+), 19 deletions(-)

diff --git a/drivers/net/hyperv/hyperv_net.h b/drivers/net/hyperv/hyperv_net.h
index 4841367fdab2f..c6033c4a8fb64 100644
--- a/drivers/net/hyperv/hyperv_net.h
+++ b/drivers/net/hyperv/hyperv_net.h
@@ -226,6 +226,7 @@ struct netvsc_device *netvsc_device_add(struct hv_device *device,
 					const struct netvsc_device_info *info);
 int netvsc_alloc_recv_comp_ring(struct netvsc_device *net_device, u32 q_idx);
 void netvsc_device_remove(struct hv_device *device);
+void netvsc_drop_channels(struct netvsc_device *nvdev, u32 num_chn);
 int netvsc_send(struct net_device *net,
 		struct hv_netvsc_packet *packet,
 		struct rndis_message *rndis_msg,
diff --git a/drivers/net/hyperv/netvsc.c b/drivers/net/hyperv/netvsc.c
index fc6548b16c91e..2e247c505d73b 100644
--- a/drivers/net/hyperv/netvsc.c
+++ b/drivers/net/hyperv/netvsc.c
@@ -93,6 +93,40 @@ int netvsc_switch_datapath(struct net_device *ndev, bool vf)
 	return 0;
 }
 
+/**
+ * netvsc_drop_channels - lower the channel count of a netvsc device
+ * @nvdev: the netvsc device
+ * @num_chn: the new channel count, at most @nvdev->num_chn
+ *
+ * Deletes the NAPIs of the dropped channels, which must not be enabled, and
+ * puts their XDP program references.
+ *
+ * Context: RTNL held.
+ */
+void netvsc_drop_channels(struct netvsc_device *nvdev, u32 num_chn)
+{
+	u32 i, old_num_chn = nvdev->num_chn;
+	struct bpf_prog *prog;
+
+	if (num_chn >= old_num_chn)
+		return;
+
+	/* netvsc_sc_open() checks the channel index against it */
+	WRITE_ONCE(nvdev->num_chn, num_chn);
+
+	for (i = num_chn; i < old_num_chn; i++) {
+		prog = rtnl_dereference(nvdev->chan_table[i].bpf_prog);
+		if (prog) {
+			RCU_INIT_POINTER(nvdev->chan_table[i].bpf_prog, NULL);
+			bpf_prog_put(prog);
+		}
+
+		__netif_napi_del(&nvdev->chan_table[i].napi);
+	}
+
+	synchronize_net();
+}
+
 /* Worker to setup sub channels on initial setup
  * Initial hotplug event occurs in softirq context
  * and can't wait for channels.
@@ -102,7 +136,7 @@ static void netvsc_subchan_work(struct work_struct *w)
 	struct netvsc_device *nvdev =
 		container_of(w, struct netvsc_device, subchan_work);
 	struct rndis_device *rdev;
-	int i, ret;
+	int ret;
 
 	/* Avoid deadlock with device removal already under RTNL */
 	if (!rtnl_trylock()) {
@@ -117,11 +151,8 @@ static void netvsc_subchan_work(struct work_struct *w)
 			netif_device_attach(rdev->ndev);
 		} else {
 			/* fallback to only primary channel */
-			for (i = 1; i < nvdev->num_chn; i++)
-				netif_napi_del(&nvdev->chan_table[i].napi);
-
+			netvsc_drop_channels(nvdev, 1);
 			nvdev->max_chn = 1;
-			nvdev->num_chn = 1;
 		}
 	}
 
diff --git a/drivers/net/hyperv/netvsc_drv.c b/drivers/net/hyperv/netvsc_drv.c
index 1d43c73fd73f1..2a218ef856710 100644
--- a/drivers/net/hyperv/netvsc_drv.c
+++ b/drivers/net/hyperv/netvsc_drv.c
@@ -984,8 +984,16 @@ static int netvsc_detach(struct net_device *ndev,
 	int ret;
 
 	/* Don't try continuing to try and setup sub channels */
-	if (cancel_work_sync(&nvdev->subchan_work))
-		nvdev->num_chn = 1;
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
 
 	netvsc_xdp_set(ndev, NULL, NULL, nvdev);
 
@@ -1034,8 +1042,8 @@ static int netvsc_attach(struct net_device *ndev,
 
 		/* if unavailable, just proceed with one queue */
 		if (ret) {
+			netvsc_drop_channels(nvdev, 1);
 			nvdev->max_chn = 1;
-			nvdev->num_chn = 1;
 		}
 	}
 
diff --git a/drivers/net/hyperv/rndis_filter.c b/drivers/net/hyperv/rndis_filter.c
index 9622513275069..dc0ec780b068c 100644
--- a/drivers/net/hyperv/rndis_filter.c
+++ b/drivers/net/hyperv/rndis_filter.c
@@ -1234,7 +1234,7 @@ static void netvsc_sc_open(struct vmbus_channel *new_sc)
 	 * new device is being setup and waiting on the channel_init_wait.
 	 */
 	nvscdev = rcu_dereference_raw(ndev_ctx->nvdev);
-	if (!nvscdev || chn_index >= nvscdev->num_chn)
+	if (!nvscdev || chn_index >= READ_ONCE(nvscdev->num_chn))
 		return;
 
 	nvchan = nvscdev->chan_table + chn_index;
@@ -1274,7 +1274,8 @@ static void netvsc_sc_open(struct vmbus_channel *new_sc)
 		napi_disable(&nvchan->napi);
 	}
 
-	if (atomic_inc_return(&nvscdev->open_chn) == nvscdev->num_chn)
+	if (atomic_inc_return(&nvscdev->open_chn) ==
+	    READ_ONCE(nvscdev->num_chn))
 		wake_up(&nvscdev->subchan_open);
 }
 
@@ -1290,6 +1291,7 @@ int rndis_set_subchannel(struct net_device *ndev,
 	struct net_device_context *ndev_ctx = netdev_priv(ndev);
 	struct hv_device *hv_dev = ndev_ctx->device_ctx;
 	struct rndis_device *rdev = nvdev->extension;
+	u32 num_subchn;
 	int i, ret;
 
 	ASSERT_RTNL();
@@ -1318,12 +1320,12 @@ int rndis_set_subchannel(struct net_device *ndev,
 	}
 
 	/* Check that number of allocated sub channel is within the expected range */
-	if (init_packet->msg.v5_msg.subchn_comp.num_subchannels > nvdev->num_chn - 1) {
+	num_subchn = init_packet->msg.v5_msg.subchn_comp.num_subchannels;
+	if (num_subchn > nvdev->num_chn - 1) {
 		netdev_err(ndev, "invalid number of allocated sub channel\n");
 		return -EINVAL;
 	}
-	nvdev->num_chn = 1 +
-		init_packet->msg.v5_msg.subchn_comp.num_subchannels;
+	netvsc_drop_channels(nvdev, 1 + num_subchn);
 
 	/* wait for all sub channels to open */
 	wait_event(nvdev->subchan_open,
@@ -1332,6 +1334,12 @@ int rndis_set_subchannel(struct net_device *ndev,
 	for (i = 0; i < VRSS_SEND_TAB_SIZE; i++)
 		ndev_ctx->tx_table[i] = i % nvdev->num_chn;
 
+	if (!netif_is_rxfh_configured(ndev)) {
+		for (i = 0; i < ndev_ctx->rx_table_sz; i++)
+			ndev_ctx->rx_table[i] =
+				ethtool_rxfh_indir_default(i, nvdev->num_chn);
+	}
+
 	/* ignore failures from setting rss parameters, still have channels */
 	if (dev_info)
 		rndis_filter_set_rss_param(rdev, dev_info->rss_key);
@@ -1570,12 +1578,6 @@ struct netvsc_device *rndis_filter_device_add(struct hv_device *dev,
 	/* We will use the given number of channels if available. */
 	net_device->num_chn = min(net_device->max_chn, device_info->num_chn);
 
-	if (!netif_is_rxfh_configured(net)) {
-		for (i = 0; i < ndc->rx_table_sz; i++)
-			ndc->rx_table[i] = ethtool_rxfh_indir_default(
-						i, net_device->num_chn);
-	}
-
 	atomic_set(&net_device->open_chn, 1);
 	vmbus_set_sc_create_callback(dev->channel, netvsc_sc_open);
 
-- 
2.53.0

