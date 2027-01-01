Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798816265;
	b=SvaO0Ux+6VfyIrvYUlskGVqwyA9HoCsNBWN5br9bDMDwk/JIfBPOpb/udVB59DNdn4t1
	 mobF/0ulHtNtnjrAU0lnqQjwyNPQQVtYJpkPAlN5ZMxKrrzphIKAKvRk0Haidq58Niiq2
	 BPccSxbUysL2sLJMIWhSXlZOrmsFlYp3zhEVZ2W1/el/x2lwkb1qVMtCtpu5/7lfRVh7T
	 9ZjAbw0cBYFqT2pZLYZo+P87q8BDJNjLafknJj3ITfIeFh1dhx6AIHFvurqR8jW8Guja0
	 lcdmrQDqeZRO9AtpjCBfFScC0bqs/2AToJu9EUe4hj466TYCsoG/OaZaIdU51cledMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798816265;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=VNKbycTQbsxltkt3AZrjlBeemEdBpVMivEQcrZXtlBs=;
	b=OLroy2rKLMN1UAfbobK0mHeupGRhhBKSCvl/MmkEmIXUUjhzufTJa2BZgdsksl4KCx7a
	 SyuoZ9VEeOtk6rg1u9VgOHZV3WTsxf+oOa9AEvSHlj6C7GmvhPgukPVUDDk9xAU5o9KDg
	 UGniR9CIy4clxu0O+LEK0FDNbz56Z9TqzkSg6qWPc1r1VveQ9s7KTg+BsVob6PW9zAOrY
	 EQ/UrUARi7fVelQaLqSrhFS3HK2DwcWZNGZgi75URwdE3hcnUp58FpMnp9LbD1sCjtJ23
	 rccDvniui2hgrZAY3XFXUIhLJY1pVXA2MO4lgzoIoSIbsnX5FrDtzJGOFkX5lpTCUBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rUaivajH;
	arc=none smtp.remote-ip=209.85.218.46
Received: from mail-ej1-f46.google.com (mail-ej1-f46.google.com [209.85.218.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FB46606A685
	for <bpf@vger.kernel.org>; Fri,  1 Jan 2027 15:11:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2FB46606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rUaivajH
Received: by mail-ej1-f46.google.com with SMTP id a640c23a62f3a-c5a89895a31so318530866b.3
        for <bpf@vger.kernel.org>; Fri, 01 Jan 2027 07:11:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798816263; x=1799421063; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VNKbycTQbsxltkt3AZrjlBeemEdBpVMivEQcrZXtlBs=;
        b=rUaivajH8dv9p8U35iNwubrtuaDgvaaxgCLjPl+PePc6u8B6aw5UqIRK900/NqxkX3
         bzIVIvOSmRQZ1yLvrFtpyjVUWBTEzjIivPw1ALfRzLtXpEVRX6VJycW8nayM5QewCgzq
         6mLykwOsDWwVadRHVgyyCe4l0HqZDi8AWwlTuq9NaXcMmrlfrlywrdty9YWqUjRbKsHc
         H1pCAy+GB2XJKHvZBJSJ+EPuvS9PyH4zYwAGpxHduYIRIWs1eFh3U9GymWs0qtiwPUJB
         54uTVhWmPmU2BheR1xE2uWEiA8iVY9vtXx0ZrJFm07N7c9zaDbj3tvw8mD8nVWFYe3TY
         tOqQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798816263; x=1799421063;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=VNKbycTQbsxltkt3AZrjlBeemEdBpVMivEQcrZXtlBs=;
        b=e0eG3DbXYHeq/j6LDdQKMbRBUv3Y6nZZOapWNtxMsdg1VN7WczljURieN7JCgz8T3H
         zGaiatQIO4vfLr6+zrR71wapGSwUjrWtAr+iauXZTJ3xnX9IQTiQJIV0DcINNtlSTs1H
         +uQKrODstkqXyoDYLGlM665usn38RJdojB/WVENi+4SD3Wu4hNXEYkyVPdanT0N9rhFs
         6n0+WGuDyPZ9juL/v3I19ZP4ap1dhV5FOJ2cPcPh97ntZtFgjXROpEqpb1eMZaPe3ge5
         0T7Gb8YKgTGiNLD7Zcjh8Xm83+yJSWbDlEM7n5egaZYF6qlymR+65QFLqxRFpv+HUU7E
         Psbw==
X-Forwarded-Encrypted: i=1; AL+hErGX9W1Bir2FcgJy6wkfXHUmK4IAGa4lTgHPL3iku/t5CPQYneeEOMK5GEN+uCFdNKIfjcg=@vger.kernel.org
X-Gm-Message-State: AB4q+uH/X7+ui9nbsMWQuhUmQApswodqgEWMys/he5VTnxY1CCfpZUP4
	4+Shm7aJwSM3tfZpgeQO99p2wMrvxycctbWn92bHZWPiSgAICwhkBuuz
X-Gm-Gg: AZFdTZf+zXYKXKqVLKJ58uJB4Gk0JWPx2uVmlw3Atik1tQzcnf8K4RJnJed7F4zmzce
	ZHjvTOyX8C36SeGvA7DAIYyz/dg4ilp4HXWNvTnoni44DKWhA3gZnCfSstsYdhig059DveNVzni
	6MNvEHAiAZ2N/HgTXZGTQc3LVXoiHtEF4w2wcHvzHe0cslHIChEvX3dJLDz+dfzY7L9sST3cCNR
	x/edQYNkwWGSH3+5trYHVIt8mZRI0YU5GxskvdUYlhLkw+arjoPA10WOkqy37dc7RDMtSoofeTN
	spK53TSFcJz2kMUlJBJb002ej5hdQupxaCtEFPdg34aoo3AR12FvjvqwbeZf0XRLrzv6UI6j0Ju
	fm/pNJ9rGCu7VIHYnDx9zldyPE6rR0A3DPBN3DPHCG2Gyzt2+0r2lBKw1p12jQIz9OOKFjRB4oe
	vknW0RdOCDO9XqCarpdnuvENrWRsUJpe0GgM0e7+KgSfhgL+vtLbFQc3h+DECBMA07UU1KwsjEu
	29NR51IfRErbhweEmj/xRX7bwWrVGX3utDGQ6+lb5KVXa3u4O7sByD8fK2AYlWih69zCLuQfa9b
	rdS1qMCmqmksbpZQJzm+MQO9JE5THdu2M8uPB5565vIsoeDM
X-Received: by 2002:a17:907:1a8a:b0:c55:61d3:379 with SMTP id a640c23a62f3a-c59ea81c4f5mr1907291366b.30.1798816263184;
        Fri, 01 Jan 2027 07:11:03 -0800 (PST)
Received: from metepc ([46.197.184.18])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5a531e87e5sm553937666b.4.2027.01.01.07.11.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 07:11:02 -0800 (PST)
From: =?UTF-8?q?=C3=96mer=20Mete=20Kaya?= <omermetekaya0@gmail.com>
To: "Michael S. Tsirkin" <mst@redhat.com>,
	Jason Wang <jasowangio@gmail.com>,
	=?UTF-8?q?Eugenio=20P=C3=A9rez?= <eperezma@redhat.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Jesper Dangaard Brouer <hawk@kernel.org>,
	John Fastabend <john.fastabend@gmail.com>
Cc: stable@vger.kernel.org,
	Xuan Zhuo <xuanzhuo@linux.alibaba.com>,
	Stanislav Fomichev <sdf@fomichev.me>,
	netdev@vger.kernel.org,
	virtualization@lists.linux.dev,
	bpf@vger.kernel.org
Subject: [PATCH net v2] virtio_net: fix use-after-free between XDP xmit and tx ring reset
Date: Fri,  1 Jan 2027 18:06:29 +0300
Message-ID: <20270101151045.568829-1-omermetekaya0@gmail.com>
X-Mailer: git-send-email 2.98.0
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

A tx ring resize or an AF_XDP bind frees and reallocates the vring.
sq->reset only keeps virtnet_poll_cleantx() away from it, so
virtnet_xdp_xmit() and the XDP_TX kick in virtnet_poll() can still use
the old vring.

Check sq->reset in both places. Dedicated XDP queues do not take the tx
lock, so also wait for a grace period before resetting one of them.

Found by Sashiko. Reproduced in QEMU by running "ethtool -G" in a loop
under XDP_REDIRECT load: KASAN reports use-after-free in
vring_read_split_used_idx() without this patch. With it, 250 resize
iterations complete without a report.

With dedicated XDP queues (8 queue pairs, 2 CPUs), KASAN also reports
use-after-free from virtnet_xdp_xmit() without this patch. With it, three
120 second runs with more than 370 resizes each complete without a report.
XDP_TX from an AF_XDP zero copy queue also survives 12000 resizes and does
not leak memory.

Fixes: ebcce4926365 ("virtio_net: support tx queue resize")
Cc: stable@vger.kernel.org
Signed-off-by: Ömer Mete Kaya <omermetekaya0@gmail.com>
---
Changes in v2:
- Return 0 instead of an error during the reset. With an error,
  virtnet_xdp_handler() does not free the frame, which leaks a page for
  every XDP_TX on an AF_XDP zero copy queue
v1: https://lore.kernel.org/netdev/20261231104504.299749-1-omermetekaya0@gmail.com/

 drivers/net/virtio_net.c | 26 ++++++++++++++++++++++----
 1 file changed, 22 insertions(+), 4 deletions(-)

diff --git a/drivers/net/virtio_net.c b/drivers/net/virtio_net.c
index 5eef2c3159..3dff743cdd 100644
--- a/drivers/net/virtio_net.c
+++ b/drivers/net/virtio_net.c
@@ -1627,6 +1627,12 @@ static int __virtnet_xdp_xmit_one(struct virtnet_info *vi,
 		__netif_tx_unlock(txq);                                 \
 }
 
+static bool virtnet_sq_in_reset(struct send_queue *sq)
+{
+	/* Pairs with smp_store_release() in virtnet_tx_resume() */
+	return smp_load_acquire(&sq->reset);
+}
+
 static int virtnet_xdp_xmit(struct net_device *dev,
 			    int n, struct xdp_frame **frames, u32 flags)
 {
@@ -1654,6 +1660,12 @@ static int virtnet_xdp_xmit(struct net_device *dev,
 		goto out;
 	}
 
+	/* Not an error, so that virtnet_xdp_handler() frees the frame */
+	if (unlikely(virtnet_sq_in_reset(sq))) {
+		ret = 0;
+		goto out;
+	}
+
 	/* Free up any pending old buffers before queueing new ones. */
 	virtnet_free_old_xmit(sq, netdev_get_tx_queue(dev, sq - vi->sq),
 			      false, &stats);
@@ -3081,7 +3093,9 @@ static int virtnet_poll(struct napi_struct *napi, int budget)
 
 	if (xdp_xmit & VIRTIO_XDP_TX) {
 		sq = virtnet_xdp_get_sq(vi);
-		if (virtqueue_kick_prepare(sq->vq) && virtqueue_notify(sq->vq)) {
+		if (!virtnet_sq_in_reset(sq) &&
+		    virtqueue_kick_prepare(sq->vq) &&
+		    virtqueue_notify(sq->vq)) {
 			u64_stats_update_begin(&sq->stats.syncp);
 			u64_stats_inc(&sq->stats.kicks);
 			u64_stats_update_end(&sq->stats.syncp);
@@ -3545,8 +3559,8 @@ static void virtnet_tx_pause(struct virtnet_info *vi, struct send_queue *sq)
 	 */
 	__netif_tx_lock_bh(txq);
 
-	/* Prevent rx poll from accessing sq. */
-	sq->reset = true;
+	/* Prevent rx poll and XDP xmit from accessing sq. */
+	WRITE_ONCE(sq->reset, true);
 
 	/* Prevent the upper layer from trying to send packets. */
 	netif_stop_subqueue(vi->dev, qindex);
@@ -3555,6 +3569,9 @@ static void virtnet_tx_pause(struct virtnet_info *vi, struct send_queue *sq)
 	u64_stats_update_end(&sq->stats.syncp);
 
 	__netif_tx_unlock_bh(txq);
+
+	if (is_xdp_raw_buffer_queue(vi, qindex))
+		synchronize_net();
 }
 
 static void virtnet_tx_resume(struct virtnet_info *vi, struct send_queue *sq)
@@ -3568,7 +3585,8 @@ static void virtnet_tx_resume(struct virtnet_info *vi, struct send_queue *sq)
 	txq = netdev_get_tx_queue(vi->dev, qindex);
 
 	__netif_tx_lock_bh(txq);
-	sq->reset = false;
+	/* Pairs with smp_load_acquire() in virtnet_sq_in_reset() */
+	smp_store_release(&sq->reset, false);
 	virtnet_tx_wake_queue(vi, sq);
 	__netif_tx_unlock_bh(txq);
 
-- 
2.43.0

