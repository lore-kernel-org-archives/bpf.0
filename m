Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796785629;
	b=0S8y6lGQ0611k9a7sY6FNpGHojoAzDChsVuSKMVmZ+kDW+fEdfE+WHM9OI2qdMkW9qsG
	 +5m+i5dkglipO00eUysiBlzi1B1Jq7dSOyl8OKERObrxAy/LFxuXWOSbgHAGjAZBGFUO7
	 c75dcBst+uamreo4dKI0ZgEUFudY6P0d6i++LxAd7Kk4P/i53vkRVxHS7lEw+sa+88clK
	 It98OYrXJCL6b6Jc94e95qp78TlGaDGaFjb929loJt3LZOK5Ofb8PbQ2p+9IZ6Ut4uiDE
	 PjmDVeLeXJWZtJkKnSoTakVa4jYkFxOrD/g+S3v5LqclYu6RzrAeMbf6PfNzc0bW8Og==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796785629;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=yV22xU6x6cludrmT5uWx7NY1Cz5sD3UCZJbH/tJ0mnc=;
	b=sHc1mflfMyRsHI06YtXLT3V/T4JwMNMUUH0KzKMKxneOOhcVY9OSv9EFYyiUHwBoFgy8
	 gMtSxKcLhPXT3eLZbCJD5OjMM8S5BnWG+iyAj8rFOR96J0GA32yWCqaJRFYZUW0igES01
	 JIkCbbCfNPZexRcKwsuo03obC0lOnjePVR8k8n27Lb328hF05cvSKBROS0r2JMXWmiZy/
	 0B/wrooZzGiJwCHFXTZjV1PohzCS1vcXWsT2ygY3HqvBaunKrodZ4Y8gPoHZTlfA/pr/y
	 BagcHLicGSaoJo4DUnq8t2garQEtSoH/HKJWbCAcUwhmWbXxb+j+cssJlwCvQkpzgKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--tavip.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=EkyTqRDB;
	arc=none smtp.remote-ip=209.85.216.72
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7695B606A33A
	for <bpf@vger.kernel.org>; Wed,  9 Dec 2026 03:07:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7695B606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--tavip.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=EkyTqRDB
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b59530b9beso433142a91.3
        for <bpf@vger.kernel.org>; Tue, 08 Dec 2026 19:07:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796785629; x=1797390429; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yV22xU6x6cludrmT5uWx7NY1Cz5sD3UCZJbH/tJ0mnc=;
        b=EkyTqRDBSBwV4jQpPTx9ONyIzKz66HUJBAgWETCXtRoBkJHEtBVmu7YIHyIHvc2anz
         MKcBV7968t04xyyFq/6pRpsSu0jAwVcwmCV8eAx04RhPgyVwA3HcKaJAMMJnR/t3i2Wx
         J7I4NzHYmxXknV8JDZLL/p0LCtKumbUeSK8aTklOveuCzPSloWkPlNLU4PdS+o/LCxEZ
         5PPZL03jDSNReVtWPaANawUFngBsyrUIG1C5sj+c2vKfe3ELsT/Plz/+0Jf2CDxuou2J
         8bHh4uVaulZUvniwK0vHsx2Zv27fJqCrk4bOlSjKIvHrsZARKb2lxFyQqEq6t7hvSiSU
         DdxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796785629; x=1797390429;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yV22xU6x6cludrmT5uWx7NY1Cz5sD3UCZJbH/tJ0mnc=;
        b=PhDY+5b9QyQv7xJuwBoAxpA83x2K6S1D4716D5zz3wb3CE3c4jCfPG/kTmHqQT+Dlz
         wMGnCD8D3YXvPrVbmOHkwVxmR491oJiFbbX0M+aEPkMw/IoztHYm815WZArHwbhjJpkk
         o7VgiYhp2orPPHZhYTCCTB7E88zNLkbW4ERYjXaOMf3wbcKknk9jNXv7mLtG8IKTB+pm
         YKH90ei0lIL+KiukhwW/cgCbw4bMq5qNdsXY3nF5krCkqdnMzEt3J70rZJUzWT8x24by
         d7FVQ8K4M4or0BXMNbLsuDfBBsZ3Pf6F8dtctK27ymfh8/VxwQvMtkHSdx6Khm0khmcY
         E5Nw==
X-Forwarded-Encrypted: i=1; AL+hErFlc58Yl/TMYGWmSsIGDeYj+INIPS0NzLHfooW9EPxbGnoUNzdsXMRgLyQqRi6WjBNgNRQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uGevlugkLF6Zk8wa9HKb5q5Z7soHz+7Bc8QXaOVb4PLX3wkrg/b
	1n2ybgrevV2nYh8nC4q5s0ZyeJsf7pcAhSB7xAZMwcEF4tvb7x5X++fyWnnRBdMaf6zkEUr25c7
	J9g==
X-Received: from pjbmu1.prod.google.com ([2002:a17:90b:3881:b0:3b3:a2d4:ce8])
 (user=tavip job=prod-delivery.src-stubby-dispatcher) by 2002:a17:90b:35c9:b0:3b5:728d:2d1b
 with SMTP id 98e67ed59e1d1-3b86f35a6c9mr1777186a91.43.1796785628392; Tue, 08
 Dec 2026 19:07:08 -0800 (PST)
Date: Wed,  9 Dec 2026 03:06:58 +0000
In-Reply-To: <cover.1796769075.git.tavip@google.com>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <cover.1796769075.git.tavip@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <bae034d4eebf2238ad162f11b6a3a2f8afd8618c.1796769075.git.tavip@google.com>
Subject: [PATCH net v3 3/8] net: gro: do not merge skbs with mismatched readability
From: Octavian Purdila <tavip@google.com>
To: netdev@vger.kernel.org, "David S . Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>
Cc: Mina Almasry <almasrymina@google.com>, Narcisa Vasile <narcisav.kernel@gmail.com>, 
	Stanislav Fomichev <sdf@fomichev.me>, Kaiyuan Zhang <kaiyuanz@google.com>, David Ahern <dsahern@kernel.org>, 
	Ido Schimmel <idosch@nvidia.com>, John Fastabend <john.fastabend@gmail.com>, 
	Jakub Sitnicki <jakub@cloudflare.com>, Jiayuan Chen <jiayuan.chen@linux.dev>, 
	Sabrina Dubroca <sd@queasysnail.net>, Ilias Apalodimas <ilias.apalodimas@linaro.org>, 
	Jesper Dangaard Brouer <hawk@kernel.org>, Herbert Xu <herbert@gondor.apana.org.au>, 
	Edward Cree <ecree.xilinx@gmail.com>, bpf@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

skb_gro_receive() checks p->pp_recycle != skb->pp_recycle before merging
fragments or chaining skbs onto frag_list, but does not check whether
skb_frags_readable(p) matches skb_frags_readable(skb). Likewise,
skb_gro_receive_list() chains incoming skbs onto p's frag_list without
checking readability parity.

If readable and unreadable page_pool-backed segments of the same flow
enter GRO together (for example via gro_cells_receive() or a driver
sharing a NAPI instance across queues), GRO can splice unreadable
net_iov fragments directly into a readable head skb (leaving
p->unreadable clear while p holds net_iov frags) or chain an unreadable
skb onto a readable head's frag_list. Subsequent CPU reads or
linearization of the merged skb then dereference NULL page pointers.

Reject GRO merges in skb_gro_receive() and skb_gro_receive_list() when
skb_frags_readable(p) != skb_frags_readable(skb), matching the existing
pp_recycle mismatch handling so callers flush the held flow in order.

This issue was identified during review of the unreadable net_iov fix
series and verified with the accompanying net_test KUnit tests.

Fixes: 65249feb6b3d ("net: add support for skbs with unreadable frags")
Suggested-by: Mina Almasry <almasrymina@google.com>
Signed-off-by: Octavian Purdila <tavip@google.com>
Reviewed-by: Narcisa Vasile <narcisav.kernel@gmail.com>
---
 net/core/gro.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/net/core/gro.c b/net/core/gro.c
index 9cbd79e99a61e..88e76c2c0d4d2 100644
--- a/net/core/gro.c
+++ b/net/core/gro.c
@@ -109,6 +109,9 @@ int skb_gro_receive(struct sk_buff *p, struct sk_buff *skb)
 	if (p->pp_recycle != skb->pp_recycle)
 		return -ETOOMANYREFS;
 
+	if (skb_frags_readable(p) != skb_frags_readable(skb))
+		return -ETOOMANYREFS;
+
 	if (skb_zcopy(p) || skb_zcopy(skb))
 		return -ETOOMANYREFS;
 
@@ -245,6 +248,9 @@ int skb_gro_receive_list(struct sk_buff *p, struct sk_buff *skb)
 	if (unlikely(skb->remcsum_offload))
 		return -EINVAL;
 
+	if (skb_frags_readable(p) != skb_frags_readable(skb))
+		return -ETOOMANYREFS;
+
 	skb_gro_frag0_invalidate(skb);
 	if (!pskb_may_pull(skb, skb_gro_offset(skb))) {
 		NAPI_GRO_CB(skb)->flush = 1;
-- 
2.56.1.987.g2ec0ab4260-goog

