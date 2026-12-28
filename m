Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798469658;
	b=SFJXO5SZBG7hLc7LePjeaGmakkDF/tXvuIBab+z5oeiB4m2ZgcFS6FTgfW4wO1Tjh4up
	 jM9SRqk01+wN7MfRJZIs25fE245xL6Jld23bRaBdWkK1u90JPmPBe5v5xoweQGGBWggdl
	 yyNnXErGWBgRm96le0SuwSAttpTT89TlH6xsQuoHpv+etnh7RqdQbiG+Gx6hZAlWZNtYC
	 wayTPsEb7IUWlIm+cIYwsmOqxpaMTggZaN06PIAHDTHHRh2h/luSlpi7/cxs9A9/FlPoI
	 EmcEITCjiP1uX7TO8r3rDUhyHEl0aM2gXdKbPgqfvg0/mJMJJ0hyWCjLjuE5oau2vEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798469658;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=oUd0hL3wUJoJFf4qSfEIaBOFOok27O0ZKAHHO6ItlrA=;
	b=qPAwT3d3tndRxIHvndwxk/yC1UO20ryu6hP+X3XK871GAVr13vOxgpbCvYpIuD5+ihTa
	 sD05dLPeysoCgPrfFKfUym9lF8silbdwltqWblpEbZYh01oEEi33zO2fSp3zbmJuhmN4n
	 HWLArZdxovHi3WxMGhpPI0357h/+2JFDS7HeY0WdR87wiS15uHQpjdcVeHRnEKX6bHwt6
	 IKD449isZOexCa0WAnGDbPygAIrwo2m4uvzvh/MHa1BlZH/hA0MeEGySUIOZsRIwvhyO1
	 UpY6ozN75el/c0IFa+vxXb3ZpLDtyrqsORUZz4JLucP3dwqgBGAj0lVsU9MEaoNSyww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KtSJNpnT;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8573B606A682
	for <bpf@vger.kernel.org>; Mon, 28 Dec 2026 14:54:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8573B606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KtSJNpnT
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bd8159a322so42254575e9.1
        for <bpf@vger.kernel.org>; Mon, 28 Dec 2026 06:54:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798469656; x=1799074456; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oUd0hL3wUJoJFf4qSfEIaBOFOok27O0ZKAHHO6ItlrA=;
        b=KtSJNpnTFNS4khx7l4bp5G9oiN6uQRth68JjLOJ7Q5B83Po64h52/0mI5g5IQ6xUty
         rgWD6HXysIJVoHnUm8QDoNWB9xzQL+Nkkt6xyQpC9hYtgp7YjajkT+CbF3sYOEcRCGTz
         9Gs0OwZI0chcQg6KXgRTgnLoPyzl7xAgs3CO28EbrKJZeAWM2Ulz8Kug+8WL+eQkNcoJ
         t8/W76tG2P8hNBn9KtTFrvGJEe3q9A5djEKFa6lxdeG8iHf7afUXRG8IgFRmp9xc85Wi
         UMMOCEpuA6dg+AIz8otXyrjgK88gblFq4+MUoCEVOqdnXmPOBNiGDjlhpgnz/uo5qOLH
         n9CA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798469656; x=1799074456;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=oUd0hL3wUJoJFf4qSfEIaBOFOok27O0ZKAHHO6ItlrA=;
        b=ES4zNKdSaRdoTZfIFOMGq1s/+ht4FWri2MkcirJpwYJ9LxzEl8po7SpC6UiStNbCwE
         xbqbsHpqADTt1LHP/x2uT78QfmMrUcKjvibnnvcrFLQ9q0/Ar0U2pO43IStNhISlPBas
         FQB9yl9jAOgn22JdfCo1qxLy5Zj7EjG9EqjvM4r79k59Cfs7pwLzNf2Ici49p9MgOhuJ
         ib2V4sA0zde5Wv64r9hHpWkM1aBqF9XC7M3jvvEYnz+kf8HInYUjBo/VKSWDfvnQv7yD
         NshO04HfM+XE1JoOLLjWHyrUb3GG7hMehnK08PZSmiXXt4HbIqgMNDB1PRNKTRFI2QVn
         ccMA==
X-Forwarded-Encrypted: i=1; AL+hErFE8LkcDd8EOc5WgtiUs+oVARj/BXvAxtEcslutV+GXQy4kQKUEl/0pbPQPQeVaEq98MXk=@vger.kernel.org
X-Gm-Message-State: AB4q+uEeuOtfH3N7VqCVObiy3PN4lSBWsfMrPYtd832T6FziNMBJ41JD
	PqbKNGUq5fo9jmrLYDJQawutIVKqnycuP2dMp+XqDaYlc1iCHccf9QQe
X-Gm-Gg: AZFdTZfKdyHnjbzrXDi5zfOLkH76me9m7b4F52bIebXbECjrVBMsMf264VEBUc2P7OJ
	RzMCFmCcrqv3NXe9te0LJNxKeElwN+bG46WxG3Mbx4uMIoZnibwiIsaH1YpEwHa47iUTWVQ7hFh
	+zY9WqSh2V3MwkItwZM89rRW1VkRATRYsvVhLm3adNmzltK18SvF9PXTiPyWlPLc+ItLhBrUNkQ
	FnYUW+NDxnGzbmf81sWRmp3rYyp/mmbdrdrlrQ5pDSpJFpSFUE1hj8ISwz56rbe2PJr2wHQu3bD
	pRpl+ZPeCSME8Da7jEVdgh66rONzBFl4ApCnEOW++rPDvLkkDaDjXLOL5IZ6KfyVl/nt+8pQSVL
	usXYvyEd4F9fQr+SDLbiyDNlT7q1d5W8yljuKzMuXSI1X8yoGTlxbL4c5jRK+lnVB4b4jJORG82
	9l/LqxSlNdtldYRybR1CBRHKLnr/YblV50a4H4/wDCramXXk3NwTHMf41T+T4GW64V4vHny+930
	QKFjMTRTFIWiFgHqY+iup7kB8jG6zZrbwzQz99J654Wi6ZgnA543RhsxgiJh9qTlmrwezwV6bZE
	4QEdulWpnWyGVz1kzMHOjExpuFRjrzLyeE7+IxQdQeey0m6jFA0ADFuMPSURkybO4vtxxMk=
X-Received: by 2002:a05:600c:8708:b0:4bd:ac38:3db8 with SMTP id 5b1f17b1804b1-4bdcf8d62e6mr322090185e9.24.1798469655858;
        Mon, 28 Dec 2026 06:54:15 -0800 (PST)
Received: from metepc ([46.197.184.18])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4edd25sm706914785e9.11.2026.12.28.06.54.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 06:54:15 -0800 (PST)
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
	Dust Li <dust.li@linux.alibaba.com>,
	netdev@vger.kernel.org,
	virtualization@lists.linux.dev,
	bpf@vger.kernel.org
Subject: [PATCH net] virtio_net: fix out-of-bounds send queue index for XDP
Date: Mon, 28 Dec 2026 17:25:29 +0300
Message-ID: <20261228145343.299794-1-omermetekaya0@gmail.com>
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

When there are not enough queues for XDP, xdp_queue_pairs is 0 and XDP
has to share the regular send queues. virtnet_xdp_get_sq() instead
checks curr_queue_pairs > nr_cpu_ids, which can also be true in that
case. It then picks sq[curr_queue_pairs + cpu], past the end of the
array, and does so without the tx lock.

Test xdp_queue_pairs, which says whether dedicated queues exist.

Found by Sashiko. Reproduced in QEMU with 8 queue
pairs, 2 CPUs and XDP_TX: KASAN reports slab-out-of-bounds in
__free_old_xmit() without this patch. With it, XDP_TX works and KASAN
is quiet.

Fixes: 97c2c69e1926 ("virtio-net: support XDP when not more queues")
Signed-off-by: Ömer Mete Kaya <omermetekaya0@gmail.com>
---
 drivers/net/virtio_net.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/drivers/net/virtio_net.c b/drivers/net/virtio_net.c
index 2b58b7e4f059..ac87a87574ef 100644
--- a/drivers/net/virtio_net.c
+++ b/drivers/net/virtio_net.c
@@ -1589,7 +1589,7 @@ static int __virtnet_xdp_xmit_one(struct virtnet_info *vi,
 	return 0;
 }
 
-/* when vi->curr_queue_pairs > nr_cpu_ids, the txq/sq is only used for xdp tx on
+/* when vi->xdp_queue_pairs is not zero, the txq/sq is only used for xdp tx on
  * the current cpu, so it does not need to be locked.
  *
  * Here we use marco instead of inline functions because we have to deal with
@@ -1603,7 +1603,7 @@ static int __virtnet_xdp_xmit_one(struct virtnet_info *vi,
 	typeof(vi) v = (vi);                                            \
 	unsigned int qp;                                                \
 									\
-	if (v->curr_queue_pairs > nr_cpu_ids) {                         \
+	if (v->xdp_queue_pairs) {                                       \
 		qp = v->curr_queue_pairs - v->xdp_queue_pairs;          \
 		qp += cpu;                                              \
 		txq = netdev_get_tx_queue(v->dev, qp);                  \
@@ -1621,7 +1621,7 @@ static int __virtnet_xdp_xmit_one(struct virtnet_info *vi,
 	typeof(vi) v = (vi);                                            \
 									\
 	txq = netdev_get_tx_queue(v->dev, (q) - v->sq);                 \
-	if (v->curr_queue_pairs > nr_cpu_ids)                           \
+	if (v->xdp_queue_pairs)                                         \
 		__netif_tx_release(txq);                                \
 	else                                                            \
 		__netif_tx_unlock(txq);                                 \
-- 
2.43.0

