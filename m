Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796332167;
	b=ECzwopZO449FFlL5iGSxd/YHX/IfVpoytM9q4N3+rZn2XyGyIAsQQJs73/4ikDvIpWUS
	 /PjPfiCbgvDFKEj9Cmz9gyCRI8qUgefS7hQUPn3rDzj8DO4WduxZaIBDebIWfKVkT9OrH
	 /58TuGgrIJDqFisvXrVqS70RYzn5+fVq+VEQFAhho+/XWin71D653fNMpIfQA3OytCZkr
	 IYkKFvRV+7VtsBFTsf20vFyUEfDgoLlT5zBtGqN/hTVXUvAA2yePwXsKXV8qG9HApTHN/
	 DGCBxs2/7zzrutF1+ccRuNy5FXBpkrGNceZ+7A6t07+t6JskLsIh6dX5v5UDzV5G4TA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796332167;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=bgL6T2sZSBN21wsA0pkM5mC9nSHyWYB5LTL7c8SvflE=;
	b=EXbuKn6fnjtsDX4mwuZgDUOIsleSaJCNxxqaqDrp19G+JyRCI7gKfs0XsyJ5VYmB1Wex
	 sfiss0M29S5an+N1FYWUW7HkY1sTfYvePYYsd+v4JeeuLuL65A/NGk6HyJp6c3UzCU91k
	 r3ZA0YBHtCKAZIXWf5L43ufOQvxoy8oMRc8JjwcYH/RjcQkG2VBrjAy2iAg8CCrgDO3CZ
	 OQpp5MSjkKTx3uFsQpQpTsqovJ88d76kZ1Snaex3c1UK1hH/oVoKg++FUDkmOFoGVuqrw
	 0V+jxhOkr94a75J3ytJpu9a26kIVBXOs2HGxsN1mhlE7XEMfkH1blp/+9Zf3Vy9EX2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--tavip.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="ZMRfzF/3";
	arc=none smtp.remote-ip=209.85.214.199
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5054C606A6B8
	for <bpf@vger.kernel.org>; Thu,  3 Dec 2026 21:09:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5054C606A6B8
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--tavip.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ZMRfzF/3
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f053f9631cso4048075ad.1
        for <bpf@vger.kernel.org>; Thu, 03 Dec 2026 13:09:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796332165; x=1796936965; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bgL6T2sZSBN21wsA0pkM5mC9nSHyWYB5LTL7c8SvflE=;
        b=ZMRfzF/3SiZTzefbyCUptaM/nAmBYUyIDEXJuNrt7LOqvu3DrFcerwH7s/4KZe3Wnn
         Egl/aoO3xHCHcUdlmwy+BkqHO5ZM0o0gsCz4pRPn5yYQXwlA005D9LjFiPF3zfhB0lUp
         toBiqr5+jRVDbHbof/EtGi0rO5oSw6Q9xxTvq0hE0jM3MKbAnV8zvod4/sXbtnco+c7U
         Dd7X3uD3XYhh/jH/2G0hxVSnw8DWKZIW8J9bBghmhzioDcQyRc9jz5pK6PvMzWDvxlTn
         zznB4C6i7+UyFpqxC07XnEZhQzAov4Q+fi4xPOPslh4KK3o/2wVEhzT6ubGM3NnhfjVF
         bn8A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796332165; x=1796936965;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bgL6T2sZSBN21wsA0pkM5mC9nSHyWYB5LTL7c8SvflE=;
        b=rN//QrRBkbBLNQfGNe8tI1NjmRhtzdOE+Fr2LFO5Hoz2o5lz6898YNY2NcWKw5D92d
         PipN2chbog3Hzr5e/X5fcK+iJhS+nqSZeHNM++FJcHqtn2OJZ1OMd/+y1kXKC4AwEq3i
         1GhJGxt9BFzQoFGY+RlVtBAdsxfgLQEMy+mCBOwgrXT6haHJwszq21VO2z5YXvT/b8Gv
         fhv4tdpxzNcYUaTbl4iLslngXfJlzeYZujV/HE3mlHmcgxm4ypUax28OnAaW0dohb9E1
         qI4Cyqy+4dysXPY8ZnSTmKFdwnDOf4XFWbJ30BtCAFgEp1HEMY1O4arVZVZ1/BumoyVO
         xClg==
X-Forwarded-Encrypted: i=1; AL+hErEZmM14zd4zlfGHtfqSwFYreIguWSA5zhW9j9OW6i2BrsHWFJaJdIbU9zLNWAXE4QXzCLs=@vger.kernel.org
X-Gm-Message-State: APuU4Z/tvFyL3LTyN6Wrersj6FfALY8llU7D7aM+I9Jk7hhF+MzLxFEI
	TKfN/ulb12egwkYo0aVessM6VQpZFy+56qamKIx1XbkfgXuZqtDcJ7z4n/bhJWHQoYw/v985S9v
	tYw==
X-Received: from plgx11.prod.google.com ([2002:a17:902:ec8b:b0:2ea:775e:19b7])
 (user=tavip job=prod-delivery.src-stubby-dispatcher) by 2002:a17:903:4b03:b0:2ed:ebc:460f
 with SMTP id d9443c01a7336-2f03f2118f0mr473892685ad.33.1796332165420; Thu, 03
 Dec 2026 13:09:25 -0800 (PST)
Date: Thu,  3 Dec 2026 21:09:15 +0000
In-Reply-To: <cover.1796329894.git.tavip@google.com>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <cover.1796329894.git.tavip@google.com>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <ca7838ea6e679590625fe463804e046b9bbe0244.1796329894.git.tavip@google.com>
Subject: [PATCH net 05/10] tls: reject unreadable skbs in tls_strp
From: Octavian Purdila <tavip@google.com>
To: netdev@vger.kernel.org, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>, Neal Cardwell <ncardwell@google.com>, 
	Kuniyuki Iwashima <kuniyu@google.com>, David Ahern <dsahern@kernel.org>, Ido Schimmel <idosch@nvidia.com>, 
	John Fastabend <john.fastabend@gmail.com>, Jakub Sitnicki <jakub@cloudflare.com>, 
	Jiayuan Chen <jiayuan.chen@linux.dev>, Sabrina Dubroca <sd@queasysnail.net>, 
	Shuah Khan <shuah@kernel.org>, Mina Almasry <almasrymina@google.com>, 
	Stanislav Fomichev <sdf@fomichev.me>, Kaiyuan Zhang <kaiyuanz@google.com>, 
	Ilias Apalodimas <ilias.apalodimas@linaro.org>, Jesper Dangaard Brouer <hawk@kernel.org>, 
	Matteo Croce <mcroce@microsoft.com>, Herbert Xu <herbert@gondor.apana.org.au>, 
	Edward Cree <ecree.xilinx@gmail.com>, bpf@vger.kernel.org, 
	linux-kselftest@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Software kTLS receive parses and decrypts TLS records on the CPU,
assuming queued fragments are readable struct pages. If TLS_RX is
configured on a socket with unreadable net_iov data in its receive queue
(or receiving from a devmem RX queue), tls_strp either anchors unreadable
skbs for CPU decryption or triggers warnings and advances skb lengths
over uninitialized memory when skb_copy_bits() fails.

Reject unreadable skbs in tls_strp queue validation and abort stream
parsing cleanly with -EFAULT if unreadable fragments are encountered.

This issue was found by code inspection while developing per-socket
devmem RX and reproduced and verified with the accompanying devmem.py
selftests.

Fixes: 65249feb6b3d ("net: add support for skbs with unreadable frags")
Assisted-by: LLM
Signed-off-by: Octavian Purdila <tavip@google.com>
---
 net/tls/tls_strp.c | 24 ++++++++++++++++++++++--
 1 file changed, 22 insertions(+), 2 deletions(-)

diff --git a/net/tls/tls_strp.c b/net/tls/tls_strp.c
index 53d3256d0114a..a9e49384a1692 100644
--- a/net/tls/tls_strp.c
+++ b/net/tls/tls_strp.c
@@ -45,6 +45,11 @@ tls_strp_skb_copy(struct tls_strparser *strp, struct sk_buff *in_skb,
 	struct sk_buff *skb;
 	int i, err;
 
+	if (unlikely(!skb_frags_readable(in_skb))) {
+		tls_strp_abort_strp(strp, -EFAULT);
+		return NULL;
+	}
+
 	skb = alloc_skb_with_frags(0, len, TLS_PAGE_ORDER,
 				   &err, strp->sk->sk_allocation);
 	if (!skb)
@@ -53,9 +58,13 @@ tls_strp_skb_copy(struct tls_strparser *strp, struct sk_buff *in_skb,
 	for (i = 0; i < skb_shinfo(skb)->nr_frags; i++) {
 		skb_frag_t *frag = &skb_shinfo(skb)->frags[i];
 
-		WARN_ON_ONCE(skb_copy_bits(in_skb, offset,
+		if (unlikely(skb_copy_bits(in_skb, offset,
 					   skb_frag_address(frag),
-					   skb_frag_size(frag)));
+					   skb_frag_size(frag)))) {
+			kfree_skb(skb);
+			tls_strp_abort_strp(strp, -EFAULT);
+			return NULL;
+		}
 		offset += skb_frag_size(frag);
 	}
 
@@ -349,6 +358,12 @@ static int tls_strp_copyin(read_descriptor_t *desc, struct sk_buff *in_skb,
 	if (strp->msg_ready)
 		return 0;
 
+	if (unlikely(!skb_frags_readable(in_skb))) {
+		tls_strp_abort_strp(strp, -EFAULT);
+		desc->error = -EFAULT;
+		return 0;
+	}
+
 	skb = strp->anchor;
 	if (!skb->len)
 		skb_copy_decrypted(skb, in_skb);
@@ -438,6 +453,8 @@ static bool tls_strp_check_queue_ok(struct tls_strparser *strp,
 	u32 seq;
 
 	first = skb_shinfo(strp->anchor)->frag_list;
+	if (unlikely(!skb_frags_readable(first)))
+		return false;
 	skb = first;
 	seq = TCP_SKB_CB(first)->seq;
 
@@ -449,6 +466,9 @@ static bool tls_strp_check_queue_ok(struct tls_strparser *strp,
 		remaining -= skb->len;
 		skb = skb->next;
 
+		if (unlikely(!skb_frags_readable(skb)))
+			return false;
+
 		if (TCP_SKB_CB(skb)->seq != seq)
 			return false;
 		if (skb_cmp_decrypted(first, skb))
-- 
2.56.1.915.g69d5ec7298-goog

