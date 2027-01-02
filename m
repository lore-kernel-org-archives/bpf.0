Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=111.22.67.139
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798853018;
	b=p5kq/n+1joUMesu+i5JxjyNR8YGX4zxsLsm4PZA071/wXnOKL4+kaVLyk9EwID881U5s
	 +wSbPkPhmGtud+YFGdfk1JbbpW09QB0cLxiARNW0L49gAvPrsFmZqkqxj6yM9SKiTcn2D
	 YW5lxN9uToDrvu430whH2EKXoGiJIbLdVUMoyff4mH1mXELNzIBGx2yiLYv+7ehQv4Agg
	 tzx41pJwjQeXJMQ1qL6dUejXWpgu0fEVYLFH2dIvRXE3vEPfkchfdaf3IMxzAK22DLFnb
	 3YRikkbXOGdQ6t1JzdoT1xoVfimZ4w9gYIy9vpK1CBbeFA8i3hYfP4/YfBrBh0TGcaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798853018;
	h=DMARC-Filter:DKIM-Signature:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:
	 X-RM-TRANSID:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:X-RM-TRANSID:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=n2vbXXQgagRnkF7MAQZBtkQEGHjI3LEglc7fCeprY/0=;
	b=VUW11rcgfXK0nx+SesAwTnFkG6R0IJHhyHeS4ctkE89fOHFyW3O7xxHQSwUsNrRGchaG
	 TeLba3JCR/Ihaog7Vf4e46ytG3TVfDo8xzcZy3NEOxXQCEneAmhFxquqPEPHsXTQiWc1X
	 +xslyuOf0ZxE4df4uTUwq9E6m384A+z5QjNR6dPdl8IaJk4cgKH4c8g4sQ80H4c+R5lBj
	 aUW0uKAR+Bign1aqMnp2jVYGDWzEKWjFxTM8zRk6sArtATleMw5diBqvvGuIkpYGTNZ1w
	 Qf4eTqdvJ2HVDIcoDWy/zQ1iD4Zy3Cq46uRa945KXR0QFAOmD2cXoi/dwNY4l7gQ+8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cmss.chinamobile.com;
	spf=pass smtp.mailfrom=cmss.chinamobile.com;
	dkim=pass header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=D2xFIhiu;
	arc=none smtp.remote-ip=111.22.67.139
Received: from cmccmta6.chinamobile.com (cmccmta6.chinamobile.com [111.22.67.139])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id AEC93606A68C;
	Sat,  2 Jan 2027 01:23:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AEC93606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=D2xFIhiu
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=cmss.chinamobile.com; s=default; l=0;
	h=from:subject:message-id:to:cc:mime-version;
	bh=47DEQpj8HBSa+/TImW+5JCeuQeRkm5NMpJWZG3hSuFU=;
	b=D2xFIhiunR33nE8pTuYOqC5B78jEZYyxGsbu5HyzNaMyomTgQfbA1I4NIJ+XiT+UokW4O6d9/ndR3
	 2plhgo/lnbSMyCKn8AGpj+b/zkF7Pq/i8xXlk1KEh92mgpNBkaZWHttYH4xWJuvAPHWoFJMZJASerQ
	 XYv2fYudPNENtAZY=
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from spf.mail.chinamobile.com (unknown[10.188.0.87])
	by rmmx-syy-dmz-app01-12001 (RichMail) with SMTP id 2ee16b385196106-7a5b9;
	Sat, 02 Jan 2027 09:23:35 +0800 (CST)
X-RM-TRANSID:2ee16b385196106-7a5b9
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from  (unknown[8.153.199.75])
	by rmsmtp-syy-appsvr06-12006 (RichMail) with SMTP id 2ee66b38518ce4d-ff5db;
	Sat, 02 Jan 2027 09:23:34 +0800 (CST)
X-RM-TRANSID:2ee66b38518ce4d-ff5db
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
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH net 2/4] ip6_gre: take the checksum flag from the metadata for GSO
Date: Fri,  1 Jan 2027 17:23:22 -0800
Message-ID: <20270102012324.87438-3-yanhaishuang@cmss.chinamobile.com>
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

In collect_md mode, __gre6_xmit() builds the GRE header from the flags in
the tunnel metadata, but its callers take the GSO type from the flags of
the device. As in ip_gre, GSO packets with a checksum then go out with
stale bytes in the checksum field.

Call gre_handle_offloads() in __gre6_xmit(), where the flags of the
header are known.

Found by code review. In a VM, 1.5 s of TCP to a peer that verifies the
checksum transfers less than 1 MB before and 4.3 GB after.

Fixes: 6712abc168eb ("ip6_gre: add ip6 gre and gretap collect_md mode")
Cc: stable@vger.kernel.org
Signed-off-by: Haishuang Yan <yanhaishuang@cmss.chinamobile.com>
---
 net/ipv6/ip6_gre.c | 28 +++++++++++++---------------
 1 file changed, 13 insertions(+), 15 deletions(-)

diff --git a/net/ipv6/ip6_gre.c b/net/ipv6/ip6_gre.c
index 3ed1adbcff34..6a01a5ffc94d 100644
--- a/net/ipv6/ip6_gre.c
+++ b/net/ipv6/ip6_gre.c
@@ -735,6 +735,7 @@ static netdev_tx_t __gre6_xmit(struct sk_buff *skb,
 	struct ip6_tnl *tunnel = netdev_priv(dev);
 	IP_TUNNEL_DECLARE_FLAGS(flags);
 	__be16 protocol;
+	int err;
 
 	if (dev->type == ARPHRD_ETHER)
 		IPCB(skb)->flags = 0;
@@ -773,6 +774,11 @@ static netdev_tx_t __gre6_xmit(struct sk_buff *skb,
 		ip_tunnel_flags_and(flags, flags, key->tun_flags);
 		tun_hlen = gre_calc_hlen(flags);
 
+		err = gre_handle_offloads(skb, test_bit(IP_TUNNEL_CSUM_BIT,
+							flags));
+		if (err)
+			return err;
+
 		if (skb_cow_head(skb, dev->needed_headroom ?: tun_hlen + tunnel->encap_hlen))
 			return -ENOMEM;
 
@@ -784,11 +790,16 @@ static netdev_tx_t __gre6_xmit(struct sk_buff *skb,
 				 0);
 
 	} else {
+		ip_tunnel_flags_copy(flags, tunnel->parms.o_flags);
+
+		err = gre_handle_offloads(skb, test_bit(IP_TUNNEL_CSUM_BIT,
+							flags));
+		if (err)
+			return err;
+
 		if (skb_cow_head(skb, dev->needed_headroom ?: tunnel->hlen))
 			return -ENOMEM;
 
-		ip_tunnel_flags_copy(flags, tunnel->parms.o_flags);
-
 		gre_build_header(skb, tunnel->tun_hlen, flags,
 				 protocol, tunnel->parms.o_key,
 				 test_bit(IP_TUNNEL_SEQ_BIT, flags) ?
@@ -815,11 +826,6 @@ static inline int ip6gre_xmit_ipv4(struct sk_buff *skb, struct net_device *dev)
 		prepare_ip6gre_xmit_ipv4(skb, dev, &fl6,
 					 &dsfield, &encap_limit);
 
-	err = gre_handle_offloads(skb, test_bit(IP_TUNNEL_CSUM_BIT,
-						t->parms.o_flags));
-	if (err)
-		return -1;
-
 	err = __gre6_xmit(skb, dev, dsfield, &fl6, encap_limit, &mtu,
 			  skb->protocol);
 	if (err != 0) {
@@ -855,10 +861,6 @@ static inline int ip6gre_xmit_ipv6(struct sk_buff *skb, struct net_device *dev)
 	    prepare_ip6gre_xmit_ipv6(skb, dev, &fl6, &dsfield, &encap_limit))
 		return -1;
 
-	if (gre_handle_offloads(skb, test_bit(IP_TUNNEL_CSUM_BIT,
-					      t->parms.o_flags)))
-		return -1;
-
 	err = __gre6_xmit(skb, dev, dsfield, &fl6, encap_limit,
 			  &mtu, skb->protocol);
 	if (err != 0) {
@@ -883,10 +885,6 @@ static int ip6gre_xmit_other(struct sk_buff *skb, struct net_device *dev)
 	    prepare_ip6gre_xmit_other(skb, dev, &fl6, &dsfield, &encap_limit))
 		return -1;
 
-	err = gre_handle_offloads(skb, test_bit(IP_TUNNEL_CSUM_BIT,
-						t->parms.o_flags));
-	if (err)
-		return err;
 	err = __gre6_xmit(skb, dev, dsfield, &fl6, encap_limit, &mtu, skb->protocol);
 
 	return err;
-- 
2.43.0



