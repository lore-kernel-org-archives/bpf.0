Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=111.22.67.135
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797084428;
	b=J5LCfsX/tc0XO2dE+sg0rjvB6FSPC1zdGUu8EiD81Ncc+reVGAGGa3AWOYm8oGxe/xf2
	 AZiukkPwhxqYraTrssXpwFdjuBnl8nlkEOvEm3q/AkeK85muucMjB1Mize/hSq++3GmR2
	 fBegwwwgmiORLCGm5Ai20J/Fz5m6gEiNORHq2UtUqLfpTi472+NnB7EvbJepU1xvm3m+L
	 m1FpRgTID4ngP5BA5axq/RNB9EgZUmnHkHTpcGTsxbhr+ls+696NDd2TCOxm5p1HYMXOA
	 hjyn7AQ7wFk2yzuhzDzEs9LPRo6qY18KbYq2Mhx2R4bDmvvxbANWEth7ZycLLF1yLHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797084428;
	h=DMARC-Filter:DKIM-Signature:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:
	 X-RM-TRANSID:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:X-RM-TRANSID:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=AUhp0EzvJFAqITzKcTxBaRu62E7gsoflPhWsXpqbBm8=;
	b=RF0BLeWQ1W96k5qR4+c94fA4SsUmOIjK9xaAJKDCBJMGNGMEScvEzqG9P/37cQ5ScIGh
	 B32UbMERfx3jF8aPpKwd+N2usSGs26ERi2P1hz6XjvRW/0W8vGBOJbAH0/Rvin7tnI1Y6
	 ZLwh+eber0/+dnYVGwwc8a5+6uMoWBdiHPvNBc3RCw7vAcMhAhR7rs8w031tJvSbuykhR
	 liUpxgYMbl1JHCveIQOJ0SvEqVDhHkGCnGdJfk3lyvnCZdmWmbC8cCS5APAOzERz8hh8H
	 KHQ02dCg2xIwm6dTDzrvAUBwg5e2RTW1jSsrzIRCxHc1VIkz0TzwSpHOtG8vIOJwS7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cmss.chinamobile.com;
	spf=pass smtp.mailfrom=cmss.chinamobile.com;
	dkim=pass header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=TVKfhTti;
	arc=none smtp.remote-ip=111.22.67.135
Received: from cmccmta2.chinamobile.com (cmccmta2.chinamobile.com [111.22.67.135])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 47510606A327;
	Sat, 12 Dec 2026 14:07:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47510606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=TVKfhTti
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=cmss.chinamobile.com; s=default; l=0;
	h=from:subject:message-id:to:cc:mime-version;
	bh=47DEQpj8HBSa+/TImW+5JCeuQeRkm5NMpJWZG3hSuFU=;
	b=TVKfhTti7aKUHyzidVKNuDVbk8cJjzUQ3SrEHNQIYdBxooRjslPkCmZ/zC8/zyOMBuuzhS0DJNj60
	 kRfqa2q1rHjD5AdIwXjzie7CZUKPxekwYS0GACXlaIzIuf7MDd6v/bag7mpWnUOV7hqr/b9paQPMLM
	 eoQBd+asiMptkWEE=
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from spf.mail.chinamobile.com (unknown[10.188.0.87])
	by rmmx-syy-dmz-app07-12007 (RichMail) with SMTP id 2ee76b1d5502b29-ee90c;
	Sat, 12 Dec 2026 22:06:58 +0800 (CST)
X-RM-TRANSID:2ee76b1d5502b29-ee90c
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from  (unknown[8.153.199.75])
	by rmsmtp-syy-appsvr09-12009 (RichMail) with SMTP id 2ee96b1d54f1c17-de735;
	Sat, 12 Dec 2026 22:06:58 +0800 (CST)
X-RM-TRANSID:2ee96b1d54f1c17-de735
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
	linux-kernel@vger.kernel.org
Subject: [PATCH net v2 3/3] virtio_net: keep the XDP program across suspend
Date: Sat, 12 Dec 2026 06:06:41 -0800
Message-ID: <20261212140643.47640-4-yanhaishuang@cmss.chinamobile.com>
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

virtnet_freeze() drops the XDP program with the receive queues, and
virtnet_restore() never installs it again. After resume packets bypass
the program, so e.g. an XDP_DROP filter stops dropping. Detaching it
then leaves vi->xdp_enabled set, and "ethtool -K eth0 rx-gro-hw off"
fails with -EBUSY.

Keep a reference to the program at freeze and install it on all queues
before the device is opened at restore. Clear the guest offloads again,
as the reset turned them back on, and drop the queue references if
virtnet_open() fails.

Found by code review and reproduced in QEMU. With the fix, XDP_DROP
still drops and XDP_PASS still sees every packet after resume (s2idle
on arm64 with 1 and 4 queue pairs, S3 and hibernation on x86), and
rx-gro-hw can be turned off after detaching.

Fixes: f600b6905015 ("virtio_net: Add XDP support")
Signed-off-by: Haishuang Yan <yanhaishuang@cmss.chinamobile.com>
---
 drivers/net/virtio_net.c | 40 ++++++++++++++++++++++++++++++++++++++--
 1 file changed, 38 insertions(+), 2 deletions(-)

diff --git a/drivers/net/virtio_net.c b/drivers/net/virtio_net.c
index fea8ce256eed..158a6171b072 100644
--- a/drivers/net/virtio_net.c
+++ b/drivers/net/virtio_net.c
@@ -401,6 +401,9 @@ struct virtnet_info {
 	/* xdp_queue_pairs may be 0, when xdp is already loaded. So add this. */
 	bool xdp_enabled;
 
+	/* XDP program kept across freeze/restore */
+	struct bpf_prog *frozen_xdp_prog;
+
 	/* I like... big packets and I cannot lie! */
 	bool big_packets;
 
@@ -5806,6 +5809,25 @@ static void virtnet_freeze_down(struct virtio_device *vdev)
 }
 
 static int init_vqs(struct virtnet_info *vi);
+static int virtnet_clear_guest_offloads(struct virtnet_info *vi);
+static void free_receive_bufs(struct virtnet_info *vi);
+
+static void virtnet_restore_xdp(struct virtnet_info *vi)
+{
+	struct bpf_prog *prog = vi->frozen_xdp_prog;
+	int i;
+
+	if (!prog)
+		return;
+
+	vi->frozen_xdp_prog = NULL;
+	bpf_prog_add(prog, vi->max_queue_pairs - 1);
+	for (i = 0; i < vi->max_queue_pairs; i++)
+		rcu_assign_pointer(vi->rq[i].xdp_prog, prog);
+
+	/* The reset turned the guest offloads back on */
+	virtnet_clear_guest_offloads(vi);
+}
 
 static int virtnet_restore_up(struct virtio_device *vdev)
 {
@@ -5825,12 +5847,13 @@ static int virtnet_restore_up(struct virtio_device *vdev)
 	rtnl_lock();
 
 	virtnet_send_mac_address(vi, vi->dev->dev_addr);
+	virtnet_restore_xdp(vi);
 
 	if (netif_running(vi->dev)) {
 		err = virtnet_open(vi->dev);
 		if (err) {
 			rtnl_unlock();
-			goto err_destroy_pools;
+			goto err_free_bufs;
 		}
 	}
 
@@ -5846,9 +5869,10 @@ static int virtnet_restore_up(struct virtio_device *vdev)
 	enable_rx_mode_work(vi);
 	return 0;
 
-err_destroy_pools:
+err_free_bufs:
 	virtio_reset_device(vdev);
 	free_unused_bufs(vi);
+	free_receive_bufs(vi);
 	virtnet_destroy_page_pools(vi);
 	virtnet_del_vqs(vi);
 	return err;
@@ -5856,6 +5880,10 @@ static int virtnet_restore_up(struct virtio_device *vdev)
 err_del_vqs:
 	virtio_reset_device(vdev);
 	virtnet_del_vqs(vi);
+	if (vi->frozen_xdp_prog) {
+		bpf_prog_put(vi->frozen_xdp_prog);
+		vi->frozen_xdp_prog = NULL;
+	}
 	return err;
 }
 
@@ -7275,6 +7303,14 @@ static __maybe_unused int virtnet_freeze(struct virtio_device *vdev)
 
 	virtnet_cpu_notif_remove(vi);
 	virtnet_freeze_down(vdev);
+
+	/* remove_vq_common() drops the XDP program, keep it for restore */
+	rtnl_lock();
+	vi->frozen_xdp_prog = rtnl_dereference(vi->rq[0].xdp_prog);
+	if (vi->frozen_xdp_prog)
+		bpf_prog_inc(vi->frozen_xdp_prog);
+	rtnl_unlock();
+
 	remove_vq_common(vi);
 
 	return 0;
-- 
2.43.0



