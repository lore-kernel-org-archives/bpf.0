Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797042559;
	b=TJ6VEkhYMUyG7zedj4SWQkn0KYr9P2Nwe7RQykRiHjDbjaWp/ERhWFx60Vi7PXuZUBRB
	 7S2z219NhkqwXJjEzUjrbpwLIcaAIZXVVQ4i1La9wgMvxySCeddrkIn8T/yrg3et87Vd4
	 JmKnyuA8zmIxDYA89qZWY8PFkNdKpylxuxw+cSdSwkpuc1A7NXwZCq4RJL71G+I1eNddu
	 pSzGudU60EnHyyJUb9Ok+cJgUvBf2O2CleCwXDLFRa9OLB0ZOllMFoYJ1jPzRQH97BT5s
	 /Z1cwARjKDPqOKS2E5qTZ3wwIcLHsNCkmgML7uB/5lo7Nnb0eGDyJTtEhQ7jY65IDAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797042559;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=jT/QrLqSXm2OqYhyzlZN5YWdjGctQIq8ZuSFvfPg15g=;
	b=W7BduM+6nAe1oRgblQbwH9TLJCY8xOKRP8w9/ttl9KBVJYtNldQmxnkOlEBmC2/2KpNp
	 qNIwpzeGrhGN6JYJWAWWDJpjGSHsBkxOoeaMvquBVYfa1/LE8DRijxY0pRNlkz4WldZY4
	 Eh7GkU6lTICKumlPgfZPDWQ/Ydxg74xIlP7iI5HipXurWGXzIp0Z7qVBxGoUeOsrFHONd
	 qKrMEsUzCsMqJ+bW+w1Hn1ETcajSgUqpIxEH4Ef2MZLs+Vy4qo9HwyABHEwij3tucEp27
	 7m4pD8BbL79jI31+B/eovPxeF/4j2T11QQT5CWE54fnqAitmDjQxOpF2ft71d4ZNNgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--tavip.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=kUB5AgRr;
	arc=none smtp.remote-ip=209.85.210.197
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com [209.85.210.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF8AC606A325
	for <bpf@vger.kernel.org>; Sat, 12 Dec 2026 02:29:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CF8AC606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--tavip.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=kUB5AgRr
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8e0d2faaa4fso1040768b3a.2
        for <bpf@vger.kernel.org>; Fri, 11 Dec 2026 18:29:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797042558; x=1797647358; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jT/QrLqSXm2OqYhyzlZN5YWdjGctQIq8ZuSFvfPg15g=;
        b=kUB5AgRrnLe1V8Ln9oUGrjnLyBIfc5tGKaWGM+iij4omub4HaeiCAFSfi51X3GumpX
         AsGJd3DB2bRaU7TP/9nbrND1KVK0U8ljdI5H9NJmRJH+lRWsXYZHSfX4FPImwJc0Od30
         Aaap7RPql+XrSJS7gvzYb2I8v9oWej5Q8wVrSfFMzLS/hksXjmmovoCGxAZGdXWuZ4wi
         M9QnZGMrGvqsUGEuI6h3igyZvxnG6zld9W572fdmPZJs04PQYrpztmgptJE7mIW+bB5P
         N0jwb9w1wBWBIfuJxU/OJZ47iHkoDFzEU5oXiRRqzg8JJFFabFs7RqfOi/6pvGDQTB48
         DIag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797042558; x=1797647358;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jT/QrLqSXm2OqYhyzlZN5YWdjGctQIq8ZuSFvfPg15g=;
        b=eT/OvzLf0L6b+T2XvvTYhgBt7bkwshqeNfspkS4eGa+M4giNyHIWYi7WD9H0aP7WNP
         yvw71tkUodWF0NLKvx1JDQ/kt+5sxjxyxvOlg6wRnUNyFaijVHwcyMzFF3uaYEztLgvW
         5llxJ0BdC8O2Yl4f0pmWvvP+k4YyCBZPwNmJ6lQ3f7SsYxgejzYBOZEQq3qVaMfCOU49
         42yTaYoK/z0//FMJGz2/h7+QsBkGJKaUbUp/mC33q9iaVJa9Prlmz8DYU6C3iZ7mIWpC
         rI1PjlaBORqJuDVNuzqzcO1DJtEKmrc86tnkhgUOiZK4S4zQgS1F1gBHEMO3pB5OPcfV
         dYEQ==
X-Forwarded-Encrypted: i=1; AL+hErGCQdH9zODRO+H2mMRYeqmvuDk+dPq36Ukr3gHkadg3tjlT6EbcvrM8QxUj1BV4fJV0lRU=@vger.kernel.org
X-Gm-Message-State: AB4q+uE3c4yDRJXazJwb3o166kZiH7SjFJCt9MC8bOcQT4eZUTFEMi70
	QW4+xK7znpkiZU5MLbM1lwPOEvlxO77M6vfQnd2TH2n+BvjQ6plwSw4kxyiam/itbzEl5DVnVB7
	RyA==
X-Received: from pfbbd33.prod.google.com ([2002:a05:6a00:27a1:b0:8df:407f:a7e1])
 (user=tavip job=prod-delivery.src-stubby-dispatcher) by 2002:a17:90b:3fcb:b0:3b7:e5f4:2321
 with SMTP id 98e67ed59e1d1-3b8e06267abmr401561a91.19.1797042558091; Fri, 11
 Dec 2026 18:29:18 -0800 (PST)
Date: Sat, 12 Dec 2026 02:29:08 +0000
In-Reply-To: <cover.1797037761.git.tavip@google.com>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <cover.1797037761.git.tavip@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <c97ca36036d76daa47d4155ba00f9b633ce9b0ce.1797037761.git.tavip@google.com>
Subject: [PATCH net v4 1/9] net: gro: free skb on napi_frags_skb() header pull failure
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

When skb_gro_header_slow() fails to pull the Ethernet header in
napi_frags_skb() (for instance on an unreadable net_iov fragment without
a linear header, or a short/malformed packet), the skb still has its
attached fragments (nr_frags > 0, data_len > 0). Calling napi_reuse_skb()
on this error path caches the dirty skb back onto napi->skb without
releasing or clearing its fragments, leaking attached fragments and
corrupting length metadata for the next napi_get_frags() call. In
addition, napi_gro_frags() passes the resulting NULL skb straight into
trace_napi_gro_frags_entry() and dev_gro_receive(), dereferencing a NULL
pointer.

Free the skb with kfree_skb() in napi_frags_skb() on header-pull failure
so attached fragments are released cleanly with their original recycling
state intact, and return GRO_CONSUMED in napi_gro_frags() when
napi_frags_skb() returns NULL.

This issue was found by code inspection while developing per-socket
devmem RX and reproduced and verified with the accompanying net_test
KUnit tests.

Fixes: f55720680080 ("gro: Fix page ref count for skbs freed normally")
Fixes: 1d11fa696733 ("net-gro: remove GRO_DROP")
Signed-off-by: Octavian Purdila <tavip@google.com>
Reviewed-by: Mina Almasry <almasrymina@google.com>
Reviewed-by: Narcisa Vasile <narcisav.kernel@gmail.com>
---
 net/core/gro.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/net/core/gro.c b/net/core/gro.c
index 1241b23d66efa..fb730017fd3ba 100644
--- a/net/core/gro.c
+++ b/net/core/gro.c
@@ -776,7 +776,7 @@ static struct sk_buff *napi_frags_skb(struct napi_struct *napi)
 		if (unlikely(!eth)) {
 			net_warn_ratelimited("%s: dropping impossible skb from %s\n",
 					     __func__, napi->dev->name);
-			napi_reuse_skb(napi, skb);
+			kfree_skb(skb);
 			return NULL;
 		}
 	} else {
@@ -805,6 +805,9 @@ gro_result_t napi_gro_frags(struct napi_struct *napi)
 	gro_result_t ret;
 	struct sk_buff *skb = napi_frags_skb(napi);
 
+	if (unlikely(!skb))
+		return GRO_CONSUMED;
+
 	trace_napi_gro_frags_entry(skb);
 
 	ret = napi_frags_finish(napi, skb, dev_gro_receive(&napi->gro, skb));
-- 
2.56.1.987.g2ec0ab4260-goog

