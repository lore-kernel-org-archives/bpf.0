Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=111.22.67.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797236776;
	b=YZzQ5khDHO5Bq2stDPGjtFqqJkFiIOCH62dKMwMZJBXytJBCODxFWAwQbofn6HuoUP/f
	 t0gMgLQ/F12XRRGgvX0PUnmHDT45XNwusaw6Ri/vhmdfvfa6M9I1abPsITpb69isw+/BG
	 TlufP/tTfFPkLbPOBW+oCxfIQ5OoHAmZymD6F82EUC4gUUaOGHwwwSgGEDjGMjf4Fbk4h
	 bs9FJtde5DMEmNHyz+ayKidViSAgR7TozYwhbCTaeCSpZQ22Oeh4ovk9SV4gZLWHdPWn9
	 kteQ1E8pg89rvixZkmaq2zwKBJ0u8c+0xc4uQiyEiexmLvoC5qRBQepAlmvROHt3DuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797236776;
	h=DMARC-Filter:DKIM-Signature:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:
	 X-RM-TRANSID:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:X-RM-TRANSID:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=EwmAON2Kyk0GfrH2h5twuMZXpj+JYByCclE8Xd+2bFE=;
	b=H8UG/1RNHUkpg+lMWZdUiYiM1wywycJ+3Pp6fLb88Sh+CWySIF0fC7/GZ2RyoemK45hy
	 g59Htb4yiCvzlsI3U6WtQaDw3fTQpWu72AV34IcMWZ7MBGq409wqhvsLOibn/jX/qFxMg
	 FU6UDXMBEv5J1u4esPT5KIZzYVfB45VZyeVeYqVlqiUE1qgAaW2bPlgJIYxwYHhNSFQZ+
	 RN71xMGNXYN+cmF611luoyx/HBBvufps5XOGU/ET3mToJxTT2cplUhlNy+xKPLuOl/o+D
	 Mo7N25vWvV4qRu4L0Pa8Ms9kwmiDsMrazTtPd86WGQNtP5TVgECqXFQOIQnr3o7L46Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cmss.chinamobile.com;
	spf=pass smtp.mailfrom=cmss.chinamobile.com;
	dkim=pass header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=UHHRWSR4;
	arc=none smtp.remote-ip=111.22.67.137
Received: from cmccmta4.chinamobile.com (cmccmta4.chinamobile.com [111.22.67.137])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 66C52606A327;
	Mon, 14 Dec 2026 08:26:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 66C52606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=UHHRWSR4
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=cmss.chinamobile.com; s=default; l=0;
	h=from:subject:message-id:to:cc:mime-version;
	bh=47DEQpj8HBSa+/TImW+5JCeuQeRkm5NMpJWZG3hSuFU=;
	b=UHHRWSR4tbcFSMPG3K9Tum/wQfiNY/iT6NFdON8CaTj2lqN4nApcQPk/rKXh2InhAiJhMgoPYAfUi
	 ana8Na7BYep5RwbsQ48uwCV754igrZ8hC4zLiXjl8EBX6KtebKXlt3Z3m82k2gjoLoo6fdKmMjz0dy
	 NJWS2c9FB1TCC5JA=
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from spf.mail.chinamobile.com (unknown[10.188.0.87])
	by rmmx-syy-dmz-app08-12008 (RichMail) with SMTP id 2ee86b1fa77be41-9b458;
	Mon, 14 Dec 2026 16:23:23 +0800 (CST)
X-RM-TRANSID:2ee86b1fa77be41-9b458
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from  (unknown[8.153.199.75])
	by rmsmtp-syy-appsvr04-12004 (RichMail) with SMTP id 2ee46b1fa772188-d70e5;
	Mon, 14 Dec 2026 16:23:23 +0800 (CST)
X-RM-TRANSID:2ee46b1fa772188-d70e5
From: Haishuang Yan <yanhaishuang@cmss.chinamobile.com>
To: netdev@vger.kernel.org
Cc: "Michael S. Tsirkin" <mst@redhat.com>,
	Jason Wang <jasowangio@gmail.com>,
	=?UTF-8?q?Eugenio=20P=C3=A9rez?= <eperezma@redhat.com>,
	Xuan Zhuo <xuanzhuo@linux.alibaba.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Jesper Dangaard Brouer <hawk@kernel.org>,
	John Fastabend <john.fastabend@gmail.com>,
	Stanislav Fomichev <sdf@fomichev.me>,
	virtualization@lists.linux.dev,
	bpf@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH net v3 2/3] virtio_net: restore the VLAN filter table on resume
Date: Mon, 14 Dec 2026 00:23:10 -0800
Message-ID: <20261214082314.15115-3-yanhaishuang@cmss.chinamobile.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261214082314.15115-1-yanhaishuang@cmss.chinamobile.com>
References: <20261214082314.15115-1-yanhaishuang@cmss.chinamobile.com>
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

Suspend resets the device, which empties its VLAN filter table, and
virtnet_restore() doesn't add the VLAN IDs again, so the device drops
tagged packets once promiscuous mode is off.

Track the IDs added through ndo_vlan_rx_add_vid() and add them again
before the queues are enabled. The core's VLAN list can't be used: it
is only pushed through 8021q.ko, which a VLAN-filtering bridge does not
load, and it also holds 802.1ad IDs that virtio_net never sees.

Found by code review and reproduced in QEMU: after an s2idle cycle, ARP
on VLAN 100 got no reply. With the fix all are answered.

Fixes: 0741bcb5584f ("virtio: net: Add freeze, restore handlers to support S4")
Cc: stable@vger.kernel.org
Signed-off-by: Haishuang Yan <yanhaishuang@cmss.chinamobile.com>
---
 drivers/net/virtio_net.c | 19 +++++++++++++++++++
 1 file changed, 19 insertions(+)

diff --git a/drivers/net/virtio_net.c b/drivers/net/virtio_net.c
index cb336f9cc5b3..2e854fd7f8b7 100644
--- a/drivers/net/virtio_net.c
+++ b/drivers/net/virtio_net.c
@@ -401,6 +401,9 @@ struct virtnet_info {
 	/* xdp_queue_pairs may be 0, when xdp is already loaded. So add this. */
 	bool xdp_enabled;
 
+	/* VLAN IDs in the device filter table, added again after a reset */
+	unsigned long active_vlans[BITS_TO_LONGS(VLAN_N_VID)];
+
 	/* I like... big packets and I cannot lie! */
 	bool big_packets;
 
@@ -3996,6 +3999,7 @@ static int virtnet_vlan_rx_add_vid(struct net_device *dev,
 	if (!virtnet_send_command(vi, VIRTIO_NET_CTRL_VLAN,
 				  VIRTIO_NET_CTRL_VLAN_ADD, &sg))
 		dev_warn(&dev->dev, "Failed to add VLAN ID %d.\n", vid);
+	set_bit(vid, vi->active_vlans);
 	return 0;
 }
 
@@ -4006,6 +4010,8 @@ static int virtnet_vlan_rx_kill_vid(struct net_device *dev,
 	__virtio16 *_vid __free(kfree) = NULL;
 	struct scatterlist sg;
 
+	clear_bit(vid, vi->active_vlans);
+
 	_vid = kzalloc_obj(*_vid);
 	if (!_vid)
 		return -ENOMEM;
@@ -5807,6 +5813,18 @@ static void virtnet_freeze_down(struct virtio_device *vdev)
 
 static int init_vqs(struct virtnet_info *vi);
 
+static void virtnet_restore_vlans(struct virtnet_info *vi)
+{
+	unsigned int vid;
+
+	for_each_set_bit(vid, vi->active_vlans, VLAN_N_VID) {
+		if (virtnet_vlan_rx_add_vid(vi->dev, htons(ETH_P_8021Q), vid)) {
+			netdev_warn(vi->dev, "Failed to restore VLAN filters\n");
+			return;
+		}
+	}
+}
+
 static int virtnet_restore_up(struct virtio_device *vdev)
 {
 	struct virtnet_info *vi = vdev->priv;
@@ -5825,6 +5843,7 @@ static int virtnet_restore_up(struct virtio_device *vdev)
 	rtnl_lock();
 
 	virtnet_send_mac_address(vi, vi->dev->dev_addr);
+	virtnet_restore_vlans(vi);
 
 	if (netif_running(vi->dev))
 		err = virtnet_open(vi->dev);
-- 
2.43.0



