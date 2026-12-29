Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798566690;
	b=qdGETv7yWKU2Q9/KcP/740dBxxXwYBliwHAF8FlMLNR+TAaF0wRrpNlQ1YWb/9di+u6X
	 qNTyKH41KIMIdob6nTRFSw7HGrSAkIhesX3cQRB+36Qva0B/Mm2WGJgSw9aTz+lUVS/Yi
	 5GbxDURlflZIvf0Q9XWJqPNURDj0foqjq5/P5AZ+UVkmK38DhyZ17SPpZwVLqAVTdnMGj
	 fdT2Vx/WGXpfRF5CH3r1cRg9FIkgscP3uDhRMmatBLJ5Nnz5Pdqq8Yui1AslQh6m/ByLu
	 NoG8EAzDQVj8y41CxLVsQnrTnzjxuGASlVmLZqgJfQZDU4xxMd1/EW7BjsLbLs7J97A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798566690;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=g88JeKb9xmNo+2o9g95DoCUpgNQG/hCL+LGfUv2P+yM=;
	b=E8Zw8wqWSsFVXRJwrvNwRJ5aWDtcORyfxnCMdYRm+aaMOIn68oUgiyhOhiA2masUBrP+
	 lx4ZQEgkOxchPNtWehllseAClhUGmQmi0a+CBtfy6uPYbGs11U49i+sYaZq7HKwf+w05L
	 bSCZazSfzXYpbASHMhd9OoMD/uJEbSUJuKwT1HBBlwyrchjrdYA17Xf6WaB7GZGOcWE1h
	 CC5G6lVaXFy0KMiH1zF1abYoX65M67ir1OgmLRZgfkfRDQJDj5pjYPfKA1uOAemdclnuJ
	 ZN1mItFtQ61+09FeQyc+uHab5TrdwhWzns/x2qSLlxzs1xXW5blYZsicWTTnHeUpY1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nA4kaBMC;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1A2D606A684
	for <bpf@vger.kernel.org>; Tue, 29 Dec 2026 17:51:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B1A2D606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nA4kaBMC
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4f157907a7dso2050216f8f.2
        for <bpf@vger.kernel.org>; Tue, 29 Dec 2026 09:51:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798566688; x=1799171488; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=g88JeKb9xmNo+2o9g95DoCUpgNQG/hCL+LGfUv2P+yM=;
        b=nA4kaBMCSXZvmMIIS4ofGcn743OPCFBg33jsYKYE4xeCCuNPowx8U9zOHwmxfe6eZr
         M5KYnIsih/ntGjI+ppFdkP9X+OTu9tYRvAT5tDEp+mEsG2I5kcQa60YHUk5vXumznn2d
         8K80aCTS/mQql0rPVSKKDMbFb2m3WPS/59ApHMkUWvumGyNewAMM/r+4k128Rvdd62oc
         4KLSJF/Z89BDYVfl+WVvBgWTtiYP0kwbBE+QVp3LtL/ggIXIXAPusd/UcWsOKMFVXFZB
         s+2x6ZJONkQcUbGIHq3J6rdAvUUhSG6L8abT9UMFu6nIFjSiZoz+J9733x0H6gB91oS1
         HMqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798566688; x=1799171488;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=g88JeKb9xmNo+2o9g95DoCUpgNQG/hCL+LGfUv2P+yM=;
        b=lzHrcXo3DVQvcFViX0rmm+E3i3wPsQ4t97rt+5rVNeu6JVKVNqoqkkJHSJDp8Khuy1
         1GAIsoe8PIqxX35oDlt4f2TBmH0tNwujdNVYWW+Nc0DWatsvDQT3px067mo/nKqtE4qs
         Tc16CwBwz3lGUDfjaYdo/JttFuWoZ7Zw1fjWITIGS2EiQ8EkhHtrsHFqWr4vx2LpOnI0
         Dcq8rbgdgp4gqF1pbk2gr8JwrOaPcn9zGw6/MludH6iBgLDgKTQUeyAIM8WHvTzqhVD2
         ijWvda8OW2n65TK4POHv2lLY2NSgad6x29eKUclgExM9hfMBWuUYrZCYw7o+FyljFjvO
         TJ/Q==
X-Forwarded-Encrypted: i=1; AL+hErHhrpsVc2aJopeSh063OX/z8q/i0DcZuBd+joCQ0cQQlq4a1mij8T+nBQG/fWwlFCKDHPE=@vger.kernel.org
X-Gm-Message-State: AB4q+uG3ekKrmfkQpF/ef0gEU2Gkh+R6FGkEO1qkMF3DaSxyuaAdbFn8
	BAd5n9tWzVrHuvJdySdtAdMsGFFlbU0go6pCUlmbbtzavGkrcPsONBEa
X-Gm-Gg: AZFdTZc53SrXZcVM96iXICRsszPrIgh4NLGBfPJOQ2MYFHPzqTMSXD5xSH7QPtDlS4E
	7QTxuF9SG1Mgx94dp3DUH8drLY9A6t2RtAmb9+SqSHjwscFJDDWdSDeRoyY/FT9OMbG9qvMSxXT
	o11E2EkdUZ0KrpZvtFbqO5r4CzsBw+rnPId4CNUPxGjVUEC9sPLR4qooKZPFDErEx9zK6cRFk3x
	kLDDeB8YIw8sIZXjBgvgj/E6zzSEFV1uG8fQFnMxYx+DAxOa9DEX8MSDgHirZEuI0AEXQd53Ohm
	Gd2dJcmCSuOZLh1co/9XJzch2uyScsj3L0M5vgEjsMIkAI9GtZjOhOil2SgTwxDELWF4vhJelal
	ULdupsuDT9qlHC+AlIJiwBxdlkiy+pKLJCbToWql2vq6qgWoUbZ2Y9JGecsjTRPtKeoeW8XtK6y
	93131Mq19ngIvLJSbs2gewZ1CxMVr6eC6fRHdPGCIby2iTS8Hq9zER9MgWjWoMEgJv3WvXwQj9W
	Vp717lg1zSlsoicXU6enIBr7FJnSZwGjyk8DYHeLUcIGdGnOuXjHpPEuB7N4PEMSeSTU0DAgHjt
	Rw3iUbkhko3OacCZ7U1Xy8YjArgQqoZ9sQEc3HPDcnnEG9if
X-Received: by 2002:a05:6000:4387:b0:4f1:6ddc:e1dd with SMTP id ffacd0b85a97d-4f16ddce514mr9095213f8f.11.1798566688065;
        Tue, 29 Dec 2026 09:51:28 -0800 (PST)
Received: from metepc ([46.197.184.18])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f16cdb738dsm13267393f8f.22.2026.12.29.09.51.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 09:51:27 -0800 (PST)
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
	Andrew Melnychenko <andrew@daynix.com>,
	netdev@vger.kernel.org,
	virtualization@lists.linux.dev,
	bpf@vger.kernel.org,
	Dust Li <dust.li@linux.alibaba.com>
Subject: [PATCH net v2 2/2] virtio_net: fix out-of-bounds send queue index for XDP
Date: Tue, 29 Dec 2026 20:47:54 +0300
Message-ID: <20261229175058.577998-3-omermetekaya0@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261229175058.577998-1-omermetekaya0@gmail.com>
References: <20261229175058.577998-1-omermetekaya0@gmail.com>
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
__free_old_xmit() without this patch. With it, XDP_TX works and KASAN is
quiet.

Fixes: 97c2c69e1926 ("virtio-net: support XDP when not more queues")
Signed-off-by: Ömer Mete Kaya <omermetekaya0@gmail.com>
---
No code change in v2.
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

