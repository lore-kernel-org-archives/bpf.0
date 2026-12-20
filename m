Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797729643;
	b=sOyoqhFCBTgeqqk2Zy8Dk3xKKQ44aofjQJkIMbyyLkLDczW8mxN04nkZna+5CE2Pxin5
	 wC/HnvuzLpYFaJt4x1ktPrBW4m70Uuizvgnv4P7awjOh+au0mA9XJ233rks/0w8t7JkZ/
	 JKnUBzZ5vk+HRQ0ifrG7enJ2sIGEbBUkngLW1+5PZhQDe+rVAjsd4QJONM43zsdlvnKlP
	 vbjluswcKNqYXJujosBphrcIzKTqYrpNwSSE54Em2Hvvh+j7LtQxg8s5wVlzz64KLAXD3
	 9VbheoSAYDHbtedIiWXTyWsnu3CQyOqN9eosSMnbf3bS8hgqTX8ETIuY1zP6101ZLNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797729643;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=3469XUjhd2pRLQjXq9tkDUXZvHEtIadPNlVXR9kFJSQ=;
	b=EkzOBdtcdbYpxHhaGPyjKeVlxw+phRkOS2XSVLt9ztJByyYEg4u9QEzCuTx1f1goQ7jB
	 W+4rxIyxgZz7x19XlXpIPDlhjne/nB4JvAgu4YRNc/+BMvCH/CmUcixDieCaZnLIob711
	 DaSeqZemkAsKA0W73oJuOYQRfUL5NP4DPOxzXOUxD1VenZQPumNCodwkdOHGipbDsOXU0
	 hFwPUnZwz4cvn11C6HX2bw7s4zPW5L/ezCf15a8iuWWlNwyT/5kcC8tycM3YuHpuznxM5
	 OKJTJUlnA5jB+DxbngLzbHIRvbevzntpZLy74ZroILGCng5Gqu6Df7ektU++KoGsEGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YyRa9j2I;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B277D606A32F
	for <bpf@vger.kernel.org>; Sun, 20 Dec 2026 01:20:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B277D606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YyRa9j2I
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-386bd881d39so6610590eec.1
        for <bpf@vger.kernel.org>; Sat, 19 Dec 2026 17:20:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797729642; x=1798334442; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3469XUjhd2pRLQjXq9tkDUXZvHEtIadPNlVXR9kFJSQ=;
        b=YyRa9j2IBuZ0dBD6FtyXNQwc5Z3KxXDqOb7vGnG3DEt166fCBJPGN2ITc0ImLXOWNJ
         utE2njNkVHvSWMFg+r/pYwWopdGO6ORPNv8ShRSde+IQ6OLTpRbY8UZ9qNtprdeEr38r
         Bv602o+Yk33MuZ0jwgFYTbfTl6NXP5QMC8orHRbk0m9hM1du2f6ETrHel1yHXhIrkCZn
         0i5ALfS4vBTzAJfXQDSR2gA35ga78Dl1h+MUljgIr7RGOwEJTDBBi4Gyz7/Ecm28IgVT
         38zzFVCIv1RdUR1NoxRt+9y1WROrHLITJgcZxMmNs+XUs3lgQ4s7q/NytF+EL4zDrtNU
         Wscg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797729642; x=1798334442;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3469XUjhd2pRLQjXq9tkDUXZvHEtIadPNlVXR9kFJSQ=;
        b=TSW8Bgxj0WK1ic9IDbC5czbsTP0Hf3m4h/8b+Mmz4JMBTiAKAl7zuUdRXKdshpzJOA
         IaxXS3BQtaCVQPo43FqP+AR//VrBT7zZC5WYorv71T32UHDwbdvg1puoWe/HgvX4ZORI
         zlAE5D69VsmSvG6wElX8NpUOVU1zWqeLyZoMmBzKZrsjeIUQnOsKuFB61s62tZSWjHYr
         uBVn7Sva0IwWijJ4QAw3w6vYo7COZh6H5sDp+q4MngPw2HQqOuJGSpMznPcDeSiNwg9Q
         pLBFN1rvzUmFsiR9fHigya30BMh0OW7HG/vbLhG6zmk3ITwfpIDIUoliXHU2TAXX9KU4
         vwEg==
X-Forwarded-Encrypted: i=1; AL+hErFXesJr1T0nTbbg2GL9JyhPReBBKm/7hGWciHtlO1BwO+q5aqbq4HVJNFXgp1j2vvgSXaw=@vger.kernel.org
X-Gm-Message-State: AB4q+uGvhd99pec/Rrsi0vLPij+L67vkAfdmg41DkSzq+i8ehNX1c42a
	wlaI9OD+7C+1pFBkzFDm5if3HY8pHyyALAAwWJL4mA9+FHy1uJuvxniN
X-Gm-Gg: AZFdTZcEfIijpkuqeo0q/sgZvmhFzueu2X92PWkSKZZ9/9St8z9lpYxGeVB5UnujDeT
	B0lz4pXHBqvwBh18olqjGY/A8Xh3jlBFbeeqJ8x7sXUqf3uVSw6KsQ+GLTB/CcvfuzH8jGSZSis
	H6v3sLiM0VDAeGoxH+OuNiTLsWJ6Wk1LClW/2iM62t+SNsA+sHP7n/kgrS/63ljSy3eHFer3eAJ
	MPa8Ym3Mx3LhASNOr2wvjLuMvz9QCCewmfgXnHrvc2OFH+aobGKMwpiNNWj26Qkn/FWmqAWWDBP
	cW7wfXco9Mubtc0pSBwoSdpLjBOcvvJuyrGR6pQzEoznUugMif1Y/PkjrHGFEKOvWlqxiMqdvuJ
	BLPNHCzw3RiSLII0FvNYvJYirBpLUHrD0wSrW7wyIrtH1l9yuuOhAhRHM2CDToAUvuWO5R0Iyzc
	wGzyPnWZA16HoB4N9XfvtGrS9asZgEstJKD9pIrZVN57sYOF12FlDiZ6PVUAgH4IDVdAtM1kdIx
	HFEUkoRTh2zOqbdkcg4qeP7OgTNejOVoTwfy964TqAiMF94cSKa9IqghmQRdUK/WXIdG9mB1G6z
	wT1ufDZC2x85Ju13N+9Xl0DPcmmAfo4/y6D4oIs1evYNoaZhLBAmr/lT4Lr6XUl5B+9C2fmB8NG
	ZM8jXWD2b6hWw
X-Received: by 2002:a05:7300:3b1f:b0:386:da66:671f with SMTP id 5a478bee46e88-38a9cfd5802mr4212336eec.28.1797729641803;
        Sat, 19 Dec 2026 17:20:41 -0800 (PST)
Received: from d4082dd914b5.tail196be.ts.net (vldb.skku.ac.kr. [115.145.173.180])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a30030bsm11042697eec.9.2026.12.19.17.20.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 17:20:41 -0800 (PST)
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
Subject: [PATCH net v4 4/6] bpf: clear encapsulation metadata after decapsulation
Date: Sun, 20 Dec 2026 10:20:02 +0900
Message-ID: <eea346c34c2c544303b1b0c0a06c7fa39b5476d3.1797722463.git.kyuwoncho18@gmail.com>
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

BPF skb room decapsulation clears skb->encapsulation after removing the
tunnel layer named by the BPF_F_ADJ_ROOM_DECAP_L4_* or _IPXIP* flags,
but leaves the inner protocol and checksum metadata behind.  The End.DT6
action likewise clears only the bit after pulling the outer IPv6 and SRH
headers.  Use skb_clear_encap() in both places.

Fixes: ec20dee2f2c4 ("bpf: Clear decap state on skb_adjust_room shrink path")
Fixes: 486cdf21583e ("bpf: add End.DT6 action to bpf_lwt_seg6_action helper")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/netdev/179680550482.3148.3977482052125443948@kernel.org/
Signed-off-by: Kyuwon Cho <kyuwoncho18@gmail.com>
---
 net/core/filter.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/net/core/filter.c b/net/core/filter.c
index 4e1e1b71049c..7cf8d9d81346 100644
--- a/net/core/filter.c
+++ b/net/core/filter.c
@@ -3789,7 +3789,7 @@ static void bpf_skb_clear_encap(struct sk_buff *skb, u32 off)
 	thoff = max(skb->inner_transport_header, skb->transport_header) -
 		skb_headroom(skb);
 	skb_set_transport_header(skb, max_t(int, thoff, off));
-	skb->encapsulation = 0;
+	skb_clear_encap(skb);
 }
 
 static int bpf_skb_net_shrink(struct sk_buff *skb, u32 off, u32 len_diff,
@@ -7177,7 +7177,7 @@ BPF_CALL_4(bpf_lwt_seg6_action, struct sk_buff *, skb,
 		skb_postpull_rcsum(skb, skb_network_header(skb), hdroff);
 		skb_reset_network_header(skb);
 		skb_reset_transport_header(skb);
-		skb->encapsulation = 0;
+		skb_clear_encap(skb);
 
 		bpf_compute_data_pointers(skb);
 		bpf_update_srh_state(skb);
-- 
2.43.0

