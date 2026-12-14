Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797264819;
	b=Q/YCIoDgnv/l0Q3wjr1xiFzt0DDvaX/YS2Kf0LdVSdoS1iPRpsSCnQ/vLKoUN2hSqXTE
	 nPzasWd2UQAin9JqlK8wtbw2PeGP9gAvl1/SvVwlFQoXwgxAkIW53ShCVieNEcFQhTnKs
	 I2QBaw/FuvGtPXRyd14hF0/sxISCHThwbtxZzXZJ76mdj8r4XFBXlkFr4affMPkOvR8fU
	 zmI8eQAF2BifQ6XLqhaMG3+jv9r+usywb1UKEKOmG3rRQ85m4QXOfv/iRKSH7d+7Vmiis
	 HhxCXB/6a8fO2i45bo7IfhdGPM64pJdK/aznAav2PhM+4ckMAmMgLwNbX45GoxEHw8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797264819;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=2PNU5D6OqMdbujcRjl1cIRpt19mXVC6x5bQQ1GvBqkQ=;
	b=GruXX8bgFwOAJASsthi5DF+PD9SY+78UWsKVL+fHaaYGFi9927Itm/lWyEjM/w64j4fs
	 sx4Tr4FPccftyqs0LZLiIYH/k9ACf4VgXnLqJ6DrarvLRT9yVWrAzMBGsJsKifI4MOiOP
	 DPqwmqsfw4eYek3z+8nqbbetqT6YRhkLEqLQL+zMDrKwtaX/55mXdVfCQVACETIa0HlbJ
	 i0LXcFKZ3yTe3Q5YMRel49+GWYuryFXP4wJgiXJqhk6qBljGj+Y/kzwToQ6CA4A/rsuRj
	 B4fQdHeh0qGYSbQd5PtfpOjrHuCTpv1gkmUzUu9WTrrgPefSwW6c+DP1POG1C7oEv+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wGvBPi4q;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BC0C606A329
	for <bpf@vger.kernel.org>; Mon, 14 Dec 2026 16:13:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7BC0C606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wGvBPi4q
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-389abda70cbso4595526eec.0
        for <bpf@vger.kernel.org>; Mon, 14 Dec 2026 08:13:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797264818; x=1797869618; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2PNU5D6OqMdbujcRjl1cIRpt19mXVC6x5bQQ1GvBqkQ=;
        b=wGvBPi4qcApjVKm91MQE9uQDwoaVq+7BmtJWrjiMRfmOZd2r8a0vLBDW7LBHMyHcVB
         HM3xaLAyi+q6uIb/dM0nm7RdZR6k6hQiprvWh2PKJLF0cX01ApOO9C12i+h9M1jszug6
         z6QyGEAJp9ZA+WU3o3eQtUISNd7SVY1+DljPKoub9zBJygpUAOQLJ7cmoQO+LMg+1sKI
         OCu9nK8yNqY/r91UsIpWNsGTCZGzb6O8fdGyNTizJu6SB96n79TMyDpiMCToJv6ffm89
         oz6mbI5oHnjPTl16etzHST6QvvrWoscBGnGPvJnCHXD9Glr9UfQUZ1U4mjlK3oV2UyBV
         q3rQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797264818; x=1797869618;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=2PNU5D6OqMdbujcRjl1cIRpt19mXVC6x5bQQ1GvBqkQ=;
        b=UZj7CT5Uf0TtfHFvA/uhqJJVWCaGkj+qn49GyQ2zcrMF7EqD0+p8s1qZoplHGurT93
         1qL4vFR5tPUwhplItmZHH98LuT3EmLT5sMwu5Hcd9qDBccm9250RstTENZE/solo/5Ih
         vgrhw5upm/D4ojgKIQsbjvi9a71z8Tvr2tU0yf5nLa1Br4dfxUPHnWC4fRDhf2F7GOYn
         pfT/1Zvu2MW9qHMVTEg29zj+rOqSHNaPGlmrE8uId+I2BEGo38V7exjF2tAwxMOf2kbH
         +8Y4mqYvxtqJtGYK9D5Wlwpw7UD/t90vRed5niMSnT4KocCPagXE5pPV1vDme1QYLhXA
         Nt+Q==
X-Forwarded-Encrypted: i=1; AL+hErGHCmL2YrZpzrfdVwZ4eJYBcnNQ4pl3qvk5KHofZmm5gya/TBLzQODqkVmRbqPJE/mtpw8=@vger.kernel.org
X-Gm-Message-State: AB4q+uE27XEEQd++GZfGCLSVACEYicuuHRB0oBK3Un6Fge0XEccQeiyH
	7Qhyo6xmnDrTnGUwUiiiDOtIpsaaKUUGGp2VHvsbTIyGBSYvppldRp83
X-Gm-Gg: AZFdTZdM1AcoRYGZzHsEqLX+R9uCV3HmcbqXfyYx23XX35xZZs1hS50RsJi07CQ1gMo
	rUE7/nxonywzXKPhuvFk/5nL0Sta2f/ei9Sp506S3wSaCmBkwP5GGo8UIcjvEeBd5SRgsZBmQN6
	QfR3J4LO6F12IL8MfIpCBAwzHzURJwT+o2TDNrBEgXCsngBAEb+XWJpWmQlKurIJeMwoiIJHCzj
	d1nqDCcSEauKtumMmWpK7bxoyvn8Ds32swXFlEG6JobV5a6ECHT1fZfYYijNTjU61ItG/os2yUJ
	6aMUcIpZ76PWGm2U5Hhztk57gNHPSMVkOY6IPcKdAeJGEESo/wAPP//ZtB9bVvu4x6zznKN1sui
	Nqix0YrdcOcgftw7q+DvFgCglqUZSWU3RnzgLVKCVSj8ZSxzAt+4rAIyrWzDNVAlItkb9NwhNer
	eHGikpUwt+0MYGJojHeHd4hHoNLQ0QL2jjINqxPpRTks+8Pca48ciz0k8eui08MhRjQopJSyEVq
	z1yVCxo/DwEphlZhuOjYJAJ0Fu41GIb/nah8XXT0nHHpZPwv0dByscWGS8wwzUYgpLlxNWBLjOR
	STmO+5d5J5tPN+1DC+e2WTWiXu+nhxOckaRzevee1FeXpn8VD5/cTbwn76V0l+yGpgo=
X-Received: by 2002:a05:7300:e82a:b0:387:312c:1d5f with SMTP id 5a478bee46e88-389f63d12bfmr9696402eec.21.1797264817421;
        Mon, 14 Dec 2026 08:13:37 -0800 (PST)
Received: from d4082dd914b5.tail196be.ts.net (vldb.skku.ac.kr. [115.145.173.180])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76aad68sm25985135eec.12.2026.12.14.08.13.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 08:13:36 -0800 (PST)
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
Subject: [PATCH net v3 4/5] ipv6: clear encapsulation metadata after SRH decapsulation
Date: Tue, 15 Dec 2026 01:13:01 +0900
Message-ID: <5394d52ad7a1d297db74fd491cc453578304ba2c.1797260836.git.kyuwoncho18@gmail.com>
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

The SRv6 and RPL receive paths clear skb->encapsulation after removing an
encapsulating routing header, but leave the inner protocol record behind.
Nested encapsulation can therefore leave inner_network_header before
skb->data after the second decapsulation.

The stale record can later be reused by an MPLS push and reach
ovs_fragment() as a negative network offset.  Use skb_clear_encap() so
both routing-header receive paths invalidate all encapsulation metadata
when they expose the inner packet.

Fixes: 1ababeba4a21 ("ipv6: implement dataplane support for rthdr type 4 (Segment Routing Header)")
Fixes: 8610c7c6e3bd ("net: ipv6: add support for rpl sr exthdr")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/netdev/179680550482.3148.3977482052125443948@kernel.org/
Signed-off-by: Kyuwon Cho <kyuwoncho18@gmail.com>
---
 net/ipv6/exthdrs.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/net/ipv6/exthdrs.c b/net/ipv6/exthdrs.c
index 843f78d2c6c0..ed4d45c6db1c 100644
--- a/net/ipv6/exthdrs.c
+++ b/net/ipv6/exthdrs.c
@@ -406,7 +406,7 @@ static int ipv6_srh_rcv(struct sk_buff *skb, struct inet6_dev *idev)
 
 			skb_reset_network_header(skb);
 			skb_reset_transport_header(skb);
-			skb->encapsulation = 0;
+			skb_clear_encap(skb);
 			if (hdr->nexthdr == NEXTHDR_IPV4)
 				skb->protocol = htons(ETH_P_IP);
 			__skb_tunnel_rx(skb, skb->dev, net);
@@ -514,7 +514,7 @@ static int ipv6_rpl_srh_rcv(struct sk_buff *skb, struct inet6_dev *idev)
 
 			skb_reset_network_header(skb);
 			skb_reset_transport_header(skb);
-			skb->encapsulation = 0;
+			skb_clear_encap(skb);
 
 			__skb_tunnel_rx(skb, skb->dev, net);
 
-- 
2.43.0

