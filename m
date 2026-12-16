Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797434324;
	b=NUOYe7Se+j26Olakn/rC4epzW5Bu5FqNJCraldZBDsGmQdU0CEopq9q2pGeygD4l5AnO
	 QhAANldrWgtVTd1wOkGN5MJ1y+eQoxkt31gvELcgxL5WqisGBTYQlgxju80h/rdQnPX0Q
	 tlGsnpPc3sCWW/Aalu4V2YYN4TwLXT6XyYitpzgMPikuT4/A0QHQLGHeCnyvZvmj+hbWS
	 tRzd4wQm9aUkMNtnznL9ZBhTOeyuQHOzuXyLrAsvvyyl44EUImviSnAtJU+bE4cJKVTVf
	 Ly3KVc9D/e0BR18ARZ8GO6nqGVgJ0e6UluYRoAusPUMuSEQPE84sMg9NA5vOjBB2Fyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797434324;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=LuUu37yNh4VRwMU7XnxSJ7S5nmcbrhclNbZgfBj26Is=;
	b=MFhv951NCrgN4KF9QsBGotdmRjbxU/7eorhpzjs3hJFfhEdi543q9MXCliNbb5o3qJLV
	 m7dosIBpH/0Wfg+pUVP23gPDOgc2b4C9WbCBh9NhYG45Zxs3dz9TIpJx+mT6OAzbQNKo4
	 hwvDJbvfVFwhh0A8M4txTgCOABLve3yv6rk6YkEugljb7qMsDMVSu7uhzARDfzzB1BgUV
	 zzbsGbXaxEjGeTNoSBQr9J1f2YnSPCoDilHCEI4a2ETfOBNfVAKzGyqIrc/SOAICaUUOI
	 2/YC1evwpbaHZKlBjzFKJjNA4w55Dcn3QvhIm4OyCi7buYTDKMq0Fr/TECK7hmlU1fQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xTOJonyU;
	arc=none smtp.remote-ip=209.85.214.180
Received: from mail-pl1-f180.google.com (mail-pl1-f180.google.com [209.85.214.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D501F606A324
	for <bpf@vger.kernel.org>; Wed, 16 Dec 2026 15:18:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D501F606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xTOJonyU
Received: by mail-pl1-f180.google.com with SMTP id d9443c01a7336-2f1a4443407so11351215ad.3
        for <bpf@vger.kernel.org>; Wed, 16 Dec 2026 07:18:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797434323; x=1798039123; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LuUu37yNh4VRwMU7XnxSJ7S5nmcbrhclNbZgfBj26Is=;
        b=xTOJonyUau+5uUXoIJJ9WGl151mnz0f4rjE13nL/PIZee9rKt/hN+MQlQ4UUQ4cWNP
         b/TCNlEBa8MNg+EbguLXix4SfYrGpAIjOb0GsYFFIbeKyYG7xvQEn17WafTUOUwTvTNN
         wFeEXhLphED0CGgOE3WOijpYFEuVyNbKXc+M8XSq5WNIfcfC+2bv9IAcQ2On2xDGYfMW
         mOlo3L55np00FNBt2J2RJ0Mn9+LkAvnW4sgQtsMW9ijEUwf51OmDzOX0V+1GFzYiA6JA
         FNeZy8D0u2nAJapA2i6QQ6hLFz36X79iHIWmbud/LLHHdQy9Dj2UI/kHBziN9VDw6The
         U+SQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797434323; x=1798039123;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=LuUu37yNh4VRwMU7XnxSJ7S5nmcbrhclNbZgfBj26Is=;
        b=NnkyyogFh3uiE82OuZ0eXjUUOiWIakxIxvtMTpiNil45NLxCVZ75piJdy3KE0yuINF
         2XE0Abd5faZQP2ofm/p84gXNR1hashFUXyPUpL8CW+JBEx1nsZSDpYnBUfTRI9wUaiXE
         OfsZRHEz0ZPaX0UlCzgC4FYgGTMJGVx7e3YngqPomxnV6bq3zLgYLIthudOIZD4NH7v2
         XAkl6rLiGo/KA3bOIdFGGOsfgFTD/4hGGnRuPdvPIxHVJNJdCJVweei2oXoPXrhSJr4q
         oe+cFir1OIR9bh845uXNR497CtxCSa1ryKFqDDDh6QHpNjLyKpsAYAHrtp0uZbt/roKQ
         HvpQ==
X-Forwarded-Encrypted: i=1; AL+hErE60Fyntm+teAimluda4ShekaJ1NaT6OzYfszEKdmhvxc9k7ovbUbp9cOsz/PGrRfJG6TY=@vger.kernel.org
X-Gm-Message-State: AB4q+uF4fqy3moGgbxNBSO5U7qEsXdwugQeoarC8vZ03ZiPZVrfjoQaD
	2S4e6S5292EYAQkZ3amttGfDgKiExAKd8UEg373YAswDWHzh69besD0P
X-Gm-Gg: AZFdTZcwyFpvuGzVypOVFG8o/k15EMzuStKFwvKc3mc9S6sr8nGSOsrD17O5X8SVf+W
	NszhPbCn4L7Yt8QWgw6KriU7oq8p+1Yif6cPnMFk2n6eMMrsvxc1/4Fkms4FBELJR90qj/7ohbC
	3B18DqouF9wAgjPkEmw1e6zoxSnQZe9Snh8ycHEZJedHztRRfYiuo2Bq/QPnMfzWpf4Lz8iD2jD
	IHLwR9Ou39/sKjbFHOJTZPAhENuyUfZNMmDZBS/elb5/CCPJlg8o8YueQU6vOdz7lFnjC0pODPz
	VfXmS+A9xAue6xj+RVueZcboYT667BYi/uZsM1jQiV9SicoRAsDhJjeEsT4KEMHgFSQgL+pV1mD
	3+D0Mitd7svpyB871czHgur0C0KB/kXRLRek2feHSljl2H+LCLkuuj9XbuGI7lAu+GfLojdImsB
	od5pJiWY7wZZhiFsmfZyDiM4Hf6G++GDFCmQUpQTShqUZI83TIHff+EFxsQX9ENbQVfTB0wPFYa
	LHo6EBkUNikYZbBb+IQe0tuJj9i1WDd439W+MyOCg9Bb6lkFAEugFR0Slk8s8aOoPwF7pl/AZtB
	hsMfCcKnfQPsZk8MBzf4S/TA1oY1Ay+ZeCqrAUK9AX5Xz+sV6LH8WkYZ/MmI12VJpvAXBvekCvN
	jOQVxO3Zboq0A2ElhXuqlnxNJXA==
X-Received: by 2002:a17:902:ebc1:b0:2e6:913:57ed with SMTP id d9443c01a7336-2f52121d4f7mr24011925ad.14.1797434323032;
        Wed, 16 Dec 2026 07:18:43 -0800 (PST)
Received: from gmail.com ([2409:8900:1a44:8071:f8c7:cfd6:8daa:4d87])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3dae6372esm3016257a12.7.2026.12.16.07.18.35
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 16 Dec 2026 07:18:42 -0800 (PST)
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
Subject: [RFC net 2/4] net: rtnetlink: Check request credentials in cross-netns newlink/changelink
Date: Wed, 16 Dec 2026 23:18:14 +0800
Message-ID: <20261216151816.29692-3-samsun1006219@gmail.com>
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

In rtnl_link_ops newlink and changelink callbacks,
rtnl_dev_link_net_capable() checks CAP_NET_ADMIN in link_net via
ns_capable(), which only tests the task issuing the request, not the
creator of the netlink socket.  If a request is sent on a socket opened
by an unprivileged process (or in an unprivileged user namespace) and a
privileged task performs the send, the check passes even though the
socket creator lacks CAP_NET_ADMIN in link_net.

For implicit-destination messages with a request skb, use
netlink_ns_capable() so both the socket creator and sender are
checked, matching the netlink credential model. In-kernel
callers without an skb keep the ns_capable() fallback.

This follows the skb-aware changelink and newlink paths. RMNET
ndo_add_slave and ndo_del_slave callbacks are outside this series:
they have no request skb, pass NULL and retain the existing check.
Depends on the preceding rtnl_link_ops callback change.

AI-assisted review identified the discrepancy. In QEMU, targeted
tests reproduced the issue on Linux 7.4-rc7 and confirmed rejection
with the series applied alongside other fixes. Ordinary link
operations passed. These were targeted tests on virtual devices.
No upstream networking selftest or physical hardware result is claimed.
Reproducers are available privately to maintainers.

Fixes: 8165f7ff57d9 ("net: ip_gre: require CAP_NET_ADMIN in the device netns for changelink")
Signed-off-by: Yue Sun <samsun1006219@gmail.com>
---
 drivers/net/ethernet/qualcomm/rmnet/rmnet_config.c |  6 +++---
 drivers/net/geneve.c                               |  2 +-
 drivers/net/macsec.c                               |  2 +-
 drivers/net/macvlan.c                              |  4 ++--
 drivers/net/vxlan/vxlan_core.c                     |  2 +-
 include/net/rtnetlink.h                            |  3 ++-
 net/core/rtnetlink.c                               | 12 +++++++++---
 net/ipv4/ip_gre.c                                  |  4 ++--
 net/ipv4/ip_vti.c                                  |  2 +-
 net/ipv4/ipip.c                                    |  2 +-
 net/ipv6/ip6_gre.c                                 |  4 ++--
 net/ipv6/ip6_tunnel.c                              |  2 +-
 net/ipv6/ip6_vti.c                                 |  2 +-
 net/ipv6/sit.c                                     |  2 +-
 net/xfrm/xfrm_interface_core.c                     |  2 +-
 15 files changed, 29 insertions(+), 22 deletions(-)

diff --git a/drivers/net/ethernet/qualcomm/rmnet/rmnet_config.c b/drivers/net/ethernet/qualcomm/rmnet/rmnet_config.c
index 8158380e7e4d..93f868755b2f 100644
--- a/drivers/net/ethernet/qualcomm/rmnet/rmnet_config.c
+++ b/drivers/net/ethernet/qualcomm/rmnet/rmnet_config.c
@@ -313,7 +313,7 @@ static int rmnet_changelink(const struct sk_buff *skb,
 	if (!rmnet_is_real_dev_registered(real_dev))
 		return -ENODEV;
 
-	if (!rtnl_dev_link_net_capable(dev, dev_net(real_dev))) {
+	if (!rtnl_dev_link_net_capable(skb, dev, dev_net(real_dev))) {
 		NL_SET_ERR_MSG_MOD(extack,
 				   "request modifies device in another netns");
 		return -EPERM;
@@ -446,7 +446,7 @@ int rmnet_add_bridge(struct net_device *rmnet_dev,
 	struct rmnet_port *port, *slave_port;
 	int err;
 
-	if (!rtnl_dev_link_net_capable(slave_dev, dev_net(real_dev))) {
+	if (!rtnl_dev_link_net_capable(NULL, slave_dev, dev_net(real_dev))) {
 		NL_SET_ERR_MSG_MOD(extack,
 				   "request modifies device in another netns");
 		return -EPERM;
@@ -504,7 +504,7 @@ int rmnet_del_bridge(struct net_device *rmnet_dev,
 	struct net_device *real_dev = priv->real_dev;
 	struct rmnet_port *port;
 
-	if (!rtnl_dev_link_net_capable(slave_dev, dev_net(real_dev)))
+	if (!rtnl_dev_link_net_capable(NULL, slave_dev, dev_net(real_dev)))
 		return -EPERM;
 
 	port = rmnet_get_port_rtnl(slave_dev);
diff --git a/drivers/net/geneve.c b/drivers/net/geneve.c
index 6e924e11a422..4b8d71fcfe21 100644
--- a/drivers/net/geneve.c
+++ b/drivers/net/geneve.c
@@ -2472,7 +2472,7 @@ static int geneve_changelink(const struct sk_buff *skb,
 	struct geneve_config *cfg;
 	int err;
 
-	if (!rtnl_dev_link_net_capable(dev, geneve->net))
+	if (!rtnl_dev_link_net_capable(skb, dev, geneve->net))
 		return -EPERM;
 
 	/* If the geneve device is configured for metadata (or externally
diff --git a/drivers/net/macsec.c b/drivers/net/macsec.c
index 102fb73e6b7c..687ad9ec3b09 100644
--- a/drivers/net/macsec.c
+++ b/drivers/net/macsec.c
@@ -4001,7 +4001,7 @@ static int macsec_changelink_check_netns(const struct sk_buff *skb,
 		reaches_real_dev = true;
 
 	if (!reaches_real_dev ||
-	    rtnl_dev_link_net_capable(dev, dev_net(macsec->real_dev)))
+	    rtnl_dev_link_net_capable(skb, dev, dev_net(macsec->real_dev)))
 		return 0;
 
 	NL_SET_ERR_MSG(extack,
diff --git a/drivers/net/macvlan.c b/drivers/net/macvlan.c
index 56cc0b786f9a..b0509b352d32 100644
--- a/drivers/net/macvlan.c
+++ b/drivers/net/macvlan.c
@@ -1508,7 +1508,7 @@ int macvlan_common_newlink(struct net_device *dev,
 	 */
 	if (netif_is_macvlan(lowerdev)) {
 		lowerdev = macvlan_dev_real_dev(lowerdev);
-		if (!rtnl_dev_link_net_capable(dev, dev_net(lowerdev))) {
+		if (!rtnl_dev_link_net_capable(params->skb, dev, dev_net(lowerdev))) {
 			NL_SET_ERR_MSG(extack,
 				       "Creating a macvlan on a lower device in another network namespace requires CAP_NET_ADMIN in that namespace");
 			return -EPERM;
@@ -1655,7 +1655,7 @@ static int macvlan_changelink(const struct sk_buff *skb,
 
 	if (data &&
 	    (data[IFLA_MACVLAN_BC_QUEUE_LEN] || data[IFLA_MACVLAN_BC_CUTOFF]) &&
-	    !rtnl_dev_link_net_capable(dev, dev_net(vlan->lowerdev))) {
+	    !rtnl_dev_link_net_capable(skb, dev, dev_net(vlan->lowerdev))) {
 		NL_SET_ERR_MSG(extack,
 			       "Changing shared macvlan port settings requires CAP_NET_ADMIN in the lower device network namespace");
 		return -EPERM;
diff --git a/drivers/net/vxlan/vxlan_core.c b/drivers/net/vxlan/vxlan_core.c
index 8b5ce7e8afeb..4eca9fbabf61 100644
--- a/drivers/net/vxlan/vxlan_core.c
+++ b/drivers/net/vxlan/vxlan_core.c
@@ -4568,7 +4568,7 @@ static int vxlan_changelink(const struct sk_buff *skb,
 
 	cfg = rtnl_dereference(vxlan->cfg);
 
-	if (!rtnl_dev_link_net_capable(dev, vxlan->net))
+	if (!rtnl_dev_link_net_capable(skb, dev, vxlan->net))
 		return -EPERM;
 
 	err = vxlan_nl2conf(tb, data, dev, &conf, true, extack);
diff --git a/include/net/rtnetlink.h b/include/net/rtnetlink.h
index 58fc8f60ed7e..8450d171085b 100644
--- a/include/net/rtnetlink.h
+++ b/include/net/rtnetlink.h
@@ -259,7 +259,8 @@ int rtnl_configure_link(struct net_device *dev, const struct ifinfomsg *ifm,
 int rtnl_nla_parse_ifinfomsg(struct nlattr **tb, const struct nlattr *nla_peer,
 			     struct netlink_ext_ack *exterr);
 struct net *rtnl_get_net_ns_capable(struct sock *sk, int netnsid);
-bool rtnl_dev_link_net_capable(const struct net_device *dev,
+bool rtnl_dev_link_net_capable(const struct sk_buff *skb,
+			       const struct net_device *dev,
 			       const struct net *link_net);
 
 #define MODULE_ALIAS_RTNL_LINK(kind) MODULE_ALIAS("rtnl-link-" kind)
diff --git a/net/core/rtnetlink.c b/net/core/rtnetlink.c
index 4767a8775c5a..8b678380f7e2 100644
--- a/net/core/rtnetlink.c
+++ b/net/core/rtnetlink.c
@@ -2509,11 +2509,17 @@ struct net *rtnl_get_net_ns_capable(struct sock *sk, int netnsid)
 }
 EXPORT_SYMBOL_GPL(rtnl_get_net_ns_capable);
 
-bool rtnl_dev_link_net_capable(const struct net_device *dev,
+/* Callers without a request skb pass NULL to check only the current task. */
+bool rtnl_dev_link_net_capable(const struct sk_buff *skb,
+			       const struct net_device *dev,
 			       const struct net *link_net)
 {
-	return net_eq(link_net, dev_net(dev)) ||
-	       ns_capable(link_net->user_ns, CAP_NET_ADMIN);
+	if (net_eq(link_net, dev_net(dev)))
+		return true;
+	if (skb)
+		return netlink_ns_capable(skb, link_net->user_ns,
+					  CAP_NET_ADMIN);
+	return ns_capable(link_net->user_ns, CAP_NET_ADMIN);
 }
 EXPORT_SYMBOL_GPL(rtnl_dev_link_net_capable);
 
diff --git a/net/ipv4/ip_gre.c b/net/ipv4/ip_gre.c
index ad0a8eb65b23..d52e5bca91f0 100644
--- a/net/ipv4/ip_gre.c
+++ b/net/ipv4/ip_gre.c
@@ -1463,7 +1463,7 @@ static int ipgre_changelink(const struct sk_buff *skb, struct net_device *dev,
 	__u32 fwmark = t->fwmark;
 	int err;
 
-	if (!rtnl_dev_link_net_capable(dev, t->net))
+	if (!rtnl_dev_link_net_capable(skb, dev, t->net))
 		return -EPERM;
 
 	if (data && data[IFLA_GRE_COLLECT_METADATA] && !t->collect_md) {
@@ -1502,7 +1502,7 @@ static int erspan_changelink(const struct sk_buff *skb,
 	__u32 fwmark = t->fwmark;
 	int err;
 
-	if (!rtnl_dev_link_net_capable(dev, t->net))
+	if (!rtnl_dev_link_net_capable(skb, dev, t->net))
 		return -EPERM;
 
 	if (data && data[IFLA_GRE_COLLECT_METADATA] && !t->collect_md) {
diff --git a/net/ipv4/ip_vti.c b/net/ipv4/ip_vti.c
index abb47913bfa6..f880078f9961 100644
--- a/net/ipv4/ip_vti.c
+++ b/net/ipv4/ip_vti.c
@@ -596,7 +596,7 @@ static int vti_changelink(const struct sk_buff *skb, struct net_device *dev,
 	struct ip_tunnel_parm_kern p;
 	__u32 fwmark = t->fwmark;
 
-	if (!rtnl_dev_link_net_capable(dev, t->net))
+	if (!rtnl_dev_link_net_capable(skb, dev, t->net))
 		return -EPERM;
 
 	vti_netlink_parms(data, &p, &fwmark);
diff --git a/net/ipv4/ipip.c b/net/ipv4/ipip.c
index e3955e8015c1..29f5397ee2fc 100644
--- a/net/ipv4/ipip.c
+++ b/net/ipv4/ipip.c
@@ -505,7 +505,7 @@ static int ipip_changelink(const struct sk_buff *skb, struct net_device *dev,
 	bool collect_md;
 	__u32 fwmark = t->fwmark;
 
-	if (!rtnl_dev_link_net_capable(dev, t->net))
+	if (!rtnl_dev_link_net_capable(skb, dev, t->net))
 		return -EPERM;
 
 	if (ip_tunnel_netlink_encap_parms(data, &ipencap)) {
diff --git a/net/ipv6/ip6_gre.c b/net/ipv6/ip6_gre.c
index 8fd7e98fd4b5..556c86476516 100644
--- a/net/ipv6/ip6_gre.c
+++ b/net/ipv6/ip6_gre.c
@@ -2084,7 +2084,7 @@ static int ip6gre_changelink(const struct sk_buff *skb,
 
 	ign = net_generic(t->net, ip6gre_net_id);
 
-	if (!rtnl_dev_link_net_capable(dev, t->net))
+	if (!rtnl_dev_link_net_capable(skb, dev, t->net))
 		return -EPERM;
 
 	mutex_lock(&ign->tunnels_lock);
@@ -2347,7 +2347,7 @@ static int ip6erspan_changelink(const struct sk_buff *skb,
 	struct ip6gre_net *ign;
 	int err = 0;
 
-	if (!rtnl_dev_link_net_capable(dev, t->net))
+	if (!rtnl_dev_link_net_capable(skb, dev, t->net))
 		return -EPERM;
 
 	ign = net_generic(t->net, ip6gre_net_id);
diff --git a/net/ipv6/ip6_tunnel.c b/net/ipv6/ip6_tunnel.c
index 54ea3f762d80..dbefcb44c629 100644
--- a/net/ipv6/ip6_tunnel.c
+++ b/net/ipv6/ip6_tunnel.c
@@ -2118,7 +2118,7 @@ static int ip6_tnl_changelink(const struct sk_buff *skb,
 	struct ip6_tnl_net *ip6n = net_generic(net, ip6_tnl_net_id);
 	struct ip_tunnel_encap ipencap;
 
-	if (!rtnl_dev_link_net_capable(dev, net))
+	if (!rtnl_dev_link_net_capable(skb, dev, net))
 		return -EPERM;
 
 	if (dev == ip6n->fb_tnl_dev) {
diff --git a/net/ipv6/ip6_vti.c b/net/ipv6/ip6_vti.c
index ff46fdae43de..a9e4598ceafb 100644
--- a/net/ipv6/ip6_vti.c
+++ b/net/ipv6/ip6_vti.c
@@ -1046,7 +1046,7 @@ static int vti6_changelink(const struct sk_buff *skb, struct net_device *dev,
 	struct __ip6_tnl_parm p;
 	struct vti6_net *ip6n;
 
-	if (!rtnl_dev_link_net_capable(dev, net))
+	if (!rtnl_dev_link_net_capable(skb, dev, net))
 		return -EPERM;
 
 	ip6n = net_generic(net, vti6_net_id);
diff --git a/net/ipv6/sit.c b/net/ipv6/sit.c
index f5144123b6da..5b0eec0662e8 100644
--- a/net/ipv6/sit.c
+++ b/net/ipv6/sit.c
@@ -1764,7 +1764,7 @@ static int ipip6_changelink(const struct sk_buff *skb,
 	__u32 fwmark = t->fwmark;
 	int err;
 
-	if (!rtnl_dev_link_net_capable(dev, net))
+	if (!rtnl_dev_link_net_capable(skb, dev, net))
 		return -EPERM;
 
 	if (dev == sitn->fb_tunnel_dev)
diff --git a/net/xfrm/xfrm_interface_core.c b/net/xfrm/xfrm_interface_core.c
index 4921b40ecbcd..d6f5ed14b3fc 100644
--- a/net/xfrm/xfrm_interface_core.c
+++ b/net/xfrm/xfrm_interface_core.c
@@ -887,7 +887,7 @@ static int xfrmi_changelink(const struct sk_buff *skb, struct net_device *dev,
 	struct net *net = xi->net;
 	struct xfrm_if_parms p = {};
 
-	if (!rtnl_dev_link_net_capable(dev, net))
+	if (!rtnl_dev_link_net_capable(skb, dev, net))
 		return -EPERM;
 
 	xfrmi_netlink_parms(data, &p);
