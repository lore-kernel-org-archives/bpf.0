Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797042563;
	b=MP0naQKEq9lS59Fr5oO4S/fV7rWyWxVYNavnmZc0ZOkeCCHMtGuPhWTDt5X5gC+b8OBl
	 WgkG4ol4uF+B3hAyJfjkdkrN6QIctx/fn8AbJXArG3GMsMh0uCbArVDThLxrq86s8R7zn
	 ywpE8Ps56RT9Bh0rmddtncOyiDYYS5Ky080kkXJSYGGbTZRIC/4FQ1BIPgL01tcUIMQeb
	 5LzJExFlnsg1+X8t2rNttjJmT0ycylNi51TT+K4zu4kj0+XnWu4/4o8bcZ3S0WH8/4Zkp
	 qIUDR7fQJTqYGD+r0L3WanLJSvRcvJgOlLDm2YsDTZtIsKbGrMbBqxdIWzxvJYA6/BQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797042563;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=J9iucK1YYHMF/pZOPaZVr+Tp5aUE9N/4avbn4nGZfyw=;
	b=hp6Cu+EGIFdmjqsrG1aBczf7WQxkAEzDq4NPoTlUPywt2hDfNnbYa5y5LEwWxRtJtKyf
	 mueqKARvTkunrb1NYulG6oEclRGp3k1QOF1A1pvpF4Y+lDwQgnn4cL8+t9DOMdxVlRcQR
	 rAS5ufiikWbw56N+Prm0B0OFrNgo2lO7or018eLNQhRU3g+4k4RilUCTsEQ+dpUyplvRH
	 n54t52nNXYILAmqsI9eW/AnHos6mkswSS54iEhXVva5V0oezFngGgBelBv4kWVrKPZELJ
	 MGcVhmaJoUf2cjGHXhqsYp4y81KKNPxkRzLYOKggTSnSd8iq5QJ/qDx3PF5NAnn3ZUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--tavip.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=byNdX1Rx;
	arc=none smtp.remote-ip=209.85.214.199
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27DAB60A260F
	for <bpf@vger.kernel.org>; Sat, 12 Dec 2026 02:29:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 27DAB60A260F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--tavip.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=byNdX1Rx
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2efe8f2bdc0so16493655ad.0
        for <bpf@vger.kernel.org>; Fri, 11 Dec 2026 18:29:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797042562; x=1797647362; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=J9iucK1YYHMF/pZOPaZVr+Tp5aUE9N/4avbn4nGZfyw=;
        b=byNdX1RxiUzWlqP3WGAEoVsKcIagHIHPddKlWc9GW22g1nYXa0NA355SjW2Liw9RHP
         8qngYdvt/1wak32nZQ9I3/vHAtdmmzZh2tW1ZrUihGqhDHMf7wciZI/CvqUke7opF1pC
         UXxtgIdCzWumR0/oWGaKgR28Uk3Fs+04BSm5P4+ydQlV+rKQICIb/r/eO7W/7LgNPLNx
         cSymOHrbwaRPFQhkkBGKSVRhmshkUtt8+iG/rtkZ354/0z58bCQSWzT6/lpwGy5ed3Om
         JqizYcYDo1PfNeTjEmTTv8X4wbBgep04bFQFdLuGur3tg6C82y7JncQm7nqwLAIBzNXD
         7EgA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797042562; x=1797647362;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=J9iucK1YYHMF/pZOPaZVr+Tp5aUE9N/4avbn4nGZfyw=;
        b=zjk2127QneVmQbN0mtbTy/0NSmY7s5XhDPADSEOYnUjQiuuOW0AwcpRmq+8zEEjIFP
         nTTg/Py+RwTn+rjbVgQMorTdpJsvuYsFDbOAdJYuNXGHX4H0+lCSXvC7v2u29f797RJl
         y6r78X4gThIbjJieSqJO/4zuzABYAeoH2RKrILZAX275hIn/bk46SyB+CvtKnUaIRT4l
         euqCFDQlxMcDYpnJ0DgbGCZ2KzmL0V0StuSJPB/axhq+lRH7f1JK5EfpL5pd73zmjFrD
         lkHstBKZAlu795W/jMOti26GezRrsgbl7LtG00sp88CCNQyLlmiwwRKj1i1v/1231EqS
         0gEQ==
X-Forwarded-Encrypted: i=1; AL+hErFtu14cuACWCcZdj2LoGOm+lvab3TBB5dieX8F17nCvv+31Mro3FN8JjZXBH4c3Zh6iTEo=@vger.kernel.org
X-Gm-Message-State: AB4q+uGVSfflHApOg/RgFjBntvtRdl1eEYIgKVaZaakq8SnLvHG8mBlO
	4lETMUCKoGxMSx5/hUQBA8aR0mzsPYSjybdyNhG2bzVUfwA34yfFbL5KcKHAXMd6maZ2t4f5IMI
	5XQ==
X-Received: from plcm6.prod.google.com ([2002:a17:902:f206:b0:2f4:1ba7:e302])
 (user=tavip job=prod-delivery.src-stubby-dispatcher) by 2002:a17:902:e788:b0:2e8:9820:80cf
 with SMTP id d9443c01a7336-2f47bb2fc60mr39808065ad.58.1797042562292; Fri, 11
 Dec 2026 18:29:22 -0800 (PST)
Date: Sat, 12 Dec 2026 02:29:14 +0000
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
Message-ID: <0f8f1899f4dc7ddefb4a31031b94cb6f1948f914.1797037761.git.tavip@google.com>
Subject: [PATCH net v4 7/9] tls: handle skb_copy_bits() errors in tls_strp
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
  skb_copy_header() as well as on strp->anchor in tls_strp_read_copy().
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
Reviewed-by: Mina Almasry <almasrymina@google.com>
Reviewed-by: Narcisa Vasile <narcisav.kernel@gmail.com>
---
 net/tls/tls_strp.c | 65 +++++++++++++++++++++++++++++-----------------
 net/tls/tls_sw.c   |  9 ++++---
 2 files changed, 47 insertions(+), 27 deletions(-)

diff --git a/net/tls/tls_strp.c b/net/tls/tls_strp.c
index 53d3256d0114a..a6ae29b8c3dd8 100644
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
@@ -417,6 +435,7 @@ static int tls_strp_read_copy(struct tls_strparser *strp, bool qshort)
 	}
 
 	shinfo->frag_list = NULL;
+	strp->anchor->unreadable = 0;
 
 	strp->copy_mode = 1;
 	strp->stm.offset = 0;
@@ -425,9 +444,7 @@ static int tls_strp_read_copy(struct tls_strparser *strp, bool qshort)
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

