Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797089863;
	b=Ek0Vby8ol9vyG+JQLrkuA9s3EiQvO/coK1ibfzWp9Vgd2VLecLBPQQx5jKqdSDeAsNli
	 6JEAfM7XlXs5PjKSJoNqlosFOy035tggnv/GOy5WQxd8blEGqTgSgjWT+5c2Dv376MUJw
	 4w8TyVU+tpLqLVzKUiJXiGmiIhsXnkxVy0ZmZuUk3CMMlBE1QpWkSBNQLYNM09Rt7voV8
	 r/omowve4qRrmtsGkZskSdwzew767qgSZ1N8kqSsobk8PaMhMYtTyC0i3TOZjk24+QR7M
	 hw1KjkopSlcWHkICoyVzsBy0QYonOkGd1OVm0rr8wfzR47+qiQwYVvedGZp9TqnN9dw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797089863;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=2PNU5D6OqMdbujcRjl1cIRpt19mXVC6x5bQQ1GvBqkQ=;
	b=Ar8VB3eHIkOSSprU51KXBeneJhzqEhAc0qv7HYSDsv8Z6Zfp5bv18wzBtOpWmB/QMK7T
	 5nwwi7IsOqNkAWmm1cDlZkjXeUo/BWvnPIhdMtVXqTQqCjy80yg1RSSGUESxoJuNq+RIr
	 aA6r6E5CgwqGkmd2vhj7SPKnBBHmAL+h1b8hXkiGrNxRkWq7zYklQ3B2aU83v9duuOFtF
	 lSHyZOWxWQJID3oI3GjKwZfgyIjvhr5S40D3B6KuXVvX/SygKM57Bw9MTnBN+Ikb4b3O4
	 czQc+1W00ZDzf6lckI8DC/KeamWcP/3lWH0cswpY+2g9xQJc/5k1O0XFdGG3uCQNaXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XVD1DZyF;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5235606A31A
	for <bpf@vger.kernel.org>; Sat, 12 Dec 2026 15:37:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5235606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XVD1DZyF
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-3869f03af6aso1877873eec.1
        for <bpf@vger.kernel.org>; Sat, 12 Dec 2026 07:37:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797089862; x=1797694662; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2PNU5D6OqMdbujcRjl1cIRpt19mXVC6x5bQQ1GvBqkQ=;
        b=XVD1DZyFkc/BFyRzDOmKJY5W57einrLVabs9urFHcp8BfGmG1sXLKzr+BuwJbB7rkY
         Pja9rprKQW7fC2wZ9ZxY6oCdwcI9BuxqYvWGLnTLohrGRUaRyBEja8pwc7+kamGQxjI6
         vpKmeJLmyKOZ2C+0O4rL/Aj/jTW1qYRe+vnKABnqS5rsKwx+s/hgKN2x0Fl9IzBW6v5V
         o2VpQ/JqGYG1+1WKtocAqUKu6NN996VNJ1+ApN3/lKw1ZNeuMP0nkivojb44fIxCnNlK
         iPXt9E/dnafHn8LQ4Q+kKRoFrJ+IlJv3r5gIzGFdLnJEHPQtyCzq8rb4EEni3PilBSju
         Nmcg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797089862; x=1797694662;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=2PNU5D6OqMdbujcRjl1cIRpt19mXVC6x5bQQ1GvBqkQ=;
        b=EC/x/cS5Pd6RMNFjo5CdLbKf63xO86B3DC6K/ceqa+KrCAfEShUrVCIOOg5e/jlWa6
         4Bfa/6paLv7vP67RDkDT1q1hIuqoffeWaf0fWPCEiwc7fmArIOHVr8t8OR+gLHrX7vL7
         0ZgxV57QxPPsYmD62B1DNaHDzJBD6i33ALxbQzOLEhI7VmIHmL8VhshIhY5trfcPjRBI
         DUMXoyFkbG2Li5Y3yfWO9AmmnLdc4KLMsopFY4vfcqqC7sYJGlT1QmSWSQZWLNFvfDOt
         HkHvMw4Wf/U9jzeOGYVhgJW3BiuxJQEe3Bd4Xs3XJHy5PXSub4I6+3WKImia10cuTluG
         Vxjw==
X-Forwarded-Encrypted: i=1; AL+hErF1UZeXj0ydKUa8SbilKPAUG89+2VmFcZyi4Ob2bd48tNUlms9spSuRwIGve185dVv/tB8=@vger.kernel.org
X-Gm-Message-State: AB4q+uG42m5nmeZwn+Q0vu5afrhpt/4OtN0RkGllAv9VsuUxFJfUgpKz
	bpzs8n94oOWMI6Q3dkUxGOsuW3oQMByPuQNDYAnoE40ydbdtL+0NWKJ0
X-Gm-Gg: AZFdTZfAuZoUWFm7HbUl10k0LPq3Mehuu4wgBXXpEV4qAPA/wnsJjjg036jnCtqyJwb
	TGSvsyDDIjUGOiCg3hwqqusNO6zX4szb/X79vJhRPgjbZnR7c96z0RUizeY432avlvr+IsHJtpS
	6rxcXJToZq9I45HeTgGC5IkiNUGdhThlf7Nfw4lGVF5vAKXBcSTXZfxoGTgnga/wc0E/sAtYmMs
	Iw8BJtvU3QCn22eIajhADdkKk4uP0Fb6CY8NaiyfA0rFLyVlKCTeCDUOEp5GfjUxfXcT+2Rb7vD
	n0wevB1hUx8TgPurg8KoHzBASL6yQIHPt7EsMDguPAgR+8mFB3y3d+VMkfQVdD61nZ1cb9Q+48J
	Wkec1ToJV43kjc+zvGl2aJ+kqnShblZGI3BX97o2q/yZrtL/F02HFNSMtx8W+lOT7q5t9Nqyeuz
	bshiYDsTu55WgQVIipjA6gh3yI9xeBWo8hA1LVQ3/7xI6owAW16QBycH/g7eFFfZwVWchi9zsBq
	kZfn2Mw1C5u+WthwkM556+z11PtQIzokefii/6uCPRpjb6vw027BbiALSBzqQ5vjJh5xBbrr7DZ
	+L1wjQ92IE1UoY0JJsKXq09elwMPLc9hJvb61LMVrYzih+rddF5lU3/CEQrKSy82v0Y=
X-Received: by 2002:a05:7301:4e8a:b0:386:1901:d994 with SMTP id 5a478bee46e88-389f4beefa5mr2875641eec.5.1797089861885;
        Sat, 12 Dec 2026 07:37:41 -0800 (PST)
Received: from d4082dd914b5.tail196be.ts.net (vldb.skku.ac.kr. [115.145.173.180])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f7288d2bsm9497461eec.3.2026.12.12.07.37.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 07:37:41 -0800 (PST)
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
	Mathieu Xhonneux <m.xhonneux@gmail.com>,
	netdev@vger.kernel.org,
	bpf@vger.kernel.org
Subject: [PATCH net v2 4/5] ipv6: clear encapsulation metadata after SRH decapsulation
Date: Sun, 13 Dec 2026 00:37:11 +0900
Message-ID: <a0d0f1222e2893746fcd592a9934783e4a9fe268.1797024885.git.kyuwoncho18@gmail.com>
In-Reply-To: <cover.1797024885.git.kyuwoncho18@gmail.com>
References: <cover.1797024885.git.kyuwoncho18@gmail.com>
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

