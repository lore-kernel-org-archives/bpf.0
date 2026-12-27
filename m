Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=111.22.67.151
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798338551;
	b=D0qsk8bENQSN50H6M6VDAYi+rgeweks3enklwG7cMPFS6WzMxafzso9MOgVeZUghG3y3
	 9n+kitPcoSG0aZgkZ9LkVZDTOhHhKczpRui+iqC2v1Zy4dmPU3QUhnm7Pjy0gJ9YpvSyu
	 xHDIry8HZa2eULt/4bn4GpbWqrFSgb9JjeSG7YR/1KxklLXcQ/LeiDbj3Ep8W2JJjENRx
	 ko97dJf3E+z04ShfVg36O/oXhp8z+55qh8RXwIItzylpIhhjEnmqz8VxkAG69ev+hbPbv
	 HoOKhcwuevP2UVH5/jJaFkpDEMCEhFx5lTl7fqDd1vyOcxZMeh3IBxSuw7Yv0OTDmaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798338551;
	h=DMARC-Filter:DKIM-Signature:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:
	 X-RM-TRANSID:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:X-RM-TRANSID:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=DXg8CZGZDJi0kC24J2sV/fp6qDe/H8pTaqy7fod1/LI=;
	b=BaJ1DBdx8u/3u60RzXHLRuDvGEvcWQifBYlHcZWO4mC3vU4yOG6/5vlnTqwm+oqkCJf+
	 NC+d52W5NHGJgR67hkIH+ghBH4KQPD4oY2oDvdiWsdgKRL3xgwKDi6P/P1/z6b/Ckbi31
	 QFgsEFRcMF69sbJBbcCjHCx+b65oXHxpRcy5iIhbs8unMbXRM4j98eOItPq6qI5Rxh3G5
	 Wq/ZikHIjN/FZ/yseWZ0C9CT6M/xFikqstqiHu5WtbxVO9CXtoJXK8Ot8pNMLMS5a9rIo
	 c1fkR1OonV6iCZ319YEzwRWSulXoJ44BhU4hkyhQKFxYg/KNF1h3NHuM4pXVZR4812g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cmss.chinamobile.com;
	spf=pass smtp.mailfrom=cmss.chinamobile.com;
	dkim=pass header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b="CD/WNqe0";
	arc=none smtp.remote-ip=111.22.67.151
Received: from cmccmta8.chinamobile.com (cmccmta8.chinamobile.com [111.22.67.151])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 61612606A31F;
	Sun, 27 Dec 2026 02:29:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 61612606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=CD/WNqe0
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=cmss.chinamobile.com; s=default; l=0;
	h=from:subject:message-id:to:cc:mime-version;
	bh=47DEQpj8HBSa+/TImW+5JCeuQeRkm5NMpJWZG3hSuFU=;
	b=CD/WNqe0MKB9M16iVe+bh4Y6mDhIz8MpSv+8q5xuLDDLR6SuYgN2EAV2l6NVSGBflH/X0Yjk9taPW
	 EWi0SOXC/dF+FwBCoPf08Jjui6mkX7VJRu4gxtug/F1V32Wh6hrchsAvecia55UIWnZCVd1YQ6T1pF
	 GZfeEbYpE/pYbSOg=
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from spf.mail.chinamobile.com (unknown[10.188.0.87])
	by rmmx-syy-dmz-app02-12002 (RichMail) with SMTP id 2ee26b3077de2ba-a9f9f;
	Sun, 27 Dec 2026 10:29:01 +0800 (CST)
X-RM-TRANSID:2ee26b3077de2ba-a9f9f
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from  (unknown[8.153.199.75])
	by rmsmtp-syy-appsvr05-12005 (RichMail) with SMTP id 2ee56b3077e4b86-11946;
	Sun, 27 Dec 2026 10:29:00 +0800 (CST)
X-RM-TRANSID:2ee56b3077e4b86-11946
From: Haishuang Yan <yanhaishuang@cmss.chinamobile.com>
To: netdev@vger.kernel.org
Cc: "Michael S . Tsirkin" <mst@redhat.com>,
	Jason Wang <jasowangio@gmail.com>,
	=?UTF-8?q?Eugenio=20P=C3=A9rez?= <eperezma@redhat.com>,
	Xuan Zhuo <xuanzhuo@linux.alibaba.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Jesper Dangaard Brouer <hawk@kernel.org>,
	John Fastabend <john.fastabend@gmail.com>,
	Stanislav Fomichev <sdf@fomichev.me>,
	Kees Cook <kees@kernel.org>,
	Jiaming Fan <fan.jiaming@hotmail.com>,
	virtualization@lists.linux.dev,
	bpf@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH net v6 1/3] virtio_net: restore the MAC address on resume
Date: Sat, 26 Dec 2026 18:28:50 -0800
Message-ID: <20261227022852.12286-2-yanhaishuang@cmss.chinamobile.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261227022852.12286-1-yanhaishuang@cmss.chinamobile.com>
References: <20261227022852.12286-1-yanhaishuang@cmss.chinamobile.com>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Suspend resets the device, which puts its MAC address back to the
default. virtnet_restore() doesn't send the user's address again, so
the device drops unicast packets for the interface. Since commit
123470748205 ("virtio_net: atomically disable rx mode work") this shows
up right after resume; before, QEMU's device stayed promiscuous until
the next rx mode update and hid it.

Send the address again before the queues are enabled, using a helper
split out of virtnet_set_mac_address().

Found by code review and reproduced in QEMU: after setting a new MAC
and an s2idle cycle, unicast ARP requests got no reply. With the fix
all are answered, also with S3, hibernation and legacy devices with and
without VIRTIO_NET_F_CTRL_MAC_ADDR. The virtio_net selftest passes.

Fixes: 0741bcb5584f ("virtio: net: Add freeze, restore handlers to support S4")
Cc: stable@vger.kernel.org
Acked-by: Eugenio Pérez <eperezma@redhat.com>
Tested-by: Kees Cook <kees@kernel.org>
Signed-off-by: Haishuang Yan <yanhaishuang@cmss.chinamobile.com>
---
 drivers/net/virtio_net.c | 63 +++++++++++++++++++++++-----------------
 1 file changed, 37 insertions(+), 26 deletions(-)

diff --git a/drivers/net/virtio_net.c b/drivers/net/virtio_net.c
index 5eef2c315963..1fab45cd8c5d 100644
--- a/drivers/net/virtio_net.c
+++ b/drivers/net/virtio_net.c
@@ -3669,45 +3669,54 @@ static bool virtnet_send_command(struct virtnet_info *vi, u8 class, u8 cmd,
 	return virtnet_send_command_reply(vi, class, cmd, out, NULL);
 }
 
-static int virtnet_set_mac_address(struct net_device *dev, void *p)
+static int virtnet_send_mac_address(struct virtnet_info *vi, const u8 *addr)
 {
-	struct virtnet_info *vi = netdev_priv(dev);
 	struct virtio_device *vdev = vi->vdev;
-	int ret;
-	struct sockaddr *addr;
 	struct scatterlist sg;
 
-	if (virtio_has_feature(vi->vdev, VIRTIO_NET_F_STANDBY))
-		return -EOPNOTSUPP;
-
-	addr = kmemdup(p, sizeof(*addr), GFP_KERNEL);
-	if (!addr)
-		return -ENOMEM;
-
-	ret = eth_prepare_mac_addr_change(dev, addr);
-	if (ret)
-		goto out;
-
 	if (virtio_has_feature(vdev, VIRTIO_NET_F_CTRL_MAC_ADDR)) {
-		sg_init_one(&sg, addr->sa_data, dev->addr_len);
+		sg_init_one(&sg, addr, ETH_ALEN);
 		if (!virtnet_send_command(vi, VIRTIO_NET_CTRL_MAC,
 					  VIRTIO_NET_CTRL_MAC_ADDR_SET, &sg)) {
 			dev_warn(&vdev->dev,
 				 "Failed to set mac address by vq command.\n");
-			ret = -EINVAL;
-			goto out;
+			return -EINVAL;
 		}
 	} else if (virtio_has_feature(vdev, VIRTIO_NET_F_MAC) &&
 		   !virtio_has_feature(vdev, VIRTIO_F_VERSION_1)) {
 		unsigned int i;
 
 		/* Naturally, this has an atomicity problem. */
-		for (i = 0; i < dev->addr_len; i++)
+		for (i = 0; i < ETH_ALEN; i++)
 			virtio_cwrite8(vdev,
 				       offsetof(struct virtio_net_config, mac) +
-				       i, addr->sa_data[i]);
+				       i, addr[i]);
 	}
 
+	return 0;
+}
+
+static int virtnet_set_mac_address(struct net_device *dev, void *p)
+{
+	struct virtnet_info *vi = netdev_priv(dev);
+	int ret;
+	struct sockaddr *addr;
+
+	if (virtio_has_feature(vi->vdev, VIRTIO_NET_F_STANDBY))
+		return -EOPNOTSUPP;
+
+	addr = kmemdup(p, sizeof(*addr), GFP_KERNEL);
+	if (!addr)
+		return -ENOMEM;
+
+	ret = eth_prepare_mac_addr_change(dev, addr);
+	if (ret)
+		goto out;
+
+	ret = virtnet_send_mac_address(vi, addr->sa_data);
+	if (ret)
+		goto out;
+
 	eth_commit_mac_addr_change(dev, p);
 	ret = 0;
 
@@ -5830,13 +5839,15 @@ static int virtnet_restore_up(struct virtio_device *vdev)
 
 	virtio_device_ready(vdev);
 
-	if (netif_running(vi->dev)) {
-		rtnl_lock();
+	rtnl_lock();
+
+	virtnet_send_mac_address(vi, vi->dev->dev_addr);
+
+	if (netif_running(vi->dev))
 		err = virtnet_open(vi->dev);
-		rtnl_unlock();
-		if (err)
-			goto err_destroy_pools;
-	}
+	rtnl_unlock();
+	if (err)
+		goto err_destroy_pools;
 
 	netif_tx_lock_bh(vi->dev);
 	netif_device_attach(vi->dev);
-- 
2.43.0



