Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798467149;
	b=MctQST5KMStGEpQflBMbc57yJwHHpV3PLJwCm2w8FS2v4ekhHtzP8DQq28VEdwnWAU9s
	 MEF1meY4BZflH9ooSsTQbsbdp6dc8flwbQgt9nVIxYEev1VbChcj6wFSDMx8GG8Mxa4kB
	 EOOzycgb0WphVpMuwBmW0jzwIRGQAJ+NOzalezsIkt9ZQ6oC0HI9xEqMPLT0SUs2VCLhB
	 6npj42wQUfrYl2NxV1prem2i+hBTiwnlhMqMvDsAEqM0cV6oXw/RAUbRnJL9HoFi9jxz3
	 HCj4TRDca0OcFFycHblkWf8xlvr/nw7qrNNBElgQgFnQN1Zs6mDTa29WQ3KQ9G/9E8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798467149;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=4k5lFUN2jJQO6/CcTjS73M70LpQ9v/9FoGj/opwFXpw=;
	b=tM9USlDeBHsW9OK7qqC9EJLQ48v3cmG2pZ87oNT5z2DP3jMIcJS6cs9dvI2N2IqmIjZc
	 iNG3SWmkqNzgqfS1eMWV2ux9CQzmiKWRlox4GoWMvoFI8Q+VaOTSOytk4qPUBQQhZqyEG
	 6FIt2mSOf+q2Cyrq4Kjeari/EHiYLaOqTb2t11EzQDWT7qSWjKLdjJC2RM+37XrB0C7Jp
	 wbkLg02VF1sHDp5Mu8vUWtow0T2lrcEPIt3bt1ZwmDg/u6vJj+VGPAkLgQdxKwq1F1BN0
	 TjKwJ+SaaLMb9+EFXXaJW7VRLoVKxb5L5JCqiMukIQ9PEE7Gw2zwWBg4tO692NYVTyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aGhZ94Aj;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C2F5606A683
	for <bpf@vger.kernel.org>; Mon, 28 Dec 2026 14:12:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C2F5606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aGhZ94Aj
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a00so35635995e9.3
        for <bpf@vger.kernel.org>; Mon, 28 Dec 2026 06:12:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798467147; x=1799071947; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4k5lFUN2jJQO6/CcTjS73M70LpQ9v/9FoGj/opwFXpw=;
        b=aGhZ94Aj0k3hiG/liqgWdocx62PWF0i9VY+7j98cZm6A44p9KuyBw2/MEKXUoZ/ni7
         ndKTflC/btsOBDLoFuqCfK3SA8RZUxIhtjVtXxDNmtMw8z0S+4OqBuUCoPMJa0tHA4mM
         jVw5v8eXMv27DfPZD8XBSw0HIn7sshEbqx0Om/whNqSNTdncPQeUBf3sHL8ijGPRRlEW
         fVGHSebg8eMRE5FHRy/16jaRQobpYSAabJRhnq0fhAYW0zxSCss3SjWm0vZ3FXdLdhJ9
         /zBmrESVr0DiTJvQt4vj+FVze6oLe6Xw4ihquRjcAgu46PJ/+qkd6cInfdxMQXlYI9xx
         j/ag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798467147; x=1799071947;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=4k5lFUN2jJQO6/CcTjS73M70LpQ9v/9FoGj/opwFXpw=;
        b=cYC5SydkchqxR81QB/atd5Pvkc+bBS0Z7GqeS4oHbfpiIRJoRcbWXB0wr0CikOltdE
         StKEqdmYA7vsa5VD8fnFz/7utuNtiZ/pCxGNbFN557CybCYW9NPnrXjoFQgQMmVENi31
         y/f2QdDOKJEQq5Ey3XEOmC0GlY0mG8++pfVJS3hN3pIlPUNedTm7VcVuE0FuSMIi6r6y
         UzMZKiIZoCc2e+uzBkX3rgx01bg1yq/xNypgjSDgz1+01zDkuEyojMb30K3uK+wdcy36
         Z89+Fnz+XK3VMxV34boyZlvMiKwhQ7EKdi/6WEYevIpfw4Ttcpu026dHEYUox/kO4p4C
         bc1w==
X-Forwarded-Encrypted: i=1; AL+hErFcAjhltVE/OqIL+CTow44WmBHk70sRZ1SU0xZCO6NzjrH3bLqHfaeXosi3fulfYk0ytS0=@vger.kernel.org
X-Gm-Message-State: AB4q+uHUDQUsYvIN5k+bKmHImhH+Yi+Iqrwj70bK2YjbU5rFiJPFVszq
	sDSDe73dJr0gD+8656FPVx1YC4zBtPrYT2tPU/WxW8XVntbz0B2LNUatjs/1qXk3
X-Gm-Gg: AZFdTZcbxAVZ0c1tT2MuewoBr7btvhJdD3Y1i+Yv4lwU/Zv/9gvPBWrcYiLbsIYHEuV
	5vw6YmUpdluKb3yszc11hLdGRQ04PyRNaH6W0ySh3wxIdvFbEchH2uSk3JDAPyUhCyeLviU65CP
	Pn0gopooPhZCBwafvgTnqMYs10yvBQLVvpLL2/efANCmz475itupNh62IVWkSJWpGbf9e/wZXrm
	VH3ybmlp8zNksNWo8YNOWvCB2lsBGrAdGBBDpi7kQvK9nr4i4Wl13WtGy3YbKchLPQn01X9tc8R
	SQSTXbvq0g/2vnWSbE7efPz9lI2UG8X+9+u5nu2rSYgSGgZbguVHNiZBEs9Qea0cT05as+2xvaj
	wyOtyC+gmSS+szpdN4H5LsqqC/K6Exwus1xK4Kh+XxEzT78Shyq4JePyyGn1xAFWXBjZosmlRBH
	G6WcIQfduOEg/5yoImgrfyCpalaRoTXy9r9ln98szN1RbdErm5KQQI0rgMiXwnjVHe3hj/uBHvs
	Rha7TN/TYg1UsMyk9Kr4JLpNON//W3iPU44dA7om8NGYRmeHRkMJjLfUz1Bqh5D3I/6txKw1Rv4
	pkkUwQlYS1lnjgtKtWXqOcA50BeSPKMbCDuyrdxFVwcXqJBl
X-Received: by 2002:a05:600c:3f0d:b0:4bc:2e89:8d05 with SMTP id 5b1f17b1804b1-4bdcf85be62mr279049565e9.3.1798467146899;
        Mon, 28 Dec 2026 06:12:26 -0800 (PST)
Received: from metepc ([46.197.184.18])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f13e2bfac3sm35195793f8f.39.2026.12.28.06.12.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 06:12:26 -0800 (PST)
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
Subject: [PATCH net] virtio_net: fix XDP frame_sz in small buffer mode
Date: Mon, 28 Dec 2026 17:08:17 +0300
Message-ID: <20261228141159.295215-1-omermetekaya0@gmail.com>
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

receive_small_xdp() passes the full buffer length as frame_sz, but
data_hard_start is VIRTNET_RX_PAD + hdr_len bytes into that buffer. The
frame is reported larger than it is, so bpf_xdp_adjust_tail() can grow
the packet into the skb_shared_info area and build_skb() then panics in
skb_over_panic().

Subtract the offset from frame_sz.

Found by Sashiko. Reproduced in QEMU with a program
that grows the tail: the guest panics without this patch and passes
traffic with it.

Fixes: 9ce6146ec7b5 ("virtio_net: Add XDP frame size in two code paths")
Signed-off-by: Ömer Mete Kaya <omermetekaya0@gmail.com>
---
 drivers/net/virtio_net.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/net/virtio_net.c b/drivers/net/virtio_net.c
index 5eef2c315963..2b58b7e4f059 100644
--- a/drivers/net/virtio_net.c
+++ b/drivers/net/virtio_net.c
@@ -1915,7 +1915,8 @@ static struct sk_buff *receive_small_xdp(struct net_device *dev,
 		page = xdp_page;
 	}
 
-	xdp_init_buff(&xdp, buflen, &rq->xdp_rxq);
+	xdp_init_buff(&xdp, buflen - VIRTNET_RX_PAD - vi->hdr_len,
+		      &rq->xdp_rxq);
 	xdp_prepare_buff(&xdp, buf + VIRTNET_RX_PAD + vi->hdr_len,
 			 xdp_headroom, len, true);
 
-- 
2.43.0

