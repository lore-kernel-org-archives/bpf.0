Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798746868;
	b=2X7JvmsMctrkQGFNW/QTml01Qx/uq1ojOC+OTNFlm72whofgjlQ36elQyvpXFmaqe2uo
	 R26TUoZszK390FOT7JVRkFmiXXL0RoeWPLWWFBWtD+Zyb+opkCtLtwZi74oxO8UfrIoYK
	 6L7HwGMWcITvN1jdrfoSl4A3Mp/KAALe7sUMcmwIa80N1dGX0oLJ1r8Bw5cPagFF3H/VW
	 OFfG90MZAQV/kulzr+62U2NP7zVskfyVHjBS8AQuBrtLeajuwi3fZFgndoM9DRRZQxE5q
	 vDHJj3DlyYfqy+1/D9PAi2EDbH0eoSORJ0o7AQaGQQllv2NoXXnHPfmdsyKHWN8wp/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798746868;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=mLWbrhJDjConkWkPkE9tqXTAPuktEgCMLz0UjmwJWwQ=;
	b=uFWZb2JOo04YwFpEvBNy8H8+HNKN51SZkr9wOgoJr43iTAmAbmCDZV+AKM1OcQPdpdM2
	 LxeiumImqMc07a74YSHrrMM3mHiZHaLEAN63L8pjMDOMJz+uN6rLc+fH43NUjPDKxIl/Y
	 khHkgRAL6m57SO72VqpQzBPr33gfBjsV/jWsZwoHIlQC1CxysGPst+4jYktBhzn22wjyR
	 VGtw5bgghTut9huD02K67K7WhqpZrPI/WsPK3r7/RGEIghlO1qzQNeiuePhfuyZarFfwR
	 nqh2Vmw4Wcu9slvsJqut9iEHdTfvL80FL0XrMFPAyQGNLRfm/29yeudk22K+Bwy1iJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="n0/H72Dh";
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 812F3606A683
	for <bpf@vger.kernel.org>; Thu, 31 Dec 2026 19:54:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 812F3606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=n0/H72Dh
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4efc9afdbe8so4954122f8f.1
        for <bpf@vger.kernel.org>; Thu, 31 Dec 2026 11:54:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798746866; x=1799351666; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=mLWbrhJDjConkWkPkE9tqXTAPuktEgCMLz0UjmwJWwQ=;
        b=n0/H72DhIDXvcGKvcjO2ibNes/cRC5HLxkrnpJcKlqHXHYsGQrgGpgL0LLlLGMe1oD
         Ir33EOkc8RX89DqJu/YdklFtMujAS8puXFlA/5AvOUeZXt25lvvo8Y606RwVdlfWBToI
         xe9WJSSkQ2o3U39bkZy7wfL/Wdgn6/+QhgTZDrfaQ6WPNK23SccNHn8FJwtpMgZU91vG
         ET6S6gFmUhnc6sYMtrMyNGMu4p6jHknAg0CiTGudeEC/p0WVQCIGM9R3K20oh9ZmlRsm
         GA3rdLGmCAjmvjq6J2XcGxrcru87tNbKMnc8Z0Q1p3oL2n6ylV6rTTqE7tImkLBX891g
         +/SQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798746866; x=1799351666;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mLWbrhJDjConkWkPkE9tqXTAPuktEgCMLz0UjmwJWwQ=;
        b=o5BSdtrOEyh6XnQNNfNWNtUXOqwUMw6CzH6HLQeGBlBqC/7gRstpZ/1TKOkV9SS5NC
         nJHL/BbujI828O7EE4by/uRAgG9W5H1KLq/kTCnGsDAGIIGoeVBvY8ILBtc9UPgGo4k5
         tvW81TyZllQ7K9FWOaCd1lHB05VA8b3CkR1m5zKxh3dQXowbpv9HWPleRKlBZ/yBeN1q
         wwKtz8vBnZXLIAwuPtnJ66ItOvYb8rN2FBqix2stB6VDRS5spNgrWh74a6ga5Kb046Ap
         qRXfCmivKYhUvBcC7xMTrQ7TRbK4hCiRHicLcPVkwgHRKu0orZqrghK+WaEdzDzLF8y4
         ZfFw==
X-Forwarded-Encrypted: i=1; AL+hErEv/SrCPAkrvAn3qlr5n2WzLIhKYt9ZdWjhbzvgibadGtp7ufDSSc2UaUWDS/lIhRkEV2o=@vger.kernel.org
X-Gm-Message-State: AB4q+uFIRScbpSoPbcbU4aKpigiSwAbh+gajZBYFnq796yLyX3if81Sl
	Omx32jIXwybOUJz4+02Rj1RbKMx1LKqLjJb7X79H1rFH6YfndOtypPru
X-Gm-Gg: AZFdTZeSNwj/ex6hpn6vKMr6BE1FxnLPUxegJMACKV6O9YJB7Xczdvfgl0RlyRR/h6w
	vG0qu2KukoWPHo8tf39mLg+l9XcdpHNgoSupvHF276G/7NklXdgDrOoDLjUVW18pIVdGAOdKtix
	GKDDpBlpCbc/G4OWeGPBVxQoVKMJ7HBuj2ccGo0MnmdkyTC8JELDos6HDCQYqEymmYxK2DnIGPk
	H7bcMLJ5NU0eVyteKOptTmK3chxOWlyRAwZRLDVAKSjj5It10GkRGltFOe/WtAAbHLOgOJVL8z1
	aM3+6lar/OBmeiPM8anMtHjTLoF2raUT09nn/geUqNSEgs70DaEuUFdD8Q8pCH+ujV7n/ItDaYA
	ZLGT7WB6G0BKm0ad1y6WdsUwQjWwORf1ZTO/hbFBmGbqKuro637YYwEkGvrEd5+3mGMllM15vzN
	ZcSSs+VFGStmQvC5IMgmVi0KJqRaUa+/YWIBnpCdRpdxHXUBzGXPgTbbgVwHmh+crXc9FYiZomG
	B/lX0xkeTtI6+5X3Mcq57VfaQtGxFmMzMhIy/DSKjWGwl4t/ePHvR/XN22d6dFw4fg2sGqI52lR
	DCPk8MQOw6YfIc392Tg8pHHvWz3EfrPk6yK6FzEtOyG5RWAY
X-Received: by 2002:a05:6000:4201:b0:4ef:6649:4c97 with SMTP id ffacd0b85a97d-4effbcba0d4mr44971437f8f.10.1798746865856;
        Thu, 31 Dec 2026 11:54:25 -0800 (PST)
Received: from metepc ([46.197.184.18])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f01653ea71sm62134010f8f.13.2026.12.31.11.54.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 11:54:25 -0800 (PST)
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
	Jiaming Fan <fan.jiaming@hotmail.com>,
	Xuan Zhuo <xuanzhuo@linux.alibaba.com>,
	Stanislav Fomichev <sdf@fomichev.me>,
	Andrew Melnychenko <andrew@daynix.com>,
	netdev@vger.kernel.org,
	virtualization@lists.linux.dev,
	bpf@vger.kernel.org,
	Dust Li <dust.li@linux.alibaba.com>
Subject: [PATCH net v3 1/3] virtio_net: set the number of queues without VIRTIO_NET_F_MQ
Date: Thu, 31 Dec 2026 22:51:52 +0300
Message-ID: <20261231195354.463712-2-omermetekaya0@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261231195354.463712-1-omermetekaya0@gmail.com>
References: <20261231195354.463712-1-omermetekaya0@gmail.com>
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

A device can offer VIRTIO_NET_F_RSS and several queue pairs without
VIRTIO_NET_F_MQ. virtnet_set_queues() then does nothing but returns 0, and
its callers go on as if the number of queues had changed:

- "ethtool -L eth0 combined 8" succeeds, but only 2 queue pairs are used
- attaching XDP takes regular send queues for XDP queues. They are not
  cleaned from the RX NAPI and stall, and the netdev watchdog fires. The
  last patch of this series selects the XDP send queue by xdp_queue_pairs
  and would then also skip the tx lock or index sq[] out of bounds.

The RSS command sets the number of queues too, through max_tx_vq. Use it
if VIRTIO_NET_F_MQ is missing, also when the user has configured the
indirection table, which is kept. Return an error if neither feature can
change the number of queues, and let XDP share the regular queues then.

This also sends the RSS configuration again after resume, which was lost
without VIRTIO_NET_F_MQ.

Found by Sashiko. Tested in QEMU with mq=off,rss=on, 8 queue pairs and 2
CPUs: ethtool -L takes effect with the default and with a user configured
indirection table, and XDP gets its own queues. The watchdog stays quiet
under XDP_TX, XDP_REDIRECT and regular TX load. mq=on with rss=on and
rss=off, and a single queue pair, still work.

Fixes: c7114b1249fa ("drivers/net/virtio_net: Added basic RSS support.")
Cc: stable@vger.kernel.org
Suggested-by: Jiaming Fan <fan.jiaming@hotmail.com>
Signed-off-by: Ömer Mete Kaya <omermetekaya0@gmail.com>
---
Changes in v3:
- Fix virtnet_set_queues() instead of only virtnet_xdp_set(), so that
  ethtool -L works as well
v2: https://lore.kernel.org/netdev/20261229175058.577998-1-omermetekaya0@gmail.com/

 drivers/net/virtio_net.c | 31 ++++++++++++++++++++++++++-----
 1 file changed, 26 insertions(+), 5 deletions(-)

diff --git a/drivers/net/virtio_net.c b/drivers/net/virtio_net.c
index 5eef2c3159..21c977bbe0 100644
--- a/drivers/net/virtio_net.c
+++ b/drivers/net/virtio_net.c
@@ -3777,6 +3777,12 @@ static void virtnet_rss_update_by_qpairs(struct virtnet_info *vi, u16 queue_pair
 	vi->rss_trailer.max_tx_vq = cpu_to_le16(queue_pairs);
 }
 
+static bool virtnet_can_set_queues(struct virtnet_info *vi)
+{
+	return vi->has_cvq &&
+	       (virtio_has_feature(vi->vdev, VIRTIO_NET_F_MQ) || vi->has_rss);
+}
+
 static int virtnet_set_queues(struct virtnet_info *vi, u16 queue_pairs)
 {
 	struct virtio_net_ctrl_mq *mq __free(kfree) = NULL;
@@ -3785,8 +3791,8 @@ static int virtnet_set_queues(struct virtnet_info *vi, u16 queue_pairs)
 	struct net_device *dev = vi->dev;
 	struct scatterlist sg;
 
-	if (!vi->has_cvq || !virtio_has_feature(vi->vdev, VIRTIO_NET_F_MQ))
-		return 0;
+	if (!virtnet_can_set_queues(vi))
+		return queue_pairs == vi->curr_queue_pairs ? 0 : -EOPNOTSUPP;
 
 	/* Firstly check if we need update rss. Do updating if both (1) rss enabled and
 	 * (2) no user configuration.
@@ -3821,6 +3827,19 @@ static int virtnet_set_queues(struct virtnet_info *vi, u16 queue_pairs)
 		goto succ;
 	}
 
+	/* Only max_tx_vq changes, the indirection table is set by the user */
+	if (!virtio_has_feature(vi->vdev, VIRTIO_NET_F_MQ)) {
+		old_rss_trailer = vi->rss_trailer;
+		vi->rss_trailer.max_tx_vq = cpu_to_le16(queue_pairs);
+		if (!virtnet_commit_rss_command(vi)) {
+			vi->rss_trailer = old_rss_trailer;
+			dev_warn(&dev->dev, "Fail to set num of queue pairs to %d, because committing RSS failed\n",
+				 queue_pairs);
+			return -EINVAL;
+		}
+		goto succ;
+	}
+
 	mq = kzalloc_obj(*mq);
 	if (!mq)
 		return -ENOMEM;
@@ -6110,7 +6129,7 @@ static int virtnet_xdp_set(struct net_device *dev, struct bpf_prog *prog,
 	unsigned int max_sz = PAGE_SIZE - room - ETH_HLEN;
 	struct virtnet_info *vi = netdev_priv(dev);
 	struct bpf_prog *old_prog;
-	u16 xdp_qp = 0, curr_qp;
+	u16 xdp_qp = 0, curr_qp, max_qp;
 	int i, err;
 
 	if (!virtio_has_feature(vi->vdev, VIRTIO_NET_F_CTRL_GUEST_OFFLOADS)
@@ -6140,10 +6159,12 @@ static int virtnet_xdp_set(struct net_device *dev, struct bpf_prog *prog,
 	if (prog)
 		xdp_qp = nr_cpu_ids;
 
+	max_qp = virtnet_can_set_queues(vi) ? vi->max_queue_pairs : curr_qp;
+
 	/* XDP requires extra queues for XDP_TX */
-	if (curr_qp + xdp_qp > vi->max_queue_pairs) {
+	if (curr_qp + xdp_qp > max_qp) {
 		netdev_warn_once(dev, "XDP request %i queues but max is %i. XDP_TX and XDP_REDIRECT will operate in a slower locked tx mode.\n",
-				 curr_qp + xdp_qp, vi->max_queue_pairs);
+				 curr_qp + xdp_qp, max_qp);
 		xdp_qp = 0;
 	}
 
-- 
2.43.0

