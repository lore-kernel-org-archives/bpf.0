Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796785631;
	b=Efvrt2V9Ky8dgWpJsQJZpCz6TLoqcYXTwj/en9uHilrFpQU+ME77Wcy/8U6hZ06d/QTa
	 DdGltxLPZYBPl76dhIeFB+BNLwksiKkdto6L7FNi8hy+d24fF21ladlJ36AdGHOIACUxi
	 y3rx0BFOJCeNx+xytwOgd2lRXORoA1Fq8KZ35vjpdsMIAzw6oYtLmcvJ5AXgQeRatphQU
	 1NYGC21THOOa+bQ2GFDfdaId3PCcau95u1/uhCSCNZe0umh/nNwR4BpuiP5ajgI6jDpdP
	 6qfAGpuN/Sj8H8s+H6vv9JpAjaTHx7dymvHO5njtLMdAey7Ghu0twgXgPhXHLV3CAfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796785631;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=mhQq8sroYwUk/YCmuUfR9x1pd1iGWuikBu9//E0/J+I=;
	b=yqn4a9mHgW3y+4X/watoj3hj90PTmTURobC+UnvB6qlT44k5Qy5r6GHt/4eqDYrL7PZP
	 J8AI1cP76ezAH7ODip4Zz5CeRLzFDrwHYEXLEv67G5+RhV/tMw8aAD3XTD7j2kIQTTzjP
	 PmHBn3hMHVR0kFIqnaiXfdp6rLdZPXaJwiAv5+vFQ3AqW2BNpQgpNLX1EtfPXyMYIUug6
	 5NMCPLguB3jEm2rq01B9SxxpTrMwz+cjm//NlWON7e2OFCEMlC9WoNVU+56/jOZ5bhSeo
	 +e4X+PGx1vRdRe/lo6+9OUkWdSxmHntvLwRfWps7NTgVueZgk5ADb1AEp6Nts39JB4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--tavip.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=A1BV08hy;
	arc=none smtp.remote-ip=209.85.216.71
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 740DD606A687
	for <bpf@vger.kernel.org>; Wed,  9 Dec 2026 03:07:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 740DD606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--tavip.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=A1BV08hy
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b5361fb600so395418a91.1
        for <bpf@vger.kernel.org>; Tue, 08 Dec 2026 19:07:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796785630; x=1797390430; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mhQq8sroYwUk/YCmuUfR9x1pd1iGWuikBu9//E0/J+I=;
        b=A1BV08hy1fck42CRTGt+O01R8vDTNzCzcXeGuvXXesBalkLGaALG3xTNau1MMAO6g7
         pbQoqrYSnmrNHCXK1GH4OYW/fZiGIjYhTM7mGzA96KhLmER0ng9gT/nBTYpuH1l77ITK
         CuGIxDaXi298OW/eXT8p9gSIyuQWHTlDTmzlFSl6ifGJhMDGm/OIcKCEZgvvTVkifZkB
         TpfMOmEevnl80wiAKu9GSNEnoUhknsTO1yE0v0gz28TvJiHvN18vxUUfJGnHnp1N9hds
         wvWbeH62aU3vOtc5JlTYHSrUyq8EbZ/jCqNeID1xGe62J2CyIles7wny0E1cyUPgACbn
         PT5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796785630; x=1797390430;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mhQq8sroYwUk/YCmuUfR9x1pd1iGWuikBu9//E0/J+I=;
        b=RBmasM50ok7HQEXGz4uGw/GVlXoKozrLi2PweKLV4b5bVsvyDYKXB7cCLWjk8WP/n6
         CT9nTGz3FEL3iNJwaVOtWeHcIb6XU5YWiB0PbyUcz6LGKmOMcEhKDdKsUVwujknGat9Z
         aZ0+fFjvQn8CdDi1JxNckQn3uBSpO7yRdzib3YJfoY5qsG9t7F1kNnOpw5tcTV/S9no8
         HPe7Nrx5h7R+y5/bEH3aVY7ri+l0fCkOFJMfQ8a5vqgIkuqmjyWvhA/e6P1xfk0EM3t8
         TkmbqKIAwsotcwpNKBsYJQEig+Ygs8sm6/qxwNw8Zbhnfc3zXmi8OP6lXuOtvZAnlulj
         xblg==
X-Forwarded-Encrypted: i=1; AL+hErFnHzWRqxeVIyFFTAYC2Sx3ivrPNJBqZ3obKRIyK2vXIBkvrxtPMXo3kgF4ikImcRSUqII=@vger.kernel.org
X-Gm-Message-State: AB4q+uG9YfNsC6WQ8D2PvRhr7q7/czoO5Y/JG8JcOQPT5qlf0XqJalnX
	PfqppnRYIzQA/64H04/evFE23xFloG8G4W+gjrbHr3KvZGMaUzFpycxXylEdjTKEo0FyFw5fX5n
	raw==
X-Received: from plqw20.prod.google.com ([2002:a17:902:a714:b0:2f0:3f10:25fd])
 (user=tavip job=prod-delivery.src-stubby-dispatcher) by 2002:a17:90b:1f8b:b0:3ae:a531:4e73
 with SMTP id 98e67ed59e1d1-3b86f0efc93mr1835407a91.7.1796785629533; Tue, 08
 Dec 2026 19:07:09 -0800 (PST)
Date: Wed,  9 Dec 2026 03:06:59 +0000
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
Message-ID: <ee3dde496ad3c06ff12c36d822a7f04dc3ee4c71.1796769075.git.tavip@google.com>
Subject: [PATCH net v3 4/8] inet: frag: propagate unreadable flag during
 fragment reassembly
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
net_iov fragment from a devmem or io_uring zcrx queue), the reassembled
head skb keeps head->unreadable clear while chaining the unreadable
fragment onto head->frag_list. Subsequent callers that check
skb_frags_readable(head) before pulling or copying data -- notably
__pskb_pull_tail() -- then hit BUG_ON(skb_copy_bits()) when reaching the
unreadable frag_list member.

Similarly, when inet_frag_reasm_prepare() wraps a first fragment that
already carries an unreadable frag_list into a freshly allocated clone
skb, clone->unreadable was left clear.

Propagate fp->unreadable onto head->unreadable in
inet_frag_reasm_finish() when chaining fp onto head->frag_list (after
skb_try_coalesce() declines mismatched readability), and compute
clone->unreadable from clone's frag_list in inet_frag_reasm_prepare().
Unlike rejecting mixed-readability fragments outright, this preserves
fragmented datagrams for consumers such as io_uring zcrx that handle
readable and unreadable fragments individually.

Because head->unreadable can now be set solely due to an unreadable
frag_list member while head's own frags[] hold readable pages (or vice
versa):

- Recompute skb->unreadable via skb_recompute_unreadable() when
  frag_list is detached in ip_fraglist_init() and ip6_fraglist_init(),
  after trimming in ___pskb_trim(), and after carving in
  pskb_carve_inside_nonlinear(). Otherwise a stale skb->unreadable bit
  remains on a readable skb, causing spurious -EFAULT on trimmed or
  extracted datagrams or allowing skb_try_coalesce() to mix readable
  and unreadable frags.
- Update validate_xmit_unreadable_skb() to validate all shinfo->frags[]
  via skb_frag_net_iov() instead of unconditionally dereferencing
  frags[0], and walk unreadable frag_list members as well.

This issue was found by code inspection while developing per-socket
devmem RX and reproduced and verified with the accompanying net_test
KUnit tests.

Fixes: 65249feb6b3d ("net: add support for skbs with unreadable frags")
Signed-off-by: Octavian Purdila <tavip@google.com>
---
 include/linux/skbuff.h   | 21 +++++++++++++++++++++
 net/core/dev.c           | 40 +++++++++++++++++++++++++++++-----------
 net/core/skbuff.c        |  4 ++--
 net/ipv4/inet_fragment.c |  7 +++++++
 net/ipv4/ip_output.c     |  1 +
 net/ipv6/ip6_output.c    |  1 +
 6 files changed, 61 insertions(+), 13 deletions(-)

diff --git a/include/linux/skbuff.h b/include/linux/skbuff.h
index cf6a8e64b4031..b7e0307a42c82 100644
--- a/include/linux/skbuff.h
+++ b/include/linux/skbuff.h
@@ -4241,6 +4241,27 @@ static inline void skb_frag_list_init(struct sk_buff *skb)
 #define skb_walk_frags(skb, iter)	\
 	for (iter = skb_shinfo(skb)->frag_list; iter; iter = iter->next)
 
+static inline void skb_recompute_unreadable(struct sk_buff *skb)
+{
+	const struct skb_shared_info *shinfo;
+	const struct sk_buff *iter;
+	int i;
+
+	if (likely(skb_frags_readable(skb)))
+		return;
+
+	shinfo = skb_shinfo(skb);
+	for (i = 0; i < shinfo->nr_frags; i++)
+		if (skb_frag_is_net_iov(&shinfo->frags[i]))
+			return;
+
+	skb_walk_frags(skb, iter)
+		if (!skb_frags_readable(iter))
+			return;
+
+	skb->unreadable = 0;
+}
+
 
 int __skb_wait_for_more_packets(struct sock *sk, struct sk_buff_head *queue,
 				int *err, long *timeo_p,
diff --git a/net/core/dev.c b/net/core/dev.c
index 3202166848563..22990226848de 100644
--- a/net/core/dev.c
+++ b/net/core/dev.c
@@ -4168,12 +4168,36 @@ static struct sk_buff *sk_validate_xmit_skb(struct sk_buff *skb,
 	return skb;
 }
 
+static bool skb_devmem_xmit_dev_ok(const struct sk_buff *skb,
+				   const struct net_device *dev)
+{
+	const struct skb_shared_info *shinfo = skb_shinfo(skb);
+	const struct sk_buff *iter;
+	int i;
+
+	for (i = 0; i < shinfo->nr_frags; i++) {
+		const struct net_iov *niov =
+			skb_frag_net_iov(&shinfo->frags[i]);
+
+		if (niov && net_is_devmem_iov(niov) &&
+		    READ_ONCE(net_devmem_iov_binding(niov)->dev) != dev)
+			return false;
+	}
+
+	if (unlikely(skb_has_frag_list(skb))) {
+		skb_walk_frags(skb, iter) {
+			if (!skb_frags_readable(iter) &&
+			    !skb_devmem_xmit_dev_ok(iter, dev))
+				return false;
+		}
+	}
+
+	return true;
+}
+
 static struct sk_buff *validate_xmit_unreadable_skb(struct sk_buff *skb,
 						    struct net_device *dev)
 {
-	struct skb_shared_info *shinfo;
-	struct net_iov *niov;
-
 	if (likely(skb_frags_readable(skb) ||
 		   dev->netmem_tx == NETMEM_TX_NO_DMA))
 		goto out;
@@ -4181,14 +4205,8 @@ static struct sk_buff *validate_xmit_unreadable_skb(struct sk_buff *skb,
 	if (dev->netmem_tx == NETMEM_TX_NONE)
 		goto out_free;
 
-	shinfo = skb_shinfo(skb);
-
-	if (shinfo->nr_frags > 0) {
-		niov = netmem_to_net_iov(skb_frag_netmem(&shinfo->frags[0]));
-		if (net_is_devmem_iov(niov) &&
-		    READ_ONCE(net_devmem_iov_binding(niov)->dev) != dev)
-			goto out_free;
-	}
+	if (!skb_devmem_xmit_dev_ok(skb, dev))
+		goto out_free;
 
 out:
 	return skb;
diff --git a/net/core/skbuff.c b/net/core/skbuff.c
index 8ac7ad1378a12..c854bfa850f35 100644
--- a/net/core/skbuff.c
+++ b/net/core/skbuff.c
@@ -2822,8 +2822,7 @@ int ___pskb_trim(struct sk_buff *skb, unsigned int len)
 		skb->data_len  = 0;
 		skb_set_tail_pointer(skb, len);
 	}
-	if (!skb_shinfo(skb)->nr_frags && !skb_has_frag_list(skb))
-		skb->unreadable = 0;
+	skb_recompute_unreadable(skb);
 
 	if (!skb->sk || skb->destructor == sock_edemux)
 		skb_condense(skb);
@@ -7262,6 +7261,7 @@ static int pskb_carve_inside_nonlinear(struct sk_buff *skb, const u32 off,
 	skb->len -= off;
 	skb->data_len = skb->len;
 	atomic_set(&skb_shinfo(skb)->dataref, 1);
+	skb_recompute_unreadable(skb);
 	return 0;
 }
 
diff --git a/net/ipv4/inet_fragment.c b/net/ipv4/inet_fragment.c
index f330d0a398233..e9e8bb4169fd0 100644
--- a/net/ipv4/inet_fragment.c
+++ b/net/ipv4/inet_fragment.c
@@ -639,6 +639,12 @@ void *inet_frag_reasm_prepare(struct inet_frag_queue *q, struct sk_buff *skb,
 		head->truesize += clone->truesize;
 		clone->csum = 0;
 		clone->ip_summed = head->ip_summed;
+		if (unlikely(!skb_frags_readable(head))) {
+			struct sk_buff *iter;
+
+			skb_walk_frags(clone, iter)
+				clone->unreadable |= iter->unreadable;
+		}
 		add_frag_mem_limit(q->fqdir, clone->truesize);
 		skb_shinfo(head)->frag_list = clone;
 		nextp = &clone->next;
@@ -710,6 +716,7 @@ void inet_frag_reasm_finish(struct inet_frag_queue *q, struct sk_buff *head,
 				head->data_len += fp->len;
 				head->len += fp->len;
 				head->truesize += fp->truesize;
+				head->unreadable |= fp->unreadable;
 
 				*nextp = fp;
 				nextp = &fp->next;
diff --git a/net/ipv4/ip_output.c b/net/ipv4/ip_output.c
index 94a40e7ed534e..5908ec2756918 100644
--- a/net/ipv4/ip_output.c
+++ b/net/ipv4/ip_output.c
@@ -601,6 +601,7 @@ void ip_fraglist_init(struct sk_buff *skb, struct iphdr *iph,
 
 	iter->frag = skb_shinfo(skb)->frag_list;
 	skb_frag_list_init(skb);
+	skb_recompute_unreadable(skb);
 
 	iter->offset = 0;
 	iter->iph = iph;
diff --git a/net/ipv6/ip6_output.c b/net/ipv6/ip6_output.c
index 55aacec894bdc..0c249bae3aac7 100644
--- a/net/ipv6/ip6_output.c
+++ b/net/ipv6/ip6_output.c
@@ -739,6 +739,7 @@ int ip6_fraglist_init(struct sk_buff *skb, unsigned int hlen, u8 *prevhdr,
 
 	iter->frag = skb_shinfo(skb)->frag_list;
 	skb_frag_list_init(skb);
+	skb_recompute_unreadable(skb);
 
 	iter->offset = 0;
 	iter->hlen = hlen;
-- 
2.56.1.987.g2ec0ab4260-goog

