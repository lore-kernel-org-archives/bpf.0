Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=111.22.67.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797084437;
	b=PKw3qPqszu/tWy7EvO2CNQMo3guvo+rzHaxqaInLgtWE3ienEeCrXv00l4SKFj4MiON7
	 5DXpeuxwPJhMbsn09YYlj6GJ3BvSm+PKrk8HQHJygb6CGngAvhg+lG5qAITny+SMoq9sq
	 5lKJAzS7QLvG9YAKKjbUpqaVKr7WVgdgJL7KcOo/yg+vQbhi4AA6XUGaKwhqhNuTteyn+
	 CdrxOZVe/VG2MuZDZnsKvzPZGyfofSpr148SyMKXRuHNG6WTD81/TYj2flcLCKC+1JTI8
	 +xUwjw+4kdE3CdjfQs8JCPqpyxmhRtWyIrQxjXM3QQL1ZCBO/hmjF/zp1PwMXKWtNMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797084437;
	h=DMARC-Filter:DKIM-Signature:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:
	 X-RM-TRANSID:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:X-RM-TRANSID:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=A3U69c6FHx+piED4/hVW4881RjW6GDgMCF6ZfcJaDFs=;
	b=kyYeM7cboy5idv3+Q5KcFOAsIUgHocTRXUJyqySTGaKpDS8EzZqGjNF2xQ/P+DQlF9ph
	 Ej79S/J9mtQPORCblrgUdzIh58FJdT0VAY2z8537hkYcqMLy/QbT9XdLrmFtfwZx2Ggf8
	 gkyXMyMUy0vLjYMLIrubut49xWukfNYUdNoumKzMuTJWPqBM6VW9Mc3+q+Js8Oa8KydiJ
	 vTsbiSkjJ0yVe4faaRu/Vq8duZLAXs3OO3qlOXmHviNat5LzgnXWqIsn5T/VzqNvIL1R4
	 hxlGyBVKrFz8z/oZksChYTVocgLmIk7hPtSxQHaSkobixnuAaK5s1TWtvvHQm5xnftw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cmss.chinamobile.com;
	spf=pass smtp.mailfrom=cmss.chinamobile.com;
	dkim=pass header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=Cimxwwhb;
	arc=none smtp.remote-ip=111.22.67.137
Received: from cmccmta4.chinamobile.com (cmccmta4.chinamobile.com [111.22.67.137])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 39CD7606A33F;
	Sat, 12 Dec 2026 14:07:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39CD7606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=Cimxwwhb
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=cmss.chinamobile.com; s=default; l=0;
	h=from:subject:message-id:to:cc:mime-version;
	bh=47DEQpj8HBSa+/TImW+5JCeuQeRkm5NMpJWZG3hSuFU=;
	b=Cimxwwhb25qEoLlcPIpt909anqBIn2VfFhZS9aIVqfFfxdfVtrGbz4XxE+11Ri9P/tEVCqWzetY7M
	 biQauesbsgrvFOU8+m2hv26WrHi0DcAdLEL0JBWgJANDf2pAjGhG8amXmSBiCeiVZUvOpP0r32Z0MH
	 QfToErIWq+/TaQUc=
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from spf.mail.chinamobile.com (unknown[10.188.0.87])
	by rmmx-syy-dmz-app08-12008 (RichMail) with SMTP id 2ee86b1d5501ace-8dfd7;
	Sat, 12 Dec 2026 22:06:57 +0800 (CST)
X-RM-TRANSID:2ee86b1d5501ace-8dfd7
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from  (unknown[8.153.199.75])
	by rmsmtp-syy-appsvr09-12009 (RichMail) with SMTP id 2ee96b1d54f1c17-de731;
	Sat, 12 Dec 2026 22:06:57 +0800 (CST)
X-RM-TRANSID:2ee96b1d54f1c17-de731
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
Subject: [PATCH net v2 2/3] virtio_net: restore the VLAN filter table on resume
Date: Sat, 12 Dec 2026 06:06:40 -0800
Message-ID: <20261212140643.47640-3-yanhaishuang@cmss.chinamobile.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261212140643.47640-1-yanhaishuang@cmss.chinamobile.com>
References: <20261212140643.47640-1-yanhaishuang@cmss.chinamobile.com>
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

Push the 802.1Q VLAN IDs again with vlan_get_rx_ctag_filter_info().
It needs the device present, so attach it before dropping RTNL; this
also stops a VLAN deleted right after resume from staying in the table.

Found by code review and reproduced in QEMU: after an s2idle cycle, ARP
on VLAN 100 got no reply. With the fix all are answered, also with eth0
down during suspend and with S3 and hibernation, and an 802.1ad VLAN is
not added. The virtio_net selftest passes.

Fixes: 0741bcb5584f ("virtio: net: Add freeze, restore handlers to support S4")
Cc: stable@vger.kernel.org
Signed-off-by: Haishuang Yan <yanhaishuang@cmss.chinamobile.com>
---
 drivers/net/virtio_net.c | 15 +++++++++++----
 1 file changed, 11 insertions(+), 4 deletions(-)

diff --git a/drivers/net/virtio_net.c b/drivers/net/virtio_net.c
index cb336f9cc5b3..fea8ce256eed 100644
--- a/drivers/net/virtio_net.c
+++ b/drivers/net/virtio_net.c
@@ -5826,16 +5826,23 @@ static int virtnet_restore_up(struct virtio_device *vdev)
 
 	virtnet_send_mac_address(vi, vi->dev->dev_addr);
 
-	if (netif_running(vi->dev))
+	if (netif_running(vi->dev)) {
 		err = virtnet_open(vi->dev);
-	rtnl_unlock();
-	if (err)
-		goto err_destroy_pools;
+		if (err) {
+			rtnl_unlock();
+			goto err_destroy_pools;
+		}
+	}
 
 	netif_tx_lock_bh(vi->dev);
 	netif_device_attach(vi->dev);
 	netif_tx_unlock_bh(vi->dev);
 
+	/* Needs netif_device_present(), so do it after attaching */
+	if (vlan_get_rx_ctag_filter_info(vi->dev))
+		netdev_warn(vi->dev, "Failed to restore VLAN filters\n");
+	rtnl_unlock();
+
 	enable_rx_mode_work(vi);
 	return 0;
 
-- 
2.43.0



