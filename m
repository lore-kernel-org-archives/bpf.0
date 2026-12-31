Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798713921;
	b=VY/ocfz+pev7dYLLSx4ov5aoCUnrDfAKvb75lYRhUGhRXusBmDTdgixgheyaAoAqQ3yj
	 uwhDJs0pPAxO/7qxC6ktFsrir3GMVfMrSJTNDf2QyHHe1xruTGTeEzlYjs6cU7X5ouXzn
	 9xC4xD1fTMVnIyrV+mXS5FI9zl0ByeuE6E0TtcMgnxdk4Tg1HfWQ9LxIq4rmAyi/G7lMj
	 6O0qtAOmzFW0zYOybIaAPu0cJobQ9U6VJfYFXQeUVSDETWPKU+0YAd7tu+dDRA3ybApU4
	 mdP8n7to4F66XLtrQyUM1xaeaKAUhmlppOOEry6gMZNf/cSYE8kwH/wtn+mbY9wEs7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798713921;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=FJSp5VZXQrXqLmq/r5WP45+0gYr6IotWylddWWXecRY=;
	b=mMZfGJin3rjmBkglVS6eh91VLQqjESF0KsGjyk9PRElfdFnY/A9pucyvmvLtDd7r4TJ+
	 piNDNlD7D7rjd5T8Xb/sIuxtaLYVKkttL2kk4nqJ7LmzkEmKRE3QYG1DUdQu3XeunvIr4
	 9K8xeYE8G3ItDorynfU0OkA9OgZdABHNs35SREv+CdABAnaCizPKB2D6btu2ZBLxC1QOi
	 DueylnR9ScKOPvN/VCroZW4mTd6Ds9iUz5R8hNKQBHshtsI/8cz378IOPdXY7EbYo7Sfg
	 8IoZQw1UKTk/bbAADiSyDUAeUUO+RxY9E8+AHQ86gTncE98Ai6yBds8GcRU97PxkqZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VcweILyS;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED51D606A684
	for <bpf@vger.kernel.org>; Thu, 31 Dec 2026 10:45:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED51D606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VcweILyS
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4f13ac1b5e1so5544343f8f.2
        for <bpf@vger.kernel.org>; Thu, 31 Dec 2026 02:45:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798713919; x=1799318719; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FJSp5VZXQrXqLmq/r5WP45+0gYr6IotWylddWWXecRY=;
        b=VcweILySMcHU4sGc0l1eo4BOaeaFB6pqSZMm0lkgNRa+hI/u1AhOVJOSRkwBZS/7pz
         rSQLi68m17Y2fW1Jv/kBZdVNkJXFhwjFEoNBCue39sqIcjLaFt3/5EPNx1htIv6BUVrF
         +u4PfPstYVyP/qSaL/iXSWMIpkgeCrgNoqC24u+f3vHMOVOBHNmB41syvrAf981z/ZYK
         DiDgE1pQhC3Q7dP1e/0UeUCikkvTddmrjYNfYT5uCJhLpOAwuzN8FlxfDlxM/Okg0aTN
         W7RDhFPs6/tNFzPQXX7XuTpxn0LvREesMwCKwTwMh/caYVt4PgaTU+y6zA52SXZtn/m6
         BvCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798713919; x=1799318719;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=FJSp5VZXQrXqLmq/r5WP45+0gYr6IotWylddWWXecRY=;
        b=h8fV0oNa7EhzHLjfs39kJRtw24GSNzy4CBJMPpJO7/SKahOR3MkskzD16JR9NQHU5s
         6L8MMYSv40hCtWUE9I3ocGil7LkPihLQONRKKIlKm7uGFeod9XMcLVVKad1G88SOEa1u
         YG4NCowzuDG0SJnx0nxFHf2sfVCOTelWyXbS+rI+b2xCZlWlVVSg8J+N0iGv88r3thNk
         Ewr5E4yDz264JBIQqlkP6TiP42L4myQEsoJ12qXIS/V7/jz8UUu4yy4jx351zTvoJDow
         EbTcBtRueQfiJDe7Ea10vjA/nVkh59V3Hfr6uyMcZHKJ/7R5Q9eQ4IpQRjpp6yECyDYR
         dehw==
X-Forwarded-Encrypted: i=1; AL+hErGqIbaS2PJlt2+8tPG9ED0xh2+zzoTDTF9brC+tStqMUXsfRLXPP1ztN+9VOnlcqCDR0B8=@vger.kernel.org
X-Gm-Message-State: AB4q+uHLg/4Zlkogs3VihTv2vStg+bD5TiMca0v8OcqxWXLXc4XO8sjd
	l88P6VwK/EEBDEFOJjwRoRgFz13rlurNxJhv+UYcF6B4W+Fp3LfniLfy
X-Gm-Gg: AZFdTZc2mW3Rq1/KSZMCSL74EiCSXwccJ23S/MRfc6ZbMsGHLBR4cuYuAunSbUJAN1J
	LnUAHG01dS2HNFcR+IrZgfFza0b5Fwfpr+qkbQKLyadIsXl2VuTramuEioaAZEf7QOmUxVDEalW
	w2Qn0yE9+NgIOUV83EwdGzz3Vot2WsjEdaJfMbrBrZeqQxtJxaIUyfmcFSQyzTnxybmyIb2XJdk
	1GnVcVMm84v/UfOgRibKhGIkqc+9Fo+r5KvNSZ3UhcE0WFrckr1oeE+lGero3kv+UWhM5IVWgvs
	/BSebjKhYWCZePrPehRTI06xna918hSvGhNf2LlaRh0/Lx6M/WVSXVUB1wWiZ9lWal3/8KiXBAJ
	9NReZLvASAz3LuL+vsMb4cjaI82ioA5feb4+oAoj8sVJqrt9FZvoQ6ecV0+wkR3KmQTQWB1xu/B
	btOHxCv/ExRSsyI/fFMUZop2NEOkF6pSz7XaVRjsff0nQQHNcDtOpg+svsI7VimbMuw1h29Xhni
	D5VpAp9I68lT7/JNIZooHutOFiynol8XewK4Lna9LIzrc9pf39kHtXECGZd3loHuffqGoZYNo1K
	QhSEfg5rxZ88OE4dRUsjRWkjqLwiGARxMXNId1hl8k4KMhGe
X-Received: by 2002:a05:6000:26ca:b0:4ef:f30f:28df with SMTP id ffacd0b85a97d-4f00def293dmr48561607f8f.56.1798713919068;
        Thu, 31 Dec 2026 02:45:19 -0800 (PST)
Received: from metepc ([46.197.184.18])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eff9fd21dasm62187706f8f.47.2026.12.31.02.45.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 02:45:18 -0800 (PST)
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
Cc: Xuan Zhuo <xuanzhuo@linux.alibaba.com>,
	Stanislav Fomichev <sdf@fomichev.me>,
	netdev@vger.kernel.org,
	virtualization@lists.linux.dev,
	bpf@vger.kernel.org
Subject: [PATCH net] virtio_net: fix use-after-free between XDP xmit and tx ring reset
Date: Thu, 31 Dec 2026 12:40:41 +0300
Message-ID: <20261231104504.299749-1-omermetekaya0@gmail.com>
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

Found by Sashiko. Reproduced in QEMU by running
"ethtool -G" in a loop under XDP_REDIRECT load: KASAN reports
use-after-free in vring_read_split_used_idx() without this patch. With
it, 250 resize iterations complete without a report.

With dedicated XDP queues (8 queue pairs, 2 CPUs), KASAN also reports
use-after-free from virtnet_xdp_xmit() without this patch. With it, three
120 second runs with more than 370 resizes each complete without a report.
The AF_XDP bind path was not tested.

Fixes: ebcce4926365 ("virtio_net: support tx queue resize")
Signed-off-by: Ömer Mete Kaya <omermetekaya0@gmail.com>
---
How to test: KASAN, loop "ethtool -G" under XDP_REDIRECT load, also with dedicated XDP queues.

 drivers/net/virtio_net.c | 25 +++++++++++++++++++++----
 1 file changed, 21 insertions(+), 4 deletions(-)

diff --git a/drivers/net/virtio_net.c b/drivers/net/virtio_net.c
index ac87a87574ef..65516e5d4052 100644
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
@@ -1654,6 +1660,11 @@ static int virtnet_xdp_xmit(struct net_device *dev,
 		goto out;
 	}
 
+	if (unlikely(virtnet_sq_in_reset(sq))) {
+		ret = -ENETDOWN;
+		goto out;
+	}
+
 	/* Free up any pending old buffers before queueing new ones. */
 	virtnet_free_old_xmit(sq, netdev_get_tx_queue(dev, sq - vi->sq),
 			      false, &stats);
@@ -3082,7 +3093,9 @@ static int virtnet_poll(struct napi_struct *napi, int budget)
 
 	if (xdp_xmit & VIRTIO_XDP_TX) {
 		sq = virtnet_xdp_get_sq(vi);
-		if (virtqueue_kick_prepare(sq->vq) && virtqueue_notify(sq->vq)) {
+		if (!virtnet_sq_in_reset(sq) &&
+		    virtqueue_kick_prepare(sq->vq) &&
+		    virtqueue_notify(sq->vq)) {
 			u64_stats_update_begin(&sq->stats.syncp);
 			u64_stats_inc(&sq->stats.kicks);
 			u64_stats_update_end(&sq->stats.syncp);
@@ -3546,8 +3559,8 @@ static void virtnet_tx_pause(struct virtnet_info *vi, struct send_queue *sq)
 	 */
 	__netif_tx_lock_bh(txq);
 
-	/* Prevent rx poll from accessing sq. */
-	sq->reset = true;
+	/* Prevent rx poll and XDP xmit from accessing sq. */
+	WRITE_ONCE(sq->reset, true);
 
 	/* Prevent the upper layer from trying to send packets. */
 	netif_stop_subqueue(vi->dev, qindex);
@@ -3556,6 +3569,9 @@ static void virtnet_tx_pause(struct virtnet_info *vi, struct send_queue *sq)
 	u64_stats_update_end(&sq->stats.syncp);
 
 	__netif_tx_unlock_bh(txq);
+
+	if (is_xdp_raw_buffer_queue(vi, qindex))
+		synchronize_net();
 }
 
 static void virtnet_tx_resume(struct virtnet_info *vi, struct send_queue *sq)
@@ -3569,7 +3585,8 @@ static void virtnet_tx_resume(struct virtnet_info *vi, struct send_queue *sq)
 	txq = netdev_get_tx_queue(vi->dev, qindex);
 
 	__netif_tx_lock_bh(txq);
-	sq->reset = false;
+	/* Pairs with smp_load_acquire() in virtnet_sq_in_reset() */
+	smp_store_release(&sq->reset, false);
 	virtnet_tx_wake_queue(vi, sq);
 	__netif_tx_unlock_bh(txq);
 
-- 
2.43.0

