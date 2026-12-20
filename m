Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797729629;
	b=VIcj4iSfHlbnxgl1UOBT8GO3oYZHn3h1Vinn9k0ZEREBvBoX7lUPtxLxlefiJMJ3Xs7w
	 PBdf7/sAo5Oa5Y7As6y14KyPCkF4eJK9s8QGhD1VGy+Nwa+nVHftrUpdJFUU9drZsLLE6
	 UbmSZFvHMJPbhdE6FlPB7diRJ9X2rfzkvJeLcgNPQkEMUTyK/DNMSZMd98V5BOM6A21BA
	 pk51nnCq9QziarWtwU9SVj4FfCsP+10ZRTr19jrWkC+XyAvDbumXlK3YGkKAAToW7xwze
	 6cooWuJLuw62t5ZhydV5eoqkf8VX8LKFnGhy+jaiPtXza/mdFuzNr+ZOw+eLrgW2xpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797729629;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=0Bx6XKNQlUuutvHQId0Wn0HZuQKg44ONnra8LuZ9/ps=;
	b=iBgQ6N/MndkRLQTM6X4nKhbbk2VGvdWx9E/sy7mv271CPlrbuWUS3e1j7ANmgw+7AwB/
	 sArKnVKYMgnK1Fi/rg7yBzXCIWqpabndeqHpiNkDCX4HYtIv29I252Szzm5tqiVZeiraA
	 3XO5YvnRMTFaQfRKqnqAm28oS/Yr1amYwVTW4YDGz/6D4MD70ofSrdjIw2PptXdp74KC4
	 dnTHkK8BVYTE9byoExg0OFCk3S0632GZyF2AyeO3aXwEqBC6v+XOuInPykiY2OsguAac2
	 JklS79qcVh8Ij3D4QMlU78PQFpRHteps68c/0CDxna69T9bpFwEVNaZ5QxNTTUhG2Iw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HF5vyRNk;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B22EE606A333
	for <bpf@vger.kernel.org>; Sun, 20 Dec 2026 01:20:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B22EE606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HF5vyRNk
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-38aa3c6e5fcso712734eec.1
        for <bpf@vger.kernel.org>; Sat, 19 Dec 2026 17:20:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797729628; x=1798334428; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0Bx6XKNQlUuutvHQId0Wn0HZuQKg44ONnra8LuZ9/ps=;
        b=HF5vyRNk6leso+lJvXFrcH5pCmupFX/zgRNlUHJzE72u5G8hK07SsLWOyjdLpH9Fv+
         K7tMDg06RjG15mbsCeSrFiFCFYI4rm+pbZKzaIOQunw7sPkbFNR+v2dEyg2n+ZyXrrI7
         tB7O1XaiySsmplT0EE+UQGgqpyijUVRp84xJUw2QkuPmr6JsEWYoWZvMiuahMVtcex0x
         Qx8PcuLQZrbdP7cZKeToXU0Qvc9yMZ60B3b6MI5dLl9JQj6v6DSKfqsAFkYsSmOlQ+1J
         tEt/SvAKXwaS8JmYqjWrbhqLrxiDieQhSwNSG33nVBU2+bkEHw6q4CujoIcdbfC82AcY
         mWlw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797729628; x=1798334428;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=0Bx6XKNQlUuutvHQId0Wn0HZuQKg44ONnra8LuZ9/ps=;
        b=S5hj9n07TglPvUpYqtNZ5E1fXzo8sxbZouRrkiUTHf5trXIncZsx7R6AuAvM7k54Y1
         nxvRT3sdm8sz2SwQ+hdM3GPLj8I11kzXX0iW3Um4ld4gIqHBAJs5gxF9iFiuI1eDg9l0
         mH3MEi/V/aqdblKdHOkBpfS4CRlrebIog7RE1b1ThpPQCirmubfftUI80TGWhLnWSKA0
         fpa8yhaZwkqEVWx0w3nXRfNpP7xC4WgAgfkwaRzI9f7kCVYSDB+NXvav9ErIywGxCfkv
         mwN3/3u+kjgWKtGkXXJ0B0JdtS6b+I8voqPAO04iSI8V866vVuujRFmVYfM4+s+pOGw0
         e+AA==
X-Forwarded-Encrypted: i=1; AL+hErEV42CzvepZ5X7h58b/biNojm92T0VFGD3AI251hBsUzuzRsCQueGNwgAky+nSp6K17w7s=@vger.kernel.org
X-Gm-Message-State: AB4q+uHFDf6orgMwyP9DohdTBkF2By5sHeUXDsnGYZvG512l9IupPXm/
	v1uz2ljHh2hXIKAXbUkZdb7j+s2zsqItfICknMZeMVm0zF69/CyYoQZo
X-Gm-Gg: AZFdTZe0EsKRx2nftm/41peLslTTPFQ2P3giSSuCYu43xSWqmrAO+Ru045KqloQpKMc
	mdd8mJ3/R0ccue72GTHUumo8Q/hJJq2ZavS66fAtOF/jStzFZr1Z3ppi/kTkKAdMHyLwiJ+m0eR
	HI5/zghA8xeMyXUd8PFrtx6eAF8wHcxdGqBBqYdqiZ4gM1fBa/+0YtK7jzfJMvSOUh2Kg+3/+ir
	RZhASSjgrqib+ZG7i6ErxVNPTIyFgpOefjoMA9Pn3CPZ8uideGqOJXiTlqa9Z/di9N3oNU/SoC9
	dZWse+luU4U2pbmA2ntcOoNozm8yPRAfZPVdYZr6q/vdyDQIDXWdUabXlv4/K22dv14jEjSj2sE
	BkJO7eyuil29b7ZLdldhutlOpNYaz5JSmKhu+IEtqp2/DM42P6lgAYWtn8CL1fWrglL7cZCOq4q
	D/VshUFhQewfBq1MQcWzfRrR0AzlOCjr5gnV1AEs2Ep9hZFZn7MIhhx45LIznVjQW79Kzppn5vo
	Yw/kVycWBrIhF5vc5aQjbPI0PzykTJgOQc/E+9AEU+hWYn/ALA+qBgBucy8e55D9IBaxGBlLR5s
	dwtybZkUa2rw9WJp7qWMPU+emwiS7WGDd8ii/7KzViP0JMvHTCVZwyt04qTPe5aZLmfQUlV7Q/g
	80sBMZNXsn7Aw7YPcOH+a/zggYFUsqUXlIA==
X-Received: by 2002:a05:693c:2d89:b0:389:cc60:a569 with SMTP id 5a478bee46e88-38a9a024062mr4720620eec.3.1797729627733;
        Sat, 19 Dec 2026 17:20:27 -0800 (PST)
Received: from d4082dd914b5.tail196be.ts.net (vldb.skku.ac.kr. [115.145.173.180])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a30030bsm11042697eec.9.2026.12.19.17.20.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 17:20:27 -0800 (PST)
From: Kyuwon Cho <kyuwoncho18@gmail.com>
To: "David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: David Ahern <dsahern@kernel.org>,
	Ido Schimmel <idosch@nvidia.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Ilya Maximets <i.maximets@ovn.org>,
	Jiri Benc <jbenc@redhat.com>,
	Edward Cree <ecree@solarflare.com>,
	Edward Cree <ecree.xilinx@gmail.com>,
	Jesse Gross <jesse@kernel.org>,
	Julius Bairaktaris <julius@bairaktaris.de>,
	Hangbin Liu <hangbin.liu@linux.dev>,
	Steffen Klassert <steffen.klassert@secunet.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Andrii Nakryiko <andrii@kernel.org>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Jiri Olsa <jolsa@kernel.org>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	John Fastabend <john.fastabend@gmail.com>,
	Stanislav Fomichev <sdf@fomichev.me>,
	David Lebrun <david.lebrun@uclouvain.be>,
	Alexander Aring <alex.aring@gmail.com>,
	Nick Hudson <nhudson@akamai.com>,
	Max Tottenham <mtottenh@akamai.com>,
	Anna Glasgall <aglasgal@akamai.com>,
	Mathieu Xhonneux <m.xhonneux@gmail.com>,
	netdev@vger.kernel.org,
	bpf@vger.kernel.org,
	ipsec@lists.linux.dev
Subject: [PATCH net v4 2/6] ip_tunnel: clear encapsulation metadata on decapsulation
Date: Sun, 20 Dec 2026 10:20:00 +0900
Message-ID: <5d784bff984ce570e7c115c36d43ec8ecd70fce2.1797722463.git.kyuwoncho18@gmail.com>
In-Reply-To: <cover.1797722463.git.kyuwoncho18@gmail.com>
References: <cover.1797722463.git.kyuwoncho18@gmail.com>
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

iptunnel_handle_offloads() records inner headers when a packet is
encapsulated.  For a non-GSO skb without CHECKSUM_PARTIAL, it then clears
skb->encapsulation so that another encapsulation replaces that record.

After nested IPIP packets are decapsulated, iptunnel_pull_offloads()
clears skb->encapsulation but leaves the most recent inner protocol and
header record active.  The recorded inner_network_header can then precede
skb->data.  If MPLS is pushed, skb_mpls_push() retains the stale offset,
and OVS fragmentation uses the negative network offset as an unsigned
copy length.

Use skb_clear_encap() when removing tunnel offload state.  This clears the
inner protocol marker and the other encapsulation metadata together.  A
later encapsulation or MPLS push will record current inner headers.

geneve_post_decap_hint() marks the skb as encapsulated again when a GRO
hint describes another UDP tunnel below the removed Geneve header, and
relied on the inner protocol surviving iptunnel_pull_header().  That
value and the inner header offsets come from GRO, or from
virtio_net_hdr_tnl_to_skb() for a packet written by tun, tap or vhost.
Save the inner protocol and its type before the Geneve header is pulled
and restore them before the remaining tunnel metadata is marked valid,
so that GRO-hinted Geneve GSO keeps working.  The hinted ethertype
cannot be used instead: a virtio packet has inner_mac_header equal to
inner_network_header and an L3 inner protocol, so ETH_P_TEB from the
hint of a nested VXLAN tunnel would make software GSO drop it.

Fixes: a09a4c8dd1ec ("tunnels: Remove encapsulation offloads on decap.")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/netdev/179638227378.3146.17732161383387547386@kernel.org/
Signed-off-by: Kyuwon Cho <kyuwoncho18@gmail.com>
---
 drivers/net/geneve.c     | 14 ++++++++++----
 include/net/ip_tunnels.h |  2 +-
 2 files changed, 11 insertions(+), 5 deletions(-)

diff --git a/drivers/net/geneve.c b/drivers/net/geneve.c
index 0ab729f055ea..429493e923d4 100644
--- a/drivers/net/geneve.c
+++ b/drivers/net/geneve.c
@@ -576,8 +576,8 @@ geneve_opt_gro_hint_validate_csum(const struct sk_buff *skb,
 }
 
 static int geneve_post_decap_hint(const struct sock *sk, struct sk_buff *skb,
-				  unsigned int gh_len,
-				  struct genevehdr **geneveh)
+				  unsigned int gh_len, __be16 nested_proto,
+				  u8 nested_proto_type, struct genevehdr **geneveh)
 {
 	const struct geneve_opt_gro_hint *gro_hint;
 	unsigned int len, total_len, hint_off;
@@ -628,6 +628,8 @@ static int geneve_post_decap_hint(const struct sock *sk, struct sk_buff *skb,
 	 * After stripping the outer encap, the packet still carries a
 	 * tunnel encapsulation: the nested one.
 	 */
+	skb->inner_protocol = nested_proto;
+	skb->inner_protocol_type = nested_proto_type;
 	skb->encapsulation = 1;
 
 	/* GSO expect a valid transpor header, move it to the current one. */
@@ -671,7 +673,8 @@ static int geneve_udp_encap_recv(struct sock *sk, struct sk_buff *skb)
 	struct genevehdr *geneveh;
 	struct geneve_dev *geneve;
 	struct geneve_sock *gs;
-	__be16 inner_proto;
+	__be16 inner_proto, nested_proto;
+	u8 nested_proto_type;
 	int opts_len;
 
 	/* Need UDP and Geneve header to be present */
@@ -701,6 +704,8 @@ static int geneve_udp_encap_recv(struct sock *sk, struct sk_buff *skb)
 	}
 
 	opts_len = geneveh->opt_len * 4;
+	nested_proto = skb->inner_protocol;
+	nested_proto_type = skb->inner_protocol_type;
 	if (iptunnel_pull_header(skb, GENEVE_BASE_HLEN + opts_len, inner_proto,
 				 !net_eq(geneve->net, dev_net(geneve->dev)))) {
 		dev_dstats_rx_dropped(geneve->dev);
@@ -713,7 +718,8 @@ static int geneve_udp_encap_recv(struct sock *sk, struct sk_buff *skb)
 	 */
 	geneveh = geneve_hdr(skb);
 	if (geneve_post_decap_hint(sk, skb, sizeof(struct genevehdr) +
-				   opts_len, &geneveh)) {
+				   opts_len, nested_proto, nested_proto_type,
+				   &geneveh)) {
 		DEV_STATS_INC(geneve->dev, rx_errors);
 		goto drop;
 	}
diff --git a/include/net/ip_tunnels.h b/include/net/ip_tunnels.h
index 5cccf4c0e691..90f4c9ca1cc1 100644
--- a/include/net/ip_tunnels.h
+++ b/include/net/ip_tunnels.h
@@ -669,7 +669,7 @@ static inline int iptunnel_pull_offloads(struct sk_buff *skb)
 					       NETIF_F_GSO_SHIFT);
 	}
 
-	skb->encapsulation = 0;
+	skb_clear_encap(skb);
 	return 0;
 }
 
-- 
2.43.0

