Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797264805;
	b=TBEmm/k0A07CBK/Zs9NkZGwTIpraOXK/QEWB0eR7tXbTZFNG1vCypsuiiAHXZpyuKWZz
	 w4tRSf0oJ3eT+TVYyQcgMkiv60VpSOo5CwUgjaSqGtL0WAbDftJvQgZQphmjg5/FEFtNK
	 7+vtTFfYDYdmnBiqJSTyMfy3i3nZC2+AjceNtv39O/t+UlYBWIWzpLgWvFm/eduTaykdj
	 VnNCx3Fyv2UIHIOwbw7pE+TbgD5eTUgaa8S6bm7BGgnFTQrXDhB/MMZJa4yB6fFOIfetM
	 41B9VIta2KnhP9+sY6uUKjlcXfPgncmFQhhDJbQaMuoxAMtsVrqNVsf9WC0oSGugukA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797264805;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/59iydJJzBeGNwHI+3ZmDBxQyiHqs+ls1Taa4KT8uNw=;
	b=VPcyjoO58peJ9M/spRZ+FZPbgeDt7KDiisjPNTVHczmRCc7NvaRfrc6PRuNshviXItaR
	 igKGs2g52twhIfqZ1x2YUK4wbBeLzHM1qwBpzMgGzoKdUW8PLmmamBS/45QtlFBG00X5A
	 J1yVJXJPQc8yKpDTRil4aFiPJKCTUfzfI/CxfFPg9fpSe9YrfTG+BMXfuqHT84CvwOhmq
	 6b6KKh2Zn+K2I9WS82f5CvKOc6ilBBRmT4t6gtcAl7A7Zbavn4lUjVfRATTFK2s7L2q8C
	 /WoWnZLZMCGet0kxszg9qX05ZgBDOAKa23ZeoRAa5BGUH4/oqab4VXmNC38/50syPzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kmQU5wA1;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53416606A31D
	for <bpf@vger.kernel.org>; Mon, 14 Dec 2026 16:13:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53416606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kmQU5wA1
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-3874cf36e63so5454410eec.0
        for <bpf@vger.kernel.org>; Mon, 14 Dec 2026 08:13:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797264804; x=1797869604; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/59iydJJzBeGNwHI+3ZmDBxQyiHqs+ls1Taa4KT8uNw=;
        b=kmQU5wA1MwmEoXQnrxRK0MllVKk3b8kS/k5/OyMSseEx/EYq16qgC7/TDvheWnVUGG
         a3rEvw3bdqyCZ+YWc9w+rkU0vAQkTu7xnOZbq8c9UmhZY7xKvwWgT3rBlVIyY4BMQ8nk
         0DLPWFsbhWbTpNJ0AiE+ZuPaXuvLOynGGM7+XwOpLwh1oHviKBg/5kGcpe/ZVAyM6+oV
         5VS6PY1gCHyB7sPvvIUUYSkE5D08MaHGymF067ALkfgvVZ0lWJEuZ2TPCsD2FSy4DoxF
         g/Ht3klrL2zbspMOC62Mu+2WnpBXOTdmE5X22JZq3EPhlAV8A0FeQrgAQmu4besud2ic
         xAAg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797264804; x=1797869604;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/59iydJJzBeGNwHI+3ZmDBxQyiHqs+ls1Taa4KT8uNw=;
        b=GkbR5i5RUd6q0Gu9RazkCPepnQddhzCCza6beL/SMkJg+PH5OuetLaLRzCsY7vDqpy
         jNQ5UiHDTyxBz/MzTeQI+vVB1K24m/Pol7soqLsg80tYFbSwrOKIZUBZxOVA8a3jsOya
         3vr4UWHJ3jldu1fCK08qWyfKxmQkC7M0GUChkYDSc7gs1i0EoAB74hvKH51KZXYWFf7W
         NCJCV+nEqf9Tod4NvivcyrfIZ3nbbSMscsOprMbSlO9WxkAlOFjuIDyifkPftRTiTVwB
         Swh5oVPfdMcgdBl+iyRLR0Aw01M36tyZNCZnqtTHFpQko9LoSQltyO4izhdx1/DToGHW
         N1WA==
X-Forwarded-Encrypted: i=1; AL+hErHN+vPKFW5F/0csrQcwURBRGgtok84pyfbSJvHiuSqJkJliaHG0t4ic7yikYW9kte291tI=@vger.kernel.org
X-Gm-Message-State: AB4q+uGw2ZjWKNtq9BEP7oKe1zyNFRNbN/X75dM4Clc61ETMOwKF8RXd
	vt+HfyqrrupzWSyGMf9fXk6LRi3icCcPDKGR/Pln6Fig+YCLesLk6vAz
X-Gm-Gg: AZFdTZcvGzBaewmDoq2br8YHmbijEPhrJrOodzXzuXl7fKfhVhymGIkYh/zh8KwAWhL
	M3vNS4fZUe2691eXNcFWRPhFCY3bWUVO7uKLpBLjvHATwHmXTofdvcY6NYEChgsjgnbDjnb2hfD
	XbNFXmcQ8D9VYEJUk6r3T5oBG/ct7BDtjgzu0k+K21V9BYoU7Qpy+gLGHKG1WL8V9lcHb3vaBx5
	TLdlL5OMTrKBNi67+lXqziNYdGMCU/U/qM2M+q9DA67g7DAHr3vFyrSzIcYefOnL1jLsIGXGMcG
	kwS9sxmp5NXON7+vQnOzxfCmlWPtK1+F1E48pCpMaCk7lMvckqyTFK5CpSZ4kZI9Qpt03hpmhoi
	QN1Kbxl9pajBV6Uy3U7yqPXKq+LoDYvBUtPfPCOtnzkkJh8gkD7Q4oqZ+Vu8w/qKxo5eYHnmKu4
	XO/qFLaH4+qPo/3eVQMLbcqZtzRrBTCpPH5G5hF7CbTgZ0Nqkl7R3teCNmywdT6dMLY8AwuBKgv
	5K3g9DIaajchVNopHWVcbM300fWg1C2Nap38yLBMWA3jz6ScrR+e6leehsKLb1FgqsawRcllWFe
	fu60ApgPiyVXa/kDs0vNoCrO+evuxH9uDDlVYun1kc74sWfRsIuLxn9f7QCAYIITAmiWIoEDdsU
	rKwyzZpXkRMvJ
X-Received: by 2002:a05:7300:8cac:b0:387:428e:611e with SMTP id 5a478bee46e88-389fc9526a5mr7404739eec.23.1797264804211;
        Mon, 14 Dec 2026 08:13:24 -0800 (PST)
Received: from d4082dd914b5.tail196be.ts.net (vldb.skku.ac.kr. [115.145.173.180])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76aad68sm25985135eec.12.2026.12.14.08.13.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 08:13:23 -0800 (PST)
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
	bpf@vger.kernel.org
Subject: [PATCH net v3 2/5] geneve: restore inner protocol after GRO-hint decapsulation
Date: Tue, 15 Dec 2026 01:12:59 +0900
Message-ID: <8dc29511d9b7d948a19834d200019ebd379fe5f5.1797260836.git.kyuwoncho18@gmail.com>
In-Reply-To: <cover.1797260836.git.kyuwoncho18@gmail.com>
References: <cover.1797260836.git.kyuwoncho18@gmail.com>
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

geneve_post_decap_hint() marks the skb as encapsulated again because a
GRO hint describes another UDP tunnel below the removed Geneve header.
It restores the nested transport header and GSO type, but relies on the
inner protocol surviving iptunnel_pull_header().  That value and the
inner header offsets come from GRO, or from virtio_net_hdr_tnl_to_skb()
for a packet written by tun, tap or vhost.

Decapsulation now invalidates the inner protocol together with the outer
encapsulation state.  Save it before the Geneve header is pulled and
restore it before marking the remaining tunnel metadata valid.

The hinted ethertype cannot be used instead.  A virtio packet has
inner_mac_header equal to inner_network_header and an L3 inner protocol,
so restoring ETH_P_TEB from the hint of a nested VXLAN tunnel makes
software GSO parse the inner IP header as an Ethernet header and drop
the packet.

Fixes: fd0dd796576e ("geneve: use GRO hint option in the RX path")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/netdev/179680550482.3148.3977482052125443948@kernel.org/
Signed-off-by: Kyuwon Cho <kyuwoncho18@gmail.com>
---
 drivers/net/geneve.c | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/drivers/net/geneve.c b/drivers/net/geneve.c
index 0ab729f055ea..ee60449ffdbd 100644
--- a/drivers/net/geneve.c
+++ b/drivers/net/geneve.c
@@ -576,7 +576,7 @@ geneve_opt_gro_hint_validate_csum(const struct sk_buff *skb,
 }
 
 static int geneve_post_decap_hint(const struct sock *sk, struct sk_buff *skb,
-				  unsigned int gh_len,
+				  unsigned int gh_len, __be16 nested_proto,
 				  struct genevehdr **geneveh)
 {
 	const struct geneve_opt_gro_hint *gro_hint;
@@ -628,6 +628,7 @@ static int geneve_post_decap_hint(const struct sock *sk, struct sk_buff *skb,
 	 * After stripping the outer encap, the packet still carries a
 	 * tunnel encapsulation: the nested one.
 	 */
+	skb_set_inner_protocol(skb, nested_proto);
 	skb->encapsulation = 1;
 
 	/* GSO expect a valid transpor header, move it to the current one. */
@@ -671,7 +672,7 @@ static int geneve_udp_encap_recv(struct sock *sk, struct sk_buff *skb)
 	struct genevehdr *geneveh;
 	struct geneve_dev *geneve;
 	struct geneve_sock *gs;
-	__be16 inner_proto;
+	__be16 inner_proto, nested_proto;
 	int opts_len;
 
 	/* Need UDP and Geneve header to be present */
@@ -701,6 +702,7 @@ static int geneve_udp_encap_recv(struct sock *sk, struct sk_buff *skb)
 	}
 
 	opts_len = geneveh->opt_len * 4;
+	nested_proto = skb->inner_protocol;
 	if (iptunnel_pull_header(skb, GENEVE_BASE_HLEN + opts_len, inner_proto,
 				 !net_eq(geneve->net, dev_net(geneve->dev)))) {
 		dev_dstats_rx_dropped(geneve->dev);
@@ -713,7 +715,7 @@ static int geneve_udp_encap_recv(struct sock *sk, struct sk_buff *skb)
 	 */
 	geneveh = geneve_hdr(skb);
 	if (geneve_post_decap_hint(sk, skb, sizeof(struct genevehdr) +
-				   opts_len, &geneveh)) {
+				   opts_len, nested_proto, &geneveh)) {
 		DEV_STATS_INC(geneve->dev, rx_errors);
 		goto drop;
 	}
-- 
2.43.0

