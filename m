Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796785635;
	b=Nlf/jfmKTrECd9XvYDqB8ZrRzABbzsNGW9LcdUYTfC+xPn3AThxxhJ2z+ZvtAkm8DgJZ
	 Mra9y1bdTBJbv6/NC4yNL5dXy/UinSlezSyUEXE22j8XGasN+QH67kWP1c9Zw8w0yEtQ1
	 p5wkj3M64tYRvBgg72qzPQ4if/vA/2OKt9f3CSUQONFfjYiOOvD9Wug8NNk+hDImbfrA7
	 40luP07Qp0wy5+2tGnIYqd61wJbbmDRHlfRZzEC9Q+dQyalLVD9gR3IXTJqLN5ca+qySW
	 O7tZmYAIIf6SGi/o0TDMiHKERUzJ8IQeSU28v3ZotKPmQs4rRucEpPJIIb6DSh40Pbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796785635;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=1NNn975XzIU/LLniKn7Xfxk+dUHuhyJkw80n0wA5bnY=;
	b=C0Lf1ZA0+S617mc2Fu/8QkZ8UhMgW7l7Q0mv23/U8OiFVJPj6u+Oqnrr2hcWSwVNFmP+
	 o1nbuQa3omFYTIX+c2uvnxLZr+VFe4PWOQP2MuMXiQquhbeYkkE4RRja7mhzsKyBR8K9F
	 9YucbcJh0hwGfaZgTP7AZoQlv0AwNzvQ8nbNt/ue1TSHyIvGc8wiyNesxxIvJqpkE/Imx
	 8WMS70A9F+dwYkIww7hHi4Q+A8n2H8+YGX0jSL7Rmap+k2UKrj4lH/JVYEHkZYER+XGoP
	 yzKMZCBrx+TOO1jtQUbjjNT2DoOUKisX6QAF77hXGuce6bE6NYP9kSW3BKo+x0EkORw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--tavip.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=qP9kuXHd;
	arc=none smtp.remote-ip=209.85.216.69
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D247606A31D
	for <bpf@vger.kernel.org>; Wed,  9 Dec 2026 03:07:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D247606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--tavip.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=qP9kuXHd
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b84b20cb30so418432a91.0
        for <bpf@vger.kernel.org>; Tue, 08 Dec 2026 19:07:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796785635; x=1797390435; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1NNn975XzIU/LLniKn7Xfxk+dUHuhyJkw80n0wA5bnY=;
        b=qP9kuXHdZ4KK4MUzVkJ/gzPDRXUzgMCmSPWU+XsFWVLoECwrj17Zd0kgUKglY4G0QT
         BbYWQfRpfMM+n5sRvjVo2ASoCe37pRvApQDGxAVdhxYDIagD1eJqi6Tr7R/ZNUj+ohYM
         y9brbP+7t3H2KSvHgKtcCrqYCcWQEXHzasbfQ47Ha5mpTVKUwMJ4dSCxurVwb4dCi08Y
         NXm+hUzpZYMxwalht2oRXerMFOlZRpeq96rqzMugt3AtcTUEDhzy+50Tyn7Y0x4Y//EK
         eG9M/M38Sne5l/RvyRc6nBmw+gIjsR9sUciYl5Ra4tU7pNY6WQ+1Xu0iJwle38VV/+E5
         kNaw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796785635; x=1797390435;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1NNn975XzIU/LLniKn7Xfxk+dUHuhyJkw80n0wA5bnY=;
        b=wPAVOYg+pJZKfp1yGUtqyiiOW2GqgwhvkJ9+YrXN8hCPUnt1saRdE2DHn+/Ufljnnu
         AKPSeZj5+opMModxWzOxi1Ddd/obFpFJtueeglfn30UIkTsFoOPC6/MGZZYkbtLJG+Oa
         YKYad2NT6SYCEvx227ecrep0/JxHs9CeYYQgdi5gvSqwJcCqp6VQv2t5254fw/Wcj3c3
         natULonVONw3ym7AyPmH9dv0zPg0yBGgDjZi4+JoSNLb3E/zPnsMSdjObU2aZ2cAhGSW
         LjVCRdEtGnozzvxO/F+K7GSJ1CHSWATtqXlpHafZHv8FNqEY+QOCIS6LDtVvabAv3iXK
         8/IQ==
X-Forwarded-Encrypted: i=1; AL+hErGO5AGn4JEUOCtoSljKyZa+N7/4gcCrmWT1T6Ee5X8egVnu7jGSKy4apyq0vKZGAum3dk8=@vger.kernel.org
X-Gm-Message-State: AB4q+uFETTgx96z/euWhI6Bvu6Gdvr1kOKGINjeOGsQ+7VZX9G+OmfJS
	Z2hGlJbwYJkcfALwp9XMTPeZym0T1w2lgfsry+OoG0RzuQbeOxTGSX0KLpf7HUKatRtmA1eI8/C
	+ow==
X-Received: from pjwd7.prod.google.com ([2002:a17:90a:d3c7:b0:3b7:f0bf:666e])
 (user=tavip job=prod-delivery.src-stubby-dispatcher) by 2002:a17:90a:2cc1:b0:3b5:b5f3:5305
 with SMTP id 98e67ed59e1d1-3b86f370fa0mr1222263a91.16.1796785634474; Tue, 08
 Dec 2026 19:07:14 -0800 (PST)
Date: Wed,  9 Dec 2026 03:07:01 +0000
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
Message-ID: <31baf4e38865f9829479f9c3c55c83fc607e0547.1796769075.git.tavip@google.com>
Subject: [PATCH net v3 6/8] tls: handle skb_copy_bits() errors in tls_strp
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

tls_strp_skb_copy() and tls_strp_copyin_frag() wrap skb_copy_bits() in
WARN_ON_ONCE() and ignore its return value. When skb_copy_bits() fails
(for instance with -EFAULT on unreadable net_iov fragments in the
receive queue), tls_strp triggers kernel warnings and advances skb->len,
skb->data_len, and fragment sizes over uninitialized pages allocated by
alloc_page() or alloc_skb_with_frags().

Handle skb_copy_bits() failures generically across tls_strp:

- Return ERR_PTR(err) from tls_strp_skb_copy(), tls_strp_msg_make_copy(),
  and tls_strp_msg_detach() so callers distinguish permanent copy errors
  such as -EFAULT from -ENOMEM instead of misreporting them or
  scheduling tls_strp_wq retries, and clear skb->unreadable on the
  freshly allocated readable copy in tls_strp_skb_copy() after
  skb_copy_header().
- Abort the strparser and return the error in tls_strp_copyin_frag()
  (before advancing skb/frag lengths) and in tls_strp_copyin_skb() for
  non-ENOMEM failures, and propagate tls_strp_read_copyin() errors from
  tls_strp_read_copy().

Together with the existing skb_copy_bits() check in tls_rx_msg_size()
and the skb_to_sgvec() check in tls_decrypt_sg(), this handles
unreadable skbs cleanly without adding explicit readability checks in
TLS.

This issue was found by code inspection while developing per-socket
devmem RX.

Fixes: 65249feb6b3d ("net: add support for skbs with unreadable frags")
Signed-off-by: Octavian Purdila <tavip@google.com>
Reviewed-by: Narcisa Vasile <narcisav.kernel@gmail.com>
---
 net/tls/tls_strp.c | 64 +++++++++++++++++++++++++++++-----------------
 net/tls/tls_sw.c   |  9 ++++---
 2 files changed, 46 insertions(+), 27 deletions(-)

diff --git a/net/tls/tls_strp.c b/net/tls/tls_strp.c
index 53d3256d0114a..090756950676b 100644
--- a/net/tls/tls_strp.c
+++ b/net/tls/tls_strp.c
@@ -48,20 +48,25 @@ tls_strp_skb_copy(struct tls_strparser *strp, struct sk_buff *in_skb,
 	skb = alloc_skb_with_frags(0, len, TLS_PAGE_ORDER,
 				   &err, strp->sk->sk_allocation);
 	if (!skb)
-		return NULL;
+		return ERR_PTR(-ENOMEM);
 
 	for (i = 0; i < skb_shinfo(skb)->nr_frags; i++) {
 		skb_frag_t *frag = &skb_shinfo(skb)->frags[i];
 
-		WARN_ON_ONCE(skb_copy_bits(in_skb, offset,
-					   skb_frag_address(frag),
-					   skb_frag_size(frag)));
+		err = skb_copy_bits(in_skb, offset,
+				    skb_frag_address(frag),
+				    skb_frag_size(frag));
+		if (unlikely(err)) {
+			kfree_skb(skb);
+			return ERR_PTR(err);
+		}
 		offset += skb_frag_size(frag);
 	}
 
 	skb->len = len;
 	skb->data_len = len;
 	skb_copy_header(skb, in_skb);
+	skb->unreadable = 0;
 	return skb;
 }
 
@@ -73,8 +78,8 @@ static struct sk_buff *tls_strp_msg_make_copy(struct tls_strparser *strp)
 
 	skb = tls_strp_skb_copy(strp, strp->anchor, strp->stm.offset,
 				strp->stm.full_len);
-	if (!skb)
-		return NULL;
+	if (IS_ERR(skb))
+		return skb;
 
 	rxm = strp_msg(skb);
 	rxm->offset = 0;
@@ -104,7 +109,7 @@ struct sk_buff *tls_strp_msg_detach(struct tls_sw_context_rx *ctx)
 		 */
 		skb = alloc_skb(0, strp->sk->sk_allocation);
 		if (!skb)
-			return NULL;
+			return ERR_PTR(-ENOMEM);
 
 		swap(strp->anchor, skb);
 		return skb;
@@ -126,8 +131,8 @@ int tls_strp_msg_cow(struct tls_sw_context_rx *ctx)
 		return 0;
 
 	skb = tls_strp_msg_make_copy(strp);
-	if (!skb)
-		return -ENOMEM;
+	if (IS_ERR(skb))
+		return PTR_ERR(skb);
 
 	tls_strp_anchor_free(strp);
 	strp->anchor = skb;
@@ -214,7 +219,7 @@ static int tls_strp_copyin_frag(struct tls_strparser *strp, struct sk_buff *skb,
 	unsigned int nfrag = skb->len / PAGE_SIZE;
 	size_t len, chunk;
 	skb_frag_t *frag;
-	int sz;
+	int sz, err;
 
 	if (unlikely(nfrag >= skb_shinfo(skb)->nr_frags)) {
 		DEBUG_NET_WARN_ON_ONCE(1);
@@ -228,10 +233,14 @@ static int tls_strp_copyin_frag(struct tls_strparser *strp, struct sk_buff *skb,
 	if (!strp->stm.full_len) {
 		/* Assume one page is more than enough for headers */
 		chunk =	min_t(size_t, len, PAGE_SIZE - skb_frag_size(frag));
-		WARN_ON_ONCE(skb_copy_bits(in_skb, offset,
-					   skb_frag_address(frag) +
-					   skb_frag_size(frag),
-					   chunk));
+		err = skb_copy_bits(in_skb, offset,
+				    skb_frag_address(frag) +
+				    skb_frag_size(frag),
+				    chunk);
+		if (unlikely(err)) {
+			tls_strp_abort_strp(strp, err);
+			return err;
+		}
 
 		skb->len += chunk;
 		skb->data_len += chunk;
@@ -266,10 +275,14 @@ static int tls_strp_copyin_frag(struct tls_strparser *strp, struct sk_buff *skb,
 	while (len && strp->stm.full_len > skb->len) {
 		chunk =	min_t(size_t, len, strp->stm.full_len - skb->len);
 		chunk = min_t(size_t, chunk, PAGE_SIZE - skb_frag_size(frag));
-		WARN_ON_ONCE(skb_copy_bits(in_skb, offset,
-					   skb_frag_address(frag) +
-					   skb_frag_size(frag),
-					   chunk));
+		err = skb_copy_bits(in_skb, offset,
+				    skb_frag_address(frag) +
+				    skb_frag_size(frag),
+				    chunk);
+		if (unlikely(err)) {
+			tls_strp_abort_strp(strp, err);
+			return err;
+		}
 
 		skb->len += chunk;
 		skb->data_len += chunk;
@@ -299,8 +312,13 @@ static int tls_strp_copyin_skb(struct tls_strparser *strp, struct sk_buff *skb,
 	chunk = min(chunk, in_len);
 
 	nskb = tls_strp_skb_copy(strp, in_skb, offset, chunk);
-	if (!nskb)
-		return -ENOMEM;
+	if (IS_ERR(nskb)) {
+		int err = PTR_ERR(nskb);
+
+		if (err != -ENOMEM)
+			tls_strp_abort_strp(strp, err);
+		return err;
+	}
 
 	shinfo = skb_shinfo(skb);
 	if (!shinfo->frag_list) {
@@ -361,7 +379,7 @@ static int tls_strp_copyin(read_descriptor_t *desc, struct sk_buff *in_skb,
 		ret = tls_strp_copyin_frag(strp, skb, in_skb, offset, in_len);
 	if (ret < 0) {
 		desc->error = ret;
-		ret = 0;
+		return 0;
 	}
 
 	if (strp->stm.full_len && strp->stm.full_len == skb->len) {
@@ -425,9 +443,7 @@ static int tls_strp_read_copy(struct tls_strparser *strp, bool qshort)
 	strp->anchor->data_len = 0;
 	strp->anchor->truesize = round_up(need_spc, PAGE_SIZE);
 
-	tls_strp_read_copyin(strp);
-
-	return 0;
+	return tls_strp_read_copyin(strp);
 }
 
 static bool tls_strp_check_queue_ok(struct tls_strparser *strp,
diff --git a/net/tls/tls_sw.c b/net/tls/tls_sw.c
index 5f02d03a2d9c2..3eab350ccf70d 100644
--- a/net/tls/tls_sw.c
+++ b/net/tls/tls_sw.c
@@ -1530,10 +1530,13 @@ tls_decrypt_device(struct sock *sk, struct msghdr *msg,
 	rxm->full_len -= pad;
 
 	if (!darg->zc) {
+		struct sk_buff *skb;
+
 		/* Non-ZC case needs a real skb */
-		darg->skb = tls_strp_msg_detach(ctx);
-		if (!darg->skb)
-			return -ENOMEM;
+		skb = tls_strp_msg_detach(ctx);
+		if (IS_ERR(skb))
+			return PTR_ERR(skb);
+		darg->skb = skb;
 	} else {
 		unsigned int off, len;
 
-- 
2.56.1.987.g2ec0ab4260-goog

