Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=111.22.67.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798853019;
	b=hPZrOmksDkZwLpFd9fSWKx7ui1B8zd8Xm3w9HZ6/d0c80Ci3JA1VGHYBqQtv7Doj5nIO
	 udDGy2tLXnFyDUFqTnyiTZKI6OwMIcJ2XGW+ruFnBNdOLjqClVt/nJp7+aAow8+/Fs3VU
	 2G+PWdFIXh4YV9skQC8ixuEk7BDnRNl6ctm10152c2SE8F1N/IHDNxO2zcTlVE7+C8alQ
	 gAzGeNpfFckCqkG2+bS82QkkuL3LBhw39H0rlrN+sEC3Xt9nwF60bmey/4MEH8L9v38Na
	 cjASKrIRyH9hroHYawEaE/Q7vZBk16mqV/imBwp44722cOr+oB6RkSgctDGCRmva5rg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798853019;
	h=DMARC-Filter:DKIM-Signature:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:
	 X-RM-TRANSID:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:X-RM-TRANSID:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=GIujlu3GveUCXOa9jpohA1m4kDM0cUHxINGuBjWCwTU=;
	b=kAWVsCK+Jxmqb2jFqEYKJNZ28FJxTBOLYyHhV04VF2O47zlPdyGJ5PkDQxQr9vcGTRlC
	 228gLN/tUUYeE+bpxAf+0nKLBW643/DTmnCF2YKCUCOucMwjiyWyRDg8TcwKnAEPKSCr7
	 gtqKrWBpGwzRx6QEPLq73FgH6besi06Uqgx5evAKuDzEikEE8qSrv3m5HZNfZZ37E0g8x
	 NIZQkWT45fyWDjleUE3RPn9H5XFaK67U3aoWuvqsVPw4fglamp4DOVFrgE8enMUGRgyS8
	 Mt18BWh34uVznYdssfX+PIV4S7cIO4V+//QKZj9vfWU9qi0yDDUG6Pzu1CA90Lv89wA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cmss.chinamobile.com;
	spf=pass smtp.mailfrom=cmss.chinamobile.com;
	dkim=pass header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=aCajReas;
	arc=none smtp.remote-ip=111.22.67.137
Received: from cmccmta4.chinamobile.com (cmccmta4.chinamobile.com [111.22.67.137])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4B3AC606A68B;
	Sat,  2 Jan 2027 01:23:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4B3AC606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=aCajReas
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=cmss.chinamobile.com; s=default; l=0;
	h=from:subject:message-id:to:cc:mime-version;
	bh=47DEQpj8HBSa+/TImW+5JCeuQeRkm5NMpJWZG3hSuFU=;
	b=aCajReas0JoUNX7IP02nD6ZBPplbxDmTQxQ6F+xOICHAMYmMFg2i8/CeSrS5VpbRHdCYp7679528E
	 mwe+vNP3oXgoIN1+6EnXOT8KBY8gbBs0x+SmTihfliPXHEaiAwx3YttVXo8m2D8YjGOYpUn32q5Ged
	 jXKFGAzwp3KgU9h0=
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from spf.mail.chinamobile.com (unknown[10.188.0.87])
	by rmmx-syy-dmz-app04-12004 (RichMail) with SMTP id 2ee46b38519854f-3e3e3;
	Sat, 02 Jan 2027 09:23:37 +0800 (CST)
X-RM-TRANSID:2ee46b38519854f-3e3e3
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from  (unknown[8.153.199.75])
	by rmsmtp-syy-appsvr06-12006 (RichMail) with SMTP id 2ee66b38518ce4d-ff5e1;
	Sat, 02 Jan 2027 09:23:37 +0800 (CST)
X-RM-TRANSID:2ee66b38518ce4d-ff5e1
From: Haishuang Yan <yanhaishuang@cmss.chinamobile.com>
To: netdev@vger.kernel.org
Cc: davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	horms@kernel.org,
	David Ahern <dsahern@kernel.org>,
	Ido Schimmel <idosch@nvidia.com>,
	Alexander Lobakin <aleksander.lobakin@intel.com>,
	William Tu <u9012063@gmail.com>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Thomas Graf <tgraf@suug.ch>,
	Pravin B Shelar <pshelar@ovn.org>,
	bpf@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net 4/4] gre: don't send GSO packets with a sequence number in collect_md mode
Date: Fri,  1 Jan 2027 17:23:24 -0800
Message-ID: <20270102012324.87438-5-yanhaishuang@cmss.chinamobile.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20270102012324.87438-1-yanhaishuang@cmss.chinamobile.com>
References: <20270102012324.87438-1-yanhaishuang@cmss.chinamobile.com>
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

GSO gives all segments the same sequence number, and a receiver that
checks it drops all but the first. Devices with a configured sequence
number have no GSO for this reason, but in collect_md mode the metadata
of a packet can ask for one.

Turn GSO off for such packets in ndo_features_check().

Found by code review. In a VM, 1.5 s of TCP to a peer that checks the
sequence number transfers 50 to 250 MB before and 2 to 3 GB after.

Fixes: 77a5196a804e ("gre: add sequence number for collect md mode.")
Signed-off-by: Haishuang Yan <yanhaishuang@cmss.chinamobile.com>
---
 include/net/gre.h    |  4 ++++
 net/ipv4/gre_demux.c | 22 ++++++++++++++++++++++
 net/ipv4/ip_gre.c    |  2 ++
 net/ipv6/ip6_gre.c   |  2 ++
 4 files changed, 30 insertions(+)

diff --git a/include/net/gre.h b/include/net/gre.h
index b5dbe00ab15e..3e92388c2bc8 100644
--- a/include/net/gre.h
+++ b/include/net/gre.h
@@ -36,6 +36,10 @@ enum skb_drop_reason
 gre_parse_header(struct sk_buff *skb, struct tnl_ptk_info *tpi,
 		 bool ignore_csum_err, __be16 proto, int nhs);
 
+netdev_features_t gre_features_check(struct sk_buff *skb,
+				     struct net_device *dev,
+				     netdev_features_t features);
+
 static inline bool netif_is_gretap(const struct net_device *dev)
 {
 	return dev->rtnl_link_ops &&
diff --git a/net/ipv4/gre_demux.c b/net/ipv4/gre_demux.c
index 6c1d1fe914b8..47463954b073 100644
--- a/net/ipv4/gre_demux.c
+++ b/net/ipv4/gre_demux.c
@@ -17,11 +17,13 @@
 #include <linux/ip.h>
 #include <linux/netdevice.h>
 #include <linux/if_tunnel.h>
+#include <linux/if_vlan.h>
 #include <linux/spinlock.h>
 #include <net/protocol.h>
 #include <net/gre.h>
 #include <net/erspan.h>
 
+#include <net/dst_metadata.h>
 #include <net/icmp.h>
 #include <net/route.h>
 #include <net/xfrm.h>
@@ -163,6 +165,26 @@ gre_parse_header(struct sk_buff *skb, struct tnl_ptk_info *tpi,
 }
 EXPORT_SYMBOL(gre_parse_header);
 
+netdev_features_t gre_features_check(struct sk_buff *skb,
+				     struct net_device *dev,
+				     netdev_features_t features)
+{
+	const struct ip_tunnel_info *info;
+
+	features = vlan_features_check(skb, features);
+	if (!skb_is_gso(skb))
+		return features;
+
+	/* GSO would give all segments the same sequence number */
+	info = skb_tunnel_info(skb);
+	if (info && (info->mode & IP_TUNNEL_INFO_TX) &&
+	    test_bit(IP_TUNNEL_SEQ_BIT, info->key.tun_flags))
+		features &= ~NETIF_F_GSO_MASK;
+
+	return features;
+}
+EXPORT_SYMBOL_GPL(gre_features_check);
+
 static int gre_rcv(struct sk_buff *skb)
 {
 	const struct gre_protocol *proto;
diff --git a/net/ipv4/ip_gre.c b/net/ipv4/ip_gre.c
index 7aeec842d9be..8cfdceec6a1c 100644
--- a/net/ipv4/ip_gre.c
+++ b/net/ipv4/ip_gre.c
@@ -1051,6 +1051,7 @@ static const struct net_device_ops ipgre_netdev_ops = {
 	.ndo_stop		= ipgre_close,
 #endif
 	.ndo_start_xmit		= ipgre_xmit,
+	.ndo_features_check	= gre_features_check,
 	.ndo_siocdevprivate	= ip_tunnel_siocdevprivate,
 	.ndo_change_mtu		= ip_tunnel_change_mtu,
 	.ndo_get_stats64	= dev_get_tstats64,
@@ -1406,6 +1407,7 @@ static const struct net_device_ops gre_tap_netdev_ops = {
 	.ndo_init		= gre_tap_init,
 	.ndo_uninit		= ip_tunnel_uninit,
 	.ndo_start_xmit		= gre_tap_xmit,
+	.ndo_features_check	= gre_features_check,
 	.ndo_set_mac_address 	= eth_mac_addr,
 	.ndo_validate_addr	= eth_validate_addr,
 	.ndo_change_mtu		= ip_tunnel_change_mtu,
diff --git a/net/ipv6/ip6_gre.c b/net/ipv6/ip6_gre.c
index 6a01a5ffc94d..627586c9f4cb 100644
--- a/net/ipv6/ip6_gre.c
+++ b/net/ipv6/ip6_gre.c
@@ -1443,6 +1443,7 @@ static const struct net_device_ops ip6gre_netdev_ops = {
 	.ndo_init		= ip6gre_tunnel_init,
 	.ndo_uninit		= ip6gre_tunnel_uninit,
 	.ndo_start_xmit		= ip6gre_tunnel_xmit,
+	.ndo_features_check	= gre_features_check,
 	.ndo_siocdevprivate	= ip6gre_tunnel_siocdevprivate,
 	.ndo_change_mtu		= ip6_tnl_change_mtu,
 	.ndo_get_iflink		= ip6_tnl_get_iflink,
@@ -1859,6 +1860,7 @@ static const struct net_device_ops ip6gre_tap_netdev_ops = {
 	.ndo_init = ip6gre_tap_init,
 	.ndo_uninit = ip6gre_tunnel_uninit,
 	.ndo_start_xmit = ip6gre_tunnel_xmit,
+	.ndo_features_check = gre_features_check,
 	.ndo_set_mac_address = eth_mac_addr,
 	.ndo_validate_addr = eth_validate_addr,
 	.ndo_change_mtu = ip6_tnl_change_mtu,
-- 
2.43.0



