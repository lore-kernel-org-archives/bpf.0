Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797547475;
	b=VqePLcd7yU58GjttSilv8h9JetbwhdTkOYGObheGpCXJMDviUsnNquUsPum+oZQTXplu
	 813ChvPnw9F+gfV7wAGmzkLwHiOYcojedjZzoKfRjRlWYTSu+oYNJwyFmV8TryPhD3ctJ
	 YwcaMRfKIdvM5pE+fTia5p8KH4jh7V8fnhsS+A6rUGR4GybAtWxFYQ3pZXarhz45LC8kQ
	 /2SwdGi95DRS14LKqCY7pqZFs1Fsalci5JhgIEXxMm/LxAnoPrcCm/5NeXsZxoO7vJ+hH
	 1/TfS+CSEZln1UU4qnHNzXl1cUApgGAUkwEzidB2c/qmO7lyuhm1vkTvKXtV1H3EvAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797547475;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=MghnnXef4qsns1seic6hcImpVvqQRTv9ys8WyDMKbfM=;
	b=wTjF3ya63mkwRkOo3rerQtU8zQLQ2b39WZcIhAhin7mYYi7yEnGPuI2PdktX3BYlXq4U
	 molOajb1YmRCUwv3SZdbtyfv97oe4eGWnrEgvWvX7a2ooMwt9gIZxi4hMfOSFQvLyU795
	 kWPt4YJl6nVq8ZIsa/z0htvQcNk2c2tnpGQhRq7wh3aQD/bl49OQ6Ng8AMD5UKtnGym+H
	 ot8sIq6a/W58fn4ggvEHTLjblz5tq9ztkG8BDAXe5i6jLVZvlNf+TzwVNMNbVFBiezPMq
	 3o5uwTYG3k7lh5dZBIxEF9IzFLXnmSCUABlHZI+NJL3hFqDwk05V2LIA1SAAg6UtucA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cloudflare.com;
	spf=pass smtp.mailfrom=cloudflare.com;
	dkim=pass header.d=cloudflare.com header.i=@cloudflare.com header.a=rsa-sha256 header.s=google09082023 header.b=FElUIFUu;
	arc=none smtp.remote-ip=209.85.218.51
Received: from mail-ej1-f51.google.com (mail-ej1-f51.google.com [209.85.218.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D072606A33D
	for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 22:44:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9D072606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=cloudflare.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cloudflare.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cloudflare.com header.i=@cloudflare.com header.a=rsa-sha256 header.s=google09082023 header.b=FElUIFUu
Received: by mail-ej1-f51.google.com with SMTP id a640c23a62f3a-c55995a9ca3so183707766b.1
        for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 14:44:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=cloudflare.com; s=google09082023; t=1797547473; x=1798152273; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MghnnXef4qsns1seic6hcImpVvqQRTv9ys8WyDMKbfM=;
        b=FElUIFUu+L3yEiHDZVaFKi3D7X4uSert0ALOKCNYlEcWcNwVrSMWXnQ+PA8m7JEF8u
         szP+jYVXo8ziGmQ/AF/2hGmcx+EDLSd+vEZ9dWVDBxYCLlKVPwzpM/pVFYsPkG2gljRU
         C2AFYFAox00NW7T5SSw5S9dGRl5OE5mYhzNzIstQJ4dDj/HO3dEyblf3s/ZxALgjcFjJ
         FOVaiku/y8n1BZ5Q5eTvR3FZdHVPRGd+a9p4riwmHRNN/VpibKAeWhBU/jXHza9m//GF
         KU6nQWvmKsSTKhSvU9YDT9xDgJKq4pdMYwUCu32cnb80ulGhQoeF8bRiYyvzNty2mfpK
         GqsQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797547473; x=1798152273;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=MghnnXef4qsns1seic6hcImpVvqQRTv9ys8WyDMKbfM=;
        b=lpmBq30GV6KaFl9vwMvlAq9IazvjX4Lvc+Elm+aqHNHjtQtBv4GfaOhIl5QACO3j+Y
         gzcgftORN9dDiZHH26OSvD1TwDiLiqxGuY9NcfZS58u4xlu7J9gss1eB2sXw4foPikXd
         womDUza6MMUsU3TwFGqzbTr+6V5uyAfUclWvkP9+Bc682AUvMQ66zs/t3yR5rdeT7xSC
         Ib7zoSw0l1jC99LzKfpXd3AUCVCd2m3IE58yFOcY5T5gjqWo4qo8GuTN2fB3hfRmhFAn
         9GsbI9m/DZOQ9Q9pOdgeg3raXLRioFi9J8kzOSpQgKeX7XbAt24ALRyjDQjr7d7ubHmN
         Me5A==
X-Forwarded-Encrypted: i=1; AL+hErHKAVnXfoicWfyqHnYX/h3OGXzvGZYrNudQSn0Qj4bm63rMQqo8gShzcAf0FbU8m9fITwo=@vger.kernel.org
X-Gm-Message-State: AB4q+uFGMEYzlcdasCYtLoijQ7RW2mjKeXbi+Zi6nObJoaZTIUHZREIE
	mTQDLwQCP03/YOE/IbY/igEN0/Sx8ne986LqRSHAl/ZC93hutXeiopP7GJemmPu2wnVAgYgexMs
	xmy7VPhY=
X-Gm-Gg: AZFdTZebIn7Z1GR2RUfshgA1ZDg8GRRcGi21hhrEI1cdu6Xtt3Ly4am8Z855Jk0U0dn
	SGOC4D79rUZB/UwRTGXusQS+fR3alER2B/A+DRSNQ6mb+nHDvtvsOCFKQ8Fk9lEqiMV4+facNmS
	oBcoJfmcokq5+euGtBceKMX6rXW6gFU4/qom5j4qDa38pswuVvvHUnNLDSz7xKyPOhZ5V0TvWVn
	9haHtHHlC2yMEsoR4oyRdPkCOI985TOOLXG2PDkehKRJgDa9egc47AeD/zndz6QCqZUoFSx7vk3
	m46yrkZqaZ9u0cFjWNO1j7b3sq82XBF8lCQcB500dI848NVpa2RqsscfuYnWH7G2HhnCfP38vXZ
	NcM1Pz8j8MqL8PkzfAZm0rwnmavvZvDTLW3oK2408LkhUT5hfvojJMoYAr62vgZXfrAhE5KYO9b
	0YDF4ks69LaC+jOm456ZaLXynR8GR92bCT1PynfwAGF/gQTNnPmpxf4i12gin72/gBGhSC4P370
	+AcHVJp+jbaK9AvBuVh0tjofeCIGNHDtdwQfj3hbPfwgaEETluXqvcY8Pcycc5s2iHpC4PPtg1i
	87oL1eNpfYiBu+CY+YpIqZiBXH0QK6eskcmvbUxkzL0O62Sbkea8UNaVQIlA9/00cFoC
X-Received: by 2002:aa7:c688:0:b0:6c4:4db9:1306 with SMTP id 4fb4d7f45d1cf-6cb3557cae2mr1502467a12.32.1797547473015;
        Thu, 17 Dec 2026 14:44:33 -0800 (PST)
Received: from L9JK9NPFH9 ([2a09:bac6:37ad:1e5a::306:a])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c8036260e9sm3368558a12.4.2026.12.17.14.44.30
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 17 Dec 2026 14:44:31 -0800 (PST)
From: Tianyi Gao <tianyi@cloudflare.com>
To: netdev@vger.kernel.org,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Eric Dumazet <edumazet@kernel.org>
Cc: Willem de Bruijn <willemb@google.com>,
	"David S. Miller" <davem@davemloft.net>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	Simon Horman <horms@kernel.org>,
	Shuah Khan <shuah@kernel.org>,
	Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Jesper Dangaard Brouer <hawk@kernel.org>,
	John Fastabend <john.fastabend@gmail.com>,
	Stanislav Fomichev <sdf@fomichev.me>,
	Bryon Fryer <bryon@fryer.io>,
	linux-kselftest@vger.kernel.org,
	bpf@vger.kernel.org,
	kernel-team@cloudflare.com,
	tianyi.gao@linux.dev,
	Tianyi Gao <tianyi@cloudflare.com>
Subject: [PATCH net-next 1/2] veth: use the peer's NAPI for every skb
Date: Thu, 17 Dec 2026 22:44:14 +0000
Message-ID: <20261217224415.51884-2-tianyi@cloudflare.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261217224415.51884-1-tianyi@cloudflare.com>
References: <20261217224415.51884-1-tianyi@cloudflare.com>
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

Commit 47e550e0105b ("veth: refine napi usage") added a check to avoid
the GRO overhead for skbs that GRO is unlikely to aggregate. With TSO
on the sender, it keeps TCP and forwarded skbs off the NAPI.

These skbs go to the backlog of the current CPU, even with threaded
NAPI. GRO never aggregates the forwarded ones. They also bypass the
qdisc backpressure of the ptr_ring. A flow can move between the two
paths and be reordered. The check depends on skb->destructor, which
other subsystems own. This makes it hard to maintain.

Remove the check and send every skb through the peer's NAPI when the
peer's RX queue has one.

Signed-off-by: Tianyi Gao <tianyi@cloudflare.com>
---
 drivers/net/veth.c | 23 +----------------------
 1 file changed, 1 insertion(+), 22 deletions(-)

diff --git a/drivers/net/veth.c b/drivers/net/veth.c
index 601019ea1e82..549047275e16 100644
--- a/drivers/net/veth.c
+++ b/drivers/net/veth.c
@@ -345,25 +345,6 @@ static int veth_forward_skb(struct net_device *dev, struct sk_buff *skb,
 		__netif_rx(skb);
 }
 
-/* return true if the specified skb has chances of GRO aggregation
- * Don't strive for accuracy, but try to avoid GRO overhead in the most
- * common scenarios.
- * When XDP is enabled, all traffic is considered eligible, as the xmit
- * device has TSO off.
- * When TSO is enabled on the xmit device, we are likely interested only
- * in UDP aggregation, explicitly check for that if the skb is suspected
- * - the sock_wfree destructor is used by UDP, ICMP and XDP sockets -
- * to belong to locally generated UDP traffic.
- */
-static bool veth_skb_is_eligible_for_gro(const struct net_device *dev,
-					 const struct net_device *rcv,
-					 const struct sk_buff *skb)
-{
-	return !(dev->features & NETIF_F_ALL_TSO) ||
-		(skb->destructor == sock_wfree &&
-		 rcv->features & (NETIF_F_GRO_FRAGLIST | NETIF_F_GRO_UDP_FWD));
-}
-
 static netdev_tx_t veth_xmit(struct sk_buff *skb, struct net_device *dev)
 {
 	struct veth_priv *rcv_priv, *priv = netdev_priv(dev);
@@ -388,10 +369,8 @@ static netdev_tx_t veth_xmit(struct sk_buff *skb, struct net_device *dev)
 
 		/* The napi pointer is available when an XDP program is
 		 * attached or when GRO is enabled
-		 * Don't bother with napi/GRO if the skb can't be aggregated
 		 */
-		use_napi = rcu_access_pointer(rq->napi) &&
-			   veth_skb_is_eligible_for_gro(dev, rcv, skb);
+		use_napi = rcu_access_pointer(rq->napi);
 	}
 
 	skb_tx_timestamp(skb);
-- 
2.56.0

