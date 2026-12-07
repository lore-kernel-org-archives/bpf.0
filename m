Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796674131;
	b=d2pSn9PGSCgPTRixwN5corERKkROw5DaxT0x/iCaQH6c9v2E5SIHucaQqaYeAudkzLVL
	 wsSBh6V+ii9DKxpgJbUspB2p9YOl+J6x/1P2dgNHJkhUVWCNQVMs1zAbUjv1Bak+0+wz6
	 W71/gvVu59khBQ5Jo0G5WjVK3sJczOrqar9DcQTaIBzYeqSWYF7Wqs9e9hzobxz3cPzir
	 0ifH4sF8GYSu/F5ZSIH73k825a82rbuXqZPY4P41iuI7fIHepXsJiD72D3n4tX9q/rtPP
	 3CYKO/WJiJEMutDFoc1eyIoX6rULf+RBJ1dRj1CmiT7g+trUPtQf1iCLq+rgScyF/Wg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796674131;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=cnyE6Ydv2IMQIGzqRJfFkvUV1R/wXGqxukySVa1P3zc=;
	b=Xb4mSs1HLW2lXvDkVAKUvku55hZV8d7p1tv/jxXz0WloEWxB7wEusVoBjUVoV7Vh6bA4
	 t0lx1hxgTbPNuQ8GdgfSmdRUcw2W9u+ggOZ86Zuz3dkOA5KIUGXkv4ZFtsZxzED/rHJgm
	 9NjIg8S95Bkl4ALlQUlXM/Y3VmKB8zYNDRM2HsHCg7svNXUQVBKuDZaY3ZVgbCHaYXGmE
	 KZWJNModCFDpoHL6g5Ke5ZNqUKHg02t2EJPYe941OdSm+q6xPmcLPxvy+tBD7rczbJ9Uo
	 kFwMkbj4v1b4G82MNiT0tD7Ywm+JjH/GQSu1ti0+qEFyoyn6fXA4wUn5PjWzxMbLDng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--tavip.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=DNsTTWr0;
	arc=none smtp.remote-ip=209.85.214.198
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30CE7606A338
	for <bpf@vger.kernel.org>; Mon,  7 Dec 2026 20:08:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 30CE7606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--tavip.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=DNsTTWr0
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f19a986336so25832255ad.2
        for <bpf@vger.kernel.org>; Mon, 07 Dec 2026 12:08:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796674130; x=1797278930; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cnyE6Ydv2IMQIGzqRJfFkvUV1R/wXGqxukySVa1P3zc=;
        b=DNsTTWr0zSiq113G3LzlAairzwRb3q7io0fWm/tU6/WMs5P/2EAe1qdzIvO0rk4p0Q
         x59mZ+Exx1y94tuQ0bTNABkZV4ZpFhDxe3NzM/eAY5d1lsrWAwoacX2vk1exzN3llW4o
         IYodtx2J51QOPetBwavL0e8DTAx0hFCyf3s4WgPxxHKQI1yd2h1+S7U62x8Jbice2Y1A
         UNvs1/5WDDeyrran5HdnrvKQHu3rH5KUz5oqAkYWlb2enWWCmo0uQOvEa8z2GECOmvyo
         4V77U6AlJ/O/SyGVS59tD+s7md9ig6ozoHu6jWVnPTwhmUhE2HsSgRJVTKjnrLP6waJj
         Xl6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796674130; x=1797278930;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cnyE6Ydv2IMQIGzqRJfFkvUV1R/wXGqxukySVa1P3zc=;
        b=jNVaFDJUEAWPGXzoAgR9/s2K5j8sgqBZgVPMPg0evM09T4UAFhjrbPnIgz34I1Rbef
         Eo45Kc/DkMfkdjxJWKYHFYNBGv3GNDc2+VI81k6S6anJwqQgw18DJIzf8WjzchWuP6lr
         p3kPSxGFGPfJmchk7zvFEKP1RZsDWNZ0qT08CHa8pT+vf+7GOtCEo5BPyqBwm5g0nxwb
         wPoAo8LpSzoWeeHgdC2mjvwmcQrYlMWILmh8QMR83ds5XkFWAB6AkoNfV3pkgxi5Liil
         JM+uQzlpd2e3/TqP9xA4IjgQ9QMYgvzAioZUbR6KPPXhQCbEqogSmQbgv02IvM5pgv7i
         2lrQ==
X-Forwarded-Encrypted: i=1; AL+hErGuKE07Rrd0Y3eZFQuyxv9PxZL3gpLCfcPe/9QDWRK5KF+1QpBoSnksBzS5JC3VN47YITI=@vger.kernel.org
X-Gm-Message-State: AB4q+uEh62c77WQDWS5r90mGFvromM8qCgTeIQINSJq6mgbg5fe2ma92
	4tKDQ63YmoF95qkaIqoW/qdoH6/kED94XO3s4fo2+5ZdK3048F7EWHEmDz368U1KkZxo8cmuByj
	nCg==
X-Received: from plgo11.prod.google.com ([2002:a17:902:d4cb:b0:2f0:3b45:e122])
 (user=tavip job=prod-delivery.src-stubby-dispatcher) by 2002:a17:902:ce91:b0:2ef:a639:8b2e
 with SMTP id d9443c01a7336-2f1ba19ef76mr116836835ad.33.1796674130308; Mon, 07
 Dec 2026 12:08:50 -0800 (PST)
Date: Mon,  7 Dec 2026 20:08:39 +0000
In-Reply-To: <cover.1796673102.git.tavip@google.com>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <cover.1796673102.git.tavip@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <b64deb25156a2895f689bea0361f88147888af52.1796673102.git.tavip@google.com>
Subject: [PATCH net v2 3/8] net: gro: do not merge skbs with mismatched readability
From: Octavian Purdila <tavip@google.com>
To: netdev@vger.kernel.org, "David S . Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>
Cc: Mina Almasry <almasrymina@google.com>, Stanislav Fomichev <sdf@fomichev.me>, 
	Kaiyuan Zhang <kaiyuanz@google.com>, David Ahern <dsahern@kernel.org>, 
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
---
 net/core/gro.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/net/core/gro.c b/net/core/gro.c
index 1e0df5e1ba45b..666b79867f496 100644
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

