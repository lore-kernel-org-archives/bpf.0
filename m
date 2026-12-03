Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796332165;
	b=w/ZzzkCoCDYpBOMcJL7ubauO1UqRgztKo8haj/yNuOnyd4keRQfC4loghPUQ1ly9rPXy
	 C/PXSUD3Djnp/X9imkm5P/sMFavnp7dZ9jitdtbyTNuaZzQBiWbAmyGJA8zJ09I+s56zh
	 0NTs+vk1H9Xs+BtMGi65dmxwqL4TWVc/yY/zrQAEHDlijmaUhKq+AwWDlqPisNg/DE3RK
	 dY6Pi/1JsrDhN3GimZbqRjMAyLfcW6CnA+S2XR7tOsyYI4mOl2tPxd5FYka2ZWpdyCUyE
	 6ds3TqaSjS5rYZZ1HkRYK9T1QkGjAggPlzoVe8NZACdJebxjSTYEdFHMow6hbUFt75A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796332165;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=KZUl/wrgvZG0SuPfPUOscpw47SHYPHFGr+kpTuGZsag=;
	b=vvDuhOYJtVkf49sR1r2poMuM4IDqs5hdhZTZXNGZiDGojvfVfgUj6YoMQ1Ctl3EM3gKX
	 iToT34Gk7fHSVMrL5oYGoJMa+Z/izJxNmKnfC9WdY31g3+GutA8kciNQH6TQtdfoP4xE9
	 VBsDgqIbznFNPgrOz/Be74ZFy2jLIBq74xztZ9sltpoq4CZe8U05jbM3m0JxDBo80qjTD
	 NxWE7t5RYW1Xc+q5vzuzyqDRakbmDhYj7Ppb4898RAukxqe7UaMNCbsTSGu0rN2z8926y
	 tbMCSGQn/hkXtR9B/A0RHGDaGzdFAQtjVq7EDa70Gm4vP1Slztk6j7XsI0YkJRR0hfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--tavip.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=hYcUFlAL;
	arc=none smtp.remote-ip=209.85.214.199
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5C07606A687
	for <bpf@vger.kernel.org>; Thu,  3 Dec 2026 21:09:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C5C07606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--tavip.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=hYcUFlAL
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f052777c7cso4262915ad.0
        for <bpf@vger.kernel.org>; Thu, 03 Dec 2026 13:09:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796332164; x=1796936964; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KZUl/wrgvZG0SuPfPUOscpw47SHYPHFGr+kpTuGZsag=;
        b=hYcUFlALLtu9Eo/f+kXeIgnaTtE73Q6jFJWHjdSntyBdsc5flXz6TK+rAwpM+Ooq36
         uAjmgJ0kC9p+CMGycTg2odNcFldiRf94jpK+WiFAEG+7iMCmsGX6JFarUkrdBsSn8uYu
         ixiqttcBsWhdVrPW+TdeKgg8qHr0tHRpsJTGG5dbn+ZmPajHPo52hSUPmajhJKpATE/Z
         96T/3NYxgbVex8A6OSDZnoKLeo3wxGvDQOrp6fwgif15L8LZJfV/8MMtigEHeSZHulju
         vXVVzPafz1rvEehKdMNVaojFB/zFTCt1j7UDCPRR6dzY/PQoQIxCdCDDB6FBwIlS281U
         tVNQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796332164; x=1796936964;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KZUl/wrgvZG0SuPfPUOscpw47SHYPHFGr+kpTuGZsag=;
        b=RO+WZsVOBGLENqMljAglQV+NLTlVoo8w0YHtFsRTuqDa3aFp4YhexFEfknRgVMhuY2
         yZQtdUQWWlTIy0ujtErou86sHXFjJGpAq3tCpoZjpx3NnosrKogbJj8zjsbnDVaWyBud
         h7uQqU3WKNoAVxkIFHNcQQpd0olNdk+caOujGb317aiAZuEEgQ7jxwGargOV/N4Z/Q/j
         VRX6izL8oZ3wZSp11+PxRWN5qFxL1y8ffTCzC1Z8re43+GmsGOZqym9sA834v9cFbkvF
         wG/KuEFWXc7obkI+6X766DhzAEM0GpkC1rqiA5LpcmKOefcRa7Idyali4SjFu5tGnPWS
         UOuw==
X-Forwarded-Encrypted: i=1; AL+hErGRploqM68b1Y8SEmqenF6mYq8CrXe3++KJU8vdbbJjhdezTiqQGbUFkxynnc2bRqeCzAU=@vger.kernel.org
X-Gm-Message-State: APuU4Z/g2XvZuEfU9Df7w/b46nvk/NFqyR+f2cRm77hQhCRiMVqD0XnV
	ig38fOZxQNPrCuZAjLPadI/2DXRqZFCK78nMpCN4n8fpuF2Dv/XYlDItprw+dDGlT84ZAz+Ecfy
	Org==
X-Received: from plnx19.prod.google.com ([2002:a17:902:8213:b0:2eb:162b:6e4])
 (user=tavip job=prod-delivery.src-stubby-dispatcher) by 2002:a17:902:fd8b:b0:2f1:95c8:a724
 with SMTP id d9443c01a7336-2f195c8ad1cmr34232705ad.40.1796332163907; Thu, 03
 Dec 2026 13:09:23 -0800 (PST)
Date: Thu,  3 Dec 2026 21:09:13 +0000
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
Message-ID: <26a527b0c0dc802b38a8a25081a101b4e3263841.1796329894.git.tavip@google.com>
Subject: [PATCH net 03/10] inet: frag: reject fragments with mixed readability
 in reassembly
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

A reassembled skb keeps the head fragment's unreadable bit while chaining
subsequent fragments onto frag_list. Upper-layer socket receive paths
dispatch based on skb_frags_readable() of the head skb (for example,
tcp_recvmsg_locked() routes to skb_copy_datagram_msg() vs.
tcp_recvmsg_dmabuf()), and require uniform readability across all
frag_list entries. Mixing readable and unreadable fragments in the same
reassembly queue (for example, when fragments split across a devmem queue
and a normal queue, or when a size-threshold spill places only larger
fragments in unreadable netmem) produces a mixed-readability reassembled
skb that fails on delivery with -EFAULT or -ENODEV.

Reject a fragment in inet_frag_queue_insert() when its readability
differs from the fragments already in the queue, mirroring
IPFRAG_MIXED_SECPATH, while continuing to allow uniformly unreadable
fragments to reassemble. Also propagate head->unreadable to the wrapper
skb allocated by inet_frag_reasm_prepare() when the first fragment
already carries a frag_list.

This issue was found by code inspection while developing per-socket
devmem RX and reproduced and verified with the accompanying net_test
KUnit tests.

Fixes: 65249feb6b3d ("net: add support for skbs with unreadable frags")
Assisted-by: LLM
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
2.56.1.915.g69d5ec7298-goog

