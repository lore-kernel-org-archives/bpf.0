Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797434339;
	b=1WymJdG816Ww9BcgeDetgWwLCZGKLt50cWnIfR4/M+dFso5SOt1MVw+35ZC55joD+qOS
	 eCJdVS2yj3eDr8HkMhzMu9O3bcVPK4MEGKcDgk9vylCoGF+MdM2zM+6PvkKC0tcPRpiP6
	 GKVhV22B2VqqXgD4IVN7aH+0SRwSeMp5KHHm/xw2cNJslT4ynpBSN9R+AqdkeyIMG4xJO
	 wLCU5Xs4jMnjXyzCOlu1+wBmMKKrttEhfnd8E3+gIjvfCIW9WuDYSiTNN0FtVH3ycASxo
	 xg5VhEeEGOUDmAHMxEByRKWxb90oX53cfn6vqbmXMR3SR8oDzZhAUWJt93kabnSq2kA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797434339;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=WPucNp3uVCGu5PHyzV7TBlMkAr9onxgSphN5U6uC1yY=;
	b=KzDuOkNnM8YLTF/mOD8tTCIoaEYnfarfl2Pk+dywsDDO4D39DWsb1PRqIq0Bixen/j1Y
	 qOpm5JiclEa1lXL7u7g996F0WLYUlydcc3/E0rlhX6g4F1vTjgCivIvwl2hePnn80kJ8T
	 8Ja+BEVxiQxsX/4oC7/l71Nj4MVgQIQbyGgc9IvphmpmZZvvukGOmLhxBVcghwgKMjGG1
	 1b+cH6591+dmryFU1Nkx6zSzABcWSWgzv70nTherkzS9Pa1VIgkwGJyfFFB+DpIiAlCCy
	 u/d/3z/3iHhHblLfWlkj5vWYDEPK4gMfKriNGcMuLpisZ23mf9fRkpefNmjF2dK4dXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="0I9gh71/";
	arc=none smtp.remote-ip=209.85.215.173
Received: from mail-pg1-f173.google.com (mail-pg1-f173.google.com [209.85.215.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63759606A327
	for <bpf@vger.kernel.org>; Wed, 16 Dec 2026 15:18:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63759606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0I9gh71/
Received: by mail-pg1-f173.google.com with SMTP id 41be03b00d2f7-ce1525052a1so831905a12.2
        for <bpf@vger.kernel.org>; Wed, 16 Dec 2026 07:18:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797434338; x=1798039138; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WPucNp3uVCGu5PHyzV7TBlMkAr9onxgSphN5U6uC1yY=;
        b=0I9gh71/VhwGQ/fbD0QGP/RsWAhvQ4o2efETwmrZlol3DASBkZSixDW7HsEAgyGoLs
         zf8e7Xzm+ECeBIJGB3ijReUGewe2rZELgpQHECeHA8ja9s8BvcMxlBkShu1I58tcMVb0
         3Q2DRVicBqq47+7u8A28LkT+2oWTSb75Eh7FoYcABI1SMTxHb3EkiRWwvoOs4coXYoZW
         dzpWAQ9ecBlwk0Mg4Ryot3GFVSQHexVA4Bf2jNcNfPrkXj0HXEP9UKO8qHz+1RGgXz7l
         Vyb3ZFb2nUZlGzVHbwqP96A1636WkFQMiVlHQQPsq8iQEHl9rtk4mrY4ZtYy3T9xoN0p
         DVxQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797434338; x=1798039138;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=WPucNp3uVCGu5PHyzV7TBlMkAr9onxgSphN5U6uC1yY=;
        b=FB8H9DUOjTtjWQYodQCCpFzOWJDQn5VQHTBrtMvDYJY3tXwxSC6rNPcDBqAiHDl611
         g//VXY1Ri6ek4FQJPYMO0p6fBWhoIlImE6FgF8v6dJhL9y9U8tzikG82ekhP810Cxn8J
         HhX3UayZ0MXhEQ8RWzFdpqkaGPz27PjrRAelR3KkBgKP3skbAMQiNvScaPzIuo08C0nC
         fyRNBnkwrdpYS7/pP/leiVnFYDp0V9rkXhJbeFwhTS5h2k8LIglHvMdwcV0zGX2KutrH
         JEiF39fWv/GR2vmkiLHI0ju7ncQaAGVP5wYQ5N96iMPa19MqPM+jmknCMYNBsNJTJi8I
         wJCg==
X-Forwarded-Encrypted: i=1; AL+hErHuRxoDUdhhSEX0+4O/kMxVVIP/eGIertDAn/SZOwfTVy0vKr2aZPJY5Z34iM8Bw7hhgFg=@vger.kernel.org
X-Gm-Message-State: AB4q+uFkScsBOjzZQbVY99yUcgMiYZW9z9alnz421zUIZlXNyqexpAUv
	+ql6M+IUb5j9mK5HX4p5eWPXWMkqC792KUTf9MsE3zG+XMoVs42dNBLn
X-Gm-Gg: AZFdTZecskCsdNcLvFwiHg+mXTInI9PvUECd+vwFU0JOkywWh6ecmeVoGrLsJuuNNgp
	P4WsH+xxJ9BAKqOhUwavClZv1CabRCBgton2kM1oeDUd/Mgu+MPvypjYXpMtqAFz0QMas2mGFqs
	7ACT8ds9ekwni1PmOux446Jsc/FFvScFz2F2tzHg9aYqOZp8p7F1fZo6pG0a8W5NcCiisnims2U
	BWPcKOpcK+mjlV2R29mrL9Ik6+dGopK9WsalknOfdzBQ0j7lNJHRPZYpCsRqVqj/JWJG0VC8XE+
	4CvPLjrJ6rbRGsWteauFVaW98WpLGIAbpmzZ7SkUelAzif1t8k9JpB1NM0597b9fEjf2q8auZZT
	SKu6BNIbqcnZBnNLZjzHklgs7vblxTwa6bVKWFTmHdtkGVVb4D/TY9mmbxmGBwJ2fooPp6/4Vi6
	Rf/sll074MwnUu2NX/lGnsXyauHufSgSd2k6vwuz4uDvvmlDw+JLeOYyrCwO7PzRhFRWIT26C+M
	tE+MxxzvTlHlDRUc4WVF7bNALOYPErGefJrIf+4lMoIF+1hvAd8SfgXfz4i+tqFzpqaiEUws18R
	PmOS5q52J3cV3T8K2tfJqo18ITDjWTiqI1zV4m1yMC6ZxNXfSZoOHZRrofDFeSPd96BVi+zyTUZ
	xHVdNF28wwHudIOn0W+D2y277Jg==
X-Received: by 2002:a05:6a21:3282:b0:426:a12c:c3b9 with SMTP id adf61e73a8af0-4282da30cc9mr2653868637.9.1797434338187;
        Wed, 16 Dec 2026 07:18:58 -0800 (PST)
Received: from gmail.com ([2409:8900:1a44:8071:f8c7:cfd6:8daa:4d87])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3dae6372esm3016257a12.7.2026.12.16.07.18.51
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 16 Dec 2026 07:18:57 -0800 (PST)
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
Subject: [RFC net 4/4] net: macvlan: Check netlink credentials for bc_queue_len
Date: Wed, 16 Dec 2026 23:18:16 +0800
Message-ID: <20261216151816.29692-5-samsun1006219@gmail.com>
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

macvlan_validate() rejects an IFLA_MACVLAN_BC_QUEUE_LEN above the
default unless capable(CAP_NET_ADMIN) in the initial user namespace.
The validate callback has no request skb parameter, and
capable() only tests the sender and does not check the socket
creator's credentials.

Move the check into the newlink and changelink paths, where the request
skb is available. Use netlink_capable() to check the socket creator
for implicit-destination messages. In-kernel creation without an
skb keeps the capable() fallback.

The rtnetlink entry points have the request skb, although validate()
does not receive it. Invalid attributes are rejected by validate()
before the new permission check, so a malformed request can now
return -EINVAL instead of -EPERM. This patch depends on the
preceding rtnetlink patches.

AI-assisted review identified the discrepancy. In QEMU, targeted
tests reproduced the issue on Linux 7.4-rc7 and confirmed rejection
with the series applied alongside other fixes. Ordinary link
operations passed. These were targeted tests on virtual devices.
No upstream networking selftest or physical hardware result is claimed.
Reproducers are available privately to maintainers.

Fixes: 1a930d5734b7 ("macvlan: require init-userns CAP_NET_ADMIN to raise bc_queue_len")
Signed-off-by: Yue Sun <samsun1006219@gmail.com>
---
 drivers/net/macvlan.c | 34 +++++++++++++++++++++++++---------
 1 file changed, 25 insertions(+), 9 deletions(-)

diff --git a/drivers/net/macvlan.c b/drivers/net/macvlan.c
index b0509b352d32..76165c8be4b7 100644
--- a/drivers/net/macvlan.c
+++ b/drivers/net/macvlan.c
@@ -1353,15 +1353,6 @@ static int macvlan_validate(struct nlattr *tb[], struct nlattr *data[],
 	if (!data)
 		return 0;
 
-	if (data[IFLA_MACVLAN_BC_QUEUE_LEN] &&
-	    nla_get_u32(data[IFLA_MACVLAN_BC_QUEUE_LEN]) >
-			MACVLAN_DEFAULT_BC_QUEUE_LEN &&
-	    !capable(CAP_NET_ADMIN)) {
-		NL_SET_ERR_MSG_ATTR(extack, data[IFLA_MACVLAN_BC_QUEUE_LEN],
-				    "bc_queue_len above the default requires CAP_NET_ADMIN in the initial user namespace");
-		return -EPERM;
-	}
-
 	if (data[IFLA_MACVLAN_FLAGS] &&
 	    nla_get_u16(data[IFLA_MACVLAN_FLAGS]) & ~(MACVLAN_FLAG_NOPROMISC |
 						      MACVLAN_FLAG_NODST))
@@ -1482,6 +1473,23 @@ static int macvlan_changelink_sources(struct macvlan_dev *vlan, u32 mode,
 	return 0;
 }
 
+static int macvlan_check_bc_queue_len(const struct sk_buff *skb,
+				      struct nlattr *data[],
+				      struct netlink_ext_ack *extack)
+{
+	struct nlattr *attr = data ? data[IFLA_MACVLAN_BC_QUEUE_LEN] : NULL;
+
+	if (!attr || nla_get_u32(attr) <= MACVLAN_DEFAULT_BC_QUEUE_LEN)
+		return 0;
+
+	if (skb ? netlink_capable(skb, CAP_NET_ADMIN) : capable(CAP_NET_ADMIN))
+		return 0;
+
+	NL_SET_ERR_MSG_ATTR(extack, attr,
+			    "bc_queue_len above the default requires CAP_NET_ADMIN in the initial user namespace");
+	return -EPERM;
+}
+
 int macvlan_common_newlink(struct net_device *dev,
 			   struct rtnl_newlink_params *params,
 			   struct netlink_ext_ack *extack)
@@ -1496,6 +1504,10 @@ int macvlan_common_newlink(struct net_device *dev,
 	int macmode;
 	int err;
 
+	err = macvlan_check_bc_queue_len(params->skb, data, extack);
+	if (err)
+		return err;
+
 	if (!tb[IFLA_LINK])
 		return -EINVAL;
 
@@ -1653,6 +1665,10 @@ static int macvlan_changelink(const struct sk_buff *skb,
 	enum macvlan_macaddr_mode macmode;
 	int ret;
 
+	ret = macvlan_check_bc_queue_len(skb, data, extack);
+	if (ret)
+		return ret;
+
 	if (data &&
 	    (data[IFLA_MACVLAN_BC_QUEUE_LEN] || data[IFLA_MACVLAN_BC_CUTOFF]) &&
 	    !rtnl_dev_link_net_capable(skb, dev, dev_net(vlan->lowerdev))) {
