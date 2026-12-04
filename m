Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796424373;
	b=QNQqywS7InLvdfB12DU/Y1bzxd05ug6i/uitVnk3gST03/leRV5yLWjRtmCTWtPmtG8L
	 Tbvj+QUTUR5OcwvD+oSKOyuTfVouFdCGrD5hihPrGxMUtGuURbPhFVv8QDrNaE9SnPjrS
	 ArFEfw/D3CIcoEsVJpC8RK9nGSMBftM1RhwURfx/yxwjzAViqxnOwaHX4exrtO7eNVO8a
	 o9aBbfK16jUc7wkmJi0CSpPNAdRqkaQr68GH8msr5op3OnojTUVeZUzA8pPbGU+Xvx5eA
	 MOgYPy066ZxLNsy+DFvfF7jYQQfg6kpUf/sM/ZZLVWIEJuckDRxzQ8ZJyr1wZX5BJFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796424373;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=rA8UdUXEIciHXgpIrl8DllfqzSCEylXM0DEkznNoF8o=;
	b=cU8LQFFRL9zm/rsecUwWA0EdXi3ak+H7vdw2BLnu0mObOm/9OU4RRJrbSr5cah4AuIOT
	 nvs3l/hkfH4sLLby4aPl80feKxjZv5pm7IGpT/fWmL5fDq0GmwWJiSWXn1QTvV8Hka1FL
	 Ql+noC7sToEvMTGkXgeXtwi/UODhYslnv4UXIFdjqw//4u6Y8J7ZPThs7Jx3HhYxdaVT2
	 SDxYGsVECkHzenR2p6mHmMF59E9zl0CAa68Dt03r8ZZb2ijtXptbYSPfLE2Bzw/H6Xa63
	 UOKTJsMZEhErNQWp/r3OqBgA6zaOdAhGd/e5TVoT3H3GZ/HtOfDYvPLmrZupq+iQz/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b="L/oV7YTE";
	arc=none smtp.remote-ip=209.85.208.43
Received: from mail-ed1-f43.google.com (mail-ed1-f43.google.com [209.85.208.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24170606A322
	for <bpf@vger.kernel.org>; Fri,  4 Dec 2026 22:46:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24170606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=L/oV7YTE
Received: by mail-ed1-f43.google.com with SMTP id 4fb4d7f45d1cf-6a642495d81so1867951a12.2
        for <bpf@vger.kernel.org>; Fri, 04 Dec 2026 14:46:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1796424372; x=1797029172; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=rA8UdUXEIciHXgpIrl8DllfqzSCEylXM0DEkznNoF8o=;
        b=L/oV7YTE9NrFmS0cNFak18rrcaAPGOonWu+beuM8YdRytt/IgipuPAeOpIMME1paVx
         6oqPrDTSGX+6JuXMg9MOSwHWpnUSugWy97xlcfsueWT53JT1uDLkebV0Z89YyAjA8oGL
         QK0F2armRddmie8PXvfMSI0EJgc/ATqEd/1tRGVFERMHy/3STW9Bes1S1bMBjNytGC7z
         /LWRs5u3AjdwM/7nXSi0fTxswoThoVqhO10gz+2A/jeZ9EPDle3DolYos05Gu8mi5nh+
         Qutcph892ai7yWe1p6gqBn8KNe5N0NSaK/9gFzcSpU+ugS0RoBwlDxau5+MyAB+3XBLG
         zkSA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796424372; x=1797029172;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rA8UdUXEIciHXgpIrl8DllfqzSCEylXM0DEkznNoF8o=;
        b=dlEXp/VRC4QpnfU0ZBeVHEwpbDjIXk8WKLnb2zt5QQ9t7pE4s7M16MEpTbVvS6uQsq
         bKZJ2sn6NEiDkrtMj+Hby1WuT2p+IXAkzj7KAlCN4FtKjdnlpZ60mC7cBRZcy9k/v4cy
         s4ROz9beWK4m6Moa26q4zD+D1SfmBiYz3D+4VxMpCQQQfyD/2SHj4ACbB4fkdFjEgWt4
         b/Vh3JkLM80Y79Nu2Tdsmz2Rmh89hw7YYmfYKWqDT9ye5nhusKQLDPz/M6q2HQNn1PUe
         CZ0Q01aM4hpp1daMNzuC6SnEUNKvoX9BRETmGa9QFe+lnhopNEScH6cAYkOdeZqZvUjz
         ncYA==
X-Forwarded-Encrypted: i=1; AL+hErHqQUBDxNlf5dQvlqj+ThBV264cz8cvQrlv7OZ5NR+lkjvvErpPQmQR5j1Q2rc+eQdBqE0=@vger.kernel.org
X-Gm-Message-State: AB4q+uE0ZpIX2BhGXgCquvK7ZoAzOP73Cyj2k3fxzhuHaLE7wjZjEmyD
	ZHVzcZr3JhqHosITRkkMoBTZiXscA8qwjr09zM8qsx3oJkl2h4U28Dy4AeDJer9bWA==
X-Gm-Gg: AZFdTZeRkwiGHHZNna4fVgMLhJDGKGHZbpxXAAV66dlkU1xpGZK3JzaSfa3ONmgE11+
	xfijhuS/blFSpYEcE7Po81DKyrWPtCSz4FXDuXbmXslcakOYpju4O8DFsK3gmmEi5BC65MpzHCU
	EoxEgVmvT7qdcgXRP7p2QO6LRxg4uZ+kFtPb9CrHKydAMnZkbhLZmhE830ptOc8ePhtYjlt2TXn
	6MIgmaPVz3Zo5BDaeNHCaTIv78nO4UpUY1n8TpO7fDH9N3g6ARmt/DAq3V1Q3rQ71O99naUaQTA
	ZTapErIFsxUbZc0O+nQ0NUlE+2KeH9NqRDvVd5808obUwl58edgJPC3XAKnZWC389aovcfHZa9F
	0WtLKvfXe+9L51Oj8UOK/KO6onvVO0ZGon60/m32zliJkI+9nb+vknELhKNaX9j8qRr57qr42Uu
	hdUZ6hIaCPLARM8gZIgMksOqS6nL9b8r+cKVkWYYc+bFRggU/zHWruxZ6l6YsvKGIpOit1qVXO3
	0T0DZFPwgRalwDOWm6ulcQxTMbSLcE8XCqc+byQiJziEksSOXvQC++blevNi5lJ7cWCM+nZwN57
	sNgnjkxL6cmuuuNRSMB7zBtyGn5odRZR2koI5QI92k5W8yEiVlHEhJeuNUbutQ92HDmeKxEiZ05
	UfwpLcmLEPInzqbr6W7dNS88BaPjoC/50iYENi7q59Qlx1lg23/aMAkEkynTXEeUlzeWvDT8MoI
	XISTRMcNnJZ5Zwfe6NQk0Gd31+Vg6JG6AcywE1+KQLLgc8LNkXmX5Q9pRXywyx7Hfg7c5TCUlWW
	BaX+Tm3GmghXrp6wCSY8Jpctjt97HWajgRRD7bKWBLX8xYwZlGiy+1a6zEhYHbUODr0VO/bs1b0
	TDdqde4WVg8N2W0Vw8Qr8NGayNV/9v48SzyUw2Jxwzg=
X-Received: by 2002:a05:6402:c746:b0:6bc:3179:8ed4 with SMTP id 4fb4d7f45d1cf-6bcc192da07mr2111854a12.17.1796424371566;
        Fri, 04 Dec 2026 14:46:11 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (pd9513dea.dip0.t-ipconnect.de. [217.81.61.234])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bcbbfcd34csm1311998a12.17.2026.12.04.14.46.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 14:46:10 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: willemb@google.com
Cc: netdev@vger.kernel.org,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	horms@kernel.org,
	andrew+netdev@lunn.ch,
	dsahern@kernel.org,
	idosch@nvidia.com,
	ncardwell@google.com,
	kuniyu@google.com,
	steffen.klassert@secunet.com,
	herbert@gondor.apana.org.au,
	ecree.xilinx@gmail.com,
	andy.moreton@amd.com,
	alex.austin@amd.com,
	linux-net-drivers@amd.com,
	saeedm@nvidia.com,
	tariqt@nvidia.com,
	mbloch@nvidia.com,
	leon@kernel.org,
	linux-rdma@vger.kernel.org,
	alexei.starovoitov@gmail.com,
	ast@kernel.org,
	daniel@iogearbox.net,
	andrii@kernel.org,
	eddyz87@gmail.com,
	memxor@gmail.com,
	martin.lau@linux.dev,
	song@kernel.org,
	yonghong.song@linux.dev,
	jolsa@kernel.org,
	emil@etsalapatis.com,
	ihor.solodrai@linux.dev,
	john.fastabend@gmail.com,
	sdf@fomichev.me,
	izaiahsun@gmail.com,
	zirajs7@gmail.com,
	corbet@lwn.net,
	skhan@linuxfoundation.org,
	rdunlap@infradead.org,
	shuah@kernel.org,
	bpf@vger.kernel.org,
	ipsec@lists.linux.dev,
	linux-doc@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH net-next v4 1/2] net: keep the TCP fixed-ID flags on the header they describe
Date: Fri,  4 Dec 2026 23:46:10 +0100
Message-ID: <20261204224610.237968-1-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <willemb.26a81c70aad48@google.com>
References: <cover.1795869698.git.julius@bairaktaris.de> <c9ec995833aac63f552441e4a60bf420a0a52275.1795869698.git.julius@bairaktaris.de> <willemb.26a81c70aad48@google.com>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Willem de Bruijn wrote:
> When !encap and a stale skb->inner_protocol remains from an earlier tunnel
> decapsulation, does skipping xfrm_output_gso() without clearing
> skb->inner_protocol cause xfrm4_tunnel_encap_add() and
> xfrm6_tunnel_encap_add() to skip saving the inner header offsets?

Yes. A tunnel that decapsulates clears skb->encapsulation but leaves
inner_protocol set, and the xfrm tunnel and transport mode outputs take
a set inner_protocol to mean that the inner headers are recorded.

[...]
> qdisc_pkt_len_segs_init() then sees a negative or invalid
> skb_inner_transport_offset(skb) on the offloaded SKB_GSO_ESP packet and
> drops it with SKB_DROP_REASON_SKB_BAD_GSO.

It does: after fraglist GRO inner_transport_header was never set. v5
clears inner_protocol in the crypto offload path of xfrm_output() when
the packet was not encapsulated on entry, so both modes record the
packet's own offsets. The selftest now forwards a decapsulated VXLAN
stream with rx-gro-list on into offloaded tunnel and transport mode
SAs; both cases lose every segment on v4, transport mode also on
net-next, and pass on v5:
https://lore.kernel.org/netdev/cover.1796423662.git.julius@bairaktaris.de/

Julius
