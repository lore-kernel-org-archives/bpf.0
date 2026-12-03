Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796332166;
	b=T+HGJYu/O1EmgIm0Dh/+4xySuI8S5/8k2ikeBCtHvNx3rmYsRzf2icGluV0F4+MCFRBj
	 BIGV/yXOYxKerrK/MfD54y3//gXQP2iK0tbO3L55RJGrh+3ZmcMWj/ZG5hhYYF3jqvRah
	 P2oDCVO8blhguW1bUwjXT2W/jDc6FPPmVLxy3wA/tjN/lGPa7M03lVhawdEoQvCr4OAg2
	 rD8xrLSN4VpEJRe9iDrXC8CZs8EqleRnXYxTb3PCa+UOVFaDngWb1+oNkOsh6uXJDkXIF
	 WtHqFpOVhUGIN9w+CHD6XM3EXYB5hytoA6VCjEi+P8kwZBXOYLdK06in9gjf1D/N5KA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796332166;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=GXy5cjCsNSW2eTCmADXzctsD/4ZmGhG87o4UGbGHpFo=;
	b=RzuQVbiEDacgxRZ2dMHcFI1do/me6cPSYzIiGSi4RfrNPomhHEVNMz2MoVpXfZDMNvmM
	 eoGPvFbPpcWTNz8Q805ev8N1YcN6F/8LYScVBh24VLe2zl7yoN2HNleE1EjiIuUHZ5X1n
	 38NCnO501nSLd+mo/LZwLoaMvc8Xr7N54NwI2TL5Cww7jKGa8rpNxVAjy+lKq5OCbUrE6
	 dPPeI5LAdsrfGPZbTh6tGAEjGYkyT87M9Nw/plYU3joBKi3LxO7+gFpovc+ZqsccnO29F
	 oJ44AG4VUs93UhIUKI+wbPQ02Xh5wVtQwPMjVztgGRsZjeQ3o3fENI7ObJF3SSyBOyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--tavip.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=VE4EnEFd;
	arc=none smtp.remote-ip=209.85.214.199
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A26E9606A6AB
	for <bpf@vger.kernel.org>; Thu,  3 Dec 2026 21:09:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A26E9606A6AB
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--tavip.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=VE4EnEFd
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f1a5506329so6157655ad.0
        for <bpf@vger.kernel.org>; Thu, 03 Dec 2026 13:09:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796332165; x=1796936965; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GXy5cjCsNSW2eTCmADXzctsD/4ZmGhG87o4UGbGHpFo=;
        b=VE4EnEFd7W9AEuYMUYpdrBZw5H42uReD66pwXVsJpgJIyq5yFgcJBim3DC35XODI1l
         Yw4PRKJud+Yb2qVfx3J7lO12JasvMcW+dGvIWSC2xXr5InB28yzn+S8eUQJ4zM29GsN9
         2C9c01Sx616RKR5gyRk2JUbooabP/uJMQ9BaB8F5KZQNFv8KMieOKI0RF7U76lKweVEm
         Hk//ytsbduGLpL6UM1s2XwwgkzE9PX+X1znxhzAy39tjI71C/25hwx6Tdgo356kIVDyC
         r5/7ASK4ZuvGE7YT9e4bzSvBWoDU2a33XliUmGPfYv/elyGWJIqnkpLhDzjiB/2h/L7/
         1H2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796332165; x=1796936965;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GXy5cjCsNSW2eTCmADXzctsD/4ZmGhG87o4UGbGHpFo=;
        b=riBJIIwEWrKfxPdiFrnNz+PsmMStdyJGRvTcbem30iuvWVqE2Rq6Kq1xA+4sCLRgC6
         Re/cGxXWeKv6mE89kjsBPG1JSkCIRwfJbxfUrtA+yoPA8tVAArcsxdzomjHL2q9w/r4z
         CZ42wxnLlYjXcRRghZ6fmaYAVLqdM8Uo5QYxjw9WHV4dbcQjikYkBNB+e0hlA0NdRGSQ
         G6qyKGwgfZwkU8rAyHkclONAQEODuYbepAFQaZzuovRmTWg0h83oeJf8VmX7HrfqyZkU
         qFqc/GW3sygp5ymh5HCWsaUeiGjRe79frL2P22EjpTVpI9ttp7qmODuWzTeFbsaPw3JD
         dtRA==
X-Forwarded-Encrypted: i=1; AL+hErFB/8R09rOPIieZYwS/W9U5oLBV0E/SXRPvMgnHA2myZQicVZV3QGdEktHPzeC92L1vG48=@vger.kernel.org
X-Gm-Message-State: APuU4Z+/8UXV5skv+e+oqmmElm5tES6QmuBvKQX2KqcY1Bqg9qI+yS6w
	j/nfDJaebsYhe3kqhLt0yAKlDCzOhmuCMOthMCk1nrvpNHsnf6J5nU0hIbQwW2IIf3LO20QYC3t
	J3g==
X-Received: from pjbgj7.prod.google.com ([2002:a17:90b:1087:b0:3b4:17f0:1798])
 (user=tavip job=prod-delivery.src-stubby-dispatcher) by 2002:a17:90b:390d:b0:3b0:e388:d9c9
 with SMTP id 98e67ed59e1d1-3b5cb64f8ecmr1950360a91.12.1796332164644; Thu, 03
 Dec 2026 13:09:24 -0800 (PST)
Date: Thu,  3 Dec 2026 21:09:14 +0000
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
Message-ID: <45de3e0b30489d345270cdc5c582218dc119cc31.1796329894.git.tavip@google.com>
Subject: [PATCH net 04/10] net: skbuff, skmsg, strparser: reject unreadable frags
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

Scatterlist and sockmap/strparser consumers assume skb fragments are
backed by CPU-accessible struct pages. If an skb carrying unreadable
net_iov fragments reaches these paths (for instance via a devmem RX
queue or after attaching a socket with queued devmem data), walking its
fragments dereferences NULL page pointers or livelocks in delayed work
retrying skb_linearize() on non-EMSGSIZE errors.

Fail fast with -EFAULT on unreadable skbs in scatterlist conversion,
__skb_send_sock(), sockmap verdict processing, and strparser, and
propagate non-EMSGSIZE enqueue errors while clearing SK_PSOCK_TX_ENABLED
to stop further pass-verdict ingress queuing onto the faulted socket.

This issue was found by code inspection while developing per-socket
devmem RX and reproduced and verified with the accompanying net_test
KUnit tests.

Fixes: 65249feb6b3d ("net: add support for skbs with unreadable frags")
Assisted-by: LLM
Signed-off-by: Octavian Purdila <tavip@google.com>
---
 net/core/skbuff.c         |  8 ++++++++
 net/core/skmsg.c          | 10 ++++++++++
 net/strparser/strparser.c |  5 +++++
 3 files changed, 23 insertions(+)

diff --git a/net/core/skbuff.c b/net/core/skbuff.c
index 8ac7ad1378a12..d20d08682a132 100644
--- a/net/core/skbuff.c
+++ b/net/core/skbuff.c
@@ -3380,6 +3380,11 @@ static int __skb_send_sock(struct sock *sk, struct sk_buff *skb, int offset,
 	if (!len)
 		goto out;
 
+	if (unlikely(!skb_frags_readable(skb)) && skb_shinfo(skb)->nr_frags) {
+		ret = -EFAULT;
+		goto error;
+	}
+
 	/* Make offset relative to start of frags */
 	offset -= skb_headlen(skb);
 
@@ -5391,6 +5396,9 @@ __skb_to_sgvec(struct sk_buff *skb, struct scatterlist *sg, int offset, int len,
 		offset += copy;
 	}
 
+	if (unlikely(!skb_frags_readable(skb)) && skb_shinfo(skb)->nr_frags)
+		return -EFAULT;
+
 	for (i = 0; i < skb_shinfo(skb)->nr_frags; i++) {
 		int end;
 
diff --git a/net/core/skmsg.c b/net/core/skmsg.c
index 8a3b8536c0c21..f56393b43a462 100644
--- a/net/core/skmsg.c
+++ b/net/core/skmsg.c
@@ -560,6 +560,9 @@ static int sk_psock_skb_ingress_enqueue(struct sk_buff *skb,
 	 */
 	num_sge = skb_to_sgvec(skb, msg->sg.data, off, len);
 	if (num_sge < 0) {
+		if (num_sge != -EMSGSIZE)
+			return num_sge;
+
 		/* skb linearize may fail with ENOMEM, but lets simply try again
 		 * later if this happens. Under memory pressure we don't want to
 		 * drop the skb. We need to linearize the skb so that the mapping
@@ -1015,6 +1018,13 @@ static int sk_psock_verdict_apply(struct sk_psock *psock, struct sk_buff *skb,
 	    skb_bpf_redirect_fetch(skb) == psock->sk)
 		verdict = __SK_PASS;
 
+	if (verdict != __SK_DROP && unlikely(!skb_frags_readable(skb))) {
+		sk_psock_report_error(psock, EFAULT);
+		sk_psock_clear_state(psock, SK_PSOCK_TX_ENABLED);
+		err = -EFAULT;
+		goto out_free;
+	}
+
 	switch (verdict) {
 	case __SK_PASS:
 		err = -EIO;
diff --git a/net/strparser/strparser.c b/net/strparser/strparser.c
index 9c1559d7923f2..e030eda7509cb 100644
--- a/net/strparser/strparser.c
+++ b/net/strparser/strparser.c
@@ -99,6 +99,11 @@ static int strp_recv(read_descriptor_t *desc, struct sk_buff *orig_skb,
 	if (strp->paused)
 		return 0;
 
+	if (unlikely(!skb_frags_readable(orig_skb))) {
+		strp_parser_err(strp, -EFAULT, desc);
+		return 0;
+	}
+
 	head = strp->skb_head;
 	if (head) {
 		/* Message already in progress */
-- 
2.56.1.915.g69d5ec7298-goog

