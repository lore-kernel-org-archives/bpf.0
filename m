Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797729636;
	b=GgrpSVUo75D3k5wXanxU3AsjCJaIbok8CFMvnxLIfjYQo4QkVobTUz/26DTqzkebMHen
	 qZzlGwPihYO64iWol4+2fLvUH5ICn6d4I6MM/uBViU8xN32IeUXDBhuHiEiwX/oDk5YER
	 raias1PL1DaSIfOgO6rr3C3K/cPhvHKfcNK2CmvvOjt9zctrYbJBWaUyMPskyRWNtkWM7
	 ie17GZ/wEUq5sMLPnBlWrFCC11DvF4wW6+FhOgPVkJopr4qvNRB6A/lK/Y8x2jtkHf1Iq
	 bN/17f0pJVpXwcOMpVvR1sAH0ICBfO+gUB+uw4oCHMaUiMlglBn/7hQ7TFIF4MeXxoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797729636;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=pkmuGQH7afNwpnJew751Ft6SgkZgLXmqMahOSGa/udE=;
	b=oVBy1zNcfDKUgVN64NDTwlSQv7/V5N8ZMKC1GqbWfWepy3Z9qyJvt2NpDkDK8SHAuW5p
	 gYzNjBcu8QGvTbFtG7VKzUNfChD8+jvlhkE1ZcrSNECedYawq++gsuXas9es0OopVXAJj
	 Zw/Bv9mkF108FGPXJHA+N1okMqTmCn1Gsp0TtB7yOV+zzpaVKHAhCh/BN4GWbUA7ndhHZ
	 frk13dpcM1aQnx20TZAeszfifQhwE72tLalTv/inkKLsl0m72jNjUZSPicyELv+nRpl9+
	 pQuNacJvT/jhKkyX0oSTv8NAdf9PRYCKZ4lvtsjK20If0TpSWCukNpMuxIjaSIw3zsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dLES5h4d;
	arc=none smtp.remote-ip=74.125.82.44
Received: from mail-dl1-f44.google.com (mail-dl1-f44.google.com [74.125.82.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97F4A606A32F
	for <bpf@vger.kernel.org>; Sun, 20 Dec 2026 01:20:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 97F4A606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dLES5h4d
Received: by mail-dl1-f44.google.com with SMTP id a92af1059eb24-15ea896ddc8so3951366c88.0
        for <bpf@vger.kernel.org>; Sat, 19 Dec 2026 17:20:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797729635; x=1798334435; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pkmuGQH7afNwpnJew751Ft6SgkZgLXmqMahOSGa/udE=;
        b=dLES5h4dLMSrozvfrk0zE70EX4D0mWTkOFcGnmdLG9IvtBhuQ8xLJB5zb2RMu0goRm
         GAsuL1rjX41DEEzQNBWzLp9j5XCtxHLxebPIh8CTjiQ/U2rzDR2CV2hUEAsX59AnN8sO
         6412SizymFmT1L3+0rl2uC7ydLECmBT7IGjOR0vn124DRxhFueQvamKSHP8d5dePA9TU
         xIODvVoCNHWCf9irDA7Wf5msOX3ghgXCVURg/cJnaYSQ08ALphY9OT89Xw1Lj+NMVLoj
         nqHC1qiQ5mnIswdQgVTY2/wESYtUrXpOTf1PeqeP8dh+48b/koaapYbU+7N818O7kPRJ
         mCNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797729635; x=1798334435;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=pkmuGQH7afNwpnJew751Ft6SgkZgLXmqMahOSGa/udE=;
        b=XEVxmG2wxFqo/KoVVfkT+zU0/PAUtKvXXiYKUjPc3QDhkkAg4lboCU9zjwLiNEcZRQ
         CaFuyTrI85zUA48ZQZ90pNh6aMQB0vIHoBuiJ6YLtOBONHMYKTO2/kjbMPS/HVzLuTAg
         Z+LGwYJV65pYgDpVpHtvX/OMQ8iEvVXCqGajX9ISKeBEtLpEMo8uuWK7bw5gLooF8uRL
         MyIATnOMFMWjt6NHWXx355bXJJjbKabCOeI5lDJrceJnhCtVbcYoHFbpuutX0AbJ/Vbo
         gkc9+ad8vnJgmmePWpjgIOlfh2lwmJNm6P1MXOsKllafBbb4erSQpHNDjP0G20RMH1ws
         s0gA==
X-Forwarded-Encrypted: i=1; AL+hErFElJ/8nwjADQJkEbH9At6RQ7/0+g373XxdMIxgLZGHcSwEjuSs0GF2HCDdCGIPLQh7FTk=@vger.kernel.org
X-Gm-Message-State: AB4q+uHCvRmRBk8AuD6NrZ3ABkNX3y05CVO+9GyrECXMGDzTeGnRXT3Q
	BUY6dDs0E93h3aFZuUb4ot7HmF53F8KKwKJ1epQGzQa/H1/Awk1bdUfu
X-Gm-Gg: AZFdTZdynee5roL3ZBgVP8z68d4lejF1MvHX9qo/TgA3OVMWLQBNC6SjnSwxafIlK9J
	rVjQdgAxKMRhRazDf3p7xc3t4DkjiV/TjvOTgN9dz6zvA8P8QDIj8m7rgLP2FkkxjK5ssXRBW7t
	UaJzCDd2n8gmOqyh30stbr1Q1/lprHWFFKwnXGka0pbhmxBt1LBgEzplqZLlwpemlkhZA5ywLXu
	p7x885yXiEfpkAky1/SyF8CQ5KyO0iQy9aRv7Ysytyxg/T+HHnVW6LC0k3majZZugHPaSXvk5Qw
	fpP5gKKieGYSDZ2rE29R/yRJerbuGpX3cV838agCg8GhOODY/C7oH2aMsDiqlUQDbdHGUXY70zi
	QB0zpN/b8rNpZfhRya/J7oKPtFsTJA4NxcaR4kY1kkR9CZloH36/jkzEFx/JDNSB1MBxsL3+USW
	wUVYLaYY2WKLEWmZybdHeVbj0GdfZpbMTO4khK9DhCxsi9xq7xXHiasY9hAaAZdKbFK9P8zdKuT
	NShdZg9rK4SoGKYLh+wrY25mVSDajyljH7y8j6yWD7L75t4rYnF984g4rwIfbXxy2L9maiG0uoN
	Ub4v6khy/QVGjf+vcMZVIlbsfCH+iOSsNa58gm1w8wDEMAYQP0cXvWg2TNgzQtQZnNBt8J0CjXz
	zoVK1qXJD20dT
X-Received: by 2002:a05:7300:f691:b0:38a:42e6:fa9 with SMTP id 5a478bee46e88-38a9a3c3a31mr4379923eec.27.1797729634747;
        Sat, 19 Dec 2026 17:20:34 -0800 (PST)
Received: from d4082dd914b5.tail196be.ts.net (vldb.skku.ac.kr. [115.145.173.180])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a30030bsm11042697eec.9.2026.12.19.17.20.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 17:20:34 -0800 (PST)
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
Subject: [PATCH net v4 3/6] ipv6: clear encapsulation metadata after SRH decapsulation
Date: Sun, 20 Dec 2026 10:20:01 +0900
Message-ID: <a5040ce291e42bf5bf9805663b678b6ec3fcc916.1797722463.git.kyuwoncho18@gmail.com>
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
Reviewed-by: Hangbin Liu <liuhangbin@kylinos.cn>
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

