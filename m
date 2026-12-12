Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797042561;
	b=Qa2h2KFALBV/4a0fp99pfg8eGOyfiiai0/3CPsdOIbn9vp6AnVmy79QOzzO9XPySRNtq
	 l0Iz9unHpLHEMH1p1kpYnMT5Xckb0Hfv01JcVC7bGJwatEVLdR7iNqYYOOxXB+OxGgF/B
	 v+ZbeY6QKxV+TeAh9RegkMENqli9M6gGgGAGTzhxdjEpaWmNcwmkcypGQFcmEkujgGrFT
	 rc24RFlDiAFooD2P0KkNs/lcVNTz0FZpCfAmX/2B4HJiMjBQAoADJ2yt3OMLEOWd7A926
	 0yOYP99OOwLPAfoy3El1i/a7eUrt7YwL4XVfhIYOMwsCEb00/wvMfLW/Hb6F08EEYBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797042561;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=3kgHjSsCi96S7+4hhD0cz50BQyjSGAB9T8PyUtX2bLw=;
	b=HmPjTL3Nuu0Mfz769Vbv946fhchDnI8OOI9TOs5jZYPx5jKYQdbuIe/TmN6dPvRPlKRL
	 H2fGgIRk3YJc2xcyfS9bv1p9vzTV+FMDBiDY1lLWSaL/XvRgUEHvm+ajnI7eZjNRmJP0E
	 ozvqbGvbc4Zx6lDgNlu9exSBNuo592mDbp63qWlcR5E2cT7ypS73yNBPC2Dx1AwouFhja
	 y5y2z92Hc1wAo40n4Disol8K+g1ik5eGXZ28fbCMNLC+DHsJ14BQrlwXz32jwrx7pwuzn
	 SbEXisiX730j0UPH82mgS4pcpB7RbcQAr75Eo+AQkR8itd6siy8iYuRm2Hm5KmnaJhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--tavip.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=QdiQeeSQ;
	arc=none smtp.remote-ip=209.85.216.71
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01AA1606A69E
	for <bpf@vger.kernel.org>; Sat, 12 Dec 2026 02:29:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 01AA1606A69E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--tavip.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=QdiQeeSQ
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3aed37745bcso983014a91.1
        for <bpf@vger.kernel.org>; Fri, 11 Dec 2026 18:29:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797042560; x=1797647360; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3kgHjSsCi96S7+4hhD0cz50BQyjSGAB9T8PyUtX2bLw=;
        b=QdiQeeSQ/g7y+eqY/yX5g6+4LU7nhr/mCpG++CNdxYpzeJOVCOcZhpJiU218a5/bRV
         ZXSoh8/KvnNole/5QdNpV2fUP6o7ZAq1/wvgBD6GkIqoX9qrpZOzE4BMcFobHtCjM56o
         hWUfLwv6SYMCMZKT0OL8py07FepPo0qSKGbndO2TI36c87GX8torAyNNCJZA4f71AnbQ
         k8tOBQx7hx/RqJwAUeWvsbfI0UQUhu3AvH/qCZSLq4JucdGH/5adOgZqqj+YsE+cr+gP
         7hYabXytPR5gjmnQolNoYH2p3+nwD/v9l2t/5LxM58nZ5ORdazdkuvp7F9O4Ib6QCzeD
         ZUYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797042560; x=1797647360;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3kgHjSsCi96S7+4hhD0cz50BQyjSGAB9T8PyUtX2bLw=;
        b=KaWF7ff9rgQuhdyYB++XIv6xhq8V9j1OchqacyWTBMb60D/kghS+fAYAYZeG+XP7Rt
         TymCwQXRCW3rUEDRjbH/GrIZ+tdH2kKeIVRR2mZwLJQU1L44eA6pPJ6XmtnGfla36OMn
         NBYLmc2dgvn6oyj6V3HR0bpTEarJeL3gtlVOgg5heNy4yAkeE/F6q7xSpFkOx7TzUe6U
         6h+ZxBuQTaz6ljMrCnI4ivlcK/NrEuRx73e2oMflVcRy9HFdThYRJOiECrxD0ItCXyoC
         TR+OdFG905lVydzQW7osw0thxeCn40XzZK8k7a8Tla06jDDZdBEyD289eoIv5rPXc9Iu
         oZ8w==
X-Forwarded-Encrypted: i=1; AL+hErFWXO96Tzn32uyeH6RYqvQSZCoj8PcG2ojInQ7Uh8z+dIr/bTfgDOfcEdgb5t2stz4nq1E=@vger.kernel.org
X-Gm-Message-State: AB4q+uG383spsSY4TygaJkHZ3JlVS/pzqQUKTF/BG41r2FnaNvR/iK6y
	r99BeVQiAX4VBIiRZGn2akzmvqX7wIWVtNyBn5fwJqBNn7ArTF/yMjjPz7PgRdltUsGXYEhgugd
	5vw==
X-Received: from pfbcj26.prod.google.com ([2002:a05:6a00:299a:b0:8e1:921c:d5e6])
 (user=tavip job=prod-delivery.src-stubby-dispatcher) by 2002:a17:90b:39cf:b0:3b4:1bf2:73c1
 with SMTP id 98e67ed59e1d1-3b8dd372df6mr541114a91.31.1797042560113; Fri, 11
 Dec 2026 18:29:20 -0800 (PST)
Date: Sat, 12 Dec 2026 02:29:11 +0000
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
Message-ID: <526b63a1e35cf690cd8219c928a135d89d18c902.1797037761.git.tavip@google.com>
Subject: [PATCH net v4 4/9] inet: frag: reject fragments with mismatched readability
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

When IP fragment reassembly combines fragments that land on different RX
queues (for example a readable first fragment followed by an unreadable
net_iov fragment from a devmem or io_uring zcrx queue during RSS
reconfiguration, or a driver whose size-threshold placement puts small
fragments in a readable buffer ring and larger fragments in an unreadable
ring), the reassembled head skb keeps head->unreadable clear while
chaining the unreadable fragment onto head->frag_list. Subsequent
callers that check skb_frags_readable(head) before pulling or copying
data -- notably __pskb_pull_tail() -- then hit BUG_ON(skb_copy_bits())
when reaching the unreadable frag_list member.

Similarly, when inet_frag_reasm_prepare() wraps a first fragment that
already carries an unreadable frag_list into a freshly allocated clone
skb, clone->unreadable was left clear.

Reject a fragment in inet_frag_queue_insert() when its readability
differs from the fragments already in the queue, mirroring
IPFRAG_MIXED_SECPATH, while continuing to allow uniformly unreadable
fragments to reassemble. This preserves the invariant that
skb->unreadable is uniform across an skb and its entire frag_list
without adding per-frag_list walks to core skb helpers. Also propagate
head->unreadable onto the wrapper skb allocated by
inet_frag_reasm_prepare() when the first fragment already carries a
frag_list.

This issue was found by code inspection while developing per-socket
devmem RX, reproduced end-to-end on fbnic_qemu with ncdevmem
(triggering kernel BUG at net/core/skbuff.c:2918 in __pskb_pull_tail()),
and verified with the accompanying net_test KUnit tests.

Fixes: 65249feb6b3d ("net: add support for skbs with unreadable frags")
Suggested-by: Mina Almasry <almasrymina@google.com>
Signed-off-by: Octavian Purdila <tavip@google.com>
---
 include/net/inet_frag.h  |  1 +
 net/ipv4/inet_fragment.c | 13 ++++++++++---
 2 files changed, 11 insertions(+), 3 deletions(-)

diff --git a/include/net/inet_frag.h b/include/net/inet_frag.h
index c1fb419a9cf03..668cb042b36b3 100644
--- a/include/net/inet_frag.h
+++ b/include/net/inet_frag.h
@@ -175,6 +175,7 @@ extern const u8 ip_frag_ecn_table[16];
 #define IPFRAG_OVERLAP	2
 #define IPFRAG_MIXED_SECPATH	3
 #define IPFRAG_TOOBIG	4
+#define IPFRAG_MIXED_READABILITY	5
 
 /* Max sum of the truesize of fragments in a queue. This keeps the sums
  * done in inet_frag_reasm_prepare() and inet_frag_reasm_finish() well
diff --git a/net/ipv4/inet_fragment.c b/net/ipv4/inet_fragment.c
index f330d0a398233..caf07cf1a411c 100644
--- a/net/ipv4/inet_fragment.c
+++ b/net/ipv4/inet_fragment.c
@@ -444,9 +444,15 @@ int inet_frag_queue_insert(struct inet_frag_queue *q, struct sk_buff *skb,
 {
 	struct sk_buff *last = q->fragments_tail;
 
-	/* The reassembled skb keeps the first fragment's secpath. */
-	if (last && !secpath_equal(last, skb))
-		return IPFRAG_MIXED_SECPATH;
+	/* The reassembled skb keeps the first fragment's secpath and
+	 * readability state.
+	 */
+	if (last) {
+		if (!secpath_equal(last, skb))
+			return IPFRAG_MIXED_SECPATH;
+		if (skb_frags_readable(last) != skb_frags_readable(skb))
+			return IPFRAG_MIXED_READABILITY;
+	}
 
 	if (skb->truesize > INET_FRAG_MAX_TRUESIZE - q->truesize)
 		return IPFRAG_TOOBIG;
@@ -639,6 +645,7 @@ void *inet_frag_reasm_prepare(struct inet_frag_queue *q, struct sk_buff *skb,
 		head->truesize += clone->truesize;
 		clone->csum = 0;
 		clone->ip_summed = head->ip_summed;
+		clone->unreadable = head->unreadable;
 		add_frag_mem_limit(q->fqdir, clone->truesize);
 		skb_shinfo(head)->frag_list = clone;
 		nextp = &clone->next;
-- 
2.56.1.987.g2ec0ab4260-goog

