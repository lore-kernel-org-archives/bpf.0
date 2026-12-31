Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798746884;
	b=PwKx+L/f/+rXYV0AgG6lKtFRVoIyxAlkEEGzKI+I3DmMSCvTjooq0s9fgOJqfrr0RXne
	 g5fN8CjKkmkProB5cB8mlIt2weDpAIVwMZ+hpJQ0a62hG+L7t4mHYJ/AqgA6UAr863Y3R
	 Rep/sZSP+2ITzBY1MRn/40NTH7Zolybxm3QgKrPNcBo/2bI6IwTDMK6CrX5ZUnFH5y9YS
	 jue9MmNsSwAYUckH9pGtVDB9SwGLhFYVvbO/Ic9LhMrLmmpZQG+CYx0lf5vLxZSwglFCT
	 Fekep2kEFVMk2I7RdYymfbCmQebHhlNcMTKc/73YZS0tAkgvMY3D+FjZkBtOTj/qvgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798746884;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=Xd+lMkM4GqYlnwu8+yONpOOR0f81ctYkRXq5VR9KqNQ=;
	b=m8okq4fPpLN/9AlDm6kpC298oA04y9d9wx9FBUpKuQ6RG80EfuqbZ39yDzH7MkNFlQJe
	 cElW/4zTkE0uhjT4EQMVIU2DLLwBQutLsIHiDnqVESgl5xyUzil2hxW10Oxh/NRp1b1Ab
	 dlrS7FaqWWNCYq7Jk/yPLfadpfYne5dpdSlTEAx451SJ291xpIOB9NR/oady9sZakDC1N
	 fX/YH1O65ORKUZY6YRys5oZtKVi40jzC6ZasTJmJVuoIjD9v4bd+dA4eCKnyu/1A+Vqor
	 nPBnVQ/C3hEdIsbRpVmlNkHWB5mAjTfApx86+99uWo2DsJSnw/ksDCKZCO3I/+Wsv1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MSRC7Ukd;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D903B606A688
	for <bpf@vger.kernel.org>; Thu, 31 Dec 2026 19:54:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D903B606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MSRC7Ukd
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bf4c2d96e1so860255e9.3
        for <bpf@vger.kernel.org>; Thu, 31 Dec 2026 11:54:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798746882; x=1799351682; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Xd+lMkM4GqYlnwu8+yONpOOR0f81ctYkRXq5VR9KqNQ=;
        b=MSRC7UkdW6A0g53lbX/rhH0qS0bcyICFocpd4BuEWE4YDgOtj6+WZL4Q3l2ksjkjG8
         ObSNsmnWx1JI5FHziiuns+0cJQFGMurWRZkZDW+PkIDY9QcTUK3ps/t6o7EloF68nlW5
         +iapdW/CLg7vrHA4yhCCwzyvd1DTpzskOWEtRWKKpHK1eReBcg6o/3w/KiG6MnA6z/9X
         ElX3fHhDvqZ0LcXUEkk5Zef1I/GxGLcHd/nWdHh5cL6N3vAkdQfhDpcuIeq539ADAFwH
         mcH82eQeMQ/RhRc/vFZw/SLuIxIJK1FgKMmVde54rWKTZ5Qc2dllT2nfQ5JfI7ZJN6rU
         IgxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798746882; x=1799351682;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Xd+lMkM4GqYlnwu8+yONpOOR0f81ctYkRXq5VR9KqNQ=;
        b=17FZ48RIvIUXpDB5IJK4kbtst+pQ4ff7heAvxRWO2/fcTOCWbgUmd4q70sgyXFbQAS
         fYIcho/h7xEZbt9JgyohXXYmzI0VRoRlATU3aVM4JPsr70Uy9AnRkJ7BijUNcaXvehmG
         +HwOOKRORDzuk01QHa82Zh0MOKHziPzdOpNav8qdRunC5EhOwChp/cBwfXLoMwiKm5Ma
         kutcAKKWxzNVhA54It0OV+Yl1TKFF9LRJE9Lf9BM/30N9vVABRHW19HoSqgoORl0swmx
         m18IT7KXnHgYw6RqexlHz9oLFU5sia9rf+9beU0LhXJEr8j+LfP+COnUaQPm9RVFBEK2
         PWGA==
X-Forwarded-Encrypted: i=1; AL+hErGR7waWoBfp1OM4YmmFqMwhHjbTWmNttUyAjmOB5jRiWdkCme7e8cLveOlhDGmvqtdQYis=@vger.kernel.org
X-Gm-Message-State: AB4q+uFKuXusvZmiim9iBbIIlNknpUbnT7F5DbfjM1rjyQpxWOA1ev66
	ptsk7EDEf9BAJqqOMV8ap5VJ/dGcq6+HnxfbGkRfwzicCC9bDDozquQ0
X-Gm-Gg: AZFdTZexhx2KHMmy3js7KikZ/8qG9Yoil/eVzXTbZm0/N01jpVsRgoQEr18CiuCXm5N
	QqcEoygL20+Yfu+wbj+J6ERzQfD9pR5fjRMT8VzMXy0Yv7Ub/D/0T8xrRxHbLYy67DA6rY1s1BX
	GLLCWw4U1MuroMuDIbfNSSqiQ4rncbm21L6dm8Onp+q2aNFUcNCgahP0Wv6H67QCxtO0CQQM8Ca
	tpJP7xeLp1mDGV+zKr9bkc3zfTaK1PftV8Vbhwlixjh5OKPcjkDagBdDZDRInyQegZqwOzBo05V
	QO6rnRM/SqGXYdM3+UnlsalwihwAvy0idYB8fjCqHCXuqyph6rJGKLnGFG1NhFEIV6FA2TPFqSv
	8FGLtYD5sCI/qxL+tSrp7MLNjrRYUL/vYHAWINOfYefl6VVNH/9h2RasJUiOPiZvSTlykUjn41u
	ahD+h9wCmJk4f/2ed7ydx/10seBMKI/mwTswq3wuXvOjnzHzrErL6PVsgy2KktC7jNfxgctgpXH
	Jr3xaPslycGAwSkbjNC4JA+/SH7pC9BAqiukJxNV+HQXTxWFBL+tZ1vVmp8Qsf1w9Obw5LDi6Cs
	ytJKcUiCBOlxuvmnwWNxoZW6V+QjqIlIQxELYk6lhpu6B9jE
X-Received: by 2002:a05:600c:34d6:b0:4bf:4898:2f20 with SMTP id 5b1f17b1804b1-4bf4898306fmr46002865e9.0.1798746882169;
        Thu, 31 Dec 2026 11:54:42 -0800 (PST)
Received: from metepc ([46.197.184.18])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f01653ea71sm62134010f8f.13.2026.12.31.11.54.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 11:54:41 -0800 (PST)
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
	Andrew Melnychenko <andrew@daynix.com>,
	netdev@vger.kernel.org,
	virtualization@lists.linux.dev,
	bpf@vger.kernel.org,
	Dust Li <dust.li@linux.alibaba.com>
Subject: [PATCH net v3 3/3] virtio_net: fix out-of-bounds send queue index for XDP
Date: Thu, 31 Dec 2026 22:51:54 +0300
Message-ID: <20261231195354.463712-4-omermetekaya0@gmail.com>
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

When there are not enough queues for XDP, xdp_queue_pairs is 0 and XDP
has to share the regular send queues. virtnet_xdp_get_sq() instead
checks curr_queue_pairs > nr_cpu_ids, which can also be true in that
case. It then picks sq[curr_queue_pairs + cpu], past the end of the
array, and does so without the tx lock.

Test xdp_queue_pairs, which says whether dedicated queues exist.

Found by Sashiko. Reproduced in QEMU with 8 queue pairs, 2 CPUs and
XDP_TX: KASAN reports slab-out-of-bounds in __free_old_xmit() without this
patch. With it, XDP_TX works and KASAN is quiet.

Fixes: 97c2c69e1926 ("virtio-net: support XDP when not more queues")
Cc: stable@vger.kernel.org
Signed-off-by: Ömer Mete Kaya <omermetekaya0@gmail.com>
---
No code change in v3 and v2.
v2: https://lore.kernel.org/netdev/20261229175058.577998-1-omermetekaya0@gmail.com/
v1: https://lore.kernel.org/netdev/20261228145343.299794-1-omermetekaya0@gmail.com/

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

