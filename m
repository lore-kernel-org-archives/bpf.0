Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=111.22.67.151
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796563668;
	b=zataNlRdYOCVneMHRPjByZWEwOVyDQcDP9up9r5pSqwbcd8vGaIZ/9h3STe5fU2Ytr4h
	 a4J5cW49TIarZCTgahBwh3MA0N2F+n3+y/ve6yRFQA8czNTlRirsnnuIWt42yNyElxQdy
	 ztn9R1Hvg7xkc2cgAJ/BVEr6pYtG5XeznyXN6awLs3QoCe8E7sVPre35mT+22MLThO0+F
	 jSIpqXQR2TfWt0I3IsqdtNBe5m9vcGLUMioLM7gzTry2c2TAVR1sjpeL3eQa98qnGWxJN
	 3AX2F8p2PajqQzmxZlou/igP8k+wkcMDh5wQp9l6qPh7H2B1WWi1XbYo54PYmyZx3Hw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796563668;
	h=DMARC-Filter:DKIM-Signature:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:
	 X-RM-TRANSID:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:X-RM-TRANSID:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=OlC8E+jCSbLTkb8xBarMXd4JCEOa1cL91Qem/fYVtOs=;
	b=MMN32mdzrvINxPYChgijVUiMPYIzJrB9zPrjhi9a1QHAzV5//ue6RW3m+aqA/3K8tQib
	 aKGczlVzMagKs4kIcs0Qe5iwbfZF340BCnFaICkd7SoyAsnR0s+CfMx3wyy0GNjPCqGCI
	 RXtrE2L565ySfudfZGkMUXjzoha8bhaTpvN6Jp9pVHAn3jG05Z5MDX2m/DeysX8VKFH8x
	 y9PCLIGMO1F8SDwrevgTs64aVa6l9eBOzsW1MgWejEC/Soawps5cJht5x/BxBc0Y9d8t9
	 1ZuN35eAnVAmMvDjCDxavbVopR8wB3MtU8ByNnxjkuL5LKbKeNcL00GifVa/zgKATGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cmss.chinamobile.com;
	spf=pass smtp.mailfrom=cmss.chinamobile.com;
	dkim=pass header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=IZndtGgS;
	arc=none smtp.remote-ip=111.22.67.151
Received: from cmccmta8.chinamobile.com (cmccmta8.chinamobile.com [111.22.67.151])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B6F3E606A321;
	Sun,  6 Dec 2026 13:27:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B6F3E606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=IZndtGgS
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=cmss.chinamobile.com; s=default; l=0;
	h=from:subject:message-id:to:cc:mime-version;
	bh=47DEQpj8HBSa+/TImW+5JCeuQeRkm5NMpJWZG3hSuFU=;
	b=IZndtGgS7I4I/Vv6ufiIJQiE+iG/IM5xc2AL+7/1P9YoYDQ9m7W9k7bIurFiDnFIemV2dysXPBTlG
	 qGy72EkGnDC+UHHd7T63FsuOLydERIpUyD6Gm8E/X6vUiXC8yPGQoXYSWv+RmpX5ylSADCdviJCzrw
	 qrvfGgl5YuOSiSlE=
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from spf.mail.chinamobile.com (unknown[10.188.0.87])
	by rmmx-syy-dmz-app06-12006 (RichMail) with SMTP id 2ee66b1562ca336-7e08c;
	Sun, 06 Dec 2026 21:27:38 +0800 (CST)
X-RM-TRANSID:2ee66b1562ca336-7e08c
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from  (unknown[104.224.130.48])
	by rmsmtp-syy-appsvr04-12004 (RichMail) with SMTP id 2ee46b1562909ac-d7268;
	Sun, 06 Dec 2026 21:27:38 +0800 (CST)
X-RM-TRANSID:2ee46b1562909ac-d7268
From: Haishuang Yan <yanhaishuang@cmss.chinamobile.com>
To: "Michael S. Tsirkin" <mst@redhat.com>,
	Jason Wang <jasowangio@gmail.com>
Cc: =?UTF-8?q?Eugenio=20P=C3=A9rez?= <eperezma@redhat.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	Willem de Bruijn <willemb@google.com>,
	Yunjian Wang <wangyunjian@huawei.com>,
	Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Jesper Dangaard Brouer <hawk@kernel.org>,
	John Fastabend <john.fastabend@gmail.com>,
	Stanislav Fomichev <sdf@fomichev.me>,
	kvm@vger.kernel.org,
	virtualization@lists.linux.dev,
	netdev@vger.kernel.org,
	bpf@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net 2/2] vhost_net: drop TX packets with a bad header in the XDP batch path
Date: Sun,  6 Dec 2026 05:26:36 -0800
Message-ID: <20261206132636.17250-3-yanhaishuang@cmss.chinamobile.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261206132636.17250-1-yanhaishuang@cmss.chinamobile.com>
References: <20261206132636.17250-1-yanhaishuang@cmss.chinamobile.com>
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

When vhost_net_build_xdp() fails with anything but -ENOSPC,
handle_tx_copy() puts the descriptor back and the worker retries the
same packet at once. For -EINVAL (csum_start beyond the packet) this
never ends: one bad packet stops the queue and the worker uses a full
CPU.

Drop the packet on -EINVAL and -EFAULT, as the non-batched path does.
On -ENOMEM nothing has been copied yet, so send it as a single packet.

Found by code review. Tested by queueing a bad packet followed by a good
one on /dev/vhost-net for each error (-EINVAL, -EFAULT, injected
-ENOMEM): before, the queue is stuck; after, both packets complete.

Fixes: 0a0be13b8fe2 ("vhost_net: batch submitting XDP buffers to underlayer sockets")
Signed-off-by: Haishuang Yan <yanhaishuang@cmss.chinamobile.com>
---
 drivers/vhost/net.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/drivers/vhost/net.c b/drivers/vhost/net.c
index 30ed1c8150c9a..107ee354ef90b 100644
--- a/drivers/vhost/net.c
+++ b/drivers/vhost/net.c
@@ -824,11 +824,11 @@ static void handle_tx_copy(struct vhost_net *net, struct socket *sock)
 			err = vhost_net_build_xdp(nvq, &msg.msg_iter);
 			if (!err) {
 				goto done;
-			} else if (unlikely(err != -ENOSPC)) {
+			} else if (unlikely(err != -ENOSPC && err != -ENOMEM)) {
+				/* Bad packet, retrying can't help: drop it. */
 				vhost_tx_batch(net, nvq, sock, &msg);
-				vhost_discard_vq_desc(vq, 1, ndesc);
-				vhost_net_enable_vq(net, vq);
-				break;
+				pr_debug("Fail to build XDP buff: err %d", err);
+				goto done;
 			}
 
 			if (nvq->batched_xdp) {
-- 
2.43.0



