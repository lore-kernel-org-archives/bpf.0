Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797434332;
	b=U2H9vEH85FE3m5qSy+AvugDBKUfx5nqmQRd4jydofYrsIhG6O91wwbfx1i3qCiORUWZL
	 /eo657466x7fbrs7bmV4fBL+2pHEnCrEtsoNw6Cbr3Zg7Fz7r7MCe6JDHTNof6nwjpu1o
	 cDd/fyo7XGdZQBG3ZFGsNqp4Qrg13uW1yZFLxa6uQmbnhHLiRzvZqyWvYtOdf4igl90Xd
	 6zZZ67EhKzDk/K5q+L4kHd3LIGp2p3DPSlryTqj/f7G7n6uCf0j9ZQJl5QXsrdviIph2n
	 39D0OZl0GPql61oVYFswDzQxk4bG94J0kshPkNsEN7rJOMdGInjQf/5yQ9e5n6PIo3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797434332;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Py6+1PP8v80p66Eg1mMUVwu96nMlpFjL5nSL200xa1A=;
	b=cyRhYjcWcHAZo78N48/JCowy6oi8uU4rdTEzqf0Jms3o4m6vbSgldAiAdQSJrbAoB0cs
	 02kmdVRm6Y1nNnWlcbVzCllhLxbAePCQKhPPxStGXhe5Pwp33QAhHdQDrbufMOD6O1Fsn
	 0aOhoIA7VcXxyssrFzCs3wd7vy5jxpsWqbdZPGCAjga73CoiXpdHobhIXNk+IYwJHU/5+
	 l+sKHoDT3MB+eRLpcdUPU98ZIER0EC2Yt5+/XZz9p7xRLZWu0YIP25OYsgyvBbwFahH2p
	 nM7/vvamoUMrplRVtrPX0fdIswX+P//532XPh/WbYf+9tQT63vv/TzR9cEgrbU5+t3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ah9nnHFK;
	arc=none smtp.remote-ip=209.85.215.175
Received: from mail-pg1-f175.google.com (mail-pg1-f175.google.com [209.85.215.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A771606A326
	for <bpf@vger.kernel.org>; Wed, 16 Dec 2026 15:18:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8A771606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ah9nnHFK
Received: by mail-pg1-f175.google.com with SMTP id 41be03b00d2f7-cd61cef87f1so939301a12.0
        for <bpf@vger.kernel.org>; Wed, 16 Dec 2026 07:18:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797434331; x=1798039131; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Py6+1PP8v80p66Eg1mMUVwu96nMlpFjL5nSL200xa1A=;
        b=ah9nnHFKOgqJwkwyGHJv1i1v+R2IHhqoQu04xU24hS3tguBI7fF1178r6Hw8dI2+dv
         BQgfWJ8K6EAMp1dTA86JfywxR4MnAyC5HEzB6IR9L8LfWAUvlFLfXRQFTTOH0LuxnIzY
         RWsQl4J8ShgJyi+H+Yl9g5l74qW/Uo3QaIZom1ujWGcSf8NIQ/0MHDFK6jcxYO3B6L84
         voGmxcoQjNMDdDilOQr8/N/rgFLr6qaw0rDVaocOWZdsO8lIH+/2FAfFnXhwfLpgkK14
         5fjbsh+k9Ttxv+Aq7e1GfgnpniNEiy1EoT1txr7X2CUuWowesr+nVcQmpSnQHxNw63Hv
         ZO7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797434331; x=1798039131;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Py6+1PP8v80p66Eg1mMUVwu96nMlpFjL5nSL200xa1A=;
        b=L8hg2njY0jf5jwIj7mGwTeYI0ZUtqygG2O564vGOG9YrZT9VZN+3X6nKW8TCgek1c6
         cCBihBCu0vngmP1tEEdKoyr30AcUJ/wdnJPlmS+NXWPCEwoWNCV5lv8F1GrcGbZgulBk
         bXMvHGQVQ7qynqnw4QX+b5vJ8WynXcEOrETb9RlKeVcfUuFVwMSLtmIu+FxoopJ8uGL/
         036wm3/GFzetyJ0hZIH+m+qwXcjugaOUDBa3uOkgn1YwsPnA5xiBR4tL3T5QXc2hEvBX
         1YGR+qM2Y8UawiTv6hE6m2QZ/zo2uRmjiCzb5tQ3yOvY/Zu6XLzJxSE3H4Vn/CEIfjxY
         xEqg==
X-Forwarded-Encrypted: i=1; AL+hErFwjRY3/6m3t5MSCe67JtDeOyFZF6nA07ipe6uVq1yaViaYw9GoYDwdsf4KDbQMw01jR2Y=@vger.kernel.org
X-Gm-Message-State: AB4q+uHqTwmhtNI4w42BqekLORYnDl7l95CPGJlmuJUSlko13GyoTE0L
	KxtgS6gEV19RbANhthYq0EEDDQeU7WHCkPSnAeYommMF19gBDaZ+iPTm
X-Gm-Gg: AZFdTZdTd60mqKnTY1LWhNVSFVe2LM8g/c2LCt9S7LEub+Aqy9mAzlyd96o+nioACPt
	C3rkEPgRo/BlH5ImYLEdrjbZ76yD7D2MrIBMyv4bMwC3ZRHdsppGtqnbOlNSb91+G28JKNjnVdp
	jQl/nyj8kxRaUkAjc7eNapFBRSMEP41IhLUMBUtTXnH2R0yI0QvtTbnri5ppPcpFjrgec4HzO54
	QZSNWp1jHBU3LOUM6TrHpMuwpbHEO6ixjp1KEEBa/G0ChY0fH0Zs/39DarOnxrYQ+cBM65NKs9G
	Kk3Wv9mlwxL5RpPuxhG1lZudJioVp9XcHEWDsZr5l8wFbq6YEVajHjG+gSlAqfejPA4PZ6cGUpr
	aU8zmjs4XHuSGE4rLVQBPzbVGrNQWmL6SMxqDKawvtqo14nVl1B7OyFVEPDKsSaNJBTIUznhOXF
	i7osj//z10eIHKqJPP9BHF5aGv8jl0f0Pf9SJrsRcBwrSoNVdp4UG4RiU/WDvsHEEkj2ZDc3Pxt
	EFgY8RzRAUZ09Z/zT9acCif8yrihBfFUuV3zM5IRSdw3t4UU+B3rs69lksfAafaV5/lEN0Kjpsb
	8jV6qRZb8pYUtcer/7U6CdY/Q2NDgNYwECm0NqkKoWwgOFY7UmyDWeY1akzkXDh776c/P7UTnNP
	UxMB3
X-Received: by 2002:a05:6a21:e101:b0:425:9228:aea0 with SMTP id adf61e73a8af0-4282fffedaamr2960239637.38.1797434330725;
        Wed, 16 Dec 2026 07:18:50 -0800 (PST)
Received: from gmail.com ([2409:8900:1a44:8071:f8c7:cfd6:8daa:4d87])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3dae6372esm3016257a12.7.2026.12.16.07.18.43
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 16 Dec 2026 07:18:50 -0800 (PST)
From: Yue Sun <samsun1006219@gmail.com>
To: davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	andrew+netdev@lunn.ch
Cc: netdev@vger.kernel.org,
	linux-rdma@vger.kernel.org,
	linux-can@vger.kernel.org,
	bpf@vger.kernel.org,
	bridge@lists.linux.dev,
	ipsec@lists.linux.dev,
	jgg@ziepe.ca,
	leon@kernel.org,
	jv@jvosburgh.net,
	mkl@pengutronix.de,
	mailhol@kernel.org,
	subash.a.kasiviswanathan@oss.qualcomm.com,
	sean.tranchetti@oss.qualcomm.com,
	sd@queasysnail.net,
	daniel@iogearbox.net,
	razor@blackwall.org,
	idosch@nvidia.com,
	olteanv@gmail.com,
	dsahern@kernel.org,
	steffen.klassert@secunet.com,
	herbert@gondor.apana.org.au,
	maoyixie.tju@gmail.com,
	xmei5@asu.edu
Subject: [RFC net 3/4] net: ipvlan: Check netlink credentials for cross-netns lower devices
Date: Wed, 16 Dec 2026 23:18:15 +0800
Message-ID: <20261216151816.29692-4-samsun1006219@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261216151816.29692-1-samsun1006219@gmail.com>
References: <20261216151816.29692-1-samsun1006219@gmail.com>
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

ipvlan_nl_changelink() and ipvlan_link_new() check CAP_NET_ADMIN in the
lower device's netns with ns_capable(), which only tests the sender.  A
request sent on a socket opened by an unprivileged process in its own
user namespace can therefore change an ipvlan whose real lower device
lives in another netns.

Use rtnl_dev_link_net_capable() with the request skb so the socket
creator is checked as well for implicit-destination messages.

When the device and lower device are in the same netns, the helper
uses the existing upper rtnetlink authorization. This patch
depends on both preceding rtnetlink patches.

AI-assisted review identified the discrepancy. In QEMU, targeted
tests reproduced the issue on Linux 7.4-rc7 and confirmed rejection
with the series applied alongside other fixes. Ordinary link
operations passed. These were targeted tests on virtual devices.
No upstream networking selftest or physical hardware result is claimed.
Reproducers are available privately to maintainers.

Fixes: 7cc9f7003a96 ("ipvlan: disallow userns cap_net_admin to change global mode/flags")
Signed-off-by: Yue Sun <samsun1006219@gmail.com>
---
 drivers/net/ipvlan/ipvlan_main.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/net/ipvlan/ipvlan_main.c b/drivers/net/ipvlan/ipvlan_main.c
index 6197d431d71e..9691c5dae156 100644
--- a/drivers/net/ipvlan/ipvlan_main.c
+++ b/drivers/net/ipvlan/ipvlan_main.c
@@ -507,7 +507,7 @@ static int ipvlan_nl_changelink(const struct sk_buff *skb,
 
 	if (!data)
 		return 0;
-	if (!ns_capable(dev_net(ipvlan->phy_dev)->user_ns, CAP_NET_ADMIN))
+	if (!rtnl_dev_link_net_capable(skb, dev, dev_net(ipvlan->phy_dev)))
 		return -EPERM;
 
 	if (data[IFLA_IPVLAN_MODE]) {
@@ -613,7 +613,7 @@ int ipvlan_link_new(struct net_device *dev, struct rtnl_newlink_params *params,
 		struct ipvl_dev *tmp = netdev_priv(phy_dev);
 
 		phy_dev = tmp->phy_dev;
-		if (!ns_capable(dev_net(phy_dev)->user_ns, CAP_NET_ADMIN))
+		if (!rtnl_dev_link_net_capable(params->skb, dev, dev_net(phy_dev)))
 			return -EPERM;
 	} else if (!netif_is_ipvlan_port(phy_dev)) {
 		/* Exit early if the underlying link is invalid or busy */
